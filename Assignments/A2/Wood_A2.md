# Question 1A

    sums <- c()
###### store the results of the sum of the two dice in an empty vector

    dice1 <- sample(1:6, size = 1, replace = TRUE)
    dice2 <- sample(1:6, size = 1, replace = TRUE)
###### use sample to random select a value in 1 through 6 (1:6), only choose 1 
###### number (size=1), the same number being able to be chosen again
###### in later roles (replace=TRUE)
###### save it as dice1 and dice2
  
    sums <- dice1 + dice2
###### add the two numbers the dice gave together and save it as sums

    print(sums)
    [1] 8
###### print the number saved as sums
###### Realized it needed to be in a function was not doing it right
###### Made into function

    dice_sim <- function(n) {
          dice1 <- sample(1:6, size = n, replace = TRUE)
          dice2 <- sample(1:6, size = n, replace = TRUE)
          sums <- dice1 + dice2
          return(sums)
        }
###### creates a function named dice_sim
###### n being the number of times the two dice are rolled``  
###### use sample to random select a value in 1 through 6 (1:6), choose 
###### how many numbers n is (size=n), the same number being able to be chosen again
###### in later roles (replace=TRUE)
###### save it as dice1 and dice2
###### add the two numbers the dice gave together and save it as sums
###### return the number saved as sums

    dice_sim(10000)
###### run the function to see if it works

# Question 1B

    sumss <- dice_sim(10000)
###### run and save function under sum

    equal7 <- sum(sumss == 7) / length(sumss)
    less7 <- sum(sumss < 7) / length(sumss)
    more7 <- sum(sumss > 7) / length(sumss)
###### counts either how many rolls added up to 7, were under 7, or over 7 
###### divided by the total number of simulations to give the probability

    print(equal7)
    [1] 0.1675
    print(less7)
    [1] 0.4037
    print(more7)
    [1] 0.4288
###### print all the probabilities

# Question 1C

    number <- 10000
###### the number of simulations I wish to run

    wins <- c()
###### create an empty vector to save the wins

    for(i in 1:number) {
      ssumss <- dice_sim(5)
      wins[i] <- (ssumss[1] < 7 &
                  ssumss[2] < 7 &
                  ssumss[3] < 7 &
                  ssumss[4] == 7 &
                  ssumss[5] == 7) 
    }
###### for each simulation in the number of simulations
###### run the function for the 5 scenarios that occurred
###### save the results from the function under ssumss
###### wins will save the outcome of the simulation, i,
###### as TRUE(if all happen) or FALSE(if even just one is off)

    pvalue <- mean(wins)
###### calculate the mean of the wins
    
    print(pvalue)
    [1] 0.0018
###### print the pvalue

###### If the pvalue is less than 0.05 then it is unlikely that it is occurring due to chance
###### If the pvalue is equal to or more than 0.05 then the outcome could be reasonably due to chance

# Question 2A

    grades <- read.csv(
      "C:/Users/woodZ/IBC_2026_Wood/Assignments/A2/2214_Grades_sim.csv")
###### load in the csv in use

    final_grade <- function(student_row){
    
      Prac <- mean(as.numeric(student_row[2:10]))
      Assign <- mean(as.numeric(student_row[11:12]))
      PeerG <- mean(as.numeric(student_row[13:14]))

      FinalP <- 0.05 * student_row$Project_Topic +
        0.10 * student_row$Project_Proposal_Pres + 
        0.425 * student_row$Project_Final_Report +
        0.425 * student_row$Project_Final_Pres

      Grade <- 0.40 * Prac +
        0.15 * Assign +
        0.15 * PeerG +
        0.30 * FinalP
        
      return(Grade)
    }

###### make a function that uses the student row as the indicator 
###### for the data that will need to be used
###### find the mean of each of these graded parts using the 
###### numbers in the student rows that are indicated
###### calculate the final project grade using there percentages 
###### and the parts of the student row that indicate the final project
###### using the percentages and the numbers calculated find the overall grade
###### output the grade

