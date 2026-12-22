
# Set 1 – E-Commerce Catalogue and Traffic Analysis

## 1. Binary Search Tree for Product Categories

A Binary Search Tree (BST) stores product categories in alphabetical order. It allows efficient insertion, searching, and traversal of category names.

### Insertion Pseudocode

```text
START

CREATE an empty BST

FUNCTION INSERT(root, category)

    IF root is NULL THEN
        CREATE a new node with category
        RETURN the new node
    END IF

    IF category is equal to root.data THEN
        RETURN root
    ELSE IF category is alphabetically smaller than root.data THEN
        root.left = INSERT(root.left, category)
    ELSE
        root.right = INSERT(root.right, category)
    END IF

    RETURN root

END FUNCTION

STOP
```

### Searching Pseudocode

```text
START

FUNCTION SEARCH(root, category)

    IF root is NULL THEN
        PRINT "Category Not Found"
        RETURN FALSE
    END IF

    IF root.data is equal to category THEN
        PRINT "Category Found"
        RETURN TRUE
    ELSE IF category is smaller than root.data THEN
        RETURN SEARCH(root.left, category)
    ELSE
        RETURN SEARCH(root.right, category)
    END IF

END FUNCTION

STOP
```

### Tree Traversal Methods

- **Inorder (Left → Root → Right):** Visits the left subtree, current node, and right subtree. It displays the categories in alphabetical order.
- **Preorder (Root → Left → Right):** Visits the root first, followed by the left and right subtrees.
- **Postorder (Left → Right → Root):** Visits both subtrees before processing the root node.

### Traversal Pseudocode

```text
START

FUNCTION INORDER(root)
    IF root is not NULL THEN
        INORDER(root.left)
        PRINT root.data
        INORDER(root.right)
    END IF
END FUNCTION

FUNCTION PREORDER(root)
    IF root is not NULL THEN
        PRINT root.data
        PREORDER(root.left)
        PREORDER(root.right)
    END IF
END FUNCTION

FUNCTION POSTORDER(root)
    IF root is not NULL THEN
        POSTORDER(root.left)
        POSTORDER(root.right)
        PRINT root.data
    END IF
END FUNCTION

STOP
```

---

## 2. Hash Table with Chaining and Built-in HashMap

Hashing is used to find products quickly using their SKU numbers. Separate chaining handles collisions when multiple SKU values generate the same bucket index.

### Insertion Pseudocode

```text
START

CREATE a hash table with fixed size

FUNCTION INSERT(SKU, productDetails)

    index = SKU MOD tableSize

    FOR each entry in table[index]
        IF entry.SKU == SKU THEN
            UPDATE entry with productDetails
            RETURN
        END IF
    END FOR

    ADD (SKU, productDetails) to table[index]

END FUNCTION

STOP
```

### Searching Pseudocode

```text
START

FUNCTION SEARCH(SKU)

    index = SKU MOD tableSize

    FOR each entry in table[index]
        IF entry.SKU == SKU THEN
            PRINT entry.productDetails
            RETURN
        END IF
    END FOR

    PRINT "Product Not Found"

END FUNCTION

STOP
```

### Collision Handling

A collision happens when two different SKU numbers produce the same hash index. Separate chaining handles this by storing multiple entries in the same bucket using a linked list.

**Example:**

```text
Hash Function: index = SKU MOD 10

SKU 101 → Index 1
SKU 111 → Index 1

Both SKUs are stored in the same bucket using chaining.
```

### Lookup Time Comparison Pseudocode

```text
START

CREATE 100,000 sample SKU records

INSERT all records into Custom Hash Table
INSERT all records into Built-in HashMap

SELECT a SKU for searching

START timer
SEARCH the SKU in Custom Hash Table
RECORD custom lookup time

START timer
SEARCH the same SKU in Built-in HashMap
RECORD HashMap lookup time

DISPLAY both lookup times
COMPARE the results

STOP
```

**Reason for using HashMap:** Java HashMap provides direct access to values using unique keys. Its average lookup complexity is O(1), which makes it suitable for applications with frequent SKU searches.

