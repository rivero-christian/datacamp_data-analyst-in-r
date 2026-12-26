# 1. Create vectors of different data types using the combine function c()
numeric_vector <- c(18, -5, 20)
countries_vector <- c("Argentina", "Colombia", "Chile")
logical_vector <- c(TRUE, FALSE, TRUE)

numeric_vector
countries_vector
logical_vector

# Vector indexing in R starts at 1, not 0
countries_vector[1]

# 2. Element-wise addition and multiplication of two vectors
a <- c(1, 2, 3)
b <- c(4, 5, 6)

sum_vector <- a + b
product_vector <- a * b

sum_vector
product_vector

# Calculate the sum of the elements of each resulting vector
sum(sum_vector)
sum(product_vector)

# 3. Scalar-vector arithmetic (using R's Recycling Rule)
v1 <- c(1, 2, 3)
k <- 9 # it converts automatically to: (9, 9, 9)

result_1 <- k + v1
result_2 <- k * v1

result_1
result_2

# 4. Calculate the arithmetic mean using mean()
test_scores <- c(16, 15, 18, 20)
mean(test_scores)

# 5. Assign names to vector elements using names()
daily_sales <- c(100, 85, 300, 75, 500)
names(daily_sales) <- c("Monday", "Tuesday", "Wednesday", "Thursday", "Friday")

daily_sales

# Access a vector element by index
daily_sales[4]
# Access the same element by name instead of index
daily_sales["Thursday"]

# Access consecutive vector elements by index
daily_sales[2:4]
# Access the same elements by name instead of index
daily_sales[c("Tuesday", "Wednesday", "Thursday")]

# Access non-consecutive vector elements by index
daily_sales[c(1, 3, 5)]
# Access the same elements by name instead of index
daily_sales[c("Monday", "Wednesday", "Friday")]

# 6. Analyze sales and purchases, calculate balances, and filter stores
sales_vector <- c(1500, 3500, 700, 1200)
purchases_vector <- c(300, 400, 500, 150)

cities <- c("Trujillo", "Lima", "Cusco", "Arequipa")

names(sales_vector) <- cities
names(purchases_vector) <- cities

# Calculate total sales across all stores
total_sales <- sum(sales_vector)
total_sales

# Calculate the balance for each store
balance_vector <- sales_vector - purchases_vector
balance_vector

# Select the balance for Cusco
balance_cusco <- balance_vector["Cusco"]
balance_cusco

# Compare the balances of Cusco and Lima
balance_vector["Cusco"] > balance_vector["Lima"]

non_capital_store_balances <- balance_vector[c("Trujillo", "Cusco", "Arequipa")]
non_capital_store_balances

is_balance_above_1000 <- balance_vector > 1000
is_balance_above_1000

balances_over_1000 <- balance_vector[is_balance_above_1000]
balances_over_1000
