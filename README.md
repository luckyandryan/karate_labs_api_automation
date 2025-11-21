# DemoQA Bookstore UI Automation

API automation tests built using [Karate](https://github.com/karatelabs/karate) and Maven. 
Targets the **DemoQA Bookstore API** for testing user and book management workflows.


---

## 🤖 Tech Stack

```bash
Java 17 or higher
Maven 3.6+
Karate – API automation framework
JUnit - test execution and reporting
Apache HttpClient – underlying HTTP client used by Karate
```

---

## 🔧 Setup

1. 📥 **Clone the Repository**

   ```bash
   git clone https://github.com/luckyandryan/karate_labs_api_automation.git
   ```

2. ➡️ **Move to the project directory**

   ```bash
   cd karate_labs_api_automation
   ```

3. 📦 **Install Dependencies**
   ```bash
   mvn clean compile
   ```

---

## 🚀 Run Tests

Run all **UI tests**:

```bash
mvn test
```

---

## 📁 Project Structure

```bash
karate_labs_api_automation/
├── pom.xml
├── README.md
├── src
│   └── test
│       ├── java
│       │   └── examples
│       │       └── DemoqaTest.java # Java test runners
│       └── resources
│           ├── features
│           │   ├── helpers
│           │   │   └── generate-user.feature # Helper
│           │   └── demoqa-bookstore.feature # Karate feature files
│           └── karate-config.js # Global configuration
```
