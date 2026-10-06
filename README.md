# 🚗 DriveWay: Car Rental System

A car rental platform where customers register, browse the fleet, filter by seats, level, and price, book a car for a date range, and review their rental history. The interface is in Hebrew (RTL).

![.NET Framework](https://img.shields.io/badge/.NET_Framework-4.7.2-512BD4?logo=dotnet&logoColor=white)
![ASP.NET Web API](https://img.shields.io/badge/ASP.NET-Web_API_2-512BD4)
![Entity Framework](https://img.shields.io/badge/Entity_Framework-6-512BD4)
![SQL Server](https://img.shields.io/badge/SQL_Server-LocalDB-CC2927?logo=microsoftsqlserver&logoColor=white)
![Angular](https://img.shields.io/badge/Angular-20-DD0031?logo=angular&logoColor=white)

## Features

**Customers**
- Register and log in
- Browse all cars with their daily price and a discounted price for 3 days or more
- Filter by number of seats, car level, and maximum daily price
- Book a car with start date, end date, and trip purpose, including payment details
- View personal rental history

**Server**
- Layered architecture: API, business logic (BL), and data access (DAL)
- Query endpoints for managers: rentals this week, last month, starting today, starting or ending on a date, and rentals by customer
- Customers listed by name, by city, and by payment details
- Entity Framework 6 database-first model over a SQL Server LocalDB database

## Tech Stack

| | |
|---|---|
| **Server** | ASP.NET Web API 2 on .NET Framework 4.7.2, Entity Framework 6 (database-first, `.edmx`), SQL Server LocalDB |
| **Client** | Angular 20 (standalone components, SSR-ready), RxJS, TypeScript |

## Getting Started

**Requirements:** Visual Studio 2022 with the ASP.NET workload, SQL Server LocalDB, Node.js 18+ with the Angular CLI

```bash
git clone https://github.com/t0556746399-a11y/CarRents.git
cd CarRents
```

### 1. Database

Create the database from the included script `Server/Database/CreateDatabase.sql` (Visual Studio: **View → SQL Server Object Explorer**, connect to `(localdb)\MSSQLLocalDB`, then run the script). It creates the tables and a few sample cars and cities.

Then make sure the connection string in `Server/DAL/App.Config` (and in the API's `Web.config`) points to it:

```xml
data source=(LocalDB)\MSSQLLocalDB;initial catalog=CarsDB;integrated security=True;multipleactiveresultsets=True
```

### 2. Server

1. Open `Server/CarsToviAyala.sln` in Visual Studio.
2. Restore NuGet packages.
3. Set **API** as the startup project and run it (`F5`).

The client expects the API at `http://localhost:53191`. If Visual Studio assigns another port, update it in the client services (see below).

### 3. Client

```bash
cd Client
npm install
npm start
```

Open `http://localhost:4200`.

The API address is defined in `Client/src/app/Services/` (`car.service.ts`, `customer.service.service.ts`, `rent.service.ts`, `payment.service.ts`).

## API

Base URL: `http://localhost:53191/api`

| Resource | Endpoints |
|---|---|
| **Car** | `GET /car/getallcars` · `GET /car/getcarsbyseats/{numseats}` · `GET /car/getcarsbylevel/{level}` · `GET /car/getcarsbypriceforday/{price}` · `GET /car/getcarsbyallcriterions/{level}/{price}/{numseats}` · `POST /car/insertcar` · `PUT /car/updatecar` · `DELETE /car/deletecar` |
| **Customer** | `POST /customer/login` (JSON body: `email`, `password`) · `POST /customer/insertclient` · `PUT /customer/updateclient` · `GET /customer/getallclients` · `GET /customer/getcostomerbyid/{id}` · `GET /customer/getcustomersorderbyname` · `GET /customer/getfromcity/{city}` · `GET /customer/getdeatailspayments/{id}` |
| **Rent** | `POST /rent/insertrent` · `GET /rent/getallrents` · `GET /rent/getrentbycustomerid/{id}` · `GET /rent/getrentfromthisweek` · `GET /rent/getrentfromlastmounth` · `GET /rent/getrentthatstarttoday` · `GET /rent/getrentthatstartondate/{date}` · `GET /rent/getrentthatendondate/{date}` · `GET /rent/getrentthatavailablefromtoo/{start}/{end}` · `GET /rent/getcarsbygaol/{goal}` |
| **Payment** | `POST /payment/insertpayment` · `GET /payment/getallpayment` · `PUT /payment/updatepayment` · `DELETE /payment/deletepayment` |
| **City** | `GET /city/getallcities` · `POST /city/insertcities` · `PUT /city/updatecities` · `DELETE /city/deletecities` |

## Data Model

```mermaid
erDiagram
    CITIES ||--o{ CUSTOMERS : "lives in"
    PAYMENTS ||--o{ CUSTOMERS : "default payment"
    CUSTOMERS ||--o{ RENTS : books
    CARS ||--o{ RENTS : "is rented in"
    PAYMENTS ||--o{ RENTS : "paid with"

    CARS { int code int numSeats int level double priceForDay double priceForThreeDaysAndMore }
    CUSTOMERS { int Id string firstName string lastName string email int numRents int codeCity string address }
    RENTS { int code int codeCustomer int codeCar int codePayment datetime startDate datetime endDate string goal }
    PAYMENTS { int code string validity }
    CITIES { int code string name }
```

## Project Structure

```text
CarRents/
├── Server/
│   ├── API/        # Web API controllers (car, customer, rent, payment, city)
│   ├── BL/         # Business logic and DTOs
│   ├── DAL/        # EF6 model, entities, LocalDB database
│   └── CarsToviAyala.sln
└── Client/
    └── src/app/
        ├── customers/        # login and register
        ├── display-cars/     # browse, filter, and book
        ├── cars/             # car card
        ├── rental-history/   # personal rentals
        ├── about/            # about page
        └── Services/         # HTTP services
```

## Notes

This is a learning project. Passwords are stored as plain text and there is no server-side authorization, so do not use real personal data. Payment details are reduced for safety: only the last 4 digits of the card are kept and the CVC is never stored.
