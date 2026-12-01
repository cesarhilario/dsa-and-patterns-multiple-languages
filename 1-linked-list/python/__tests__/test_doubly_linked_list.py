import unittest
from src.linked_list import DoublyLinkedList

class TestDoublyLinkedList(unittest.TestCase):
    def setUp(self) -> None:
        self.dll = DoublyLinkedList()

    def test_add_to_front(self):
        dll = self.dll
        dll.shift(3)
        dll.shift(2)
        dll.shift(1)

        self.assertIsNotNone(dll.head)
        self.assertIsNotNone(dll.tail)
        self.assertEqual(dll.head.value, 1)
        self.assertEqual(dll.head.next.value, 2)
        self.assertEqual(dll.head.next.next.value, 3)
        self.assertEqual(dll.tail.value, 3)
        self.assertEqual(dll.tail.prev.value, 2)
        self.assertEqual(dll.tail.prev.prev.value, 1)
        
    def test_add_to_back(self):
        dll = self.dll
        dll.push(4)
        dll.push(5)

        self.assertIsNotNone(dll.head)
        self.assertIsNotNone(dll.tail)
        self.assertEqual(dll.head.value, 4)
        self.assertEqual(dll.head.next.value, 5)
        self.assertEqual(dll.tail.value, 5)
        self.assertEqual(dll.tail.prev.value, 4)

    def test_remove_from_front(self):
        dll = self.dll

        dll.shift(3)
        dll.shift(2)
        dll.shift(1)

        self.assertEqual(dll.unshift(), 1)

        self.assertEqual(dll.head.value, 2)
        self.assertEqual(dll.head.next.value, 3)
        self.assertEqual(dll.tail.value, 3)
        self.assertEqual(dll.tail.prev.value, 2)
        self.assertIsNone(dll.head.prev)
        self.assertIsNone(dll.tail.next)

    def test_remove_from_back(self):
        dll = self.dll

        dll.push(3)
        dll.push(4)
        dll.push(5)

        self.assertEqual(dll.pop(), 5)

        self.assertEqual(dll.head.value, 3)
        self.assertEqual(dll.head.next.value, 4)
        self.assertEqual(dll.tail.value, 4)
        self.assertEqual(dll.tail.prev.value, 3)
        self.assertIsNone(dll.tail.next)