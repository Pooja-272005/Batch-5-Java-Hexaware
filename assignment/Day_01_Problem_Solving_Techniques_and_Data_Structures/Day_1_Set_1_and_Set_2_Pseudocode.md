# Day 1 -- Problem Solving Techniques and Data Structures

## Set 1 -- Retail Order Desk

### Business Scenario

An online retailer processes around 50,000 orders every day. Support
staff need to find orders quickly, the warehouse needs to rank orders by
amount, and finance needs to identify duplicate submissions before
payment.

------------------------------------------------------------------------

## 1. Linear Search and Binary Search

### A. Linear Search -- Pseudocode

``` text
BEGIN
    READ orders
    READ targetOrderId

    SET i = 0
    SET found = FALSE

    WHILE i < n
        IF orders[i].orderId = targetOrderId THEN
            PRINT "Order Found"
            PRINT orders[i]
            SET found = TRUE
            BREAK
        END IF

        i = i + 1
    END WHILE

    IF found = FALSE THEN
        PRINT "Order Not Found"
    END IF
END
```

### B. Binary Search -- Pseudocode

``` text
BEGIN
    READ orders sorted by orderId
    READ targetOrderId

    SET low = 0
    SET high = n - 1
    SET comparisons = 0

    WHILE low <= high
        SET mid = low + (high - low) / 2
        comparisons = comparisons + 1

        IF orders[mid].orderId = targetOrderId THEN
            PRINT "Order Found"
            PRINT orders[mid]
            BREAK
        ELSE IF orders[mid].orderId < targetOrderId THEN
            low = mid + 1
        ELSE
            high = mid - 1
        END IF
    END WHILE

    PRINT "Total Comparisons:", comparisons
END
```

### Comparison

  Search Method   Best Case   Average Case   Worst Case   Space
  --------------- ----------- -------------- ------------ -------
  Linear Search   O(1)        O(n)           O(n)         O(1)
  Binary Search   O(1)        O(log n)       O(log n)     O(1)

**Explanation:** Linear search checks orders one by one. Binary search
repeatedly divides the sorted list into two halves. For 50,000 sorted
order IDs, binary search needs at most about 16 comparisons (since 2\^16
is 65,536), while linear search may check all 50,000 records.

**Result:** Binary search is more efficient for locating an order when
the order IDs are sorted.

------------------------------------------------------------------------

## 2. Sorting Orders by Amount in Descending Order

### A. Bubble Sort -- Pseudocode

``` text
BEGIN
    READ orders
    SET n = number of orders

    FOR i = 0 TO n - 2
        SET swapped = FALSE

        FOR j = 0 TO n - 2 - i
            IF orders[j].amount < orders[j + 1].amount THEN
                SWAP orders[j] AND orders[j + 1]
                SET swapped = TRUE
            END IF
        END FOR

        IF swapped = FALSE THEN
            BREAK
        END IF
    END FOR

    PRINT sorted orders
END
```

### First Three Passes

Initial values:

`[40, 20, 60, 10, 50]`

  Pass      Values after the pass
  --------- -----------------------
  Initial   40, 20, 60, 10, 50
  Pass 1    40, 60, 20, 50, 10
  Pass 2    60, 40, 50, 20, 10
  Pass 3    60, 50, 40, 20, 10

### B. Merge Sort -- Pseudocode

``` text
ALGORITHM MERGE_SORT(orders, left, right)

BEGIN
    IF left < right THEN
        SET mid = left + (right - left) / 2

        CALL MERGE_SORT(orders, left, mid)
        CALL MERGE_SORT(orders, mid + 1, right)

        CALL MERGE(orders, left, mid, right)
    END IF
END
```

**Merge Procedure**

``` text
ALGORITHM MERGE(orders, left, mid, right)

BEGIN
    CREATE temporary array

    COMPARE amounts from the left and right parts

    PLACE the larger amount first

    COPY any remaining elements

    COPY the temporary array back into orders
END
```

### C. Built-in Sorting -- Pseudocode

``` text
BEGIN
    READ 10000 orders

    CREATE a copy of the orders

    START timer
    SORT the copied orders by amount in descending order
        USING Java built-in sorting
    STOP timer

    PRINT sorted orders
    PRINT execution time
END
```

