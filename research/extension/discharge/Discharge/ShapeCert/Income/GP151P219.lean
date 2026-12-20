import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P219

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007ebb57ead67e9737e79b7e5657e2f07e03c7dd6d7da877d7977d4a47d1b,
        0xc7cedc7cc087c9427c6907c3ee7c1607bee27bc757ba1a7b7d27b5987b36d7b1,
        0x527af477ad487ab577a9727a7997a5cd7a40d7a2567a0aa79f0779d6f79bdf79,
        0xa58798d979762795f37948c7932c791d27907f78f3278dec78cab78b7178a3b7,
        0x890b787e1786bb7859a7847e7836678253781447803977f3277e2f77d3077c34,
        0x77b3c77a4877957778697777e77697775b2774d1773f2773167723d771667709,
        0x376fc176ef376e2676d5c76c9476bcf76b0c76a4a7698c768cf768147675b766,
        0xa4765ef7653c7648a763db7632d76281761d77612e7608775fe175f3d75e9b75,
        0xdfa75d5a75cbc75c2075b8575aeb75a52759bb7592575891757fe7576c756db7,
        0x564b755bd7552f754a3754187538e753067527e751f775172750ed7506974fe7,
        0x74f6574ee574e6574de674d6874ceb74c6f74bf474b7a74b0074a8874a107499,
        0x974923748ae74839747c674753746e17466f745ff7458f7451f744b174443743,
        0xd67436a742fe7429374229741bf74156740ee740867401f73fb873f5273eed73,
        0xe8873e2473dc173d5e73cfb73c9973c3873bd873b7773b1873ab973a5a739fc7,
        0x399f73942738e5738897382e737d3737787371e736c57366c73613735bb73564,
        0x7350c734b67345f7340a733b47335f7330b732b77326373210731bd7316a7311,
        0x8730c7730757302472fd472f8472f3472ee572e9672e4872df972dac72d5e72d,
        0x1172cc472c7872c2c72be072b9572b4a72aff72ab572a6b72a22729d87298f72,
        0x947728fe728b67286f72827727e072799727537270d726c7726827263c725f77,
        0x25b37256e7252a724e7724a3724607241d723da723987235672314722d272291,
        0x722507220f721cf7218f7214f7210f720cf72090720517201371fd471f9671f5,
        0x871f1a71edd71e9f71e6271e2671de971dad71d7171d3571cf971cbe71c8371c,
        0x4871c0d71bd371b9871b5e71b2471aeb71ab171a7871a3f71a06719ce7199571,
        0x95d71925718ee718b67187f7184871811717da717a37176d7173771701716cb7,
        0x1696716607162b715f6715c17158d7155871524714f0714bc714887145471421,
        0x713ee713bb713887135571323712f1712be7128c7125b71229711f7711c67119,
        0x5711647113371102710d2710a271071710417101270fe270fb270f8370f5470f,
        0x2570ef670ec770e9870e6a70e3c70e0d70ddf70db270d8470d5670d2970cfc70,
        0xcce70ca170c7570c4870c1b70bef70bc370b9670b6a70b3f70b1370ae770abc7,
        0x0a9070a6570a3a70a0f709e5709ba7098f709657093b70911708e7708bd70893,
        0x708697084070817707ed707c47079b707727074a70721706f9706d0706a87068,
        0x0706587063070608705e1705b9705927056a705437051c704f5704cf704a8704,
        0x817045b704347040e703e8703c27039c70376703517032b70306702e0702bb70,
        0x296702717024c7022770202701de701b970195701717014d7012970105700e17,
        0x00bd7009970076700527002f7000c6ffe96ffc66ffa36ff806ff5d6ff3a6ff18,
        0x6fef56fed36feb16fe8f6fe6d6fe4b6fe296fe076fde56fdc46fda26fd816fd6,
        0x06fd3f6fd1d6fcfc6fcdc6fcbb6fc9a6fc796fc596fc386fc186fbf86fbd86fb,
        0xb76fb976fb786fb586fb386fb186faf96fad96faba6fa9b6fa7b6fa5c6fa3d6f,
        0xa1e6fa006f9e16f9c26f9a46f9856f9676f9486f92a6f90c6f8ee6f8d06f8b26,
        0xf8946f8766f8596f83b6f81d6f8006f7e36f7c56f7a86f78b6f76e6f7516f734,
        0x6f7176f6fb6f6de6f6c26f6a56f6896f66c6f6506f6346f6186f5fc6f5e06f5c,
        0x46f5a86f58d6f5716f5566f53a6f51f6f5036f4e86f4cd6f4b26f4976f47c6f4,
        0x616f4466f42c6f4116f3f66f3dc6f3c26f3a76f38d6f3736f3596f33f6f3256f,
        0x30b6f2f16f2d76f2bd6f2a46f28a6f2716f2576f23e6f2256f20b6f1f26f1d96,
        0xf1c06f1a76f18e6f1766f15d6f1446f12c6f1136f0fb6f0e26f0ca6f0b26f09a,
        0x6f0826f0696f0516f03a6f0226f00a6eff26efdb6efc36efac6ef946ef7d6ef6,
        0x56ef4e6ef376ef206ef096eef26eedb6eec46eead6ee976ee806ee696ee536ee,
        0x3c6ee266ee0f6edf96ede36edcd6edb76eda16ed8b6ed756ed5f6ed496ed336e,
        0xd1e6ed086ecf36ecdd6ecc86ecb26ec9d6ec886ec736ec5e6ec496ec346ec1f6,
        0xec0a6ebf56ebe06ebcc6ebb76eba26eb8e6eb796eb656eb516eb3c6eb286eb14,
        0x6eb006eaec6ead86eac46eab06ea9d6ea896ea756ea616ea4e6ea3a6ea276ea1,
        0x46ea006e9ed6e9da6e9c76e9b36e9a06e98d6e97b6e9686e9556e9426e92f6e9,
        0x1d6e90a6e8f86e8e56e8d36e8c06e8ae6e89c6e88a6e8776e8656e8536e8416e,
        0x82f6e81e6e80c6e7fa6e7e86e7d76e7c56e7b46e7a26e7916e77f6e76e6e75d6,
        0xe74c6e73a6e7296e7186e7076e6f66e6e56e6d56e6c46e6b36e6a36e6926e681,
        0x6e6716e6606e6506e6406e62f6e61f6e60f6e5ff6e5ef6e5df6e5cf6e5bf6e5a,
        0xf6e59f6e58f6e5806e5706e5606e5516e5416e5326e5236e5136e5046e4f56e4,
        0xe66e4d66e4c76e4b86e4a96e49a6e48c6e47d6e46e6e45f6e4516e4426e4336e,
        0x4256e4166e4086e3fa6e3eb6e3dd6e3cf6e3c16e3b36e3a56e3976e3896e37b6,
        0xe36d6e35f6e3516e3446e3366e3296e31b6e30d6e3006e2f36e2e56e2d86e2cb,
        0x6e2be6e2b06e2a36e2966e2896e27c6e2706e2636e2566e2496e23d6e2306e22,
        0x36e2176e20a6e1fe6e1f26e1e56e1d96e1cd6e1c06e1b46e1a86e19c6e1906e1,
        0x846e1786e16d6e1616e1556e1496e13e6e1326e1276e11b6e1106e1046e0f96e,
        0x0ee6e0e26e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e0806e0756e06a6,
        0xe05f6e0556e04a6e0406e0356e02b6e0216e0166e00c6e0026dff86dfee6dfe4,
        0x6dfda6dfd06dfc66dfbc6dfb26dfa86df9f6df956df8b6df826df786df6f6df6,
        0x56df5c6df536df496df406df376df2e6df256df1c6df136df0a6df016def86de,
        0xef6dee76dede6ded56decd6dec46debc6deb36deab6dea36de9a6de926de8a6d,
        0xe826de7a6de726de6a6de626de5a6de526de4a6de436de3b6de336de2c6de246,
        0xde1d6de156de0e6de066ddff6ddf86ddf16ddea6dde26dddb6ddd46ddcd6ddc7,
        0x6ddc06ddb96ddb26ddac6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x26dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3c6dd366dd306dd2b6dd,
        0x256dd1f6dd1a6dd156dd0f6dd0a6dd056dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd36dcce6dcc96dcc56dcc06dcbb6dcb76dcb36dcae6dcaa6,
        0xdca66dca26dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc666dc626dc5f6dc5c6dc596dc566dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc176dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7ebda7eb457ea227e8837e67b7e4247e18e7decc7dbf17d9067d6147d3277d04,
        0x37cd6a7ca9d7c7e27c5387c2a07c01b7bda57bb427b8f17b6b07b47e7b25b7b0,
        0x487ae437ac4c7aa617a8827a6b07a4ea7a32e7a17d79fd679e3879ca479b1979,
        0x9967981c796a97953e793da7927d7912778fd778e8e78d4a78c0d78ad5789a27,
        0x88757874d786297850b783f1782db781ca780bd77fb577eb077daf77cb177bb7,
        0x77ac1779ce778df777f37770a77624775417746177383772a9771d1770fc7702,
        0x976f5976e8c76dc076cf876c3176b6d76aab769ea7692d76871767b7766ff766,
        0x4976595764e37643276384762d77622b76182760da7603475f8f75eec75e4a75,
        0xdaa75d0b75c6e75bd275b3775a9e75a0775970758db75847757b475723756937,
        0x560475576754e97545e753d37534a752c27523a751b47512f750ab7502874fa6,
        0x74f2574ea474e2574da774d2a74cad74c3174bb774b3d74ac474a4c749d57495,
        0xe748e874873747ff7478c7471a746a874637745c674557744e87447a7440d743,
        0xa074334742c87425e741f47418a74122740ba7405273feb73f8573f1f73eba73,
        0xe5673df273d8f73d2c73cca73c6973c0873ba773b4773ae873a8973a2b739cd7,
        0x397073913738b77385c73800737a67374b736f27369873640735e77358f73538,
        0x734e17348a73434733df7338a73335732e17328d73239731e67319373141730e,
        0xf7309e7304d72ffc72fac72f5c72f0d72ebd72e6f72e2072dd272d8572d3872c,
        0xeb72c9e72c5272c0672bbb72b6f72b2572ada72a9072a46729fd729b47296b72,
        0x922728da728927284b72804727bd7277672730726ea726a47265f7261a725d57,
        0x25917254c72508724c5724817243e723fc723b97237772335722f3722b272271,
        0x72230721ef721af7216f7212f720ef720b0720717203271ff371fb571f7771f3,
        0x971efb71ebe71e8171e4471e0771dcb71d8f71d5371d1771cdc71ca071c6571c,
        0x2a71bf071bb571b7b71b4171b0871ace71a9571a5c71a23719ea719b27197971,
        0x94171909718d27189a718637182c717f5717bf71788717527171c716e6716b07,
        0x167b7164671610715dc715a7715727153e7150a714d6714a27146e7143b71407,
        0x713d4713a17136f7133c7130a712d7712a5712737124271210711df711ad7117,
        0xc7114c7111b710ea710ba7108a710597102970ffa70fca70f9b70f6b70f3c70f,
        0x0d70ede70eb070e8170e5370e2470df670dc870d9b70d6d70d3f70d1270ce570,
        0xcb870c8b70c5e70c3270c0570bd970bac70b8070b5470b2970afd70ad170aa67,
        0x0a7b70a5070a25709fa709cf709a57097a7095070926708fc708d2708a87087e,
        0x708557082b70802707d9707b0707877075e707357070d706e4706bc706947066,
        0xc706447061c705f4705cd705a57057e705577053070509704e2704bb70495704,
        0x6e7044870421703fb703d5703af70389703647033e70318702f3702ce702a870,
        0x2837025e7023a70215701f0701cc701a7701837015f7013b70117700f3700cf7,
        0x00ab7008870064700417001d6fffa6ffd76ffb46ff916ff6e6ff4c6ff296ff07,
        0x6fee46fec26fea06fe7e6fe5c6fe3a6fe186fdf66fdd56fdb36fd926fd706fd4,
        0xf6fd2e6fd0d6fcec6fccb6fcaa6fc8a6fc696fc496fc286fc086fbe86fbc76fb,
        0xa76fb876fb686fb486fb286fb096fae96faca6faaa6fa8b6fa6c6fa4d6fa2e6f,
        0xa0f6f9f06f9d16f9b36f9946f9766f9576f9396f91b6f8fd6f8df6f8c16f8a36,
        0xf8856f8676f84a6f82c6f80f6f7f16f7d46f7b76f79a6f77d6f7606f7436f726,
        0x6f7096f6ec6f6d06f6b36f6976f67b6f65e6f6426f6266f60a6f5ee6f5d26f5b,
        0x66f59b6f57f6f5636f5486f52c6f5116f4f66f4db6f4bf6f4a46f4896f46f6f4,
        0x546f4396f41e6f4046f3e96f3cf6f3b46f39a6f3806f3666f34c6f3326f3186f,
        0x2fe6f2e46f2ca6f2b06f2976f27d6f2646f24b6f2316f2186f1ff6f1e66f1cd6,
        0xf1b46f19b6f1826f1696f1516f1386f11f6f1076f0ef6f0d66f0be6f0a66f08e,
        0x6f0756f05d6f0466f02e6f0166effe6efe66efcf6efb76efa06ef886ef716ef5,
        0xa6ef436ef2b6ef146eefd6eee66eecf6eeb96eea26ee8b6ee756ee5e6ee476ee,
        0x316ee1b6ee046edee6edd86edc26edac6ed966ed806ed6a6ed546ed3e6ed296e,
        0xd136ecfd6ece86ecd26ecbd6eca86ec936ec7d6ec686ec536ec3e6ec296ec146,
        0xebff6ebeb6ebd66ebc16ebad6eb986eb846eb6f6eb5b6eb476eb326eb1e6eb0a,
        0x6eaf66eae26eace6eaba6eaa66ea936ea7f6ea6b6ea586ea446ea316ea1d6ea0,
        0xa6e9f76e9e36e9d06e9bd6e9aa6e9976e9846e9716e95e6e94b6e9396e9266e9,
        0x136e9016e8ee6e8dc6e8ca6e8b76e8a56e8936e8816e86e6e85c6e84a6e8386e,
        0x8276e8156e8036e7f16e7e06e7ce6e7bc6e7ab6e7996e7886e7776e7656e7546,
        0xe7436e7326e7216e7106e6ff6e6ee6e6dd6e6cc6e6bc6e6ab6e69a6e68a6e679,
        0x6e6696e6586e6486e6386e6276e6176e6076e5f76e5e76e5d76e5c76e5b76e5a,
        0x76e5976e5886e5786e5686e5596e5496e53a6e52a6e51b6e50c6e4fc6e4ed6e4,
        0xde6e4cf6e4c06e4b16e4a26e4936e4846e4756e4676e4586e4496e43b6e42c6e,
        0x41e6e40f6e4016e3f36e3e46e3d66e3c86e3ba6e3ac6e39e6e3906e3826e3746,
        0xe3666e3586e34b6e33d6e32f6e3226e3146e3076e2f96e2ec6e2df6e2d16e2c4,
        0x6e2b76e2aa6e29d6e2906e2836e2766e2696e25c6e2506e2436e2366e22a6e21,
        0xd6e2116e2046e1f86e1eb6e1df6e1d36e1c76e1ba6e1ae6e1a26e1966e18a6e1,
        0x7e6e1736e1676e15b6e14f6e1446e1386e12c6e1216e1156e10a6e0ff6e0f36e,
        0x0e86e0dd6e0d26e0c76e0bc6e0b16e0a66e09b6e0906e0856e07a6e06f6e0656,
        0xe05a6e0506e0456e03b6e0306e0266e01b6e0116e0076dffd6dff36dfe96dfdf,
        0x6dfd56dfcb6dfc16dfb76dfad6dfa36df9a6df906df866df7d6df736df6a6df6,
        0x16df576df4e6df456df3c6df326df296df206df176df0e6df056defd6def46de,
        0xeb6dee26deda6ded16dec96dec06deb86deaf6dea76de9e6de966de8e6de866d,
        0xe7e6de766de6e6de666de5e6de566de4e6de466de3f6de376de2f6de286de206,
        0xde196de116de0a6de036ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb66ddaf6dda86dda26dd9b6dd946dd8e6dd886dd816dd7b6dd756dd6,
        0xe6dd686dd626dd5c6dd566dd506dd4a6dd446dd3f6dd396dd336dd2d6dd286dd,
        0x226dd1d6dd176dd126dd0c6dd076dd026dcfd6dcf86dcf26dced6dce86dce36d,
        0xcdf6dcda6dcd56dcd06dccc6dcc76dcc26dcbe6dcb96dcb56dcb06dcac6dca86,
        0xdca46dc9f6dc9b6dc976dc936dc8f6dc8b6dc886dc846dc806dc7c6dc796dc75,
        0x6dc716dc6e6dc6b6dc676dc646dc616dc5d6dc5a6dc576dc546dc516dc4e6dc4,
        0xb6dc486dc456dc436dc406dc3d6dc3b6dc386dc366dc336dc316dc2f6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1b6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0f6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 219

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
        checkHeight grid (reachTick 151 219) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 219 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 219 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 219 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 219 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 219 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 219 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 219 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 219 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 219 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 219 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P219
