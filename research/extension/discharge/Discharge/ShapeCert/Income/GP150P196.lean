import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ffc78fef78fda78fbd78f9778f6a78f3478ef778eb378e6678e1378db,
        0x978d5978cf178c8478c1178b9878b1a78a9778a0f78982788f27885d787c5787,
        0x297868a785e8785437849c783f27834678299781ea781397808777fd477f2077,
        0xe6a77db577cfe77c4777b9077ad877a2077968778b1777f9777417768a775d37,
        0x751d77467773b1772fc7724877194770e17702f76f7d76ecc76e1c76d6d76cbf,
        0x76c1176b6576ab976a0e76964768bc768147676d766c7766227657e764db7643,
        0x976398762f876259761bb7611e7608275fe775f4c75eb375e1b75d8475cee75c,
        0x5975bc575b3175a9f75a0d7597d758ed7585f757d175744756b87562d755a375,
        0x51a754927540a75384752fe75279751f575172750ef7506e74fed74f6d74eee7,
        0x4e7074df274d7574cf974c7e74c0374b8a74b1174a9874a21749aa74934748be,
        0x7484a747d674762746ef7467d7460c7459b7452b744bc7444d743df743727430,
        0x5742997422d741c274158740ee740857401c73fb473f4c73ee673e7f73e1973d,
        0xb473d4f73ceb73c8873c2573bc273b6073afe73a9d73a3d739dd7397e7391f73,
        0x8c07386273804737a77374b736ef7369373638735dd7358373529734d0734777,
        0x341e733c67336f73317732c17326a73214731bf7316a73115730c17306d73019,
        0x72fc672f7372f2172ecf72e7d72e2c72ddb72d8b72d3b72ceb72c9c72c4d72bf,
        0xe72bb072b6272b1472ac772a7a72a2d729e1729957294a728ff728b472869728,
        0x1f727d57278b72742726f9726b07266872620725d8725917254972503724bc72,
        0x47672430723ea723a57235f7231b722d6722927224e7220a721c772183721407,
        0x20fe720bb720797203771ff671fb571f7371f3371ef271eb271e7271e3271df2,
        0x71db371d7471d3571cf671cb871c7a71c3c71bfe71bc171b8471b4771b0a71ac,
        0xe71a9171a5571a19719de719a2719677192c718f1718b77187d7184371809717,
        0xcf717967175c71723716ea716b2716797164171609715d171599715627152b71,
        0x4f4714bd714867145071419713e3713ad71378713427130d712d7712a27126e7,
        0x123971205711d07119c711687113471101710ce7109a71067710347100270fcf,
        0x70f9d70f6a70f3870f0770ed570ea370e7270e4170e1070ddf70dae70d7d70d4,
        0xd70d1d70ced70cbd70c8d70c5d70c2e70bfe70bcf70ba070b7170b4270b1470a,
        0xe570ab770a8970a5b70a2d709ff709d2709a4709777094a7091d708f0708c370,
        0x8977086a7083e70812707e6707ba7078e70763707377070c706e1706b57068a7,
        0x0660706357060a705e0705b67058b70561705377050e704e4704ba7049170468,
        0x7043f70416703ed703c47039b703737034a70322702fa702d1702aa702827025,
        0xa702327020b701e3701bc701957016e7014770120700fa700d3700ad70086700,
        0x607003a700146ffee6ffc86ffa26ff7d6ff576ff326ff0d6fee86fec36fe9e6f,
        0xe796fe546fe2f6fe0b6fde66fdc26fd9e6fd7a6fd566fd326fd0e6fceb6fcc76,
        0xfca36fc806fc5d6fc3a6fc176fbf46fbd16fbae6fb8b6fb696fb466fb246fb01,
        0x6fadf6fabd6fa9b6fa796fa576fa366fa146f9f26f9d16f9b06f98e6f96d6f94,
        0xc6f92b6f90a6f8e96f8c96f8a86f8886f8676f8476f8276f8066f7e66f7c66f7,
        0xa66f7876f7676f7476f7286f7086f6e96f6ca6f6aa6f68b6f66c6f64d6f62e6f,
        0x6106f5f16f5d26f5b46f5956f5776f5596f53b6f51d6f4fe6f4e16f4c36f4a56,
        0xf4876f46a6f44c6f42f6f4116f3f46f3d76f3ba6f39d6f3806f3636f3466f329,
        0x6f30d6f2f06f2d36f2b76f29b6f27e6f2626f2466f22a6f20e6f1f26f1d66f1b,
        0xb6f19f6f1846f1686f14d6f1316f1166f0fb6f0e06f0c56f0aa6f08f6f0746f0,
        0x596f03e6f0246f0096efef6efd46efba6efa06ef866ef6c6ef516ef386ef1e6e,
        0xf046eeea6eed06eeb76ee9d6ee846ee6a6ee516ee386ee1f6ee056edec6edd36,
        0xedba6eda26ed896ed706ed586ed3f6ed266ed0e6ecf66ecdd6ecc56ecad6ec95,
        0x6ec7d6ec656ec4d6ec356ec1d6ec066ebee6ebd66ebbf6eba76eb906eb796eb6,
        0x16eb4a6eb336eb1c6eb056eaee6ead76eac06eaaa6ea936ea7c6ea666ea4f6ea,
        0x396ea236ea0c6e9f66e9e06e9ca6e9b46e99e6e9886e9726e95c6e9476e9316e,
        0x91b6e9066e8f06e8db6e8c56e8b06e89b6e8866e8716e85b6e8466e8326e81d6,
        0xe8086e7f36e7de6e7ca6e7b56e7a16e78c6e7786e7636e74f6e73b6e7276e713,
        0x6e6ff6e6eb6e6d76e6c36e6af6e69b6e6876e6746e6606e64d6e6396e6266e61,
        0x26e5ff6e5ec6e5d96e5c66e5b26e59f6e58d6e57a6e5676e5546e5416e52f6e5,
        0x1c6e5096e4f76e4e46e4d26e4c06e4ad6e49b6e4896e4776e4656e4536e4416e,
        0x42f6e41d6e40b6e3fa6e3e86e3d66e3c56e3b36e3a26e3906e37f6e36e6e35c6,
        0xe34b6e33a6e3296e3186e3076e2f66e2e56e2d56e2c46e2b36e2a26e2926e281,
        0x6e2716e2606e2506e2406e22f6e21f6e20f6e1ff6e1ef6e1df6e1cf6e1bf6e1a,
        0xf6e19f6e1906e1806e1706e1616e1516e1426e1326e1236e1136e1046e0f56e0,
        0xe66e0d76e0c86e0b96e0aa6e09b6e08c6e07d6e06e6e0606e0516e0426e0346e,
        0x0256e0176e0086dffa6dfec6dfde6dfcf6dfc16dfb36dfa56df976df896df7b6,
        0xdf6d6df606df526df446df376df296df1b6df0e6df016def36dee66ded96decb,
        0x6debe6deb16dea46de976de8a6de7d6de706de636de566de4a6de3d6de306de2,
        0x46de176de0b6ddfe6ddf26dde66ddd96ddcd6ddc16ddb56dda96dd9d6dd916dd,
        0x856dd796dd6d6dd616dd566dd4a6dd3e6dd336dd276dd1c6dd106dd056dcfa6d,
        0xcee6dce36dcd86dccd6dcc26dcb76dcac6dca16dc966dc8b6dc806dc756dc6b6,
        0xdc606dc556dc4b6dc406dc366dc2b6dc216dc176dc0d6dc026dbf86dbee6dbe4,
        0x6dbda6dbd06dbc66dbbc6dbb26dba96db9f6db956db8c6db826db796db6f6db6,
        0x66db5c6db536db4a6db416db376db2e6db256db1c6db136db0a6db016daf96da,
        0xf06dae76dade6dad66dacd6dac56dabc6dab46daab6daa36da9b6da936da8a6d,
        0xa826da7a6da726da6a6da626da5a6da526da4b6da436da3b6da346da2c6da246,
        0xda1d6da156da0e6da076d9ff6d9f86d9f16d9ea6d9e36d9dc6d9d56d9ce6d9c7,
        0x6d9c06d9b96d9b26d9ac6d9a56d99f6d9986d9916d98b6d9856d97e6d9786d97,
        0x26d96c6d9656d95f6d9596d9536d94d6d9476d9426d93c6d9366d9306d92b6d9,
        0x256d9206d91a6d9156d90f6d90a6d9056d8ff6d8fa6d8f56d8f06d8eb6d8e66d,
        0x8e16d8dc6d8d76d8d36d8ce6d8c96d8c56d8c06d8bc6d8b76d8b36d8ae6d8aa6,
        0xd8a66d8a26d89e6d8996d8956d8916d88d6d88a6d8866d8826d87e6d87b6d877,
        0x6d8736d8706d86c6d8696d8666d8626d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8416d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2b6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffe78ff578fe578fcb78faa78f8078f4f78f1678ed578e8c78e3d78de678d8,
        0x978d2578cba78c4a78bd478b5978ad878a52789c87893a788a77881178776786,
        0xd97863878595784ef784467839c782ef7824178191780e07802d77f7977ec577,
        0xe0f77d5977ca277beb77b3377a7c779c47790c778547779d776e57762e775787,
        0x74c17740c77356772a2771ed7713a7708776fd576f2476e7476dc476d1576c67,
        0x76bba76b0e76a63769b97691076867767c07671976674765d07652c7648a763e,
        0x876347762a8762097616c760cf7603475f9975f0075e6775dcf75d3975ca375c,
        0x0e75b7b75ae875a56759c575935758a6758187578a756fe75673755e87555f75,
        0x4d67544e753c775341752bb75237751b375130750ae7502d74fad74f2d74eaf7,
        0x4e3174db374d3774cbb74c4074bc674b4d74ad474a5c749e57496f748f974884,
        0x7480f7479c74729746b674645745d474563744f47448474416743a87433b742c,
        0xf74263741f77418d74123740b97405073fe873f8073f1973eb273e4c73de773d,
        0x8273d1d73cb973c5673bf373b9173b2f73ace73a6d73a0d739ad7394e738ef73,
        0x89173833737d6737797371d736c1736657360a735b073556734fc734a37344a7,
        0x33f27339a73343732ec732957323f731e9731947313f730eb730977304372ff0,
        0x72f9d72f4a72ef872ea672e5572e0472db372d6372d1372cc372c7472c2572bd,
        0x772b8972b3b72aee72aa072a5472a07729bb7296f72924728d97288e72844727,
        0xfa727b0727677271d726d57268c72644725fc725b47256d72526724df7249972,
        0x4537240d723c7723827233d722f8722b4722707222c721e8721a5721627211f7,
        0x20dd7209a720587201771fd571f9471f5371f1271ed271e9271e5271e1271dd3,
        0x71d9371d5471d1671cd771c9971c5b71c1d71be071ba271b6571b2871aec71aa,
        0xf71a7371a37719fc719c0719857194a7190f718d47189a7186071826717ec717,
        0xb2717797174071707716ce716957165d71625715ed715b57157e715467150f71,
        0x4d8714a17146b71434713fe713c8713927135d71327712f2712bd71288712537,
        0x121f711ea711b6711827114e7111b710e7710b4710817104e7101b70fe870fb6,
        0x70f8470f5170f1f70eee70ebc70e8b70e5970e2870df770dc670d9670d6570d3,
        0x570d0570cd570ca570c7570c4570c1670be770bb870b8970b5a70b2b70afd70a,
        0xce70aa070a7270a4470a16709e9709bb7098e709617093370907708da708ad70,
        0x8817085470828707fc707d0707a4707787074d70721706f6706cb706a0706757,
        0x064a70620705f5705cb705a1705767054c70523704f9704cf704a67047c70453,
        0x7042a70401703d8703af703877035e703367030e702e5702bd702967026e7024,
        0x67021f701f7701d0701a9701817015b701347010d700e6700c07009970073700,
        0x4d70027700016ffdb6ffb56ff906ff6a6ff456ff1f6fefa6fed56feb06fe8b6f,
        0xe666fe426fe1d6fdf96fdd46fdb06fd8c6fd686fd446fd206fcfc6fcd96fcb56,
        0xfc926fc6e6fc4b6fc286fc056fbe26fbbf6fb9d6fb7a6fb576fb356fb136faf0,
        0x6face6faac6fa8a6fa686fa466fa256fa036f9e26f9c06f99f6f97e6f95d6f93,
        0xc6f91b6f8fa6f8d96f8b86f8986f8776f8576f8376f8166f7f66f7d66f7b66f7,
        0x976f7776f7576f7376f7186f6f96f6d96f6ba6f69b6f67c6f65d6f63e6f61f6f,
        0x6006f5e26f5c36f5a56f5866f5686f54a6f52c6f50d6f4f06f4d26f4b46f4966,
        0xf4786f45b6f43d6f4206f4036f3e56f3c86f3ab6f38e6f3716f3546f3386f31b,
        0x6f2fe6f2e26f2c56f2a96f28d6f2706f2546f2386f21c6f2006f1e46f1c96f1a,
        0xd6f1916f1766f15a6f13f6f1246f1086f0ed6f0d26f0b76f09c6f0816f0666f0,
        0x4c6f0316f0176effc6efe26efc76efad6ef936ef796ef5f6ef456ef2b6ef116e,
        0xef76eedd6eec46eeaa6ee906ee776ee5e6ee446ee2b6ee126edf96ede06edc76,
        0xedae6ed956ed7c6ed646ed4b6ed336ed1a6ed026ece96ecd16ecb96eca16ec89,
        0x6ec716ec596ec416ec296ec116ebfa6ebe26ebcb6ebb36eb9c6eb846eb6d6eb5,
        0x66eb3f6eb286eb116eafa6eae36eacc6eab56ea9e6ea886ea716ea5b6ea446ea,
        0x2e6ea176ea016e9eb6e9d56e9bf6e9a96e9936e97d6e9676e9516e93c6e9266e,
        0x9106e8fb6e8e56e8d06e8bb6e8a56e8906e87b6e8666e8516e83c6e8276e8126,
        0xe7fd6e7e96e7d46e7bf6e7ab6e7966e7826e76e6e7596e7456e7316e71d6e709,
        0x6e6f56e6e16e6cd6e6b96e6a56e6916e67e6e66a6e6566e6436e62f6e61c6e60,
        0x96e5f56e5e26e5cf6e5bc6e5a96e5966e5836e5706e55d6e54b6e5386e5256e5,
        0x136e5006e4ee6e4db6e4c96e4b76e4a46e4926e4806e46e6e45c6e44a6e4386e,
        0x4266e4146e4026e3f16e3df6e3ce6e3bc6e3ab6e3996e3886e3766e3656e3546,
        0xe3436e3326e3216e3106e2ff6e2ee6e2dd6e2cc6e2bb6e2ab6e29a6e28a6e279,
        0x6e2696e2586e2486e2386e2276e2176e2076e1f76e1e76e1d76e1c76e1b76e1a,
        0x76e1976e1886e1786e1686e1596e1496e13a6e12a6e11b6e10c6e0fd6e0ed6e0,
        0xde6e0cf6e0c06e0b16e0a26e0936e0846e0766e0676e0586e04a6e03b6e02d6e,
        0x01e6e0106e0016dff36dfe56dfd66dfc86dfba6dfac6df9e6df906df826df746,
        0xdf666df596df4b6df3d6df306df226df156df076defa6deec6dedf6ded26dec5,
        0x6deb86deaa6de9d6de906de836de776de6a6de5d6de506de436de376de2a6de1,
        0xe6de116de056ddf86ddec6dde06ddd36ddc76ddbb6ddaf6dda36dd976dd8b6dd,
        0x7f6dd736dd676dd5b6dd506dd446dd386dd2d6dd216dd166dd0b6dcff6dcf46d,
        0xce96dcdd6dcd26dcc76dcbc6dcb16dca66dc9b6dc906dc856dc7b6dc706dc656,
        0xdc5b6dc506dc466dc3b6dc316dc266dc1c6dc126dc076dbfd6dbf36dbe96dbdf,
        0x6dbd56dbcb6dbc16dbb76dbae6dba46db9a6db916db876db7d6db746db6a6db6,
        0x16db586db4e6db456db3c6db336db2a6db216db186db0f6db066dafd6daf46da,
        0xeb6dae36dada6dad16dac96dac06dab86dab06daa76da9f6da976da8e6da866d,
        0xa7e6da766da6e6da666da5e6da566da4f6da476da3f6da376da306da286da216,
        0xda196da126da0a6da036d9fc6d9f56d9ed6d9e66d9df6d9d86d9d16d9ca6d9c3,
        0x6d9bd6d9b66d9af6d9a86d9a26d99b6d9956d98e6d9886d9816d97b6d9756d96,
        0xf6d9696d9626d95c6d9566d9506d94a6d9456d93f6d9396d9336d92e6d9286d9,
        0x226d91d6d9176d9126d90d6d9076d9026d8fd6d8f86d8f36d8ee6d8e96d8e46d,
        0x8df6d8da6d8d56d8d06d8cc6d8c76d8c26d8be6d8b96d8b56d8b16d8ac6d8a86,
        0xd8a46d8a06d89b6d8976d8936d88f6d88b6d8886d8846d8806d87c6d8796d875,
        0x6d8726d86e6d86b6d8676d8646d8616d85d6d85a6d8576d8546d8516d84e6d84,
        0xb6d8486d8466d8436d8406d83d6d83b6d8386d8366d8336d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81c6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 196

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
        checkHeight grid (reachTick 150 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 196 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 196 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 196 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 196 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P196
