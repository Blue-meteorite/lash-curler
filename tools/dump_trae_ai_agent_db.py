import os
import sqlite3


def try_open(path: str) -> None:
    print("path:", path)
    print("exists:", os.path.exists(path))
    if not os.path.exists(path):
        return
    print("size:", os.path.getsize(path))
    try:
        con = sqlite3.connect(path)
        try:
            cur = con.cursor()
            cur.execute("select name from sqlite_master where type='table'")
            tables = [r[0] for r in cur.fetchall()]
            print("tables:", tables[:50], "count:", len(tables))
        finally:
            con.close()
    except Exception as e:
        print("open_failed:", type(e).__name__, str(e))


def main() -> None:
    try_open(r"C:\Users\Administrator\AppData\Roaming\Trae\ModularData\ai-agent\database.db")
    try_open(r"C:\Users\Administrator\AppData\Roaming\Trae\ModularData\ai-agent\ai-chat.db")


if __name__ == "__main__":
    main()
