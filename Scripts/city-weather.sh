#! /bin/bash

# Lets read input from the user and assign it to a variable
echo -n "Which city do you want the weather for? "
read -r city

# Lets pass the input to the curl to retrieve the data for the city
# first lets strip any blank spaces from city name and pass it to a variable
city_no_blanks=$(echo "${city// /}")

# echo "city no blanks: ${city_no_blanks}"

curl 'https://downloads.codingcoursestv.eu/055%20-%20bash/api/api.php' -G --data-urlencode "city=${city}" -o "${city_no_blanks}_data.json" -L -s


# Lets check the retrieved data then parse it
echo "The weather for ${city} in celsius is: $(cat ./${city_no_blanks}_data.json | jq '.temperature') °C"


# Lets convert the celsius to Fahrenheit (c * 1.8)
cel_weather=$(cat ./${city_no_blanks}_data.json | jq '.temperature')
    
Fahr_weather=$(echo "scale=3; ${cel_weather} * 1.8 + 32" | bc)
echo "The weather in Farenheit is: ${Fahr_weather} °F"