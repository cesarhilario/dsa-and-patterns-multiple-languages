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

    Node<T>* shift([[maybe_unused]] T value) {
        throw std::logic_error("not implemented");
    }

    Node<T>* push([[maybe_unused]] T value) {
        throw std::logic_error("not implemented");
    }

    std::optional<T> unshift() {
        throw std::logic_error("not implemented");
    }

    std::optional<T> pop() {
        throw std::logic_error("not implemented");
    }
};