---

## 3. Microservice Dependencies Using Graphs

A directed graph represents the dependency between different microservices. Each service is represented as a vertex, and the dependency between services is represented as a directed edge.

**Example:**

```text
Cart → Pricing → Inventory
```

### BFS-Based Topological Sorting Pseudocode

```text
START

CREATE a directed graph of microservices

CALCULATE the indegree of every vertex

CREATE an empty queue
CREATE an empty deploymentList

FOR each vertex in graph
    IF indegree[vertex] == 0 THEN
        ADD vertex to queue
    END IF
END FOR

WHILE queue is not empty

    REMOVE the front vertex from queue
    ADD vertex to deploymentList

    FOR each adjacent vertex
        DECREASE its indegree by 1

        IF indegree of adjacent vertex == 0 THEN
            ADD adjacent vertex to queue
        END IF
    END FOR

END WHILE

IF size of deploymentList == total number of vertices THEN
    PRINT deploymentList
    PRINT "Valid Deployment Order"
ELSE
    PRINT "Circular Dependency Detected"
END IF

STOP
```

**Reason for using BFS:** BFS-based topological sorting arranges services according to their dependencies. It also detects circular dependencies when some services cannot be included in the deployment order.

---

## 4. Finding the Busiest 3-Hour Traffic Window Using Sliding Window

The sliding window technique identifies the continuous three-hour period with the highest number of requests. Since requests are recorded every minute, the window size is 180 minutes.

### Pseudocode

```text
START

READ requestsPerMinute[ ]

SET windowSize = 180

CALCULATE the sum of the first 180 elements
SET maxSum = windowSum
SET startIndex = 0

FOR i = windowSize TO n - 1

    windowSum = windowSum - requestsPerMinute[i - windowSize]
    windowSum = windowSum + requestsPerMinute[i]

    IF windowSum > maxSum THEN
        maxSum = windowSum
        startIndex = i - windowSize + 1
    END IF

END FOR

PRINT "Maximum Requests:", maxSum
PRINT "Starting Index:", startIndex
PRINT "Ending Index:", startIndex + windowSize - 1

STOP
```

**Reason for using Sliding Window:** It updates the previous window sum by removing the outgoing value and adding the incoming value. This avoids repeated calculations and achieves O(n) time complexity.

---

## 5. Finding Gift-Card Pairs Using Two Pointers

The two-pointer technique finds pairs of order values whose sum matches the given gift-card amount. It works efficiently because the order values are already sorted.

### Pseudocode

```text
START

READ sortedOrderValues[ ]
READ targetValue

SET left = 0
SET right = n - 1

WHILE left < right

    sum = sortedOrderValues[left] + sortedOrderValues[right]

    IF sum == targetValue THEN
        PRINT sortedOrderValues[left], sortedOrderValues[right]
        left = left + 1
        right = right - 1

    ELSE IF sum < targetValue THEN
        left = left + 1

    ELSE
        right = right - 1

    END IF

END WHILE

STOP
```

**Reason for using Two Pointers:** The two-pointer method uses the sorted order of values to find matching pairs without checking every possible combination. It takes O(n) time.

---

## Decision Table

| Problem | Data Structure / Technique | Reason for Selection |
|---|---|---|
| Product category management | Binary Search Tree (BST) | Supports insertion, searching, and alphabetical traversal of categories. |
| SKU identification | Hash Table with Chaining / HashMap | Provides fast product lookup and manages collisions. |
| Microservice deployment | Directed Graph with BFS | Finds a valid deployment sequence and detects circular dependencies. |
| Peak traffic identification | Sliding Window | Finds the maximum requests in a continuous three-hour period efficiently. |
| Gift-card pair identification | Two Pointers | Finds matching pairs in a sorted list with fewer comparisons. |

## Result

The e-commerce catalogue and traffic analysis problems are solved using suitable data structures and techniques. BST manages product categories, hashing supports quick SKU searches, graphs handle microservice dependencies, sliding window identifies peak traffic, and two pointers find matching gift-card pairs efficiently.
