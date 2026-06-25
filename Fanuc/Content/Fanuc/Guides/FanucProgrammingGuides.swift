import Foundation

struct FanucProgrammingGuides {
    static let all: [ProgrammingGuide] = beginner + intermediate + advanced

    // MARK: - Beginner Guides

    static let beginner: [ProgrammingGuide] = [
        createNewProgram,
        teachYourFirstPoint,
        simplePickAndPlace,
        yourFirstWeldProgram,
        programExitAndAbort
    ]

    // MARK: - Intermediate Guides

    static let intermediate: [ProgrammingGuide] = [
        straightLineWeld,
        multiPassWeld,
        weldScheduleSetup,
        usingRegisters,
        programBranching
    ]

    // MARK: - Advanced Guides

    static let advanced: [ProgrammingGuide] = [
        arcStartEndRoutines,
        weaveWelding,
        touchSensing,
        errorRecovery,
        productionProgram
    ]

    // MARK: - Beginner: Create a New Program

    static let createNewProgram = ProgrammingGuide(
        id: "guide.beginner.create_program",
        title: "Creating a New TP Program",
        summary: "How to create, name, and set up a brand new Teach Pendant program from scratch.",
        level: .beginner,
        category: .gettingStarted,
        tags: ["create", "new program", "TP program", "teach pendant", "setup", "beginner"],
        steps: [
            GuideStep(
                id: "create.1",
                stepNumber: 1,
                title: "Access the Program Select Screen",
                body: "Press the SELECT key on the teach pendant. This opens the program list screen showing all programs currently stored in the controller. You will see a list of existing programs (if any) sorted alphabetically.",
                codeExample: nil,
                warning: "Make sure you are in T1 (Teach) mode before creating or editing programs. The mode switch is on the controller cabinet.",
                tip: nil
            ),
            GuideStep(
                id: "create.2",
                stepNumber: 2,
                title: "Open the Create Menu",
                body: "Press F2 [CREATE]. A dialog box will appear asking you to name your new program. The cursor will be in the name entry field.",
                codeExample: nil,
                warning: nil,
                tip: "If you don't see F2 [CREATE], press the NEXT key to cycle through the function key options at the bottom of the screen."
            ),
            GuideStep(
                id: "create.3",
                stepNumber: 3,
                title: "Name Your Program",
                body: "Type a name for your program using the keypad. Program names can be up to 8 characters long and should be descriptive. Common naming conventions:\n\n- WELD01 - First weld program\n- MAIN - Main calling program\n- PICK01 - Pick and place routine\n- HOME - Return to home position\n\nPress ENTER when done typing the name.",
                codeExample: "Program name: WELD01",
                warning: "Program names are limited to 8 characters. Use letters and numbers only. No spaces allowed.",
                tip: "Use a consistent naming convention from the start. It saves time when you have dozens of programs later."
            ),
            GuideStep(
                id: "create.4",
                stepNumber: 4,
                title: "Understand the Empty Program",
                body: "Your new program will open in the editor and look like this. Every TP program starts with a header line and an end statement. All your instructions will go between these two lines.",
                codeExample: "/PROG WELD01\n   1:  ;\n   2:  ;\n/END",
                warning: nil,
                tip: "The semicolons represent blank/comment lines. You'll replace these with motion and weld instructions."
            ),
            GuideStep(
                id: "create.5",
                stepNumber: 5,
                title: "Set Program Attributes (Optional)",
                body: "Press ENTER on the program header line to view/edit program attributes:\n\n- Comment: A longer description of what the program does\n- Default Speed: The speed used when no speed is specified\n- Line Tracking: Enable if using conveyor tracking\n- Group Mask: Which robot group this program controls (usually 1,*,*,*,*)",
                codeExample: nil,
                warning: nil,
                tip: "Adding a comment is highly recommended. When you have 50+ programs, comments help you remember what each one does."
            )
        ]
    )

    // MARK: - Beginner: Teach Your First Point

    static let teachYourFirstPoint = ProgrammingGuide(
        id: "guide.beginner.teach_point",
        title: "Teaching Your First Position",
        summary: "Step-by-step guide to jogging the robot and recording (teaching) a position point.",
        level: .beginner,
        category: .basicProgram,
        tags: ["teach", "position", "point", "jog", "record", "P[]", "move"],
        steps: [
            GuideStep(
                id: "teach.1",
                stepNumber: 1,
                title: "Open Your Program",
                body: "Press SELECT, find your program in the list, and press ENTER to open it. You should see the program editor with the cursor on a line where you want to add a motion instruction.",
                codeExample: nil,
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "teach.2",
                stepNumber: 2,
                title: "Jog the Robot to Position",
                body: "Use the jog keys to move the robot to where you want it to go. Select the appropriate coordinate frame:\n\n- JOINT: Moves individual joints (J1-J6). Best for large moves.\n- WORLD: Moves in X, Y, Z directions. Best for precise positioning.\n- TOOL: Moves relative to the tool tip. Best for fine adjustments near the workpiece.\n\nToggle coordinate frames by pressing the COORD key.",
                codeExample: nil,
                warning: "Always hold the deadman switch while jogging. Keep speed low (under 10%) when near the workpiece.",
                tip: "Start with JOINT frame for big moves, switch to WORLD or TOOL for fine positioning near the work."
            ),
            GuideStep(
                id: "teach.3",
                stepNumber: 3,
                title: "Record the Position",
                body: "Once the robot is at the desired location, press SHIFT + F1 [POINT]. This records the current robot position and creates a motion instruction. The instruction will look like this:",
                codeExample: "   1:J P[1] 50% FINE ;",
                warning: nil,
                tip: "The position data (P[1]) stores all six joint angles. You can re-teach a point later by moving to the new position and pressing SHIFT + F5 [TOUCHUP]."
            ),
            GuideStep(
                id: "teach.4",
                stepNumber: 4,
                title: "Understand the Motion Line",
                body: "Each part of the motion instruction has meaning:\n\n- J = Joint motion type (can also be L for Linear or C for Circular)\n- P[1] = Position register number (stores the taught coordinates)\n- 50% = Speed (percentage of maximum for Joint moves, mm/sec for Linear)\n- FINE = Termination type (FINE = stop at point, CNT = continuous/blended motion)\n\nYou can modify any of these by moving the cursor to that field and pressing F4 [CHOICE] or typing a new value.",
                codeExample: "J P[1] 50% FINE    -- Joint move, stop precisely\nL P[2] 500mm/sec CNT100  -- Linear move, blend through",
                warning: nil,
                tip: "Use FINE termination for your first and last points. Use CNT for intermediate points where the robot doesn't need to stop."
            ),
            GuideStep(
                id: "teach.5",
                stepNumber: 5,
                title: "Teach Additional Points",
                body: "Move the cursor to the next blank line using the arrow keys. Jog to the next position and press SHIFT + F1 [POINT] again. The controller will automatically assign the next position number (P[2], P[3], etc.).\n\nRepeat this process for all positions in your program path.",
                codeExample: "   1:J P[1] 100% FINE ;\n   2:L P[2] 500mm/sec FINE ;\n   3:L P[3] 200mm/sec CNT100 ;\n   4:L P[4] 500mm/sec FINE ;",
                warning: nil,
                tip: "Test your program frequently by pressing SHIFT + FWD to step through one line at a time."
            )
        ]
    )

