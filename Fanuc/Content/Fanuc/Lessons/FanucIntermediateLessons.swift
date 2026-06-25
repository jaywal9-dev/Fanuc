import Foundation

struct FanucIntermediateLessons {
    static let all: [Lesson] = [
        worldToolJog,
        teachingPoints,
        tpPrograms,
        motionTypes,
        weldingBasics,
        weldSchedules,
        programEditing,
        weldScheduleConfig,
        completeWeldProgram
    ]

    static let worldToolJog = Lesson(
        id: "fanuc.intermediate.world-tool-jog",
        title: "World and Tool Coordinate Jogging",
        summary: "Master jogging in World and Tool frames for precise positioning.",
        level: .intermediate,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "wtj.world-practice",
                title: "Jogging in World Frame",
                bodyText: "Now that you understand the basics, let's get practical with World frame jogging.\n\n**Setting up:**\n1. Select WORLD on the coordinate toggle\n2. Set speed to 5% to start\n3. Note the X, Y, Z, W, P, R values on the display\n\n**Practice movements:**\n- Press X+ and watch the tool move to the right (positive X direction)\n- Press Z+ and watch the tool move straight up\n- Notice how multiple robot axes move simultaneously to achieve straight-line motion\n\n**Key concept**: In World frame, the robot's controller calculates the inverse kinematics — it figures out how to move all 6 axes together so the tool tip moves in a straight line. This is more complex but more useful for positioning near a workpiece.",
                imageName: nil,
                keyPoints: [
                    "World frame moves the tool tip in straight lines",
                    "The controller handles inverse kinematics automatically",
                    "Multiple axes move simultaneously — be aware of the arm"
                ],
                tip: "If the robot stops or alarms near a singularity, switch to Joint mode to reposition."
            ),
            LessonSection(
                id: "wtj.tool-practice",
                title: "Jogging in Tool Frame",
                bodyText: "Tool frame jogging is essential for welding setup. The directions are relative to the tool — not the room or robot base.\n\n**For a welding torch:**\n- **Tool Z+**: Moves along the wire/torch axis (away from the workpiece)\n- **Tool Z-**: Moves toward the workpiece (closer contact tip to work distance)\n- **Tool X/Y**: Moves perpendicular to the torch axis\n\n**Why this matters for welding:**\nWhen you need to adjust the stick-out (distance from contact tip to workpiece), Tool Z is the perfect axis to use. It doesn't change the torch angle — just the distance.\n\n**Important**: The Tool frame must be properly calibrated (TCP defined) for this to work correctly. An incorrect TCP will cause the tool to orbit around the wrong point.",
                imageName: nil,
                keyPoints: [
                    "Tool Z moves along the torch/wire axis",
                    "Perfect for adjusting stick-out distance",
                    "Requires a properly calibrated TCP"
                ],
                tip: nil
            ),
            LessonSection(
                id: "wtj.switching",
                title: "When to Switch Frames",
                bodyText: "Experienced operators switch between frames frequently during programming:\n\n1. **Joint mode**: To move large distances or get out of tight spots\n2. **World mode**: To approach the workpiece in a predictable direction (e.g., straight down to the work)\n3. **Tool mode**: For fine positioning of the welding torch at the workpiece\n\n**Typical workflow:**\n- Use Joint mode to get near the general area\n- Switch to World mode to approach the workpiece from the correct direction\n- Switch to Tool mode for final fine adjustments of torch angle and stick-out\n- Teach the point",
                imageName: nil,
                keyPoints: [
                    "Joint for large moves, World for approach, Tool for fine adjustment",
                    "Switching frames is a normal part of programming",
                    "Match the frame to the type of positioning you need"
                ],
                tip: nil
            )
        ],
        estimatedMinutes: 12,
        prerequisites: ["fanuc.beginner.coordinates"]
    )

    static let teachingPoints = Lesson(
        id: "fanuc.intermediate.teaching-points",
        title: "Teaching Points",
        summary: "Learn how to record robot positions for use in programs.",
        level: .intermediate,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "teach.what",
                title: "What is Teaching?",
                bodyText: "Teaching (or recording) a point means saving the robot's current position so it can return to that exact location during program execution.\n\nWhen you teach a point, the robot records:\n- All 6 joint positions (J1-J6)\n- The Cartesian position (X, Y, Z, W, P, R)\n- The robot configuration (arm orientation flags)\n\nPoints are stored as position registers (P[1], P[2], etc.) or as inline positions within a TP program. Each point is identified by a number or name.",
                imageName: nil,
                keyPoints: [
                    "Teaching saves the robot's exact position",
                    "Both joint and Cartesian values are recorded",
                    "Points are stored as numbered position registers"
                ],
                tip: nil
            ),
            LessonSection(
                id: "teach.process",
                title: "The Teaching Process",
                bodyText: "To teach a point in a TP program:\n\n1. **Jog** the robot to the desired position using the teach pendant\n2. **Fine-tune** the position — make sure the tool is exactly where you want it\n3. **Record** the point by pressing SHIFT + POINT (or TOUCH UP on some pendants)\n4. **Verify** by jogging away and then running the program back to that point\n\n**For welding programs, you typically teach:**\n- Approach point (safe position before the weld)\n- Weld start point (where the arc begins)\n- Intermediate weld points (for curved or multi-segment welds)\n- Weld end point (where the arc ends)\n- Retract point (safe position after the weld)",
                imageName: nil,
                keyPoints: [
                    "Jog to position, fine-tune, then record",
                    "Always verify taught points by running back to them",
                    "Welding programs need approach, start, intermediate, end, and retract points"
                ],
                tip: "Always teach an approach point above the workpiece. This prevents collisions when the robot moves to the start of a weld."
            ),
            LessonSection(
                id: "teach.tips",
                title: "Teaching Tips for Welding",
                bodyText: "**Torch angle**: When teaching weld points, pay attention to the torch angle relative to the joint. Typical angles:\n- Travel angle: 10-15° push or drag\n- Work angle: 45° for fillet welds, 90° for butt welds\n\n**Consistency**: Keep the torch-to-work distance (stick-out) consistent between points. Typically 15-20mm for MIG welding.\n\n**Contact tip check**: Before teaching, make sure the welding wire is cut clean and the contact tip is in good condition. The TCP depends on a consistent wire stick-out.\n\n**Multiple passes**: For multi-pass welds, teach separate programs for each pass with appropriate offsets.",
                imageName: nil,
                keyPoints: [
                    "Maintain consistent torch angles between weld points",
                    "Keep stick-out consistent (typically 15-20mm for MIG)",
                    "Check wire and contact tip before teaching"
                ],
                tip: nil
            )
        ],
        estimatedMinutes: 15,
        prerequisites: ["fanuc.intermediate.world-tool-jog"]
    )

    static let tpPrograms = Lesson(
        id: "fanuc.intermediate.tp-programs",
        title: "Basic TP Program Structure",
        summary: "Understand the structure and flow of FANUC Teach Pendant programs.",
        level: .intermediate,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "tp.overview",
                title: "What is a TP Program?",
                bodyText: "A TP (Teach Pendant) program is a sequence of instructions that tell the robot what to do. It consists of motion statements, I/O commands, and program logic.\n\n**A simple welding TP program structure:**\n```\n1: J P[1] 100% FINE     ; Move to approach position\n2: L P[2] 500mm/sec FINE ; Linear move to weld start\n3: Arc Start[1]          ; Start welding arc\n4: L P[3] 30cm/min FINE  ; Weld to endpoint\n5: Arc End[1]            ; Stop welding arc\n6: J P[4] 100% FINE      ; Move to retract position\n```\n\nEach line is a program instruction. The program executes from top to bottom.",
                imageName: nil,
                keyPoints: [
                    "TP programs are sequences of instructions",
                    "Programs execute line by line from top to bottom",
                    "Motion, I/O, and logic statements can be combined"
                ],
                tip: nil
            ),
            LessonSection(
                id: "tp.motion",
                title: "Motion Statements",
                bodyText: "Motion statements tell the robot to move to a position. The format is:\n\n**[Motion Type] [Position] [Speed] [Termination]**\n\n**Motion types:**\n- **J** (Joint): Moves in a curved path. Fastest way to move between points.\n- **L** (Linear): Moves in a straight line. Used for welding paths.\n- **C** (Circular): Moves in an arc. Uses two points to define the curve.\n\n**Speed:**\n- For Joint: Percentage (e.g., 100%)\n- For Linear/Circular: mm/sec or cm/min\n- Welding speed is typically expressed in cm/min\n\n**Termination:**\n- **FINE**: Robot stops exactly at the point (used for weld start/end)\n- **CNT**: Robot blends through the point without stopping (smoother motion)",
                imageName: nil,
                keyPoints: [
                    "J = joint move (curved), L = linear (straight), C = circular (arc)",
                    "Speed in % for joint, mm/sec or cm/min for linear",
                    "FINE stops at point, CNT blends through"
                ],
                tip: "Use L (linear) moves for all welding paths. Joint moves don't follow a straight line!"
            ),
            LessonSection(
                id: "tp.create",
                title: "Creating a Program",
                bodyText: "To create a new TP program:\n\n1. Press **SELECT** on the teach pendant to open the program list\n2. Press **F2 (CREATE)** to create a new program\n3. Enter a program name (e.g., WELD_01)\n4. The empty program opens in the editor\n\n**Adding motion instructions:**\n1. Jog the robot to the desired position\n2. Press **POINT** to record the current position\n3. Select the motion type (J, L, or C)\n4. Set the speed and termination type\n5. Press **ENTER** to confirm the instruction\n\n**Running the program:**\n1. Hold the deadman switch\n2. Press **FWD** to step through one line at a time\n3. Or press **SHIFT + FWD** to run continuously\n4. Always test at low speed first!",
                imageName: nil,
                keyPoints: [
                    "Create programs from the SELECT menu",
                    "Add motion by jogging to position and pressing POINT",
                    "Always test new programs at low speed using step mode"
                ],
                tip: nil
            )
        ],
        estimatedMinutes: 15,
        prerequisites: ["fanuc.intermediate.teaching-points"]
    )

    static let motionTypes = Lesson(
        id: "fanuc.intermediate.motion-types",
        title: "Motion Types: Joint, Linear, Circular",
        summary: "Deep dive into the three motion types and when to use each.",
        level: .intermediate,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "motion.joint",
                title: "Joint Motion (J)",
                bodyText: "Joint motion moves each axis independently to reach the target position. The path is NOT a straight line — it's a curved path determined by how each individual axis needs to rotate.\n\n**Characteristics:**\n- Fastest motion type between two points\n- Path is not predictable (not a straight line)\n- Each axis moves at a proportional speed so they all arrive together\n- Speed is specified as a percentage of maximum (e.g., 50%)\n\n**When to use Joint motion:**\n- Moving between work positions (approach/retract)\n- Getting the robot from one area to another\n- Any time a straight-line path is not required\n- Never use for welding paths!",
                imageName: nil,
                keyPoints: [
                    "Fastest motion type but path is curved/unpredictable",
                    "Speed is a percentage of maximum axis speed",
                    "Use for approach, retract, and repositioning moves"
                ],
                tip: nil
            ),
            LessonSection(
                id: "motion.linear",
                title: "Linear Motion (L)",
                bodyText: "Linear motion moves the TCP (tool center point) in a perfectly straight line from the current position to the target.\n\n**Characteristics:**\n- Tool follows an exact straight line\n- Speed in mm/sec or cm/min (real-world units)\n- The controller calculates inverse kinematics in real time\n- May be slower than Joint motion\n- Can encounter singularities where motion is impossible\n\n**When to use Linear motion:**\n- All welding paths (weld start to weld end)\n- Approaching a workpiece in a specific direction\n- Any time you need a predictable, straight path\n- Touch sensing and seam tracking\n\n**Welding speed example:**\nA typical MIG weld on mild steel might use 30-60 cm/min travel speed.",
                imageName: nil,
                keyPoints: [
                    "TCP follows a perfectly straight line",
                    "Speed in real-world units (mm/sec or cm/min)",
                    "Required for all welding paths"
                ],
                tip: "If you get a singularity error during linear motion, switch the problem segment to Joint motion or add an intermediate waypoint."
            ),
            LessonSection(
                id: "motion.circular",
                title: "Circular Motion (C)",
                bodyText: "Circular motion moves the TCP along a curved arc. It requires two points to define the arc — a via-point and an endpoint.\n\n**How it works:**\nThe robot uses three points to define the arc:\n1. Current position (start of the arc)\n2. Via-point (a point on the arc, taught as part of the C instruction)\n3. Endpoint (where the arc ends)\n\n**TP program syntax:**\n```\n3: C P[5]\n   : P[6] 30cm/min FINE\n```\nP[5] is the via-point, P[6] is the endpoint.\n\n**When to use Circular motion:**\n- Welding around curved surfaces\n- Following a round workpiece contour\n- Any path that follows a smooth arc\n\nFor complex curves, use multiple circular segments connected together.",
                imageName: nil,
                keyPoints: [
                    "Requires a via-point and endpoint (3 points total define the arc)",
                    "Used for welding curved paths",
                    "Multiple arcs can be chained for complex curves"
                ],
                tip: "Teach the via-point at roughly the midpoint of the arc for the best accuracy."
            )
        ],
        estimatedMinutes: 12,
        prerequisites: ["fanuc.intermediate.tp-programs"]
    )

    static let weldingBasics = Lesson(
        id: "fanuc.intermediate.welding-basics",
        title: "Welding Basics: MIG/MAG Overview",
        summary: "Understand the fundamentals of MIG/MAG welding as applied to robotic welding.",
        level: .intermediate,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "weld.process",
                title: "The MIG/MAG Process",
                bodyText: "MIG (Metal Inert Gas) and MAG (Metal Active Gas) welding — also called GMAW (Gas Metal Arc Welding) — is the most common robotic welding process.\n\n**How it works:**\n1. A consumable wire electrode is fed through the welding torch\n2. An electric arc forms between the wire and the workpiece\n3. The arc melts both the wire and the base metal\n4. Shielding gas flows through the torch to protect the molten weld pool from atmospheric contamination\n5. The molten metal solidifies to form the weld joint\n\n**MIG vs MAG:**\n- **MIG**: Uses inert gas (Argon, Helium). For aluminum, stainless steel.\n- **MAG**: Uses active gas (CO2, or Argon/CO2 mix). For mild and low-alloy steel.\n- In practice, most robotic welding on steel uses MAG with 75% Argon / 25% CO2 mix.",
                imageName: nil,
                keyPoints: [
                    "Wire electrode is melted by an electric arc",
                    "Shielding gas protects the weld from contamination",
                    "MAG (Ar/CO2 mix) is most common for steel welding"
                ],
                tip: nil
            ),
            LessonSection(
                id: "weld.parameters",
                title: "Key Welding Parameters",
                bodyText: "The quality of a robotic weld depends on several interrelated parameters:\n\n**Wire Feed Speed (WFS)**: How fast the welding wire is fed. Measured in inches/min or meters/min. Higher WFS = more filler metal = higher heat input.\n\n**Voltage**: Controls the arc length. Higher voltage = wider, flatter bead. Lower voltage = narrower, more convex bead.\n\n**Travel Speed**: How fast the robot moves along the weld path. Measured in cm/min. Faster = less heat input, thinner bead.\n\n**Stick-Out (CTWD)**: Contact Tip to Work Distance. The distance from the contact tip to the workpiece. Typically 15-20mm for MIG. Affects current and penetration.\n\n**Shielding Gas Flow**: Typically 15-25 CFH (cubic feet per hour). Too little = porosity. Too much = turbulence.",
                imageName: nil,
                keyPoints: [
                    "WFS, voltage, travel speed, and stick-out are the main parameters",
                    "Parameters are interrelated — changing one affects the others",
                    "Stick-out is typically 15-20mm for MIG welding"
                ],
                tip: "If you see porosity (holes) in your welds, check the gas flow and look for drafts in the cell."
            ),
            LessonSection(
                id: "weld.defects",
                title: "Common Weld Defects",
                bodyText: "Understanding weld defects helps you troubleshoot robot welding programs:\n\n**Porosity**: Gas pockets trapped in the weld. Caused by insufficient gas coverage, dirty base metal, or excessive wind.\n\n**Undercut**: A groove melted into the base metal at the weld toe. Caused by excessive voltage or travel speed.\n\n**Lack of Fusion**: Weld metal doesn't fuse with the base metal. Caused by insufficient heat input or wrong torch angle.\n\n**Burn-through**: Excessive penetration that melts through the workpiece. Caused by too much heat input or too slow travel speed.\n\n**Spatter**: Molten metal droplets on the workpiece surface. Caused by high voltage, wrong wire type, or poor gas coverage.\n\n**Inconsistent bead**: Varying bead width/height. Often caused by inconsistent stick-out due to poor TCP calibration or fixture variation.",
                imageName: nil,
                keyPoints: [
                    "Porosity = gas pockets, check gas flow and cleanliness",
                    "Undercut = too much voltage or travel speed",
                    "Inconsistent beads often indicate a TCP or fixture problem"
                ],
                tip: nil
            )
        ],
        estimatedMinutes: 15,
        prerequisites: ["fanuc.intermediate.motion-types"]
    )

    static let weldSchedules = Lesson(
        id: "fanuc.intermediate.weld-schedules",
        title: "Weld Schedules Introduction",
        summary: "Learn how FANUC robots manage welding parameters through weld schedules.",
        level: .intermediate,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "sched.what",
                title: "What is a Weld Schedule?",
                bodyText: "A weld schedule is a saved set of welding parameters that the robot uses during welding. Instead of programming individual voltage, wire speed, and other parameters for each weld, you store them in a numbered schedule.\n\n**A typical weld schedule contains:**\n- Wire Feed Speed (WFS)\n- Voltage (or trim)\n- Travel Speed\n- Arc Start parameters (start WFS, start voltage, start time)\n- Arc End parameters (crater fill WFS, crater fill voltage, crater fill time)\n- Burnback time\n\n**In TP programs, you reference schedules by number:**\n```\n3: Arc Start[1]          ; Use weld schedule 1 to start arc\n4: L P[3] 30cm/min FINE  ; Weld at travel speed\n5: Arc End[1]            ; Use schedule 1 end parameters\n```",
                imageName: nil,
                keyPoints: [
                    "Weld schedules are saved sets of welding parameters",
                    "Referenced by number in TP programs (e.g., Arc Start[1])",
                    "Include start, weld, and end parameters"
                ],
                tip: nil
            ),
            LessonSection(
                id: "sched.setup",
                title: "Setting Up Weld Schedules",
                bodyText: "Weld schedules are configured through the welding setup menus on the teach pendant.\n\n**Basic schedule setup steps:**\n1. Navigate to MENU > SETUP > WELD SCHEDULE\n2. Select the schedule number to edit\n3. Set the weld parameters:\n   - **Weld WFS**: Main welding wire feed speed\n   - **Weld Voltage**: Main welding voltage (or trim if using synergic)\n   - **Start WFS**: Wire feed speed during arc start (often higher)\n   - **Start Voltage**: Voltage during arc start\n   - **Start Time**: How long to use start parameters before switching to weld parameters\n   - **Crater WFS**: Wire feed speed for crater fill at end\n   - **Crater Voltage**: Voltage for crater fill\n   - **Crater Time**: Duration of crater fill\n   - **Burnback Time**: Time to maintain voltage after wire stops feeding\n\n**Synergic welding**: Many modern welders use synergic (one-knob) control where you set the WFS and the welder automatically sets the voltage. This simplifies schedule setup significantly.",
                imageName: nil,
                keyPoints: [
                    "Configure schedules in MENU > SETUP > WELD SCHEDULE",
                    "Set start, weld, and end parameters separately",
                    "Synergic welders auto-set voltage based on WFS"
                ],
                tip: "Start with the welding manufacturer's recommended parameters, then fine-tune from there."
            ),
            LessonSection(
                id: "sched.multiple",
                title: "Using Multiple Schedules",
                bodyText: "Different welds on the same part may require different parameters. Use multiple schedules:\n\n**Example: Welding a bracket with two different joints**\n- Schedule 1: Thin fillet weld (lower WFS, faster travel)\n- Schedule 2: Heavy fillet weld (higher WFS, slower travel)\n\n**In the program:**\n```\n1: J P[1] 100% FINE\n2: L P[2] 500mm/sec FINE\n3: Arc Start[1]           ; Thin weld\n4: L P[3] 40cm/min FINE\n5: Arc End[1]\n6: L P[4] 500mm/sec FINE\n7: Arc Start[2]           ; Heavy weld\n8: L P[5] 25cm/min FINE\n9: Arc End[2]\n10: J P[6] 100% FINE\n```\n\nOrganize your schedules logically. Many shops use a numbering convention like Schedule 1-10 for thin material, 11-20 for medium, 21-30 for thick.",
                imageName: nil,
                keyPoints: [
                    "Different joints may need different weld schedules",
                    "Reference different schedule numbers in the same program",
                    "Use a consistent numbering system for organization"
                ],
                tip: "Document your weld schedules in a log book. When a weld passes inspection, record the exact parameters."
            )
        ],
        estimatedMinutes: 15,
        prerequisites: ["fanuc.intermediate.welding-basics"]
    )

    static let programEditing = Lesson(
        id: "fanuc.intermediate.program-editing",
        title: "Program Editing Techniques",
        summary: "Master the essential skills of editing and modifying TP programs.",
        level: .intermediate,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "edit.insert",
                title: "Inserting and Deleting Lines",
                bodyText: "As you create more complex TP programs, you will frequently need to add, remove, and rearrange instructions. Knowing how to efficiently insert and delete lines is one of the most fundamental program editing skills.\n\n**Inserting a new line:**\n1. Move the cursor to the line where you want the new instruction to appear AFTER\n2. Press **F3 (INST)** to open the instruction menu\n3. Select the type of instruction you want to insert (motion, I/O, logic, etc.)\n4. The new instruction appears below the cursor line\n5. All subsequent line numbers shift down automatically\n\n**Deleting a line:**\n1. Move the cursor to the line you want to delete\n2. Press **F4 (EDCMD)** and select DELETE\n3. Confirm the deletion when prompted\n4. The remaining lines are renumbered sequentially\n\n**Important considerations:**\n- After inserting or deleting lines, the controller automatically renumbers all instructions so they remain sequential (1, 2, 3, etc.)\n- Position references (P[1], P[2]) are NOT affected by line renumbering — P[3] stays P[3] regardless of which line it appears on\n- Label references (LBL[x]) and jump targets are also preserved\n- Always review the program flow after making structural changes to ensure the logic is still correct\n\n**Best practices:**\n- Test after every change, especially after deleting motion lines, to ensure the robot path is still safe\n- If you accidentally delete a line, you may need to re-teach the position — there is no undo function on most pendant firmware versions\n- Consider saving a backup copy of the program before making major edits",
                imageName: nil,
                keyPoints: [
                    "F3 inserts a new instruction below the cursor",
                    "F4 opens the edit command menu for deleting lines",
                    "Line numbers are automatically renumbered after edits",
                    "Always test after every change to verify safe motion paths"
                ],
                tip: "Before making major edits, create a backup of your program using the COPY function in the program list screen."
            ),
            LessonSection(
                id: "edit.params",
                title: "Editing Motion Parameters",
                bodyText: "Once a motion instruction exists in your program, you can modify its parameters without re-teaching the position. This is one of the most common editing tasks when tuning a welding program.\n\n**Changing speed:**\n1. Move the cursor to the speed value in the motion line\n2. Press ENTER to highlight it\n3. Type the new speed value and press ENTER\n4. For joint moves, speed is a percentage (1-100%)\n5. For linear and circular moves, speed is in mm/sec or cm/min\n\n**Changing termination type (FINE vs CNT):**\n1. Move the cursor to the termination field (FINE or CNT)\n2. Press F4 (CHOICE) to toggle between options\n3. For CNT, you can also set a blending value (CNT0 to CNT100)\n\n**When to use FINE:**\n- At weld start positions — the robot must be exactly at the start point before the arc initiates\n- At weld end positions — ensures the arc is properly terminated at the correct location\n- At any position where exact placement is critical\n- When transitioning between different weld segments\n\n**When to use CNT (continuous):**\n- For travel moves between welds where smooth, fast motion is desired\n- Intermediate points in a weld path where the robot should not pause\n- Approach and retract points where slight path rounding is acceptable\n- Higher CNT values (CNT50, CNT100) create smoother but less precise blending\n\n**Changing motion type:**\n1. Move the cursor to the motion type (J, L, or C)\n2. Press F4 (CHOICE) to cycle through available types\n3. Be careful changing from J to L or vice versa — the path changes significantly\n4. Changing from J to L near singularities may cause errors",
                imageName: nil,
                keyPoints: [
                    "Speed, termination, and motion type can be changed without re-teaching",
                    "FINE for precise stops at weld starts and ends",
                    "CNT for smooth blending on travel moves"
                ],
                tip: "When tuning weld travel speed, make small adjustments (5-10 cm/min) and test each change to observe the effect on bead quality."
            ),
            LessonSection(
                id: "edit.touchup",
                title: "Touch-Up: Re-teaching Points",
                bodyText: "Touch-up is the process of overwriting an existing taught position with the robot's current location. This is one of the most frequently used editing operations in production environments.\n\n**How to perform a touch-up:**\n1. Open the program and move the cursor to the line containing the point you want to update\n2. Jog the robot to the corrected position\n3. Press **F2 (TOUCHUP)** — this is equivalent to pressing SHIFT + POINT for recording\n4. The position data for that point is immediately overwritten with the robot's current joint and Cartesian values\n5. The old position data is lost — there is no undo\n\n**When to use touch-up:**\n- **After fixture changes**: When a welding fixture is adjusted, replaced, or repositioned, the taught points may no longer align with the workpiece. Touch-up lets you correct individual points without rewriting the entire program.\n- **After TCP recalibration**: If the welding torch is replaced or the TCP is re-calibrated, positions defined in Cartesian coordinates should still be correct, but it is good practice to verify and touch up critical points.\n- **Minor adjustments**: When a weld needs to be shifted slightly — for example, moving a weld start point 2mm to the left to better center on a joint.\n- **Wear compensation**: Over time, fixtures and tooling wear. Periodic touch-up of key positions keeps the program accurate.\n\n**Important warnings:**\n- Always re-test the program after touching up points. Even small position changes can create unexpected motion paths, especially between consecutive points.\n- Touch-up overwrites ALL position data for that point (all 6 axes plus configuration). Make sure the robot's full orientation is correct, not just the X/Y/Z position.\n- If many points need updating, consider whether a user frame shift might be more efficient than individual touch-ups.",
                imageName: nil,
                keyPoints: [
                    "F2 TOUCHUP overwrites a point with the robot's current position",
                    "Use after fixture changes, TCP recalibration, or minor adjustments",
                    "Always re-test the program after touching up any points"
                ],
                tip: "Before touching up, jog to the existing point first (run that line in step mode) to see how far off it is. This helps you understand the magnitude of the correction needed."
            ),
            LessonSection(
                id: "edit.organize",
                title: "Program Organization",
                bodyText: "Well-organized programs are easier to understand, maintain, and troubleshoot. As you build more programs, establishing good organizational habits will save significant time.\n\n**Naming conventions:**\nUse clear, descriptive program names that indicate the purpose and part:\\n- WELD_01, WELD_02 for welding programs\\n- SEARCH_01 for touch-sensing search routines\\n- MOVE_HOME for utility move programs\\n- TEST_WELD for test and tryout programs\\n\\nMany shops add a part number prefix: P1234_W01 (Part 1234, Weld 1).\n\n**Keeping programs short:**\nLong programs are difficult to debug and maintain. A good rule of thumb is to keep each program under 50 lines. If a program is getting longer, consider breaking it into subprograms.\n\n**Using CALL for subprograms:**\nThe CALL instruction runs another program as a subroutine:\\n```\\n1: CALL WELD_SEAM_1\\n2: CALL WELD_SEAM_2\\n3: CALL MOVE_HOME\\n```\\nThis approach lets you:\\n- Reuse common routines (like returning home)\\n- Test individual weld segments independently\\n- Organize complex parts into manageable pieces\\n- Make changes to one weld without affecting others\n\n**Commenting with remark lines:**\nUse REMARK instructions to add comments to your programs:\\n```\\n1: !Start of left bracket weld ;\\n2: J P[1] 100% FINE\\n3: !Weld seam 1 - horizontal fillet ;\\n4: L P[2] 500mm/sec FINE\\n```\\nRemarks begin with an exclamation mark (!) and are ignored during execution. Use them to describe what each section of the program does, note parameter choices, or flag areas that need attention.\n\n**Version management:**\nBefore making significant changes, copy the program with a version suffix (WELD_01_V2). This gives you a fallback if the changes do not work as expected.",
                imageName: nil,
                keyPoints: [
                    "Use clear naming conventions like WELD_01, SEARCH_01",
                    "Keep programs short — under 50 lines — and use CALL for subprograms",
                    "Add remark lines to document program sections and decisions"
                ],
                tip: "Create a MOVE_HOME utility program that returns the robot to its home position. Call it at the start and end of every main program for consistency."
            )
        ],
        estimatedMinutes: 12,
        prerequisites: ["fanuc.intermediate.tp-programs"]
    )

    static let weldScheduleConfig = Lesson(
        id: "fanuc.intermediate.weld-schedule-config",
        title: "Weld Schedule Configuration",
        summary: "Learn to set up and tune weld schedules for reliable arc welding.",
        level: .intermediate,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "weldsched.nav",
                title: "Navigating the Weld Schedule Menu",
                bodyText: "Before you can configure weld parameters, you need to know how to navigate the weld schedule menus on the FANUC teach pendant. The weld schedule system is where all your arc welding parameters live.\n\n**Accessing the weld schedule menu:**\n1. Press the **MENU** button on the teach pendant\n2. Navigate to **SETUP**\n3. Select **WELD SCHEDULE** from the setup submenu\n4. The weld schedule screen appears showing a list of available schedules\n\n**Understanding the schedule list:**\n- Schedules are numbered from 1 through 10 (expandable on some systems)\n- Each schedule number corresponds to the number used in Arc Start[n] and Arc End[n] instructions in your TP programs\n- The list shows a summary of key parameters for each schedule: WFS, voltage, and travel speed\n\n**Switching between schedules:**\n- Use the arrow keys to highlight the schedule number you want to edit\n- Press ENTER to open the detailed parameter screen for that schedule\n- Use the arrow keys to move between parameter fields within a schedule\n- Press PREV to return to the schedule list\n\n**Schedule organization tips:**\n- Schedule 1 is often used as a general-purpose or default weld setting\n- Group similar welds together (e.g., schedules 1-3 for thin material, 4-6 for thick material)\n- Document which schedule number is used for which weld — this saves troubleshooting time later\n- Some shops tape a printed schedule reference card near the pendant for quick lookup\n\n**Important note:**\nChanges to a weld schedule take effect immediately. If a program is referencing that schedule, the next time it runs it will use the updated parameters. Be cautious about editing schedules that are currently in production use.",
                imageName: nil,
                keyPoints: [
                    "Access weld schedules through MENU > SETUP > WELD SCHEDULE",
                    "Schedules are numbered 1-10 and correspond to Arc Start/End numbers",
                    "Changes take effect immediately for any program using that schedule"
                ],
                tip: "Keep a written log of your schedule assignments (e.g., Schedule 1 = thin fillet, Schedule 2 = heavy fillet) posted near the robot cell."
            ),
            LessonSection(
                id: "weldsched.start",
                title: "Setting Start Parameters for Reliable Arc Starts",
                bodyText: "The arc start phase is critical — a poor start leads to defects, spatter, and inconsistent welds. The start parameters control the first fraction of a second when the arc is established.\n\n**Key start parameters:**\n\n**Start Wire Feed Speed (Start WFS):**\n- This is the WFS used during the initial arc start phase\n- Typically set LOWER than the main weld WFS\n- A lower start WFS gives the arc time to establish before ramping up to full speed\n- If start WFS is too high, the wire will stub into the workpiece and fail to start\n- If start WFS is too low, the arc may be erratic or blow through\n- Typical starting point: 70-80% of the main weld WFS\n\n**Start Voltage:**\n- The voltage during arc start\n- Usually set slightly LOWER than the main weld voltage\n- Lower voltage creates a shorter arc that is easier to establish\n- Typical starting point: 1-2 volts below weld voltage\n\n**Start Time:**\n- How long the start parameters are used before transitioning to main weld parameters\n- Measured in seconds\n- Typical range: 0.3 to 0.8 seconds\n- Too short: the arc does not fully stabilize before switching to weld parameters\n- Too long: excessive heat at the start of the weld\n\n**Gas Pre-flow:**\n- Shielding gas begins flowing BEFORE the arc starts\n- Typical range: 0.2 to 0.5 seconds\n- Purpose: purge air from the gas line and nozzle, ensuring shielding gas is present when the arc initiates\n- Without pre-flow, the first fraction of a second of welding has no gas coverage, causing porosity at the weld start\n\n**The goal of start parameters:**\nAvoid wire stub (wire jamming into the workpiece), establish the arc smoothly, and ensure gas coverage from the very first moment of welding. A well-tuned arc start is quiet with minimal spatter.",
                imageName: nil,
                keyPoints: [
                    "Start WFS should be lower than weld WFS to prevent wire stub",
                    "Start time of 0.3-0.8 seconds allows the arc to stabilize",
                    "Gas pre-flow of 0.2-0.5 seconds ensures shielding before arc initiation"
                ],
                tip: "If you are getting frequent arc start failures, try reducing the start WFS by 10-15% and increasing the start time by 0.1 seconds."
            ),
            LessonSection(
                id: "weldsched.tune",
                title: "Tuning Weld Parameters: WFS, Voltage, Travel Speed",
                bodyText: "The main weld parameters determine the quality, strength, and appearance of your weld bead. Understanding the relationship between these parameters is essential for producing good welds.\n\n**Wire Feed Speed (WFS) and current:**\n- WFS directly controls the welding current — higher WFS means more current\n- More current means more heat input and deeper penetration\n- More WFS also means more filler metal deposited per unit length\n- For mild steel with 0.035\" (0.9mm) wire, typical WFS ranges from 200-450 ipm depending on material thickness and joint type\n\n**Voltage and arc characteristics:**\n- Voltage controls the arc length — the distance the arc spans between the wire tip and the weld pool\n- Higher voltage creates a longer arc, producing a wider and flatter bead profile\n- Lower voltage creates a shorter arc, producing a narrower and more convex bead\n- Too high: excessive spatter, undercut, wide but shallow penetration\n- Too low: stubbing, narrow bead, potential lack of fusion on the sidewalls\n- Voltage and WFS must be balanced — as you increase WFS, voltage usually needs to increase proportionally\n\n**Travel speed and heat input:**\n- Travel speed is how fast the robot moves along the weld path\n- Slower travel speed increases heat input per unit length, producing a larger bead\n- Faster travel speed decreases heat input, producing a smaller bead\n- Too slow: excessive buildup, potential burn-through on thin material, wide heat-affected zone\n- Too fast: insufficient fill, potential undercut, narrow bead that may not meet size requirements\n\n**Starting points for mild steel (0.035\" wire, 75/25 gas):**\n- Thin material (1-2mm): WFS 200-250 ipm, 18-20V, 40-50 cm/min\n- Medium material (3-5mm): WFS 300-350 ipm, 22-24V, 30-40 cm/min\n- Thick material (6mm+): WFS 400-450 ipm, 25-28V, 25-35 cm/min\n\nThese are approximate starting points. Always make test welds and adjust based on visual inspection and weld quality testing.",
                imageName: nil,
                keyPoints: [
                    "WFS controls current and penetration — higher WFS means more heat",
                    "Voltage controls arc length and bead width",
                    "Travel speed controls heat input per unit length and bead size",
                    "All three parameters must be balanced together for good weld quality"
                ],
                tip: "When tuning, change only one parameter at a time and make a test weld after each change. This helps you understand the effect of each individual adjustment."
            ),
            LessonSection(
                id: "weldsched.end",
                title: "Setting Crater Fill and Burnback",
                bodyText: "The end of a weld is just as important as the start. Without proper end parameters, you will see craters, wire stick, and unprotected weld pools. The weld schedule end parameters control how the arc is terminated.\n\n**Crater Fill:**\nWhen welding stops abruptly, the weld pool contracts as it solidifies, leaving a concave depression called a crater. Craters are stress concentrators and can be the starting point for cracks.\n\n- Crater fill works by reducing WFS and voltage at the end of the weld for a brief period\n- The reduced parameters allow the weld pool to fill in and solidify gradually instead of collapsing\n- Typical crater fill WFS: 60-80% of main weld WFS\n- Typical crater fill voltage: 1-3 volts below main weld voltage\n- Typical crater fill time: 0.3 to 0.8 seconds\n- The result is a smoother, flatter weld termination without a depression\n\n**Burnback:**\nWhen wire feeding stops, there is still a short length of wire extending from the contact tip. If the arc cuts off immediately, this wire freezes into the weld pool, sticking the wire to the workpiece.\n\n- Burnback maintains the welding voltage for a brief moment after wire feeding stops\n- This melts back the wire tip to a clean ball shape\n- Typical burnback time: 0.05 to 0.15 seconds\n- Too much burnback: the wire melts back up into the contact tip, damaging it\n- Too little burnback: the wire sticks to the workpiece, requiring manual clipping before the next start\n- Proper burnback leaves a small ball on the wire tip, ready for a clean next arc start\n\n**Post-flow:**\n- Shielding gas continues flowing after the arc stops\n- Typical post-flow time: 0.3 to 1.0 seconds\n- Purpose: protect the still-molten weld pool and hot wire from atmospheric contamination as they cool\n- Insufficient post-flow causes oxidation (discoloration) and potential porosity at the weld end\n\nAll three end parameters work together to produce a clean, defect-free weld termination that is ready for the next welding cycle.",
                imageName: nil,
                keyPoints: [
                    "Crater fill prevents end craters by gradually reducing WFS and voltage",
                    "Burnback prevents wire stick by briefly maintaining voltage after feed stops",
                    "Post-flow protects the cooling weld pool with continued gas coverage"
                ],
                tip: "If the wire frequently sticks at the end of welds, increase the burnback time by 0.02-0.03 seconds at a time until you get a clean wire tip."
            )
        ],
        estimatedMinutes: 15,
        prerequisites: ["fanuc.intermediate.weld-schedules"]
    )

    static let completeWeldProgram = Lesson(
        id: "fanuc.intermediate.complete-weld-program",
        title: "Building a Complete Welding Program",
        summary: "Create a full welding program with approach, weld, and retract sequences.",
        level: .intermediate,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "weldprog.structure",
                title: "Program Structure: Approach, Weld, Retract",
                bodyText: "A well-structured welding program follows a consistent pattern that ensures safe motion, clean welds, and repeatable results. Every welding program should include distinct phases: approach, weld, and retract.\n\n**The typical welding program structure:**\n```\n1: J P[1] 100% FINE      ; Home position\n2: J P[2] 50% FINE       ; Approach point (above workpiece)\n3: L P[3] 100mm/s FINE   ; Weld start position\n4: Arc Start[1]          ; Begin welding with schedule 1\n5: L P[4] 30mm/s CNT     ; Weld path (travel speed)\n6: Arc End[1]            ; Stop welding\n7: L P[5] 100mm/s FINE   ; Retract from workpiece\n8: J P[1] 100% FINE      ; Return to home\n```\n\n**Phase 1 — Approach:**\n- Start from a known home position (J move at full speed)\n- Move to an approach point above or near the workpiece (J move at reduced speed)\n- Make a linear move to the exact weld start position (L move with FINE termination)\n- The approach ensures the robot reaches the weld start safely and from a predictable direction\n\n**Phase 2 — Weld:**\n- Arc Start initiates the welding arc using the specified schedule\n- Linear moves carry the torch along the weld path at welding travel speed\n- Use FINE termination at critical points (corners, direction changes)\n- Use CNT for smooth blending on straight or gently curved segments\n- Arc End terminates the welding arc with crater fill and burnback\n\n**Phase 3 — Retract:**\n- Immediately after Arc End, move away from the workpiece (L move at moderate speed)\n- The retract direction should move the torch clear of the workpiece and fixtures\n- Return to the home position (J move at full speed)\n- The robot is now ready for the next cycle\n\n**Key principle:** The program should always start and end at the same home position. This makes the program safe to run repeatedly and predictable for the operator.",
                imageName: nil,
                keyPoints: [
                    "Every weld program follows the pattern: home, approach, weld, retract, home",
                    "Use J moves for travel and L moves for weld paths and precise positioning",
                    "Always start and end at the same home position for repeatable cycles"
                ],
                tip: "Teach the approach point at least 50mm above the workpiece to provide clearance for fixtures and part variations."
            ),
            LessonSection(
                id: "weldprog.arc",
                title: "Adding Arc Start/End Instructions",
                bodyText: "The Arc Start and Arc End instructions are what turn a motion program into a welding program. They control when the welding equipment activates and which parameters are used.\n\n**Arc Start instruction:**\n- Format: Arc Start[n] where n is the weld schedule number\n- Placed BEFORE the first weld motion instruction\n- When executed, the robot:\\n  1. Starts gas pre-flow\\n  2. Initiates wire feed at the start WFS\\n  3. Applies start voltage to strike the arc\\n  4. After the start time elapses, transitions to main weld parameters\\n- The robot does NOT begin moving until the arc is successfully established\n- If the arc fails to start, the robot faults and stops\n\n**Arc End instruction:**\n- Format: Arc End[n] where n is the weld schedule number\n- Placed AFTER the last weld motion instruction\n- When executed, the controller:\\n  1. Applies crater fill parameters for the specified time\\n  2. Stops wire feed\\n  3. Applies burnback\\n  4. Maintains gas post-flow\\n- The robot continues to the next motion instruction while post-flow runs\n\n**Selecting the schedule number:**\n- The number in brackets corresponds to the weld schedule configured in MENU > SETUP > WELD SCHEDULE\n- Arc Start[1] and Arc End[1] both use schedule 1 parameters\n- You can use different schedule numbers for different welds in the same program\n\n**Multiple weld passes in one program:**\nFor parts requiring more than one weld, include multiple Arc Start/End pairs:\n```\nArc Start[1] ; First weld\nL P[3] ...\nArc End[1]\nL P[4] ... ; Travel to next weld\nArc Start[2] ; Second weld (different schedule)\nL P[5] ...\nArc End[2]\n```\nEach weld segment can use the same or different schedule numbers depending on the joint requirements.\n\n**Common mistakes to avoid:**\n- Placing Arc Start after the first weld move (the first segment will not be welded)\n- Forgetting Arc End (the arc continues during retract moves, damaging the part)\n- Using the wrong schedule number for a particular joint",
                imageName: nil,
                keyPoints: [
                    "Arc Start goes BEFORE the first weld motion instruction",
                    "Arc End goes AFTER the last weld motion instruction",
                    "The schedule number references the weld parameters in the schedule menu",
                    "Multiple Arc Start/End pairs can be used for multi-weld programs"
                ],
                tip: "Double-check your Arc Start and Arc End placement by reading through the program line by line before any live weld test."
            ),
            LessonSection(
                id: "weldprog.test",
                title: "Testing a Weld Program in Step Mode",
                bodyText: "Before running a new weld program at full speed with live welding, you must test it carefully. Step mode lets you execute the program one instruction at a time, giving you full control to verify each position and motion.\n\n**Step mode testing procedure:**\n\n1. **Load the program** on the teach pendant and move the cursor to line 1\n2. **Set speed override to a low value** (10-25%) for safety\n3. **Hold the deadman switch** to enable motion\n4. **Press FWD** to execute one line at a time\n5. **Observe the robot** at each step — check position, clearance, and path\n6. **Release FWD** to pause between steps\n\n**What to check at each step:**\n- Is the robot where you expect it to be?\n- Is there adequate clearance from fixtures, clamps, and the workpiece?\n- Is the torch angle correct relative to the weld joint?\n- Is the stick-out distance correct at the weld start position?\n- Do the linear moves follow the intended weld path?\n\n**Dry run first (no arc):**\nFor initial testing, you can step through the program with the welding equipment disabled. This lets you verify all the motion paths without striking an arc. On FANUC systems, you can:\\n- Set the weld enable flag to OFF in the system variables\n- Or temporarily remove the Arc Start/End instructions\n- Or use the DRY RUN function if available on your software version\n\n**Step testing with arc:**\nOnce the motion path is verified, enable welding and step through again at low speed. Watch for:\\n- Clean arc start (no excessive spatter or stub)\n- Consistent bead along the path\n- Proper weld termination (no crater or wire stick)\n- Adequate gas coverage (listen for crackling which indicates porosity)\n\nStep mode testing takes time but prevents crashes, weld defects, and wasted material.",
                imageName: nil,
                keyPoints: [
                    "Always step through a new program one line at a time before continuous run",
                    "Check position, clearance, torch angle, and stick-out at each step",
                    "Test motion paths without welding first (dry run), then test with arc"
                ],
                tip: "Keep one hand on the emergency stop during initial testing of any new program, even in step mode."
            ),
            LessonSection(
                id: "weldprog.dryrun",
                title: "Dry Run vs. Live Weld Testing",
                bodyText: "Testing a welding program is a multi-stage process. Rushing to live welding without proper dry run testing leads to crashes, defective parts, and wasted material. A disciplined testing approach saves time in the long run.\n\n**Stage 1 — Dry Run (No Arc):**\nA dry run executes the complete program with robot motion but without activating the welding equipment. No wire feeds, no arc, no gas.\n\n- Purpose: verify all motion paths, clearances, and positions are correct\n- Run at reduced speed (25-50% override)\n- Watch for potential collisions with fixtures, clamps, or the workpiece\n- Verify the robot approaches and retracts from the correct directions\n- Check that the torch maintains proper orientation throughout the weld path\n- Run the dry run multiple times from different vantage points to check all clearances\n\n**What dry run catches:**\n- Collision risks with fixtures or the workpiece\n- Incorrect positions from teaching errors\n- Motion path problems (unexpected paths between points)\n- Missing or incorrect motion types (J vs L)\n- Program flow issues (wrong order of operations)\n\n**Stage 2 — Live Weld at Reduced Speed:**\nOnce the dry run is clean, enable welding and run at 50% speed override.\n\n- The weld will be slower than intended, which actually deposits more filler metal\n- Focus on arc start quality, bead consistency, and arc end quality\n- Listen for the arc — a smooth, consistent buzzing indicates good parameters\n- Crackling or popping suggests porosity or shielding gas problems\n- Watch for spatter — excessive spatter indicates parameter issues\n\n**Stage 3 — Production Speed Test:**\nRun at 100% speed override for the final verification.\n\n- Check that the weld bead meets size and appearance specifications\n- Verify penetration with a cross-section test if required\n- Confirm cycle time meets production requirements\n- Run 3-5 consecutive cycles to verify repeatability\n\n**Important:** Document your final parameters and any adjustments made during testing. This information is invaluable when setting up similar welds in the future or troubleshooting problems that arise later.",
                imageName: nil,
                keyPoints: [
                    "Dry run first to verify motion without welding — catches collision risks",
                    "Live test at 50% speed to verify arc quality before production speed",
                    "Run at 100% speed for final verification of bead quality and cycle time"
                ],
                tip: "Keep a testing log for each new program: record the date, parameters adjusted, and results of each test run. This builds a valuable reference for future programs."
            )
        ],
        estimatedMinutes: 15,
        prerequisites: ["fanuc.intermediate.weld-schedule-config"]
    )
}
