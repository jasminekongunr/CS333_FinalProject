# Name: Jasmine Kong
# Due Date: 12 / 7 / 2025
# Assignment Name: CS457 Final Project 

import os
import psycopg2
from flask import Flask, render_template, request, redirect, session


# creating flask application
app = Flask(__name__)
app.secret_key = os.getenv("SECRET_KEY")

conn = None
cur = None


# connecting to postgresql
def connect_db():
    global conn, cur

    conn = psycopg2.connect(
        dbname=os.getenv("DB_NAME", "final"),
        user=os.getenv("DB_USER", "postgres"),
        password=os.getenv("DB_PASSWORD"),
        host=os.getenv("DB_HOST", "localhost"),
        port=os.getenv("DB_PORT", "5432")
    )

    cur = conn.cursor()


# login function
@app.route('/login', methods=('GET', 'POST'))
def login():
    if request.method == 'POST':
        username = request.form['username']

        cur.execute("SELECT user_id FROM users WHERE username = %s", (username,))
        user = cur.fetchone()

        # if new user
        if user is None:
            cur.execute("SELECT MAX(user_id) FROM users")
            max_id = cur.fetchone()[0]
            # find and increment primary key
            if max_id is None:
                new_id = 1 
            else:
                new_id = max_id + 1
            cur.execute("INSERT INTO users (user_id, username) VALUES (%s, %s)", (new_id, username))
            conn.commit()
            user_id = new_id
        # otherwise, use username saved in database
        else:
            user_id = user[0]
        
        session['user_id'] = user_id
        session['username'] = username
        return redirect('/looks')

    return render_template('login.html')


# view / search looks function
@app.route('/looks', methods=['GET', 'POST'])
def looks():
    if "user_id" not in session:
        return redirect('/login')

    search_query = ""
    if request.method == 'POST':
        search_query = request.form.get('search', '').strip()

    if search_query:
        cur.execute("""
            SELECT 
                looks.looks_id,
                designer.designer_id,
                designer.last_name,
                looks.year,
                looks.season,
                looks.picture_link,
                type_top.description,
                type_top.color,
                type_bottom.description,
                type_bottom.color
            FROM looks
            JOIN designer ON looks.designer_id = designer.designer_id
            JOIN type_top ON looks.type_top_id = type_top.type_top_id
            JOIN type_bottom ON looks.type_bottom_id = type_bottom.type_bottom_id
            WHERE designer.last_name ILIKE %s
            OR type_top.description ILIKE %s
            OR type_top.color ILIKE %s
            OR type_bottom.description ILIKE %s
            OR type_bottom.color ILIKE %s
            OR looks.season ILIKE %s
            OR CAST(looks.year AS TEXT) ILIKE %s
            ORDER BY looks.looks_id;
        """, (
            f"%{search_query}%",  # designer
            f"%{search_query}%",  # top description
            f"%{search_query}%",  # top color
            f"%{search_query}%",  # bottom description
            f"%{search_query}%",  # bottom color
            f"%{search_query}%",  # season
            f"%{search_query}%"   # year
        ))
    else:
        cur.execute("""
            SELECT 
                looks.looks_id,
                designer.designer_id,
                designer.last_name,
                looks.year,
                looks.season,
                looks.picture_link,
                type_top.description,
                type_top.color,
                type_bottom.description,
                type_bottom.color
            FROM looks
            JOIN designer ON looks.designer_id = designer.designer_id
            JOIN type_top ON looks.type_top_id = type_top.type_top_id
            JOIN type_bottom ON looks.type_bottom_id = type_bottom.type_bottom_id
            ORDER BY looks.looks_id;

        """)

    looks_list = cur.fetchall()

    return render_template('looks.html', looks=looks_list, search_query=search_query)


# add to wishlist
@app.route("/add_look", methods=["POST"])
def add_look():
    if "user_id" not in session:
        return redirect("/")

    looks_id = request.form.get("looks_id")
    if not looks_id:
        return "No look_id provided", 400

    user_id = session["user_id"]

    cur.execute("SELECT * FROM user_looks WHERE user_id = %s AND looks_id = %s", (user_id, looks_id))
    if not cur.fetchone():
        cur.execute("SELECT MAX(user_looks_id) FROM user_looks")
        max_id = cur.fetchone()[0]
        if max_id is None:
            new_id = 1
        else:
            new_id = max_id + 1
        cur.execute(
            "INSERT INTO user_looks (user_looks_id, user_id, looks_id) VALUES (%s, %s, %s)",
            (new_id, user_id, looks_id)
        )
        conn.commit()

    return redirect("/wishlist")


# view wishlist
@app.route("/wishlist")
def wishlist():
    if "user_id" not in session:
        return redirect("/")

    user_id = session["user_id"]
    cur.execute("""
        SELECT looks.looks_id, 
                designer.last_name, 
                looks.year, looks.season, 
                looks.picture_link,
                type_top.description, 
                type_top.color, 
                type_bottom.description, 
                type_bottom.color
        FROM user_looks
        JOIN looks ON user_looks.looks_id = looks.looks_id
        JOIN designer ON looks.designer_id = designer.designer_id
        JOIN type_top ON looks.type_top_id = type_top.type_top_id
        JOIN type_bottom ON looks.type_bottom_id = type_bottom.type_bottom_id
        WHERE user_looks.user_id = %s
        ORDER BY looks.looks_id
    """, (user_id,))
    wishlist_looks = cur.fetchall()

    return render_template("wishlist.html", looks=wishlist_looks)


# show designers
@app.route("/designer/<int:designer_id>")
def designer_page(designer_id):
    cur.execute("""
        SELECT first_name, last_name, birth_year, year_started, year_active
        FROM designer
        WHERE designer_id = %s
    """, (designer_id,))
    designer = cur.fetchone()

    if not designer:
        return "Designer not found", 404

    return render_template("designer.html", designer=designer)


# logout 
@app.route("/logout")
def logout():
    session.clear()
    return redirect("/login")


# run
if __name__ == "__main__":
    connect_db()
    app.run(host="0.0.0.0", port=5000)
