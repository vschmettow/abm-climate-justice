#model 10. model 09 plus emissions that follow wellbeing. an emitter adds alpha times its wellbeing over r0.
#an agent with mean wellbeing r0 adds alpha, as before. richer adds more, poorer less.

rm(list=ls())
set.seed(100)

nd=14
T=100
r0=10          #mean start wellbeing
k=4            #wellbeing ratio A to B. 1 = equal
pA=0.2         #share of agents in group A. 0.5 = half
h=0            #clustering of the groups. 0 = random, 1 = fully separated
w=1            #weight on an other-group neighbour's advantage. 1 = full, 0 = ignore
sigma=0.3      #spread of wellbeing within a group. 0 = none
pinit=0.5      #share that starts as restrainer
prand=0.01     #chance to restrain for one year by accident
rB=r0/(pA*k+1-pA)  #start wellbeing B
rA=k*rB        #start wellbeing A
c=0.1          #mean cost of restraining
m=2            #cost ratio B to A. 1 = equal
cA=c/(pA+(1-pA)*m)  #cost of restraining, group A
cB=m*cA        #cost of restraining, group B
sc=0.3         #spread of the restraining cost within a group. 0 = none
alpha=0.05     #emission per year of an emitter with wellbeing r0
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

#two groups, pA of them A. 0 = group A, 1 = group B. A first in a block, then shuffle a share 1-h
nA=round(pA*N)
tmp=c(rep(0,nA),rep(1,N-nA))
nsw=round((1-h)*N)
if(nsw>1){ idx=sample(1:N,nsw); tmp[idx]=sample(tmp[idx]) }
n=0
for(i in 1:nd){ for(j in 1:nd){
  n=n+1; group[i,j]=tmp[n]
  if(group[i,j]==0) resource[i,j]=rA else resource[i,j]=rB
  resource[i,j]=resource[i,j]*exp(rnorm(1,0,sigma)-sigma^2/2)   #spread, mean stays the same
  if(runif(1,0,1)<pinit) strat[i,j]=0
}}
#own restraining cost. group level times a random factor, mean stays the same
for(i in 1:nd){ for(j in 1:nd){
  if(group[i,j]==0) cost[i,j]=cA else cost[i,j]=cB
  cost[i,j]=cost[i,j]*exp(rnorm(1,0,sc)-sc^2/2)
}}
D=D0

DH=numeric(T); AH=numeric(T); BH=numeric(T); RH=numeric(T); WA=numeric(T); WB=numeric(T)

for(t in 1:T){

  #1 act. 1 = emit, 0 = restrain
  for(i in 1:nd){ for(j in 1:nd){
    if(alive[i,j]==0){ grid[i,j]=0; next }
    grid[i,j]=strat[i,j]
    if(runif(1,0,1)<prand) grid[i,j]=0
    if(resource[i,j]<cost[i,j]) grid[i,j]=1
  }}

  #2 commons. emissions go in, the sink takes some out
  em=sum(resource[alive==1 & grid==1])/r0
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
  AH[t]=mean(alive[group==0]); BH[t]=mean(alive[group==1])
  RH[t]=if(sum(alive)>0) 1-mean(grid[alive==1]) else NA
  WA[t]=mean(resource[group==0]); WB[t]=mean(resource[group==1])
}

par(mfrow=c(2,3))
image(group,col=c("red","blue"),axes=FALSE,main="grid. red = A, blue = B")
plot(DH,type="l",xlab="year",ylab="D",main="commons")
plot(AH,type="l",col="red",ylim=c(0,1),xlab="year",ylab="share active",main="groups")
lines(BH,col="blue")
plot(WA,type="l",col="red",ylim=c(0,max(WA)),xlab="year",ylab="mean wellbeing",main="wellbeing")
lines(WB,col="blue")
plot(RH,type="l",ylim=c(0,1),xlab="year",ylab="share restraining",main="restraint")

cat("A out:",if(any(AH==0)) min(which(AH==0)) else NA,"  B out:",if(any(BH==0)) min(which(BH==0)) else NA,"\n")
