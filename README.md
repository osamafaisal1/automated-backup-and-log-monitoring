# Project Name: Automated Backup and Log Monitoring using Shell Script

This project automates system backup and log monitoring tasks on a Linux server using Bash scripting.  
It helps system administrators save time, ensure data safety, and detect unusual system activity efficiently.

Goal: Automatically back up website files and logs from a Linux server every day using a shell script and cron job.
Bonus: Upload backup to AWS S3 for cloud storage.

## 🚀 Features
- Automated directory backup (compressed & timestamped)
- Log file monitoring for errors or warnings
- Email/alert notification setup (optional)
- Cron job integration for scheduling

## 🛠️ Tools & Technologies

• ⚙️ Tools & Technologies
• 🐧 Linux (Ubuntu or CentOS)
• 🧠 Bash / Shell Script
• ⏰ Cron Job (for scheduling)
• ☁️ AWS CLI (optional, to push backup to S3)
• 📂 Tar & Gzip (for file compression)

🧩 Project Workflow
User → Shell Script → Tar Backup → Store Locally → Upload to S3 → Cron Schedule → Email / Log Monitoring

🪜 Step-by-Step Implementation
🧰 Step 1: Setup Your Environment

Run on either:
AWS EC2 (Ubuntu t2.micro – Free Tier)
OR your local VirtualBox/Linux VM

Update your system:
sudo apt update -y && sudo apt upgrade -y

Create folders for your project:
mkdir -p ~/linux-backup-project/backups
cd ~/linux-backup-project

🧾 Step 2: Create Sample Data Folder
Simulate a website or app directory:
sudo mkdir -p /var/www/html
echo "Welcome to My Demo Site - $(date)" > /var/www/html/index.html

🧠 Step 3: Create the Backup Script
Create a new script:
nano backup_script.sh
Paste this code inside -- #code in the backup_script folder

🧾 Step 4: Test Your Script
Run once manually:
./backup_script.sh

Check the backup:
ls -lh backups/

View the log:
cat backup.log

☁️ Step 5 (Optional): Configure AWS CLI for S3
If you want cloud backup too:
sudo apt install awscli -y
aws configure
Enter:
AWS Access Key ID: <your key>
AWS Secret Access Key: <your secret>
Default region: ap-south-1
Default output: json

Create an S3 bucket:
aws s3 mb s3://my-linux-backup-bucket
Now every backup will upload to that bucket automatically 🎯

⏰ Step 6: Schedule with Cron Job
Open crontab:
crontab -e
Add this line:
0 2 * * * /home/ubuntu/linux-backup-project/backup_script.sh

📅 This means: run daily at 2 AM
Check cron logs:
grep CRON /var/log/syslog

📊 Step 7: Verify & Monitor Logs
Open backup log file:
cat ~/linux-backup-project/backup.log
You’ll see daily entries with timestamps for each backup operation.

## 📸 Output Example
- Backup files generated with date and time stamps  
- Log alerts displayed on terminal or saved to a file

## 🧑‍💻 Author
**Osama Faisal**  
Cloud & DevOps Engineer Intern  
[LinkedIn Profile](https://www.linkedin.com/in/i-am-osama-faisal/)
