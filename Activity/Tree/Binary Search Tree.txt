//Write a Node class and a recursive insert, then insert the seven course categories.
Class Node

    Function Node(name)
        this.name ← name
        this.left ← NULL
        this.right ← NULL


Function insert(node, name)

    IF node = NULL THEN
        RETURN NEW Node(name)

    IF name < node.name THEN
        node.left ← insert(node.left, name)

    ELSE IF name > node.name THEN
        node.right ← insert(node.right, name)

    RETURN node


Function count_nodes(node)

    IF node = NULL THEN
        RETURN 0

    RETURN 1 + count_nodes(node.left) + count_nodes(node.right)


Function height(node)

    IF node = NULL THEN
        RETURN -1

    RETURN 1 + MAX(height(node.left), height(node.right))

root ← NULL

categories ← ["Java", "Cloud", "Mobile", "Python", "AI", "Data Science", "Web"]

FOR EACH name IN categories
    root ← insert(root, name)



Dry run

