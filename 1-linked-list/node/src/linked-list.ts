class Node<T> {
    constructor(
        public value: T, 
        public next: Node<T> | null = null, 
        public prev: Node<T> | null = null) {}
}

class DoublyLinkedList<T> {
    constructor(public head: Node<T> | null = null, public tail: Node<T> | null = null) {}

    shift(value: T): Node<T> {
        const newNode = new Node(value);
        newNode.next = this.head;

        if (this.head) {
            this.head.prev = newNode;
        } else {
            this.tail = newNode;
        }
        
        this.head = newNode;

        return newNode;
    }

    push(value: T): Node<T> {
        const newNode = new Node(value);
        newNode.prev = this.tail;
        
        if(this.tail) {
            this.tail.next = newNode;
        } else {
            this.head = newNode;
        }

        this.tail = newNode;
        return newNode;
    }

    unshift(): T | void {
        if(!this.head) {
            return
        }

        const removed_node = this.head.value;
        this.head = this.head.next;
        
        if (this.head) {
            this.head.prev = null;
        } else {
            this.tail = null;
        }


        return removed_node;
    }

    pop(): T | void {
        if(!this.head) {
            return
        }

        const removed_value = this.tail?.value;
        this.tail = this.head.next;

        if(this.tail) {
            this.tail.next = null
        } else {
            this.head = null
        }

        return removed_value;
    }
}

export { DoublyLinkedList };