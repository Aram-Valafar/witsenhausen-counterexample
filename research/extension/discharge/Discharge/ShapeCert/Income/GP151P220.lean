import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P220

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007efa97eeac7ed177eb037e88a7e5d17e2da7dfcc7dcac7d9867d6647d35,
        0x17d04b7cd567ca727c7a67c4ed7c24a7bfba7bd3c7bad37b87d7b6377b4017b1,
        0xdd7afc87adc17abc97a9dd7a7ff7a62d7a4677a2ab7a0fc79f5479db879c2579,
        0xa9a799197979f7962d794c37936179205790b078f6178e1a78cd778b9b78a647,
        0x893278806786e0785bd784a07838778273781637805777f4f77e4b77d4b77c4f,
        0x77b5677a617796f7788077795776ad775c8774e6774067732a772507717a770a,
        0x576fd376f0476e3776d6d76ca576bdf76b1b76a5a7699b768dd7682276769766,
        0xb2765fd7654976497763e8763397628d761e37613a7609275fed75f4875ea675,
        0xe0575d6575cc775c2a75b8f75af575a5c759c57592f7589a7580775774756e37,
        0x5654755c575538754ab75420753967530d75286751ff75179750f47507174fee,
        0x74f6c74eeb74e6c74ded74d6f74cf274c7674bfa74b8074b0774a8e74a167499,
        0xf74929748b47483f747cb74758746e674675746047459474525744b674448743,
        0xdb7436f74303742987422d741c47415b740f27408a7402373fbd73f5773ef173,
        0xe8c73e2873dc573d6273cff73c9d73c3c73bdb73b7b73b1c73abd73a5e73a007,
        0x39a273945738e97388d73831737d67377c73722736c87366f73617735bf73567,
        0x73510734b9734637340d733b7733627330e732ba7326673213731c07316d7311,
        0xb730c9730787302772fd772f8772f3772ee872e9972e4a72dfc72dae72d6172d,
        0x1472cc772c7a72c2e72be372b9772b4c72b0272ab772a6d72a24729da7299272,
        0x94972901728b97287172829727e27279c727557270f726c9726847263e725f97,
        0x25b5725707252c724e9724a5724627241f723dc7239a7235872316722d472293,
        0x7225272211721d1721907215072111720d172092720537201471fd671f9871f5,
        0xa71f1c71ede71ea171e6471e2771deb71dae71d7271d3671cfb71cbf71c8471c,
        0x4971c0f71bd471b9a71b6071b2671aec71ab371a7a71a4171a08719cf7199771,
        0x95f71927718ef718b7718807184971812717db717a57176e7173871702716cc7,
        0x1697716617162c715f7715c27158e7155971525714f1714bd714897145671422,
        0x713ef713bc713897135671324712f2712bf7128d7125c7122a711f8711c77119,
        0x6711657113471103710d3710a371072710427101370fe370fb370f8470f5570f,
        0x2670ef770ec870e9970e6b70e3c70e0e70de070db270d8570d5770d2a70cfc70,
        0xccf70ca270c7570c4970c1c70bf070bc370b9770b6b70b3f70b1470ae870abd7,
        0x0a9170a6670a3b70a10709e5709bb70990709667093b70911708e7708be70894,
        0x7086a7084170817707ee707c57079c707737074a70722706f9706d1706a97068,
        0x1706597063170609705e1705ba705927056b705447051d704f6704cf704a8704,
        0x827045b704357040f703e9703c37039d70377703517032c70306702e1702bc70,
        0x297702727024d7022870203701de701ba70196701717014d7012970105700e17,
        0x00be7009a7007670053700307000c6ffe96ffc66ffa36ff806ff5e6ff3b6ff18,
        0x6fef66fed46feb16fe8f6fe6d6fe4b6fe296fe086fde66fdc46fda36fd816fd6,
        0x06fd3f6fd1e6fcfd6fcdc6fcbb6fc9a6fc7a6fc596fc396fc186fbf86fbd86fb,
        0xb86fb986fb786fb586fb386fb196faf96fada6faba6fa9b6fa7c6fa5d6fa3e6f,
        0xa1f6fa006f9e16f9c36f9a46f9856f9676f9496f92a6f90c6f8ee6f8d06f8b26,
        0xf8946f8776f8596f83b6f81e6f8006f7e36f7c66f7a96f78b6f76e6f7516f735,
        0x6f7186f6fb6f6de6f6c26f6a56f6896f66d6f6516f6346f6186f5fc6f5e06f5c,
        0x56f5a96f58d6f5716f5566f53a6f51f6f5046f4e96f4cd6f4b26f4976f47c6f4,
        0x616f4476f42c6f4116f3f76f3dc6f3c26f3a76f38d6f3736f3596f33f6f3256f,
        0x30b6f2f16f2d76f2be6f2a46f28a6f2716f2586f23e6f2256f20c6f1f36f1d96,
        0xf1c06f1a86f18f6f1766f15d6f1456f12c6f1136f0fb6f0e36f0ca6f0b26f09a,
        0x6f0826f06a6f0526f03a6f0226f00a6eff26efdb6efc36efac6ef946ef7d6ef6,
        0x66ef4e6ef376ef206ef096eef26eedb6eec46eead6ee976ee806ee696ee536ee,
        0x3c6ee266ee106edf96ede36edcd6edb76eda16ed8b6ed756ed5f6ed496ed346e,
        0xd1e6ed086ecf36ecdd6ecc86ecb36ec9d6ec886ec736ec5e6ec496ec346ec1f6,
        0xec0a6ebf56ebe06ebcc6ebb76eba36eb8e6eb7a6eb656eb516eb3d6eb286eb14,
        0x6eb006eaec6ead86eac46eab06ea9d6ea896ea756ea626ea4e6ea3b6ea276ea1,
        0x46ea006e9ed6e9da6e9c76e9b46e9a16e98e6e97b6e9686e9556e9426e9306e9,
        0x1d6e90a6e8f86e8e56e8d36e8c06e8ae6e89c6e88a6e8786e8666e8536e8426e,
        0x8306e81e6e80c6e7fa6e7e86e7d76e7c56e7b46e7a26e7916e77f6e76e6e75d6,
        0xe74c6e73b6e7296e7186e7076e6f66e6e66e6d56e6c46e6b36e6a36e6926e681,
        0x6e6716e6606e6506e6406e62f6e61f6e60f6e5ff6e5ef6e5df6e5cf6e5bf6e5a,
        0xf6e59f6e5906e5806e5706e5616e5516e5426e5326e5236e5136e5046e4f56e4,
        0xe66e4d76e4c76e4b86e4a96e49b6e48c6e47d6e46e6e45f6e4516e4426e4346e,
        0x4256e4176e4086e3fa6e3eb6e3dd6e3cf6e3c16e3b36e3a56e3976e3896e37b6,
        0xe36d6e35f6e3526e3446e3366e3296e31b6e30e6e3006e2f36e2e56e2d86e2cb,
        0x6e2be6e2b16e2a36e2966e2896e27d6e2706e2636e2566e2496e23d6e2306e22,
        0x36e2176e20a6e1fe6e1f26e1e56e1d96e1cd6e1c16e1b46e1a86e19c6e1906e1,
        0x846e1786e16d6e1616e1556e1496e13e6e1326e1276e11b6e1106e1046e0f96e,
        0x0ee6e0e36e0d76e0cc6e0c16e0b66e0ab6e0a06e0956e08a6e0806e0756e06a6,
        0xe05f6e0556e04a6e0406e0356e02b6e0216e0166e00c6e0026dff86dfee6dfe4,
        0x6dfda6dfd06dfc66dfbc6dfb26dfa86df9f6df956df8b6df826df786df6f6df6,
        0x56df5c6df536df496df406df376df2e6df256df1c6df136df0a6df016def86de,
        0xef6dee76dede6ded56decd6dec46debc6deb36deab6dea36de9a6de926de8a6d,
        0xe826de7a6de726de6a6de626de5a6de526de4a6de436de3b6de336de2c6de246,
        0xde1d6de156de0e6de066ddff6ddf86ddf16ddea6dde26dddb6ddd46ddcd6ddc7,
        0x6ddc06ddb96ddb26ddac6dda56dd9e6dd986dd916dd8b6dd846dd7e6dd786dd7,
        0x26dd6b6dd656dd5f6dd596dd536dd4d6dd476dd416dd3c6dd366dd306dd2b6dd,
        0x256dd1f6dd1a6dd156dd0f6dd0a6dd056dcff6dcfa6dcf56dcf06dceb6dce66d,
        0xce16dcdc6dcd76dcd36dcce6dcc96dcc56dcc06dcbc6dcb76dcb36dcae6dcaa6,
        0xdca66dca26dc9d6dc996dc956dc916dc8d6dc896dc866dc826dc7e6dc7a6dc77,
        0x6dc736dc706dc6c6dc696dc666dc626dc5f6dc5c6dc596dc566dc526dc4f6dc4,
        0xd6dc4a6dc476dc446dc416dc3f6dc3c6dc3a6dc376dc356dc326dc306dc2e6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1c6dc1a6dc186dc176dc156d,
        0xc136dc126dc116dc0f6dc0e6dc0d6dc0c6dc0a6dc096dc086dc076dc076dc066,
        0xdc056dc046dc046dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7efd57ef2a7eddf7ec087e9c07e7267e44c7e1497de317db0e7d7eb7d4d17d1c,
        0x57cec77cbdb7c9047c6427c3947c0fb7be747bc017b9a27b7557b5177b2ea7b0,
        0xce7aec17acc17aacf7a8ea7a7137a5477a3867a1d17a02579e8479cec79b5d79,
        0x9d77985a796e47957679410792b1791597900778ebc78d7778c3778afe789ca7,
        0x889b787727864d7852d78412782fc781e9780dc77fd277ecc77dca77ccc77bd1,
        0x77adb779e7778f77780a777207763a775567747577398772bd771e47710f7703,
        0xc76f6b76e9d76dd276d0876c4176b7d76aba769fa7693c7687f767c57670d766,
        0x57765a2764f07643f76390762e3762387618e760e67603f75f9a75ef775e5575,
        0xdb475d1575c7875bdc75b4175aa875a1075979758e475850757bd7572c7569b7,
        0x560c7557e754f175466753db75352752c975242751bc75136750b27502f74fad,
        0x74f2c74eab74e2c74dae74d3074cb374c3874bbd74b4374aca74a52749da7496,
        0x4748ee7487974805747927471f746ad7463c745cc7455c744ed7447f74412743,
        0xa574339742cd74262741f87418f74126740be7405773ff073f8973f2473ebf73,
        0xe5a73df673d9373d3073cce73c6d73c0c73bab73b4b73aec73a8d73a2f739d17,
        0x397473917738bb7385f73804737a97374f736f57369c73643735eb735937353b,
        0x734e47348e73438733e27338d73338732e4732907323c731e97319673144730f,
        0x2730a17305072fff72faf72f5f72f0f72ec072e7172e2372dd572d8772d3a72c,
        0xed72ca172c5472c0872bbd72b7272b2772add72a9272a49729ff729b67296d72,
        0x925728dc728957284d72806727bf7277872732726ec726a6726617261c725d77,
        0x25927254e7250a724c77248372440723fd723bb7237972337722f5722b472272,
        0x72231721f1721b07217072130720f1720b2720727203471ff571fb771f7871f3,
        0xb71efd71ec071e8271e4671e0971dcc71d9071d5471d1971cdd71ca271c6771c,
        0x2c71bf171bb771b7d71b4371b0971acf71a9671a5d71a24719eb719b37197b71,
        0x9437190b718d37189c718647182d717f7717c071789717537171d716e7716b27,
        0x167c7164771612715dd715a8715737153f7150b714d7714a37146f7143c71409,
        0x713d5713a3713707133d7130b712d8712a6712747124371211711e0711af7117,
        0xd7114d7111c710eb710bb7108b7105a7102a70ffb70fcb70f9c70f6c70f3d70f,
        0x0e70edf70eb170e8270e5470e2570df770dc970d9c70d6e70d4070d1370ce670,
        0xcb970c8c70c5f70c3270c0670bda70bad70b8170b5570b2970afe70ad270aa77,
        0x0a7c70a5170a26709fb709d0709a57097b7095170926708fc708d2708a97087f,
        0x708557082c70803707da707b0707887075f707367070e706e5706bd706957066,
        0xd706457061d705f5705ce705a67057f705587053070509704e3704bc70495704,
        0x6f7044870422703fc703d6703b07038a703647033e70319702f4702ce702a970,
        0x2847025f7023a70215701f1701cc701a8701837015f7013b70117700f3700cf7,
        0x00ac7008870065700417001e6fffb6ffd86ffb56ff926ff6f6ff4c6ff2a6ff07,
        0x6fee56fec26fea06fe7e6fe5c6fe3a6fe186fdf76fdd56fdb46fd926fd716fd5,
        0x06fd2e6fd0d6fcec6fccc6fcab6fc8a6fc6a6fc496fc296fc086fbe86fbc86fb,
        0xa86fb886fb686fb486fb296fb096faea6faca6faab6fa8c6fa6c6fa4d6fa2e6f,
        0xa0f6f9f16f9d26f9b36f9956f9766f9586f9396f91b6f8fd6f8df6f8c16f8a36,
        0xf8856f8686f84a6f82d6f80f6f7f26f7d46f7b76f79a6f77d6f7606f7436f726,
        0x6f7096f6ed6f6d06f6b46f6976f67b6f65f6f6426f6266f60a6f5ee6f5d26f5b,
        0x76f59b6f57f6f5646f5486f52d6f5116f4f66f4db6f4c06f4a56f48a6f46f6f4,
        0x546f4396f41f6f4046f3e96f3cf6f3b56f39a6f3806f3666f34c6f3326f3186f,
        0x2fe6f2e46f2ca6f2b16f2976f27e6f2646f24b6f2326f2186f1ff6f1e66f1cd6,
        0xf1b46f19b6f1826f16a6f1516f1386f1206f1076f0ef6f0d66f0be6f0a66f08e,
        0x6f0766f05e6f0466f02e6f0166effe6efe76efcf6efb86efa06ef896ef716ef5,
        0xa6ef436ef2c6ef156eefe6eee76eed06eeb96eea26ee8b6ee756ee5e6ee486ee,
        0x316ee1b6ee056edee6edd86edc26edac6ed966ed806ed6a6ed546ed3f6ed296e,
        0xd136ecfe6ece86ecd36ecbd6eca86ec936ec7e6ec686ec536ec3e6ec296ec146,
        0xec006ebeb6ebd66ebc16ebad6eb986eb846eb6f6eb5b6eb476eb336eb1e6eb0a,
        0x6eaf66eae26eace6eaba6eaa76ea936ea7f6ea6b6ea586ea446ea316ea1d6ea0,
        0xa6e9f76e9e46e9d06e9bd6e9aa6e9976e9846e9716e95e6e94c6e9396e9266e9,
        0x146e9016e8ef6e8dc6e8ca6e8b76e8a56e8936e8816e86f6e85c6e84a6e8396e,
        0x8276e8156e8036e7f16e7e06e7ce6e7bc6e7ab6e79a6e7886e7776e7666e7546,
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
        0x6dfd56dfcb6dfc16dfb76dfad6dfa36df9a6df906df876df7d6df736df6a6df6,
        0x16df576df4e6df456df3c6df326df296df206df176df0e6df056defd6def46de,
        0xeb6dee26deda6ded16dec96dec06deb86deaf6dea76de9f6de966de8e6de866d,
        0xe7e6de766de6e6de666de5e6de566de4e6de466de3f6de376de2f6de286de206,
        0xde196de116de0a6de036ddfc6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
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

private def grid := tile 151 220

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
        checkHeight grid (reachTick 151 220) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 220 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 220 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 220 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 220 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 220 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 220 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 220 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 220 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 220 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 220 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P220
