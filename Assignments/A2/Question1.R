#Question 1A

sums <- c()
#store the results of the sum of the two dice in an empty vector

dice1 <- sample(1:6, size = 1, replace = TRUE)
dice2 <- sample(1:6, size = 1, replace = TRUE)
#use sample to random select a value in 1 through 6 (1:6), only choose 1 
#number (size=1), the same number being able to be chosen again
#in later roles (replace=TRUE)
#save it as dice1 and dice2
  
sums <- dice1 + dice2
#add the two numbers the dice gave together and save it as sums

print(sums)
#print the number saved as sums

#Realized it needed to be in a function was not doing it right
#Made into function

dice_sim <- function(n) {
#creates a function named dice_sim
#n being the number of times the two dice are rolled``
  
  dice1 <- sample(1:6, size = n, replace = TRUE)
  dice2 <- sample(1:6, size = n, replace = TRUE)
  #use sample to random select a value in 1 through 6 (1:6), choose 
  #how many numbers n is (size=n), the same number being able to be chosen again
  #in later roles (replace=TRUE)
  #save it as dice1 and dice2
  
  sums <- dice1 + dice2
  #add the two numbers the dice gave together and save it as sums
  
  return(sums)
  #return the number saved as sums
}

dice_sim(10000)
#run the function to see if it works

#Question 1B

sumss <- dice_sim(10000)
#run and save function under sum

equal7 <- sum(sumss == 7) / length(sumss)
less7 <- sum(sumss < 7) / length(sumss)
more7 <- sum(sumss > 7) / length(sumss)
#counts either how many rolls added up to 7, were under 7, or over 7 
#divided by the total number of simulations to give the probability

print(equal7)
print(less7)
print(more7)
#print all the probabilities

#Question 1C
number <- 10000
#the number of simulations I wish to run

wins <- c()
#create an empty vector to save the wins

for(i in 1:number) {
#for each simulation in the number of simulations
  ssumss <- dice_sim(5)
  #run the function for the 5 scenarios that occurred
  #save the results from the function under ssumss
  
  wins[i] <- (ssumss[1] < 7 &
              ssumss[2] < 7 &
              ssumss[3] < 7 &
              ssumss[4] == 7 &
              ssumss[5] == 7) 
}
#wins will save the outcome of the simulation, i,
#as TRUE(if all happen) or FALSE(if even just one is off)

pvalue <- mean(wins)
#calculate the mean of the wins
print(pvalue)
#print the pvalue

#If the pvalue is less than 0.05 then it is unlikely that it is occurring due to chance
#If the pvalue is equal to or more than 0.05 then the outcome could be reasonably due to chance

