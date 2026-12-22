
# Set 2 – Insurance Claims Processing

## 1. Binary Search Tree for Claim IDs

A Binary Search Tree (BST) stores claim IDs in an organized way. It supports insertion, searching, and three types of traversal.

### Insertion and Search Pseudocode

```text
START

FUNCTION INSERT(root, claimID)

    IF root is NULL THEN
        CREATE new node with claimID
        RETURN new node
    END IF

    IF claimID < root.data THEN
        root.left = INSERT(root.left, claimID)
    ELSE IF claimID > root.data THEN
        root.right = INSERT(root.right, claimID)
    END IF

    RETURN root

END FUNCTION

FUNCTION SEARCH(root, claimID)

    IF root is NULL THEN
        PRINT "Claim Not Found"
        RETURN
    END IF

    IF root.data == claimID THEN
        PRINT "Claim Found"
    ELSE IF claimID < root.data THEN
        SEARCH(root.left, claimID)
    ELSE
        SEARCH(root.right, claimID)
    END IF

END FUNCTION

STOP
```

### Tree Traversals

```text
INORDER(root)
    IF root is not NULL THEN
        INORDER(root.left)
        PRINT root.data
        INORDER(root.right)
    END IF

PREORDER(root)
    IF root is not NULL THEN
        PRINT root.data
        PREORDER(root.left)
        PREORDER(root.right)
    END IF

POSTORDER(root)
    IF root is not NULL THEN
        POSTORDER(root.left)
        POSTORDER(root.right)
        PRINT root.data
    END IF
```

**Explanation:**

- Inorder: Left → Root → Right. Displays claim IDs in ascending order.
- Preorder: Root → Left → Right.
- Postorder: Left → Right → Root.

Inorder traversal is used when claim IDs need to be displayed in sorted order.

---

## 2. Duplicate Claim Detection Using Hashing

Hashing helps identify duplicate claims using policy numbers and incident dates. Letter case and extra spaces are removed before comparison.

### Pseudocode

```text
START

CREATE an empty HashMap

FUNCTION CHECK_DUPLICATE(policyNumber, incidentDate)

    policyNumber = LOWERCASE(TRIM(policyNumber))
    incidentDate = TRIM(incidentDate)

    key = policyNumber + "_" + incidentDate

    IF HashMap contains key THEN
        PRINT "Duplicate Claim"
    ELSE
        INSERT key into HashMap
        PRINT "New Claim"
    END IF

END FUNCTION

STOP
```

**Example:**

```text
POL123, 2026-12-10
pol123, 2026-12-10

Output: Duplicate Claim
```

**Collision Handling:** A collision occurs when different keys generate the same hash index. HashMap handles collisions internally using buckets and checks the actual keys to distinguish them.

**Reason:** Hashing provides average O(1) lookup and helps detect duplicate claims quickly.

---

## 3. Claim Approval Stages Using Graphs

A directed graph represents the claim approval process. Each stage is a vertex, and each connection represents a transition.

**Graph:**

```text
Registration → Assessment → Surveyor → Settlement
```

### BFS – Shortest Path Pseudocode

```text
START

CREATE a directed graph
READ source and destination

CREATE an empty queue
CREATE a visited set
CREATE a parent map

ADD source to queue
MARK source as visited

WHILE queue is not empty

    current = REMOVE from queue

    IF current == destination THEN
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

IF destination is visited THEN
    PRINT shortest path using parent map
ELSE
    PRINT "Path Not Found"
END IF

STOP
```

### DFS – Cycle Detection Pseudocode

```text
START

CREATE visited set
CREATE recursionStack set

FUNCTION DFS(vertex)

    ADD vertex to visited
    ADD vertex to recursionStack

    FOR each neighbour of vertex

        IF neighbour is not visited THEN
            IF DFS(neighbour) == TRUE THEN
                RETURN TRUE
            END IF

        ELSE IF neighbour is in recursionStack THEN
            RETURN TRUE
        END IF

    END FOR

    REMOVE vertex from recursionStack
    RETURN FALSE

END FUNCTION

CHECK all unvisited vertices using DFS

IF cycle is found THEN
    PRINT "Loop Detected"
ELSE
    PRINT "No Loop Found"
END IF

STOP
```

