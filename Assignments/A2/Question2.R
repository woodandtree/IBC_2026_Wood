#Question 2A

grades <- read.csv(
  "C:/Users/woodZ/IBC_2026_Wood/Assignments/A2/2214_Grades_sim.csv")
#load in the csv in use

final_grade <- function(student_row){
#make a function that uses the student row as the indicator 
#for the data that will need to be used
  
  Prac <- mean(as.numeric(student_row[2:10]))
  Assign <- mean(as.numeric(student_row[11:12]))
  PeerG <- mean(as.numeric(student_row[13:14]))
  #find the mean of each of these graded parts using the 
  #numbers in the student rows that are indicated
  
  FinalP <- 0.05 * student_row$Project_Topic +
    0.10 * student_row$Project_Proposal_Pres + 
    0.425 * student_row$Project_Final_Report +
    0.425 * student_row$Project_Final_Pres
  #calculate the final project grade using there percentages 
  #and the parts of the student row that indicate the final project
  
  Grade <- 0.40 * Prac +
    0.15 * Assign +
    0.15 * PeerG +
    0.30 * FinalP
  #using the percentages and the numbers calculated find the overall grade
  
  return(Grade)
  #output the grade
}

#Example:
final_grade(grades[1,])
#With the final_grade function use row 1 of grades

#Question 2B

grades$Final_Grade <- NA
#creates a new column in grades called Final_Grade 
#puts NA in for now because no calculations ran yet

for(i in 1:nrow(grades)){
  grades$Final_Grade[i] <- final_grade(grades[i,])
}
#for each separate row of student in grades
#use the final_grade function to find the final grade of i(each student)
#Input the final grade from i into the Final_grade column in grades

#Question 2C

#grades$final_grade_vec <- apply(grades, 1, final_grade)

#tried using apply but came back with error so explored other apply options

grades$final_grade_vec <- sapply(1:nrow(grades), function(i) {
  final_grade(grades[i,])
})
#used sapply because it keeps it working as a data frame
#with all the rows of the students in grades, make each row become i one at a 
#time run the final_grade function on each students row when it its turn being i
#puts it in a new column called final_grades_vec

system.time(grades$final_grade_vec <- sapply(1:nrow(grades), function(i) {
  final_grade(grades[i,])
}))

system.time(for(i in 1:nrow(grades)){
  grades$Final_Grade[i] <- final_grade(grades[i,])
})

#Vectorizing appear to be faster but, only by a few milliseconds

#Question 2D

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
#make a function called letter_grade
#go through each grade calculate if it is over or equal to 90,80,70,60
#using else if statements
#if not in this realm return F

#Test:
letter_grade(85)
letter_grade(52)

#Assign letter grades to everyone in the table
#Going to use vectorizing 

grades$Letter_Grade <- sapply(grades$Final_Grade, letter_grade)
#Used sapply again, inputed to use the final grade column in the 
#table to run the letter_grade function


