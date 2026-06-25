import Foundation

enum PendantButtonID: String {
    // E-Stop
    case eStop

    // System Keys
    case shift
    case menu
    case select
    case edit
    case data
    case fctn

    // Function Keys
    case prevPage
    case nextPage
    case f1, f2, f3, f4, f5

    // Navigation
    case arrowUp, arrowDown, arrowLeft, arrowRight

    // Numeric
    case num0, num1, num2, num3, num4, num5, num6, num7, num8, num9
    case numDot, numMinus

    // Control Keys
    case reset
    case backspace
    case item
    case enter
    case hold
    case fwd
    case bwd
    case group
    case coord
    case speedUp
    case speedDown
    case posn
    case io
    case step
    case home

    // Jog Keys
    case jogXJ1Plus, jogXJ1Minus
    case jogYJ2Plus, jogYJ2Minus
    case jogZJ3Plus, jogZJ3Minus
    case jogWJ4Plus, jogWJ4Minus
    case jogPJ5Plus, jogPJ5Minus
    case jogRJ6Plus, jogRJ6Minus

    // Jog Keys (extended axes for classic pendant)
    case jogJ7Plus, jogJ7Minus
    case jogJ8Plus, jogJ8Minus

    // Classic Pendant Welding Keys
    case weldEnable
    case wirePlus, wireMinus
    case otf     // On-The-Fly
    case gas     // Gas purge
    case statusKey

    // Classic Pendant Utility Keys
    case teach
    case disp
    case diagHelp
    case awe2

    // Status LEDs
    case powerLED, faultLED

    var name: String {
        switch self {
        case .eStop: return "E-STOP (Emergency Stop)"
        case .shift: return "SHIFT Key"
        case .menu: return "MENU Key"
        case .select: return "SELECT Key"
        case .edit: return "EDIT Key"
        case .data: return "DATA Key"
        case .fctn: return "FCTN (Function) Key"
        case .prevPage: return "PREV (Previous Page)"
        case .nextPage: return "NEXT (Next Page)"
        case .f1: return "F1 (Function 1)"
        case .f2: return "F2 (Function 2)"
        case .f3: return "F3 (Function 3)"
        case .f4: return "F4 (Function 4)"
        case .f5: return "F5 (Function 5)"
        case .arrowUp: return "Up Arrow"
        case .arrowDown: return "Down Arrow"
        case .arrowLeft: return "Left Arrow"
        case .arrowRight: return "Right Arrow"
        case .num0, .num1, .num2, .num3, .num4, .num5, .num6, .num7, .num8, .num9:
            return "Numeric Key"
        case .numDot: return "Decimal Point"
        case .numMinus: return "Minus/Negative Sign"
        case .reset: return "RESET Key"
        case .backspace: return "BKSP (Backspace)"
        case .item: return "ITEM Key"
        case .enter: return "ENTER Key"
        case .hold: return "HOLD Key"
        case .fwd: return "FWD (Forward)"
        case .bwd: return "BWD (Backward)"
        case .group: return "GROUP Key"
        case .coord: return "COORD (Coordinate)"
        case .speedUp: return "+% (Speed Up)"
        case .speedDown: return "-% (Speed Down)"
        case .posn: return "POSN (Position)"
        case .io: return "I/O (Input/Output)"
        case .step: return "STEP Key"
        case .home: return "HOME Key"
        case .jogXJ1Plus: return "+X / J1+ Jog"
        case .jogXJ1Minus: return "-X / J1- Jog"
        case .jogYJ2Plus: return "+Y / J2+ Jog"
        case .jogYJ2Minus: return "-Y / J2- Jog"
        case .jogZJ3Plus: return "+Z / J3+ Jog"
        case .jogZJ3Minus: return "-Z / J3- Jog"
        case .jogWJ4Plus: return "+W / J4+ Jog"
        case .jogWJ4Minus: return "-W / J4- Jog"
        case .jogPJ5Plus: return "+P / J5+ Jog"
        case .jogPJ5Minus: return "-P / J5- Jog"
        case .jogRJ6Plus: return "+R / J6+ Jog"
        case .jogRJ6Minus: return "-R / J6- Jog"
        case .jogJ7Plus: return "+J7 Jog"
        case .jogJ7Minus: return "-J7 Jog"
        case .jogJ8Plus: return "+J8 Jog"
        case .jogJ8Minus: return "-J8 Jog"
        case .weldEnable: return "WELD ENBL (Weld Enable)"
        case .wirePlus: return "WIRE+ (Wire Feed Forward)"
        case .wireMinus: return "WIRE- (Wire Feed Reverse)"
        case .otf: return "OTF (On-The-Fly)"
        case .gas: return "GAS (Gas Purge)"
        case .statusKey: return "STATUS Key"
        case .teach: return "TEACH Key"
        case .disp: return "DISP (Display)"
        case .diagHelp: return "DIAG/HELP"
        case .awe2: return "AWE2 (Arc Weld Equipment 2)"
        case .powerLED: return "Power LED"
        case .faultLED: return "Fault LED"
        }
    }

