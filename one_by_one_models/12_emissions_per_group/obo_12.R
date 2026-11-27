#one by one 12. bare plus emissions per group from data only. four groups (income classes) that differ in nothing else.
#an emitter adds alpha times its group's factor. total emissions in year 1 stay the same. equal factors give bare back.

rm(list=ls())
set.seed(100)

nd=14
T=100
r0=10          #start wellbeing, same for all
c=0.1          #cost of restraining
alpha=0.05     #mean emission per emitter per year
nG=4           #number of groups
pG=c(64,58,47,25)/194          #share of agents per group (UNFCCC countries per class)
eG=c(13597,19522,4634,224)/c(64,58,47,25)   #CO2 per country per class (class CO2 2024 in Mt over number of countries)
eG=eG/sum(pG*eG)       #scaled so that the mean country emits alpha
D0=267         #excess CO2 today
dg=2e-6        #damage dg*D^2

N=nd*nd
group=array(0,dim=c(nd,nd))
resource=array(r0,dim=c(nd,nd))
strat=array(1,dim=c(nd,nd))   #1 = emit, everyone starts emitting
grid=array(0,dim=c(nd,nd))
payoff=array(0,dim=c(nd,nd))
alive=array(1,dim=c(nd,nd))

#four groups, random places
nn=round(pG*N); nn[nG]=N-sum(nn[1:(nG-1)])
tmp=sample(rep(1:nG,nn))
k=0
for(i in 1:nd){ for(j in 1:nd){
  k=k+1; group[i,j]=tmp[k]
}}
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
  em=sum(eG[group][alive==1 & grid==1])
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
