#######################################
# INVEST Kandahar RCT                 #
# Data Prep for Imputed datasets      #
# Mi Step 3                           #
#######################################

# Bring in mi cleaned data
load("data/investmidata.RData") 
investcross <- read.csv("data/INVEST_Cross_anon.csv", header = T) #load original investcross data to get reg_nos of those who came to both endlines

# Separate baseline, endline, endline 2
investbasemi <- lapply(investpanelmi, function(x){x[x$endline == 0,]})
investendmi <- lapply(investpanelmi, function(x){x[x$endline == 1,]})
investend2mi <- lapply(investpanelmi, function(x){x[x$endline == 2,]})

#subset down to only those who came to BOTH endline 1 and 2
endlineboth_reg_no <- investcross[investcross$endlineboth == 1,]$reg_no

investend.EB.mi <- lapply(investendmi, function(x){x[x$reg_no %in% endlineboth_reg_no,]})
investend2.EB.mi <- lapply(investend2mi, function(x){x[x$reg_no %in% endlineboth_reg_no,]})

# UCT (and INT) assigned subset
investpanel.uctsubmi <- lapply(investpanelmi, function(x){x[is.na(x$UCTassign) == F,]})
investcross.uctsubmi <- lapply(investcrossmi, function(x){x[is.na(x$UCTassign) == F,]})
investbase.uctsubmi <- lapply(investbasemi, function(x){x[is.na(x$UCTassign) == F,]})
investend.uctsubmi <- lapply(investendmi, function(x){x[is.na(x$UCTassign) == F,]})
investend2.uctsubmi <- lapply(investend2mi, function(x){x[is.na(x$UCTassign) == F,]})
investend.EB.uctsubmi <- lapply(investend.EB.mi, function(x){x[is.na(x$UCTassign) == F,]})
investend2.EB.uctsubmi <- lapply(investend2.EB.mi, function(x){x[is.na(x$UCTassign) == F,]})

# UCT only subset
investpanel.uctonlysubmi <- lapply(investpanelmi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "CONTROL",]})
investcross.uctonlysubmi <- lapply(investcrossmi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "CONTROL",]})
investbase.uctonlysubmi <- lapply(investbasemi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "CONTROL",]})
investend.uctonlysubmi <- lapply(investendmi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "CONTROL",]})
investend2.uctonlysubmi <- lapply(investend2mi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "CONTROL",]})
investend.EB.uctonlysubmi <- lapply(investend.EB.mi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "CONTROL",]})
investend2.EB.uctonlysubmi <- lapply(investend2.EB.mi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "CONTROL",]})

# UCT cond subset
investpanel.uctcondsubmi <- lapply(investpanelmi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "TREAT",]})
investcross.uctcondsubmi <- lapply(investcrossmi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "TREAT",]})
investbase.uctcondsubmi <- lapply(investbasemi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "TREAT",]})
investend.uctcondsubmi <- lapply(investendmi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "TREAT",]})
investend2.uctcondsubmi <- lapply(investend2mi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "TREAT",]})
investend.EB.uctcondsubmi <- lapply(investend.EB.mi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "TREAT",]})
investend2.EB.uctcondsubmi <- lapply(investend2.EB.mi, function(x){x[is.na(x$UCTassign) == F & x$TVETassign == "TREAT",]})

# JOI assigned subset
investpanel.joisubmi <- lapply(investpanelmi, function(x){x[is.na(x$JOIassign) == F,]})
investcross.joisubmi <- lapply(investcrossmi, function(x){x[is.na(x$JOIassign) == F,]})
investbase.joisubmi <- lapply(investbasemi, function(x){x[is.na(x$JOIassign) == F,]})
investend.joisubmi <- lapply(investendmi, function(x){x[is.na(x$JOIassign) == F,]})
investend2.joisubmi <- lapply(investend2mi, function(x){x[is.na(x$JOIassign) == F,]})
investend.EB.joisubmi <- lapply(investend.EB.mi, function(x){x[is.na(x$JOIassign) == F,]})
investend2.EB.joisubmi <- lapply(investend2.EB.mi, function(x){x[is.na(x$JOIassign) == F,]})

gendersub <- FALSE
displacementsub <- FALSE

if(gendersub == TRUE){
#By gender
investpanel.malemi <- lapply(investpanelmi, function(x){x[x$female == 0,]}) #panel male
investpanel.femalemi <- lapply(investpanelmi, function(x){x[x$female == 1,]}) #panel female

investcross.malemi <- lapply(investcrossmi, function(x){x[x$female == 0,]}) #crosssec male
investcross.femalemi <- lapply(investcrossmi, function(x){x[x$female == 1,]}) #crosssec female

investbase.malemi <- lapply(investbasemi, function(x){x[x$female == 0,]}) #baseline male
investbase.femalemi <- lapply(investbasemi, function(x){x[x$female == 1,]}) #baseline female

investend.malemi <- lapply(investendmi, function(x){x[x$female == 0,]}) #endline male
investend.femalemi <- lapply(investendmi, function(x){x[x$female == 1,]}) #endline female

investend2.malemi <- lapply(investend2mi, function(x){x[x$female == 0,]}) #endline 2 male
investend2.femalemi <- lapply(investend2mi, function(x){x[x$female == 1,]}) #endline 2 female

investend.uctsubmalemi <- lapply(investend.uctsubmi, function(x){x[x$female == 0,]}) #endline male uct sub
investend.uctsubfemalemi <- lapply(investend.uctsubmi, function(x){x[x$female == 1,]}) #endline female uct sub

investend2.uctsubmalemi <- lapply(investend2.uctsubmi, function(x){x[x$female == 0,]}) #endline male uct sub
investend2.uctsubfemalemi <- lapply(investend2.uctsubmi, function(x){x[x$female == 1,]}) #endline female uct sub

#in both endlines
investend.EB.malemi <- lapply(investend.EB.mi, function(x){x[x$female == 0,]}) #endline male
investend.EB.femalemi <- lapply(investend.EB.mi, function(x){x[x$female == 1,]}) #endline female

investend2.EB.malemi <- lapply(investend2.EB.mi, function(x){x[x$female == 0,]}) #endline 2 male
investend2.EB.femalemi <- lapply(investend2.EB.mi, function(x){x[x$female == 1,]}) #endline 2 female

investend.EB.uctsubmalemi <- lapply(investend.EB.uctsubmi, function(x){x[x$female == 0,]}) #endline male uct sub
investend.EB.uctsubfemalemi <- lapply(investend.EB.uctsubmi, function(x){x[x$female == 1,]}) #endline female uct sub

investend2.EB.uctsubmalemi <- lapply(investend2.EB.uctsubmi, function(x){x[x$female == 0,]}) #endline male uct sub
investend2.EB.uctsubfemalemi <- lapply(investend2.EB.uctsubmi, function(x){x[x$female == 1,]}) #endline female uct sub


}

