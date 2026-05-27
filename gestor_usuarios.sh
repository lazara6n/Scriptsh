#!/bin/bash

while true; do

opcion=$(zenity --list \
  --title="Gestor de Usuarios" \
  --column="Opciones" \
  "Crear usuario" \
  "Borrar usuario" \
  "Crear grupo" \
  "Agregar usuario a grupo" \
  "Salir" \
  --height=300 --width=300)

case $opcion in

"Crear usuario")
    usuario=$(zenity --entry \
      --title="Crear usuario" \
      --text="Ingrese el nombre del usuario:")

    if [ -n "$usuario" ]; then
        sudo useradd -m "$usuario"

        if [ $? -eq 0 ]; then
            zenity --info --text="Usuario creado correctamente"
            sudo passwd "$usuario"
        else
            zenity --error --text="Error al crear el usuario"
        fi
    else
        zenity --error --text="Nombre inválido"
    fi
;;

"Borrar usuario")
    usuario=$(zenity --entry \
      --title="Borrar usuario" \
      --text="Ingrese el usuario a eliminar:")

    if [ -n "$usuario" ]; then
        zenity --question \
          --text="¿Seguro que querés borrar el usuario $usuario?"

        if [ $? -eq 0 ]; then
            sudo userdel -r "$usuario"

            if [ $? -eq 0 ]; then
                zenity --info --text="Usuario eliminado"
            else
                zenity --error --text="Error al eliminar el usuario"
            fi
        fi
    else
        zenity --error --text="Nombre inválido"
    fi
;;

"Crear grupo")
    grupo=$(zenity --entry \
      --title="Crear grupo" \
      --text="Ingrese el nombre del grupo:")

    if [ -n "$grupo" ]; then
        sudo groupadd "$grupo"

        if [ $? -eq 0 ]; then
            zenity --info --text="Grupo creado correctamente"
        else
            zenity --error --text="Error al crear el grupo"
        fi
    else
        zenity --error --text="Nombre inválido"
    fi
;;

"Agregar usuario a grupo")
    usuario=$(zenity --entry \
      --title="Agregar usuario a grupo" \
      --text="Ingrese el usuario:")

    grupo=$(zenity --entry \
      --title="Agregar usuario a grupo" \
      --text="Ingrese el grupo:")

    if [ -n "$usuario" ] && [ -n "$grupo" ]; then
        sudo usermod -aG "$grupo" "$usuario"

        if [ $? -eq 0 ]; then
            zenity --info --text="Usuario agregado al grupo"
        else
            zenity --error --text="Error al agregar el usuario al grupo"
        fi
    else
        zenity --error --text="Datos inválidos"
    fi
;;

"Salir")
    zenity --question --text="¿Querés salir?"

    if [ $? -eq 0 ]; then
        exit 0
    fi
;;

*)
    exit 0
;;

esac

done
