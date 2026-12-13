#!/bin/bash

# Section 4.3: Permissions and User/Group Management

PROJECT_DIR="$HOME/lab_project"

echo "===================================="
echo "   PERMISSIONS AND USER/GROUP"
echo "===================================="

# 1. Prepare the project and test files (everything stays inside permissions_test)

mkdir -p "$PROJECT_DIR"/{permissions_test/test_dir,reports}
cd "$PROJECT_DIR" || exit 1

[ -f permissions_test/notes.txt ] || cat > permissions_test/notes.txt << 'EOF'
This is a test file for chmod.
EOF

[ -f permissions_test/run.sh ] || cat > permissions_test/run.sh << 'EOF'
#!/bin/bash
echo "The script is running!"
EOF

# Start from a known state
chmod 644 permissions_test/notes.txt permissions_test/run.sh
chmod 755 permissions_test/test_dir


# 2. Starting permissions

echo "--- Starting permissions ---" > reports/permissions_report.txt
ls -l permissions_test/notes.txt permissions_test/run.sh >> reports/permissions_report.txt 2>&1
ls -ld permissions_test/test_dir >> reports/permissions_report.txt 2>&1


# 2.1 Meaning of permissions (owner, group, others)

echo "--- Meaning of permissions ---" >> reports/permissions_report.txt
cat >> reports/permissions_report.txt << 'EOF'
Permissions are shown as 3 groups of 3 letters: owner, group, others.
r (4) = read    : file -> read content      | directory -> list its files
w (2) = write   : file -> modify content    | directory -> add/delete files
x (1) = execute : file -> run it as program | directory -> enter it (cd)
Example: -rw-r--r-- = owner can read/write, group and others can only read.
EOF


# 3. chmod with numbers

echo "--- notes.txt: only the owner can read and write ---" >> reports/permissions_report.txt
chmod 600 permissions_test/notes.txt >> reports/permissions_report.txt 2>&1
ls -l permissions_test/notes.txt >> reports/permissions_report.txt 2>&1

echo "--- notes.txt: owner reads and writes, others only read ---" >> reports/permissions_report.txt
chmod 644 permissions_test/notes.txt >> reports/permissions_report.txt 2>&1
ls -l permissions_test/notes.txt >> reports/permissions_report.txt 2>&1

echo "--- test_dir: only the owner has access ---" >> reports/permissions_report.txt
chmod 700 permissions_test/test_dir >> reports/permissions_report.txt 2>&1
ls -ld permissions_test/test_dir >> reports/permissions_report.txt 2>&1


# 4. chmod with letters

echo "--- Run without execute permission ---" >> reports/permissions_report.txt
./permissions_test/run.sh >> reports/permissions_report.txt 2>&1

echo "--- Give owner execute permission and run ---" >> reports/permissions_report.txt
chmod u+x permissions_test/run.sh
ls -l permissions_test/run.sh >> reports/permissions_report.txt
./permissions_test/run.sh >> reports/permissions_report.txt 2>&1

echo "--- Give group write permission ---" >> reports/permissions_report.txt
chmod g+w permissions_test/notes.txt
ls -l permissions_test/notes.txt >> reports/permissions_report.txt

echo "--- Remove others read permission ---" >> reports/permissions_report.txt
chmod o-r permissions_test/notes.txt
ls -l permissions_test/notes.txt >> reports/permissions_report.txt


# 5. User and group information

echo "--- The user you are logged in as ---" >> reports/permissions_report.txt
whoami >> reports/permissions_report.txt 2>&1

echo "--- Your user number, main group and all groups ---" >> reports/permissions_report.txt
id >> reports/permissions_report.txt 2>&1

echo "--- The groups you belong to ---" >> reports/permissions_report.txt
groups >> reports/permissions_report.txt 2>&1

echo "--- Owner and group of the test files ---" >> reports/permissions_report.txt
ls -l permissions_test >> reports/permissions_report.txt 2>&1


# 6. User and group administration

echo "--- Create group and user ---" >> reports/permissions_report.txt
sudo groupadd labtestgroup
sudo useradd -M -s /bin/false labtestuser
sudo usermod -aG labtestgroup labtestuser
id labtestuser >> reports/permissions_report.txt

echo "--- Change file owner and group ---" >> reports/permissions_report.txt
touch permissions_test/owner_test.txt
sudo chown labtestuser:labtestgroup permissions_test/owner_test.txt
ls -l permissions_test/owner_test.txt >> reports/permissions_report.txt

echo "--- Delete test file, user and group ---" >> reports/permissions_report.txt
rm permissions_test/owner_test.txt
sudo userdel labtestuser
sudo groupdel labtestgroup

# 7. Show the report

cat reports/permissions_report.txt
