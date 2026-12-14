#figure of the baseline: the base model (model 20) without a mechanism, seeds 100 to 109.
#line = mean over the seeds, band = lowest to highest seed. writes figures/baseline.png

f="../models/model_20_lasting_warming/model_20.R"; if(!file.exists(f)) f="models/model_20_lasting_warming/model_20.R"
txt=readLines(f)
txt=txt[1:(grep("^par\\(mfrow",txt)[1]-1)]   #the model without the plots
txt=txt[!grepl("^rm\\(list=ls\\(\\)\\)",txt)]
out="baseline.png"; if(!file.exists("fig_baseline.R")) out="figures/baseline.png"; if(!file.exists("fig_baseline.R") & !dir.exists("figures")) out="../figures/baseline.png"

seeds=100:109; ns=length(seeds)
for(sx in 1:ns){
  run=sub("^set.seed\\([0-9]+\\)",paste0("set.seed(",seeds[sx],")"),txt)
  eval(parse(text=run))
  if(sx==1){ aD=array(0,dim=c(T,ns)); aT=aD; aW=array(0,dim=c(T,nG,ns)); aI=aW; aG=aW }
  aD[,sx]=DH; aT[,sx]=TH
  for(g in 1:nG){ aW[,g,sx]=WI[,g]; aI[,g,sx]=WH[,g]/mean(start[group==g]); aG[,g,sx]=GH[,g] }
}

yr=2025+1:T
cols=c("#feb77e","#e44f64","#842681","#1a1042")   #magma. bright = high income ... dark = low income
nm=c("high","upper middle","lower middle","low")
png(out,width=2000,height=1500,res=200)
par(mfrow=c(2,2),mar=c(4,4,2.5,4))

#1 commons and warming
plot(yr,rowMeans(aD),type="n",ylim=range(aD),xlab="year",ylab="CO2 in the air (D)",main="commons and warming")
polygon(c(yr,rev(yr)),c(apply(aD,1,min),rev(apply(aD,1,max))),col="grey80",border=NA)
lines(yr,rowMeans(aD),lwd=2)
par(new=TRUE); plot(yr,rowMeans(aT),type="l",lty=2,axes=FALSE,xlab="",ylab="",ylim=range(aT)); axis(4); mtext("warming, deg C (dashed)",side=4,line=2.5,cex=0.8)

#2 income, 3 wellbeing, 4 share active. one line and band per group
for(p in 1:3){
  if(p==1){ a=aI; yl="income per person, share of start"; mn="income"; ylm=c(0,1) }
  if(p==2){ a=aW; yl="wellbeing (HDI income index)"; mn="wellbeing"; ylm=c(0,1) }
  if(p==3){ a=aG; yl="share of countries active"; mn="countries still active"; ylm=c(0,1) }
  plot(yr,a[,1,1],type="n",ylim=ylm,xlab="year",ylab=yl,main=mn)
  for(g in 1:nG){
    polygon(c(yr,rev(yr)),c(apply(a[,g,],1,min),rev(apply(a[,g,],1,max))),col=adjustcolor(cols[g],0.3),border=NA)
    lines(yr,rowMeans(a[,g,]),col=cols[g],lwd=2)
  }
  if(p==1) legend("topright",nm,col=cols,lwd=2,bty="n",cex=0.8)
}
dev.off()
