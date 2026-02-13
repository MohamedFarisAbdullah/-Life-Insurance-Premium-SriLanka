library(tidyverse)
data_001 <- read.csv("insdata_converted.csv")
attach(data_001)
FM_Model <- lm(Premium~ .,data = data_001)
summary(FM_Model)

Models <- select(,n,predictors,rsquare,adjr)
Models$rsquare <-round(Models$rsquare*100,4)
Models$adjr <-round(Models$adjr*100,4)
View(Models)

Models %>% 
  select(n,predictors,rsquare) %>% 
  filter(n == 9) %>% 
  arrange(desc(rsquare))

n_values <- c(1,2,3,4,5,6,7,8,9)
variables <- c("Income","Age Basic.Sum.Assured"," Age Income Basic.Sum.Assured","Age Income Basic.Sum.Assured HC",
               "Age Income Policy.Term Basic.Sum.Assured HC","Age Income N0_of_dependents Policy.Term Basic.Sum.Assured HC",
               "Age Income N0_of_dependents Policy.Term Basic.Sum.Assured CS HC","Age Income N0_of_dependents Policy.Term Basic.Sum.Assured Gen CS HC",
               "Age Income N0_of_dependents Policy.Term Basic.Sum.Assured Gen CS HC BHH ")
R_squre <- c(40.5812,61.6574,66.4214,67.1929,68.1353,68.9730,69.0918,69.1379,69.1396)

max_data_frame <- data.frame(n_values,variables,R_squre)
view(max_data_frame)


max_data_frame %>% 
  ggplot(aes(n_values,R_squre))+
  geom_point()+
  geom_line()+
  labs(title = "n values Vs Max R quared(%)",
       x="n values",
       y="R squared(%)s")



# doing f test for 6 an 7 
Model_6 <- lm(Premium ~ Age+Income+N0_of_dependents+Policy.Term+Basic.Sum.Assured+HC)
summary(Model_6)
anova(Model_6)

Model_7 <- lm(Premium ~ Age+Income+N0_of_dependents+Policy.Term+Basic.Sum.Assured+HC+CS)
summary(Model_7)
anova(Model_7)


qf(1-0.01,1,(83))

#doing f test for 7 and 8
Model_8 <- lm(Premium ~ Age+Income+N0_of_dependents+Policy.Term+Basic.Sum.Assured+Gen+CS+HC)
summary(Model_8)
anova(Model_8)

Model_7 <- lm(Premium ~ Age+Income+N0_of_dependents+Policy.Term+Basic.Sum.Assured+HC+CS)
summary(Model_7)
anova(Model_7)

#doing f test for 6 and 5

Model_6 <- lm(Premium ~ Age+Income+N0_of_dependents+Policy.Term+Basic.Sum.Assured+HC)
summary(Model_6)
anova(Model_6)

Model_5 <- lm(Premium ~ Age+Income+Policy.Term+Basic.Sum.Assured+HC)
summary(Model_5)
anova(Model_5)

#doing f test for 5 and 4
Model_4 <- lm(Premium ~ Age+Income+Basic.Sum.Assured+HC)
summary(Model_4)
anova(Model_4)

#doing f test for 4 and 3 
Model_3 <- lm(Premium ~ Age+Income+Basic.Sum.Assured)
summary(Model_3)
anova(Model_3)

#doing f test for 3 and 2
Model_2 <- lm(Premium ~ Age+Basic.Sum.Assured)
summary(Model_2)
anova(Model_2)

#Checking 
Mode_8_Reses <- Model_8$residuals
Mode_8_Reses
hist(Mode_8_Reses)
qqnorm(Mode_8_Reses)
qqline(Mode_8_Reses)

Mode_7_Reses <- Model_7$residuals
Mode_7_Reses
hist(Mode_7_Reses)
qqnorm(Mode_7_Reses)
qqline(Mode_7_Reses)

Mode_3_Reses <- Model_3$residuals
Mode_3_Reses
hist(Mode_3_Reses )
qqnorm(Mode_3_Reses )
qqline(Mode_3_Reses )
#Using residual analysis.Normality checking
