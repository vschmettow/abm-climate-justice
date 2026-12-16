#mechanisms. the frozen base model (model 20) plus one mechanism step (3b). nothing else is changed.
#a mechanism is who pays, what the amount is based on, where the money goes, and one rate theta. theta = 0 gives model 20.
#payments come out of this year's income only: they lower wellbeing this year, not the income of the years after.

rm(list=ls())
set.seed(100)

nd=14
T=75           #years, 2026 to 2100
r0=10          #mean start wellbeing
nG=4           #number of groups
pG=c(64,58,47,25)/194          #share of agents per group (UNFCCC countries per class)
lev=c(52957,10938,2488,811)    #income per person per class (GNI per capita 2025, US$)
h=0            #clustering of the groups. 0 = random, 1 = fully separated
w=1               #weight on an other-group neighbour's advantage. 1 = full, 0 = ignore
sigma=0.3      #spread of wellbeing within a group. 0 = none
pinit=0.2      #share that starts as restrainer (about the share of countries with falling emissions)
prand=0.01     #chance to restrain for one year by accident
rG=r0*lev/sum(pG*lev)  #start wellbeing per group
k=sum(pG*lev)/r0       #US$ per person per model unit
hlo=100; hhi=75000     #HDI goalposts for income per person, US$
dirt=c(13597,19522,4634,224)/c(70071,31830,6891,572)   #CO2 per dollar of GNI per class (class CO2 2024 in Mt over class GNI 2024 in bn US$)
ppp=c(69862,25218,10785,2653)/lev   #PPP dollars per US$ per class (GNI per capita PPP 2025 over GNI per capita 2025)
f="../data/countries.csv"; if(!file.exists(f)) f="../../data/countries.csv"; if(!file.exists(f)) f="data/countries.csv"
cc=read.csv(f)         #194 countries: name, income class (group 1 to 4), population 2025
ctot=0.02      #total restraining cost over all years, share of wellbeing (IPCC AR6 WG3: 2 C costs 1.3 to 2.7% of GDP by 2050)
hl=1           #half-life of the restraining cost, in years restrained
wg=c(76878,33530,7309,643)/sum(c(76878,33530,7309,643))   #share of world GDP per class (class GDP 2025, bn US$)
m=2            #cost ratio groups 2 to 4 over group 1. 1 = equal
q=0.5^(1/hl)   #cost left after each year restrained
cG=c(1,m,m,m)*ctot*(1-q)/sum(wg*c(1,m,m,m))  #first-year cost per group, share of wellbeing. world average over all years = ctot
sc=0.3         #spread of the restraining cost within a group. 0 = none
alpha=0.05     #emission per year of the mean country
D0=267         #excess CO2 today
s0=0.045       #sink rate at low D
Dhalf=200      #D where the sink is at half strength
dtype=2        #damage type. 2 = growth (losses stay, base, as in Burke et al. 2015), 1 = level (like DICE, only this year's loss)
v=c(1,1,2.5,2.5)    #damage factor per group. 1 = same share as the high-income group
Tnow=1.36      #warming today, deg C above pre-industrial (human-induced, 2024)
Tb=0.9         #warming in the reference climate of the damage estimate (around 2010)
Dpre=503       #pre-industrial CO2 in the air, in units of D (278 ppm)
cb=0.0017      #growth type: share of income lost per year per deg C above Tb (23% lost by 2100 at +4.4 C, Burke et al. 2015)
cd=0.00344     #level type: share lost this year per deg C squared (3.1% at 3 C, DICE-2023)
vbar=sum(wg*v) #mean damage factor, weighted by income. keeps the world average at the literature value
pl=3*365       #floor. international poverty line, PPP dollars per person per year (3.00 a day, World Bank 2025)

