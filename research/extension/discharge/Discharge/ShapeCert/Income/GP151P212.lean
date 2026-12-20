import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfe37cf8b7cefb7ce357cd3f7cc207cad57c96c7c7e67c6477c4957c2d,
        0x67c10b7bf377bd5d7bb827b9a67b7cc7b5f37b41d7b24c7b0827aebc7acfb7ab,
        0x427a9907a7e47a63f7a4a07a3097a17979ff079e6d79cf279b7c79a0d798a579,
        0x742795e67948f7933e791f3790ad78f6d78e3178cfb78bca78a9d78976788527,
        0x87337861878502783f0782e1781d7780d077fcd77ecd77dd277cd977be477af2,
        0x77a03779177782e777487766577585774a8773cd772f5772207714d7707c76fa,
        0xe76ee276e1876d5176c8c76bc976b0876a497698c768d17681976762766ac765,
        0xf97654876498763ea7633d76293761ea761427609c75ff875f5575eb475e1475,
        0xd7575cd875c3d75ba275b0975a72759db75946758b2758207578e756fe7566f7,
        0x55e175555754c97543f753b57532d752a67521f7519a75116750937501074f8f,
        0x74f0f74e8f74e1174d9374d1774c9b74c2074ba674b2d74ab474a3d749c67495,
        0x0748db74867747f3747817470f7469d7462d745bd7454e744e07447274405743,
        0x997432d742c274258741ee741857411d740b57404e73fe773f8273f1c73eb873,
        0xe5473df073d8d73d2b73cc973c6873c0773ba773b4773ae873a8a73a2c739ce7,
        0x397173915738b97385d73802737a87374e736f47369b73643735ea735937353b,
        0x734e57348e73438733e37338e73339732e5732927323e731eb7319973147730f,
        0x5730a4730537300272fb272f6272f1372ec472e7572e2772dd972d8c72d3f72c,
        0xf272ca572c5972c0e72bc272b7772b2c72ae272a9872a4e72a05729bc7297372,
        0x92b728e37289b728547280c727c67277f72739726f3726ad7266872623725de7,
        0x259a7255672512724ce7248b7244872405723c3723817233f722fd722bc7227b,
        0x7223a721f9721b97217972139720f9720ba7207b7203c71ffe71fbf71f8171f4,
        0x471f0671ec971e8b71e4f71e1271dd671d9971d5e71d2271ce671cab71c7071c,
        0x3571bfb71bc071b8671b4c71b1371ad971aa071a6771a2e719f5719bd7198571,
        0x94d71915718dd718a67186e7183771801717ca717947175d71727716f1716bc7,
        0x1686716517161c715e7715b27157e7154971515714e1714ad7147a7144671413,
        0x713e0713ad7137a7134871315712e3712b17127f7124d7121c711ea711b97118,
        0x87115771126710f6710c57109571065710357100570fd670fa670f7770f4870f,
        0x1970eea70ebb70e8d70e5e70e3070e0270dd470da670d7970d4b70d1e70cf070,
        0xcc370c9670c6a70c3d70c1170be470bb870b8c70b6070b3470b0970add70ab27,
        0x0a8670a5b70a3070a05709db709b0709867095b7093170907708dd708b37088a,
        0x70860708377080d707e4707bb70792707697074170718706f0706c87069f7067,
        0x77064f7062870600705d8705b170589705627053b70514704ed704c6704a0704,
        0x79704537042d70406703e0703ba703947036f7034970324702fe702d9702b470,
        0x28f7026a7024570220701fb701d7701b27018e7016a7014670122700fe700da7,
        0x00b6700927006f7004c70028700056ffe26ffbf6ff9c6ff796ff576ff346ff11,
        0x6feef6fecd6feab6fe886fe666fe456fe236fe016fddf6fdbe6fd9c6fd7b6fd5,
        0xa6fd396fd186fcf76fcd66fcb56fc946fc746fc536fc336fc126fbf26fbd26fb,
        0xb26fb926fb726fb526fb336fb136faf36fad46fab56fa956fa766fa576fa386f,
        0xa196f9fa6f9dc6f9bd6f99f6f9806f9626f9436f9256f9076f8e96f8cb6f8ad6,
        0xf88f6f8716f8546f8366f8196f7fb6f7de6f7c16f7a46f7876f76a6f74d6f730,
        0x6f7136f6f66f6da6f6bd6f6a16f6846f6686f64c6f6306f6146f5f86f5dc6f5c,
        0x06f5a46f5896f56d6f5526f5366f51b6f4ff6f4e46f4c96f4ae6f4936f4786f4,
        0x5d6f4436f4286f40d6f3f36f3d86f3be6f3a46f3896f36f6f3556f33b6f3216f,
        0x3076f2ed6f2d46f2ba6f2a06f2876f26d6f2546f23a6f2216f2086f1ef6f1d66,
        0xf1bd6f1a46f18b6f1726f15a6f1416f1286f1106f0f86f0df6f0c76f0af6f097,
        0x6f07e6f0666f04e6f0376f01f6f0076efef6efd86efc06efa96ef916ef7a6ef6,
        0x36ef4b6ef346ef1d6ef066eeef6eed86eec16eeab6ee946ee7d6ee676ee506ee,
        0x3a6ee236ee0d6edf76ede06edca6edb46ed9e6ed886ed726ed5c6ed476ed316e,
        0xd1b6ed066ecf06ecdb6ecc56ecb06ec9b6ec866ec706ec5b6ec466ec316ec1c6,
        0xec086ebf36ebde6ebc96ebb56eba06eb8c6eb776eb636eb4f6eb3a6eb266eb12,
        0x6eafe6eaea6ead66eac26eaae6ea9a6ea876ea736ea5f6ea4c6ea386ea256ea1,
        0x26e9fe6e9eb6e9d86e9c56e9b26e99f6e98c6e9796e9666e9536e9406e92e6e9,
        0x1b6e9086e8f66e8e36e8d16e8bf6e8ac6e89a6e8886e8766e8646e8526e8406e,
        0x82e6e81c6e80a6e7f86e7e76e7d56e7c46e7b26e7a16e78f6e77e6e76c6e75b6,
        0xe74a6e7396e7286e7176e7066e6f56e6e46e6d36e6c26e6b26e6a16e6916e680,
        0x6e66f6e65f6e64f6e63e6e62e6e61e6e60e6e5fe6e5ed6e5dd6e5cd6e5be6e5a,
        0xe6e59e6e58e6e57e6e56f6e55f6e5506e5406e5316e5216e5126e5036e4f46e4,
        0xe46e4d56e4c66e4b76e4a86e4996e48a6e47c6e46d6e45e6e4506e4416e4326e,
        0x4246e4156e4076e3f96e3ea6e3dc6e3ce6e3c06e3b26e3a46e3966e3886e37a6,
        0xe36c6e35e6e3516e3436e3356e3286e31a6e30d6e2ff6e2f26e2e46e2d76e2ca,
        0x6e2bd6e2b06e2a36e2966e2896e27c6e26f6e2626e2556e2486e23c6e22f6e22,
        0x36e2166e20a6e1fd6e1f16e1e46e1d86e1cc6e1c06e1b46e1a86e19c6e1906e1,
        0x846e1786e16c6e1606e1546e1496e13d6e1326e1266e11b6e10f6e1046e0f86e,
        0x0ed6e0e26e0d76e0cc6e0c06e0b56e0aa6e0a06e0956e08a6e07f6e0746e06a6,
        0xe05f6e0546e04a6e03f6e0356e02a6e0206e0166e00c6e0016dff76dfed6dfe3,
        0x6dfd96dfcf6dfc56dfbb6dfb26dfa86df9e6df946df8b6df816df786df6e6df6,
        0x56df5c6df526df496df406df376df2d6df246df1b6df126df0a6df016def86de,
        0xef6dee66dede6ded56decc6dec46debb6deb36deab6dea26de9a6de926de8a6d,
        0xe826de796de716de696de616de5a6de526de4a6de426de3b6de336de2b6de246,
        0xde1c6de156de0d6de066ddff6ddf86ddf06dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddc06ddb96ddb26ddab6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3b6dd366dd306dd2a6dd,
        0x256dd1f6dd1a6dd146dd0f6dd0a6dd046dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd26dcce6dcc96dcc46dcc06dcbb6dcb76dcb36dcae6dcaa6,
        0xdca66dca16dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc596dc556dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cff17cfb67cf427ce977cdb97ccae7cb797ca1f7c8a77c7147c56b7c3b27c1e,
        0xd7c01d7be467bc6c7ba907b8b57b6dc7b5057b3317b1647af9c7add97ac1c7aa,
        0x667a8b77a70e7a56d7a3d27a23e7a0b279f2c79dad79c3579ac279957797f179,
        0x69279539793e5792977914e7900c78ece78d9578c6178b3278a08788e2787c17,
        0x86a47858c78478783677825b781527804d77f4c77e4e77d5477c5d77b6a77a79,
        0x7798c778a2777bb776d6775f5775167743a773607728a771b5770e47701476f4,
        0x776e7d76db476cee76c2a76b6876aa8769ea7692e76875767bd7670776652765,
        0xa0764ef7644076393762e87623e76196760ef7604a75fa675f0475e6375dc475,
        0xd2675c8a75bef75b5675abd75a2675991758fc75869757d775746756b6756287,
        0x559b7550f75484753fa75371752e975262751dc75158750d47505174fcf74f4f,
        0x74ecf74e5074dd274d5574cd974c5d74be374b6974af074a7874a017498b7491,
        0x6748a17482d747ba74747746d674665745f57458574517744a97443b743cf743,
        0x63742f77428d74223741b974151740e9740817401b73fb473f4f73eea73e8573,
        0xe2273dbe73d5c73cfa73c9873c3773bd773b7773b1873ab973a5b739fd739a07,
        0x3943738e77388b73830737d57377b73721736c87366f73616735be7356773510,
        0x734b9734637340e733b8733647330f732bb7326873215731c2731707311e730c,
        0xc7307b7302a72fda72f8a72f3b72eeb72e9d72e4e72e0072db272d6572d1872c,
        0xcc72c7f72c3372be872b9d72b5272b0772abd72a7372a2a729e0729977294f72,
        0x907728bf7287772830727e9727a27275c72716726d07268b7264572601725bc7,
        0x257872534724f0724ad7246972427723e4723a2723607231e722dc7229b7225a,
        0x72219721d9721997215972119720da7209a7205c7201d71fde71fa071f6271f2,
        0x571ee771eaa71e6d71e3071df471db871d7b71d4071d0471cc971c8e71c5371c,
        0x1871bdd71ba371b6971b2f71af671abc71a8371a4a71a12719d9719a17196871,
        0x931718f9718c17188a718537181c717e5717af71778717427170c716d7716a17,
        0x166c7163671601715cd71598715637152f714fb714c771493714607142d713f9,
        0x713c671394713617132e712fc712ca71298712667123471203711d2711a07117,
        0x07113f7110e710de710ad7107d7104d7101d70fed70fbe70f8f70f5f70f3070f,
        0x0170ed370ea470e7570e4770e1970deb70dbd70d8f70d6270d3470d0770cda70,
        0xcad70c8070c5370c2770bfa70bce70ba270b7670b4a70b1e70af370ac770a9c7,
        0x0a7170a4670a1b709f0709c57099b70970709467091c708f2708c87089e70875,
        0x7084b70822707f9707d0707a77077e707557072c70704706dc706b37068b7066,
        0x37063b70614705ec705c47059d705767054f7052870501704da704b37048d704,
        0x667044070419703f3703cd703a7703827035c7033670311702eb702c6702a170,
        0x27c70257702327020e701e9701c4701a07017c701587013470110700ec700c87,
        0x00a4700817005d7003a700176fff46ffd06ffae6ff8b6ff686ff456ff236ff00,
        0x6fede6febc6fe996fe776fe556fe346fe126fdf06fdcf6fdad6fd8c6fd6a6fd4,
        0x96fd286fd076fce66fcc56fca56fc846fc636fc436fc236fc026fbe26fbc26fb,
        0xa26fb826fb626fb426fb236fb036fae46fac46faa56fa866fa676fa486fa296f,
        0xa0a6f9eb6f9cc6f9ae6f98f6f9716f9526f9346f9166f8f86f8da6f8bc6f89e6,
        0xf8806f8636f8456f8276f80a6f7ed6f7cf6f7b26f7956f7786f75b6f73e6f721,
        0x6f7056f6e86f6cc6f6af6f6936f6766f65a6f63e6f6226f6066f5ea6f5ce6f5b,
        0x26f5976f57b6f55f6f5446f5286f50d6f4f26f4d76f4bc6f4a16f4866f46b6f4,
        0x506f4356f41b6f4006f3e56f3cb6f3b16f3966f37c6f3626f3486f32e6f3146f,
        0x2fa6f2e06f2c76f2ad6f2936f27a6f2616f2476f22e6f2156f1fb6f1e26f1c96,
        0xf1b06f1986f17f6f1666f14d6f1356f11c6f1046f0eb6f0d36f0bb6f0a36f08a,
        0x6f0726f05a6f0436f02b6f0136effb6efe36efcc6efb46ef9d6ef866ef6e6ef5,
        0x76ef406ef296ef126eefb6eee46eecd6eeb66ee9f6ee886ee726ee5b6ee456ee,
        0x2e6ee186ee026edeb6edd56edbf6eda96ed936ed7d6ed676ed526ed3c6ed266e,
        0xd116ecfb6ece66ecd06ecbb6eca56ec906ec7b6ec666ec516ec3c6ec276ec126,
        0xebfd6ebe86ebd46ebbf6ebab6eb966eb826eb6d6eb596eb456eb306eb1c6eb08,
        0x6eaf46eae06eacc6eab86eaa46ea916ea7d6ea696ea566ea426ea2f6ea1b6ea0,
        0x86e9f56e9e16e9ce6e9bb6e9a86e9956e9826e96f6e95c6e94a6e9376e9246e9,
        0x126e8ff6e8ed6e8da6e8c86e8b56e8a36e8916e87f6e86d6e85b6e8496e8376e,
        0x8256e8136e8016e7f06e7de6e7cc6e7bb6e7a96e7986e7866e7756e7646e7536,
        0xe7416e7306e71f6e70e6e6fd6e6ec6e6dc6e6cb6e6ba6e6a96e6996e6886e678,
        0x6e6676e6576e6466e6366e6266e6166e6066e5f56e5e56e5d56e5c66e5b66e5a,
        0x66e5966e5866e5776e5676e5576e5486e5396e5296e51a6e50a6e4fb6e4ec6e4,
        0xdd6e4ce6e4bf6e4b06e4a16e4926e4836e4746e4666e4576e4486e43a6e42b6e,
        0x41d6e40e6e4006e3f26e3e36e3d56e3c76e3b96e3ab6e39d6e38f6e3816e3736,
        0xe3656e3576e34a6e33c6e32e6e3216e3136e3066e2f86e2eb6e2de6e2d16e2c3,
        0x6e2b66e2a96e29c6e28f6e2826e2756e2686e25c6e24f6e2426e2356e2296e21,
        0xc6e2106e2036e1f76e1eb6e1de6e1d26e1c66e1ba6e1ae6e1a26e1966e18a6e1,
        0x7e6e1726e1666e15a6e14f6e1436e1376e12c6e1206e1156e1096e0fe6e0f36e,
        0x0e76e0dc6e0d16e0c66e0bb6e0b06e0a56e09a6e08f6e0846e07a6e06f6e0646,
        0xe05a6e04f6e0456e03a6e0306e0256e01b6e0116e0066dffc6dff26dfe86dfde,
        0x6dfd46dfca6dfc06dfb66dfad6dfa36df996df906df866df7d6df736df6a6df6,
        0x06df576df4e6df446df3b6df326df296df206df176df0e6df056defc6def36de,
        0xeb6dee26ded96ded16dec86dec06deb76deaf6dea66de9e6de966de8e6de866d,
        0xe7d6de756de6d6de656de5e6de566de4e6de466de3e6de376de2f6de286de206,
        0xde196de116de0a6de036ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb56ddaf6dda86dda16dd9b6dd946dd8e6dd876dd816dd7b6dd746dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd396dd336dd2d6dd286dd,
        0x226dd1d6dd176dd126dd0c6dd076dd026dcfd6dcf76dcf26dced6dce86dce36d,
        0xcde6dcda6dcd56dcd06dccb6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca46dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc846dc806dc7c6dc796dc75,
        0x6dc716dc6e6dc6b6dc676dc646dc616dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 212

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
        checkHeight grid (reachTick 151 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 212 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 212 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 212 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 212 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 212 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 212 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 212 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 212 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P212