### Comparison

  Sorting Method     Best Case                  Average Case   Worst Case   Space
  ------------------ -------------------------- -------------- ------------ -------
  Bubble Sort        O(n) with early stopping   O(n²)          O(n²)        O(1)
  Merge Sort         O(n log n)                 O(n log n)     O(n log n)   O(n)
  Java object sort   O(n log n)                 O(n log n)     O(n log n)   O(n)

**Explanation:** Bubble sort compares adjacent elements and swaps them
when they are in the wrong order. Merge sort divides the list into
smaller parts and merges them in sorted order. Built-in sorting is
optimized for practical use.

**Result:** Merge sort and built-in sorting are more suitable than
bubble sort for 10,000 orders.

------------------------------------------------------------------------

## 3. Duplicate Order Detection Using HashSet

**Purpose:** Find orders with the same customer ID and amount created
within the same minute.

### Pseudocode

``` text
BEGIN
    CREATE empty HashSet called seen

    READ orders from orders.csv

    FOR EACH order IN orders
        EXTRACT customerId
        EXTRACT amount
        EXTRACT createdAt

        CONVERT createdAt to year-month-day hour:minute

        CREATE key = customerId + amount + minute

        IF key EXISTS in seen THEN
            PRINT "Duplicate Order Found"
            PRINT order.orderId
        ELSE
            ADD key TO seen
        END IF
    END FOR
END
```

### Example

  Order ID     Customer ID   Amount Created Time
  ---------- ------------- -------- --------------
  101                  201      500 10:30:10
  102                  202      700 10:31:15
  103                  201      500 10:30:45
  104                  203      300 10:32:20

**Output**

``` text
Duplicate Order Found: 103
```

Orders 101 and 103 have the same customer ID and amount within the same
minute.

**Complexity**

-   Average time complexity: O(n)
-   Space complexity: O(n)

**Explanation:** HashSet stores unique keys and allows fast average-time
lookup. It avoids comparing every order with every other order.

**Result:** HashSet helps detect duplicate orders efficiently.

------------------------------------------------------------------------

## 4. Custom Stack and Queue

### A. Stack -- Undo Last Order Edit (LIFO)

**Push -- Pseudocode**

``` text
BEGIN
    READ editDetails

    IF TOP = capacity - 1 THEN
        PRINT "Stack Full"
    ELSE
        TOP = TOP + 1
        stack[TOP] = editDetails
    END IF
END
```

**Pop -- Pseudocode**

``` text
BEGIN
    IF TOP = -1 THEN
        PRINT "Stack Empty"
    ELSE
        SET lastEdit = stack[TOP]
        TOP = TOP - 1
        PRINT "Undo Edit:", lastEdit
    END IF
END
```

### B. Queue -- Dispatch Line (FIFO)

**Enqueue -- Pseudocode**

``` text
BEGIN
    READ orderId

    IF size = capacity THEN
        PRINT "Queue Full"
    ELSE
        IF size = 0 THEN
            FRONT = 0
        END IF

        REAR = (REAR + 1) MOD capacity
        queue[REAR] = orderId
        size = size + 1
    END IF
END
```

**Dequeue -- Pseudocode**

``` text
BEGIN
    IF size = 0 THEN
        PRINT "Queue Empty"
    ELSE
        SET dispatchedOrder = queue[FRONT]

        IF size = 1 THEN
            FRONT = -1
            REAR = -1
        ELSE
            FRONT = (FRONT + 1) MOD capacity
        END IF

        size = size - 1
        PRINT "Dispatch Order:", dispatchedOrder
    END IF
END
```

### C. Built-in Stack and Queue Using ArrayDeque

``` text
BEGIN
    CREATE ArrayDeque called editStack
    PUSH order edits into editStack
    POP the latest edit to undo it

    CREATE ArrayDeque called dispatchQueue
    INSERT orders using offer()
    REMOVE orders using poll()

    PRINT the results
END
```

### Comparison

  Feature              Custom Implementation         Built-in ArrayDeque
  -------------------- ----------------------------- -------------------------
  Stack insertion      Push                          push()
  Stack deletion       Pop                           pop()
  Queue insertion      Enqueue                       offer()
  Queue deletion       Dequeue                       poll()
  Time per operation   O(1)                          O(1) amortized
  Storage              Fixed array in this example   Automatically resizable

