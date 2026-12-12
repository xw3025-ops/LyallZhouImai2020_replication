###################################
# INVEST Kandahar RCT             #
# Data Prep & Subsetting          #
# Original (non-imputed dataset)  #
################################### 

# Bring in cleaned data
investpanel <- read.csv("data/INVEST_Panel_anon.csv", header = T) #panel data
investpanel.com <- investpanel[is.na(investpanel$accuracy) == F,] #panel data, completed surveys only

investcross <- read.csv("data/INVEST_Cross_anon.csv", header = T) #cross sectional data

investoriginal <- read.csv("data/INVEST_OriginalTreatmentAssignment_anon.csv", header = T) #original assignment pre re-randomization

# Create labels variables for descriptive stats report
investcross$TVETgraduatelab <- ifelse(investcross$TVETgraduate == 0, "Not Graduate", 
                                      ifelse(investcross$TVETgraduate == 1, "Graduate", NA))
investpanel$TVETgraduatelab <- ifelse(investpanel$TVETgraduate == 0, "Not Graduate", 
                                      ifelse(investpanel$TVETgraduate == 1, "Graduate", NA))

investcross$UCTreceivedreportedlab <- ifelse(investcross$UCTreceivedreported.end == 0, "Not Received", 
                                     ifelse(investcross$UCTreceivedreported.end == 1, "Received", NA))

investpanel$UCTreceivedreportedlab <- ifelse(investpanel$UCTreceivedreported == 0, "Not Received", 
                                     ifelse(investpanel$UCTreceivedreported == 1, "Received", NA))

investcross$UCTcashoutlab <- ifelse(investcross$UCTcashout == 0, "Not Cashed", 
                                     ifelse(investcross$UCTcashout == 1, "Cashed", NA))

investpanel$UCTcashoutlab <- ifelse(investpanel$UCTcashout == 0, "Not Cashed", 
                                     ifelse(investpanel$UCTcashout == 1, "Cashed", NA))

investcross$UCTcashoutfinallab <- ifelse(investcross$UCTcashoutfinal == 0, "Not Cashed", 
                                     ifelse(investcross$UCTcashoutfinal == 1, "Cashed", NA))

investpanel$UCTcashoutfinallab <- ifelse(investpanel$UCTcashoutfinal == 0, "Not Cashed", 
                                     ifelse(investpanel$UCTcashoutfinal == 1, "Cashed", NA))

investcross$UCTactivitylab <- ifelse(investcross$UCTactivity == 0, "No Activity", 
                                     ifelse(investcross$UCTactivity == 1, "Activity", NA))

investpanel$UCTactivitylab <- ifelse(investpanel$UCTactivity == 0, "No Activity", 
                                     ifelse(investpanel$UCTactivity == 1, "Activity", NA))

investcross$UCTactivityfinallab <- ifelse(investcross$UCTactivityfinal == 0, "No Activity", 
                                     ifelse(investcross$UCTactivityfinal == 1, "Activity", NA))

investpanel$UCTactivityfinallab <- ifelse(investpanel$UCTactivityfinal == 0, "No Activity", 
                                   ifelse(investpanel$UCTactivityfinal == 1, "Activity", NA))

investcross$RECattendedlab <- ifelse(investcross$RECattended == 0, "Not REC-member", 
                                     ifelse(investcross$RECattended == 1, "REC-member", NA))

investpanel$RECattendedlab <- ifelse(investpanel$RECattended == 0, "Not REC-member", 
                                     ifelse(investpanel$RECattended == 1, "REC-member", NA))

investcross$REC.endlab <- ifelse(investcross$REC.end == 0, "Not REC-member", 
                                     ifelse(investcross$REC.end == 1, "REC-member", NA))

investpanel$REC.endlab <- ifelse(investpanel$REC.end == 0, "Not REC-member", 
                                     ifelse(investpanel$REC.end == 1, "REC-member", NA))

investpanel$younger <- ifelse(investpanel$age <= 18, 1, 
                             ifelse(investpanel$age > 18, 0, NA))

investpanel$moreedu <- ifelse(investpanel$education.base >= 9, 1, 
                             ifelse(investpanel$education.base < 9, 0, NA))

# Separate baseline, endline, and endline2
investbase <- investpanel[investpanel$endline == 0,] #baseline

investend <- investpanel[investpanel$endline == 1,] #endline

investend2 <- investpanel[investpanel$endline == 2,] #endline2

# Subset down to only those who came to BOTH endline 1 and 2
endlineboth_reg_no <- investcross[investcross$endlineboth == 1,]$reg_no

investend.EB <- investend[investend$reg_no %in% endlineboth_reg_no,]
investend2.EB <- investend2[investend2$reg_no %in% endlineboth_reg_no,]
investpanel.EB <- investpanel[investpanel$reg_no %in% endlineboth_reg_no,]