    // MARK: - Beginner: Simple Pick and Place

    static let simplePickAndPlace = ProgrammingGuide(
        id: "guide.beginner.pick_place",
        title: "Simple Pick and Place Program",
        summary: "Build a complete pick-and-place program with approach points, grip, and release.",
        level: .beginner,
        category: .basicProgram,
        tags: ["pick and place", "gripper", "digital output", "DO", "approach", "complete program"],
        steps: [
            GuideStep(
                id: "pick.1",
                stepNumber: 1,
                title: "Plan Your Path",
                body: "Before teaching any points, plan the robot's path:\n\n1. HOME - Safe starting position\n2. APPROACH_PICK - Above the pick location (safe height)\n3. PICK - At the part (gripper closes here)\n4. DEPART_PICK - Back up above the pick\n5. APPROACH_PLACE - Above the place location\n6. PLACE - At the place location (gripper opens)\n7. DEPART_PLACE - Back up above the place\n8. HOME - Return to start\n\nApproach and depart points prevent collisions with fixtures.",
                codeExample: nil,
                warning: nil,
                tip: "Always include approach and depart points. Moving directly between pick and place can cause collisions."
            ),
            GuideStep(
                id: "pick.2",
                stepNumber: 2,
                title: "Teach All Points",
                body: "Create a new program called PICK01. Jog to each position and teach the points in order. Use Joint moves (J) for large movements and Linear moves (L) for approach/depart moves near the workpiece.",
                codeExample: "   1:J P[1] 100% FINE ;        --HOME\n   2:J P[2] 75% FINE ;         --APPROACH PICK\n   3:L P[3] 200mm/sec FINE ;   --PICK\n   4:L P[4] 200mm/sec FINE ;   --DEPART PICK\n   5:J P[5] 75% FINE ;         --APPROACH PLACE\n   6:L P[6] 200mm/sec FINE ;   --PLACE\n   7:L P[7] 200mm/sec FINE ;   --DEPART PLACE\n   8:J P[1] 100% FINE ;        --HOME",
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "pick.3",
                stepNumber: 3,
                title: "Add Gripper Commands",
                body: "You need to add digital output (DO) instructions to control the gripper. Position the cursor after the PICK move and before DEPART_PICK.\n\nPress F1 [INST] > I/O > DO to insert a digital output instruction.\n\n- DO[1]=ON closes the gripper (picks up the part)\n- DO[1]=OFF opens the gripper (releases the part)\n\nAdd a WAIT instruction after each DO command to give the gripper time to actuate.",
                codeExample: "   3:L P[3] 200mm/sec FINE ;   --PICK\n   4:  WAIT  .50(sec) ;\n   5:  DO[1:Gripper]=ON ;\n   6:  WAIT  .50(sec) ;\n   7:L P[4] 200mm/sec FINE ;   --DEPART PICK",
                warning: "Verify the correct DO number for your gripper. Using the wrong output could activate another device unexpectedly.",
                tip: "Label your I/O signals (e.g., DO[1:Gripper]) so the program is easy to read."
            ),
            GuideStep(
                id: "pick.4",
                stepNumber: 4,
                title: "Complete Program",
                body: "Your finished program should look like this. It moves to pick, closes gripper, moves to place, opens gripper, and returns home.",
                codeExample: "/PROG PICK01\n   1:J P[1] 100% FINE ;         --HOME\n   2:J P[2] 75% FINE ;          --APPROACH PICK\n   3:L P[3] 200mm/sec FINE ;    --PICK\n   4:  WAIT  .50(sec) ;\n   5:  DO[1:Gripper]=ON ;\n   6:  WAIT  .50(sec) ;\n   7:L P[4] 200mm/sec FINE ;    --DEPART PICK\n   8:J P[5] 75% FINE ;          --APPROACH PLACE\n   9:L P[6] 200mm/sec FINE ;    --PLACE\n  10:  WAIT  .50(sec) ;\n  11:  DO[1:Gripper]=OFF ;\n  12:  WAIT  .50(sec) ;\n  13:L P[7] 200mm/sec FINE ;    --DEPART PLACE\n  14:J P[1] 100% FINE ;         --HOME\n/END",
                warning: nil,
                tip: "Test at slow speed first (reduce override to 5-10%). Step through line by line with SHIFT+FWD before running continuously."
            )
        ]
    )

    // MARK: - Beginner: Your First Weld Program

