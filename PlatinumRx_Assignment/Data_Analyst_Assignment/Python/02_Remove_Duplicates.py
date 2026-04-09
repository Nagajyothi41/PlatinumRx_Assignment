# 02_Remove_Duplicates.py

def remove_duplicates(text):
    result = ""
    for char in text:
        if char not in result:
            result += char
    return result

if __name__ == "__main__":
    user_input = input("Enter a string: ")
    print(remove_duplicates(user_input))
