## ----eval=TRUE, echo=FALSE, results='hide', message=FALSE----------------

library(knitr)

opts_chunk$set(cache = FALSE, #REMOVE BEFORE WE SUBMIT
               cache.path = 'cache_paperR2/',
               fig.path = 'figures_paperR2/', 
               tidy = TRUE, 
               echo = FALSE, 
               warning = FALSE, 
               message = FALSE, 
               fig.pos = 't!',
               dev = 'pdf', 
               dpi=200)

options(width = 110, digits = 2)



## ----eval=TRUE, echo = FALSE, tidy=TRUE, warning=FALSE, error=FALSE, message=FALSE----

## setwd("Paper_Inputs")

### Bring in functions
source("scripts/Functions.R")

#### Load original data
source("scripts/Data.R")

#Endline 1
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

load("data/endorse.end.nocov.fit.RData") # No treatments or covariates, generate Support for IV analysis

#Endline 2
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

load("data/endorse.end2.nocov.fit.RData") # No treatments or covariates, generate Support for IV analysis


#### Load mi data
source("scripts/Data_mi.R")

# Endline 1
load("data/endorse.end.tvet.fit.mi.RData") # TVET, all
load("data/endorse.end.uct.fit.mi.RData") # UCT, all
load("data/endorse.end.int.fit.mi.RData") # Interaction, all
load("data/endorse.end.uctonly.fit.mi.RData") # UCTonly, all
load("data/endorse.end.uctcond.fit.mi.RData") # UCTcond, all

load("data/endorse.end.tvet.fit.gender.mi.RData") # TVET, gender
load("data/endorse.end.uct.fit.gender.mi.RData") # UCT, gender
load("data/endorse.end.int.fit.gender.mi.RData") # Interaction, gender
load("data/endorse.end.uctonly.fit.gender.mi.RData") # UCTonly, gender
load("data/endorse.end.uctcond.fit.gender.mi.RData") # UCTcond, gender

load("data/endorse.end.tvet.fit.displacement.mi.RData") # TVET, displacement
load("data/endorse.end.uct.fit.displacement.mi.RData") # UCT, displacement
load("data/endorse.end.int.fit.displacement.mi.RData") # Interaction, displacement
load("data/endorse.end.uctonly.fit.displacement.mi.RData") # UCTonly, displacement
load("data/endorse.end.uctcond.fit.displacement.mi.RData") # UCTcond, displacement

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

load("data/endorse.end2.tvet.fit.gender.mi.RData") # TVET, gender
load("data/endorse.end2.uct.fit.gender.mi.RData") # UCT, gender
load("data/endorse.end2.int.fit.gender.mi.RData") # Interaction, gender
load("data/endorse.end2.uctonly.fit.gender.mi.RData") # UCTonly, gender
load("data/endorse.end2.uctcond.fit.gender.mi.RData") # UCTcond, gender

load("data/endorse.end2.tvet.fit.displacement.mi.RData") # TVET, displacement
load("data/endorse.end2.uct.fit.displacement.mi.RData") # UCT, displacement
load("data/endorse.end2.int.fit.displacement.mi.RData") # Interaction, displacement
load("data/endorse.end2.uctonly.fit.displacement.mi.RData") # UCTonly, displacement
load("data/endorse.end2.uctcond.fit.displacement.mi.RData") # UCTcond, displacement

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



## ----2_demographics, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6.5, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Participant demographics at baseline."----

# Baseline descriptive stats of age, ethnicity, formal edu, madrassa edu
# OTHER demographics to be included in text: female, displacement, employment, HH head, HH size, married 

age <- ggplot(investbase, aes(x=age)) +
          geom_histogram(aes(y=..density..),binwidth=1, colour="black", fill="white") +
        geom_vline(aes(xintercept = mean(investbase$age, na.rm=T)), #plot mean
             show.legend = F, lty = "dashed") +
        geom_text(data = investbase, aes(label = 
        paste("mean ", as.character(round(mean(investbase$age, na.rm = T), 2))), 
        x = 40, y = .15),  size = 3.5, color = "gray20", family="sans", fontface = "plain") +
        ggtitle("Age") +
        xlab("Years") +
        ylab("Density") +
        ylim(0, .2) +
        scale_x_continuous(breaks=seq(10, 60, 10)) +
        theme(
        panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)
        )

# group low frequency ethnic groups into Other category
investbase$ethnicityplot <- ifelse(investbase$ethnicity.base == "Baloch" |
                                   investbase$ethnicity.base == "Hazara" |
                                   investbase$ethnicity.base == "Pashayee" |
                                   investbase$ethnicity.base == "Qazalbash" |
                                   investbase$ethnicity.base == "Sayed (Sadat)",
                                   "Other", as.character(investbase$ethnicity.base))

investbase$ethnicityplot <- as.factor(investbase$ethnicityplot)

