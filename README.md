# Lottery Plus - Automation Tests

This project contains **UI** automation test scripts for the *Lottery Plus* system.  
It is built with **Robot Framework** + **Python**, using `SeleniumLibrary`.

---

## 📂 Project Structure
lottery_plus/
├── keywords/
│ ├── default_keywords.robot # Common reusable keywords
│ └── login_keywords.robot # Keywords specific to login flow
├── test_cases/
│ ├── 01-launch_webpage.robot # Test: Launch webpage
│ ├── 02-log_with_valid_email_and_password.robot # Test: Login with valid credentials
│ └── 03-log_with_qr_code.robot # Test: Login with QR code
├── variables/
│ └── setting.py # Variables (e.g., base URL, credentials)
└── README.md
