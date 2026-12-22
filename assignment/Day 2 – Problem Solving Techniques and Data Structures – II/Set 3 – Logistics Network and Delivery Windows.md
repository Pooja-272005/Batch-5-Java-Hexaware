
# Set 3 – Logistics Network and Delivery Windows

## 1. Binary Search Tree for Hub Codes

A Binary Search Tree (BST) stores hub codes in an ordered structure. It supports insertion, searching, and height calculation.

### Insertion and Searching Pseudocode

```text
START

FUNCTION INSERT(root, hubCode)

    IF root is NULL THEN
        CREATE new node with hubCode
        RETURN new node
    END IF

    IF hubCode < root.data THEN
        root.left = INSERT(root.left, hubCode)
    ELSE IF hubCode > root.data THEN
        root.right = INSERT(root.right, hubCode)
    END IF

    RETURN root

END FUNCTION

FUNCTION SEARCH(root, hubCode)

    IF root is NULL THEN
        PRINT "Hub Not Found"
        RETURN
    END IF

    IF root.data == hubCode THEN
        PRINT "Hub Found"
    ELSE IF hubCode < root.data THEN
        SEARCH(root.left, hubCode)
    ELSE
        SEARCH(root.right, hubCode)
    END IF

END FUNCTION

STOP
```

### Tree Height Pseudocode

```text
START

FUNCTION HEIGHT(root)

    IF root is NULL THEN
        RETURN 0
    END IF

    leftHeight = HEIGHT(root.left)
    rightHeight = HEIGHT(root.right)

    RETURN 1 + MAX(leftHeight, rightHeight)

END FUNCTION

STOP
```

**Effect of Sorted Input:** When hub codes are inserted in sorted order, the BST becomes skewed like a linked list. Its height becomes n, and searching and insertion may take O(n) time.

**Reason:** BST helps organize hub codes and supports searching and insertion based on their values.

---

## 2. Parcel Tracking Using HashMap

HashMap stores parcel tracking numbers along with their last scanned hub. It helps identify when the same parcel is scanned again at the same hub.

### Pseudocode

```text
START

CREATE an empty HashMap

FUNCTION CHECK_SCAN(trackingNumber, hubCode)

    IF HashMap contains trackingNumber THEN

        IF HashMap[trackingNumber] == hubCode THEN
            PRINT "Duplicate Scan Detected at Same Hub"
        ELSE
            PRINT "Parcel Scanned at Different Hub"
        END IF

    ELSE
        PRINT "First Scan Recorded"
    END IF

    HashMap[trackingNumber] = hubCode

END FUNCTION

STOP
```

**Reason:** HashMap provides average O(1) lookup and helps check parcel scan records quickly using tracking numbers.

---

## 3. Hub Network Using Graphs

An adjacency list represents the 10 hubs and their direct connections. BFS finds the route with the fewest hops, while DFS identifies all hubs reachable from the central depot.

### Adjacency List

```text
H1 → H2, H3
H2 → H4, H5
H3 → H6
H4 → H7
H5 → H7, H8
H6 → H8
H7 → H9
H8 → H9, H10
H9 → H10
H10 → -
```

### BFS – Shortest Route Pseudocode

```text
START

READ sourceHub and destinationHub

CREATE an empty queue
CREATE visited set
CREATE parent map

ADD sourceHub to queue
MARK sourceHub as visited

WHILE queue is not empty

    current = REMOVE from queue

    IF current == destinationHub THEN
        BREAK
    END IF

    FOR each neighbour of current

        IF neighbour is not visited THEN
            MARK neighbour as visited
            SET parent[neighbour] = current
            ADD neighbour to queue
        END IF

    END FOR

END WHILE

IF destinationHub is visited THEN
    TRACE parent map
    PRINT shortest route
ELSE
    PRINT "Route Not Found"
END IF

STOP
```

### DFS – Reachable Hubs Pseudocode

