
```
//Implement preorder, inorder and postorder  recursively on the category BST.
    IF node = NULL THEN RETURN
    PRINT node.name
    preorder(node.left)
    preorder(node.right)
FUNCTION inorder(node)
    IF node = NULL THEN RETURN
    inorder(node.left)
    PRINT node.name
    inorder(node.right)
FUNCTION postorder(node)
    IF node = NULL THEN RETURN
    postorder(node.left)
    postorder(node.right)
    PRINT node.name
preorder(root)
inorder(root)
postorder(root)
```
