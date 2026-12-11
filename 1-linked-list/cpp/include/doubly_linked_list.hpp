#pragma once

#include <optional>
#include <stdexcept>
#include <utility>

template <typename T>
struct Node {
    T value;
    Node* next = nullptr;
    Node* prev = nullptr;

    explicit Node(T value) : value(std::move(value)) {}
};

template <typename T>
class DoublyLinkedList {
public:
    Node<T>* head = nullptr;
    Node<T>* tail = nullptr;

    DoublyLinkedList() = default;
    DoublyLinkedList(const DoublyLinkedList&) = delete;
    DoublyLinkedList& operator=(const DoublyLinkedList&) = delete;

    ~DoublyLinkedList() {
        while (head != nullptr) {
            Node<T>* next = head->next;
            delete head;
            head = next;
        }
        tail = nullptr;
    }

    // Adds a value to the front of the list.
    Node<T>* shift(T value) {
        auto* node = new Node<T>(std::move(value));
        node->next = head;
        if (head != nullptr) {
            head->prev = node;
        } else {
            tail = node;
        }
        head = node;
        return node;
    }

    // Adds a value to the back of the list.
    Node<T>* push(T value) {
        auto* node = new Node<T>(std::move(value));
        node->prev = tail;
        if (tail != nullptr) {
            tail->next = node;
        } else {
            head = node;
        }
        tail = node;
        return node;
    }

    // Removes and returns the value at the front of the list.
    std::optional<T> unshift() {
        if (head == nullptr) {
            return std::nullopt;
        }
        Node<T>* node = head;
        head = node->next;
        if (head != nullptr) {
            head->prev = nullptr;
        } else {
            tail = nullptr;
        }
        T value = std::move(node->value);
        delete node;
        return value;
    }

    // Removes and returns the value at the back of the list.
    std::optional<T> pop() {
        if (tail == nullptr) {
            return std::nullopt;
        }
        Node<T>* node = tail;
        tail = node->prev;
        if (tail != nullptr) {
            tail->next = nullptr;
        } else {
            head = nullptr;
        }
        T value = std::move(node->value);
        delete node;
        return value;
    }
};