**Explanation:** Stack follows LIFO, so the latest edit is undone first.
Queue follows FIFO, so the first order received is dispatched first. A
custom implementation explains how the structure works, while ArrayDeque
is easier to use in applications.

**Result:** Stack is suitable for undo operations and Queue is suitable
for order dispatch.

------------------------------------------------------------------------

## 5. Minimum Notes or Coins for a Refund

### A. Greedy Method -- Pseudocode

``` text
BEGIN
    READ refundAmount
    READ coin denominations

    SORT coins in descending order

    SET count = 0

    FOR EACH coin IN coins
        WHILE refundAmount >= coin
            refundAmount = refundAmount - coin
            count = count + 1
        END WHILE
    END FOR

    IF refundAmount = 0 THEN
        PRINT "Minimum Coins:", count
    ELSE
        PRINT "Not Possible"
    END IF
END
```

### B. Example Where Greedy Fails

Refund amount = 10

Available coins = {1, 5, 6}

-   Greedy selection: 6 + 1 + 1 + 1 + 1 = 5 coins.
-   Better selection: 5 + 5 = 2 coins.

Therefore, greedy does not always produce the minimum number of coins.

### C. Dynamic Programming -- Pseudocode

``` text
BEGIN
    READ refundAmount
    READ coin denominations

    CREATE DP array of size refundAmount + 1

    INITIALIZE all DP values to INFINITY
    SET DP[0] = 0

    FOR amount = 1 TO refundAmount
        FOR EACH coin IN coins
            IF coin <= amount THEN
                DP[amount] = MIN(
                    DP[amount],
                    1 + DP[amount - coin]
                )
            END IF
        END FOR
    END FOR

    IF DP[refundAmount] = INFINITY THEN
        PRINT "Not Possible"
    ELSE
        PRINT "Minimum Coins:", DP[refundAmount]
    END IF
END
```

### DP Example

Amount = 10; Coins = {1, 5, 6}

    Amount   Minimum Coins Combination
  -------- --------------- ---------------
         0               0 --
         1               1 1
         2               2 1 + 1
         3               3 1 + 1 + 1
         4               4 1 + 1 + 1 + 1
         5               1 5
         6               1 6
         7               2 6 + 1
         8               3 6 + 1 + 1
         9               4 6 + 1 + 1 + 1
        10               2 5 + 5

**Complexity**

  Method                Time                                 Space
  --------------------- ------------------------------------ -------
  Greedy                O(k) for a fixed denomination list   O(1)
  Dynamic Programming   O(A × k)                             O(A)

Here, `A` is the refund amount and `k` is the number of denominations.

**Explanation:** Greedy selects the largest possible coin first. Dynamic
programming checks smaller amounts and stores the minimum coin count to
find an optimal result.

**Result:** Dynamic programming guarantees the minimum coin count for
the given denominations, while greedy may fail for some denomination
sets.

------------------------------------------------------------------------

## Set 1 -- Complexity Summary

  -----------------------------------------------------------------------
  Task              Algorithm / Data  Time Complexity   Space Complexity
                    Structure                           
  ----------------- ----------------- ----------------- -----------------
  1                 Linear Search     O(n)              O(1)

  1                 Binary Search     O(log n)          O(1)

  2                 Bubble Sort       O(n²)             O(1)

  2                 Merge Sort        O(n log n)        O(n)

  2                 Built-in object   O(n log n)        O(n)
                    sort                                

  3                 HashSet           O(n) average      O(n)

  4                 Stack             O(1) per          O(n)
                                      operation         

  4                 Queue             O(1) per          O(n)
                                      operation         

  5                 Greedy            O(k)              O(1)

  5                 Dynamic           O(A × k)          O(A)
                    Programming                         
  -----------------------------------------------------------------------

------------------------------------------------------------------------

# Set 2 -- Retail Banking Transaction Review

### Business Scenario

A retail bank reviews card transactions every day. Auditors need quick
transaction lookups, customer statements sorted by posting date,
duplicate transaction detection, a manual-review queue and a way to find
the highest and lowest transaction amounts.

