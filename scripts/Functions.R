###################################
# INVEST Kandahar RCT             #
# Packages and Main Functions     #    
################################### 

#### Load packages #### 
require(scales, quietly = TRUE) #data and analysis packages
require(lmtest, quietly = TRUE) 
require(sandwich, quietly = TRUE)
require(Zelig, quietly = TRUE)
require(plyr, quietly = TRUE)
require(MASS, quietly = TRUE)
require(reshape2, quietly = TRUE)
require(coda, quietly = TRUE)
require(AER, quietly = TRUE)
require(mi, quietly = TRUE)

require(endorse, quietly = TRUE) #sensitive survey packages
require(list, quietly = TRUE)
require(rr, quietly = TRUE)

require(ggplot2, quietly = TRUE) #plotting packages
require(gridExtra, quietly = TRUE)
require(grid, quietly = TRUE)

require(knitr, quietly = TRUE) #document rendering packages
require(pander, quietly = TRUE)
require(xtable, quietly = TRUE)

require(doMC, quietly = TRUE)
require(doRNG, quietly = TRUE)

# Toggle for weights by block assigned size or block sample size

#weights <- "sample"
weights <- "blocksize"

####################
### ITT Analysis ###
####################

### Endline Diff

# Endline Diff estimates for Direct Questions

difffunc <- function(EC, ET){
  EChat <- mean(EC, na.rm = T)
  EChat.se <- sqrt(var(EC, na.rm = T) / sum(!is.na(EC))) 
  EChat.L <- EChat - (EChat.se * qnorm(0.975))
  EChat.U <-  EChat + (EChat.se * qnorm(0.975))
  
  EThat <- mean(ET, na.rm = T)
  EThat.se <- sqrt(var(ET, na.rm = T) / sum(!is.na(ET)))
  EThat.L <- EThat - (EThat.se * qnorm(0.975))
  EThat.U <-  EThat + (EThat.se * qnorm(0.975))
  
  Ediff <- EThat - EChat
  Ediff.se <- sqrt((var(EC, na.rm = T) / sum(!is.na(EC))) +
                    (var(ET, na.rm = T) / sum(!is.na(ET))))
  Ediff.L <- Ediff - (Ediff.se * qnorm(0.975))
  Ediff.U <-  Ediff + (Ediff.se * qnorm(0.975))

  diffs <- c(EThat, EChat, Ediff)
  diffs.se <- c(EThat.se, EChat.se, Ediff.se)
  diffs.L <- c(EThat.L, EChat.L, Ediff.L)
  diffs.U <-  c(EThat.U, EChat.U, Ediff.U)

  Dplot <- data.frame(V1 = diffs, 
                  V2 = diffs.se,
                  V3 = diffs.L, 
                  V4 = diffs.U, 
                  V5 = c("Treated Endline", 
                    "Control Endline", 
                    "ITT Post"),
                  V6 = c(1:3))
  
  return(Dplot)
}


#Endline pred prob diff estimates for Endorse (tvet, uct, or joi effects only)
endorsefit.difffunc <- function(fit, #endorse fit object with combined parameters, 
                                     #see endorse_models_parallel.R
                                data, #data
                                treat, # is it tvet, uct, or joi
                                sub #is it none, gender, or displacement
){

  if(treat == "tvet"){
    treatment <- "TVETassign"
  }else if(treat == "uct"){
    treatment <- "UCTassign"
  }else if(treat == "uctonly"){
    treatment <- "UCTassign"
  }else if(treat == "uctcond"){
    treatment <- "UCTassign"
  }else if(treat == "joi"){
    treatment <- "JOIassign"
  }

  if(sub == "female" | sub == "male"){
    covar <- "female"
  }else if(sub == "displaced" | sub == "native"){
    covar <- "displacement"
  }else if(sub == "younger" | sub == "older"){
    covar <- "younger"
  }else if(sub == "moreedu" | sub == "lessedu"){
    covar <- "moreedu"
  }else if(sub == "TVET3mos" | sub == "TVET6mos"){
    covar <- "TVET3mos"
  }
    
  fit.lambda <- mcmc(fit$combine$lambda
                         [(nrow(fit$combine$lambda)/2):
                         nrow(fit$combine$lambda),] /
                         sqrt(fit$combine$omega2
                         [(length(fit$combine$omega2)/2):
                         length(fit$combine$omega2)]))

  fit.lambda <- as.mcmc.list(fit.lambda)

  lambda.est <- do.call(rbind, fit.lambda)

  #predicted probs for each block
  blocknames <- as.character(sort(unique(data$block)))

  if(sub == "none"){
  #set up model matrices by treatment groups
  blockmatC <- as.data.frame(cbind(diag(1, length(blocknames)), 0)) # predicted probs for whole sample
  colnames(blockmatC) <- c(blocknames, treatment)
  rownames(blockmatC) <- blocknames

  blockmatT <- as.data.frame(cbind(diag(1, length(blocknames)), 1))
  colnames(blockmatT) <- c(blocknames, treatment)
  rownames(blockmatT) <- blocknames
  
  }else if(sub == "female" | sub == "displaced" | sub == "younger" |
           sub == "moreedu" | sub == "TVET3mos"){ # predicted probs with covar = 1
  
  blockmatC <- as.data.frame(cbind(diag(1, length(blocknames)), 0, 1)) # predicted probs for females or displaced
  colnames(blockmatC) <- c(blocknames, treatment, covar)
  rownames(blockmatC) <- blocknames

  blockmatT <- as.data.frame(cbind(diag(1, length(blocknames)), 1, 1))
  colnames(blockmatT) <- c(blocknames, treatment, covar)
  rownames(blockmatT) <- blocknames
  
  }else if(sub == "male" | sub == "native" | sub == "older" |
           sub == "lessedu" | sub == "TVET6mos"){  # predicted probs with covar = 0
  
  blockmatC <- as.data.frame(cbind(diag(1, length(blocknames)), 0, 0)) # predicted probs for males or natives
  colnames(blockmatC) <- c(blocknames, treatment, covar)
  rownames(blockmatC) <- blocknames

  blockmatT <- as.data.frame(cbind(diag(1, length(blocknames)), 1, 0))
  colnames(blockmatT) <- c(blocknames, treatment, covar)
  rownames(blockmatT) <- blocknames
  }

  blockpredC <- pnorm(as.matrix(blockmatC) %*% t(as.matrix(lambda.est))) #probit
  blockpredT <- pnorm(as.matrix(blockmatT) %*% t(as.matrix(lambda.est)))

  blockestC <- apply(blockpredC, 1, mean) #mean and variance by block
  blockvarC <- apply(blockpredC, 1, var)

  blockestT <- apply(blockpredT, 1, mean)
  blockvarT <- apply(blockpredT, 1, var)

  #aggregate blocks by taking weighted mean and se 
  weightsN <- table(fit$combine$village.indicator)/sum(table(fit$combine$village.indicator))

  endorseChat <- weighted.mean(blockestC, weightsN, na.rm = T)
  endorseChat.se <- sqrt(sum((weightsN^2) * (blockvarC)))
  endorseChat.L <- endorseChat - (endorseChat.se * qnorm(0.975))
  endorseChat.U <-  endorseChat + (endorseChat.se * qnorm(0.975))

  endorseThat <- weighted.mean(blockestT, weightsN, na.rm = T)
  endorseThat.se <- sqrt(sum((weightsN^2) * (blockvarT)))
  endorseThat.L <- endorseThat - (endorseThat.se * qnorm(0.975))
  endorseThat.U <-  endorseThat + (endorseThat.se * qnorm(0.975))

  #difference
  endorsediff <- endorseThat - endorseChat
  endorsediff.se <- sqrt(endorseThat.se^2 + endorseChat.se^2)
  endorsediff.L <- endorsediff - (endorsediff.se * qnorm(0.975))
  endorsediff.U <-  endorsediff + (endorsediff.se * qnorm(0.975))

  Mean <- c(endorseThat, endorseChat, endorsediff)
  SE <- c(endorseThat.se, endorseChat.se, endorsediff.se)
  CIL <- c(endorseThat.L, endorseChat.L, endorsediff.L)
  CIU <-  c(endorseThat.U, endorseChat.U, endorsediff.U)

  Dplot <- data.frame(
                  Mean = Mean, 
                  SE = SE, 
                  CIL = CIL, 
                  CIU = CIU,
                  Estimate = c("Treated Post", 
                    "Control Post", 
                    "ITT Post"),
                  Group = c(rep(toupper(treat), 3)),
                  V7 = c(1:3))
  
return(Dplot)
}

