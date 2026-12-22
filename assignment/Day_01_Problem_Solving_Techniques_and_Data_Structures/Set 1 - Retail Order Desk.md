
                                                                                    ####Set 1 – Retail Order Desk
                                                                                    ###Linear Search and Binary Search
##A. Linear Search
## ** BEGIN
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
**
##B. Binary Search
## ** BEGIN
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
**
