import { describe, it, expect } from "vitest";
import { DoublyLinkedList } from "../src/linked-list";

describe("DoublyLinkedList", () => {
    it("should create a new doubly linked list", () => {
        const dll = new DoublyLinkedList<number>();

        expect(dll).toBeDefined();
    });

    it("should add a new node to the front of the list", () => {
        const dll = new DoublyLinkedList<number>();
        dll.shift(3);
        dll.shift(2);
        dll.shift(1);

        expect(dll.head?.value).toBe(1);
        expect(dll.head?.next?.value).toBe(2);
        expect(dll.head?.next?.next?.value).toBe(3);
        expect(dll.tail?.value).toBe(3);
        expect(dll.tail?.prev?.value).toBe(2);
        expect(dll.tail?.prev?.prev?.value).toBe(1);
    });

    it("should add a new node to the back of the list", () => {
        const dll = new DoublyLinkedList<number>();
        dll.push(4)
        dll.push(5)

        expect(dll.head).toBeDefined();
        expect(dll.tail).toBeDefined();
        expect(dll.head?.value).toBe(4);
        expect(dll.head?.next?.value).toBe(5);
        expect(dll.tail?.value).toBe(5);
        expect(dll.tail?.prev?.value).toBe(4);   
        expect(dll.head?.prev?.value).toBe(undefined);
    });

    it("should remove a node to the front of the list", () => {
        const dll = new DoublyLinkedList<number>()
        dll.shift(3)
        dll.shift(2)
        dll.shift(1)

        expect(dll.unshift()).toBe(1);

        expect(dll.head?.value).toBe(2)
        expect(dll.head?.next?.value).toBe(3)
        expect(dll.head?.next?.next?.value).toBeUndefined()
        expect(dll.tail?.value).toBe(3)
        expect(dll.tail?.prev?.value).toBe(2)
        expect(dll.tail?.prev?.prev?.value).toBeUndefined()
    })

    it ("should remove a node to the back of the list", () => {
        const dll = new DoublyLinkedList<number>()
        dll.push(1)
        dll.push(2)
        dll.push(3)

        expect(dll.pop()).toBe(3)
        expect(dll.tail?.value).toBe(2)
        expect(dll.tail?.prev?.value).toBe(1)
        expect(dll.tail?.prev?.prev?.value).toBeUndefined()
        expect(dll.head?.value).toBe(1)
        expect(dll.head?.next?.value).toBe(2)
        expect(dll.head?.next?.next?.value).toBeUndefined()
    })

});