#Endline pred prob diff estimates for Endorse (int effects only)
endorsefit.difffunc.int <- function(fit, #endorse fit object with combined parameters, 
                                     #see endorse_models_parallel.R
                                data, #data
                                treat, # must be int
                                sub #is it none, gender, or displacement
){

  if(treat != "int")
    stop("This function for endorse estimates is only for interaction effects (INTassign).")

  if(sub == "female" | sub == "male"){
    covar <- "female"
  }else if(sub == "displaced" | sub == "native"){
    covar <- "displacement"
  }else if(sub == "younger" | sub == "older"){
    covar <- "younger"
  }else if(sub == "moreedu" | sub == "lessedu"){
    covar <- "moreedu"
  }else if(sub == "TVET3mos" | sub == "TVET6mos"){
    covar <- "TVET3mos"
  }
    
  fit.lambda <- mcmc(fit$combine$lambda
                         [(nrow(fit$combine$lambda)/2):
                         nrow(fit$combine$lambda),] /
                         sqrt(fit$combine$omega2
                         [(length(fit$combine$omega2)/2):
                         length(fit$combine$omega2)]))

  fit.lambda <- as.mcmc.list(fit.lambda)

  lambda.est <- do.call(rbind, fit.lambda)

  #predicted probs for each block
  blocknames <- as.character(sort(unique(data$block)))

  if(sub == "none"){
  #set up model matrices by treatment groups
  blockmatTT <- as.data.frame(cbind(diag(1, length(blocknames)), 1, 1, 1)) # TVET Treat, UCT Treat, Interaction
  colnames(blockmatTT) <- c(blocknames, "TVETassign", "UCTassign", "TVETassign*UCTassign")
  rownames(blockmatTT) <- blocknames

  blockmatCT <- as.data.frame(cbind(diag(1, length(blocknames)), 0, 1, 0)) # TVET Control, UCT Treat, Interaction
  colnames(blockmatCT) <- c(blocknames, "TVETassign", "UCTassign", "TVETassign*UCTassign")
  rownames(blockmatCT) <- blocknames
  
  blockmatTC <- as.data.frame(cbind(diag(1, length(blocknames)), 1, 0, 0)) # TVET Treat, UCT Control, Interaction
  colnames(blockmatTC) <- c(blocknames, "TVETassign", "UCTassign", "TVETassign*UCTassign")
  rownames(blockmatTC) <- blocknames
  
  blockmatCC <- as.data.frame(cbind(diag(1, length(blocknames)), 0, 0, 0)) # TVET Treat, UCT Treat, Interaction
  colnames(blockmatCC) <- c(blocknames, "TVETassign", "UCTassign", "TVETassign*UCTassign")
  rownames(blockmatCC) <- blocknames
 
  }else if(sub == "female" | sub == "displaced" | sub == "younger" |
           sub == "moreedu" | sub == "TVET3mos"){ # predicted probs with covar = 1
  
  blockmatTT <- as.data.frame(cbind(diag(1, length(blocknames)), 1, 1, 1, 1)) # TVET Treat, UCT Treat, covar, Interaction
  colnames(blockmatTT) <- c(blocknames, "TVETassign", "UCTassign", covar, "TVETassign*UCTassign")
  rownames(blockmatTT) <- blocknames

  blockmatCT <- as.data.frame(cbind(diag(1, length(blocknames)), 0, 1, 1, 0)) # TVET Control, UCT Treat, covar, Interaction
  colnames(blockmatCT) <- c(blocknames, "TVETassign", "UCTassign", covar, "TVETassign*UCTassign")
  rownames(blockmatCT) <- blocknames
  
  blockmatTC <- as.data.frame(cbind(diag(1, length(blocknames)), 1, 0, 1, 0)) # TVET Treat, UCT Control, covar, Interaction
  colnames(blockmatTC) <- c(blocknames, "TVETassign", "UCTassign", covar, "TVETassign*UCTassign")
  rownames(blockmatTC) <- blocknames
  
  blockmatCC <- as.data.frame(cbind(diag(1, length(blocknames)), 0, 0, 1, 0)) # TVET Treat, UCT Treat, covar, Interaction
  colnames(blockmatCC) <- c(blocknames, "TVETassign", "UCTassign", covar, "TVETassign*UCTassign")
  rownames(blockmatCC) <- blocknames  
  
  }else if(sub == "male" | sub == "native" | sub == "older" |
           sub == "lessedu" | sub == "TVET6mos"){  # predicted probs with covar = 0
  
  blockmatTT <- as.data.frame(cbind(diag(1, length(blocknames)), 1, 1, 0, 1)) # TVET Treat, UCT Treat, covar, Interaction
  colnames(blockmatTT) <- c(blocknames, "TVETassign", "UCTassign", covar, "TVETassign*UCTassign")
  rownames(blockmatTT) <- blocknames

  blockmatCT <- as.data.frame(cbind(diag(1, length(blocknames)), 0, 1, 0, 0)) # TVET Control, UCT Treat, covar, Interaction
  colnames(blockmatCT) <- c(blocknames, "TVETassign", "UCTassign", covar, "TVETassign*UCTassign")
  rownames(blockmatCT) <- blocknames
  
  blockmatTC <- as.data.frame(cbind(diag(1, length(blocknames)), 1, 0, 0, 0)) # TVET Treat, UCT Control, covar, Interaction
  colnames(blockmatTC) <- c(blocknames, "TVETassign", "UCTassign", covar, "TVETassign*UCTassign")
  rownames(blockmatTC) <- blocknames
  
  blockmatCC <- as.data.frame(cbind(diag(1, length(blocknames)), 0, 0, 0, 0)) # TVET Treat, UCT Treat, covar, Interaction
  colnames(blockmatCC) <- c(blocknames, "TVETassign", "UCTassign", covar, "TVETassign*UCTassign")
  rownames(blockmatCC) <- blocknames  
  
  }

  blockpredTT <- pnorm(as.matrix(blockmatTT) %*% t(as.matrix(lambda.est))) #probit
  blockpredCT <- pnorm(as.matrix(blockmatCT) %*% t(as.matrix(lambda.est)))
  blockpredTC <- pnorm(as.matrix(blockmatTC) %*% t(as.matrix(lambda.est))) 
  blockpredCC <- pnorm(as.matrix(blockmatCC) %*% t(as.matrix(lambda.est)))

  blockestTT <- apply(blockpredTT, 1, mean) #mean and variance by block
  blockvarTT <- apply(blockpredTT, 1, var)
  
  blockestCT <- apply(blockpredCT, 1, mean)
  blockvarCT <- apply(blockpredCT, 1, var)
  
  blockestTC <- apply(blockpredTC, 1, mean)
  blockvarTC <- apply(blockpredTC, 1, var)
  
  blockestCC <- apply(blockpredCC, 1, mean)
  blockvarCC <- apply(blockpredCC, 1, var)

  #aggregate blocks by taking weighted mean and se
  weightsN <- table(fit$combine$village.indicator)/sum(table(fit$combine$village.indicator))

  endorseTThat <- weighted.mean(blockestTT, weightsN, na.rm = T)
  endorseTThat.se <- sqrt(sum((weightsN^2) * (blockvarTT)))
  endorseTThat.L <- endorseTThat - (endorseTThat.se * qnorm(0.975))
  endorseTThat.U <-  endorseTThat + (endorseTThat.se * qnorm(0.975))
  
  endorseCThat <- weighted.mean(blockestCT, weightsN, na.rm = T)
  endorseCThat.se <- sqrt(sum((weightsN^2) * (blockvarCT)))
  endorseCThat.L <- endorseCThat - (endorseCThat.se * qnorm(0.975))
  endorseCThat.U <-  endorseCThat + (endorseCThat.se * qnorm(0.975))
  
  endorseTChat <- weighted.mean(blockestTC, weightsN, na.rm = T)
  endorseTChat.se <- sqrt(sum((weightsN^2) * (blockvarTC)))
  endorseTChat.L <- endorseTChat - (endorseTChat.se * qnorm(0.975))
  endorseTChat.U <-  endorseTChat + (endorseTChat.se * qnorm(0.975))
  
  endorseCChat <- weighted.mean(blockestCC, weightsN, na.rm = T)
  endorseCChat.se <- sqrt(sum((weightsN^2) * (blockvarCC)))
  endorseCChat.L <- endorseCChat - (endorseCChat.se * qnorm(0.975))
  endorseCChat.U <-  endorseCChat + (endorseCChat.se * qnorm(0.975))

  #calculate the local average interaction effect
  endorseLAIE <- (endorseTThat - endorseCThat) - (endorseTChat - endorseCChat)
  endorseLAIE.se <- sqrt(endorseTThat.se^2 + endorseCThat.se^2 + endorseTChat.se^2 + endorseCChat.se^2)
  endorseLAIE.L <- endorseLAIE - (endorseLAIE.se * qnorm(0.975))
  endorseLAIE.U <-  endorseLAIE + (endorseLAIE.se * qnorm(0.975))

  Mean <- c(endorseTThat, endorseCThat, endorseTChat, endorseCChat, endorseLAIE)
  SE <- c(endorseTThat.se, endorseCThat.se, endorseTChat.se, endorseCChat.se, endorseLAIE.se)
  CIL <- c(endorseTThat.L, endorseCThat.L, endorseTChat.L, endorseCChat.L, endorseLAIE.L)
  CIU <-  c(endorseTThat.U, endorseCThat.U, endorseTChat.U, endorseCChat.U, endorseLAIE.U)

  Dplot <- data.frame(
                  Mean = Mean, 
                  SE = SE, 
                  CIL = CIL, 
                  CIU = CIU,
                  Estimate = c("TT Post", "CT Post",
                    "TC Post", "CC Post", 
                    "ITT Post"),
                  Group = c(rep(toupper(treat), 5)),
                  V7 = c(1:5))
  
return(Dplot)
}

# Endline Diff estimates for List
list.difffunc <- function(EC.LC, ET.LC, EC.LT, ET.LT){
  Tdiff <- mean(ET.LT, na.rm = T) - mean(ET.LC, na.rm = T) #Treated
  Tdiff.se <- sqrt((var(ET.LT, na.rm = T) / sum(!is.na(ET.LT))) +
                   (var(ET.LC, na.rm = T) / sum(!is.na(ET.LC)))) 
  
  Tdiff.L <- Tdiff - (Tdiff.se * qnorm(0.975))
  Tdiff.U <- Tdiff + (Tdiff.se * qnorm(0.975))
  
  Cdiff <- mean(EC.LT, na.rm = T) - mean(EC.LC, na.rm = T)  #Control
  Cdiff.se <- sqrt((var(EC.LT, na.rm = T) / sum(!is.na(EC.LT))) +
                   (var(EC.LC, na.rm = T) / sum(!is.na(EC.LC))))      
  
  Cdiff.L <- Cdiff - (Cdiff.se * qnorm(0.975))
  Cdiff.U <- Cdiff + (Cdiff.se * qnorm(0.975))
  
  DD <- Tdiff - Cdiff
  DD.se <- sqrt(Tdiff.se^2 + Cdiff.se^2)

  DD.L <- DD - (DD.se * qnorm(0.975))
  DD.U <- DD + (DD.se * qnorm(0.975))

  diffs <- c(Tdiff, Cdiff, DD)
  diffs.se <- c(Tdiff.se, Cdiff.se, DD.se)
  diffs.L <- c(Tdiff.L, Cdiff.L, DD.L)
  diffs.U <- c(Tdiff.U, Cdiff.U, DD.U)
  
  Dplot <- data.frame(V1 = diffs, 
                  V2 = diffs.se,
                  V3 = diffs.L, 
                  V4 = diffs.U, 
                  V5 = c("Treated Endline", 
                    "Control Endline", 
                    "ITT Post"),
                  V6 = c(1:3))

  return(Dplot)
}

# Endline Diff estimates for RR
rr.difffunc <- function(EC, ET, p, p1, p0){
  b <- 1/(1 - p1 - p0)
  
  EChat <- (mean(EC, na.rm = T) - p1) / (1 - p1 - p0)
  EChat.se <- sqrt((var(EC, na.rm = T)*b^2) / sum(!is.na(EC)))
  EChat.L <- EChat - (EChat.se * qnorm(0.975))
  EChat.U <-  EChat + (EChat.se * qnorm(0.975))
  
  EThat <- (mean(ET, na.rm = T) - p1) / (1 - p1 - p0)
  EThat.se <- sqrt((var(ET, na.rm = T)*b^2) / sum(!is.na(ET)))
  EThat.L <- EThat - (EThat.se * qnorm(0.975))
  EThat.U <-  EThat + (EThat.se * qnorm(0.975))
  
  Ediff <- EThat - EChat
  Ediff.se <- sqrt(((var(EC, na.rm = T)*b^2) / sum(!is.na(EC))) +
                    ((var(ET, na.rm = T)*b^2) / sum(!is.na(ET))))
  Ediff.L <- Ediff - (Ediff.se * qnorm(0.975))
  Ediff.U <-  Ediff + (Ediff.se * qnorm(0.975))

  diffs <- c(EThat, EChat, Ediff)
  diffs.se <- c(EThat.se, EChat.se, Ediff.se)
  diffs.L <- c(EThat.L, EChat.L, Ediff.L)
  diffs.U <-  c(EThat.U, EChat.U, Ediff.U)

  Dplot <- data.frame(V1 = diffs, 
                  V2 = diffs.se,
                  V3 = diffs.L, 
                  V4 = diffs.U, 
                  V5 = c("Treated Endline", 
                    "Control Endline", 
                    "ITT Post"),
                  V6 = c(1:3))
  
  return(Dplot) 
}

