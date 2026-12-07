#Question 2A

grades <- read.csv("C:/Users/woodZ/IBC_2026_Wood/Assignments/A2/2214_Grades_sim.csv")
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

