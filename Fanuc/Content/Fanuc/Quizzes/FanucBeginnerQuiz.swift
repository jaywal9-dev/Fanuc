import Foundation

struct FanucBeginnerQuiz {
    static let quiz = Quiz(
        id: "fanuc.beginner.quiz",
        title: "Beginner Fundamentals Quiz",
        level: .beginner,
        brandID: "fanuc",
        passingScore: 0.7,
        questions: [
            QuizQuestion(
                id: "bq1",
                questionText: "What is the FIRST thing you should do before entering a robot cell for maintenance?",
                answers: [
                    "Turn off the teach pendant",
                    "Perform Lockout/Tagout (LOTO)",
                    "Set the robot to AUTO mode",
                    "Press the RESET button"
                ],
                correctAnswerIndex: 1,
                explanation: "Lockout/Tagout ensures the robot is completely de-energized before anyone enters the cell. This is the most critical safety procedure.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq2",
                questionText: "How many axes does a standard FANUC industrial robot have?",
                answers: ["4", "5", "6", "8"],
                correctAnswerIndex: 2,
                explanation: "A standard FANUC robot has 6 axes: J1-J3 (major axes for positioning) and J4-J6 (wrist axes for orientation).",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq3",
                questionText: "What does the deadman switch do when fully squeezed (panic grip)?",
                answers: [
                    "Enables the robot to move faster",
                    "Stops the robot immediately",
                    "Switches to AUTO mode",
                    "Resets all alarms"
                ],
                correctAnswerIndex: 1,
                explanation: "The deadman switch has three positions: released (stop), middle (enable), and fully squeezed/panic (stop). Both releasing and panic-squeezing stop the robot.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq4",
                questionText: "In T1 (Teach) mode, what is the maximum speed the robot can move?",
                answers: [
                    "100mm/sec",
                    "250mm/sec",
                    "500mm/sec",
                    "No speed limit"
                ],
                correctAnswerIndex: 1,
                explanation: "T1 mode limits the robot speed to 250mm/sec for safety. This gives the operator time to react if something goes wrong.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq5",
                questionText: "Which axes are called the 'major axes'?",
                answers: [
                    "J1, J2, J3",
                    "J4, J5, J6",
                    "J1, J3, J5",
                    "J2, J4, J6"
                ],
                correctAnswerIndex: 0,
                explanation: "J1, J2, and J3 are the major axes. They position the wrist point in space. J4, J5, J6 are the minor (wrist) axes that orient the tool.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq6",
                questionText: "What does TCP stand for?",
                answers: [
                    "Total Control Program",
                    "Tool Center Point",
                    "Teach Command Protocol",
                    "Thermal Compensation Parameter"
                ],
                correctAnswerIndex: 1,
                explanation: "TCP stands for Tool Center Point — the exact point at which the robot performs work. For a welding torch, it's at the tip where the wire exits.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq7",
                questionText: "When jogging in JOINT mode, pressing J1+ will:",
                answers: [
                    "Move the tool in a straight line along X",
                    "Rotate only the J1 (base) axis",
                    "Move all axes simultaneously",
                    "Rotate the wrist"
                ],
                correctAnswerIndex: 1,
                explanation: "In JOINT mode, each button moves exactly one axis. J1+/- rotates only the base axis of the robot.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq8",
                questionText: "What speed override percentage should a beginner start jogging at?",
                answers: [
                    "50-75%",
                    "25-50%",
                    "1-5%",
                    "100%"
                ],
                correctAnswerIndex: 2,
                explanation: "Beginners should start at 1-5% speed override. This gives you time to react and get comfortable with how the robot responds.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq9",
                questionText: "What is the purpose of a safety fence around a robot cell?",
                answers: [
                    "To keep the robot cool",
                    "To prevent unauthorized access and protect people from robot motion",
                    "To reduce noise from the robot",
                    "To hide the robot from visitors"
                ],
                correctAnswerIndex: 1,
                explanation: "Safety fences with interlocked gates prevent people from entering the robot's work envelope during automatic operation, protecting them from injury.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq10",
                questionText: "In WORLD coordinate frame, pressing Z+ moves the tool:",
                answers: [
                    "To the left",
                    "Forward (toward the robot)",
                    "Straight up",
                    "Rotates the tool"
                ],
                correctAnswerIndex: 2,
                explanation: "In WORLD frame: X is left/right, Y is forward/back, Z is up/down. So Z+ moves the tool straight up.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq11",
                questionText: "What is special about the function keys F1-F5 on the teach pendant?",
                answers: [
                    "They always perform the same action regardless of screen",
                    "They are context-sensitive and change function based on the current screen",
                    "They control the six robot axes directly",
                    "They are only active in AUTO mode"
                ],
                correctAnswerIndex: 1,
                explanation: "F1-F5 are context-sensitive keys whose functions change depending on the current screen. For example, in the program editor F1 is POINT, while on the SELECT screen F2 is CREATE.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq12",
                questionText: "What does the COORD button on the teach pendant do?",
                answers: [
                    "Opens the coordinate setup menu",
                    "Resets the robot to its home position",
                    "Cycles through coordinate frames (Joint, World, Tool, User)",
                    "Enables coordinate-based motion only"
                ],
                correctAnswerIndex: 2,
                explanation: "The COORD button cycles through the available coordinate frames: Joint, World, Tool, and User. Each press advances to the next frame, changing how the jog keys move the robot.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq13",
                questionText: "What does the SHIFT key enable on the teach pendant?",
                answers: [
                    "It switches between uppercase and lowercase letters",
                    "It enables jogging and program execution when held with the deadman switch",
                    "It shifts the display to show a different status screen",
                    "It increases the speed override by 10%"
                ],
                correctAnswerIndex: 1,
                explanation: "The SHIFT key must be held along with the deadman switch to enable jogging the robot or executing program lines (SHIFT+FWD). This two-key requirement is a safety measure to prevent accidental motion.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq14",
                questionText: "What does the MENU button on the teach pendant open?",
                answers: [
                    "The program editor for the current program",
                    "The speed override adjustment screen",
                    "The main menu with access to all system functions",
                    "The alarm history log"
                ],
                correctAnswerIndex: 2,
                explanation: "The MENU button opens the main menu from any screen, giving access to every system function including I/O, Setup, Status, Alarms, and Diagnostics. It serves as the home button when navigating the pendant interface.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq15",
                questionText: "What is a TP program?",
                answers: [
                    "A temperature profile for the robot motors",
                    "A test procedure document for robot maintenance",
                    "A sequence of motion and logic instructions the robot executes in order",
                    "A tool path generated by CAD software"
                ],
                correctAnswerIndex: 2,
                explanation: "A TP (Teach Pendant) program is a list of instructions that the robot executes in order. Basic programs contain motion instructions that move the robot to taught positions, while advanced programs add logic, I/O commands, and process instructions.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq16",
                questionText: "In the program editor, what does pressing F1 (POINT) do?",
                answers: [
                    "Deletes the current line from the program",
                    "Displays the robot's current position on screen",
                    "Teaches the current robot position and adds a motion instruction",
                    "Points the robot toward the nearest taught position"
                ],
                correctAnswerIndex: 2,
                explanation: "Pressing F1 (POINT) in the program editor records the robot's current position and inserts a new motion instruction at the cursor. You then select the motion type (J/L/C), speed, and termination type.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq17",
                questionText: "What is step mode used for when running a robot program?",
                answers: [
                    "Running the program at maximum speed for production",
                    "Testing the program one line at a time to verify each motion",
                    "Automatically stepping through all coordinate frames",
                    "Skipping lines in the program that have errors"
                ],
                correctAnswerIndex: 1,
                explanation: "Step mode executes one program line at a time, allowing the operator to verify each motion before proceeding to the next. This is essential for safely testing new or modified programs.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq18",
                questionText: "What should you always do before running a new program for the first time?",
                answers: [
                    "Run it at 100% speed to save time",
                    "Switch to AUTO mode for the safest operation",
                    "Verify positions at low speed in step mode",
                    "Delete all other programs from the controller"
                ],
                correctAnswerIndex: 2,
                explanation: "Before running a new program, always test it in step mode at low speed (5-10%) in T1 mode. This lets you verify each position and motion path is correct before committing to a continuous run.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq19",
                questionText: "What is the primary purpose of the numeric keypad (0-9) on the teach pendant?",
                answers: [
                    "Directly jogging each of the robot's axes",
                    "Entering speed values, position numbers, and other numerical data",
                    "Selecting which program to run from a numbered list",
                    "Setting the number of times a program will repeat"
                ],
                correctAnswerIndex: 1,
                explanation: "The numeric keypad is used to type numerical values such as speed percentages, position register numbers (P[5]), program names with numbers (TEST_01), and data register values.",
                imageName: nil
            ),
            QuizQuestion(
                id: "bq20",
                questionText: "What happens when you press the E-Stop button on the teach pendant?",
                answers: [
                    "The robot pauses and can be resumed immediately",
                    "The robot slowly moves to its home position",
                    "Servo power is cut and all robot motion stops immediately",
                    "The teach pendant display turns off to save power"
                ],
                correctAnswerIndex: 2,
                explanation: "Pressing the E-Stop immediately cuts servo power to all axes, stopping all robot motion. The robot holds its position but cannot move until the E-Stop is physically reset by twisting it and the fault is cleared.",
                imageName: nil
            )
        ]
    )
}
