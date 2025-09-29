# A Simple Calculator!!!!

# This is to give the user a chance to look at the
# result without having to scroll up to look at the answer
from time import sleep as wait

# ----- Constants
OP_PROMPT = "Pick an operation:\n(Type 0 to exit)\n1.\t (+) Addition\n2.\t (-) Subtraction\n3.\t (*) Multiplication\n4.\t (/) Division\n5.\t (?) Odd or even?\n6.\t (%) Percentage\n\n"

# ----- Main
def main():
    # Loop so that the user can keep calculating
    while True:
        print("\t----- Calculatooooour! -----")
        op = get_num(OP_PROMPT + ">> ")

        result = None

        if op == 0:
            break
        elif op != 5:
            inp1 = get_num("Input A: ")
            inp2 = get_num("Input B: ")

            if op == 4 and inp2 == 0:
                print("Please enter a number other than 0.")
                inp2 = get_num("Input B: ")
                
            result = calculate(inp1, inp2, op)

        else: # Because Odd or even only takes one input
            inp = get_num("Input: ")

            result = calculate(inp, None, op)

        print(result, "\n")
        wait(1.25)

# ----- Helper Functions
def get_num(prompt):
    while True:
        try:
            return float(input(prompt))
        except ValueError:
            print("Please enter a number.")
            pass

def calculate(inp1, inp2, op):
    if op == 1:
        return add(inp1, inp2)
    elif op == 2:
        return sub(inp1, inp2)
    elif op == 3:
        return mul(inp1, inp2)
    elif op == 4:
        return div(inp1, inp2)
    elif op == 5:
        return odd_even(inp1)
    elif op == 6:
        return percent(inp1, inp2)

def add(inp1, inp2):
    return str(inp1 + inp2)

def sub(inp1, inp2):
    return str(inp1 - inp2)

def mul(inp1, inp2):
    return str(inp1 * inp2)

def div(inp1, inp2):
    return str(inp1 / inp2)

def odd_even(inp1):
    if inp1 % 2 == 0:
        return "Even"
    else:
        return "Odd"

def percent(inp1, inp2):
    return str((inp1 / inp2) * 100 + "%")

# ----- Call
if __name__ == "__main__":
    main()