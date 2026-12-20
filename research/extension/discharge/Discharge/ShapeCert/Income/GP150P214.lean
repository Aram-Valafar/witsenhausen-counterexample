import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P214

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d7d67d7577d68a7d5737d41a7d28f7d0ce7ceec7cceb7cad37c8a97c67,
        0x97c4427c2077bfcd7bd987bb687b9407b71f7b5067b2f77b0f37aef87ad067ab,
        0x1f7a9427a76e7a5a57a3e47a22d7a07f79edb79d3e79bab79a1e7989a7971d79,
        0x5a87943a792d2791717901778ec478d7678c2e78aeb789af7887778745786187,
        0x84ef783cc782ad781927807c77f6a77e5c77d5277c4c77b4a77a4b7795077858,
        0x7776477673775857749a773b2772ce771ec7710d7703176f5776e8076dac76cd,
        0xa76c0b76b3e76a73769ab768e4768217675f7669f765e1765267646c763b4762,
        0xfe7624a76198760e87603975f8c75ee175e3775d8f75ce975c4475ba075aff75,
        0xa5e759bf7592275886757eb75752756ba756237558d754f975466753d5753447,
        0x52b575226751997510e7508374ff974f7074ee974e6274ddd74d5874cd574c52,
        0x74bd174b5074ad074a52749d474957748db74860747e67476c746f47467c7460,
        0x57458f7451a744a574431743be7434c742db7426a741fa7418b7411c740ae740,
        0x4173fd573f6973efe73e9373e2973dc073d5873cf073c8873c2273bbc73b5673,
        0xaf173a8d73a29739c67396473902738a073840737df7377f73720736c2736637,
        0x3606735a97354c734f07349473439733de733847332a732d17327873220731c8,
        0x731717311a730c37306d7301872fc372f6e72f1a72ec672e7272e1f72dcc72d7,
        0xa72d2872cd772c8672c3572be572b9572b4572af672aa772a5972a0b729bd729,
        0x7072923728d67288a7283e727f3727a87275d72712726c87267e72635725ec72,
        0x5a37255a72512724ca724827243b723f4723ad7236772321722db72296722517,
        0x220c721c7721837213f720fb720b8720757203271fef71fad71f6b71f2971ee7,
        0x71ea671e6571e2471de471da471d6471d2471ce571ca671c6771c2871be971ba,
        0xb71b6d71b3071af271ab571a7871a3b719ff719c2719867194a7190f718d3718,
        0x987185d71823717e8717ae717747173a71700716c77168e716557161c715e371,
        0x5ab715737153b71503714cb714947145d71426713ef713b9713827134c713167,
        0x12e0712ab71275712407120b711d6711a17116d7113971104710d17109d71069,
        0x710367100370fcf70f9d70f6a70f3770f0570ed370ea170e6f70e3d70e0c70dd,
        0xa70da970d7870d4770d1670ce670cb670c8570c5570c2570bf670bc670b9770b,
        0x6770b3870b0970ada70aac70a7d70a4f70a21709f3709c570997709697093c70,
        0x90e708e1708b4708877085a7082e70801707d5707a97077d7075170725706f97,
        0x06ce706a3706777064c70621705f6705cc705a1705777054c70522704f8704ce,
        0x704a47047b7045170428703fe703d5703ac703837035b7033270309702e1702b,
        0x970290702687024070219701f1701c9701a27017b701537012c70105700de700,
        0xb8700917006a700447001e6fff76ffd16ffab6ff866ff606ff3a6ff156feef6f,
        0xeca6fea56fe806fe5b6fe366fe116fdec6fdc86fda36fd7f6fd5b6fd376fd136,
        0xfcef6fccb6fca76fc846fc606fc3d6fc196fbf66fbd36fbb06fb8d6fb6a6fb48,
        0x6fb256fb026fae06fabe6fa9c6fa796fa576fa356fa146f9f26f9d06f9af6f98,
        0xd6f96c6f94b6f9296f9086f8e76f8c76f8a66f8856f8646f8446f8236f8036f7,
        0xe36f7c36f7a36f7836f7636f7436f7236f7046f6e46f6c56f6a56f6866f6676f,
        0x6486f6296f60a6f5eb6f5cc6f5ae6f58f6f5716f5526f5346f5166f4f76f4d96,
        0xf4bb6f49d6f4806f4626f4446f4276f4096f3ec6f3ce6f3b16f3946f3776f35a,
        0x6f33d6f3206f3036f2e76f2ca6f2ae6f2916f2756f2586f23c6f2206f2046f1e,
        0x86f1cc6f1b06f1946f1796f15d6f1426f1266f10b6f0f06f0d46f0b96f09e6f0,
        0x836f0686f04d6f0336f0186effd6efe36efc86efae6ef936ef796ef5f6ef456e,
        0xf2b6ef116eef76eedd6eec36eeaa6ee906ee766ee5d6ee446ee2a6ee116edf86,
        0xeddf6edc66edad6ed946ed7b6ed626ed496ed316ed186ed006ece76eccf6ecb7,
        0x6ec9e6ec866ec6e6ec566ec3e6ec266ec0e6ebf76ebdf6ebc76ebb06eb986eb8,
        0x16eb696eb526eb3b6eb246eb0d6eaf56eadf6eac86eab16ea9a6ea836ea6d6ea,
        0x566ea3f6ea296ea136e9fc6e9e66e9d06e9ba6e9a46e98e6e9786e9626e94c6e,
        0x9366e9206e90b6e8f56e8e06e8ca6e8b56e89f6e88a6e8756e8606e84b6e8366,
        0xe8216e80c6e7f76e7e26e7cd6e7b96e7a46e78f6e77b6e7676e7526e73e6e72a,
        0x6e7156e7016e6ed6e6d96e6c56e6b16e69d6e68a6e6766e6626e64f6e63b6e62,
        0x86e6146e6016e5ed6e5da6e5c76e5b46e5a16e58e6e57b6e5686e5556e5426e5,
        0x2f6e51d6e50a6e4f86e4e56e4d36e4c06e4ae6e49c6e4896e4776e4656e4536e,
        0x4416e42f6e41d6e40b6e3f96e3e86e3d66e3c46e3b36e3a16e3906e37e6e36d6,
        0xe35c6e34a6e3396e3286e3176e3066e2f56e2e46e2d36e2c36e2b26e2a16e290,
        0x6e2806e26f6e25f6e24e6e23e6e22e6e21d6e20d6e1fd6e1ed6e1dd6e1cd6e1b,
        0xd6e1ad6e19d6e18d6e17e6e16e6e15e6e14f6e13f6e1306e1206e1116e1026e0,
        0xf26e0e36e0d46e0c56e0b66e0a76e0986e0896e07a6e06b6e05d6e04e6e03f6e,
        0x0316e0226e0146e0056dff76dfe86dfda6dfcc6dfbe6dfb06dfa26df946df866,
        0xdf786df6a6df5c6df4e6df416df336df256df186df0a6defd6deef6dee26ded5,
        0x6dec76deba6dead6dea06de936de866de796de6c6de5f6de526de466de396de2,
        0xc6de206de136de076ddfa6ddee6dde16ddd56ddc96ddbd6ddb06dda46dd986dd,
        0x8c6dd806dd746dd696dd5d6dd516dd456dd3a6dd2e6dd236dd176dd0c6dd006d,
        0xcf56dcea6dcde6dcd36dcc86dcbd6dcb26dca76dc9c6dc916dc866dc7b6dc716,
        0xdc666dc5b6dc516dc466dc3b6dc316dc276dc1c6dc126dc086dbfd6dbf36dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb76dbae6dba46db9a6db906db876db7d6db746db6,
        0xa6db616db576db4e6db456db3c6db326db296db206db176db0e6db056dafc6da,
        0xf46daeb6dae26dad96dad16dac86dac06dab76daaf6daa66da9e6da966da8e6d,
        0xa856da7d6da756da6d6da656da5d6da556da4e6da466da3e6da366da2f6da276,
        0xda206da186da116da096da026d9fb6d9f46d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b56d9ae6d9a76d9a16d99a6d9946d98d6d9876d9806d97a6d97,
        0x46d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9386d9326d92c6d9,
        0x276d9216d91c6d9166d9116d90b6d9066d9016d8fc6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d96d8d46d8cf6d8ca6d8c66d8c16d8bd6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8836d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8336d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d7eb7d7967d6f07d5fd7d4c57d3527d1ac7cfda7cde87cbda7c9b97c78c7c55,
        0x87c31f7c0e57bead7bc7b7ba4f7b82b7b60e7b3fa7b1f17aff27adfb7ac0f7aa,
        0x2d7a8557a6867a4c17a3067a15379faa79e0a79c7279ae279959797d97966079,
        0x4ef7938479220790c378f6c78e1b78cd078b8b78a4c78912787dd786ad785827,
        0x845c7833b7821e7810677ff277ee277dd677cce77bca77ac9779cc778d3777dd,
        0x776ea775fb7750f774267733f7725c7717c7709e76fc376eeb76e1576d4276c7,
        0x276ba476ad876a0e7694776882767bf766fe7664076583764c87641076359762,
        0xa4761f1761407609075fe275f3675e8c75de375d3c75c9675bf275b4f75aae75,
        0xa0e75970758d4758387579e757057566e755d875543754af7541d7538c752fc7,
        0x526d751e075153750c87503e74fb474f2c74ea574e1f74d9a74d1674c9374c11,
        0x74b9074b1074a9174a1374995749197489d74823747a974730746b874640745c,
        0xa74554744df7446b743f87438574313742a274232741c274153740e574077740,
        0x0b73f9e73f3373ec873e5e73df573d8c73d2373cbc73c5573bef73b8973b2473,
        0xabf73a5b739f87399573933738d1738707380f737af73750736f173692736347,
        0x35d77357a7351e734c2734667340c733b173357732fe732a57324c731f47319c,
        0x73145730ef730987304272fed72f9872f4472eef72e9c72e4872df672da372d5,
        0x172cff72cae72c5d72c0d72bbd72b6d72b1e72acf72a8072a32729e472997729,
        0x49728fd728b07286472819727cd7278272737726ed726a37265972610725c772,
        0x57e72536724ee724a67245f72418723d17238a72344722fe722b9722737222e7,
        0x21e9721a5721617211d720d972096720537201071fce71f8c71f4a71f0871ec7,
        0x71e8671e4571e0471dc471d8471d4471d0471cc571c8671c4771c0971bca71b8,
        0xc71b4e71b1171ad371a9671a5971a1d719e0719a4719687192d718f1718b6718,
        0x7b7184071805717cb71791717577171d716e3716aa7167171638715ff715c771,
        0x58f715577151f714e7714b071478714417140a713d47139d7136771331712fb7,
        0x12c5712907125b71225711f0711bc71187711537111e710ea710b7710837104f,
        0x7101c70fe970fb670f8370f5170f1e70eec70eba70e8870e5670e2470df370dc,
        0x270d9170d6070d2f70cfe70cce70c9d70c6d70c3d70c0d70bde70bae70b7f70b,
        0x5070b2170af270ac370a9470a6670a3870a0a709dc709ae70980709527092570,
        0x8f8708cb7089e708717084470818707eb707bf70793707677073b7070f706e47,
        0x06b87068d70662706377060c705e1705b67058c70561705377050d704e3704b9,
        0x7048f704667043c70413703ea703c1703987036f703467031e702f5702cd702a,
        0x47027c702547022d70205701dd701b67018e701677014070119700f2700cb700,
        0xa47007e70057700317000b6ffe46ffbe6ff986ff736ff4d6ff276ff026fedd6f,
        0xeb76fe926fe6d6fe486fe236fdff6fdda6fdb66fd916fd6d6fd496fd256fd016,
        0xfcdd6fcb96fc956fc726fc4e6fc2b6fc086fbe56fbc16fb9f6fb7c6fb596fb36,
        0x6fb146faf16facf6faad6fa8a6fa686fa466fa256fa036f9e16f9bf6f99e6f97,
        0xd6f95b6f93a6f9196f8f86f8d76f8b66f8956f8756f8546f8346f8136f7f36f7,
        0xd36f7b36f7936f7736f7536f7336f7146f6f46f6d46f6b56f6966f6766f6576f,
        0x6386f6196f5fa6f5dc6f5bd6f59e6f5806f5616f5436f5256f5076f4e86f4ca6,
        0xf4ac6f48f6f4716f4536f4356f4186f3fa6f3dd6f3c06f3a36f3856f3686f34b,
        0x6f32f6f3126f2f56f2d86f2bc6f29f6f2836f2676f24a6f22e6f2126f1f66f1d,
        0xa6f1be6f1a26f1876f16b6f14f6f1346f1196f0fd6f0e26f0c76f0ac6f0916f0,
        0x766f05b6f0406f0256f00b6eff06efd56efbb6efa16ef866ef6c6ef526ef386e,
        0xf1e6ef046eeea6eed06eeb66ee9d6ee836ee6a6ee506ee376ee1e6ee046edeb6,
        0xedd26edb96eda06ed876ed6e6ed566ed3d6ed246ed0c6ecf36ecdb6ecc36ecaa,
        0x6ec926ec7a6ec626ec4a6ec326ec1a6ec026ebeb6ebd36ebbb6eba46eb8c6eb7,
        0x56eb5e6eb466eb2f6eb186eb016eaea6ead36eabc6eaa56ea8f6ea786ea616ea,
        0x4b6ea346ea1e6ea076e9f16e9db6e9c56e9af6e9996e9836e96d6e9576e9416e,
        0x92b6e9156e9006e8ea6e8d56e8bf6e8aa6e8956e87f6e86a6e8556e8406e82b6,
        0xe8166e8016e7ec6e7d86e7c36e7ae6e79a6e7856e7716e75c6e7486e7346e71f,
        0x6e70b6e6f76e6e36e6cf6e6bb6e6a76e6946e6806e66c6e6586e6456e6316e61,
        0xe6e60a6e5f76e5e46e5d16e5bd6e5aa6e5976e5846e5716e55e6e54c6e5396e5,
        0x266e5136e5016e4ee6e4dc6e4c96e4b76e4a56e4926e4806e46e6e45c6e44a6e,
        0x4386e4266e4146e4026e3f16e3df6e3cd6e3bc6e3aa6e3996e3876e3766e3646,
        0xe3536e3426e3316e3206e30f6e2fe6e2ed6e2dc6e2cb6e2ba6e2a96e2996e288,
        0x6e2786e2676e2576e2466e2366e2266e2156e2056e1f56e1e56e1d56e1c56e1b,
        0x56e1a56e1956e1856e1766e1666e1576e1476e1376e1286e1196e1096e0fa6e0,
        0xeb6e0dc6e0cc6e0bd6e0ae6e09f6e0906e0826e0736e0646e0556e0476e0386e,
        0x0296e01b6e00c6dffe6dff06dfe16dfd36dfc56dfb76dfa96df9b6df8d6df7f6,
        0xdf716df636df556df476df3a6df2c6df1e6df116df036def66dee96dedb6dece,
        0x6dec16deb46dea66de996de8c6de7f6de726de666de596de4c6de3f6de336de2,
        0x66de196de0d6de006ddf46dde86dddb6ddcf6ddc36ddb76ddaa6dd9e6dd926dd,
        0x866dd7a6dd6f6dd636dd576dd4b6dd406dd346dd286dd1d6dd116dd066dcfb6d,
        0xcef6dce46dcd96dcce6dcc26dcb76dcac6dca16dc966dc8b6dc816dc766dc6b6,
        0xdc606dc566dc4b6dc416dc366dc2c6dc216dc176dc0d6dc036dbf86dbee6dbe4,
        0x6dbda6dbd06dbc66dbbc6dbb26dba96db9f6db956db8c6db826db786db6f6db6,
        0x66db5c6db536db4a6db406db376db2e6db256db1c6db136db0a6db016daf86da,
        0xef6dae76dade6dad56dacd6dac46dabc6dab36daab6daa26da9a6da926da8a6d,
        0xa816da796da716da696da616da596da526da4a6da426da3a6da336da2b6da236,
        0xda1c6da146da0d6da066d9fe6d9f76d9f06d9e96d9e26d9db6d9d46d9cd6d9c6,
        0x6d9bf6d9b86d9b16d9ab6d9a46d99d6d9976d9906d98a6d9836d97d6d9776d97,
        0x16d96a6d9646d95e6d9586d9526d94c6d9466d9406d93b6d9356d92f6d9296d9,
        0x246d91e6d9196d9136d90e6d9096d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a56d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8586d8546d8516d84e6d84,
        0xc6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 214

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
        checkHeight grid (reachTick 150 214) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 214 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 214 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 214 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 214 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 214 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 214 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 214 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 214 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 214 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 214 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P214
