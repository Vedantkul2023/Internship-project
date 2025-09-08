I created a comprehensive SQL-based airline reservation system that manages flights, customers, bookings, and seats with full database normalization, constraints, triggers, and real-world data.
Database Architecture
1. Schema Design (7 Normalized Tables)
    Airlines Table
Stores airline information (60 global airlines)
Primary key: airline_id
Includes airline name, code, and country

    Aircraft Table
Aircraft fleet management (60 different aircraft)
Links to Airlines via foreign key
Stores model, total seats, airline assignment

   Customers Table
Customer profiles (60 diverse customers)
Personal info: name, email, phone, passport
Independent table with unique constraints

   Flights Table
Flight schedules (60 international flights)
Links to Airlines and Aircraft
Departure/arrival times, airports, prices, status

   Seats Table
Individual seat inventory (180+ seats)
Links to Aircraft with seat numbers
Tracks availability and class (First/Business/Economy)

  Bookings Table
Booking records (60 bookings)
Links Customers, Flights, and Seats
Booking status, pricing, payment status

  Payments Table
Payment transactions (60 payments)
Links to Bookings with payment details
Multiple payment methods and statuses

Normalization & Relationships
Foreign Key Structure:
Aircraft → Airlines (airline_id)
Flights → Airlines, Aircraft (airline_id, aircraft_id)  
Seats → Aircraft (aircraft_id)
Bookings → Customers, Flights, Seats (customer_id, flight_id, seat_id)
Payments → Bookings (booking_id)

Constraints Applied:
Primary Keys on all tables
Foreign Key constraints for referential integrity
Unique constraints on emails, passport numbers
Check constraints for positive prices, valid times
NOT NULL constraints on essential fields

Sample Data Creation
Realistic Data Generation:
60 Airlines: Air India, Emirates, Singapore Airlines, Lufthansa, etc.
60 Aircraft: Boeing 737, Airbus A320, various capacities
60 Customers: Diverse international names and profiles
60 Flights: Global routes (DEL-BOM, SIN-NRT, LHR-JFK, etc.)
180+ Seats: Proper seat numbering (1A, 2B, etc.) across classes
60 Bookings: Mixed statuses (Confirmed, Pending, Cancelled)
60 Payments: Various methods (Credit Card, PayPal, Bank Transfer)

Advanced Database Features
1. Automated Triggers
2.Seat Management Trigger
after_booking_insert: Updates seat availability when booking confirmed
after_booking_update: Handles cancellations and confirmations
before_booking_insert: Auto-generates booking references
3. Views for Business Intelligence
flight_availability VIEW: Real-time available seats per flight
4. Stored Procedures
CancelBooking(): Automated booking cancellation with seat release

 Key Queries Implemented
1. Flight Search Query
Search flights by route and date
Shows available seats in real-time
Filters by status (Scheduled/Delayed/etc.)

2. Seat Availability Check
Shows seat map for specific flights
Indicates occupied vs available seats
Organized by class and seat number

3. Customer Booking History
Complete booking history per customer
Shows flight details, status, and payments
Sorted by booking date

4. Booking Summary Report
Daily booking statistics by airline
Revenue analysis and averages
Confirmed vs cancelled bookings

 Error Prevention
Solved Foreign Key Issues:
Proper insertion order: Airlines → Aircraft → Customers → Flights → Seats → Bookings → Payments
NULL handling: Made seat_id nullable for pending seat selection
Data validation: All foreign keys reference existing records

Data Integrity Measures:
Departure time must be before arrival time
Positive price validation
Unique booking references
Email and passport uniqueness

Business Logic Implementation
Booking Workflow:
Customer searches available flights
Selects flight and seat (or leaves pending)
Creates booking with automatic reference generation
Processes payment through multiple methods
Triggers update seat availability automatically

Seat Management:
Real-time availability tracking
Automatic seat blocking on confirmation
Seat release on cancellation
Class-based pricing structure

Project Deliverables Met
Schema Design: All required tables with relationships
Normalization: 3NF compliance with proper constraints
Sample Data: 50+ records per table as requested
Flight Search: Available seats and flight search queries
Booking Triggers: Automatic updates and cancellations
Summary Reports: Revenue and booking analysis

Real-World Features
Industry-Standard Functionality:
Global airline coverage with IATA codes
International airport codes (DEL, BOM, LHR, etc.)
Multi-currency pricing
Seat class differentiation
Payment method flexibility
Booking status tracking

Scalability Considerations:
Indexed foreign keys for performance
Modular table structure for easy expansion
View-based reporting for complex queries
Trigger-based automation for consistency

 Technical Implementation
Created a single executable SQL file that:
Drops and recreates database
Creates all tables in dependency order
Inserts all sample data without errors
Sets up triggers, views, and procedures
Includes verification and test queries
This project represents a production-ready airline reservation system that could handle real-world booking operations with proper data integrity, business logic automation, and comprehensive reporting capabilities.
