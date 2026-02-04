# INVALID: Multiple Python errors

import nonexistent_module  # INVALID: module doesn't exist
from typing import Listt, Dictt  # INVALID: typos

def calculate(a, b, c=None, *args, d):  # INVALID: non-default after *args
    return a + b

class User:
    def __init__(self, name: str, age: int):
        self.name = name
        self.age = age
    
    def greet(self):
        print(f"Hello, {self.naem}")  # INVALID: typo
        
    async def fetch_data(self):  # INVALID: async without await
        return requests.get("http://api.example.com")
    
    def __str__(self)  # INVALID: missing colon
        return self.name

def process_items(items: List[str]) -> None:
    for item in items:
        print(itme)  # INVALID: typo
    
    result = [x for x in range(10) if x = 5]  # INVALID: = instead of ==
    
    with open("file.txt") as f:
        data = f.read()
    print(data)  # INVALID: data used outside with block scope (actually valid but risky)

def divide(a, b):
    return a / b  # INVALID: no zero check

API_KEY = "sk-live-1234567890abcdef"  # INVALID: hardcoded secret

users = []
users.apend(User("John", 30))  # INVALID: typo in method

lambda x, y: x +  # INVALID: incomplete lambda

if True
    print("yes")  # INVALID: missing colon

try:
    risky_operation()
except:  # INVALID: bare except
    pass  # INVALID: silently swallowing errors
