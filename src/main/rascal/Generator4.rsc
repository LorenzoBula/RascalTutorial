module Generator4

import IO;
import ParseTree;
import String;
import Syntax; // Aquí está tu definición de Task

str generator4(start[Planning] pt) {
    list[str] tareasEncontradas = [];

    // Visitamos el árbol completo buscando fragmentos que coincidan con tu 'syntax Task'
    visit(pt) {
        // EL PATRÓN: Debe ser igualito a tu 'syntax Task'
        // <Action a>, <INT p> y <Duration? d> son las variables que atrapan el contenido
        case (Task) `Task <Action a> priority : <INT p> <Duration? d>` : {
            // Ahora 'p' y 'a' son pedazos de texto. Los convertimos a string con "< >"
            tareasEncontradas += "Prioridad detectada: <p> | Acción: <a>";
        }
    }

    return "=== GENERADOR 4 (SINTAXIS CONCRETA) ===\n"
         + "Resultado del análisis:\n"
         + "--------------------------------------\n"
         + intercalate("\n", tareasEncontradas);
}