investbase$ethnicityplot <- factor(investbase$ethnicityplot,
                                   levels= c("Pashtoon", "Tajik", "Other"))

ethnicity <- ggplot(investbase,
                    aes(x=as.numeric(investbase$ethnicityplot))) +
        geom_histogram(aes(y=..density..), binwidth=1, colour="black", fill="white") +
        ggtitle("Ethnicity") +
        ylim(0, 1) +
        xlab("") +
        ylab("Proportion") +
        scale_x_continuous(breaks=seq(1, 3, 1), 
                  labels=c("Pashtun", 
                           "Tajik",
                           "Other")) +
        theme(
        panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)
        )

education <- ggplot(investbase, aes(x=education.base)) +
          geom_histogram(aes(y=..density..),binwidth=1, colour="black", fill="white") +
        geom_vline(aes(xintercept = mean(investbase$education.base, na.rm=T)), #plot mean
             show.legend = F, lty = "dashed") +
        geom_text(data = investbase, aes(label = 
        paste("mean ", as.character(round(mean(investbase$education.base, na.rm = T), 2))), 
        x = 20, y = .15),  size = 3.5, color = "gray20", family="sans", fontface = "plain") +
        ggtitle("Formal education") +
        xlab("Years") +
        ylab("Density") +
        xlim(0, 25) +
        ylim(0, .2) +
        theme(
        panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)
        )

madrassa <- ggplot(investbase, aes(x=madrassa)) +
          geom_histogram(aes(y=..density..),binwidth=1, colour="black", fill="white") +
        geom_vline(aes(xintercept = mean(investbase$madrassa, na.rm=T)), #plot mean
             show.legend = F, lty = "dashed") +
        geom_text(data = investbase, aes(label = 
        paste("mean ", as.character(round(mean(investbase$madrassa, na.rm = T), 2))), 
        x = 17, y = .15),  size = 3.5, color = "gray20", family="sans", fontface = "plain") +
        ggtitle("Madrassa education") +
        xlab("Years") +
        ylab("Density") +
        xlim(0, 25) +
        ylim(0, .2) +
        theme(
        panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)
        )

# group low frequency employment status groups into Other category
investbase$employmentstatussplot <- ifelse(investbase$employmentstatus == "Temporarily absent" |
                                   investbase$employmentstatus == "Unpaid family work",
                                   "Other", as.character(investbase$employmentstatus))

investbase$employmentstatussplot <- as.factor(investbase$employmentstatussplot)

investbase$employmentstatussplot <- factor(investbase$employmentstatussplot,
                                   levels= c("Unemployed looking", "Student", 
                                             "Paid work", "Self-employed",
                                             "Unemployed not looking", "Other"))

employmentstatus <- ggplot(investbase, 
                           aes(x=as.numeric(employmentstatussplot))) +
        geom_histogram(aes(y=..density..), binwidth=1, colour="black", fill="white") +
        ggtitle("Employment status") +
        ylim(0, .5) +
        xlab("") +
        ylab("Proportion") +
        scale_x_continuous(breaks=seq(1, 6, 1), 
                  labels=c("Unemployed\nlooking", 
                           "Student", 
                           "Paid work", 
                           "Self-employed",
                           "Unemployed\nnot looking", 
                           "Other")) +
        theme(
        panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        axis.text.x  = element_text(angle=50, size=8, vjust = 1, hjust = 1)
        )

pastmonthincome <- ggplot(investbase, aes(x=pastmonthprofit)) +
          geom_density(colour="black", fill="white") +
        geom_vline(aes(xintercept = mean(investbase$pastmonthprofit, na.rm=T)), #plot mean
             show.legend = F, lty = "dashed") +
        geom_text(data = investbase, aes(label = 
        paste("mean ", as.character(round(mean(investbase$pastmonthprofit, na.rm = T), 2))), 
        x = 3000, y = .0015),  size = 3.5, color = "gray20", family="sans", fontface = "plain") +
        ggtitle("Past month net income") +
        xlab("Afghanis") +
        ylab("Density") +
        xlim(0, 5000) +
        ylim(0, .002) +
        theme(
        plot.title = element_text(size = 11.5),
        panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)
        )

# group low frequency housing groups into Other category
investbase$housingtypeplot <- ifelse(investbase$housingtype == "Public building" |
                                     investbase$housingtype == "Refugee/IDP camp", 
                                     "Other", as.character(investbase$housingtype))

investbase$housingtypeplot <- as.factor(investbase$housingtypeplot)

investbase$housingtypeplot <- factor(investbase$housingtypeplot,
                                   levels= c("Not-rented house",
                                             "Rented", 
                                             "Makeshift",
                                             "Open space ",
                                             "Sharing", 
                                             "Other"))