```text
START

CREATE an empty visited set

FUNCTION DFS(hub)

    MARK hub as visited
    PRINT hub

    FOR each neighbour of hub

        IF neighbour is not visited THEN
            DFS(neighbour)
        END IF

    END FOR

END FUNCTION

CALL DFS(centralDepot)

STOP
```

**Reason:** BFS finds the shortest route in terms of hops in an unweighted graph. DFS explores all connected hubs reachable from the central depot.

---

## 4. Highest Average 4-Hour Parcel Window Using Sliding Window

Sliding Window finds the four-hour period with the highest average parcel count by updating the previous window sum.

### Pseudocode

```text
START

READ hourlyParcelCounts[ ]

SET k = 4

CALCULATE sum of first 4 elements
SET maxSum = windowSum
SET startIndex = 0

FOR i = k TO n - 1

    windowSum = windowSum - hourlyParcelCounts[i - k]
    windowSum = windowSum + hourlyParcelCounts[i]

    IF windowSum > maxSum THEN
        maxSum = windowSum
        startIndex = i - k + 1
    END IF

END FOR

highestAverage = maxSum / 4.0

PRINT "Starting Index:", startIndex
PRINT "Highest Average:", highestAverage

STOP
```

**Reason:** Sliding Window avoids calculating the sum again for every four-hour period. It finds the highest average in O(n) time.

---

## 5. Route Palindrome Check Using Two Pointers

The two-pointer technique checks whether a delivery route is a palindrome. It ignores letter case and separators before comparing the route from both ends.

### Pseudocode

```text
START

READ routeDescription

CONVERT routeDescription to lowercase
REMOVE spaces and separators

SET left = 0
SET right = length - 1

WHILE left < right

    IF routeDescription[left] != routeDescription[right] THEN
        PRINT "Not a Palindrome"
        STOP
    END IF

    left = left + 1
    right = right - 1

END WHILE

PRINT "It is a Palindrome"

STOP
```

**Reason:** Two Pointers compare characters from both ends and identify a palindrome efficiently in O(n) time.

---

## Complexity Table

| Problem | Technique | Time Complexity |
|---|---|---|
| BST insertion and searching | BST | Average O(log n), Worst O(n) |
| Tree height calculation | Recursion | O(n) |
| Parcel tracking lookup | HashMap | Average O(1) |
| Shortest route | BFS | O(V + E) |
| Reachable hubs | DFS | O(V + E) |
| Highest 4-hour average | Sliding Window | O(n) |
| Route palindrome check | Two Pointers | O(n) |

---

## Test Cases

| Test Case | Expected Output |
|---|---|
| Empty BST | Height = 0 |
| Search existing hub | Hub Found |
| Search missing hub | Hub Not Found |
| Sorted hub insertion | Skewed BST |
| Same parcel scanned at same hub | Duplicate Scan Detected |
| Same parcel scanned at different hub | Parcel Scanned at Different Hub |
| BFS from H1 to H7 | H1 → H2 → H4 → H7 |
| DFS from H1 | All reachable hubs displayed |
| Equal parcel counts | Highest average calculated |
| Route "H1-A-H1" | It is a Palindrome |
| Route "H1-H2-H3" | Not a Palindrome |

---

## Decision Table

| Problem | Data Structure / Technique | Reason |
|---|---|---|
| Hub storage and searching | BST | Organizes hub codes and supports insertion and searching. |
| Duplicate parcel scanning | HashMap | Provides quick tracking-number lookup. |
| Shortest hub route | Graph with BFS | Finds the route with the fewest hops. |
| Reachable hubs | Graph with DFS | Visits all reachable hubs from the depot. |
| Highest 4-hour parcel window | Sliding Window | Finds the maximum average efficiently. |
| Route palindrome check | Two Pointers | Compares route values from both ends. |

## Result

The logistics network problems are solved using suitable data structures and techniques. BST manages hub codes, HashMap tracks parcel scans, graphs find routes and reachable hubs, sliding window identifies the highest parcel average, and two pointers check route palindromes.
