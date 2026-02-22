module Generator3

import IO;
import String;
import List;
import AST;

str generator3(Planning ast) {
    list[str] allPersons = [ p.name | /PersonTasks p := ast ];
    list[str] allActions = [];

    visit(ast) {
        // Asegúrate de que los nombres aquí coincidan con tu AST.rsc
        // Si en tu AST pusiste 'int priority', aquí debes usar 'priority'
        case task(action, priority, duration): { 
            str durStr = "";
            if (!isEmpty(duration)) {
                durStr = printDuration(duration[0]);
            }
            // CAMBIO AQUÍ: Usamos 'priority' en lugar de 'prio'
            allActions += "<generateAction(action)> Priority: <priority> <durStr>";
        }
    }

    return "=== GENERADOR 3 (VISITING) ===\n"
         + "Personas: <intercalate(", ", allPersons)>\n"
         + "Tareas:\n"
         + "--------------------------\n"
         + "<intercalate("\n", allActions)>"
         + "\n--------------------------";
}

str printDuration(Duration d) {
    str u = "";
    visit(d.unit) {
        case minute(): u = "m";
        case hour():   u = "h";
        case day():    u = "d";
        case week():   u = "w";
    }
    return "con duración: <d.dl> <u>";
}

str generateAction(Action action) {
    // Usamos el switch para manejar los tipos del AST
    if (action.lunchAction?) return "Almuerzo en <action.lunchAction.location>";
    if (action.meetingAction?) return "Reunión: <action.meetingAction.topic>";
    if (action.paperAction?) return "Papel: <action.paperAction.report>";
    if (action.paymentAction?) return "Pago: <action.paymentAction.amount>";
    return "Acción desconocida";
}