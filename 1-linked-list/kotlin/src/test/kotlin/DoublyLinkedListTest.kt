import kotlin.test.Test
import kotlin.test.assertEquals
import com.ceshil.linkedlist.DoublyLinkedList

class DoublyLinkedListTest {
    @Test
    fun test_add_to_front() {
        val dll = DoublyLinkedList<Int>()
        
        dll.shift(3)
        dll.shift(2)
        dll.shift(1)
        
        assertEquals(1, dll.head?.value)
        assertEquals(2, dll.head?.next?.value)
        assertEquals(3, dll.head?.next?.next?.value)
        assertEquals(3, dll.tail?.value)
        assertEquals(2, dll.tail?.prev?.value)
        assertEquals(1, dll.tail?.prev?.prev?.value)
    }
    
    @Test
    fun test_add_to_back() {
        val dll = DoublyLinkedList<Int>()
        
        dll.push(1)
        dll.push(2)
        dll.push(3)
        
        assertEquals(1, dll.head?.value)
        assertEquals(2, dll.head?.next?.value)
        assertEquals(3, dll.head?.next?.next?.value)
        assertEquals(3, dll.tail?.value)
        assertEquals(2, dll.tail?.prev?.value)
        assertEquals(1, dll.tail?.prev?.prev?.value)
    }
    
    @Test
    fun remove_from_front() {
        val dll = DoublyLinkedList<Int>()
        
        dll.shift(3)
        dll.shift(2)
        dll.shift(1)
        
        assertEquals(1, dll.unshift())
        assertEquals(2, dll.head?.value)
        assertEquals(3, dll.head?.next?.value)
        assertEquals(3, dll.tail?.value)
        assertEquals(2, dll.tail?.prev?.value)
        assertEquals(2, dll.tail?.prev?.value)
    }
    
    @Test
    fun remove_from_back() {
        val dll = DoublyLinkedList<Int>()
        
        dll.push(1)
        dll.push(2)
        dll.push(3)
        
        assertEquals(3, dll.pop())
        assertEquals(1, dll.head?.value)
        assertEquals(2, dll.head?.next?.value)
        assertEquals(2, dll.tail?.value)
        assertEquals(1, dll.tail?.prev?.value)   
    }
}