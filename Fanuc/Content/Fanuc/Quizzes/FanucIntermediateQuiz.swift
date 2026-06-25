import Foundation

struct FanucIntermediateQuiz {
    static let quiz = Quiz(
        id: "fanuc.intermediate.quiz",
        title: "Intermediate Programming Quiz",
        level: .intermediate,
        brandID: "fanuc",
        passingScore: 0.7,
        questions: [
            QuizQuestion(
                id: "iq1",
                questionText: "Which motion type should you use for welding paths?",
                answers: [
                    "J (Joint)",
                    "L (Linear)",
                    "C (Circular) only",
                    "Any motion type works equally well"
                ],
                correctAnswerIndex: 1,
                explanation: "Linear (L) motion moves the tool in a straight line, which is essential for consistent weld paths. Joint motion follows a curved path which would create an unpredictable weld.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq2",
                questionText: "What does FINE termination mean in a motion statement?",
                answers: [
                    "The robot moves at fine (slow) speed",
                    "The robot stops exactly at the programmed point",
                    "The robot blends through the point",
                    "The robot uses fine positioning sensors"
                ],
                correctAnswerIndex: 1,
                explanation: "FINE termination means the robot decelerates and stops exactly at the programmed position before executing the next instruction. CNT (continuous) blends through the point without stopping.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq3",
                questionText: "What is the recommended stick-out (CTWD) for MIG welding?",
                answers: [
                    "5-8mm",
                    "15-20mm",
                    "30-40mm",
                    "50mm+"
                ],
                correctAnswerIndex: 1,
                explanation: "For most MIG/MAG spray and pulsed spray welding, 15-20mm (5/8\" to 3/4\") stick-out is recommended. Short-circuit transfer uses shorter stick-out of 10-12mm.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq4",
                questionText: "When teaching welding points, which coordinate frame is best for fine-tuning torch position?",
                answers: [
                    "Joint",
                    "World",
                    "Tool",
                    "User"
                ],
                correctAnswerIndex: 2,
                explanation: "Tool frame is ideal for fine torch adjustments because Z+ moves along the torch axis (adjusting stick-out) without changing the torch angle.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq5",
                questionText: "In MAG welding, what is the most common shielding gas mixture for mild steel?",
                answers: [
                    "100% Argon",
                    "100% CO2",
                    "75% Argon / 25% CO2",
                    "50% Helium / 50% Argon"
                ],
                correctAnswerIndex: 2,
                explanation: "The 75% Argon / 25% CO2 mixture is the most common for robotic MAG welding on mild steel. It provides good arc stability, penetration, and low spatter.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq6",
                questionText: "What causes porosity in MIG/MAG welds?",
                answers: [
                    "Travel speed too slow",
                    "Insufficient shielding gas coverage",
                    "Voltage too low",
                    "Wire feed speed too high"
                ],
                correctAnswerIndex: 1,
                explanation: "Porosity is caused by gas contamination of the weld pool. The most common cause is insufficient shielding gas coverage — check gas flow rate, nozzle for spatter, and drafts.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq7",
                questionText: "A circular motion (C) in a TP program requires how many position points?",
                answers: [
                    "1 point",
                    "2 points (via-point and endpoint)",
                    "3 points (start, middle, end)",
                    "4 points"
                ],
                correctAnswerIndex: 1,
                explanation: "A circular motion instruction specifies 2 points: a via-point (on the arc) and an endpoint. The start of the arc is the robot's current position, making 3 points total to define the arc.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq8",
                questionText: "What is a weld schedule?",
                answers: [
                    "The time of day when welding is performed",
                    "A saved set of welding parameters (WFS, voltage, etc.)",
                    "The order in which welds are performed",
                    "A list of welding safety rules"
                ],
                correctAnswerIndex: 1,
                explanation: "A weld schedule is a saved set of parameters including wire feed speed, voltage, arc start/end parameters, and burnback time. It's referenced by number in TP programs.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq9",
                questionText: "What is the typical workflow for approaching a workpiece with the robot?",
                answers: [
                    "Always use Joint mode for everything",
                    "Joint for large moves, World for approach, Tool for fine adjustment",
                    "Always use World mode for everything",
                    "Tool mode for all movements"
                ],
                correctAnswerIndex: 1,
                explanation: "Experienced operators use Joint mode for large repositioning moves, World mode for predictable straight-line approaches, and Tool mode for fine torch positioning.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq10",
                questionText: "Why should you always teach an approach point above the workpiece?",
                answers: [
                    "To save time during program execution",
                    "To prevent collisions when moving to the weld start position",
                    "It is not necessary to teach approach points",
                    "To improve weld quality"
                ],
                correctAnswerIndex: 1,
                explanation: "An approach point provides a safe intermediate position. Without it, the robot might take a direct path to the weld start and collide with the workpiece or fixtures.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq11",
                questionText: "What does pressing F3 (INSERT) do in the program editor?",
                answers: [
                    "Deletes the current line",
                    "Inserts a new instruction at the cursor position",
                    "Saves the program to disk",
                    "Switches to a different program"
                ],
                correctAnswerIndex: 1,
                explanation: "F3 (INSERT) inserts a new instruction at the current cursor position. Existing lines are shifted down and renumbered automatically.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq12",
                questionText: "When should you use FINE termination on a motion instruction?",
                answers: [
                    "For all travel moves to maximize speed",
                    "When the robot needs to stop precisely at the point, such as weld start positions",
                    "Only when using Joint motion type",
                    "FINE should never be used in production programs"
                ],
                correctAnswerIndex: 1,
                explanation: "FINE termination causes the robot to stop precisely at the programmed point before moving to the next line. This is essential at weld start/end positions where exact placement matters.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq13",
                questionText: "What is the F2 (TOUCHUP) function used for?",
                answers: [
                    "Creating a new program from scratch",
                    "Adding a comment to a program line",
                    "Re-recording a position with the robot's current location without changing the instruction",
                    "Deleting all positions from the program"
                ],
                correctAnswerIndex: 2,
                explanation: "TOUCHUP overwrites the taught position in the selected instruction with the robot's current position. The motion type, speed, and termination remain unchanged. Use it after fixture changes or TCP recalibration.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq14",
                questionText: "What happens to line numbers after you delete a line from a TP program?",
                answers: [
                    "A gap remains in the numbering",
                    "The program becomes corrupted",
                    "All remaining lines are renumbered sequentially",
                    "You must manually renumber the lines"
                ],
                correctAnswerIndex: 2,
                explanation: "FANUC automatically renumbers all program lines sequentially after a deletion. If you delete line 3 from a 5-line program, lines 4 and 5 become lines 3 and 4.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq15",
                questionText: "What is the purpose of gas pre-flow in a weld schedule?",
                answers: [
                    "To cool the welding torch before starting",
                    "To purge air from the gas line and protect the weld start from atmospheric contamination",
                    "To increase wire feed speed during arc start",
                    "To test if the gas bottle has pressure"
                ],
                correctAnswerIndex: 1,
                explanation: "Gas pre-flow sends shielding gas before the arc starts, purging atmospheric gases (oxygen, nitrogen) from the weld area. Without it, the weld start would have porosity from trapped air.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq16",
                questionText: "What happens if the start wire feed speed (WFS) in a weld schedule is set too high?",
                answers: [
                    "The arc starts more reliably",
                    "The shielding gas runs out faster",
                    "The wire stubs into the workpiece before the arc can establish",
                    "The voltage automatically increases to compensate"
                ],
                correctAnswerIndex: 2,
                explanation: "If start WFS is too high, the wire feeds into the workpiece faster than the arc can melt it, causing the wire to stub (jam) into the workpiece. Start WFS should be lower than weld WFS.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq17",
                questionText: "Where should an Arc Start instruction be placed in a welding program?",
                answers: [
                    "At the very beginning of the program",
                    "After the last motion instruction",
                    "Before the first weld motion instruction (the linear move along the weld path)",
                    "It doesn't matter where it is placed"
                ],
                correctAnswerIndex: 2,
                explanation: "Arc Start should be placed after the robot reaches the weld start position and before the first linear weld move. The sequence is: move to weld start (FINE), Arc Start, then linear weld path moves.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq18",
                questionText: "What is the purpose of crater fill at the end of a weld?",
                answers: [
                    "To increase the welding speed",
                    "To prevent an end crater by reducing parameters gradually before stopping the arc",
                    "To add extra shielding gas",
                    "To test the weld quality"
                ],
                correctAnswerIndex: 1,
                explanation: "Crater fill reduces WFS and voltage at the end of a weld to fill the crater that would otherwise form when the arc stops. Without it, end craters can be stress concentration points and initiate cracks.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq19",
                questionText: "What should you do before running a new welding program with live arc for the first time?",
                answers: [
                    "Run it at 100% speed immediately to see the results",
                    "Delete all approach and retract positions to save time",
                    "Perform a dry run (no arc) to verify all motion paths and clearances",
                    "Increase the voltage by 20% for better penetration"
                ],
                correctAnswerIndex: 2,
                explanation: "Always perform a dry run first — execute the program with welding disabled to verify motion paths, clearances, and positions. This catches collision risks and position errors before wasting material.",
                imageName: nil
            ),
            QuizQuestion(
                id: "iq20",
                questionText: "What is the typical structure of a complete welding program?",
                answers: [
                    "Arc Start, move to position, Arc End",
                    "Approach position, weld start position, Arc Start, weld path moves, Arc End, retract, home",
                    "Home, weld, home",
                    "The structure doesn't matter as long as Arc Start and End are included"
                ],
                correctAnswerIndex: 1,
                explanation: "A complete welding program follows: Home/approach (J move) → weld start position (L move, FINE) → Arc Start → weld path (L moves) → Arc End → retract (L move) → home (J move). This ensures safe approach and retract.",
                imageName: nil
            )
        ]
    )
}
