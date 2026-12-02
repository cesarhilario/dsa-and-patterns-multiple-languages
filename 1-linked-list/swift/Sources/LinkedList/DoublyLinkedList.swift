final class Node<T> {
    var value: T
    var next: Node<T>?
    var prev: Node<T>?

    init(value: T) {
        self.value = value
    }
}

final class DoublyLinkedList<T> {
    var head: Node<T>?
    var tail: Node<T>?

    @discardableResult
    func shift(_ value: T) -> Node<T> {
        let newNode = Node(value: value)
        newNode.next = head

        if let currentHead = head {
            currentHead.prev = newNode
        } else {
            tail = newNode
        }

        head = newNode
        return newNode
    }

    @discardableResult
    func push(_ value: T) -> Node<T> {
        let newNode = Node(value: value)
        newNode.prev = tail

        if let currentTail = tail {
            currentTail.next = newNode
        } else {
            head = newNode
        }

        tail = newNode
        return newNode
    }

    func unshift() -> T? {
        guard let currentHead = head else {
            return nil
        }

        let removedValue = currentHead.value
        head = currentHead.next

        if let nextHead = head {
            nextHead.prev = nil
        } else {
            tail = nil
        }

        return removedValue
    }

    func pop() -> T? {
        guard let currentTail = tail else {
            return nil
        }

        let removedValue = currentTail.value
        tail = currentTail.prev

        if let previousTail = tail {
            previousTail.next = nil
        } else {
            head = nil
        }

        return removedValue
    }
}
