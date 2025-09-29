
# Applications of ICT
# Lab 03: Programming Concepts (Assembly and Python, Git/GitHub)

This is a repository involving small projects written in Assembly and in Python.

## ⚙️ Assembly Reflection 

Registers, the small sized yet fast memory slots in the CPU that are very essential to assembly was quite new for us, used to handling variables instead. Here are some of the things we noticed, as well as the differences we felt:
1.  We have to manually handle the data we want to store, and decide exactly where to locate it (in which register), very unlike python. We don't get unlimited variables either, and the correct size must be picked. 
2. Instructions are rigid. 'add', 'eax', 'ebx' only perform integer addition, on the exact size of that register, whereas in Python `a + b` works on integers, floats, even strings.
3. The operands are implicit, or don't show all the operands, like multiplication. To multiply, we write, say, `mul bl` which actually means `AX = AL * BL`. In python, when we multiply, we explicitly write the operands.
4. We are communicating directly with the CPU. We aren't calling a print function as we do in python, letting the runtime/OS do the work. Instead, we write `mov eax, 4 ; int 0x80`, invoking a system call by number to output.
5. It feels tedious. To output something to console, we have to first load values into registers, convert into ASCII, and then write with a system call.

## 🐍 Python Reflection 
Python is far easier and faster for writing the same project. It can be attributed to a plenty reasons, but if we were to list some of our reasons, they would be:
1. Python reduces the burden on the programmer, by handling the memory allocation, calculations, and exceptions itself.
2. Python's syntax is quite readable and not very cryptic, like assembly's "mov" or the register names, codes for calls, etc. Python almost reads like English.
3. It isn't nearly as tedious as assembly. Outputting to console is as simple as writing print(). Or want to add your own functions? just write def abc():  .
4. The translation of logic into code is much quicker, via easily defined functions, loops, conditionals.
5. Although we didn't dive into libraries, python comes with many of them, unlike Assembly, where even that must be written manually.

## Comparison Table
|Feature|Assembly Example|Python Example|Notes|
|--|--|--|--|
|Variable Storage|Register (EAX)|x = 5|Assembly requires an explicit mention of where data is being stored but python lets you declare a variable without manually allocating it|
|Printing Output|INT 21h|print()|print in Python is very readable and almost immediately understandable. INT 21h requires the person to properly understand the syntax before they can begin to make sense of it|
|Arithmetic|ADD AX, BX|x+y|Here, both are similar and readable to a considerable extent. However, ADD in Assembly requires integer values, whereas in python, the x and y can be floats, strings, ints, and many other things|


