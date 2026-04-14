//Reto1

for $libro in
//libro
where $libro/@categoria = "programacion" and number ($libro/precio) > 30
order by $libro/titulo descending
return
<resultado>Título: {$libro/titulo/text()} - Precio: {$libro/precio/text()}€</resultado>

//Reto2

for $libro in /biblioteca/libro
let $n_autor := $libro/autor
group by $n_autor
where count($libro) > 1
return <resultado>{$n_autor} - Total: {count($libro)} Libros</resultado>

//Reto3
<ul>
{
for $libro in /biblioteca/libro
let $titulo := data($libro/titulo)
let $publicacion := number($libro/publicacion)
let $precio := data($libro/precio)
let $novedad := if ($publicacion > 2022) then " ¡Novedad!" else ""
return
<li>
  {$titulo}{$novedad} - {$precio}€
</li>
} 
</ul>