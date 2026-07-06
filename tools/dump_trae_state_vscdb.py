import os
import sqlite3


def main() -> None:
    path = r"C:\Users\Administrator\AppData\Roaming\Trae\User\globalStorage\state.vscdb"
    print("path:", path)
    print("exists:", os.path.exists(path))
    if not os.path.exists(path):
        return
    print("size:", os.path.getsize(path))

    con = sqlite3.connect(path)
    try:
        cur = con.cursor()
        cur.execute("select name from sqlite_master where type='table'")
        tables = [r[0] for r in cur.fetchall()]
        print("tables:", tables)

        if "ItemTable" not in tables:
            return

        patterns = ["%ai-chat%", "%ai_chat%", "%chat%", "%past_chats%"]
        for pat in patterns:
            cur.execute("select count(*) from ItemTable where key like ?", (pat,))
            print("count", pat, cur.fetchone()[0])

        cur.execute(
            "select key, length(value) from ItemTable "
            "where key like '%chat%' or key like '%ai-chat%' or key like '%past_chats%' "
            "limit 200"
        )
        rows = cur.fetchall()
        print("sample_rows:", len(rows))
        for k, ln in rows:
            print(ln, k)

        cur.execute(
            "select key, length(value) as ln from ItemTable "
            "order by ln desc "
            "limit 30"
        )
        rows = cur.fetchall()
        print("top_value_length:")
        for k, ln in rows:
            print(ln, k)
    finally:
        con.close()


if __name__ == "__main__":
    main()