#the mechanism
who=4          #who pays. 1 = high income countries, 4 = every country that emits
basis=3        #what the amount is based on. 1 = own income (theta in percent), 3 = tonnes of CO2 emitted
dest=1         #where the money goes. 1 = nowhere, it is taken out. 3 = lower middle and low income, equal per person
theta=60       #the rate. for basis 3: US$ per tonne of CO2. 0 = no mechanism. 60 = European average carbon tax 2026 (53.63 euros). run scripts set their own rates
gt=4.3e9       #tonnes of CO2 per unit of D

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
base=array(0,dim=c(nd,nd))   #level type: wellbeing before this year's damage
yrs=array(0,dim=c(nd,nd))    #years restrained so far
sh=array(0,dim=c(nd,nd))     #share of own income lost this year (negative)
pay=array(0,dim=c(nd,nd))    #paid into the mechanism this year, per person
get=array(0,dim=c(nd,nd))    #received from the mechanism this year, per person
net=array(0,dim=c(nd,nd))    #income per person this year after paying and receiving
tint=array(0,dim=c(nd,nd))   #tonnes of CO2 per US$ of income when emitting
well=array(0,dim=c(nd,nd))   #wellbeing this year, HDI income index
cum=array(0,dim=c(nd,nd))    #wellbeing averaged over the run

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
base=resource; start=resource
tint[pop>0]=(alpha*ef*gt/(k*pop))[pop>0]
D=D0
Dmax=D0        #highest D so far

MV=numeric(T); DH=numeric(T); TH=numeric(T); RH=numeric(T); GH=array(0,dim=c(T,nG)); WH=array(0,dim=c(T,nG)); WI=array(0,dim=c(T,nG))

for(t in 1:T){

  #1 act. 1 = emit, 0 = restrain
  for(i in 1:nd){ for(j in 1:nd){
    if(alive[i,j]==0){ grid[i,j]=0; next }
    grid[i,j]=strat[i,j]
    if(runif(1,0,1)<prand) grid[i,j]=0
  }}

  #2 commons. emissions go in, the sink takes some out
  em=sum((ef*resource)[alive==1 & grid==1])
  D=D+alpha*em-s0*D/(1+D/Dhalf)
  Dmax=max(Dmax,D)   #warming stays at its highest level

  warm=Tnow*log(1+Dmax/Dpre)/log(1+D0/Dpre)   #warming from the highest CO2 in the air so far

  #3 pay
  for(i in 1:nd){ for(j in 1:nd){
    if(alive[i,j]==0){ payoff[i,j]=0; next }
    if(dtype==1) dm=cd*warm^2*v[group[i,j]]/vbar else dm=cb*max(0,warm-Tb)*v[group[i,j]]/vbar   #share lost this year
    if(grid[i,j]==1) cst=0 else { cst=cost[i,j]*q^yrs[i,j]*(if(dtype==1) base[i,j] else resource[i,j]); yrs[i,j]=yrs[i,j]+1 }
    if(dtype==1){ base[i,j]=base[i,j]-cst; payoff[i,j]=-cst-dm*base[i,j]; resource[i,j]=base[i,j]*(1-dm) }
    if(dtype==2){ payoff[i,j]=-cst-dm*resource[i,j]; resource[i,j]=resource[i,j]+payoff[i,j] }
    sh[i,j]=payoff[i,j]/(resource[i,j]-payoff[i,j])
    if(resource[i,j]*k*ppp[group[i,j]]<pl){ alive[i,j]=0; resource[i,j]=0; grid[i,j]=0 }
  }}

  #3b mechanism. pay and get out of this year's income
  for(i in 1:nd){ for(j in 1:nd){
    pay[i,j]=0; get[i,j]=0
    if(alive[i,j]==0) next
    rb=resource[i,j]-payoff[i,j]   #income before this year's losses
    if(who==4 & basis==3 & grid[i,j]==1) pay[i,j]=theta*tint[i,j]*rb   #carbon tax: rate times tonnes emitted, per person
    if(who==1 & basis==1 & group[i,j]==1) pay[i,j]=theta/100*rb   #high income pays theta percent of its income
  }}
  pot=sum(pay*pop)   #all money paid in this year
  if(dest==3){ pr=sum(pop[alive==1 & group>=3]); if(pr>0) get[alive==1 & group>=3]=pot/pr }   #shared equally per person in lower middle and low income
  for(i in 1:nd){ for(j in 1:nd){
    net[i,j]=resource[i,j]
    if(alive[i,j]==0) next
    rb=resource[i,j]-payoff[i,j]
    net[i,j]=resource[i,j]-pay[i,j]+get[i,j]
    sh[i,j]=sh[i,j]+(get[i,j]-pay[i,j])/rb
    if(net[i,j]*k*ppp[group[i,j]]<pl){ alive[i,j]=0; resource[i,j]=0; net[i,j]=0; grid[i,j]=0 }
  }}
  MV[t]=sum(pay*pop)/sum(resource*pop)   #money paid as a share of world income

  #4 copy the best of self and 4 neighbours. best = smallest share of own income lost
  newstrat=strat
  for(i in 1:nd){ for(j in 1:nd){
    if(alive[i,j]==0) next
    if(i-1==0) am=nd else am=i-1
    if(i+1>nd) ap=1 else ap=i+1
    if(j-1==0) bm=nd else bm=j-1
    if(j+1>nd) bp=1 else bp=j+1
    best=sh[i,j]; bests=strat[i,j]
    for(nb in list(c(ap,j),c(am,j),c(i,bp),c(i,bm))){
      x=nb[1]; y=nb[2]
      if(alive[x,y]==0) next
      if(group[x,y]==group[i,j]) eff=sh[x,y] else eff=sh[i,j]+w*(sh[x,y]-sh[i,j])
      if(eff>best){ best=eff; bests=grid[x,y] }
    }
    newstrat[i,j]=bests
  }}
  strat=newstrat

  #5 wellbeing. log of income per person between the HDI goalposts. out = 0
  for(i in 1:nd){ for(j in 1:nd){
    if(group[i,j]==0) next
    well[i,j]=0
    if(alive[i,j]==1) well[i,j]=min(1,(log(max(net[i,j]*k*ppp[group[i,j]],hlo))-log(hlo))/(log(hhi)-log(hlo)))
    cum[i,j]=cum[i,j]+well[i,j]/T
  }}

  DH[t]=D; TH[t]=warm
  for(g in 1:nG){ GH[t,g]=mean(alive[group==g]); WH[t,g]=mean(resource[group==g]); WI[t,g]=mean(well[group==g]) }
  RH[t]=if(sum(alive)>0) 1-mean(grid[alive==1]) else NA
}

