# 🏨 Grand Palace — Hotel Management System
### Built with Java Swing + MySQL | NetBeans IDE

---

## 📋 FEATURES

| Module | Features |
|---|---|
| 🔐 Login / Signup | User registration, login, role-based access |
| 🏠 Dashboard | Live stats: rooms, guests, check-ins, revenue |
| 🛏 Rooms | Add / Edit / Delete rooms, status tracking |
| 👤 Guests | Guest registry with ID verification |
| 📋 Bookings | New bookings, check-in, check-out, cancellations |
| 🍽 Services | Room service, spa, laundry, transport |
| 🧹 Housekeeping | Task assignment, priority, completion tracking |
| 👨‍💼 Staff | Staff management by department |
| 📊 Reports | Revenue, occupancy, booking & guest reports |
| ⚙ Settings | Profile, password change, DB connection test |

---

## 🛠 REQUIREMENTS

- Java JDK 11 or higher
- NetBeans IDE 12+ (or IntelliJ IDEA)
- MySQL Server 5.7+ or MySQL 8.x
- MySQL Connector/J driver JAR

---

## 🚀 STEP-BY-STEP SETUP

### STEP 1 — Install MySQL
Download and install MySQL from: https://dev.mysql.com/downloads/installer/
- During setup, set root password (remember it!)
- Make sure MySQL service is running

---

### STEP 2 — Create the Database
Open MySQL Workbench or Command Prompt and run:

```
mysql -u root -p
```

Then paste the entire contents of:
```
database/hotel_db.sql
```

Or run it directly:
```
mysql -u root -p < database/hotel_db.sql
```

This will create the `hotel_management` database with all tables and sample data.

---

### STEP 3 — Download MySQL Connector JAR
Download from: https://dev.mysql.com/downloads/connector/j/
- Choose "Platform Independent" → download the ZIP
- Extract and get: `mysql-connector-j-8.0.33.jar`
- Place this file inside the project's `lib/` folder:
  ```
  HotelManagementSystem/
      lib/
          mysql-connector-j-8.0.33.jar   ← place here
  ```

---

### STEP 4 — Configure Database Password
Open this file:
```
src/hotel/util/DBConnection.java
```

Find this line:
```java
private static final String PASSWORD = ""; // Change to your MySQL password
```

Change it to your MySQL root password:
```java
private static final String PASSWORD = "your_mysql_password_here";
```

---

### STEP 5 — Open in NetBeans
1. Open NetBeans IDE
2. Go to **File → Open Project**
3. Browse to the `HotelManagementSystem` folder
4. Click **Open Project**

---

### STEP 6 — Add MySQL JAR to Project
In NetBeans:
1. Right-click on **Libraries** in the project tree
2. Click **Add JAR/Folder**
3. Navigate to `lib/mysql-connector-j-8.0.33.jar`
4. Click **Open / Add**

---

### STEP 7 — Run the Project
1. Right-click the project → **Clean and Build**
2. Press **F6** or click **Run Project**
3. The Login screen will appear!

---

## 🔑 DEFAULT LOGIN

| Field | Value |
|---|---|
| Username | `admin` |
| Password | `admin123` |
| Role | Administrator |

You can also click **"Don't have an account? Sign Up"** to create a new account.

---

## 📁 PROJECT STRUCTURE

```
HotelManagementSystem/
├── src/
│   └── hotel/
│       ├── Main.java                  ← Entry point
│       ├── model/
│       │   ├── User.java
│       │   ├── Room.java
│       │   ├── Guest.java
│       │   └── Booking.java
│       ├── dao/
│       │   ├── UserDAO.java
│       │   ├── RoomDAO.java
│       │   ├── GuestDAO.java
│       │   └── BookingDAO.java
│       ├── ui/
│       │   ├── LoginFrame.java        ← Login page
│       │   ├── SignupFrame.java       ← Registration
│       │   ├── MainFrame.java         ← Main window + sidebar
│       │   ├── DashboardPanel.java
│       │   ├── RoomsPanel.java
│       │   ├── GuestsPanel.java
│       │   ├── BookingsPanel.java
│       │   ├── ServicesPanel.java
│       │   ├── HousekeepingPanel.java
│       │   ├── StaffPanel.java
│       │   ├── ReportsPanel.java
│       │   └── SettingsPanel.java
│       └── util/
│           ├── DBConnection.java      ← DB config (edit password here)
│           └── UITheme.java           ← Colors, fonts, buttons
├── database/
│   └── hotel_db.sql                   ← Run this first!
├── lib/
│   └── mysql-connector-j-8.0.33.jar  ← Add this JAR
├── nbproject/
│   ├── project.xml
│   └── project.properties
└── manifest.mf
```

---

## 🎨 UI COLOR THEME

| Color | Usage |
|---|---|
| Deep Navy `#0F172A` | Sidebar, headers |
| Gold `#D4AF37` | Accent, buttons, active nav |
| Slate `#F1F5F9` | Main background |
| White | Cards, panels |

---

## ⚠ TROUBLESHOOTING

**"Communications link failure"**
→ MySQL is not running. Start MySQL service.

**"Access denied for user 'root'"**
→ Wrong password in DBConnection.java

**"No suitable driver found"**
→ MySQL connector JAR not added to libraries

**Tables not found**
→ Run hotel_db.sql in MySQL first

---

## 📞 SUPPORT

If you get errors, check:
1. MySQL is running
2. Password is correct in DBConnection.java
3. JAR file is in the lib/ folder and added to NetBeans Libraries
4. hotel_db.sql was executed successfully

---

*Grand Palace Hotel Management System — Complete Java + MySQL Project*
