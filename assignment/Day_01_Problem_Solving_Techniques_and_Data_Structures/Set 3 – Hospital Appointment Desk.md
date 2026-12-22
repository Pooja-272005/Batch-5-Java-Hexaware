# **Set 3 – Hospital Appointment Desk**

## **1. Linear Search and Binary Search on 20,000 Patient Records**

### **A. Linear Search – Pseudocode**

```plaintext
BEGIN
    READ patientRecords
    READ targetPatientID

    SET found = FALSE

    FOR i = 0 TO n - 1
        IF patientRecords[i].patientID = targetPatientID THEN
            PRINT "Patient Found"
            PRINT patientRecords[i]
            SET found = TRUE
            BREAK
        END IF
    END FOR

    IF found = FALSE THEN
        PRINT "Patient Not Found"
    END IF
END
```

### **B. Binary Search – Pseudocode**

```plaintext
BEGIN
    READ patientRecords sorted by patientID
    READ targetPatientID

    SET low = 0
    SET high = n - 1
    SET found = FALSE

    WHILE low <= high
        SET mid = low + (high - low) / 2

        IF patientRecords[mid].patientID = targetPatientID THEN
            PRINT "Patient Found"
            PRINT patientRecords[mid]
            SET found = TRUE
            BREAK

        ELSE IF patientRecords[mid].patientID < targetPatientID THEN
            low = mid + 1

        ELSE
            high = mid - 1
        END IF
    END WHILE

    IF found = FALSE THEN
        PRINT "Patient Not Found"
    END IF
END
```

### **C. Performance Comparison**

```plaintext
BEGIN
    SET lookupCount = 1000

    RECORD startTime
    PERFORM 1000 linear searches
    RECORD endTime

    SET linearTime = endTime - startTime

    RECORD startTime
    PERFORM 1000 binary searches
    RECORD endTime

    SET binaryTime = endTime - startTime

    PRINT linearTime
    PRINT binaryTime
END
```

### **Patient Records**

| Patient ID | Patient Name |
|---|---|
| 1001 | Arun |
| 1002 | Priya |
| 1003 | Rahul |
| 1004 | Sneha |
| 1005 | Karthik |

**Search Patient ID:** 1003

**Output**

```plaintext
Linear Search:
Patient Found
Patient ID: 1003

Binary Search:
Patient Found
Patient ID: 1003
```

### **Complexity Comparison**

| Feature | Linear Search | Binary Search |
|---|---|---|
| Best Case | O(1) | O(1) |
| Average Case | O(n) | O(log n) |
| Worst Case | O(n) | O(log n) |
| Requirement | No sorting required | Records must be sorted |
| Space | O(1) | O(1) |

**Explanation:** Linear search checks patient records one by one. Binary search divides the sorted records into two halves after each comparison. For 20,000 patient records, binary search generally requires fewer comparisons.

**Result:** Binary search is more suitable for repeated patient ID look-ups when records are sorted.

---

## **2. Sorting Appointments by Urgency and Arrival Time**

**Purpose:** Arrange appointments based on urgency level first and arrival time second.

**Assumption:** Urgency level 1 is the highest priority. If two appointments have the same urgency, the earlier arrival time comes first.

### **A. Selection Sort – Pseudocode**

```plaintext
BEGIN
    READ appointments

    FOR i = 0 TO n - 2
        SET minIndex = i

        FOR j = i + 1 TO n - 1

            IF appointments[j].urgency < appointments[minIndex].urgency THEN
                SET minIndex = j

            ELSE IF appointments[j].urgency = appointments[minIndex].urgency
                AND appointments[j].arrivalTime < appointments[minIndex].arrivalTime THEN

                SET minIndex = j
            END IF

        END FOR

        IF minIndex != i THEN
            SWAP appointments[i] AND appointments[minIndex]
        END IF
    END FOR

    PRINT sorted appointments
END
```

### **B. Quick Sort – Pseudocode**

```plaintext
ALGORITHM QUICK_SORT(appointments, low, high)

BEGIN
    IF low < high THEN

        SET pivotIndex = PARTITION(appointments, low, high)

        CALL QUICK_SORT(appointments, low, pivotIndex - 1)

        CALL QUICK_SORT(appointments, pivotIndex + 1, high)

    END IF
END
```

### **Partition Procedure**

```plaintext
BEGIN
    SELECT last appointment as pivot

    SET i = low - 1

    FOR j = low TO high - 1

        IF appointments[j] has higher priority than pivot THEN
            i = i + 1
            SWAP appointments[i] AND appointments[j]
        END IF

    END FOR

    SWAP appointments[i + 1] AND appointments[high]

    RETURN i + 1
END
```

**Here, higher priority means:**

- Lower urgency number.
- If urgency is equal, earlier arrival time.