    static let yourFirstWeldProgram = ProgrammingGuide(
        id: "guide.beginner.first_weld",
        title: "Your First Weld Program",
        summary: "Create a simple single-pass straight line weld from start to finish, including arc start and arc end.",
        level: .beginner,
        category: .weldExecution,
        tags: ["weld", "arc start", "arc end", "first weld", "straight line", "basic weld", "MIG", "GMAW"],
        steps: [
            GuideStep(
                id: "firstweld.1",
                stepNumber: 1,
                title: "Understand the Weld Program Structure",
                body: "Every weld program follows a basic pattern:\n\n1. Move to approach position (above the weld start)\n2. Move to weld start position\n3. ARC START - Begin welding (wire feeds, gas flows, arc strikes)\n4. Move along the weld path\n5. ARC END - Stop welding\n6. Move to depart position\n\nThe ARC START and ARC END instructions are special welding commands that control the welder power supply through the robot controller.",
                codeExample: nil,
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "firstweld.2",
                stepNumber: 2,
                title: "Create Program and Teach Approach Point",
                body: "Create a new program called WELD01. Teach your first point as an approach position about 50-100mm above where the weld will start. Use a Joint move at moderate speed.",
                codeExample: "   1:J P[1] 50% FINE ;   --APPROACH",
                warning: "Never start a weld program with the robot already at the weld position. Always approach from a safe standoff distance.",
                tip: nil
            ),
            GuideStep(
                id: "firstweld.3",
                stepNumber: 3,
                title: "Teach the Weld Start Point",
                body: "Jog the robot to the exact position where you want the weld to begin. The torch tip should be at the correct stick-out distance (typically 15-20mm for MIG welding). Use a Linear move with FINE termination so the robot stops precisely at this point.",
                codeExample: "   2:L P[2] 200mm/sec FINE ;   --WELD START",
                warning: "Stick-out distance (contact tip to work distance) is critical. Too far = unstable arc. Too close = burnback.",
                tip: "Use TOOL coordinate frame for fine adjustments to get the perfect torch angle and stick-out."
            ),
            GuideStep(
                id: "firstweld.4",
                stepNumber: 4,
                title: "Insert Arc Start Instruction",
                body: "With the cursor on the next line, press F1 [INST] > Arc > Arc Start. This inserts the Arc Start instruction which references a weld schedule.\n\nThe weld schedule number (e.g., WS[1]) contains all the welding parameters: voltage, wire feed speed, travel speed, and timing. You will set these up separately.",
                codeExample: "   3:  Arc Start[1] ;",
                warning: nil,
                tip: "Set up your weld schedule BEFORE testing the program. Default schedules may have parameters that are too hot or too cold for your application."
            ),
            GuideStep(
                id: "firstweld.5",
                stepNumber: 5,
                title: "Teach the Weld End Point",
                body: "Jog the robot to where you want the weld to end. This is the other end of your weld line. Use a Linear move because the robot must travel in a straight line while welding.\n\nThe speed here is your TRAVEL SPEED - how fast the robot moves while welding. Typical MIG weld travel speeds range from 10-30 cm/min (approximately 100-500mm/min or 2-8mm/sec) depending on material and joint type.",
                codeExample: "   4:L P[3] 300mm/sec FINE ;   --WELD END",
                warning: "Travel speed directly affects weld quality. Too fast = cold, narrow bead. Too slow = burn-through, excessive buildup.",
                tip: "Start with a moderate travel speed and adjust based on the weld bead appearance. A good weld has consistent width and slight ripple pattern."
            ),
            GuideStep(
                id: "firstweld.6",
                stepNumber: 6,
                title: "Insert Arc End Instruction",
                body: "Insert the Arc End instruction after the weld end point. Press F1 [INST] > Arc > Arc End. This tells the welder to stop: wire feed stops, crater fill executes (if configured), gas post-flow runs, then arc extinguishes.",
                codeExample: "   5:  Arc End[1] ;",
                warning: nil,
                tip: "Arc End can include a crater fill routine to prevent crater cracking at the end of the weld."
            ),
            GuideStep(
                id: "firstweld.7",
                stepNumber: 7,
                title: "Add Depart Point and Complete",
                body: "Teach a depart point above the weld end position, then return to the approach or home position. Your complete first weld program:",
                codeExample: "/PROG WELD01\n   1:J P[1] 50% FINE ;          --APPROACH\n   2:L P[2] 200mm/sec FINE ;    --WELD START\n   3:  Arc Start[1] ;\n   4:L P[3] 300mm/sec FINE ;    --WELD END\n   5:  Arc End[1] ;\n   6:L P[4] 200mm/sec FINE ;    --DEPART\n   7:J P[1] 50% FINE ;          --RETURN\n/END",
                warning: "Always test with wire feed and gas DISABLED first (dry run). Verify the path is correct before striking an arc.",
                tip: "Run the program at 10% speed override first to verify positions. Then gradually increase speed."
            )
        ]
    )

    // MARK: - Beginner: Program Exit and Abort

    static let programExitAndAbort = ProgrammingGuide(
        id: "guide.beginner.exit_abort",
        title: "Program Exit, Abort & Reset",
        summary: "How to properly exit, abort, and reset programs including handling mid-weld stops.",
        level: .beginner,
        category: .gettingStarted,
        tags: ["exit", "abort", "reset", "stop", "cycle stop", "FCTN", "end program"],
        steps: [
            GuideStep(
                id: "exit.1",
                stepNumber: 1,
                title: "Normal Program End",
                body: "When a program runs to its last line and reaches the /END statement, it completes normally. The robot stops, all motion ceases, and the program cursor resets to line 1.\n\nIf the program is called from another program (CALL instruction), execution returns to the calling program.",
                codeExample: "  14:J P[1] 100% FINE ;  --HOME\n/END\n-- Program completes, cursor returns to line 1",
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "exit.2",
                stepNumber: 2,
                title: "Cycle Stop (Hold)",
                body: "Pressing the HOLD button on the teach pendant pauses program execution at the current line. The robot decelerates and stops. If welding, the arc continues but the robot is stationary.\n\nTo resume: Press SHIFT + FWD (step) or CYCLE START (continuous).\nTo abort after holding: Press FCTN > ABORT.",
                codeExample: nil,
                warning: "If you HOLD during welding, the arc stays on. The robot is not moving but wire is still feeding. Press HOLD again or Abort quickly to prevent burn-through.",
                tip: nil
            ),
            GuideStep(
                id: "exit.3",
                stepNumber: 3,
                title: "Abort a Running Program",
                body: "To fully stop and abort a program:\n\n1. Press HOLD to pause the program\n2. Press FCTN (Function) to open the function menu\n3. Select ABORT (ALL) from the menu\n\nThis stops execution and keeps the cursor at the current line. The program does not reset to line 1 - you can see exactly where it stopped.",
                codeExample: nil,
                warning: "Aborting during a weld will trigger Arc End automatically. The weld will have an incomplete section where the abort occurred.",
                tip: "After aborting, always check the robot's current position before restarting. The robot may be in an unexpected location."
            ),
            GuideStep(
                id: "exit.4",
                stepNumber: 4,
                title: "Reset Program Cursor",
                body: "After aborting, the cursor stays where execution stopped. To reset:\n\n- Press SHIFT + SELECT to reset cursor to line 1\n- Or manually move the cursor to any line and step from there\n\nResetting to line 1 is important before restarting so the robot follows the complete path from the beginning.",
                codeExample: nil,
                warning: "If you restart from mid-program, the robot will try to move directly to that line's position. This could cause a collision if it skips approach points.",
                tip: "Make it a habit to always reset to line 1 before restarting a program."
            ),
            GuideStep(
                id: "exit.5",
                stepNumber: 5,
                title: "Emergency Stop vs Program Abort",
                body: "Know the difference:\n\n- **E-STOP**: Cuts ALL servo power immediately. Robot stops dead. Must power-cycle servos to resume. Use for SAFETY emergencies.\n- **HOLD + ABORT**: Graceful stop. Robot decelerates normally. Program can be resumed or restarted. Use for NORMAL stopping.\n\nAlways use HOLD + ABORT for normal stopping. Reserve E-Stop for emergencies only. Frequent E-Stop use causes mechanical wear on the robot.",
                codeExample: nil,
                warning: "After an E-Stop, you must clear the fault (SHIFT + RESET), then re-enable servo power before the robot can move.",
                tip: nil
            )
        ]
    )

    // MARK: - Intermediate: Straight Line Weld