    var description: String {
        switch self {
        case .eStop:
            return "The Emergency Stop immediately cuts servo power to ALL robot axes. The robot stops all motion instantly. Press once to engage (lock), press again to release (twist to unlock on real pendant). After releasing, you must press RESET and re-enable servos before the robot can move. Use ONLY for safety emergencies - frequent E-Stop use causes mechanical wear."

        case .shift:
            return "The SHIFT key is a modifier key, like Shift on a keyboard. Hold it while pressing other keys to access secondary functions. Key combinations:\n\n- SHIFT + FWD: Run program continuously\n- SHIFT + F1 (POINT): Teach/record current position\n- SHIFT + F5 (TOUCHUP): Re-teach the selected position\n- SHIFT + SELECT: Reset program cursor to line 1\n\nSHIFT does not toggle - on a real pendant you hold it down. In this simulator it toggles on/off."

        case .menu:
            return "Opens the MENU screen, the main navigation hub of the controller. From MENU you can access:\n\n1. STATUS - View robot position and status\n2. PROGRAM - Select and manage programs\n3. WELD SETUP - Configure weld schedules\n4. ALARMS - View active and past alarms\n\nUse the arrow keys to navigate and ENTER to select."

        case .select:
            return "Opens the SELECT screen showing all TP programs stored in the controller. From here you can:\n\n- Browse programs with arrow keys\n- Open a program with ENTER\n- Create a new program with F2 [CREATE]\n- Delete a program with F4 [DELETE]\n\nThis is the starting point for all programming work."

        case .edit:
            return "Opens the program editor for the currently loaded program. If no program is loaded, nothing happens. In the editor you can:\n\n- View and navigate program lines\n- Add/delete instructions\n- Teach positions\n- Modify motion parameters"

        case .data:
            return "Opens the DATA screen for viewing and editing data tables including weld schedules, registers (R[]), position registers (PR[]), and I/O configuration. In this simulator, it opens the weld schedule editor."

        case .fctn:
            return "Opens the FUNCTION menu with utility commands:\n\n- ABORT (ALL): Stop and abort the current program\n- CHANGE GROUP: Switch robot groups\n- PRINT SCREEN: Capture screen contents\n\nOn a real pendant, FCTN is used frequently to abort programs after pressing HOLD."

        case .prevPage:
            return "Scrolls the function key labels (F1-F5) to show the previous set of options. Many screens have more than 5 function key options, so PREV/NEXT cycles through them."

        case .nextPage:
            return "Scrolls the function key labels (F1-F5) to show the next set of options. Many screens have more than 5 function key options, so PREV/NEXT cycles through them."

        case .f1, .f2, .f3, .f4, .f5:
            return "Context-sensitive function keys. Their action changes based on what screen is displayed. The current function is shown as a label below the F-key number on the LCD. Common assignments:\n\n- Program Editor: F1=POINT, F2=TOUCHUP, F3=INSERT, F4=DELETE, F5=EDIT\n- Select Screen: F2=CREATE, F4=DELETE\n- Alarm Screen: F5=RESET"

        case .arrowUp:
            return "Moves the cursor up one line in program editors, menus, and selection lists. In the position display, it has no function."

        case .arrowDown:
            return "Moves the cursor down one line in program editors, menus, and selection lists. In the position display, it has no function."

        case .arrowLeft:
            return "Moves the cursor left within a program line to select individual fields (motion type, position number, speed, termination type). Used to edit specific parts of an instruction."

        case .arrowRight:
            return "Moves the cursor right within a program line to select individual fields. Used together with Left Arrow to navigate between editable fields in an instruction."

        case .num0, .num1, .num2, .num3, .num4, .num5, .num6, .num7, .num8, .num9:
            return "Numeric input keys for entering values such as speeds, register numbers, position indices, and line numbers. Type the number then press ENTER to confirm. Used when editing program parameters or entering data values."

        case .numDot:
            return "Decimal point for entering fractional values (e.g., wait times like 0.50 seconds, or position offsets like 12.5mm)."

        case .numMinus:
            return "Minus sign for entering negative values (e.g., negative joint angles, negative coordinate offsets, or negative register values)."

        case .reset:
            return "Clears active faults and alarms. After an E-Stop release or any robot fault (collision, arc loss, servo error), you must press RESET before the robot can move again.\n\nOn a real pendant, the sequence after a fault is:\n1. Fix the cause of the fault\n2. Press RESET to clear the alarm\n3. Re-enable servos if needed"

        case .backspace:
            return "Deletes the last character entered in the input buffer. Used when typing program names, numeric values, or any text input. Works like backspace on a keyboard."

        case .item:
            return "Jumps the cursor to a specific line number. Press ITEM, type the line number, then press ENTER to jump directly to that line in the program. Useful for navigating long programs without scrolling line by line."

        case .enter:
            return "Confirms the current selection or input. Uses include:\n\n- Select a menu item\n- Open a program from the select list\n- Confirm a typed value\n- Accept a parameter change\n\nENTER is one of the most-used keys on the pendant."

        case .hold:
            return "Pauses a running program. The robot decelerates and stops at the current position. The program cursor stays at the current line.\n\nIMPORTANT: If welding is active, HOLD pauses robot motion but the arc stays on. Press HOLD again quickly or use FCTN > ABORT to stop welding.\n\nTo resume: SHIFT + FWD (continuous) or just FWD (step one line)."

        case .fwd:
            return "Forward execution key with dual function:\n\n- Without SHIFT: Steps forward one program line (single-step mode)\n- With SHIFT (SHIFT+FWD): Runs the program continuously from the current line\n\nDuring program run, pressing FWD acts as a pause toggle. On a real pendant, you must also hold the deadman switch for any program execution."

        case .bwd:
            return "Steps backward one program line. Moves the cursor to the previous line WITHOUT executing it. The robot does NOT move backward - it simply repositions the cursor so you can re-execute from an earlier point.\n\nUseful for re-running a section of the program or reviewing what was just executed."

        case .group:
            return "Switches between robot groups when the system has multiple robot groups configured. In single-robot systems (most welding cells), this key has no effect. In multi-robot systems, it selects which robot the jog keys control."

        case .coord:
            return "Cycles through coordinate frames for jogging:\n\n- JOINT: Moves individual joints (J1-J6). Each jog key moves one joint. Best for large repositioning moves.\n- WORLD: Moves in Cartesian directions (X, Y, Z, W, P, R) relative to the world origin. Best for precise linear positioning.\n- TOOL: Moves relative to the tool center point. Best for fine adjustments near the workpiece.\n\nThe current frame is shown on the LCD display."

        case .speedUp:
            return "Increases the speed override percentage. Speed override acts as a global speed multiplier - if a program line says 100% speed and override is at 50%, the robot moves at 50% of maximum.\n\nSpeed steps up through preset values: 1%, 5%, 10%, 25%, 50%, 75%, 100%. Always start testing programs at low override (5-10%)."

        case .speedDown:
            return "Decreases the speed override percentage. Speed override acts as a global speed multiplier for all robot motion.\n\nSpeed steps down through preset values: 100%, 75%, 50%, 25%, 10%, 5%, 1%. Reduce speed when approaching taught points or testing new programs."

        case .posn:
            return "Switches the LCD display to the Position screen showing the current robot position. Displays all 6 axis values in the current coordinate frame (Joint angles in degrees, or World/Tool coordinates in mm and degrees)."

        case .io:
            return "Opens the I/O (Input/Output) status screen showing the state of digital inputs (DI), digital outputs (DO), robot inputs (RI), and robot outputs (RO). Used for:\n\n- Checking sensor states\n- Manually toggling outputs for testing\n- Verifying I/O wiring during setup"

        case .step:
            return "Toggles step mode ON/OFF. When step mode is ON (indicator lit), pressing FWD executes only one program line, then pauses. When OFF, FWD runs the program continuously.\n\nStep mode is essential for testing - it lets you verify each line before the robot moves to the next position."

        case .home:
            return "Returns the robot to its pre-defined home position. In this simulator, it resets all joint values to the default configuration. On a real robot, HOME typically runs a stored home program or moves joints to their zero/reference positions."

        case .jogXJ1Plus, .jogXJ1Minus:
            return "Jogs Joint 1 (robot base rotation) or the X axis depending on coordinate frame.\n\n- JOINT mode: Rotates the base (J1). + is counterclockwise viewed from above, - is clockwise.\n- WORLD mode: Moves tool tip in +X or -X direction.\n- TOOL mode: Moves along the tool's X axis.\n\nPress and hold to jog continuously. Speed is controlled by the speed override percentage."

        case .jogYJ2Plus, .jogYJ2Minus:
            return "Jogs Joint 2 (shoulder) or the Y axis depending on coordinate frame.\n\n- JOINT mode: Moves the shoulder joint (J2). + raises the upper arm, - lowers it.\n- WORLD mode: Moves tool tip in +Y or -Y direction.\n- TOOL mode: Moves along the tool's Y axis.\n\nPress and hold to jog continuously."

        case .jogZJ3Plus, .jogZJ3Minus:
            return "Jogs Joint 3 (elbow) or the Z axis depending on coordinate frame.\n\n- JOINT mode: Moves the elbow joint (J3). Extends or folds the forearm.\n- WORLD mode: Moves tool tip in +Z or -Z direction (up/down).\n- TOOL mode: Moves along the tool's Z axis (toward/away from workpiece).\n\nPress and hold to jog continuously."

        case .jogWJ4Plus, .jogWJ4Minus:
            return "Jogs Joint 4 (wrist roll) or the W (Rx) rotation depending on coordinate frame.\n\n- JOINT mode: Rotates J4, the first wrist axis.\n- WORLD/TOOL mode: Rotates the tool around the X axis (W or Rx).\n\nWrist joints allow orienting the welding torch at the correct angle to the joint."

        case .jogPJ5Plus, .jogPJ5Minus:
            return "Jogs Joint 5 (wrist pitch/bend) or the P (Ry) rotation depending on coordinate frame.\n\n- JOINT mode: Moves J5, the wrist pitch axis.\n- WORLD/TOOL mode: Rotates the tool around the Y axis (P or Ry).\n\nJ5 is critical for setting the correct torch drag/push angle for welding."

        case .jogRJ6Plus, .jogRJ6Minus:
            return "Jogs Joint 6 (wrist rotation/tool flange) or the R (Rz) rotation depending on coordinate frame.\n\n- JOINT mode: Rotates J6, the tool flange.\n- WORLD/TOOL mode: Rotates the tool around the Z axis (R or Rz).\n\nJ6 spins the welding torch and is used to set the work angle."

        case .jogJ7Plus, .jogJ7Minus:
            return "Jogs external axis J7. Used for positioners, turntables, or linear tracks. Press and hold to jog continuously. Speed is controlled by the speed override percentage."

        case .jogJ8Plus, .jogJ8Minus:
            return "Jogs external axis J8. Used for additional external axes such as a second positioner or headstock/tailstock. Press and hold to jog continuously."

        case .weldEnable:
            return "WELD ENABLE toggles the welding system on/off. When enabled, Arc Start instructions in the program will activate the welder. When disabled, the robot runs the program but skips welding — useful for dry runs to verify motion paths without striking an arc."

        case .wirePlus:
            return "WIRE+ feeds welding wire forward (inch forward). Used during setup to manually extend wire through the torch tip. Hold the button to feed wire. This is essential for wire changes and initial wire threading."

        case .wireMinus:
            return "WIRE- retracts welding wire (inch reverse). Used to pull wire back if it's stuck or to adjust wire stick-out length. Hold to retract. Use carefully to avoid wire tangling in the wire feeder."

        case .otf:
            return "OTF (On-The-Fly) allows real-time adjustment of weld parameters while the robot is welding. Press OTF then use +% / -% to adjust voltage or wire feed speed without stopping the weld. Essential for fine-tuning weld quality during production."

        case .gas:
            return "GAS purges shielding gas through the torch without welding. Used to verify gas flow before welding, clear moisture from gas lines, and check the gas cup/nozzle. Press and hold to flow gas. Check flow rate on the weld status screen."

        case .statusKey:
            return "STATUS displays the current robot and system status including servo state, program status, alarm conditions, and cycle information. On the classic pendant, this provides a quick overview without navigating through menus."

        case .teach:
            return "TEACH records the current robot position into the active program. Equivalent to pressing SHIFT+F1 (POINT) on the iPendant. The position is stored at the cursor location. This is the primary way to program robot positions on the classic pendant."

        case .disp:
            return "DISP (Display) cycles through different LCD display modes and information pages. On the classic pendant it toggles between position display, status display, and other information screens without going through the MENU system."

        case .diagHelp:
            return "DIAG/HELP opens the diagnostics and help system. In DIAG mode, view controller diagnostics, servo status, and hardware information. HELP provides context-sensitive help for the current screen or alarm code. Useful for troubleshooting faults."

        case .awe2:
            return "AWE2 (Arc Weld Equipment 2) selects the secondary welding equipment set. Used in dual-torch or multi-process welding cells where two welding power supplies are configured. Switches weld schedule control to equipment set 2."

        case .powerLED:
            return "Green LED indicating servo power status. ON (bright green) means servos are energized and the robot can move. OFF means servos are disabled - either E-Stop is engaged, a fault has occurred, or the controller is in a non-ready state."

        case .faultLED:
            return "Red LED indicating a fault condition. ON (bright red) means an active alarm exists - check the alarm screen for details. Common faults: E-Stop engaged, servo error, collision detected, arc welding fault. The fault must be cleared with RESET before the robot can move."
        }
    }
}
