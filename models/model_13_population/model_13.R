#model 13. model 12 with real population sizes. each agent stands for one country with its own number of people.
#emission = wellbeing per person times people times CO2 per dollar of its class. population is used for emissions only.

rm(list=ls())
set.seed(100)

nd=14
T=100
r0=10          #mean start wellbeing
nG=4           #number of groups
pG=c(64,58,47,25)/194          #share of agents per group (UNFCCC countries per class)
lev=c(52957,10938,2488,811)    #income per person per class (GNI per capita 2025, US$)
h=0            #clustering of the groups. 0 = random, 1 = fully separated
w=1            #weight on an other-group neighbour's advantage. 1 = full, 0 = ignore
sigma=0.3      #spread of wellbeing within a group. 0 = none
pinit=0.5      #share that starts as restrainer
prand=0.01     #chance to restrain for one year by accident
rG=r0*lev/sum(pG*lev)  #start wellbeing per group
dirt=c(13597,19522,4634,224)/c(72183,32045,6844,604)   #CO2 per dollar of GDP per class (class CO2 2024 in Mt over class GDP 2024 in bn US$)
f="../data/countries.csv"; if(!file.exists(f)) f="../../data/countries.csv"; if(!file.exists(f)) f="data/countries.csv"
cc=read.csv(f)         #194 countries: name, income class (group 1 to 4), population 2025
c=0.1          #mean cost of restraining
m=2            #cost ratio groups 2 to 4 over group 1. 1 = equal
cG=c(1,m,m,m)*c/(pG[1]+(1-pG[1])*m)  #cost of restraining per group
sc=0.3         #spread of the restraining cost within a group. 0 = none
alpha=0.05     #emission per year of the mean country
D0=267         #excess CO2 today
s0=0.045       #sink rate at low D
Dhalf=200      #D where the sink is at half strength
dg=2e-6        #damage dg*D^2

N=nd*nd
group=array(0,dim=c(nd,nd))
resource=array(0,dim=c(nd,nd))
strat=array(1,dim=c(nd,nd))   #1 = emit, 0 = restrain
grid=array(0,dim=c(nd,nd))
payoff=array(0,dim=c(nd,nd))
alive=array(1,dim=c(nd,nd))
cost=array(0,dim=c(nd,nd))
pop=array(0,dim=c(nd,nd))
ef=array(0,dim=c(nd,nd))

#one cell per country, in blocks by group, then shuffle a share 1-h. two cells stay empty (0)
tmp=c(1:nrow(cc),rep(0,N-nrow(cc)))
nsw=round((1-h)*N)
if(nsw>1){ idx=sample(1:N,nsw); tmp[idx]=sample(tmp[idx]) }
n=0
for(i in 1:nd){ for(j in 1:nd){
  n=n+1
  if(tmp[n]==0){ alive[i,j]=0; next }
  group[i,j]=cc$group[tmp[n]]; pop[i,j]=cc$population[tmp[n]]
  resource[i,j]=rG[group[i,j]]
  resource[i,j]=resource[i,j]*exp(rnorm(1,0,sigma)-sigma^2/2)   #spread, mean stays the same
  if(runif(1,0,1)<pinit) strat[i,j]=0
}}
#own restraining cost. group level times a random factor, mean stays the same
for(i in 1:nd){ for(j in 1:nd){
  if(alive[i,j]==0) next
  cost[i,j]=cG[group[i,j]]
  ef[i,j]=pop[i,j]*dirt[group[i,j]]   #emission per unit of wellbeing: people times CO2 per dollar
  cost[i,j]=cost[i,j]*exp(rnorm(1,0,sc)-sc^2/2)
}}
ef=ef*N/sum(ef*resource)   #scaled so that total emissions in year 1 stay the same
D=D0

DH=numeric(T); RH=numeric(T); GH=array(0,dim=c(T,nG)); WH=array(0,dim=c(T,nG))

for(t in 1:T){

  #1 act. 1 = emit, 0 = restrain
  for(i in 1:nd){ for(j in 1:nd){
    if(alive[i,j]==0){ grid[i,j]=0; next }
    grid[i,j]=strat[i,j]
    if(runif(1,0,1)<prand) grid[i,j]=0
    if(resource[i,j]<cost[i,j]) grid[i,j]=1
  }}

  #2 commons. emissions go in, the sink takes some out
  em=sum((ef*resource)[alive==1 & grid==1])
  D=D+alpha*em-s0*D/(1+D/Dhalf)

  #3 pay
  for(i in 1:nd){ for(j in 1:nd){
    if(alive[i,j]==0){ payoff[i,j]=0; next }
    if(grid[i,j]==1) payoff[i,j]=-dg*D*D else payoff[i,j]=-cost[i,j]-dg*D*D
    resource[i,j]=resource[i,j]+payoff[i,j]
    if(resource[i,j]<=0){ alive[i,j]=0; resource[i,j]=0; grid[i,j]=0 }
  }}

  #4 copy the best of self and 4 neighbours
  newstrat=strat
  for(i in 1:nd){ for(j in 1:nd){
    if(alive[i,j]==0) next
    if(i-1==0) am=nd else am=i-1
    if(i+1>nd) ap=1 else ap=i+1
    if(j-1==0) bm=nd else bm=j-1
    if(j+1>nd) bp=1 else bp=j+1
    best=payoff[i,j]; bests=strat[i,j]
    for(nb in list(c(ap,j),c(am,j),c(i,bp),c(i,bm))){
      x=nb[1]; y=nb[2]
      if(alive[x,y]==0) next
      if(group[x,y]==group[i,j]) eff=payoff[x,y] else eff=payoff[i,j]+w*(payoff[x,y]-payoff[i,j])
      if(eff>best){ best=eff; bests=grid[x,y] }
    }
    newstrat[i,j]=bests
  }}
  strat=newstrat

  DH[t]=D
  for(g in 1:nG){ GH[t,g]=mean(alive[group==g]); WH[t,g]=mean(resource[group==g]) }
  RH[t]=if(sum(alive)>0) 1-mean(grid[alive==1]) else NA
}

par(mfrow=c(2,3))
cols=c("#feb77e","#e44f64","#842681","#1a1042")   #magma. bright = high income ... dark = low income
image(group,col=cols,axes=FALSE,main="grid. bright = high ... dark = low")
plot(DH,type="l",xlab="year",ylab="D",main="commons")
matplot(GH,type="l",lty=1,col=cols,ylim=c(0,1),xlab="year",ylab="share active",main="groups")
matplot(WH,type="l",lty=1,col=cols,xlab="year",ylab="mean wellbeing",main="wellbeing")
plot(RH,type="l",ylim=c(0,1),xlab="year",ylab="share restraining",main="restraint")

for(g in 1:nG) cat("group",g,"out:",if(any(GH[,g]==0)) min(which(GH[,g]==0)) else NA,"\n")
