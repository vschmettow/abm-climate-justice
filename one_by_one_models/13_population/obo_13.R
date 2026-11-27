#one by one 13. bare plus real population sizes only. each agent stands for one country with its own number of people.
#an emitter adds in proportion to its people. total emissions in year 1 stay the same. everything else is equal.

rm(list=ls())
set.seed(100)

nd=14
T=100
r0=10          #start wellbeing, same for all
c=0.1          #cost of restraining
alpha=0.05     #emission per emitter per year
D0=267         #excess CO2 today
dg=2e-6        #damage dg*D^2
f="../data/countries.csv"; if(!file.exists(f)) f="../../data/countries.csv"; if(!file.exists(f)) f="data/countries.csv"
cc=read.csv(f)         #194 countries: name, income class (group 1 to 4), population 2025
nG=4

N=nd*nd
group=array(0,dim=c(nd,nd))
resource=array(r0,dim=c(nd,nd))
strat=array(1,dim=c(nd,nd))   #1 = emit, everyone starts emitting
grid=array(0,dim=c(nd,nd))
payoff=array(0,dim=c(nd,nd))
alive=array(1,dim=c(nd,nd))
pop=array(0,dim=c(nd,nd))

#one cell per country, random places. two cells stay empty (0)
tmp=sample(c(1:nrow(cc),rep(0,N-nrow(cc))))
k=0
for(i in 1:nd){ for(j in 1:nd){
  k=k+1
  if(tmp[k]==0){ alive[i,j]=0; next }
  group[i,j]=cc$group[tmp[k]]; pop[i,j]=cc$population[tmp[k]]
}}
ef=pop*N/sum(pop)   #emission factor per country. total in year 1 stays the same
D=D0

DH=numeric(T); RH=numeric(T); GH=array(0,dim=c(T,nG))

for(t in 1:T){

  #1 act. 1 = emit, 0 = restrain
  for(i in 1:nd){ for(j in 1:nd){
    if(alive[i,j]==0){ grid[i,j]=0; next }
    grid[i,j]=strat[i,j]
    if(resource[i,j]<c) grid[i,j]=1
  }}

  #2 commons. emissions go in, nothing comes out
  em=sum(ef[alive==1 & grid==1])
  D=D+alpha*em

  #3 pay
  for(i in 1:nd){ for(j in 1:nd){
    if(alive[i,j]==0){ payoff[i,j]=0; next }
    if(grid[i,j]==1) payoff[i,j]=-dg*D*D else payoff[i,j]=-c-dg*D*D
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
      if(payoff[x,y]>best){ best=payoff[x,y]; bests=grid[x,y] }
    }
    newstrat[i,j]=bests
  }}
  strat=newstrat

  DH[t]=D
  for(g in 1:nG) GH[t,g]=mean(alive[group==g])
  RH[t]=if(sum(alive)>0) 1-mean(grid[alive==1]) else NA
}

par(mfrow=c(1,3))
plot(DH,type="l",xlab="year",ylab="D",main="commons")
matplot(GH,type="l",lty=1,col=c("#feb77e","#e44f64","#842681","#1a1042"),ylim=c(0,1),xlab="year",ylab="share active",main="groups")
plot(RH,type="l",ylim=c(0,1),xlab="year",ylab="share restraining",main="restraint")

for(g in 1:nG) cat("group",g,"out:",if(any(GH[,g]==0)) min(which(GH[,g]==0)) else NA,"\n")
