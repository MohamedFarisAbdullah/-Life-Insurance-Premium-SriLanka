library(tidyverse)
insurance_data<-read.csv("life_insuranse_raw_data.csv")
insurance_data

#civil_status<-c("Single"=0,"Married"=1,"Divorced"=2)
#insurance_data$num_civil_status<-civil_status[insurance_data$Civil.Status]
#insurance_data

#gender_type<-c("Female"=0,"Male"=1,)
#insurance_data$num_gender<-gender_type[insurance_data$Gender]
#insurance_data

#health_con<-c("No"=0,"Good"=1)
#insurance_data$num_health_con<-health_con[insurance_data$Health.Condition]
#insurance_data

#bad_habit<-c("No"=0,"Smoking"=1,"Drinking"=2,"Both"=3)
#insurance_data$num_bad_habit<-bad_habit[insurance_data$Bad.Healthy.Habits]
#insurance_data


gender_count<-count(insurance_data,Gender)
gender_count
value_of_gender<-c(gender_count[1,2],gender_count[2,2])
value_of_gender
labls<-c(gender_count[1,1],gender_count[2,1])
labls
pie(value_of_gender,labels = labls, main = "pie chart of gender",col = rainbow(length(value_of_gender)))

civil_status_count<-count(insurance_data,Civil.Status)
civil_status_count
value_of_civil_status<-c(civil_status_count[1,2],civil_status_count[2,2],civil_status_count[3,2])
value_of_civil_status
labls_2<-c(civil_status_count[1,1],civil_status_count[2,1],civil_status_count[3,1])
labls_2
pie(value_of_civil_status,labels = labls_2, main = "pie chart of gender",col = rainbow(length(value_of_civil_status)))

health_count<-count(insurance_data,Health.Condition)
health_count
value_of_health<-c(health_count[1,2],health_count[2,2])
value_of_health
labls_3<-c(health_count[1,1],health_count[2,1])
labls_3
pie(value_of_health,labels = labls_3, main = "pie chart of health condition",col = rainbow(length(value_of_health)))

bad_health_count<-count(insurance_data,Bad.Healthy.Habits)
bad_health_count
value_of_bad_health<-c(bad_health_count[1,2],bad_health_count[2,2],bad_health_count[3,2],bad_health_count[4,2])
value_of_bad_health
labls_4<-c(bad_health_count[1,1],bad_health_count[2,1],bad_health_count[3,1],bad_health_count[4,1])
labls_4
pie(value_of_bad_health,labels = labls_4, main = "pie chart of bad habit health",col = rainbow(length(value_of_bad_health)))
