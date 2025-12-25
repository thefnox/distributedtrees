--!strict
export type R15CharacterChildren = {
    Humanoid: Humanoid & {
        Animator: Animator,
    },
    Shirt: Shirt,
    Pants: Pants,
    ["Body Colors"]: BodyColors,
    ["Shirt Graphic"]: ShirtGraphic,
    HumanoidRootPart: Part & {
        Climbing: Sound,
        Died: Sound,
        FreeFalling: Sound,
        GettingUp: Sound,
        Jumping: Sound,
        Landing: Sound,
        Running: Sound,
        Splash: Sound,
        Swimming: Sound,
        RootRigAttachment: Attachment,
    },
    Head: MeshPart & {
        FaceCenterAttachment: Attachment,
        FaceFrontAttachment: Attachment,
        HairAttachment: Attachment,
        HatAttachment: Attachment,
        NeckRigAttachment: Attachment,
        Neck: Motor6D,
    },
    LeftFoot: MeshPart & {
        LeftAnkleRigAttachment: Attachment,
        LeftFootAttachment: Attachment,
        LeftFoot: WrapTarget,
        LeftAnkle: Motor6D,
    },
    RightFoot: MeshPart & {
        RightAnkleRigAttachment: Attachment,
        RightFootAttachment: Attachment,
        RightFoot: WrapTarget,
        RightAnkle: Motor6D,
    },
    LeftLowerLeg: MeshPart & {
        LeftLowerLeg: WrapTarget,
    },
    RightLowerLeg: MeshPart & {
        RightLowerLeg: WrapTarget,
    },
    LeftUpperLeg: MeshPart & {
        LeftUpperLeg: WrapTarget,
    },
    RightUpperLeg: MeshPart & {
        RightUpperLeg: WrapTarget,
    },
    LowerTorso: MeshPart & {
        LowerTorso: WrapTarget,
    },
    UpperTorso: MeshPart & {
        UpperTorso: WrapTarget,
    },
    RightHand: MeshPart & {
        RightHand: WrapTarget,
    },
    LeftHand: MeshPart & {
        LeftHand: WrapTarget,
    },
    RightLowerArm: MeshPart & {
        RightLowerArm: WrapTarget,
    },
    RightUpperArm: MeshPart & {
        RightUpperArm: WrapTarget,
    },
    LeftLowerArm: MeshPart & {
        LeftElbowRigAttachment: Attachment,
        LeftWristAttachment: Attachment,
        LeftLowerArm: WrapTarget,
        LeftElbow: Motor6D,
    },
    LeftUpperArm: MeshPart & {
        LeftElbowRigAttachment: Attachment,
        LeftShoulderAttachment: Attachment,
        LeftShoulderRigAttachment: Attachment,
        LeftUpperArm: WrapTarget,
        LeftShoulder: Motor6D,
    },
}

export type R6CharacterChildren = {
    Humanoid: Humanoid & {
        Animator: Animator,
    },
    Shirt: Shirt,
    Pants: Pants,
    ["Body Colors"]: BodyColors,
    ["Shirt Graphic"]: ShirtGraphic,
    HumanoidRootPart: Part & {
        Climbing: Sound,
        Died: Sound,
        FreeFalling: Sound,
        GettingUp: Sound,
        Jumping: Sound,
        Landing: Sound,
        Running: Sound,
        Splash: Sound,
        Swimming: Sound,
        RootAttachment: Attachment,
        RootJoint: Motor6D,
    },
    Head: Part & {
        FaceCenterAttachment: Attachment,
        FaceFrontAttachment: Attachment,
        HairAttachment: Attachment,
        HatAttachment: Attachment,
        Mesh: SpecialMesh,
        face: Decal,
    },
    Torso: Part & {
        BodyBackAttachment: Attachment,
        BodyFrontAttachment: Attachment,
        LeftCollarAttachment: Attachment,
        NeckAttachment: Attachment,
        RightCollarAttachment: Attachment,
        WaistBackAttachment: Attachment,
        WaistCenterAttachment: Attachment,
        WaistFrontAttachment: Attachment,
        roblox: Decal,
        ["Left Hip"]: Motor6D,
        ["Left Shoulder"]: Motor6D,
        Neck: Motor6D,
        ["Right Hip"]: Motor6D,
        ["Right Shoulder"]: Motor6D,
    },
    ["Left Arm"]: Part & {
        LeftGripAttachment: Attachment,
        LeftShoulderAttachment: Attachment,
    },
    ["Left Leg"]: Part & {
        LeftFootAttachment: Attachment,
    },
    ["Right Arm"]: Part & {
        RightGripAttachment: Attachment,
        RightShoulderAttachment: Attachment,
    },
    ["Right Leg"]: Part & {
        RightFootAttachment: Attachment,
    },
}

export type R15Character = Model & Instance & R15CharacterChildren
export type R6Character = Model & Instance & R6CharacterChildren
-- change it to whatever youre using
export type Character = R15Character

export type RobloxPlayer<Character = Character> = Player & {
    PlayerGui: PlayerGui & StarterGui & {
        BubbleChat: ScreenGui,
        Chat: ScreenGui,
        Freecam: ScreenGui,
    },
    PlayerScripts: PlayerScripts & {
        BubbleChat: LocalScript,
        ChatScript: LocalScript,
        PlayerScriptsLoader: LocalScript,
        RbxCharacterSounds: LocalScript,
        PlayerModule: ModuleScript,
    },
    Character: Character?,
    CharacterAdded: RBXScriptSignal<Character>,
}

export type Ok<T> = {
    kind: "ok",
    value: T,
}

export type Err<E> = {
    kind: "err",
    value: E,
}

export type Result<T, E> = Ok<T> | Err<E>

return {}
