--Naomi Philips
--Final Project/TESTING DATA
--08/22/2025


--for FLIGHT_LEG
SELECT * FROM AIRPORT ORDER BY AIRPORT_CODE;

SELECT NUMBERR, airline, weekdays 
FROM FLIGHT 
ORDER BY NUMBERR;


SELECT
  flight.FLIGHT_NUMBER,
  flight.LEG_NUMBER,
  flight.departure_airport_code AS departure,
  flight.arrival_airport_code   AS destination,
  TO_CHAR(flight.scheduled_departure_time, 'YYYY-MM-DD HH24:MI') AS scheduled_depart,
  TO_CHAR(flight.scheduled_arrival_time,   'YYYY-MM-DD HH24:MI') AS scheduled_arrival
FROM FLIGHT_LEG flight
ORDER BY flight.FLIGHT_NUMBER, flight.LEG_NUMBER;

--FOR LEG_INSTANCE

SELECT 
  legin.FLIGHT_NUMBER,legin.LEG_NUMBER,
  legin.LEG_DATE,legin.AIRPLANE_ID,
  legin.NUMBER_OF_AVAILABLE_SEATS,
  TO_CHAR(legin.DEPARTURE_TIME, 'YYYY-MM-DD HH24:MI') AS depar,
  legin.arrival_airport_code AS destin,
  TO_CHAR(legin.ARRIVAL_TIME, 'YYYY-MM-DD HH24:MI')   AS arri
FROM LEG_INSTANCE legin 
ORDER BY legin.LEG_DATE, legin.FLIGHT_NUMBER;



--for FARES

SELECT f.FLIGHT_NUMBER,f.FARE_CODE,f.amount,f.restrictions
FROM FARES f 
ORDER BY f.FLIGHT_NUMBER,f.amount;


-- for CAN_LAND

SELECT cll.AIRPLANE_TYPE_NAME, cll.AIRPORT_CODE
FROM CAN_LAND cll 
ORDER BY cll.AIRPLANE_TYPE_NAME, cll.AIRPORT_CODE;


-- for SEAT_RESERVATION 

SELECT st.FLIGHT_NUMBER, st.LEG_NUMBER, st.DATEE,
        st.SEAT_NUMBER, st.customer_name
FROM SEAT_RESERVATION st 
ORDER BY st.FLIGHT_NUMBER, st.LEG_NUMBER,st.DATEE,st.SEAT_NUMBER;


WITH booked_trips AS (
  SELECT FLIGHT_NUMBER, LEG_NUMBER, DATEE, COUNT(*) AS booked_seats
  FROM SEAT_RESERVATION
  GROUP BY FLIGHT_NUMBER, LEG_NUMBER, DATEE
)
SELECT
  legin.FLIGHT_NUMBER,legin.LEG_NUMBER, legin.LEG_DATE,
  TO_NUMBER(legin.NUMBER_OF_AVAILABLE_SEATS) AS avaliable_seats,
  NVL(booked_trips.booked_seats, 0) AS booked_seats,
  TO_NUMBER(legin.NUMBER_OF_AVAILABLE_SEATS) - NVL(booked_trips.booked_seats, 0) AS remaining_seats
FROM LEG_INSTANCE legin

LEFT JOIN booked_trips

  ON booked_trips.FLIGHT_NUMBER = legin.FLIGHT_NUMBER
 AND booked_trips.LEG_NUMBER  = legin.LEG_NUMBER
 AND booked_trips.DATEE = legin.LEG_DATE
ORDER BY legin.LEG_DATE, legin.FLIGHT_NUMBER;


--select data from with allocated details below
SELECT
  flight.FLIGHT_NUMBER, legin.LEG_DATE,
  flight.departure_airport_code AS og_landing,
  flight.arrival_airport_code   AS destin
FROM FLIGHT_LEG flight
JOIN LEG_INSTANCE legin
  ON legin.FLIGHT_NUMBER = flight.FLIGHT_NUMBER
 AND legin.LEG_NUMBER    = flight.LEG_NUMBER
WHERE flight.departure_airport_code = 'BBK'
  AND flight.arrival_airport_code   = 'LLM'
  AND legin.LEG_DATE = DATE '2025-08-20';