###### Example:
    final_grade(grades[1,])
    [1] 77.85861
###### With the final_grade function use row 1 of grades

# Question 2B

    grades$Final_Grade <- NA
###### creates a new column in grades called Final_Grade 
###### puts NA in for now because no calculations ran yet

    for(i in 1:nrow(grades)){
      grades$Final_Grade[i] <- final_grade(grades[i,])
    }
###### for each separate row of student in grades
###### use the final_grade function to find the final grade of i(each student)
###### Input the final grade from i into the Final_grade column in grades

###### Question 2C

###### grades$final_grade_vec <- apply(grades, 1, final_grade)
###### tried using apply but came back with error so explored other apply options

    grades$final_grade_vec <- sapply(1:nrow(grades), function(i) {
      final_grade(grades[i,])
    })
    
###### used sapply because it keeps it working as a data frame
###### with all the rows of the students in grades, make each row become i one at a 
###### time run the final_grade function on each students row when it its turn being i
###### puts it in a new column called final_grades_vec

    system.time(grades$final_grade_vec <- sapply(1:nrow(grades), function(i) {
      final_grade(grades[i,])
    }))
    user  system  elapsed
    0.00    0.00     0.02
    
    system.time(for(i in 1:nrow(grades)){
      grades$Final_Grade[i] <- final_grade(grades[i,])
    })
    user  system  elapsed
    0.01    0.00     0.03
    
###### Vectorizing appear to be faster but, only by a few milliseconds

# Question 2D

    letter_grade <- function(grade){
      if(grade >= 90){
        return("A")}
      else if(grade >= 80){
        return("B")}
      else if(grade >= 70){
        return("C")}
      else if(grade >= 60){
        return("D")}
      else {
        return("F")}
    }
###### make a function called letter_grade
###### go through each grade calculate if it is over or equal to 90,80,70,60
###### using else if statements
###### if not in this realm return F

###### Test:
    letter_grade(85)
    [1] "B"
    letter_grade(52)
    [1] "F"

###### Assign letter grades to everyone in the table
###### Going to use vectorizing 

    grades$Letter_Grade <- sapply(grades$Final_Grade, letter_grade)
###### Used sapply again, inputed to use the final grade column in the 
###### table to run the letter_grade function

# Question 3A

    PS C:\Users\woodZ> ssh woodzoe@tinkercliffs.arc.vt.edu
###### log in to tinkercliffs

    [woodzoe@tinkercliffs2 ~]$ pwd
###### view where I'm at
    [woodzoe@tinkercliffs2 ~]$ cd /scratch/marquezlab/BIOL2214/
###### navigate to the folder
    [woodzoe@tinkercliffs2 BIOL2214]$ ls
###### view whats in the folder

# Question 3B

    [woodzoe@tinkercliffs2 BIOL2214]$ mkdir woodzoe_A2
###### make a folder to run my code in
    [woodzoe@tinkercliffs2 BIOL2214]$ ls
###### ensure the code is there
    [woodzoe@tinkercliffs2 BIOL2214]$ cd woodzoe_A2/
###### move into the folder 

# Question 3C
    [woodzoe@tinkercliffs2 woodzoe_A2]$ for sample in `cat ../SampleList.txt`; do sbatch --account biol2214 --cpus-per-task 2 --mem 8G --export sample=$sample ../download_clean_qc.sh; done
###### for the information in SampleList.txt loop through sample
###### do
###### charge the job to the biol2214 account
###### give job 2 CPUs
###### give job 8 GB
###### create an environment variable called sample
###### done
    [woodzoe@tinkercliffs2 woodzoe_A2]$ squeue
###### watch the queue to see the jobs running
    [woodzoe@tinkercliffs2 woodzoe_A2]$ ls *.log | wc -l
    45
###### match anything with .log in ls and list the number of lines in occurs
###### because each job gives one .log we can count if all the jobs ran
    [woodzoe@tinkercliffs2 woodzoe_A2]$ ls *.log | wc -l
    58
###### all jobs ran
