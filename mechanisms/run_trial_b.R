#trial mechanism on model 20b (with growth): carbon tax per tonne of CO2 emitted, the money is taken out (who 4, basis 3, dest 1).
#runs mech_b.R for several rates and 10 seeds and writes one row per run to results/trial_carbon_tax_b.csv.
#the d_ columns are the difference to the baseline run with the same seed (results/baseline_b.csv).

thetas=c(0,1,2,3,5,7,10,20,30,40,50,60,75,100,150,200)   #US$ per tonne of CO2. 60 = European average carbon tax 2026 (53.63 euros), reference only
seeds=100:109

f="mech_b.R"; if(!file.exists(f)) f="mechanisms/mech_b.R"; if(!file.exists(f)) f="../mechanisms/mech_b.R"
txt=readLines(f)
txt=txt[1:(grep("^par\\(mfrow",txt)[1]-1)]   #the model without the plots
txt=txt[!grepl("^rm\\(list=ls\\(\\)\\)",txt)]
Tend=as.numeric(sub("^T=([0-9]+).*","\\1",txt[grep("^T=",txt)[1]]))
rdir="../results"; if(!dir.exists(rdir)) rdir="results"

#stop if a base setting in mech_b.R differs from model 20b (for example after trying things out by hand)
fb="../models/model_20b_growth/model_20b.R"; if(!file.exists(fb)) fb="models/model_20b_growth/model_20b.R"
b20=readLines(fb); b20=b20[grep("^nd=",b20)[1]:(grep("^N=nd",b20)[1]-1)]; b20=b20[b20!=""]
if(!all(b20 %in% txt)) stop(paste("mech_b.R differs from model 20b in:",paste(b20[!(b20 %in% txt)],collapse=" | ")))
bl=read.csv(file.path(rdir,"baseline_b.csv"))

res=NULL
for(th in thetas){ for(sdx in seeds){
  row=data.frame(mech="carbon_tax",who=4,basis=3,dest=1,theta=th,seed=sdx)
  for(hz in unique(c(75,Tend))){
    run=sub("^set.seed\\([0-9]+\\)",paste0("set.seed(",sdx,")"),txt)
    run=sub("^T=[0-9]+",paste0("T=",hz),run)
    run=sub("^theta=[0-9.]+",paste0("theta=",th),run)
    eval(parse(text=run))

    cv=cum[group>0]; gv=group[group>0]; pv=pop[group>0]
    cw=numeric(nG); for(g in 1:nG) cw[g]=mean(cv[gv==g])
    srt=sort(cv); n10=round(0.1*length(cv))
    m=data.frame(util=mean(cv),util_pop=sum(pv*cv)/sum(pv),
      maximin=min(cw),gap=max(cw)-min(cw),
      worst=srt[1],bottom10=mean(srt[1:n10]),top10=mean(srt[(length(srt)-n10+1):length(srt)]))
    m$gap10=m$top10-m$bottom10
    names(m)=paste0(names(m),"_",2025+hz)
    row=cbind(row,m)
  }
  ng=numeric(nG); gs=numeric(nG); for(g in 1:nG){ ng[g]=sum(group==g); gs[g]=mean(start[group==g]) }   #countries and mean start income per group
  row=cbind(row,data.frame(restrain_mean=mean(RH,na.rm=TRUE),restrain_end=RH[T],
    D_peak=max(DH),D_end=DH[T],warm_2100=TH[min(75,T)],warm_end=TH[T],
    out_g1=round((1-GH[T,1])*ng[1]),out_g2=round((1-GH[T,2])*ng[2]),out_g3=round((1-GH[T,3])*ng[3]),out_g4=round((1-GH[T,4])*ng[4]),
    out_2100=round(sum((1-GH[min(75,T),])*ng)),
    inc_g1=WH[T,1]/gs[1],inc_g2=WH[T,2]/gs[2],inc_g3=WH[T,3]/gs[3],inc_g4=WH[T,4]/gs[4],
    world_inc_end=sum(pop*resource)/sum(pop*start),moved=mean(MV)))
  #difference to the baseline with the same seed
  b=bl[bl$seed==sdx,]
  for(nm in intersect(c("util_2100","util_pop_2100","maximin_2100","gap_2100","bottom10_2100","gap10_2100","util_2300","util_pop_2300","maximin_2300","gap_2300","bottom10_2300","gap10_2300"),names(row))) row[[paste0("d_",nm)]]=row[[nm]]-b[[nm]]
  res=rbind(res,row)
  cat("theta",th,"seed",sdx,"done\n")
}}
write.csv(res,file.path(rdir,"trial_carbon_tax_b.csv"),row.names=FALSE)
