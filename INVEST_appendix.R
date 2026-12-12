## ----eval=TRUE, echo=FALSE, results='hide', message=FALSE----------------
library(knitr)

opts_chunk$set(cache = FALSE, #REMOVE BEFORE WE SUBMIT!
               cache.path = 'cache_appendix/',
               fig.path = 'figures_appendix/', 
               tidy = TRUE, 
               echo = FALSE, 
               warning = FALSE, 
               message = FALSE, 
               fig.pos = 'H',
               dev = 'pdf', 
               dpi=200)

options(width = 110, digits = 2)


## ----eval=TRUE, echo = FALSE, tidy=TRUE, warning=FALSE, error=FALSE, message=FALSE----

### Bring in functions
source("scripts/Functions.R")

#### Load data
source("scripts/Data.R")

#### Load endorse models
# Endline 1
load("data/endorse.end.tvet.fit.RData") # TVET, all
load("data/endorse.end.uct.fit.RData") # UCT, all
load("data/endorse.end.int.fit.RData") # Interaction, all
load("data/endorse.end.uctonly.fit.RData") # UCTonly, all
load("data/endorse.end.uctcond.fit.RData") # UCTcond, all

load("data/endorse.end.tvet.fit.gender.RData") # TVET, gender
load("data/endorse.end.uct.fit.gender.RData") # UCT, gender
load("data/endorse.end.int.fit.gender.RData") # Interaction, gender
load("data/endorse.end.uctonly.fit.gender.RData") # UCTonly, gender
load("data/endorse.end.uctcond.fit.gender.RData") # UCTcond, gender

load("data/endorse.end.tvet.fit.displacement.RData") # TVET, displacement
load("data/endorse.end.uct.fit.displacement.RData") # UCT, displacement
load("data/endorse.end.int.fit.displacement.RData") # Interaction, displacement
load("data/endorse.end.uctonly.fit.displacement.RData") # UCTonly, displacement
load("data/endorse.end.uctcond.fit.displacement.RData") # UCTcond, displacement

load("data/endorse.end.tvet.fit.age.RData") # TVET, age
load("data/endorse.end.uct.fit.age.RData") # UCT, age
load("data/endorse.end.int.fit.age.RData") # Interaction, age
load("data/endorse.end.uctonly.fit.age.RData") # UCTonly, age
load("data/endorse.end.uctcond.fit.age.RData") # UCTcond, age

load("data/endorse.end.tvet.fit.edu.RData") # TVET, edu
load("data/endorse.end.uct.fit.edu.RData") # UCT, edu
load("data/endorse.end.int.fit.edu.RData") # Interaction, edu
load("data/endorse.end.uctonly.fit.edu.RData") # UCTonly, edu
load("data/endorse.end.uctcond.fit.edu.RData") # UCTcond, edu

load("data/endorse.end.tvet.fit.courseduration.RData") # TVET, courseduration
load("data/endorse.end.uct.fit.courseduration.RData") # UCT, courseduration
load("data/endorse.end.int.fit.courseduration.RData") # Interaction, courseduration
load("data/endorse.end.uctonly.fit.courseduration.RData") # UCTonly, courseduration
load("data/endorse.end.uctcond.fit.courseduration.RData") # UCTcond, courseduration

load("data/endorse.end.nocov.fit.RData") # No treatments or covariates, generate Support for IV analysis

# Endline 2
load("data/endorse.end2.tvet.fit.RData") # TVET, all
load("data/endorse.end2.uct.fit.RData") # UCT, all
load("data/endorse.end2.int.fit.RData") # Interaction, all
load("data/endorse.end2.uctonly.fit.RData") # UCTonly, all
load("data/endorse.end2.uctcond.fit.RData") # UCTcond, all

load("data/endorse.end2.tvet.fit.gender.RData") # TVET, gender
load("data/endorse.end2.uct.fit.gender.RData") # UCT, gender
load("data/endorse.end2.int.fit.gender.RData") # Interaction, gender
load("data/endorse.end2.uctonly.fit.gender.RData") # UCTonly, gender
load("data/endorse.end2.uctcond.fit.gender.RData") # UCTcond, gender

load("data/endorse.end2.tvet.fit.displacement.RData") # TVET, displacement
load("data/endorse.end2.uct.fit.displacement.RData") # UCT, displacement
load("data/endorse.end2.int.fit.displacement.RData") # Interaction, displacement
load("data/endorse.end2.uctonly.fit.displacement.RData") # UCTonly, displacement
load("data/endorse.end2.uctcond.fit.displacement.RData") # UCTcond, displacement

load("data/endorse.end2.tvet.fit.age.RData") # TVET, age
load("data/endorse.end2.uct.fit.age.RData") # UCT, age
load("data/endorse.end2.int.fit.age.RData") # Interaction, age
load("data/endorse.end2.uctonly.fit.age.RData") # UCTonly, age
load("data/endorse.end2.uctcond.fit.age.RData") # UCTcond, age

load("data/endorse.end2.tvet.fit.edu.RData") # TVET, edu
load("data/endorse.end2.uct.fit.edu.RData") # UCT, edu
load("data/endorse.end2.int.fit.edu.RData") # Interaction, edu
load("data/endorse.end2.uctonly.fit.edu.RData") # UCTonly, edu
load("data/endorse.end2.uctcond.fit.edu.RData") # UCTcond, edu

load("data/endorse.end2.tvet.fit.courseduration.RData") # TVET, courseduration
load("data/endorse.end2.uct.fit.courseduration.RData") # UCT, courseduration
load("data/endorse.end2.int.fit.courseduration.RData") # Interaction, courseduration
load("data/endorse.end2.uctonly.fit.courseduration.RData") # UCTonly, courseduration
load("data/endorse.end2.uctcond.fit.courseduration.RData") # UCTcond, courseduration

load("data/endorse.end2.nocov.fit.RData") # No treatments or covariates, generate Support for IV analysis


#### Load multiple imputation data
source("scripts/Data_mi.R")

# Endline 1
load("data/endorse.end.tvet.fit.mi.RData") # TVET, all
load("data/endorse.end.uct.fit.mi.RData") # UCT, all
load("data/endorse.end.int.fit.mi.RData") # Interaction, all
load("data/endorse.end.uctonly.fit.mi.RData") # UCTonly, all
load("data/endorse.end.uctcond.fit.mi.RData") # UCTcond, all

# No treatments or covariates, generate Support for IV analysis
load("data/endorse.end.nocov.fit.mi.imp1.RData") #chain 1
load("data/endorse.end.nocov.fit.mi.imp2.RData") #chain 2
load("data/endorse.end.nocov.fit.mi.imp3.RData") #chain 3
load("data/endorse.end.nocov.fit.mi.imp4.RData") #chain 4

endorse.end.nocov.fit.mi <- vector(mode = "list", length = 4) #combine into a list
endorse.end.nocov.fit.mi[[1]] <- endorse.end.nocov.fit.mi.imp1
endorse.end.nocov.fit.mi[[2]] <- endorse.end.nocov.fit.mi.imp2
endorse.end.nocov.fit.mi[[3]] <- endorse.end.nocov.fit.mi.imp3
endorse.end.nocov.fit.mi[[4]] <- endorse.end.nocov.fit.mi.imp4

# Endline 2
load("data/endorse.end2.tvet.fit.mi.RData") # TVET, all
load("data/endorse.end2.uct.fit.mi.RData") # UCT, all
load("data/endorse.end2.int.fit.mi.RData") # Interaction, all
load("data/endorse.end2.uctonly.fit.mi.RData") # UCTonly, all
load("data/endorse.end2.uctcond.fit.mi.RData") # UCTcond, all

# No treatments or covariates, generate Support for IV analysis
load("data/endorse.end2.nocov.fit.mi.imp1.RData") #chain 1
load("data/endorse.end2.nocov.fit.mi.imp2.RData") #chain 2
load("data/endorse.end2.nocov.fit.mi.imp3.RData") #chain 3
load("data/endorse.end2.nocov.fit.mi.imp4.RData") #chain 4

endorse.end2.nocov.fit.mi <- vector(mode = "list", length = 4) #combine into a list
endorse.end2.nocov.fit.mi[[1]] <- endorse.end2.nocov.fit.mi.imp1
endorse.end2.nocov.fit.mi[[2]] <- endorse.end2.nocov.fit.mi.imp2
endorse.end2.nocov.fit.mi[[3]] <- endorse.end2.nocov.fit.mi.imp3
endorse.end2.nocov.fit.mi[[4]] <- endorse.end2.nocov.fit.mi.imp4



## ----eval=TRUE,echo=FALSE, results='hide', message=FALSE-----------------

opts_chunk$set(fig.pos = 'H')



## ----balancetable, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 7, fig.height = 4, out.width= ".9\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, results='asis'----

# dichotomize categorical covariates for the largest groups
investbase$Pashtun <- ifelse(investbase$ethnicity.base == "Pashtoon", 1, 0)
investbase$student <- ifelse(investbase$employmentstatus == "Student", 1, 0)
investbase$paidwork <- ifelse(investbase$employmentstatus == "Paid work", 1, 0)
investbase$house <- ifelse(investbase$housingtype == "Not-rented house", 1, 0)
investbase$rented <- ifelse(investbase$housingtype == "Rented", 1, 0)
investbase$formalland <- ifelse(investbase$landowner == 2, 1, 0)
investbase$noland <- ifelse(investbase$landowner == 0, 1, 0)

# list covariates for the balance table
covs <- c("displacement", "age", "Pashtun", 
          "householdhead.base", "householdsize.base",
          "married.base", "education.base", "madrassa", "student",
          "paidwork", "employed", "house", "rented",
          "electricityhrs", "pastmonthprofit", "formalland", "noland",
          "personalassets", "livestock", "householdassets")

covslabs <- c("Displaced", "Age (years)", "Pashtun ethnicity",
              "Household Head", "Household Size", "Married", "Formal Education (years)", 
              "Madrassa Education (years)", 
              "Student", "Paid Work", "Employed", 
              "Not-rented House", "Rented House",
              "Electricity (hours)", "Past Month Profit (Afghanis)", "Formal Landowner", "No Land",
              "Personal Assets (5 items)", "Livestock (6 items)", "Household Assets (12 items)")

balancetab <- data.frame(matrix(NA, nrow = length(covs), ncol = 7))

for(i in 1: length(covs)){
  
  investbase$covbal <- as.numeric(investbase[,c(covs[i])])
  
  outTVET <- blocked.difffunc(data = investbase, #get means and diff in means 
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = "covbal")
  
  outUCT <- blocked.difffunc(data = investbase, #get means and diff in means 
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = "covbal")
  
  degfr <- nrow(investbase[!is.na(investbase$covbal),]) - 10 #number of obs in the calculation minus 10 blocks

  tstatTVET <- unname((outTVET[3,1] - 0) / outTVET[3,2]) # t-statistic which is (diff in means - hypothesized diff) / SE
  tstatUCT <- unname((outUCT[3,1] - 0) / outUCT[3,2])
  
  pvalTVET <- 2*pt(abs(tstatTVET), degfr, lower=FALSE)  #p-value 
  pvalUCT <- 2*pt(abs(tstatUCT), degfr, lower=FALSE)  #p-value 
  
  #fill in table
  balancetab[i, 1] <- covslabs[i]
  balancetab[i, 2] <- unname(outTVET[2, 1]) #control mean for TVET
  balancetab[i, 3] <- unname(outTVET[3, 1]) #treatment diff for TVET
  balancetab[i, 4] <- pvalTVET #pvalue for TVET
  balancetab[i, 5] <- unname(outUCT[2, 1]) #control mean for UCT
  balancetab[i, 6] <- unname(outUCT[3, 1]) #treatment diff for UCT
  balancetab[i, 7] <- pvalUCT #pvalue for UCT
  
}

colnames(balancetab) <- c("Baseline covariate", "TVET Control Mean", "TVET Treatment Difference", "p-value",
                          "UCT Control Mean", "UCT Treatment Difference", "p-value")

print(xtable(balancetab, 
             caption = "Baseline Covariate Summary Statistics and Balance Test by Treatment Group",
             label = "tab:balance", 
             digits = 2,
             align = c("l", "|L{6cm}", "L{2cm}", "L{2cm}", "L{2cm}", "L{2cm}", "L{2cm}", "L{2cm}|")
             ), 
     include.rownames = F, scalebox = .8)



## ----attritionbalancetable, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 7, fig.height = 4, out.width= ".9\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, results='asis'----

# make treatment assignment variables into numeric 0 (control) and 1 (treatment)
investbase$TVETassignnum <- ifelse(investbase$TVETassign == "TREAT", 1, 0)
investbase$UCTassignnum <- ifelse(investbase$UCTassign == "TREAT", 1,
                                  ifelse(investbase$UCTassign == "CONTROL", 0, NA))
  
# what are the attributes of those who attritioned from Endline 1 to Endline 2?
EB2.IDs <- investend2.EB$reg_no #list of IDs of those who completed BOTH Endline 1 and 2
  
attgrp.E2 <- investbase[!(investbase$reg_no %in% EB2.IDs) & # group who attritioned
                          investbase$reg_no %in% investend[!is.na(investend$accuracy),]$reg_no,]

E1group <- investbase[investbase$reg_no %in% investend[!is.na(investend$accuracy),]$reg_no,] #E1 group with baseline covars
E2group <- investbase[investbase$reg_no %in% investend2[!is.na(investend2$accuracy),]$reg_no,] #E2 group with baseline covars

# list covariates for the balance table
covs <- c("TVETassignnum", 
          "UCTassignnum",
          "displacement", "age", "Pashtun", 
          "householdhead.base", "householdsize.base",
          "married.base", "education.base", "madrassa", "student",
          "paidwork", "employed", "house", "rented",
          "electricityhrs", "pastmonthprofit", "formalland", "noland",
          "personalassets", "livestock", "householdassets")

covslabs <- c("TVET treatment", 
              "UCT treatment",
              "Displaced", "Age (years)", "Pashtun ethnicity",
              "Household Head", "Household Size", "Married", "Formal Education (years)", 
              "Madrassa Education (years)", 
              "Student", "Paid Work", "Employed", 
              "Not-rented House", "Rented House",
              "Electricity (hours)", "Past Month Profit (Afghanis)", "Formal Landowner", "No Land",
              "Personal Assets (5 items)", "Livestock (6 items)", "Household Assets (12 items)")

attrtab <- data.frame(matrix(NA, nrow = length(covs), ncol = 4))

for(i in 1: length(covs)){
  
  attgrp.E2$covbal <- as.numeric(attgrp.E2[,c(covs[i])])
  E2group$covbal <- as.numeric(E2group[,c(covs[i])])
  
  ttest <- t.test(E2group$covbal, attgrp.E2$covbal, alternative = "two.sided")
  
  #fill in table
  attrtab[i, 1] <- covslabs[i]
  attrtab[i, 2] <- ttest$estimate[1] # endline 2 group mean
  attrtab[i, 3] <- ttest$estimate[2] - ttest$estimate[1] # attrition group diff
  attrtab[i, 4] <- ttest$p.value #pvalue for TVET
  
}

colnames(attrtab) <- c("Baseline covariate", "Endline 2 Mean", 
                        "Attrition Group Difference", "p-value")

print(xtable(attrtab, 
             caption = "Baseline Covariate Summary Statistics and Balance Test 
             comparing Attrition Group and Endline 2 Group",
             label = "tab:attbalance", 
             digits = 2,
             align = c("l", "|L{6cm}", "L{2cm}", "L{2cm}", "L{2cm}|")), 
     include.rownames = F, scalebox = .9)



## ----EndorseDist_all_E1, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 8, fig.height = 2, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Endorsement Distribution at Endline 1 for all participants"----

# Set up inputs and fig layout
yaxis <- c("Government", "Taliban")

col.seq <- c(grey(seq(0.3^2.2, 0.9^2.2, length = 5)^(1/2.2)), rep(rgb(0,0,0,0), 2)) 

par(mfrow = c(1,4), las = 1, mar=c(0,0.5,0.5,0.25), oma=c(2,6,3,0.5), cex = 0.55)

