import tkinter as tk
from tkinter import messagebox
import webbrowser
import os

def execute_script():
 script_url = url_entry.get()
 if script_url:
 webbrowser.open(f"roblox://execute?script={script_url}")
 else:
 messagebox.showerror("Error", "Please enter a script URL.")

# Create the main window
root = tk.Tk()
root.title("Roblox Executor")

# Create and place widgets
url_label = tk.Label(root, text="Enter Script URL:")
url_label.pack(pady=5)

url_entry = tk.Entry(root, width=50)
url_entry.pack(pady=5)

# Example Fly URL for demonstration
url_entry.insert(0, "https://raw.githubusercontent.com/yourusername/roblox-scripts/master/fly_script.lua")

execute_button = tk.Button(root, text="Execute", command=execute_script)
execute_button.pack(pady=5)

# Run the application
root.mainloop()
