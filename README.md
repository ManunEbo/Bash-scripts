<h1>Bash scripts examples</h1>

<h3>project introduction</h3>

<p>
This project looks at various tasks that can be accomplished using bash scripting.<br>
Most of the examples are taken from the course exercises of <a href="https://www.udemy.com/course/mastering-linux/">Mastering Linux: The Comprehensive Guide</a>.<br>
The database backup script, <a href="https://github.com/ManunEbo/Bash-scripts/blob/master/Scripts/db-backup-script.sh">db-backup-script.sh</a>, is one I use to backup my personal database.
</p>

<h3>Bash Scripts:</h3>
<ol>
<li>
<a href="https://github.com/ManunEbo/Bash-scripts/blob/master/Scripts/bulk-image-downloader.sh">bulk-image-downloader.sh</a>
<p>
This script loops through using a counter and downloads images using curl from a specified url.<br>
The script breaks out of the loop when the number of "notfound" images reaches 10.
</p>

```
curl --fail "${url/\%\%/$counter}" -o "image-${counter}.jpg"
```

</li>

<li>
<a href="https://github.com/ManunEbo/Bash-scripts/blob/master/Scripts/city-weather.sh">city-weather.sh</a>

<p>
This script prompts the user for a City name and then sends a request to a weather API<br>
to fetch the current temperature in degrees Celsius.<br>
The temperature is then converted to Fahrenheit.<br>
Both temperatures are then displayed back to the user.
</p>

```
curl 'https://downloads.codingcoursestv.eu/055%20-%20bash/api/api.php' -G --data-urlencode "city=${city}" -o "${city_no_blanks}_data.json" -L -s
```

</li>

<li>
<a href="https://github.com/ManunEbo/Bash-scripts/blob/master/Scripts/db-backup-script.sh">db-backup-script.sh</a>

<p>
This script takes a backup of the database. It pulls in database credentials from environment variables.<br>
Then finally removes backups older than 15 days.
</p>

```
mysqldump -u$DB_USER_1 -p$DB_PASSWORD_1 $DB_NAME_1 > ${BACKUP_DIR_1}${DB_NAME_1}-${BACK_UP_1}-${TIMESTAMP}.sql
find $BACKUP_DIR -type f -name "*.sql" -mtime +15 -exec rm {} \;
```

</li>

<li>
<a href="https://github.com/ManunEbo/Bash-scripts/blob/master/Scripts/dialog-input-box.sh">dialog-input-box.sh</a>
<p>
This script prompts the user for a name using a dialog box.<br>
The name is then appended to a text file and the user is<br>
presented options to either enter the next name or quit.<br>
Finally, the text file is printed on screen.
</p>

```
name=$(dialog --keep-tite --title 'Important input' --backtitle 'Course signup'  --inputbox 'Please enter the name: ' 0 0 2>&1 >/dev/tty)
```

<p>
Note, dialog has to be pre-installed for this to work
</p>

```
sudo apt-get update && sudo apt-get install dialog
or
dnf install dialog
```

</li>

<li>
<a href="https://github.com/ManunEbo/Bash-scripts/blob/master/Scripts/directory-monitor.sh">directory-monitor.sh</a>

<p>
This script allows us to easily monitor the size of directories
The directories are passed in as arguments to the script
Then for each of those directories, we want to:
<ul>
<li>
Calculate the total size of the directory (with the du program)
</li>
<li>
Then, check if this size is above a defined threshold (5 megabytes)
</li>

<li>
If this is the case, we want to print out the size of this directory
</li>
</ul>
</p>

```
read -r size rest < <(du -sm "${folder}")
```

<p>
Invoking the script with arguments:
</p>

```
./directory-monitoring.sh -d Krausen-and-Maentz -d iptables-terraform -d Practice
```

</li>

<li>
<a href="https://github.com/ManunEbo/Bash-scripts/blob/master/Scripts/download-file.sh">download-file.sh</a>
<p>
This script downloads and analyzes an eBook and outputs the finding on screen.<br>
The tasks include:<br>
<ul>
<li>
Downloads eBook file - but only when needed!<br>
i.e. if the file doesn't exist in a specified directory
</li>

<li>
And then, calculates how many lines contain the word "love" atleast 1 time<br>
<tab> i. It should print error messages to stderr<br>
<tab> ii. Example of printing to stderr<br>

```
echo 'I am an error message' >&2
```

<tab> iii. It should exit with the correct exit code on error<br>
i.e. if an error occurs then a non-zero exit code should be set<br>
This can be done with a file that sets an exit code
</li>

</ul>
</p>

```
curl https://downloads.codingcoursestv.eu/055%20-%20bash/if/romeo.txt -o romeo.txt -s
```

</li>

<li>
<a href="https://github.com/ManunEbo/Bash-scripts/blob/master/Scripts/image-thumbnail-processor.sh">image-thumbnail-processor.sh</a>

<p>
This script processes all images in a directory:<br>
Checks if a thumbnail already exists, If it does, skip generating a new thumbnail<br>
check, if it needs to generate a thumbnail at all<br>
(meaning that width / height of the image is greater than 100 pixels)<br>
Only then, a thumbnail should be generated.
</p>

```
width=$(identify -format '%w' "${filename}")
height=$(identify -format '%h' "${filename}")

convert "${filename}" -resize 100x100 "${thumbnail_filename}"
```

</li>

<li>
<a href="https://github.com/ManunEbo/Bash-scripts/blob/master/Scripts/trivia-quiz.sh">trivia-quiz.sh</a>
<p>
This script creates a function load_question<br>
When invoked, load_question should load the trivia.json file,<br>
determine how many questions are in it, and provide a random question<br>
Example:<br>
<strong>What did the first moving picture depict?</strong>
<ul>
<li>
	A galloping horse  (correct response)
</li>
<li>
	A woman in a dress
</li>
<li>
	A man walking
</li>
<li>
	A crackling fire
</li>
</ul>

Note jq must be installed prior to running the script

```
sudo apt-get update && sudo apt-get install jq
```

</p>

</li>

</ol>






