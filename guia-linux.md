# Semana 01 - Linux

**Primeros comandos de Linux | Clase 02 de la Semana 01 | Módulo IV: Infraestructura de TI**

## Identificación
- Código de estudiante: UCPS_Mod04_2026_JSZ
- Usuario de GitHub: JSZ-code
- Entorno utilizado (WSL2 Ubuntu u otro): Ubuntu 24.04.5 LTS sobre WSL2.
- Estado (Ejecutado / Pendiente de ejecución): Ejecutado.
- Ruta real de mi carpeta de práctica: /home/jsz_linux/ucps-s01-clase02

## Registro de ejecución
Reemplacé los campos de la plantilla con los resultados obtenidos durante mi práctica del 30/12/2026.

### Ubicación y navegación
```text
Comando:
cd ~/ucps-s01-clase02
pwd
cd docs
pwd
ls
cd ..
pwd
cd respaldo
pwd
ls
cd ..
pwd

Salida real:
/home/jsz_linux/ucps-s01-clase02
/home/jsz_linux/ucps-s01-clase02/docs
/home/jsz_linux/ucps-s01-clase02
/home/jsz_linux/ucps-s01-clase02/respaldo
/home/jsz_linux/ucps-s01-clase02
```

Antes de ejecutar los comandos esperaba desplazarme entre los
directorios y comprobar mi ubicación. Utilicé cd para cambiar
de directorio, pwd para conocer la ruta actual y ls para listar
su contenido. Comprobé que ambos subdirectorios estaban
inicialmente vacíos.

### Creación de directorios
```text
Comandos:
mkdir ucps-s01-clase02
cd ucps-s01-clase02
pwd
mkdir docs respaldo
ls

Salida de ls en la carpeta principal:
docs  respaldo
```

Esperaba crear una carpeta principal con dos subdirectorios.
Utilicé mkdir porque permite crear directorios y ls para
comprobar que se habían creado correctamente.

### Copia de archivos
```text
Comandos:
cd ~/ucps-s01-clase02
cp ~/ucps-material-semana1/caso.txt docs/
ls docs
cp docs/caso.txt respaldo/
ls respaldo
ls -l docs respaldo
cat respaldo/caso.txt
mv -i respaldo/caso.txt respaldo/caso-copia.txt
ls respaldo

Salida de ls docs:
caso.txt

Salida de ls respaldo:
caso-copia.txt
```

Antes de ejecutar cp esperaba obtener una copia del archivo
sin eliminar el original. Después generé un respaldo y utilicé
mv para ajustar su nombre al solicitado en la guía.

El archivo contiene el siguiente caso:

> Bodega El Barrio: dos cajas y una PC de administración usan archivos e inventario mediante un servidor y un router

Comprobé que los archivos tenían 116 bytes y que su contenido
era idéntico mediante sha256sum.

## Reto individual
- Comando que propuse: `cp -i docs/caso.txt respaldo/segundo-caso.txt`
- Resultado observado: Se creó segundo-caso.txt dentro de respaldo. Al ejecutar ls respaldo aparecieron caso-copia.txt y segundo-caso.txt. Los tres archivos tenían 116 bytes y sus hashes SHA-256 coincidieron.
- ¿Por qué sigue el original en docs?: Porque cp crea una copia del archivo de origen en otra ubicación, sin eliminar ni trasladar el archivo original.

Como comprobación adicional utilicé:

```bash
ls docs
ls respaldo
ls -l docs respaldo
sha256sum docs/caso.txt respaldo/*.txt
```

La estructura final obtenida fue:

```text
ucps-s01-clase02/
├── docs/
│   └── caso.txt
└── respaldo/
    ├── caso-copia.txt
    └── segundo-caso.txt
```

## Cierre
- Diferencia entre mkdir y cp: mkdir permite crear directorios, mientras que cp permite copiar archivos y, con las opciones correspondientes, directorios.
- Cómo confirmé el archivo y el commit en GitHub: Utilicé git push, git fetch y git log para comprobar la publicación. En la primera publicación confirmé el commit f587179, pero observé que el archivo todavía era la plantilla vacía. Por ello preparé esta corrección con los resultados reales de mi práctica.
- Una duda: ¿Cómo puedo automatizar la verificación de varios archivos de respaldo mediante un manifiesto de hashes SHA-256?
- Si quedó pendiente, error o dificultad concreta: Inicialmente no tenía una distribución Linux instalada. Instalé Ubuntu mediante WSL2. También tuve dificultades con la autenticación HTTPS de GitHub, que solucioné utilizando GitHub CLI. Durante la creación de caso.txt observé que el texto estaba duplicado; lo corregí con printf y comprobé mediante wc -l que solo tenía una línea. Finalmente completé la navegación, copia y respaldo sin errores pendientes en la práctica.

Repositorio académico:
https://github.com/JSZ-code/UCPS-INFRAESTRUCTURA-TI

Enlace de la bitácora:
https://github.com/JSZ-code/UCPS-INFRAESTRUCTURA-TI/blob/main/guia-linux.md
