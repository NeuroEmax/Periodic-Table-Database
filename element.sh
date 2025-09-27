#!/bin/bash

PSQL="psql -U freecodecamp --dbname=periodic_table -t -A -c"

ELEMENT_DETAILS () {
  if [[ -z $1 ]]; then
    echo "Please provide an element as an argument."
    read INPUT
  else INPUT=$1
  fi
  ELEMENT="$(
              $PSQL "SELECT e.atomic_number, 
                      e.name, e.symbol, p.atomic_mass, 
                      p.melting_point_celsius, 
                      p.boiling_point_celsius,
                      t.type 
                    FROM elements AS e JOIN properties AS p 
                    USING(atomic_number) 
                    JOIN types AS t
                    USING(type_id)
                    WHERE '$INPUT' IN (e.atomic_number::TEXT, e.name::TEXT, e.symbol::TEXT)"
            )"
  if [[ -z $ELEMENT ]]; then
    echo "I could not find that element in the database."
  else
    echo $ELEMENT | while IFS="|" read ATOMIC_NUMBER NAME SYMBOL ATOMIC_MASS MELTING_POINT BOILING_POINT TYPE; do
                      echo "The element with atomic number $ATOMIC_NUMBER is $NAME ($SYMBOL). It's a $TYPE, with a mass of $ATOMIC_MASS amu. $NAME has a melting point of $MELTING_POINT celsius and a boiling point of $BOILING_POINT celsius." 
                    done
}
ELEMENT_DETAILS $1