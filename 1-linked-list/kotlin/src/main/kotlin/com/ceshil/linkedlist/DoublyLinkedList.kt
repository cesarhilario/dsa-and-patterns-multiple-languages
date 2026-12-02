package com.ceshil.linkedlist

class Node<T> {
    var value: T
    var next: Node<T>? = null
    var prev: Node<T>? = null

    constructor(value: T) {
        this.value = value
    }
}

class DoublyLinkedList<T> { 
    var head: Node<T>? = null
    var tail: Node<T>? = null

    fun shift(value: T): Node<T> {
        val newNode = Node(value)
        newNode.next = this.head

        val currentHead = this.head
        if (currentHead !== null) {
            currentHead.prev = newNode
        } else {
            tail = newNode
        }

        this.head = newNode
        
        return newNode
    }
    
    fun push(value: T): Node<T> {
        val newNode = Node(value)
        newNode.prev = this.tail
        
        val currentTail = this.tail
        
        if(currentTail !== null) {
            currentTail.next = newNode
        } else {
            head = newNode
        }
    
        this.tail = newNode
        
        return newNode
        
    }
    
    fun unshift(): T? {
        if(this.head == null) {
            return null
        }
        
        val currentHead = this.head
        val removedValue = currentHead?.value
        this.head = currentHead?.next

        val nextHead = this.head
        if (nextHead !== null) {
            nextHead.prev = null
        } else {
            this.tail = null
            
        }
        
        return removedValue
    }
    
    fun pop(): T? {
        if (this.tail == null) {
            return null
        }
        
        val currentTail = this.tail
        val removedValue = currentTail?.value
        this.tail = currentTail?.prev
        
        val prevTail = this.tail
        
        if(prevTail !== null) {
            prevTail.next = null
        } else {
            this.head = null
        }        
        
        return removedValue
    }
}
