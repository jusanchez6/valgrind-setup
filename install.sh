#!/bin/bash

echo "Iniciando instalción"

sudo -v
echo "Actualizando paquetes"
sudo apt-get update

echo "Instalando herramientas y paquetes necesarios..."
sudo apt-get install -y build-essential
sudo apt-get install -y valgrind
sudo apt-get install -y kcachegrind
# sudo apt-get install -y dbus-x11
sudo apt-get install -y massif-visualizer


#echo "Iniciando servicio dbus..."
#sudo service dbus start

#echo "Configurando dbus..."
#eval $(dbus-launch)

# --- Compilar memoryleak.c ---
if [ -f "memoryleak.c" ]; then
    echo "Compilando memoryleak.c..."
    gcc -ggdb3 -O0 memoryleak.c -o mem
    echo "✅ Compilación completada. Ejecutable generado: ./mem"
else
    echo "⚠️  No se encontró memoryleak.c en este directorio. "
    echo "Coloca el archivo junto al script y vuelve a ejecutar."
fi

echo "Instalación y configuración completadas."
echo "Puedes ejecutar: kcachegrind o massif-visualizer"