### **Initial Appointments**

| Patient | Urgency | Arrival Time |
|---|---:|---|
| P1 | 2 | 10:15 |
| P2 | 1 | 10:30 |
| P3 | 2 | 09:45 |
| P4 | 1 | 09:15 |

### **Sorted Appointments**

| Patient | Urgency | Arrival Time |
|---|---:|---|
| P4 | 1 | 09:15 |
| P2 | 1 | 10:30 |
| P3 | 2 | 09:45 |
| P1 | 2 | 10:15 |

### **Selection Sort – First Three Passes**

| Pass | Operation | Result |
|---|---|---|
| Initial | Original list | P1, P2, P3, P4 |
| 1 | Swap P1 and P4 | P4, P2, P3, P1 |
| 2 | No swap | P4, P2, P3, P1 |
| 3 | No swap | P4, P2, P3, P1 |

**Total swaps: 1**

### **Complexity Comparison**

| Feature | Selection Sort | Quick Sort |
|---|---|---|
| Best Case | O(n²) | O(n log n) |
| Average Case | O(n²) | O(n log n) |
| Worst Case | O(n²) | O(n²) |
| Space | O(1) | O(log n) average recursion space |
| Swaps | At most O(n) | Depends on partitioning |

**Explanation:** Selection sort repeatedly selects the highest-priority appointment and places it in the correct position. Quick sort divides the appointments using a pivot and sorts the smaller parts.

The actual swap count and running time depend on the input data and pivot selection. They should be measured using the same test data.

**Result:** Quick sort is generally more suitable for sorting a large number of daily appointments.

---

## **3. Duplicate Appointment Detection Using HashSet**

**Purpose:** Identify whether the same patient has already booked an appointment in the same time slot.

### **Algorithm – Pseudocode**

```plaintext
BEGIN
    CREATE empty HashSet called bookedSlots

    READ appointmentRecords

    FOR EACH appointment IN appointmentRecords

        EXTRACT patientID
        EXTRACT appointmentSlot

        CREATE key = (patientID, appointmentSlot)

        IF key EXISTS in bookedSlots THEN
            PRINT "Double Booking Detected"
            PRINT appointment.patientID
            PRINT appointment.appointmentSlot

        ELSE
            ADD key TO bookedSlots
        END IF

    END FOR
END
```

### **Example**

| Appointment ID | Patient ID | Slot |
|---|---|---|
| 101 | 1001 | 09:00 AM |
| 102 | 1002 | 09:30 AM |
| 103 | 1001 | 09:00 AM |
| 104 | 1003 | 10:00 AM |

**Output**

```plaintext
Double Booking Detected
Patient ID: 1001
Appointment Slot: 09:00 AM
```

### **Advantages of HashSet**

- HashSet stores unique booking keys.
- It helps identify an already-booked slot quickly.
- It avoids repeated comparisons between all appointment records.

A list scan checks existing records one by one for every new booking. This takes O(n) time per booking and can take O(n²) time when checking a large batch.

### **Complexity Analysis**

| Operation | Complexity |
|---|---|
| Insert into HashSet | O(1) average |
| Search in HashSet | O(1) average |
| Process n appointments | O(n) average |
| Space | O(n) |

**Explanation:** Each patient ID and appointment slot combination is stored as a unique key. If the same key appears again, the system identifies a double booking.

**Result:** HashSet is suitable for detecting duplicate patient bookings efficiently.

---

## **4. Custom Queue and Stack**

### **A. Queue – Walk-in Patient Management (FIFO)**

Queue follows First In, First Out. The patient who receives a token first will be attended first.

**Enqueue – Pseudocode**

```plaintext
BEGIN
    READ patientToken

    IF size = capacity THEN
        PRINT "Queue Full"

    ELSE
        IF size = 0 THEN
            FRONT = 0
        END IF

        REAR = (REAR + 1) MOD capacity

        queue[REAR] = patientToken

        size = size + 1
    END IF
END
```

**Dequeue – Pseudocode**

```plaintext
BEGIN
    IF size = 0 THEN
        PRINT "Queue Empty"

    ELSE
        SET patient = queue[FRONT]

        IF size = 1 THEN
            FRONT = -1
            REAR = -1

        ELSE
            FRONT = (FRONT + 1) MOD capacity
        END IF

        size = size - 1

        PRINT "Next Patient:", patient
    END IF
END
```

### **B. Stack – Recently Viewed Patient History (LIFO)**

Stack follows Last In, First Out. The most recently viewed patient will appear first when viewing history.

**Push – Pseudocode**

```plaintext
BEGIN
    READ patientID

    IF TOP = capacity - 1 THEN
        PRINT "Stack Full"

    ELSE
        TOP = TOP + 1

        stack[TOP] = patientID
    END IF
END
```