housing <- ggplot(investbase,
                    aes(x=as.numeric(housingtypeplot))) +
        geom_histogram(aes(y=..density..), binwidth=1, colour="black", fill="white") +
        ggtitle("Housing type") +
        ylim(0, .5) +
        xlab("") +
        ylab("Proportion") +
        scale_x_continuous(breaks=seq(1, 6, 1), 
                  labels=c("Non-rented\nhouse",
                           "Rented", 
                           "Makeshift",
                           "Open space",
                           "Sharing", 
                           "Other")) +
        theme(
        panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        axis.text.x  = element_text(angle=50, size=8, vjust = 1, hjust = 1)
        )

electricityhrs <- ggplot(investbase, aes(x=electricityhrs)) +
        geom_histogram(aes(y=..density..),binwidth=1, colour="black", fill="white") +
        geom_vline(aes(xintercept = mean(investbase$electricityhrs, na.rm=T)), #plot mean
             show.legend = F, lty = "dashed") +
        geom_text(data = investbase, aes(label = 
        paste("mean ", as.character(round(mean(investbase$electricityhrs, na.rm = T), 2))), 
        x = 15, y = .15),  size = 3.5, color = "gray20", family="sans", fontface = "plain") +
        ggtitle("Hours of electricity") +
        xlab("Hours") +
        ylab("Density") +
        xlim(0, 25) +
        ylim(0, .2) +
        theme(
        panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8)
        )

grid.arrange(age, ethnicity, education, madrassa,
             employmentstatus, pastmonthincome, housing, electricityhrs,
             ncol = 4, nrow = 2) 



## ----balancetable_analysis, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 7, fig.height = 4, out.width= ".9\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE----

# make treatment assignment variables into numeric 0 (control) and 1 (treatment)
investbase$TVETassignnum <- ifelse(investbase$TVETassign == "TREAT", 1, 0)
investbase$UCTassignnum <- ifelse(investbase$UCTassign == "TREAT", 1,
                                  ifelse(investbase$UCTassign == "CONTROL", 0, NA))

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


## ----attritionbalancetable_analysis, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 7, fig.height = 4, out.width= ".9\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE----

# make treatment assignment variables into numeric 0 (control) and 1 (treatment)
investbase$TVETassignnum <- ifelse(investbase$TVETassign == "TREAT", 1, 0)
investbase$UCTassignnum <- ifelse(investbase$UCTassign == "TREAT", 1,
                                  ifelse(investbase$UCTassign == "CONTROL", 0, NA))

# dichotomize categorical covariates for the largest groups
investbase$Pashtun <- ifelse(investbase$ethnicity.base == "Pashtoon", 1, 0)
investbase$student <- ifelse(investbase$employmentstatus == "Student", 1, 0)
investbase$paidwork <- ifelse(investbase$employmentstatus == "Paid work", 1, 0)
investbase$house <- ifelse(investbase$housingtype == "Not-rented house", 1, 0)
investbase$rented <- ifelse(investbase$housingtype == "Rented", 1, 0)
investbase$formalland <- ifelse(investbase$landowner == 2, 1, 0)
investbase$noland <- ifelse(investbase$landowner == 0, 1, 0)

  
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



## ----3_ITTresults_employment_all, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of employment outcomes for all participants, with 95\\% confidence intervals."----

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


ITTend1all_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked" &
                                               Employmentplot$Group %in% c("TVET", "UCT", "UCT-TVET"),], 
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


ITTend1all_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked" &
                                               Employmentplot$Group %in% c("TVET", "UCT", "UCT-TVET"),], 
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

ITTend2all_econ1aplot <- ggplot(Employmentplot[Employmentplot$Question != "pastmonthdaysworked" &
                                               Employmentplot$Group %in% c("TVET", "UCT", "UCT-TVET"),], 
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


ITTend2all_econ1bplot <- ggplot(Employmentplot[Employmentplot$Question == "pastmonthdaysworked" &
                                               Employmentplot$Group %in% c("TVET", "UCT", "UCT-TVET"),], 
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



## ----4_ITTresults_assets_all, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 6, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (top panel) and 2 (bottom panel) analysis of asset outcomes for all participants, with 95\\% confidence intervals."----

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
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i &
                               Assetsplot$Group %in% c("TVET", "UCT", "UCT-TVET"),], 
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
        axis.text.x  = element_text(angle=0, vjust=0.5, size=9)) 
}

