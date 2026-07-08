import SwiftUI
import SceneKit

// MARK: - RobotArmCanvasView

struct RobotArmCanvasView: View {
    var viewModel: SimulatorViewModel

    var body: some View {
        let joints = viewModel.jointValues
        let activeAxis = viewModel.activeJogAxis
        let _ = viewModel.activeWeldPhase

        ZStack(alignment: .topTrailing) {
            Robot3DView(viewModel: viewModel)

            CompassOverlay(j1Degrees: joints[0], isActive: activeAxis == 0)
                .frame(width: 58, height: 68)
                .padding(.trailing, 8)
                .padding(.top, 50)
        }
        .background(Color(white: 0.04))
    }
}

// MARK: - SceneKit View (UIViewRepresentable)

private struct Robot3DView: UIViewRepresentable {
    var viewModel: SimulatorViewModel

    func makeUIView(context: Context) -> SCNView {
        let view = SCNView()
        view.scene = context.coordinator.scene
        view.pointOfView = context.coordinator.cameraNode
        view.allowsCameraControl = true
        view.autoenablesDefaultLighting = false
        view.backgroundColor = UIColor(white: 0.04, alpha: 1)
        view.antialiasingMode = .multisampling4X
        view.preferredFramesPerSecond = 30
        return view
    }

    func updateUIView(_ view: SCNView, context: Context) {
        context.coordinator.update(viewModel: viewModel)
    }

    func makeCoordinator() -> RobotSceneCoordinator {
        RobotSceneCoordinator()
    }
}

// MARK: - Scene Coordinator

private final class RobotSceneCoordinator {
    let scene = SCNScene()
    let cameraNode = SCNNode()

    private var j1Pivot: SCNNode!
    private var j2Pivot: SCNNode!
    private var j3Pivot: SCNNode!
    private var j4Pivot: SCNNode!
    private var j5Pivot: SCNNode!
    private var j6Pivot: SCNNode!

    private var ringMaterials: [Int: SCNMaterial] = [:]
    private var weldLight: SCNNode!
    private var weldGlow: SCNNode!

    // --- Materials matching FANUC ArcMate 100iC colors from CAD ---

