module Generator1

import IO;
import Set;
import List;
import AST;
import Syntax;
import String;

import Parser;
import Implode;

data GenTask = genTask(str action = "", int prio = 0, str duration = "");
list[str] allPersons = []; // normally do not do this
list[GenTask] allPlans = [];

void main() {
    // 1. Declaramos los tipos correctamente
    start[Planning] pt = parsePlanning(|project://rascaldsl/instance/spec1.tdsl|);
    
    // 2. Convertimos el Árbol a AST usando implode antes de enviarlo
    Planning ast = implode(pt); 
    
    // 3. Ahora sí, los tipos coinciden perfectamente
    str rVal = generator1(ast); 
    
    println(rVal);
    writeFile(|project://rascaldsl/instance/output/generator1.txt|, rVal);
}

str generator1(Planning ast) {
    allPersons = []; 
    allPlans = [];
    generate(ast);
    
    // Declaramos la variable str rVal
    str rVal = 
        "Info of the planning DepartmentABC
        'All Persons:
        '       <for (person <- allPersons) {><person>
        '       <}>
        'All actions of tasks:
        '======
        '       <intercalate(" &\n", 
                [ "<plan.action> <plan.prio> <plan.duration>" | plan <- allPlans])>
        '=====
        'Other way of listing all tasks:
        '       <intercalate(" ,\n", [ "<plan.action> <plan.prio>" | plan <- allPlans])>
        '";
    return rVal;
}

void generate(Planning planning) {
    for (personTask <- planning.personList) {
        generate(personTask);
    }
}

void generate(PersonTasks personTasks) {
    allPersons += "<personTasks.name>";
    for (task <- personTasks.tasks) {
        generate(task);
    }
}

void generate(Task task) {
    // Es mejor declarar el tipo GenTask aquí
    GenTask rValTask = genTask(action = generateAction(task.action)); 
    
    // task.prio ya es un INT en tu AST, no hace falta convertirlo a String y luego a Int
    rValTask.prio = task.prio; 
    
    for (dur <- task.duration) {
        rValTask.duration = generateDuration(dur);
    }
    allPlans += rValTask;
}

str generateAction(Action action) {
    if (action.lunchAction?)   return generateAction(action.lunchAction);
    if (action.meetingAction?) return generateAction(action.meetingAction);
    if (action.paperAction?)   return generateAction(action.paperAction);
    if (action.paymentAction?) return generateAction(action.paymentAction);
    return "Unknown action!";
}

str generateAction(LunchAction lunchAction) {
    return "Lunch at location <lunchAction.location>";
}

str generateAction(MeetingAction meetingAction) {
    return "Meeting with topic <replaceAll(meetingAction.topic, "\"", "")>";
}

str generateAction(PaperAction paperAction) {
    return "Paper for journal <paperAction.report>";
}

str generateAction(PaymentAction paymentAction) {
    return "Pay <paymentAction.amount> Euro";
}

str generateDuration(Duration dur) {
    return "with duration: <dur.dl> <generateDuration(dur.unit)>";
}

str generateDuration(TimeUnit timeUnit) {
    if (timeUnit.minute?) return "m";
    if (timeUnit.hour?)   return "h";
    if (timeUnit.day?)    return "d";
    if (timeUnit.week?)   return "w";
    return "Unknow time unit";
}