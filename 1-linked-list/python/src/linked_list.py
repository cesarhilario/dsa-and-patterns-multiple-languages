class Node:
    def __init__(self, value):
        self.value = value
        self.next = None
        self.prev = None

class DoublyLinkedList:
    def __init__(self):
        self.head = None
        self.tail = None

    def shift(self, value):
        new_node = Node(value)
        new_node.next = self.head

        if self.head:
            self.head.prev = new_node
        else:
            self.tail = new_node
        self.head = new_node

        return new_node

    def push(self, value):
        new_node = Node(value)
        new_node.prev = self.tail

        if self.tail:
            self.tail.next = new_node
        else:
            self.head = new_node
        
        self.tail = new_node
        
        return new_node

    def unshift(self):
        if not self.head:
            return None

        removed_node = self.head.value
        self.head = self.head.next
        
        if self.head:
            self.head.prev = None
        else:
            self.tail = None
        
        return removed_node
    
    def pop(self):
        if not self.tail:
            return None

        removed_node = self.tail.value
        self.tail = self.tail.prev
        
        if self.tail:
            self.tail.next = None
        else:
            self.head = None
            
        return removed_node