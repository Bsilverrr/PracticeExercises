import statistics

days = [
    'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday',
    'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday'
]

sales = [1250, 1480, 1100, 1650, 1850,
         1420, 1700, 1300, 2100, 1950]

# Task 1: display the dataset
print('DAILY SALES REPORT')
print('-----------------')
for i in range(len(days)):
    print(f'{days[i]}: ${sales[i]:,.2f}')

# Task 2: descriptive statistics
total_sales = sum(sales)
mean_sales = statistics.mean(sales)
median_sales = statistics.median(sales)
mode_sales = statistics.mode(sales)
stdev_sales = statistics.stdev(sales)
lowest_sales = min(sales)
highest_sales = max(sales)

print()
print('DESCRIPTIVE STATISTICS')
print('-----------------')
print(f'Number of records: {len(sales)}')
print(f'Total sales: ${total_sales:,.2f}')
print(f'Mean: ${mean_sales:,.2f}')
print(f'Median: ${median_sales:,.2f}')
print(f'Mode: ${mode_sales:,.2f}')
print(f'Standard deviation: ${stdev_sales:,.2f}')
print(f'Lowest: ${lowest_sales:,.2f}')
print(f'Highest: ${highest_sales:,.2f}')

# Tasks 3 and 4: classify each day and count the categories
excellent_days = 0
good_days = 0
average_days = 0
needs_improvement_days = 0

print()
print('SALES PERFORMANCE')
print('-----------------')
for i in range(len(days)):
    if sales[i] >= 1800:
        performance = 'Excellent'
        excellent_days += 1
    elif sales[i] >= 1500:
        performance = 'Good'
        good_days += 1
    elif sales[i] >= 1200:
        performance = 'Average'
        average_days += 1
    else:
        performance = 'Needs Improvement'
        needs_improvement_days += 1
    print(f'{days[i]}: ${sales[i]:,.2f} - {performance}')

print()
print(f'Excellent days: {excellent_days}')
print(f'Good days: {good_days}')
print(f'Average days: {average_days}')
print(f'Needs Improvement days: {needs_improvement_days}')

# Task 5: days meeting the sales target
target = 1500
target_days = 0

print()
print('SALES TARGET ANALYSIS')
print('-----------------')
for i in range(len(days)):
    if sales[i] >= target:
        print(f'{days[i]}: ${sales[i]:,.2f}')
        target_days += 1

print(f'Days meeting target: {target_days}')

# Challenge 2: percentage meeting target
percent_target = (target_days / len(sales)) * 100
print(f'Percentage meeting target: {percent_target:.0f}%')

# Challenge 1: above average days
print()
print('ABOVE AVERAGE DAYS')
print('-----------------')
above_average_days = 0
for i in range(len(days)):
    if sales[i] > mean_sales:
        print(f'{days[i]}: ${sales[i]:,.2f}')
        above_average_days += 1

print(f'Above average records: {above_average_days}')

# Challenge 3: highest sales day
best_index = sales.index(highest_sales)
print()
print(f'Highest sales day: {days[best_index]} - ${highest_sales:,.2f}')

# Task 6: final business analysis
print()
print('FINAL BUSINESS ANALYSIS')
print('-----------------')
if mean_sales >= 1700:
    print('Sales performance is excellent.')
elif mean_sales >= 1500:
    print('Sales performance is good.')
else:
    print('Sales performance needs improvement.')