**Reason:** BFS finds the shortest path between approval stages, while DFS detects loops in the directed graph.

---

## 4. Longest Consecutive Days with More Than 100 Claims Using Sliding Window

Sliding Window helps find the longest continuous period during which daily claims are greater than 100.

### Pseudocode

```text
START

READ dailyClaims[ ]

SET currentCount = 0
SET maxCount = 0
SET startIndex = -1

FOR i = 0 TO n - 1

    IF dailyClaims[i] > 100 THEN

        currentCount = currentCount + 1

        IF currentCount > maxCount THEN
            maxCount = currentCount
            startIndex = i - currentCount + 1
        END IF

    ELSE
        currentCount = 0
    END IF

END FOR

PRINT "Longest Consecutive Days:", maxCount

IF maxCount > 0 THEN
    PRINT "Starting Index:", startIndex
    PRINT "Ending Index:", startIndex + maxCount - 1
END IF

STOP
```

**Reason:** It tracks consecutive days in a single pass without repeatedly checking the entire list. Time complexity is O(n).

---

## 5. Merging Two Sorted Claim Lists Using Two Pointers

Two regional offices maintain their claim IDs in sorted order. Two pointers combine both lists into one sorted list without additional sorting.

### Pseudocode

```text
START

READ list1[ ]
READ list2[ ]

SET i = 0
SET j = 0

CREATE mergedList

WHILE i < length(list1) AND j < length(list2)

    IF list1[i] <= list2[j] THEN
        ADD list1[i] to mergedList
        i = i + 1
    ELSE
        ADD list2[j] to mergedList
        j = j + 1
    END IF

END WHILE

WHILE i < length(list1)
    ADD list1[i] to mergedList
    i = i + 1
END WHILE

WHILE j < length(list2)
    ADD list2[j] to mergedList
    j = j + 1
END WHILE

PRINT mergedList

STOP
```

**Reason:** Two pointers compare elements from both sorted lists and merge them in O(n + m) time without performing another sort.

---

## Complexity Table

| Problem | Technique | Time Complexity |
|---|---|---|
| BST insertion and search | BST | Average O(log n), Worst O(n) |
| Tree traversals | DFS | O(n) |
| Duplicate claim detection | Hashing | Average O(1) |
| Shortest path | BFS | O(V + E) |
| Loop detection | DFS | O(V + E) |
| Consecutive claim days | Sliding Window | O(n) |
| Merging claim lists | Two Pointers | O(n + m) |

---

## Test Cases

| Test Case | Expected Output |
|---|---|
| Empty BST | Empty tree |
| Existing claim ID search | Claim Found |
| Missing claim ID search | Claim Not Found |
| Same policy and date with different letter case | Duplicate Claim |
| Different policy number | New Claim |
| Valid approval stages | Shortest path displayed |
| Circular graph | Loop Detected |
| All claims are 100 or below | Longest Consecutive Days: 0 |
| Merge [101, 103] and [102, 104] | [101, 102, 103, 104] |
| Both input lists are empty | Empty merged list |

---

## Decision Table

| Problem | Technique | Reason |
|---|---|---|
| Claim ID management | BST | Supports insertion, searching, and sorted traversal. |
| Duplicate claim detection | Hashing | Identifies repeated claims efficiently. |
| Approval stages | Graph (BFS and DFS) | Finds shortest paths and detects loops. |
| Claim spike monitoring | Sliding Window | Finds the longest consecutive period above 100 claims. |
| Regional claim merging | Two Pointers | Merges sorted lists without extra sorting. |

## Result

The insurance claims processing system uses BST for claim management, hashing for duplicate detection, graphs for approval routing, sliding window for claim monitoring, and two pointers for merging regional claim lists.
