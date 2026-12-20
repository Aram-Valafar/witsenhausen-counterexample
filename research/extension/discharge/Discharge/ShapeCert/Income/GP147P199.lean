import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bf879bdf79bb679b7d79b3479add79a7779a0379981798f379858797b,
        0x2797027964879584794b8793e57930b7922b791457905a78f6c78e7978d8278c,
        0x8a78b8f78a9278993788937879278692785917848f7838f7828e7818e7809077,
        0xf9177e9577d9977c9f77ba677aaf779b9778c5777d2776e2775f3775067741a7,
        0x73317724a771657708176f9f76ec076de276d0676c2c76b5576a7f769aa768d8,
        0x76808767397666d765a2764d9764117634c76288761c6761067604875f8b75ed,
        0x075e1675d5e75ca875bf375b4075a8e759de7592f75882757d67572c75683755,
        0xdc7553675491753ee7534c752ab7520c7516d750d17503574f9a74f0174e6974,
        0xdd274d3d74ca874c1574b8374af174a61749d274944748b87482c747a1747177,
        0x468e746067457f744f974475743f07436d742eb7426a741e97416a740eb7406d,
        0x73ff073f7473ef873e7e73e0473d8b73d1373c9c73c2573baf73b3a73ac673a5,
        0x2739df7396d738fb7388b7381b737ab7373c736ce73661735f4735887351c734,
        0xb273447733de733757330c732a57323d731d7731717310b730a67304272fde72,
        0xf7b72f1872eb672e5572df472d9372d3372cd472c7572c1672bb872b5b72afe7,
        0x2aa172a45729e97298e72934728da7288072827727ce727757271e726c67266f,
        0x72618725c27256d72517724c27246e7241a723c67237372320722cd7227b7222,
        0x9721d87218772136720e6720967204771ff871fa971f5b71f0d71ebf71e7271e,
        0x2571dd871d8c71d4071cf471ca971c5e71c1371bc971b7f71b3571aec71aa371,
        0xa5a71a12719ca719827193a718f3718ac718667181f717d9717947174e717097,
        0x16c4716807163b715f7715b4715707152d714ea714a87146571423713e1713a0,
        0x7135e7131d712dc7129c7125c7121c711dc7119c7115d7111e710df710a07106,
        0x27102470fe670fa870f6b70f2e70ef170eb470e7870e3c70dff70dc470d8870d,
        0x4d70d1270cd770c9c70c6170c2770bed70bb370b7a70b4070b0770ace70a9570,
        0xa5c70a24709ec709b47097c709447090d708d67089f7086870831707fb707c47,
        0x078e7075870723706ed706b8706837064e70619705e4705b07057c7054870514,
        0x704e0704ac704797044670413703e0703ad7037b7034870316702e4702b27028,
        0x07024f7021e701ec701bb7018a7015a70129700f9700c8700987006870039700,
        0x096ffda6ffaa6ff7b6ff4c6ff1d6feee6fec06fe916fe636fe356fe076fdd96f,
        0xdab6fd7e6fd506fd236fcf66fcc96fc9c6fc706fc436fc176fbea6fbbe6fb926,
        0xfb666fb3a6fb0f6fae36fab86fa8d6fa626fa376fa0c6f9e16f9b76f98c6f962,
        0x6f9386f90e6f8e46f8ba6f8906f8676f83d6f8146f7eb6f7c26f7996f7706f74,
        0x76f71f6f6f66f6ce6f6a66f67e6f6566f62e6f6066f5df6f5b76f5906f5696f5,
        0x416f51a6f4f36f4cd6f4a66f47f6f4596f4336f40c6f3e66f3c06f39a6f3746f,
        0x34f6f3296f3046f2de6f2b96f2946f26f6f24a6f2256f2006f1dc6f1b76f1936,
        0xf16f6f14a6f1266f1026f0de6f0bb6f0976f0736f0506f02c6f0096efe66efc3,
        0x6efa06ef7d6ef5a6ef376ef156eef26eed06eeae6ee8b6ee696ee476ee256ee0,
        0x46ede26edc06ed9f6ed7d6ed5c6ed3b6ed196ecf86ecd76ecb76ec966ec756ec,
        0x546ec346ec136ebf36ebd36ebb36eb936eb736eb536eb336eb136eaf36ead46e,
        0xab46ea956ea766ea576ea376ea186e9fa6e9db6e9bc6e99d6e97f6e9606e9426,
        0xe9236e9056e8e76e8c96e8ab6e88d6e86f6e8516e8336e8166e7f86e7db6e7bd,
        0x6e7a06e7836e7666e7496e72c6e70f6e6f26e6d56e6b96e69c6e6806e6636e64,
        0x76e62b6e60f6e5f26e5d66e5ba6e59f6e5836e5676e54b6e5306e5146e4f96e4,
        0xde6e4c26e4a76e48c6e4716e4566e43b6e4206e4056e3eb6e3d06e3b66e39b6e,
        0x3816e3676e34c6e3326e3186e2fe6e2e46e2ca6e2b06e2976e27d6e2636e24a6,
        0xe2306e2176e1fe6e1e46e1cb6e1b26e1996e1806e1676e14e6e1366e11d6e104,
        0x6e0ec6e0d36e0bb6e0a26e08a6e0726e05a6e0426e02a6e0126dffa6dfe26dfc,
        0xa6dfb36df9b6df836df6c6df556df3d6df266df0f6def76dee06dec96deb26de,
        0x9b6de856de6e6de576de416de2a6de136ddfd6dde76ddd06ddba6dda46dd8e6d,
        0xd786dd626dd4c6dd366dd206dd0a6dcf46dcdf6dcc96dcb46dc9e6dc896dc746,
        0xdc5e6dc496dc346dc1f6dc0a6dbf56dbe06dbcb6dbb66dba26db8d6db786db64,
        0x6db4f6db3b6db276db126dafe6daea6dad66dac26daae6da9a6da866da726da5,
        0xe6da4a6da376da236da106d9fc6d9e96d9d56d9c26d9af6d99c6d9896d9766d9,
        0x636d9506d93d6d92a6d9176d9046d8f26d8df6d8cc6d8ba6d8a76d8956d8836d,
        0x8706d85e6d84c6d83a6d8286d8166d8046d7f26d7e06d7cf6d7bd6d7ab6d79a6,
        0xd7886d7776d7656d7546d7426d7316d7206d70f6d6fe6d6ed6d6dc6d6cb6d6ba,
        0x6d6a96d6986d6876d6776d6666d6566d6456d6356d6246d6146d6046d5f36d5e,
        0x36d5d36d5c36d5b36d5a36d5936d5836d5736d5646d5546d5446d5356d5256d5,
        0x166d5066d4f76d4e76d4d86d4c96d4ba6d4ab6d49c6d48d6d47e6d46f6d4606d,
        0x4516d4426d4346d4256d4166d4086d3f96d3eb6d3dc6d3ce6d3c06d3b26d3a36,
        0xd3956d3876d3796d36b6d35d6d34f6d3426d3346d3266d3186d30b6d2fd6d2f0,
        0x6d2e26d2d56d2c76d2ba6d2ad6d2a06d2936d2856d2786d26b6d25e6d2526d24,
        0x56d2386d22b6d21f6d2126d2056d1f96d1ec6d1e06d1d36d1c76d1bb6d1af6d1,
        0xa26d1966d18a6d17e6d1726d1666d15a6d14f6d1436d1376d12b6d1206d1146d,
        0x1096d0fd6d0f26d0e66d0db6d0d06d0c56d0b96d0ae6d0a36d0986d08d6d0826,
        0xd0776d06d6d0626d0576d04c6d0426d0376d02d6d0226d0186d00d6d0036cff9,
        0x6cfef6cfe46cfda6cfd06cfc66cfbc6cfb26cfa96cf9f6cf956cf8b6cf826cf7,
        0x86cf6e6cf656cf5b6cf526cf496cf3f6cf366cf2d6cf246cf1b6cf126cf086cf,
        0x006cef76ceee6cee56cedc6ced36cecb6cec26ceba6ceb16cea96cea06ce986c,
        0xe906ce876ce7f6ce776ce6f6ce676ce5f6ce576ce4f6ce476ce3f6ce386ce306,
        0xce286ce216ce196ce126ce0a6ce036cdfb6cdf46cded6cde66cddf6cdd76cdd0,
        0x6cdc96cdc26cdbc6cdb56cdae6cda76cda16cd9a6cd936cd8d6cd866cd806cd7,
        0x96cd736cd6d6cd676cd616cd5a6cd546cd4e6cd486cd426cd3d6cd376cd316cd,
        0x2b6cd266cd206cd1b6cd156cd106cd0a6cd056cd006ccfa6ccf56ccf06cceb6c,
        0xce66cce16ccdc6ccd76ccd26ccce6ccc96ccc46ccc06ccbb6ccb66ccb26ccae6,
        0xcca96cca56cca16cc9d6cc986cc946cc906cc8c6cc896cc856cc816cc7d6cc79,
        0x6cc766cc726cc6f6cc6b6cc686cc646cc616cc5e6cc5b6cc576cc546cc516cc4,
        0xe6cc4b6cc486cc466cc436cc406cc3d6cc3b6cc386cc366cc336cc316cc2f6cc,
        0x2c6cc2a6cc286cc266cc246cc226cc206cc1e6cc1c6cc1a6cc196cc176cc156c,
        0xc146cc126cc116cc106cc0e6cc0d6cc0c6cc0b6cc0a6cc096cc086cc076cc066,
        0xcc056cc046cc046cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bfc79beb79bcb79b9979b5979b0979aaa79a3c799c279939798a5798057975,
        0xa796a4795e57951d7944e793777929b791b7790cf78fe278ef178dfd78d0578c,
        0x0b78b0f78a11789127881278711786107850f7840e7830d7820d7810e7800f77,
        0xf1277e1677d1b77c2177b2977a337793e7784b77759776697757c7748f773a57,
        0x72bd771d7770f27701076f2f76e5076d7376c9976bc076ae976a14769417686f,
        0x767a0766d2766077653d76474763ae762ea7622776166760a675fe975f2d75e7,
        0x275dba75d0275c4d75b9975ae675a3675986758d87582c75781756d77562f755,
        0x88754e37543f7539c752fb7525b751bc7511f7508274fe774f4e74eb574e1e74,
        0xd8774cf274c5e74bcb74b3a74aa974a1a7498b748fe74871747e67475c746d27,
        0x464a745c37453c744b774432743af7432c742aa74229741a97412a740ac7402e,
        0x73fb273f3673ebb73e4173dc873d4f73cd773c6073bea73b7473b0073a8c73a1,
        0x8739a673934738c373852737e37377473705736977362a735be73552734e7734,
        0x7c73412733a973340732d8732717320a731a47313e730d9730747301072fad72,
        0xf4a72ee772e8572e2472dc372d6372d0372ca472c4572be772b8972b2c72acf7,
        0x2a7372a17729bc7296172907728ad72853727fa727a272749726f27269a72644,
        0x725ed7259772542724ed7249872444723f07239c72349722f6722a4722527220,
        0x1721af7215f7210e720be7206f7201f71fd071f8271f3471ee671e9871e4b71d,
        0xfe71db271d6671d1a71cce71c8371c3871bee71ba471b5a71b1071ac771a7e71,
        0xa36719ee719a67195e71917718d07188971842717fc717b6717717172c716e77,
        0x16a27165e71619715d6715927154f7150c714c9714867144471402713c07137f,
        0x7133e712fd712bc7127c7123c711fc711bc7117c7113d710fe710c0710817104,
        0x37100570fc770f8a70f4c70f0f70ed370e9670e5a70e1d70de270da670d6a70d,
        0x2f70cf470cb970c7f70c4470c0a70bd070b9670b5d70b2370aea70ab170a7970,
        0xa4070a08709d0709987096070929708f1708ba708837084c70816707df707a97,
        0x07737073e70708706d27069d7066870633705ff705ca70596705627052e704fa,
        0x704c6704937045f7042c703f9703c670394703617032f702fd702cb702997026,
        0x87023670205701d4701a3701727014170111700e1700b07008070051700216ff,
        0xf16ffc26ff936ff646ff356ff066fed76fea96fe7a6fe4c6fe1e6fdf06fdc26f,
        0xd956fd676fd3a6fd0d6fce06fcb36fc866fc596fc2d6fc006fbd46fba86fb7c6,
        0xfb506fb256faf96face6faa26fa776fa4c6fa216f9f76f9cc6f9a16f9776f94d,
        0x6f9236f8f96f8cf6f8a56f87c6f8526f8296f7ff6f7d66f7ad6f7856f75c6f73,
        0x36f70b6f6e26f6ba6f6926f66a6f6426f61a6f5f26f5cb6f5a36f57c6f5556f5,
        0x2e6f5076f4e06f4b96f4936f46c6f4466f41f6f3f96f3d36f3ad6f3876f3626f,
        0x33c6f3166f2f16f2cc6f2a76f2816f25c6f2386f2136f1ee6f1ca6f1a56f1816,
        0xf15c6f1386f1146f0f06f0cc6f0a96f0856f0626f03e6f01b6eff86efd46efb1,
        0x6ef8e6ef6c6ef496ef266ef046eee16eebf6ee9d6ee7a6ee586ee366ee146edf,
        0x36edd16edaf6ed8e6ed6d6ed4b6ed2a6ed096ece86ecc76eca66ec856ec656ec,
        0x446ec246ec036ebe36ebc36eba36eb836eb636eb436eb236eb036eae46eac46e,
        0xaa56ea856ea666ea476ea286ea096e9ea6e9cb6e9ad6e98e6e96f6e9516e9326,
        0xe9146e8f66e8d86e8ba6e89c6e87e6e8606e8426e8256e8076e7ea6e7cc6e7af,
        0x6e7926e7746e7576e73a6e71d6e7016e6e46e6c76e6aa6e68e6e6716e6556e63,
        0x96e61d6e6006e5e46e5c86e5ac6e5916e5756e5596e53e6e5226e5076e4eb6e4,
        0xd06e4b56e49a6e47e6e4636e4486e42e6e4136e3f86e3dd6e3c36e3a86e38e6e,
        0x3746e3596e33f6e3256e30b6e2f16e2d76e2bd6e2a36e28a6e2706e2576e23d6,
        0xe2246e20a6e1f16e1d86e1bf6e1a66e18d6e1746e15b6e1426e1296e1116e0f8,
        0x6e0df6e0c76e0af6e0966e07e6e0666e04e6e0366e01e6e0066dfee6dfd66dfb,
        0xe6dfa76df8f6df786df606df496df326df1a6df036deec6ded56debe6dea76de,
        0x906de796de636de4c6de356de1f6de086ddf26dddb6ddc56ddaf6dd996dd836d,
        0xd6d6dd576dd416dd2b6dd156dcff6dcea6dcd46dcbe6dca96dc946dc7e6dc696,
        0xdc546dc3f6dc296dc146dbff6dbea6dbd66dbc16dbac6db976db836db6e6db5a,
        0x6db456db316db1c6db086daf46dae06dacc6dab86daa46da906da7c6da686da5,
        0x46da416da2d6da196da066d9f36d9df6d9cc6d9b96d9a56d9926d97f6d96c6d9,
        0x596d9466d9336d9206d90e6d8fb6d8e86d8d66d8c36d8b16d89e6d88c6d87a6d,
        0x8676d8556d8436d8316d81f6d80d6d7fb6d7e96d7d76d7c66d7b46d7a26d7916,
        0xd77f6d76e6d75c6d74b6d73a6d7286d7176d7066d6f56d6e46d6d36d6c26d6b1,
        0x6d6a06d6906d67f6d66e6d65e6d64d6d63d6d62c6d61c6d60c6d5fb6d5eb6d5d,
        0xb6d5cb6d5bb6d5ab6d59b6d58b6d57b6d56b6d55c6d54c6d53c6d52d6d51d6d5,
        0x0e6d4fe6d4ef6d4e06d4d06d4c16d4b26d4a36d4946d4856d4766d4676d4586d,
        0x44a6d43b6d42c6d41e6d40f6d4006d3f26d3e46d3d56d3c76d3b96d3aa6d39c6,
        0xd38e6d3806d3726d3646d3566d3486d33b6d32d6d31f6d3126d3046d2f66d2e9,
        0x6d2dc6d2ce6d2c16d2b46d2a66d2996d28c6d27f6d2726d2656d2586d24b6d23,
        0xe6d2326d2256d2186d20c6d1ff6d1f36d1e66d1da6d1cd6d1c16d1b56d1a96d1,
        0x9c6d1906d1846d1786d16c6d1606d1546d1496d13d6d1316d1266d11a6d10e6d,
        0x1036d0f76d0ec6d0e16d0d56d0ca6d0bf6d0b46d0a96d09e6d0936d0886d07d6,
        0xd0726d0676d05c6d0526d0476d03d6d0326d0276d01d6d0136d0086cffe6cff4,
        0x6cfea6cfdf6cfd56cfcb6cfc16cfb76cfad6cfa46cf9a6cf906cf866cf7d6cf7,
        0x36cf6a6cf606cf576cf4d6cf446cf3b6cf316cf286cf1f6cf166cf0d6cf046ce,
        0xfb6cef26cee96cee16ced86cecf6cec76cebe6ceb56cead6cea46ce9c6ce946c,
        0xe8b6ce836ce7b6ce736ce6b6ce636ce5b6ce536ce4b6ce436ce3b6ce346ce2c6,
        0xce246ce1d6ce156ce0e6ce066cdff6cdf86cdf06cde96cde26cddb6cdd46cdcd,
        0x6cdc66cdbf6cdb86cdb16cdab6cda46cd9d6cd976cd906cd8a6cd836cd7d6cd7,
        0x66cd706cd6a6cd646cd5d6cd576cd516cd4b6cd456cd406cd3a6cd346cd2e6cd,
        0x286cd236cd1d6cd186cd126cd0d6cd076cd026ccfd6ccf86ccf36cced6cce86c,
        0xce36ccde6ccda6ccd56ccd06cccb6ccc66ccc26ccbd6ccb96ccb46ccb06ccab6,
        0xcca76cca36cc9f6cc9b6cc966cc926cc8e6cc8a6cc876cc836cc7f6cc7b6cc78,
        0x6cc746cc706cc6d6cc696cc666cc636cc5f6cc5c6cc596cc566cc536cc506cc4,
        0xd6cc4a6cc476cc446cc416cc3f6cc3c6cc3a6cc376cc356cc326cc306cc2d6cc,
        0x2b6cc296cc276cc256cc236cc216cc1f6cc1d6cc1b6cc1a6cc186cc166cc156c,
        0xc136cc126cc106cc0f6cc0e6cc0c6cc0b6cc0a6cc096cc086cc076cc066cc056,
        0xcc056cc046cc036cc036cc026cc026cc016cc016cc016cc006cc006cc006cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 147 199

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
        checkHeight grid (reachTick 147 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 147 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 147 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 147 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 147 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 147 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 147 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 199 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 199 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 147 199 :=
    (Slice.join 150975
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 147 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 199 150016 150975 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 199 150976 151039 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 147 199 :=
    (Slice.join 150975
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP147P199