------------------------------------------------------------------------

## 1. Binary Search on 100,000 Transaction IDs

### Pseudocode -- Binary Search

``` text
BEGIN
    READ transactionIDs sorted in ascending order
    READ targetID

    SET low = 0
    SET high = n - 1
    SET comparisons = 0
    SET found = FALSE

    WHILE low <= high
        SET mid = low + (high - low) / 2
        comparisons = comparisons + 1

        IF transactionIDs[mid] = targetID THEN
            PRINT "Transaction Found"
            SET found = TRUE
            BREAK
        ELSE IF transactionIDs[mid] < targetID THEN
            low = mid + 1
        ELSE
            high = mid - 1
        END IF
    END WHILE

    IF found = FALSE THEN
        PRINT "Transaction Not Found"
    END IF

    PRINT "Total Comparisons:", comparisons
END
```

### Number of Comparisons

For 100,000 transaction IDs:

  Case           Binary Search          Linear Search
  --------- ------------------ ----------------------
  Best                       1                      1
  Average     Approximately 16   Approximately 50,000
  Worst                     17                100,000

**Explanation:** Binary search divides the sorted list into two halves
after each comparison. Linear search checks elements one by one. Binary
search is therefore much faster for a large sorted list.

**Complexity**

-   Binary Search: O(log n)
-   Linear Search: O(n)
-   Space: O(1) for both iterative methods.

**Result:** Binary search is more efficient for searching 100,000 sorted
transaction IDs.

------------------------------------------------------------------------

## 2. Sorting Customer Statements by Posting Date

### A. Insertion Sort -- Pseudocode

``` text
BEGIN
    READ customerTransactions

    FOR i = 1 TO n - 1
        SET current = customerTransactions[i]
        SET j = i - 1

        WHILE j >= 0 AND
              customerTransactions[j].postingDate > current.postingDate

            customerTransactions[j + 1] = customerTransactions[j]
            j = j - 1
        END WHILE

        customerTransactions[j + 1] = current
    END FOR

    PRINT sorted customerTransactions
END
```

### B. Merge Sort -- Pseudocode

``` text
ALGORITHM MERGE_SORT(transactions, left, right)

BEGIN
    IF left < right THEN
        SET mid = left + (right - left) / 2

        CALL MERGE_SORT(transactions, left, mid)
        CALL MERGE_SORT(transactions, mid + 1, right)

        CALL MERGE(transactions, left, mid, right)
    END IF
END
```

**Merge Procedure**

``` text
BEGIN
    CREATE temporary array

    COMPARE posting dates from both parts

    IF both dates are equal THEN
        SELECT the element from the left part first
    ELSE
        SELECT the transaction with the earlier date
    END IF

    COPY remaining transactions

    COPY temporary array into original array
END
```

### Example

Initial records:

  Transaction ID   Posting Date     Amount
  ---------------- -------------- --------
  101              15-12-2026          500
  102              10-12-2026          800
  103              20-12-2026          300
  104              12-12-2026          600

Sorted records:

  Transaction ID   Posting Date     Amount
  ---------------- -------------- --------
  102              10-12-2026          800
  104              12-12-2026          600
  101              15-12-2026          500
  103              20-12-2026          300

### Stability of Sorting

Stability means that records with equal posting dates maintain their
original relative order after sorting.

Example:

  Transaction ID   Timestamp
  ---------------- -----------
  101              10:30
  102              10:30
  103              10:45

After stable sorting, transactions 101 and 102 remain in the same order.

**Why stability matters:** It preserves the original sequence when two
transactions share the same timestamp. This helps avoid confusion while
reviewing customer statements.

### Complexity Comparison

  Algorithm        Best Case    Average Case   Worst Case   Space
  ---------------- ------------ -------------- ------------ -------
  Insertion Sort   O(n)         O(n²)          O(n²)        O(1)
  Merge Sort       O(n log n)   O(n log n)     O(n log n)   O(n)

**Explanation:** Insertion sort is useful for small or nearly sorted
statements. Merge sort is more suitable for large transaction records.

**Result:** Both methods arrange transactions by posting date. A stable
implementation keeps equal-date transactions in their original order.

