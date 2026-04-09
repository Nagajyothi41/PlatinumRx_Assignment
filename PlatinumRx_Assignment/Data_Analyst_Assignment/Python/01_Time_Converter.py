# 01_Time_Converter.py

def convert_minutes(total_minutes):
    hours = total_minutes // 60
    minutes = total_minutes % 60
    return f"{hours} hrs {minutes} minutes"

if __name__ == "__main__":
    user_input = int(input("Enter total minutes: "))
    print(convert_minutes(user_input))
