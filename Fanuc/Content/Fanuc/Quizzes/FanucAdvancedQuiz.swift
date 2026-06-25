import Foundation

struct FanucAdvancedQuiz {
    static let quiz = Quiz(
        id: "fanuc.advanced.quiz",
        title: "Advanced Welding & Programming Quiz",
        level: .advanced,
        brandID: "fanuc",
        passingScore: 0.7,
        questions: [
            QuizQuestion(
                id: "aq1",
                questionText: "What does the instruction 'IF R[1] = 5, JMP LBL[10]' do?",
                answers: [
                    "Sets register 1 to 5 and jumps to label 10",
                    "If register 1 equals 5, the program jumps to label 10",
                    "Jumps to label 10 then sets R[1] to 5",
                    "Compares 5 registers and goes to line 10"
                ],
                correctAnswerIndex: 1,
                explanation: "This is a conditional jump. It checks if the value in register R[1] equals 5, and if so, execution jumps to the program line marked with LBL[10].",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq2",
                questionText: "What is the purpose of crater fill at the end of a weld?",
                answers: [
                    "To make the weld look prettier",
                    "To fill the crater and prevent cracks at the weld endpoint",
                    "To speed up the welding process",
                    "To burn off excess wire"
                ],
                correctAnswerIndex: 1,
                explanation: "Crater fill uses reduced WFS and voltage at the end of the weld to fill the crater that forms when the arc stops. Without it, the crater can crack as it cools.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq3",
                questionText: "A push angle (forehand) torch position results in:",
                answers: [
                    "Deeper penetration and narrower bead",
                    "Wider, flatter bead with less penetration",
                    "No difference compared to perpendicular",
                    "More spatter and worse appearance"
                ],
                correctAnswerIndex: 1,
                explanation: "A push angle (torch tilted in the direction of travel) produces a wider, flatter bead with less penetration. A drag angle produces deeper penetration with a narrower bead.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq4",
                questionText: "What is the correct work angle for a standard T-joint fillet weld?",
                answers: [
                    "90° (perpendicular to surface)",
                    "30° from the bottom plate",
                    "45° bisecting the joint angle",
                    "60° from the vertical plate"
                ],
                correctAnswerIndex: 2,
                explanation: "For a standard T-joint fillet weld with equal plate thickness, the torch should bisect the 90° joint angle at 45°. This directs equal heat to both plates for equal leg sizes.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq5",
                questionText: "What happens when stick-out (CTWD) increases during a weld?",
                answers: [
                    "Current increases, more penetration",
                    "Current decreases, less penetration",
                    "Voltage increases, wider bead",
                    "No effect on the weld"
                ],
                correctAnswerIndex: 1,
                explanation: "Longer stick-out means more wire resistance, which reduces the welding current. Less current means less penetration and a different bead profile.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq6",
                questionText: "What is the most common cause of inconsistent weld beads in robotic welding?",
                answers: [
                    "Incorrect weld schedule",
                    "Inconsistent CTWD due to poor TCP calibration or fixture variation",
                    "Wrong shielding gas",
                    "Program running too fast"
                ],
                correctAnswerIndex: 1,
                explanation: "Inconsistent stick-out (CTWD) is the #1 cause of bead inconsistency in robotic welding. This is usually caused by TCP calibration errors or parts not fitting consistently in the fixture.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq7",
                questionText: "SRVO-023 'Servo alarm - excess error' typically indicates:",
                answers: [
                    "The teach pendant battery is low",
                    "A collision, overload, or mechanical issue",
                    "The program has a syntax error",
                    "The gas supply is empty"
                ],
                correctAnswerIndex: 1,
                explanation: "SRVO-023 means the robot can't reach the commanded position. The most common cause is a collision with an object, a mechanical jam, or an overloaded payload.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq8",
                questionText: "In a sine wave weave pattern, what does 'dwell time' control?",
                answers: [
                    "How fast the robot travels along the weld path",
                    "How long the torch pauses at each side of the weave",
                    "How wide the weave pattern is",
                    "How many oscillations per second"
                ],
                correctAnswerIndex: 1,
                explanation: "Dwell time is how long the torch pauses at each side (edge) of the weave pattern. Longer dwell time improves fusion at the weld toes.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq9",
                questionText: "What is the purpose of gas pre-flow before arc start?",
                answers: [
                    "To cool the contact tip",
                    "To purge atmospheric gases from the weld area before striking the arc",
                    "To test if the gas bottle is empty",
                    "To increase the voltage"
                ],
                correctAnswerIndex: 1,
                explanation: "Gas pre-flow sends shielding gas before the arc starts, purging the area of atmospheric gases (oxygen, nitrogen) that would contaminate the weld and cause porosity.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq10",
                questionText: "How do you quickly check if a robot's TCP is still accurate?",
                answers: [
                    "Run a test weld and inspect it",
                    "Touch a fixed pointer and rotate J4/J5/J6 — the tip should stay on the pointer",
                    "Read the TCP values from the controller menu",
                    "Measure the contact tip length"
                ],
                correctAnswerIndex: 1,
                explanation: "The quick TCP check: touch a sharp fixed pointer with the torch tip, then rotate J4, J5, J6. If the TCP is accurate, the tip stays on the pointer. If it drifts off, the TCP needs recalibration.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq11",
                questionText: "What is a Position Register PR[] used for compared to a taught position P[]?",
                answers: [
                    "PR[] is faster to execute than P[]",
                    "PR[] stores a reusable position that can be modified by the program at runtime",
                    "PR[] holds joint angles while P[] holds Cartesian coordinates",
                    "There is no difference between PR[] and P[]"
                ],
                correctAnswerIndex: 1,
                explanation: "Position Registers PR[] are global variables that store positions and can be read, written, or calculated by the program at runtime. Taught positions P[] are fixed values stored within a specific program.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq12",
                questionText: "In a multi-pass welding program, how is R[] typically used to count passes?",
                answers: [
                    "R[] stores the weld schedule number",
                    "R[] is incremented each pass and checked in an IF/JMP loop to repeat",
                    "R[] holds the robot speed for each pass",
                    "R[] is not used in multi-pass programs"
                ],
                correctAnswerIndex: 1,
                explanation: "A register like R[1] is set to 0 before the loop, incremented (R[1]=R[1]+1) after each pass, and an IF statement (IF R[1] < 5, JMP LBL[1]) controls how many times the loop repeats.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq13",
                questionText: "Why would you use a different weld schedule for a root pass vs. a cap pass?",
                answers: [
                    "Different schedules are required by the controller software",
                    "The root needs lower heat for penetration control; the cap needs higher fill and a wider bead",
                    "The cap pass always uses the same settings as the root",
                    "Only the travel speed changes between passes"
                ],
                correctAnswerIndex: 1,
                explanation: "The root pass uses lower WFS and voltage for controlled penetration without burn-through. Cap passes use higher WFS and voltage to fill the joint and produce a wider, cosmetically acceptable final bead.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq14",
                questionText: "What is the main advantage of using CALL to structure a welding program with subprograms?",
                answers: [
                    "CALL makes programs run faster",
                    "Subprograms allow reusable routines and easier maintenance of repeated sequences",
                    "CALL is required for Arc Start to work",
                    "Subprograms use less memory than inline instructions"
                ],
                correctAnswerIndex: 1,
                explanation: "CALL lets you create reusable subprograms (e.g., a search routine, home position move, or torch clean cycle). Changes to the subprogram automatically apply everywhere it's called, making maintenance easier.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq15",
                questionText: "When should you use CNT (continuous) termination instead of FINE on travel moves between welds?",
                answers: [
                    "Never — always use FINE for accuracy",
                    "When the robot doesn't need to stop at the point, allowing smoother motion and faster cycle time",
                    "Only when using Joint motion type",
                    "CNT is only for the last point in a program"
                ],
                correctAnswerIndex: 1,
                explanation: "CNT termination lets the robot blend through a point without decelerating to a full stop. This gives smoother motion and faster cycle times on air moves and approach points where exact positioning isn't critical.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq16",
                questionText: "What is the key difference between Joint (J) and Linear (L) motion speed units?",
                answers: [
                    "Joint uses mm/sec, Linear uses percentage",
                    "Joint speed is a percentage of max joint speed; Linear speed is in mm/sec or cm/min",
                    "There is no difference in speed units",
                    "Joint uses degrees/sec, Linear uses inches/min"
                ],
                correctAnswerIndex: 1,
                explanation: "Joint motion speed is specified as a percentage (1-100%) of maximum joint velocity. Linear motion speed is specified in real-world units like mm/sec or cm/min, giving precise control of the TCP speed along the path.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq17",
                questionText: "If an Arc Start fails, what does the robot's retry logic typically do?",
                answers: [
                    "Immediately faults and stops the program",
                    "Retracts the wire, pauses briefly, then attempts to restrike the arc a set number of times",
                    "Increases voltage automatically until the arc starts",
                    "Moves to the next weld without stopping"
                ],
                correctAnswerIndex: 1,
                explanation: "Arc start retry logic retracts the wire slightly, waits a short time, then tries to restrike. This is repeated for a configurable number of attempts (typically 3-5) before faulting if all retries fail.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq18",
                questionText: "What is the purpose of an automatic torch cleaning (reamer) station in a production cell?",
                answers: [
                    "To cool the torch between welds",
                    "To remove spatter buildup from the nozzle, ensuring consistent gas flow and arc quality",
                    "To sharpen the contact tip",
                    "To refill the shielding gas"
                ],
                correctAnswerIndex: 1,
                explanation: "Spatter accumulates inside the nozzle during welding. A reamer station automatically cleans it, sprays anti-spatter, and optionally cuts the wire. This maintains consistent gas coverage and prevents quality issues.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq19",
                questionText: "Why is interpass temperature important in multi-pass welding?",
                answers: [
                    "It determines the shielding gas flow rate",
                    "Excessive interpass temperature can cause grain growth, reduced toughness, and distortion",
                    "Interpass temperature only matters for aluminum",
                    "Lower interpass temperature always produces stronger welds"
                ],
                correctAnswerIndex: 1,
                explanation: "If the base metal gets too hot between passes, it can cause metallurgical problems like grain growth and reduced toughness. Production programs may include wait timers or temperature checks between passes.",
                imageName: nil
            ),
            QuizQuestion(
                id: "aq20",
                questionText: "How can a production program track the total number of parts welded?",
                answers: [
                    "The operator must count manually",
                    "Use a register R[] that increments each cycle, optionally outputting to a digital signal or display",
                    "The controller automatically counts parts",
                    "Part counting requires a separate PLC program"
                ],
                correctAnswerIndex: 1,
                explanation: "A register like R[10] can be incremented (R[10]=R[10]+1) at the end of each cycle. This value can be displayed on the pendant, sent to a PLC via digital output, or checked against a target count to trigger maintenance reminders.",
                imageName: nil
            )
        ]
    )
}
