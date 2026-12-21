# 1. Create a matrix with 3 rows
prime_numbers <- matrix(c(2, 3, 5, 7, 11, 13), nrow = 3, byrow = TRUE)
prime_numbers
prime_numbers[3, 2] # Access a specific position in the matrix

# 2. Create a student matrix from three vectors and assign row and column names
student_1 <- c("Bart", "Simpson", "USA")
student_2 <- c("Harry", "Potter", "England")
student_3 <- c("Linus", "Torvalds", "Finland")

# Combine the three student vectors into a single vector
students_vector <- c(student_1, student_2, student_3)

# Convert students_vector into a matrix with one row per student
classroom_matrix <- matrix(students_vector, nrow = 3, byrow = TRUE)

# Assign names to the rows and columns
colnames(classroom_matrix) <- c("First Name", "Last Name", "Country")
rownames(classroom_matrix) <- c("Student 1", "Student 2", "Student 3")

classroom_matrix

# Access an element by row and column indices
classroom_matrix[3, 2]

# Access the same element by row and column names
classroom_matrix["Student 3", "Last Name"]

# 3. Create, combine, and analyze matrices of university thesis data
university_1 <- c(35, 18)
university_2 <- c(50, 40)
university_3 <- c(120, 110)

universities_vector <- c(university_1, university_2, university_3)
thesis_matrix <- matrix(universities_vector, nrow = 3, byrow = TRUE)

colnames(thesis_matrix) <- c("Education", "Engineering")
rownames(thesis_matrix) <- c("UPAO", "UPN", "UCV")

thesis_matrix

# Calculate the total number of theses per university
total_theses_by_university <- rowSums(thesis_matrix)
total_theses_by_university

# Add the totals as a new column
thesis_matrix_totals <- cbind(thesis_matrix, Total = total_theses_by_university)
thesis_matrix_totals

# Create vectors for two additional universities in Lima
university_4 <- c(48, 12, 60)
university_5 <- c(20, 13, 33)

lima_universities_vector <- c(university_4, university_5)
lima_thesis_matrix <- matrix(lima_universities_vector, nrow = 2, byrow = TRUE)

lima_thesis_matrix

rownames(lima_thesis_matrix) <- c("PUCP", "UNMSM")

all_universities_matrix <- rbind(thesis_matrix_totals, lima_thesis_matrix)
all_universities_matrix

# Calculate the total number of theses by academic field and the overall total
total_theses_by_column <- colSums(all_universities_matrix)
total_theses_by_column

# Calculate the average number of theses in Engineering per university
engineering_theses <- all_universities_matrix[, 2]
engineering_theses

mean(engineering_theses)

# Calculate the total number of theses in Education from Lima universities
education_theses_lima <- all_universities_matrix[4:5, 1]
education_theses_lima

total_education_theses_lima <- sum(education_theses_lima)
total_education_theses_lima

# 4. Estimate the number of spectators using matrix arithmetic
revenue_matrix <- matrix(
  c(70000, 40000, 90000, 70000, 72000, 30000),
  nrow = 3,
  byrow = TRUE
)

# Assign names to the rows and columns
colnames(revenue_matrix) <- c("VIP", "General")
rownames(revenue_matrix) <- c("Red Bull", "FMS", "BDM")

revenue_matrix

ticket_price_matrix <- matrix(c(14, 4, 15, 7, 12, 6), nrow = 3, byrow = TRUE)

colnames(ticket_price_matrix) <- c("VIP", "General")
rownames(ticket_price_matrix) <- c("Red Bull", "FMS", "BDM")

ticket_price_matrix

# Estimate the number of spectators by event and ticket type
spectators_matrix <- revenue_matrix / ticket_price_matrix
spectators_matrix

bdm_general_spectators <- spectators_matrix["BDM", "General"]
bdm_general_spectators

# 5. Using dimnames to create a matrix
grades_matrix <- matrix(
  c(15, 18, 17, 20),
  nrow = 2,
  byrow = TRUE,
  dimnames = list(
    c("Christian", "Sergio"),
    c("Math", "English")
  )
)

grades_matrix
