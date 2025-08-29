--Naomi Philips
--Final Project/INPUTING DATA
--08/22/2025

--Insert Data into Airport table--
INSERT INTO AIRPORT (AIRPORT_CODE, airport_name, city, airport_state)
VALUES ('BBK', 'Bikini Bottom Krabs', 'Bikini Bottom', 'BK');

INSERT INTO AIRPORT (AIRPORT_CODE, airport_name, city, airport_state)
VALUES ('LLM', 'Little Long Man', 'Neptunes Palace', 'NP');

INSERT INTO AIRPORT (AIRPORT_CODE, airport_name, city, airport_state)
VALUES ('DDD', 'Double Decker Dip', 'Patricks House', 'PH');

INSERT INTO AIRPORT (AIRPORT_CODE, airport_name, city, airport_state)
VALUES ('SKK', 'Sheldon Krusty Krab', 'Texas', 'TX');

COMMIT;


--Insert Data into Flight table--

INSERT INTO FLIGHT (NUMBERR, airline, weekdays)
VALUES ('SB304', 'Bikini Bottom Sub', 'Tues,Wed,Sat');

INSERT INTO FLIGHT (NUMBERR, airline, weekdays)
VALUES ('SB405', 'Bikini Bottom Sub', 'Daily');

COMMIT;



--Insert Data into Flight_Leg table--

INSERT INTO FLIGHT_LEG
  (FLIGHT_NUMBER, LEG_NUMBER, departure_airport_code, scheduled_departure_time,
   arrival_airport_code, scheduled_arrival_time)
VALUES
  ('SB304', 1, 'BBK', TIMESTAMP '2026-06-11 05:00:00',
   'LLM', TIMESTAMP '2026-06-13 09:15:00');

INSERT INTO FLIGHT_LEG
  (FLIGHT_NUMBER, LEG_NUMBER, departure_airport_code, scheduled_departure_time,
   arrival_airport_code, scheduled_arrival_time)
VALUES
  ('SB405', 3, 'SKK', TIMESTAMP '2023-12-21 09:00:00',
   'BBK', TIMESTAMP '2025-12-22 16:30:00');

COMMIT;

--Insert Data into Airplane_Type table--
INSERT INTO AIRPLANE_TYPE (TYPE_NAME, max_seats, company)
VALUES ('SubWater', 178, 'FishyFishy Airways');

INSERT INTO AIRPLANE_TYPE (TYPE_NAME, max_seats, company)
VALUES ('CrustyCraft', 165, 'Plank Theft Swimmy');

COMMIT;


--Insert Data into Airplane table--
INSERT INTO AIRPLANE (AIRPLANE_ID, total_number_of_seats, airplane_type)
VALUES ('N-SPONGEYBOY', 178, 'SubWater');

INSERT INTO AIRPLANE (AIRPLANE_ID, total_number_of_seats, airplane_type)
VALUES ('N-PATRIKSTARR', 165, 'CrustyCraft');

COMMIT;

--Insert Data into CAN_LAND table--

INSERT INTO CAN_LAND (AIRPLANE_TYPE_NAME, AIRPORT_CODE) VALUES ('SubWater', 'BBK');
INSERT INTO CAN_LAND (AIRPLANE_TYPE_NAME, AIRPORT_CODE) VALUES ('SubWater', 'LLM');
INSERT INTO CAN_LAND (AIRPLANE_TYPE_NAME, AIRPORT_CODE) VALUES ('CrustyCraft',  'DDD');
INSERT INTO CAN_LAND (AIRPLANE_TYPE_NAME, AIRPORT_CODE) VALUES ('CrustyCraft',  'SKK');
COMMIT;

--Insert Data into LEG_INSTANCE table
INSERT INTO LEG_INSTANCE
  (FLIGHT_NUMBER, LEG_NUMBER, LEG_DATE, NUMBER_OF_AVAILABLE_SEATS, AIRPLANE_ID,
   DEPARTURE_TIME, arrival_airport_code, ARRIVAL_TIME)
VALUES
  ('SB304', 1, DATE '2025-08-20', '120', 'N-SPONGEY',
   TIMESTAMP '2025-08-20 08:03:00', 'LLM', TIMESTAMP '2025-08-20 09:18:00');

INSERT INTO LEG_INSTANCE
  (FLIGHT_NUMBER, LEG_NUMBER, LEG_DATE, NUMBER_OF_AVAILABLE_SEATS, AIRPLANE_ID,
   DEPARTURE_TIME, arrival_airport_code, ARRIVAL_TIME)
VALUES
  ('SB405', 3, DATE '2025-08-21', '140', 'N-PATRIKS',
   TIMESTAMP '2025-08-21 12:02:00', 'BBK', TIMESTAMP '2025-08-21 13:12:00');


COMMIT;




--Insert Data into FARES table
INSERT INTO FARES (FLIGHT_NUMBER, FARE_CODE, amount, restrictions)
VALUES ('SB304', 'Y', 302.99, 'Refundable');

INSERT INTO FARES (FLIGHT_NUMBER, FARE_CODE, amount, restrictions)
VALUES ('SB304', 'Q', 89.50, 'No changes');

INSERT INTO FARES (FLIGHT_NUMBER, FARE_CODE, amount, restrictions)
VALUES ('SB405', 'Y', 258.55, 'Refundable');

COMMIT;




--Insert Data into Airpot table
INSERT INTO SEAT_RESERVATION
  (FLIGHT_NUMBER, LEG_NUMBER, DATEE, SEAT_NUMBER, customer_name, customer_phone)
VALUES
  ('SB304', 1, DATE '2025-08-20', '12A', 'SpongeBob SquarePants', '+1-454-000-SPON');

INSERT INTO SEAT_RESERVATION
  (FLIGHT_NUMBER, LEG_NUMBER, DATEE, SEAT_NUMBER, customer_name, customer_phone)
VALUES
  ('SB304', 1, DATE '2025-08-20', '12B', 'Patrick Star', '+1-000-000-PATR');

INSERT INTO SEAT_RESERVATION
  (FLIGHT_NUMBER, LEG_NUMBER, DATEE, SEAT_NUMBER, customer_name, customer_phone)
VALUES
  ('SB405', 3, DATE '2025-08-21', '14C', 'Squidward Tentacles', '+1-111-000-SQWD');

INSERT INTO SEAT_RESERVATION
  (FLIGHT_NUMBER, LEG_NUMBER, DATEE, SEAT_NUMBER, customer_name, customer_phone)
VALUES
  ('SB405', 3, DATE '2025-08-21', '02A', 'Sandy Cheeks', '+1-234-000-SNDY');

COMMIT;