    static let straightLineWeld = ProgrammingGuide(
        id: "guide.intermediate.straight_weld",
        title: "Straight Line Weld with Proper Parameters",
        summary: "Program a production-quality straight line weld with correct weld schedules, speeds, and multi-point paths.",
        level: .intermediate,
        category: .weldExecution,
        tags: ["straight weld", "linear weld", "travel speed", "weld schedule", "wire feed", "voltage", "production"],
        steps: [
            GuideStep(
                id: "strweld.1",
                stepNumber: 1,
                title: "Set Up Your Weld Schedule",
                body: "Before programming the path, configure your weld schedule. Press MENU > SETUP > Weld Schedule. Edit schedule 1:\n\n- Wire Feed Speed: Controls heat input. Start at 200-300 IPM for mild steel.\n- Voltage: Usually auto-set in synergic mode. Manual: 19-23V for short circuit transfer.\n- Travel Speed: Programmed in the motion line, not the schedule.\n- Gas Flow: Set at the regulator (35-45 CFH for MIG).\n- Burnback Time: 0.05-0.10 sec prevents wire sticking.",
                codeExample: "Weld Schedule 1:\n  Wire Feed Speed: 250 IPM\n  Voltage: 21.0 V (or Synergic)\n  Start Delay: 0.3 sec\n  Burnback Time: 0.08 sec\n  Crater Fill Time: 0.5 sec",
                warning: nil,
                tip: "Always weld a test coupon before running on the actual part. Adjust parameters based on the test weld appearance."
            ),
            GuideStep(
                id: "strweld.2",
                stepNumber: 2,
                title: "Teach the Approach Path",
                body: "For production welds, teach a deliberate approach path:\n\n1. P[1]: Home/safe position (Joint move)\n2. P[2]: Approach point 100mm above weld start (Linear move)\n3. P[3]: Weld start position (Linear move, FINE termination)\n\nThe approach must be collision-free and repeatable.",
                codeExample: "   1:J P[1] 100% FINE ;\n   2:L P[2] 500mm/sec CNT100 ;\n   3:L P[3] 200mm/sec FINE ;",
                warning: nil,
                tip: "Use CNT (continuous) termination on approach points for smoother motion. Use FINE only on the weld start point."
            ),
            GuideStep(
                id: "strweld.3",
                stepNumber: 3,
                title: "Program the Weld Path",
                body: "For a straight line weld, you need at minimum the start and end points. For longer welds or slight curves, add intermediate points to maintain torch angle and stick-out distance.\n\nTravel speed in the weld zone is critical:\n- Too fast: cold lap, undercut, narrow bead\n- Too slow: burn-through, excessive buildup\n- Typical range: 150-500mm/min for most steel applications",
                codeExample: "   3:L P[3] 200mm/sec FINE ;    --WELD START\n   4:  Arc Start[1] ;\n   5:L P[4] 5mm/sec CNT100 ;    --MID POINT (if needed)\n   6:L P[5] 5mm/sec FINE ;      --WELD END\n   7:  Arc End[1] ;",
                warning: "Travel speed during welding is typically much slower than positioning speed. 5-15mm/sec is common for welding.",
                tip: "If the weld line is not perfectly straight on the part, add intermediate taught points to follow the actual joint path."
            ),
            GuideStep(
                id: "strweld.4",
                stepNumber: 4,
                title: "Program the Depart Path",
                body: "After Arc End, move the torch away from the weld zone to prevent drips or spatter from landing on the finished weld. Then return to home.",
                codeExample: "   7:  Arc End[1] ;\n   8:L P[6] 500mm/sec CNT100 ;  --DEPART\n   9:J P[1] 100% FINE ;         --HOME",
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "strweld.5",
                stepNumber: 5,
                title: "Test and Refine",
                body: "Testing sequence:\n\n1. Dry run (no weld) at 10% speed - verify positions and path\n2. Dry run at 50% speed - verify smooth motion\n3. Dry run at 100% speed - verify no vibration or overshoot\n4. Live weld on test coupon - verify weld quality\n5. Adjust parameters as needed\n6. Production run on actual part",
                codeExample: nil,
                warning: "Never skip the dry run steps. A collision at full speed can damage the robot, torch, or fixture.",
                tip: "Keep a log of your weld parameters and results. It builds your reference library for future jobs."
            )
        ]
    )

    // MARK: - Intermediate: Multi-Pass Weld

    static let multiPassWeld = ProgrammingGuide(
        id: "guide.intermediate.multi_pass",
        title: "Multi-Pass Welding",
        summary: "How to program multiple weld passes on the same joint for thicker materials requiring buildup.",
        level: .intermediate,
        category: .weldExecution,
        tags: ["multi-pass", "root pass", "fill pass", "cap pass", "thick material", "buildup", "offset"],
        steps: [
            GuideStep(
                id: "multi.1",
                stepNumber: 1,
                title: "When to Use Multi-Pass",
                body: "Single-pass welds work for thin materials (up to ~6mm). For thicker materials, you need multiple passes:\n\n- **Root Pass**: First pass, penetrates into the joint root\n- **Fill Passes**: Build up weld metal to fill the joint\n- **Cap Pass**: Final pass, creates the visible weld surface\n\nEach pass may use different weld parameters (higher heat for root, different weave for cap).",
                codeExample: nil,
                warning: nil,
                tip: "Plan your passes before programming. Sketch the joint cross-section and mark where each pass goes."
            ),
            GuideStep(
                id: "multi.2",
                stepNumber: 2,
                title: "Program Structure for Multi-Pass",
                body: "Use separate weld schedules for each pass type. The robot path is similar for each pass but offset slightly to account for the fill.\n\nYou can use Position Registers (PR) with offsets, or teach separate points for each pass.",
                codeExample: "/PROG MPASS01\n   1:J P[1] 100% FINE ;         --HOME\n   2:L P[2] 500mm/sec FINE ;    --APPROACH\n   -- Root Pass\n   3:L P[3] 200mm/sec FINE ;    --ROOT START\n   4:  Arc Start[1] ;            --Root schedule\n   5:L P[4] 5mm/sec FINE ;      --ROOT END\n   6:  Arc End[1] ;\n   -- Fill Pass\n   7:L P[5] 200mm/sec FINE ;    --FILL START\n   8:  Arc Start[2] ;            --Fill schedule\n   9:L P[6] 7mm/sec FINE ;      --FILL END\n  10:  Arc End[2] ;\n  11:L P[7] 500mm/sec FINE ;    --DEPART\n  12:J P[1] 100% FINE ;         --HOME\n/END",
                warning: "Allow adequate interpass cooling time if required by the WPS (Welding Procedure Specification).",
                tip: "Use different weld schedule numbers for each pass type so you can tune them independently."
            ),
            GuideStep(
                id: "multi.3",
                stepNumber: 3,
                title: "Adjusting Torch Position Between Passes",
                body: "Each pass needs slightly different torch positioning:\n\n- Root: Center of joint, close stick-out\n- Fill: May need slight side-to-side offset or weave\n- Cap: Wider weave to cover fill passes\n\nTeach separate start/end points for each pass or use PR (Position Register) offsets to adjust from the root pass points.",
                codeExample: nil,
                warning: "Interpass temperature matters. If the part is too hot, the weld puddle will be uncontrollable. Let it cool between passes if needed.",
                tip: nil
            )
        ]
    )

