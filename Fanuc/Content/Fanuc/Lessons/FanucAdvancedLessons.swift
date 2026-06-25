import Foundation

struct FanucAdvancedLessons {
    static let all: [Lesson] = [
        programLogic,
        weavePatterns,
        torchAngles,
        arcRoutines,
        troubleshooting,
        multiPass,
        productionProgramming,
        errorRecovery
    ]

    static let programLogic = Lesson(
        id: "fanuc.advanced.program-logic",
        title: "Program Logic: IF/THEN, Registers, I/O",
        summary: "Add intelligence to your programs with conditional logic and data registers.",
        level: .advanced,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "logic.registers",
                title: "Registers",
                bodyText: "Registers are numbered variables that store data in the robot controller. There are two main types:\n\n**Numeric Registers (R[])**: Store numbers (integers or decimals).\n- R[1] through R[200] (typically)\n- Used for counters, calculations, parameters\n- Example: R[1] = part count, R[2] = weld pass number\n\n**Position Registers (PR[])**: Store robot positions (X, Y, Z, W, P, R + config).\n- PR[1] through PR[100] (typically)\n- Used for offsets, calculated positions\n- Can be modified by arithmetic\n\n**Using registers in programs:**\n```\nR[1] = 0              ; Initialize counter\nR[1] = R[1] + 1       ; Increment counter\nPR[1] = LPOS          ; Store current position\n```",
                imageName: nil,
                keyPoints: [
                    "R[] stores numbers, PR[] stores positions",
                    "Used for counters, offsets, and calculated values",
                    "Can be read and written from TP programs"
                ],
                tip: "Keep a register assignment sheet. Avoid using the same register number for different purposes."
            ),
            LessonSection(
                id: "logic.ifthen",
                title: "IF/THEN Conditional Logic",
                bodyText: "Conditional statements allow your program to make decisions:\n\n**Basic IF statement:**\n```\nIF R[1] = 5, JMP LBL[10]\n```\nIf register 1 equals 5, jump to label 10.\n\n**Comparison operators:**\n- = (equal)\n- <> (not equal)\n- < (less than)\n- > (greater than)\n- <= (less than or equal)\n- >= (greater than or equal)\n\n**Labels and jumps:**\n- LBL[n]: Marks a location in the program\n- JMP LBL[n]: Jumps to that label\n\n**Example: Weld multiple passes**\n```\n1: R[1] = 1              ; Pass counter\n2: LBL[1]                ; Start of loop\n3: CALL WELD_PASS\n4: R[1] = R[1] + 1\n5: IF R[1] <= 3, JMP LBL[1]  ; Repeat 3 passes\n```",
                imageName: nil,
                keyPoints: [
                    "IF condition, JMP LBL[n] for conditional branching",
                    "Use labels (LBL) and jumps (JMP) for program flow",
                    "Combine with registers for loops and decision-making"
                ],
                tip: nil
            ),
            LessonSection(
                id: "logic.io",
                title: "Digital I/O",
                bodyText: "Digital I/O (Input/Output) signals let the robot communicate with external equipment like welders, sensors, clamps, and PLCs.\n\n**Digital Outputs (DO[])**: Robot sends signals OUT\n- DO[1] = ON  — Turn on output 1 (e.g., activate a clamp)\n- DO[1] = OFF — Turn off output 1\n\n**Digital Inputs (DI[])**: Robot reads signals IN\n- IF DI[1] = ON — Check if input 1 is on (e.g., part present sensor)\n\n**Common I/O uses in welding cells:**\n- DO: Clamp/unclamp fixture, signal PLC, purge gas, start/stop welder\n- DI: Part present sensor, fixture clamped confirmation, welder ready signal\n\n**Example: Check part presence before welding**\n```\n1: IF DI[1] = OFF, JMP LBL[99]  ; No part — skip to end\n2: DO[1] = ON                     ; Clamp fixture\n3: WAIT 1.00(sec)                 ; Wait for clamp\n4: CALL WELD_PROG                 ; Run weld program\n5: DO[1] = OFF                    ; Unclamp\n6: LBL[99]\n```",
                imageName: nil,
                keyPoints: [
                    "DO[] sends signals to external equipment",
                    "DI[] reads signals from sensors and equipment",
                    "Essential for integration with welders, clamps, and PLCs"
                ],
                tip: "Always confirm I/O assignments with your electrician before testing. A wrong output can activate unexpected equipment."
            )
        ],
        estimatedMinutes: 20,
        prerequisites: ["fanuc.intermediate.weld-schedules"]
    )

    static let weavePatterns = Lesson(
        id: "fanuc.advanced.weave-patterns",
        title: "Weave Patterns for Welding",
        summary: "Use robotic weave patterns to create wider, stronger welds.",
        level: .advanced,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "weave.what",
                title: "What is Weaving?",
                bodyText: "Weaving is an oscillating side-to-side motion of the welding torch as it travels along the weld path. It's used to:\n\n- Create wider weld beads than a single stringer bead\n- Fill larger gaps or grooves\n- Improve fusion on both sides of a joint\n- Build up multi-pass welds\n\n**FANUC weave patterns:**\nThe robot controller can automatically weave the torch while following the programmed path. You don't need to teach individual weave points — the controller generates the weave motion based on parameters you set.",
                imageName: nil,
                keyPoints: [
                    "Weaving creates a side-to-side oscillation during welding",
                    "Used for wider beads, gap filling, and multi-pass welds",
                    "The controller generates weave motion automatically"
                ],
                tip: nil
            ),
            LessonSection(
                id: "weave.types",
                title: "Common Weave Types",
                bodyText: "FANUC supports several weave pattern types:\n\n**Sine Wave**: Smooth, sinusoidal oscillation. Most common pattern.\n- Good for general purpose weaving\n- Smooth, consistent bead appearance\n\n**Triangle**: Sharp, zigzag pattern.\n- Good for filling gaps\n- Spends more time at the edges\n\n**L-Shape**: Pauses at each side before crossing.\n- Excellent for fillet welds\n- Ensures fusion at the root and toe\n\n**Circle**: Circular oscillation.\n- Used for specialized applications\n- Good for building up material\n\n**Key parameters for all patterns:**\n- **Amplitude**: Width of the weave (how far side to side)\n- **Frequency**: How many oscillations per unit of travel\n- **Dwell time**: How long to pause at each side (improves toe fusion)",
                imageName: nil,
                keyPoints: [
                    "Sine wave is the most common general-purpose pattern",
                    "L-shape is excellent for fillet welds",
                    "Amplitude, frequency, and dwell time are the key settings"
                ],
                tip: "For fillet welds, try L-shape with 0.3-0.5 second dwell time at each side for good fusion."
            ),
            LessonSection(
                id: "weave.setup",
                title: "Setting Up Weave in Programs",
                bodyText: "To add weaving to a welding program:\n\n1. **Select a weave pattern** in the weld schedule or weave setup menu\n2. **Set the amplitude**: Start with 2-4mm for narrow weaves\n3. **Set the frequency**: Typically 1-3 Hz (oscillations per second)\n4. **Set dwell times**: 0 for stringer-like, 0.2-0.5 sec for better side fusion\n\n**In the TP program:**\n```\n3: Weave Sine[1]         ; Start sine weave pattern 1\n4: Arc Start[1]\n5: L P[3] 25cm/min FINE  ; Slower travel speed for weave\n6: Arc End[1]\n7: Weave End\n```\n\n**Important notes:**\n- Reduce travel speed when weaving (the torch covers more distance)\n- The actual bead width = programmed path width + (2 × amplitude)\n- Test weave parameters on scrap material before production",
                imageName: nil,
                keyPoints: [
                    "Enable weave before Arc Start, disable after Arc End",
                    "Reduce travel speed when weaving",
                    "Test on scrap material to verify parameters"
                ],
                tip: nil
            )
        ],
        estimatedMinutes: 15,
        prerequisites: ["fanuc.advanced.program-logic"]
    )

    static let torchAngles = Lesson(
        id: "fanuc.advanced.torch-angles",
        title: "Torch Angles and Stick-Out",
        summary: "Master torch positioning for optimal weld quality.",
        level: .advanced,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "torch.travel",
                title: "Travel Angle",
                bodyText: "The travel angle is the angle of the torch relative to the direction of travel along the weld joint.\n\n**Push angle (forehand)**: Torch tilted 10-15° in the direction of travel.\n- Produces a wider, flatter bead\n- Better visibility of the weld pool\n- Less penetration\n- Common for thin materials\n\n**Drag angle (backhand)**: Torch tilted 10-15° opposite to travel direction.\n- Produces a narrower, more convex bead\n- Deeper penetration\n- More spatter\n- Common for thicker materials and when penetration is critical\n\n**Perpendicular (0°)**: Torch straight up relative to travel.\n- Balanced penetration and bead shape\n- Good starting point for optimization",
                imageName: nil,
                keyPoints: [
                    "Push angle: wider bead, less penetration (10-15°)",
                    "Drag angle: deeper penetration, narrower bead (10-15°)",
                    "Start perpendicular and adjust based on results"
                ],
                tip: "For most robotic MIG welding on steel, start with a 10° push angle and adjust from there."
            ),
            LessonSection(
                id: "torch.work",
                title: "Work Angle",
                bodyText: "The work angle is the angle of the torch across the joint (perpendicular to the direction of travel).\n\n**For butt joints:**\n- 90° (perpendicular to the surface)\n- Equal heat on both sides\n\n**For fillet welds (T-joints):**\n- 45° angle bisecting the joint angle\n- Equal leg sizes on both sides\n- Adjust toward the thicker member if plates are unequal thickness\n\n**For lap joints:**\n- 60-70° angle from the bottom plate\n- Directs more heat into the bottom (thicker) plate\n- Prevents burn-through on the thin upper plate\n\n**Common mistake**: Incorrect work angle is one of the most common causes of unequal leg sizes in fillet welds. If one leg is consistently larger than the other, adjust the work angle.",
                imageName: nil,
                keyPoints: [
                    "Butt joint: 90° work angle",
                    "T-joint fillet: 45° bisecting the joint",
                    "Unequal legs = adjust work angle toward thicker member"
                ],
                tip: nil
            ),
            LessonSection(
                id: "torch.stickout",
                title: "Stick-Out (CTWD)",
                bodyText: "Stick-out, or Contact Tip to Work Distance (CTWD), is the distance from the contact tip to the workpiece surface.\n\n**Why it matters:**\n- Stick-out directly affects welding current\n- Longer stick-out = more resistance = lower current = less penetration\n- Shorter stick-out = less resistance = higher current = more penetration\n\n**Recommended stick-out:**\n- Short-circuit transfer: 10-12mm (3/8\" - 1/2\")\n- Spray transfer: 15-20mm (5/8\" - 3/4\")\n- Pulsed spray: 15-20mm\n\n**For robotic welding:**\nConsistent stick-out is critical. The robot must maintain the same CTWD throughout the weld. This is why accurate TCP calibration and consistent fixturing are so important.\n\n**If stick-out varies during a weld:**\n- The current will fluctuate\n- Bead appearance will be inconsistent\n- Penetration will vary\n- The arc sound will change (listen for inconsistency)",
                imageName: nil,
                keyPoints: [
                    "Longer stick-out = lower current = less penetration",
                    "Typical range: 15-20mm for spray/pulse MIG",
                    "Consistent CTWD requires good TCP calibration and fixturing"
                ],
                tip: "If your weld bead looks inconsistent, check the CTWD consistency first. It's the most common robotic welding issue."
            )
        ],
        estimatedMinutes: 15,
        prerequisites: ["fanuc.advanced.weave-patterns"]
    )

    static let arcRoutines = Lesson(
        id: "fanuc.advanced.arc-routines",
        title: "Arc Start/End Routines",
        summary: "Configure reliable arc starts and clean arc endings.",
        level: .advanced,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "arc.start",
                title: "Arc Start Sequence",
                bodyText: "A reliable arc start is critical for consistent weld quality. When the robot executes Arc Start, a precise sequence occurs:\n\n1. **Gas pre-flow**: Shielding gas flows for a set time before the arc starts (0.2-1.0 sec). This purges the area of atmospheric gases.\n\n2. **Wire feed begin**: The wire begins feeding toward the workpiece.\n\n3. **Arc initiation**: When the wire touches the workpiece, current flows and the arc ignites.\n\n4. **Start parameters**: The welder uses the start WFS and voltage for a set duration (start time). These are often \"hot start\" parameters — slightly higher to ensure good fusion at the start.\n\n5. **Transition to weld parameters**: After the start time, parameters ramp to the steady-state weld values.\n\n6. **Robot begins travel**: The robot starts moving along the weld path.\n\n**If the arc fails to start**, the robot will retry a set number of times before alarming.",
                imageName: nil,
                keyPoints: [
                    "Gas pre-flow purges the area before arc starts",
                    "Start parameters are often hotter for reliable ignition",
                    "The system retries if the first arc start attempt fails"
                ],
                tip: nil
            ),
            LessonSection(
                id: "arc.end",
                title: "Arc End / Crater Fill",
                bodyText: "A good arc end prevents crater cracks at the end of the weld:\n\n1. **Crater fill**: The robot stops at the end point and the welder switches to crater fill parameters (typically lower WFS/voltage) for a set time. This fills the crater that would otherwise form.\n\n2. **Wire burnback**: After crater fill, the wire feed stops but voltage is maintained briefly. This \"burns back\" the wire to a clean ball, preventing it from sticking to the workpiece.\n\n3. **Gas post-flow**: Shielding gas continues flowing for a set time after the arc goes out (0.5-2.0 sec). This protects the cooling weld pool.\n\n4. **Robot resumes motion**: After the arc end sequence, the robot moves to the next position.\n\n**Crater fill parameters:**\n- WFS: 60-80% of weld WFS\n- Voltage: Same or slightly lower\n- Time: 0.3-0.8 seconds typically",
                imageName: nil,
                keyPoints: [
                    "Crater fill prevents cracks at the weld end point",
                    "Burnback prevents wire sticking to the workpiece",
                    "Gas post-flow protects the cooling weld"
                ],
                tip: "If your wire keeps sticking at the end of welds, increase the burnback time slightly."
            ),
            LessonSection(
                id: "arc.troubleshoot",
                title: "Troubleshooting Arc Start Problems",
                bodyText: "Common arc start issues and solutions:\n\n**Wire stubs into the workpiece (no arc):**\n- Contact tip worn — replace it\n- Voltage too low at start\n- Wire stick-out too long — trim wire before starting\n\n**Arc starts then immediately goes out:**\n- Start WFS too low\n- Start time too short\n- Poor work connection (ground clamp)\n\n**Excessive spatter at arc start:**\n- Start voltage too high\n- Wire feeding too fast at start\n- Anti-spatter spray depleted\n\n**Porosity at weld start:**\n- Gas pre-flow time too short\n- Gas flow rate too low\n- Nozzle clogged with spatter\n\n**General best practices:**\n- Always trim wire to 10-15mm before starting a weld cycle\n- Clean the nozzle regularly (robot can be programmed to do this automatically with a reamer station)\n- Replace contact tips on a regular schedule",
                imageName: nil,
                keyPoints: [
                    "Wire stubbing = check contact tip and voltage",
                    "Arc going out = check start WFS and ground connection",
                    "Porosity at start = increase gas pre-flow time"
                ],
                tip: nil
            )
        ],
        estimatedMinutes: 18,
        prerequisites: ["fanuc.advanced.torch-angles"]
    )

    static let troubleshooting = Lesson(
        id: "fanuc.advanced.troubleshooting",
        title: "Troubleshooting Common Issues",
        summary: "Diagnose and fix the most common problems in robotic welding cells.",
        level: .advanced,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "trouble.alarms",
                title: "Common Robot Alarms",
                bodyText: "FANUC robots display alarms when something goes wrong. Here are the most common ones:\n\n**SRVO-001: Operator panel E-stop**\n- An E-Stop button is pressed. Find and release it.\n\n**SRVO-002: Teach pendant E-stop**\n- The pendant E-Stop is pressed. Twist to release.\n\n**SRVO-007: External E-stop**\n- A cell E-Stop or safety interlock is tripped. Check gates and external E-Stops.\n\n**SRVO-023: Servo alarm - excess error**\n- The robot can't reach the commanded position. Usually means a collision, overload, or mechanical issue.\n\n**SRVO-050: Collision detect alarm**\n- The collision detection system was triggered. Check for obstructions.\n\n**MOTN-019: Position is not reachable**\n- The programmed position is outside the robot's work envelope. Re-teach the point.\n\n**To clear alarms**: Press RESET on the teach pendant after addressing the cause.",
                imageName: nil,
                keyPoints: [
                    "SRVO alarms relate to servo/motor issues",
                    "MOTN alarms relate to motion/path problems",
                    "Always address the cause before resetting an alarm"
                ],
                tip: "Write down the alarm code and message before resetting. This helps with troubleshooting patterns."
            ),
            LessonSection(
                id: "trouble.weld",
                title: "Weld Quality Issues",
                bodyText: "Systematic approach to troubleshooting weld quality:\n\n**Step 1: Check the basics**\n- Wire spool not empty or tangled?\n- Gas bottle not empty?\n- Contact tip in good condition?\n- Nozzle clear of spatter?\n- Ground clamp secure?\n\n**Step 2: Check consistency**\n- Is the TCP still accurate? (Check with a pointer tool)\n- Are parts fitting consistently in the fixture?\n- Is stick-out consistent throughout the weld?\n\n**Step 3: Check parameters**\n- Compare current weld schedule to known-good values\n- Has someone changed parameters?\n- Are the correct schedules being called in the program?\n\n**Step 4: Check the path**\n- Re-run the program without welding (dry run)\n- Check torch angle at each point\n- Verify consistent CTWD along the entire path\n\n**Step 5: Check consumables**\n- Wire condition (rust, kinks)\n- Liner condition (replace every 500-1000 lbs of wire)\n- Diffuser and gas cup condition",
                imageName: nil,
                keyPoints: [
                    "Always check basics first: wire, gas, tip, nozzle, ground",
                    "TCP accuracy is the #1 robot-specific issue",
                    "Dry run without welding to check the path"
                ],
                tip: "Keep a maintenance log. Most problems can be predicted by tracking consumable usage."
            ),
            LessonSection(
                id: "trouble.tcp",
                title: "TCP Calibration Issues",
                bodyText: "TCP (Tool Center Point) accuracy is critical for consistent robotic welding. If the TCP is wrong, the robot thinks the torch tip is in a different place than it actually is.\n\n**Signs of a bad TCP:**\n- Robot doesn't touch taught points accurately\n- Inconsistent stick-out during welding\n- Tool frame jogging doesn't move as expected\n- Weld starts are off-target\n\n**Common causes of TCP loss:**\n- Torch collision (even a small bump can bend the neck)\n- Contact tip wear (gradual)\n- Torch neck replacement with slightly different geometry\n- Someone manually re-taught the TCP incorrectly\n\n**Quick TCP check:**\n1. Mount a sharp pointer in a fixed location\n2. Jog the robot so the torch tip touches the pointer\n3. Rotate J4, J5, J6 while watching if the tip stays on the pointer\n4. If it moves off the pointer, the TCP needs recalibration\n\n**Re-calibrating TCP:**\nUse the FANUC 6-point TCP teaching method:\n1. Touch the pointer from 4-6 different orientations\n2. The controller calculates the TCP from these measurements\n3. Verify by rotating axes and checking tip position",
                imageName: nil,
                keyPoints: [
                    "Bad TCP = inconsistent weld position and stick-out",
                    "Common cause: torch collision or contact tip wear",
                    "Quick check: touch a pointer and rotate J4/J5/J6"
                ],
                tip: "Check TCP weekly or after any collision. A 1mm TCP error causes significant weld quality issues."
            )
        ],
        estimatedMinutes: 20,
        prerequisites: ["fanuc.advanced.arc-routines"]
    )

    static let multiPass = Lesson(
        id: "fanuc.advanced.multi-pass",
        title: "Multi-Pass Welding",
        summary: "Learn techniques for programming multi-pass welds on thick materials.",
        level: .advanced,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "multipass.when",
                title: "When Multi-Pass is Needed",
                bodyText: "Multi-pass welding is required when a single weld pass cannot fill the joint or provide sufficient strength. This is common on thick materials and large joint preparations.\n\n**When to use multi-pass welding:**\n- Material thickness greater than 6mm (1/4\")\n- Groove welds (V-groove, U-groove, J-groove)\n- Fillet welds on heavy plate where large leg sizes are needed\n- Structural joints requiring full penetration\n\n**The anatomy of a multi-pass weld:**\n\n1. **Root pass**: The first pass that bridges the gap at the bottom of the joint. Uses lower heat input for controlled penetration without burn-through. This is the most critical pass — it determines the quality of the entire weld.\n\n2. **Fill passes (hot pass and fill)**: Subsequent passes that fill the joint volume. Each pass is deposited on top of the previous one, building up the weld. These use moderate to high heat input for good fusion between passes.\n\n3. **Cap pass**: The final pass that covers the top of the joint. It must blend smoothly with the base material on both sides. Appearance and profile are important for the cap.\n\n**Key principle**: Each pass has different parameter requirements. The root pass needs controlled penetration, fill passes need high deposition, and the cap pass needs a smooth profile. Using the same weld schedule for all passes will produce poor results.\n\n**In robotic welding**, multi-pass programming requires the robot to return to the start of the joint after each pass, offset the path slightly for the next layer, and use the appropriate weld schedule for each pass.",
                imageName: nil,
                keyPoints: [
                    "Multi-pass is needed for material thickness over 6mm",
                    "Root, fill, and cap passes each have different requirements",
                    "Each pass requires different weld parameters for best results"
                ],
                tip: "Always do a test weld on scrap material of the same thickness and joint type before programming multi-pass on production parts."
            ),
            LessonSection(
                id: "multipass.offset",
                title: "Offset Techniques for Pass Stacking",
                bodyText: "In multi-pass welding, each subsequent pass must be offset from the previous one. FANUC robots use Position Registers (PR[]) to accomplish this efficiently.\n\n**Basic offset concept:**\nInstead of teaching a completely new path for each pass, you teach one base path and apply offsets to shift it for subsequent passes. This is faster to program and easier to maintain.\n\n**Using PR[] for vertical offset:**\n```\nPR[1] = (0, 0, 1.5, 0, 0, 0)\n```\nThis creates an offset of 1.5mm in the Z direction (vertical). When applied to the tool frame, this shifts the torch up by 1.5mm for the next pass.\n\n**Applying offsets in the program:**\n```\n1: L P[1] 100mm/sec FINE         ; Move to start (root pass)\n2: Arc Start[1]                   ; Root pass schedule\n3: L P[2] 25cm/min FINE\n4: Arc End[1]\n5: OFFSET PR[1]                   ; Apply 1.5mm offset\n6: L P[1] 100mm/sec FINE         ; Move to start (fill pass)\n7: Arc Start[2]                   ; Fill pass schedule\n8: L P[2] 30cm/min FINE\n9: Arc End[2]\n```\n\n**Stacking multiple offsets:**\nFor each additional pass, you can either accumulate offsets or use a calculated PR value:\n- PR[2] = PR[1] * pass_number for linear stacking\n- Or set PR[1] differently for each pass for more control\n\n**Lateral offsets for wide joints:**\nFor very wide grooves, fill passes may also need horizontal (lateral) offsets to cover the full joint width:\n```\nPR[2] = (0, 2.0, 1.5, 0, 0, 0)  ; 2mm lateral + 1.5mm vertical\n```\n\nThis technique keeps programming manageable even for welds requiring 10 or more passes.",
                imageName: nil,
                keyPoints: [
                    "Use PR[] to offset the base path for each subsequent pass",
                    "PR[1] = (0, 0, 1.5, 0, 0, 0) gives a 1.5mm vertical offset per pass",
                    "Lateral offsets are needed for wide groove joints",
                    "Offset technique avoids re-teaching the entire path for each pass"
                ],
                tip: nil
            ),
            LessonSection(
                id: "multipass.registers",
                title: "Using Registers for Pass Counting",
                bodyText: "Registers (R[]) are essential for automating multi-pass welding. They let you create loops that repeat the welding path with different parameters for each pass.\n\n**Basic pass counting loop:**\n```\n1: R[1] = 1                        ; Initialize pass counter\n2: LBL[1]                          ; Start of loop\n3: CALL WELD_PASS                  ; Call the welding subprogram\n4: R[1] = R[1] + 1                 ; Increment counter\n5: IF R[1] < 5, JMP LBL[1]        ; Repeat until 5 passes done\n```\nThis structure calls the WELD_PASS subprogram 4 times (R[1] goes from 1 to 4).\n\n**Different schedules per pass:**\nYou can use the pass counter to select different weld schedules:\n```\n1: R[1] = 1                        ; Pass counter\n2: LBL[1]\n3: IF R[1] = 1, CALL ROOT_PASS    ; Hotter root pass\n4: IF R[1] = 2, CALL FILL_PASS    ; Standard fill\n5: IF R[1] = 3, CALL FILL_PASS    ; Standard fill\n6: IF R[1] = 4, CALL CAP_PASS     ; Cooler cap pass\n7: R[1] = R[1] + 1\n8: IF R[1] <= 4, JMP LBL[1]\n```\n\n**Why different parameters matter:**\n- **Root pass**: Needs higher heat input for penetration into the base material. Slower travel speed, higher WFS.\n- **Fill passes**: Moderate parameters for efficient deposition and good inter-pass fusion.\n- **Cap pass**: Lower heat input for a smooth, flat profile. Slightly faster travel speed, lower WFS. Appearance is important.\n\n**Using registers for offset calculation:**\nYou can also use R[1] to calculate the offset for each pass:\n```\nPR[1,3] = R[1] * 1.5              ; Z offset = pass number × 1.5mm\n```\nThis dynamically sets the Z component of PR[1] based on the current pass number.\n\n**Best practice**: Keep your register assignments organized. Use a comment block at the top of your program listing which registers are used for what purpose.",
                imageName: nil,
                keyPoints: [
                    "Use R[] as a pass counter with IF/JMP loop structure",
                    "Root passes need hotter parameters, cap passes need cooler",
                    "Register value can dynamically calculate offset per pass"
                ],
                tip: "Always initialize your pass counter register at the start of the program. A leftover value from a previous run can cause unexpected behavior."
            ),
            LessonSection(
                id: "multipass.interpass",
                title: "Interpass Temperature and Timing",
                bodyText: "Interpass temperature — the temperature of the weld area before the next pass is deposited — is a critical quality factor in multi-pass welding. Exceeding the maximum interpass temperature can cause serious defects.\n\n**Why interpass temperature matters:**\n- Excessive heat buildup changes the metallurgy of the base material and previous weld passes\n- Overheating causes grain growth, reducing strength and toughness\n- Distortion increases with accumulated heat\n- Some materials (stainless steel, high-strength steel) are particularly sensitive\n\n**Typical maximum interpass temperatures by material:**\n- Mild steel (A36, A572): 150-250°C (300-480°F)\n- Stainless steel (304, 316): 150°C (300°F) maximum\n- High-strength low-alloy: 200°C (400°F) maximum\n- Aluminum alloys: 120°C (250°F) maximum\n\n**Programming wait times between passes:**\nThe WAIT instruction pauses the program for a specified duration:\n```\n1: Arc End[1]                      ; End of pass\n2: WAIT 30.00(sec)                 ; Wait 30 seconds for cooling\n3: OFFSET PR[1]                    ; Apply offset for next pass\n4: Arc Start[2]                    ; Start next pass\n```\n\n**Considerations for wait time:**\n- Wait time depends on material, thickness, heat input, and ambient temperature\n- Thicker materials retain heat longer and need more cooling time\n- In production, wait time directly affects cycle time — optimize it\n- Some cells use air jets or cooling stations to reduce wait time\n\n**Advanced approach — monitoring temperature:**\nIn production cells, an infrared temperature sensor can measure the actual interpass temperature. The robot reads the sensor via analog input and waits until the temperature drops below the limit:\n```\n1: LBL[5]\n2: IF AI[1] > 250, JMP LBL[5]    ; Wait until temp < 250°C\n```\n\n**What happens if interpass temperature is too high:**\n- Reduced mechanical properties (strength, toughness)\n- Increased risk of cracking (especially hydrogen-induced)\n- Excessive distortion of the weldment\n- Metallurgical defects visible under testing",
                imageName: nil,
                keyPoints: [
                    "Maximum interpass temp for mild steel: 150-250°C",
                    "Use WAIT instruction between passes for cooling time",
                    "Overheating causes reduced strength, distortion, and cracking"
                ],
                tip: "If your production cycle time can't accommodate the needed wait time, consider alternating between two parts — weld a pass on part A, then part B, then back to part A."
            )
        ],
        estimatedMinutes: 18,
        prerequisites: ["fanuc.advanced.weave-patterns"]
    )

    static let productionProgramming = Lesson(
        id: "fanuc.advanced.production-programming",
        title: "Production Programming",
        summary: "Design robust, maintainable programs for production welding cells.",
        level: .advanced,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "production.architecture",
                title: "Main Program / Subprogram Architecture",
                bodyText: "Production welding programs should follow a structured architecture that separates the overall workflow from individual weld operations. This makes programs easier to understand, debug, and maintain.\n\n**The main program handles the flow:**\n```\n1: !--- MAIN PROGRAM ---\n2: CALL PART_LOAD          ; Wait for part load signal\n3: CALL APPROACH_01        ; Move to first weld area\n4: CALL WELD_01            ; Perform weld 1\n5: CALL APPROACH_02        ; Move to second weld area\n6: CALL WELD_02            ; Perform weld 2\n7: CALL APPROACH_03        ; Move to third weld area\n8: CALL WELD_03            ; Perform weld 3\n9: CALL PART_UNLOAD        ; Signal part complete\n10: JMP LBL[1]             ; Repeat cycle\n```\n\n**Each CALL executes a subprogram** that contains the detailed motions and weld parameters for that specific operation. The main program reads like a table of contents.\n\n**Benefits of this architecture:**\n\n1. **Reusability**: If the same weld appears in multiple programs, you write the subprogram once and CALL it from each main program.\n\n2. **Easier debugging**: When a weld has a quality issue, you only need to look at that specific subprogram. The main program structure tells you exactly which subprogram corresponds to which weld.\n\n3. **Team collaboration**: One programmer can work on the main flow while another optimizes individual weld subprograms.\n\n4. **Modularity**: Adding or removing welds only requires adding or removing a CALL line in the main program and creating/deleting the corresponding subprogram.\n\n5. **Readability**: A well-structured main program can be understood in seconds, even by someone unfamiliar with the specific application.\n\n**Naming conventions matter:**\nUse descriptive program names that indicate the operation:\n- WELD_01, WELD_02 for weld subprograms\n- SEARCH_01 for touch sensing routines\n- APPROACH_01 for approach/retract moves\n- PART_LOAD, PART_UNLOAD for material handling",
                imageName: nil,
                keyPoints: [
                    "Main program handles flow: load, weld sequence, unload",
                    "CALL subprograms for each individual weld operation",
                    "Benefits: reusability, easier debugging, modularity"
                ],
                tip: "Name your subprograms descriptively. 'WELD_LH_BRACKET_01' is much more maintainable than 'PROG_17'."
            ),
            LessonSection(
                id: "production.call",
                title: "CALL and Program Organization",
                bodyText: "The CALL instruction is the foundation of organized FANUC robot programming. Understanding its capabilities and limitations is essential for production-quality programs.\n\n**Basic CALL usage:**\n```\nCALL WELD_01              ; Execute WELD_01 subprogram\n```\nWhen the robot reaches a CALL instruction, it pauses the current program, executes the called program completely, then returns to the next line.\n\n**Nesting depth:**\nCALL instructions can be nested — a called program can CALL another program. FANUC controllers typically support 4-8 levels of nesting:\n```\nMAIN_PROG → WELD_01 → ARC_ROUTINE → WEAVE_SETUP\n(Level 1)   (Level 2)  (Level 3)    (Level 4)\n```\nDon't nest too deeply. If you exceed the limit, the controller will alarm. Keep nesting to 3 levels or fewer for clarity.\n\n**Parameter passing via registers:**\nSince CALL doesn't directly pass parameters, use registers to communicate between programs:\n```\n! In MAIN_PROG:\nR[10] = 1                 ; Weld schedule number\nR[11] = 25                ; Travel speed (cm/min)\nCALL WELD_GENERIC\n\n! In WELD_GENERIC:\nArc Start[R[10]]          ; Use schedule from R[10]\nL P[2] R[11]cm/min FINE   ; Use speed from R[11]\n```\nThis lets you write one generic weld program and control its behavior from the calling program.\n\n**Naming conventions for organized programs:**\n- Use a consistent prefix system: WELD_, MOVE_, SEARCH_, IO_\n- Include the part or station number: WELD_FRAME_01, WELD_FRAME_02\n- Keep names within the character limit (varies by controller generation)\n- Document your naming convention so all programmers follow it\n\n**Program comments:**\nUse comment lines (!) liberally in your programs:\n```\n1: !--- LEFT SIDE FILLET WELD ---\n2: !--- SCHEDULE 3, 30cm/min ---\n3: J P[1] 100% FINE        ; Approach position\n```\nComments cost nothing in execution time and save hours in troubleshooting.",
                imageName: nil,
                keyPoints: [
                    "CALL executes a subprogram and returns to the next line",
                    "Nesting is limited to 4-8 levels; keep it to 3 or fewer",
                    "Use registers (R[]) to pass parameters between programs",
                    "Consistent naming conventions are essential for maintainability"
                ],
                tip: nil
            ),
            LessonSection(
                id: "production.cycletime",
                title: "Cycle Time Optimization",
                bodyText: "In production welding, cycle time directly impacts throughput and profitability. Optimizing robot motion between welds can significantly reduce cycle time without affecting weld quality.\n\n**Use CNT (Continuous) termination for travel moves:**\nBy default, the robot decelerates to a stop at each taught point (FINE termination). For travel moves (non-welding), this wastes time:\n```\n! Slow — robot stops at each point:\nJ P[1] 100% FINE\nL P[2] 500mm/sec FINE\n\n! Fast — robot blends through points:\nJ P[1] 100% CNT100\nL P[2] 500mm/sec CNT100\n```\nCNT100 means the robot blends smoothly through the point without stopping. CNT50 blends less (gets closer to the point). Use FINE only where the robot must reach the exact position (weld start/end points).\n\n**Minimize approach distances:**\nDon't travel further than necessary between welds. Teach approach points close to the work but with enough clearance to avoid collisions. A 50mm approach distance saves significant time compared to 200mm over many cycles.\n\n**Optimize speed overrides:**\n- Travel moves: Use maximum safe speed (100% for joint moves, high mm/sec for linear)\n- Approach moves: Use high speed until the final approach\n- Weld moves: Speed is set by the weld procedure — don't change it to save time\n\n**Use Joint moves for long repositioning:**\nJoint (J) moves are faster than Linear (L) moves for long distances because all axes move simultaneously to reach the target in minimum time:\n```\n! Fast — joint move for long travel:\nJ P[5] 100% CNT100        ; All axes move simultaneously\n\n! Slower — linear move for long travel:\nL P[5] 2000mm/sec CNT100   ; TCP follows a straight line\n```\nUse J moves for repositioning between weld areas. Use L moves only where a straight-line path is required (approaches and welding).\n\n**Other time-saving techniques:**\n- Overlap I/O operations with motion (send clamp signals during travel)\n- Reduce WAIT times to minimum safe values\n- Combine approach and retract moves where possible\n- Use concurrent motion instructions where available",
                imageName: nil,
                keyPoints: [
                    "Use CNT termination for travel moves to avoid deceleration stops",
                    "Joint moves are faster than Linear for long-distance repositioning",
                    "Minimize approach distances to reduce non-productive travel time"
                ],
                tip: "Profile your cycle time by timing each segment. Often 30-40% of cycle time is non-welding motion that can be optimized."
            ),
            LessonSection(
                id: "production.monitoring",
                title: "Production Monitoring with Registers",
                bodyText: "Production welding cells need to track metrics for quality control, maintenance scheduling, and production reporting. FANUC registers and I/O make this possible without external software.\n\n**Part count tracking:**\n```\n1: R[50] = R[50] + 1              ; Increment part counter\n2: DO[10] = PULSE, 0.5sec         ; Pulse output to PLC\n```\nR[50] keeps a running count of completed parts. The PLC can read this via I/O or communication protocol.\n\n**Cycle time tracking:**\n```\n1: TIMER[1] = RESET                ; Reset timer at cycle start\n2: TIMER[1] = START\n3: !--- (weld cycle here) ---\n4: TIMER[1] = STOP\n5: R[51] = TIMER[1]                ; Store cycle time in register\n```\nThis lets you monitor cycle time variation. If cycle time increases, it may indicate a developing problem.\n\n**Weld count for maintenance scheduling:**\n```\nR[52] = R[52] + 1                  ; Increment weld counter\nIF R[52] >= 500, CALL TORCH_CLEAN  ; Clean torch every 500 welds\nIF R[52] >= 500, R[52] = 0         ; Reset counter after cleaning\n```\nAutomatic maintenance scheduling based on actual production, not just time.\n\n**Digital I/O for PLC communication:**\nIn production cells, the robot communicates with a PLC (Programmable Logic Controller) that manages the entire cell:\n\n- **DO[] outputs to PLC**: Robot sends status signals\n  - DO[1]: Robot in home position\n  - DO[2]: Welding in progress\n  - DO[3]: Cycle complete\n  - DO[4]: Robot fault\n\n- **DI[] inputs from PLC**: Robot receives commands\n  - DI[1]: Part present / start cycle\n  - DI[2]: Emergency stop\n  - DI[3]: Part type selection\n\n**Example production handshake:**\n```\n1: LBL[1]\n2: IF DI[1] = OFF, JMP LBL[1]     ; Wait for part present\n3: DO[2] = ON                       ; Signal: welding in progress\n4: CALL WELD_SEQUENCE               ; Perform all welds\n5: DO[2] = OFF\n6: DO[3] = PULSE, 1.0sec           ; Signal: cycle complete\n7: R[50] = R[50] + 1               ; Increment part counter\n8: JMP LBL[1]                       ; Wait for next part\n```\n\nThis structure integrates the robot into the production cell and provides operators and management with real-time production data.",
                imageName: nil,
                keyPoints: [
                    "Use R[] registers for part count, cycle time, and weld count tracking",
                    "DI/DO signals handle communication with the cell PLC",
                    "Weld counters enable automatic maintenance scheduling"
                ],
                tip: "Back up your register values regularly. A controller reset can zero all registers and lose your production counts."
            )
        ],
        estimatedMinutes: 20,
        prerequisites: ["fanuc.advanced.multi-pass"]
    )

    static let errorRecovery = Lesson(
        id: "fanuc.advanced.error-recovery",
        title: "Error Recovery Strategies",
        summary: "Program automatic error recovery for common welding faults.",
        level: .advanced,
        brandID: "fanuc",
        sections: [
            LessonSection(
                id: "recovery.alarms",
                title: "Common Runtime Errors and Alarms",
                bodyText: "Understanding alarm categories and codes is the first step to programming effective error recovery. FANUC alarms are grouped by system area, each with a prefix that tells you where the problem originated.\n\n**SRVO alarms — Servo system issues:**\nThese relate to the robot's motors and motion system.\n- SRVO-001 through SRVO-007: E-stop related (operator panel, pendant, external)\n- SRVO-023: Excess error — robot can't reach commanded position (collision, overload)\n- SRVO-050: Collision detection triggered\n- SRVO-053: Disturbance excess — unexpected resistance during motion\n\n**ARC alarms — Welding process faults:**\nThese are specific to the arc welding process.\n- ARC-010: Arc start failure — could not establish arc\n- ARC-011: Arc lost during welding — arc went out mid-weld\n- ARC-016: Wire stick — wire welded to the workpiece or contact tip\n- ARC-020: Gas flow fault — shielding gas not detected\n\n**MOTN alarms — Motion planning errors:**\nThese occur when the controller can't plan a valid motion path.\n- MOTN-019: Position not reachable — outside work envelope\n- MOTN-023: Singularity — robot is in or near a singular configuration\n- MOTN-034: Speed limit exceeded — programmed speed too high for the motion\n\n**Reading alarm codes on the pendant:**\n1. When an alarm occurs, the alarm message appears on the pendant screen\n2. Press MENU → ALARM → ALARM LOG to see alarm history\n3. Each entry shows: alarm code, message, time, and which program line was executing\n4. Press DETAIL for more information about a specific alarm\n\n**Recording alarms for troubleshooting:**\nKeep a log of recurring alarms. Patterns tell you about developing problems — for example, increasing SRVO-023 alarms at the same program line may indicate fixture drift or a loosening bolt.",
                imageName: nil,
                keyPoints: [
                    "SRVO = servo/motor issues, ARC = welding faults, MOTN = motion errors",
                    "Alarm log shows history with timestamps and program line numbers",
                    "Recurring alarm patterns indicate developing problems"
                ],
                tip: "Photograph alarm screens with your phone. When calling FANUC support, having the exact alarm code and message saves significant troubleshooting time."
            ),
            LessonSection(
                id: "recovery.retry",
                title: "Automatic Retry Logic for Arc Starts",
                bodyText: "Arc start failures are one of the most common interruptions in robotic welding. Instead of stopping production and requiring operator intervention every time, you can program automatic retry logic.\n\n**Why arc starts fail:**\n- Spatter buildup on the contact tip or nozzle\n- Wire tip condition (balled, oxidized, or too long)\n- Dirty or oily workpiece surface at the start point\n- Worn contact tip losing electrical contact\n- Gas flow interruption\n\n**Basic retry logic:**\n```\n1: R[5] = 0                        ; Reset retry counter\n2: LBL[1]                          ; Retry start point\n3: Arc Start[1]                    ; Attempt arc start\n4: L P[2] 25cm/min FINE            ; Weld path\n5: Arc End[1]\n6: JMP LBL[2]                      ; Weld successful — skip retry\n7: !--- Arc start fail handler ---\n8: R[5] = R[5] + 1                 ; Increment retry counter\n9: IF R[5] >= 3, JMP LBL[99]      ; Max retries — alarm out\n10: L P[10] 200mm/sec FINE         ; Retract to safe position\n11: CALL WIRE_CUT                  ; Clean the wire tip\n12: WAIT 2.00(sec)                 ; Brief pause\n13: JMP LBL[1]                     ; Try again\n14: LBL[2]                         ; Continue after successful weld\n15: !--- next operation ---\n16: LBL[99]                        ; Max retries exceeded\n17: ABORT                          ; Stop program, alert operator\n```\n\n**The retry sequence:**\n1. Attempt the arc start normally\n2. If it fails, retract the torch from the workpiece\n3. Call a wire cleaning routine (cut wire to a clean tip)\n4. Wait briefly for any gas to purge\n5. Re-approach and try again\n6. After 3 failed attempts, stop and alert the operator\n\n**Wire cleaning routine:**\nMany welding cells include a wire cutter station. The robot moves to the cutter, feeds a short length of wire, and the cutter trims it to a clean end. This removes any oxidized or balled wire tip that might be preventing arc initiation.\n\n**Using R[] as the retry counter** allows you to track how many retries occur. If you log this data, you can predict when the contact tip needs replacement (increasing retries = deteriorating tip).\n\n**Important**: Always set a maximum retry limit. Without it, the robot will loop forever trying to start the arc, potentially damaging the workpiece or consumables.",
                imageName: nil,
                keyPoints: [
                    "Retract, clean wire, and retry up to 3 times before alarming",
                    "Use R[] as a retry counter to limit attempts",
                    "Increasing retry frequency indicates consumable wear"
                ],
                tip: "Log your retry counts over time. A sudden increase in arc start retries usually means it's time to change the contact tip."
            ),
            LessonSection(
                id: "recovery.resume",
                title: "Program Recovery After Faults",
                bodyText: "When a fault stops the robot mid-program, recovering safely and efficiently is critical. A poorly handled recovery can damage the part, the fixture, or the robot itself.\n\n**Resuming from an interrupted line:**\nAfter clearing an alarm, you can usually resume the program from the line where it stopped:\n1. Clear the alarm by pressing RESET\n2. Verify the robot position is safe\n3. Press CYCLE START to resume from the interrupted line\n\nHowever, this doesn't always work cleanly, especially if the robot was in the middle of a weld.\n\n**Position recovery — moving back to the path:**\nIf the robot was jogged away from the path during troubleshooting, you need to return it safely:\n\n1. **Check current position**: Read the robot's current position on the pendant display.\n2. **Move to a safe approach point**: Jog the robot (at low speed) to a position above and away from the workpiece.\n3. **Resume from a safe line**: Use the step-through mode (hold SHIFT + FWD) to execute one line at a time until the robot is back on the intended path.\n4. **Verify before full-speed operation**: Run the program in slow mode (reduced speed override) for at least one cycle to verify everything is correct.\n\n**Clearing alarms and resetting state:**\n- Press RESET to clear the current alarm\n- If RESET doesn't clear the alarm, the root cause hasn't been addressed\n- After clearing, check that all registers are in expected states\n- Verify I/O signals are correct (clamps engaged, sensors reading properly)\n\n**Resetting registers after a fault:**\nIf the fault occurred during a loop (multi-pass, cycle counting), registers may be in an intermediate state:\n```\n! Before resuming, verify:\nR[1] = ?    ; Which pass were we on?\nR[5] = ?    ; Retry counter state?\nR[50] = ?   ; Part counter — was this part counted?\n```\nYou may need to manually adjust register values before resuming to avoid skipping operations or double-counting.\n\n**When NOT to resume:**\n- If the weld was interrupted mid-bead, the partial weld may need to be ground out\n- If a collision occurred, check the TCP before resuming\n- If fixture position may have shifted, re-verify part location",
                imageName: nil,
                keyPoints: [
                    "Resume from the interrupted line after clearing the alarm",
                    "Jog back to a safe position before restarting if the robot was moved",
                    "Verify register states before resuming interrupted loops"
                ],
                tip: "After any collision alarm, always re-check the TCP before resuming production. Even a small TCP shift will affect every subsequent weld."
            ),
            LessonSection(
                id: "recovery.preventive",
                title: "Preventive Maintenance Programming",
                bodyText: "The best error recovery strategy is preventing errors in the first place. FANUC robots can be programmed to perform automatic maintenance tasks at scheduled intervals, dramatically reducing unplanned downtime.\n\n**Automatic torch cleaning (reamer station):**\nA reamer station sprays anti-spatter, reams (cleans) the nozzle, and optionally cuts the wire. Program the robot to visit the reamer station at regular intervals:\n```\n1: R[52] = R[52] + 1              ; Increment weld counter\n2: IF R[52] < 50, JMP LBL[5]     ; Skip cleaning if < 50 welds\n3: CALL TORCH_CLEAN                ; Go to reamer station\n4: R[52] = 0                       ; Reset weld counter\n5: LBL[5]                          ; Continue program\n```\nThe TORCH_CLEAN subprogram moves the robot to the reamer station, activates the reamer via DO[], waits for completion, then returns.\n\n**Wire cutter cycles:**\nCutting the wire to a clean tip between welds or at the start of each cycle ensures reliable arc starts:\n```\nCALL WIRE_CUT                       ; Move to cutter, cut wire\n```\nThe wire cutter station trims the wire to a consistent stick-out length with a clean end.\n\n**Nozzle check routines:**\nSome cells include a nozzle check sensor that verifies the nozzle is present and the gas cup is not damaged:\n```\n1: CALL NOZZLE_CHECK\n2: IF DI[15] = OFF, JMP LBL[99]   ; Nozzle missing — alarm\n```\nThis catches nozzle loss immediately rather than discovering it after welding with no gas coverage.\n\n**Scheduling maintenance based on weld count:**\nDifferent maintenance operations should occur at different intervals:\n- Wire cut: Every cycle or every 5-10 welds\n- Torch cleaning (reamer): Every 25-50 welds\n- Contact tip check: Every 500-1000 welds (alert operator)\n- Liner replacement: Every 200-500 lbs of wire (track via wire feed distance)\n\n**Example integrated maintenance schedule:**\n```\n1: R[52] = R[52] + 1              ; Weld counter\n2: IF R[52] >= 500, CALL TIP_ALERT ; Alert: check contact tip\n3: IF R[52] >= 50, CALL TORCH_CLEAN\n4: IF R[52] >= 50, R[52] = 0\n```\n\n**Benefits of programmed maintenance:**\n- Reduces unplanned downtime by 50-70% in typical welding cells\n- Extends consumable life by preventing damage from spatter buildup\n- Maintains consistent weld quality by keeping equipment in good condition\n- Provides data on consumable usage rates for ordering and scheduling",
                imageName: nil,
                keyPoints: [
                    "Schedule torch cleaning automatically based on weld count register",
                    "Wire cutter cycles ensure clean wire tips for reliable arc starts",
                    "Nozzle check sensors catch missing or damaged nozzles immediately",
                    "Programmed maintenance reduces unplanned downtime by 50-70%"
                ],
                tip: "Start with conservative maintenance intervals (more frequent) and gradually extend them as you learn how your specific application wears consumables."
            )
        ],
        estimatedMinutes: 15,
        prerequisites: ["fanuc.advanced.production-programming"]
    )
}
