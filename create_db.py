import sqlite3

conn = sqlite3.connect("testdb.sqlite")
cursor = conn.cursor()

cursor.execute("""
CREATE TABLE IF NOT EXISTS users(
id INTEGER PRIMARY KEY,
name TEXT,
age INTEGER
)
""")

cursor.execute("INSERT INTO users(name,age) VALUES('John',25)")
cursor.execute("INSERT INTO users(name,age) VALUES('Sara',30)")
cursor.execute("INSERT INTO users(name,age) VALUES('Mike',28)")

conn.commit()
conn.close()

print("Database Created")