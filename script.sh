#!/bin/bash

if [ $# -ne 1 ]; then
	echo "Uso: $0 fichero_colores"
	exit 1
fi

declare -A colores

while IFS=':' read -r nombre hex; do
	colores["$nombre"]="$hex"
done < colores.txt

echo "Colores disponibles: "
for c in "${!colores[@]}"; do echo "$c"; done

fondo=$(grep '^rojo=' colores.txt | cut -d'=' -f2)
letra=$(grep '^verde=' colores.txt | cut -d'=' -f2)
parrafo=$(grep '^azul=' colores.txt | cut -d'=' -f2)

IP=$(hostname -I | awk '{print $1}')

cat > web/index.html <<EOF
<html>
<body style="background-color: $fondo; color:$letra;">
	<div style="background-color:$parrafo;">
		Bienvenido a mi página
	</div>
	<p>Tu IP es: $IP</p>
	<img src="imagen.jpg" alt"Mi imagen">
</body>
</html>

EOF

echo "Página 'index.html' creada."
