

# Set 2 -- Retail Banking Transaction Review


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