# Endline Diff estimates aggregator for blocks 
blocked.difffunc <- function(data, 
                             block, #var in data for blocks
                             survey, #is it direct, endorse, list or rr
                             treat, #is it tvet, uct, joi, or int
                             direct.item, # for direct, the survey response variable
                             endorse.itemT, endorse.itemC, # for endorse, the endorse response vars
                             list.itemT, list.itemC, # for list, the list response vars
                             rr.item, p, p1, p0, ... # for rr, the rr item and parameters
                             ){
  
  blocks <- as.vector((unique(data[,c(block)])))
  
  Dplotblock <- data.frame(
                 Mean = numeric(),
                 SE = numeric(),
                 CIL = numeric(),
                 CIU = numeric(),
                 Est = character(),
                 PlotX = factor(),
                 block = character(),
                 blockN = numeric(),
                 stringsAsFactors=FALSE
                 )   
  
   ## get diff in means estimates by block
  
   for(i in 1:length(blocks)){ 
     
     
     if(treat == "tvet"){ #marginal effects of assigned to TVET treat vs control
       
      investblock <- data[data$block == blocks[i],]

      EC <- investblock[investblock$TVETassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "TREAT",]
      
      }else if(treat == "uct"){ #marginal effects of assigned to UCT treat vs control
       
      data <- data[is.na(data$UCTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      EC <- investblock[investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "uctonly"){ #effect of UCT conditional on TVET control
       
      data <- data[is.na(data$UCTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      EC <- investblock[investblock$TVETassign == "CONTROL" &
                        investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "CONTROL" &
                        investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "uctcond"){ #effect of UCT conditional on TVET treat
       
      data <- data[is.na(data$UCTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      EC <- investblock[investblock$TVETassign == "TREAT" &
                        investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "TREAT" &
                        investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "joi"){ #joint effects of assigned to both TVET and UCT vs assigned to none
        
      data <- data[is.na(data$JOIassign) == F,]
      
      investblock <- data[data$block == blocks[i],]

      EC <- investblock[investblock$TVETassign == "CONTROL"
                       & investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "TREAT"
                       & investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "int"){ # interaction effects over either individual effect
       
      data <- data[is.na(data$INTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      TT <- investblock[investblock$INTassign == "TT",]
      
      CT <- investblock[investblock$INTassign == "CT",]
      
      TC <- investblock[investblock$INTassign == "TC",]
      
      CC <- investblock[investblock$INTassign == "CC",]
      }
     
     if(survey == "direct"){

       if(treat != "int"){ #calculate diff in means
       ECQ <- EC[,c(direct.item)]
       ETQ <- ET[,c(direct.item)]
       
       Dplot <- difffunc(ECQ, ETQ)
       
       }else if(treat == "int"){ #calculate interaction effect
       TTQ <- TT[,c(direct.item)]
       CTQ <- CT[,c(direct.item)]
       TCQ <- TC[,c(direct.item)]
       CCQ <- CC[,c(direct.item)]
       
       TTCT <- difffunc(CTQ, TTQ)
       TCCC <- difffunc(CCQ, TCQ)
       
       INTE <- TTCT[3,1] - TCCC[3,1] #(TT - CT) - (TC - CC)
       INTE.se <- sqrt(TTCT[3,2]^2 + TCCC[3,2]^2)
       INTE.L <- INTE - (INTE.se * qnorm(0.975))
       INTE.U <- INTE + (INTE.se * qnorm(0.975))
       
       Dplot <- rbind(TTCT[1:2, -(5:6)], 
                      TCCC[1:2, -(5:6)],
                      c(INTE, INTE.se, INTE.L, INTE.U))
       Dplot$V5 <- c("TT Post", "CT Post", "TC Post", "CC Post", "ITT Post")
       Dplot$V6 <- 1:5
       
       }
       
       Dplot$block <- blocks[i]
       Dplot$blockN <- nrow(investblock)
       
       if(weights == "sample"){
         Dplot$blockN <- nrow(investblock[!is.na(investblock[,c(direct.item)]),])
       }
         
       Dplotblock <- rbind(Dplotblock, Dplot)
       
       Dplot <- NA
         
     }else if(survey == "list"){
       
       if(treat != "int"){ #calculate diff in means
       EC.LC <- EC[,c(list.itemC)] #endline control, list control
       ET.LC <- ET[,c(list.itemC)] #endline treat, list control
       EC.LT <- EC[,c(list.itemT)] #endline control, list treat
       ET.LT <- ET[,c(list.itemT)] #endline treat, list treat
         
       Dplot <- list.difffunc(EC.LC, ET.LC, EC.LT, ET.LT)
       
       } else if(treat == "int"){ #calculate interaction effect
       
       TT.LC <- TT[,c(list.itemC)]
       TT.LT <- TT[,c(list.itemT)]
       CT.LC <- CT[,c(list.itemC)]
       CT.LT <- CT[,c(list.itemT)]
       
       TTCT <- list.difffunc(CT.LC, TT.LC, CT.LT, TT.LT)
       
       TC.LC <- TC[,c(list.itemC)]
       TC.LT <- TC[,c(list.itemT)]
       CC.LC <- CC[,c(list.itemC)]
       CC.LT <- CC[,c(list.itemT)]
       
       TCCC <- list.difffunc(CC.LC, TC.LC, CC.LT, TC.LT)
       
       INTE <- TTCT[3,1] - TCCC[3,1] #(TT - CT) - (TC - CC)
       INTE.se <- sqrt(TTCT[3,2]^2 + TCCC[3,2]^2)
       INTE.L <- INTE - (INTE.se * qnorm(0.975))
       INTE.U <- INTE + (INTE.se * qnorm(0.975))
       
       Dplot <- rbind(TTCT[1:2,-(5:6)], 
                      TCCC[1:2, -(5:6)],
                      c(INTE, INTE.se, INTE.L, INTE.U))
       Dplot$V5 <- c("TT Post", "CT Post", "TC Post", "CC Post", "ITT Post")
       Dplot$V6 <- 1:5
       
       }
       
       Dplot$block <- blocks[i]
       Dplot$blockN <- nrow(investblock)
      
       if(weights == "sample"){
         Dplot$blockN <- nrow(investblock[!is.na(investblock[,c(list.itemC)]),]) +
                         nrow(investblock[!is.na(investblock[,c(list.itemT)]),])
       } 
       
       Dplotblock <- rbind(Dplotblock, Dplot)
       
       Dplot <- NA
       
     }else if(survey == "rr"){
       
       if(treat != "int"){ #calculate diff in means
       ECQ <- EC[,c(rr.item)]
       ETQ <- ET[,c(rr.item)]
         
       Dplot <- rr.difffunc(ECQ, ETQ, p, p1, p0)
       
       }else if(treat == "int"){ #calculate interaction effect
       TTQ <- TT[,c(rr.item)]
       CTQ <- CT[,c(rr.item)]
       TCQ <- TC[,c(rr.item)]
       CCQ <- CC[,c(rr.item)]
       
       TTCT <- rr.difffunc(CTQ, TTQ, p, p1, p0)
       TCCC <- rr.difffunc(CCQ, TCQ, p, p1, p0)
       
       INTE <- TTCT[3,1] - TCCC[3,1] #(TT - CT) - (TC - CC)
       INTE.se <- sqrt(TTCT[3,2]^2 + TCCC[3,2]^2)
       INTE.L <- INTE - (INTE.se * qnorm(0.975))
       INTE.U <- INTE + (INTE.se * qnorm(0.975))
       
       Dplot <- rbind(TTCT[1:2,-(5:6)], 
                      TCCC[1:2, -(5:6)],
                      c(INTE, INTE.se, INTE.L, INTE.U))
       Dplot$V5 <- c("TT Post", "CT Post", "TC Post", "CC Post", "ITT Post")
       Dplot$V6 <- 1:5
       
       }   
       Dplot$block <- blocks[i]
       Dplot$blockN <- nrow(investblock)
         
       if(weights == "sample"){
         Dplot$blockN <- nrow(investblock[!is.na(investblock[,c(rr.item)]),])
       }
         
       Dplotblock <- rbind(Dplotblock, Dplot)
       
       Dplot <- NA
         
       }
   }

  ## aggregate the blocks
  
  blockNA <- unique(Dplotblock[is.na(Dplotblock$V2) == T,]$block)
  
  if(length(blockNA) > 0){
    Dplotblock <- Dplotblock[-which(Dplotblock$block %in% blockNA),]
  }
  
  weightsN <- as.numeric(as.character(Dplotblock[Dplotblock$V6 == 1,]$blockN))/ #weights for each block
                   (sum(as.numeric(as.character(Dplotblock[Dplotblock$V6 == 1,]$blockN)))) 
  
  Mean <- tapply(as.numeric(as.character(Dplotblock$V1)), Dplotblock$V6, 
                 function(x) weighted.mean(x, weightsN, na.rm = T)) #weighted mean across blocks by estimate
  
  SE <- tapply(as.numeric(as.character(Dplotblock$V2)), Dplotblock$V6, 
                 function(x) sqrt(sum((weightsN^2) * (x^2))) ) #weighted SEs across blocks by estimate
  
  CIL <- Mean - (SE * qnorm(0.975))
  
  CIU <- Mean + (SE * qnorm(0.975))
  
  if(treat != "int"){
  Dplot <- data.frame(
                  Mean = Mean, 
                  SE = SE, 
                  CIL = CIL, 
                  CIU = CIU,
                  Estimate = c("Treated Post", 
                    "Control Post", 
                    "ITT Post"),
                  Group = c(rep(toupper(treat), 3)),
                  V7 = c(1:3))
  
  }else if(treat == "int"){
  Dplot <- data.frame(
                  Mean = Mean, 
                  SE = SE, 
                  CIL = CIL, 
                  CIU = CIU,
                  Estimate = c("TT Post", "CT Post",
                    "TC Post", "CC Post", 
                    "ITT Post"),
                  Group = c(rep(toupper(treat), 5)),
                  V7 = c(1:5)) 
  }
  
  return(Dplot)
}

# within block estimates and covariance for rr indices
rr.withinblock.index <- function(treat, #is it tvet, uct, joi, or int
                                 rr.items, #vector of rr items for the index 
                                 EC = NULL, ET = NULL, #data subset of treatment and control groups
                                 TT = NULL, CT = NULL, TC = NULL, CC = NULL,... #data subset of interaction groups
                                 ){
  
   Mublock <- data.frame(Mean = numeric(), 
                  Var = numeric(),
                  rr.item = numeric())
      
      for(j in 1:length(rr.items)){
     
       if(treat != "int"){ #calculate diff in means
       
       ECQ <- EC[,c(rr.items[j])]
       ETQ <- ET[,c(rr.items[j])]
         
       Dplot <- rr.difffunc(ECQ, ETQ, p, p1, p0)
       Mublock[j,1] <- Dplot[3, 1] #estimate within block b question j
       Mublock[j,2] <- (Dplot[3, 2])^2 #variance within block b question j
       Mublock[j,3] <- j
       
       }else if(treat == "int"){ #calculate interaction effect
       
       TTQ <- TT[,c(rr.items[j])]
       CTQ <- CT[,c(rr.items[j])]
       TCQ <- TC[,c(rr.items[j])]
       CCQ <- CC[,c(rr.items[j])]
       
       TTCT <- rr.difffunc(CTQ, TTQ, p, p1, p0)
       TCCC <- rr.difffunc(CCQ, TCQ, p, p1, p0)

       Mublock[j,1] <- TTCT[3,1] - TCCC[3,1] #(TT - CT) - (TC - CC) estimate within block b question j
       Mublock[j,2] <- TTCT[3,2]^2 + TCCC[3,2]^2 #variance within block b question j
       Mublock[j,3] <- j
       
       }   
      }
      
      # calculate covariance terms within block across questions
      COV <- 0 #not yet adjusted for rr probabilities
      
      if(treat != "int"){
        
        for(n in 1:(length(rr.items)-1)){
          for(m in (n+1):length(rr.items)){
            ECQn <- EC[,c(rr.items[n])]
            ETQn <- ET[,c(rr.items[n])]
            
            ECQm <- EC[,c(rr.items[m])]
            ETQm <- ET[,c(rr.items[m])]
            
            COVnm <- ( cov(ETQn[complete.cases(ETQn,ETQm)], ETQm[complete.cases(ETQn,ETQm)])/
              sum(complete.cases(ETQn,ETQm) == T) ) + #treated group within block b
            ( cov(ECQn[complete.cases(ECQn,ECQm)], ECQm[complete.cases(ECQn,ECQm)])/
              sum(complete.cases(ECQn,ECQm) == T) ) #control group within block b
            
            COV <- COV + COVnm
            
          }
        }
        
      }else if(treat == "int"){
        
        for(n in 1:(length(rr.items)-1)){
          for(m in (n+1):length(rr.items)){
            
            TTQn <- TT[,c(rr.items[n])]
            CTQn <- CT[,c(rr.items[n])]
            TCQn <- TC[,c(rr.items[n])]
            CCQn <- CC[,c(rr.items[n])]
            
            TTQm <- TT[,c(rr.items[m])]
            CTQm <- CT[,c(rr.items[m])]
            TCQm <- TC[,c(rr.items[m])]
            CCQm <- CC[,c(rr.items[m])]
            
            COVnm <- ( cov(TTQn[complete.cases(TTQn,TTQm)], TTQm[complete.cases(TTQn,TTQm)])/
              sum(complete.cases(TTQn,TTQm) == T) ) + #TT group within block b
            ( cov(CTQn[complete.cases(CTQn,CTQm)], CTQm[complete.cases(CTQn,CTQm)])/
              sum(complete.cases(CTQn,CTQm) == T) ) + #CT group within block b
            ( cov(TCQn[complete.cases(TCQn,TCQm)], TCQm[complete.cases(TCQn,TCQm)])/
              sum(complete.cases(TCQn,TCQm) == T) ) + #TC group within block b
            ( cov(CCQn[complete.cases(CCQn,CCQm)], CCQm[complete.cases(CCQn,CCQm)])/
              sum(complete.cases(CCQn,CCQm) == T) ) #CC group within block b
            
            COV <- COV + COVnm
            
          }
        }
      }
      
  out <- list(Mublock = Mublock, COV = COV)
  return(out) 
      
}


# Endline Diff estimates for RR index questions
blocked.difffunc.rrindex <- function(data, # for Pro-Tal or Pro-Gov index measures
                             block, #var in data for blocks
                             treat, #is it tvet, uct, joi, or int
                             rr.items, #vector of rr items for the index 
                             p, p1, p0, ... #the rr forced parameters
                             ){
  
  blocks <- as.vector((unique(data[,c(block)])))
  
  Muplotblock <- data.frame(
                 Mean = numeric(),
                 SE = numeric(),
                 block = character(),
                 blockN = numeric(),
                 stringsAsFactors=FALSE
                 )   
  
   ## get diff in means estimates by block
  
   for(i in 1:length(blocks)){ 
     
     if(treat == "tvet"){ #marginal effects of assigned to TVET treat vs control
       
      investblock <- data[data$block == blocks[i],]

      EC <- investblock[investblock$TVETassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "TREAT",]
     
      }else if(treat == "uct"){ #marginal effects of assigned to UCT treat vs control
       
      data <- data[is.na(data$UCTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      EC <- investblock[investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "uctonly"){ #effect of UCT conditional on TVET control
       
      data <- data[is.na(data$UCTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      EC <- investblock[investblock$TVETassign == "CONTROL" &
                        investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "CONTROL" &
                        investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "uctcond"){ #effect of UCT conditional on TVET treat
       
      data <- data[is.na(data$UCTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      EC <- investblock[investblock$TVETassign == "TREAT" &
                        investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "TREAT" &
                        investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "joi"){ #joint effects of assigned to both TVET and UCT vs assigned to none
        
      data <- data[is.na(data$JOIassign) == F,]
      
      investblock <- data[data$block == blocks[i],]

      EC <- investblock[investblock$TVETassign == "CONTROL"
                       & investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "TREAT"
                       & investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "int"){ # interaction effects over either individual effect
       
      data <- data[is.na(data$INTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      TT <- investblock[investblock$INTassign == "TT",]
      
      CT <- investblock[investblock$INTassign == "CT",]
      
      TC <- investblock[investblock$INTassign == "TC",]
      
      CC <- investblock[investblock$INTassign == "CC",]
      }
     
      # use rr.withinblock.index() to get within block, across questions estimates, var, and covar
     if(treat != "int"){
      
       Mublock <- rr.withinblock.index(treat,
                                       rr.items,
                                       EC = EC, ET = ET)$Mublock
       
       COV <- rr.withinblock.index(treat,
                                       rr.items,
                                       EC = EC, ET = ET)$COV
     
      }else if(treat == "int"){
        
       Mublock <- rr.withinblock.index(treat,
                                       rr.items,
                                       TT = TT, CT = CT, TC = TC, CC = CC)$Mublock
       
       COV <- rr.withinblock.index(treat,
                                   rr.items,
                                   TT = TT, CT = CT, TC = TC, CC = CC)$COV
     
     }
      
      # get the block level estimates and variance
       
       Muplotblock[i,1] <- mean(Mublock[,1], na.rm = T)
       Muplotblock[i,2] <- sqrt( 1/(length(rr.items)^2) * 
                            ( sum(Mublock[,2], na.rm = T) + 2*b^2*COV) )
         
       Muplotblock[i,3] <- blocks[i]
       Muplotblock[i,4] <- nrow(investblock)
         
   }

  ## aggregate the blocks
  
  blockNA <- unique(Muplotblock[is.na(Muplotblock$SE) == T,]$block)
  
  if(length(blockNA) > 0){
    Muplotblock <- Muplotblock[-which(Muplotblock$block %in% blockNA),]
  }
  
  weightsN <- as.numeric(as.character(Muplotblock$blockN))/ #weights for each block
                   (sum(as.numeric(as.character(Muplotblock$blockN)))) 
  
  Mean <- weighted.mean(Muplotblock$Mean, weightsN, na.rm = T) #weighted mean across blocks by estimate
  
  SE <- sqrt(sum((weightsN^2) * (Muplotblock$SE^2)))  #weighted SEs across blocks by estimate
  
  CIL <- Mean - (SE * qnorm(0.975))
  
  CIU <- Mean + (SE * qnorm(0.975))
  
  Dplot <- data.frame(
                  Mean = Mean, 
                  SE = SE, 
                  CIL = CIL, 
                  CIU = CIU,
                  Estimate = "ITT Post",
                  Group = toupper(treat),
                  V7 = 3)
  
  return(Dplot)
}

# Endline Diff estimates for RR index questions
blocked.difffunc.rrversus <- function(data, # for Pro-Tal versus Pro-Gov index measure
                             block, #var in data for blocks
                             treat, #is it tvet, uct, joi, or int
                             rr.items1, #vector of rr items for Pro-Tal
                             rr.items2, #vector of rr items for Pro-Gov
                             p, p1, p0, ... #the rr forced parameters
                             ){
  
  blocks <- as.vector((unique(data[,c(block)])))
  
  Muplotblockdiff <- data.frame(
                 Mean = numeric(),
                 SE = numeric(),
                 block = character(),
                 blockN = numeric(),
                 stringsAsFactors=FALSE
                 )   
  
   ## get diff in means estimates by block
  
   for(i in 1:length(blocks)){ 
     
     if(treat == "tvet"){ #marginal effects of assigned to TVET treat vs control
       
      investblock <- data[data$block == blocks[i],]

      EC <- investblock[investblock$TVETassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "TREAT",]
     
      }else if(treat == "uct"){ #marginal effects of assigned to UCT treat vs control
       
      data <- data[is.na(data$UCTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      EC <- investblock[investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "uctonly"){ #effect of UCT conditional on TVET control
       
      data <- data[is.na(data$UCTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      EC <- investblock[investblock$TVETassign == "CONTROL" &
                        investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "CONTROL" &
                        investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "uctcond"){ #effect of UCT conditional on TVET treat
       
      data <- data[is.na(data$UCTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      EC <- investblock[investblock$TVETassign == "TREAT" &
                        investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "TREAT" &
                        investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "joi"){ #joint effects of assigned to both TVET and UCT vs assigned to none
        
      data <- data[is.na(data$JOIassign) == F,]
      
      investblock <- data[data$block == blocks[i],]

      EC <- investblock[investblock$TVETassign == "CONTROL"
                       & investblock$UCTassign == "CONTROL",]
      
      ET <- investblock[investblock$TVETassign == "TREAT"
                       & investblock$UCTassign == "TREAT",] 
      
      }else if(treat == "int"){ # interaction effects over either individual effect
       
      data <- data[is.na(data$INTassign) == F,]
      
      investblock <- data[data$block == blocks[i],]
      
      TT <- investblock[investblock$INTassign == "TT",]
      
      CT <- investblock[investblock$INTassign == "CT",]
      
      TC <- investblock[investblock$INTassign == "TC",]
      
      CC <- investblock[investblock$INTassign == "CC",]
      }
     
      # use rr.withinblock.index() to get within block, across questions estimates, var, and covar
     if(treat != "int"){
      
       Mublock1 <- rr.withinblock.index(treat,
                                       rr.items1,
                                       EC = EC, ET = ET)$Mublock
       
       COV1 <- rr.withinblock.index(treat,
                                       rr.items1,
                                       EC = EC, ET = ET)$COV
       
       Mublock2 <- rr.withinblock.index(treat,
                                       rr.items2,
                                       EC = EC, ET = ET)$Mublock
       
       COV2 <- rr.withinblock.index(treat,
                                       rr.items2,
                                       EC = EC, ET = ET)$COV
     
      }else if(treat == "int"){
        
       Mublock1 <- rr.withinblock.index(treat,
                                       rr.items1,
                                       TT = TT, CT = CT, TC = TC, CC = CC)$Mublock
       
       COV1 <- rr.withinblock.index(treat,
                                   rr.items1,
                                   TT = TT, CT = CT, TC = TC, CC = CC)$COV
       
       Mublock2 <- rr.withinblock.index(treat,
                                       rr.items2,
                                       TT = TT, CT = CT, TC = TC, CC = CC)$Mublock
       
       COV2 <- rr.withinblock.index(treat,
                                   rr.items2,
                                   TT = TT, CT = CT, TC = TC, CC = CC)$COV
     
     }
      
      # calculate covariance terms within block across indices 
      COV <- 0 #not yet adjusted for rr probabilities
      
      if(treat != "int"){
        
        for(n in 1:(length(rr.items1))){
          for(m in 1:length(rr.items2)){
            ECQn <- EC[,c(rr.items1[n])]
            ETQn <- ET[,c(rr.items1[n])]
            
            ECQm <- EC[,c(rr.items2[m])]
            ETQm <- ET[,c(rr.items2[m])]
            
            COVnm <- ( cov(ETQn[complete.cases(ETQn,ETQm)], ETQm[complete.cases(ETQn,ETQm)])/
              sum(complete.cases(ETQn,ETQm) == T) ) + #treated group within block b
            ( cov(ECQn[complete.cases(ECQn,ECQm)], ECQm[complete.cases(ECQn,ECQm)])/
              sum(complete.cases(ECQn,ECQm) == T) ) #control group within block b
            
            COV <- COV + COVnm
            
          }
        }
        
      }else if(treat == "int"){
        
        for(n in 1:(length(rr.items1))){
          for(m in 1:length(rr.items2)){
            
            TTQn <- TT[,c(rr.items1[n])]
            CTQn <- CT[,c(rr.items1[n])]
            TCQn <- TC[,c(rr.items1[n])]
            CCQn <- CC[,c(rr.items1[n])]
            
            TTQm <- TT[,c(rr.items2[m])]
            CTQm <- CT[,c(rr.items2[m])]
            TCQm <- TC[,c(rr.items2[m])]
            CCQm <- CC[,c(rr.items2[m])]
            
            COVnm <- ( cov(TTQn[complete.cases(TTQn,TTQm)], TTQm[complete.cases(TTQn,TTQm)])/
              sum(complete.cases(TTQn,TTQm) == T) ) + #TT group within block b
            ( cov(CTQn[complete.cases(CTQn,CTQm)], CTQm[complete.cases(CTQn,CTQm)])/
              sum(complete.cases(CTQn,CTQm) == T) ) + #CT group within block b
            ( cov(TCQn[complete.cases(TCQn,TCQm)], TCQm[complete.cases(TCQn,TCQm)])/
              sum(complete.cases(TCQn,TCQm) == T) ) + #TC group within block b
            ( cov(CCQn[complete.cases(CCQn,CCQm)], CCQm[complete.cases(CCQn,CCQm)])/
              sum(complete.cases(CCQn,CCQm) == T) ) #CC group within block b
            
            COV <- COV + COVnm
            
          }
        }
      }
      
  
      # get the block level diff-in-indices estimates and variance
       
       Muplotblockdiff[i,1] <- mean(Mublock1[,1], na.rm = T) - mean(Mublock2[,1], na.rm = T)
       Var1 <- 1/(length(rr.items1)^2) * ( sum(Mublock1[,2], na.rm = T) + 2*b^2*COV1)
       Var2 <- 1/(length(rr.items2)^2) * ( sum(Mublock2[,2], na.rm = T) + 2*b^2*COV2)
       Cov <- 2*b^2/(length(rr.items1)*length(rr.items2))*COV
       
       Muplotblockdiff[i,2] <- sqrt(Var1 + Var2 - Cov)
       
       Muplotblockdiff[i,3] <- blocks[i]
       Muplotblockdiff[i,4] <- nrow(investblock)
         
   }
  
  ## aggregate the blocks
  
  blockNA <- unique(Muplotblockdiff[is.na(Muplotblockdiff$SE) == T,]$block)
  
  if(length(blockNA) > 0){
    Muplotblockdiff <- Muplotblockdiff[-which(Muplotblockdiff$block %in% blockNA),]
  }
  
  weightsN <- as.numeric(as.character(Muplotblockdiff$blockN))/ #weights for each block
                   (sum(as.numeric(as.character(Muplotblockdiff$blockN)))) 
  
  Mean <- weighted.mean(Muplotblockdiff$Mean, weightsN, na.rm = T) #weighted mean across blocks by estimate
  
  SE <- sqrt(sum((weightsN^2) * (Muplotblockdiff$SE^2)))  #weighted SEs across blocks by estimate
  
  CIL <- Mean - (SE * qnorm(0.975))
  
  CIU <- Mean + (SE * qnorm(0.975))
  
  Dplot <- data.frame(
                  Mean = Mean, 
                  SE = SE, 
                  CIL = CIL, 
                  CIU = CIU,
                  Estimate = "ITT Post",
                  Group = toupper(treat),
                  V7 = 3)
  
  return(Dplot)
}

###################
### IV Analysis ###
###################

# Wald Estimator
waldfunc <- function(survey, Ti, Zi, Yi, 
                     Yi.LT, Yi.LC, #list items
                     p, p1, p0, #rr items
                     ...){

  if(survey == "direct" | survey == "endorse"){
    Y1 <- Yi[Zi == 1] #subset Yi to treatassign
    Y0 <- Yi[Zi == 0]

    T1 <- Ti[Zi == 1] #subset Ti to treatassign
    T0 <- Ti[Zi == 0]

    N1 <- sum(!is.na((Yi[Zi == 1]))) #N of treatassign
    N0 <- sum(!is.na((Yi[Zi == 0])))

    # Calculate ITTy and ITTt
    ITTy <- (sum(Y1, na.rm = T)/N1) - (sum(Y0, na.rm = T)/N0)
    ITTt <- (sum(T1, na.rm = T)/N1) - (sum(T0, na.rm = T)/N0)

    # Components for AVar
    V.ITTy <- var(Y1, na.rm = T)/N1 + var(Y0, na.rm = T)/N0
    V.ITTt <- var(T1, na.rm = T)/N1 + var(T0, na.rm = T)/N0

    if(is.na(cov(Y1[complete.cases(Y1,T1)], T1[complete.cases(Y1,T1)])) == F){ #cov of Y1 and T1
      cov.Y1T1 <- cov(Y1[complete.cases(Y1,T1)], T1[complete.cases(Y1,T1)]) 
    } else{
      cov.Y1T1 <- 0             
    }

    if(is.na(cov(Y0[complete.cases(Y0,T0)], T0[complete.cases(Y0,T0)])) == F){ #cov of Y0 and T1 
      cov.Y0T0 <- cov(Y0[complete.cases(Y0,T0)], T0[complete.cases(Y0,T0)]) 
    } else{
      cov.Y0T0 <- 0             
    }

    Cov.ITTy.ITTt <- cov.Y1T1/N1 + cov.Y0T0/N0 

  }else if(survey == "list"){
    
    Y1.LT <- Yi.LT[Zi == 1] #subset Yi to treatassign, List Treat
    Y0.LT <- Yi.LT[Zi == 0]
    
    Y1.LC <- Yi.LC[Zi == 1] #subset Yi to treatassign, List Control
    Y0.LC <- Yi.LC[Zi == 0]

    T1 <- Ti[Zi == 1] #subset Ti to treatassign
    T0 <- Ti[Zi == 0]

    N1 <- sum(!is.na((Yi[Zi == 1]))) #N of treatassign
    N0 <- sum(!is.na((Yi[Zi == 0])))

    # Calculate ITTy and ITTt
    ITTy <- (mean(Y1.LT, na.rm = T) - mean(Y1.LC, na.rm = T)) -
              (mean(Y0.LT, na.rm = T) - mean(Y0.LC, na.rm = T))  
    ITTt <- (sum(T1, na.rm = T)/N1) - (sum(T0, na.rm = T)/N0)

    # Components for AVar
    V.ITTy <- (var(Y1.LT, na.rm = T) / sum(!is.na(Y1.LT))) +
              (var(Y1.LC, na.rm = T) / sum(!is.na(Y1.LC))) +
              (var(Y0.LT, na.rm = T) / sum(!is.na(Y0.LT))) +
              (var(Y0.LC, na.rm = T) / sum(!is.na(Y0.LC)))
    
    V.ITTt <- var(T1, na.rm = T)/N1 + var(T0, na.rm = T)/N0

    if(is.na(cov(Y1.LT[complete.cases(Y1.LT,T1)], T1[complete.cases(Y1.LT,T1)])) == F){ #cov of Y1.LT and T1
      cov.Y1.LT.T1 <- cov(Y1.LT[complete.cases(Y1.LT,T1)], T1[complete.cases(Y1.LT,T1)]) 
    } else{
      cov.Y1.LT.T1 <- 0             
    }
    
    if(is.na(cov(Y1.LC[complete.cases(Y1.LC,T1)], T1[complete.cases(Y1.LC,T1)])) == F){ #cov of Y1.LC and T1
      cov.Y1.LC.T1 <- cov(Y1.LC[complete.cases(Y1.LC,T1)], T1[complete.cases(Y1.LC,T1)]) 
    } else{
      cov.Y1.LC.T1 <- 0             
    }
    
    if(is.na(cov(Y0.LT[complete.cases(Y0.LT,T0)], T0[complete.cases(Y0.LT,T0)])) == F){ #cov of Y0.LT and T0
      cov.Y0.LT.T0 <- cov(Y0.LT[complete.cases(Y0.LT,T0)], T0[complete.cases(Y0.LT,T0)]) 
    } else{
      cov.Y0.LT.T0 <- 0             
    }
    
    if(is.na(cov(Y0.LC[complete.cases(Y0.LC,T0)], T0[complete.cases(Y0.LC,T0)])) == F){ #cov of Y0.LC and T0
      cov.Y0.LC.T0 <- cov(Y0.LC[complete.cases(Y0.LC,T0)], T0[complete.cases(Y0.LC,T0)]) 
    } else{
      cov.Y0.LC.T0 <- 0             
    }

    Cov.ITTy.ITTt <- cov.Y1.LT.T1/N1 + cov.Y1.LC.T1/N1 + cov.Y0.LT.T0/N0 + cov.Y0.LC.T0/N0
          
  }else if(survey == "rr"){
    
    b <- 1/(1 - p1 - p0)
    
    Y1 <- Yi[Zi == 1] #subset Yi to treatassign
    Y0 <- Yi[Zi == 0]

    T1 <- Ti[Zi == 1] #subset Ti to treatassign
    T0 <- Ti[Zi == 0]

    N1 <- sum(!is.na((Yi[Zi == 1]))) #N of treatassign
    N0 <- sum(!is.na((Yi[Zi == 0])))

    # Calculate ITTy and ITTt 
    ITTy <- (((sum(Y1, na.rm = T)/N1) - p1) / (1 - p1 - p0)) - #account for rr forced probs
            (((sum(Y0, na.rm = T)/N0) - p1) / (1 - p1 - p0))
    
    ITTt <- (sum(T1, na.rm = T)/N1) - (sum(T0, na.rm = T)/N0)

    # Components for AVar
    V.ITTy <- (var(Y1, na.rm = T)*b^2)/N1 + (var(Y0, na.rm = T)*b^2)/N0
    
    V.ITTt <- var(T1, na.rm = T)/N1 + var(T0, na.rm = T)/N0

    if(is.na(cov(Y1[complete.cases(Y1,T1)], T1[complete.cases(Y1,T1)])) == F){ #cov of Y1 and T1
      cov.Y1T1 <- cov(Y1[complete.cases(Y1,T1)], T1[complete.cases(Y1,T1)]) 
    } else{
      cov.Y1T1 <- 0             
    }

    if(is.na(cov(Y0[complete.cases(Y0,T0)], T0[complete.cases(Y0,T0)])) == F){ #cov of Y0 and T1 
      cov.Y0T0 <- cov(Y0[complete.cases(Y0,T0)], T0[complete.cases(Y0,T0)]) 
    } else{
      cov.Y0T0 <- 0             
    }

    Cov.ITTy.ITTt <- (cov.Y1T1/N1 + cov.Y0T0/N0)*b      
  }
  
  Wplot <- data.frame(ITTy = ITTy,
                      ITTt = ITTt,
                      V.ITTy = V.ITTy, 
                      V.ITTt = V.ITTt,
                      Cov.ITTy.ITTt = Cov.ITTy.ITTt)
  
  return(Wplot)
}


# Wald block aggregator for tvet, uct, joi IV effects
blocked.waldfunc <- function(data, #investend 
                             block, #var in data for blocks
                             survey, #is it direct, endorse, list or rr
                             treat, #is it tvet, uct, or joi
                             complyvar, #variable indicating compliance
                             direct.item, # for direct and endorse responses
                             list.itemT, list.itemC, # for list, the list response vars
                             rr.item, p, p1, p0 # for rr, the rr item and parameters
                             ){
  
 blocks <- as.vector((unique(data[,c(block)])))
 
 Wplotblock <- data.frame(
                 Wald = numeric(),
                 SE = numeric(),
                 CIL = numeric(),
                 CIU = numeric(),
                 block = character(),
                 blockN = numeric(),
                 stringsAsFactors=FALSE
                 )   
 
   for(i in 1:length(blocks)){ 
    
     
     if(treat == "tvet"){

       investblock <- data[data$block == blocks[i],]
       
       Zi <- ifelse(investblock$TVETassign == "CONTROL", 0,
               ifelse(investblock$TVETassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]

     }else if(treat == "uct"){
       
       data <- data[is.na(data$UCTassign) == F,]
      
       investblock <- data[data$block == blocks[i],]
    
       Zi <- ifelse(investblock$UCTassign == "CONTROL", 0,
               ifelse(investblock$UCTassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
    
     }else if(treat == "uctonly"){ #effect of UCT conditional on TVET control
       
       data <- data[is.na(data$UCTassign) == F,]
       
       investblock <- data[data$block == blocks[i],] 
       
       Zi <- ifelse(investblock$TVETassign == "CONTROL" &
                    investblock$UCTassign == "CONTROL", 0,
             ifelse(investblock$TVETassign == "CONTROL" &
                    investblock$UCTassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
       
      }else if(treat == "uctcond"){ #effect of UCT conditional on TVET treat
       
       data <- data[is.na(data$UCTassign) == F,]
       
       investblock <- data[data$block == blocks[i],] 
       
       Zi <- ifelse(investblock$TVETassign == "TREAT" &
                    investblock$UCTassign == "CONTROL", 0,
             ifelse(investblock$TVETassign == "TREAT" &
                    investblock$UCTassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]

       }else if(treat == "joi"){
       
       data <- data[is.na(data$JOIassign) == F,]
      
       investblock <- data[data$block == blocks[i],]
    
       Zi <- ifelse(investblock$JOIassign == "CONTROL", 0,
               ifelse(investblock$JOIassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
     }

     if(survey == "direct" | survey == "endorse"){ #for endorse, use S parameter as 'direct' response

       Yi <- investblock[,c(direct.item)]
       
       Wplot <- waldfunc(survey, Ti = Ti, Zi = Zi, Yi = Yi)
       Wplot$block <- blocks[i]
       Wplot$blockN <- nrow(investblock)
         
       if(weights == "sample"){
         Wplot$blockN <- nrow(investblock[!is.na(investblock[,c(direct.item)]),])
       }
       
       Wplotblock <- rbind(Wplotblock, Wplot)
       
       Wplot <- NA
       
     }else if(survey == "list"){
       
       Yi.LT <- investblock[,c(list.itemT)] #List treated responses
       Yi.LC <- investblock[,c(list.itemC)] #List control responses
       Yi <- ifelse(!is.na(Yi.LT), Yi.LT, Yi.LC) #combined Yi to see which NA is real NA
       
       Wplot <- waldfunc(survey, Ti = Ti, Zi = Zi, Yi = Yi, Yi.LT = Yi.LT, Yi.LC = Yi.LC)
       Wplot$block <- blocks[i]
       Wplot$blockN <- nrow(investblock)
       
       if(weights == "sample"){
         Wplot$blockN <- nrow(investblock[!is.na(investblock[,c(list.itemC)]),]) +
                         nrow(investblock[!is.na(investblock[,c(list.itemT)]),])
       }
       
       Wplotblock <- rbind(Wplotblock, Wplot)
       
       Wplot <- NA
       
     }else if(survey == "rr"){
       
       Yi <- investblock[,c(rr.item)]
       
       Wplot <- waldfunc(survey, Ti = Ti, Zi = Zi, Yi = Yi,
                         p = p, p1 = p1, p0 = p0)
       Wplot$block <- blocks[i]
       Wplot$blockN <- nrow(investblock)
       
       if(weights == "sample"){
         Wplot$blockN <- nrow(investblock[!is.na(investblock[,c(rr.item)]),])
       }
       
       Wplotblock <- rbind(Wplotblock, Wplot)
       
       Wplot <- NA
         
      }
  }
  ## aggregate the blocks
  
  blockNA <- unique(Wplotblock[is.na(Wplotblock$V.ITTy) == T,]$block)
  
  if(length(blockNA) > 0){
    Wplotblock <- Wplotblock[-which(Wplotblock$block %in% blockNA),]
  }
   
  weightsN <- as.numeric(as.character(Wplotblock$blockN))/(sum(as.numeric(as.character(Wplotblock$blockN))))
  
  ## Neyman stratification
  ITTy <- sum(weightsN * as.numeric(as.character(Wplotblock$ITTy)), na.rm = T)
  ITTt <- sum(weightsN * as.numeric(as.character(Wplotblock$ITTt)), na.rm = T)
  
  Est <- ITTy / ITTt
  
  V.ITTy <- sum(weightsN^2 * as.numeric(as.character(Wplotblock$V.ITTy)), na.rm = T)
  V.ITTt <- sum(weightsN^2 * as.numeric(as.character(Wplotblock$V.ITTt)), na.rm = T)
  
  Cov.ITTy.ITTt <- sum(weightsN^2 * as.numeric(as.character(Wplotblock$Cov.ITTy.ITTt)), na.rm = T)
    
  avar <- (1/ITTt^4) * ( (ITTt^2 * V.ITTy) + (ITTy^2 * V.ITTt) - (2 * ITTy * ITTt * Cov.ITTy.ITTt) ) 

  SE <- sqrt(avar)
  
  CIL <- Est - (SE * qnorm(0.975))
  
  CIU <- Est + (SE * qnorm(0.975))
  
  Wplot <- data.frame(
                  Est = Est, 
                  SE = SE, 
                  CIL = CIL, 
                  CIU = CIU,
                  Estimate = "IV Post",
                  Group = toupper(treat)
                  )
  
  return(Wplot)  
}


# Wald estimates for RR index 
blocked.waldfunc.rrindex <- function(data, #investend 
                             block, #var in data for blocks
                             treat, #is it tvet, uct, or joi
                             complyvar, #variable indicating compliance
                             rr.items, # rr index items
                             p, p1, p0 # rr parameters
                             ){
  
 blocks <- as.vector((unique(data[,c(block)])))
 
 Wplotblock <-   data.frame(
                 Wald = numeric(),
                 SE = numeric(),
                 block = character(),
                 blockN = numeric(),
                 stringsAsFactors=FALSE
                 )   
 
   for(i in 1:length(blocks)){ 
    
     if(treat == "tvet"){

       investblock <- data[data$block == blocks[i],]
       
       EC <- investblock[investblock$TVETassign == "CONTROL",]
      
       ET <- investblock[investblock$TVETassign == "TREAT",]
      
       Zi <- ifelse(investblock$TVETassign == "CONTROL", 0,
               ifelse(investblock$TVETassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]

     }else if(treat == "uct"){
       
       data <- data[is.na(data$UCTassign) == F,]
      
       investblock <- data[data$block == blocks[i],]
       
       EC <- investblock[investblock$UCTassign == "CONTROL",]
      
       ET <- investblock[investblock$UCTassign == "TREAT",] 
    
       Zi <- ifelse(investblock$UCTassign == "CONTROL", 0,
               ifelse(investblock$UCTassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
       
     }else if(treat == "uctonly"){ #effect of UCT conditional on TVET control
       
       data <- data[is.na(data$UCTassign) == F,]
       
       investblock <- data[data$block == blocks[i],] 
       
       EC <- investblock[investblock$TVETassign == "CONTROL" &
                        investblock$UCTassign == "CONTROL",]
      
       ET <- investblock[investblock$TVETassign == "CONTROL" &
                           investblock$UCTassign == "TREAT",] 
       
       Zi <- ifelse(investblock$TVETassign == "CONTROL" &
                    investblock$UCTassign == "CONTROL", 0,
             ifelse(investblock$TVETassign == "CONTROL" &
                    investblock$UCTassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
    
     }else if(treat == "uctcond"){ #effect of UCT conditional on TVET treat
       
       data <- data[is.na(data$UCTassign) == F,]
       
       investblock <- data[data$block == blocks[i],] 
       
       EC <- investblock[investblock$TVETassign == "TREAT" &
                        investblock$UCTassign == "CONTROL",]
      
       ET <- investblock[investblock$TVETassign == "TREAT" &
                           investblock$UCTassign == "TREAT",] 
       
       Zi <- ifelse(investblock$TVETassign == "TREAT" &
                    investblock$UCTassign == "CONTROL", 0,
             ifelse(investblock$TVETassign == "TREAT" &
                    investblock$UCTassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
    
     }else if(treat == "joi"){
       
       data <- data[is.na(data$JOIassign) == F,]
      
       investblock <- data[data$block == blocks[i],]
       
       EC <- investblock[investblock$TVETassign == "CONTROL"
                       & investblock$UCTassign == "CONTROL",]
      
       ET <- investblock[investblock$TVETassign == "TREAT"
                       & investblock$UCTassign == "TREAT",] 
    
       Zi <- ifelse(investblock$JOIassign == "CONTROL", 0,
               ifelse(investblock$JOIassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
     }

      b <- 1/(1 - p1 - p0)
    
      T1 <- Ti[Zi == 1] #subset Ti to treatassign
      T0 <- Ti[Zi == 0]
      
    # Calculate ITTy and ITTt 
      
      ITTyq <- Covytq <- rep(NA, length(rr.items))
      
      for(j in 1:length(rr.items)){ 
        
        Yi <- investblock[,c(rr.items[j])]
        Y1 <- Yi[Zi == 1] #subset Yi to treatassign
        Y0 <- Yi[Zi == 0]
        
        N1 <- sum(!is.na((Yi[Zi == 1]))) #N of treatassign
        N0 <- sum(!is.na((Yi[Zi == 0])))
        
        ITTyq[j] <- (((sum(Y1, na.rm = T)/N1) - p1) / (1 - p1 - p0)) - #account for rr forced probs
                    (((sum(Y0, na.rm = T)/N0) - p1) / (1 - p1 - p0))
        
        #check covariance exists between Yi and Ti
        if(is.na(cov(Y1[complete.cases(Y1,T1)], T1[complete.cases(Y1,T1)])) == F){ #cov of Y1 and T1
        cov.Y1T1 <- cov(Y1[complete.cases(Y1,T1)], T1[complete.cases(Y1,T1)]) 
        } else{
        cov.Y1T1 <- 0             
        }

        if(is.na(cov(Y0[complete.cases(Y0,T0)], T0[complete.cases(Y0,T0)])) == F){ #cov of Y0 and T1 
        cov.Y0T0 <- cov(Y0[complete.cases(Y0,T0)], T0[complete.cases(Y0,T0)]) 
        } else{
        cov.Y0T0 <- 0             
        }
        
        Covytq[j] <- (b/N1 * cov.Y1T1) + (b/N0 * cov.Y0T0)

      }
      
      ITTt <- (sum(T1, na.rm = T)/N1) - (sum(T0, na.rm = T)/N0)

      # Wald Estimate
      ITTy <- (sum(ITTyq))/length(rr.items)
      
      # Components for AVar
      Mublock <- rr.withinblock.index(treat,
                                    rr.items,
                                    EC = EC, ET = ET)$Mublock
       
      COV <- rr.withinblock.index(treat,
                                rr.items,
                                EC = EC, ET = ET)$COV
       
      V.ITTy <- 1/(length(rr.items)^2) * 
              ( sum(Mublock[,2], na.rm = T) + 2*b^2*COV) 
    
      V.ITTt <- var(T1, na.rm = T)/N1 + var(T0, na.rm = T)/N0
    
      Cov.ITTy.ITTt <- (sum(Covytq))/length(rr.items)

      Wplot <- data.frame(ITTy = ITTy,
                    ITTt = ITTt,
                    V.ITTy = V.ITTy,
                    V.ITTt = V.ITTt,
                    Cov.ITTy.ITTt = Cov.ITTy.ITTt,
                    block = blocks[i],
                    blockN = nrow(investblock)
      )
 
       
       if(weights == "sample"){
         Wplot$blockN <- nrow(investblock[!is.na(investblock[,c(rr.item)]),])
       }
       
       Wplotblock <- rbind(Wplotblock, Wplot)
       
       Wplot <- NA
      
 }
 
  ## aggregate the blocks
  
  blockNA <- unique(Wplotblock[is.na(Wplotblock$SE) == T,]$block)
  
  if(length(blockNA) > 0){
    Wplotblock <- Wplotblock[-which(Wplotblock$block %in% blockNA),]
  }
   
  weightsN <- as.numeric(as.character(Wplotblock$blockN))/(sum(as.numeric(as.character(Wplotblock$blockN))))
  
  ## Neyman stratification
  ITTy <- sum(weightsN * as.numeric(as.character(Wplotblock$ITTy)), na.rm = T)
  ITTt <- sum(weightsN * as.numeric(as.character(Wplotblock$ITTt)), na.rm = T)
  
  Est <- ITTy / ITTt
  
  V.ITTy <- sum(weightsN^2 * as.numeric(as.character(Wplotblock$V.ITTy)), na.rm = T)
  V.ITTt <- sum(weightsN^2 * as.numeric(as.character(Wplotblock$V.ITTt)), na.rm = T)
  
  Cov.ITTy.ITTt <- sum(weightsN^2 * as.numeric(as.character(Wplotblock$Cov.ITTy.ITTt)), na.rm = T)
    
  avar <- (1/ITTt^4) * ( (ITTt^2 * V.ITTy) + (ITTy^2 * V.ITTt) - (2 * ITTy * ITTt * Cov.ITTy.ITTt) ) 

  SE <- sqrt(avar)
  
  CIL <- Est - (SE * qnorm(0.975))
  
  CIU <- Est + (SE * qnorm(0.975))
  
  Wplot <- data.frame(
                  Est = Est, 
                  SE = SE, 
                  CIL = CIL, 
                  CIU = CIU,
                  Estimate = "IV Post",
                  Group = toupper(treat)
                  )
  
  return(Wplot)  
}


# Wald estimates for RR versus index 
blocked.waldfunc.rrversus <- function(data, #investend 
                             block, #var in data for blocks
                             treat, #is it tvet, uct, or joi
                             complyvar, #variable indicating compliance
                             rr.items1, #vector of rr items for Pro-Tal
                             rr.items2, #vector of rr items for Pro-Gov
                             p, p1, p0 # rr parameters
                             ){
  
 blocks <- as.vector((unique(data[,c(block)])))
 
 Wplotblock <- data.frame(
                 Wald = numeric(),
                 SE = numeric(),
                 block = character(),
                 blockN = numeric(),
                 stringsAsFactors=FALSE
                 )   
 
   for(i in 1:length(blocks)){ 
    
     if(treat == "tvet"){

       investblock <- data[data$block == blocks[i],]
       
       EC <- investblock[investblock$TVETassign == "CONTROL",]
      
       ET <- investblock[investblock$TVETassign == "TREAT",]
      
       Zi <- ifelse(investblock$TVETassign == "CONTROL", 0,
               ifelse(investblock$TVETassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]

     }else if(treat == "uct"){
       
       data <- data[is.na(data$UCTassign) == F,]
      
       investblock <- data[data$block == blocks[i],]
       
       EC <- investblock[investblock$UCTassign == "CONTROL",]
      
       ET <- investblock[investblock$UCTassign == "TREAT",] 
    
       Zi <- ifelse(investblock$UCTassign == "CONTROL", 0,
               ifelse(investblock$UCTassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
       
     }else if(treat == "uctonly"){ #effect of UCT conditional on TVET control
       
       data <- data[is.na(data$UCTassign) == F,]
       
       investblock <- data[data$block == blocks[i],] 
       
       EC <- investblock[investblock$TVETassign == "CONTROL" &
                        investblock$UCTassign == "CONTROL",]
      
       ET <- investblock[investblock$TVETassign == "CONTROL" &
                        investblock$UCTassign == "TREAT",] 
       
       Zi <- ifelse(investblock$TVETassign == "CONTROL" &
                    investblock$UCTassign == "CONTROL", 0,
             ifelse(investblock$TVETassign == "CONTROL" &
                    investblock$UCTassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
       
     }else if(treat == "uctcond"){ #effects of UCT conditional on TVET treat
       
       data <- data[is.na(data$UCTassign) == F,]
       
       investblock <- data[data$block == blocks[i],] 
       
       EC <- investblock[investblock$TVETassign == "TREAT" &
                        investblock$UCTassign == "CONTROL",]
      
       ET <- investblock[investblock$TVETassign == "TREAT" &
                        investblock$UCTassign == "TREAT",] 
       
       Zi <- ifelse(investblock$TVETassign == "TREAT" &
                    investblock$UCTassign == "CONTROL", 0,
             ifelse(investblock$TVETassign == "TREAT" &
                    investblock$UCTassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
    
     }else if(treat == "joi"){
       
       data <- data[is.na(data$JOIassign) == F,]
      
       investblock <- data[data$block == blocks[i],]
       
       EC <- investblock[investblock$TVETassign == "CONTROL"
                       & investblock$UCTassign == "CONTROL",]
      
       ET <- investblock[investblock$TVETassign == "TREAT"
                       & investblock$UCTassign == "TREAT",] 
    
       Zi <- ifelse(investblock$JOIassign == "CONTROL", 0,
               ifelse(investblock$JOIassign == "TREAT", 1, NA))
       
       Ti <- investblock[,c(complyvar)]
     }

      b <- 1/(1 - p1 - p0)
    
      T1 <- Ti[Zi == 1] #subset Ti to treatassign
      T0 <- Ti[Zi == 0]
      
    # Calculate ITTy and ITTt 
      
      ITTyo <- Covyto <- rep(NA, length(rr.items1)) #pro-Tal items
      ITTyg <- Covytg <- rep(NA, length(rr.items2)) #pro-Gov items
      
      for(j in 1:length(rr.items1)){ 
        
        Yi <- investblock[,c(rr.items1[j])]
        Y1 <- Yi[Zi == 1] #subset Yi to treatassign
        Y0 <- Yi[Zi == 0]
        
        N1 <- sum(!is.na((Yi[Zi == 1]))) #N of treatassign
        N0 <- sum(!is.na((Yi[Zi == 0])))
        
        ITTyo[j] <- (((sum(Y1, na.rm = T)/N1) - p1) / (1 - p1 - p0)) - #account for rr forced probs
                    (((sum(Y0, na.rm = T)/N0) - p1) / (1 - p1 - p0))
        
        #check covariance exists between Yi and Ti
        if(is.na(cov(Y1[complete.cases(Y1,T1)], T1[complete.cases(Y1,T1)])) == F){ #cov of Y1 and T1
        cov.Y1T1 <- cov(Y1[complete.cases(Y1,T1)], T1[complete.cases(Y1,T1)]) 
        } else{
        cov.Y1T1 <- 0             
        }

        if(is.na(cov(Y0[complete.cases(Y0,T0)], T0[complete.cases(Y0,T0)])) == F){ #cov of Y0 and T1 
        cov.Y0T0 <- cov(Y0[complete.cases(Y0,T0)], T0[complete.cases(Y0,T0)]) 
        } else{
        cov.Y0T0 <- 0             
        }
        
        Covyto[j] <- (b/N1 * cov.Y1T1) + (b/N0 * cov.Y0T0)

      }
      
      for(k in 1:length(rr.items2)){ 
        
        Yi <- investblock[,c(rr.items2[k])]
        Y1 <- Yi[Zi == 1] #subset Yi to treatassign
        Y0 <- Yi[Zi == 0]
        
        N1 <- sum(!is.na((Yi[Zi == 1]))) #N of treatassign
        N0 <- sum(!is.na((Yi[Zi == 0])))
        
        ITTyg[k] <- (((sum(Y1, na.rm = T)/N1) - p1) / (1 - p1 - p0)) - #account for rr forced probs
                    (((sum(Y0, na.rm = T)/N0) - p1) / (1 - p1 - p0))
        
        #check covariance exists between Yi and Ti
        if(is.na(cov(Y1[complete.cases(Y1,T1)], T1[complete.cases(Y1,T1)])) == F){ #cov of Y1 and T1
        cov.Y1T1 <- cov(Y1[complete.cases(Y1,T1)], T1[complete.cases(Y1,T1)]) 
        } else{
        cov.Y1T1 <- 0             
        }

        if(is.na(cov(Y0[complete.cases(Y0,T0)], T0[complete.cases(Y0,T0)])) == F){ #cov of Y0 and T1 
        cov.Y0T0 <- cov(Y0[complete.cases(Y0,T0)], T0[complete.cases(Y0,T0)]) 
        } else{
        cov.Y0T0 <- 0             
        }
        
        Covytg[k] <- (b/N1 * cov.Y1T1) + (b/N0 * cov.Y0T0)

      }
      
      ITTt <- (sum(T1, na.rm = T)/N1) - (sum(T0, na.rm = T)/N0)

      # Wald Estimate
      ITTy <- (sum(ITTyo))/length(rr.items1) - (sum(ITTyg))/length(rr.items2)
  
      # Components for AVar
      Mublock1 <- rr.withinblock.index(treat,
                                       rr.items1,
                                       EC = EC, ET = ET)$Mublock
       
      COV1 <- rr.withinblock.index(treat,
                                       rr.items1,
                                       EC = EC, ET = ET)$COV
       
      Mublock2 <- rr.withinblock.index(treat,
                                       rr.items2,
                                       EC = EC, ET = ET)$Mublock
       
      COV2 <- rr.withinblock.index(treat,
                                       rr.items2,
                                       EC = EC, ET = ET)$COV
      
      # calculate covariance terms within block across indices 
      COV <- 0 #not yet adjusted for rr probabilities
      
      for(n in 1:(length(rr.items1))){
          for(m in 1:length(rr.items2)){
            ECQn <- EC[,c(rr.items1[n])]
            ETQn <- ET[,c(rr.items1[n])]
            
            ECQm <- EC[,c(rr.items2[m])]
            ETQm <- ET[,c(rr.items2[m])]
            
            COVnm <- ( cov(ETQn[complete.cases(ETQn,ETQm)], ETQm[complete.cases(ETQn,ETQm)])/
              sum(complete.cases(ETQn,ETQm) == T) ) + #treated group within block b
            ( cov(ECQn[complete.cases(ECQn,ECQm)], ECQm[complete.cases(ECQn,ECQm)])/
              sum(complete.cases(ECQn,ECQm) == T) ) #control group within block b
            
            COV <- COV + COVnm
            
          }
      }
      
      Var1 <- 1/(length(rr.items1)^2) * ( sum(Mublock1[,2], na.rm = T) + 2*b^2*COV1)
      Var2 <- 1/(length(rr.items2)^2) * ( sum(Mublock2[,2], na.rm = T) + 2*b^2*COV2)
      Cov <- 2*b^2/(length(rr.items1)*length(rr.items2))*COV
      
      V.ITTy <- Var1 + Var2 - Cov
    
      V.ITTt <- var(T1, na.rm = T)/N1 + var(T0, na.rm = T)/N0
    
      Cov.ITTy.ITTt <- (sum(Covyto))/length(rr.items1) - (sum(Covytg))/length(rr.items2)

      Wplot <- data.frame(ITTy = ITTy,
                          ITTt = ITTt,
                          V.ITTy = V.ITTy,
                          V.ITTt = V.ITTt,
                          Cov.ITTy.ITTt = Cov.ITTy.ITTt,
                      block = blocks[i],
                      blockN = nrow(investblock)
      )
 
       
       if(weights == "sample"){
         Wplot$blockN <- nrow(investblock[!is.na(investblock[,c(rr.item)]),])
       }
       
       Wplotblock <- rbind(Wplotblock, Wplot)
       
       Wplot <- NA
      
 }
 
  ## aggregate the blocks
  blockNA <- unique(Wplotblock[is.na(Wplotblock$SE) == T,]$block)
  
  if(length(blockNA) > 0){
    Wplotblock <- Wplotblock[-which(Wplotblock$block %in% blockNA),]
  }
   
  weightsN <- as.numeric(as.character(Wplotblock$blockN))/(sum(as.numeric(as.character(Wplotblock$blockN))))
  
  ## Neyman stratification
  ITTy <- sum(weightsN * as.numeric(as.character(Wplotblock$ITTy)), na.rm = T)
  ITTt <- sum(weightsN * as.numeric(as.character(Wplotblock$ITTt)), na.rm = T)
  
  Est <- ITTy / ITTt
  
  V.ITTy <- sum(weightsN^2 * as.numeric(as.character(Wplotblock$V.ITTy)), na.rm = T)
  V.ITTt <- sum(weightsN^2 * as.numeric(as.character(Wplotblock$V.ITTt)), na.rm = T)
  
  Cov.ITTy.ITTt <- sum(weightsN^2 * as.numeric(as.character(Wplotblock$Cov.ITTy.ITTt)), na.rm = T)
    
  avar <- (1/ITTt^4) * ( (ITTt^2 * V.ITTy) + (ITTy^2 * V.ITTt) - (2 * ITTy * ITTt * Cov.ITTy.ITTt) ) 

  SE <- sqrt(avar)
  
  CIL <- Est - (SE * qnorm(0.975))
  
  CIU <- Est + (SE * qnorm(0.975))
  
  Wplot <- data.frame(
                  Est = Est, 
                  SE = SE, 
                  CIL = CIL, 
                  CIU = CIU,
                  Estimate = "IV Post",
                  Group = toupper(treat)
                  )
  
  return(Wplot)  
}


#############################
### Missing Data Analysis ###
#############################

# Endline Diff mi estimates aggregator for blocks 
blocked.difffunc.mi <- function(data, #investend list of mi dataframes
                                block, #var in data for blocks
                                survey, #is it direct, endorse, list or rr
                                treat, #is it tvet, uct, joi, or int
                                direct.item, # for direct, the survey response variable
                                endorse.itemT, endorse.itemC, # for endorse, the endorse response vars
                                list.itemT, list.itemC, # for list, the list response vars
                                rr.item, p, p1, p0 # for rr, the rr item and parameters
){
  
  Dplotmi <- lapply(data, function(x){blocked.difffunc( #function over the mi chains
    x,
    block, 
    survey,
    treat,
    direct.item, 
    endorse.itemT, endorse.itemC,
    list.itemT, list.itemC, 
    rr.item, p, p1, p0)})
  
  # combine estimates and var for imputations
  Means <- rowMeans(cbind(as.numeric(as.character(Dplotmi[[1]][[1]])),
                          as.numeric(as.character(Dplotmi[[2]][[1]])),
                          as.numeric(as.character(Dplotmi[[3]][[1]])),
                          as.numeric(as.character(Dplotmi[[4]][[1]]))))
  
  VarWithin <- (cbind(as.numeric(as.character(Dplotmi[[1]][[2]])),
                      as.numeric(as.character(Dplotmi[[2]][[2]])),
                      as.numeric(as.character(Dplotmi[[3]][[2]])),
                      as.numeric(as.character(Dplotmi[[4]][[2]]))))^2
  
  BetImp <- rowSums((cbind(
    as.numeric(as.character(Dplotmi[[1]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[2]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[3]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[4]][[1]])) - Means)^2))
  
  m <- length(data) #number of chains
  
  Var <- rowMeans(VarWithin) + ((1 + 1/m) * (1/(m-1)) * BetImp) #mi variance formula
  
  SE <- sqrt(Var)
  
  CIL <- Means - (SE * qnorm(0.975))
  
  CIU <- Means + (SE * qnorm(0.975))
  
  Dplot <- Dplotmi[[1]] #keep template for output
  
  Dplot$Mean <- Means
  Dplot$SE <- SE
  Dplot$CIL <- CIL
  Dplot$CIU <- CIU
  
  return(Dplot)
}


# Endline Diff mi RR index estimates aggregator for blocks 
blocked.difffunc.rrindex.mi <- function(data, # for Pro-Tal or Pro-Gov index measures
                                block, #var in data for blocks
                                treat, #is it tvet, uct, joi, or int
                                rr.items, #vector of rr items for the index 
                                p, p1, p0, ... #the rr forced parameters
){
  
  Dplotmi <- lapply(data, function(x){blocked.difffunc.rrindex( #function over the mi chains
    x,
    block, 
    treat,
    rr.items, 
    p, p1, p0)})
  
  # combine estimates and var for imputations
  Means <- rowMeans(cbind(as.numeric(as.character(Dplotmi[[1]][[1]])),
                          as.numeric(as.character(Dplotmi[[2]][[1]])),
                          as.numeric(as.character(Dplotmi[[3]][[1]])),
                          as.numeric(as.character(Dplotmi[[4]][[1]]))))
  
  VarWithin <- (cbind(as.numeric(as.character(Dplotmi[[1]][[2]])),
                      as.numeric(as.character(Dplotmi[[2]][[2]])),
                      as.numeric(as.character(Dplotmi[[3]][[2]])),
                      as.numeric(as.character(Dplotmi[[4]][[2]]))))^2
  
  BetImp <- rowSums((cbind(
    as.numeric(as.character(Dplotmi[[1]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[2]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[3]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[4]][[1]])) - Means)^2))
  
  m <- length(data) #number of chains
  
  Var <- rowMeans(VarWithin) + ((1 + 1/m) * (1/(m-1)) * BetImp) #mi variance formula
  
  SE <- sqrt(Var)
  
  CIL <- Means - (SE * qnorm(0.975))
  
  CIU <- Means + (SE * qnorm(0.975))
  
  Dplot <- Dplotmi[[1]] #keep template for output
  
  Dplot$Mean <- Means
  Dplot$SE <- SE
  Dplot$CIL <- CIL
  Dplot$CIU <- CIU
  
  return(Dplot)
}

# Endline Diff mi RR versus estimates aggregator for blocks 
blocked.difffunc.rrversus.mi <- function(data, # for Pro-Tal versus Pro-Gov index measure
                                 block, #var in data for blocks
                                 treat, #is it tvet, uct, joi, or int
                                 rr.items1, #vector of rr items for Pro-Tal
                                 rr.items2, #vector of rr items for Pro-Gov
                                 p, p1, p0, ... #the rr forced parameters
){ 
  
  Dplotmi <- lapply(data, function(x){blocked.difffunc.rrversus( #function over the mi chains
    x,
    block, 
    treat,
    rr.items1,
    rr.items2,
    p, p1, p0)})
  
  # combine estimates and var for imputations
  Means <- rowMeans(cbind(as.numeric(as.character(Dplotmi[[1]][[1]])),
                          as.numeric(as.character(Dplotmi[[2]][[1]])),
                          as.numeric(as.character(Dplotmi[[3]][[1]])),
                          as.numeric(as.character(Dplotmi[[4]][[1]]))))
  
  VarWithin <- (cbind(as.numeric(as.character(Dplotmi[[1]][[2]])),
                      as.numeric(as.character(Dplotmi[[2]][[2]])),
                      as.numeric(as.character(Dplotmi[[3]][[2]])),
                      as.numeric(as.character(Dplotmi[[4]][[2]]))))^2
  
  BetImp <- rowSums((cbind(
    as.numeric(as.character(Dplotmi[[1]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[2]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[3]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[4]][[1]])) - Means)^2))
  
  m <- length(data) #number of chains
  
  Var <- rowMeans(VarWithin) + ((1 + 1/m) * (1/(m-1)) * BetImp) #mi variance formula
  
  SE <- sqrt(Var)
  
  CIL <- Means - (SE * qnorm(0.975))
  
  CIU <- Means + (SE * qnorm(0.975))
  
  Dplot <- Dplotmi[[1]] #keep template for output
  
  Dplot$Mean <- Means
  Dplot$SE <- SE
  Dplot$CIL <- CIL
  Dplot$CIU <- CIU
  
  return(Dplot)
}

# Endline mi pred prob estimates for endorse (tvet, uct, or joi effects only)
endorsefit.difffunc.mi <- function(fit, #endorse fit mi object with combined parameters, 
                                        #see endorse_models_parallel_mi.R
                                data, #data
                                treat, # is it tvet, uct, joi
                                sub #is it none, gender, or displacement
){
  
  
  Dplotmi <- lapply(fit, function(x){endorsefit.difffunc( #function over the mi chains
                                x, 
                                data[[1]], #data is only to get unique blocks, will be same over chains
                                treat, 
                                sub)})
  
  # combine estimates and var for imputations
  Means <- rowMeans(cbind(as.numeric(as.character(Dplotmi[[1]][[1]])),
                          as.numeric(as.character(Dplotmi[[2]][[1]])),
                          as.numeric(as.character(Dplotmi[[3]][[1]])),
                          as.numeric(as.character(Dplotmi[[4]][[1]]))))
  
  VarWithin <- (cbind(as.numeric(as.character(Dplotmi[[1]][[2]])),
                      as.numeric(as.character(Dplotmi[[2]][[2]])),
                      as.numeric(as.character(Dplotmi[[3]][[2]])),
                      as.numeric(as.character(Dplotmi[[4]][[2]]))))^2
  
  BetImp <- rowSums(cbind(
    as.numeric(as.character(Dplotmi[[1]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[2]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[3]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[4]][[1]])) - Means)^2)
  
  m <- length(data) #number of chains
  
  Var <- rowMeans(VarWithin) + ((1 + 1/m) * (1/(m-1)) * BetImp) #mi variance formula
  
  SE <- sqrt(Var)
  
  CIL <- Means - (SE * qnorm(0.975))
  
  CIU <- Means + (SE * qnorm(0.975))
  
  Dplot <- Dplotmi[[1]] #keep template for output
  
  Dplot$Mean <- Means
  Dplot$SE <- SE
  Dplot$CIL <- CIL
  Dplot$CIU <- CIU
  
  return(Dplot)
}

# Endline mi pred prob estimates for endorse (int effects only)
endorsefit.difffunc.int.mi <- function(fit, #endorse fit mi object with combined parameters, 
                                        #see endorse_models_parallel_mi.R
                                data, #data
                                treat, # int only
                                sub #is it none, gender, or displacement
){
  
  
  Dplotmi <- lapply(fit, function(x){endorsefit.difffunc.int( #function over the mi chains
                                x, 
                                data[[1]], #data is only to get unique blocks, will be same over chains
                                treat, 
                                sub)})
  
  # combine estimates and var for imputations
  Means <- rowMeans(cbind(as.numeric(as.character(Dplotmi[[1]][[1]])),
                          as.numeric(as.character(Dplotmi[[2]][[1]])),
                          as.numeric(as.character(Dplotmi[[3]][[1]])),
                          as.numeric(as.character(Dplotmi[[4]][[1]]))))
  
  VarWithin <- (cbind(as.numeric(as.character(Dplotmi[[1]][[2]])),
                      as.numeric(as.character(Dplotmi[[2]][[2]])),
                      as.numeric(as.character(Dplotmi[[3]][[2]])),
                      as.numeric(as.character(Dplotmi[[4]][[2]]))))^2
  
  BetImp <- rowSums(cbind(
    as.numeric(as.character(Dplotmi[[1]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[2]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[3]][[1]])) - Means,
    as.numeric(as.character(Dplotmi[[4]][[1]])) - Means)^2)
  
  m <- length(data) #number of chains
  
  Var <- rowMeans(VarWithin) + ((1 + 1/m) * (1/(m-1)) * BetImp) #mi variance formula
  
  SE <- sqrt(Var)
  
  CIL <- Means - (SE * qnorm(0.975))
  
  CIU <- Means + (SE * qnorm(0.975))
  
  Dplot <- Dplotmi[[1]] #keep template for output
  
  Dplot$Mean <- Means
  Dplot$SE <- SE
  Dplot$CIL <- CIL
  Dplot$CIU <- CIU
  
  return(Dplot)
}

# Wald mi estimates aggregator for blocks 
blocked.waldfunc.mi <- function(data, #investend list of mi dataframes
                             block, #var in data for blocks
                             survey, #is it direct, endorse, list or rr
                             treat, #is it tvet, uct, or joi
                             complyvar, #variable indicating compliance
                             direct.item, # for direct and endorse responses
                             list.itemT, list.itemC, # for list, the list response vars
                             rr.item, p, p1, p0 # for rr, the rr item and parameters
){
  
    Wplotmi <- lapply(data, function(x){blocked.waldfunc( #function over the mi chains
    x,
    block, 
    survey,
    treat,
    complyvar,
    direct.item, 
    list.itemT, list.itemC, 
    rr.item, p, p1, p0)})
  
  # combine estimates and var for imputations
  Means <- rowMeans(cbind(as.numeric(as.character(Wplotmi[[1]][[1]])),
                          as.numeric(as.character(Wplotmi[[2]][[1]])),
                          as.numeric(as.character(Wplotmi[[3]][[1]])),
                          as.numeric(as.character(Wplotmi[[4]][[1]]))))
  
  VarWithin <- (cbind(as.numeric(as.character(Wplotmi[[1]][[2]])),
                      as.numeric(as.character(Wplotmi[[2]][[2]])),
                      as.numeric(as.character(Wplotmi[[3]][[2]])),
                      as.numeric(as.character(Wplotmi[[4]][[2]]))))^2
  
  BetImp <- rowSums((cbind(
    as.numeric(as.character(Wplotmi[[1]][[1]])) - Means,
    as.numeric(as.character(Wplotmi[[2]][[1]])) - Means,
    as.numeric(as.character(Wplotmi[[3]][[1]])) - Means,
    as.numeric(as.character(Wplotmi[[4]][[1]])) - Means)^2))
  
  m <- length(data) #number of chains
  
  Var <- rowMeans(VarWithin) + ((1 + 1/m) * (1/(m-1)) * BetImp) #mi variance formula
  
  SE <- sqrt(Var)
  
  CIL <- Means - (SE * qnorm(0.975))
  
  CIU <- Means + (SE * qnorm(0.975))
  
  Wplot <- Wplotmi[[1]] #keep template for output
  
  Wplot$Est <- Means
  Wplot$SE <- SE
  Wplot$CIL <- CIL
  Wplot$CIU <- CIU
  
  return(Wplot)
}

# Blocked TSLS mi estimates aggregator for blocks 
blocked.TSLSfunc.mi <- function(data, #investendmi
                             block, #var in data for blocks
                             survey, #is it direct, endorse, list or rr
                             treat, #must be int
                             direct.item, # for direct and endorse responses
                             list.itemT, list.itemC, # for list, the list response vars
                             rr.item, p, p1, p0 # for rr, the rr item and parameters
                             ){ #List of mi estimates and ses from TSLS regressions
    
    TSLSplot.mi <- lapply(data, function(x){blocked.TSLSfunc( #function over the mi chains
    x,
    block, 
    survey,
    treat,
    direct.item, 
    list.itemT, list.itemC, 
    rr.item, p, p1, p0)})
  
  # combine estimates and var for imputations
  Means <- rowMeans(cbind(as.numeric(as.character(TSLSplot.mi[[1]][[1]])),
                          as.numeric(as.character(TSLSplot.mi[[2]][[1]])),
                          as.numeric(as.character(TSLSplot.mi[[3]][[1]])),
                          as.numeric(as.character(TSLSplot.mi[[4]][[1]]))))
  
  VarWithin <- (cbind(as.numeric(as.character(TSLSplot.mi[[1]][[2]])),
                      as.numeric(as.character(TSLSplot.mi[[2]][[2]])),
                      as.numeric(as.character(TSLSplot.mi[[3]][[2]])),
                      as.numeric(as.character(TSLSplot.mi[[4]][[2]]))))^2
  
  BetImp <- rowSums((cbind(
    as.numeric(as.character(TSLSplot.mi[[1]][[1]])) - Means,
    as.numeric(as.character(TSLSplot.mi[[2]][[1]])) - Means,
    as.numeric(as.character(TSLSplot.mi[[3]][[1]])) - Means,
    as.numeric(as.character(TSLSplot.mi[[4]][[1]])) - Means)^2))
  
  m <- length(TSLSplot.mi) #number of chains
  
  Var <- rowMeans(VarWithin) + ((1 + 1/m) * (1/(m-1)) * BetImp) #mi variance formula
  
  SE <- sqrt(Var)
  
  CIL <- Means - (SE * qnorm(0.975))
  
  CIU <- Means + (SE * qnorm(0.975))
  
  TSLSplot <- TSLSplot.mi[[1]] #keep template for output
  
  TSLSplot$Est <- Means
  TSLSplot$SE <- SE
  TSLSplot$CIL <- CIL
  TSLSplot$CIU <- CIU
  
  return(TSLSplot)
  
}

# Wald mi rr index estimates aggregator for blocks 
blocked.waldfunc.rrindex.mi <- function(data, #investend list of mi dataframes
                             block, #var in data for blocks
                             treat, #is it tvet, uct, or joi
                             complyvar, #variable indicating compliance
                             rr.items, #vector of rr index questions
                             p, p1, p0 # rr parameters
){
  
    Wplotmi <- lapply(data, function(x){blocked.waldfunc.rrindex( #function over the mi chains
    x,
    block, 
    treat,
    complyvar,
    rr.items, 
    p, p1, p0)})
  
  # combine estimates and var for imputations
  Means <- rowMeans(cbind(as.numeric(as.character(Wplotmi[[1]][[1]])),
                          as.numeric(as.character(Wplotmi[[2]][[1]])),
                          as.numeric(as.character(Wplotmi[[3]][[1]])),
                          as.numeric(as.character(Wplotmi[[4]][[1]]))))
  
  VarWithin <- (cbind(as.numeric(as.character(Wplotmi[[1]][[2]])),
                      as.numeric(as.character(Wplotmi[[2]][[2]])),
                      as.numeric(as.character(Wplotmi[[3]][[2]])),
                      as.numeric(as.character(Wplotmi[[4]][[2]]))))^2
  
  BetImp <- rowSums((cbind(
    as.numeric(as.character(Wplotmi[[1]][[1]])) - Means,
    as.numeric(as.character(Wplotmi[[2]][[1]])) - Means,
    as.numeric(as.character(Wplotmi[[3]][[1]])) - Means,
    as.numeric(as.character(Wplotmi[[4]][[1]])) - Means)^2))
  
  m <- length(data) #number of chains
  
  Var <- rowMeans(VarWithin) + ((1 + 1/m) * (1/(m-1)) * BetImp) #mi variance formula
  
  SE <- sqrt(Var)
  
  CIL <- Means - (SE * qnorm(0.975))
  
  CIU <- Means + (SE * qnorm(0.975))
  
  Wplot <- Wplotmi[[1]] #keep template for output
  
  Wplot$Est <- Means
  Wplot$SE <- SE
  Wplot$CIL <- CIL
  Wplot$CIU <- CIU
  
  return(Wplot)
}

# Wald mi rr index versus estimates aggregator for blocks 
blocked.waldfunc.rrversus.mi <- function(data, #investend list of mi dataframes
                             block, #var in data for blocks
                             treat, #is it tvet, uct, or joi
                             complyvar, #variable indicating compliance
                             rr.items1, #pro-Tal questions
                             rr.items2, #pro-Gov rr questions
                             p, p1, p0 # rr parameters
){
  
    Wplotmi <- lapply(data, function(x){blocked.waldfunc.rrversus( #function over the mi chains
    x,
    block, 
    treat,
    complyvar,
    rr.items1,
    rr.items2,
    p, p1, p0)})
  
  # combine estimates and var for imputations
  Means <- rowMeans(cbind(as.numeric(as.character(Wplotmi[[1]][[1]])),
                          as.numeric(as.character(Wplotmi[[2]][[1]])),
                          as.numeric(as.character(Wplotmi[[3]][[1]])),
                          as.numeric(as.character(Wplotmi[[4]][[1]]))))
  
  VarWithin <- (cbind(as.numeric(as.character(Wplotmi[[1]][[2]])),
                      as.numeric(as.character(Wplotmi[[2]][[2]])),
                      as.numeric(as.character(Wplotmi[[3]][[2]])),
                      as.numeric(as.character(Wplotmi[[4]][[2]]))))^2
  
  BetImp <- rowSums((cbind(
    as.numeric(as.character(Wplotmi[[1]][[1]])) - Means,
    as.numeric(as.character(Wplotmi[[2]][[1]])) - Means,
    as.numeric(as.character(Wplotmi[[3]][[1]])) - Means,
    as.numeric(as.character(Wplotmi[[4]][[1]])) - Means)^2))
  
  m <- length(data) #number of chains
  
  Var <- rowMeans(VarWithin) + ((1 + 1/m) * (1/(m-1)) * BetImp) #mi variance formula
  
  SE <- sqrt(Var)
  
  CIL <- Means - (SE * qnorm(0.975))
  
  CIU <- Means + (SE * qnorm(0.975))
  
  Wplot <- Wplotmi[[1]] #keep template for output
  
  Wplot$Est <- Means
  Wplot$SE <- SE
  Wplot$CIL <- CIL
  Wplot$CIU <- CIU
  
  return(Wplot)
}

#### PLOTTING FUNCTIONS

grid_arrange_shared_legend <- function(...) {
    plots <- list(...)
    g <- ggplotGrob(plots[[1]] + theme(legend.position="bottom"))$grobs
    legend <- g[[which(sapply(g, function(x) x$name) == "guide-box")]]
    lheight <- sum(legend$height)
    grid.arrange(
        do.call(arrangeGrob, lapply(plots, function(x)
            x + theme(legend.position="none"))),
        legend,
        ncol = 1,
        heights = unit.c(unit(.98, "npc") - lheight, lheight),
        top = title)
}