    private let fanucYellow: SCNMaterial = {
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.94, green: 0.88, blue: 0.10, alpha: 1)
        m.metalness.contents = 0.10
        m.roughness.contents = 0.50
        return m
    }()

    private let fanucYellowDark: SCNMaterial = {
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.82, green: 0.76, blue: 0.08, alpha: 1)
        m.metalness.contents = 0.15
        m.roughness.contents = 0.55
        return m
    }()

    private let fanucRed: SCNMaterial = {
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.82, green: 0.08, blue: 0.04, alpha: 1)
        m.metalness.contents = 0.15
        m.roughness.contents = 0.50
        return m
    }()

    private let fanucGreen: SCNMaterial = {
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.18, green: 0.42, blue: 0.12, alpha: 1)
        m.metalness.contents = 0.15
        m.roughness.contents = 0.50
        return m
    }()

    private let darkBase: SCNMaterial = {
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.12, green: 0.12, blue: 0.16, alpha: 1)
        m.metalness.contents = 0.45
        m.roughness.contents = 0.50
        return m
    }()

    private let darkMetal: SCNMaterial = {
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(white: 0.08, alpha: 1)
        m.metalness.contents = 0.65
        m.roughness.contents = 0.30
        return m
    }()

    private let blackPlastic: SCNMaterial = {
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(white: 0.04, alpha: 1)
        m.metalness.contents = 0.05
        m.roughness.contents = 0.85
        return m
    }()

    private let copperMat: SCNMaterial = {
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(red: 0.72, green: 0.45, blue: 0.20, alpha: 1)
        m.metalness.contents = 0.75
        m.roughness.contents = 0.25
        return m
    }()

    private let silverMat: SCNMaterial = {
        let m = SCNMaterial()
        m.lightingModel = .physicallyBased
        m.diffuse.contents = UIColor(white: 0.75, alpha: 1)
        m.metalness.contents = 0.80
        m.roughness.contents = 0.20
        return m
    }()

    init() {
        buildScene()
    }

    // MARK: - Build Scene

    private func buildScene() {
        scene.background.contents = UIColor(white: 0.04, alpha: 1)
        setupCamera()
        setupLighting()
        buildFloor()
        buildRobot()
        setupWeldEffect()
    }

    private func setupCamera() {
        let camera = SCNCamera()
        camera.fieldOfView = 38
        camera.zNear = 0.01
        camera.zFar = 20
        cameraNode.camera = camera
        cameraNode.position = SCNVector3(1.4, 0.9, 1.8)
        cameraNode.look(at: SCNVector3(0, 0.40, 0))
        scene.rootNode.addChildNode(cameraNode)
    }

    private func setupLighting() {
        let ambientLight = SCNLight()
        ambientLight.type = .ambient
        ambientLight.intensity = 500
        ambientLight.color = UIColor(white: 0.95, alpha: 1)
        let ambient = SCNNode()
        ambient.light = ambientLight
        scene.rootNode.addChildNode(ambient)

        let keyLight = SCNLight()
        keyLight.type = .directional
        keyLight.intensity = 1000
        keyLight.castsShadow = true
        keyLight.shadowRadius = 4
        keyLight.shadowSampleCount = 8
        keyLight.shadowColor = UIColor(white: 0, alpha: 0.5)
        let key = SCNNode()
        key.light = keyLight
        key.eulerAngles = SCNVector3(-Float.pi / 3.0, Float.pi / 4, 0)
        scene.rootNode.addChildNode(key)

        let fillLight = SCNLight()
        fillLight.type = .directional
        fillLight.intensity = 400
        fillLight.color = UIColor(red: 0.92, green: 0.94, blue: 1.0, alpha: 1)
        let fill = SCNNode()
        fill.light = fillLight
        fill.eulerAngles = SCNVector3(-Float.pi / 5, -Float.pi / 3, 0)
        scene.rootNode.addChildNode(fill)

        let rimLight = SCNLight()
        rimLight.type = .directional
        rimLight.intensity = 300
        let rim = SCNNode()
        rim.light = rimLight
        rim.eulerAngles = SCNVector3(-Float.pi / 6, Float.pi + Float.pi / 5, 0)
        scene.rootNode.addChildNode(rim)
    }

    private func buildFloor() {
        let floorGeo = SCNFloor()
        floorGeo.reflectivity = 0.06
        floorGeo.reflectionFalloffEnd = 1.0
        let floorMat = SCNMaterial()
        floorMat.lightingModel = .physicallyBased
        floorMat.diffuse.contents = UIColor(white: 0.07, alpha: 1)
        floorMat.metalness.contents = 0.1
        floorMat.roughness.contents = 0.85
        floorGeo.materials = [floorMat]
        scene.rootNode.addChildNode(SCNNode(geometry: floorGeo))
    }

    // MARK: - Build Robot (ArcMate 100iC — matched to CAD image)

    private func buildRobot() {

        // =========================================================
        // BASE PEDESTAL — Dark tapered casting with structural ribs
        // Matches CAD: wider at bottom, 4 triangular cutout ribs
        // =========================================================

        // Bottom mounting flange
        let mountFlange = SCNCylinder(radius: 0.18, height: 0.015)
        mountFlange.materials = [darkBase]
        let mountNode = SCNNode(geometry: mountFlange)
        mountNode.position = SCNVector3(0, 0.0075, 0)
        scene.rootNode.addChildNode(mountNode)

        // Mounting bolts (8 bolts around the flange)
        for i in 0..<8 {
            let angle = Float(i) * .pi / 4
            let bolt = SCNCylinder(radius: 0.007, height: 0.008)
            bolt.materials = [silverMat]
            let boltNode = SCNNode(geometry: bolt)
            boltNode.position = SCNVector3(0.155 * cos(angle), 0.019, 0.155 * sin(angle))
            scene.rootNode.addChildNode(boltNode)
        }

        // Main base body — tapered (wider bottom, narrower top)
        let baseBodyBottom = SCNBox(width: 0.28, height: 0.06, length: 0.24, chamferRadius: 0.01)
        baseBodyBottom.materials = [darkBase]
        let baseBodyBottomNode = SCNNode(geometry: baseBodyBottom)
        baseBodyBottomNode.position = SCNVector3(0, 0.045, 0)
        scene.rootNode.addChildNode(baseBodyBottomNode)

        let baseBodyMid = SCNBox(width: 0.24, height: 0.06, length: 0.20, chamferRadius: 0.015)
        baseBodyMid.materials = [darkBase]
        let baseBodyMidNode = SCNNode(geometry: baseBodyMid)
        baseBodyMidNode.position = SCNVector3(0, 0.105, 0)
        scene.rootNode.addChildNode(baseBodyMidNode)

        let baseBodyTop = SCNBox(width: 0.20, height: 0.04, length: 0.17, chamferRadius: 0.015)
        baseBodyTop.materials = [darkBase]
        let baseBodyTopNode = SCNNode(geometry: baseBodyTop)
        baseBodyTopNode.position = SCNVector3(0, 0.155, 0)
        scene.rootNode.addChildNode(baseBodyTopNode)

        // Structural ribs on each side of base (triangular cutouts visible in CAD)
        for angle in stride(from: Float(0), to: Float.pi * 2, by: Float.pi / 2) {
            let ribGeo = SCNBox(width: 0.015, height: 0.10, length: 0.06, chamferRadius: 0.003)
            ribGeo.materials = [darkBase]
            let rib = SCNNode(geometry: ribGeo)
            let dist: Float = 0.10
            rib.position = SCNVector3(dist * cos(angle), 0.08, dist * sin(angle))
            rib.eulerAngles.y = angle
            scene.rootNode.addChildNode(rib)
        }

        // Yellow ring at top of base (transition to J1)
        let baseTopRing = SCNCylinder(radius: 0.10, height: 0.015)
        baseTopRing.materials = [fanucYellow]
        let baseTopRingNode = SCNNode(geometry: baseTopRing)
        baseTopRingNode.position = SCNVector3(0, 0.183, 0)
        scene.rootNode.addChildNode(baseTopRingNode)

        // =========================================================
        // J1 PIVOT — Base rotation
        // =========================================================
        j1Pivot = SCNNode()
        j1Pivot.position = SCNVector3(0, 0.19, 0)
        scene.rootNode.addChildNode(j1Pivot)

        addJointRing(to: j1Pivot, at: SCNVector3(0, 0, 0), radius: 0.105, jointIndex: 0)

        // =========================================================
        // SHOULDER HOUSING — Matches CAD: black housing with 2 red motors
        // =========================================================

        // Black mechanical housing (central block between motors)
        let shoulderBlackGeo = SCNBox(width: 0.17, height: 0.13, length: 0.15, chamferRadius: 0.01)
        shoulderBlackGeo.materials = [darkMetal]
        let shoulderBlack = SCNNode(geometry: shoulderBlackGeo)
        shoulderBlack.position = SCNVector3(0, 0.065, 0)
        j1Pivot.addChildNode(shoulderBlack)

        // Red motor housing #1 (right side, larger — clearly visible in CAD)
        let motor1Body = SCNBox(width: 0.08, height: 0.10, length: 0.10, chamferRadius: 0.015)
        motor1Body.materials = [fanucRed]
        let motor1 = SCNNode(geometry: motor1Body)
        motor1.position = SCNVector3(0.12, 0.07, 0)
        j1Pivot.addChildNode(motor1)

        // Red hex cap on motor 1
        let hexCap1 = SCNCylinder(radius: 0.025, height: 0.015)
        hexCap1.radialSegmentCount = 6
        hexCap1.materials = [fanucRed]
        let hexCapNode1 = SCNNode(geometry: hexCap1)
        hexCapNode1.position = SCNVector3(0.165, 0.07, 0)
        hexCapNode1.eulerAngles.z = .pi / 2
        j1Pivot.addChildNode(hexCapNode1)

        // Red motor housing #2 (upper right, smaller)
        let motor2Body = SCNBox(width: 0.065, height: 0.08, length: 0.08, chamferRadius: 0.012)
        motor2Body.materials = [fanucRed]
        let motor2 = SCNNode(geometry: motor2Body)
        motor2.position = SCNVector3(0.10, 0.14, 0)
        j1Pivot.addChildNode(motor2)

        // Red hex cap on motor 2
        let hexCap2 = SCNCylinder(radius: 0.020, height: 0.012)
        hexCap2.radialSegmentCount = 6
        hexCap2.materials = [fanucRed]
        let hexCapNode2 = SCNNode(geometry: hexCap2)
        hexCapNode2.position = SCNVector3(0.14, 0.14, 0)
        hexCapNode2.eulerAngles.z = .pi / 2
        j1Pivot.addChildNode(hexCapNode2)

        // Yellow covering panels around shoulder (front and back)
        let shoulderPanelFront = SCNBox(width: 0.16, height: 0.10, length: 0.01, chamferRadius: 0.005)
        shoulderPanelFront.materials = [fanucYellow]
        let panelFrontNode = SCNNode(geometry: shoulderPanelFront)
        panelFrontNode.position = SCNVector3(0, 0.08, 0.08)
        j1Pivot.addChildNode(panelFrontNode)

        let shoulderPanelBack = SCNBox(width: 0.16, height: 0.10, length: 0.01, chamferRadius: 0.005)
        shoulderPanelBack.materials = [fanucYellow]
        let panelBackNode = SCNNode(geometry: shoulderPanelBack)
        panelBackNode.position = SCNVector3(0, 0.08, -0.08)
        j1Pivot.addChildNode(panelBackNode)

        // Yellow shoulder yoke/fork (the part the lower arm attaches to)
        // Left fork arm
        let forkLeft = SCNBox(width: 0.04, height: 0.14, length: 0.05, chamferRadius: 0.006)
        forkLeft.materials = [fanucYellow]
        let forkLeftNode = SCNNode(geometry: forkLeft)
        forkLeftNode.position = SCNVector3(-0.06, 0.17, 0)
        j1Pivot.addChildNode(forkLeftNode)

        // Right fork arm
        let forkRight = SCNBox(width: 0.04, height: 0.14, length: 0.05, chamferRadius: 0.006)
        forkRight.materials = [fanucYellow]
        let forkRightNode = SCNNode(geometry: forkRight)
        forkRightNode.position = SCNVector3(0.06, 0.17, 0)
        j1Pivot.addChildNode(forkRightNode)

        // Fork top bridge (connects the two fork arms at top)
        let forkBridge = SCNBox(width: 0.16, height: 0.04, length: 0.05, chamferRadius: 0.006)
        forkBridge.materials = [fanucYellow]
        let forkBridgeNode = SCNNode(geometry: forkBridge)
        forkBridgeNode.position = SCNVector3(0, 0.25, 0)
        j1Pivot.addChildNode(forkBridgeNode)

        // FANUC label plate
        let logoGeo = SCNBox(width: 0.08, height: 0.03, length: 0.001, chamferRadius: 0.002)
        logoGeo.materials = [fanucGreen]
        let logo = SCNNode(geometry: logoGeo)
        logo.position = SCNVector3(0, 0.045, 0.086)
        j1Pivot.addChildNode(logo)

        // =========================================================
        // J2 PIVOT — Shoulder pitch (lower arm rotation)
        // =========================================================
        j2Pivot = SCNNode()
        j2Pivot.position = SCNVector3(0, 0.27, 0)
        j1Pivot.addChildNode(j2Pivot)

        addJointRing(to: j2Pivot, at: SCNVector3(0, 0, 0), radius: 0.042, jointIndex: 1)

        // J2 pivot cylinders (shaft visible through fork)
        let j2ShaftGeo = SCNCylinder(radius: 0.025, height: 0.14)
        j2ShaftGeo.materials = [darkMetal]
        let j2Shaft = SCNNode(geometry: j2ShaftGeo)
        j2Shaft.position = SCNVector3(0, 0, 0)
        j2Shaft.eulerAngles.z = .pi / 2
        j2Pivot.addChildNode(j2Shaft)

        // =========================================================
        // LOWER ARM — C-channel profile, wider near shoulder
        // Matches CAD: tapered, visible edge detail, curved inner face
        // =========================================================

        // Main lower arm outer shell (left side plate)
        let lowerArmLeft = SCNBox(width: 0.012, height: 0.42, length: 0.07, chamferRadius: 0.004)
        lowerArmLeft.materials = [fanucYellow]
        let lowerArmLeftNode = SCNNode(geometry: lowerArmLeft)
        lowerArmLeftNode.position = SCNVector3(-0.045, 0.21, 0)
        j2Pivot.addChildNode(lowerArmLeftNode)

        // Right side plate
        let lowerArmRight = SCNBox(width: 0.012, height: 0.42, length: 0.07, chamferRadius: 0.004)
        lowerArmRight.materials = [fanucYellow]
        let lowerArmRightNode = SCNNode(geometry: lowerArmRight)
        lowerArmRightNode.position = SCNVector3(0.045, 0.21, 0)
        j2Pivot.addChildNode(lowerArmRightNode)

        // Front web (connecting left/right — makes C-channel)
        let lowerArmFront = SCNBox(width: 0.10, height: 0.42, length: 0.012, chamferRadius: 0.004)
        lowerArmFront.materials = [fanucYellow]
        let lowerArmFrontNode = SCNNode(geometry: lowerArmFront)
        lowerArmFrontNode.position = SCNVector3(0, 0.21, 0.035)
        j2Pivot.addChildNode(lowerArmFrontNode)

        // Back web
        let lowerArmBack = SCNBox(width: 0.10, height: 0.42, length: 0.012, chamferRadius: 0.004)
        lowerArmBack.materials = [fanucYellow]
        let lowerArmBackNode = SCNNode(geometry: lowerArmBack)
        lowerArmBackNode.position = SCNVector3(0, 0.21, -0.035)
        j2Pivot.addChildNode(lowerArmBackNode)

        // Wider base section near shoulder (flares out at bottom of lower arm)
        let lowerArmBase = SCNBox(width: 0.12, height: 0.06, length: 0.08, chamferRadius: 0.008)
        lowerArmBase.materials = [fanucYellow]
        let lowerArmBaseNode = SCNNode(geometry: lowerArmBase)
        lowerArmBaseNode.position = SCNVector3(0, 0.03, 0)
        j2Pivot.addChildNode(lowerArmBaseNode)

        // Narrower top section near elbow
        let lowerArmTop = SCNBox(width: 0.08, height: 0.05, length: 0.065, chamferRadius: 0.006)
        lowerArmTop.materials = [fanucYellow]
        let lowerArmTopNode = SCNNode(geometry: lowerArmTop)
        lowerArmTopNode.position = SCNVector3(0, 0.40, 0)
        j2Pivot.addChildNode(lowerArmTopNode)

        // Edge chamfer detail lines (darker yellow strips along edges)
        for xSign: Float in [-1, 1] {
            for zSign: Float in [-1, 1] {
                let edgeGeo = SCNBox(width: 0.005, height: 0.38, length: 0.005, chamferRadius: 0.001)
                edgeGeo.materials = [fanucYellowDark]
                let edge = SCNNode(geometry: edgeGeo)
                edge.position = SCNVector3(xSign * 0.048, 0.21, zSign * 0.032)
                j2Pivot.addChildNode(edge)
            }
        }

        // =========================================================
        // J3 PIVOT — Elbow rotation
        // =========================================================
        j3Pivot = SCNNode()
        j3Pivot.position = SCNVector3(0, 0.42, 0)
        j2Pivot.addChildNode(j3Pivot)

        // Elbow joint — black cylindrical housing (prominent in CAD)
        let elbowHousing = SCNCylinder(radius: 0.045, height: 0.10)
        elbowHousing.materials = [darkMetal]
        let elbowNode = SCNNode(geometry: elbowHousing)
        elbowNode.position = SCNVector3(0, 0, 0)
        elbowNode.eulerAngles.z = .pi / 2
        j3Pivot.addChildNode(elbowNode)

        addJointRing(to: j3Pivot, at: SCNVector3(0, 0, 0), radius: 0.048, jointIndex: 2)

        // Yellow elbow covers (wrap partially around the black joint)
        let elbowCoverTop = SCNBox(width: 0.09, height: 0.025, length: 0.06, chamferRadius: 0.005)
        elbowCoverTop.materials = [fanucYellow]
        let elbowCoverTopNode = SCNNode(geometry: elbowCoverTop)
        elbowCoverTopNode.position = SCNVector3(0, 0.04, 0)
        j3Pivot.addChildNode(elbowCoverTopNode)

        // Red motor on elbow (visible in CAD on the right side)
        let elbowMotor = SCNBox(width: 0.055, height: 0.06, length: 0.06, chamferRadius: 0.008)
        elbowMotor.materials = [fanucRed]
        let elbowMotorNode = SCNNode(geometry: elbowMotor)
        elbowMotorNode.position = SCNVector3(0.08, 0.01, 0)
        j3Pivot.addChildNode(elbowMotorNode)

        // =========================================================
        // UPPER ARM — Boxy yellow with chamfered top
        // Matches CAD: rectangular cross-section, angular top shape
        // =========================================================

        // Main upper arm body
        let upperArmMain = SCNBox(width: 0.085, height: 0.30, length: 0.065, chamferRadius: 0.008)
        upperArmMain.materials = [fanucYellow]
        let upperArmMainNode = SCNNode(geometry: upperArmMain)
        upperArmMainNode.position = SCNVector3(0, 0.18, 0)
        j3Pivot.addChildNode(upperArmMainNode)

        // Upper arm top — wider/angular shape (like CAD shows boxy head)
        let upperArmHead = SCNBox(width: 0.10, height: 0.08, length: 0.075, chamferRadius: 0.010)
        upperArmHead.materials = [fanucYellow]
        let upperArmHeadNode = SCNNode(geometry: upperArmHead)
        upperArmHeadNode.position = SCNVector3(0, 0.32, 0)
        j3Pivot.addChildNode(upperArmHeadNode)

        // Chamfered/angled top of upper arm (triangular transition visible in CAD)
        let upperArmChamfer = SCNBox(width: 0.09, height: 0.04, length: 0.06, chamferRadius: 0.012)
        upperArmChamfer.materials = [fanucYellowDark]
        let upperArmChamferNode = SCNNode(geometry: upperArmChamfer)
        upperArmChamferNode.position = SCNVector3(0, 0.37, 0)
        j3Pivot.addChildNode(upperArmChamferNode)

        // Edge detail lines on upper arm
        for xSign: Float in [-1, 1] {
            let edgeGeo = SCNBox(width: 0.004, height: 0.28, length: 0.004, chamferRadius: 0.001)
            edgeGeo.materials = [fanucYellowDark]
            let edge = SCNNode(geometry: edgeGeo)
            edge.position = SCNVector3(xSign * 0.044, 0.18, 0.034)
            j3Pivot.addChildNode(edge)
        }

        // Black cable harness along upper arm
        let cableGeo = SCNCapsule(capRadius: 0.009, height: 0.25)
        cableGeo.materials = [blackPlastic]
        let cable = SCNNode(geometry: cableGeo)
        cable.position = SCNVector3(0.05, 0.20, 0.02)
        j3Pivot.addChildNode(cable)

        // Second cable
        let cable2Geo = SCNCapsule(capRadius: 0.006, height: 0.22)
        cable2Geo.materials = [blackPlastic]
        let cable2 = SCNNode(geometry: cable2Geo)
        cable2.position = SCNVector3(0.05, 0.20, -0.015)
        j3Pivot.addChildNode(cable2)

        // Small detail: panel line on front face
        let panelLineGeo = SCNBox(width: 0.06, height: 0.001, length: 0.001, chamferRadius: 0)
        panelLineGeo.materials = [fanucYellowDark]
        for yPos: Float in [0.12, 0.22] {
            let line = SCNNode(geometry: panelLineGeo)
            line.position = SCNVector3(0, yPos, 0.034)
            j3Pivot.addChildNode(line)
        }

        // =========================================================
        // J4 PIVOT — Forearm roll
        // =========================================================
        j4Pivot = SCNNode()
        j4Pivot.position = SCNVector3(0, 0.38, 0)
        j3Pivot.addChildNode(j4Pivot)

        addJointRing(to: j4Pivot, at: SCNVector3(0, 0, 0), radius: 0.035, jointIndex: 3)

        // =========================================================
        // J5 PIVOT — Wrist bend
        // =========================================================
        j5Pivot = SCNNode()
        j5Pivot.position = SCNVector3(0, 0.0, 0)
        j4Pivot.addChildNode(j5Pivot)

        // Wrist body — black cylindrical (matches CAD, compact)
        let wristBody = SCNCylinder(radius: 0.030, height: 0.06)
        wristBody.materials = [darkMetal]
        let wristNode = SCNNode(geometry: wristBody)
        wristNode.position = SCNVector3(0, 0.035, 0)
        j5Pivot.addChildNode(wristNode)

        addJointRing(to: j5Pivot, at: SCNVector3(0, 0.005, 0), radius: 0.032, jointIndex: 4)

        // Wrist outer ring detail
        let wristRing = SCNTorus(ringRadius: 0.032, pipeRadius: 0.004)
        wristRing.materials = [darkMetal]
        let wristRingNode = SCNNode(geometry: wristRing)
        wristRingNode.position = SCNVector3(0, 0.04, 0)
        j5Pivot.addChildNode(wristRingNode)

        // =========================================================
        // J6 PIVOT — Tool flange roll
        // =========================================================
        j6Pivot = SCNNode()
        j6Pivot.position = SCNVector3(0, 0.07, 0)
        j5Pivot.addChildNode(j6Pivot)

        addJointRing(to: j6Pivot, at: SCNVector3(0, 0, 0), radius: 0.024, jointIndex: 5)

        // Tool flange (silver disc with bolt pattern)
        let flangeGeo = SCNCylinder(radius: 0.024, height: 0.012)
        flangeGeo.materials = [silverMat]
        let flange = SCNNode(geometry: flangeGeo)
        flange.position = SCNVector3(0, 0.008, 0)
        j6Pivot.addChildNode(flange)

        // Bolt pattern on flange
        for i in 0..<6 {
            let angle = Float(i) * .pi / 3
            let bolt = SCNCylinder(radius: 0.003, height: 0.004)
            bolt.materials = [darkMetal]
            let boltNode = SCNNode(geometry: bolt)
            boltNode.position = SCNVector3(0.018 * cos(angle), 0.016, 0.018 * sin(angle))
            j6Pivot.addChildNode(boltNode)
        }

        // =========================================================
        // WELDING TORCH — Straight body with 45° gooseneck bend
        // Straight section ~2/3, then 45° bend for remaining 1/3
        // =========================================================

        // Mount bracket on flange
        let torchMount = SCNBox(width: 0.028, height: 0.022, length: 0.028, chamferRadius: 0.003)
        torchMount.materials = [darkMetal]
        let torchMountNode = SCNNode(geometry: torchMount)
        torchMountNode.position = SCNVector3(0, 0.025, 0)
        j6Pivot.addChildNode(torchMountNode)

        // --- Straight section (first 2/3 of the gun) ---
        let straightSection = SCNNode()
        straightSection.position = SCNVector3(0, 0.036, 0)
        j6Pivot.addChildNode(straightSection)

        // Torch handle/body (straight, black)
        let handleGeo = SCNCylinder(radius: 0.016, height: 0.10)
        handleGeo.materials = [blackPlastic]
        let handle = SCNNode(geometry: handleGeo)
        handle.position = SCNVector3(0, 0.05, 0)
        straightSection.addChildNode(handle)

        // Dark metal collar at base of handle
        let collarGeo = SCNCylinder(radius: 0.018, height: 0.015)
        collarGeo.materials = [darkMetal]
        let collar = SCNNode(geometry: collarGeo)
        collar.position = SCNVector3(0, 0.005, 0)
        straightSection.addChildNode(collar)

        // Dark metal collar at top of straight section (bend point)
        let bendCollarGeo = SCNCylinder(radius: 0.018, height: 0.015)
        bendCollarGeo.materials = [darkMetal]
        let bendCollar = SCNNode(geometry: bendCollarGeo)
        bendCollar.position = SCNVector3(0, 0.10, 0)
        straightSection.addChildNode(bendCollar)

        // --- 45° bent section (last 1/3 — the gooseneck) ---
        let bentSection = SCNNode()
        bentSection.position = SCNVector3(0, 0.105, 0)
        bentSection.eulerAngles.z = .pi / 4  // 45 degree bend
        straightSection.addChildNode(bentSection)

        // Gooseneck tube
        let gooseneckGeo = SCNCylinder(radius: 0.012, height: 0.05)
        gooseneckGeo.materials = [darkMetal]
        let gooseneck = SCNNode(geometry: gooseneckGeo)
        gooseneck.position = SCNVector3(0, 0.025, 0)
        bentSection.addChildNode(gooseneck)

        // Copper nozzle
        let nozzleGeo = SCNCone(topRadius: 0.005, bottomRadius: 0.014, height: 0.035)
        nozzleGeo.materials = [copperMat]
        let nozzle = SCNNode(geometry: nozzleGeo)
        nozzle.position = SCNVector3(0, 0.065, 0)
        bentSection.addChildNode(nozzle)

        // Contact tip (wire stickout)
        let tipGeo = SCNCylinder(radius: 0.002, height: 0.012)
        tipGeo.materials = [silverMat]
        let tip = SCNNode(geometry: tipGeo)
        tip.position = SCNVector3(0, 0.088, 0)
        tip.name = "torchTip"
        bentSection.addChildNode(tip)

        // Cable bundle from back of torch handle
        let torchCableGeo = SCNCapsule(capRadius: 0.012, height: 0.08)
        torchCableGeo.materials = [blackPlastic]
        let torchCable = SCNNode(geometry: torchCableGeo)
        torchCable.position = SCNVector3(0.01, -0.01, -0.015)
        torchCable.eulerAngles.z = -0.4
        straightSection.addChildNode(torchCable)
    }

    // MARK: - Helpers

    private func addJointRing(to parent: SCNNode, at position: SCNVector3, radius: Float, jointIndex: Int) {
        let ringGeo = SCNTorus(ringRadius: CGFloat(radius), pipeRadius: 0.005)
        let mat = SCNMaterial()
        mat.lightingModel = .physicallyBased
        mat.diffuse.contents = UIColor(white: 0.10, alpha: 1)
        mat.metalness.contents = 0.70
        mat.roughness.contents = 0.25
        ringGeo.materials = [mat]
        let ringNode = SCNNode(geometry: ringGeo)
        ringNode.position = position
        parent.addChildNode(ringNode)

        if jointIndex >= 0 {
            ringMaterials[jointIndex] = mat
        }
    }

    // MARK: - Weld Effect

    private func setupWeldEffect() {
        guard let tipNode = j6Pivot.childNode(withName: "torchTip", recursively: true) else { return }

        // Small bright arc point at the very end of the contact tip
        let arcGeo = SCNSphere(radius: 0.005)
        let arcMat = SCNMaterial()
        arcMat.diffuse.contents = UIColor.white
        arcMat.emission.contents = UIColor(red: 1.0, green: 0.92, blue: 0.6, alpha: 1)
        arcMat.emission.intensity = 3.0
        arcMat.transparency = 0.8
        arcGeo.materials = [arcMat]
        weldGlow = SCNNode(geometry: arcGeo)
        weldGlow.position = SCNVector3(0, 0.009, 0)
        weldGlow.isHidden = true
        tipNode.addChildNode(weldGlow)

        // Small cone to simulate the arc flare spreading from tip
        let flareGeo = SCNCone(topRadius: 0.001, bottomRadius: 0.008, height: 0.012)
        let flareMat = SCNMaterial()
        flareMat.diffuse.contents = UIColor(red: 1.0, green: 0.7, blue: 0.2, alpha: 1)
        flareMat.emission.contents = UIColor(red: 1.0, green: 0.6, blue: 0.1, alpha: 1)
        flareMat.emission.intensity = 2.0
        flareMat.transparency = 0.6
        flareGeo.materials = [flareMat]
        let flareNode = SCNNode(geometry: flareGeo)
        flareNode.position = SCNVector3(0, 0.015, 0)
        weldGlow.addChildNode(flareNode)

        // Point light at the arc — moderate intensity so it doesn't wash out the torch
        let weldLightSource = SCNLight()
        weldLightSource.type = .omni
        weldLightSource.intensity = 1200
        weldLightSource.color = UIColor(red: 1.0, green: 0.8, blue: 0.4, alpha: 1)
        weldLightSource.attenuationStartDistance = 0
        weldLightSource.attenuationEndDistance = 0.3
        weldLight = SCNNode()
        weldLight.light = weldLightSource
        weldLight.position = SCNVector3(0, 0.009, 0)
        weldLight.isHidden = true
        tipNode.addChildNode(weldLight)
    }

    // MARK: - Update

    func update(viewModel: SimulatorViewModel) {
        let j = viewModel.jointValues

        j1Pivot.eulerAngles.y = Float(j[0]) * .pi / 180
        j2Pivot.eulerAngles.x = Float(j[1]) * .pi / 180
        j3Pivot.eulerAngles.x = Float(j[2]) * .pi / 180
        j4Pivot.eulerAngles.y = Float(j[3]) * .pi / 180
        j5Pivot.eulerAngles.x = Float(j[4]) * .pi / 180
        j6Pivot.eulerAngles.y = Float(j[5]) * .pi / 180

        let activeAxis = viewModel.activeJogAxis
        for (idx, mat) in ringMaterials {
            let isActive = activeAxis == idx
            mat.emission.contents = isActive
                ? UIColor(red: 1.0, green: 0.85, blue: 0.0, alpha: 1)
                : UIColor.black
            mat.emission.intensity = isActive ? 1.2 : 0
        }

        let welding = viewModel.activeWeldPhase == .welding
        weldLight.isHidden = !welding
        weldGlow.isHidden = !welding
    }
}

