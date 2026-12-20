# 1. Create vectors of different data types using the combine function c()
numeric_vector <- c(18, -5, 20)
countries_vector <- c("Argentina", "Colombia", "Chile")
logical_vector <- c(TRUE, FALSE, TRUE)

numeric_vector
countries_vector
logical_vector

# Vector indexing in R starts at 1, not 0
countries_vector[1]

# 2. Calculate the average using mean()
test_scores <- c(16, 15, 18, 20)
mean(test_scores)

# 3. Assign names to vector elements using names()
daily_sales <- c(100, 85, 300, 75, 500)
names(daily_sales) <- c("Monday", "Tuesday", "Wednesday", "Thursday", "Friday")

daily_sales

# Access vector elements by name instead of position
daily_sales["Thursday"]

# 4. Analyze sales and purchases, calculate balances and filter stores
cities <- c("Trujillo", "Lima", "Cusco", "Arequipa")

sales_vector <- c(1500, 3500, 700, 1200)
purchases_vector <- c(300, 400, 500, 150)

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
