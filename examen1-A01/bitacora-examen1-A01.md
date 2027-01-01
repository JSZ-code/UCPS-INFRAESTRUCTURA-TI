# UCPS - Infraestructura de TI
## Semana 05 - Examen 1
### Caso Compucenter

- Identificador de estudiante: A01
- Fecha de ejecución: 01/01/2027
- Sistema operativo: Ubuntu 24.04 mediante WSL
- Usuario Linux: jsz-lnx
- Hostname: JSZ-LNX

---

## 1. Preparación del espacio de trabajo

### Predicción

Espero crear un espacio independiente dentro del repositorio
del curso, sin afectar los trabajos anteriores.

### Comandos y justificación

```bash
git clone https://github.com/JSZ-code/UCPS-INFRAESTRUCTURA-TI.git
cd ~/UCPS-INFRAESTRUCTURA-TI
mkdir examen1-A01
cd examen1-A01
mkdir entrada salida backup
pwd
ls -l
```

Utilicé git clone para obtener una copia local del repositorio,
mkdir para crear los directorios, cd para navegar, pwd para
obtener la ruta absoluta y ls para inspeccionar los resultados.

### Resultados obtenidos

```text
/home/jsz-lnx/UCPS-INFRAESTRUCTURA-TI/examen1-A01
drwxr-xr-x 2 jsz-lnx jsz-lnx 4096 Jan 1 13:12 backup
drwxr-xr-x 2 jsz-lnx jsz-lnx 4096 Jan 1 13:12 entrada
drwxr-xr-x 2 jsz-lnx jsz-lnx 4096 Jan 1 13:12 salida
```

Se crearon los tres directorios solicitados con permisos 755.
Los trabajos anteriores permanecieron intactos.

Resultado: satisfactorio.

---

## 2. Creación del registro de órdenes

### Predicción

Espero crear un archivo de texto plano con cinco órdenes
de mantenimiento y cuatro campos separados por el carácter |.

### Comandos y justificación

```bash
nano entrada/ordenes.txt
cat entrada/ordenes.txt
wc -l entrada/ordenes.txt
ls -l entrada/ordenes.txt
```

Utilicé nano para crear y editar el archivo, cat para visualizar
su contenido, wc -l para contar las líneas y ls -l para verificar
sus atributos.

### Resultados obtenidos

```text
OT201|PC|RAM|PENDIENTE
OT202|LAPTOP|SSD|ENTREGADO
OT203|PC|FUENTE|PENDIENTE
OT204|LAPTOP|TECLADO|EN_REVISION
OT205|PC|SSD|ENTREGADO
```

- Cantidad de registros: 5.
- Tamaño: 132 bytes.
- Permisos: 644.
- Propietario: jsz-lnx.
- Grupo: jsz-lnx.

Resultado: satisfactorio.

---

## 3. Obtención de las órdenes pendientes

### Predicción

Espero seleccionar exclusivamente las órdenes cuyo estado
sea PENDIENTE, sin modificar el archivo original.

### Comandos y justificación

```bash
sha256sum entrada/ordenes.txt
grep '|PENDIENTE$' entrada/ordenes.txt > salida/pendientes.txt
cat salida/pendientes.txt
wc -l salida/pendientes.txt
sha256sum entrada/ordenes.txt
```

grep selecciona las líneas que coinciden con el patrón.
El símbolo $ representa el final de la línea.
La redirección > envía la salida estándar hacia un archivo,
creándolo o sobrescribiéndolo si ya existe.

Utilicé SHA-256 antes y después para comprobar que el archivo
original no sufrió modificaciones en su contenido.

### Resultados obtenidos

```text
OT201|PC|RAM|PENDIENTE
OT203|PC|FUENTE|PENDIENTE
2 salida/pendientes.txt
```

SHA-256 del archivo original antes y después:

```text
6b740ee7c4c102e3c9b7957514120b6b52d39eca9356ea615d8aa224fb0289f7
```

Se obtuvieron exactamente dos órdenes pendientes.
Los hashes del original coincidieron.

Resultado: satisfactorio.

---

## 4. Creación del respaldo

### Predicción

Espero obtener una copia idéntica de las cinco órdenes,
renombrarla y conservar el archivo original.

### Comandos y justificación

```bash
cp entrada/ordenes.txt backup/ordenes-copia.txt
ls -l backup/
mv backup/ordenes-copia.txt backup/ordenes-respaldo.txt
ls -l entrada/ backup/
cat backup/ordenes-respaldo.txt
wc -l backup/ordenes-respaldo.txt
sha256sum entrada/ordenes.txt backup/ordenes-respaldo.txt
```