**Pop – Pseudocode**

```plaintext
BEGIN
    IF TOP = -1 THEN
        PRINT "Stack Empty"

    ELSE
        SET recentPatient = stack[TOP]

        TOP = TOP - 1

        PRINT "Recently Viewed Patient:", recentPatient
    END IF
END
```

### **C. Initialisation**

```plaintext
SET FRONT = -1
SET REAR = -1
SET TOP = -1
SET size = 0
```

### **Example Output**

**Queue**

```plaintext
Enqueue: P101
Enqueue: P102
Enqueue: P103

Dequeue: P101
Next Patient: P101
```

**Stack**

```plaintext
Push: P101
Push: P102
Push: P103

Pop: P103
Recently Viewed Patient: P103
```

### **Complexity Comparison**

| Operation | Queue | Stack |
|---|---|---|
| Insert | Enqueue – O(1) | Push – O(1) |
| Delete | Dequeue – O(1) | Pop – O(1) |
| Storage | Array | Array |
| Working Principle | FIFO | LIFO |

**Explanation:** Queue manages the walk-in patient token order. Stack stores recently viewed patient history, so the latest viewed patient can be accessed first.

**Result:** Queue is suitable for managing walk-in patients, while Stack is suitable for recent patient history.

---

## **5. Maximum Non-Overlapping Appointments – Greedy and Dynamic Programming**

**Purpose:** Find the maximum number of appointments a doctor can attend during a shift without overlapping appointment times.

Since appointments have different durations, we must check their start and finish times before selecting them.

### **A. Dynamic Programming – Pseudocode**

```plaintext
BEGIN
    READ appointments with startTime and endTime

    SORT appointments by endTime in ascending order

    FOR i = 1 TO n
        FIND the latest appointment before i
        that does not overlap with appointment i

        STORE its index as previous[i]
    END FOR

    SET dp[0] = 0

    FOR i = 1 TO n

        SET include = 1 + dp[previous[i]]

        SET exclude = dp[i - 1]

        dp[i] = MAX(include, exclude)

    END FOR

    PRINT "Maximum Appointments:", dp[n]
END
```

Here, `previous[i]` represents the latest appointment that finishes before appointment i starts. If no compatible appointment exists, its value is 0.

### **B. Greedy Algorithm – Pseudocode**

```plaintext
BEGIN
    READ appointments

    SORT appointments by endTime in ascending order

    SET count = 0
    SET lastEndTime = beginning of shift

    FOR EACH appointment IN appointments

        IF appointment.startTime >= lastEndTime THEN

            SELECT appointment

            count = count + 1

            lastEndTime = appointment.endTime

        END IF

    END FOR

    PRINT "Maximum Appointments:", count
END
```

### **Available Appointments**

| Appointment | Start Time | End Time | Duration |
|---|---|---|---|
| A1 | 09:00 | 10:00 | 1 hour |
| A2 | 09:30 | 10:30 | 1 hour |
| A3 | 10:00 | 11:00 | 1 hour |
| A4 | 11:00 | 12:30 | 1.5 hours |
| A5 | 12:00 | 13:00 | 1 hour |

### **Selected Appointments**

- A1: 09:00 – 10:00
- A3: 10:00 – 11:00
- A4: 11:00 – 12:30

**Maximum Appointments = 3**

### **Complexity Comparison**

| Feature | Dynamic Programming | Greedy |
|---|---|---|
| Approach | Uses previous compatible appointments | Selects earliest finishing appointment |
| Working | Compares include and exclude choices | Selects the next suitable appointment |
| Time Complexity | O(n log n) with sorting and binary search | O(n log n) with sorting |
| Space Complexity | O(n) | O(1) extra space, excluding sorting |
| Result | Maximum appointment count | Maximum appointment count for this problem |

**Explanation:** Dynamic programming checks whether including or excluding an appointment gives a better result. Greedy selects the appointment that finishes earliest and then looks for the next compatible appointment.

For this particular problem, the objective is to maximise the number of appointments, and each appointment has equal value. Therefore, the earliest-finish-time greedy method is also optimal. Dynamic programming provides another way to solve it.

If appointments had different priorities or rewards and the goal was to maximise total priority or reward, weighted interval scheduling with dynamic programming would be needed.

**Result:** Both approaches can find the maximum number of non-overlapping appointments when the objective is appointment count.

---


## **7. Conclusion**

The Hospital Appointment Desk can use searching algorithms to find patient records quickly and sorting algorithms to arrange appointments by urgency and arrival time. HashSet helps prevent double bookings. Queue manages walk-in patients, while Stack stores recently viewed patients. Dynamic programming and greedy methods help find the maximum number of appointments a doctor can attend without overlapping.
