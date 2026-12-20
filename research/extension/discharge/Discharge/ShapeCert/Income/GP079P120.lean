import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P120

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000065fff65ffe65ffb65ff665ff165fea65fe365fda65fd065fc465fb865fa,
        0xa65f9b65f8c65f7a65f6865f5565f4065f2b65f1465efc65ee465eca65eaf65e,
        0x9365e7565e5765e3865e1865df665dd465db165d8d65d6765d4165d1a65cf265,
        0xcc965c9f65c7465c4865c1b65bee65bc065b9065b6065b2f65afd65acb65a976,
        0x5a6365a2e659f8659c26598b659536591a658e1658a66586c65830657f4657b7,
        0x6577a6573c656fd656be6567e6563e655fd655bb6557965537654f4654b06546,
        0xc65427653e26539c6535665310652c96528165239651f1651a96516065116650,
        0xcc650826503864fed64fa264f5664f0a64ebe64e7264e2564dd864d8b64d3d64,
        0xcef64ca164c5364c0464bb664b6764b1764ac864a7864a29649d964988649386,
        0x48e76489764846647f5647a46475364701646b06465e6460c645ba6456864516,
        0x644c46447264420643cd6437b64329642d66428364231641de6418b64139640e,
        0x6640936404063fed63f9a63f4763ef463ea163e4e63dfc63da963d5663d0363c,
        0xb063c5d63c0a63bb763b6563b1263abf63a6d63a1a639c76397563922638d063,
        0x87d6382b637d96378763734636e2636906363e635ec6359b63549634f7634a66,
        0x345463403633b1633606330f632be6326d6321c631cb6317b6312a630da63089,
        0x6303962fe962f9962f4962ef962ea962e5962e0a62dba62d6b62d1c62ccd62c7,
        0xe62c2f62be062b9162b4362af562aa662a5862a0a629bc6296f62921628d3628,
        0x8662839627ec6279f6275262705626b86266c6261f625d3625876253b624ef62,
        0x4a4624586240d623c1623766232b622e0622956224b62200621b66216c621226,
        0x20d86208e6204461ffb61fb161f6861f1f61ed661e8d61e4561dfc61db461d6b,
        0x61d2361cdb61c9361c4c61c0461bbd61b7561b2e61ae761aa061a5a61a13619c,
        0xd6198661940618fa618b46186e61829617e36179e6175961714616cf6168a616,
        0x4561601615bd6157861534614f0614ac6146961425613e26139f6135c6131961,
        0x2d661293612516120e611cc6118a6114861106610c461083610416100060fbf6,
        0x0f7e60f3d60efc60ebb60e7b60e3a60dfa60dba60d7a60d3a60cfb60cbb60c7c,
        0x60c3c60bfd60bbe60b7f60b4160b0260ac460a8560a4760a09609cb6098d6095,
        0x060912608d5608976085a6081d607e0607a3607676072a606ee606b260675606,
        0x39605fe605c2605866054b6050f604d4604996045e60423603e8603ae6037360,
        0x339602ff602c56028b6025160217601de601a46016b60132600f8600bf600876,
        0x004e600155ffdd5ffa45ff6c5ff345fefc5fec45fe8c5fe555fe1d5fde65fdaf,
        0x5fd775fd405fd095fcd35fc9c5fc655fc2f5fbf95fbc25fb8c5fb565fb205fae,
        0xb5fab55fa805fa4a5fa155f9e05f9ab5f9765f9415f90c5f8d85f8a35f86f5f8,
        0x3b5f8065f7d25f79f5f76b5f7375f7035f6d05f69d5f6695f6365f6035f5d05f,
        0x59e5f56b5f5385f5065f4d45f4a15f46f5f43d5f40b5f3d95f3a85f3765f3455,
        0xf3135f2e25f2b15f2805f24f5f21e5f1ed5f1bd5f18c5f15c5f12c5f0fb5f0cb,
        0x5f09b5f06c5f03c5f00c5efdd5efad5ef7e5ef4f5ef1f5eef05eec15ee935ee6,
        0x45ee355ee075edd85edaa5ed7c5ed4e5ed205ecf25ecc45ec965ec695ec3b5ec,
        0x0e5ebe15ebb35eb865eb595eb2c5eb005ead35eaa65ea7a5ea4d5ea215e9f55e,
        0x9c95e99d5e9715e9455e9195e8ee5e8c25e8975e86b5e8405e8155e7ea5e7bf5,
        0xe7945e76a5e73f5e7145e6ea5e6c05e6955e66b5e6415e6175e5ed5e5c35e59a,
        0x5e5705e5475e51d5e4f45e4cb5e4a15e4785e4505e4275e3fe5e3d55e3ad5e38,
        0x45e35c5e3345e30b5e2e35e2bb5e2935e26b5e2445e21c5e1f45e1cd5e1a65e1,
        0x7e5e1575e1305e1095e0e25e0bb5e0945e06e5e0475e0215dffa5dfd45dfae5d,
        0xf885df625df3c5df165def05deca5dea55de7f5de5a5de355de0f5ddea5ddc55,
        0xdda05dd7b5dd575dd325dd0d5dce95dcc45dca05dc7c5dc575dc335dc0f5dbeb,
        0x5dbc75dba45db805db5c5db395db155daf25dacf5daac5da895da665da435da2,
        0x05d9fd5d9da5d9b85d9955d9735d9515d92e5d90c5d8ea5d8c85d8a65d8855d8,
        0x635d8415d8205d7fe5d7dd5d7bb5d79a5d7795d7585d7375d7165d6f55d6d45d,
        0x6b45d6935d6735d6525d6325d6125d5f25d5d15d5b15d5915d5725d5525d5325,
        0xd5135d4f35d4d45d4b45d4955d4765d4575d4385d4195d3fa5d3db5d3bc5d39e,
        0x5d37f5d3615d3425d3245d3065d2e85d2c95d2ab5d28e5d2705d2525d2345d21,
        0x75d1f95d1dc5d1be5d1a15d1845d1675d14a5d12d5d1105d0f35d0d65d0ba5d0,
        0x9d5d0815d0645d0485d02c5d00f5cff35cfd75cfbb5cf9f5cf845cf685cf4c5c,
        0xf315cf155cefa5cedf5cec35cea85ce8d5ce725ce575ce3c5ce215ce075cdec5,
        0xcdd25cdb75cd9d5cd825cd685cd4e5cd345cd1a5cd005cce65cccc5ccb35cc99,
        0x5cc7f5cc665cc4c5cc335cc1a5cc015cbe85cbcf5cbb65cb9d5cb845cb6b5cb5,
        0x35cb3a5cb225cb095caf15cad95cac05caa85ca905ca785ca605ca495ca315ca,
        0x195ca025c9ea5c9d35c9bb5c9a45c98d5c9765c95f5c9485c9315c91a5c9035c,
        0x8ed5c8d65c8c05c8a95c8935c87c5c8665c8505c83a5c8245c80e5c7f85c7e35,
        0xc7cd5c7b75c7a25c78c5c7775c7625c74c5c7375c7225c70d5c6f85c6e35c6ce,
        0x5c6ba5c6a55c6915c67c5c6685c6535c63f5c62b5c6175c6035c5ef5c5db5c5c,
        0x75c5b35c5a05c58c5c5795c5655c5525c53f5c52b5c5185c5055c4f25c4df5c4,
        0xcc5c4ba5c4a75c4945c4825c46f5c45d5c44b5c4385c4265c4145c4025c3f05c,
        0x3de5c3cd5c3bb5c3a95c3985c3865c3755c3645c3525c3415c3305c31f5c30e5,
        0xc2fd5c2ec5c2dc5c2cb5c2ba5c2aa5c2995c2895c2795c2695c2595c2495c239,
        0x5c2295c2195c2095c1f95c1ea5c1da5c1cb5c1bc5c1ac5c19d5c18e5c17f5c17,
        0x05c1615c1525c1435c1355c1265c1185c1095c0fb5c0ed5c0de5c0d05c0c25c0,
        0xb45c0a65c0985c08b5c07d5c06f5c0625c0545c0475c03a5c02c5c01f5c0125c,
        0x0055bff85bfec5bfdf5bfd25bfc65bfb95bfad5bfa05bf945bf885bf7c5bf705,
        0xbf645bf585bf4c5bf405bf345bf295bf1d5bf125bf075befb5bef05bee55beda,
        0x5becf5bec45beb95beaf5bea45be995be8f5be855be7a5be705be665be5c5be5,
        0x25be485be3e5be345be2b5be215be175be0e5be055bdfb5bdf25bde95bde05bd,
        0xd75bdce5bdc55bdbd5bdb45bdab5bda35bd9b5bd925bd8a5bd825bd7a5bd725b,
        0xd6a5bd625bd5a5bd535bd4b5bd445bd3c5bd355bd2e5bd275bd1f5bd185bd125,
        0xbd0b5bd045bcfd5bcf75bcf05bcea5bce35bcdd5bcd75bcd15bccb5bcc55bcbf,
        0x5bcba5bcb45bcae5bca95bca35bc9e5bc995bc945bc8f5bc8a5bc855bc805bc7,
        0xb5bc775bc725bc6e5bc695bc655bc615bc5d5bc595bc555bc515bc4d5bc495bc,
        0x465bc425bc3f5bc3c5bc385bc355bc325bc2f5bc2c5bc2a5bc275bc245bc225b,
        0xc1f5bc1d5bc1b5bc195bc165bc145bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6600065ffe65ffc65ff865ff465fee65fe765fde65fd565fca65fbe65fb165fa,
        0x365f9365f8365f7165f5f65f4b65f3665f2065f0865ef065ed765ebc65ea165e,
        0x8465e6665e4865e2865e0765de565dc365d9f65d7a65d5465d2e65d0665cdd65,
        0xcb465c8965c5e65c3265c0565bd765ba865b7865b4865b1665ae465ab165a7d6,
        0x5a4965a13659dd659a66596f65936658fd658c3658896584e65812657d665799,
        0x6575b6571d656de6569e6565e6561d655dc6559a6555865515654d26548e6544,
        0x965404653bf6537965333652ec652a56525d65215651cd651846513b650f1650,
        0xa76505d6501264fc764f7c64f3064ee464e9864e4b64dff64db164d6464d1664,
        0xcc864c7a64c2c64bdd64b8e64b3f64af064aa064a5064a00649b064960649106,
        0x48bf6486e6481d647cc6477b6472a646d86468764635645e3645916453f644ed,
        0x6449b64449643f7643a464352642ff642ad6425a64207641b5641626410f640b,
        0xc640696401663fc463f7163f1e63ecb63e7863e2563dd263d7f63d2c63cd963c,
        0x8763c3463be163b8e63b3b63ae963a9663a43639f16399e6394b638f9638a763,
        0x85463802637b06375d6370b636b96366763615635c36357263520634ce6347d6,
        0x342b633da6338963338632e66329563244631f4631a36315263102630b163061,
        0x6301162fc162f7162f2162ed162e8162e3162de262d9362d4362cf462ca562c5,
        0x662c0762bb962b6a62b1c62acd62a7f62a31629e36299562948628fa628ad628,
        0x5f62812627c5627786272b626df6269262646625f9625ad6256162515624c962,
        0x47e62432623e76239c6235162306622bb6227062226621db6219162147620fd6,
        0x20b3620696202061fd661f8d61f4461efb61eb261e6961e2061dd861d8f61d47,
        0x61cff61cb761c6f61c2861be061b9961b5261b0b61ac461a7d61a36619f0619a,
        0x9619636191d618d7618916184b61806617c16177b61736616f1616ac61668616,
        0x23615df6159a6155661512614ce6148b6144761404613c06137d6133a612f761,
        0x2b4612726122f611ed611ab6116961127610e5610a3610626102060fdf60f9e6,
        0x0f5d60f1c60edc60e9b60e5b60e1a60dda60d9a60d5a60d1b60cdb60c9b60c5c,
        0x60c1d60bde60b9f60b6060b2160ae360aa460a6660a28609ea609ac6096e6093,
        0x1608f3608b6608796083c607ff607c260785607486070c606d06069360657606,
        0x1b605e0605a4605686052d604f2604b76047c6044160406603cb603916035660,
        0x31c602e2602a86026e60234601fa601c1601876014e60115600dc600a36006a6,
        0x00325fff95ffc15ff885ff505ff185fee05fea85fe715fe395fe025fdca5fd93,
        0x5fd5c5fd255fcee5fcb75fc815fc4a5fc145fbdd5fba75fb715fb3b5fb065fad,
        0x05fa9a5fa655fa305f9fa5f9c55f9905f95b5f9275f8f25f8bd5f8895f8555f8,
        0x205f7ec5f7b85f7855f7515f71d5f6ea5f6b65f6835f6505f61d5f5ea5f5b75f,
        0x5845f5525f51f5f4ed5f4ba5f4885f4565f4245f3f25f3c15f38f5f35d5f32c5,
        0xf2fb5f2ca5f2985f2675f2375f2065f1d55f1a55f1745f1445f1145f0e35f0b3,
        0x5f0835f0545f0245eff45efc55ef955ef665ef375ef085eed95eeaa5ee7b5ee4,
        0xd5ee1e5edf05edc15ed935ed655ed375ed095ecdb5ecad5ec7f5ec525ec245eb,
        0xf75ebca5eb9d5eb705eb435eb165eae95eabd5ea905ea645ea375ea0b5e9df5e,
        0x9b35e9875e95b5e92f5e9035e8d85e8ac5e8815e8565e82b5e8005e7d55e7aa5,
        0xe77f5e7545e72a5e6ff5e6d55e6aa5e6805e6565e62c5e6025e5d85e5af5e585,
        0x5e55b5e5325e5085e4df5e4b65e48d5e4645e43b5e4125e3ea5e3c15e3985e37,
        0x05e3485e31f5e2f75e2cf5e2a75e27f5e2585e2305e2085e1e15e1b95e1925e1,
        0x6b5e1445e11d5e0f65e0cf5e0a85e0815e05b5e0345e00e5dfe75dfc15df9b5d,
        0xf755df4f5df295df035dedd5deb85de925de6d5de475de225ddfd5ddd85ddb35,
        0xdd8e5dd695dd445dd1f5dcfb5dcd65dcb25dc8e5dc695dc455dc215dbfd5dbd9,
        0x5dbb65db925db6e5db4b5db275db045dae05dabd5da9a5da775da545da315da0,
        0xf5d9ec5d9c95d9a75d9845d9625d9405d91d5d8fb5d8d95d8b75d8955d8745d8,
        0x525d8305d80f5d7ed5d7cc5d7ab5d78a5d7685d7475d7265d7065d6e55d6c45d,
        0x6a35d6835d6625d6425d6225d6025d5e15d5c15d5a15d5825d5625d5425d5225,
        0xd5035d4e35d4c45d4a55d4855d4665d4475d4285d4095d3ea5d3cc5d3ad5d38e,
        0x5d3705d3515d3335d3155d2f75d2d95d2ba5d29d5d27f5d2615d2435d2255d20,
        0x85d1ea5d1cd5d1b05d1925d1755d1585d13b5d11e5d1015d0e55d0c85d0ab5d0,
        0x8f5d0725d0565d03a5d01d5d0015cfe55cfc95cfad5cf925cf765cf5a5cf3f5c,
        0xf235cf085ceec5ced15ceb65ce9b5ce805ce655ce4a5ce2f5ce145cdf95cddf5,
        0xcdc45cdaa5cd8f5cd755cd5b5cd415cd275cd0d5ccf35ccd95ccbf5cca65cc8c,
        0x5cc735cc595cc405cc275cc0d5cbf45cbdb5cbc25cba95cb905cb785cb5f5cb4,
        0x65cb2e5cb155cafd5cae55cacd5cab45ca9c5ca845ca6c5ca555ca3d5ca255ca,
        0x0d5c9f65c9de5c9c75c9b05c9995c9815c96a5c9535c93c5c9265c90f5c8f85c,
        0x8e15c8cb5c8b45c89e5c8885c8715c85b5c8455c82f5c8195c8035c7ed5c7d85,
        0xc7c25c7ac5c7975c7825c76c5c7575c7425c72d5c7185c7035c6ee5c6d95c6c4,
        0x5c6af5c69b5c6865c6725c65d5c6495c6355c6215c60d5c5f95c5e55c5d15c5b,
        0xd5c5aa5c5965c5825c56f5c55b5c5485c5355c5225c50f5c4fc5c4e95c4d65c4,
        0xc35c4b05c49e5c48b5c4795c4665c4545c4425c42f5c41d5c40b5c3f95c3e75c,
        0x3d55c3c45c3b25c3a05c38f5c37e5c36c5c35b5c34a5c3395c3275c3165c3065,
        0xc2f55c2e45c2d35c2c35c2b25c2a25c2915c2815c2715c2615c2515c2415c231,
        0x5c2215c2115c2015c1f25c1e25c1d35c1c35c1b45c1a55c1955c1865c1775c16,
        0x85c15a5c14b5c13c5c12d5c11f5c1105c1025c0f45c0e55c0d75c0c95c0bb5c0,
        0xad5c09f5c0925c0845c0765c0695c05b5c04e5c0405c0335c0265c0195c00c5b,
        0xfff5bff25bfe55bfd85bfcc5bfbf5bfb35bfa65bf9a5bf8e5bf825bf765bf6a5,
        0xbf5e5bf525bf465bf3a5bf2f5bf235bf185bf0c5bf015bef65beeb5bee05bed5,
        0x5beca5bebf5beb45bea95be9f5be945be8a5be7f5be755be6b5be615be575be4,
        0xd5be435be395be2f5be265be1c5be135be095be005bdf75bdee5bde55bddc5bd,
        0xd35bdca5bdc15bdb85bdb05bda75bd9f5bd965bd8e5bd865bd7e5bd765bd6e5b,
        0xd665bd5e5bd575bd4f5bd475bd405bd395bd315bd2a5bd235bd1c5bd155bd0e5,
        0xbd075bd015bcfa5bcf35bced5bce75bce05bcda5bcd45bcce5bcc85bcc25bcbc,
        0x5bcb75bcb15bcac5bca65bca15bc9b5bc965bc915bc8c5bc875bc825bc7e5bc7,
        0x95bc745bc705bc6b5bc675bc635bc5f5bc5b5bc575bc535bc4f5bc4b5bc485bc,
        0x445bc415bc3d5bc3a5bc375bc345bc315bc2e5bc2b5bc285bc265bc235bc215b,
        0xc1e5bc1c5bc1a5bc175bc155bc145bc125bc105bc0e5bc0d5bc0b5bc0a5bc095,
        0xbc075bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 120

