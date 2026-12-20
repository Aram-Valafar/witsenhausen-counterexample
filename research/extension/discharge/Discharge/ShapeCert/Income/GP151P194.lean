import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787fd787f4787e5787d0787b6787967876f7874478713786dc786a07865,
        0xf7861a785cf7857f7852b784d27847578414783af78346782da7826a781f7781,
        0x81781087808b7800d77f8b77f0777e8177df977d6f77ce477c5677bc777b3777,
        0xaa577a127797e778e877852777bc777247768c775f37755a774c1774277738c7,
        0x72f277258771bd771237708876fee76f5476eba76e2076d8676ced76c5476bbc,
        0x76b2376a8c769f47695d768c7768317679c7670776673765df7654c764b97642,
        0x8763967630676276761e776158760ca7603d75fb075f2475e9975e0f75d8575c,
        0xfc75c7475bec75b6575adf75a59759d475950758cc7584a757c875746756c675,
        0x646755c675548754ca7544d753d075354752d97525e751e57516b750f37507b7,
        0x500474f8d74f1774ea274e2e74db974d4674cd374c6174bf074b7f74b0f74a9f,
        0x74a30749c174953748e6748797480d747a274737746cc74662745f9745907452,
        0x8744c074459743f37438d74327742c27425d741f97419674133740d17406f740,
        0x0d73fac73f4c73eec73e8c73e2d73dcf73d7173d1373cb673c5973bfd73ba173,
        0xb4673aeb73a9073a36739dc739837392b738d27387a73823737cc737757371f7,
        0x36c9736737361e735ca7357573522734ce7347b73428733d67338473332732e1,
        0x7329073240731ef731a07315073101730b2730647301672fc872f7b72f2e72ee,
        0x172e9572e4972dfd72db172d6672d1c72cd172c8772c3d72bf472bab72b6272b,
        0x1972ad172a8972a41729fa729b37296c72926728df72899728547280e727c972,
        0x78572740726fc726b87267472631725ee725ab7256872526724e4724a2724607,
        0x241f723de7239d7235c7231c722dc7229c7225d7221d721de7219f7216172122,
        0x720e4720a6720687202b71fee71fb171f7471f3771efb71ebf71e8371e4771e0,
        0xc71dd171d9671d5b71d2071ce671cac71c7271c3871bfe71bc571b8c71b5371b,
        0x1a71ae271aaa71a7171a3971a02719ca719937195c71925718ee718b77188171,
        0x84b71815717df717a9717747173f7170a716d5716a07166b7163771603715cf7,
        0x159b715677153471500714cd7149a714677143571402713d07139e7136c7133a,
        0x71308712d7712a6712747124371213711e2711b1711817115171121710f1710c,
        0x17109171062710337100470fd570fa670f7770f4870f1a70eec70ebe70e9070e,
        0x6270e3470e0770dd970dac70d7f70d5270d2570cf870ccc70c9f70c7370c4770,
        0xc1b70bef70bc370b9870b6c70b4170b1670aeb70ac070a9570a6a70a4070a157,
        0x09eb709c1709977096d7094370919708f0708c67089d708747084b70822707f9,
        0x707d1707a870780707577072f70707706df706b770690706687064070619705f,
        0x2705cb705a47057d705567052f70509704e2704bc704967046f7044970424703,
        0xfe703d8703b27038d70368703427031d702f8702d3702ae7028a702657024070,
        0x21c701f8701d4701af7018b701687014470120700fc700d9700b6700927006f7,
        0x004c70029700066ffe36ffc16ff9e6ff7b6ff596ff376ff156fef26fed06feae,
        0x6fe8d6fe6b6fe496fe286fe066fde56fdc46fda26fd816fd606fd3f6fd1f6fcf,
        0xe6fcdd6fcbd6fc9c6fc7c6fc5c6fc3b6fc1b6fbfb6fbdb6fbbc6fb9c6fb7c6fb,
        0x5d6fb3d6fb1e6fafe6fadf6fac06faa16fa826fa636fa446fa266fa076f9e96f,
        0x9ca6f9ac6f98d6f96f6f9516f9336f9156f8f76f8d96f8bc6f89e6f8806f8636,
        0xf8466f8286f80b6f7ee6f7d16f7b46f7976f77a6f75d6f7416f7246f7086f6eb,
        0x6f6cf6f6b26f6966f67a6f65e6f6426f6266f60a6f5ee6f5d36f5b76f59c6f58,
        0x06f5656f54a6f52e6f5136f4f86f4dd6f4c26f4a76f48c6f4726f4576f43d6f4,
        0x226f4086f3ed6f3d36f3b96f39f6f3856f36b6f3516f3376f31d6f3036f2ea6f,
        0x2d06f2b76f29d6f2846f26a6f2516f2386f21f6f2066f1ed6f1d46f1bb6f1a36,
        0xf18a6f1716f1596f1406f1286f10f6f0f76f0df6f0c76f0af6f0976f07f6f067,
        0x6f04f6f0376f0206f0086eff06efd96efc26efaa6ef936ef7c6ef656ef4d6ef3,
        0x66ef1f6ef096eef26eedb6eec46eeae6ee976ee806ee6a6ee546ee3d6ee276ee,
        0x116edfb6ede46edce6edb86eda36ed8d6ed776ed616ed4c6ed366ed206ed0b6e,
        0xcf66ece06eccb6ecb66eca06ec8b6ec766ec616ec4c6ec386ec236ec0e6ebf96,
        0xebe56ebd06ebbc6eba76eb936eb7e6eb6a6eb566eb426eb2e6eb1a6eb066eaf2,
        0x6eade6eaca6eab66eaa26ea8f6ea7b6ea686ea546ea416ea2d6ea1a6ea076e9f,
        0x46e9e16e9ce6e9ba6e9a86e9956e9826e96f6e95c6e94a6e9376e9246e9126e8,
        0xff6e8ed6e8db6e8c86e8b66e8a46e8926e8806e86e6e85c6e84a6e8386e8266e,
        0x8156e8036e7f16e7e06e7ce6e7bd6e7ab6e79a6e7896e7776e7666e7556e7446,
        0xe7336e7226e7116e7006e6ef6e6de6e6ce6e6bd6e6ad6e69c6e68b6e67b6e66b,
        0x6e65a6e64a6e63a6e62a6e6196e6096e5f96e5e96e5d96e5ca6e5ba6e5aa6e59,
        0xa6e58b6e57b6e56b6e55c6e54c6e53d6e52e6e51e6e50f6e5006e4f16e4e26e4,
        0xd36e4c46e4b56e4a66e4976e4886e47a6e46b6e45c6e44e6e43f6e4316e4226e,
        0x4146e4056e3f76e3e96e3db6e3cd6e3bf6e3b16e3a36e3956e3876e3796e36b6,
        0xe35d6e3506e3426e3356e3276e31a6e30c6e2ff6e2f26e2e46e2d76e2ca6e2bd,
        0x6e2b06e2a36e2966e2896e27c6e26f6e2626e2566e2496e23c6e2306e2236e21,
        0x76e20a6e1fe6e1f26e1e56e1d96e1cd6e1c16e1b56e1a96e19d6e1916e1856e1,
        0x796e16d6e1626e1566e14a6e13f6e1336e1286e11c6e1116e1056e0fa6e0ef6e,
        0x0e46e0d96e0ce6e0c26e0b76e0ad6e0a26e0976e08c6e0816e0766e06c6e0616,
        0xe0576e04c6e0426e0376e02d6e0236e0186e00e6e0046dffa6dff06dfe66dfdc,
        0x6dfd26dfc86dfbe6dfb46dfab6dfa16df976df8e6df846df7b6df716df686df5,
        0xf6df556df4c6df436df3a6df316df286df1f6df166df0d6df046defb6def26de,
        0xea6dee16ded86ded06dec76debf6deb66deae6dea66de9d6de956de8d6de856d,
        0xe7d6de756de6d6de656de5d6de556de4d6de466de3e6de366de2f6de276de206,
        0xde186de116de0a6de026ddfb6ddf46dded6dde66dddf6ddd86ddd16ddca6ddc3,
        0x6ddbc6ddb66ddaf6dda86dda26dd9b6dd956dd8e6dd886dd816dd7b6dd756dd6,
        0xf6dd696dd626dd5c6dd566dd516dd4b6dd456dd3f6dd396dd346dd2e6dd286dd,
        0x236dd1d6dd186dd126dd0d6dd086dd036dcfd6dcf86dcf36dcee6dce96dce46d,
        0xcdf6dcda6dcd66dcd16dccc6dcc86dcc36dcbf6dcba6dcb66dcb16dcad6dca96,
        0xdca46dca06dc9c6dc986dc946dc906dc8c6dc886dc856dc816dc7d6dc7a6dc76,
        0x6dc726dc6f6dc6b6dc686dc656dc616dc5e6dc5b6dc586dc556dc526dc4f6dc4,
        0xc6dc496dc466dc446dc416dc3e6dc3c6dc396dc376dc346dc326dc306dc2d6dc,
        0x2b6dc296dc276dc256dc236dc216dc1f6dc1d6dc1b6dc1a6dc186dc166dc156d,
        0xc136dc126dc106dc0f6dc0e6dc0d6dc0b6dc0a6dc096dc086dc076dc066dc066,
        0xdc056dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787ff787f9787ed787db787c3787a6787827875a7872b786f7786be786807863,
        0xc785f4785a778555784fe784a478445783e27837b78310782a278231781bc781,
        0x44780c97804c77fcb77f4977ec477e3d77db477d2977c9d77c0e77b7e77aed77,
        0xa5b779c7779337789d7780777770776d87763f775a67750d77473773d97733f7,
        0x72a57720a77170770d57703b76fa076f0676e6c76dd376d3976ca076c0776b6f,
        0x76ad776a3f769a8769127687c767e676751766bc76628765957650276470763d,
        0xf7634e762be7622e7619f761117608375ff675f6a75edf75e5475dca75d4075c,
        0xb775c2f75ba875b2175a9b75a16759927590e7588b7580875787757067568575,
        0x60675587755097548b7540e75392753167529c75221751a87512f750b77503f7,
        0x4fc874f5274edd74e6874df374d8074d0d74c9a74c2874bb774b4674ad774a67,
        0x749f87498a7491d748b074843747d77476c74701746977462e745c47455c744f,
        0x47448d74426743bf7435a742f4742907422b741c87416474102740a07403e73f,
        0xdd73f7c73f1c73ebc73e5d73dfe73d9f73d4273ce473c8773c2b73bcf73b7373,
        0xb1873abd73a6373a09739b073957738fe738a67384e737f7737a07374a736f47,
        0x369e73649735f47359f7354b734f8734a473451733ff733ad7335b73309732b8,
        0x7326873217731c77317873128730da7308b7303d72fef72fa172f5472f0772eb,
        0xb72e6f72e2372dd772d8c72d4172cf672cac72c6272c1872bcf72b8672b3d72a,
        0xf572aad72a6572a1e729d67298f7294972902728bc7287772831727ec727a772,
        0x7627271e726da72696726527260f725cc725897254772505724c3724817243f7,
        0x23fe723bd7237d7233c722fc722bc7227c7223d721fe721bf721807214172103,
        0x720c5720877204a7200c71fcf71f9271f5671f1971edd71ea171e6571e2a71de,
        0xe71db371d7871d3e71d0371cc971c8f71c5571c1b71be271ba971b7071b3771a,
        0xfe71ac671a8d71a5571a1e719e6719ae719777194071909718d37189c7186671,
        0x830717fa717c47178f7175971724716ef716ba71686716517161d715e9715b57,
        0x15817154d7151a714e7714b4714817144e7141c713e9713b7713857135371321,
        0x712f0712be7128d7125c7122b711fa711ca71199711697113971109710d9710a,
        0x97107a7104a7101b70fec70fbd70f8e70f6070f3170f0370ed570ea770e7970e,
        0x4b70e1d70df070dc370d9570d6870d3b70d0f70ce270cb670c8970c5d70c3170,
        0xc0570bd970bae70b8270b5770b2b70b0070ad570aaa70a8070a5570a2a70a007,
        0x09d6709ac70982709587092e70905708db708b27088970860708377080e707e5,
        0x707bc707947076b707437071b706f3706cb706a37067c706547062d70605705d,
        0xe705b77059070569705437051c704f5704cf704a9704837045c7043670411703,
        0xeb703c5703a07037a70355703307030b702e6702c17029c70277702537022e70,
        0x20a701e6701c27019d7017970156701327010e700eb700c7700a4700817005e7,
        0x003a700186fff56ffd26ffaf6ff8d6ff6a6ff486ff266ff036fee16febf6fe9e,
        0x6fe7c6fe5a6fe386fe176fdf66fdd46fdb36fd926fd716fd506fd2f6fd0e6fce,
        0xe6fccd6fcac6fc8c6fc6c6fc4c6fc2b6fc0b6fbeb6fbcb6fbac6fb8c6fb6c6fb,
        0x4d6fb2d6fb0e6faef6fad06fab16fa926fa736fa546fa356fa166f9f86f9d96f,
        0x9bb6f99d6f97e6f9606f9426f9246f9066f8e86f8cb6f8ad6f88f6f8726f8546,
        0xf8376f81a6f7fc6f7df6f7c26f7a56f7886f76c6f74f6f7326f7166f6f96f6dd,
        0x6f6c16f6a46f6886f66c6f6506f6346f6186f5fc6f5e16f5c56f5a96f58e6f57,
        0x36f5576f53c6f5216f5066f4eb6f4d06f4b56f49a6f47f6f4646f44a6f42f6f4,
        0x156f3fa6f3e06f3c66f3ac6f3926f3786f35e6f3446f32a6f3106f2f66f2dd6f,
        0x2c36f2aa6f2906f2776f25e6f2456f22b6f2126f1f96f1e16f1c86f1af6f1966,
        0xf17e6f1656f14c6f1346f11c6f1036f0eb6f0d36f0bb6f0a36f08b6f0736f05b,
        0x6f0436f02b6f0146effc6efe56efcd6efb66ef9f6ef876ef706ef596ef426ef2,
        0xb6ef146eefd6eee66eed06eeb96eea26ee8c6ee756ee5f6ee486ee326ee1c6ee,
        0x066edef6edd96edc36edae6ed986ed826ed6c6ed566ed416ed2b6ed166ed006e,
        0xceb6ecd66ecc06ecab6ec966ec816ec6c6ec576ec426ec2d6ec186ec046ebef6,
        0xebda6ebc66ebb16eb9d6eb886eb746eb606eb4c6eb386eb246eb106eafc6eae8,
        0x6ead46eac06eaac6ea996ea856ea716ea5e6ea4a6ea376ea246ea116e9fd6e9e,
        0xa6e9d76e9c46e9b16e99e6e98b6e9786e9666e9536e9406e92e6e91b6e9096e8,
        0xf66e8e46e8d26e8bf6e8ad6e89b6e8896e8776e8656e8536e8416e82f6e81d6e,
        0x80c6e7fa6e7e86e7d76e7c56e7b46e7a36e7916e7806e76f6e75e6e74c6e73b6,
        0xe72a6e7196e7096e6f86e6e76e6d66e6c56e6b56e6a46e6946e6836e6736e662,
        0x6e6526e6426e6326e6216e6116e6016e5f16e5e16e5d16e5c26e5b26e5a26e59,
        0x26e5836e5736e5646e5546e5456e5356e5266e5176e5086e4f86e4e96e4da6e4,
        0xcb6e4bc6e4ad6e49e6e4906e4816e4726e4646e4556e4466e4386e4296e41b6e,
        0x40d6e3fe6e3f06e3e26e3d46e3c66e3b86e3aa6e39c6e38e6e3806e3726e3646,
        0xe3576e3496e33b6e32e6e3206e3136e3066e2f86e2eb6e2de6e2d06e2c36e2b6,
        0x6e2a96e29c6e28f6e2826e2766e2696e25c6e24f6e2436e2366e2296e21d6e21,
        0x16e2046e1f86e1eb6e1df6e1d36e1c76e1bb6e1af6e1a36e1976e18b6e17f6e1,
        0x736e1676e15c6e1506e1446e1396e12d6e1226e1176e10b6e1006e0f56e0e96e,
        0x0de6e0d36e0c86e0bd6e0b26e0a76e09c6e0916e0876e07c6e0716e0676e05c6,
        0xe0516e0476e03c6e0326e0286e01d6e0136e0096dfff6dff56dfeb6dfe16dfd7,
        0x6dfcd6dfc36dfb96dfb06dfa66df9c6df936df896df7f6df766df6d6df636df5,
        0xa6df516df476df3e6df356df2c6df236df1a6df116df086deff6def76deee6de,
        0xe56dedd6ded46decc6dec36debb6deb26deaa6dea26de996de916de896de816d,
        0xe796de716de696de616de596de516de4a6de426de3a6de336de2b6de246de1c6,
        0xde156de0d6de066ddff6ddf86ddf06dde96dde26dddb6ddd46ddcd6ddc76ddc0,
        0x6ddb96ddb26ddac6dda56dd9e6dd986dd916dd8b6dd856dd7e6dd786dd726dd6,
        0xc6dd666dd5f6dd596dd536dd4e6dd486dd426dd3c6dd366dd316dd2b6dd266dd,
        0x206dd1b6dd156dd106dd0a6dd056dd006dcfb6dcf66dcf16dcec6dce76dce26d,
        0xcdd6dcd86dcd36dccf6dcca6dcc56dcc16dcbc6dcb86dcb36dcaf6dcab6dca76,
        0xdca26dc9e6dc9a6dc966dc926dc8e6dc8a6dc876dc836dc7f6dc7b6dc786dc74,
        0x6dc716dc6d6dc6a6dc666dc636dc606dc5d6dc5a6dc566dc536dc506dc4d6dc4,
        0xb6dc486dc456dc426dc406dc3d6dc3a6dc386dc356dc336dc316dc2e6dc2c6dc,
        0x2a6dc286dc266dc246dc226dc206dc1e6dc1c6dc1a6dc196dc176dc166dc146d,
        0xc136dc116dc106dc0e6dc0d6dc0c6dc0b6dc0a6dc096dc086dc076dc066dc056,
        0xdc046dc046dc036dc036dc026dc026dc016dc016dc016dc006dc006dc006dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 151 194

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
        checkHeight grid (reachTick 151 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 151 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 151 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 151 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 151 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 151 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 151 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 194 154112 155071 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 194 155072 155135 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 151 194 :=
    (Slice.join 155071
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 151 194 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP151P194
