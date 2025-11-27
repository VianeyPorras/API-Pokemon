<?php
// ======================================================================
// consumer_random_users_simple_comentado.php
// Versión comentada línea a línea para explicar en clase.
// ======================================================================

/*
  ===== CONFIGURACIÓN DE BASE DE DATOS =====
  Aquí definimos las credenciales y el nombre de la base de datos.
  En un entorno real no deberías dejar estas credenciales en el código.
*/
$host = "localhost";   // Dirección del servidor MySQL (localhost en LAMP/XAMPP)
$user = "root";        // Usuario de MySQL
$pass = "";            // Contraseña de MySQL (vacía en instalaciones locales por defecto)
$dbname = "pokemon"; // Nombre de la base de datos donde está la tabla 'pokemon'

// ----- Conexión -----
// Creamos la conexión usando la extensión mysqli orientada a objetos.
// new mysqli(host, usuario, contraseña, base_de_datos)
$conn = new mysqli($host, $user, $pass, $dbname);

// ----- Verificar si falla la conexión -----
// Si la conexión falla, $conn->connect_error contendrá el mensaje de error.
// die() detiene la ejecución y muestra el mensaje (útil en clase para ver el error).
if ($conn->connect_error) {
    die("Error de conexión: " . $conn->connect_error);
}

// ===== CANTIDAD DE POKEMONES A GENERAR =====
// Definimos cuántas iteraciones haremos para pedir usuarios a la API.
$cantidad = 150; // <-- Cambiar este número según lo que quieras generar

// ===== Bucle principal =====
// Repetimos 'cantidad' veces: cada iteración consume la API y guarda un usuario.

// ==== Orden ====
// Creamos una tabla
echo "<table border='1'>";
echo "<tr>
<th>ID </th>
<th>Nombre </th>
<th>Peso </th>
<th>Altura</th>
<th>Categoria</th>
<th>Habilidad</th>
<th>Imagen </th>
</tr>";


for ($i = 1; $i <= $cantidad; $i++) {

    // ---------------------------
    // 1) Consumir API RandomUser
    // ---------------------------
    // file_get_contents() solicita la URL y devuelve el JSON como string.
    // Nota: require allow_url_fopen = On. Si está Off, usar cURL.
    $json = file_get_contents("https://pokeapi.co/api/v2/pokemon/" . $i);

    // json_decode convierte el string JSON en un array asociativo (true).
    $data = json_decode($json, true);

    //echo json_encode($data["forms"][0]["name"]);
    //echo json_encode($data["id"]);


    // ---------------------------
    // 2) Extraer datos y sanitizar
    // ---------------------------
    // real_escape_string escapa caracteres problemáticos para construir queries seguras
    // cuando usamos concatenación de strings (no es tan seguro como prepared statements,
    // pero reduce problemas con comillas y caracteres especiales).
    $nombre   = $conn->real_escape_string($data["name"]);   // nombres de los pokemones
    $peso = $conn->real_escape_string($data["weight"]);    // peso de los pokemones
    $altura   = $conn->real_escape_string($data["height"]);          // altura de los pokemones
    $categoria = $conn->real_escape_string($data["types"][0]["type"]["name"]);          // categoria
    $habilidad   = $conn->real_escape_string($data["abilities"][0]["ability"]["name"]);    // habilidades de los pokemones
    $img  = isset($data["sprites"]["front_default"]) ? $data["sprites"]["front_default"] : '';// imagen de los pokemones 


    echo "<tr>";
    echo "<td>$i</td>";
    echo "<td>" . ucfirst($nombre) . "</td>";
    echo "<td>$peso</td>";
    echo "<td>$altura</td>";
    echo "<td>$categoria</td>";
    echo "<td>$habilidad</td>";
    echo "<td><img src='$img' width='50'></td>";
    echo "</tr>";

    // ---------------------------
    // 3) Construir la consulta SQL
    // ---------------------------
    // Aquí concatenamos los valores en la sentencia INSERT.
    // Atención: en producción es mejor usar prepared statements para evitar inyección.
    $sql = "
        INSERT INTO pokemones (nombre, peso, altura, categoria, habilidad,  img)
        VALUES ( '$nombre','$peso', '$altura', '$categoria', '$habilidad', '$img')
    ";

    // ---------------------------
    // 4) Ejecutar la consulta
    // ---------------------------
    // $conn->query ejecuta la sentencia SQL en la base de datos.
    // Si retorna TRUE, la inserción fue exitosa; si no, podemos inspeccionar $conn->error.
    if ($conn->query($sql) === TRUE) {
        // Mensaje de retroalimentación en pantalla para ver progreso
        //echo "Pokemon registrado: $nombre<br>";
    } else {
        // Mostrar error en caso de fallo (útil en clase para diagnosticar)
        echo "Error: " . $conn->error . "<br>";
    }
}

// Cerramos la tabla despues del for
echo "</table>";

// ===== Cerrar la conexión =====
// Liberamos recursos cerrando la conexión a la base de datos.
$conn->close();

// Mensaje final indicando que terminó el proceso.
echo "<br>Proceso completado.";
?>