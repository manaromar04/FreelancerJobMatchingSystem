# Freelancer Job Matching System

A simple three-role freelancer marketplace built with Java Servlets, JSP, JPA, and MySQL as part of the **INT322 Web Technologies** term project.  
The system supports **Admin**, **Client**, and **Freelancer** roles with secure login, job posting, bidding, and basic contract management.

---

## Features

### 1. Authentication & Roles
- Login with email + password.
- Session-based authentication (`userId`, `roleId`, `userName` stored in session).
- Three roles:
  - **Admin** – monitoring and overview.
  - **Client** – posts jobs and manages contracts.
  - **Freelancer** – browses jobs and submits bids.
- `AuthenticationFilter` protects secured URLs and enforces role-based access.

### 2. Client Features
- **Client dashboard**
  - Cards showing counts of:
    - Open jobs
    - In-progress jobs
    - Completed jobs
    - Contracts
  - Recent bids list: latest bids from freelancers on the client’s jobs.
- **Post / manage jobs**
  - Create job with title, description, budget (AED), and deadline.
  - View “My Jobs” table with status badges (`OPEN`, `IN_PROGRESS`, `COMPLETED`).
- **View bids per job**
  - See all bids for a selected job:
    - Freelancer name
    - Bid amount (AED)
    - Cover letter
    - Bid status (`PENDING`, `ACCEPTED`, `REJECTED`)
  - Accept a bid → creates a contract (job is moved to in-progress).
  - Reject a bid → status updated to `REJECTED`.
- **Contracts**
  - “My Contracts” page showing:
    - Job title
    - Freelancer
    - Start date
    - Status

### 3. Freelancer Features
- **Freelancer dashboard**
  - Cards showing:
    - Total bids
    - Accepted bids
    - Contracts
  - Recent contracts list.
- **Browse open jobs**
  - List of all `OPEN` jobs with:
    - Title, client, budget, deadline, description.
  - Inline form to place a bid:
    - Bid amount (AED)
    - Short cover letter
- **My bids**
  - List all bids placed by the freelancer.

- **Contracts**
  - “My Contracts” page listing contracts where the freelancer was hired.

### 4. Admin Features
- **Admin dashboard**
  - Global stats:
    - Total users
    - Total jobs
    - Total bids
    - Total contracts

### 5. UX & Design
- Built with **Bootstrap 5** for a clean, responsive UI.
- Role-specific color themes:
  - Admin / Client – primary theme.
  - Freelancer – success (green) theme.
- Flash messages on key actions:
  - Job posted, bid submitted, bid updated, bid rejected, etc.

---

## Technology Stack

- **Backend:**
  - Java (Servlets + JSP)
  - JPA / Hibernate (`freelancerPU` persistence unit)
  - Maven
- **Frontend:**
  - JSP + JSTL
  - Bootstrap 5
- **Database:**
  - MySQL
- **Server:**
  - Apache Tomcat
- **IDE:**
  - Apache NetBeans (project generated as a Maven `war` project)

---

## Project Structure (Key Paths)

- `src/main/java/com/example/freelancer/entity/`
  - `User.java`, `Job.java`, `Bid.java`, `Contract.java`, …
- `src/main/java/com/example/freelancer/servlet/`
  - `AuthServlet`, `DashboardServlet`, `ClientJobsServlet`, `BidServlet`,
    `ClientJobBidsServlet`, `ClientContractsServlet`, `FreelancerContractsServlet`, …
- `src/main/java/com/example/freelancer/filter/`
  - `AuthenticationFilter.java`
- `src/main/resources/META-INF/`
  - `persistence.xml`
- `src/main/webapp/WEB-INF/views/`
  - `login.jsp`, `admin-dashboard.jsp`, `client-dashboard.jsp`,
    `freelancer-dashboard.jsp`, `client-jobs.jsp`, `jobs-browse.jsp`,
    `client-job-bids.jsp`, `freelancer-bids.jsp`, `client-contracts.jsp`,
    `freelancer-contracts.jsp`, …