cp permite copiar archivos. mv permite moverlos o renombrarlos.
Los comandos de verificación comprueban existencia, contenido,
cantidad de líneas e integridad.

### Resultados obtenidos

| Archivo | Registros | Tamaño |
|---|---:|---:|
| entrada/ordenes.txt | 5 | 132 bytes |
| backup/ordenes-respaldo.txt | 5 | 132 bytes |

Ambos archivos presentaron el mismo hash SHA-256:

```text
6b740ee7c4c102e3c9b7957514120b6b52d39eca9356ea615d8aa224fb0289f7
```

El respaldo fue renombrado correctamente y el original
permaneció intacto.

Resultado: satisfactorio.

---

## 5. Gestión de permisos

### Predicción

Espero restringir el acceso al propietario mediante chmod 600.
Posteriormente, chmod 640 concederá lectura al grupo propietario.
Los permisos cambiarán sin alterar el contenido.

### Comandos y justificación

```bash
ls -l salida/pendientes.txt
sha256sum salida/pendientes.txt
chmod 600 salida/pendientes.txt
ls -l salida/pendientes.txt
chmod 640 salida/pendientes.txt
ls -l salida/pendientes.txt
stat -c 'Permisos: %a | Propietario: %U | Grupo: %G' salida/pendientes.txt
sha256sum salida/pendientes.txt
cat salida/pendientes.txt
```

chmod cambia los permisos de acceso.
En notación octal, lectura equivale a 4, escritura a 2
y ejecución a 1.

### Resultados obtenidos

| Estado | Octal | Propietario | Grupo | Otros |
|---|---|---|---|---|
| Inicial | 644 | rw- | r-- | r-- |
| Intermedio | 600 | rw- | --- | --- |
| Final | 640 | rw- | r-- | --- |

```text
Permisos: 640 | Propietario: jsz-lnx | Grupo: jsz-lnx
```

Tamaño del archivo: 49 bytes.

SHA-256 antes y después:

```text
7c5df5eaace639ef56dc15b56345986bce73a5a3b0f1ebd4036e21e47c001c13
```

El cambio de permisos no modificó el contenido.
El archivo terminó con permisos 640, según lo solicitado.

Resultado: satisfactorio.

---

## 6. Interpretación del acceso por roles

### Escenario propuesto

```text
-rw-rw---- tecnico cc_taller orden.txt
```

### a) ¿Quién puede leer y escribir?

- tecnico: puede leer y escribir porque es el propietario.
- tecnico02: puede leer y escribir porque pertenece a cc_taller.
- ventas01: no puede leer ni escribir porque no es propietario
  ni pertenece al grupo.

### b) Cambio de permisos de 660 a 640

tecnico02 pierde el permiso de escritura y conserva únicamente
el permiso de lectura.

El propietario conserva lectura y escritura.
Los demás usuarios continúan sin acceso.

### c) Interpretación de chown

```bash
sudo chown supervisor:cc_taller orden.txt
```

El comando cambiaría el propietario del archivo a supervisor
y establecería cc_taller como grupo propietario.

chown modifica la propiedad del archivo.
chmod modifica sus permisos de acceso.

El ejercicio fue resuelto teóricamente. No se crearon cuentas
locales ni se ejecutó el comando hipotético.

---

## 7. Control de versiones y entrega

### Predicción

Espero registrar exclusivamente la bitácora y el archivo de
órdenes pendientes mediante Git, conservando localmente
los archivos de entrada y respaldo.

### Comandos previstos para la entrega

```bash
git status --short
git add -- bitacora-examen1-A01.md salida/pendientes.txt
git diff --cached --name-only
git diff --cached --stat
git diff --cached --check
git commit -m "UCPS Semana 05 - Examen 1 A01"
git rev-parse HEAD
git push origin "$(git branch --show-current)"
```

Se revisarán los archivos preparados antes de confirmar
el commit. Posteriormente se comprobará su publicación
en GitHub.

El identificador del commit y el enlace de entrega se
obtendrán después de realizar la publicación.

---

## Conclusiones

Se desarrollaron las operaciones de organización de archivos,
edición de texto, filtrado, respaldo y gestión de permisos
en Linux.

Las verificaciones de SHA-256 permitieron comprobar la
conservación del contenido durante el filtrado, respaldo
y cambio de permisos.

Se aplicaron controles de verificación antes y después de
las operaciones, sin utilizar privilegios administrativos
ni datos reales de clientes.
