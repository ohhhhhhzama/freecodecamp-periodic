#!/bin/bash

PSQL="psql -X --username=freecodecamp --dbname=periodic_table -t --no-align -c"

# Check is user enter the argument

if [[ -z $1 ]]
then
  echo "Please provide an element as an argument."
else
  # If the argument is number
  if [[ $1 =~ ^[0-9]+$ ]]
  then
    RES=$($PSQL "SELECT atomic_number, name, symbol, atomic_mass, melting_point_celsius, boiling_point_celsius, types.type FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE atomic_number=$1")
  
  # If the argument is symbol
  elif [[ $(echo -n $1 | wc -m ) -le 2 ]]
  then
    RES=$($PSQL "SELECT atomic_number, name, symbol, atomic_mass, melting_point_celsius, boiling_point_celsius, types.type FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE symbol='$1'")
  
  # If the argument is name
  else
    RES=$($PSQL "SELECT atomic_number, name, symbol, atomic_mass, melting_point_celsius, boiling_point_celsius, types.type FROM elements JOIN properties USING(atomic_number) JOIN types USING(type_id) WHERE name='$1'")
  fi
  
  # Invalid argument
  if [[ -z $RES ]]
  then
    echo "I could not find that element in the database."
  
  # Valid argument
  else
    echo $RES | while IFS="|" read NUMBER NAME SYMBOL MASS MELT BOIL TYPE
    do
      echo "The element with atomic number $NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $MASS amu. $NAME has a melting point of $MELT celsius and a boiling point of $BOIL celsius."
    done
  fi


fi