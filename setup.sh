#!/bin/bash

# This script creates multiple users based on an array of usernames.
#
# Username array
usernames=("atanaka" "alee" "rpatel")

# create the users by looping through the array
for username in "${usernames[@]}" 
do
    sudo rm -rf "/home/$username"
    sudo userdel "$username"
    sudo useradd  -m "$username"
done

# create the directories for the users
sudo rm -rf /home/atanaka
sudo userdel atanaka
sudo useradd -m atanaka
sudo rm -rf /home/alee
sudo userdel alee
sudo useradd -m alee
sudo rm -rf /home/rpatel
sudo userdel rpatel
sudo useradd -m -m rpatel

#Creation of Directories for pathways of Homwework & Projects
sudo mkdir /home/atanaka/homework
sudo mkdir /home/atanaka/projects
sudo mkdir /home/alee/homework
sudo mkdir /home/alee/projects
sudo mkdir /home/rpatel/homework
sudo mkdir /home/rpatel/projects

touch /home/atanaka/homework/homework1
# Creation of hardlinks
ln /home/atanaka/homework/homework1 /home/alee/homework/homework1
# Creation Of Symbolic Links
ln -s /home/atanaka/homework/homework1 /home/rpatel/homework/homework1

cat /home/atanaka/homework/homework1 |
cat /home/alee/homework/homework1 |
cat /home/rpatel/homework/homework1 |
echo "My Answers" > /home/atanaka/homework/homework1





echo "Successfully created users"

