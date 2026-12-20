import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bfd78bf278be278bca78bac78b8878b5d78b2c78af478ab778a7378a2,
        0xb789dc789887892f788d17886e788067879a7872a786b57863d785c178542784,
        0xbf78439783b178325782977820778174780e07804977fb177f1777e7b77ddf77,
        0xd4177ca277c0277b6177ac077a1e7797b778d87783477791776ed77649775a47,
        0x75007745c773b87731477270771cd7712a7708776fe576f4376ea276e0176d61,
        0x76cc176c2276b8376ae576a48769ab7690f76874767d97673f766a67660e7657,
        0x6764df76449763b47631f7628b761f876166760d57604475fb475f2575e9775e,
        0x0a75d7d75cf175c6675bdc75b5275ac975a41759ba75934758ae7582a757a675,
        0x722756a07561e7559d7551d7549d7541e753a075323752a67522a751af751357,
        0x50bb7504274fc974f5274edb74e6574def74d7a74d0674c9274c1f74bad74b3b,
        0x74aca74a59749e97497a7490c7489e74830747c474757746ec7468174616745a,
        0xd74543744db744737440b743a47433d742d8742727420d741a974145740e2740,
        0x7f7401d73fbb73f5a73ef973e9973e3973dda73d7b73d1d73cbf73c6273c0573,
        0xba873b4c73af173a9673a3b739e1739877392e738d57387d73825737cd737767,
        0x371f736c9736737361d735c8735747351f734cb7347873425733d2733807332e,
        0x732dc7328b7323a731e9731997314a730fa730ab7305c7300e72fc072f7272f2,
        0x572ed872e8b72e3f72df372da772d5c72d1172cc672c7c72c3272be872b9f72b,
        0x5672b0d72ac572a7c72a34729ed729a67295f72918728d27288b728467280072,
        0x7bb7277672731726ed726a97266572621725de7259b7255872516724d3724917,
        0x24507240e723cd7238c7234b7230b722cb7228b7224b7220c721cc7218d7214f,
        0x72110720d272094720567201871fdb71f9e71f6171f2471ee871eac71e7071e3,
        0x471df971dbd71d8271d4771d0d71cd271c9871c5e71c2471beb71bb171b7871b,
        0x3f71b0671ace71a9571a5d71a25719ed719b67197e7194771910718d9718a371,
        0x86c7183671800717ca717947175f7172a716f4716bf7168b7165671622715ed7,
        0x15b971586715527151e714eb714b871485714527141f713ed713ba7138871356,
        0x71324712f3712c1712907125f7122e711fd711cc7119b7116b7113b7110b710d,
        0xb710ab7107b7104c7101d70fee70fbf70f9070f6170f3270f0470ed670ea870e,
        0x7a70e4c70e1e70df170dc370d9670d6970d3c70d0f70ce270cb670c8970c5d70,
        0xc3170c0570bd970bad70b8270b5670b2b70b0070ad570aaa70a7f70a5470a2a7,
        0x09ff709d5709ab70981709577092d70903708da708b0708877085e708357080c,
        0x707e3707bb707927076a7074170719706f1706c9706a17067a706527062b7060,
        0x3705dc705b57058e705677054070519704f3704cc704a6704807045a70434704,
        0x0e703e8703c27039d70377703527032d70308702e3702be70299702747025070,
        0x22b70207701e2701be7019a70176701527012e7010b700e7700c4700a07007d7,
        0x005a70037700146fff16ffce6ffab6ff896ff666ff446ff226feff6fedd6febb,
        0x6fe996fe786fe566fe346fe136fdf16fdd06fdaf6fd8e6fd6d6fd4c6fd2b6fd0,
        0xa6fce96fcc96fca86fc886fc676fc476fc276fc076fbe76fbc76fba76fb876fb,
        0x686fb486fb296fb096faea6facb6faac6fa8d6fa6e6fa4f6fa306fa126f9f36f,
        0x9d46f9b66f9986f9796f95b6f93d6f91f6f9016f8e36f8c56f8a86f88a6f86d6,
        0xf84f6f8326f8156f7f76f7da6f7bd6f7a06f7836f7676f74a6f72d6f7116f6f4,
        0x6f6d86f6bb6f69f6f6836f6676f64b6f62f6f6136f5f76f5db6f5c06f5a46f58,
        0x96f56d6f5526f5376f51b6f5006f4e56f4ca6f4af6f4946f47a6f45f6f4446f4,
        0x2a6f40f6f3f56f3db6f3c06f3a66f38c6f3726f3586f33e6f3246f30b6f2f16f,
        0x2d76f2be6f2a46f28b6f2716f2586f23f6f2266f20d6f1f46f1db6f1c26f1a96,
        0xf1916f1786f15f6f1476f12e6f1166f0fe6f0e56f0cd6f0b56f09d6f0856f06d,
        0x6f0556f03d6f0266f00e6eff76efdf6efc86efb06ef996ef826ef6a6ef536ef3,
        0xc6ef256ef0e6eef76eee16eeca6eeb36ee9c6ee866ee6f6ee596ee436ee2c6ee,
        0x166ee006edea6edd46edbe6eda86ed926ed7c6ed666ed516ed3b6ed256ed106e,
        0xcfa6ece56ecd06ecbb6eca56ec906ec7b6ec666ec516ec3c6ec276ec136ebfe6,
        0xebe96ebd56ebc06ebac6eb976eb836eb6e6eb5a6eb466eb326eb1e6eb0a6eaf6,
        0x6eae26eace6eaba6eaa76ea936ea7f6ea6c6ea586ea456ea316ea1e6ea0b6e9f,
        0x86e9e46e9d16e9be6e9ab6e9986e9866e9736e9606e94d6e93b6e9286e9166e9,
        0x036e8f16e8de6e8cc6e8ba6e8a76e8956e8836e8716e85f6e84d6e83b6e82a6e,
        0x8186e8066e7f46e7e36e7d16e7c06e7ae6e79d6e78c6e77a6e7696e7586e7476,
        0xe7366e7256e7146e7036e6f26e6e16e6d16e6c06e6af6e69f6e68e6e67e6e66d,
        0x6e65d6e64d6e63c6e62c6e61c6e60c6e5fc6e5ec6e5dc6e5cc6e5bc6e5ad6e59,
        0xd6e58d6e57d6e56e6e55e6e54f6e53f6e5306e5216e5126e5026e4f36e4e46e4,
        0xd56e4c66e4b76e4a86e4996e48a6e47c6e46d6e45e6e4506e4416e4336e4246e,
        0x4166e4086e3f96e3eb6e3dd6e3cf6e3c16e3b36e3a56e3976e3896e37b6e36d6,
        0xe35f6e3526e3446e3366e3296e31b6e30e6e3016e2f36e2e66e2d96e2cc6e2be,
        0x6e2b16e2a46e2976e28a6e27e6e2716e2646e2576e24b6e23e6e2316e2256e21,
        0x86e20c6e1ff6e1f36e1e76e1db6e1ce6e1c26e1b66e1aa6e19e6e1926e1866e1,
        0x7a6e16f6e1636e1576e14c6e1406e1346e1296e11d6e1126e1076e0fb6e0f06e,
        0x0e56e0da6e0cf6e0c46e0b96e0ae6e0a36e0986e08d6e0826e0786e06d6e0626,
        0xe0586e04d6e0436e0386e02e6e0246e0196e00f6e0056dffb6dff16dfe76dfdd,
        0x6dfd36dfc96dfbf6dfb56dfac6dfa26df986df8f6df856df7c6df726df696df5,
        0xf6df566df4d6df446df3a6df316df286df1f6df166df0d6df056defc6def36de,
        0xea6dee26ded96ded06dec86debf6deb76deaf6dea66de9e6de966de8e6de866d,
        0xe7d6de756de6d6de666de5e6de566de4e6de466de3f6de376de2f6de286de206,
        0xde196de126de0a6de036ddfc6ddf56dded6dde66dddf6ddd86ddd16ddca6ddc4,
        0x6ddbd6ddb66ddaf6dda96dda26dd9c6dd956dd8f6dd886dd826dd7c6dd756dd6,
        0xf6dd696dd636dd5d6dd576dd516dd4b6dd456dd3f6dd3a6dd346dd2e6dd296dd,
        0x236dd1e6dd186dd136dd0d6dd086dd036dcfe6dcf86dcf36dcee6dce96dce46d,
        0xce06dcdb6dcd66dcd16dccc6dcc86dcc36dcbf6dcba6dcb66dcb16dcad6dca96,
        0xdca56dca06dc9c6dc986dc946dc906dc8c6dc896dc856dc816dc7d6dc7a6dc76,
        0x6dc726dc6f6dc6c6dc686dc656dc626dc5e6dc5b6dc586dc556dc526dc4f6dc4,
        0xc6dc496dc466dc446dc416dc3e6dc3c6dc396dc376dc346dc326dc306dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc106dc0f6dc0e6dc0d6dc0b6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfe78bf878bea78bd678bbb78b9a78b7278b4478b1078ad678a9578a4f78a0,
        0x3789b27895b789007889f7883a787d078762786ef78679785ff7858178500784,
        0x7c783f57836b782de7824f781bd7812a7809477ffd77f6377ec977e2d77d9077,
        0xcf177c5277bb177b1077a6e779cc7792977886777e27773e7769a775f6775527,
        0x74ad7740977366772c27721e7717b770d87703676f9476ef276e5176db076d10,
        0x76c7176bd276b3476a96769f97695d768c1768267678c766f27665a765c27652,
        0xa76494763fe76369762d576242761af7611d7608c75ffc75f6c75ede75e5075d,
        0xc375d3775cab75c2175b9775b0d75a85759fe75977758f17586c757e77576475,
        0x6e17565f755dd7555c754dd7545d753df75361752e475268751ed75172750f87,
        0x507e7500574f8d74f1674e9f74e2974db474d4074ccc74c5874be674b7374b02,
        0x74a9174a21749b274943748d574867747fa7478d74721746b67464c745e17457,
        0x87450f744a67443f743d7743717430a742a574240741db7417774113740b0740,
        0x4e73fec73f8a73f2973ec973e6973e0973daa73d4c73cee73c9073c3373bd673,
        0xb7a73b1e73ac373a6873a0e739b47395b73901738a973851737f9737a17374b7,
        0x36f47369e73648735f37359e73549734f5734a27344e733fb733a97335773305,
        0x732b37326273212731c17317173122730d3730847303572fe772f9972f4c72ef,
        0xe72eb272e6572e1972dcd72d8272d3772cec72ca172c5772c0d72bc472b7a72b,
        0x3172ae972aa072a5872a11729c9729827293b728f5728ae7286872823727dd72,
        0x798727547270f726cb726877264372600725bc7257972537724f4724b2724707,
        0x242f723ee723ac7236c7232b722eb722ab7226b7222b721ec721ad7216e7212f,
        0x720f1720b3720757203771ffa71fbd71f8071f4371f0671eca71e8e71e5271e1,
        0x671ddb71da071d6571d2a71cef71cb571c7b71c4171c0771bce71b9571b5b71b,
        0x2371aea71ab171a7971a4171a09719d17199a719637192c718f5718be7188771,
        0x8517181b717e5717af7177a717447170f716da716a5716707163c71608715d37,
        0x159f7156c7153871505714d17149e7146b7143971406713d4713a17136f7133d,
        0x7130b712da712a8712777124671215711e4711b4711837115371123710f3710c,
        0x37109371064710347100570fd670fa770f7870f4a70f1b70eed70ebf70e9170e,
        0x6370e3570e0770dda70dac70d7f70d5270d2570cf970ccc70c9f70c7370c4770,
        0xc1b70bef70bc370b9770b6c70b4170b1570aea70abf70a9470a6970a3f70a147,
        0x09ea709c0709967096c7094270918708ef708c57089c708737084970821707f8,
        0x707cf707a67077e707557072d70705706dd706b57068d706667063e70617705f,
        0x0705c8705a17057a705537052d70506704e0704b9704937046d7044770421703,
        0xfb703d5703b07038a703657033f7031a702f5702d0702ab70286702627023d70,
        0x219701f4701d0701ac7018870164701407011d700f9700d5700b27008f7006b7,
        0x004870025700026ffdf6ffbd6ff9a6ff786ff556ff336ff116feee6fecc6feaa,
        0x6fe896fe676fe456fe246fe026fde16fdbf6fd9e6fd7d6fd5c6fd3b6fd1a6fcf,
        0xa6fcd96fcb86fc986fc776fc576fc376fc176fbf76fbd76fbb76fb976fb786fb,
        0x586fb386fb196fafa6fada6fabb6fa9c6fa7d6fa5e6fa406fa216fa026f9e46f,
        0x9c56f9a76f9886f96a6f94c6f92e6f9106f8f26f8d46f8b76f8996f87b6f85e6,
        0xf8416f8236f8066f7e96f7cc6f7af6f7926f7756f7586f73b6f71f6f7026f6e6,
        0x6f6c96f6ad6f6916f6756f6596f63d6f6216f6056f5e96f5cd6f5b26f5966f57,
        0xb6f55f6f5446f5296f50e6f4f36f4d86f4bd6f4a26f4876f46c6f4526f4376f4,
        0x1d6f4026f3e86f3cd6f3b36f3996f37f6f3656f34b6f3316f3176f2fe6f2e46f,
        0x2ca6f2b16f2976f27e6f2656f24c6f2326f2196f2006f1e76f1ce6f1b66f19d6,
        0xf1846f16c6f1536f13b6f1226f10a6f0f16f0d96f0c16f0a96f0916f0796f061,
        0x6f0496f0326f01a6f0026efeb6efd36efbc6efa46ef8d6ef766ef5f6ef486ef3,
        0x16ef1a6ef036eeec6eed56eebe6eea86ee916ee7b6ee646ee4e6ee376ee216ee,
        0x0b6edf56eddf6edc96edb36ed9d6ed876ed716ed5b6ed466ed306ed1b6ed056e,
        0xcf06ecda6ecc56ecb06ec9b6ec866ec716ec5c6ec476ec326ec1d6ec086ebf46,
        0xebdf6ebca6ebb66eba16eb8d6eb796eb646eb506eb3c6eb286eb146eb006eaec,
        0x6ead86eac46eab06ea9d6ea896ea766ea626ea4f6ea3b6ea286ea146ea016e9e,
        0xe6e9db6e9c86e9b56e9a26e98f6e97c6e9696e9576e9446e9316e91f6e90c6e8,
        0xfa6e8e76e8d56e8c36e8b16e89e6e88c6e87a6e8686e8566e8446e8336e8216e,
        0x80f6e7fd6e7ec6e7da6e7c96e7b76e7a66e7946e7836e7726e7616e7506e73e6,
        0xe72d6e71c6e70c6e6fb6e6ea6e6d96e6c86e6b86e6a76e6976e6866e6766e665,
        0x6e6556e6456e6346e6246e6146e6046e5f46e5e46e5d46e5c46e5b46e5a56e59,
        0x56e5856e5766e5666e5576e5476e5386e5286e5196e50a6e4fb6e4ec6e4dd6e4,
        0xcd6e4bf6e4b06e4a16e4926e4836e4746e4666e4576e4496e43a6e42c6e41d6e,
        0x40f6e4006e3f26e3e46e3d66e3c86e3ba6e3ac6e39e6e3906e3826e3746e3666,
        0xe3596e34b6e33d6e3306e3226e3156e3076e2fa6e2ed6e2df6e2d26e2c56e2b8,
        0x6e2ab6e29e6e2916e2846e2776e26a6e25e6e2516e2446e2386e22b6e21f6e21,
        0x26e2066e1f96e1ed6e1e16e1d56e1c86e1bc6e1b06e1a46e1986e18c6e1806e1,
        0x756e1696e15d6e1516e1466e13a6e12f6e1236e1186e10c6e1016e0f66e0eb6e,
        0x0df6e0d46e0c96e0be6e0b36e0a86e09d6e0926e0886e07d6e0726e0686e05d6,
        0xe0526e0486e03e6e0336e0296e01f6e0146e00a6e0006dff66dfec6dfe26dfd8,
        0x6dfce6dfc46dfba6dfb06dfa76df9d6df936df8a6df806df776df6d6df646df5,
        0xb6df516df486df3f6df366df2d6df246df1b6df126df096df006def76deef6de,
        0xe66dedd6ded56decc6dec46debb6deb36deab6dea26de9a6de926de8a6de826d,
        0xe796de716de6a6de626de5a6de526de4a6de426de3b6de336de2c6de246de1d6,
        0xde156de0e6de076ddff6ddf86ddf16ddea6dde36dddc6ddd56ddce6ddc76ddc0,
        0x6ddb96ddb36ddac6dda56dd9f6dd986dd926dd8b6dd856dd7f6dd786dd726dd6,
        0xc6dd666dd606dd5a6dd546dd4e6dd486dd426dd3c6dd376dd316dd2b6dd266dd,
        0x206dd1b6dd156dd106dd0b6dd056dd006dcfb6dcf66dcf16dcec6dce76dce26d,
        0xcdd6dcd86dcd46dccf6dcca6dcc66dcc16dcbd6dcb86dcb46dcaf6dcab6dca76,
        0xdca36dc9e6dc9a6dc966dc926dc8e6dc8a6dc876dc836dc7f6dc7b6dc786dc74,
        0x6dc716dc6d6dc6a6dc676dc636dc606dc5d6dc5a6dc566dc536dc506dc4e6dc4,
        0xb6dc486dc456dc426dc406dc3d6dc3a6dc386dc356dc336dc316dc2e6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1a6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0e6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 195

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
        checkHeight grid (reachTick 151 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 195 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 195 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 195 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 195 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P195
