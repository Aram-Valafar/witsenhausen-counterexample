import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793fb793ed793d5793b479389793567931a792d57928879232791d47917,
        0x079103790907901678f9578f0f78e8378df178d5a78cbf78c2078b7c78ad578a,
        0x2a7897c788cb7881778760786a8785ee7853278475783b6782f6782357817478,
        0x0b177fef77f2c77e6877da577ce277c1e77b5b77a98779d67791477853777927,
        0x76d1776127755377495773d87731c77260771a6770ed7703476f7d76ec676e11,
        0x76d5c76ca976bf776b4676a96769e7769397688d767e1767377668e765e57653,
        0xe76498763f476350762ad7620c7616c760cc7602e75f9175ef575e5a75dc075d,
        0x2775c9075bf975b6375ace75a3b759a87591675886757f675767756d97564d75,
        0x5c175536754ac754237539b753137528d7520775183750ff7507c74ffa74f797,
        0x4ef874e7974dfa74d7c74cff74c8374c0774b8c74b1274a9974a21749a974932,
        0x748bc74846747d17475d746ea74677746057459374523744b374443743d57436,
        0x7742f97428c74220741b57414a740df740767400c73fa473f3c73ed573e6e73e,
        0x0873da273d3d73cd873c7473c1173bae73b4c73aea73a8873a28739c77396773,
        0x908738a97384b737ed7379073733736d77367b7361f735c47356a73510734b67,
        0x345d73404733ac73354732fd732a67324f731f9731a47314e730f9730a573051,
        0x72ffd72faa72f5772f0572eb372e6172e0f72dbf72d6e72d1e72cce72c7e72c2,
        0xf72be172b9272b4472af672aa972a5c72a0f729c3729777292c728e072895728,
        0x4b72800727b67276d72723726da726917264972601725b9725727252a724e372,
        0x49d7245772411723cb7238572340722fb722b7722727222e721eb721a7721647,
        0x2121720de7209c7205a7201871fd671f9571f5471f1371ed271e9271e5271e12,
        0x71dd371d9371d5471d1571cd771c9871c5a71c1c71bdf71ba171b6471b2771ae,
        0xb71aae71a7271a36719fa719be71983719487190d718d2718987185d71823717,
        0xe9717b0717767173d71704716cb716927165a71622715ea715b27157a7154371,
        0x50c714d57149e7146771431713fa713c47138e7135971323712ee712b9712847,
        0x124f7121a711e6711b27117e7114a71116710e2710af7107c710497101670fe3,
        0x70fb170f7e70f4c70f1a70ee870eb770e8570e5470e2370df270dc170d9070d5,
        0xf70d2f70cff70ccf70c9f70c6f70c3f70c1070be170bb270b8370b5470b2570a,
        0xf670ac870a9a70a6c70a3e70a10709e2709b5709877095a7092d70900708d370,
        0x8a67087a7084e70821707f5707c97079d70772707467071b706ef706c4706997,
        0x066e7064370619705ee705c4705997056f705457051b704f2704c87049f70475,
        0x7044c70423703fa703d1703a87037f703577032f70306702de702b67028e7026,
        0x67023f70217701f0701c8701a17017a701537012c70105700df700b870092700,
        0x6b700457001f6fff96ffd36ffae6ff886ff626ff3d6ff186fef26fecd6fea86f,
        0xe836fe5f6fe3a6fe156fdf16fdcd6fda86fd846fd606fd3c6fd186fcf56fcd16,
        0xfcad6fc8a6fc676fc436fc206fbfd6fbda6fbb76fb956fb726fb4f6fb2d6fb0b,
        0x6fae86fac66faa46fa826fa606fa3f6fa1d6f9fb6f9da6f9b86f9976f9766f95,
        0x56f9346f9136f8f26f8d16f8b06f8906f86f6f84f6f82f6f80e6f7ee6f7ce6f7,
        0xae6f78f6f76f6f74f6f72f6f7106f6f16f6d16f6b26f6936f6746f6556f6366f,
        0x6176f5f86f5da6f5bb6f59d6f57e6f5606f5426f5246f5066f4e86f4ca6f4ac6,
        0xf48e6f4706f4536f4356f4186f3fb6f3dd6f3c06f3a36f3866f3696f34c6f330,
        0x6f3136f2f66f2da6f2bd6f2a16f2856f2686f24c6f2306f2146f1f86f1dc6f1c,
        0x16f1a56f1896f16e6f1526f1376f11c6f1006f0e56f0ca6f0af6f0946f0796f0,
        0x5f6f0446f0296f00f6eff46efda6efbf6efa56ef8b6ef716ef576ef3d6ef236e,
        0xf096eeef6eed56eebc6eea26ee896ee6f6ee566ee3d6ee236ee0a6edf16edd86,
        0xedbf6eda66ed8e6ed756ed5c6ed446ed2b6ed136ecfa6ece26ecca6ecb16ec99,
        0x6ec816ec696ec516ec396ec226ec0a6ebf26ebdb6ebc36ebac6eb946eb7d6eb6,
        0x66eb4e6eb376eb206eb096eaf26eadb6eac46eaae6ea976ea806ea6a6ea536ea,
        0x3d6ea266ea106e9fa6e9e46e9ce6e9b76e9a16e98c6e9766e9606e94a6e9346e,
        0x91f6e9096e8f46e8de6e8c96e8b46e89e6e8896e8746e85f6e84a6e8356e8206,
        0xe80b6e7f66e7e26e7cd6e7b86e7a46e78f6e77b6e7666e7526e73e6e72a6e716,
        0x6e7026e6ee6e6da6e6c66e6b26e69e6e68a6e6776e6636e6506e63c6e6296e61,
        0x56e6026e5ef6e5db6e5c86e5b56e5a26e58f6e57c6e5696e5576e5446e5316e5,
        0x1f6e50c6e4f96e4e76e4d56e4c26e4b06e49e6e48b6e4796e4676e4556e4436e,
        0x4316e41f6e40e6e3fc6e3ea6e3d96e3c76e3b56e3a46e3936e3816e3706e35f6,
        0xe34d6e33c6e32b6e31a6e3096e2f86e2e76e2d76e2c66e2b56e2a46e2946e283,
        0x6e2736e2626e2526e2426e2316e2216e2116e2016e1f16e1e16e1d16e1c16e1b,
        0x16e1a16e1916e1826e1726e1626e1536e1436e1346e1246e1156e1066e0f76e0,
        0xe76e0d86e0c96e0ba6e0ab6e09c6e08d6e07f6e0706e0616e0526e0446e0356e,
        0x0276e0186e00a6dffc6dfed6dfdf6dfd16dfc36dfb56dfa66df986df8b6df7d6,
        0xdf6f6df616df536df466df386df2a6df1d6df0f6df026def46dee76deda6decd,
        0x6debf6deb26dea56de986de8b6de7e6de716de646de586de4b6de3e6de326de2,
        0x56de186de0c6ddff6ddf36dde76ddda6ddce6ddc26ddb66ddaa6dd9e6dd926dd,
        0x866dd7a6dd6e6dd626dd576dd4b6dd3f6dd346dd286dd1d6dd116dd066dcfa6d,
        0xcef6dce46dcd96dcce6dcc26dcb76dcac6dca16dc976dc8c6dc816dc766dc6b6,
        0xdc616dc566dc4c6dc416dc376dc2c6dc226dc186dc0d6dc036dbf96dbef6dbe5,
        0x6dbdb6dbd16dbc76dbbd6dbb36dba96dba06db966db8c6db836db796db706db6,
        0x66db5d6db546db4a6db416db386db2f6db266db1d6db146db0b6db026daf96da,
        0xf06dae86dadf6dad66dace6dac56dabd6dab46daac6daa36da9b6da936da8b6d,
        0xa836da7b6da726da6a6da636da5b6da536da4b6da436da3c6da346da2c6da256,
        0xda1d6da166da0e6da076da006d9f96d9f16d9ea6d9e36d9dc6d9d56d9ce6d9c7,
        0x6d9c06d9ba6d9b36d9ac6d9a56d99f6d9986d9926d98b6d9856d97f6d9786d97,
        0x26d96c6d9666d9606d95a6d9546d94e6d9486d9426d93c6d9366d9316d92b6d9,
        0x256d9206d91a6d9156d9106d90a6d9056d9006d8fa6d8f56d8f06d8eb6d8e66d,
        0x8e16d8dc6d8d86d8d36d8ce6d8c96d8c56d8c06d8bc6d8b76d8b36d8af6d8aa6,
        0xd8a66d8a26d89e6d89a6d8956d8916d88e6d88a6d8866d8826d87e6d87b6d877,
        0x6d8736d8706d86c6d8696d8666d8626d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8416d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2b6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8136d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fe793f4793e1793c47939f7937079338792f7792ae7925d79203791a27913,
        0x9790ca7905378fd578f5278ec878e3a78da678d0d78c6f78bce78b2878a7f789,
        0xd27892378870787bb787047864a78590784d3784157835678295781d47811278,
        0x05077f8d77ec977e0677d4377c7f77bbc77af977a3777975778b3777f2777317,
        0x7671775b2774f4774367737a772be77203771497709076fd876f2176e6b76db6,
        0x76d0276c5076b9e76aee76a3e76990768e3768377678c766e27663976592764e,
        0xb76446763a2762fe7625c761bb7611c7607d75fdf75f4375ea775e0d75d7375c,
        0xdb75c4475bae75b1875a84759f17595f758ce7583e757ae75720756937560675,
        0x57b754f175467753de75357752d07524a751c575141750bd7503b74fb974f387,
        0x4eb874e3974dbb74d3d74cc174c4574bca74b4f74ad674a5d749e57496d748f7,
        0x748817480b7479774723746b07463e745cc7455b744eb7447b7440c7439d7433,
        0x0742c374256741ea7417f74114740aa7404173fd873f7073f0873ea173e3b73d,
        0xd573d6f73d0a73ca673c4273bdf73b7d73b1b73ab973a58739f7739977393873,
        0x8d97387a7381c737be7376173705736a97364d735f2735977353d734e37348a7,
        0x3431733d87338073329732d17327b73224731ce7317973124730cf7307b73027,
        0x72fd472f8072f2e72edb72e8a72e3872de772d9672d4672cf672ca672c5772c0,
        0x872bb972b6b72b1d72ad072a8372a36729e97299d7295172906728bb72870728,
        0x25727db7279172748726ff726b67266d72625725dd725957254e72507724c072,
        0x47a72433723ee723a8723637231e722d972294722507220c721c972185721427,
        0x2100720bd7207b7203971ff771fb671f7471f3371ef371eb271e7271e3271df2,
        0x71db371d7471d3571cf671cb871c7971c3b71bfe71bc071b8371b4671b0971ac,
        0xc71a9071a5471a18719dc719a1719657192a718ef718b57187a7184071806717,
        0xcc717937175a71720716e7716af716767163e71606715ce715967155f7152771,
        0x4f0714b9714827144c71415713df713a9713737133e71308712d37129e712697,
        0x123571200711cc711987116471130710fc710c971095710627102f70ffd70fca,
        0x70f9870f6570f3370f0170ecf70e9e70e6c70e3b70e0a70dd970da870d7870d4,
        0x770d1770ce770cb770c8770c5770c2870bf870bc970b9a70b6b70b3c70b0e70a,
        0xdf70ab170a8370a5570a27709f9709cb7099e709717094370916708ea708bd70,
        0x89070864708377080b707df707b3707877075c7073070705706da706af706847,
        0x06597062e70603705d9705af705847055a7053070507704dd704b37048a70461,
        0x704377040e703e5703bc703947036b703437031a702f2702ca702a27027a7025,
        0x27022b70203701dc701b57018e701667014070119700f2700cb700a57007f700,
        0x58700327000c6ffe66ffc06ff9b6ff756ff506ff2a6ff056fee06febb6fe966f,
        0xe716fe4c6fe286fe036fddf6fdba6fd966fd726fd4e6fd2a6fd066fce36fcbf6,
        0xfc9c6fc786fc556fc326fc0f6fbec6fbc96fba66fb836fb616fb3e6fb1c6faf9,
        0x6fad76fab56fa936fa716fa4f6fa2e6fa0c6f9ea6f9c96f9a86f9866f9656f94,
        0x46f9236f9026f8e16f8c16f8a06f8806f85f6f83f6f81f6f7fe6f7de6f7be6f7,
        0x9e6f77f6f75f6f73f6f7206f7006f6e16f6c26f6a26f6836f6646f6456f6266f,
        0x6086f5e96f5ca6f5ac6f58d6f56f6f5516f5336f5156f4f76f4d96f4bb6f49d6,
        0xf47f6f4626f4446f4276f4096f3ec6f3cf6f3b26f3956f3786f35b6f33e6f321,
        0x6f3056f2e86f2cc6f2af6f2936f2776f25a6f23e6f2226f2066f1ea6f1cf6f1b,
        0x36f1976f17c6f1606f1456f1296f10e6f0f36f0d86f0bd6f0a26f0876f06c6f0,
        0x516f0376f01c6f0016efe76efcd6efb26ef986ef7e6ef646ef4a6ef306ef166e,
        0xefc6eee26eec96eeaf6ee956ee7c6ee636ee496ee306ee176edfe6ede56edcc6,
        0xedb36ed9a6ed816ed686ed506ed376ed1f6ed066ecee6ecd66ecbd6eca56ec8d,
        0x6ec756ec5d6ec456ec2d6ec166ebfe6ebe66ebcf6ebb76eba06eb886eb716eb5,
        0xa6eb436eb2c6eb156eafe6eae76ead06eab96eaa26ea8c6ea756ea5f6ea486ea,
        0x326ea1b6ea056e9ef6e9d96e9c36e9ac6e9976e9816e96b6e9556e93f6e92a6e,
        0x9146e8fe6e8e96e8d46e8be6e8a96e8946e87e6e8696e8546e83f6e82a6e8156,
        0xe8016e7ec6e7d76e7c36e7ae6e79a6e7856e7716e75c6e7486e7346e7206e70c,
        0x6e6f86e6e46e6d06e6bc6e6a86e6946e6806e66d6e6596e6466e6326e61f6e60,
        0xc6e5f86e5e56e5d26e5bf6e5ac6e5996e5866e5736e5606e54d6e53a6e5286e5,
        0x156e5036e4f06e4de6e4cb6e4b96e4a76e4956e4826e4706e45e6e44c6e43a6e,
        0x4286e4176e4056e3f36e3e16e3d06e3be6e3ad6e39b6e38a6e3796e3676e3566,
        0xe3456e3346e3236e3126e3016e2f06e2df6e2ce6e2bd6e2ad6e29c6e28c6e27b,
        0x6e26b6e25a6e24a6e2396e2296e2196e2096e1f96e1e96e1d96e1c96e1b96e1a,
        0x96e1996e1896e17a6e16a6e15b6e14b6e13c6e12c6e11d6e10e6e0fe6e0ef6e0,
        0xe06e0d16e0c26e0b36e0a46e0956e0866e0776e0686e05a6e04b6e03d6e02e6e,
        0x0206e0116e0036dff46dfe66dfd86dfca6dfbc6dfad6df9f6df916df846df766,
        0xdf686df5a6df4c6df3f6df316df236df166df096defb6deee6dee06ded36dec6,
        0x6deb96deac6de9f6de926de856de786de6b6de5e6de516de456de386de2b6de1,
        0xf6de126de066ddf96dded6dde16ddd46ddc86ddbc6ddb06dda46dd986dd8c6dd,
        0x806dd746dd686dd5c6dd516dd456dd396dd2e6dd226dd176dd0b6dd006dcf56d,
        0xce96dcde6dcd36dcc86dcbd6dcb26dca76dc9c6dc916dc866dc7b6dc716dc666,
        0xdc5b6dc516dc466dc3c6dc316dc276dc1d6dc126dc086dbfe6dbf46dbea6dbe0,
        0x6dbd66dbcc6dbc26dbb86dbae6dba56db9b6db916db886db7e6db756db6b6db6,
        0x26db586db4f6db466db3d6db336db2a6db216db186db0f6db066dafe6daf56da,
        0xec6dae36dadb6dad26dac96dac16dab86dab06daa86da9f6da976da8f6da876d,
        0xa7f6da776da6e6da676da5f6da576da4f6da476da3f6da386da306da296da216,
        0xda1a6da126da0b6da036d9fc6d9f56d9ee6d9e76d9e06d9d96d9d26d9cb6d9c4,
        0x6d9bd6d9b66d9af6d9a96d9a26d99c6d9956d98f6d9886d9826d97b6d9756d96,
        0xf6d9696d9636d95d6d9576d9516d94b6d9456d93f6d9396d9336d92e6d9286d9,
        0x236d91d6d9186d9126d90d6d9086d9026d8fd6d8f86d8f36d8ee6d8e96d8e46d,
        0x8df6d8da6d8d56d8d06d8cc6d8c76d8c36d8be6d8ba6d8b56d8b16d8ac6d8a86,
        0xd8a46d8a06d89c6d8976d8936d88f6d88c6d8886d8846d8806d87c6d8796d875,
        0x6d8726d86e6d86b6d8676d8646d8616d85d6d85a6d8576d8546d8516d84e6d84,
        0xb6d8486d8466d8436d8406d83e6d83b6d8386d8366d8336d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81c6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 197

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
        checkHeight grid (reachTick 150 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 197 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 197 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 197 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 197 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P197
