# Robot framework + Selenium Tests
- Test cases based on document and test cases that adapted for [personal project]("https://github.com/ISE-S46/CSV-lens")

## Project Structure
```
/root
│

├─ /keywords                                        # รวม Robot Framework Keywords แยกตามประเภทงาน
│   │
│   ├─ /common                                      # คีย์เวิร์ดกลางใช้ร่วมกันทุกประเภท
│   │   ├─ common_personalProject.resource          # keywords for personal project test cases
│   │   └─ common.resource                          # key word for document test cases
│   │
│   └─ /ui
│       └─ /features                            # Feature test ของ Web
│           ├─ login.resource                   # Feature login for document test cases
│           └─ loginPersonalProject.resource    # Feature login for personal project test cases
│
├─ /resources
│   └─ import.resource            # ตัวรวม resources สำหรับโหลดใน test cases
│
├─ /testcases                     # Test case หลักของระบบ
│   ├─ browser_Test.robot         # Document test cases relate to browser
│   ├─ example_Test.robot         # Document test case not relate to browser
│   └─ /personalProject
│       └─ login_Test.robot       # Test login for personal project
|
├─ /results                       # Results from running test cases
│
├─ .gitignore                     # Git ignore rules
├─ index1.html                    # simple web for document test cases
├─ README.md                      # เอกสารหลักของโปรเจกต์
└─ requirements.txt               # Python dependencies
```

## Installation
### Python venv setup
```bash
python -m venv Robot
Robot\Scripts\Activate
```
### Install packages
```bash
pip install -r requirements.txt
```

### Run every tests
```
robot --outputdir results .
```