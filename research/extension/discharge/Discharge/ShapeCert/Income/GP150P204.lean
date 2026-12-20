import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007aff47afd27af997af4a7aee57ae6d7ade07ad427ac927abd27ab027aa2,
        0x67a93d7a8497a74a7a6447a5357a4217a3067a1e67a0c379f9d79e7479d4979c,
        0x1d79af0799c379896797697963d79513793ea792c27919d7907878f5678e3778,
        0xd1a78bff78ae7789d1788be787ae786a0785957848c783877828478184780867,
        0x7f8b77e9377d9d77caa77bba77acc779e0778f8778117772e7764c7756d77490,
        0x773b6772de77208771347706276f9376ec676dfa76d3176c6a76ba576ae276a2,
        0x076961768a3767e77672e76675765bf7650a76457763a6762f6762487619b760,
        0xf07604775f9f75ef875e5375daf75d0d75c6c75bcd75b2f75a92759f67595c75,
        0x8c37582c75795757007566c755d975547754b775427753997530c75280751f57,
        0x516b750e27505a74fd374f4d74ec874e4474dc174d3f74cbe74c3e74bbe74b40,
        0x74ac274a46749ca7494f748d57485b747e37476b746f47467e74609745947452,
        0x0744ad7443b743c974358742e8742797420a7419c7412e740c27405673fea73f,
        0x7f73f1573eac73e4373ddb73d7373d0c73ca673c4073bdb73b7673b1273aae73,
        0xa4c739e97398773926738c57386573805737a673748736ea7368c7362f735d27,
        0x35767351b734bf734657340b733b173358732ff732a67324f731f7731a07314a,
        0x730f37309e7304972ff472f9f72f4b72ef872ea572e5272dff72dad72d5c72d0,
        0xb72cba72c6972c1972bca72b7a72b2c72add72a8f72a41729f4729a67295a729,
        0x0d728c1728767282a727df727947274a72700726b67266d72624725db7259372,
        0x54b72503724bb724747242d723e7723a17235b72315722d07228a72246722017,
        0x21bd7217972135720f2720af7206c7202a71fe771fa571f6471f2271ee171ea0,
        0x71e5f71e1f71ddf71d9f71d5f71d2071ce071ca271c6371c2471be671ba871b6,
        0xb71b2d71af071ab371a7671a3a719fd719c1719857194a7190e718d371898718,
        0x5e71823717e9717af717757173b71702716c971690716577161e715e6715ae71,
        0x5767153e71506714cf71498714617142a713f3713bd71387713517131b712e57,
        0x12b07127a7124571210711dc711a7711737113f7110b710d7710a3710707103c,
        0x7100970fd670fa470f7170f3f70f0c70eda70ea870e7770e4570e1470de270db,
        0x170d8070d5070d1f70cee70cbe70c8e70c5e70c2e70bff70bcf70ba070b7170b,
        0x4270b1370ae470ab570a8770a5970a2a709fd709cf709a170973709467091970,
        0x8ec708bf7089270865708397080c707e0707b4707887075c7073070705706d97,
        0x06ae70683706587062d70602705d7705ad70582705587052e70504704da704b0,
        0x704877045d704347040b703e2703b970390703677033e70316702ee702c57029,
        0xd702757024d70225701fe701d6701af70188701607013970112700eb700c5700,
        0x9e70078700517002b700056ffdf6ffb96ff936ff6d6ff486ff226fefd6fed86f,
        0xeb26fe8d6fe686fe446fe1f6fdfa6fdd66fdb16fd8d6fd696fd456fd216fcfd6,
        0xfcd96fcb56fc926fc6e6fc4b6fc276fc046fbe16fbbe6fb9b6fb786fb566fb33,
        0x6fb116faee6facc6faaa6fa886fa666fa446fa226fa006f9df6f9bd6f99c6f97,
        0xa6f9596f9386f9176f8f66f8d56f8b46f8946f8736f8526f8326f8126f7f26f7,
        0xd16f7b16f7916f7716f7526f7326f7126f6f36f6d36f6b46f6956f6766f6576f,
        0x6386f6196f5fa6f5db6f5bc6f59e6f57f6f5616f5436f5246f5066f4e86f4ca6,
        0xf4ac6f48e6f4716f4536f4356f4186f3fb6f3dd6f3c06f3a36f3866f3696f34c,
        0x6f32f6f3126f2f56f2d96f2bc6f2a06f2846f2676f24b6f22f6f2136f1f76f1d,
        0xb6f1bf6f1a36f1886f16c6f1506f1356f11a6f0fe6f0e36f0c86f0ad6f0926f0,
        0x776f05c6f0416f0276f00c6eff16efd76efbd6efa26ef886ef6e6ef546ef3a6e,
        0xf206ef066eeec6eed26eeb86ee9f6ee856ee6c6ee526ee396ee206ee066eded6,
        0xedd46edbb6eda26ed896ed716ed586ed3f6ed276ed0e6ecf66ecdd6ecc56ecad,
        0x6ec956ec7c6ec646ec4c6ec356ec1d6ec056ebed6ebd66ebbe6eba66eb8f6eb7,
        0x86eb606eb496eb326eb1b6eb046eaed6ead66eabf6eaa86ea916ea7b6ea646ea,
        0x4e6ea376ea216ea0a6e9f46e9de6e9c86e9b26e99c6e9866e9706e95a6e9446e,
        0x92e6e9196e9036e8ed6e8d86e8c36e8ad6e8986e8836e86e6e8586e8436e82e6,
        0xe8196e8056e7f06e7db6e7c66e7b26e79d6e7896e7746e7606e74b6e7376e723,
        0x6e70f6e6fb6e6e76e6d36e6bf6e6ab6e6976e6836e6706e65c6e6486e6356e62,
        0x16e60e6e5fb6e5e76e5d46e5c16e5ae6e59b6e5886e5756e5626e54f6e53d6e5,
        0x2a6e5176e5056e4f26e4e06e4cd6e4bb6e4a86e4966e4846e4726e4606e44e6e,
        0x43c6e42a6e4186e4066e3f46e3e36e3d16e3bf6e3ae6e39c6e38b6e37a6e3686,
        0xe3576e3466e3356e3246e3126e3016e2f16e2e06e2cf6e2be6e2ad6e29d6e28c,
        0x6e27b6e26b6e25b6e24a6e23a6e2296e2196e2096e1f96e1e96e1d96e1c96e1b,
        0x96e1a96e1996e1896e17a6e16a6e15a6e14b6e13b6e12c6e11d6e10d6e0fe6e0,
        0xef6e0e06e0d06e0c16e0b26e0a36e0946e0866e0776e0686e0596e04b6e03c6e,
        0x02d6e01f6e0106e0026dff46dfe56dfd76dfc96dfbb6dfad6df9f6df916df836,
        0xdf756df676df596df4b6df3e6df306df226df156df076defa6deed6dedf6ded2,
        0x6dec56deb86deaa6de9d6de906de836de766de696de5d6de506de436de366de2,
        0xa6de1d6de116de046ddf86ddeb6dddf6ddd36ddc76ddba6ddae6dda26dd966dd,
        0x8a6dd7e6dd726dd676dd5b6dd4f6dd436dd386dd2c6dd216dd156dd0a6dcfe6d,
        0xcf36dce86dcdc6dcd16dcc66dcbb6dcb06dca56dc9a6dc8f6dc846dc7a6dc6f6,
        0xdc646dc596dc4f6dc446dc3a6dc2f6dc256dc1b6dc106dc066dbfc6dbf26dbe8,
        0x6dbde6dbd46dbca6dbc06dbb66dbac6dba26db996db8f6db856db7c6db726db6,
        0x96db606db566db4d6db446db3a6db316db286db1f6db166db0d6db046dafb6da,
        0xf36daea6dae16dad86dad06dac76dabf6dab66daae6daa56da9d6da956da8d6d,
        0xa856da7c6da746da6c6da646da5c6da556da4d6da456da3d6da366da2e6da266,
        0xda1f6da176da106da096da016d9fa6d9f36d9ec6d9e46d9dd6d9d66d9cf6d9c8,
        0x6d9c26d9bb6d9b46d9ad6d9a76d9a06d9996d9936d98c6d9866d9806d9796d97,
        0x36d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9376d9316d92c6d9,
        0x266d9216d91b6d9166d9106d90b6d9066d9006d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d36d8cf6d8ca6d8c56d8c16d8bc6d8b86d8b36d8af6d8ab6,
        0xd8a66d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7affa7afe37afb57af717af177aea97ae267ad907ace97ac317ab697aa937a9b,
        0x17a8c27a7c97a6c67a5bc7a4aa7a3927a2757a1537a02f79f0779ddd79cb179b,
        0x8579a587992b797fe796d2795a67947d793547922e7910978fe678ec678da778,
        0xc8b78b7278a5b789467883578726786197851078409783047820378104780077,
        0x7f0e77e1777d2377c3177b4277a557796b778847779f776bc775dc774fe77422,
        0x77349772727719d770ca76ffa76f2c76e5f76d9576ccd76c0776b4376a80769c,
        0x076902768457678a766d17661a76564764b0763fe7634d7629e761f176145760,
        0x9b75ff275f4b75ea575e0175d5e75cbc75c1c75b7d75ae075a44759a97590f75,
        0x877757e07574a756b67562275590754ff7546f753e075352752c67523a751b07,
        0x51267509e7501674f9074f0a74e8674e0274d8074cfe74c7e74bfe74b7f74b01,
        0x74a8474a077498c74911748987481f747a77472f746b974643745ce7455a744e,
        0x774474744027439174320742b074241741d374165740f87408c7402073fb573f,
        0x4a73ee073e7773e0f73da773d3f73cd973c7373c0d73ba873b4473ae073a7d73,
        0xa1a739b873957738f67389573835737d67377773719736bb7365d73600735a47,
        0x3548734ed7349273438733de733847332b732d37327a73223731cc731757311e,
        0x730c9730737301e72fc972f7572f2172ece72e7b72e2872dd672d8572d3372ce,
        0x272c9272c4172bf172ba272b5372b0472ab672a6872a1a729cd7298072933728,
        0xe77289b7285072805727ba7276f72725726db7269272648725ff725b77256f72,
        0x527724df72498724517240a723c47237e72338722f2722ad7226872223721df7,
        0x219b7215772114720d07208d7204b7200871fc671f8471f4371f0171ec071e80,
        0x71e3f71dff71dbf71d7f71d3f71d0071cc171c8271c4471c0571bc771b8971b4,
        0xc71b0f71ad171a9571a5871a1b719df719a3719687192c718f1718b67187b718,
        0x4071806717cc71792717587171e716e5716ac716737163a71602715ca7159171,
        0x55a71522714ea714b37147c714457140e713d8713a27136c7133671300712ca7,
        0x1295712607122b711f6711c17118d7115971125710f1710bd710897105671023,
        0x70ff070fbd70f8a70f5870f2570ef370ec170e8f70e5e70e2c70dfb70dca70d9,
        0x970d6870d3770d0770cd670ca670c7670c4670c1670be770bb770b8870b5970b,
        0x2a70afb70acd70a9e70a7070a4270a13709e6709b87098a7095d7092f7090270,
        0x8d5708a87087b7084f70822707f6707ca7079e70772707467071a706ef706c47,
        0x06987066d7064270617705ed705c2705987056d7054370519704ef704c57049c,
        0x70472704497041f703f6703cd703a47037b703537032a70302702d9702b17028,
        0x9702617023970212701ea701c37019b701747014d70126700ff700d8700b1700,
        0x8b700647003e700186fff26ffcc6ffa66ff806ff5b6ff356ff106feea6fec56f,
        0xea06fe7b6fe566fe316fe0c6fde86fdc36fd9f6fd7b6fd576fd336fd0f6fceb6,
        0xfcc76fca36fc806fc5c6fc396fc166fbf36fbd06fbad6fb8a6fb676fb456fb22,
        0x6fb006fadd6fabb6fa996fa776fa556fa336fa116f9ef6f9ce6f9ac6f98b6f96,
        0xa6f9496f9276f9066f8e56f8c56f8a46f8836f8636f8426f8226f8026f7e16f7,
        0xc16f7a16f7816f7626f7426f7226f7036f6e36f6c46f6a46f6856f6666f6476f,
        0x6286f6096f5ea6f5cc6f5ad6f58f6f5706f5526f5336f5156f4f76f4d96f4bb6,
        0xf49d6f4806f4626f4446f4276f4096f3ec6f3cf6f3b16f3946f3776f35a6f33d,
        0x6f3216f3046f2e76f2cb6f2ae6f2926f2756f2596f23d6f2216f2056f1e96f1c,
        0xd6f1b16f1956f17a6f15e6f1436f1276f10c6f0f16f0d66f0ba6f09f6f0846f0,
        0x6a6f04f6f0346f0196efff6efe46efca6efaf6ef956ef7b6ef616ef476ef2d6e,
        0xf136eef96eedf6eec56eeab6ee926ee786ee5f6ee466ee2c6ee136edfa6ede16,
        0xedc86edaf6ed966ed7d6ed646ed4c6ed336ed1a6ed026ecea6ecd16ecb96eca1,
        0x6ec896ec706ec586ec416ec296ec116ebf96ebe16ebca6ebb26eb9b6eb836eb6,
        0xc6eb556eb3d6eb266eb0f6eaf86eae16eaca6eab46ea9d6ea866ea6f6ea596ea,
        0x426ea2c6ea166e9ff6e9e96e9d36e9bd6e9a76e9916e97b6e9656e94f6e9396e,
        0x9236e90e6e8f86e8e36e8cd6e8b86e8a36e88d6e8786e8636e84e6e8396e8246,
        0xe80f6e7fa6e7e56e7d16e7bc6e7a76e7936e77e6e76a6e7566e7416e72d6e719,
        0x6e7056e6f16e6dd6e6c96e6b56e6a16e68d6e6796e6666e6526e63f6e62b6e61,
        0x86e6046e5f16e5de6e5cb6e5b86e5a46e5916e57e6e56c6e5596e5466e5336e5,
        0x206e50e6e4fb6e4e96e4d66e4c46e4b26e49f6e48d6e47b6e4696e4576e4456e,
        0x4336e4216e40f6e3fd6e3eb6e3da6e3c86e3b76e3a56e3946e3826e3716e3606,
        0xe34e6e33d6e32c6e31b6e30a6e2f96e2e86e2d76e2c66e2b66e2a56e2946e284,
        0x6e2736e2636e2526e2426e2326e2216e2116e2016e1f16e1e16e1d16e1c16e1b,
        0x16e1a16e1916e1826e1726e1626e1536e1436e1346e1246e1156e1066e0f66e0,
        0xe76e0d86e0c96e0ba6e0ab6e09c6e08d6e07e6e06f6e0616e0526e0436e0356e,
        0x0266e0186e0096dffb6dfec6dfde6dfd06dfc26dfb46dfa66df986df8a6df7c6,
        0xdf6e6df606df526df446df376df296df1c6df0e6df016def36dee66ded96decb,
        0x6debe6deb16dea46de976de8a6de7d6de706de636de566de496de3d6de306de2,
        0x46de176de0a6ddfe6ddf26dde56ddd96ddcd6ddc06ddb46dda86dd9c6dd906dd,
        0x846dd786dd6c6dd616dd556dd496dd3d6dd326dd266dd1b6dd0f6dd046dcf96d,
        0xced6dce26dcd76dccc6dcc16dcb56dcaa6dca06dc956dc8a6dc7f6dc746dc696,
        0xdc5f6dc546dc4a6dc3f6dc356dc2a6dc206dc166dc0b6dc016dbf76dbed6dbe3,
        0x6dbd96dbcf6dbc56dbbb6dbb16dba76db9e6db946db8a6db816db776db6e6db6,
        0x46db5b6db526db486db3f6db366db2d6db246db1b6db126db096db006daf76da,
        0xee6dae56dadd6dad46dacc6dac36daba6dab26daaa6daa16da996da916da896d,
        0xa806da786da706da686da606da586da516da496da416da396da326da2a6da236,
        0xda1b6da146da0c6da056d9fe6d9f66d9ef6d9e86d9e16d9da6d9d36d9cc6d9c5,
        0x6d9be6d9b76d9b16d9aa6d9a36d99d6d9966d9906d9896d9836d97d6d9766d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93a6d9346d92f6d9296d9,
        0x236d91e6d9186d9136d90e6d9086d9036d8fe6d8f96d8f46d8ee6d8e96d8e46d,
        0x8e06d8db6d8d66d8d16d8cc6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86e6d86b6d8686d8646d8616d85e6d85b6d8576d8546d8516d84e6d84,
        0xb6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 204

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
        checkHeight grid (reachTick 150 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 204 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 204 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 204 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 204 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P204