------------------------------------------------------------------------

## 3. Duplicate Transaction Detection Using HashMap

**Purpose:** Find duplicate postings with the same account, amount and
merchant within 60 seconds.

### Pseudocode

``` text
BEGIN
    CREATE empty HashMap called transactionMap

    READ transactions in chronological order

    FOR EACH transaction IN transactions
        EXTRACT accountNumber
        EXTRACT amount
        EXTRACT merchant
        EXTRACT transactionTime

        CREATE key = accountNumber + amount + merchant

        IF key EXISTS in transactionMap THEN
            SET previousTime = transactionMap[key]
            SET difference = transactionTime - previousTime

            IF difference <= 60 seconds THEN
                PRINT "Duplicate Transaction Found"
                PRINT transaction.transactionID
            END IF
        END IF

        UPDATE transactionMap[key] = transactionTime
    END FOR
END
```

### Example

  Transaction ID   Account     Amount Merchant   Time
  ---------------- --------- -------- ---------- ----------
  501              1001           500 Amazon     10:30:10
  502              1002           700 Flipkart   10:31:15
  503              1001           500 Amazon     10:30:45
  504              1003           300 Myntra     10:32:20

**Output**

``` text
Duplicate Transaction Found
Transaction ID: 503
```

The time difference between transactions 501 and 503 is 35 seconds.

**Why HashMap?**

-   Stores transaction information using a key.
-   Provides fast average-time lookup.
-   Avoids comparing every transaction with all other transactions.

**Complexity**

-   Average time: O(n)
-   Space: O(n)

**Result:** HashMap helps identify duplicate transaction postings
efficiently.

------------------------------------------------------------------------

## 4. Queue and Stack Implementation Without Library Collections

### A. Queue -- Manual Review Backlog (FIFO)

**Enqueue -- Pseudocode**

``` text
BEGIN
    READ transactionID

    IF size = capacity THEN
        PRINT "Queue Full"
    ELSE
        IF size = 0 THEN
            FRONT = 0
        END IF

        REAR = (REAR + 1) MOD capacity
        queue[REAR] = transactionID
        size = size + 1
    END IF
END
```

**Dequeue -- Pseudocode**

``` text
BEGIN
    IF size = 0 THEN
        PRINT "Queue Empty"
    ELSE
        SET reviewedTransaction = queue[FRONT]

        IF size = 1 THEN
            FRONT = -1
            REAR = -1
        ELSE
            FRONT = (FRONT + 1) MOD capacity
        END IF

        size = size - 1
        PRINT reviewedTransaction
    END IF
END
```

### B. Stack -- Reverse Last Adjustment (LIFO)

**Push -- Pseudocode**

``` text
BEGIN
    READ adjustmentDetails

    IF TOP = capacity - 1 THEN
        PRINT "Stack Full"
    ELSE
        TOP = TOP + 1
        stack[TOP] = adjustmentDetails
    END IF
END
```

**Pop -- Pseudocode**

``` text
BEGIN
    IF TOP = -1 THEN
        PRINT "Stack Empty"
    ELSE
        SET lastAdjustment = stack[TOP]
        TOP = TOP - 1

        REVERSE lastAdjustment

        PRINT "Adjustment Reversed"
    END IF
END
```

### C. Built-in Implementation Using ArrayDeque

``` text
BEGIN
    CREATE ArrayDeque called reviewQueue

    INSERT transactions using offer()
    REMOVE transactions using poll()

    CREATE ArrayDeque called adjustmentStack

    INSERT adjustments using push()
    REMOVE adjustments using pop()

    PRINT results
END
```

### Comparison

  Feature              Custom Implementation   Built-in ArrayDeque
  -------------------- ----------------------- -------------------------
  Queue insertion      Enqueue                 offer()
  Queue deletion       Dequeue                 poll()
  Stack insertion      Push                    push()
  Stack deletion       Pop                     pop()
  Time per operation   O(1)                    O(1) amortized
  Storage              Array                   Automatically resizable

**Explanation:** Queue follows FIFO and processes the earliest received
transaction first. Stack follows LIFO and reverses the most recent
adjustment first.

