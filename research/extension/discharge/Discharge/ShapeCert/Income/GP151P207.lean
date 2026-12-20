import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbf17bbc37bb777bb0e7ba8a7b9ed7b9347b8677b7847b68e7b5877b47,
        0x17b34e7b21f7b0e57afa47ae5b7ad0e7abbc7aa667a90f7a7b77a65d7a5037a3,
        0xaa7a2537a0fc79fa879e5579d0579bb979a6f79928797e5796a4795687942f79,
        0x2f9791c87909978f6e78e4778d2478c0478ae7789ce788b9787a7786987858d7,
        0x8485783807827f781807808577f8c77e9777da477cb577bc877ade779f777912,
        0x7783077751776747759a774c2773ec77319772487717a770ae76fe376f1b76e5,
        0x576d9176ccf76c0f76b5176a95769db769237686c767b87670576653765a4764,
        0xf6764497639f762f67624e761a8761037606075fbe75f1e75e7f75de275d4675,
        0xcab75c1275b7975ae375a4d759b875925758937580275773756e475657755ca7,
        0x553f754b57542c753a47531d75297752127518e7510b750897500874f8774f08,
        0x74e8a74e0c74d9074d1474c9974c1f74ba674b2e74ab674a3f749c974954748e,
        0x07486c747f97478774716746a574635745c674558744ea7447d74410743a5743,
        0x3a742cf74265741fc741947412c740c47405e73ff873f9273f2d73ec973e6573,
        0xe0273da073d3e73cdc73c7b73c1b73bbb73b5c73afd73a9f73a41739e4739877,
        0x392b738cf7387473819737bf737657370c736b37365a73602735ab73554734fd,
        0x734a773451733fc733a773353732ff732ab7325873205731b3731617310f730b,
        0xe7306d7301d72fcd72f7d72f2e72edf72e9172e4372df572da772d5a72d0e72c,
        0xc172c7572c2a72bde72b9372b4972aff72ab572a6b72a22729d9729907294872,
        0x900728b87287172829727e37279c7275672710726cb7268572640725fc725b77,
        0x25737252f724ec724a97246672423723e07239e7235c7231b722d97229872257,
        0x72217721d7721977215772117720d8720997205a7201c71fdd71f9f71f6171f2,
        0x471ee771ea971e6d71e3071df471db771d7b71d4071d0471cc971c8e71c5371c,
        0x1971bde71ba471b6a71b3071af771abe71a8571a4c71a13719db719a27196a71,
        0x932718fb718c37188c718557181e717e8717b17177b717457170f716d9716a47,
        0x166e7163971604715d07159b7156771532714fe714cb714977146371430713fd,
        0x713ca71397713657133271300712ce7129c7126a7123971207711d6711a57117,
        0x47114371113710e2710b271082710527102270ff270fc370f9370f6470f3570f,
        0x0670ed870ea970e7b70e4c70e1e70df070dc270d9570d6770d3a70d0c70cdf70,
        0xcb270c8670c5970c2c70c0070bd470ba870b7c70b5070b2470af970acd70aa27,
        0x0a7770a4c70a21709f6709cb709a1709777094c70922708f8708ce708a57087b,
        0x7085270828707ff707d6707ad707847075c707337070a706e2706ba706927066,
        0xa706427061a705f3705cb705a47057c705557052e70507704e1704ba70493704,
        0x6d7044670420703fa703d4703ae70388703637033d70318702f2702cd702a870,
        0x2837025e7023970215701f0701cc701a7701837015f7013b70117700f3700cf7,
        0x00ab7008870064700417001e6fffb6ffd86ffb56ff926ff6f6ff4c6ff2a6ff08,
        0x6fee56fec36fea16fe7f6fe5d6fe3b6fe196fdf76fdd66fdb46fd936fd726fd5,
        0x16fd2f6fd0e6fced6fccd6fcac6fc8b6fc6b6fc4a6fc2a6fc0a6fbe96fbc96fb,
        0xa96fb896fb6a6fb4a6fb2a6fb0b6faeb6facc6faad6fa8d6fa6e6fa4f6fa306f,
        0xa116f9f36f9d46f9b56f9976f9786f95a6f93c6f91d6f8ff6f8e16f8c36f8a66,
        0xf8886f86a6f84d6f82f6f8126f7f46f7d76f7ba6f79d6f7806f7636f7466f729,
        0x6f70c6f6f06f6d36f6b76f69a6f67e6f6626f6456f6296f60d6f5f16f5d56f5b,
        0xa6f59e6f5826f5676f54b6f5306f5156f4f96f4de6f4c36f4a86f48d6f4726f4,
        0x576f43d6f4226f4076f3ed6f3d26f3b86f39e6f3846f3696f34f6f3356f31b6f,
        0x3026f2e86f2ce6f2b46f29b6f2816f2686f24f6f2356f21c6f2036f1ea6f1d16,
        0xf1b86f19f6f1866f16d6f1556f13c6f1246f10b6f0f36f0da6f0c26f0aa6f092,
        0x6f07a6f0626f04a6f0326f01a6f0026efeb6efd36efbc6efa46ef8d6ef756ef5,
        0xe6ef476ef306ef196ef026eeeb6eed46eebd6eea66ee906ee796ee626ee4c6ee,
        0x356ee1f6ee096edf36eddc6edc66edb06ed9a6ed846ed6e6ed596ed436ed2d6e,
        0xd186ed026eced6ecd76ecc26ecac6ec976ec826ec6d6ec586ec436ec2e6ec196,
        0xec046ebef6ebdb6ebc66ebb16eb9d6eb886eb746eb606eb4b6eb376eb236eb0f,
        0x6eafb6eae76ead36eabf6eaab6ea976ea846ea706ea5c6ea496ea356ea226ea0,
        0xf6e9fb6e9e86e9d56e9c26e9af6e99c6e9896e9766e9636e9506e93d6e92b6e9,
        0x186e9066e8f36e8e16e8ce6e8bc6e8aa6e8976e8856e8736e8616e84f6e83d6e,
        0x82b6e8196e8086e7f66e7e46e7d36e7c16e7b06e79e6e78d6e77b6e76a6e7596,
        0xe7486e7376e7266e7156e7046e6f36e6e26e6d16e6c06e6b06e69f6e68e6e67e,
        0x6e66d6e65d6e64d6e63c6e62c6e61c6e60c6e5fc6e5eb6e5db6e5cc6e5bc6e5a,
        0xc6e59c6e58c6e57d6e56d6e55d6e54e6e53e6e52f6e5206e5106e5016e4f26e4,
        0xe36e4d46e4c46e4b56e4a76e4986e4896e47a6e46b6e45d6e44e6e43f6e4316e,
        0x4226e4146e4056e3f76e3e96e3db6e3cc6e3be6e3b06e3a26e3946e3866e3786,
        0xe36b6e35d6e34f6e3416e3346e3266e3196e30b6e2fe6e2f06e2e36e2d66e2c9,
        0x6e2bb6e2ae6e2a16e2946e2876e27a6e26e6e2616e2546e2476e23b6e22e6e22,
        0x16e2156e2086e1fc6e1f06e1e36e1d76e1cb6e1bf6e1b36e1a66e19a6e18e6e1,
        0x836e1776e16b6e15f6e1536e1486e13c6e1316e1256e11a6e10e6e1036e0f76e,
        0x0ec6e0e16e0d66e0cb6e0c06e0b56e0aa6e09f6e0946e0896e07e6e0736e0696,
        0xe05e6e0546e0496e03e6e0346e02a6e01f6e0156e00b6e0016dff66dfec6dfe2,
        0x6dfd86dfce6dfc56dfbb6dfb16dfa76df9d6df946df8a6df816df776df6e6df6,
        0x46df5b6df526df486df3f6df366df2d6df246df1b6df126df096df006def76de,
        0xee6dee66dedd6ded56decc6dec36debb6deb36deaa6dea26de9a6de916de896d,
        0xe816de796de716de696de616de596de516de4a6de426de3a6de336de2b6de236,
        0xde1c6de156de0d6de066ddff6ddf76ddf06dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddbf6ddb86ddb26ddab6dda46dd9e6dd976dd916dd8a6dd846dd7e6dd776dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3b6dd366dd306dd2a6dd,
        0x256dd1f6dd1a6dd146dd0f6dd0a6dd046dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd26dcce6dcc96dcc46dcc06dcbb6dcb76dcb26dcae6dcaa6,
        0xdca66dca16dc9d6dc996dc956dc916dc8d6dc896dc856dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc596dc556dc526dc4f6dc4,
        0xc6dc4a6dc476dc446dc416dc3f6dc3c6dc396dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbf87bbda7bb9d7bb437bacc7ba3b7b9907b8cd7b7f57b7087b6097b4fb7b3d,
        0xe7b2b57b1807b0437aefe7adb37ac647ab107a9b97a8617a7087a5ae7a4557a2,
        0xfc7a1a57a05079efd79dab79c5d79b12799ca798857974379605794ca7939379,
        0x25f7912f7900378ed978db478c9378b7478a5a789437882f7871f78611785087,
        0x8401782fe781fe781017800777f1177e1d77d2c77c3e77b5277a6a77984778a1,
        0x777c0776e2776067752d7745777382772b0771e1771137704876f7f76eb876df,
        0x376d3076c6f76bb076af376a387697f768c7768117675e766ab765fb7654c764,
        0x9f763f47634a762a1761fa76155760b17600f75f6e75ecf75e3075d9475cf875,
        0xc5e75bc575b2e75a9775a027596f758dc7584b757ba7572b7569d75610755857,
        0x54fa75470753e875360752da75254751d07514c750ca7504874fc774f4874ec9,
        0x74e4b74dce74d5274cd674c5c74be274b6a74af274a7b74a047498f7491a748a,
        0x674833747c07474f746de7466d745fe7458f74521744b374446743da7436f743,
        0x047429a74231741c87415f740f8740917402b73fc573f6073efb73e9773e3473,
        0xdd173d6e73d0d73cac73c4b73beb73b8b73b2c73ace73a7073a12739b5739597,
        0x38fd738a173846737ec7379273738736df736877362e735d77357f73529734d2,
        0x7347c73427733d27337d73329732d5732827322f731dc7318a73138730e77309,
        0x67304572ff572fa572f5672f0772eb872e6a72e1c72dce72d8172d3472ce772c,
        0x9b72c4f72c0472bb972b6e72b2472ad972a9072a46729fd729b47296c7292472,
        0x8dc728947284d72806727bf7277972733726ed726a8726637261e725d9725957,
        0x25517250e724ca724877244472402723bf7237d7233c722fa722b97227872237,
        0x721f7721b77217772137720f8720b8720797203b71ffc71fbe71f8071f4371f0,
        0x571ec871e8b71e4e71e1271dd571d9971d5e71d2271ce771cab71c7171c3671b,
        0xfb71bc171b8771b4d71b1471ada71aa171a6871a2f719f7719be719867194e71,
        0x917718df718a8718717183a71803717cc71796717607172a716f4716be716897,
        0x16547161f715ea715b5715817154d71518714e4714b17147d7144a71417713e4,
        0x713b17137e7134b71319712e7712b5712837125171220711ef711bd7118c7115,
        0xb7112b710fa710ca7109a7106a7103a7100a70fda70fab70f7c70f4d70f1e70e,
        0xef70ec070e9270e6370e3570e0770dd970dab70d7e70d5070d2370cf670cc970,
        0xc9c70c6f70c4370c1670bea70bbe70b9270b6670b3a70b0e70ae370ab770a8c7,
        0x0a6170a3670a0b709e1709b67098c70961709377090d708e3708ba7089070866,
        0x7083d70814707eb707c27079970770707477071f706f6706ce706a67067e7065,
        0x67062e70606705df705b77059070569705427051b704f4704cd704a770480704,
        0x5a704337040d703e7703c17039b70376703507032a70305702e0702bb7029570,
        0x2717024c7022770202701de701b970195701717014d7012970105700e1700bd7,
        0x009a70076700537002f7000c6ffe96ffc66ffa36ff816ff5e6ff3b6ff196fef6,
        0x6fed46feb26fe906fe6e6fe4c6fe2a6fe086fde76fdc56fda46fd826fd616fd4,
        0x06fd1f6fcfe6fcdd6fcbc6fc9c6fc7b6fc5b6fc3a6fc1a6fbfa6fbd96fbb96fb,
        0x996fb7a6fb5a6fb3a6fb1a6fafb6fadb6fabc6fa9d6fa7e6fa5f6fa406fa216f,
        0xa026f9e36f9c56f9a66f9876f9696f94b6f92d6f90e6f8f06f8d26f8b46f8976,
        0xf8796f85b6f83e6f8206f8036f7e66f7c86f7ab6f78e6f7716f7546f7376f71b,
        0x6f6fe6f6e16f6c56f6a86f68c6f6706f6536f6376f61b6f5ff6f5e36f5c86f5a,
        0xc6f5906f5756f5596f53e6f5226f5076f4ec6f4d16f4b66f49b6f4806f4656f4,
        0x4a6f42f6f4156f3fa6f3e06f3c56f3ab6f3916f3766f35c6f3426f3286f30e6f,
        0x2f56f2db6f2c16f2a86f28e6f2756f25b6f2426f2296f20f6f1f66f1dd6f1c46,
        0xf1ab6f1926f17a6f1616f1486f1306f1176f0ff6f0e76f0ce6f0b66f09e6f086,
        0x6f06e6f0566f03e6f0266f00e6eff76efdf6efc76efb06ef986ef816ef6a6ef5,
        0x36ef3b6ef246ef0d6eef66eedf6eec86eeb26ee9b6ee846ee6e6ee576ee416ee,
        0x2a6ee146edfe6ede76edd16edbb6eda56ed8f6ed796ed646ed4e6ed386ed226e,
        0xd0d6ecf76ece26eccc6ecb76eca26ec8d6ec776ec626ec4d6ec386ec236ec0e6,
        0xebfa6ebe56ebd06ebbc6eba76eb936eb7e6eb6a6eb556eb416eb2d6eb196eb05,
        0x6eaf16eadd6eac96eab56eaa16ea8d6ea7a6ea666ea536ea3f6ea2c6ea186ea0,
        0x56e9f26e9df6e9cb6e9b86e9a56e9926e97f6e96c6e95a6e9476e9346e9226e9,
        0x0f6e8fc6e8ea6e8d76e8c56e8b36e8a16e88e6e87c6e86a6e8586e8466e8346e,
        0x8226e8116e7ff6e7ed6e7db6e7ca6e7b86e7a76e7956e7846e7736e7626e7506,
        0xe73f6e72e6e71d6e70c6e6fb6e6ea6e6d96e6c96e6b86e6a76e6976e6866e676,
        0x6e6656e6556e6446e6346e6246e6146e6046e5f36e5e36e5d36e5c46e5b46e5a,
        0x46e5946e5846e5756e5656e5566e5466e5376e5276e5186e5096e4f96e4ea6e4,
        0xdb6e4cc6e4bd6e4ae6e49f6e4906e4816e4736e4646e4556e4476e4386e42a6e,
        0x41b6e40d6e3fe6e3f06e3e26e3d46e3c56e3b76e3a96e39b6e38d6e37f6e3716,
        0xe3646e3566e3486e33b6e32d6e31f6e3126e3056e2f76e2ea6e2dc6e2cf6e2c2,
        0x6e2b56e2a86e29b6e28e6e2816e2746e2676e25a6e24e6e2416e2346e2286e21,
        0xb6e20f6e2026e1f66e1e96e1dd6e1d16e1c56e1b96e1ad6e1a06e1946e1896e1,
        0x7d6e1716e1656e1596e14e6e1426e1366e12b6e11f6e1146e1086e0fd6e0f26e,
        0x0e76e0db6e0d06e0c56e0ba6e0af6e0a46e0996e08e6e0846e0796e06e6e0636,
        0xe0596e04e6e0446e0396e02f6e0246e01a6e0106e0066dffc6dff16dfe76dfdd,
        0x6dfd36dfc96dfc06dfb66dfac6dfa26df996df8f6df856df7c6df726df696df6,
        0x06df566df4d6df446df3b6df316df286df1f6df166df0d6df056defc6def36de,
        0xea6dee16ded96ded06dec86debf6deb76deae6dea66de9e6de956de8d6de856d,
        0xe7d6de756de6d6de656de5d6de556de4d6de466de3e6de366de2f6de276de206,
        0xde186de116de096de026ddfb6ddf46dded6dde56ddde6ddd76ddd06ddc96ddc3,
        0x6ddbc6ddb56ddae6dda86dda16dd9b6dd946dd8e6dd876dd816dd7a6dd746dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd386dd336dd2d6dd276dd,
        0x226dd1c6dd176dd126dd0c6dd076dd026dcfc6dcf76dcf26dced6dce86dce36d,
        0xcde6dcd96dcd56dcd06dccb6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca36dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc846dc806dc7c6dc786dc75,
        0x6dc716dc6e6dc6a6dc676dc646dc606dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 207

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
        checkHeight grid (reachTick 151 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 207 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 207 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 207 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 207 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P207