// MARK: - Compass Overlay

private struct CompassOverlay: View {
    let j1Degrees: Double
    let isActive: Bool

    var body: some View {
        Canvas { ctx, size in
            let cx = size.width / 2
            let cy = cx
            let r: CGFloat = min(cx, cy) - 4
            let center = CGPoint(x: cx, y: cy)
            let ringColor: Color = isActive ? .fanucYellow : .white.opacity(0.15)

            ctx.fill(Path(ellipseIn: CGRect(x: cx - r, y: cy - r, width: r * 2, height: r * 2)),
                     with: .color(Color(white: 0.1).opacity(0.85)))
            ctx.stroke(Path(ellipseIn: CGRect(x: cx - r, y: cy - r, width: r * 2, height: r * 2)),
                       with: .color(ringColor), lineWidth: isActive ? 2 : 1)

            if isActive {
                ctx.fill(Path(ellipseIn: CGRect(x: cx - r * 1.3, y: cy - r * 1.3, width: r * 2.6, height: r * 2.6)),
                         with: .radialGradient(Gradient(colors: [Color.fanucYellow.opacity(0.25), .clear]),
                                               center: center, startRadius: r, endRadius: r * 1.3))
            }

            let j1r = j1Degrees * .pi / 180
            let al = r * 0.65
            let end = CGPoint(x: cx + al * sin(j1r), y: cy - al * cos(j1r))
            var arrow = Path()
            arrow.move(to: center)
            arrow.addLine(to: end)
            let arrowColor: Color = isActive ? .fanucYellow : .white.opacity(0.5)
            ctx.stroke(arrow, with: .color(arrowColor), lineWidth: 2)

            let ha = atan2(end.y - cy, end.x - cx)
            var head = Path()
            head.move(to: end)
            head.addLine(to: CGPoint(x: end.x - 5 * cos(ha - 0.5), y: end.y - 5 * sin(ha - 0.5)))
            head.move(to: end)
            head.addLine(to: CGPoint(x: end.x - 5 * cos(ha + 0.5), y: end.y - 5 * sin(ha + 0.5)))
            ctx.stroke(head, with: .color(arrowColor), lineWidth: 2)

            ctx.draw(Text("J1").font(.system(size: 8, weight: .bold, design: .monospaced))
                .foregroundColor(isActive ? .fanucYellow : .white.opacity(0.4)),
                     at: CGPoint(x: cx, y: size.height - 4))
        }
    }
}

// MARK: - Previews

#Preview("Home") {
    RobotArmCanvasView(viewModel: SimulatorViewModel())
        .frame(height: 400)
        .padding()
        .background(.black)
}

#Preview("Extended") {
    let vm = SimulatorViewModel()
    vm.jointValues[1] = 40
    vm.jointValues[2] = -25
    vm.jointValues[4] = 15
    return RobotArmCanvasView(viewModel: vm)
        .frame(height: 400)
        .padding()
        .background(.black)
}

#Preview("J1 Rotated") {
    let vm = SimulatorViewModel()
    vm.jointValues[0] = 60
    vm.jointValues[1] = 30
    vm.jointValues[2] = -40
    return RobotArmCanvasView(viewModel: vm)
        .frame(height: 400)
        .padding()
        .background(.black)
}
