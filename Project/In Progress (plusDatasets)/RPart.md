
    install.packages("maps")
#installed the map package I need for making the maps

    library(maps)
#load the library package I need for making the maps

    Cli_Dis <- read.csv("C:/Users/woodZ/IBC_2026_Wood/Project/In Progress (plusDatasets)/Climate_Disease.csv")
#Load in the csv data, save it as Cli_Dis

#?subset
#?cor

    dis_analysis <- function(disease){
#creates the function named si_analysis with the input being the different diseases
  
      dis_data <- subset(Cli_Dis, Disease.Name == disease)
  #the subset function only keeps the rows with the diseases
  #saying use this function, Cli_Dis, and where the Disease.Name = the disease stated
  #save the row of data as dis_data
  
      t_test <- cor.test(dis_data$Average.Temperature..F., dis_data$Damaged.Acres)
  #compare the temperature vs the damaged acres in the dis_data using a correaltion test
  #save this test under t_test
  
      if(t_test$p.value < 0.05){
        cat("Temperature is associated with disease damage. \n")}
      else { 
        cat("Temperature is not associated with disease damage. \n")}
      cat("Temperature pvalue = ", t_test$p.value, "\n")
  #if the t_test, the correlation test gives a pvalue of less than 0.05
  #states that the temperature and damage are connected
  #add a new line
  #if the number doesn't fall in that range, so else, print that they are not associated
  #add new line
  #then print what the pvalue is 
  #add new line
  
      plot(dis_data$Average.Temperature..F., dis_data$Damaged.Acres, 
           main = "Disease Damage vs Temperature", 
           xlab = "Average Temperature (F)", ylab = "Damaged Acres")
  #make a scatterplot that compares the Average Temperature to the Damaged Acres
  #creat the title and the x and y axises
    
      trendline <- lm(Damaged.Acres ~ Average.Temperature..F., data = dis_data)
      abline(trendline)
  #make a line of best fit using lm() that fits a regression line
  #use the data from damaged acres and average temperature from the dataset dis_data
  #add the line to the plot with abline
  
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
  
  #Everything with the precipitation is the same as the temperature
  #Just replacing with p_test and using the precipitation data
  
      dam_state <- aggregate(Damaged.Acres ~ State, data = dis_data, mean)
  #group each of the states and find the mean of there damaged acres
  #used this because the map graph kept getting confused with the multiple 
  #copies of data for each state
  
      dam_state$Color <- "green"
  #every state that has the disease starts as green
  
      dam_state$Color[dam_state$Damaged.Acres > 500] <- "yellow"
  #if the amount of mean damaged acres in above 500 the state turns yellow
      dam_state$Color[dam_state$Damaged.Acres > 2000] <- "red"
  #if it is above 2000 the state turns red
  
      map("state", fill = TRUE, col = "gray")
  #fill the whole map of the us grey
      map("state", regions = dam_state$State, fill = TRUE, col = dam_state$Color, add = TRUE)
  #add in the states affected by the disease using regions and then color them based on 
  #the colors indicated before in the dam_state$Color in relation to their damaged acres
      title(main = "Severity of Damaged Acres")
  #title the map
      legend("bottomleft", legend = c("Low", "Medium", "High"), 
             fill = c("green", "yellow", "red"), cex = 0.5)
  #make a legend of the different colors in the bottom left corner, list the title of 
  #each of the colors and the colors, and shrink the legend to fit properly in the map area

  #same as the severity map but using different data and colors and color ranges
      temp_states <- aggregate(Average.Temperature..F. ~ State, data = dis_data, mean)
  
      temp_states$Color <- "lightblue"
  
      temp_states$Color[temp_states$Average.Temperature..F. > 40] <- "yellow"
      temp_states$Color[temp_states$Average.Temperature..F. > 60] <- "orange"
  
      map("state", fill = TRUE, col = "gray")
      map("state", regions = temp_states$State, fill = TRUE, col = temp_states$Color, add = TRUE)
      legend("bottomleft", legend = c("< 40F", "40F-60F", "> 60F"), 
             fill = c("lightblue", "yellow", "orange"), cex = 0.5)
      title(main = "Average Temperature across the States")
  
  #same as the severity map but using different data and colors and color ranges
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
#close the function

    unique(Cli_Dis$Disease.Name)
#shows the different diseases that can be inputed

(dis_analysis("beech leaf disease"))
#run the function to ensure it works properly with function name plus the input of one of the diseases

#Have it find the mean of the severity in each state and use that number

#?aggregate


#class(Cli_Dis$Damaged.Acres)

#summary(dis_data$Damaged.Acres)


#?map
#map("state")
#load in the map to see what woring with

#map("state", fill = TRUE, col = "gray")
#title("Tree Disease Distribution")

#dis_data$Color <- "green"

#dis_data$Color[dis_data$Damaged.Acres > 100] <- "yellow"
#dis_data$Color[dis_data$Damaged.Acres > 10000] <- "red"

#View(Cli_Dis)

#legend(x = 44.162854, y = -142.312929, c("Low", "Medium", "High"))

#did each addition of the function in sections to ensure that it was actively working
#first addition was just separating the selected disease from the rest 
#this worked, tested through plugging it in and the running print and it only printed out that disease

#subset will section out the specific disease that is being put through the function
#It will put it under the name dis_data

#cor didn't work looking for other cor options, in the help it shows cor.test being an option
#print didn't work but cat does


