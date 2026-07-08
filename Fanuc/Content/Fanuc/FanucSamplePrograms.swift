import Foundation

/// Preloaded sample TP programs for the FANUC simulator
enum FanucSamplePrograms {

    /// Bump this when updating sample programs to force re-load on existing installs
    static let version = 5

    // MARK: - SA_WELDMENT

    /// A realistic multi-pass weld program that simulates welding on a fixture.
    /// The robot works to the left side of screen, facing toward the viewer.
    /// Working ranges derived from user-verified positions:
    ///   J1: -126 to -178 (rotating left around fixture)
    ///   J2: -22 to -44  (shoulder reach)
    ///   J3: -62 to -70  (elbow angle)
    ///   J4: -3 to -6, J5: -25 to -28, J6: -94 to -98
    static var saWeldment: TPProgram {
        var program = TPProgram(name: "SA_WELDMENT")

        let positions: [TeachPosition] = [
            // Home & approach
            TeachPosition(index: 1, jointValues: [-126, -28, -70, -4, -28, -98], label: "Home"),
            TeachPosition(index: 2, jointValues: [-140, -25, -68, -4, -26, -96], label: "Transit"),
            TeachPosition(index: 3, jointValues: [-145, -22, -65, -4, -25, -95], label: "Safe height"),

            // Weld Pass 1 — base plate straight seam (J1 ≈ -135 to -148)
            TeachPosition(index: 4, jointValues: [-135, -25, -68, -5, -26, -96], label: "WP1 approach"),
            TeachPosition(index: 5, jointValues: [-138, -30, -68, -5, -27, -96], label: "WP1 start"),
            TeachPosition(index: 6, jointValues: [-142, -33, -67, -6, -27, -95], label: "WP1 mid"),
            TeachPosition(index: 7, jointValues: [-148, -36, -66, -6, -26, -95], label: "WP1 end"),
            TeachPosition(index: 8, jointValues: [-142, -24, -68, -5, -25, -96], label: "WP1 retract"),

            // Weld Pass 2 — L-bracket weld (J1 ≈ -150 to -162)
            TeachPosition(index: 9, jointValues: [-150, -26, -67, -4, -26, -97], label: "WP2 approach"),
            TeachPosition(index: 10, jointValues: [-152, -32, -67, -4, -27, -97], label: "WP2 start"),
            TeachPosition(index: 11, jointValues: [-157, -36, -66, -5, -27, -96], label: "WP2 corner"),
            TeachPosition(index: 12, jointValues: [-162, -40, -65, -5, -26, -95], label: "WP2 up end"),
            TeachPosition(index: 13, jointValues: [-155, -24, -68, -4, -25, -97], label: "WP2 retract"),

            // Weld Pass 3 — circular pipe joint (J1 sweeping -148 to -172)
            TeachPosition(index: 14, jointValues: [-145, -25, -68, -6, -26, -95], label: "WP3 approach"),
            TeachPosition(index: 15, jointValues: [-148, -30, -67, -6, -27, -95], label: "WP3 start"),
            TeachPosition(index: 16, jointValues: [-155, -34, -66, -5, -27, -94], label: "WP3 via1"),
            TeachPosition(index: 17, jointValues: [-162, -38, -65, -5, -26, -94], label: "WP3 arc1 end"),
            TeachPosition(index: 18, jointValues: [-167, -35, -66, -4, -26, -95], label: "WP3 via2"),
            TeachPosition(index: 19, jointValues: [-172, -32, -67, -4, -25, -95], label: "WP3 arc2 end"),
            TeachPosition(index: 20, jointValues: [-158, -23, -68, -5, -25, -95], label: "WP3 retract"),

            // Weld Pass 4 — fillet weld along support beam (J1 ≈ -160 to -178)
            TeachPosition(index: 21, jointValues: [-160, -24, -67, -3, -26, -96], label: "WP4 approach"),
            TeachPosition(index: 22, jointValues: [-162, -30, -66, -3, -27, -96], label: "WP4 start"),
            TeachPosition(index: 23, jointValues: [-168, -35, -65, -4, -27, -95], label: "WP4 mid1"),
            TeachPosition(index: 24, jointValues: [-173, -40, -64, -4, -26, -95], label: "WP4 mid2"),
            TeachPosition(index: 25, jointValues: [-178, -44, -64, -4, -26, -94], label: "WP4 end"),
            TeachPosition(index: 26, jointValues: [-168, -23, -67, -3, -25, -96], label: "WP4 retract"),

            // Weld Pass 5 — curved gusset seam (J1 ≈ -150 to -165)
            TeachPosition(index: 27, jointValues: [-150, -24, -68, -5, -26, -96], label: "WP5 approach"),
            TeachPosition(index: 28, jointValues: [-153, -30, -67, -5, -27, -96], label: "WP5 start"),
            TeachPosition(index: 29, jointValues: [-158, -35, -66, -4, -27, -95], label: "WP5 via"),
            TeachPosition(index: 30, jointValues: [-165, -40, -65, -4, -26, -95], label: "WP5 end"),
            TeachPosition(index: 31, jointValues: [-155, -23, -68, -5, -25, -96], label: "WP5 retract"),
        ]

        let instructions: [TPInstruction] = [
            // --- Initialize ---
            TPInstruction(lineNumber: 1, type: .blank, comment: "SA_WELDMENT - Multi-pass fixture weld"),
            TPInstruction(lineNumber: 2, type: .label(index: 1)),

            // --- Move to fixture ---
            TPInstruction(lineNumber: 3, type: .jointMove(positionIndex: 1, speedPercent: 100, termination: .fine), comment: "Home"),
            TPInstruction(lineNumber: 4, type: .jointMove(positionIndex: 2, speedPercent: 80, termination: .cnt), comment: "Transit"),
            TPInstruction(lineNumber: 5, type: .jointMove(positionIndex: 3, speedPercent: 70, termination: .fine), comment: "Safe height"),
            TPInstruction(lineNumber: 6, type: .waitTime(seconds: 0.5), comment: "Clamp settle"),

            // --- Weld Pass 1: Base plate straight seam ---
            TPInstruction(lineNumber: 7, type: .blank, comment: "--- WELD PASS 1: Base plate seam ---"),
            TPInstruction(lineNumber: 8, type: .jointMove(positionIndex: 4, speedPercent: 60, termination: .fine), comment: "WP1 approach"),
            TPInstruction(lineNumber: 9, type: .linearMove(positionIndex: 5, speedMmSec: 500, termination: .fine), comment: "WP1 start"),
            TPInstruction(lineNumber: 10, type: .arcStart(scheduleIndex: 1)),
            TPInstruction(lineNumber: 11, type: .linearMove(positionIndex: 6, speedMmSec: 300, termination: .cnt), comment: "Welding"),
            TPInstruction(lineNumber: 12, type: .linearMove(positionIndex: 7, speedMmSec: 300, termination: .fine), comment: "Welding"),
            TPInstruction(lineNumber: 13, type: .arcEnd(scheduleIndex: 1)),
            TPInstruction(lineNumber: 14, type: .jointMove(positionIndex: 8, speedPercent: 70, termination: .cnt), comment: "Retract"),

            // --- Weld Pass 2: L-bracket weld ---
            TPInstruction(lineNumber: 15, type: .blank, comment: "--- WELD PASS 2: L-bracket ---"),
            TPInstruction(lineNumber: 16, type: .jointMove(positionIndex: 9, speedPercent: 70, termination: .fine), comment: "WP2 approach"),
            TPInstruction(lineNumber: 17, type: .linearMove(positionIndex: 10, speedMmSec: 500, termination: .fine), comment: "WP2 start"),
            TPInstruction(lineNumber: 18, type: .arcStart(scheduleIndex: 1)),
            TPInstruction(lineNumber: 19, type: .linearMove(positionIndex: 11, speedMmSec: 250, termination: .cnt), comment: "Weld to corner"),
            TPInstruction(lineNumber: 20, type: .linearMove(positionIndex: 12, speedMmSec: 250, termination: .fine), comment: "Weld up"),
            TPInstruction(lineNumber: 21, type: .arcEnd(scheduleIndex: 1)),
            TPInstruction(lineNumber: 22, type: .jointMove(positionIndex: 13, speedPercent: 70, termination: .cnt), comment: "Retract"),

            // --- Weld Pass 3: Circular pipe joint ---
            TPInstruction(lineNumber: 23, type: .blank, comment: "--- WELD PASS 3: Pipe joint (circular) ---"),
            TPInstruction(lineNumber: 24, type: .jointMove(positionIndex: 14, speedPercent: 60, termination: .fine), comment: "WP3 approach"),
            TPInstruction(lineNumber: 25, type: .linearMove(positionIndex: 15, speedMmSec: 500, termination: .fine), comment: "WP3 start"),
            TPInstruction(lineNumber: 26, type: .arcStart(scheduleIndex: 1)),
            TPInstruction(lineNumber: 27, type: .circularMove(viaPositionIndex: 16, endPositionIndex: 17, speedMmSec: 200, termination: .cnt), comment: "Arc weld 1"),
            TPInstruction(lineNumber: 28, type: .circularMove(viaPositionIndex: 18, endPositionIndex: 19, speedMmSec: 200, termination: .fine), comment: "Arc weld 2"),
            TPInstruction(lineNumber: 29, type: .arcEnd(scheduleIndex: 1)),
            TPInstruction(lineNumber: 30, type: .jointMove(positionIndex: 20, speedPercent: 70, termination: .cnt), comment: "Retract"),

            // --- Weld Pass 4: Fillet weld along support beam ---
            TPInstruction(lineNumber: 31, type: .blank, comment: "--- WELD PASS 4: Support beam fillet ---"),
            TPInstruction(lineNumber: 32, type: .jointMove(positionIndex: 21, speedPercent: 60, termination: .fine), comment: "WP4 approach"),
            TPInstruction(lineNumber: 33, type: .linearMove(positionIndex: 22, speedMmSec: 500, termination: .fine), comment: "WP4 start"),
            TPInstruction(lineNumber: 34, type: .arcStart(scheduleIndex: 1)),
            TPInstruction(lineNumber: 35, type: .linearMove(positionIndex: 23, speedMmSec: 350, termination: .cnt), comment: "Welding"),
            TPInstruction(lineNumber: 36, type: .linearMove(positionIndex: 24, speedMmSec: 350, termination: .cnt), comment: "Welding"),
            TPInstruction(lineNumber: 37, type: .linearMove(positionIndex: 25, speedMmSec: 350, termination: .fine), comment: "Welding"),
            TPInstruction(lineNumber: 38, type: .arcEnd(scheduleIndex: 1)),
            TPInstruction(lineNumber: 39, type: .jointMove(positionIndex: 26, speedPercent: 70, termination: .cnt), comment: "Retract"),

            // --- Weld Pass 5: Curved gusset seam ---
            TPInstruction(lineNumber: 40, type: .blank, comment: "--- WELD PASS 5: Gusset curved seam ---"),
            TPInstruction(lineNumber: 41, type: .jointMove(positionIndex: 27, speedPercent: 60, termination: .fine), comment: "WP5 approach"),
            TPInstruction(lineNumber: 42, type: .linearMove(positionIndex: 28, speedMmSec: 500, termination: .fine), comment: "WP5 start"),
            TPInstruction(lineNumber: 43, type: .arcStart(scheduleIndex: 1)),
            TPInstruction(lineNumber: 44, type: .circularMove(viaPositionIndex: 29, endPositionIndex: 30, speedMmSec: 250, termination: .fine), comment: "Arc weld"),
            TPInstruction(lineNumber: 45, type: .arcEnd(scheduleIndex: 1)),
            TPInstruction(lineNumber: 46, type: .jointMove(positionIndex: 31, speedPercent: 70, termination: .cnt), comment: "Retract"),

            // --- Return home ---
            TPInstruction(lineNumber: 47, type: .blank, comment: "--- Return to home ---"),
            TPInstruction(lineNumber: 48, type: .jointMove(positionIndex: 3, speedPercent: 80, termination: .cnt), comment: "Safe height"),
            TPInstruction(lineNumber: 49, type: .jointMove(positionIndex: 2, speedPercent: 80, termination: .cnt), comment: "Transit"),
            TPInstruction(lineNumber: 50, type: .jointMove(positionIndex: 1, speedPercent: 100, termination: .fine), comment: "Home"),
        ]

        program.positions = positions
        program.instructions = instructions
        return program
    }

    /// All sample programs to preload
    static var allSamplePrograms: [TPProgram] {
        [saWeldment]
    }
}