# UCT assigned subset
investpanel.uctsub <- investpanel[is.na(investpanel$UCTassign) == F,]
investcross.uctsub <- investcross[is.na(investcross$UCTassign) == F,]
investbase.uctsub <- investbase[is.na(investbase$UCTassign) == F,]
investend.uctsub <- investend[is.na(investend$UCTassign) == F,]
investend2.uctsub <- investend2[is.na(investend2$UCTassign) == F,]

investend.EB.uctsub <- investend.EB[is.na(investend.EB$UCTassign) == F,]
investend2.EB.uctsub <- investend2.EB[is.na(investend2.EB$UCTassign) == F,]

# UCT only assigned subset
investpanel.uctonlysub <- investpanel[is.na(investpanel$UCTassign) == F & investpanel$TVETassign == "CONTROL",]
investcross.uctonlysub <- investcross[is.na(investcross$UCTassign) == F & investcross$TVETassign == "CONTROL",]
investbase.uctonlysub <- investbase[is.na(investbase$UCTassign) == F & investbase$TVETassign == "CONTROL",]
investend.uctonlysub <- investend[is.na(investend$UCTassign) == F & investend$TVETassign == "CONTROL",]
investend2.uctonlysub <- investend2[is.na(investend2$UCTassign) == F & investend2$TVETassign == "CONTROL",]

investend.EB.uctonlysub <- investend.EB[is.na(investend.EB$UCTassign) == F & investend.EB$TVETassign == "CONTROL",]
investend2.EB.uctonlysub <- investend2.EB[is.na(investend2.EB$UCTassign) == F & investend2.EB$TVETassign == "CONTROL",]

# UCT conditional assigned subset
investpanel.uctcondsub <- investpanel[is.na(investpanel$UCTassign) == F & investpanel$TVETassign == "TREAT",]
investcross.uctcondsub <- investcross[is.na(investcross$UCTassign) == F & investcross$TVETassign == "TREAT",]
investbase.uctcondsub <- investbase[is.na(investbase$UCTassign) == F & investbase$TVETassign == "TREAT",]
investend.uctcondsub <- investend[is.na(investend$UCTassign) == F & investend$TVETassign == "TREAT",]
investend2.uctcondsub <- investend2[is.na(investend2$UCTassign) == F & investend2$TVETassign == "TREAT",]

investend.EB.uctcondsub <- investend.EB[is.na(investend.EB$UCTassign) == F & investend.EB$TVETassign == "TREAT",]
investend2.EB.uctcondsub <- investend2.EB[is.na(investend2.EB$UCTassign) == F & investend2.EB$TVETassign == "TREAT",]

# JOI assigned subset
investpanel.joisub <- investpanel[is.na(investpanel$JOIassign) == F,]
investcross.joisub <- investcross[is.na(investcross$JOIassign) == F,]
investbase.joisub <- investbase[is.na(investbase$JOIassign) == F,]
investend.joisub <- investend[is.na(investend$JOIassign) == F,]
investend2.joisub <- investend2[is.na(investend2$JOIassign) == F,]

investend.EB.joisub <- investend.EB[is.na(investend.EB$JOIassign) == F,]
investend2.EB.joisub <- investend2.EB[is.na(investend2.EB$JOIassign) == F,]

# By gender
investbase.male <- investbase[investbase$female == 0,] #baseline male
investbase.female <- investbase[investbase$female == 1,] #baseline female
investbase.uctsub.male <- investbase.uctsub[investbase.uctsub$female == 0,] #baseline male
investbase.uctsub.female <- investbase.uctsub[investbase.uctsub$female == 1,] #baseline female

investend.male <- investend[investend$female == 0,] #endline male
investend.female <- investend[investend$female == 1,] #endline female
investend.uctsub.male <- investend.uctsub[investend.uctsub$female == 0,] #endline male
investend.uctsub.female <- investend.uctsub[investend.uctsub$female == 1,] #endline female

investend2.male <- investend2[investend2$female == 0,] #endline2 male
investend2.female <- investend2[investend2$female == 1,] #endline2 female
investend2.uctsub.male <- investend2.uctsub[investend2.uctsub$female == 0,] #endline2 male
investend2.uctsub.female <- investend2.uctsub[investend2.uctsub$female == 1,] #endline2 female

# By displacement
investbase.native <- investbase[investbase$displacement == 0,] #baseline native
investbase.displaced <- investbase[investbase$displacement == 1,] #baseline displaced
investbase.uctsub.native <- investbase.uctsub[investbase.uctsub$displacement == 0,] #baseline native
investbase.uctsub.displaced <- investbase.uctsub[investbase.uctsub$displacement == 1,] #baseline displaced

investend.native <- investend[investend$displacement == 0,] #endline native
investend.displaced <- investend[investend$displacement == 1,] #endline displaced
investend.uctsub.native <- investend.uctsub[investend.uctsub$displacement == 0,] #endline native
investend.uctsub.displaced <- investend.uctsub[investend.uctsub$displacement == 1,] #endline displaced

investend2.native <- investend2[investend2$displacement == 0,] #endline2 native
investend2.displaced <- investend2[investend2$displacement == 1,] #endline2 displaced
investend2.uctsub.native <- investend2.uctsub[investend2.uctsub$displacement == 0,] #endline2 native
investend2.uctsub.displaced <- investend2.uctsub[investend2.uctsub$displacement == 1,] #endline2 displaced

