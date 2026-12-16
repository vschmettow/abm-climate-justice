#baseline of the growth variant (model 20b, exploratory) without any mechanism, run with 10 seeds.
#reads model_20b.R as it is, changes only the seed (and the length for the 2100 values), writes one row per seed to results/baseline_b.csv.
#what is tracked and why: results/README.md

f="../models/model_20b_growth/model_20b.R"; if(!file.exists(f)) f="models/model_20b_growth/model_20b.R"
txt=readLines(f)
txt=txt[1:(grep("^par\\(mfrow",txt)[1]-1)]   #the model without the plots
txt=txt[!grepl("^rm\\(list=ls\\(\\)\\)",txt)]
Tend=as.numeric(sub("^T=([0-9]+).*","\\1",txt[grep("^T=",txt)[1]]))   #length of the base run
out="../results/baseline_b.csv"; if(!dir.exists("../results")) out="results/baseline_b.csv"

res=NULL
for(sdx in 100:109){
  row=data.frame(mech="none",who=0,basis=0,dest=0,theta=0,seed=sdx)
  #two runs with the same seed: to 2100 (75 years) and to the end. the first 75 years are the same in both
  for(hz in unique(c(75,Tend))){
    run=sub("^set.seed\\([0-9]+\\)",paste0("set.seed(",sdx,")"),txt)
    run=sub("^T=[0-9]+",paste0("T=",hz),run)
    eval(parse(text=run))

    cv=cum[group>0]; gv=group[group>0]; pv=pop[group>0]      #per country: wellbeing over the run, group, people
    cw=numeric(nG); for(g in 1:nG) cw[g]=mean(cv[gv==g])     #per group
    srt=sort(cv); n10=round(0.1*length(cv))
    m=data.frame(util=mean(cv),util_pop=sum(pv*cv)/sum(pv),
      maximin=min(cw),gap=max(cw)-min(cw),
      worst=srt[1],bottom10=mean(srt[1:n10]),top10=mean(srt[(length(srt)-n10+1):length(srt)]))
    m$gap10=m$top10-m$bottom10
    names(m)=paste0(names(m),"_",2025+hz)
    row=cbind(row,m)
  }
  #what happened in the full run
  ng=numeric(nG); gs=numeric(nG); for(g in 1:nG){ ng[g]=sum(group==g); gs[g]=mean(start[group==g]) }   #countries and mean start income per group
  row=cbind(row,data.frame(restrain_mean=mean(RH,na.rm=TRUE),restrain_end=RH[T],
    D_peak=max(DH),D_end=DH[T],warm_2100=TH[min(75,T)],warm_end=TH[T],
    out_g1=round((1-GH[T,1])*ng[1]),out_g2=round((1-GH[T,2])*ng[2]),out_g3=round((1-GH[T,3])*ng[3]),out_g4=round((1-GH[T,4])*ng[4]),
    out_2100=round(sum((1-GH[min(75,T),])*ng)),
    inc_g1=WH[T,1]/gs[1],inc_g2=WH[T,2]/gs[2],inc_g3=WH[T,3]/gs[3],inc_g4=WH[T,4]/gs[4],
    world_inc_end=sum(pop*resource)/sum(pop*start),moved=0))
  res=rbind(res,row)
  cat("seed",sdx,"done\n")
}
write.csv(res,out,row.names=FALSE)
print(round(colMeans(res[,7:ncol(res)]),3))
