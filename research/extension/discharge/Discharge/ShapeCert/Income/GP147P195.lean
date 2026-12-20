import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bfb78bec78bd378bb078b8378b4e78b0e78ac578a7478a1a789b87894,
        0xe788dc78863787e37875d786d07863d785a57850878465783bf7831478266781,
        0xb3780fe7804677f8b77ecd77e0e77d4d77c8a77bc577b0077a3977971778a977,
        0x7e0777177764d77583774ba773f0773277725e77195770cd7700576f3e76e787,
        0x6db276ced76c2976b6676aa4769e27692276863767a4766e77662b76570764b6,
        0x763fe7634676290761da761267607375fc275f1175e6175db375d0675c5a75bb,
        0x075b0675a5e759b7759117586c757c87572575684755e375544754a675409753,
        0x6d752d275239751a0751087507274fdc74f4874eb474e2274d9074d0074c7074,
        0xbe274b5474ac874a3c749b1749277489f74817747907470974684746007457c7,
        0x44fa74478743f774376742f774279741fb7417e74102740867400c73f9273f19,
        0x73ea073e2973db273d3c73cc673c5273bde73b6a73af873a8673a14739a47393,
        0x4738c573856737e87377b7370e736a273636735cb73561734f77348e73426733,
        0xbe73356732f07328973224731bf7315a730f6730937303072fcd72f6b72f0a72,
        0xea972e4972de972d8a72d2b72ccc72c6e72c1172bb472b5872afc72aa072a457,
        0x29eb7299072937728dd728857282c727d47277d72726726cf7267972623725cd,
        0x7257872524724d07247c72428723d57238372330722df7228d7223c721eb7219,
        0xb7214b720fb720ac7205d7200e71fc071f7271f2571ed771e8a71e3e71df271d,
        0xa671d5a71d0f71cc471c7a71c3071be671b9c71b5371b0a71ac171a7971a3171,
        0x9e9719a27195a71914718cd7188771841717fb717b6717707172c716e7716a37,
        0x165f7161b715d871594715517150f714cc7148a7144871407713c57138471343,
        0x71303712c2712827124271203711c3711847114571107710c87108a7104c7100,
        0xf70fd170f9470f5770f1a70ede70ea170e6570e2970ded70db270d7770d3c70d,
        0x0170cc670c8c70c5270c1870bde70ba570b6b70b3270af970ac070a8870a5070,
        0xa17709df709a8709707093970902708cb708947085d70827707f1707bb707857,
        0x074f7071a706e5706af7067b7064670611705dd705a970575705417050d704da,
        0x704a670473704407040d703db703a8703767034470312702e0702ae7027d7024,
        0xb7021a701e9701b8701877015770126700f6700c6700967006670037700076ff,
        0xd86ffa96ff7a6ff4b6ff1c6feee6febf6fe916fe636fe356fe076fdd96fdac6f,
        0xd7e6fd516fd246fcf76fcca6fc9d6fc716fc446fc186fbec6fbc06fb946fb686,
        0xfb3d6fb116fae66faba6fa8f6fa646fa3a6fa0f6f9e46f9ba6f9906f9656f93b,
        0x6f9116f8e86f8be6f8946f86b6f8416f8186f7ef6f7c66f79d6f7756f74c6f72,
        0x46f6fb6f6d36f6ab6f6836f65b6f6336f60c6f5e46f5bd6f5966f56e6f5476f5,
        0x206f4f96f4d36f4ac6f4866f45f6f4396f4136f3ed6f3c76f3a16f37b6f3566f,
        0x3306f30b6f2e56f2c06f29b6f2766f2516f22d6f2086f1e36f1bf6f19b6f1766,
        0xf1526f12e6f10a6f0e66f0c36f09f6f07b6f0586f0356f0116efee6efcb6efa8,
        0x6ef856ef636ef406ef1e6eefb6eed96eeb76ee946ee726ee506ee2e6ee0d6ede,
        0xb6edc96eda86ed866ed656ed446ed236ed026ece16ecc06ec9f6ec7f6ec5e6ec,
        0x3e6ec1d6ebfd6ebdd6ebbc6eb9c6eb7c6eb5d6eb3d6eb1d6eafe6eade6eabf6e,
        0xa9f6ea806ea616ea426ea236ea046e9e56e9c66e9a86e9896e96b6e94c6e92e6,
        0xe9106e8f16e8d36e8b56e8976e87a6e85c6e83e6e8216e8036e7e66e7c86e7ab,
        0x6e78e6e7716e7546e7376e71a6e6fd6e6e06e6c46e6a76e68b6e66e6e6526e63,
        0x66e61a6e5fe6e5e26e5c66e5aa6e58e6e5726e5576e53b6e5206e5046e4e96e4,
        0xce6e4b26e4976e47c6e4616e4476e42c6e4116e3f66e3dc6e3c16e3a76e38c6e,
        0x3726e3586e33e6e3246e30a6e2f06e2d66e2bc6e2a26e2896e26f6e2556e23c6,
        0xe2236e2096e1f06e1d76e1be6e1a56e18c6e1736e15a6e1416e1296e1106e0f8,
        0x6e0df6e0c76e0ae6e0966e07e6e0666e04e6e0366e01e6e0066dfee6dfd66dfb,
        0xe6dfa76df8f6df786df606df496df326df1b6df036deec6ded56debe6dea76de,
        0x916de7a6de636de4c6de366de1f6de096ddf26dddc6ddc66ddb06dd9a6dd836d,
        0xd6d6dd576dd426dd2c6dd166dd006dceb6dcd56dcc06dcaa6dc956dc7f6dc6a6,
        0xdc556dc406dc2b6dc166dc016dbec6dbd76dbc26dbad6db996db846db706db5b,
        0x6db476db326db1e6db0a6daf66dae16dacd6dab96daa56da926da7e6da6a6da5,
        0x66da436da2f6da1b6da086d9f46d9e16d9ce6d9bb6d9a76d9946d9816d96e6d9,
        0x5b6d9486d9356d9236d9106d8fd6d8eb6d8d86d8c56d8b36d8a16d88e6d87c6d,
        0x86a6d8586d8456d8336d8216d80f6d7fe6d7ec6d7da6d7c86d7b66d7a56d7936,
        0xd7826d7706d75f6d74e6d73c6d72b6d71a6d7096d6f86d6e76d6d66d6c56d6b4,
        0x6d6a36d6926d6826d6716d6616d6506d6406d62f6d61f6d60e6d5fe6d5ee6d5d,
        0xe6d5ce6d5be6d5ae6d59e6d58e6d57e6d56e6d55f6d54f6d53f6d5306d5206d5,
        0x116d5016d4f26d4e36d4d46d4c46d4b56d4a66d4976d4886d4796d46a6d45b6d,
        0x44d6d43e6d42f6d4216d4126d4046d3f56d3e76d3d86d3ca6d3bc6d3ae6d39f6,
        0xd3916d3836d3756d3676d3596d34c6d33e6d3306d3226d3156d3076d2fa6d2ec,
        0x6d2df6d2d16d2c46d2b76d2aa6d29c6d28f6d2826d2756d2686d25b6d24e6d24,
        0x26d2356d2286d21b6d20f6d2026d1f66d1e96d1dd6d1d16d1c46d1b86d1ac6d1,
        0xa06d1936d1876d17b6d16f6d1646d1586d14c6d1406d1346d1296d11d6d1126d,
        0x1066d0fb6d0ef6d0e46d0d96d0cd6d0c26d0b76d0ac6d0a16d0966d08b6d0806,
        0xd0756d06a6d0606d0556d04a6d0406d0356d02b6d0206d0166d00b6d0016cff7,
        0x6cfed6cfe36cfd86cfce6cfc46cfba6cfb16cfa76cf9d6cf936cf8a6cf806cf7,
        0x66cf6d6cf636cf5a6cf506cf476cf3e6cf346cf2b6cf226cf196cf106cf076ce,
        0xfe6cef56ceec6cee46cedb6ced26cec96cec16ceb86ceb06cea76ce9f6ce976c,
        0xe8e6ce866ce7e6ce766ce6e6ce666ce5e6ce566ce4e6ce466ce3e6ce366ce2f6,
        0xce276ce206ce186ce116ce096ce026cdfa6cdf36cdec6cde56cdde6cdd76cdcf,
        0x6cdc96cdc26cdbb6cdb46cdad6cda66cda06cd996cd936cd8c6cd866cd7f6cd7,
        0x96cd726cd6c6cd666cd606cd5a6cd546cd4e6cd486cd426cd3c6cd366cd306cd,
        0x2b6cd256cd206cd1a6cd146cd0f6cd0a6cd046ccff6ccfa6ccf56ccf06ccea6c,
        0xce56cce06ccdc6ccd76ccd26cccd6ccc86ccc46ccbf6ccbb6ccb66ccb26ccad6,
        0xcca96cca56cca06cc9c6cc986cc946cc906cc8c6cc886cc846cc816cc7d6cc79,
        0x6cc766cc726cc6e6cc6b6cc686cc646cc616cc5e6cc5a6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc456cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfd78bf378bdf78bc178b9978b6878b2e78aea78a9d78a47789e9789837891,
        0x5788a078823787a07871678686785f178556784b67841278369782bd7820c781,
        0x58780a277fe877f2c77e6d77dad77ceb77c2777b6277a9c779d47790d7784477,
        0x77b776b1775e87751e774557738b772c2771f9771307706976fa176eda76e147,
        0x6d4f76c8b76bc776b0476a4376982768c2768037674576689765cd765137645a,
        0x763a1762ea7623476180760cc7601a75f6975eb975e0a75d5c75cb075c0575b5,
        0xa75ab275a0a75963758be7581975776756d47563375594754f575457753bb753,
        0x2075285751ec75154750bd7502774f9274efe74e6b74dd974d4874cb874c2974,
        0xb9b74b0e74a82749f67496c748e37485a747d37474c746c774642745be7453b7,
        0x44b874437743b674337742b874239741bc74140740c47404973fcf73f5573edc,
        0x73e6473ded73d7773d0173c8c73c1773ba473b3173abf73a4d739dc7396c738f,
        0xc7388d7381f737b173744736d87366c73601735967352c734c37345a733f2733,
        0x8a73323732bc73257731f17318c73128730c47306172ffe72f9c72f3b72ed972,
        0xe7972e1972db972d5a72cfb72c9d72c4072be272b8672b2a72ace72a7372a187,
        0x29bd729637290a728b17285872800727a872751726fa726a47264e725f8725a3,
        0x7254e724fa724a672452723ff723ac7235972307722b67226472213721c37217,
        0x372123720d3720847203571fe771f9971f4b71efe71eb171e6471e1871dcc71d,
        0x8071d3571cea71c9f71c5571c0b71bc171b7771b2e71ae571a9d71a5571a0d71,
        0x9c57197e71937718f0718aa718647181e717d8717937174e71709716c5716817,
        0x163d715f9715b67157371530714ee714ab7146971427713e6713a57136471323,
        0x712e3712a27126271223711e3711a47116571126710e8710a97106b7102d70ff,
        0x070fb270f7570f3870efc70ebf70e8370e4770e0b70dd070d9470d5970d1e70c,
        0xe470ca970c6f70c3570bfb70bc170b8870b4f70b1670add70aa470a6c70a3370,
        0x9fb709c47098c709547091d708e6708af70879708427080c707d6707a07076a7,
        0x0734706ff706ca70695706607062b705f7705c37058f7055b70527704f3704c0,
        0x7048d7045970427703f4703c17038f7035d7032b702f9702c770295702647023,
        0x370201701d1701a07016f7013f7010e700de700ae7007e7004f7001f6fff06ff,
        0xc06ff916ff626ff346ff056fed66fea86fe7a6fe4c6fe1e6fdf06fdc36fd956f,
        0xd686fd3a6fd0d6fce06fcb46fc876fc5b6fc2e6fc026fbd66fbaa6fb7e6fb526,
        0xfb276fafb6fad06faa56fa7a6fa4f6fa246f9fa6f9cf6f9a56f97a6f9506f926,
        0x6f8fc6f8d36f8a96f8806f8566f82d6f8046f7db6f7b26f7896f7606f7386f70,
        0xf6f6e76f6bf6f6976f66f6f6476f6206f5f86f5d06f5a96f5826f55b6f5346f5,
        0x0d6f4e66f4bf6f4996f4726f44c6f4266f4006f3da6f3b46f38e6f3686f3436f,
        0x31d6f2f86f2d36f2ae6f2896f2646f23f6f21a6f1f66f1d16f1ad6f1886f1646,
        0xf1406f11c6f0f86f0d46f0b16f08d6f06a6f0466f0236f0006efdd6efba6ef97,
        0x6ef746ef516ef2f6ef0c6eeea6eec86eea56ee836ee616ee3f6ee1e6edfc6edd,
        0xa6edb96ed976ed766ed556ed336ed126ecf16ecd06ecb06ec8f6ec6e6ec4e6ec,
        0x2d6ec0d6ebed6ebcd6ebac6eb8c6eb6d6eb4d6eb2d6eb0d6eaee6eace6eaaf6e,
        0xa906ea706ea516ea326ea136e9f46e9d66e9b76e9986e97a6e95b6e93d6e91f6,
        0xe9006e8e26e8c46e8a66e8886e86b6e84d6e82f6e8126e7f46e7d76e7ba6e79c,
        0x6e77f6e7626e7456e7286e70c6e6ef6e6d26e6b66e6996e67d6e6606e6446e62,
        0x86e60c6e5f06e5d46e5b86e59c6e5806e5646e5496e52d6e5126e4f76e4db6e4,
        0xc06e4a56e48a6e46f6e4546e4396e41e6e4046e3e96e3ce6e3b46e39a6e37f6e,
        0x3656e34b6e3316e3176e2fd6e2e36e2c96e2af6e2956e27c6e2626e2496e22f6,
        0xe2166e1fd6e1e46e1ca6e1b16e1986e17f6e1676e14e6e1356e11c6e1046e0eb,
        0x6e0d36e0ba6e0a26e08a6e0726e05a6e0426e02a6e0126dffa6dfe26dfca6dfb,
        0x36df9b6df846df6c6df556df3d6df266df0f6def86dee16deca6deb36de9c6de,
        0x856de6e6de586de416de2b6de146ddfe6dde76ddd16ddbb6dda56dd8e6dd786d,
        0xd626dd4d6dd376dd216dd0b6dcf56dce06dcca6dcb56dc9f6dc8a6dc756dc606,
        0xdc4a6dc356dc206dc0b6dbf66dbe16dbcd6dbb86dba36db8e6db7a6db656db51,
        0x6db3c6db286db146db006daec6dad76dac36daaf6da9b6da886da746da606da4,
        0xc6da396da256da126d9fe6d9eb6d9d76d9c46d9b16d99e6d98b6d9786d9656d9,
        0x526d93f6d92c6d9196d9066d8f46d8e16d8cf6d8bc6d8aa6d8976d8856d8736d,
        0x8616d84e6d83c6d82a6d8186d8066d7f56d7e36d7d16d7bf6d7ae6d79c6d78b6,
        0xd7796d7686d7566d7456d7346d7226d7116d7006d6ef6d6de6d6cd6d6bc6d6ac,
        0x6d69b6d68a6d6796d6696d6586d6486d6376d6276d6176d6066d5f66d5e66d5d,
        0x66d5c66d5b66d5a66d5966d5866d5766d5666d5576d5476d5386d5286d5196d5,
        0x096d4fa6d4ea6d4db6d4cc6d4bd6d4ae6d49f6d4906d4816d4726d4636d4546d,
        0x4456d4376d4286d4196d40b6d3fc6d3ee6d3e06d3d16d3c36d3b56d3a76d3986,
        0xd38a6d37c6d36e6d3606d3536d3456d3376d3296d31c6d30e6d3006d2f36d2e5,
        0x6d2d86d2cb6d2bd6d2b06d2a36d2966d2896d27c6d26f6d2626d2556d2486d23,
        0xb6d22e6d2226d2156d2096d1fc6d1f06d1e36d1d76d1ca6d1be6d1b26d1a66d1,
        0x9a6d18d6d1816d1756d16a6d15e6d1526d1466d13a6d12f6d1236d1176d10c6d,
        0x1006d0f56d0ea6d0de6d0d36d0c86d0bd6d0b16d0a66d09b6d0906d0856d07b6,
        0xd0706d0656d05a6d0506d0456d03a6d0306d0256d01b6d0116d0066cffc6cff2,
        0x6cfe86cfde6cfd36cfc96cfbf6cfb66cfac6cfa26cf986cf8e6cf856cf7b6cf7,
        0x16cf686cf5e6cf556cf4c6cf426cf396cf306cf276cf1e6cf156cf0c6cf036ce,
        0xfa6cef16cee86cedf6ced66cece6cec56cebd6ceb46ceac6cea36ce9b6ce936c,
        0xe8a6ce826ce7a6ce726ce6a6ce626ce5a6ce526ce4a6ce426ce3a6ce336ce2b6,
        0xce236ce1c6ce146ce0d6ce056cdfe6cdf76cdf06cde86cde16cdda6cdd36cdcc,
        0x6cdc56cdbe6cdb76cdb16cdaa6cda36cd9c6cd966cd8f6cd896cd826cd7c6cd7,
        0x66cd6f6cd696cd636cd5d6cd576cd516cd4b6cd456cd3f6cd396cd336cd2e6cd,
        0x286cd226cd1d6cd176cd126cd0c6cd076cd026ccfc6ccf76ccf26cced6cce86c,
        0xce36ccde6ccd96ccd46ccd06cccb6ccc66ccc16ccbd6ccb86ccb46ccb06ccab6,
        0xcca76cca36cc9e6cc9a6cc966cc926cc8e6cc8a6cc866cc836cc7f6cc7b6cc77,
        0x6cc746cc706cc6d6cc696cc666cc626cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc416cc3f6cc3c6cc396cc376cc346cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc196cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 195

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
        checkHeight grid (reachTick 147 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 195 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 195 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 195 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 195 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 195 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 195 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P195