private def matrix : ℕ → ℕ → ℕ
    | 0, 0 => eval% (column (codes grid (probes heights) 0 0) - 1)
    | 1, 0 => eval% (column (codes grid (probes heights) 1 0) - 1)
    | 1, 1 => eval% (column (codes grid (probes heights) 1 1) - 1)
    | 2, 0 => eval% (column (codes grid (probes heights) 2 0) - 1)
    | 2, 1 => eval% (column (codes grid (probes heights) 2 1) - 1)
    | 2, 2 => eval% (column (codes grid (probes heights) 2 2) - 1)
    | 3, 0 => eval% (column (codes grid (probes heights) 3 0) - 1)
    | 3, 1 => eval% (column (codes grid (probes heights) 3 1) - 1)
    | 3, 2 => eval% (column (codes grid (probes heights) 3 2) - 1)
    | 3, 3 => eval% (column (codes grid (probes heights) 3 3) - 1)
    | 4, 0 => eval% (column (codes grid (probes heights) 4 0) - 1)
    | 4, 1 => eval% (column (codes grid (probes heights) 4 1) - 1)
    | 4, 2 => eval% (column (codes grid (probes heights) 4 2) - 1)
    | 4, 3 => eval% (column (codes grid (probes heights) 4 3) - 1)
    | 4, 4 => eval% (column (codes grid (probes heights) 4 4) - 1)
    | 5, 0 => eval% (column (codes grid (probes heights) 5 0) - 1)
    | 5, 1 => eval% (column (codes grid (probes heights) 5 1) - 1)
    | 5, 2 => eval% (column (codes grid (probes heights) 5 2) - 1)
    | 5, 3 => eval% (column (codes grid (probes heights) 5 3) - 1)
    | 5, 4 => eval% (column (codes grid (probes heights) 5 4) - 1)
    | 5, 5 => eval% (column (codes grid (probes heights) 5 5) - 1)
    | _, _ => 0

private def raw := totalPlane (fun i => variance grid i (probes middles i)) 10 0

private def speedTable : Plane := ⟨
    ⟨eval% raw.c.a,eval% raw.c.b,eval% raw.c.c,eval% raw.c.d⟩,
    ⟨eval% raw.x.a,eval% raw.x.b,eval% raw.x.c,eval% raw.x.d⟩,
    ⟨eval% raw.y.a,eval% raw.y.b,eval% raw.y.c,eval% raw.y.d⟩⟩

def ledger : Ledger := ⟨matrix,speedTable⟩

private theorem heights_ok :
        checkHeight grid (reachTick 79 120) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 120 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 120 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 120 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P120