# Endline 1
barplot(t(rbind(matrix(prop.table(table(investend$endorse1C)[c(5:1, 6)]), nrow = 1),
                matrix(prop.table(table(investend$endorse1T)[c(5:1, 6)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", names.arg = yaxis, density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend$endorse2C)[c(5:1, 6, 7)]), nrow = 1),
                matrix(c(prop.table(table(investend$endorse2T)[c(5:1, 6)]), 0), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend$endorse3C)[c(5:1, 6)]), nrow = 1),
                matrix(prop.table(table(investend$endorse3T)[c(5:1, 6)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend$endorse4C)[c(5:1, 6, 7)]), nrow = 1),
                matrix(prop.table(table(investend$endorse4T)[c(5:1, 6, 7)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

mtext("Religious Schools", outer = TRUE, at = 0.125, cex = .7, line = -0.25)
mtext("Independent Election\n Commission", outer = TRUE, at = 0.375, cex = .7, line = -0.25)
mtext("Oversight for \n Anti-Corruption", outer = TRUE, at = 0.625, cex = .7, line = -0.5)
mtext("No Former Mujahedin \n in Government", outer = TRUE, at = 0.88, cex = .7, line = -0.5)

par(las = 0)
mtext("All", outer = TRUE, side = 2, line = 5, at = .5, cex = .7)
mtext(paste("(N = ", nrow(investend[is.na(investend$endorsestatus) == F,]),")", sep=""), outer = TRUE, side = 2, line = 4, at = .5, cex = .6)

par(xpd=NA)
legend(-1, 0.2, c(" Strongly agree", " Agree", " Indifferent", " Disagree",
                       " Strongly disagree", " Refuse", " Don't know"),
       density = c(rep(-1, 5), rep(40, 2)), angle = c(rep(-45, 6), 45),
       fill = c(col.seq[1:5], rep(rgb(.31, .31, .31), 2)), horiz=T, xjust=0.5,
       x.intersp = 0.25, bty = "n")



## ----EndorseDist_all_E2, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 8, fig.height = 2, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Endorsement Distribution at Endline 2 for all participants"----

# Set up inputs and fig layout
yaxis <- c("Government", "Taliban")

col.seq <- c(grey(seq(0.3^2.2, 0.9^2.2, length = 5)^(1/2.2)), rep(rgb(0,0,0,0), 2)) 

par(mfrow = c(1,4), las = 1, mar=c(0,0.5,0.5,0.25), oma=c(2,6,3,0.5), cex = 0.55)

# Endline 2
barplot(t(rbind(matrix(prop.table(table(investend2$endorse1C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2$endorse1T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", names.arg = yaxis, density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2$endorse2C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2$endorse2T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2$endorse3C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2$endorse3T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2$endorse4C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2$endorse4T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 


mtext("Religious Schools", outer = TRUE, at = 0.125, cex = .7, line = -0.25)
mtext("Independent Election\n Commission", outer = TRUE, at = 0.375, cex = .7, line = -0.25)
mtext("Oversight for \n Anti-Corruption", outer = TRUE, at = 0.625, cex = .7, line = -0.5)
mtext("No Former Mujahedin \n in Government", outer = TRUE, at = 0.88, cex = .7, line = -0.5)

par(las = 0)
mtext("All", outer = TRUE, side = 2, line = 5, at = .5, cex = .7)
mtext(paste("(N = ", nrow(investend2[is.na(investend2$endorsestatus) == F,]),")", sep=""), outer = TRUE, side = 2, line = 4, at = .5, cex = .6)

par(xpd=NA)
legend(-1, 0.2, c(" Strongly agree", " Agree", " Indifferent", " Disagree",
                       " Strongly disagree", " Refuse", " Don't know"),
       density = c(rep(-1, 5), rep(40, 2)), angle = c(rep(-45, 6), 45),
       fill = c(col.seq[1:5], rep(rgb(.31, .31, .31), 2)), horiz=T, xjust=0.5,
       x.intersp = 0.25, bty = "n")



## ----EndorseDist_all_tvet_E1, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 8, fig.height = 4, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Endorsement Distribution at Endline 1 for all participants by TVET treatment status"----

# Subset groups
investend.tvetC <- investend[investend$TVETassign == "CONTROL",]
investend.tvetT <- investend[investend$TVETassign == "TREAT",]

# Set up inputs and fig layout
yaxis <- c("Government", "Taliban")

col.seq <- c(grey(seq(0.3^2.2, 0.9^2.2, length = 5)^(1/2.2)), rep(rgb(0,0,0,0), 2)) 

par(mfrow = c(2,4), las = 1, mar=c(0,0.5,0.5,0.25), oma=c(2,6,3,0.5), cex = 0.55)

# Endline 1 TVET control
barplot(t(rbind(matrix(prop.table(table(investend.tvetC$endorse1C)[c(5:1, 6)]), nrow = 1),
                matrix(prop.table(table(investend.tvetC$endorse1T)[c(5:1, 6)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", names.arg = yaxis, density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend.tvetC$endorse2C)[c(5:1, 6, 7)]), nrow = 1),
                matrix(c(prop.table(table(investend.tvetC$endorse2T)[c(5:1, 6)]), 0), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend.tvetC$endorse3C)[c(5:1, 6)]), nrow = 1),
                matrix(prop.table(table(investend.tvetC$endorse3T)[c(5:1, 6)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend.tvetC$endorse4C)[c(5:1, 6, 7)]), nrow = 1),
                matrix(prop.table(table(investend.tvetC$endorse4T)[c(5:1, 6, 7)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

# Endline 1 TVET treat 
barplot(t(rbind(matrix(c(prop.table(table(investend.tvetT$endorse1C)[c(5:1)]), 0), nrow = 1),
                matrix(prop.table(table(investend.tvetT$endorse1T)[c(5:1, 6)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", names.arg = yaxis, density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend.tvetT$endorse2C)[c(5:1, 6)]), nrow = 1),
                matrix(c(prop.table(table(investend.tvetT$endorse2T)[c(5:1)]), 0), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend.tvetT$endorse3C)[c(5:1, 6, 7)]), nrow = 1),
                matrix(prop.table(table(investend.tvetT$endorse3T)[c(5:1, 6, 7)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend.tvetT$endorse4C)[c(5:1, 6, 7)]), nrow = 1),
                matrix(prop.table(table(investend.tvetT$endorse4T)[c(5:1, 6, 7)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

mtext("Religious Schools", outer = TRUE, at = 0.125, cex = .7, line = -0.25)
mtext("Independent Election\n Commission", outer = TRUE, at = 0.375, cex = .7, line = -0.25)
mtext("Oversight for \n Anti-Corruption", outer = TRUE, at = 0.625, cex = .7, line = -0.5)
mtext("No Former Mujahedin \n in Government", outer = TRUE, at = 0.88, cex = .7, line = -0.5)

par(las = 0)

mtext("TVET Control", outer = TRUE, side = 2, line = 4.5, at = .8, cex = .7)
mtext(paste("(N = ", nrow(investend.tvetC[is.na(investend.tvetC$endorsestatus) == F,]),")", sep=""), outer = TRUE, side = 2, line = 3.5, at = .8, cex = .6)

mtext("TVET Treatment", outer = TRUE, side = 2, line = 4.5, at = .3, cex = .7)
mtext(paste("(N = ", nrow(investend.tvetT[is.na(investend.tvetT$endorsestatus) == F,]),")", sep=""), outer = TRUE, side = 2, line = 3.5, at = .3, cex = .6)

abline(h = 2.55, lty = 2)

par(xpd=NA)
legend(-1, 0.2, c(" Strongly agree", " Agree", " Indifferent", " Disagree",
                       " Strongly disagree", " Refuse", " Don't know"),
       density = c(rep(-1, 5), rep(40, 2)), angle = c(rep(-45, 6), 45),
       fill = c(col.seq[1:5], rep(rgb(.31, .31, .31), 2)), horiz=T, xjust=0.5,
       x.intersp = 0.25, bty = "n")



## ----EndorseDist_all_tvet_E2, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 8, fig.height = 4, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Endorsement Distribution at Endline 2 for all participants by TVET treatment status"----

# Subset groups
investend2.tvetC <- investend2[investend2$TVETassign == "CONTROL",]
investend2.tvetT <- investend2[investend2$TVETassign == "TREAT",]

# Set up inputs and fig layout
yaxis <- c("Government", "Taliban")

col.seq <- c(grey(seq(0.3^2.2, 0.9^2.2, length = 5)^(1/2.2)), rep(rgb(0,0,0,0), 2)) 

par(mfrow = c(2,4), las = 1, mar=c(0,0.5,0.5,0.25), oma=c(2,6,3,0.5), cex = 0.55)

# Endline 2 TVET control
barplot(t(rbind(matrix(prop.table(table(investend2.tvetC$endorse1C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.tvetC$endorse1T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", names.arg = yaxis, density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2.tvetC$endorse2C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.tvetC$endorse2T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2.tvetC$endorse3C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.tvetC$endorse3T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2.tvetC$endorse4C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.tvetC$endorse4T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

# Endline 2 TVET treat 
barplot(t(rbind(matrix(prop.table(table(investend2.tvetT$endorse1C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.tvetT$endorse1T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", names.arg = yaxis, density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2.tvetT$endorse2C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.tvetT$endorse2T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2.tvetT$endorse3C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.tvetT$endorse3T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2.tvetT$endorse4C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.tvetT$endorse4T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

mtext("Religious Schools", outer = TRUE, at = 0.125, cex = .7, line = -0.25)
mtext("Independent Election\n Commission", outer = TRUE, at = 0.375, cex = .7, line = -0.25)
mtext("Oversight for \n Anti-Corruption", outer = TRUE, at = 0.625, cex = .7, line = -0.5)
mtext("No Former Mujahedin \n in Government", outer = TRUE, at = 0.88, cex = .7, line = -0.5)

par(las = 0)

mtext("TVET Control", outer = TRUE, side = 2, line = 4.5, at = .8, cex = .7)
mtext(paste("(N = ", nrow(investend2.tvetC[is.na(investend2.tvetC$endorsestatus) == F,]),")", sep=""), outer = TRUE, side = 2, line = 3.5, at = .8, cex = .6)

mtext("TVET Treatment", outer = TRUE, side = 2, line = 4.5, at = .3, cex = .7)
mtext(paste("(N = ", nrow(investend2.tvetT[is.na(investend2.tvetT$endorsestatus) == F,]),")", sep=""), outer = TRUE, side = 2, line = 3.5, at = .3, cex = .6)

abline(h = 2.55, lty = 2)

par(xpd=NA)
legend(-1, 0.2, c(" Strongly agree", " Agree", " Indifferent", " Disagree",
                       " Strongly disagree", " Refuse", " Don't know"),
       density = c(rep(-1, 5), rep(40, 2)), angle = c(rep(-45, 6), 45),
       fill = c(col.seq[1:5], rep(rgb(.31, .31, .31), 2)), horiz=T, xjust=0.5,
       x.intersp = 0.25, bty = "n")



## ----EndorseDist_all_uct_E1, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 8, fig.height = 4, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Endorsement Distribution at Endline 1 for all participants by UCT treatment status"----

# Subset groups
investend.uctC <- investend.uctsub[investend.uctsub$UCTassign == "CONTROL",]
investend.uctT <- investend.uctsub[investend.uctsub$UCTassign == "TREAT",]

# Set up inputs and fig layout
yaxis <- c("Government", "Taliban")

col.seq <- c(grey(seq(0.3^2.2, 0.9^2.2, length = 5)^(1/2.2)), rep(rgb(0,0,0,0), 2)) 

par(mfrow = c(2,4), las = 1, mar=c(0,0.5,0.5,0.25), oma=c(2,6,3,0.5), cex = 0.55)

# Endline 1 UCT control
barplot(t(rbind(matrix(prop.table(table(investend.uctC$endorse1C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend.uctC$endorse1T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", names.arg = yaxis, density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend.uctC$endorse2C)[c(5:1, 6)]), nrow = 1),
                matrix(c(prop.table(table(investend.uctC$endorse2T)[c(4:1)]), 0, 0), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(c(prop.table(table(investend.uctC$endorse3C)[c(5:1)]), 0), nrow = 1),
                matrix(prop.table(table(investend.uctC$endorse3T)[c(5:1, 6)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(c(prop.table(table(investend.uctC$endorse4C)[c(5:1)]), 0, 0), nrow = 1),
                matrix(prop.table(table(investend.uctC$endorse4T)[c(5:1, 6, 7)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

# Endline 1 UCT treat 
barplot(t(rbind(matrix(prop.table(table(investend.uctT$endorse1C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend.uctT$endorse1T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", names.arg = yaxis, density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend.uctT$endorse2C)[c(5:1, 6)]), nrow = 1),
                matrix(c(prop.table(table(investend.uctT$endorse2T)[c(5:1)]), 0), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(c(prop.table(table(investend.uctT$endorse3C)[c(5:1)]), 0), nrow = 1),
                matrix(prop.table(table(investend.uctT$endorse3T)[c(5:1, 6)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(c(prop.table(table(investend.uctT$endorse4C)[c(5:1)]), 0, 0), nrow = 1),
                matrix(prop.table(table(investend.uctT$endorse4T)[c(5:1, 6, 7)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

mtext("Religious Schools", outer = TRUE, at = 0.125, cex = .7, line = -0.25)
mtext("Independent Election\n Commission", outer = TRUE, at = 0.375, cex = .7, line = -0.25)
mtext("Oversight for \n Anti-Corruption", outer = TRUE, at = 0.625, cex = .7, line = -0.5)
mtext("No Former Mujahedin \n in Government", outer = TRUE, at = 0.88, cex = .7, line = -0.5)

par(las = 0)

mtext("UCT Control", outer = TRUE, side = 2, line = 4.5, at = .8, cex = .7)
mtext(paste("(N = ", nrow(investend.uctC[is.na(investend.uctC$endorsestatus) == F,]),")", sep=""), outer = TRUE, side = 2, line = 3.5, at = .8, cex = .6)

mtext("UCT Treatment", outer = TRUE, side = 2, line = 4.5, at = .3, cex = .7)
mtext(paste("(N = ", nrow(investend.uctT[is.na(investend.uctT$endorsestatus) == F,]),")", sep=""), outer = TRUE, side = 2, line = 3.5, at = .3, cex = .6)

abline(h = 2.55, lty = 2)

par(xpd=NA)
legend(-1, 0.2, c(" Strongly agree", " Agree", " Indifferent", " Disagree",
                       " Strongly disagree", " Refuse", " Don't know"),
       density = c(rep(-1, 5), rep(40, 2)), angle = c(rep(-45, 6), 45),
       fill = c(col.seq[1:5], rep(rgb(.31, .31, .31), 2)), horiz=T, xjust=0.5,
       x.intersp = 0.25, bty = "n")



## ----EndorseDist_all_uct_E2, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 8, fig.height = 4, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Endorsement Distribution at Endline 2 for all participants by UCT treatment status"----

# Subset groups
investend2.uctC <- investend2.uctsub[investend2.uctsub$UCTassign == "CONTROL",]
investend2.uctT <- investend2.uctsub[investend2.uctsub$UCTassign == "TREAT",]

# Set up inputs and fig layout
yaxis <- c("Government", "Taliban")

col.seq <- c(grey(seq(0.3^2.2, 0.9^2.2, length = 5)^(1/2.2)), rep(rgb(0,0,0,0), 2)) 

par(mfrow = c(2,4), las = 1, mar=c(0,0.5,0.5,0.25), oma=c(2,6,3,0.5), cex = 0.55)

# Endline 2 UCT control
barplot(t(rbind(matrix(prop.table(table(investend2.uctC$endorse1C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.uctC$endorse1T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", names.arg = yaxis, density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(c(prop.table(table(investend2.uctC$endorse2C)[c(4:1)]), 0), nrow = 1),
                matrix(prop.table(table(investend2.uctC$endorse2T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2.uctC$endorse3C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.uctC$endorse3T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2.uctC$endorse4C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.uctC$endorse4T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

# Endline 2 UCT treat 
barplot(t(rbind(matrix(prop.table(table(investend2.uctT$endorse1C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.uctT$endorse1T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", names.arg = yaxis, density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(c(prop.table(table(investend2.uctT$endorse2C)[c(4:1)]), 0), nrow = 1),
                matrix(prop.table(table(investend2.uctT$endorse2T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2.uctT$endorse3C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.uctT$endorse3T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

barplot(t(rbind(matrix(prop.table(table(investend2.uctT$endorse4C)[c(5:1)]), nrow = 1),
                matrix(prop.table(table(investend2.uctT$endorse4T)[c(5:1)]), nrow = 1))),
        horiz = TRUE, xaxt = "n", density = c(rep(-1, 5), rep(25, 2)),
        angle = c(rep(-45, 6), 45)) 

mtext("Religious Schools", outer = TRUE, at = 0.125, cex = .7, line = -0.25)
mtext("Independent Election\n Commission", outer = TRUE, at = 0.375, cex = .7, line = -0.25)
mtext("Oversight for \n Anti-Corruption", outer = TRUE, at = 0.625, cex = .7, line = -0.5)
mtext("No Former Mujahedin \n in Government", outer = TRUE, at = 0.88, cex = .7, line = -0.5)

par(las = 0)

mtext("UCT Control", outer = TRUE, side = 2, line = 4.5, at = .8, cex = .7)
mtext(paste("(N = ", nrow(investend2.uctC[is.na(investend2.uctC$endorsestatus) == F,]),")", sep=""), outer = TRUE, side = 2, line = 3.5, at = .8, cex = .6)

mtext("UCT Treatment", outer = TRUE, side = 2, line = 4.5, at = .3, cex = .7)
mtext(paste("(N = ", nrow(investend2.uctT[is.na(investend2.uctT$endorsestatus) == F,]),")", sep=""), outer = TRUE, side = 2, line = 3.5, at = .3, cex = .6)

abline(h = 2.55, lty = 2)

par(xpd=NA)
legend(-1, 0.2, c(" Strongly agree", " Agree", " Indifferent", " Disagree",
                       " Strongly disagree", " Refuse", " Don't know"),
       density = c(rep(-1, 5), rep(40, 2)), angle = c(rep(-45, 6), 45),
       fill = c(col.seq[1:5], rep(rgb(.31, .31, .31), 2)), horiz=T, xjust=0.5,
       x.intersp = 0.25, bty = "n")



## ----ITTresults_all_main2, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "none")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "none")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "none")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "none")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "none")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RR Versus Index"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1all <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1allplot <- combineplot.ITTend1all

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1allplot$Group)[levels(combineplot.ITTend1allplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1allplot$Group)[levels(combineplot.ITTend1allplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1allplot$Group)[levels(combineplot.ITTend1allplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "none")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "none")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "none")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "none")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "none")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RR Versus Index"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2all <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2allplot <- combineplot.ITTend2all

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2allplot$Group)[levels(combineplot.ITTend2allplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2allplot$Group)[levels(combineplot.ITTend2allplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2allplot$Group)[levels(combineplot.ITTend2allplot$Group)=="UCTONLY"] <- "UCT-TVET Control"



## ----BHtabs_ITTresults_all_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 7, fig.height = 4, out.width= ".9\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, results='asis'----

### Combine all the Fig. 5 outcomes
combineplot.ITTend1allplot$Outcome <- paste(combineplot.ITTend1allplot$Estimate2, "Endline 1", sep = " ")

combineplot.ITTend2allplot$Outcome <- paste(combineplot.ITTend1allplot$Estimate2, "Endline 2", sep = " ")

BHtab_F5.all <- rbind(combineplot.ITTend1allplot[combineplot.ITTend1allplot$Group %in% c("TVET", "UCT", "UCT-TVET"), 
                                                 c("Group", "Outcome", "Mean", "SE")],
                   combineplot.ITTend2allplot[combineplot.ITTend2allplot$Group %in% c("TVET", "UCT", "UCT-TVET"), 
                                                 c("Group", "Outcome", "Mean", "SE")])

### BH function that returns adjusted p-values
BHfunc <- function(tab){
  z <- tab$Mean / tab$SE
  p <- pnorm(abs(z), lower.tail = FALSE)
  p_bh <- p.adjust(p = p, method = "BH")
  t_stat <- abs(z)  
  
  BH <- data.frame(
                  `P-Value` = p,
                  `BH P-Value` = p_bh
                  )
  return(BH)  
}

### Restructure tables for BH

## Within estimates, across outcomes
BHtab_F5.TVET <- BHtab_F5.all[BHtab_F5.all$Group == "TVET",]
BHtab_F5.UCT <- BHtab_F5.all[BHtab_F5.all$Group == "UCT",]
BHtab_F5.UCTTVET <- BHtab_F5.all[BHtab_F5.all$Group == "UCT-TVET",]

# Calculate BH adjusted p-values 
BHtab_F5.TVET <- cbind(BHtab_F5.TVET, BHfunc(BHtab_F5.TVET))
BHtab_F5.UCT <- cbind(BHtab_F5.UCT, BHfunc(BHtab_F5.UCT))
BHtab_F5.UCTTVET <- cbind(BHtab_F5.UCTTVET, BHfunc(BHtab_F5.UCTTVET))

BHtab_F5.1 <- rbind(BHtab_F5.TVET, BHtab_F5.UCT, BHtab_F5.UCTTVET)

colnames(BHtab_F5.1) <- c("Estimate", "Outcome", 
                       "Effect size", "SE",
                       "p-value", "adjusted p-value")

## Within outcomes, across estimates
BHtab_F5.Endorse1 <- BHtab_F5.all[BHtab_F5.all$Outcome == "Endorse Endline 1",]
BHtab_F5.Endorse2 <- BHtab_F5.all[BHtab_F5.all$Outcome == "Endorse Endline 2",]
BHtab_F5.RRV1 <- BHtab_F5.all[BHtab_F5.all$Outcome == "RR Versus Index Endline 1",]
BHtab_F5.RRV2 <- BHtab_F5.all[BHtab_F5.all$Outcome == "RR Versus Index Endline 2",]

# Calculate BH adjusted p-values 
BHtab_F5.Endorse1 <- cbind(BHtab_F5.Endorse1, BHfunc(BHtab_F5.Endorse1))
BHtab_F5.Endorse2 <- cbind(BHtab_F5.Endorse2, BHfunc(BHtab_F5.Endorse2))
BHtab_F5.RRV1 <- cbind(BHtab_F5.RRV1, BHfunc(BHtab_F5.RRV1))
BHtab_F5.RRV2 <- cbind(BHtab_F5.RRV2, BHfunc(BHtab_F5.RRV2))

BHtab_F5.2 <- rbind(BHtab_F5.Endorse1, BHtab_F5.Endorse2, BHtab_F5.RRV1, BHtab_F5.RRV2)

colnames(BHtab_F5.1) <- c("Estimate", "Outcome", 
                       "Effect size", "SE",
                       "p-value", "adjusted p-value")

colnames(BHtab_F5.2) <- c("Estimate", "Outcome", 
                       "Effect size", "SE",
                       "p-value", "adjusted p-value")

### Print tables
print(xtable(BHtab_F5.1, 
             caption = "Adjusted p-values using Benjamini-Hochberg for 
             ITT Combatant Support Analysis (Fig. \\ref{fig:5_ITTresults_all_main} in the paper): 
             adjusting within each set of estimates, across outcomes.",
             label = "tab:BHtab_F5.1", 
             digits = 3,
             align = c("l", "|l", "l", "l", "l", "l", "l|")),
      hline.after = c(-1, 0, 4, 8, 12),
      include.rownames = F, 
      scalebox = 1,
      table.placement="H")

print(xtable(BHtab_F5.2, 
             caption = "Adjusted p-values using Benjamini-Hochberg for 
             ITT Combatant Support Analysis (Fig. \\ref{fig:5_ITTresults_all_main} in the paper): 
             adjusting within each set of outcomes, across estimates.",
             label = "tab:BHtab_F5.2", 
             digits = 3,
             align = c("l", "|l", "l", "l", "l", "l", "l|")),
      hline.after = c(-1, 0, 3, 6, 9, 12),
      include.rownames = F, 
      scalebox = 1,
      table.placement="H")



## ----ITTresults_vio_all2, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE----

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttEstimate2 <- c("Unfair State",
             "Defend Family",
             "Defend Assets"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Outcome <- VioAttEstimate2[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}


# Separate out each outcome (because different scale) and plot
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

VioAttplot2All <- VioAttplot


# ITT estimates, listwise deletion
VioBehQ <- c("viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehEstimate2 <- c("Dispute w/ Police",
             "Dispute w/ Neighbor",
             "Dispute w/ Leader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Outcome <- VioBehEstimate2[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}


# Separate out each outcome (because different scale) and plot
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

VioBehplot2All <- VioBehplot




## ----BHtabs_ITTresults_vio_all, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 7, fig.height = 4, out.width= ".9\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, results='asis'----

### Combine all the Fig. 6 outcomes
Vioplot2All <- rbind(VioAttplot2All, VioBehplot2All)

BHtab_F6.all <- Vioplot2All[Vioplot2All$Group %in% c("TVET", "UCT", "UCT-TVET"), 
                                                 c("Group", "Outcome", "Mean", "SE")]

### BH function that returns adjusted p-values
BHfunc <- function(tab){
  z <- tab$Mean / tab$SE
  p <- pnorm(abs(z), lower.tail = FALSE)
  p_bh <- p.adjust(p = p, method = "BH")
  t_stat <- abs(z)  
  
  BH <- data.frame(
                  `P-Value` = p,
                  `BH P-Value` = p_bh
                  )
  return(BH)  
}

### Restructure tables for BH

## Within estimates, across outcomes
BHtab_F6.TVET <- BHtab_F6.all[BHtab_F6.all$Group == "TVET",]
BHtab_F6.UCT <- BHtab_F6.all[BHtab_F6.all$Group == "UCT",]
BHtab_F6.UCTTVET <- BHtab_F6.all[BHtab_F6.all$Group == "UCT-TVET",]

# Calculate BH adjusted p-values 
BHtab_F6.TVET <- cbind(BHtab_F6.TVET, BHfunc(BHtab_F6.TVET))
BHtab_F6.UCT <- cbind(BHtab_F6.UCT, BHfunc(BHtab_F6.UCT))
BHtab_F6.UCTTVET <- cbind(BHtab_F6.UCTTVET, BHfunc(BHtab_F6.UCTTVET))

BHtab_F6.1 <- rbind(BHtab_F6.TVET, BHtab_F6.UCT, BHtab_F6.UCTTVET)

colnames(BHtab_F6.1) <- c("Estimate", "Outcome", 
                       "Effect size", "SE",
                       "p-value", "adjusted p-value")

## Within outcomes, across estimates
BHtab_F6.UnfairState <- BHtab_F6.all[BHtab_F6.all$Outcome == "Unfair State",]
BHtab_F6.DefendFamily <- BHtab_F6.all[BHtab_F6.all$Outcome == "Defend Family",]
BHtab_F6.DefendAssets <- BHtab_F6.all[BHtab_F6.all$Outcome == "Defend Assets",]
BHtab_F6.Police <- BHtab_F6.all[BHtab_F6.all$Outcome == "Dispute w/ Police",]
BHtab_F6.Neighbor <- BHtab_F6.all[BHtab_F6.all$Outcome == "Dispute w/ Neighbor",]
BHtab_F6.Leader <- BHtab_F6.all[BHtab_F6.all$Outcome == "Dispute w/ Leader",]

# Calculate BH adjusted p-values 
BHtab_F6.UnfairState <- cbind(BHtab_F6.UnfairState, BHfunc(BHtab_F6.UnfairState))
BHtab_F6.DefendFamily <- cbind(BHtab_F6.DefendFamily, BHfunc(BHtab_F6.DefendFamily))
BHtab_F6.DefendAssets <- cbind(BHtab_F6.DefendAssets, BHfunc(BHtab_F6.DefendAssets))
BHtab_F6.Police <- cbind(BHtab_F6.Police, BHfunc(BHtab_F6.Police))
BHtab_F6.Neighbor <- cbind(BHtab_F6.Neighbor, BHfunc(BHtab_F6.Neighbor))
BHtab_F6.Leader <- cbind(BHtab_F6.Leader, BHfunc(BHtab_F6.Leader))

BHtab_F6.2 <- rbind(BHtab_F6.UnfairState, 
                    BHtab_F6.DefendFamily, 
                    BHtab_F6.DefendAssets, 
                    BHtab_F6.Police, 
                    BHtab_F6.Neighbor, 
                    BHtab_F6.Leader)

colnames(BHtab_F6.2) <- c("Estimate", "Outcome", 
                       "Effect size", "SE",
                       "p-value", "adjusted p-value")

### Print tables
print(xtable(BHtab_F6.1, 
             caption = "Adjusted p-values using Benjamini-Hochberg for 
             ITT Violence Attitudes and Behaviors Analysis (Fig. \\ref{fig:6_ITTresults_vio_all} in the paper): 
             adjusting within each set of estimates, across outcomes.",
             label = "tab:BHtab_F6.1", 
             digits = 3,
             align = c("l", "|l", "l", "l", "l", "l", "l|")),
      hline.after = c(-1, 0, 6, 12, 18),
      include.rownames = F, 
      scalebox = 1,
      table.placement="H")

print(xtable(BHtab_F6.2, 
             caption = "Adjusted p-values using Benjamini-Hochberg for 
             ITT Violence Attitudes and Behaviors Analysis (Fig. \\ref{fig:6_ITTresults_vio_all} in the paper): 
             adjusting within each set of outcomes, across estimates.",
             label = "tab:BHtab_F6.2", 
             digits = 3,
             align = c("l", "|l", "l", "l", "l", "l", "l|")),
      hline.after = c(-1, 0, 3, 6, 9, 12, 15, 18),
      include.rownames = F, 
      scalebox = 1,
      table.placement="H")



## ----ITTresults_employment_all_components, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for all participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1all_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.3,.3) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1all_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-5,5) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1ALL <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2all_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.3,.3) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2all_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-5,5) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2ALL <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1all_econ1aplot, ITTend1all_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2all_econ1aplot, ITTend2all_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_assets_all_components, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for all participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1all_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.26,.26) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.4,.4) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.7,.5) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-1, 1) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-1, 1) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1ALL <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2all_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.26,.26) + ylab("Difference in landownership"),
             Assetsplotlist[[2]] + ylim(-.4,.4) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.7,.5) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-1, 1) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-1, 1) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2ALL <- Assetsplot

#plot
grid.arrange(ITTend1all_econ2plot, ITTend2all_econ2plot, nrow = 2)



## ----ITTresults_all_main_components, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of combatant support outcomes for all participants, with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "none")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "none")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "none")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "none")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "none")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1all <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1allplot <- combineplot.ITTend1all

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1allplot$Group)[levels(combineplot.ITTend1allplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1allplot$Group)[levels(combineplot.ITTend1allplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1allplot$Group)[levels(combineplot.ITTend1allplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1allplot <- ggplot(combineplot.ITTend1allplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.35,.35) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.005, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "none")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "none")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "none")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "none")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "none")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2all <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2allplot <- combineplot.ITTend2all

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2allplot$Group)[levels(combineplot.ITTend2allplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2allplot$Group)[levels(combineplot.ITTend2allplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2allplot$Group)[levels(combineplot.ITTend2allplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2allplot <- ggplot(combineplot.ITTend2allplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.35,.35) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1allplot, ITTend2allplot, ncol = 2)



## ----ITTresults_vio_all_components, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for all participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2All <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2Allplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.4,.4) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.005, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c("viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2All <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c("How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2Allplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.25,.25) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2Allplot, VioBeh2Allplot,
             nrow = 1,
             top = textGrob("Endline 2",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_all_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for all participants, with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1allplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1allplot$Group)[levels(RRplot.ITTend1allplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1allplot$Group)[levels(RRplot.ITTend1allplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1allplot$Group)[levels(RRplot.ITTend1allplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1allplot_RRplot <- ggplot(RRplot.ITTend1allplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.4,.42) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2allplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2allplot$Group)[levels(RRplot.ITTend2allplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2allplot$Group)[levels(RRplot.ITTend2allplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2allplot$Group)[levels(RRplot.ITTend2allplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2allplot_RRplot <- ggplot(RRplot.ITTend2allplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.4,.42) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1allplot_RRplot, ITTend2allplot_RRplot, nrow = 2)



## ----ITTresults_governance_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 1 on assessments of government performance and responsiveness as indices (left) and responsiveness disaggregated by levels of government with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
GovernanceQ <- c("natgovperform", #national government
           "locgovperform", #local government
           "govresponse", #goverment response
           "govresponsedistrictgovernor", #district governor
           "govresponsedistrictgovernment", #district govt
           "govresponsevillage", #village leaders
           "govresponsekabul" #Kabul govt
           )

Governanceplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(GovernanceQ)){
Dplot1 <- blocked.difffunc(data = investend,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = GovernanceQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = GovernanceQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = GovernanceQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = GovernanceQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = GovernanceQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- GovernanceQ[i]
Dplot$V7 <- i

Governanceplot <- rbind(Governanceplot, Dplot)

}

Governanceplot1All <- Governanceplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Governanceplot$Group)[levels(Governanceplot$Group)=="INT"] <- "UCT-TVET"
levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Governancelab <- c("National Gov\nperformance",
           "Local Gov\nperformance",
           "Gov\nresponsiveness",
           "District\nGovernor",
           "District\nGovernment",
           "Village\nLeaders",
           "Kabul"
           )

Governance1Allplot <- ggplot(Governanceplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks=GovernanceQ,
                      labels=Governancelab) +
  ylim(-.5,.7) +
  ylab("Difference in Assessment\n(1 very bad - 5 very good)") +
  xlab("") +
  ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  guides(colour=guide_legend(nrow=2)) + 
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.005, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=7),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white"),
        axis.text.x  = element_text(size=8)) 

Governance1Allplot



## ----ITTresults_natgovernance_all, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9.5, fig.height = 3.5, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 1 on assessments of national government performance across 10 sectors for all participants, with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
NatGovernanceQ <- c("natgoveducation", #education
           "natgovhealthcare", #healthcare
           "natgovjobs", #jobs
           "natgovroads", #roads
           "natgovcorruption", #fighting corruption
           "natgovsecurity", #security
           "natgovdisputes", #disputes
           "natgovelectricity", #electricity
           "natgovagriculture", #agriculture
           "natgovrefugee" #refugee resettlement
           )

NatGovernanceplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(NatGovernanceQ)){
Dplot1 <- blocked.difffunc(data = investend,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = NatGovernanceQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = NatGovernanceQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = NatGovernanceQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = NatGovernanceQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = NatGovernanceQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- NatGovernanceQ[i]
Dplot$V7 <- i

NatGovernanceplot <- rbind(NatGovernanceplot, Dplot)

}

NatGovernanceplot1All <- NatGovernanceplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(NatGovernanceplot$Group)[levels(NatGovernanceplot$Group)=="INT"] <- "UCT-TVET"
levels(NatGovernanceplot$Group)[levels(NatGovernanceplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(NatGovernanceplot$Group)[levels(NatGovernanceplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

NatGovernancelab <- c("Education",
           "Healthcare",
           "Job\nopportunities",
           "Roads",
           "Fighting\nCorruption",
           "Security",
           "Dispute\nresolution",
           "Electricity",
           "Agriculture",
           "Refugees"
           )

NatGovernance1Allplot <- ggplot(NatGovernanceplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=NatGovernanceQ,
                      labels=NatGovernancelab) +
  ylim(-.5,.9) +
  ylab("Difference in Assessment\n(1 very bad - 5 very good)") +
  xlab("National Government Performance") +
  ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white"),
        axis.text.x  = element_text(size=8)) 

NatGovernance1Allplot



## ----ITTresults_locgovernance_all, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9.5, fig.height = 3.5, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 1 on assessments of local government performance across 10 sectors, with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
LocGovernanceQ <- c("locgoveducation", #education
           "locgovhealthcare", #healthcare
           "locgovjobs", #jobs
           "locgovroads", #roads
           "locgovcorruption", #fighting corruption
           "locgovsecurity", #security
           "locgovdisputes", #disputes
           "locgovelectricity", #electricity
           "locgovagriculture", #agriculture
           "locgovrefugee" #refugee resettlement
           )

LocGovernanceplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(LocGovernanceQ)){
Dplot1 <- blocked.difffunc(data = investend,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = LocGovernanceQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = LocGovernanceQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = LocGovernanceQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = LocGovernanceQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = LocGovernanceQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- LocGovernanceQ[i]
Dplot$V7 <- i

LocGovernanceplot <- rbind(LocGovernanceplot, Dplot)

}

LocGovernanceplot1All <- LocGovernanceplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(LocGovernanceplot$Group)[levels(LocGovernanceplot$Group)=="INT"] <- "UCT-TVET"
levels(LocGovernanceplot$Group)[levels(LocGovernanceplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(LocGovernanceplot$Group)[levels(LocGovernanceplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

LocGovernancelab <- c("Education",
           "Healthcare",
           "Job\nopportunities",
           "Roads",
           "Fighting\nCorruption",
           "Security",
           "Dispute\nresolution",
           "Electricity",
           "Agriculture",
           "Refugees"
           )

LocGovernance1Allplot <- ggplot(LocGovernanceplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=LocGovernanceQ,
                      labels=LocGovernancelab) +
  ylim(-.5,.9) +
  ylab("Difference in Assessment\n(1 very bad - 5 very good)") +
  xlab("Local Government Performance") +
  ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

LocGovernance1Allplot




## ----ITTresults_governance_women, eval = FALSE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 1 on assessments of government performance and responsiveness as indices (left) and responsiveness disaggregated by levels of government for women, with 95\\% confidence intervals."----
## 
## ##### ENDLINE 1 ######
## # ITT estimates, listwise deletion
## GovernanceQ <- c("natgovperform", #national government
##            "locgovperform", #local government
##            "govresponse", #goverment response
##            "govresponsedistrictgovernor", #district governor
##            "govresponsedistrictgovernment", #district govt
##            "govresponsevillage", #village leaders
##            "govresponsekabul" #Kabul govt
##            )
## 
## Governanceplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))
## 
## for(i in 1: length(GovernanceQ)){
## Dplot1 <- blocked.difffunc(data = investend.female,
##                           block = "block",
##                           survey = "direct",
##                           treat = "tvet",
##                           direct.item = GovernanceQ[i])
## 
## Dplot2 <- blocked.difffunc(data = investend.uctsub.female,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uct",
##                           direct.item = GovernanceQ[i])
## 
## Dplot3 <- blocked.difffunc(data = investend.uctsub.female,
##                           block = "block",
##                           survey = "direct",
##                           treat = "int",
##                           direct.item = GovernanceQ[i])
## 
## Dplot4 <- blocked.difffunc(data = investend.uctsub.female,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uctcond",
##                           direct.item = GovernanceQ[i])
## 
## Dplot5 <- blocked.difffunc(data = investend.uctsub.female,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uctonly",
##                           direct.item = GovernanceQ[i])
## 
## Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
## 
## Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))
## 
## Dplot$Question <- GovernanceQ[i]
## Dplot$V7 <- i
## 
## Governanceplot <- rbind(Governanceplot, Dplot)
## 
## }
## 
## Governanceplot1women <- Governanceplot
## 
## # Separate out each outcome (because different scale) and plot
## pd <- position_dodge(0.5) # move them .05 to the left and right
## 
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="INT"] <- "UCT-TVET"
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTONLY"] <- "UCT-TVET Control"
## 
## group.colors <- c("red", "blue", "black", "black", "black")
## 
## Governancelab <- c("National Gov\nperformance",
##            "Local Gov\nperformance",
##            "Gov\nresponsiveness",
##            "District\nGovernor",
##            "District\nGovernment",
##            "Village\nLeaders",
##            "Kabul"
##            )
## 
## Governance1womenplot <- ggplot(Governanceplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean,
##                         shape=Group, group=Group, colour = Group)) +
##   geom_point(position=pd, size=3) +
##   geom_errorbar(aes(ymin = as.numeric(as.character(CIL)),
##                     ymax = as.numeric(as.character(CIU))),
##                 width = 0, size = .7, position = pd) +
##   geom_hline(aes(yintercept=0)) +
##   geom_vline(aes(xintercept = 3.5), lty = "dashed") +
##   scale_x_discrete(breaks=GovernanceQ,
##                       labels=Governancelab) +
##   ylim(-1.3,1.3) +
##   ylab("Difference in Assessment\n(1 very bad - 5 very good)") +
##   xlab("") +
##   ggtitle("Endline 1 - Women") +
##   scale_colour_manual(values=group.colors) +
##   guides(colour=guide_legend(nrow=2)) +
##   theme(panel.background = element_blank(),
##         legend.title = element_blank(),
##         panel.border = element_rect(colour = "gray", fill=NA, size=.8),
##         legend.justification = c(0, 1),
##         legend.position= c(0.005, 0.98),
##         legend.box = "horizontal",
##         legend.direction = "horizontal",
##         legend.text = element_text(size=7),
##         legend.key.size = unit(.8,"line"),
##         legend.key = element_rect(colour = "transparent", fill = "white"),
##         axis.text.x  = element_text(size=8))
## 
## Governance1womenplot
## 


## ----ITTresults_governance_men, eval = FALSE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 1 on assessments of government performance and responsiveness as indices (left) and responsiveness disaggregated by levels of government for men, with 95\\% confidence intervals."----
## 
## ##### ENDLINE 1 ######
## # ITT estimates, listwise deletion
## GovernanceQ <- c("natgovperform", #national government
##            "locgovperform", #local government
##            "govresponse", #goverment response
##            "govresponsedistrictgovernor", #district governor
##            "govresponsedistrictgovernment", #district govt
##            "govresponsevillage", #village leaders
##            "govresponsekabul" #Kabul govt
##            )
## 
## Governanceplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))
## 
## for(i in 1: length(GovernanceQ)){
## Dplot1 <- blocked.difffunc(data = investend.male,
##                           block = "block",
##                           survey = "direct",
##                           treat = "tvet",
##                           direct.item = GovernanceQ[i])
## 
## Dplot2 <- blocked.difffunc(data = investend.uctsub.male,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uct",
##                           direct.item = GovernanceQ[i])
## 
## Dplot3 <- blocked.difffunc(data = investend.uctsub.male,
##                           block = "block",
##                           survey = "direct",
##                           treat = "int",
##                           direct.item = GovernanceQ[i])
## 
## Dplot4 <- blocked.difffunc(data = investend.uctsub.male,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uctcond",
##                           direct.item = GovernanceQ[i])
## 
## Dplot5 <- blocked.difffunc(data = investend.uctsub.male,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uctonly",
##                           direct.item = GovernanceQ[i])
## 
## Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
## 
## Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))
## 
## Dplot$Question <- GovernanceQ[i]
## Dplot$V7 <- i
## 
## Governanceplot <- rbind(Governanceplot, Dplot)
## 
## }
## 
## Governanceplot1men <- Governanceplot
## 
## # Separate out each outcome (because different scale) and plot
## pd <- position_dodge(0.5) # move them .05 to the left and right
## 
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="INT"] <- "UCT-TVET"
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTONLY"] <- "UCT-TVET Control"
## 
## group.colors <- c("red", "blue", "black", "black", "black")
## 
## Governancelab <- c("National Gov\nperformance",
##            "Local Gov\nperformance",
##            "Gov\nresponsiveness",
##            "District\nGovernor",
##            "District\nGovernment",
##            "Village\nLeaders",
##            "Kabul"
##            )
## 
## Governance1menplot <- ggplot(Governanceplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean,
##                         shape=Group, group=Group, colour = Group)) +
##   geom_point(position=pd, size=3) +
##   geom_errorbar(aes(ymin = as.numeric(as.character(CIL)),
##                     ymax = as.numeric(as.character(CIU))),
##                 width = 0, size = .7, position = pd) +
##   geom_hline(aes(yintercept=0)) +
##   geom_vline(aes(xintercept = 3.5), lty = "dashed") +
##   scale_x_discrete(breaks=GovernanceQ,
##                       labels=Governancelab) +
##   ylim(-1,1) +
##   ylab("Difference in Assessment\n(1 very bad - 5 very good)") +
##   xlab("") +
##   ggtitle("Endline 1 - Men") +
##   scale_colour_manual(values=group.colors) +
##   guides(colour=guide_legend(nrow=2)) +
##   theme(panel.background = element_blank(),
##         legend.title = element_blank(),
##         panel.border = element_rect(colour = "gray", fill=NA, size=.8),
##         legend.justification = c(0, 1),
##         legend.position= c(0.005, 0.98),
##         legend.box = "horizontal",
##         legend.direction = "horizontal",
##         legend.text = element_text(size=7),
##         legend.key.size = unit(.8,"line"),
##         legend.key = element_rect(colour = "transparent", fill = "white"),
##         axis.text.x  = element_text(size=8))
## 
## Governance1menplot
## 


## ----ITTresults_governance_displaced, eval = FALSE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 1 on assessments of government performance and responsiveness as indices (left) and responsiveness disaggregated by levels of government for the displaced, with 95\\% confidence intervals."----
## 
## ##### ENDLINE 1 ######
## # ITT estimates, listwise deletion
## GovernanceQ <- c("natgovperform", #national government
##            "locgovperform", #local government
##            "govresponse", #goverment response
##            "govresponsedistrictgovernor", #district governor
##            "govresponsedistrictgovernment", #district govt
##            "govresponsevillage", #village leaders
##            "govresponsekabul" #Kabul govt
##            )
## 
## Governanceplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))
## 
## for(i in 1: length(GovernanceQ)){
## Dplot1 <- blocked.difffunc(data = investend.displaced,
##                           block = "block",
##                           survey = "direct",
##                           treat = "tvet",
##                           direct.item = GovernanceQ[i])
## 
## Dplot2 <- blocked.difffunc(data = investend.uctsub.displaced,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uct",
##                           direct.item = GovernanceQ[i])
## 
## Dplot3 <- blocked.difffunc(data = investend.uctsub.displaced,
##                           block = "block",
##                           survey = "direct",
##                           treat = "int",
##                           direct.item = GovernanceQ[i])
## 
## Dplot4 <- blocked.difffunc(data = investend.uctsub.displaced,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uctcond",
##                           direct.item = GovernanceQ[i])
## 
## Dplot5 <- blocked.difffunc(data = investend.uctsub.displaced,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uctonly",
##                           direct.item = GovernanceQ[i])
## 
## Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
## 
## Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))
## 
## Dplot$Question <- GovernanceQ[i]
## Dplot$V7 <- i
## 
## Governanceplot <- rbind(Governanceplot, Dplot)
## 
## }
## 
## Governanceplot1displaced <- Governanceplot
## 
## # Separate out each outcome (because different scale) and plot
## pd <- position_dodge(0.5) # move them .05 to the left and right
## 
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="INT"] <- "UCT-TVET"
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTONLY"] <- "UCT-TVET Control"
## 
## group.colors <- c("red", "blue", "black", "black", "black")
## 
## Governancelab <- c("National Gov\nperformance",
##            "Local Gov\nperformance",
##            "Gov\nresponsiveness",
##            "District\nGovernor",
##            "District\nGovernment",
##            "Village\nLeaders",
##            "Kabul"
##            )
## 
## Governance1displacedplot <- ggplot(Governanceplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean,
##                         shape=Group, group=Group, colour = Group)) +
##   geom_point(position=pd, size=3) +
##   geom_errorbar(aes(ymin = as.numeric(as.character(CIL)),
##                     ymax = as.numeric(as.character(CIU))),
##                 width = 0, size = .7, position = pd) +
##   geom_hline(aes(yintercept=0)) +
##   geom_vline(aes(xintercept = 3.5), lty = "dashed") +
##   scale_x_discrete(breaks=GovernanceQ,
##                       labels=Governancelab) +
##   ylim(-1,1) +
##   ylab("Difference in Assessment\n(1 very bad - 5 very good)") +
##   xlab("") +
##   ggtitle("Endline 1 - Displaced") +
##   scale_colour_manual(values=group.colors) +
##   guides(colour=guide_legend(nrow=2)) +
##   theme(panel.background = element_blank(),
##         legend.title = element_blank(),
##         panel.border = element_rect(colour = "gray", fill=NA, size=.8),
##         legend.justification = c(0, 1),
##         legend.position= c(0.005, 0.98),
##         legend.box = "horizontal",
##         legend.direction = "horizontal",
##         legend.text = element_text(size=7),
##         legend.key.size = unit(.8,"line"),
##         legend.key = element_rect(colour = "transparent", fill = "white"),
##         axis.text.x  = element_text(size=8))
## 
## Governance1displacedplot
## 


## ----ITTresults_governance_native, eval = FALSE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 1 on assessments of government performance and responsiveness as indices (left) and responsiveness disaggregated by levels of government for locals, with 95\\% confidence intervals."----
## 
## ##### ENDLINE 1 ######
## # ITT estimates, listwise deletion
## GovernanceQ <- c("natgovperform", #national government
##            "locgovperform", #local government
##            "govresponse", #goverment response
##            "govresponsedistrictgovernor", #district governor
##            "govresponsedistrictgovernment", #district govt
##            "govresponsevillage", #village leaders
##            "govresponsekabul" #Kabul govt
##            )
## 
## Governanceplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))
## 
## for(i in 1: length(GovernanceQ)){
## Dplot1 <- blocked.difffunc(data = investend.native,
##                           block = "block",
##                           survey = "direct",
##                           treat = "tvet",
##                           direct.item = GovernanceQ[i])
## 
## Dplot2 <- blocked.difffunc(data = investend.uctsub.native,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uct",
##                           direct.item = GovernanceQ[i])
## 
## Dplot3 <- blocked.difffunc(data = investend.uctsub.native,
##                           block = "block",
##                           survey = "direct",
##                           treat = "int",
##                           direct.item = GovernanceQ[i])
## 
## Dplot4 <- blocked.difffunc(data = investend.uctsub.native,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uctcond",
##                           direct.item = GovernanceQ[i])
## 
## Dplot5 <- blocked.difffunc(data = investend.uctsub.native,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uctonly",
##                           direct.item = GovernanceQ[i])
## 
## Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
## 
## Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))
## 
## Dplot$Question <- GovernanceQ[i]
## Dplot$V7 <- i
## 
## Governanceplot <- rbind(Governanceplot, Dplot)
## 
## }
## 
## Governanceplot1native <- Governanceplot
## 
## # Separate out each outcome (because different scale) and plot
## pd <- position_dodge(0.5) # move them .05 to the left and right
## 
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="INT"] <- "UCT-TVET"
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTONLY"] <- "UCT-TVET Control"
## 
## group.colors <- c("red", "blue", "black", "black", "black")
## 
## Governancelab <- c("National Gov\nperformance",
##            "Local Gov\nperformance",
##            "Gov\nresponsiveness",
##            "District\nGovernor",
##            "District\nGovernment",
##            "Village\nLeaders",
##            "Kabul"
##            )
## 
## Governance1nativeplot <- ggplot(Governanceplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean,
##                         shape=Group, group=Group, colour = Group)) +
##   geom_point(position=pd, size=3) +
##   geom_errorbar(aes(ymin = as.numeric(as.character(CIL)),
##                     ymax = as.numeric(as.character(CIU))),
##                 width = 0, size = .7, position = pd) +
##   geom_hline(aes(yintercept=0)) +
##   geom_vline(aes(xintercept = 3.5), lty = "dashed") +
##   scale_x_discrete(breaks=GovernanceQ,
##                       labels=Governancelab) +
##   ylim(-1,1) +
##   ylab("Difference in Assessment\n(1 very bad - 5 very good)") +
##   xlab("") +
##   ggtitle("Endline 1 - Locals") +
##   scale_colour_manual(values=group.colors) +
##   guides(colour=guide_legend(nrow=2)) +
##   theme(panel.background = element_blank(),
##         legend.title = element_blank(),
##         panel.border = element_rect(colour = "gray", fill=NA, size=.8),
##         legend.justification = c(0, 1),
##         legend.position= c(0.005, 0.98),
##         legend.box = "horizontal",
##         legend.direction = "horizontal",
##         legend.text = element_text(size=7),
##         legend.key.size = unit(.8,"line"),
##         legend.key = element_rect(colour = "transparent", fill = "white"),
##         axis.text.x  = element_text(size=8))
## 
## Governance1nativeplot
## 


## ----ITTresults_hetcalc, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.gender, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "female")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.gender, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "female")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.gender, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "female")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.gender,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "female")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.gender,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "female")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.female, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.female, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1women <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1womenplot <- combineplot.ITTend1women

# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.gender, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "female")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.gender, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "female")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.gender, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "female")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.gender,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "female")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.gender,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "female")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.female, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2women <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2womenplot <- combineplot.ITTend2women

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.gender, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "male")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.gender, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "male")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.gender, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "male")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.gender,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "male")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.gender,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "male")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.male, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.male, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1men <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1menplot <- combineplot.ITTend1men

##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.gender, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "male")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.gender, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "male")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.gender, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "male")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.gender,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "male")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.gender,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "male")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.male, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2men <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2menplot <- combineplot.ITTend2men

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.displacement, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "displaced")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.displacement, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "displaced")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.displacement, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "displaced")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.displacement,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "displaced")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.displacement,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "displaced")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.displaced, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1displaced <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1displacedplot <- combineplot.ITTend1displaced

##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.displacement, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "displaced")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.displacement, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "displaced")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.displacement, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "displaced")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.displacement,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "displaced")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.displacement,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "displaced")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.displaced, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2displaced <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2displacedplot <- combineplot.ITTend2displaced

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.displacement, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "native")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.displacement, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "native")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.displacement, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "native")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.displacement,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "native")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.displacement,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "native")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.native, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.native, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1native <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1nativeplot <- combineplot.ITTend1native

##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.displacement, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "native")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.displacement, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "native")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.displacement, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "native")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.displacement,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "native")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.displacement,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "native")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.native, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2native <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2nativeplot <- combineplot.ITTend2native



## ----ITTresults_employment_women, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for women, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend.female,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1women_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.6,.7) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1women_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1women <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2.female,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2women_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.6,.7) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2women_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2women <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1women_econ1aplot, ITTend1women_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 - Women",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2women_econ1aplot, ITTend2women_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 - Women",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_employment_men, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for men, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend.male,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1men_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.4,.4) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1men_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-5,5) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1men <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2.male,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2men_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.4,.4) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2men_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-5,5) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2men <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1men_econ1aplot, ITTend1men_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 - Men",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2men_econ1aplot, ITTend2men_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 - Men",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_assets_women, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for women, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend.female,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1women_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-1,1) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.7,.7) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-3, 3) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-3, 3) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 - Women",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1women <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2.female,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2women_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-1,1) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.7,.7) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-3, 3) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-3, 3) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 - Women",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2women <- Assetsplot

#plot
grid.arrange(ITTend1women_econ2plot, ITTend2women_econ2plot, nrow = 2)



## ----ITTresults_assets_men, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for men, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend.male,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1men_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.26,.26) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.4,.4) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.8,.8) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-1, 1) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-1.5, 1.5) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 - Men",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1men <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2.male,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2men_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.26,.26) + ylab("Difference in landownership"),
             Assetsplotlist[[2]] + ylim(-.4,.4) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.8,.8) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-1, 1) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-1.5, 1.5) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 - Men",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2men <- Assetsplot

#plot
grid.arrange(ITTend1men_econ2plot, ITTend2men_econ2plot, nrow = 2)



## ----ITTresults_women_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of main combatant support outcomes for women, with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.gender, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "female")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.gender, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "female")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.gender, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "female")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.gender,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "female")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.gender,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "female")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.female, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.female, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1women <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1womenplot <- combineplot.ITTend1women

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1womenplot$Group)[levels(combineplot.ITTend1womenplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1womenplot$Group)[levels(combineplot.ITTend1womenplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1womenplot$Group)[levels(combineplot.ITTend1womenplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1womenplot <- ggplot(combineplot.ITTend1womenplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.8,.8) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Women") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.gender, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "female")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.gender, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "female")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.gender, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "female")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.gender,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "female")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.gender,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "female")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.female, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2women <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2womenplot <- combineplot.ITTend2women

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2womenplot$Group)[levels(combineplot.ITTend2womenplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2womenplot$Group)[levels(combineplot.ITTend2womenplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2womenplot$Group)[levels(combineplot.ITTend2womenplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2womenplot <- ggplot(combineplot.ITTend2womenplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.8,.8) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Women") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1womenplot, ITTend2womenplot, ncol = 2)



## ----ITTresults_women_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for women, with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend.female,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub.female,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend.female, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub.female, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend.female, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub.female, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub.female, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1womenplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1womenplot$Group)[levels(RRplot.ITTend1womenplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1womenplot$Group)[levels(RRplot.ITTend1womenplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1womenplot$Group)[levels(RRplot.ITTend1womenplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1womenplot_RRplot <- ggplot(RRplot.ITTend1womenplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-1,1) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Women") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2.female,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2.female, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2.female, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub.female, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2womenplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2womenplot$Group)[levels(RRplot.ITTend2womenplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2womenplot$Group)[levels(RRplot.ITTend2womenplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2womenplot$Group)[levels(RRplot.ITTend2womenplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2womenplot_RRplot <- ggplot(RRplot.ITTend2womenplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-1,1) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Women") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1womenplot_RRplot, ITTend2womenplot_RRplot, nrow = 2)



## ----ITTresults_men_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of main combatant support outcomes for men, with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.gender, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "male")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.gender, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "male")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.gender, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "male")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.gender,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "male")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.gender,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "male")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.male, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.male, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1men <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1menplot <- combineplot.ITTend1men

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1menplot$Group)[levels(combineplot.ITTend1menplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1menplot$Group)[levels(combineplot.ITTend1menplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1menplot$Group)[levels(combineplot.ITTend1menplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1menplot <- ggplot(combineplot.ITTend1menplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Men") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.gender, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "male")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.gender, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "male")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.gender, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "male")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.gender,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "male")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.gender,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "male")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.male, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2men <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2menplot <- combineplot.ITTend2men

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2menplot$Group)[levels(combineplot.ITTend2menplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2menplot$Group)[levels(combineplot.ITTend2menplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2menplot$Group)[levels(combineplot.ITTend2menplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2menplot <- ggplot(combineplot.ITTend2menplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Men") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1menplot, ITTend2menplot, ncol = 2)



## ----ITTresults_men_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for men, with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend.male,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub.male,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend.male, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub.male, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend.male, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub.male, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub.male, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1menplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1menplot$Group)[levels(RRplot.ITTend1menplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1menplot$Group)[levels(RRplot.ITTend1menplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1menplot$Group)[levels(RRplot.ITTend1menplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1menplot_RRplot <- ggplot(RRplot.ITTend1menplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Men") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2.male,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2.male, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2.male, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2menplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2menplot$Group)[levels(RRplot.ITTend2menplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2menplot$Group)[levels(RRplot.ITTend2menplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2menplot$Group)[levels(RRplot.ITTend2menplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2menplot_RRplot <- ggplot(RRplot.ITTend2menplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Men") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1menplot_RRplot, ITTend2menplot_RRplot, nrow = 2)



## ----ITTresults_vio_women, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for women, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2.female,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2women <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2womenplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c(#"viousedfndproperty",
             "viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2.female,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.female,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2women <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c(#"Used Violence to Defend Property \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2womenplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.5,.5) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2womenplot, VioBeh2womenplot,
             nrow = 1,
             top = textGrob("Endline 2 - Women",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_vio_men, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for men, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2.male,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2men <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2menplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c(#"viousedfndproperty",
             "viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2.male,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.male,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2men <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c(#"Used Violence to Defend Property \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2menplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.5,.5) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2menplot, VioBeh2menplot,
             nrow = 1,
             top = textGrob("Endline 2 - Men",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_employment_displaced, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for the displaced, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1displaced_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.4,.4) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1displaced_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1displaced <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2displaced_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.4,.4) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2displaced_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2displaced <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1displaced_econ1aplot, ITTend1displaced_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 - Displaced",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2displaced_econ1aplot, ITTend2displaced_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 - Displaced",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_employment_native, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for locals, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend.native,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1native_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1native_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1native <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2.native,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2native_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2native_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2native <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1native_econ1aplot, ITTend1native_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 - Locals",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2native_econ1aplot, ITTend2native_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 - Locals",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_assets_displaced, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for the displaced, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1displaced_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-1,1) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-3, 3) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-3, 3) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 - Displaced",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1displaced <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2displaced_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-1,1) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-3, 3) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-3, 3) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 - Displaced",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2displaced <- Assetsplot

#plot
grid.arrange(ITTend1displaced_econ2plot, ITTend2displaced_econ2plot, nrow = 2)



## ----ITTresults_assets_native, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for locals, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend.native,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1native_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-1,1) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.7,.7) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-3, 3) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-3, 3) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 - Locals",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1native <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2.native,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2native_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-1,1) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.7,.7) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-3, 3) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-3, 3) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 - Locals",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2native <- Assetsplot

#plot
grid.arrange(ITTend1native_econ2plot, ITTend2native_econ2plot, nrow = 2)



## ----ITTresults_displaced_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of main combatant support outcomes for the displaced, with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.displacement, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "displaced")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.displacement, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "displaced")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.displacement, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "displaced")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.displacement,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "displaced")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.displacement,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "displaced")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.displaced, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1displaced <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1displacedplot <- combineplot.ITTend1displaced

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1displacedplot$Group)[levels(combineplot.ITTend1displacedplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1displacedplot$Group)[levels(combineplot.ITTend1displacedplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1displacedplot$Group)[levels(combineplot.ITTend1displacedplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1displacedplot <- ggplot(combineplot.ITTend1displacedplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Displaced") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.displacement, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "displaced")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.displacement, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "displaced")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.displacement, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "displaced")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.displacement,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "displaced")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.displacement,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "displaced")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.displaced, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2displaced <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2displacedplot <- combineplot.ITTend2displaced

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2displacedplot$Group)[levels(combineplot.ITTend2displacedplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2displacedplot$Group)[levels(combineplot.ITTend2displacedplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2displacedplot$Group)[levels(combineplot.ITTend2displacedplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2displacedplot <- ggplot(combineplot.ITTend2displacedplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Displaced") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1displacedplot, ITTend2displacedplot, ncol = 2)



## ----ITTresults_displaced_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for the displaced, with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend.displaced,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub.displaced,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend.displaced, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend.displaced, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub.displaced, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1displacedplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1displacedplot$Group)[levels(RRplot.ITTend1displacedplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1displacedplot$Group)[levels(RRplot.ITTend1displacedplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1displacedplot$Group)[levels(RRplot.ITTend1displacedplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1displacedplot_RRplot <- ggplot(RRplot.ITTend1displacedplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-1,1) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Displaced") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2.displaced,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2.displaced, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2.displaced, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub.displaced, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2displacedplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2displacedplot$Group)[levels(RRplot.ITTend2displacedplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2displacedplot$Group)[levels(RRplot.ITTend2displacedplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2displacedplot$Group)[levels(RRplot.ITTend2displacedplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2displacedplot_RRplot <- ggplot(RRplot.ITTend2displacedplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-1,1) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Displaced") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1displacedplot_RRplot, ITTend2displacedplot_RRplot, nrow = 2)



## ----ITTresults_native_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of main combatant support outcomes for locals, with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.displacement, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "native")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.displacement, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "native")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.displacement, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "native")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.displacement,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "native")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.displacement,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "native")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.native, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.native, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1native <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1nativeplot <- combineplot.ITTend1native

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1nativeplot$Group)[levels(combineplot.ITTend1nativeplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1nativeplot$Group)[levels(combineplot.ITTend1nativeplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1nativeplot$Group)[levels(combineplot.ITTend1nativeplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1nativeplot <- ggplot(combineplot.ITTend1nativeplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Locals") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.displacement, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "native")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.displacement, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "native")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.displacement, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "native")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.displacement,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "native")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.displacement,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "native")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.native, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2native <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2nativeplot <- combineplot.ITTend2native

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2nativeplot$Group)[levels(combineplot.ITTend2nativeplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2nativeplot$Group)[levels(combineplot.ITTend2nativeplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2nativeplot$Group)[levels(combineplot.ITTend2nativeplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2nativeplot <- ggplot(combineplot.ITTend2nativeplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Locals") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1nativeplot, ITTend2nativeplot, ncol = 2)



## ----ITTresults_native_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for locals, with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend.native,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub.native,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend.native, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub.native, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend.native, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub.native, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub.native, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1nativeplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1nativeplot$Group)[levels(RRplot.ITTend1nativeplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1nativeplot$Group)[levels(RRplot.ITTend1nativeplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1nativeplot$Group)[levels(RRplot.ITTend1nativeplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1nativeplot_RRplot <- ggplot(RRplot.ITTend1nativeplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-1,1) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Locals") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2.native,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2.native, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2.native, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub.native, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2nativeplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2nativeplot$Group)[levels(RRplot.ITTend2nativeplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2nativeplot$Group)[levels(RRplot.ITTend2nativeplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2nativeplot$Group)[levels(RRplot.ITTend2nativeplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2nativeplot_RRplot <- ggplot(RRplot.ITTend2nativeplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-1,1) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Locals") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1nativeplot_RRplot, ITTend2nativeplot_RRplot, nrow = 2)



## ----ITTresults_vio_displaced, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for the displaced, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2displaced <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2displacedplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c(#"viousedfndproperty",
             "viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.displaced,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2displaced <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c(#"Used Violence to Defend Property \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2displacedplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.5,.5) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2displacedplot, VioBeh2displacedplot,
             nrow = 1,
             top = textGrob("Endline 2 - Displaced",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_vio_native, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for locals, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2.native,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2native <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2nativeplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c(#"viousedfndproperty",
             "viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2.native,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.native,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2native <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c(#"Used Violence to Defend Property \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2nativeplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.5,.5) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2nativeplot, VioBeh2nativeplot,
             nrow = 1,
             top = textGrob("Endline 2 - Locals",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_employment_younger, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for younger participants (less than or equal to 18 years old), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend.younger,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1younger_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1younger_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1younger <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2.younger,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2younger_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2younger_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2younger <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1younger_econ1aplot, ITTend1younger_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 - Younger",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2younger_econ1aplot, ITTend2younger_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 - Younger",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_employment_older, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for older participants (older than 18 years), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend.older,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1older_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1older_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1older <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2.older,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2older_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2older_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2older <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1older_econ1aplot, ITTend1older_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 - Older",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2older_econ1aplot, ITTend2older_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 - Older",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_assets_younger, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for younger participants (less than or equal to 18 years old), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend.younger,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1younger_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 - Younger",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1younger <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2.younger,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2younger_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 - Younger",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2younger <- Assetsplot

#plot
grid.arrange(ITTend1younger_econ2plot, ITTend2younger_econ2plot, nrow = 2)



## ----ITTresults_assets_older, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for older participants (older than 18 years), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend.older,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1older_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 - Older",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1older <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2.older,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2older_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 - Older",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2older <- Assetsplot

#plot
grid.arrange(ITTend1older_econ2plot, ITTend2older_econ2plot, nrow = 2)



## ----ITTresults_younger_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of main combatant support outcomes for younger participants (less than or equal to 18 years old), with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.age, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "younger")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.age, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "younger")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.age, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "younger")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.age,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "younger")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.age,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "younger")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.younger, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1younger <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1youngerplot <- combineplot.ITTend1younger

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1youngerplot$Group)[levels(combineplot.ITTend1youngerplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1youngerplot$Group)[levels(combineplot.ITTend1youngerplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1youngerplot$Group)[levels(combineplot.ITTend1youngerplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1youngerplot <- ggplot(combineplot.ITTend1youngerplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Younger") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.age, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "younger")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.age, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "younger")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.age, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "younger")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.age,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "younger")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.age,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "younger")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.younger, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2younger <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2youngerplot <- combineplot.ITTend2younger

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2youngerplot$Group)[levels(combineplot.ITTend2youngerplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2youngerplot$Group)[levels(combineplot.ITTend2youngerplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2youngerplot$Group)[levels(combineplot.ITTend2youngerplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2youngerplot <- ggplot(combineplot.ITTend2youngerplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Younger") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1youngerplot, ITTend2youngerplot, ncol = 2)



## ----ITTresults_younger_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for younger participants (less than or equal to 18 years old), with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend.younger,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub.younger,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend.younger, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend.younger, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub.younger, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1youngerplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1youngerplot$Group)[levels(RRplot.ITTend1youngerplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1youngerplot$Group)[levels(RRplot.ITTend1youngerplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1youngerplot$Group)[levels(RRplot.ITTend1youngerplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1youngerplot_RRplot <- ggplot(RRplot.ITTend1youngerplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Younger") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2.younger,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2.younger, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2.younger, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub.younger, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2youngerplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2youngerplot$Group)[levels(RRplot.ITTend2youngerplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2youngerplot$Group)[levels(RRplot.ITTend2youngerplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2youngerplot$Group)[levels(RRplot.ITTend2youngerplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2youngerplot_RRplot <- ggplot(RRplot.ITTend2youngerplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Younger") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1youngerplot_RRplot, ITTend2youngerplot_RRplot, nrow = 2)



## ----ITTresults_older_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of main combatant support outcomes for older participants (older than 18 years), with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.age, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "older")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.age, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "older")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.age, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "older")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.age,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "older")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.age,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "older")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.older, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.older, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.older, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.older, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.older, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1older <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1olderplot <- combineplot.ITTend1older

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1olderplot$Group)[levels(combineplot.ITTend1olderplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1olderplot$Group)[levels(combineplot.ITTend1olderplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1olderplot$Group)[levels(combineplot.ITTend1olderplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1olderplot <- ggplot(combineplot.ITTend1olderplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Older") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.age, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "older")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.age, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "older")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.age, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "older")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.age,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "older")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.age,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "older")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.older, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2older <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2olderplot <- combineplot.ITTend2older

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2olderplot$Group)[levels(combineplot.ITTend2olderplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2olderplot$Group)[levels(combineplot.ITTend2olderplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2olderplot$Group)[levels(combineplot.ITTend2olderplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2olderplot <- ggplot(combineplot.ITTend2olderplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Older") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1olderplot, ITTend2olderplot, ncol = 2)



## ----ITTresults_older_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for older participants (older than 18 years), with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend.older,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub.older,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend.older, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub.older, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub.older, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub.older, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub.older, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend.older, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub.older, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub.older, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub.older, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub.older, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1olderplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1olderplot$Group)[levels(RRplot.ITTend1olderplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1olderplot$Group)[levels(RRplot.ITTend1olderplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1olderplot$Group)[levels(RRplot.ITTend1olderplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1olderplot_RRplot <- ggplot(RRplot.ITTend1olderplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Older") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2.older,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2.older, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2.older, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub.older, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2olderplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2olderplot$Group)[levels(RRplot.ITTend2olderplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2olderplot$Group)[levels(RRplot.ITTend2olderplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2olderplot$Group)[levels(RRplot.ITTend2olderplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2olderplot_RRplot <- ggplot(RRplot.ITTend2olderplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Older") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1olderplot_RRplot, ITTend2olderplot_RRplot, nrow = 2)



## ----ITTresults_vio_younger, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for younger participants (less than or equal to 18 years old), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2.younger,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2younger <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2youngerplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c(#"viousedfndproperty",
             "viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2.younger,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.younger,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2younger <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c(#"Used Violence to Defend Property \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2youngerplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.5,.5) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2youngerplot, VioBeh2youngerplot,
             nrow = 1,
             top = textGrob("Endline 2 - Younger",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_vio_older, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for older participants (older than 18 years), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2.older,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2older <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2olderplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c(#"viousedfndproperty",
             "viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2.older,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.older,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2older <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c(#"Used Violence to Defend Property \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2olderplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.5,.5) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2olderplot, VioBeh2olderplot,
             nrow = 1,
             top = textGrob("Endline 2 - Older",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_employment_moreedu, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for more educated participants (greater than or equal to 9 years of formal education), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1moreedu_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1moreedu_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1moreedu <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2moreedu_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2moreedu_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2moreedu <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1moreedu_econ1aplot, ITTend1moreedu_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 - More Educated",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2moreedu_econ1aplot, ITTend2moreedu_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 - More Educated",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_employment_lessedu, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for less educated participants (less than 9 years of formal education), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1lessedu_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1lessedu_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1lessedu <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2lessedu_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2lessedu_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2lessedu <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1lessedu_econ1aplot, ITTend1lessedu_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 - Less Educated",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2lessedu_econ1aplot, ITTend2lessedu_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 - Less Educated",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_assets_moreedu, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for more educated participants (greater than or equal to 9 years of formal education), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1moreedu_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 - More Educated",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1moreedu <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2moreedu_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 - More Educated",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2moreedu <- Assetsplot

#plot
grid.arrange(ITTend1moreedu_econ2plot, ITTend2moreedu_econ2plot, nrow = 2)



## ----ITTresults_assets_lessedu, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for less educated participants (less than 9 years of formal education), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1lessedu_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 - Less Educated",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1lessedu <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2lessedu_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 - Less Educated",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2lessedu <- Assetsplot

#plot
grid.arrange(ITTend1lessedu_econ2plot, ITTend2lessedu_econ2plot, nrow = 2)



## ----ITTresults_moreedu_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of main combatant support outcomes for more educated participants (greater than or equal to 9 years of formal education), with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.edu, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "moreedu")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.edu, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "moreedu")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.edu, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "moreedu")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.edu,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "moreedu")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.edu,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "moreedu")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.moreedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1moreedu <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1moreeduplot <- combineplot.ITTend1moreedu

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1moreeduplot$Group)[levels(combineplot.ITTend1moreeduplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1moreeduplot$Group)[levels(combineplot.ITTend1moreeduplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1moreeduplot$Group)[levels(combineplot.ITTend1moreeduplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1moreeduplot <- ggplot(combineplot.ITTend1moreeduplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - More Educated") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.edu, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "moreedu")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.edu, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "moreedu")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.edu, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "moreedu")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.edu,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "moreedu")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.edu,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "moreedu")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.moreedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2moreedu <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2moreeduplot <- combineplot.ITTend2moreedu

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2moreeduplot$Group)[levels(combineplot.ITTend2moreeduplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2moreeduplot$Group)[levels(combineplot.ITTend2moreeduplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2moreeduplot$Group)[levels(combineplot.ITTend2moreeduplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2moreeduplot <- ggplot(combineplot.ITTend2moreeduplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - More Educated") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1moreeduplot, ITTend2moreeduplot, ncol = 2)



## ----ITTresults_moreedu_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for more educated participants (greater than or equal to 9 years of formal education), with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend.moreedu,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub.moreedu,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend.moreedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend.moreedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub.moreedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1moreeduplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1moreeduplot$Group)[levels(RRplot.ITTend1moreeduplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1moreeduplot$Group)[levels(RRplot.ITTend1moreeduplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1moreeduplot$Group)[levels(RRplot.ITTend1moreeduplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1moreeduplot_RRplot <- ggplot(RRplot.ITTend1moreeduplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - More Educated") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2.moreedu,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2.moreedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2.moreedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub.moreedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2moreeduplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2moreeduplot$Group)[levels(RRplot.ITTend2moreeduplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2moreeduplot$Group)[levels(RRplot.ITTend2moreeduplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2moreeduplot$Group)[levels(RRplot.ITTend2moreeduplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2moreeduplot_RRplot <- ggplot(RRplot.ITTend2moreeduplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - More Educated") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1moreeduplot_RRplot, ITTend2moreeduplot_RRplot, nrow = 2)



## ----ITTresults_lessedu_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of main combatant support outcomes for less educated participants (less than 9 years of formal education), with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.edu, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "lessedu")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.edu, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "lessedu")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.edu, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "lessedu")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.edu,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "lessedu")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.edu,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "lessedu")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.lessedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1lessedu <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1lesseduplot <- combineplot.ITTend1lessedu

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1lesseduplot$Group)[levels(combineplot.ITTend1lesseduplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1lesseduplot$Group)[levels(combineplot.ITTend1lesseduplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1lesseduplot$Group)[levels(combineplot.ITTend1lesseduplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1lesseduplot <- ggplot(combineplot.ITTend1lesseduplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Less Educated") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.edu, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "lessedu")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.edu, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "lessedu")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.edu, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "lessedu")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.edu,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "lessedu")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.edu,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "lessedu")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.lessedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2lessedu <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2lesseduplot <- combineplot.ITTend2lessedu

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2lesseduplot$Group)[levels(combineplot.ITTend2lesseduplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2lesseduplot$Group)[levels(combineplot.ITTend2lesseduplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2lesseduplot$Group)[levels(combineplot.ITTend2lesseduplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2lesseduplot <- ggplot(combineplot.ITTend2lesseduplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Less Educated") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1lesseduplot, ITTend2lesseduplot, ncol = 2)



## ----ITTresults_lessedu_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for less educated participants (less than 9 years of formal education), with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend.lessedu,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub.lessedu,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend.lessedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend.lessedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub.lessedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1lesseduplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1lesseduplot$Group)[levels(RRplot.ITTend1lesseduplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1lesseduplot$Group)[levels(RRplot.ITTend1lesseduplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1lesseduplot$Group)[levels(RRplot.ITTend1lesseduplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1lesseduplot_RRplot <- ggplot(RRplot.ITTend1lesseduplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.9,.9) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - Less Educated") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2.lessedu,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2.lessedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2.lessedu, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub.lessedu, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2lesseduplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2lesseduplot$Group)[levels(RRplot.ITTend2lesseduplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2lesseduplot$Group)[levels(RRplot.ITTend2lesseduplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2lesseduplot$Group)[levels(RRplot.ITTend2lesseduplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2lesseduplot_RRplot <- ggplot(RRplot.ITTend2lesseduplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.9,.9) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - Less Educated") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1lesseduplot_RRplot, ITTend2lesseduplot_RRplot, nrow = 2)



## ----ITTresults_vio_moreedu, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for more educated participants (greater than or equal to 9 years of formal education), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2moreedu <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2moreeduplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c(#"viousedfndproperty",
             "viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.moreedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2moreedu <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c(#"Used Violence to Defend Property \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2moreeduplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.5,.5) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2moreeduplot, VioBeh2moreeduplot,
             nrow = 1,
             top = textGrob("Endline 2 - More Educated",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_vio_lessedu, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for less educated participants (less than 9 years of formal education), with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2lessedu <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2lesseduplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c(#"viousedfndproperty",
             "viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.lessedu,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2lessedu <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c(#"Used Violence to Defend Property \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2lesseduplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.5,.5) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2lesseduplot, VioBeh2lesseduplot,
             nrow = 1,
             top = textGrob("Endline 2 - Less Educated",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_employment_3mos, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for TVET 3 month participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1TVET3mos_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1TVET3mos_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1TVET3mos <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2TVET3mos_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2TVET3mos_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2TVET3mos <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1TVET3mos_econ1aplot, ITTend1TVET3mos_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 - TVET 3 Months",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2TVET3mos_econ1aplot, ITTend2TVET3mos_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 - TVET 3 Months",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_employment_6mos, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for TVET 6 month participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1TVET6mos_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1TVET6mos_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1TVET6mos <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc(data = investend2.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2TVET6mos_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.5,.5) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2TVET6mos_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-10,10) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2TVET6mos <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1TVET6mos_econ1aplot, ITTend1TVET6mos_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 - TVET 6 Months",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2TVET6mos_econ1aplot, ITTend2TVET6mos_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 - TVET 6 Months",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_assets_3mos, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for TVET 3 month participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1TVET3mos_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 - TVET 3 Months",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1TVET3mos <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2TVET3mos_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 - TVET 3 Months",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2TVET3mos <- Assetsplot

#plot
grid.arrange(ITTend1TVET3mos_econ2plot, ITTend2TVET3mos_econ2plot, nrow = 2)



## ----ITTresults_assets_6mos, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for TVET 6 month participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1TVET6mos_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 - TVET 6 Months",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1TVET6mos <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc(data = investend2.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2TVET6mos_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.6,.6) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.6,.6) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-1,1) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-2, 2) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-2, 2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 - TVET 6 Months",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2TVET6mos <- Assetsplot

#plot
grid.arrange(ITTend1TVET6mos_econ2plot, ITTend2TVET6mos_econ2plot, nrow = 2)



## ----ITTresults_3mos_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of main combatant support outcomes for TVET 3 month participants, with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.courseduration, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "TVET3mos")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.courseduration, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "TVET3mos")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.courseduration, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "TVET3mos")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.courseduration,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "TVET3mos")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.courseduration,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "TVET3mos")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.TVET3mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1TVET3mos <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1TVET3mosplot <- combineplot.ITTend1TVET3mos

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1TVET3mosplot$Group)[levels(combineplot.ITTend1TVET3mosplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1TVET3mosplot$Group)[levels(combineplot.ITTend1TVET3mosplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1TVET3mosplot$Group)[levels(combineplot.ITTend1TVET3mosplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1TVET3mosplot <- ggplot(combineplot.ITTend1TVET3mosplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - TVET 3 Months") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.courseduration, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "TVET3mos")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.courseduration, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "TVET3mos")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.courseduration, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "TVET3mos")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.courseduration,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "TVET3mos")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.courseduration,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "TVET3mos")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.TVET3mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2TVET3mos <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2TVET3mosplot <- combineplot.ITTend2TVET3mos

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2TVET3mosplot$Group)[levels(combineplot.ITTend2TVET3mosplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2TVET3mosplot$Group)[levels(combineplot.ITTend2TVET3mosplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2TVET3mosplot$Group)[levels(combineplot.ITTend2TVET3mosplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2TVET3mosplot <- ggplot(combineplot.ITTend2TVET3mosplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - TVET 3 Months") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1TVET3mosplot, ITTend2TVET3mosplot, ncol = 2)



## ----ITTresults_3mos_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for TVET 3 month participants, with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend.TVET3mos,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub.TVET3mos,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend.TVET3mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend.TVET3mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1TVET3mosplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1TVET3mosplot$Group)[levels(RRplot.ITTend1TVET3mosplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1TVET3mosplot$Group)[levels(RRplot.ITTend1TVET3mosplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1TVET3mosplot$Group)[levels(RRplot.ITTend1TVET3mosplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1TVET3mosplot_RRplot <- ggplot(RRplot.ITTend1TVET3mosplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - TVET 3 Months") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2.TVET3mos,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2.TVET3mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2.TVET3mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET3mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2TVET3mosplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2TVET3mosplot$Group)[levels(RRplot.ITTend2TVET3mosplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2TVET3mosplot$Group)[levels(RRplot.ITTend2TVET3mosplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2TVET3mosplot$Group)[levels(RRplot.ITTend2TVET3mosplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2TVET3mosplot_RRplot <- ggplot(RRplot.ITTend2TVET3mosplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - TVET 3 Months") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1TVET3mosplot_RRplot, ITTend2TVET3mosplot_RRplot, nrow = 2)



## ----ITTresults_6mos_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of main combatant support outcomes for TVET 6 month participants, with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end.tvet.fit.courseduration, 
                              data = investend, 
                              treat = "tvet", 
                              sub = "TVET6mos")

Dplot2 <- endorsefit.difffunc(fit = endorse.end.uct.fit.courseduration, 
                              data = investend.uctsub, 
                              treat = "uct", 
                              sub = "TVET6mos")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end.int.fit.courseduration, 
                              data = investend.uctsub, 
                              treat = "int", 
                              sub = "TVET6mos")

Dplot4 <- endorsefit.difffunc(fit = endorse.end.uctcond.fit.courseduration,
                            data = investend.uctcondsub, 
                            treat = "uctcond",
                            sub = "TVET6mos")

Dplot5 <- endorsefit.difffunc(fit = endorse.end.uctonly.fit.courseduration,
                            data = investend.uctonlysub, 
                            treat = "uctonly",
                            sub = "TVET6mos")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend.TVET6mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1TVET6mos <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1TVET6mosplot <- combineplot.ITTend1TVET6mos

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1TVET6mosplot$Group)[levels(combineplot.ITTend1TVET6mosplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1TVET6mosplot$Group)[levels(combineplot.ITTend1TVET6mosplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1TVET6mosplot$Group)[levels(combineplot.ITTend1TVET6mosplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1TVET6mosplot <- ggplot(combineplot.ITTend1TVET6mosplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - TVET 6 Months") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc(fit = endorse.end2.tvet.fit.courseduration, 
                              data = investend2, 
                              treat = "tvet", 
                              sub = "TVET6mos")

Dplot2 <- endorsefit.difffunc(fit = endorse.end2.uct.fit.courseduration, 
                              data = investend2.uctsub, 
                              treat = "uct", 
                              sub = "TVET6mos")

Dplot3 <- endorsefit.difffunc.int(fit = endorse.end2.int.fit.courseduration, 
                              data = investend2.uctsub, 
                              treat = "int", 
                              sub = "TVET6mos")

Dplot4 <- endorsefit.difffunc(fit = endorse.end2.uctcond.fit.courseduration,
                            data = investend2.uctcondsub, 
                            treat = "uctcond",
                            sub = "TVET6mos")

Dplot5 <- endorsefit.difffunc(fit = endorse.end2.uctonly.fit.courseduration,
                            data = investend2.uctonlysub, 
                            treat = "uctonly",
                            sub = "TVET6mos")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus(data = investend2.TVET6mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2TVET6mos <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2TVET6mosplot <- combineplot.ITTend2TVET6mos

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2TVET6mosplot$Group)[levels(combineplot.ITTend2TVET6mosplot$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2TVET6mosplot$Group)[levels(combineplot.ITTend2TVET6mosplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2TVET6mosplot$Group)[levels(combineplot.ITTend2TVET6mosplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2TVET6mosplot <- ggplot(combineplot.ITTend2TVET6mosplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.7,.7) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - TVET 6 Months") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1TVET6mosplot, ITTend2TVET6mosplot, ncol = 2)



## ----ITTresults_6mos_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for TVET 6 month participants, with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend.TVET6mos,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend.uctsub.TVET6mos,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend.TVET6mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend.TVET6mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1TVET6mosplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1TVET6mosplot$Group)[levels(RRplot.ITTend1TVET6mosplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1TVET6mosplot$Group)[levels(RRplot.ITTend1TVET6mosplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1TVET6mosplot$Group)[levels(RRplot.ITTend1TVET6mosplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1TVET6mosplot_RRplot <- ggplot(RRplot.ITTend1TVET6mosplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.8,.8) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 - TVET 6 Months") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc(data = investend2.TVET6mos,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex(data = investend2.TVET6mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex(data = investend2.TVET6mos, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex(data = investend2.uctsub.TVET6mos, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2TVET6mosplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2TVET6mosplot$Group)[levels(RRplot.ITTend2TVET6mosplot$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2TVET6mosplot$Group)[levels(RRplot.ITTend2TVET6mosplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2TVET6mosplot$Group)[levels(RRplot.ITTend2TVET6mosplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2TVET6mosplot_RRplot <- ggplot(RRplot.ITTend2TVET6mosplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.8,.8) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 - TVET 6 Months") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1TVET6mosplot_RRplot, ITTend2TVET6mosplot_RRplot, nrow = 2)



## ----ITTresults_vio_3mos, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for TVET 3 month participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2TVET3mos <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2TVET3mosplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c(#"viousedfndproperty",
             "viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.TVET3mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2TVET3mos <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c(#"Used Violence to Defend Property \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2TVET3mosplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.5,.5) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2TVET3mosplot, VioBeh2TVET3mosplot,
             nrow = 1,
             top = textGrob("Endline 2 - TVET 3 Months",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_vio_6mos, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for TVET 6 month participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc(data = investend2.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2TVET6mos <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2TVET6mosplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.5,.5) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.002, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c(#"viousedfndproperty",
             "viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc(data = investend2.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc(data = investend2.uctsub.TVET6mos,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2TVET6mos <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c(#"Used Violence to Defend Property \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2TVET6mosplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.5,.5) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2TVET6mosplot, VioBeh2TVET6mosplot,
             nrow = 1,
             top = textGrob("Endline 2 - TVET 6 Months",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_employment_all.mi, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis using multiple imputation of employment outcomes for all participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc.mi(data = investendmi,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")


ITTend1all_econ1aplot.mi <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.3,.3) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


ITTend1all_econ1bplot.mi <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-5,5) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1ALL.mi <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){
Dplot1 <- blocked.difffunc.mi(data = investend2mi,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = EmploymentQ[i])

Dplot2 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = EmploymentQ[i])

Dplot3 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = EmploymentQ[i])

Dplot4 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = EmploymentQ[i])

Dplot5 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = EmploymentQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond


Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- EmploymentQ[i]
Dplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Employmentplot$Group)[levels(Employmentplot$Group)=="INT"] <- "UCT-TVET"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Employmentplot$Group)[levels(Employmentplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2all_econ1aplot.mi <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.3,.3) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 


ITTend2all_econ1bplot.mi <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-5,5) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2ALL.mi <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(ITTend1all_econ1aplot.mi, ITTend1all_econ1bplot.mi), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1 (Multiple Imputation)",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(ITTend2all_econ1aplot.mi, ITTend2all_econ1bplot.mi), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2 (Multiple Imputation)",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----ITTresults_assets_all.mi, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis using multiple imputation of asset outcomes for all participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc.mi(data = investendmi,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend1all_econ2plot.mi <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.26,.26) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.4,.4) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.7,.5) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-1, 1) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-1.2, 1.2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1 (Multiple Imputation)",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1ALL.mi <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){
Dplot1 <- blocked.difffunc.mi(data = investend2mi,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = AssetsQ[i])

Dplot2 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = AssetsQ[i])

Dplot3 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = AssetsQ[i])

Dplot4 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = AssetsQ[i])

Dplot5 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = AssetsQ[i])


Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- AssetsQ[i]
Dplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Dplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(Assetsplot$Group)[levels(Assetsplot$Group)=="INT"] <- "UCT-TVET"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(Assetsplot$Group)[levels(Assetsplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

ITTend2all_econ2plot.mi <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.26,.26) + ylab("Difference in landownership"),
             Assetsplotlist[[2]] + ylim(-.4,.4) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.7,.5) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-1, 1) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-1.2, 1.2) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2 (Multiple Imputation)",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2ALL.mi <- Assetsplot

#plot
grid.arrange(ITTend1all_econ2plot.mi, ITTend2all_econ2plot.mi, nrow = 2)



## ----ITTresults_all_main.mi, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos='H', fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of combatant support outcomes using multiple imputation for all participants, with 95\\% confidence intervals."----

##### ENDLINE 1 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc.mi(fit = endorse.end.tvet.fit.mi, 
                              data = investendmi, 
                              treat = "tvet", 
                              sub = "none")

Dplot2 <- endorsefit.difffunc.mi(fit = endorse.end.uct.fit.mi, 
                              data = investend.uctsubmi, 
                              treat = "uct", 
                              sub = "none")

Dplot3 <- endorsefit.difffunc.int.mi(fit = endorse.end.int.fit.mi, 
                              data = investend.uctsubmi, 
                              treat = "int", 
                              sub = "none")

Dplot4 <- endorsefit.difffunc.mi(fit = endorse.end.uctcond.fit.mi,
                            data = investend.uctcondsubmi, 
                            treat = "uctcond",
                            sub = "none")

Dplot5 <- endorsefit.difffunc.mi(fit = endorse.end.uctonly.fit.mi,
                            data = investend.uctonlysubmi, 
                            treat = "uctonly",
                            sub = "none")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus.mi(data = investendmi, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend1all.mi <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend1allplot.mi <- combineplot.ITTend1all.mi

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend1allplot.mi$Group)[levels(combineplot.ITTend1allplot.mi$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend1allplot.mi$Group)[levels(combineplot.ITTend1allplot.mi$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend1allplot.mi$Group)[levels(combineplot.ITTend1allplot.mi$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1allplot.mi <- ggplot(combineplot.ITTend1allplot.mi, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.35,.35) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 (Multiple Imputation)") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.005, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


##### ENDLINE 2 ######
# Endorse ITT endorse model estimates, listwise deletion
# Just treatment vars as predictors, no covariates
Dplot1 <- endorsefit.difffunc.mi(fit = endorse.end2.tvet.fit.mi, 
                              data = investend2mi, 
                              treat = "tvet", 
                              sub = "none")

Dplot2 <- endorsefit.difffunc.mi(fit = endorse.end2.uct.fit.mi, 
                              data = investend2.uctsubmi, 
                              treat = "uct", 
                              sub = "none")

Dplot3 <- endorsefit.difffunc.int.mi(fit = endorse.end2.int.fit.mi, 
                              data = investend2.uctsubmi, 
                              treat = "int", 
                              sub = "none")

Dplot4 <- endorsefit.difffunc.mi(fit = endorse.end2.uctcond.fit.mi,
                            data = investend2.uctcondsubmi, 
                            treat = "uctcond",
                            sub = "none")

Dplot5 <- endorsefit.difffunc.mi(fit = endorse.end2.uctonly.fit.mi,
                            data = investend2.uctonlysubmi, 
                            treat = "uctonly",
                            sub = "none")

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Estimate2 <- "Endorse"
Dplot$V7 <- 0

Endorseplot <- Dplot


#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
protal <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

Rplot1 <- blocked.difffunc.rrversus.mi(data = investend2mi, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot2 <- blocked.difffunc.rrversus.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot3 <- blocked.difffunc.rrversus.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "int",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot4 <- blocked.difffunc.rrversus.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot5 <- blocked.difffunc.rrversus.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = protal, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(Rplot1, Rplot2, Rplot3, Rplot4, Rplot5)
Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"
Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.ITTend2all.mi <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots
combineplot.ITTend2allplot.mi <- combineplot.ITTend2all.mi

pd <- position_dodge(0.5) # move them .05 to the left and right

levels(combineplot.ITTend2allplot.mi$Group)[levels(combineplot.ITTend2allplot.mi$Group)=="INT"] <- "UCT-TVET"
levels(combineplot.ITTend2allplot.mi$Group)[levels(combineplot.ITTend2allplot.mi$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(combineplot.ITTend2allplot.mi$Group)[levels(combineplot.ITTend2allplot.mi$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2allplot.mi <- ggplot(combineplot.ITTend2allplot.mi, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.35,.35) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 (Multiple Imputation)") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1allplot.mi, ITTend2allplot.mi, ncol = 2)



## ----ITTresults_all_RR.mi, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 and 2 Analysis using multiple imputation for Randomized Response questions measuring Combatant Support for all participants, with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc.mi(data = investendmi,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc.mi(data = investend.uctsubmi,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex.mi(data = investendmi, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex.mi(data = investendmi, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex.mi(data = investend.uctsubmi, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend1allplot.mi <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend1allplot.mi$Group)[levels(RRplot.ITTend1allplot.mi$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend1allplot.mi$Group)[levels(RRplot.ITTend1allplot.mi$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend1allplot.mi$Group)[levels(RRplot.ITTend1allplot.mi$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend1allplot_RRplot.mi <- ggplot(RRplot.ITTend1allplot.mi, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.4,.5) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1 (Multiple Imputation)") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", # Individual questions
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
Dplot1 <- blocked.difffunc.mi(data = investend2mi,
                          block = "block",
                          survey = "rr",
                          treat = "tvet",
                          rr.item = RR[i], 
                          p = p, p1 = p1, p0 = p0)

Dplot2 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "rr",
                          treat = "uct",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot3 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "rr",
                          treat = "int",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot4 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "rr",
                          treat = "uctcond",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot5 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "rr",
                          treat = "uctonly",
                          rr.item = RR[i],  
                          p = p, p1 = p1, p0 = p0)

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

Dplot$Estimate2 <- RR[i]

RRplot <- rbind(RRplot, Dplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.difffunc.rrindex.mi(data = investend2mi, 
                          block = "block",
                          treat = "tvet",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.difffunc.rrindex.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "uct",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov3 <- blocked.difffunc.rrindex.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "int",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov4 <- blocked.difffunc.rrindex.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov5 <- blocked.difffunc.rrindex.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2, RRprogov3, RRprogov4, RRprogov5)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.difffunc.rrindex.mi(data = investend2mi, 
                          block = "block",
                          treat = "tvet",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.difffunc.rrindex.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "uct",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog3 <- blocked.difffunc.rrindex.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "int",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog4 <- blocked.difffunc.rrindex.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "uctcond",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog5 <- blocked.difffunc.rrindex.mi(data = investend2.uctsubmi, 
                          block = "block",
                          treat = "uctonly",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2, RRproaog3, RRproaog4, RRproaog5)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,5))

RRplot.ITTend2allplot.mi <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

levels(RRplot.ITTend2allplot.mi$Group)[levels(RRplot.ITTend2allplot.mi$Group)=="INT"] <- "UCT-TVET"
levels(RRplot.ITTend2allplot.mi$Group)[levels(RRplot.ITTend2allplot.mi$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(RRplot.ITTend2allplot.mi$Group)[levels(RRplot.ITTend2allplot.mi$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

ITTend2allplot_RRplot.mi <- ggplot(RRplot.ITTend2allplot.mi, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.4,.5) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2 (Multiple Imputation)") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(ITTend1allplot_RRplot.mi, ITTend2allplot_RRplot.mi, nrow = 2)



## ----ITTresults_vio_all.mi, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis using multiple imputation at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for all participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
Dplot1 <- blocked.difffunc.mi(data = investend2mi,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioAttQ[i])

Dplot2 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioAttQ[i])

Dplot3 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioAttQ[i])

Dplot4 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioAttQ[i])

Dplot5 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioAttQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioAttQ[i]
Dplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Dplot)

}

VioAttplot2All.mi <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioAttplot$Group)[levels(VioAttplot$Group)=="INT"] <- "UCT-TVET"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioAttplot$Group)[levels(VioAttplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

VioAtt2Allplot.mi <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioAttQ,
                      labels=VioAttlab) +
  ylim(-.4,.4) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.005, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c("viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
Dplot1 <- blocked.difffunc.mi(data = investend2mi,
                          block = "block",
                          survey = "direct",
                          treat = "tvet",
                          direct.item = VioBehQ[i])

Dplot2 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uct",
                          direct.item = VioBehQ[i])

Dplot3 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "int",
                          direct.item = VioBehQ[i])

Dplot4 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctcond",
                          direct.item = VioBehQ[i])

Dplot5 <- blocked.difffunc.mi(data = investend2.uctsubmi,
                          block = "block",
                          survey = "direct",
                          treat = "uctonly",
                          direct.item = VioBehQ[i])

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond

Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Dplot$Question <- VioBehQ[i]
Dplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Dplot)

}

VioBehplot2All.mi <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

levels(VioBehplot$Group)[levels(VioBehplot$Group)=="INT"] <- "UCT-TVET"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
levels(VioBehplot$Group)[levels(VioBehplot$Group)=="UCTONLY"] <- "UCT-TVET Control"

group.colors <- c("red", "blue", "black", "black", "black")

VioBehlab <- c("How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

VioBeh2Allplot.mi <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=VioBehQ,
                      labels=VioBehlab) +
  ylim(-.4,.4) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(VioAtt2Allplot.mi, VioBeh2Allplot.mi,
             nrow = 1,
             top = textGrob("Endline 2 (Multiple Imputation)",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----ITTresults_governance_main.mi, eval = FALSE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis using multiple imputation at Endline 1 on assessments of government performance and responsiveness as indices (left) and responsiveness disaggregated by levels of government with 95\\% confidence intervals."----
## 
## ##### ENDLINE 1 ######
## # ITT estimates, listwise deletion
## GovernanceQ <- c("natgovperform", #national government
##            "locgovperform", #local government
##            "govresponse", #goverment response
##            "govresponsedistrictgovernor", #district governor
##            "govresponsedistrictgovernment", #district govt
##            "govresponsevillage", #village leaders
##            "govresponsekabul" #Kabul govt
##            )
## 
## Governanceplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))
## 
## for(i in 1: length(GovernanceQ)){
## Dplot1 <- blocked.difffunc.mi(data = investendmi,
##                           block = "block",
##                           survey = "direct",
##                           treat = "tvet",
##                           direct.item = GovernanceQ[i])
## 
## Dplot2 <- blocked.difffunc.mi(data = investend.uctsubmi,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uct",
##                           direct.item = GovernanceQ[i])
## 
## Dplot3 <- blocked.difffunc.mi(data = investend.uctsubmi,
##                           block = "block",
##                           survey = "direct",
##                           treat = "int",
##                           direct.item = GovernanceQ[i])
## 
## Dplot4 <- blocked.difffunc.mi(data = investend.uctsubmi,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uctcond",
##                           direct.item = GovernanceQ[i])
## 
## Dplot5 <- blocked.difffunc.mi(data = investend.uctsubmi,
##                           block = "block",
##                           survey = "direct",
##                           treat = "uctonly",
##                           direct.item = GovernanceQ[i])
## 
## Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,]) #TVET, UCT, INT, UCT only, UCT cond
## 
## Dplot[,-(5:6)] <- as.data.frame(lapply(Dplot[,-(5:6)], function(x) as.numeric(as.character(x))))
## 
## Dplot$Question <- GovernanceQ[i]
## Dplot$V7 <- i
## 
## Governanceplot <- rbind(Governanceplot, Dplot)
## 
## }
## 
## Governanceplot1All.mi <- Governanceplot
## 
## # Separate out each outcome (because different scale) and plot
## pd <- position_dodge(0.5) # move them .05 to the left and right
## 
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="INT"] <- "UCT-TVET"
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTCOND"] <- "UCT-TVET Treat"
## levels(Governanceplot$Group)[levels(Governanceplot$Group)=="UCTONLY"] <- "UCT-TVET Control"
## 
## group.colors <- c("red", "blue", "black", "black", "black")
## 
## Governancelab <- c("National Gov\nperformance",
##            "Local Gov\nperformance",
##            "Gov\nresponsiveness",
##            "District\nGovernor",
##            "District\nGovernment",
##            "Village\nLeaders",
##            "Kabul"
##            )
## 
## Governance1Allplot.mi <- ggplot(Governanceplot, aes(x = reorder(Question, as.numeric(V7)), y = Mean,
##                         shape=Group, group=Group, colour = Group)) +
##   geom_point(position=pd, size=3) +
##   geom_errorbar(aes(ymin = as.numeric(as.character(CIL)),
##                     ymax = as.numeric(as.character(CIU))),
##                 width = 0, size = .7, position = pd) +
##   geom_hline(aes(yintercept=0)) +
##   geom_vline(aes(xintercept = 3.5), lty = "dashed") +
##   scale_x_discrete(breaks=GovernanceQ,
##                       labels=Governancelab) +
##   ylim(-.5,.7) +
##   ylab("Difference in Assessment\n(1 very bad - 5 very good)") +
##   xlab("") +
##   ggtitle("Endline 1 (Multiple Imputation)") +
##   scale_colour_manual(values=group.colors) +
##   guides(colour=guide_legend(nrow=2)) +
##   theme(panel.background = element_blank(),
##         legend.title = element_blank(),
##         panel.border = element_rect(colour = "gray", fill=NA, size=.8),
##         legend.justification = c(0, 1),
##         legend.position= c(0.005, 0.98),
##         legend.box = "horizontal",
##         legend.direction = "horizontal",
##         legend.text = element_text(size=7),
##         legend.key.size = unit(.8,"line"),
##         legend.key = element_rect(colour = "transparent", fill = "white"),
##         axis.text.x  = element_text(size=8))
## 
## Governance1Allplot.mi
## 


## ----IVresults_employment_all, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 6, out.width= ".9\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Instrumental Variables Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for all participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
EmploymentQ <- c("employed", #binary
           "pastmontheconactivity", #binary
           "pastmonthincome_bi", #cash earned binary
           "pastmonthdaysworked" # days worked
           )

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){

# Wald TVET Post
Wplot1 <- blocked.waldfunc(data = investend, 
                        block = "block",
                        survey = "direct", 
                        treat = "tvet", 
                        complyvar = "TVETgraduate",
                        direct.item = EmploymentQ[i])

# Wald UCT Post 
Wplot2 <- blocked.waldfunc(data = investend.uctsub, 
                        block = "block",
                        survey = "direct", 
                        treat = "uct", 
                        complyvar = "UCTactivity",
                        direct.item = EmploymentQ[i])

#combine 
Wplot <- rbind(Wplot1, Wplot2) 

Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Wplot$Question <- EmploymentQ[i]

Wplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Wplot)

}


# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

group.colors <- c(TVET = "red", UCT = "blue")

IVend1all_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Est, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.3,.3) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


IVend1all_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Est, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-5,5) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot1IVALL <- Employmentplot


##### ENDLINE 2 ######
# ITT estimates, listwise deletion

Employmentplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(EmploymentQ)){

# Wald TVET Post
Wplot1 <- blocked.waldfunc(data = investend2, 
                        block = "block",
                        survey = "direct", 
                        treat = "tvet", 
                        complyvar = "TVETgraduate",
                        direct.item = EmploymentQ[i])

# Wald UCT Post 
Wplot2 <- blocked.waldfunc(data = investend2.uctsub, 
                        block = "block",
                        survey = "direct", 
                        treat = "uct", 
                        complyvar = "UCTactivity",
                        direct.item = EmploymentQ[i])

#combine 
Wplot <- rbind(Wplot1, Wplot2) 

Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Wplot$Question <- EmploymentQ[i]

Wplot$V7 <- i

Employmentplot <- rbind(Employmentplot, Wplot)

}


# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

group.colors <- c(TVET = "red", UCT = "blue")

IVend2all_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Est, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("employed", "pastmontheconactivity", "pastmonthincome_bi"),
                      labels=c("Employed \n(Yes/No)", 
                               "Econ activity \nin past month \n(Yes/No)",
                               "Cash earned \nin past month \n(Yes/No)"
                               )) +
  ylim(-.3,.3) +
  ylab("Difference in Likelihood") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")) 


IVend2all_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked",], 
                        aes(x = reorder(Question, as.numeric(V7)), y = Est, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("pastmonthdaysworked"),
                      labels=c("Past month\ndays worked"
                               )) +
  ylim(-5,5) +
  ylab("Difference in Days") +
  xlab("") +
  #ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none") 

Employmentplot2IVALL <- Employmentplot

# Plot
Top <- arrangeGrob(grobs = list(IVend1all_econ1aplot, IVend1all_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 1",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

Bottom <- arrangeGrob(grobs = list(IVend2all_econ1aplot, IVend2all_econ1bplot), 
             layout_matrix = rbind(c(1,1,1,2)),
             top = textGrob("Endline 2",
                            x = 0.07, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12) 
             ))

grid.arrange(Top, Bottom, nrow = 2)



## ----IVresults_assets_all, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 10, fig.height = 6, out.width= ".9\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Instrumental Variables Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for all participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 1 ######
# ITT estimates, listwise deletion
AssetsQ <- c("landowner", #binary
           "personalassets", #phone, bike, motorcycle, car, computer
           "livestock", #donkey, goat, mule, sheep, poultry, other
           "householdassets", #12 types of assets
           "electricityhrs"
           )

Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){

# Wald TVET Post
Wplot1 <- blocked.waldfunc(data = investend, 
                        block = "block",
                        survey = "direct", 
                        treat = "tvet", 
                        complyvar = "TVETgraduate",
                        direct.item = AssetsQ[i])

# Wald UCT Post 
Wplot2 <- blocked.waldfunc(data = investend.uctsub, 
                        block = "block",
                        survey = "direct", 
                        treat = "uct", 
                        complyvar = "UCTactivity",
                        direct.item = AssetsQ[i])

#combine 
Wplot <- rbind(Wplot1, Wplot2) 

Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Wplot$Question <- AssetsQ[i]

Wplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Wplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

group.colors <- c(TVET = "red", UCT = "blue")

Assetslab <- c("Landowner \n(Yes/No)", #binary
           "Personal Assets \n(list of 5)", #phone, bike, motorcycle, car, computer
           "Livestock \n(list of 6)", #donkey, goat, mule, sheep, poultry, other
           "Household Assets \n(list of 12)", #12 types of assets
           "Hours of \nElectricity"
           )

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Est, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

IVend1all_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.26,.26) + ylab("Difference in landownership") +
        #guides(colour=guide_legend(nrow=3)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)), 
             Assetsplotlist[[2]] + ylim(-.4,.4) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.5,.5) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-1.3, 1.3) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-1, 1) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 1",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot1IVALL <- Assetsplot


##### ENDLINE 2 ######
Assetsplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(AssetsQ)){

# Wald TVET Post
Wplot1 <- blocked.waldfunc(data = investend2, 
                        block = "block",
                        survey = "direct", 
                        treat = "tvet", 
                        complyvar = "TVETgraduate",
                        direct.item = AssetsQ[i])

# Wald UCT Post 
Wplot2 <- blocked.waldfunc(data = investend2.uctsub, 
                        block = "block",
                        survey = "direct", 
                        treat = "uct", 
                        complyvar = "UCTactivity",
                        direct.item = AssetsQ[i])

#combine 
Wplot <- rbind(Wplot1, Wplot2) 

Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Wplot$Question <- AssetsQ[i]

Wplot$V7 <- i

Assetsplot <- rbind(Assetsplot, Wplot)

}

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

group.colors <- c(TVET = "red", UCT = "blue")

Assetsplotlist <- vector(mode = "list", length(AssetsQ))

for(i in 1: length(AssetsQ)){
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i,], 
                             aes(x = reorder(Question, as.numeric(V7)), y = Est, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 3.5), lty = "dashed") +
  scale_x_discrete(breaks = AssetsQ[i],
                   labels = Assetslab[i]) +
  #ylab("") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position="none",
        axis.text.x  = element_text(angle=0, vjust=0.5, size=8)) 
}

IVend2all_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + ylim(-.26,.26) + ylab("Difference in landownership"),
             Assetsplotlist[[2]] + ylim(-.4,.4) + ylab("Difference in personal assets"), 
             Assetsplotlist[[3]] + ylim(-.5,.5) + ylab("Difference in livestock"), 
             Assetsplotlist[[4]] + ylim(-1.3, 1.3) + ylab("Difference in household assets"), 
             Assetsplotlist[[5]] + ylim(-1, 1) + ylab("Difference in electricity hours"), 
             nrow = 1,
             top = textGrob("Endline 2",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12))
          )

Assetsplot2IVALL <- Assetsplot

#plot
grid.arrange(IVend1all_econ2plot, IVend2all_econ2plot, nrow = 2)



## ----IVresults_all_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3, out.width= ".9\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Instrumental Variables Endline 1 and 2 Analysis for all participants, with 95\\% confidence intervals"----

### ENDLINE 1 ###

# Endorse IV estimates, listwise deletion 
## Score each individual using endorse S
scores.q <- matrix(apply(endorse.end.nocov.fit$combine$s, 2, mean), nrow = 4) #average S over simulations
scores <- apply(scores.q, 2, mean) #average S over the endorse questions

investend$endorsescore <- scores

investend.uctsub <- investend[is.na(investend$UCTassign) == F,]

# Wald TVET Post
Wplot1 <- blocked.waldfunc(data = investend, 
                        block = "block",
                        survey = "endorse", 
                        treat = "tvet", 
                        complyvar = "TVETgraduate",
                        direct.item = "endorsescore")

# Wald UCT Post 
Wplot2 <- blocked.waldfunc(data = investend.uctsub, 
                        block = "block",
                        survey = "endorse", 
                        treat = "uct", 
                        complyvar = "UCTactivity",
                        direct.item = "endorsescore")

# combine
Wplot <- rbind(Wplot1, Wplot2) 

Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))
Wplot$Estimate2 <- "Endorse"           
Wplot$V7 <- 0

Wplot$Group <- factor(Wplot$Group, levels = c("TVET", "UCT"))

Endorseplot <- Wplot

#Randomized Response Questions
# IV estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# versus estimates
RRaoggovdiff1 <- blocked.waldfunc.rrversus(data = investend, 
                          block = "block",
                          treat = "tvet",
                          complyvar = "TVETgraduate",
                          rr.items1 = proaog, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

RRaoggovdiff2 <- blocked.waldfunc.rrversus(data = investend.uctsub, 
                          block = "block",
                          treat = "uct",
                          complyvar = "UCTactivity",
                          rr.items1 = proaog, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(RRaoggovdiff1, RRaoggovdiff2)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"

Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.IVend1all <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots

pd <- position_dodge(0.5) # move them .05 to the left and right

group.colors <- c(TVET = "red", UCT = "blue")

IVend1allplot <- ggplot(combineplot.IVend1all, 
                       aes(x = reorder(Estimate2, as.numeric(V7)), 
                        y = Est, shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                               )) +
  ylim(-.35,.35) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.007, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.5),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

### ENDLINE 2 ###

# Endorse IV estimates, listwise deletion 
## Score each individual using endorse S
scores.q <- matrix(apply(endorse.end2.nocov.fit$combine$s, 2, mean), nrow = 4) #average S over simulations
scores <- apply(scores.q, 2, mean) #average S over the endorse questions

investend2$endorsescore <- scores

investend2.uctsub <- investend2[is.na(investend2$UCTassign) == F,]

# Wald TVET Post
Wplot1 <- blocked.waldfunc(data = investend2, block = "block",
                        survey = "endorse", treat = "tvet", 
                        complyvar = "TVETgraduate",
                        direct.item = "endorsescore")


# Wald UCT Post 
Wplot2 <- blocked.waldfunc(data = investend2.uctsub, block = "block",
                        survey = "endorse", treat = "uct", 
                        complyvar = "UCTactivity",
                        direct.item = "endorsescore")

# combine
Wplot <- rbind(Wplot1, Wplot2) 

Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))
Wplot$Estimate2 <- "Endorse"           
Wplot$V7 <- 0

Wplot$Group <- factor(Wplot$Group, levels = c("TVET", "UCT"))

Endorseplot <- Wplot

#Randomized Response Questions
# IV estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# versus estimates
RRaoggovdiff1 <- blocked.waldfunc.rrversus(data = investend2, 
                          block = "block",
                          treat = "tvet",
                          complyvar = "TVETgraduate",
                          rr.items1 = proaog, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

RRaoggovdiff2 <- blocked.waldfunc.rrversus(data = investend2.uctsub, 
                          block = "block",
                          treat = "uct",
                          complyvar = "UCTactivity",
                          rr.items1 = proaog, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

Rplot <- rbind(RRaoggovdiff1, RRaoggovdiff2)

Rplot[,-(5:6)] <- as.data.frame(lapply(Rplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Rplot$Estimate2 <- "RRaoggovdiff"

Rplot$V7 <- 1

RRplot <- Rplot

# Combine and plot
combineplot.IVend2all <- rbind(Endorseplot, RRplot) #rbind Endorse and RR plots

pd <- position_dodge(0.5) # move them .05 to the left and right

group.colors <- c(TVET = "red", UCT = "blue")

IVend2allplot <- ggplot(combineplot.IVend2all, 
                       aes(x = reorder(Estimate2, as.numeric(V7)), 
                        y = Est, shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(breaks=c("Endorse", "RRaoggovdiff"),
                      labels=c("Endorse Taliban \nvs. Gov", 
                               "Pro-Taliban \nvs. Pro-Gov RR Index"
                              )) +
  ylim(-.35,.35) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(IVend1allplot, IVend2allplot, ncol = 2)



## ----IVresults_all_RR, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 10, fig.height = 6, out.width= ".9\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Instrumental Variables Endline 1 and 2 Analysis for Randomized Response questions measuring combatant support for all participants, with 95\\% confidence intervals."----

##### ENDLINE 1 ######

#Randomized Response Questions
# IV estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", 
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
# IV estimates, listwise deletion
# Wald TVET Post
Wplot1 <- blocked.waldfunc(data = investend, 
                        block = "block",
                        survey = "rr", treat = "tvet", 
                        complyvar = "TVETgraduate",
                        rr.item = RR[i],  
                        p = p, p1 = p1, p0 = p0)

# Wald UCT Post 
Wplot2 <- blocked.waldfunc(data = investend.uctsub,
                        block = "block",
                        survey = "rr", treat = "uct", 
                        complyvar = "UCTactivity",
                        rr.item = RR[i], 
                        p = p, p1 = p1, p0 = p0)
#combine 
Wplot <- rbind(Wplot1, Wplot2) 
               
Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Wplot$Estimate2 <- RR[i]

Wplot$Group <- factor(Wplot$Group, levels = c("TVET", "UCT"))

RRplot <- rbind(RRplot, Wplot)

}


# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.waldfunc.rrindex(data = investend, 
                          block = "block",
                          treat = "tvet",
                          complyvar = "TVETgraduate",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.waldfunc.rrindex(data = investend.uctsub, 
                          block = "block",
                          treat = "uct",
                          complyvar = "UCTactivity",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.waldfunc.rrindex(data = investend, 
                          block = "block",
                          treat = "tvet",
                          complyvar = "TVETgraduate",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.waldfunc.rrindex(data = investend.uctsub, 
                          block = "block",
                          treat = "uct",
                          complyvar = "UCTactivity",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:10,], RRproaog, RRplot[11:18,])

RRplot2[,-c(5:7)] <- as.data.frame(lapply(RRplot2[,-c(5:7)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,2))

RRplot.IVend1allplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

group.colors <- c(TVET = "red", UCT = "blue")

IVend1allplot_RRplot <- ggplot(RRplot.IVend1allplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Est, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.4,.42) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 1") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.01, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=8),
        legend.key = element_rect(colour = "transparent", fill = "white")) 

##### ENDLINE 2 ######
#Randomized Response Questions
# ITT estimates, listwise deletion
p <- 2/3
p1 <- 1/6
p0 <- 1/6
b <- 1/(1 - p1 - p0)

RR <- c("RR1", "RR2", "RR3", "RR4", "RR5", 
        "RR7", "RR8", "RR9", "RR10")

RRplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(RR)){
# IV estimates, listwise deletion
# Wald TVET Post
Wplot1 <- blocked.waldfunc(data = investend2, 
                        block = "block",
                        survey = "rr", treat = "tvet", 
                        complyvar = "TVETgraduate",
                        rr.item = RR[i],  
                        p = p, p1 = p1, p0 = p0)

# Wald UCT Post 
Wplot2 <- blocked.waldfunc(data = investend2.uctsub, block = "block",
                        survey = "rr", treat = "uct", 
                        complyvar = "UCTactivity",
                        rr.item = RR[i], 
                        p = p, p1 = p1, p0 = p0)
#combine 
Wplot <- rbind(Wplot1, Wplot2) 
               
Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Wplot$Estimate2 <- RR[i]

Wplot$Group <- factor(Wplot$Group, levels = c("TVET", "UCT"))

RRplot <- rbind(RRplot, Wplot)

}

# RR indices
progov <- c("RR1", "RR2", "RR3", "RR4", "RR5") #pro-gov
proaog <- c("RR7", "RR8", "RR9", "RR10") #pro-Tal

# pro gov estimates
RRprogov1 <- blocked.waldfunc.rrindex(data = investend2, 
                          block = "block",
                          treat = "tvet",
                          complyvar = "TVETgraduate",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov2 <- blocked.waldfunc.rrindex(data = investend2.uctsub, 
                          block = "block",
                          treat = "uct",
                          complyvar = "UCTactivity",
                          rr.items = progov, 
                          p = p, p1 = p1, p0 = p0)

RRprogov <- rbind(RRprogov1, RRprogov2)
RRprogov$Estimate2 <- "RRprogov"

# pro aog estimates
RRproaog1 <- blocked.waldfunc.rrindex(data = investend2, 
                          block = "block",
                          treat = "tvet",
                          complyvar = "TVETgraduate",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog2 <- blocked.waldfunc.rrindex(data = investend2.uctsub, 
                          block = "block",
                          treat = "uct",
                          complyvar = "UCTactivity",
                          rr.items = proaog, 
                          p = p, p1 = p1, p0 = p0)

RRproaog <- rbind(RRproaog1, RRproaog2)
RRproaog$Estimate2 <- "RRproaog"

RRplot2 <- rbind(RRprogov, RRplot[1:10,], RRproaog, RRplot[11:18,])

RRplot2[,-c(5:7)] <- as.data.frame(lapply(RRplot2[,-c(5:7)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:11,2))

RRplot.IVend2allplot <- RRplot2

# Combine and plot
pd <- position_dodge(0.6) # move them .05 to the left and right

group.colors <- c(TVET = "red", UCT = "blue")

IVend2allplot_RRplot <- ggplot(RRplot.IVend2allplot, 
                        aes(x = reorder(Estimate2, as.numeric(V7)), y = Est, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  geom_vline(aes(xintercept = 6.5), lty = "dashed") +
  scale_x_discrete(breaks=c("RRprogov", "RR1", "RR2", "RR3", "RR4", "RR5", 
                            "RRproaog", "RR7", "RR8", "RR9", "RR10"),
                      labels=c("Pro-Gov\nIndex", 
                               "Pay more\ntaxes", "Pro-Gov\nSMS",
                               "Info\nto Gov", "Enlist\nin ANSF", "Report\ncorruption", 
                               "Pro-Taliban\nIndex",
                               "Donate\nto Taliban", "Info\nto Taliban", 
                               "Pro-Taliban\nSMS", "Shelter\nTaliban")) +
  ylim(-.4,.42) +
  ylab("Difference in Support") +
  xlab("") +
  ggtitle("Endline 2") + 
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none")

# plot
grid.arrange(IVend1allplot_RRplot, IVend2allplot_RRplot, nrow = 2)



## ----IVresults_vio_all, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 'H', fig.width = 9, fig.height = 3.3, out.width= ".9\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Instrumental Variables analysis at Endline 2 on attitudes towards violence (left) and reported behavioral outcomes of violence in the past year (right) for all participants, with 95\\% confidence intervals."----

require(grid)

##### ENDLINE 2 ######
# ITT estimates, listwise deletion
VioAttQ <- c("viojustunfairstate",
             "viojustfamilyharm",
             "viojuststeal"
           )

VioAttplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioAttQ)){
# Wald TVET Post
Wplot1 <- blocked.waldfunc(data = investend2, 
                        block = "block",
                        survey = "direct", 
                        treat = "tvet", 
                        complyvar = "TVETgraduate",
                        direct.item = VioAttQ[i])

# Wald UCT Post 
Wplot2 <- blocked.waldfunc(data = investend2.uctsub, 
                        block = "block",
                        survey = "direct", 
                        treat = "uct", 
                        complyvar = "UCTactivity",
                        direct.item = VioAttQ[i])

#combine 
Wplot <- rbind(Wplot1, Wplot2) 

Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Wplot$Question <- AssetsQ[i]

Wplot$V7 <- i

VioAttplot <- rbind(VioAttplot, Wplot)

}

VioAttplot2IVAll <- VioAttplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

group.colors <- c(TVET = "red", UCT = "blue")

VioAttlab <- c("Violence justified\nagainst unfair\nstate (Yes/No)",
               "Violence justified\nto defend family\nmember (Yes/No)",
               "Violence justified\nto defend assets\n(Yes/No)"
               )

IVend2all_VioAttplot <- ggplot(VioAttplot, aes(x = reorder(Question, as.numeric(V7)), y = Est, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(labels=VioAttlab) +
  ylim(-.4,.4) +
  ylab("Difference in Support") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.005, 0.985),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.text = element_text(size=6.4),
        legend.key.size = unit(.8,"line"),
        legend.key = element_rect(colour = "transparent", fill = "white")) 


# ITT estimates, listwise deletion
VioBehQ <- c("viousepolice",
             "viouseneighbor",
             "viouseleader"
           )

VioBehplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))

for(i in 1: length(VioBehQ)){
# Wald TVET Post
Wplot1 <- blocked.waldfunc(data = investend2, 
                        block = "block",
                        survey = "direct", 
                        treat = "tvet", 
                        complyvar = "TVETgraduate",
                        direct.item = VioBehQ[i])

# Wald UCT Post 
Wplot2 <- blocked.waldfunc(data = investend2.uctsub, 
                        block = "block",
                        survey = "direct", 
                        treat = "uct", 
                        complyvar = "UCTactivity",
                        direct.item = VioBehQ[i])

#combine 
Wplot <- rbind(Wplot1, Wplot2) 

Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))

Wplot$Question <- VioBehQ[i]

Wplot$V7 <- i

VioBehplot <- rbind(VioBehplot, Wplot)

}


VioBehplot2IVAll <- VioBehplot

# Separate out each outcome (because different scale) and plot
pd <- position_dodge(0.5) # move them .05 to the left and right

group.colors <- c(TVET = "red", UCT = "blue")

VioBehlab <- c("How often had\ndisputes w/ Police \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Neighbor \n(0 Never, 3 Often)",
               "How often had\ndisputes w/ Leader \n(0 Never, 3 Often)"
               )

IVend2all_VioBehplot <- ggplot(VioBehplot, aes(x = reorder(Question, as.numeric(V7)), y = Est, 
                        shape=Group, group=Group, colour = Group)) + 
  geom_point(position=pd, size=3) +
  geom_errorbar(aes(ymin = as.numeric(as.character(CIL)), 
                    ymax = as.numeric(as.character(CIU))), 
                width = 0, size = .7, position = pd) +
  geom_hline(aes(yintercept=0)) +
  scale_x_discrete(labels=VioBehlab) +
  ylim(-.4,.4) +
  ylab("Difference in Frequency") +
  xlab("") +
  scale_colour_manual(values=group.colors) +
  theme(panel.background = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.position= "none",
        axis.text.x  = element_text(size=8))  


#plot
grid.arrange(IVend2all_VioAttplot, IVend2all_VioBehplot,
             nrow = 1,
             top = textGrob("Endline 2",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))



## ----IVresults_governance_main, eval = FALSE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3.3, out.width= ".9\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Instrumental Variables analysis at Endline 1 on assessments of government performance and responsiveness as indices (left) and responsiveness disaggregated by levels of government with 95\\% confidence intervals."----
## 
## ##### ENDLINE 1 ######
## # ITT estimates, listwise deletion
## GovernanceQ <- c("natgovperform", #national government
##            "locgovperform", #local government
##            "govresponse", #goverment response
##            "govresponsedistrictgovernor", #district governor
##            "govresponsedistrictgovernment", #district govt
##            "govresponsevillage", #village leaders
##            "govresponsekabul" #Kabul govt
##            )
## 
## Governanceplot <- data.frame(matrix(NA, nrow = 0, ncol = 7))
## 
## for(i in 1: length(GovernanceQ)){
## # Wald TVET Post
## Wplot1 <- blocked.waldfunc(data = investend,
##                         block = "block",
##                         survey = "direct",
##                         treat = "tvet",
##                         complyvar = "TVETgraduate",
##                         direct.item = GovernanceQ[i])
## 
## # Wald UCT Post
## Wplot2 <- blocked.waldfunc(data = investend.uctsub,
##                         block = "block",
##                         survey = "direct",
##                         treat = "uct",
##                         complyvar = "UCTactivity",
##                         direct.item = GovernanceQ[i])
## 
## #combine
## Wplot <- rbind(Wplot1, Wplot2)
## 
## Wplot[,-(5:6)] <- as.data.frame(lapply(Wplot[,-(5:6)], function(x) as.numeric(as.character(x))))
## 
## Wplot$Question <- GovernanceQ[i]
## 
## Wplot$V7 <- i
## 
## Governanceplot <- rbind(Governanceplot, Wplot)
## 
## }
## 
## Governanceplot1IVAll <- Governanceplot
## 
## # Separate out each outcome (because different scale) and plot
## pd <- position_dodge(0.5) # move them .05 to the left and right
## 
## group.colors <- c(TVET = "red", UCT = "blue")
## 
## Governancelab <- c("National Gov\nperformance",
##            "Local Gov\nperformance",
##            "Gov\nresponsiveness",
##            "District\nGovernor",
##            "District\nGovernment",
##            "Village\nLeaders",
##            "Kabul"
##            )
## 
## IVend1all_Governanceplot <- ggplot(Governanceplot, aes(x = reorder(Question, as.numeric(V7)), y = Est,
##                         shape=Group, group=Group, colour = Group)) +
##   geom_point(position=pd, size=3) +
##   geom_errorbar(aes(ymin = as.numeric(as.character(CIL)),
##                     ymax = as.numeric(as.character(CIU))),
##                 width = 0, size = .7, position = pd) +
##   geom_hline(aes(yintercept=0)) +
##   geom_vline(aes(xintercept = 3.5), lty = "dashed") +
##   scale_x_discrete(breaks=GovernanceQ,
##                       labels=Governancelab) +
##   ylim(-.5,.7) +
##   ylab("Difference in Assessment\n(1 very bad - 5 very good)") +
##   xlab("") +
##   ggtitle("Endline 1") +
##   scale_colour_manual(values=group.colors) +
##   theme(panel.background = element_blank(),
##         legend.title = element_blank(),
##         panel.border = element_rect(colour = "gray", fill=NA, size=.8),
##         legend.justification = c(0, 1),
##         legend.position= c(0.005, 0.98),
##         legend.box = "horizontal",
##         legend.direction = "horizontal",
##         legend.text = element_text(size=7),
##         legend.key.size = unit(.8,"line"),
##         legend.key = element_rect(colour = "transparent", fill = "white"),
##         axis.text.x  = element_text(size=8))
## 
## IVend1all_Governanceplot
## 

