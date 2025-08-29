#Naomi Philips#
# Final Project/Python Data display
#08/22/2025

import oracledb


USERNAME = "YOUR_USER"
PASSWORD = "YOUR_PASS"
DSN  = "localhost:1521/XEPDB1"

# connecting to oracle database with info
def connection():
    return oracledb.connect(user=USERNAME, password=PASSWORD, dsn=DSN)

#list all airports 
def list_airports():
    sql = "SELECT AIRPORT_CODE, airport_name, city, airport_state FROM AIRPORT ORDER BY AIRPORT_CODE"
    with connection() as con:
        with con.cursor() as cur:
            cur.execute(sql)
            rows = cur.fetchall()
            if not rows:
                print("(No avaliable airports)")
            for code, name, city, state in rows:
                print(f"{code:4s}  {name} — {city}, {state}")

#display flights from inuted data in sql files

def list_sql_flights():
    sql = """
    SELECT flight.FLIGHT_NUMBER, flight.LEG_NUMBER, legin.LEG_DATE
    FROM FLIGHT_LEG flight
    JOIN LEG_INSTANCE legin
      ON legin.FLIGHT_NUMBER = flight.FLIGHT_NUMBER
     AND legin.LEG_NUMBER    = flight.LEG_NUMBER
    WHERE flight.departure_airport_code = :o
      AND flight.arrival_airport_code   = :d
      AND legin.LEG_DATE = DATE '2025-08-20'
    """
    with connection() as con:
        with con.cursor() as cur:
            cur.execute(sql, o='BBK', d='LLM')
            rows = cur.fetchall()
            if not rows:
                print("No legs found.")
            for fnum, lnum, ldate in rows:
                print(f"{fnum} leg {lnum} on {ldate}")


#reserve a seat on plane/ user end of database
def reserve_seat():
    fnum = input("Flight number is (e.g., SB304): ").strip()
    try:
        lnum = int(input("Leg number (e.g., 1): ").strip())
    except ValueError:
        print("Leg number must be an integer.")
        return
    dstr = input("Date YYYY-MM-DD (e.g., 2025-08-20): ").strip()
    seat = input("Seat Number (e.g., 12C): ").strip()
    name = input("Full Name: ").strip()
    phone= input("Phone Number: ").strip()

    sql = """
    INSERT INTO SEAT_RESERVATION
      (FLIGHT_NUMBER, LEG_NUMBER, DATEE, SEAT_NUMBER, customer_name, customer_phone)
    VALUES (:f, :l, TO_DATE(:d,'YYYY-MM-DD'), :s, :n, :p)
    """
    with connection() as con:
        try:
            with con.cursor() as cur:
                cur.execute(sql, f=fnum, l=lnum, d=dstr, s=seat, n=name, p=phone)
            con.commit()
            print(" The Reservation has been saved to the system.")
        except oracledb.IntegrityError as e:
            print("Integrity error:", e)
            con.rollback()
        except oracledb.Error as e:
            print("DB error:", e)
            con.rollback()

def show_manifest():
    fnum = input("Flight Number: ").strip()
    try:
        lnum = int(input("Leg Number: ").strip())
    except ValueError:
        print("The inputed leg number must be an integer.")
        return
    dstr = input("Date YYYY-MM-DD: ").strip()
    sql = """
    SELECT SEAT_NUMBER, customer_name, customer_phone
    FROM SEAT_RESERVATION
    WHERE FLIGHT_NUMBER=:f AND LEG_NUMBER=:l AND DATEE=TO_DATE(:d,'YYYY-MM-DD')
    ORDER BY SEAT_NUMBER
    """
    with connection() as con:
        with con.cursor() as cur:
            cur.execute(sql, f=fnum, l=lnum, d=dstr)
            rows = cur.fetchall()
            if not rows:
                print("(There are no reservations)")
            for seat, name, phone in rows:
                print(f"{seat:>4s}  {name}  {phone}")


#main display part for the coded sql system. USe redme.file to navigate"
def main():
    while True:
        print("\n== Airline Console ==")
        print("1) List airports (airport database onnection test)")
        print("2) List BBK->LLM flights on 2025-08-20")
        print("3) Reserve a seat")
        print("4) Show list for a leg instance")
        print("0) Quit")
        ss = input("> ").strip()
        if ss == "1":
            list_airports()
        elif ss == "2":
            list_sql_flights()
        elif ss == "3":
            reserve_seat()
        elif ss == "4":
            show_manifest()
        elif ss == "0":
            break
        else:
            print("Choose 0–4.")

if __name__ == "__main__":
    main()