# Additional subgroup analysis for age, education, TVET course duration:
# By Age
investbase.younger <- investbase[investbase$younger == 1,] #baseline younger
investbase.older <- investbase[investbase$younger == 0,] #baseline older
investbase.uctsub.younger <- investbase.uctsub[investbase.uctsub$younger == 1,] #baseline younger
investbase.uctsub.older <- investbase.uctsub[investbase.uctsub$younger == 0,] #baseline older

investend.younger <- investend[investend$younger == 1,] #endline younger
investend.older <- investend[investend$younger == 0,] #endline older
investend.uctsub.younger <- investend.uctsub[investend.uctsub$younger == 1,] #endline younger
investend.uctsub.older <- investend.uctsub[investend.uctsub$younger == 0,] #endline older

investend2.younger <- investend2[investend2$younger == 1,] #endline2 younger
investend2.older <- investend2[investend2$younger == 0,] #endline2 older
investend2.uctsub.younger <- investend2.uctsub[investend2.uctsub$younger == 1,] #endline2 younger
investend2.uctsub.older <- investend2.uctsub[investend2.uctsub$younger == 0,] #endline2 older

# By Education
investbase.lessedu <- investbase[investbase$moreedu == 0,] #baseline lessedu
investbase.moreedu <- investbase[investbase$moreedu == 1,] #baseline moreedu
investbase.uctsub.lessedu <- investbase.uctsub[investbase.uctsub$moreedu == 0,] #baseline lessedu
investbase.uctsub.moreedu <- investbase.uctsub[investbase.uctsub$moreedu == 1,] #baseline moreedu

investend.lessedu <- investend[investend$moreedu == 0,] #endline lessedu
investend.moreedu <- investend[investend$moreedu == 1,] #endline moreedu
investend.uctsub.lessedu <- investend.uctsub[investend.uctsub$moreedu == 0,] #endline lessedu
investend.uctsub.moreedu <- investend.uctsub[investend.uctsub$moreedu == 1,] #endline moreedu

investend2.lessedu <- investend2[investend2$moreedu == 0,] #endline2 lessedu
investend2.moreedu <- investend2[investend2$moreedu == 1,] #endline2 moreedu
investend2.uctsub.lessedu <- investend2.uctsub[investend2.uctsub$moreedu == 0,] #endline2 lessedu
investend2.uctsub.moreedu <- investend2.uctsub[investend2.uctsub$moreedu == 1,] #endline2 moreedu

# By Course Duration
investbase.TVET3mos <- investbase[investbase$TVET3mos == 1,] #baseline 3mos
investbase.TVET6mos <- investbase[investbase$TVET3mos == 0,] #baseline 6mos
investbase.uctsub.TVET3mos <- investbase.uctsub[investbase.uctsub$TVET3mos == 1,] #baseline 3mos
investbase.uctsub.TVET6mos <- investbase.uctsub[investbase.uctsub$TVET3mos == 0,] #baseline 6mos

investend.TVET3mos <- investend[investend$TVET3mos == 1,] #endline 3mos
investend.TVET6mos <- investend[investend$TVET3mos == 0,] #endline 6mos
investend.uctsub.TVET3mos <- investend.uctsub[investend.uctsub$TVET3mos == 1,] #endline 3mos
investend.uctsub.TVET6mos <- investend.uctsub[investend.uctsub$TVET3mos == 0,] #endline 6mos

investend2.TVET3mos <- investend2[investend2$TVET3mos == 1,] #endline2 3mos
investend2.TVET6mos <- investend2[investend2$TVET3mos == 0,] #endline2 6mos
investend2.uctsub.TVET3mos <- investend2.uctsub[investend2.uctsub$TVET3mos == 1,] #endline2 3mos
investend2.uctsub.TVET6mos <- investend2.uctsub[investend2.uctsub$TVET3mos == 0,] #endline2 6mos

# Create change in Y (post - pre) estimate for IV DiD analysis on direct questions
investcross$viojustpolitics.d <- investcross$viojustpolitics.end - investcross$viojustpolitics.base
investcross$AOGideologyfrnds.d <- investcross$AOGideologyfrnds.end - investcross$AOGideologyfrnds.base
investcross$AOGdonatefrnds.d <- investcross$AOGdonatefrnds.end - investcross$AOGdonatefrnds.base
investcross$AOGrecruitfrnds.d <- investcross$AOGrecruitfrnds.end - investcross$AOGrecruitfrnds.base

investend.d <- merge(investend, investcross[,c("reg_no", 
                                               "viojustpolitics.d",
                                               "AOGideologyfrnds.d",
                                               "AOGdonatefrnds.d", 
                                               "AOGrecruitfrnds.d")],
                   by = "reg_no", all.x = T)

investend.d.male <- investend.d[investend.d$female == 0,]
investend.d.female <- investend.d[investend.d$female == 1,]
