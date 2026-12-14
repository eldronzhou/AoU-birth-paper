library(GenomicSEM)

traits = c("birth_cleaned.txt","NEB/NEB.txt")
 
sample.prev <- c(NA,NA)
population.prev <- c(NA,NA)
ld<-"eur_w_ld_chr/"
wld <- "eur_w_ld_chr/"
trait.names<-c("CP", "EA")
 
LDSCoutput <- ldsc(traits, 
                   sample.prev, 
                   population.prev, 
                   ld, 
                   wld, 
                   trait.names)

model<-'C=~NA*EA + start(0.4)*CP
        NC=~NA*EA
         
         NC~~1*NC
         C~~1*C
         C~~0*NC

         CP ~~ 0*EA
         CP~~0*CP
         EA~~0*EA'

output<-usermodel(LDSCoutput,estimation="DWLS",model=model)

ref = "reference.1000G.maf.0.005.txt"
p_sumstats<-sumstats(traits, ref, trait.names, OLS=c(T,T), se.logit=c(F,F))

model<-'C=~NA*EA +start(0.2)*EA + start(0.5)*CP
         NC=~NA*EA +start(0.2)*EA
         
         C~SNP
         NC~SNP

         NC~~1*NC
         C~~1*C
         C~~0*NC

         CP ~~ 0*EA
         CP~~0*CP
         EA~~0*EA
         SNP~~SNP'

outputGWAS<-userGWAS(covstruc=LDSCoutput,SNPs=p_sumstats,estimation="DWLS",model=model,sub =c("C~SNP","NC~SNP"), cores=16)

save(outputGWAS, file="outputGWAS.RData")



