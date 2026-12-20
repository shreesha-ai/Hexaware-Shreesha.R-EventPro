
from collections import deque
import time

#Stack Implementation

class Stack:

    def __init__(self):
        self.items = []

    def push(self, item):
        self.items.append(item)

    def pop(self):
        if not self.is_empty():
            return self.items.pop()
        return None

    def is_empty(self):
        return len(self.items) == 0


#Queue Implementation

class Queue:

    def __init__(self):
        self.items = []

    def enqueue(self, item):
        self.items.append(item)

    def dequeue(self):
        if not self.is_empty():
            return self.items.pop(0)
        return None

    def is_empty(self):
        return len(self.items) == 0


#Stack

print("--- Stack ---")

stack = Stack()

stack.push("Order 101 edited")
stack.push("Order 102 edited")
stack.push("Order 103 edited")

print("Undo:", stack.pop())
print("Undo:", stack.pop())


#Queue

print("\n--- Queue ---")

queue = Queue()

queue.enqueue("Order 101")
queue.enqueue("Order 102")
queue.enqueue("Order 103")

print("Dispatch:", queue.dequeue())
print("Dispatch:", queue.dequeue())


#Built-in Stack using List

print("\n--- Built-in Stack ---")

builtin_stack = []

builtin_stack.append("Order 101 edited")
builtin_stack.append("Order 102 edited")
builtin_stack.append("Order 103 edited")

print("Undo:", builtin_stack.pop())
print("Undo:", builtin_stack.pop())


#Built-in Queue using Deque

print("\n--- Built-in Queue ---")

builtin_queue = deque()

builtin_queue.append("Order 101")
builtin_queue.append("Order 102")
builtin_queue.append("Order 103")

print("Dispatch:", builtin_queue.popleft())
print("Dispatch:", builtin_queue.popleft())


#Performance Comparison

print("\n--- Performance Comparison ---")

# Stack comparison
start = time.perf_counter()

for i in range(10000):
    stack.push(i)

for i in range(10000):
    stack.pop()

own_stack_time = time.perf_counter() - start


start = time.perf_counter()

for i in range(10000):
    builtin_stack.append(i)

for i in range(10000):
    builtin_stack.pop()

builtin_stack_time = time.perf_counter() - start


# Queue comparison
start = time.perf_counter()

for i in range(10000):
    queue.enqueue(i)

for i in range(10000):
    queue.dequeue()

own_queue_time = time.perf_counter() - start


start = time.perf_counter()

for i in range(10000):
    builtin_queue.append(i)

for i in range(10000):
    builtin_queue.popleft()

builtin_queue_time = time.perf_counter() - start


print("Own Stack:", own_stack_time, "seconds")
print("Built-in Stack:", builtin_stack_time, "seconds")

print("Own Queue:", own_queue_time, "seconds")
print("Built-in Queue:", builtin_queue_time, "seconds")


