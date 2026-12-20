import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P148

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006cff96cfe66cfc56cf966cf5c6cf156cec16ce626cdf76cd806ccff6cc7,
        0x36cbde6cb3e6ca956c9e46c92b6c86a6c7a16c6d26c5fc6c5216c4406c3596c2,
        0x6e6c17f6c08c6bf966be9b6bd9e6bc9f6bb9e6ba9a6b9956b88e6b7866b67e6b,
        0x5736b4696b35e6b2536b1486b03d6af326ae276ad1c6ac136ab096aa016a8f96,
        0xa7f26a6ec6a5e76a4e36a3e06a2de6a1dd6a0de69fe069ee369de869cee69bf5,
        0x69afe69a0869913698206972e6963e6955069462693776928c691a3690bc68fd,
        0x668ef168e0e68d2d68c4d68b6e68a91689b5688da688016872a686536857f684,
        0xab683d968308682396816b6809e67fd267f0867e3f67d7867cb167bec67b2867,
        0xa65679a4678e46782567767676aa675ef675346747b673c36730c67256671a16,
        0x70ee6703b66f8966ed966e2966d7b66cce66c2166b7666acb66a2266979668d2,
        0x6682b66786666e16663d6659a664f966458663b7663186627a661dc66140660a,
        0x46600965f6f65ed565e3d65da565d0e65c7865be265b4e65aba65a2765995659,
        0x0365872657e265753656c465636655a96551c65491654066537b652f16526865,
        0x1e065158650d16504a64fc464f3f64eba64e3664db364d3064cae64c2d64bac6,
        0x4b2b64aab64a2c649ae64930648b264835647b96473d646c264647645cd64553,
        0x644da64461643e964372642fb642846420e6419964123640af6403b63fc763f5,
        0x463ee263e6f63dfe63d8c63d1c63cab63c3c63bcc63b5d63aef63a8163a13639,
        0xa663939638cd63861637f66378b63720636b66364c635e36357a63511634a963,
        0x441633da633736330c632a663240631db6317663111630ad6304962fe562f826,
        0x2f1f62ebc62e5a62df962d9762d3662cd562c7562c1562bb562b5662af762a98,
        0x62a3a629dc6297e62921628c4628676280b627af62753626f76269c62641625e,
        0x76258d62533624d96248062427623ce623766231e622c66226f62217621c0621,
        0x6a62113620bd620686201261fbd61f6861f1361ebf61e6b61e1761dc361d7061,
        0xd1d61cca61c7861c2561bd361b8261b3061adf61a8e61a3d619ed6199c6194c6,
        0x18fd618ad6185e6180f617c06177261724616d6616886163a615ed615a061553,
        0x61506614ba6146e61422613d66138b61340612f5612aa6125f61215611cb6118,
        0x161137610ee610a46105b6101360fca60f8260f3960ef160eaa60e6260e1b60d,
        0xd460d8d60d4660cff60cb960c7360c2d60be760ba260b5c60b1760ad260a8e60,
        0xa4960a05609c06097d60939608f5608b26086f6082b607e9607a660764607216,
        0x06df6069d6065b6061a605d9605976055660515604d5604946045460414603d4,
        0x603946035560315602d6602976025860219601db6019c6015e60120600e2600a,
        0x460067600295ffec5ffaf5ff725ff355fef95febc5fe805fe445fe085fdcc5fd,
        0x905fd555fd1a5fcde5fca35fc695fc2e5fbf35fbb95fb7f5fb455fb0b5fad15f,
        0xa975fa5e5fa245f9eb5f9b25f9795f9415f9085f8d05f8975f85f5f8275f7ef5,
        0xf7b85f7805f7495f7115f6da5f6a35f66c5f6365f5ff5f5c95f5925f55c5f526,
        0x5f4f05f4bb5f4855f44f5f41a5f3e55f3b05f37b5f3465f3125f2dd5f2a95f27,
        0x45f2405f20c5f1d85f1a55f1715f13e5f10a5f0d75f0a45f0715f03e5f00c5ef,
        0xd95efa75ef745ef425ef105eede5eead5ee7b5ee495ee185ede75edb55ed845e,
        0xd545ed235ecf25ecc25ec915ec615ec315ec015ebd15eba15eb715eb425eb125,
        0xeae35eab45ea845ea555ea275e9f85e9c95e99b5e96c5e93e5e9105e8e25e8b4,
        0x5e8865e8585e82b5e7fd5e7d05e7a35e7765e7495e71c5e6ef5e6c25e6965e66,
        0x95e63d5e6115e5e55e5b95e58d5e5615e5355e50a5e4de5e4b35e4885e45d5e4,
        0x325e4075e3dc5e3b15e3875e35c5e3325e3075e2dd5e2b35e2895e25f5e2365e,
        0x20c5e1e35e1b95e1905e1675e13e5e1155e0ec5e0c35e09a5e0725e0495e0215,
        0xdff95dfd05dfa85df805df585df315df095dee15deba5de935de6b5de445de1d,
        0x5ddf65ddcf5dda95dd825dd5b5dd355dd0f5dce85dcc25dc9c5dc765dc505dc2,
        0xb5dc055dbdf5dbba5db955db6f5db4a5db255db005dadb5dab65da925da6d5da,
        0x495da245da005d9dc5d9b85d9945d9705d94c5d9285d9045d8e15d8bd5d89a5d,
        0x8775d8545d8305d80d5d7eb5d7c85d7a55d7825d7605d73e5d71b5d6f95d6d75,
        0xd6b55d6935d6715d64f5d62d5d60c5d5ea5d5c95d5a85d5865d5655d5445d523,
        0x5d5025d4e15d4c15d4a05d4805d45f5d43f5d41f5d3fe5d3de5d3be5d39f5d37,
        0xf5d35f5d33f5d3205d3005d2e15d2c25d2a35d2845d2655d2465d2275d2085d1,
        0xe95d1cb5d1ac5d18e5d1705d1515d1335d1155d0f75d0d95d0bc5d09e5d0805d,
        0x0635d0455d0285d00b5cfee5cfd15cfb45cf975cf7a5cf5d5cf405cf245cf075,
        0xceeb5cecf5ceb25ce965ce7a5ce5e5ce425ce265ce0b5cdef5cdd35cdb85cd9d,
        0x5cd815cd665cd4b5cd305cd155ccfa5ccdf5ccc55ccaa5cc8f5cc755cc5b5cc4,
        0x05cc265cc0c5cbf25cbd85cbbe5cba45cb8a5cb715cb575cb3e5cb245cb0b5ca,
        0xf25cad95cac05caa75ca8e5ca755ca5c5ca445ca2b5ca135c9fa5c9e25c9ca5c,
        0x9b25c99a5c9825c96a5c9525c93a5c9235c90b5c8f35c8dc5c8c55c8ad5c8965,
        0xc87f5c8685c8515c83b5c8245c80d5c7f75c7e05c7ca5c7b35c79d5c7875c771,
        0x5c75b5c7455c72f5c7195c7035c6ee5c6d85c6c35c6ad5c6985c6835c66e5c65,
        0x95c6445c62f5c61a5c6055c5f15c5dc5c5c85c5b35c59f5c58b5c5775c5635c5,
        0x4f5c53b5c5275c5135c4ff5c4ec5c4d85c4c55c4b25c49e5c48b5c4785c4655c,
        0x4525c43f5c42d5c41a5c4075c3f55c3e25c3d05c3be5c3ab5c3995c3875c3755,
        0xc3635c3525c3405c32e5c31d5c30b5c2fa5c2e85c2d75c2c65c2b55c2a45c293,
        0x5c2825c2715c2615c2505c2405c22f5c21f5c20f5c1fe5c1ee5c1de5c1ce5c1b,
        0xf5c1af5c19f5c18f5c1805c1705c1615c1525c1435c1345c1245c1165c1075c0,
        0xf85c0e95c0da5c0cc5c0bd5c0af5c0a15c0935c0845c0765c0685c05a5c04d5c,
        0x03f5c0315c0245c0165c0095bffc5bfee5bfe15bfd45bfc75bfba5bfad5bfa15,
        0xbf945bf875bf7b5bf6e5bf625bf565bf4a5bf3e5bf325bf265bf1a5bf0e5bf03,
        0x5bef75beec5bee05bed55beca5bebe5beb35bea85be9d5be935be885be7d5be7,
        0x35be685be5e5be535be495be3f5be355be2b5be215be175be0e5be045bdfb5bd,
        0xf15bde85bdde5bdd55bdcc5bdc35bdba5bdb15bda85bda05bd975bd8f5bd865b,
        0xd7e5bd765bd6d5bd655bd5d5bd555bd4e5bd465bd3e5bd375bd2f5bd285bd215,
        0xbd195bd125bd0b5bd045bcfd5bcf75bcf05bce95bce35bcdc5bcd65bcd05bcca,
        0x5bcc45bcbe5bcb85bcb25bcac5bca75bca15bc9c5bc965bc915bc8c5bc875bc8,
        0x25bc7d5bc785bc745bc6f5bc6b5bc665bc625bc5e5bc595bc555bc515bc4d5bc,
        0x4a5bc465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc245b,
        0xc215bc1f5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6cffd6cfef6cfd56cfad6cf796cf386ceeb6ce916ce2c6cdbb6cd3f6ccb96cc2,
        0x86cb8e6cae96ca3c6c9876c8ca6c8056c7396c6666c58e6c4b06c3cc6c2e36c1,
        0xf66c1056c0106bf186be1c6bd1e6bc1e6bb1b6ba176b9116b8096b7016b5f86b,
        0x4ee6b3e36b2d86b1cd6b0c16afb66aeab6ada16ac976ab8d6aa846a97c6a8746,
        0xa76e6a6686a5646a4616a35e6a25d6a15d6a05e69f6169e6569d6a69c7169b79,
        0x69a826998d69899697a7696b6695c6694d8693ec69301692176912f6904868f6,
        0x368e7f68d9d68cbc68bdd68aff68a22689476886d68795686be685e868514684,
        0x4268370682a0681d1681046803867f6d67ea367ddb67d1467c4e67b8a67ac667,
        0xa046794467884677c5677086764c67591674d76741f67367672b1671fb671476,
        0x709466fe266f3166e8166dd266d2466c7766bcb66b2066a76669cd669256687e,
        0x667d8667336668f665ec66549664a86640766368662c96622b6618e660f16605,
        0x665fbb65f2265e8965df165d5965cc365c2d65b9865b0465a70659de6594c658,
        0xbb6582a6579a6570b6567d655ef65563654d66544b653c065336652ac6522465,
        0x19c651146508d6500764f8164efd64e7864df564d7264cef64c6d64bec64b6b6,
        0x4aeb64a6c649ed6496e648f164873647f76477b646ff646846460a6459064516,
        0x6449d64425643ad64336642bf64249641d36415e640e9640756400163f8e63f1,
        0xb63ea863e3663dc563d5463ce363c7363c0463b9563b2663ab863a4a639dc639,
        0x7063903638976382b637c063755636eb6368163617635ae63545634dd6347563,
        0x40d633a66333f632d9632736320d631a863143630df6307a6301762fb362f506,
        0x2eee62e8b62e2962dc862d6662d0662ca562c4562be562b8562b2662ac762a69,
        0x62a0b629ad6294f628f26289562839627dc6278162725626ca6266f62614625b,
        0xa6256062506624ad62453623fb623a26234a622f26229a62243621ec62195621,
        0x3f620e8620926203d61fe761f9261f3d61ee961e9561e4161ded61d9a61d4661,
        0xcf361ca161c4e61bfc61baa61b5961b0761ab661a6561a15619c461974619256,
        0x18d56188661837617e8617996174b616fd616af6166161614615c6615796152d,
        0x614e06149461448613fc613b1613656131a612cf612856123a611f0611a66115,
        0xc61112610c9610806103760fee60fa660f5d60f1560ece60e8660e3e60df760d,
        0xb060d6960d2360cdc60c9660c5060c0a60bc460b7f60b3a60af560ab060a6b60,
        0xa27609e36099e6095b60917608d3608906084d6080a607c76078560742607006,
        0x06be6067c6063b605f9605b86057760536604f5604b56047460434603f4603b4,
        0x6037460335602f5602b66027760238601fa601bb6017d6013f60101600c36008,
        0x5600486000b5ffcd5ff905ff545ff175feda5fe9e5fe625fe265fdea5fdae5fd,
        0x735fd375fcfc5fcc15fc865fc4b5fc115fbd65fb9c5fb625fb285faee5fab45f,
        0xa7a5fa415fa085f9cf5f9965f95d5f9245f8ec5f8b35f87b5f8435f80b5f7d35,
        0xf79c5f7645f72d5f6f65f6bf5f6885f6515f61a5f5e45f5ad5f5775f5415f50b,
        0x5f4d55f4a05f46a5f4355f4005f3ca5f3955f3615f32c5f2f75f2c35f28f5f25,
        0xa5f2265f1f25f1bf5f18b5f1575f1245f0f15f0be5f08b5f0585f0255eff25ef,
        0xc05ef8e5ef5b5ef295eef75eec55ee945ee625ee315edff5edce5ed9d5ed6c5e,
        0xd3b5ed0a5ecda5eca95ec795ec495ec195ebe95ebb95eb895eb595eb2a5eafa5,
        0xeacb5ea9c5ea6d5ea3e5ea0f5e9e15e9b25e9845e9555e9275e8f95e8cb5e89d,
        0x5e86f5e8425e8145e7e75e7b95e78c5e75f5e7325e7055e6d95e6ac5e67f5e65,
        0x35e6275e5fb5e5cf5e5a35e5775e54b5e51f5e4f45e4c95e49d5e4725e4475e4,
        0x1c5e3f15e3c65e39c5e3715e3475e31d5e2f25e2c85e29e5e2745e24b5e2215e,
        0x1f75e1ce5e1a45e17b5e1525e1295e1005e0d75e0af5e0865e05d5e0355e00d5,
        0xdfe45dfbc5df945df6c5df455df1d5def55dece5dea65de7f5de585de315de0a,
        0x5dde35ddbc5dd955dd6f5dd485dd225dcfc5dcd55dcaf5dc895dc635dc3e5dc1,
        0x85dbf25dbcd5dba75db825db5d5db385db135daee5dac95daa45da7f5da5b5da,
        0x365da125d9ee5d9ca5d9a65d9825d95e5d93a5d9165d8f35d8cf5d8ac5d8885d,
        0x8655d8425d81f5d7fc5d7d95d7b65d7945d7715d74f5d72c5d70a5d6e85d6c65,
        0xd6a45d6825d6605d63e5d61d5d5fb5d5da5d5b85d5975d5765d5555d5345d513,
        0x5d4f25d4d15d4b05d4905d46f5d44f5d42f5d40f5d3ee5d3ce5d3ae5d38f5d36,
        0xf5d34f5d3305d3105d2f15d2d15d2b25d2935d2745d2555d2365d2175d1f95d1,
        0xda5d1bc5d19d5d17f5d1615d1425d1245d1065d0e85d0cb5d0ad5d08f5d0725d,
        0x0545d0375d0195cffc5cfdf5cfc25cfa55cf885cf6b5cf4f5cf325cf165cef95,
        0xcedd5cec05cea45ce885ce6c5ce505ce345ce195cdfd5cde15cdc65cdaa5cd8f,
        0x5cd745cd595cd3d5cd225cd075cced5ccd25ccb75cc9d5cc825cc685cc4d5cc3,
        0x35cc195cbff5cbe55cbcb5cbb15cb975cb7e5cb645cb4b5cb315cb185caff5ca,
        0xe55cacc5cab35ca9a5ca815ca695ca505ca375ca1f5ca075c9ee5c9d65c9be5c,
        0x9a65c98e5c9765c95e5c9465c92e5c9175c8ff5c8e85c8d05c8b95c8a25c88b5,
        0xc8745c85d5c8465c82f5c8185c8025c7eb5c7d55c7be5c7a85c7925c77c5c766,
        0x5c7505c73a5c7245c70e5c6f95c6e35c6ce5c6b85c6a35c68e5c6785c6635c64,
        0xe5c6395c6255c6105c5fb5c5e75c5d25c5be5c5a95c5955c5815c56d5c5595c5,
        0x455c5315c51d5c5095c4f65c4e25c4cf5c4bb5c4a85c4955c4825c46f5c45c5c,
        0x4495c4365c4235c4115c3fe5c3eb5c3d95c3c75c3b45c3a25c3905c37e5c36c5,
        0xc35a5c3495c3375c3255c3145c3025c2f15c2e05c2cf5c2bd5c2ac5c29b5c28b,
        0x5c27a5c2695c2585c2485c2375c2275c2175c2075c1f65c1e65c1d65c1c65c1b,
        0x75c1a75c1975c1885c1785c1695c1595c14a5c13b5c12c5c11d5c10e5c0ff5c0,
        0xf05c0e25c0d35c0c55c0b65c0a85c09a5c08b5c07d5c06f5c0615c0545c0465c,
        0x0385c02b5c01d5c0105c0025bff55bfe85bfdb5bfce5bfc15bfb45bfa75bf9a5,
        0xbf8e5bf815bf755bf685bf5c5bf505bf445bf385bf2c5bf205bf145bf085befd,
        0x5bef15bee65beda5becf5bec45beb95beae5bea35be985be8d5be835be785be6,
        0xd5be635be595be4e5be445be3a5be305be265be1c5be135be095bdff5bdf65bd,
        0xec5bde35bdda5bdd15bdc85bdbf5bdb65bdad5bda45bd9b5bd935bd8a5bd825b,
        0xd7a5bd725bd695bd615bd595bd525bd4a5bd425bd3a5bd335bd2c5bd245bd1d5,
        0xbd165bd0f5bd085bd015bcfa5bcf35bced5bce65bce05bcd95bcd35bccd5bcc7,
        0x5bcc15bcbb5bcb55bcaf5bcaa5bca45bc9f5bc995bc945bc8f5bc8a5bc855bc8,
        0x05bc7b5bc765bc715bc6d5bc685bc645bc605bc5b5bc575bc535bc4f5bc4c5bc,
        0x485bc445bc415bc3d5bc3a5bc375bc335bc305bc2d5bc2a5bc285bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 148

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
        checkHeight grid (reachTick 79 148) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 148 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 148 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 148 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P148
