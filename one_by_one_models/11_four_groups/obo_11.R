#one by one 11. bare with four groups instead of two identical ones. the four world bank income classes.
#group 1 = high, 2 = upper middle, 3 = lower middle, 4 = low income. level = income per person. mean stays at r0.

rm(list=ls())
set.seed(100)

nd=14
T=100
r0=10          #mean start wellbeing
nG=4           #number of groups
pG=c(64,58,47,25)/194          #share of agents per group (UNFCCC countries per class)
lev=c(52957,10938,2488,811)    #income per person per class (GNI per capita 2025, US$)
rG=r0*lev/sum(pG*lev)  #start wellbeing per group
c=0.1          #cost of restraining
alpha=0.05     #emission per emitter per year
D0=267         #excess CO2 today
dg=2e-6        #damage dg*D^2

N=nd*nd
group=array(0,dim=c(nd,nd))
resource=array(0,dim=c(nd,nd))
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
  resource[i,j]=rG[group[i,j]]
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
  nem=sum(alive==1 & grid==1)
  D=D+alpha*nem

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