    // MARK: - Intermediate: Weld Schedule Setup

    static let weldScheduleSetup = ProgrammingGuide(
        id: "guide.intermediate.weld_schedule",
        title: "Weld Schedule Configuration",
        summary: "Detailed guide to setting up and tuning weld schedules for different joint types and materials.",
        level: .intermediate,
        category: .weldSetup,
        tags: ["weld schedule", "wire feed", "voltage", "parameters", "setup", "configuration", "WFS", "synergic"],
        steps: [
            GuideStep(
                id: "ws.1",
                stepNumber: 1,
                title: "Access Weld Schedule Setup",
                body: "Press MENU > SETUP > select Weld Schedule (or MENU > ARC > Weld Schedule on some controller versions).\n\nYou'll see a list of available schedules. Each schedule is a set of welding parameters that can be called from your program with Arc Start[n].",
                codeExample: nil,
                warning: nil,
                tip: "You can have up to 32 weld schedules (controller dependent). Use a consistent numbering scheme: 1-10 for mild steel, 11-20 for stainless, 21-30 for aluminum."
            ),
            GuideStep(
                id: "ws.2",
                stepNumber: 2,
                title: "Key Parameters",
                body: "Each weld schedule contains these critical parameters:\n\n**Pre-Weld:**\n- Pre-Flow Time: Gas flows before arc starts (0.2-0.5 sec)\n- Start Delay: Time for arc to stabilize before moving (0.2-0.5 sec)\n\n**Welding:**\n- Wire Feed Speed (WFS): Primary heat control (100-500 IPM typical)\n- Voltage: Arc length control (16-30V typical)\n- Travel Speed: Set in program motion line, not schedule\n\n**Post-Weld:**\n- Crater Fill: Reduces current at weld end to prevent crater cracking\n- Burnback Time: Prevents wire from sticking in puddle (0.04-0.10 sec)\n- Post-Flow Time: Gas continues after arc stops (0.3-0.5 sec)",
                codeExample: "Schedule 1 - Mild Steel Fillet:\n  Pre-Flow: 0.3 sec\n  Wire Feed Speed: 280 IPM\n  Voltage: 21.5 V\n  Start Delay: 0.3 sec\n  Crater Fill WFS: 150 IPM\n  Crater Fill Time: 0.5 sec\n  Burnback Time: 0.06 sec\n  Post-Flow: 0.5 sec",
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "ws.3",
                stepNumber: 3,
                title: "Synergic vs Manual Mode",
                body: "Most modern FANUC welding setups use synergic (one-knob) control:\n\n**Synergic Mode**: You set the Wire Feed Speed, and the power supply automatically calculates the optimal voltage. This is recommended for most applications.\n\n**Manual Mode**: You set both WFS and voltage independently. Use this when you need precise control over the arc characteristics.\n\nThe weld schedule will show whether it's configured for synergic or manual operation.",
                codeExample: nil,
                warning: nil,
                tip: "Start with synergic mode. Only switch to manual when you need to fine-tune arc characteristics beyond what synergic provides."
            ),
            GuideStep(
                id: "ws.4",
                stepNumber: 4,
                title: "Starting Parameter Guidelines",
                body: "Use these as starting points, then adjust based on test welds:\n\n**Mild Steel (ER70S-6, 0.035\" wire):**\n- 1/8\" fillet: WFS 200 IPM, ~19V\n- 1/4\" fillet: WFS 300 IPM, ~22V\n- 3/8\" fillet: WFS 350 IPM, ~24V\n\n**Stainless Steel (ER308L, 0.035\" wire):**\n- Use 10-15% lower WFS than mild steel\n- Tri-mix gas (90% He, 7.5% Ar, 2.5% CO2) or 98% Ar/2% CO2\n\n**Aluminum (ER4043, 0.035\" wire):**\n- Higher WFS than steel (300-500 IPM)\n- 100% Argon gas\n- Push angle (torch tilted toward direction of travel)",
                codeExample: nil,
                warning: "These are starting points only. Always verify parameters with a test weld and ensure they meet your welding procedure specification (WPS).",
                tip: nil
            )
        ]
    )

    // MARK: - Intermediate: Using Registers

    static let usingRegisters = ProgrammingGuide(
        id: "guide.intermediate.registers",
        title: "Using Registers and Position Registers",
        summary: "How to use R[] and PR[] registers to make programs flexible and reusable.",
        level: .intermediate,
        category: .programFlow,
        tags: ["register", "R[]", "PR[]", "position register", "variable", "offset", "counter"],
        steps: [
            GuideStep(
                id: "reg.1",
                stepNumber: 1,
                title: "Numeric Registers (R[])",
                body: "Numeric registers (R[1] through R[200]) store numbers - integers or decimals. Think of them as variables. Common uses:\n\n- Counters (how many parts welded)\n- Weld parameters that change\n- Conditional values for IF statements\n- Part counts and batch tracking",
                codeExample: "   1:  R[1:PartCount]=0 ;          --Reset counter\n   2:  R[1:PartCount]=R[1]+1 ;     --Increment\n   3:  IF R[1]>=50, JMP LBL[99] ;  --Check limit",
                warning: nil,
                tip: "Always label your registers (R[1:PartCount]) so the program is readable. Unlabeled R[47] means nothing 6 months later."
            ),
            GuideStep(
                id: "reg.2",
                stepNumber: 2,
                title: "Position Registers (PR[])",
                body: "Position Registers (PR[1] through PR[100]) store robot positions like P[] points, but they can be calculated, modified, and shared across programs.\n\nKey difference from P[] points:\n- P[] are local to a program\n- PR[] are global (accessible from any program)\n- PR[] can be modified with math during execution",
                codeExample: "   1:  PR[1]=P[1] ;               --Copy taught point to PR\n   2:  PR[1,3]=PR[1,3]+50.0 ;     --Add 50mm to Z axis\n   3:L PR[1] 200mm/sec FINE ;     --Move to modified position",
                warning: "PR[] registers are global. Changing one in a subprogram affects all programs that reference it. Use unique PR numbers for each task.",
                tip: "PR[n,3] refers to the Z component. The indices are: 1=X, 2=Y, 3=Z, 4=W(Rx), 5=P(Ry), 6=R(Rz)."
            ),
            GuideStep(
                id: "reg.3",
                stepNumber: 3,
                title: "Using PR Offsets for Multiple Parts",
                body: "If you weld the same joint on multiple identical parts arranged in a pattern, use PR offsets instead of teaching every point:\n\n1. Teach the weld path for part 1\n2. Calculate the offset to part 2\n3. Apply the offset using PR math",
                codeExample: "-- Weld Part 1 at taught positions\n   1:  CALL WELD01 ;\n-- Offset to Part 2 (200mm in X)\n   2:  PR[10,1]=200.0 ;  --X offset\n   3:  PR[10,2]=0 ;      --Y offset\n   4:  PR[10,3]=0 ;      --Z offset\n   5:  OFFSET CONDITION PR[10] ;\n   6:  CALL WELD01 ;\n   7:  OFFSET CONDITION PR[0] ; --Clear offset",
                warning: nil,
                tip: "Test offsets with a dry run first. An incorrect offset can send the robot into fixtures or parts."
            )
        ]
    )

