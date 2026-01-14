#!/bin/bash
# Comprova si el fitxer existeix
arxiu="scriptInforme.sh"

fitxerExisteix(){ 
    if [ -f "$arxiu" ]; then 
        echo "El fitxer $arxiu existeix"

        read -p  "Que vols fer? Eliminar (E), Recrear (R) o Escriure al final (F)? " opcio
        case $opcio in 
        
        E|e ) rm $arxiu
                echo "Fitxer eliminat" ;;
        
        R|r ) echo "Anem a recrear el fitxer"
                echo "Nou fitxer creat amb la data: $(date)"> $arxiu ;;
        
        F|f ) echo "Escriu el contingut que vols afegir al final del fitxer:"
                read contingut
                echo "$contingut" >> $arxiu ;;
    
        * ) echo "No existeix l'opció" $opcio ;;
        
        esac

    else
        echo "El fitxer $arxiu no existeix"
    fi
}
menuEspec(){ #Menu, per veure les especificacions del pc
    read -p "Quina info vols veure? (1: Usuari Nom de l'equip i kernel, 2: Disc i memòria, 3: Informe complet) " opcioMenu
    
    case $opcioMenu in

    1 ) echo "Usuari: $(whoami)"
        echo "Nom PC: $(hostname)"
        echo "Kernel: $(uname -r)" ;;
    
    2 ) echo "Disc: $(df -h)"
        echo "RAM: $(free -h)" ;;
    
    3 ) echo "Informe complet: "
        echo "Usuari: $(whoami)"
        echo "Nom PC: $(hostname)"
        echo "Kernel: $(uname -r)"
        echo "Disc: $(df -h)"
        echo "RAM: $(free -h)" ;;

    * ) echo "No existeix l'opció" $opcioMenu ;;
    
    esac
}

formatFitxer(){ #Format del fitxer informe
    echo "Informe del sistema" > $arxiu
    echo "===================" >> $arxiu
    echo "" >> $arxiu
}

dataFixer(){ #Data i hora de generació del fitxer
    echo "Data i hora de generació del fitxer: $(date)" >> $arxiu
    echo "" >> $arxiu
}

missatgeFixerGenerat(){ #Missatge de fitxer generat
    echo "" >> $arxiu
    echo "Fitxer generat per l'usuari: $(whoami)" >> $arxiu
    echo "Fi de l'informe" >> $arxiu
}

fitxerExisteix
menuEspec
formatFitxer
dataFixer
missatgeFixerGenerat
