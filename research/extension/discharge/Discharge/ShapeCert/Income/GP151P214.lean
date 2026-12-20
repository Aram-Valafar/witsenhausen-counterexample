import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P214

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d7da7d7677d6ad7d5af7d4747d30a7d16c7cfae7cdd17cbdc7c9d47c7c,
        0x47c5ac7c38e7c16f7bf537bd3a7bb287b91b7b7147b5177b3227b1367af527ad,
        0x777aba67a9de7a81e7a6677a4b97a3147a17779fe179e5579ccf79b51799da79,
        0x86a797027959f79443792ed7919e7905578f1078dd278c9978b6578a367890c7,
        0x87e6786c6785aa784927837e7826f781637805c77f5877e5877d5c77c6377b6d,
        0x77a7b7798c778a0777b7776d1775ee7750e77431773567727e771a9770d67700,
        0x676f3776e6c76da376cdc76c1776b5476a94769d5769197685f767a6766ef766,
        0x3b76588764d7764287637a762ce762247617b760d47602f75f8b75ee975e4875,
        0xda875d0a75c6e75bd375b3975aa075a0975973758df7584b757b975728756997,
        0x560a7557d754f175465753db75352752cb75244751be75139750b57503374fb1,
        0x74f3074eb074e3174db374d3674cba74c3f74bc474b4a74ad274a5a749e37496,
        0xc748f7748827480e7479b74729746b774646745d674567744f87448a7441d743,
        0xb074344742d97426f742057419b74133740cb7406373ffd73f9773f3173ecc73,
        0xe6873e0473da173d3e73cdc73c7b73c1a73bba73b5a73afb73a9c73a3e739e07,
        0x398373926738ca7386e73813737b87375e73705736ab73653735fa735a27354b,
        0x734f47349e73448733f27339d73348732f4732a07324c731f9731a7731547310,
        0x3730b1730607300f72fbf72f6f72f2072ed172e8272e3472de672d9872d4b72c,
        0xfe72cb172c6572c1972bce72b8372b3872aed72aa372a5972a10729c77297e72,
        0x936728ed728a67285e72817727d07278972743726fd726b7726727262d725e87,
        0x25a37255f7251b724d872494724517240e723cc7238a7234872306722c472283,
        0x7224272202721c1721817214172102720c272083720447200671fc771f8971f4,
        0xb71f0e71ed071e9371e5671e1a71ddd71da171d6571d2971cee71cb271c7771c,
        0x3c71c0271bc771b8d71b5371b1971ae071aa771a6d71a35719fc719c37198b71,
        0x9537191b718e3718ac718757183e71807717d07179a717637172d716f7716c27,
        0x168c7165771622715ed715b8715837154f7151b714e7714b37147f7144c71418,
        0x713e5713b2713807134d7131a712e8712b6712847125271221711ef711be7118,
        0xd7115c7112b710fb710ca7109a7106a7103a7100a70fda70fab70f7c70f4c70f,
        0x1d70eee70ec070e9170e6370e3470e0670dd870dab70d7d70d4f70d2270cf570,
        0xcc870c9b70c6e70c4170c1570be870bbc70b9070b6470b3870b0c70ae170ab67,
        0x0a8a70a5f70a3470a09709de709b4709897095f709357090b708e1708b77088d,
        0x708647083a70811707e8707bf707967076d707447071c706f3706cb706a37067,
        0xb706537062b70603705db705b47058d705657053e70517704f0704ca704a3704,
        0x7c704567043070409703e3703bd70397703727034c7032670301702dc702b670,
        0x2917026c7024870223701fe701d9701b5701917016c701487012470100700dc7,
        0x00b970095700727004e7002b700086ffe56ffc26ff9f6ff7c6ff596ff366ff14,
        0x6fef26fecf6fead6fe8b6fe696fe476fe256fe036fde26fdc06fd9f6fd7d6fd5,
        0xc6fd3b6fd1a6fcf96fcd86fcb76fc966fc766fc556fc356fc156fbf46fbd46fb,
        0xb46fb946fb746fb546fb356fb156faf66fad66fab76fa976fa786fa596fa3a6f,
        0xa1b6f9fc6f9de6f9bf6f9a06f9826f9646f9456f9276f9096f8eb6f8cd6f8af6,
        0xf8916f8736f8566f8386f81b6f7fd6f7e06f7c36f7a56f7886f76b6f74e6f732,
        0x6f7156f6f86f6db6f6bf6f6a26f6866f66a6f64e6f6316f6156f5f96f5de6f5c,
        0x26f5a66f58a6f56f6f5536f5386f51c6f5016f4e66f4cb6f4b06f4956f47a6f4,
        0x5f6f4446f4296f40f6f3f46f3da6f3bf6f3a56f38b6f3706f3566f33c6f3226f,
        0x3086f2ef6f2d56f2bb6f2a26f2886f26f6f2556f23c6f2236f2096f1f06f1d76,
        0xf1be6f1a56f18c6f1746f15b6f1426f12a6f1116f0f96f0e06f0c86f0b06f098,
        0x6f0806f0686f0506f0386f0206f0086eff06efd96efc16efaa6ef926ef7b6ef6,
        0x46ef4c6ef356ef1e6ef076eef06eed96eec26eeac6ee956ee7e6ee686ee516ee,
        0x3b6ee246ee0e6edf86ede16edcb6edb56ed9f6ed896ed736ed5d6ed486ed326e,
        0xd1c6ed076ecf16ecdc6ecc66ecb16ec9c6ec866ec716ec5c6ec476ec326ec1d6,
        0xec086ebf46ebdf6ebca6ebb66eba16eb8d6eb786eb646eb4f6eb3b6eb276eb13,
        0x6eaff6eaeb6ead76eac36eaaf6ea9b6ea886ea746ea606ea4d6ea396ea266ea1,
        0x26e9ff6e9ec6e9d96e9c56e9b26e99f6e98c6e9796e9676e9546e9416e92e6e9,
        0x1c6e9096e8f76e8e46e8d26e8bf6e8ad6e89b6e8896e8766e8646e8526e8406e,
        0x82e6e81d6e80b6e7f96e7e76e7d66e7c46e7b36e7a16e7906e77e6e76d6e75c6,
        0xe74b6e7396e7286e7176e7066e6f56e6e56e6d46e6c36e6b26e6a26e6916e680,
        0x6e6706e6606e64f6e63f6e62f6e61e6e60e6e5fe6e5ee6e5de6e5ce6e5be6e5a,
        0xe6e59e6e58f6e57f6e56f6e5606e5506e5416e5316e5226e5136e5036e4f46e4,
        0xe56e4d66e4c76e4b86e4a96e49a6e48b6e47c6e46d6e45f6e4506e4416e4336e,
        0x4246e4166e4076e3f96e3eb6e3dd6e3ce6e3c06e3b26e3a46e3966e3886e37a6,
        0xe36c6e35f6e3516e3436e3366e3286e31a6e30d6e3006e2f26e2e56e2d86e2ca,
        0x6e2bd6e2b06e2a36e2966e2896e27c6e26f6e2626e2556e2496e23c6e22f6e22,
        0x36e2166e20a6e1fd6e1f16e1e56e1d86e1cc6e1c06e1b46e1a86e19c6e1906e1,
        0x846e1786e16c6e1606e1556e1496e13d6e1326e1266e11b6e10f6e1046e0f96e,
        0x0ed6e0e26e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e07f6e0746e06a6,
        0xe05f6e0556e04a6e03f6e0356e02b6e0206e0166e00c6e0026dff76dfed6dfe3,
        0x6dfd96dfcf6dfc56dfbc6dfb26dfa86df9e6df956df8b6df816df786df6e6df6,
        0x56df5c6df526df496df406df376df2e6df256df1c6df136df0a6df016def86de,
        0xef6dee66dede6ded56decd6dec46debc6deb36deab6dea26de9a6de926de8a6d,
        0xe826de7a6de726de6a6de626de5a6de526de4a6de426de3b6de336de2b6de246,
        0xde1c6de156de0e6de066ddff6ddf86ddf16dde96dde26dddb6ddd46ddcd6ddc6,
        0x6ddc06ddb96ddb26ddab6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x16dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3c6dd366dd306dd2a6dd,
        0x256dd1f6dd1a6dd146dd0f6dd0a6dd046dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd36dcce6dcc96dcc56dcc06dcbb6dcb76dcb36dcae6dcaa6,
        0xdca66dca16dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc656dc626dc5f6dc5c6dc596dc556dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc166dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d7ed7d7a07d7097d62d7d5107d3bd7d2387d08a7cebb7ccd27cad47c8c87c6b,
        0x37c4987c27a7c05c7be427bc2d7ba1d7b8137b6117b4197b2287b0407ae617ac,
        0x8b7aabf7a8fb7a7407a58d7a3e37a2437a0aa79f1979d8f79c0d79a937992079,
        0x7b47964f794ef7939779244790f878fb178e7078d3478bfd78acc789a0788787,
        0x8755786377851d78407782f6781e8780df77fd977ed777dd977cde77be777af3,
        0x77a02779157782a777437765f7757d7749f773c3772e9772137713f7706d76f9,
        0xe76ed176e0776d3f76c7976bb576af476a3476977768bb768027674a76695765,
        0xe17652f7647f763d07632476279761cf761277608175fdd75f3975e9875df875,
        0xd5975cbc75c2075b8575aec75a54759be75929758957580275771756e0756517,
        0x55c375536754ab75420753977530e75287752017517b750f77507474ff274f70,
        0x74ef074e7174df274d7474cf874c7c74c0174b8774b0e74a9674a1e749a77493,
        0x1748bc74848747d574762746f07467f7460e7459e7452f744c174453743e6743,
        0x7a7430f742a47423a741d074167740ff740977403073fca73f6473efe73e9a73,
        0xe3673dd273d7073d0d73cac73c4a73bea73b8a73b2a73acb73a6d73a0f739b17,
        0x3954738f87389c73841737e67378b73731736d87367f73626735ce735777351f,
        0x734c9734727341d733c7733727331e732ca7327673223731d07317d7312b730d,
        0xa730897303872fe772f9772f4772ef872ea972e5b72e0d72dbf72d7172d2472c,
        0xd872c8b72c3f72bf372ba872b5d72b1372ac872a7e72a35729eb729a27295a72,
        0x911728c9728827283a727f3727ad7276672720726da726957264f7260a725c67,
        0x25817253d724f9724b67247372430723ed723ab7236972327722e5722a472263,
        0x72222721e1721a17216172121720e2720a3720647202571fe771fa871f6a71f2,
        0xd71eef71eb271e7571e3871dfb71dbf71d8371d4771d0b71cd071c9571c5a71c,
        0x1f71be571baa71b7071b3671afd71ac371a8a71a5171a18719e0719a77196f71,
        0x937718ff718c8718907185971822717eb717b57177e7174871712716dc716a77,
        0x16717163c71607715d27159e715697153571501714cd714997146571432713ff,
        0x713cc71399713667133471301712cf7129d7126b7123a71208711d7711a67117,
        0x47114471113710e2710b271082710527102270ff270fc370f9370f6470f3570f,
        0x0670ed770ea870e7a70e4c70e1d70def70dc170d9470d6670d3970d0b70cde70,
        0xcb170c8470c5870c2b70bfe70bd270ba670b7a70b4e70b2270af770acb70aa07,
        0x0a7570a4a70a1f709f4709c97099f709747094a70920708f6708cc708a270878,
        0x7084f70826707fc707d3707aa70781707597073070707706df706b77068f7066,
        0x77063f70617705ef705c8705a070579705527052b70504704dd704b670490704,
        0x69704437041c703f6703d0703aa703857035f7033970314702ee702c9702a470,
        0x27f7025a7023570210701ec701c7701a37017f7015a7013670112700ee700cb7,
        0x00a770083700607003d700196fff66ffd36ffb06ff8d6ff6a6ff486ff256ff03,
        0x6fee06febe6fe9c6fe7a6fe586fe366fe146fdf36fdd16fdaf6fd8e6fd6d6fd4,
        0xb6fd2a6fd096fce86fcc86fca76fc866fc666fc456fc256fc046fbe46fbc46fb,
        0xa46fb846fb646fb456fb256fb056fae66fac66faa76fa886fa696fa4a6fa2b6f,
        0xa0c6f9ed6f9ce6f9b06f9916f9736f9546f9366f9186f8fa6f8dc6f8be6f8a06,
        0xf8826f8646f8476f8296f80c6f7ee6f7d16f7b46f7976f77a6f75d6f7406f723,
        0x6f7066f6ea6f6cd6f6b16f6946f6786f65c6f6406f6236f6076f5eb6f5d06f5b,
        0x46f5986f57c6f5616f5456f52a6f50f6f4f36f4d86f4bd6f4a26f4876f46c6f4,
        0x516f4376f41c6f4016f3e76f3cc6f3b26f3986f37e6f3636f3496f32f6f3156f,
        0x2fc6f2e26f2c86f2ae6f2956f27b6f2626f2486f22f6f2166f1fd6f1e46f1cb6,
        0xf1b26f1996f1806f1676f14f6f1366f11d6f1056f0ed6f0d46f0bc6f0a46f08c,
        0x6f0746f05c6f0446f02c6f0146effc6efe56efcd6efb56ef9e6ef876ef6f6ef5,
        0x86ef416ef2a6ef136eefc6eee56eece6eeb76eea06ee8a6ee736ee5c6ee466ee,
        0x2f6ee196ee036edec6edd66edc06edaa6ed946ed7e6ed686ed536ed3d6ed276e,
        0xd126ecfc6ece66ecd16ecbc6eca66ec916ec7c6ec676ec526ec3d6ec286ec136,
        0xebfe6ebe96ebd56ebc06ebab6eb976eb826eb6e6eb5a6eb456eb316eb1d6eb09,
        0x6eaf56eae16eacd6eab96eaa56ea916ea7e6ea6a6ea566ea436ea2f6ea1c6ea0,
        0x96e9f56e9e26e9cf6e9bc6e9a96e9966e9836e9706e95d6e94a6e9386e9256e9,
        0x126e9006e8ed6e8db6e8c86e8b66e8a46e8926e8806e86d6e85b6e8496e8376e,
        0x8266e8146e8026e7f06e7df6e7cd6e7bb6e7aa6e7986e7876e7766e7646e7536,
        0xe7426e7316e7206e70f6e6fe6e6ed6e6dc6e6cb6e6bb6e6aa6e6996e6896e678,
        0x6e6686e6576e6476e6376e6266e6166e6066e5f66e5e66e5d66e5c66e5b66e5a,
        0x66e5976e5876e5776e5686e5586e5486e5396e52a6e51a6e50b6e4fc6e4ec6e4,
        0xdd6e4ce6e4bf6e4b06e4a16e4926e4836e4756e4666e4576e4496e43a6e42c6e,
        0x41d6e40f6e4006e3f26e3e46e3d56e3c76e3b96e3ab6e39d6e38f6e3816e3736,
        0xe3656e3586e34a6e33c6e32f6e3216e3146e3066e2f96e2eb6e2de6e2d16e2c4,
        0x6e2b76e2a96e29c6e28f6e2826e2766e2696e25c6e24f6e2426e2366e2296e21,
        0xd6e2106e2046e1f76e1eb6e1df6e1d26e1c66e1ba6e1ae6e1a26e1966e18a6e1,
        0x7e6e1726e1666e15b6e14f6e1436e1386e12c6e1216e1156e10a6e0fe6e0f36e,
        0x0e86e0dd6e0d16e0c66e0bb6e0b06e0a56e09a6e08f6e0856e07a6e06f6e0646,
        0xe05a6e04f6e0456e03a6e0306e0256e01b6e0116e0076dffc6dff26dfe86dfde,
        0x6dfd46dfca6dfc06dfb76dfad6dfa36df996df906df866df7d6df736df6a6df6,
        0x06df576df4e6df456df3b6df326df296df206df176df0e6df056defc6def46de,
        0xeb6dee26ded96ded16dec86dec06deb76deaf6dea76de9e6de966de8e6de866d,
        0xe7e6de766de6e6de666de5e6de566de4e6de466de3f6de376de2f6de286de206,
        0xde196de116de0a6de036ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb56ddaf6dda86dda16dd9b6dd946dd8e6dd876dd816dd7b6dd756dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3e6dd396dd336dd2d6dd286dd,
        0x226dd1d6dd176dd126dd0c6dd076dd026dcfd6dcf76dcf26dced6dce86dce36d,
        0xcdf6dcda6dcd56dcd06dccb6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca46dc9f6dc9b6dc976dc936dc8f6dc8b6dc876dc846dc806dc7c6dc796dc75,
        0x6dc716dc6e6dc6b6dc676dc646dc616dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 214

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
        checkHeight grid (reachTick 151 214) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 214 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 214 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 214 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 214 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 214 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 214 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 214 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 214 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 214 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 214 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P214