if(displacementsub == TRUE){
#By displacement
investpanel.nativemi <- lapply(investpanelmi, function(x){x[x$displacement == 0,]}) #panel native
investpanel.displacedmi <- lapply(investpanelmi, function(x){x[x$displacement == 1,]}) #panel displaced

investcross.nativemi <- lapply(investcrossmi, function(x){x[x$displacement == 0,]}) #crosssec native
investcross.displacedmi <- lapply(investcrossmi, function(x){x[x$displacement == 1,]}) #crosssec displaced

investbase.nativemi <- lapply(investbasemi, function(x){x[x$displacement == 0,]}) #baseline native
investbase.displacedmi <- lapply(investbasemi, function(x){x[x$displacement == 1,]}) #baseline displaced

investend.nativemi <- lapply(investendmi, function(x){x[x$displacement == 0,]}) #endline native
investend.displacedmi <- lapply(investendmi, function(x){x[x$displacement == 1,]}) #endline displaced

investend2.nativemi <- lapply(investend2mi, function(x){x[x$displacement == 0,]}) #endline native
investend2.displacedmi <- lapply(investend2mi, function(x){x[x$displacement == 1,]}) #endline displaced

investend.uctsubnativemi <- lapply(investend.uctsubmi, function(x){x[x$displacement == 0,]}) #endline native uct sub
investend.uctsubdisplacedmi <- lapply(investend.uctsubmi, function(x){x[x$displacement == 1,]}) #endline displaced uct sub

investend2.uctsubnativemi <- lapply(investend2.uctsubmi, function(x){x[x$displacement == 0,]}) #endline native uct sub
investend2.uctsubdisplacedmi <- lapply(investend2.uctsubmi, function(x){x[x$displacement == 1,]}) #endline displaced uct sub

#in both endlines
investend.EB.nativemi <- lapply(investend.EB.mi, function(x){x[x$displacement == 0,]}) #endline native
investend.EB.displacedmi <- lapply(investend.EB.mi, function(x){x[x$displacement == 1,]}) #endline displaced

investend2.EB.nativemi <- lapply(investend2.EB.mi, function(x){x[x$displacement == 0,]}) #endline 2 native
investend2.EB.displacedmi <- lapply(investend2.EB.mi, function(x){x[x$displacement == 1,]}) #endline 2 displaced

investend.EB.uctsubnativemi <- lapply(investend.EB.uctsubmi, function(x){x[x$displacement == 0,]}) #endline native uct sub
investend.EB.uctsubdisplacedmi <- lapply(investend.EB.uctsubmi, function(x){x[x$displacement == 1,]}) #endline displaced uct sub

investend2.EB.uctsubnativemi <- lapply(investend2.EB.uctsubmi, function(x){x[x$displacement == 0,]}) #endline native uct sub
investend2.EB.uctsubdisplacedmi <- lapply(investend2.EB.uctsubmi, function(x){x[x$displacement == 1,]}) #endline displaced uct sub

}

# #Create change in Y (post - pre) estimate for IV DiD analysis on direct questions
# 
# investend.d.mi <- vector(mode = "list", length = 4)
# 
# # For each chain...
# for(i in 1:4){
#   investcross.df <- investcrossmi[[i]]
# 
#   investcross.df$viojustpolitics.d <- investcross.df$viojustpolitics.end - investcross.df$viojustpolitics.base
#   investcross.df$AOGideologyfrnds.d <- investcross.df$AOGideologyfrnds.end - investcross.df$AOGideologyfrnds.base
#   investcross.df$AOGdonatefrnds.d <- investcross.df$AOGdonatefrnds.end - investcross.df$AOGdonatefrnds.base
#   investcross.df$AOGrecruitfrnds.d <- investcross.df$AOGrecruitfrnds.end - investcross.df$AOGrecruitfrnds.base
# 
# 
#   investend.d.mi[[i]] <- merge(investendmi[[i]],  investcross.df[,c("reg_no", 
#                                                "viojustpolitics.d",
#                                                "AOGideologyfrnds.d",
#                                                "AOGdonatefrnds.d", 
#                                                "AOGrecruitfrnds.d")],
#                    by = "reg_no", all.x = T)
# }

investcross.df <- NULL
