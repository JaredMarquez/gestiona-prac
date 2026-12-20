#!/bin/bash

# Jared Alejandro Marquez Muñoz Grado

asig=$1
origen=$2
destino=$3
informe=$4

fecha_hora=`date +'%Y-%m-%d %H:%M:%S'`

if [ ! -d $origen ] ; then
  echo "$fecha_hora Error: El directorio origen $origen no existe para $asig" >> $informe ; exit 1
fi

if [ ! -d $destino ] ; then
  mkdir -p $destino
fi

for dir_alumno in `ls $origen` ; do
  if [ -f $origen/$dir_alumno/prac.sh ] ; then
    cp $origen/$dir_alumno/prac.sh $destino/$dir_alumno.sh
  fi
done

echo "$fecha_hora Correcto: Recogida automática de $asig completada" >> $informe
