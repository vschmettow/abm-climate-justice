#one by one 14. bare plus damage as a share of wellbeing, group B with a bigger share, and a floor.

rm(list=ls())
set.seed(100)

nd=14
T=100
r0=10          #start wellbeing, same for all
c=0.1          #cost of restraining
alpha=0.05     #emission per emitter per year
D0=267         #excess CO2 today
dtype=2        #damage type. 2 = growth (losses stay, base, as in Burke et al. 2015), 1 = level (like DICE, only this year's loss)
v=c(1,2.5)     #damage factor, group A and group B
sd=c(0.006,0.0035)  #share lost per year at D0 with factor 1. level: DICE-2023 at today's warming. growth: about 23% lost by year 75
fl=0.1         #floor. an agent is out below this share of its start wellbeing

N=nd*nd
group=array(0,dim=c(nd,nd))
resource=array(r0,dim=c(nd,nd))
strat=array(1,dim=c(nd,nd))   #1 = emit, everyone starts emitting
grid=array(0,dim=c(nd,nd))
payoff=array(0,dim=c(nd,nd))
alive=array(1,dim=c(nd,nd))
base=array(r0,dim=c(nd,nd))   #level type: wellbeing before this year's damage

#two groups, 50/50, random places. 0 = group A, 1 = group B
tmp=sample(c(rep(0,N/2),rep(1,N/2)))
k=0
for(i in 1:nd){ for(j in 1:nd){
  k=k+1; group[i,j]=tmp[k]
}}
D=D0

DH=numeric(T); AH=numeric(T); BH=numeric(T); RH=numeric(T)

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
    dm=sd[dtype]*v[group[i,j]+1]*(D/D0)^2   #share lost this year
    if(grid[i,j]==1) cst=0 else cst=c
    if(dtype==1){ base[i,j]=base[i,j]-cst; payoff[i,j]=-cst-dm*base[i,j]; resource[i,j]=base[i,j]*(1-dm) }
    if(dtype==2){ payoff[i,j]=-cst-dm*resource[i,j]; resource[i,j]=resource[i,j]+payoff[i,j] }
    if(resource[i,j]<fl*r0){ alive[i,j]=0; resource[i,j]=0; grid[i,j]=0 }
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
  AH[t]=mean(alive[group==0]); BH[t]=mean(alive[group==1])
  RH[t]=if(sum(alive)>0) 1-mean(grid[alive==1]) else NA
}

par(mfrow=c(1,3))
plot(DH,type="l",xlab="year",ylab="D",main="commons")
plot(AH,type="l",col="red",ylim=c(0,1),xlab="year",ylab="share active",main="groups")
lines(BH,col="blue")
plot(RH,type="l",ylim=c(0,1),xlab="year",ylab="share restraining",main="restraint")

cat("A out:",if(any(AH==0)) min(which(AH==0)) else NA,"  B out:",if(any(BH==0)) min(which(BH==0)) else NA,"\n")
