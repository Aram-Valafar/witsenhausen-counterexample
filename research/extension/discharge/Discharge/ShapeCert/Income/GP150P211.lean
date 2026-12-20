import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbe37cb8e7cb037ca437c9547c83d7c6fb7c59c7c41f7c2897c0e07bf2,
        0xa7bd687bb9c7b9ca7b7f67b6207b44c7b2797b0a87aedc7ad167ab547a9977a7,
        0xe17a6317a4887a2e57a14979fb379e2579c9d79b1c799a27982d796bf7955779,
        0x3f57929a7914478ff378ea878d6378c2378ae7789b178880787537862c785087,
        0x83e9782ce781b7780a577f9677e8b77d8477c8177b8177a857798c77896777a4,
        0x776b4775c8774df773f97731577235771577707c76fa376ecd76dfa76d2876c5,
        0xa76b8d76ac3769fb7693676872767b1766f27663476579764bf7640876352762,
        0x9e761ec7613c7608d75fe175f3575e8c75de475d3d75c9975bf575b5375ab375,
        0xa1475976758da7583f757a67570d75677755e17554d754ba7542875397753077,
        0x5279751ec75160750d57504b74fc274f3a74eb374e2e74da974d2574ca374c21,
        0x74ba074b2074aa174a23749a67492a748ae74834747ba74741746c974652745d,
        0xc74566744f27447e7440a7439874326742b574245741d574167740f87408b740,
        0x1e73fb273f4773edc73e7273e0973da073d3873cd073c6973c0373b9d73b3873,
        0xad473a7073a0c739aa73947738e67388573824737c47376573706736a7736497,
        0x35ec7358f73533734d77347b73421733c67336c73313732ba7326173209731b2,
        0x7315a73104730ad730587300272fad72f5972f0572eb172e5e72e0b72db872d6,
        0x672d1572cc372c7272c2272bd272b8272b3372ae472a9572a47729f9729ac729,
        0x5e72912728c5728797282d727e2727977274c72702726b87266e72625725dc72,
        0x5937254b72502724bb724737242c723e57239f7235872313722cd72288722427,
        0x21fe721b97217572131720ee720aa720677202471fe271fa071f5e71f1c71edb,
        0x71e9a71e5971e1871dd871d9871d5871d1871cd971c9a71c5b71c1c71bde71ba,
        0x071b6271b2471ae771aaa71a6d71a30719f4719b77197b7194071904718c9718,
        0x8e7185371818717de717a47176a71730716f6716bd716847164b71612715da71,
        0x5a17156971531714fa714c27148b714547141d713e6713b071379713437130d7,
        0x12d8712a27126d7123771202711ce711997116571130710fc710c87109571061,
        0x7102e70ffb70fc870f9570f6270f3070efd70ecb70e9970e6770e3670e0470dd,
        0x370da270d7170d4070d0f70cdf70cae70c7e70c4e70c1e70bef70bbf70b9070b,
        0x6170b3170b0370ad470aa570a7770a4870a1a709ec709be70991709637093570,
        0x908708db708ae708817085470828707fb707cf707a3707777074b7071f706f47,
        0x06c87069d70672706477061c705f1705c67059c70571705477051d704f3704c9,
        0x7049f704757044c70423703f9703d0703a77037e703567032d70304702dc702b,
        0x47028c702647023c70214701ec701c57019d701767014f7012870101700da700,
        0xb37008c7006670040700196fff36ffcd6ffa76ff816ff5c6ff366ff106feeb6f,
        0xec66fea16fe7b6fe576fe326fe0d6fde86fdc46fd9f6fd7b6fd576fd336fd0f6,
        0xfceb6fcc76fca36fc806fc5c6fc396fc166fbf26fbcf6fbac6fb896fb676fb44,
        0x6fb216faff6fadc6faba6fa986fa766fa546fa326fa106f9ee6f9cd6f9ab6f98,
        0xa6f9696f9476f9266f9056f8e46f8c36f8a36f8826f8616f8416f8206f8006f7,
        0xe06f7c06f7a06f7806f7606f7406f7206f7016f6e16f6c26f6a26f6836f6646f,
        0x6456f6266f6076f5e86f5c96f5ab6f58c6f56e6f54f6f5316f5136f4f56f4d76,
        0xf4b96f49b6f47d6f45f6f4426f4246f4076f3e96f3cc6f3af6f3916f3746f357,
        0x6f33a6f31e6f3016f2e46f2c86f2ab6f28f6f2726f2566f23a6f21e6f2026f1e,
        0x66f1ca6f1ae6f1926f1776f15b6f13f6f1246f1096f0ed6f0d26f0b76f09c6f0,
        0x816f0666f04b6f0306f0166effb6efe16efc66efac6ef916ef776ef5d6ef436e,
        0xf296ef0f6eef56eedb6eec16eea86ee8e6ee756ee5b6ee426ee286ee0f6edf66,
        0xeddd6edc46edab6ed926ed796ed606ed486ed2f6ed166ecfe6ece56eccd6ecb5,
        0x6ec9d6ec846ec6c6ec546ec3c6ec246ec0d6ebf56ebdd6ebc66ebae6eb976eb7,
        0xf6eb686eb506eb396eb226eb0b6eaf46eadd6eac66eaaf6ea986ea826ea6b6ea,
        0x546ea3e6ea286ea116e9fb6e9e56e9ce6e9b86e9a26e98c6e9766e9606e94a6e,
        0x9356e91f6e9096e8f46e8de6e8c96e8b36e89e6e8896e8746e85e6e8496e8346,
        0xe81f6e80a6e7f66e7e16e7cc6e7b76e7a36e78e6e77a6e7656e7516e73d6e728,
        0x6e7146e7006e6ec6e6d86e6c46e6b06e69c6e6896e6756e6616e64e6e63a6e62,
        0x76e6136e6006e5ec6e5d96e5c66e5b36e5a06e58d6e57a6e5676e5546e5416e5,
        0x2e6e51c6e5096e4f76e4e46e4d26e4bf6e4ad6e49b6e4886e4766e4646e4526e,
        0x4406e42e6e41c6e40a6e3f86e3e76e3d56e3c36e3b26e3a06e38f6e37e6e36c6,
        0xe35b6e34a6e3386e3276e3166e3056e2f46e2e36e2d36e2c26e2b16e2a06e290,
        0x6e27f6e26f6e25e6e24e6e23d6e22d6e21d6e20c6e1fc6e1ec6e1dc6e1cc6e1b,
        0xc6e1ac6e19c6e18d6e17d6e16d6e15e6e14e6e13f6e12f6e1206e1106e1016e0,
        0xf26e0e36e0d36e0c46e0b56e0a66e0976e0886e07a6e06b6e05c6e04d6e03f6e,
        0x0306e0226e0136e0056dff66dfe86dfda6dfcb6dfbd6dfaf6dfa16df936df856,
        0xdf776df696df5b6df4e6df406df326df256df176df0a6defc6deef6dee16ded4,
        0x6dec76deba6dead6de9f6de926de856de786de6c6de5f6de526de456de386de2,
        0xc6de1f6de136de066ddfa6dded6dde16ddd56ddc86ddbc6ddb06dda46dd986dd,
        0x8c6dd806dd746dd686dd5c6dd516dd456dd396dd2e6dd226dd176dd0b6dd006d,
        0xcf56dce96dcde6dcd36dcc86dcbd6dcb16dca66dc9c6dc916dc866dc7b6dc706,
        0xdc666dc5b6dc506dc466dc3b6dc316dc266dc1c6dc126dc076dbfd6dbf36dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb76dbad6dba46db9a6db906db876db7d6db736db6,
        0xa6db616db576db4e6db456db3b6db326db296db206db176db0e6db056dafc6da,
        0xf36daeb6dae26dad96dad16dac86dac06dab76daaf6daa66da9e6da966da8d6d,
        0xa856da7d6da756da6d6da656da5d6da556da4d6da466da3e6da366da2f6da276,
        0xda206da186da116da096da026d9fb6d9f36d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b56d9ae6d9a76d9a16d99a6d9936d98d6d9876d9806d97a6d97,
        0x46d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9386d9326d92c6d9,
        0x276d9216d91b6d9166d9116d90b6d9066d9016d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d46d8cf6d8ca6d8c66d8c16d8bd6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8836d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8336d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cbf27cbb97cb487caa27c9cb7c8c77c79b7c6497c4db7c3517c1b27c0027be4,
        0x67bc7e7baaf7b8dc7b7087b5337b35f7b18d7afbf7adf67ac327aa727a8b97a7,
        0x067a55a7a3b47a2147a07b79eea79d5f79bda79a5d798e57977479609794a479,
        0x346791ed7909a78f4c78e0478cc178b8378a4b78917787e8786be78598784777,
        0x835a782427812d7801c77f1077e0777d0177c0077b0277a07779107781c7772b,
        0x7763d775537746b77386772a4771c5770e97700f76f3776e6376d9076cc176bf,
        0x376b2876a5f76998768d3768117675176692765d67651c76463763ad762f8762,
        0x4576194760e47603775f8b75ee075e3775d9075ceb75c4675ba475b0375a6375,
        0x9c5759287588c757f275759756c27562c755977550375470753df7534f752c07,
        0x5232751a67511a750907500674f7e74ef774e7074deb74d6774ce474c6174be0,
        0x74b6074ae074a62749e474968748ec74871747f77477e747057468e74617745a,
        0x17452c744b774444743d17435f742ed7427d7420d7419e7412f740c27405473f,
        0xe873f7c73f1173ea773e3d73dd473d6c73d0473c9d73c3673bd073b6b73b0673,
        0xaa273a3e739db7397873916738b573854737f47379473735736d6736787361b7,
        0x35bd7356173505734a97344e733f3733997333f732e67328d73235731dd73186,
        0x7312f730d8730827302d72fd872f8372f2f72edb72e8772e3472de172d8f72d3,
        0xd72cec72c9b72c4a72bfa72baa72b5a72b0b72abc72a6e72a20729d272985729,
        0x38728eb7289f7285372808727bc7277272727726dd726937264972600725b772,
        0x56f72526724de724977245072409723c27237b72335722f0722aa72265722207,
        0x21db72197721537210f720cc72089720467200371fc171f7f71f3d71efb71eba,
        0x71e7971e3871df871db871d7871d3871cf871cb971c7a71c3b71bfd71bbf71b8,
        0x171b4371b0571ac871a8b71a4e71a12719d5719997195d71922718e6718ab718,
        0x7071836717fb717c1717877174d71713716da716a0716677162e715f6715bd71,
        0x5857154d71515714de714a67146f7143871401713cb713947135e71328712f27,
        0x12bd71287712527121d711e8711b37117f7114a71116710e2710af7107b71047,
        0x7101470fe170fae70f7b70f4970f1670ee470eb270e8070e4f70e1d70dec70db,
        0xa70d8970d5870d2870cf770cc770c9670c6670c3670c0770bd770ba770b7870b,
        0x4970b1a70aeb70abc70a8e70a5f70a3170a03709d5709a77097a7094c7091f70,
        0x8f2708c4708987086b7083e70812707e5707b97078d707617073570709706de7,
        0x06b2706877065c7063170606705db705b1705867055c7053270508704de704b4,
        0x7048a70461704377040e703e5703bc703937036a7034170319702f0702c8702a,
        0x070278702507022870200701d8701b170189701627013b70114700ed700c6700,
        0xa070079700537002c700066ffe06ffba6ff946ff6e6ff496ff236fefe6fed86f,
        0xeb36fe8e6fe696fe446fe1f6fdfb6fdd66fdb26fd8d6fd696fd456fd216fcfd6,
        0xfcd96fcb56fc926fc6e6fc4b6fc276fc046fbe16fbbe6fb9b6fb786fb556fb33,
        0x6fb106faee6facb6faa96fa876fa656fa436fa216f9ff6f9de6f9bc6f99b6f97,
        0x96f9586f9376f9166f8f56f8d46f8b36f8926f8726f8516f8316f8106f7f06f7,
        0xd06f7b06f7906f7706f7506f7306f7106f6f16f6d16f6b26f6936f6746f6546f,
        0x6356f6166f5f86f5d96f5ba6f59c6f57d6f55f6f5406f5226f5046f4e66f4c86,
        0xf4aa6f48c6f46e6f4506f4336f4156f3f86f3db6f3bd6f3a06f3836f3666f349,
        0x6f32c6f30f6f2f36f2d66f2b96f29d6f2806f2646f2486f22c6f2106f1f46f1d,
        0x86f1bc6f1a06f1846f1696f14d6f1326f1166f0fb6f0e06f0c56f0a96f08e6f0,
        0x736f0596f03e6f0236f0086efee6efd36efb96ef9f6ef846ef6a6ef506ef366e,
        0xf1c6ef026eee86eece6eeb56ee9b6ee816ee686ee4e6ee356ee1c6ee036ede96,
        0xedd06edb76ed9e6ed856ed6d6ed546ed3b6ed236ed0a6ecf26ecd96ecc16eca9,
        0x6ec906ec786ec606ec486ec306ec196ec016ebe96ebd16ebba6eba26eb8b6eb7,
        0x36eb5c6eb456eb2e6eb166eaff6eae86ead16eabb6eaa46ea8d6ea766ea606ea,
        0x496ea336ea1c6ea066e9f06e9d96e9c36e9ad6e9976e9816e96b6e9556e9406e,
        0x92a6e9146e8ff6e8e96e8d36e8be6e8a96e8936e87e6e8696e8546e83f6e82a6,
        0xe8156e8006e7eb6e7d66e7c26e7ad6e7986e7846e7706e75b6e7476e7336e71e,
        0x6e70a6e6f66e6e26e6ce6e6ba6e6a66e6926e67f6e66b6e6576e6446e6306e61,
        0xd6e6096e5f66e5e36e5d06e5bc6e5a96e5966e5836e5706e55d6e54b6e5386e5,
        0x256e5126e5006e4ed6e4db6e4c86e4b66e4a46e4916e47f6e46d6e45b6e4496e,
        0x4376e4256e4136e4016e3f06e3de6e3cc6e3bb6e3a96e3986e3866e3756e3646,
        0xe3526e3416e3306e31f6e30e6e2fd6e2ec6e2db6e2ca6e2b96e2a96e2986e287,
        0x6e2776e2666e2566e2456e2356e2256e2156e2046e1f46e1e46e1d46e1c46e1b,
        0x46e1a46e1956e1856e1756e1656e1566e1466e1376e1276e1186e1096e0f96e0,
        0xea6e0db6e0cc6e0bd6e0ae6e09f6e0906e0816e0726e0636e0556e0466e0376e,
        0x0296e01a6e00c6dffd6dfef6dfe16dfd36dfc46dfb66dfa86df9a6df8c6df7e6,
        0xdf706df626df556df476df396df2c6df1e6df106df036def66dee86dedb6dece,
        0x6dec06deb36dea66de996de8c6de7f6de726de656de586de4c6de3f6de326de2,
        0x56de196de0c6de006ddf36dde76dddb6ddcf6ddc26ddb66ddaa6dd9e6dd926dd,
        0x866dd7a6dd6e6dd626dd576dd4b6dd3f6dd346dd286dd1c6dd116dd066dcfa6d,
        0xcef6dce46dcd86dccd6dcc26dcb76dcac6dca16dc966dc8b6dc806dc766dc6b6,
        0xdc606dc566dc4b6dc406dc366dc2c6dc216dc176dc0d6dc026dbf86dbee6dbe4,
        0x6dbda6dbd06dbc66dbbc6dbb26dba86db9f6db956db8b6db826db786db6f6db6,
        0x56db5c6db536db496db406db376db2e6db256db1c6db136db0a6db016daf86da,
        0xef6dae66dade6dad56dacc6dac46dabb6dab36daaa6daa26da9a6da926da896d,
        0xa816da796da716da696da616da596da516da4a6da426da3a6da326da2b6da236,
        0xda1c6da146da0d6da066d9fe6d9f76d9f06d9e96d9e26d9da6d9d36d9cd6d9c6,
        0x6d9bf6d9b86d9b16d9aa6d9a46d99d6d9976d9906d98a6d9836d97d6d9776d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93a6d9356d92f6d9296d9,
        0x246d91e6d9196d9136d90e6d9096d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a56d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8586d8546d8516d84e6d84,
        0xc6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 211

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
        checkHeight grid (reachTick 150 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 211 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 211 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 211 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 211 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 211 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 211 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 211 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P211
