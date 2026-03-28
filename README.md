# Simple x64 Assembly Password Gate (Windows)

A lightweight, beginner-friendly security prompt written in **x86-64 Assembly** for Windows. This project demonstrates how to interact with the Windows API, manage the stack, and perform basic string manipulation.

## 🚀 Key Features
* **Windows API Integration:** Uses `GetStdHandle`, `ReadFile`, and `WriteFile` instead of standard C libraries.
* **Stack Alignment:** Demonstrates the 32-byte "Shadow Space" requirement for Windows x64 calling conventions.
* **Input Sanitization:** Includes a logic loop to strip Carriage Return (`\r`) and Line Feed (`\n`) characters from user input.
* **Basic Obfuscation:** Uses a simple "plus one" character offset to verify the password.

## 🛠️ Prerequisites
To build and run this, you will need:
1.  **NASM** (The Netwide Assembler)
2.  **A Linker** (e.g., `GoLink` or the MSVC `link.exe`)
3.  **Neovim** (or any text editor)

## 🏗️ How to Build
Using NASM and GoLink:
```bash
# 1. Assemble the code into an object file
nasm -f win64 password_gate.asm -o password_gate.obj

# 2. Link the object file to create an executable
golink /entry main /console kernel32.dll password_gate.obj
