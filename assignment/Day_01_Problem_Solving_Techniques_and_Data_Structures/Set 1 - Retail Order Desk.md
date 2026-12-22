# **Set 1 – Retail Order Desk**

## **1. Linear Search and Binary Search**

### **A. Linear Search**

```text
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

### **B. Binary Search**

*Note: Orders must be sorted by orderId.*

```text
BEGIN
    READ sorted orders
    READ targetOrderId

    SET low = 0
    SET high = n - 1
    SET found = FALSE

    WHILE low <= high
        SET mid = (low + high) / 2

        IF orders[mid].orderId = targetOrderId THEN
            PRINT "Order Found"
            PRINT orders[mid]
            SET found = TRUE
            BREAK

        ELSE IF orders[mid].orderId < targetOrderId THEN
            low = mid + 1

        ELSE
            high = mid - 1
        END IF
    END WHILE

    IF found = FALSE THEN
        PRINT "Order Not Found"
    END IF
END
```

---

## **2. Sorting Orders by Amount (Descending)**

### **A. Bubble Sort – O(n²)**

```text
BEGIN
    READ orders
    SET n = number of orders

    FOR i = 0 TO n - 2
        SET swapped = FALSE

        FOR j = 0 TO n - 2 - i
            IF orders[j].amount < orders[j+1].amount THEN
                SWAP orders[j] AND orders[j+1]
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

**First Three Passes**

Initial Array:

`[40, 20, 60, 10, 50]`

- Pass 1: `[40, 60, 20, 50, 10]`
- Pass 2: `[60, 40, 50, 20, 10]`
- Pass 3: `[60, 50, 40, 20, 10]`

### **B. Merge Sort – O(n log n)**

**Merge Sort Algorithm**

```text
ALGORITHM MERGE_SORT(orders, left, right)

BEGIN
    IF left < right THEN

        SET mid = (left + right) / 2

        CALL MERGE_SORT(orders, left, mid)

        CALL MERGE_SORT(orders, mid + 1, right)

        CALL MERGE(orders, left, mid, right)

    END IF
END
```

**Merge Procedure**

```text
ALGORITHM MERGE(orders, left, mid, right)

BEGIN
    CREATE temporary array

    COMPARE elements from left and right parts

    INSERT the larger amount first

    COPY remaining elements into temporary array

    COPY temporary array back into orders
END
```

### **C. Built-in Sorting**

```text
BEGIN
    READ 10000 orders

    CREATE a copy of orders

    START timer

    SORT orders by amount in descending order
    USING Java built-in sort

    STOP timer

    PRINT sorted orders
    PRINT execution time
END
```

**Time Complexity Comparison**

| Sorting Algorithm | Time Complexity |
|---|---|
| Bubble Sort | O(n²) |
| Merge Sort | O(n log n) |
| Built-in Object Sort | O(n log n) |

---

## **3. Duplicate Order Detection Using HashSet**

### **Algorithm**

```text
BEGIN
    CREATE empty HashSet called seen

    READ orders from orders.csv

    FOR EACH order IN orders

        EXTRACT customerId
        EXTRACT amount
        EXTRACT createdAt

        CONVERT createdAt into minute format

        CREATE key =
            customerId + amount + minute

        IF key EXISTS in seen THEN

            PRINT "Duplicate Order Found"
            PRINT order.orderId

        ELSE

            ADD key TO seen

        END IF

    END FOR

END
```

### **Example**

- Order 101: Customer 201, Amount 500, Time 10:30
- Order 102: Customer 202, Amount 700, Time 10:31
- Order 103: Customer 201, Amount 500, Time 10:30

**Output**

```text
Duplicate Order Found: 103
```

**Complexity:** Time – O(n) average, Space – O(n).

---

## **4. Custom Stack and Queue**

### **A. Stack – Undo Last Order Edit (LIFO)**

**Push Operation**

```text
BEGIN
    READ newEdit

    IF TOP = capacity - 1 THEN
        PRINT "Stack Full"

    ELSE
        TOP = TOP + 1
        stack[TOP] = newEdit

    END IF
END
```

**Pop Operation**

```text
BEGIN
    IF TOP = -1 THEN

        PRINT "Stack Empty"

    ELSE

        SET deletedEdit = stack[TOP]

        TOP = TOP - 1

        PRINT deletedEdit

    END IF
END
```

### **B. Queue – Order Dispatch (FIFO)**

**Enqueue Operation**

```text
BEGIN
    READ orderId

    IF size = capacity THEN

        PRINT "Queue Full"

    ELSE

        REAR = (REAR + 1) MOD capacity

        queue[REAR] = orderId

        size = size + 1

    END IF
END
```

**Dequeue Operation**

```text
BEGIN
    IF size = 0 THEN

        PRINT "Queue Empty"

    ELSE

        SET dispatchedOrder = queue[FRONT]

        FRONT = (FRONT + 1) MOD capacity

        size = size - 1

        PRINT dispatchedOrder

    END IF
END
```

### **C. Built-in Stack and Queue Using ArrayDeque**

```text
BEGIN
    CREATE ArrayDeque called stack

    PUSH order edits into stack

    POP the latest edit to undo

    CREATE ArrayDeque called queue

    INSERT orders using offer()

    REMOVE orders using poll()

    PRINT the results
END
```

**Complexity:**

- Stack – O(1) per operation.
- Queue – O(1) per operation (amortized).

---

## **5. Minimum Coins/Notes – Greedy and Dynamic Programming**

### **A. Greedy Algorithm**

```text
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

        PRINT count

    ELSE

        PRINT "Not Possible"

    END IF

END
```

### **B. Example Where Greedy Fails**

**Refund Amount = 10**

**Coins = {1, 5, 6}**

**Greedy Approach:**

`6 + 1 + 1 + 1 + 1 = 5 coins`

**Optimal Approach:**

`5 + 5 = 2 coins`

### **C. Dynamic Programming**

```text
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

        PRINT DP[refundAmount]

    END IF

END
```

**Example Output**

```text
Refund Amount = 10
Coins = {1, 5, 6}

Minimum Coins = 2
Selected Coins = 5 + 5
```

**Complexity Comparison**

| Algorithm | Time Complexity | Space Complexity |
|---|---|---|
| Greedy | O(A × k) worst case | O(1) |
| Dynamic Programming | O(A × k) | O(A) |

*Here, A = Refund Amount and k = Number of Coin Denominations.*