ITTend1all_econ2plot <- arrangeGrob(Assetsplotlist[[1]] + 
                                      ylim(-.26,.26) + 
                                      ylab("Difference in landownership") +
        guides(colour=guide_legend(nrow=2)) + 
        theme(panel.background = element_blank(),
        legend.title = element_blank(),
        panel.border = element_rect(colour = "gray", fill=NA, size=.8),
        legend.justification = c(0, 1), 
        legend.position= c(0.02, 0.98),
        legend.text = element_text(size=6),
        legend.key.size = unit(.8,"line"),
        legend.box = "horizontal",
        legend.direction = "horizontal", 
        legend.key = element_rect(colour = "transparent", fill = "white")), 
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
Assetsplotlist[[i]] <-  ggplot(Assetsplot[Assetsplot$V7 == i &
                               Assetsplot$Group %in% c("TVET", "UCT", "UCT-TVET"),], 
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
        axis.text.x  = element_text(angle=0, vjust=0.5, size=9)) 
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



## ----UCTuses, eval = TRUE, echo = FALSE, tidy=TRUE, warning=FALSE, message=FALSE, strip.white=TRUE----

UCTusemat <- as.matrix(sort(prop.table(table(investend$UCTmainuse))))



## ----5_ITTresults_all_main, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 9, fig.height = 3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat Endline 1 (left panel) and 2 (right panel) analysis of combatant support outcomes for all participants, with 95\\% confidence intervals. Positive (negative) values indicate pro-Taliban (pro-Government) support."----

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

ITTend1allplot <- ggplot(combineplot.ITTend1allplot[combineplot.ITTend1allplot$Group 
                                                    %in% c("TVET", "UCT", "UCT-TVET"),], 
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

ITTend2allplot <- ggplot(combineplot.ITTend2allplot[combineplot.ITTend2allplot$Group 
                                                    %in% c("TVET", "UCT", "UCT-TVET"),], 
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



## ----ITTresults_men_main_discussion, eval = TRUE, echo = FALSE, tidy=TRUE, fig.width = 10, fig.height = 7, out.width= "1\\linewidth", fig.align='center', fig.pos= 'H', warning=FALSE, message=FALSE, strip.white=TRUE----

##### ENDLINE 2 - MEN ######
# Endorse ITT endorse model estimates, listwise deletion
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

Dplot <- rbind(Dplot1[3,], Dplot2[3,], Dplot3[5,], Dplot4[3,], Dplot5[3,])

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

# versus estimates
RRaoggovdiff1 <- blocked.difffunc.rrversus(data = investend2.male, 
                          block = "block",
                          treat = "tvet",
                          rr.items1 = proaog, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

RRaoggovdiff2 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uct",
                          rr.items1 = proaog, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

RRaoggovdiff3 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "int",
                          rr.items1 = proaog, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

RRaoggovdiff4 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uctcond",
                          rr.items1 = proaog, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

RRaoggovdiff5 <- blocked.difffunc.rrversus(data = investend2.uctsub.male, 
                          block = "block",
                          treat = "uctonly",
                          rr.items1 = proaog, 
                          rr.items2 = progov, 
                          p = p, p1 = p1, p0 = p0)

RRaoggovdiff <- rbind(RRaoggovdiff1, RRaoggovdiff2, RRaoggovdiff3, RRaoggovdiff4, RRaoggovdiff5)
RRaoggovdiff$Estimate2 <- "RRaoggovdiff"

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

RRplot2 <- rbind(RRaoggovdiff, RRprogov, RRplot[1:25,], RRproaog, RRplot[26:45,])

RRplot2[,-c(5:6,8)] <- as.data.frame(lapply(RRplot2[,-c(5:6,8)], function(x) as.numeric(as.character(x))))

RRplot2$V7 <- sort(rep(1:12,5))

combineplot.ITTend2men <- rbind(Endorseplot, RRplot2) #rbind Endorse and RR plots



## ----6_ITTresults_vio_all, eval = TRUE, echo = FALSE, tidy=TRUE, fig.pos = 't!', fig.width = 9, fig.height = 3.3, out.width= "1\\linewidth", fig.align='center', warning=FALSE, message=FALSE, strip.white=TRUE, fig.cap="Intention-to-Treat analysis at Endline 2 on attitudes towards violence (left panel) and reported behavioral outcomes of violence in the past year (right panel) for all participants, with 95\\% confidence intervals."----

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

VioAtt2Allplot <- ggplot(VioAttplot[VioAttplot$Group 
                                   %in% c("TVET", "UCT", "UCT-TVET"),], 
                         aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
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
        #legend.text = element_text(size=6.4),
        #legend.key.size = unit(.8,"line"),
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

VioBeh2Allplot <- ggplot(VioBehplot[VioBehplot$Group 
                                   %in% c("TVET", "UCT", "UCT-TVET"),], 
                         aes(x = reorder(Question, as.numeric(V7)), y = Mean, 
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
        legend.position= "none")  


#plot
grid.arrange(VioAtt2Allplot, VioBeh2Allplot,
             nrow = 1,
             top = textGrob("Endline 2",
                            x = 0.065, 
                            y = 0.5, 
                            just = "left", 
                            gp = gpar(fontsize = 12)))


