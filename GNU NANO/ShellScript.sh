crear fixer (nano abc.sh)

#!/bin/bash

arxiu="script.sh"

if [ -f "$arxiu" ]; then
    echo "El fitxer $arxiu existeix"
else
    echo "El fitxer $arxiu no existeix"
fi


BUCLES

for i in {1..5}
do
    echo "$i"
    
chmod +x contador.sh (permisos per executar)
./contador.sh


FUNCIONS

read -p "Indica el teu nom" nom

saludar(){
    if [ $# -lt 2 ]; then
        echo "ERROR: es necesiten 2 parametres"
        returt 1
    fi
    echo "Hola, $1, tens $2 anys"
}

saludar "$nom"


read -p "Indica el teu nom" nom

saludar(){
    if [ $# -eq 2 ]; then
        echo "Hola, $1, tens $2 anys"
        #return 1
    else
    	echo "Has de posar 2 paràmetres"
    fi
}

saludar "$nom" 50


PARELL IMPAR

read -p "Digues un numero: " num

es_par(){
    if [ $(($1 % 2)) -eq 0]; then
    	return 0
    else
    	return 1
    fi
}

es_par "$num"

if [ $? -eq 0 ]; then
   echo "Es par"
else

SUMAR

sumar() {
    suma=$(( $1 + $2))
    echo "$suma"
}

function = ${sumar 5 2}
echo "La suma es $function"


VARIABLES LOCALS I GLOBALS

exemple_local (){
    local missatge = "Soc una variable local"
    echo "$missatge"
}

missatge="Soc una variable global¨
example_local
echo "$missatge"

   echo "Es senar"
fi


MENU

mostrar_menu() {
    echo "1) Mostrar data"
    echo "2) Mostrar usuari"
    echo "3) Sortir"
}

mostrar_menu
read -p "Opció: " opcio

case $opcio in
    1) date ;;
    2) whoami ;;
    3) echo "Sortint..." ;;
    *) echo "Opció incorrecte" ;;
esac


CHECKS

error () {
    echo "ERROR. $1"
    exit 1
}

info () {
   echo "[INFO] $1"
}

info "Script iniciat"
read -p "Digues el fitxer: " fitxer

[ -f "$fitxer"] || error "$fitxer no existeix"
info "Tot correcte" 

EXERCICI 1

fitxer = "info.txt"

echo "Aqui tens informació de la data d'avui" > $fitxer
echo "" >> $fitxer

date >> $fitxer

fer: (cat info.txt) per veure el contigut de l'arxiu

INFORME TXT

#!/bin/bash


