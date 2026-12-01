#one by one 18. bare plus damage as a share of wellbeing, sized through warming (Burke et al. 2015). group B with a bigger share. floor.

rm(list=ls())
set.seed(100)

nd=14
T=100
r0=10          #start wellbeing, same for all
c=0.1          #cost of restraining
alpha=0.05     #emission per emitter per year
D0=267         #excess CO2 today
v=c(1,2.5)     #damage factor, group A and group B
Tnow=1.36      #warming today, deg C above pre-industrial
Tb=0.9         #warming in the reference climate of the damage estimate (around 2010)
Dpre=503       #pre-industrial CO2 in the air, in units of D (278 ppm)
cb=0.0017      #share lost per year per deg C above Tb (Burke et al. 2015)
vbar=mean(v)   #mean damage factor
fl=0.1         #floor. an agent is out below this share of its start wellbeing

N=nd*nd
group=array(0,dim=c(nd,nd))
resource=array(r0,dim=c(nd,nd))
strat=array(1,dim=c(nd,nd))   #1 = emit, everyone starts emitting
grid=array(0,dim=c(nd,nd))
payoff=array(0,dim=c(nd,nd))
alive=array(1,dim=c(nd,nd))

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

  warm=Tnow*log(1+D/Dpre)/log(1+D0/Dpre)   #warming from CO2 in the air

  #3 pay
  for(i in 1:nd){ for(j in 1:nd){
    if(alive[i,j]==0){ payoff[i,j]=0; next }
    dm=cb*max(0,warm-Tb)*v[group[i,j]+1]/vbar   #share lost this year
    if(grid[i,j]==1) cst=0 else cst=c
    payoff[i,j]=-cst-dm*resource[i,j]; resource[i,j]=resource[i,j]+payoff[i,j]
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