**Result:** Queue is suitable for manual reviews, while Stack is
suitable for reversing adjustments.

------------------------------------------------------------------------

## 5. Finding Highest and Lowest Transaction Amount

### A. Divide and Conquer -- Pseudocode

``` text
ALGORITHM FIND_MIN_MAX(amounts, left, right)

BEGIN
    IF left = right THEN
        RETURN amounts[left], amounts[left]
    END IF

    IF right = left + 1 THEN
        IF amounts[left] > amounts[right] THEN
            RETURN amounts[right], amounts[left]
        ELSE
            RETURN amounts[left], amounts[right]
        END IF
    END IF

    SET mid = left + (right - left) / 2

    CALL FIND_MIN_MAX(amounts, left, mid)
    STORE result as leftMin and leftMax

    CALL FIND_MIN_MAX(amounts, mid + 1, right)
    STORE result as rightMin and rightMax

    SET minimum = MIN(leftMin, rightMin)
    SET maximum = MAX(leftMax, rightMax)

    RETURN minimum, maximum
END
```

### B. Brute Force -- Pseudocode

``` text
BEGIN
    READ transactionAmounts

    SET minimum = transactionAmounts[0]
    SET maximum = transactionAmounts[0]

    FOR i = 1 TO n - 1
        IF transactionAmounts[i] < minimum THEN
            minimum = transactionAmounts[i]
        END IF

        IF transactionAmounts[i] > maximum THEN
            maximum = transactionAmounts[i]
        END IF
    END FOR

    PRINT "Minimum Amount:", minimum
    PRINT "Maximum Amount:", maximum
END
```

### Example

Input:

`[500, 1200, 300, 2500, 800, 150]`

**Output**

``` text
Minimum Transaction Amount: 150
Maximum Transaction Amount: 2500
```

### Comparison

  Feature            Divide and Conquer                    Brute Force
  ------------------ ------------------------------------- ----------------------
  Approach           Recursive                             Iterative
  Working            Divides the list into smaller parts   Checks every element
  Time Complexity    O(n)                                  O(n)
  Space Complexity   O(log n)                              O(1)

**Explanation:** Both approaches find the minimum and maximum values.
Brute force is simple to implement, while divide and conquer divides the
problem into smaller parts and combines their results.

**Result:** Both methods identify the highest and lowest transaction
amounts.

------------------------------------------------------------------------

## Set 2 -- Complexity Summary

  --------------------------------------------------------------------------
  Task        Algorithm / Best Case   Average     Worst Case     Space
              Data                    Case                       
              Structure                                          
  ----------- ----------- ----------- ----------- -------------- -----------
  1           Binary      O(1)        O(log n)    O(log n)       O(1)
              Search                                             

  1           Linear      O(1)        O(n)        O(n)           O(1)
              Search                                             

  2           Insertion   O(n)        O(n²)       O(n²)          O(1)
              Sort                                               

  2           Merge Sort  O(n log n)  O(n log n)  O(n log n)     O(n)

  3           HashMap     O(n)        O(n)        O(n²)          O(n)
                          average     average     pathological   

  4           Stack       O(1)        O(1)        O(1)           O(n)

  4           Queue       O(1)        O(1)        O(1)           O(n)

  5           Divide and  O(n)        O(n)        O(n)           O(log n)
              Conquer                                            

  5           Brute Force O(n)        O(n)        O(n)           O(1)
  --------------------------------------------------------------------------

------------------------------------------------------------------------

## Overall Conclusion

Searching, sorting and data structures are important for processing
retail and banking records. Binary search helps find records quickly,
sorting techniques arrange data in the required order, and hash-based
structures identify duplicates. Stack and Queue manage operations in the
correct sequence. Greedy and Dynamic Programming solve refund problems,
while Divide and Conquer and Brute Force find minimum and maximum
values.

Choosing suitable techniques improves the efficiency and performance of
both systems.

------------------------------------------------------------------------

## Submission Checklist

-   [ ] Set 1 -- All five task pseudocode sections
-   [ ] Set 1 -- Examples and complexity table
-   [ ] Set 2 -- All five task pseudocode sections
-   [ ] Set 2 -- Examples and complexity table
-   [ ] Java source code files
-   [ ] Sample console outputs
