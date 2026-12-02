import Testing
@testable import LinkedList

@Suite struct DoublyLinkedListTests {
    @Test func addToFront() {
        let dll = DoublyLinkedList<Int>()
        dll.shift(3)
        dll.shift(2)
        dll.shift(1)

        #expect(dll.head?.value == 1)
        #expect(dll.head?.next?.value == 2)
        #expect(dll.head?.next?.next?.value == 3)
        #expect(dll.tail?.value == 3)
        #expect(dll.tail?.prev?.value == 2)
        #expect(dll.tail?.prev?.prev?.value == 1)
    }

    @Test func addToBack() {
        let dll = DoublyLinkedList<Int>()
        dll.push(4)
        dll.push(5)

        #expect(dll.head?.value == 4)
        #expect(dll.head?.next?.value == 5)
        #expect(dll.tail?.value == 5)
        #expect(dll.tail?.prev?.value == 4)
        #expect(dll.head?.prev == nil)
    }

    @Test func removeFromFront() {
        let dll = DoublyLinkedList<Int>()
        dll.shift(3)
        dll.shift(2)
        dll.shift(1)

        #expect(dll.unshift() == 1)
        #expect(dll.head?.value == 2)
        #expect(dll.head?.next?.value == 3)
        #expect(dll.head?.next?.next == nil)
        #expect(dll.tail?.value == 3)
        #expect(dll.tail?.prev?.value == 2)
        #expect(dll.tail?.prev?.prev == nil)
        #expect(dll.head?.prev == nil)
    }

    @Test func removeFromBack() {
        let dll = DoublyLinkedList<Int>()
        dll.push(1)
        dll.push(2)
        dll.push(3)

        #expect(dll.pop() == 3)
        #expect(dll.tail?.value == 2)
        #expect(dll.tail?.prev?.value == 1)
        #expect(dll.tail?.prev?.prev == nil)
        #expect(dll.head?.value == 1)
        #expect(dll.head?.next?.value == 2)
        #expect(dll.head?.next?.next == nil)
        #expect(dll.tail?.next == nil)
    }
}