par(mfrow=c(2,3),mar=c(4,4,3,4))
cols=c("#feb77e","#e44f64","#842681","#1a1042")   #magma. bright = high income ... dark = low income
image(group,col=cols,axes=FALSE,main="grid. bright = high ... dark = low")
plot(DH,type="l",xlab="year",ylab="D",main="commons")
par(new=TRUE); plot(TH,type="l",lty=2,axes=FALSE,xlab="",ylab="",ylim=c(0,max(3,TH))); axis(4)   #dashed: warming, deg C
mtext("warming, deg C (dashed)",side=4,line=2.5,cex=0.7)
matplot(GH,type="l",lty=1,col=cols,ylim=c(0,1),xlab="year",ylab="share active",main="groups")
gs=numeric(nG); for(g in 1:nG) gs[g]=mean(start[group==g])   #mean start income of each group
matplot(t(t(WH)/gs),type="l",lty=1,col=cols,ylim=c(0,max(1,t(t(WH)/gs),na.rm=TRUE)),xlab="year",ylab="income per person, share of start",main="income")
plot(RH,type="l",ylim=c(0,1),xlab="year",ylab="share restraining",main="restraint")
matplot(WI,type="l",lty=1,col=cols,ylim=c(0,1),xlab="year",ylab="HDI income index",main="wellbeing")

for(g in 1:nG) cat("group",g,"first out:",if(any(GH[,g]<1)) min(which(GH[,g]<1)) else NA,"all out:",if(any(GH[,g]==0)) min(which(GH[,g]==0)) else NA,"active at T:",round(GH[T,g],2),"income at T / start:",round(WH[T,g]/gs[g],2),"wellbeing start, T:",round(WI[1,g],3),round(WI[T,g],3),"\n")

#three fairness measures on wellbeing averaged over the run
cw=numeric(nG); for(g in 1:nG) cw[g]=mean(cum[group==g])
cat("wellbeing over the run per group:",round(cw,3),"\n")
cat("utilitarian (mean of all countries):",round(mean(cum[group>0]),3),"\n")
cat("maximin (worst group):",round(min(cw),3),"= group",which.min(cw),"\n")
cat("egalitarian (gap best minus worst group, lower is fairer):",round(max(cw)-min(cw),3),"\n")
cat("warming in 2100 and at the end:",round(TH[min(75,T)],2),round(TH[T],2),"\n")
