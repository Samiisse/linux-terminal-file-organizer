# let's build a Bash Script of what a real support analyst does
# 1 Check yesterday's log
# 2 Count how many ERROR, WARNING, and INFO messages
# 3 Move (archive) old logs to a folder

# STEP 1 : SETUP A PROJECT FOLDER / CREATE A FOLDER
# We will start by creating a folders and files
#bash
mkdir log_assignment
cd log_assignment
mkdir log_archive
#Explanation:
#log_assignment is your main project folder
#logs/ is where log files will go
#archive/ is where we’ll move old logs

# STEP 2 : CREATE SAMPLE LOG FILES
# Let’s create 3 fake log files with different dates
touch logs/app_2025-09-14.log
touch logs/app_2025-09-13.log
touch logs/app_2025-09-12.log

# open logs/app_2025-09-13.log
[2025-09-13 10:00:00] INFO - System started
[2025-09-13 11:00:00] WARNING - High memory usage
[2025-09-13 12:00:00] ERROR - Disk write failed
[2025-09-13 13:00:00] INFO - Job completed
[2025-09-13 14:00:00] ERROR - API connection failed

# STEP 3 : CREATE A LOG CHECK SCRIPT
# Your script will:
# 1 Read yesterday’s log file
# 2 Count how many times ERROR, WARNING, and INFO appear
# 3 Print a summary report

# let's create the script file; (inside the log_assignment folder)
touch daily_report.sh
nano daily_report.sh

#!/bin/bash

# Get yesterday's date in the same format as your log files
yesterday=$(date -d "yesterday" +%Y-%m-%d)

# Set log file name using that date
log_file="logs/app_$yesterday.log"

# Check if log file exists
if [ ! -f "$log_file" ]; then
    echo "Log file for $yesterday not found: $log_file"
    exit 1
fi

# Count log levels
info_count=$(grep -c "INFO" "$log_file")
warning_count=$(grep -c "WARNING" "$log_file")
error_count=$(grep -c "ERROR" "$log_file")

# Display the results
echo "📝 Daily Log Summary for $yesterday"
echo "INFO: $info_count"
echo "WARNING: $warning_count"
echo "ERROR: $error_count"

#This script:
#Finds the correct log file
#Counts how many INFO, WARNING, and ERROR messages are in it
#Prints the results clearly

#3. Save and Exit
#If you're in nano, press:
#Ctrl + O → Enter to save
#Ctrl + X to exit

#4. Make it executable:
chmod +x daily_report.sh

#5. Run your script!
./daily_report.sh
#you should see something like
📝 Daily Log Summary for 2025-09-13
INFO: 2
WARNING: 1
ERROR: 2

#🧠 Check Your Understanding
#Can you answer these in your own words?
#What does grep -c "ERROR" do?
#Why do we use $(date -d "yesterday" +%Y-%m-%d)?
#What happens if the log file for yesterday doesn’t exist?

#Step 4: Automatically Archive Old Log Files
#Objective:
#Simulate a scenario where you need to move log files older 
#than X days into an archive folder to keep the system clean

#Real Shell Script Task:
#You will write a shell script that:
#Looks inside a Logs/ directory
#Finds .log files older than 7 days
#Moves them to a subfolder called Logs/archive/
#Logs the action in a summary file (archived.log)

# 1. Folder Setup:
mkdir -p file_organizer_project/Logs/archive
cd file_organizer_project

#Create some dummy logs and change their timestamps to simulate age:
touch Logs/app_1.log
touch -d "10 days ago" Logs/app_2.log
touch -d "15 days ago" Logs/app_3.log
touch Logs/app_4.log

#2. Create the Archive Script
#Create a file called archive_logs.sh:
nano archive_logs.sh

#!/bin/bash

# Define paths
LOG_DIR="./Logs"
ARCHIVE_DIR="$LOG_DIR/archive"
SUMMARY_LOG="$ARCHIVE_DIR/archived.log"

# Create archive directory if it doesn't exist
mkdir -p "$ARCHIVE_DIR"

