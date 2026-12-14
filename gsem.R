library(GenomicSEM)

traits = c("birth_clean.txt","AFB/AFB.txt","EA/EA.txt")
population.prev <- c(NA,NA,NA)
sample.prev <- c(NA,NA,NA)
ld<-"eur_w_ld_chr/"
wld <- "eur_w_ld_chr/"
trait.names<-c("BY","AFB","EA")

LDSCoutput <- ldsc(traits, 
                   sample.prev, 
                   population.prev, 
                   ld, 
                   wld, 
                   trait.names)

model1 <- '
  # Structural paths
  EA ~ a*BY
  AFB  ~ b*EA + cprime*BY'

output1 <- usermodel(LDSCoutput,estimation="DWLS",model=model1)


traits = c("birth_clean.txt","../../MBio/mibiogen/trait_munged/GZ_munge/2754_irnt.hm3.munged.sumstats.gz","EA/EA.txt")
trait.names<-c("BY","AFS","EA")

LDSCoutput <- ldsc(traits,
                   sample.prev,
                   population.prev,
                   ld,
                   wld,
                   trait.names)

model2 <- '
  # Structural paths
  AFS ~ a*BY
  EA  ~ b*AFS + cprime*BY'

output2 <- usermodel(LDSCoutput,estimation="DWLS",model=model2)

traits = c("birth_clean.txt","NEB/NEB.txt","EA/EA.txt")
trait.names<-c("BY","NEB","EA")

LDSCoutput <- ldsc(traits,
                   sample.prev,
                   population.prev,
                   ld,
                   wld,
                   trait.names)

model3 <- '
  # Structural paths
  EA ~ a*BY
  NEB  ~ b*EA + cprime*BY'

output3 <- usermodel(LDSCoutput,estimation="DWLS",model=model3)

traits = c("birth_clean.txt","../../MBio/mibiogen/trait_munged/GZ_munge/3436_irnt.hm3.munged.sumstats.gz","AFB/AFB.txt")
trait.names<-c("BY","SI","AFB")

LDSCoutput <- ldsc(traits,
                   sample.prev,
                   population.prev,
                   ld,
                   wld,
                   trait.names)

model4 <- '
  # Structural paths
  AFB ~ a*BY
  SI  ~ b*AFB + cprime*BY'

output4 <- usermodel(LDSCoutput,estimation="DWLS",model=model4)

print(output1)
print(output2)
print(output3)
print(output4)

