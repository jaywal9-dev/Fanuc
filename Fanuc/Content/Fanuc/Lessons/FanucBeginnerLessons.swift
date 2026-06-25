import Foundation

struct FanucBeginnerLessons {
    static let all: [Lesson] = [
        safety,
        robotParts,
        pendantOverview,
        jointJogging,
        coordinateSystems,
        pendantButtons,
        firstProgram
    ]

    static let safety = Lesson(
        id: "fanuc.beginner.safety",
        title: "Robot Safety Fundamentals",
        summary: "Essential safety procedures every robot operator must know before working near industrial robots.",
        level: .beginner,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "safety.intro",
                title: "Why Safety Comes First",
                bodyText: "Industrial robots are powerful machines that can move at high speeds with tremendous force. A FANUC robot arm can exert hundreds of pounds of force and move faster than you can react. Every year, workplace accidents involving robots occur because operators did not follow proper safety procedures.\n\nBefore you ever touch a teach pendant or step near a robot cell, you must understand and respect the safety systems in place.",
                imageName: nil,
                keyPoints: [
                    "Never enter a robot cell without proper lockout/tagout",
                    "Always assume the robot can move unexpectedly",
                    "Know the location of ALL emergency stops before starting work"
                ],
                tip: "Treat every robot as if it could move at any moment, even when it appears to be powered off."
            ),
            LessonSection(
                id: "safety.estop",
                title: "Emergency Stop (E-Stop)",
                bodyText: "Emergency stops are your last line of defense. Every robot system has multiple E-Stop buttons:\n\n- **Controller E-Stop**: Located on the robot controller cabinet. This is a large red mushroom-style button.\n- **Teach Pendant E-Stop**: Located on the teach pendant itself. Always within reach of the operator.\n- **Cell E-Stop**: Located outside the robot cell, typically near the entry gate.\n\nWhen an E-Stop is pressed, ALL robot motion immediately stops and servo power is cut. The robot will hold its position but cannot be commanded to move until the E-Stop is reset.",
                imageName: nil,
                keyPoints: [
                    "E-Stops immediately cut servo power to all axes",
                    "You must physically reset (twist/pull) the E-Stop button before resuming",
                    "Test E-Stops at the start of every shift"
                ],
                tip: "Before starting any work, locate and test EVERY E-Stop button in the cell."
            ),
            LessonSection(
                id: "safety.fence",
                title: "Safety Fence and Interlocks",
                bodyText: "Robot cells are surrounded by safety fencing with interlocked gates. When a gate is opened, the safety interlock detects it and immediately stops the robot.\n\n**Key safety fence rules:**\n- Never bypass or disable a safety interlock\n- Always close and latch the gate behind you when entering for maintenance\n- Verify the gate interlock is working before starting automatic operation\n- Safety fences must be tall enough that you cannot reach over them\n\n**Modes of operation:**\n- **AUTO mode**: Robot runs automatically. Safety fence must be closed. Full speed operation.\n- **T1 mode (Teach)**: For programming. Speed limited to 250mm/sec. Deadman switch must be held.\n- **T2 mode (Test)**: For testing programs at full speed with safety fence closed.",
                imageName: nil,
                keyPoints: [
                    "Never bypass safety interlocks",
                    "AUTO mode requires all gates closed",
                    "T1 mode limits speed to 250mm/sec for safety"
                ],
                tip: nil
            ),
            LessonSection(
                id: "safety.deadman",
                title: "The Deadman Switch",
                bodyText: "The deadman switch is a three-position enabling device on the back of the teach pendant. It is designed to detect if the operator is alert and in control.\n\n**Three positions:**\n1. **Released (open)**: Robot cannot move. This is the default safe state.\n2. **Squeezed (middle)**: Robot is enabled and can be jogged. The operator is in control.\n3. **Fully pressed (panic squeeze)**: Robot stops. This detects a panic grip response.\n\nYou must hold the deadman switch in the middle position to jog the robot or run programs in T1 mode. If you release it OR squeeze it too hard, the robot stops immediately.",
                imageName: nil,
                keyPoints: [
                    "Three positions: released, enabled (middle), panic (fully pressed)",
                    "Must be held in middle position to jog the robot",
                    "Releasing or panic-squeezing both stop the robot"
                ],
                tip: "Practice finding the middle position of the deadman switch before attempting to jog. It becomes second nature with experience."
            ),
            LessonSection(
                id: "safety.lockout",
                title: "Lockout/Tagout (LOTO)",
                bodyText: "Lockout/Tagout is the procedure used to ensure a robot is completely de-energized before maintenance work.\n\n**Basic LOTO steps:**\n1. Press the E-Stop and verify the robot has stopped\n2. Turn off the controller power disconnect\n3. Apply your personal lock to the disconnect switch\n4. Attach your identification tag\n5. Verify zero energy by attempting to start the robot\n6. Perform your maintenance work\n7. Remove your lock and tag only when work is complete\n\n**Critical rule**: Only the person who applied a lock may remove it. Never remove someone else's lock.",
                imageName: nil,
                keyPoints: [
                    "Always LOTO before entering a cell for maintenance",
                    "Each worker applies their own personal lock",
                    "Verify zero energy after locking out"
                ],
                tip: "Never take shortcuts with LOTO. It only takes one time for a serious injury to occur."
            )
        ],
        estimatedMinutes: 15,
        prerequisites: []
    )

    static let robotParts = Lesson(
        id: "fanuc.beginner.robot-parts",
        title: "Parts of a Robot",
        summary: "Learn the major components of a FANUC 6-axis industrial robot system.",
        level: .beginner,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "parts.overview",
                title: "Robot System Overview",
                bodyText: "A complete FANUC robot system consists of three main components:\n\n1. **The Robot Arm (Manipulator)**: The mechanical arm that performs the work. It has 6 axes of rotation that give it the flexibility to reach almost any position and orientation within its work envelope.\n\n2. **The Controller**: The brain of the system. It contains the computer, servo amplifiers, and power supplies that control the robot arm. The controller is typically housed in a separate cabinet.\n\n3. **The Teach Pendant**: The handheld interface used by operators to program and control the robot. It connects to the controller via a cable.",
                imageName: nil,
                keyPoints: [
                    "Three main components: arm, controller, teach pendant",
                    "The controller is the brain — it processes programs and drives motors",
                    "The teach pendant is your primary interface with the robot"
                ],
                tip: nil
            ),
            LessonSection(
                id: "parts.axes",
                title: "The 6 Axes",
                bodyText: "A standard FANUC robot has 6 axes (also called joints). Each axis is powered by a servo motor and rotates in a specific direction:\n\n- **J1 (Base rotation)**: Rotates the entire robot left and right on its base. Think of it like your waist turning.\n\n- **J2 (Shoulder)**: Moves the lower arm up and down. Like your shoulder joint.\n\n- **J3 (Elbow)**: Moves the upper arm up and down. Like your elbow.\n\n- **J4 (Wrist roll)**: Rotates the wrist section. Like rotating your forearm.\n\n- **J5 (Wrist pitch)**: Tilts the wrist up and down. Like bending your wrist.\n\n- **J6 (Wrist rotation)**: Rotates the tool flange. Like turning a screwdriver.\n\nAxes J1-J3 are called the **major axes** — they position the wrist in space. Axes J4-J6 are the **minor axes** (or wrist axes) — they orient the tool.",
                imageName: nil,
                keyPoints: [
                    "J1-J3 are major axes (position the wrist in space)",
                    "J4-J6 are minor/wrist axes (orient the tool)",
                    "Each axis has a specific range of motion with hard stops"
                ],
                tip: "When learning to jog, start with J1 only. Get comfortable with one axis before moving on."
            ),
            LessonSection(
                id: "parts.endeffector",
                title: "End Effector / Tooling",
                bodyText: "The end effector is whatever tool is attached to the J6 flange of the robot. For welding applications, this is typically:\n\n- **MIG/MAG Welding Torch**: Feeds wire and shielding gas to create an arc weld\n- **Torch Mount/Bracket**: Secures the torch to the robot flange\n- **Wire Feeder**: Feeds welding wire from the spool to the torch\n- **Cable Management**: Keeps welding cables organized along the robot arm\n\nThe end effector defines the robot's **Tool Center Point (TCP)** — the exact point at which the robot performs work. For a welding torch, the TCP is at the tip of the contact tube where the welding wire exits.",
                imageName: nil,
                keyPoints: [
                    "The end effector is the tool on the end of the robot",
                    "TCP (Tool Center Point) is where the robot performs work",
                    "For welding, the TCP is at the wire exit point of the torch"
                ],
                tip: nil
            ),
            LessonSection(
                id: "parts.controller",
                title: "The Controller Cabinet",
                bodyText: "The FANUC controller cabinet houses all the electronics that run the robot:\n\n- **Main CPU Board**: Runs the FANUC system software and your TP programs\n- **Servo Amplifiers**: Power the motors on each axis\n- **Power Supply**: Converts facility power for the robot system\n- **I/O Boards**: Handle digital and analog inputs/outputs for communicating with other equipment (welders, sensors, PLCs)\n- **E-Stop Circuit**: The safety circuit that monitors all E-Stops and interlocks\n- **Teach Pendant Port**: Where the teach pendant cable connects\n\nThe front panel of the controller typically has a power disconnect, E-Stop button, and mode switch.",
                imageName: nil,
                keyPoints: [
                    "The controller contains the CPU, servo amps, and power supply",
                    "I/O boards connect the robot to external equipment",
                    "The mode switch selects AUTO, T1, or T2 operation"
                ],
                tip: nil
            )
        ],
        estimatedMinutes: 12,
        prerequisites: ["fanuc.beginner.safety"]
    )

    static let pendantOverview = Lesson(
        id: "fanuc.beginner.pendant-overview",
        title: "Teach Pendant Overview",
        summary: "Get familiar with the FANUC iPendant layout, buttons, and display.",
        level: .beginner,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "pendant.intro",
                title: "The FANUC iPendant",
                bodyText: "The teach pendant (also called the iPendant) is your primary tool for programming and operating the robot. It is a handheld device with a touchscreen display, physical buttons, and the deadman switch on the back.\n\nYou will use the teach pendant to:\n- Jog (manually move) the robot\n- Create and edit programs\n- Teach positions to the robot\n- Monitor robot status\n- Start and stop programs\n- Respond to alarms and errors",
                imageName: nil,
                keyPoints: [
                    "The teach pendant is your main interface with the robot",
                    "It has both a touchscreen and physical buttons",
                    "The deadman switch is on the back"
                ],
                tip: "Try the Simulator tab to practice with a virtual teach pendant!"
            ),
            LessonSection(
                id: "pendant.display",
                title: "The Display Screen",
                bodyText: "The iPendant display shows critical information:\n\n**Status Bar (top)**: Shows current program name, line number, and execution status.\n\n**Main Display Area**: Shows different screens depending on what you're doing — position display, program editor, menu screens, etc.\n\n**Position Display**: When jogging, shows the current position of the robot in the selected coordinate frame:\n- **Joint**: Shows J1-J6 values in degrees\n- **World**: Shows X, Y, Z position (mm) and W, P, R orientation (degrees)\n- **Tool**: Shows position relative to the tool frame\n\n**Speed Override**: Displayed as a percentage (1-100%). Controls how fast the robot moves when jogging or running programs.",
                imageName: nil,
                keyPoints: [
                    "The status bar shows program and execution info",
                    "Position display shows current robot position",
                    "Speed override controls robot speed (1-100%)"
                ],
                tip: nil
            ),
            LessonSection(
                id: "pendant.buttons",
                title: "Key Buttons",
                bodyText: "Important physical buttons on the teach pendant:\n\n**Jog Keys**: Two columns of buttons (+ and -) for moving each axis. Which axes they control depends on the coordinate frame selected.\n\n**COORD Button**: Cycles through coordinate frames: Joint, World, Tool, User.\n\n**Speed Override Keys**: +/- buttons to increase or decrease the speed override percentage.\n\n**SHIFT Key**: Must be held along with the deadman switch to enable jogging.\n\n**RESET**: Clears alarms and faults.\n\n**FWD / BWD**: Steps through a program line by line (forward/backward). Used for testing programs in step mode.\n\n**ENTER**: Confirms selections and entries.",
                imageName: nil,
                keyPoints: [
                    "Jog keys move the robot axis by axis",
                    "COORD button switches between Joint/World/Tool frames",
                    "SHIFT + Deadman must be held to enable jogging"
                ],
                tip: nil
            )
        ],
        estimatedMinutes: 10,
        prerequisites: ["fanuc.beginner.robot-parts"]
    )

    static let jointJogging = Lesson(
        id: "fanuc.beginner.joint-jogging",
        title: "Basic Jogging in Joint Mode",
        summary: "Learn to manually move the robot using joint-by-joint jogging.",
        level: .beginner,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "jog.what",
                title: "What is Jogging?",
                bodyText: "Jogging means manually moving the robot using the teach pendant. This is how you position the robot when programming — you jog it to each position you want to teach.\n\n**Joint jogging** moves one axis at a time. When you press the J1+ button, only J1 rotates in the positive direction. This is the simplest and safest way to jog when you're learning.\n\nTo jog the robot, you need:\n1. The robot in T1 (Teach) mode\n2. The deadman switch held in the middle position\n3. The SHIFT key held down\n4. Press the desired jog key (+/-) for the axis you want to move",
                imageName: nil,
                keyPoints: [
                    "Jogging = manually moving the robot with the teach pendant",
                    "Joint mode moves one axis at a time",
                    "Requires: T1 mode + deadman + SHIFT + jog key"
                ],
                tip: "Always start at low speed (1-5%) when learning to jog!"
            ),
            LessonSection(
                id: "jog.speed",
                title: "Speed Override",
                bodyText: "The speed override controls how fast the robot moves when jogging. It is displayed as a percentage on the teach pendant screen.\n\n**Speed guidelines for jogging:**\n- **1-5%**: Very slow. Use when learning or when the robot is close to obstacles.\n- **10-25%**: Moderate speed. Good for general positioning once you're comfortable.\n- **50%+**: Fast. Only use when you have plenty of clearance and experience.\n\nYou can adjust speed using the +/- speed keys on the teach pendant. In T1 mode, the maximum speed is limited to 250mm/sec regardless of the override percentage.\n\n**Important**: Always start at a low speed override. You can always increase it once you feel comfortable with how the robot responds.",
                imageName: nil,
                keyPoints: [
                    "Start at 1-5% speed when learning",
                    "T1 mode limits maximum speed to 250mm/sec",
                    "Use speed override keys to adjust up or down"
                ],
                tip: "Experienced operators typically jog at 10-25% for normal work. There's no prize for being fast — accuracy matters more."
            ),
            LessonSection(
                id: "jog.practice",
                title: "Practice Exercise",
                bodyText: "Try this exercise in the Simulator tab:\n\n1. Set the coordinate frame to JOINT\n2. Set speed override to 5%\n3. Jog J1 in the positive direction — watch the value increase\n4. Jog J1 in the negative direction — watch it decrease\n5. Try jogging J2, J3, J4, J5, and J6 one at a time\n6. Notice how each axis moves independently\n7. Try increasing the speed to 10% and feel the difference\n\n**Observation**: Notice that J1 rotates the entire robot. J2 and J3 move the arm up and down. J4, J5, and J6 orient the wrist/tool.\n\nOnce you're comfortable jogging each axis individually, try positioning the robot to a specific location by combining multiple axis movements.",
                imageName: nil,
                keyPoints: [
                    "Practice one axis at a time before combining movements",
                    "J1 rotates the whole robot, J2/J3 move the arm",
                    "J4/J5/J6 orient the wrist and tool"
                ],
                tip: "Go to the Simulator tab to practice jogging with the virtual teach pendant!"
            )
        ],
        estimatedMinutes: 10,
        prerequisites: ["fanuc.beginner.pendant-overview"]
    )

    static let coordinateSystems = Lesson(
        id: "fanuc.beginner.coordinates",
        title: "Coordinate Systems Explained",
        summary: "Understand the difference between Joint, World, and Tool coordinate frames.",
        level: .beginner,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "coord.overview",
                title: "Why Different Coordinate Systems?",
                bodyText: "When you jog a robot, you need to tell it HOW to move. Coordinate systems (also called frames) determine the direction of motion when you press the jog keys.\n\nThink of it this way: if someone says \"move right,\" the answer depends on your reference frame. Right relative to the robot base? Right relative to the tool? Right relative to the room?\n\nFANUC provides three main coordinate frames:\n- **Joint**: Moves individual axes (J1-J6)\n- **World**: Moves in straight lines relative to the robot base (X, Y, Z)\n- **Tool**: Moves relative to the tool orientation",
                imageName: nil,
                keyPoints: [
                    "Coordinate frames define the direction of jog motion",
                    "Different frames are useful for different tasks",
                    "Joint, World, and Tool are the three main frames"
                ],
                tip: nil
            ),
            LessonSection(
                id: "coord.joint",
                title: "Joint Coordinate Frame",
                bodyText: "In **Joint** mode, each jog key moves one specific axis:\n- J1+/- rotates the base\n- J2+/- moves the shoulder\n- J3+/- moves the elbow\n- J4+/- rotates the forearm\n- J5+/- bends the wrist\n- J6+/- rotates the tool\n\n**When to use Joint mode:**\n- Moving the robot large distances\n- Getting out of tight spots\n- Moving to a general area before fine positioning\n- When you're learning (it's the most predictable)\n\n**Advantage**: Simple and predictable. One button = one axis.\n**Disadvantage**: Hard to move in a straight line. Multiple axes need to coordinate for linear motion.",
                imageName: nil,
                keyPoints: [
                    "Each button controls exactly one axis",
                    "Best for large movements and general positioning",
                    "Most predictable for beginners"
                ],
                tip: nil
            ),
            LessonSection(
                id: "coord.world",
                title: "World Coordinate Frame",
                bodyText: "In **World** mode, the jog keys move the tool in straight lines relative to the robot's base frame:\n- X+/- moves left/right\n- Y+/- moves forward/backward\n- Z+/- moves up/down\n- W+/- rotates around X axis\n- P+/- rotates around Y axis\n- R+/- rotates around Z axis\n\n**When to use World mode:**\n- Moving the tool in a straight line\n- Precise positioning near a workpiece\n- When you need to move in a specific direction (like straight up)\n\n**Advantage**: Tool moves in predictable straight lines.\n**Disadvantage**: Multiple robot axes move simultaneously, which can be surprising. Near singularities (certain arm configurations), motion may be unpredictable.",
                imageName: nil,
                keyPoints: [
                    "X/Y/Z move in straight lines relative to the robot base",
                    "W/P/R control orientation (rotation)",
                    "Best for precise, linear positioning"
                ],
                tip: "Watch all parts of the robot arm when jogging in World mode — multiple axes move at once!"
            ),
            LessonSection(
                id: "coord.tool",
                title: "Tool Coordinate Frame",
                bodyText: "In **Tool** mode, the jog keys move relative to the tool's current orientation:\n- The directions shift based on how the tool is currently oriented\n- If the tool is tilted, \"Z+\" moves along the tool's axis, not straight up\n\n**When to use Tool mode:**\n- Fine positioning of the welding torch relative to the workpiece\n- Adjusting stick-out distance (moving along the torch axis)\n- When the tool orientation matters more than world direction\n\n**For welding**: Tool mode is especially useful because Z+ typically moves along the welding wire direction. This lets you adjust the distance from the torch tip to the workpiece (stick-out) without changing the torch angle.",
                imageName: nil,
                keyPoints: [
                    "Directions are relative to the tool orientation",
                    "Z+ typically moves along the tool axis",
                    "Essential for fine welding torch positioning"
                ],
                tip: "For welding, Tool Z is your best friend for adjusting stick-out distance."
            )
        ],
        estimatedMinutes: 12,
        prerequisites: ["fanuc.beginner.joint-jogging"]
    )

    static let pendantButtons = Lesson(
        id: "fanuc.beginner.pendant-buttons",
        title: "Pendant Button Functions",
        summary: "Learn what every button on the FANUC iPendant does and when to use it.",
        level: .beginner,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "buttons.estop",
                title: "E-Stop and Deadman Review",
                bodyText: "Before diving into the other buttons, let's revisit the two most critical controls on the teach pendant: the E-Stop and the deadman switch.\n\n**E-Stop location**: The teach pendant E-Stop is the large red mushroom button located at the top of the pendant. It is intentionally placed where you can hit it quickly without looking. The button has a yellow ring around its base. When pressed, it locks in the depressed position. To release it, twist the button clockwise (some models require a pull after twisting).\n\n**Deadman switch review**: The deadman switch is located on the back of the pendant where your fingers naturally grip. Remember the three positions: released (robot disabled), middle squeeze (robot enabled), and full panic squeeze (robot disabled). You must hold the deadman in the middle position along with the SHIFT key to jog the robot or step through a program in T1 mode.\n\n**Why this matters**: In an emergency your instinct is either to let go or to grip hard. Both of those reactions will stop the robot. The E-Stop is your backup if anything unexpected happens. Always know exactly where both controls are before you begin any work. Take a moment each time you pick up the pendant to confirm the E-Stop is within thumb reach and the deadman feels correct in your grip.",
                imageName: nil,
                keyPoints: [
                    "The E-Stop is the red mushroom button at the top of the pendant with a yellow ring",
                    "Twist the E-Stop clockwise to release it after pressing",
                    "The deadman switch on the back must be held in the middle position to enable motion"
                ],
                tip: "Every time you pick up the pendant, test the E-Stop and deadman before doing anything else."
            ),
            LessonSection(
                id: "buttons.fkeys",
                title: "Function Keys F1-F5",
                bodyText: "Along the top of the teach pendant display are five function keys labeled F1 through F5. These keys are context-sensitive, meaning their function changes depending on which screen you are currently viewing. The active function for each key is shown in a label bar at the bottom of the display directly above the physical key.\n\n**Program Editor screen**: When you are in the program editor, the function keys typically map to:\n- **F1 — POINT**: Teaches the current robot position and inserts a motion instruction at the cursor\n- **F2 — TOUCHUP**: Re-records the position for an existing instruction without changing the motion type\n- **F3 — INSERT**: Inserts a blank line or a new instruction at the cursor location\n- **F4 — DELETE**: Deletes the currently selected line or instruction\n- **F5 — EDIT**: Opens an edit submenu for modifying instruction parameters such as speed, motion type, or termination type\n\n**Other screens**: On the SELECT screen (program list), F2 is CREATE (to make a new program) and F3 is DELETE (to remove a program). On the STATUS screen, the function keys may show options for viewing different status pages. On alarm screens, F4 is typically CLEAR to acknowledge alarms.\n\n**Key takeaway**: Always glance at the label bar above the function keys before pressing one. Because the labels change with every screen, pressing a function key without checking can lead to unintended actions like deleting a line when you meant to insert one.",
                imageName: nil,
                keyPoints: [
                    "F1-F5 are context-sensitive and change function based on the current screen",
                    "In the program editor: F1=POINT, F2=TOUCHUP, F3=INSERT, F4=DELETE, F5=EDIT",
                    "Always check the on-screen labels before pressing a function key"
                ],
                tip: "If you accidentally press the wrong function key, don't panic. Most actions can be undone or you can press BACKSPACE to cancel before confirming."
            ),
            LessonSection(
                id: "buttons.syskeys",
                title: "Navigation and System Keys",
                bodyText: "Beyond the function keys, the teach pendant has several dedicated system keys that provide quick access to important screens and common actions. Learning these keys will help you navigate the pendant interface efficiently.\n\n**MENU**: Opens the main menu from any screen. The main menu gives you access to every system function: I/O, Setup, Status, Alarms, Diagnostics, and more. Think of MENU as your home button — when you are lost, press MENU to get back to a known starting point.\n\n**SELECT**: Opens the program list directly. This is a shortcut so you don't have to go through the main menu every time you want to open a different program. The SELECT screen shows all TP programs stored on the controller.\n\n**ENTER**: Confirms your current selection or input. When the pendant asks you to confirm an action (like deleting a line), you press ENTER to proceed. It is also used to finish typing a value such as a speed percentage or register number.\n\n**BACKSPACE**: Deletes the character to the left of the cursor when entering text or numbers. It can also cancel an operation that is waiting for confirmation. Think of it as both a delete key and an escape key.\n\n**COORD**: Cycles through the available coordinate frames — Joint, World, Tool, and User. Each press advances to the next frame. The current frame is displayed on screen so you always know which mode you are in.\n\n**SHIFT**: An enabling key that must be held along with the deadman switch to jog the robot. SHIFT is also required when pressing FWD or BWD to execute program lines. This two-key requirement is a safety measure to prevent accidental motion.\n\n**Arrow keys**: The four directional arrow keys let you move the cursor around menus, program lines, and input fields. Up/Down scroll through lists and program instructions. Left/Right move within a line or between fields.",
                imageName: nil,
                keyPoints: [
                    "MENU opens the main menu; SELECT opens the program list directly",
                    "COORD cycles through Joint, World, Tool, and User frames",
                    "SHIFT must be held to enable jogging and program execution in T1 mode",
                    "Arrow keys navigate menus, program lines, and input fields"
                ],
                tip: "When in doubt, press MENU to return to the main menu. It works from almost every screen."
            ),
            LessonSection(
                id: "buttons.numkeys",
                title: "Numeric Keypad and Speed Keys",
                bodyText: "The right side of the teach pendant has a standard numeric keypad (0-9) along with dedicated speed adjustment keys. These are used frequently during programming and operation.\n\n**Numeric keypad (0-9)**: Used to type numerical values whenever the system prompts for input. Common uses include:\n- Typing a position register number (e.g., P[5]) when editing a motion instruction\n- Entering a speed value (e.g., 100 mm/sec or 50%) in a motion instruction\n- Typing a program name that includes numbers (e.g., TEST_01)\n- Entering values into data registers (R[1] = 10)\n\nWhen the pendant is waiting for numeric input, a cursor appears on screen. Type the digits using the keypad and press ENTER to confirm. If you make a mistake, use BACKSPACE to delete digits before pressing ENTER.\n\n**Speed keys (SPD+ / SPD-)**: These dedicated buttons increase or decrease the speed override percentage. Each press changes the speed by a set increment (typically 1% or 5% depending on the controller configuration). The current speed override is always displayed on the pendant screen.\n\n**How speed and numeric input interact**: When you are editing a motion instruction's speed parameter, you type the desired speed using the numeric keypad (for example, 500 for 500mm/sec). The speed override keys, on the other hand, control the global speed override that scales all motion. A motion programmed at 500mm/sec with a 50% override will actually run at 250mm/sec.\n\n**Practical tip**: During jogging, keep your thumb near the SPD- key so you can quickly slow down if the robot moves in an unexpected direction. It is much safer to start slow and speed up than to start fast and react to a problem.",
                imageName: nil,
                keyPoints: [
                    "The numeric keypad (0-9) is used to enter values like speeds, register numbers, and program names",
                    "SPD+ and SPD- adjust the global speed override percentage",
                    "Always press ENTER after typing a numeric value to confirm it"
                ],
                tip: "Keep your thumb near SPD- when jogging so you can reduce speed instantly if something looks wrong."
            )
        ],
        estimatedMinutes: 10,
        prerequisites: ["fanuc.beginner.pendant-overview"]
    )

    static let firstProgram = Lesson(
        id: "fanuc.beginner.first-program",
        title: "Your First Program Walkthrough",
        summary: "Step-by-step guide to creating your first simple 3-point TP program.",
        level: .beginner,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "firstprog.plan",
                title: "Planning Your First Program",
                bodyText: "Before you touch the teach pendant, take a moment to plan what your first program will do. Even a simple program benefits from a few seconds of forethought.\n\n**What is a TP program?** A TP (Teach Pendant) program is a list of instructions that the robot executes in order. The most basic instructions are motion instructions that tell the robot to move to a taught position. More advanced programs include logic, I/O commands, and welding instructions, but every program starts with simple motion.\n\n**Your first program: Touch Three Points**\nWe will create a program called TEST_01 that moves the robot to three positions and back. This is the simplest useful program and it teaches the fundamental workflow you will use for every program you write.\n\n**Think about your path**:\n- **P[1] — Approach position**: A safe position above the work area where the robot starts and ends. This keeps the robot clear of fixtures and parts during loading.\n- **P[2] — Work position 1**: The first point where the robot performs work (or in our case, simply visits).\n- **P[3] — Work position 2**: A second point the robot visits.\n\n**Motion planning**: Think about how the robot will move between points. Will it move in a straight line (Linear motion) or take the fastest joint path (Joint motion)? For this first program we will use Joint motion, which is simpler and avoids singularity issues.\n\n**Safety planning**: Before creating any program, identify a safe home or approach position. The robot should always start and end at a known safe location. This makes it predictable for operators and prevents collisions during program start.",
                imageName: nil,
                keyPoints: [
                    "A TP program is a sequence of motion and logic instructions executed in order",
                    "Plan your positions before programming: approach, work points, and retract",
                    "Always start and end at a safe home or approach position"
                ],
                tip: "Sketch your planned positions on paper before you start teaching. It helps you think through the path and avoid collisions."
            ),
            LessonSection(
                id: "firstprog.create",
                title: "Creating the Program",
                bodyText: "Now let's create the program on the teach pendant. Follow these steps carefully.\n\n**Step 1 — Open the program list**: Press the SELECT key on the teach pendant. This opens the program list screen showing all TP programs currently stored on the controller. If this is a new or clean controller, the list may be empty or contain only system programs.\n\n**Step 2 — Create a new program**: Press F2 (CREATE). The pendant will prompt you to enter a program name. The cursor will be blinking in a text entry field at the top of the screen.\n\n**Step 3 — Type the program name**: Using the keypad and letter keys, type TEST_01. Program names on FANUC controllers follow these rules:\n- Maximum 8 characters (some controllers allow more)\n- Letters, numbers, and underscores only\n- No spaces allowed\n- Names are not case-sensitive (test_01 and TEST_01 are the same)\n\n**Step 4 — Confirm**: Press ENTER. The controller creates the program and opens it in the program editor. You will see an empty program that looks something like this on the display:\n\n1/1\n[END]\n\nThe cursor is on line 1, which currently shows [END] — this marks the end of the program. As you add instructions, they will be inserted above [END].\n\n**Understanding the editor**: The program editor shows one instruction per line, with a line number on the left. The cursor (highlighted line) indicates where new instructions will be inserted. The status bar at the top shows the program name (TEST_01) and your current line position.\n\n**What the function keys do now**: Notice the labels above F1-F5 have changed for the program editor context. F1 now shows POINT (for teaching positions), which is exactly what we need next.",
                imageName: nil,
                keyPoints: [
                    "Press SELECT to open the program list, then F2 (CREATE) to make a new program",
                    "Program names can be up to 8 characters with letters, numbers, and underscores",
                    "After creation, the editor opens with just [END] marking the program's end"
                ],
                tip: "Use short, descriptive program names. Names like WELD_01 or PICK_A are clearer than PROG1 when you have dozens of programs."
            ),
            LessonSection(
                id: "firstprog.teach",
                title: "Teaching Positions",
                bodyText: "With the empty program open in the editor, it is time to teach positions. This is the core of robot programming: you physically move the robot to each desired position and record it.\n\n**Teaching P[1] — the approach position**:\n1. Make sure you are in T1 mode with the deadman held in the middle position\n2. Using the jog keys (in Joint or World mode), move the robot to a safe position above your work area. This is your approach position.\n3. Set the speed override to a comfortable level (5-10% while learning)\n4. Once the robot is in position, look at the program editor. The cursor should be on line 1 at [END]\n5. Press F1 (POINT). A menu appears asking you to choose the motion type:\n   - **J** — Joint motion (fastest path, axes move independently)\n   - **L** — Linear motion (straight line path)\n   - **C** — Circular motion (arc path)\n6. Select **J** for Joint motion\n7. Enter the speed: type 50 and press ENTER for 50% speed\n8. Select the termination type: choose **FINE** (robot stops exactly at the point)\n\nThe pendant records the current robot position as P[1] and inserts a line:\n  1: J P[1] 50% FINE\n\nThis means: move with Joint motion to P[1] at 50% speed and stop precisely at the point.\n\n**Teaching P[2] and P[3]**:\n1. Jog the robot to your second position (work position 1)\n2. Press F1 (POINT) again, choose J motion, 50%, FINE\n3. The pendant records P[2] and inserts: 2: J P[2] 50% FINE\n4. Jog to your third position (work position 2)\n5. Press F1 (POINT) once more, choose J motion, 50%, FINE\n6. The pendant records P[3] and inserts: 3: J P[3] 50% FINE\n\n**Your program now has three lines**:\n  1: J P[1] 50% FINE\n  2: J P[2] 50% FINE\n  3: J P[3] 50% FINE\n  [END]\n\nEach line represents a motion instruction. The robot will execute them in order: move to P[1], then P[2], then P[3], then stop.",
                imageName: nil,
                keyPoints: [
                    "Press F1 (POINT) to teach the current robot position and add a motion instruction",
                    "Choose J (Joint) motion for simple programs — it is the most forgiving motion type",
                    "FINE termination means the robot stops precisely at the point before moving to the next line"
                ],
                tip: "Double-check each position before pressing F1. Once taught, you can re-record a position with F2 (TOUCHUP), but it is easier to get it right the first time."
            ),
            LessonSection(
                id: "firstprog.run",
                title: "Running and Testing",
                bodyText: "Your program has three motion instructions. Before running it at full speed, you need to test it carefully. Always test a new program in step mode first.\n\n**Step mode testing**:\nStep mode executes one line at a time. This lets you verify each motion before proceeding to the next.\n\n1. Make sure you are in T1 mode with a low speed override (5-10%)\n2. Move the cursor to line 1 of your program using the arrow keys\n3. Hold the deadman switch in the middle position\n4. Hold SHIFT and press FWD (forward). The robot executes line 1 and moves to P[1]\n5. Watch the robot carefully as it moves. Is the path clear? Did it go where you expected?\n6. Press SHIFT + FWD again. The robot executes line 2 and moves to P[2]\n7. Continue stepping through each line, watching the robot at every step\n8. When the cursor reaches [END], the program is finished\n\n**What to watch for during testing**:\n- Does the robot come close to any obstacles, fixtures, or the workpiece?\n- Are the positions accurate — is the robot where you want it to be?\n- Are the motions smooth, or does the robot make unexpected movements?\n- Is the speed appropriate for the task?\n\n**Adjusting positions**: If a position is not quite right, jog the robot to the corrected location, move the cursor to that line, and press F2 (TOUCHUP) to re-record the position without changing the motion type or speed.\n\n**Continuous run**: Once you are satisfied with the step-by-step test, you can run the program continuously:\n1. Move the cursor back to line 1\n2. Hold the deadman and SHIFT\n3. Press and hold FWD — the robot will run through all lines continuously\n4. Release FWD or SHIFT to pause at any time\n\n**Speed adjustment**: Start your continuous run at a low speed override (10-20%). Gradually increase the speed on subsequent runs as you gain confidence in the program. Never jump straight to full speed on a new program.\n\n**Congratulations**: You have just created, taught, and tested your first TP program. This same workflow — plan, create, teach, test — applies to every program you will ever write, from simple moves to complex welding routines.",
                imageName: nil,
                keyPoints: [
                    "Always test new programs in step mode (SHIFT+FWD one line at a time) before continuous run",
                    "Use low speed override (5-10%) during initial testing",
                    "Use F2 (TOUCHUP) to re-record a position if it needs adjustment",
                    "For continuous run, hold SHIFT+FWD — release either key to pause"
                ],
                tip: "Make it a habit: new program means step mode first, low speed, watch every motion. Then gradually increase speed over several runs."
            )
        ],
        estimatedMinutes: 15,
        prerequisites: ["fanuc.beginner.pendant-buttons"]
    )
}
