# OTT Streaming Platform – Database Backend

## 1. Project Overview

The OTT Streaming Platform is a database backend project developed using MySQL. It manages users, movies, web series, subscription plans, user subscriptions, watch history and payment records.

The project demonstrates essential SQL concepts, including CRUD operations, stored procedures, functions, views, joins, subqueries and aggregate functions.

## 2. Technologies Used

- Database: MySQL
- Database Management Tool: MySQL Workbench
- Query Language: SQL

## 3. Database Name

`OTT_Streaming_DB`

## 4. Database Tables

The project consists of eight tables:

1. Users
2. Subscription_Plans
3. User_Subscriptions
4. Content
5. Genres
6. Content_Genre
7. Watch_History
8. Payments

## 5. Modules

### User Management
- Add new users
- Update user details
- Delete users
- Fetch all users
- Validate duplicate emails
- Count total users

### Content Management
- Add new movies and series
- Update and delete content
- Sort content by rating
- Retrieve high-rated content
- Find content released after a specific year

### Subscription Plan Management
- Add subscription plans
- Update plan details
- Count subscription plans
- Prevent duplicate plan names

### Subscription Management
- Assign subscriptions to users
- Fetch subscription details
- Retrieve active subscribers
- Count users per plan
- Identify plans with more than 10 subscribers
- Check subscription status

### Watch History Management
- Insert watch records
- Retrieve user watch history
- Count content views
- Find most-watched content

### Payment Management
- Record payments
- Retrieve payment history
- Calculate total revenue
- Calculate revenue per plan
- Find users paying above average

## 6. SQL Concepts Implemented

- Primary Keys and Foreign Keys
- Unique Constraints
- INSERT, UPDATE, DELETE and SELECT
- Stored Procedures
- User-defined Functions
- Simple and Complex Views
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- ORDER BY
- Aggregate Functions: COUNT(), SUM(), AVG()
- Subqueries
- AUTO_INCREMENT
- Data Integrity Constraints

## 7. Database Views

1. High_Rated_Content
2. User_Subscription_Details
3. Revenue_Summary

## 8. Stored Procedures

1. AddContent
2. AddSubscriptionPlan
3. RegisterNewUser
4. AddSubscription
5. AddWatchHistory
6. RecordPayment
7. CancelSubscription

## 9. SQL Functions

1. GetTotalRevenue
2. CountSubscriptionsOfUser
3. CheckSubscriptionStatus
4. GetTotalViewsOfContent

## 10. Project Objective

The objective of this project is to demonstrate relational database design and practical SQL implementation through an OTT streaming platform management system.

## 11. Conclusion

This project demonstrates how MySQL can be used to design and manage a relational database system with multiple interconnected modules while maintaining data integrity and relationships between tables.

**Note:** Sample passwords are used only for database testing and demonstration purposes. A production application must store securely hashed passwords.