    // MARK: - Intermediate: Program Branching

    static let programBranching = ProgrammingGuide(
        id: "guide.intermediate.branching",
        title: "Program Branching and Labels",
        summary: "Using IF statements, JMP, LBL, and CALL to create intelligent programs with decision logic.",
        level: .intermediate,
        category: .programFlow,
        tags: ["IF", "JMP", "LBL", "CALL", "branch", "logic", "label", "jump", "subroutine"],
        steps: [
            GuideStep(
                id: "branch.1",
                stepNumber: 1,
                title: "Labels (LBL) and Jump (JMP)",
                body: "Labels mark locations in your program. JMP (Jump) moves execution to a label.\n\n- LBL[n]: Marks a position (n = 1 to 32767)\n- JMP LBL[n]: Unconditional jump to that label",
                codeExample: "   1:  LBL[1] ;\n   2:  CALL WELD01 ;\n   3:  R[1]=R[1]+1 ;\n   4:  IF R[1]<10, JMP LBL[1] ;  --Loop 10 times\n   5:  --continues here after 10 cycles",
                warning: "Avoid creating infinite loops without an exit condition. Use a counter or input check to break out.",
                tip: "Use meaningful label numbers: LBL[1-10] for main loops, LBL[99] for end/exit, LBL[100+] for error handling."
            ),
            GuideStep(
                id: "branch.2",
                stepNumber: 2,
                title: "IF Statements",
                body: "IF statements check conditions and optionally jump to labels:\n\nComparison operators: = (equal), <> (not equal), < (less than), > (greater than), <= (less or equal), >= (greater or equal)\n\nYou can check registers, digital inputs (DI), and robot status flags.",
                codeExample: "-- Check part sensor\n   1:  IF DI[1:PartPresent]=ON, JMP LBL[10] ;\n   2:  --No part, skip welding\n   3:  JMP LBL[99] ;\n   4:  LBL[10] ;\n   5:  CALL WELD01 ;   --Part present, weld it\n   6:  LBL[99] ;",
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "branch.3",
                stepNumber: 3,
                title: "CALL Subroutines",
                body: "CALL executes another program as a subroutine, then returns to the next line. This is essential for organized, reusable code.\n\nBenefits:\n- Reuse weld paths across multiple main programs\n- Keep programs short and manageable\n- Change one subroutine and all callers benefit",
                codeExample: "/PROG MAIN\n   1:  R[1:Count]=0 ;\n   2:  LBL[1] ;\n   3:  CALL HOME ;\n   4:  CALL WELD01 ;\n   5:  CALL WELD02 ;\n   6:  CALL HOME ;\n   7:  R[1]=R[1]+1 ;\n   8:  IF R[1]<R[2:BatchSize], JMP LBL[1] ;\n/END",
                warning: "Programs can nest calls up to 5-10 levels deep (controller dependent). Keep nesting shallow to avoid stack overflow errors.",
                tip: "Create a HOME program that always returns the robot to a known safe position. Call it at the start and end of every cycle."
            )
        ]
    )

    // MARK: - Advanced: Arc Start/End Routines

    static let arcStartEndRoutines = ProgrammingGuide(
        id: "guide.advanced.arc_routines",
        title: "Advanced Arc Start & End Routines",
        summary: "Configure scratch start, hot start, crater fill, and burnback for production-quality weld starts and stops.",
        level: .advanced,
        category: .weldExecution,
        tags: ["arc start", "arc end", "scratch start", "hot start", "crater fill", "burnback", "retry", "arc recovery"],
        steps: [
            GuideStep(
                id: "arcrt.1",
                stepNumber: 1,
                title: "Arc Start Sequence in Detail",
                body: "When Arc Start executes, the controller performs this sequence:\n\n1. Gas pre-flow starts (solenoid opens)\n2. Wire feed begins (slow approach to workpiece)\n3. Arc strikes (contact or HF start)\n4. Hot start parameters applied (if configured)\n5. Start delay timer runs (stabilize arc)\n6. Transition to steady-state weld parameters\n7. Robot begins motion to next taught point\n\nEach of these phases has configurable timing and parameters.",
                codeExample: nil,
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "arcrt.2",
                stepNumber: 2,
                title: "Hot Start Configuration",
                body: "Hot Start provides a burst of extra heat at the weld start to ensure good fusion on cold base metal.\n\n- Hot Start WFS: 10-20% higher than steady-state\n- Hot Start Time: 0.3-0.8 seconds\n- Hot Start Voltage: Slightly higher if in manual mode\n\nThis prevents cold lap (lack of fusion) at the start of the weld.",
                codeExample: "Weld Schedule - Hot Start:\n  Hot Start WFS: 320 IPM (vs 280 steady)\n  Hot Start Time: 0.5 sec\n  Hot Start Voltage: +1.0V above nominal",
                warning: nil,
                tip: "If you see a cold, tall bead at the start of your welds, increase the hot start WFS or time."
            ),
            GuideStep(
                id: "arcrt.3",
                stepNumber: 3,
                title: "Crater Fill Configuration",
                body: "Crater Fill reduces the weld current at the end to fill the crater that forms as heat dissipates. Without it, the weld end will have a concave crater that can crack.\n\n- Crater Fill WFS: 40-60% of steady-state WFS\n- Crater Fill Time: 0.3-1.0 seconds\n- Crater Fill ramps down from steady-state to fill parameters",
                codeExample: "Weld Schedule - Crater Fill:\n  Crater WFS: 150 IPM (vs 280 steady)\n  Crater Time: 0.5 sec\n  Crater Voltage: 18.0V",
                warning: "Without crater fill, you will get crater cracking on most materials, especially stainless steel and aluminum.",
                tip: nil
            ),
            GuideStep(
                id: "arcrt.4",
                stepNumber: 4,
                title: "Arc Start Retry",
                body: "If the arc fails to start (wire misses the workpiece, contamination, etc.), the controller can automatically retry. Configure arc retry in MENU > SETUP > Arc:\n\n- Retry Count: Number of attempts (typically 3-5)\n- Retry Distance: How far robot backs up before retrying\n- Retry Delay: Wait time between attempts",
                codeExample: "Arc Retry Setup:\n  Retry Enable: TRUE\n  Number of Retries: 3\n  Retry Distance: 5mm\n  Retry Delay: 0.5 sec",
                warning: "If arc retry keeps failing, there may be a fixturing issue, wire feed problem, or ground connection fault. Don't just increase retry count.",
                tip: "Listen to the arc start sound. A good start sounds like ripping fabric. Repeated popping or stuttering means parameters need adjustment."
            )
        ]
    )

