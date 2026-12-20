import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P136

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000069ffe69ff969ff069fe469fd469fc169faa69f9069f7269f5169f2d69f0,
        0x569eda69eac69e7b69e4769e0f69dd569d9769d5769d1469cce69c8569c3a69b,
        0xec69b9b69b4869af269a9a69a40699e36998469923698c06985b697f46978b69,
        0x720696b469645695d569564694f16947c694066938f693166929c69221691a56,
        0x9127690a96902968fa968f2768ea568e2268d9e68d1a68c9468c0e68b8868b01,
        0x68a79689f168968688df68855687cb68741686b76862c685a1685156848a683f,
        0xe68372682e66825a681ce68141680b56802967f9c67f1067e8467df867d6b67c,
        0xdf67c5367bc867b3c67ab067a25679996790e67883677f96776e676e46765a67,
        0x5d067547674bd67434673ac673236729b672136718b671046707d66ff766f706,
        0x6eea66e6566ddf66d5b66cd666c5266bce66b4a66ac766a44669c266940668be,
        0x6683d667bc6673b666bb6663b665bc6653d664be66440663c266345662c86624,
        0xb661cf66153660d76605c65fe165f6765eed65e7365dfa65d8265d0965c9165c,
        0x1a65ba365b2c65ab565a3f659ca65954658e06586b657f765783657106569d65,
        0x62b655b865547654d565464653f46538365314652a465235651c665158650ea6,
        0x507c6500f64fa264f3564ec964e5d64df264d8764d1c64cb264c4864bde64b75,
        0x64b0c64aa364a3b649d36496b649046489d64837647d06476a64705646a06463,
        0xb645d6645726450e644ab64447643e46438264320642be6425c641fb6419a641,
        0x39640d9640796401963fba63f5a63efc63e9d63e3f63de163d8363d2663cc963,
        0xc6c63c1063bb463b5863afc63aa163a46639ec6399163937638dd638846382a6,
        0x37d16377963720636c86367063619635c16356a63514634bd6346763411633bb,
        0x6336663310632bb6326763212631be6316a63117630c3630706301d62fca62f7,
        0x862f2662ed462e8262e3162de062d8f62d3e62cee62c9d62c4d62bfe62bae62b,
        0x5f62b1062ac162a7262a24629d6629886293a628ed628a06285362806627ba62,
        0x76d62721626d56268a6263e625f3625a86255d62513624c86247e62434623ea6,
        0x23a1623576230e622c56227d62234621ec621a46215c62114620cd620866203f,
        0x61ff861fb161f6a61f2461ede61e9861e5261e0d61dc861d8261d3e61cf961cb,
        0x461c7061c2c61be861ba461b6061b1d61ad961a9661a5361a11619ce6198c619,
        0x4a61908618c6618846184361801617c06177f6173f616fe616be6167d6163d61,
        0x5fd615be6157e6153f614ff614c0614816144361404613c661387613496130b6,
        0x12ce612906125361215611d86119b6115f61122610e5610a96106d6103160ff5,
        0x60fb960f7e60f4360f0760ecc60e9160e5760e1c60de160da760d6d60d3360cf,
        0x960cbf60c8660c4c60c1360bda60ba160b6860b2f60af760abe60a8660a4e60a,
        0x16609de609a76096f6093860900608c9608926085b60825607ee607b86078160,
        0x74b60715606df606aa606746063e60609605d46059f6056a6053560500604cc6,
        0x0497604636042f603fb603c7603936035f6032c602f9602c5602926025f6022c,
        0x601fa601c7601946016260130600fe600cc6009a6006860036600055ffd45ffa,
        0x25ff715ff405ff0f5fede5feae5fe7d5fe4d5fe1d5fdec5fdbc5fd8c5fd5d5fd,
        0x2d5fcfd5fcce5fc9f5fc6f5fc405fc115fbe25fbb45fb855fb565fb285fafa5f,
        0xacb5fa9d5fa6f5fa425fa145f9e65f9b95f98b5f95e5f9315f9045f8d75f8aa5,
        0xf87d5f8515f8245f7f85f7cb5f79f5f7735f7475f71b5f6f05f6c45f6985f66d,
        0x5f6425f6165f5eb5f5c05f5955f56b5f5405f5155f4eb5f4c05f4965f46c5f44,
        0x25f4185f3ee5f3c45f39b5f3715f3485f31f5f2f55f2cc5f2a35f27a5f2515f2,
        0x295f2005f1d85f1af5f1875f15f5f1365f10e5f0e75f0bf5f0975f06f5f0485f,
        0x0205eff95efd25efab5ef845ef5d5ef365ef0f5eee95eec25ee9c5ee755ee4f5,
        0xee295ee035eddd5edb75ed915ed6c5ed465ed215ecfb5ecd65ecb15ec8c5ec67,
        0x5ec425ec1d5ebf85ebd35ebaf5eb8a5eb665eb425eb1e5eafa5ead65eab25ea8,
        0xe5ea6a5ea475ea235ea005e9dc5e9b95e9965e9735e9505e92d5e90a5e8e75e8,
        0xc55e8a25e8805e85d5e83b5e8195e7f75e7d55e7b35e7915e76f5e74e5e72c5e,
        0x70b5e6e95e6c85e6a75e6865e6655e6445e6235e6025e5e25e5c15e5a15e5805,
        0xe5605e5405e51f5e4ff5e4df5e4c05e4a05e4805e4605e4415e4215e4025e3e3,
        0x5e3c35e3a45e3855e3665e3485e3295e30a5e2eb5e2cd5e2ae5e2905e2725e25,
        0x45e2365e2185e1fa5e1dc5e1be5e1a05e1835e1655e1485e12a5e10d5e0f05e0,
        0xd35e0b65e0995e07c5e05f5e0425e0265e0095dfed5dfd15dfb45df985df7c5d,
        0xf605df445df285df0c5def15ded55deb95de9e5de835de675de4c5de315de165,
        0xddfb5dde05ddc55ddaa5dd905dd755dd5b5dd405dd265dd0c5dcf15dcd75dcbd,
        0x5dca35dc8a5dc705dc565dc3c5dc235dc095dbf05dbd75dbbe5dba45db8b5db7,
        0x25db595db415db285db0f5daf75dade5dac65daad5da955da7d5da655da4d5da,
        0x355da1d5da055d9ed5d9d65d9be5d9a75d98f5d9785d9615d9495d9325d91b5d,
        0x9045d8ee5d8d75d8c05d8a95d8935d87c5d8665d8505d8395d8235d80d5d7f75,
        0xd7e15d7cb5d7b65d7a05d78a5d7755d75f5d74a5d7355d71f5d70a5d6f55d6e0,
        0x5d6cb5d6b65d6a25d68d5d6785d6645d64f5d63b5d6275d6125d5fe5d5ea5d5d,
        0x65d5c25d5ae5d59b5d5875d5735d5605d54c5d5395d5265d5125d4ff5d4ec5d4,
        0xd95d4c65d4b35d4a15d48e5d47b5d4695d4565d4445d4325d41f5d40d5d3fb5d,
        0x3e95d3d75d3c55d3b45d3a25d3905d37f5d36d5d35c5d34b5d3395d3285d3175,
        0xd3065d2f55d2e45d2d45d2c35d2b25d2a25d2915d2815d2715d2605d2505d240,
        0x5d2305d2205d2105d2015d1f15d1e15d1d25d1c25d1b35d1a45d1945d1855d17,
        0x65d1675d1585d1495d13b5d12c5d11d5d10f5d1005d0f25d0e45d0d55d0c75d0,
        0xb95d0ab5d09d5d08f5d0825d0745d0665d0595d04b5d03e5d0315d0245d0165d,
        0x0095cffc5cff05cfe35cfd65cfc95cfbd5cfb05cfa45cf975cf8b5cf7f5cf735,
        0xcf675cf5b5cf4f5cf435cf385cf2c5cf205cf155cf095cefe5cef35cee85cedd,
        0x5ced25cec75cebc5ceb15cea65ce9c5ce915ce875ce7c5ce725ce685ce5e5ce5,
        0x45ce4a5ce405ce365ce2c5ce235ce195ce105ce065cdfd5cdf45cdeb5cde25cd,
        0xd95cdd05cdc75cdbe5cdb55cdad5cda45cd9c5cd945cd8b5cd835cd7b5cd735c,
        0xd6b5cd635cd5b5cd545cd4c5cd455cd3d5cd365cd2f5cd275cd205cd195cd125,
        0xcd0c5cd055ccfe5ccf75ccf15cceb5cce45ccde5ccd85ccd25cccc5ccc65ccc0,
        0x5ccba5ccb45ccaf5cca95cca45cc9f5cc995cc945cc8f5cc8a5cc855cc805cc7,
        0xc5cc775cc725cc6e5cc6a5cc655cc615cc5d5cc595cc555cc515cc4d5cc4a5cc,
        0x465cc435cc3f5cc3c5cc395cc355cc325cc2f5cc2c5cc2a5cc275cc245cc225c,
        0xc1f5cc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0d5cc0c5cc0b5cc095,
        0xcc085cc075cc065cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x69fff69ffc69ff469fea69fdc69fca69fb569f9d69f8169f6269f3f69f1969ef,
        0x069ec369e9469e6169e2b69df269db669d7769d3569cf169caa69c5f69c1369b,
        0xc369b7169b1d69ac669a6d69a11699b469954698f26988e69827697bf6975669,
        0x6ea6967c6960d6959d6952a694b769441693ca69352692d96925f691e3691666,
        0x90e86906968fe968f6868ee668e6368de068d5c68cd768c5168bcb68b4468abd,
        0x68a35689ac689236889a6881068786686fc68671685e66855b684cf68444683b,
        0x86832c682a06821468187680fb6806f67fe267f5667eca67e3e67db167d2567c,
        0x9967c0d67b8167af667a6a679df67954678c96783e677b3677296769f6761567,
        0x58b6750267479673f067367672df67257671cf67148670c16703a66fb366f2d6,
        0x6ea766e2266d9d66d1866c9466c1066b8c66b0866a8666a0366981668ff6687d,
        0x667fc6677b666fb6667b665fb6657c664fd6647f664016638366306662896620,
        0xd6619066115660996601f65fa465f2a65eb065e3765dbe65d4565ccd65c5565b,
        0xde65b6765af065a7a65a046598f6591a658a565831657bd6574a656d66566465,
        0x5f16557f6550e6549d6542c653bb6534b652dc6526c651fd6518f65121650b36,
        0x504564fd864f6c64eff64e9364e2864dbc64d5164ce764c7d64c1364ba964b40,
        0x64ad764a6f64a076499f64938648d06486a648036479d64738646d26466d6460,
        0x8645a464540644dc6447964416643b364351642ef6428d6422b641ca64169641,
        0x09640a96404963fe963f8a63f2b63ecc63e6e63e1063db263d5563cf763c9b63,
        0xc3e63be263b8663b2a63acf63a7463a19639be639646390a638b063857637fe6,
        0x37a56374c636f46369c63644635ed635966353f634e8634926343c633e663390,
        0x6333b632e6632916323c631e86319463140630ed6309a6304662ff462fa162f4,
        0xf62efd62eab62e5a62e0862db762d6662d1662cc562c7562c2662bd662b8662b,
        0x3762ae862a9a62a4b629fd629af6296162914628c6628796282c627e06279362,
        0x747626fb626af6266462618625cd6258262538624ed624a3624596240f623c66,
        0x237c62333622ea622a16225962210621c86218062138620f1620a9620626201b,
        0x61fd461f8e61f4761f0161ebb61e7561e3061dea61da561d6061d1b61cd661c9,
        0x261c4e61c0a61bc661b8261b3e61afb61ab861a7561a32619ef619ad6196b619,
        0x29618e7618a56186361822617e1617a06175f6171e616de6169d6165d6161d61,
        0x5dd6159e6155e6151f614e0614a16146261423613e5613a7613686132a612ed6,
        0x12af6127161234611f7611ba6117d6114061104610c76108b6104f6101360fd7,
        0x60f9c60f6060f2560eea60eaf60e7460e3960dff60dc460d8a60d5060d1660cd,
        0xc60ca360c6960c3060bf760bbd60b8560b4c60b1360adb60aa260a6a60a32609,
        0xfa609c26098b609536091c608e5608ae608776084060809607d36079c6076660,
        0x730606fa606c46068f6065960624605ee605b9605846054f6051b604e6604b16,
        0x047d6044960415603e1603ad603796034660312602df602ac602796024660213,
        0x601e0601ae6017b6014960117600e5600b3600816004f6001e5ffec5ffbb5ff8,
        0xa5ff595ff285fef75fec65fe965fe655fe355fe045fdd45fda45fd755fd455fd,
        0x155fce65fcb65fc875fc585fc295fbfa5fbcb5fb9c5fb6e5fb3f5fb115fae35f,
        0xab45fa865fa585fa2b5f9fd5f9cf5f9a25f9755f9475f91a5f8ed5f8c05f8945,
        0xf8675f83a5f80e5f7e15f7b55f7895f75d5f7315f7055f6da5f6ae5f6835f657,
        0x5f62c5f6015f5d65f5ab5f5805f5555f52b5f5005f4d65f4ab5f4815f4575f42,
        0xd5f4035f3d95f3b05f3865f35d5f3335f30a5f2e15f2b85f28f5f2665f23d5f2,
        0x145f1ec5f1c35f19b5f1735f14b5f1225f0fa5f0d35f0ab5f0835f05c5f0345f,
        0x00d5efe65efbe5ef975ef705ef495ef235eefc5eed55eeaf5ee885ee625ee3c5,
        0xee165edf05edca5eda45ed7e5ed595ed335ed0e5ece85ecc35ec9e5ec795ec54,
        0x5ec2f5ec0a5ebe65ebc15eb9d5eb785eb545eb305eb0c5eae85eac45eaa05ea7,
        0xc5ea585ea355ea115e9ee5e9cb5e9a75e9845e9615e93e5e91b5e8f95e8d65e8,
        0xb35e8915e86f5e84c5e82a5e8085e7e65e7c45e7a25e7805e75f5e73d5e71c5e,
        0x6fa5e6d95e6b85e6965e6755e6545e6335e6135e5f25e5d15e5b15e5905e5705,
        0xe5505e5305e50f5e4ef5e4cf5e4b05e4905e4705e4515e4315e4125e3f25e3d3,
        0x5e3b45e3955e3765e3575e3385e3195e2fb5e2dc5e2be5e29f5e2815e2635e24,
        0x55e2275e2095e1eb5e1cd5e1af5e1915e1745e1565e1395e11c5e0fe5e0e15e0,
        0xc45e0a75e08a5e06e5e0515e0345e0185dffb5dfdf5dfc25dfa65df8a5df6e5d,
        0xf525df365df1a5defe5dee35dec75deac5de905de755de5a5de3e5de235de085,
        0xdded5ddd35ddb85dd9d5dd825dd685dd4d5dd335dd195dcff5dce45dcca5dcb0,
        0x5dc965dc7d5dc635dc495dc305dc165dbfd5dbe35dbca5dbb15db985db7f5db6,
        0x65db4d5db345db1c5db035daea5dad25dab95daa15da895da715da595da415da,
        0x295da115d9f95d9e25d9ca5d9b25d99b5d9845d96c5d9555d93e5d9275d9105d,
        0x8f95d8e25d8cb5d8b55d89e5d8885d8715d85b5d8455d82e5d8185d8025d7ec5,
        0xd7d65d7c15d7ab5d7955d7805d76a5d7555d73f5d72a5d7155d7005d6eb5d6d6,
        0x5d6c15d6ac5d6975d6835d66e5d6595d6455d6315d61c5d6085d5f45d5e05d5c,
        0xc5d5b85d5a45d5915d57d5d5695d5565d5435d52f5d51c5d5095d4f65d4e35d4,
        0xd05d4bd5d4aa5d4975d4855d4725d45f5d44d5d43b5d4285d4165d4045d3f25d,
        0x3e05d3ce5d3bc5d3ab5d3995d3875d3765d3655d3535d3425d3315d3205d30f5,
        0xd2fe5d2ed5d2dc5d2cb5d2bb5d2aa5d2995d2895d2795d2685d2585d2485d238,
        0x5d2285d2185d2085d1f95d1e95d1d95d1ca5d1bb5d1ab5d19c5d18d5d17e5d16,
        0xf5d1605d1515d1425d1335d1255d1165d1085d0f95d0eb5d0dd5d0ce5d0c05d0,
        0xb25d0a45d0965d0895d07b5d06d5d0605d0525d0455d0375d02a5d01d5d0105d,
        0x0035cff65cfe95cfdc5cfd05cfc35cfb65cfaa5cf9e5cf915cf855cf795cf6d5,
        0xcf615cf555cf495cf3d5cf325cf265cf1b5cf0f5cf045cef95ceed5cee25ced7,
        0x5cecc5cec15ceb65ceac5cea15ce975ce8c5ce825ce775ce6d5ce635ce595ce4,
        0xf5ce455ce3b5ce315ce285ce1e5ce155ce0b5ce025cdf85cdef5cde65cddd5cd,
        0xd45cdcb5cdc25cdba5cdb15cda95cda05cd985cd8f5cd875cd7f5cd775cd6f5c,
        0xd675cd5f5cd585cd505cd485cd415cd3a5cd325cd2b5cd245cd1d5cd165cd0f5,
        0xcd085cd015ccfb5ccf45ccee5cce75cce15ccdb5ccd55cccf5ccc95ccc35ccbd,
        0x5ccb75ccb25ccac5cca75cca15cc9c5cc975cc925cc8d5cc885cc835cc7e5cc7,
        0x95cc755cc705cc6c5cc675cc635cc5f5cc5b5cc575cc535cc4f5cc4c5cc485cc,
        0x445cc415cc3d5cc3a5cc375cc345cc315cc2e5cc2b5cc285cc265cc235cc215c,
        0xc1e5cc1c5cc1a5cc185cc165cc145cc125cc105cc0e5cc0d5cc0b5cc0a5cc095,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 136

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
        checkHeight grid (reachTick 83 136) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 136 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 136 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 136 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 136 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 136 :=
    scanned valid (by decide +kernel)

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 83 136 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P136
