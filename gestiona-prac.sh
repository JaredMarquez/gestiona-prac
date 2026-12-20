#!/bin/bash

ruta="`pwd`/copia-prac.sh"
rinforme="`pwd`/informe-prac.log"

informe ()
{
 fecha_hora=`date +'%Y-%m-%d %H:%M:%S'`
 echo "$fecha_hora $1" >> $rinforme
}


recogida ()
{
  echo ""
  echo "--- --- --- --- --- --- ---" 
  echo "Menú 1 - Programar recogida de prácticas"
  echo ""
  echo -n "Asignatura cuyas prácticas desea recoger: "
  read asig
  echo -n "Ruta con las cuentas de los alumnos: "
  read origen
  echo -n "Ruta para almacenar las copias: "
  read destino
  echo ""
  echo "Se va a programar la recogida de las prácticas de $asig para mañana a las 8:00."
  echo "Origen: $origen."
  echo "Destino: $destino."
  echo ""
  echo -n "¿Está de acuerdo (s/n)? "
  read resp

  if [ "$resp" = "s" ] ; then
   if [ ! -d $origen ] ; then
    echo "Error el directorio origen no existe"
    informe "Error Option 1: el directorio origen $origen no existe"
    sleep 2

   else
    if [ ! -d $destino ] ; then
     mkdir -p $destino
    fi

    dia=`date -d tomorrow +%d`
    mes=`date -d tomorrow +%m`
    crontab -l > tempcron 2>/dev/null
    echo "0 8 $dia $mes * $ruta $asig $origen $destino $informe" >> tempcron
    crontab tempcron
    rm tempcron

    informe "Programada recogida de prácticas de $asig"
    echo "Recogida programada con éxito."
    sleep 2
   fi
  fi
}

empaquetar ()
{
  echo ""
  echo "--- --- --- --- --- --- ---"
  echo "Menu 2 - Empaquetar prácticas de la asignatura"
  echo ""
  echo -n "Asignatura cuyas prácticas se desea empaquetar: "
  read asig
  echo -n "Ruta absoluta del directorio de prácticas: "
  read destino

  echo ""
  echo "Se van a empaquetar las prácticas de la asignatura $asig presentes en el directorio $destino."
  echo -n "¿Está de acuerdo (s/n)? "
  read resp

  if [ "$resp" = "s" ] ; then
   if [ ! -d $destino ] ; then
    echo "Error: el directorio $destino no existe."
    informe "Error Opción 2: el directorio $destino no existe"
    sleep 2
   else
    fecha=`date +%y%m%d`
    fichero="$asig-$fecha.tgz"

    tar -czf $destino/$fichero $destino/*.sh 2>/dev/null

    informe "Empaquetado de prácticas de $asig en $fichero"
    echo "Prácticas empaquetadas correctamente en $destino/$fichero."
    sleep 2
   fi
  fi
}

tamano ()
{
  echo ""
  echo "--- --- --- --- --- --- ---"
  echo "Menu 3 - Obtener tamaño y fecha del fichero"
  echo ""
  echo -n "Asignatura sobre la que queremos información: "
  read asig

  buscar=`find /prac -name "$asig-*.tgz" 2>/dev/null | head -n 1`

  if [ -z "$buscar" ] ; then

   echo "No se ha encontrado el fichero empaquetado para $asig"
   informe "Error Opción 3: no se encontró el fichero empaquetado de $asig"
   sleep 2

  else

    tamano=`wc -c < $buscar`
    nombre=`basename $buscar`
    fecha=`echo $nombre | cut -d'-' -f2 | cut -d'.' -f1`

    echo "El fichero generado el día $fecha es $nombre y ocupa $tamano bytes."
    informe " Consulta de tamaño y fecha de fichero de $asig"

    echo -n "Pulsa Enter para continuar..."
    read pausa
  fi
}

cerrar ()
{
  echo "Finalizando programa..."
  informe " Cierre del script gestiona-prac.sh"
}

opcion=0

while [ $opcion -ne 4 ] ; do

 echo ""
 echo "ASO 26/27 - Práctica SCRIPT"
 echo "Jared Alejandro Marquez Muñoz Grado"
 echo ""
 echo "Gestión de prácticas"
 echo "--- --- --- --- --- --- ---"
 echo ""
 echo "Menú"
 echo " 1) Programar recogida de prácticas"
 echo " 2) Empaquetado de prácticas de una asignatura" 
 echo " 3) Ver tamaño y fecha del fichero de una asignatura" 
 echo " 4) Finalizar programa"
 echo "" 
 echo -n " Opción: " 
 read opcion

 if [ $opcion -eq 1 ] ; then

  recogida

 elif [ $opcion -eq 2 ] ; then 

  empaquetar

 elif [ $opcion -eq 3 ] ; then

  tamano

 elif [ $opcion -eq 4 ] ; then

  cerrar

 else

  echo "Opción no válida."
  sleep 1

 fi
done
