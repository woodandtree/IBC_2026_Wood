
install.packages("maps")
#installed the map package I need for making the maps

library(maps)
#load the library package I need for making the maps

Cli_Dis <- read.csv("C:/Users/woodZ/IBC_2026_Wood/Project/In Progress (plusDatasets)/Climate_Disease.csv")
#Load in the csv data

#?subset
?cor

dis_analysis <- function(disease){
  
  dis_data <- subset(Cli_Dis, Disease.Name == disease)
  
  t_test <- cor.test(dis_data$Average.Temperature..F., dis_data$Damaged.Acres)
  
  if(t_test$p.value < 0.05){
    cat("Temperature is associated with disease damage. \n")}
  else { 
    cat("Temperature is not associated with disease damage. \n")}
  cat("Temperature pvalue = ", t_test$p.value, "\n")
  
  plot(dis_data$Average.Temperature..F., dis_data$Damaged.Acres, 
       main = "Disease Damage vs Temperature", 
       xlab = "Average Temperature (F)", ylab = "Damaged Acres")
  
  trendline <- lm(Damaged.Acres ~ Average.Temperature..F., data = dis_data)
  abline(trendline)
  
  p_test <- cor.test(dis_data$Precipitation..in., dis_data$Damaged.Acres)
  
  if(p_test$p.value < 0.05){
    cat("Precipitation is associated with disease damage. \n")}
  else { 
    cat("Precipitation is not associated with disease damage. \n")}
  cat("Precipitation pvalue = ", p_test$p.value, "\n")
  
  plot(dis_data$Precipitation..in., dis_data$Damaged.Acres, 
       main = "Disease Damage vs Precipitation", 
       xlab = "Average Precipitation (in)", ylab = "Damaged Acres")
  
  trendline2 <- lm(Damaged.Acres ~ Precipitation..in., data = dis_data)
  abline(trendline2)
  
  
  
  dam_state <- aggregate(Damaged.Acres ~ State, data = dis_data, mean)
  
  dam_state$Color <- "green"
  
  dam_state$Color[dam_state$Damaged.Acres > 500] <- "yellow"
  dam_state$Color[dam_state$Damaged.Acres > 2000] <- "red"
  
  map("state", fill = TRUE, col = "gray")
  map("state", regions = dam_state$State, fill = TRUE, col = dam_state$Color, add = TRUE)
  title(main = "Severity of Damaged Acres")
  legend("bottomleft", legend = c("Low", "Medium", "High"), 
         fill = c("green", "yellow", "red"), cex = 0.5)
  

  temp_states <- aggregate(Average.Temperature..F. ~ State, data = dis_data, mean)
  
  temp_states$Color <- "lightblue"
  
  temp_states$Color[temp_states$Average.Temperature..F. > 40] <- "yellow"
  temp_states$Color[temp_states$Average.Temperature..F. > 60] <- "orange"
  
  map("state", fill = TRUE, col = "gray")
  map("state", regions = temp_states$State, fill = TRUE, col = temp_states$Color, add = TRUE)
  legend("bottomleft", legend = c("< 40F", "40F-60F", "> 60F"), 
         fill = c("lightblue", "yellow", "orange"), cex = 0.5)
  title(main = "Average Temperature across the States")
  
  
  p_states <- aggregate(Precipitation..in. ~ State, data = dis_data, mean)
  
  p_states$Color <- "lightblue"
  
  p_states$Color[p_states$Precipitation..in. > 1.50] <- "blue"
  p_states$Color[p_states$Precipitation..in. > 3] <- "darkblue"
  
  map("state", fill = TRUE, col = "gray")
  map("state", regions = p_states$State, fill = TRUE, col = p_states$Color, add = TRUE)
  title(main = "Average Precipitation across the States")
  legend("bottomleft", legend = c("< 1.50 in", "1.50 in - 3 in", "> 3 in"), 
         fill = c("lightblue", "blue", "darkblue"), cex = 0.5)
}

(dis_analysis("Other Damage"))

#Have it find the mean of the severity in each state and use that number

?aggregate


class(Cli_Dis$Damaged.Acres)

summary(dis_data$Damaged.Acres)


?map
map("state")
#load in the map to see what woring with

map("state", fill = TRUE, col = "gray")
title("Tree Disease Distribution")

dis_data$Color <- "green"

dis_data$Color[dis_data$Damaged.Acres > 100] <- "yellow"
dis_data$Color[dis_data$Damaged.Acres > 10000] <- "red"

View(Cli_Dis)

legend(x = 44.162854, y = -142.312929, c("Low", "Medium", "High"))

#did each addition of the function in sections to ensure that it was actively working
#first addition was just seperating the selected disease from the rest 
#this worked, tested through plugging it in and the running print and it only printed out that disease

#subset will section out the specfic disease that is being put through the function
#It will put it under the name dis_data

#cor didn't work looking for other cor opitions, in the help it shows cor.test being an option
#print didn't work but cat does