# Find and move log files older than 7 days
find "$LOG_DIR" -maxdepth 1 -name "*.log" -type f -mtime +7 | while read file; do
    filename=$(basename "$file")
    mv "$file" "$ARCHIVE_DIR/$filename"
    echo "$(date '+%Y-%m-%d %H:%M:%S') Archived: $filename" >> "$SUMMARY_LOG"
done

echo "✅ Old logs archived. Check $SUMMARY_LOG"

#3. Make It Executable & Run
chmod +x archive_logs.sh
./archive_logs.sh

#4. Check Results
ls Logs/archive/
cat Logs/archive/archived.log
#You should see app_2.log and app_3.log moved.

#Step 5: Simulate Automation Using Cron (Task Scheduler)
#In real Linux systems, cron is used to run scripts automatically on a schedule — daily, weekly, etc. For example:

#Automatically run the log archive script every night at 2 AM
#What Is Cron?
#It’s a job scheduler built into Unix/Linux.
#You create jobs using the crontab command
#Simulate a Cron Job
0 2 * * * /full/path/to/archive_logs.sh
#Cron breakdown
┌───────────── minute (0 - 59)
│ ┌───────────── hour (0 - 23)
│ │ ┌───────────── day of month (1 - 31)
│ │ │ ┌───────────── month (1 - 12)
│ │ │ │ ┌───────────── day of week (0 - 7)
│ │ │ │ │
│ │ │ │ │
│ │ │ │ │
* * * * *  command to run

#Practice Task
#Even if you can’t run real cron:
#Create a file called cron_job_simulation.txt
#Add this line to simulate your task:
0 2 * * * /home/yourusername/file_organizer_project/archive_logs.sh

#Bonus (If You Want to Test Cron for Real) On Linux
crontab -e
# Add your cron job line at the bottom

#check schedule jobs:
crontab -l

#Step 6: Turn Everything Into a Full Script with Help Menu
#Let’s now create one final script that:
#Takes commands from the user
#Has a --help flag
#Can:
#Setup project
#Archive old logs
#Show project structure

#Final Script: file_organizer.sh
#!/bin/bash

# Define directories
BASE_DIR="./file_organizer_project"
DOC_DIR="$BASE_DIR/Documents"
LOG_DIR="$BASE_DIR/Logs"
CFG_DIR="$BASE_DIR/Configs"
ARCHIVE_DIR="$LOG_DIR/archive"
SUMMARY_LOG="$ARCHIVE_DIR/archived.log"

# Help function
show_help() {
  echo "📂 Personal File Organizer"
  echo
  echo "Usage: ./file_organizer.sh [option]"
  echo
  echo "Options:"
  echo "  --setup         Create folder structure and sample files"
  echo "  --archive       Archive log files older than 7 days"
  echo "  --show          Show current project folder structure"
  echo "  --help          Display this help message"
  echo
}

# Setup function
setup_project() {
  mkdir -p "$DOC_DIR" "$LOG_DIR" "$CFG_DIR" "$ARCHIVE_DIR"

  echo "Welcome to my personal file organizer" > "$DOC_DIR/readme.txt"
  echo "Log started at: $(date)" > "$LOG_DIR/app_1.log"
  echo "APP_ENV=development" > "$CFG_DIR/app.cfg"

  echo "✅ Project setup complete."
}

# Archive function
archive_logs() {
  mkdir -p "$ARCHIVE_DIR"

  find "$LOG_DIR" -maxdepth 1 -name "*.log" -type f -mtime +7 | while read file; do
    filename=$(basename "$file")
    mv "$file" "$ARCHIVE_DIR/$filename"
    echo "$(date '+%Y-%m-%d %H:%M:%S') Archived: $filename" >> "$SUMMARY_LOG"
  done

  echo "✅ Archiving complete. See $SUMMARY_LOG"
}

# Show structure
show_structure() {
  echo "📂 Project Folder Structure:"
  ls -R "$BASE_DIR"
}

# Run based on argument
case "$1" in
  --setup) setup_project ;;
  --archive) archive_logs ;;
  --show) show_structure ;;
  --help | *) show_help ;;
esac

#Make Script Executable
chmod +x file_organizer.sh

#Test It
./file_organizer.sh --setup
./file_organizer.sh --archive
./file_organizer.sh --show
./file_organizer.sh --help