    // MARK: - Advanced: Weave Welding

    static let weaveWelding = ProgrammingGuide(
        id: "guide.advanced.weave",
        title: "Weave Welding Patterns",
        summary: "Configure oscillation/weave patterns for wider weld beads and better joint fill.",
        level: .advanced,
        category: .weldExecution,
        tags: ["weave", "oscillation", "weave pattern", "zigzag", "triangle", "sine", "dwell", "amplitude"],
        steps: [
            GuideStep(
                id: "weave.1",
                stepNumber: 1,
                title: "When to Use Weaving",
                body: "Weaving oscillates the torch side-to-side during welding. Use weaving when:\n\n- Joint is wider than a single bead can fill\n- Need better sidewall fusion on fillet welds\n- Filling large gaps\n- Cap passes on multi-pass welds\n- Achieving a specific weld profile\n\nWeaving replaces the need for multiple parallel passes in some cases.",
                codeExample: nil,
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "weave.2",
                stepNumber: 2,
                title: "Weave Pattern Types",
                body: "FANUC controllers support several weave patterns:\n\n- **Zigzag (Triangle)**: Sharp back-and-forth. Good for general fillet welds.\n- **Sine Wave**: Smooth sinusoidal oscillation. Good for cap passes.\n- **Circle**: Circular motion. Used for special applications.\n- **Figure-8**: Combination pattern for wide joints.\n\nThe pattern is selected in the weld schedule or as a separate weave instruction.",
                codeExample: nil,
                warning: nil,
                tip: "Zigzag is the most commonly used pattern. Start with this and only switch if you have a specific need."
            ),
            GuideStep(
                id: "weave.3",
                stepNumber: 3,
                title: "Weave Parameters",
                body: "Key weave settings:\n\n- **Amplitude**: How far the torch moves side-to-side (mm). Half the total weave width.\n- **Frequency**: Oscillations per unit of travel or per second.\n- **Dwell Left/Right**: Pause time at each side. Increases sidewall fusion.\n- **Dwell Center**: Pause at center (less common).\n\nTo enable weaving, add the Weave Start instruction before the weld path and Weave End after.",
                codeExample: "   3:L P[3] 200mm/sec FINE ;    --WELD START\n   4:  Arc Start[1] ;\n   5:  Weave Sine[1] ;\n   6:L P[4] 5mm/sec FINE ;      --WELD END\n   7:  Weave End ;\n   8:  Arc End[1] ;",
                warning: "Too much amplitude with too little travel speed will cause excessive heat buildup and possible burn-through.",
                tip: "Start with small amplitude (2-3mm) and short dwell times (0.1-0.2 sec). Increase gradually while watching the weld bead."
            )
        ]
    )

    // MARK: - Advanced: Touch Sensing

    static let touchSensing = ProgrammingGuide(
        id: "guide.advanced.touch_sense",
        title: "Touch Sensing for Joint Finding",
        summary: "Use the welding wire as a sensor to find the exact joint location and compensate for part variation.",
        level: .advanced,
        category: .weldSetup,
        tags: ["touch sensing", "touch sense", "joint finding", "part variation", "offset", "wire sensing", "seam tracking"],
        steps: [
            GuideStep(
                id: "touch.1",
                stepNumber: 1,
                title: "What is Touch Sensing?",
                body: "Touch sensing uses the welding wire (or a separate sensor wire) to electrically detect the workpiece surface. The robot approaches slowly; when the wire contacts the metal, a circuit completes and the robot records the contact position.\n\nBy touching the part from multiple directions, you can determine the exact joint location, even if the part is not perfectly positioned in the fixture.",
                codeExample: nil,
                warning: nil,
                tip: "Touch sensing compensates for fixture wear, part variation, and thermal distortion that moves the joint from its taught location."
            ),
            GuideStep(
                id: "touch.2",
                stepNumber: 2,
                title: "Basic Touch Sense Routine",
                body: "A typical touch sense finds a fillet weld joint (two plates meeting at 90 degrees):\n\n1. Approach from above the expected joint\n2. Touch down to find the horizontal plate (Z height)\n3. Retract and move to the side\n4. Touch sideways to find the vertical plate (Y position)\n5. Calculate the joint location from both touches\n6. Apply the offset to the weld start position",
                codeExample: "   1:L P[1] 500mm/sec FINE ;   --Search start (above joint)\n   2:  Touch Sense Start ;\n   3:L P[2] 30mm/sec FINE ;    --Search down (Z)\n   4:  Touch Sense End, PR[1] ; --Store contact in PR[1]\n   5:L P[3] 500mm/sec FINE ;   --Retract and reposition\n   6:  Touch Sense Start ;\n   7:L P[4] 30mm/sec FINE ;    --Search sideways (Y)\n   8:  Touch Sense End, PR[2] ; --Store contact in PR[2]\n   9:  --Calculate offset and apply to weld path",
                warning: "Touch sensing requires specific controller options (ArcTool or similar). Not all controllers have this capability.",
                tip: "Touch sensing speed should be slow (20-50mm/sec) for accuracy. Faster speeds may overshoot the contact point."
            ),
            GuideStep(
                id: "touch.3",
                stepNumber: 3,
                title: "Applying Touch Sense Offsets",
                body: "After touch sensing, calculate the difference between the expected and actual joint position, then apply this as an offset to all weld points.",
                codeExample: "-- Calculate offset\n  10:  PR[5]=PR[1]-P[2] ;       --Z difference\n  11:  PR[5,1]=PR[2,1]-P[4,1] ; --Y difference\n  12:  PR[5,2]=PR[2,2]-P[4,2] ;\n-- Apply offset to weld\n  13:  OFFSET CONDITION PR[5] ;\n  14:  CALL WELD01 ;             --Weld with offset\n  15:  OFFSET CONDITION PR[0] ;  --Clear offset",
                warning: "Set a maximum acceptable offset (e.g., 5mm). If the touch sense finds a larger offset, the part may be loaded incorrectly.",
                tip: nil
            )
        ]
    )

    // MARK: - Advanced: Error Recovery

