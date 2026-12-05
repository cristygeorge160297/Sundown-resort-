# Sundown Resort Management System

## Project Overview

The **Sundown Resort Management System** is a Java-based web application developed using JSP, Servlets, JDBC, and Microsoft SQL Server. It is designed to simplify resort operations by managing guest information, room reservations, billing, service requests, and guest feedback through a centralized web application.

The system provides separate functionalities for guests and administrators, making resort management more organized and efficient.

## Technologies Used

- **Backend:** Java, JSP, Servlets, JDBC
- **Frontend:** HTML, CSS, Bootstrap
- **Database:** Microsoft SQL Server
- **Server:** Apache Tomcat
- **IDE:** Eclipse IDE

## Key Features

### Guest Module
- Guest registration and login
- Secure authentication and session management
- Guest profile viewing and updating
- Room availability checking
- Room booking and reservation management
- Billing and payment processing
- Service request submission and tracking
- Guest feedback and reviews

### Administrator Module
- Admin authentication and session management
- Room management (Add, Update, and Deactivate)
- Guest management
- Booking management
- Service request management
- Guest feedback and review management
- Dashboard and management reports

## Application Architecture

The application follows a traditional Java Web Application architecture:

- **Presentation Layer:** JSP, HTML, CSS, Bootstrap
- **Controller Layer:** Java Servlets
- **Database Access Layer:** JDBC
- **Database Layer:** Microsoft SQL Server

## Database

**Database Name:** `SundownResortDB`

The application uses Microsoft SQL Server to store and manage guest details, room information, reservations, billing records, service requests, and feedback.

## Installation and Setup

1. Clone the repository:

   ```bash
   git clone url
   ```

2. Import the project into Eclipse IDE as a Dynamic Web Project.

3. Configure Apache Tomcat Server.

4. Create the SQL Server database named `SundownResortDB`.

5. Execute the database creation scripts and stored procedures provided in the project.

6. Configure the database connection in the JDBC utility class.

7. Add the Microsoft SQL Server JDBC driver to the project.

8. Run the application on Apache Tomcat.

9. Open the application in your browser:

   ```text
   http://localhost:8080/SundownResort/
   ```


## Future Enhancements

- Online payment gateway integration.
- Email notifications for booking confirmations.
- Advanced analytics and reporting.
- Enhanced booking and reservation management.

---

**Project:** Sundown Resort Management System  
**Category:** Java Full Stack Web Application