    static let errorRecovery = ProgrammingGuide(
        id: "guide.advanced.error_recovery",
        title: "Error Recovery and Fault Handling",
        summary: "Program automatic recovery from common welding faults like arc loss, wire stick, and collision.",
        level: .advanced,
        category: .troubleshooting,
        tags: ["error", "fault", "recovery", "arc loss", "wire stick", "collision", "alarm", "reset", "retry"],
        steps: [
            GuideStep(
                id: "err.1",
                stepNumber: 1,
                title: "Common Welding Faults",
                body: "The most common faults during robotic welding:\n\n- **ARC-010 Arc Lost**: Arc extinguished during welding (most common)\n- **ARC-011 Wire Stick**: Wire welded to the puddle or tip\n- **ARC-012 Gas Fault**: Gas pressure too low or missing\n- **SRVO-050 Collision Detect**: Robot hit something unexpected\n- **ARC-006 Arc Start Fail**: Arc could not be established\n\nEach fault requires a different recovery strategy.",
                codeExample: nil,
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "err.2",
                stepNumber: 2,
                title: "Arc Loss Recovery",
                body: "When the arc is lost mid-weld, the robot needs to:\n1. Stop motion\n2. Back up slightly to a clean area\n3. Re-establish the arc\n4. Continue welding\n\nThis is configured in the Arc Error Recovery settings.",
                codeExample: "Arc Error Recovery Setup:\n  Arc Loss Recovery: ENABLED\n  Restart Overlap: 10mm\n  Restart Retries: 3\n  Wire Retract on Fault: ON\n  Recovery Speed: 100mm/sec",
                warning: "Arc loss recovery creates an overlap in the weld. The overlap area may need inspection for quality.",
                tip: "Frequent arc losses usually indicate a process problem (bad ground, worn tip, dirty base metal) rather than a programming issue."
            ),
            GuideStep(
                id: "err.3",
                stepNumber: 3,
                title: "Wire Stick Recovery",
                body: "A wire stick occurs when the wire fuses to the workpiece or inside the contact tip. The controller detects it when wire cannot be retracted.\n\nRecovery:\n1. Controller applies a burnback pulse to free the wire\n2. If that fails, an alarm is posted\n3. Operator must manually cut the wire and clean the tip\n\nPrevention: Ensure proper burnback time in weld schedule and keep contact tips fresh.",
                codeExample: nil,
                warning: "Do not pull the wire out of a stick by force. This can damage the wire feeder. Cut it with wire cutters at the tip.",
                tip: "If wire sticks happen frequently, increase burnback time by 0.02 sec increments. Also check contact tip condition."
            ),
            GuideStep(
                id: "err.4",
                stepNumber: 4,
                title: "Programmatic Error Handling",
                body: "For production programs, use the ERROR_PROG feature to call a recovery program when specific faults occur. This allows unattended operation with automatic fault handling.",
                codeExample: "-- In the ERROR_PROG:\n/PROG ERRPROG\n   1:  IF R[50:ErrCode]=ARC010, JMP LBL[10] ;\n   2:  IF R[50:ErrCode]=ARC011, JMP LBL[20] ;\n   3:  JMP LBL[99] ;  --Unknown error, stop\n   4:  LBL[10] ;\n   5:  --Arc loss: log and retry\n   6:  R[51:ArcLossCnt]=R[51]+1 ;\n   7:  IF R[51]>5, JMP LBL[99] ; --Too many, stop\n   8:  RESUME ;\n   9:  LBL[20] ;\n  10:  --Wire stick: cannot auto-recover\n  11:  JMP LBL[99] ;\n  12:  LBL[99] ;\n  13:  ABORT ;\n/END",
                warning: "Always include a maximum retry counter. Infinite retries can cause more damage than the original fault.",
                tip: "Log error counts in registers. Review them during maintenance to identify recurring problems."
            )
        ]
    )

    // MARK: - Advanced: Production Program

    static let productionProgram = ProgrammingGuide(
        id: "guide.advanced.production",
        title: "Complete Production Weld Program",
        summary: "Build a full production program with part sensing, multi-weld sequences, counting, and operator interface.",
        level: .advanced,
        category: .programFlow,
        tags: ["production", "cycle", "operator", "UOP", "part present", "counter", "complete", "automation"],
        steps: [
            GuideStep(
                id: "prod.1",
                stepNumber: 1,
                title: "Production Program Structure",
                body: "A production program has more than just weld paths. It includes:\n\n- Initialization (reset counters, check system)\n- Part present detection\n- Clamp sequencing\n- Multiple weld calls\n- Part count tracking\n- Operator interface signals\n- Home position return",
                codeExample: nil,
                warning: nil,
                tip: nil
            ),
            GuideStep(
                id: "prod.2",
                stepNumber: 2,
                title: "Example Production Main Program",
                body: "Here is a complete production main program that coordinates all operations:",
                codeExample: "/PROG MAIN\n-- Initialize\n   1:  R[1:PartCount]=0 ;\n   2:  DO[10:CycleComplete]=OFF ;\n   3:  CALL HOME ;\n-- Production Loop\n   4:  LBL[1] ;\n   5:  DO[10:CycleComplete]=OFF ;\n-- Wait for cycle start\n   6:  WAIT DI[1:CycleStart]=ON ;\n-- Check part present\n   7:  IF DI[2:PartPresent]=OFF, JMP LBL[50] ;\n-- Clamp part\n   8:  DO[2:Clamp]=ON ;\n   9:  WAIT  1.00(sec) ;\n  10:  IF DI[3:ClampConfirm]=OFF, JMP LBL[60] ;\n-- Execute welds\n  11:  CALL WELD01 ;\n  12:  CALL WELD02 ;\n  13:  CALL WELD03 ;\n-- Unclamp\n  14:  DO[2:Clamp]=OFF ;\n  15:  WAIT  .50(sec) ;\n-- Update count\n  16:  R[1]=R[1]+1 ;\n  17:  DO[10:CycleComplete]=ON ;\n-- Return home and loop\n  18:  CALL HOME ;\n  19:  JMP LBL[1] ;\n-- Error: No Part\n  20:  LBL[50] ;\n  21:  DO[11:NoPart]=ON ;\n  22:  PAUSE ;\n  23:  DO[11:NoPart]=OFF ;\n  24:  JMP LBL[1] ;\n-- Error: Clamp Fail\n  25:  LBL[60] ;\n  26:  DO[12:ClampFault]=ON ;\n  27:  DO[2:Clamp]=OFF ;\n  28:  PAUSE ;\n  29:  DO[12:ClampFault]=OFF ;\n  30:  JMP LBL[1] ;\n/END",
                warning: "Always include error handling for sensor checks. A robot welding on an empty fixture or unclamped part is dangerous and costly.",
                tip: "Label EVERY I/O signal. A program with DO[1]=ON is unreadable compared to DO[1:Gripper]=ON."
            ),
            GuideStep(
                id: "prod.3",
                stepNumber: 3,
                title: "Operator Interface Signals",
                body: "Production programs communicate with the cell controller (PLC) through User Operator Panel (UOP) signals and digital I/O:\n\n**Inputs from PLC:**\n- DI[1]: Cycle Start\n- DI[2]: Part Present sensor\n- DI[3]: Clamp confirmation\n\n**Outputs to PLC:**\n- DO[10]: Cycle Complete\n- DO[11]: No Part alarm\n- DO[12]: Clamp fault alarm\n\nMapping these signals correctly is essential for safe, automated operation.",
                codeExample: nil,
                warning: "Test ALL I/O signals before running production. Verify that part present sensors actually detect the part and that clamp confirms are wired correctly.",
                tip: "Create an I/O checkout program that exercises each signal one at a time. Use it during commissioning and troubleshooting."
            )
        ]
    )
}
