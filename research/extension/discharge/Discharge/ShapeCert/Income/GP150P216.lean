import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P216

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007dfc87df247de1a7dcb47db007d9127d6e87d49d7d2367cfbb7cd347caa,
        0xd7c8257c5a07c3227c0af7be467bbea7b99a7b7567b5207b2f87b0dc7aecc7ac,
        0xca7aad47a8e97a70a7a5367a36d7a1ae79ffa79e4f79cae79b1579985797fe79,
        0x67e79507793977922e790cc78f7178e1c78cce78b8578a4378906787cf7869c7,
        0x856f784477832478206780ec77fd677ec477db777cae77ba977aa7779a9778af,
        0x777b8776c5775d5774e8773fe7731777234771537707576f9a76ec176deb76d1,
        0x876c4776b7976aac769e37691b7685676793766d276613765577649c763e3763,
        0x2c76278761c4761137606375fb675f0a75e5f75db675d0f75c6a75bc675b2375,
        0xa82759e275944758a87580c75772756da75642755ac7551875484753f2753617,
        0x52d175242751b5751297509d7501374f8a74f0274e7b74df574d7174ced74c6a,
        0x74be874b6774ae774a68749ea7496d748f074875747fa7478174708746907461,
        0x9745a27452d744b874444743d17435e742ec7427c7420b7419c7412d740bf740,
        0x5273fe573f7973f0e73ea373e3973dcf73d6773cff73c9773c3073bca73b6573,
        0xb0073a9b73a37739d4739717390f738ae7384d737ec7378c7372d736ce736707,
        0x3612735b573558734fc734a073445733ea7338f73336732dc732837322b731d3,
        0x7317c73124730ce730787302272fcd72f7872f2372ecf72e7c72e2972dd672d8,
        0x472d3272ce072c8f72c3e72bee72b9e72b4e72aff72ab072a6272a14729c6729,
        0x787292b728df7289272847727fb727b0727657271a726d0726867263c725f372,
        0x5aa7256272519724d17248a72442723fb723b57236e72328722e27229d722577,
        0x2213721ce7218a7214572102720be7207b7203871ff571fb371f7171f2f71eee,
        0x71eac71e6b71e2a71dea71daa71d6a71d2a71cea71cab71c6c71c2d71bef71bb,
        0x171b7371b3571af771aba71a7d71a4071a04719c77198b7194f71914718d8718,
        0x9d7186271827717ed717b3717787173f71705716cb716927165971620715e871,
        0x5af715777153f71507714d071498714617142a713f3713bd71386713507131a7,
        0x12e4712af71279712447120f711da711a5711717113c71108710d4710a17106d,
        0x7103a7100670fd370fa070f6e70f3b70f0970ed670ea470e7270e4170e0f70dd,
        0xe70dad70d7b70d4b70d1a70ce970cb970c8970c5970c2970bf970bc970b9a70b,
        0x6a70b3b70b0c70add70aaf70a8070a5270a24709f6709c87099a7096c7093f70,
        0x911708e4708b77088a7085d7083170804707d8707ac707807075470728706fc7,
        0x06d1706a57067a7064f70624705f9705ce705a4705797054f70525704fb704d1,
        0x704a77047d704547042a70401703d8703af703867035d703347030c702e3702b,
        0xb702937026b702437021b701f3701cc701a47017d701567012e70107700e0700,
        0xba700937006d70046700206fffa6ffd36ffad6ff886ff626ff3c6ff176fef16f,
        0xecc6fea76fe826fe5d6fe386fe136fdee6fdca6fda56fd816fd5d6fd396fd146,
        0xfcf16fccd6fca96fc856fc626fc3e6fc1b6fbf86fbd56fbb26fb8f6fb6c6fb49,
        0x6fb276fb046fae26fabf6fa9d6fa7b6fa596fa376fa156f9f46f9d26f9b06f98,
        0xf6f96d6f94c6f92b6f90a6f8e96f8c86f8a76f8876f8666f8456f8256f8056f7,
        0xe46f7c46f7a46f7846f7646f7446f7256f7056f6e66f6c66f6a76f6876f6686f,
        0x6496f62a6f60b6f5ec6f5ce6f5af6f5906f5726f5536f5356f5176f4f96f4db6,
        0xf4bd6f49f6f4816f4636f4466f4286f40a6f3ed6f3d06f3b26f3956f3786f35b,
        0x6f33e6f3216f3056f2e86f2cb6f2af6f2926f2766f25a6f23d6f2216f2056f1e,
        0x96f1cd6f1b16f1966f17a6f15e6f1436f1276f10c6f0f16f0d56f0ba6f09f6f0,
        0x846f0696f04e6f0346f0196effe6efe46efc96efaf6ef946ef7a6ef606ef466e,
        0xf2c6ef126eef86eede6eec46eeab6ee916ee776ee5e6ee456ee2b6ee126edf96,
        0xede06edc76edae6ed956ed7c6ed636ed4a6ed326ed196ed016ece86ecd06ecb7,
        0x6ec9f6ec876ec6f6ec576ec3f6ec276ec0f6ebf76ebe06ebc86ebb06eb996eb8,
        0x16eb6a6eb536eb3c6eb246eb0d6eaf66eadf6eac86eab16ea9b6ea846ea6d6ea,
        0x576ea406ea2a6ea136e9fd6e9e76e9d06e9ba6e9a46e98e6e9786e9626e94c6e,
        0x9376e9216e90b6e8f66e8e06e8cb6e8b56e8a06e88b6e8756e8606e84b6e8366,
        0xe8216e80c6e7f76e7e36e7ce6e7b96e7a56e7906e77c6e7676e7536e73e6e72a,
        0x6e7166e7026e6ee6e6da6e6c66e6b26e69e6e68a6e6766e6636e64f6e63c6e62,
        0x86e6156e6016e5ee6e5db6e5c86e5b46e5a16e58e6e57b6e5686e5556e5436e5,
        0x306e51d6e50b6e4f86e4e66e4d36e4c16e4ae6e49c6e48a6e4786e4656e4536e,
        0x4416e42f6e41d6e40c6e3fa6e3e86e3d66e3c56e3b36e3a26e3906e37f6e36d6,
        0xe35c6e34b6e33a6e3296e3176e3066e2f56e2e56e2d46e2c36e2b26e2a16e291,
        0x6e2806e2706e25f6e24f6e23e6e22e6e21e6e20e6e1fd6e1ed6e1dd6e1cd6e1b,
        0xd6e1ad6e19d6e18e6e17e6e16e6e15f6e14f6e1406e1306e1216e1116e1026e0,
        0xf36e0e36e0d46e0c56e0b66e0a76e0986e0896e07a6e06c6e05d6e04e6e0406e,
        0x0316e0226e0146e0056dff76dfe96dfda6dfcc6dfbe6dfb06dfa26df946df866,
        0xdf786df6a6df5c6df4e6df416df336df256df186df0a6defd6def06dee26ded5,
        0x6dec86deba6dead6dea06de936de866de796de6c6de5f6de536de466de396de2,
        0xc6de206de136de076ddfa6ddee6dde26ddd56ddc96ddbd6ddb16dda56dd986dd,
        0x8c6dd816dd756dd696dd5d6dd516dd466dd3a6dd2e6dd236dd176dd0c6dd006d,
        0xcf56dcea6dcde6dcd36dcc86dcbd6dcb26dca76dc9c6dc916dc866dc7b6dc716,
        0xdc666dc5b6dc516dc466dc3c6dc316dc276dc1c6dc126dc086dbfe6dbf36dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb76dbae6dba46db9a6db916db876db7d6db746db6,
        0xa6db616db586db4e6db456db3c6db336db296db206db176db0e6db056dafd6da,
        0xf46daeb6dae26dada6dad16dac86dac06dab76daaf6daa76da9e6da966da8e6d,
        0xa866da7d6da756da6d6da656da5d6da566da4e6da466da3e6da366da2f6da276,
        0xda206da186da116da096da026d9fb6d9f46d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bc6d9b56d9ae6d9a76d9a16d99a6d9946d98d6d9876d9806d97a6d97,
        0x46d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9386d9326d92c6d9,
        0x276d9216d91c6d9166d9116d90b6d9066d9016d8fc6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d96d8d46d8cf6d8ca6d8c66d8c16d8bd6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8836d87f6d87b6d878,
        0x6d8746d8706d86d6d8696d8666d8636d8606d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8336d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7dfe47df767de9e7dd657dbd77da057d7f87d5bd7d3647d0f27ce717cbea7c96,
        0x27c6dc7c45b7c1e27bf747bd127babd7b8737b6367b4077b1e67afd07adc77ab,
        0xcb7a9db7a7f67a61d7a44e7a28a7a0d179f2279d7c79bdf79a4b798bf7973c79,
        0x5c17944d792e07917b7901d78ec578d7378c2878ae2789a37886978734786047,
        0x84da783b478294781777806077f4c77e3d77d3277c2a77b2777a287792b77833,
        0x7773e7764c7755e774727738a772a5771c3770e37700776f2d76e5576d8176ca,
        0xf76bdf76b1276a477697e768b8767f47673276672765b5764f97643f76387762,
        0xd27621e7616b760bb7600c75f5f75eb475e0a75d6275cbc75c1775b7475ad275,
        0xa3275993758f67585a757bf757267568e755f775562754ce7543b753a9753197,
        0x528a751fb7516f750e37505874fcf74f4674ebf74e3874db374d2e74cab74c29,
        0x74ba774b2774aa774a29749ab7492e748b274837747bd74744746cc74654745d,
        0xd74567744f27447e7440a7439774325742b474243741d374164740f674088740,
        0x1b73faf73f4373ed873e6e73e0473d9b73d3373ccb73c6473bfd73b9773b3273,
        0xacd73a6973a06739a373940738de7387d7381c737bc7375c736fd7369f736417,
        0x35e3735867352a734ce7347273417733bd7336273309732b073257731ff731a7,
        0x73150730f9730a37304d72ff772fa272f4e72ef972ea672e5272dff72dad72d5,
        0xb72d0972cb772c6672c1672bc672b7672b2772ad772a8972a3b729ed7299f729,
        0x5272905728b97286c72821727d57278a7273f726f5726ab7266172618725cf72,
        0x5867253d724f5724ad724667241f723d8723917234b72305722bf7227a722357,
        0x21f0721ac7216772124720e07209d720597201771fd471f9271f5071f0e71ecd,
        0x71e8c71e4b71e0a71dca71d8a71d4a71d0a71ccb71c8c71c4d71c0e71bd071b9,
        0x271b5471b1671ad971a9c71a5f71a22719e6719a97196d71932718f6718bb718,
        0x80718457180a717d0717957175b71722716e8716af716767163d71604715cc71,
        0x5937155b71523714ec714b47147d714467140f713d8713a27136b71335712ff7,
        0x12c9712947125f71229711f4711c07118b7115771122710ee710ba7108771053,
        0x7102070fed70fba70f8770f5470f2270eef70ebd70e8b70e5a70e2870df670dc,
        0x570d9470d6370d3270d0270cd170ca170c7170c4170c1170be170bb170b8270b,
        0x5370b2470af570ac670a9870a6970a3b70a0d709df709b170983709557092870,
        0x8fb708ce708a170874708477081a707ee707c2707967076a7073e70712706e67,
        0x06bb7069070664706397060e705e4705b97058e705647053a70510704e6704bc,
        0x70492704687043f70416703ec703c37039a703717034970320702f7702cf702a,
        0x77027f702577022f70207701df701b87019070169701427011b700f4700cd700,
        0xa67008070059700337000d6ffe66ffc06ff9b6ff756ff4f6ff296ff046fedf6f,
        0xeb96fe946fe6f6fe4a6fe256fe016fddc6fdb76fd936fd6f6fd4b6fd266fd026,
        0xfcdf6fcbb6fc976fc746fc506fc2d6fc096fbe66fbc36fba06fb7d6fb5b6fb38,
        0x6fb156faf36fad16faae6fa8c6fa6a6fa486fa266fa046f9e36f9c16f9a06f97,
        0xe6f95d6f93c6f91a6f8f96f8d96f8b86f8976f8766f8566f8356f8156f7f56f7,
        0xd46f7b46f7946f7746f7546f7356f7156f6f56f6d66f6b66f6976f6786f6596f,
        0x63a6f61b6f5fc6f5dd6f5be6f5a06f5816f5636f5446f5266f5086f4ea6f4cc6,
        0xf4ae6f4906f4726f4546f4376f4196f3fc6f3de6f3c16f3a46f3876f36a6f34d,
        0x6f3306f3136f2f66f2da6f2bd6f2a06f2846f2686f24b6f22f6f2136f1f76f1d,
        0xb6f1bf6f1a36f1886f16c6f1516f1356f11a6f0fe6f0e36f0c86f0ad6f0926f0,
        0x776f05c6f0416f0266f00c6eff16efd66efbc6efa26ef876ef6d6ef536ef396e,
        0xf1f6ef056eeeb6eed16eeb76ee9e6ee846ee6b6ee516ee386ee1f6ee056edec6,
        0xedd36edba6eda16ed886ed6f6ed576ed3e6ed256ed0d6ecf46ecdc6ecc46ecab,
        0x6ec936ec7b6ec636ec4b6ec336ec1b6ec036ebeb6ebd46ebbc6eba56eb8d6eb7,
        0x66eb5e6eb476eb306eb196eb026eaeb6ead46eabd6eaa66ea8f6ea796ea626ea,
        0x4b6ea356ea1e6ea086e9f26e9dc6e9c56e9af6e9996e9836e96d6e9576e9426e,
        0x92c6e9166e9016e8eb6e8d56e8c06e8ab6e8956e8806e86b6e8566e8416e82c6,
        0xe8176e8026e7ed6e7d86e7c46e7af6e79a6e7866e7716e75d6e7496e7346e720,
        0x6e70c6e6f86e6e46e6d06e6bc6e6a86e6946e6806e66d6e6596e6456e6326e61,
        0xe6e60b6e5f86e5e46e5d16e5be6e5ab6e5986e5856e5726e55f6e54c6e5396e5,
        0x276e5146e5016e4ef6e4dc6e4ca6e4b76e4a56e4936e4816e46e6e45c6e44a6e,
        0x4386e4266e4156e4036e3f16e3df6e3ce6e3bc6e3aa6e3996e3876e3766e3656,
        0xe3546e3426e3316e3206e30f6e2fe6e2ed6e2dc6e2cb6e2bb6e2aa6e2996e288,
        0x6e2786e2676e2576e2476e2366e2266e2166e2056e1f56e1e56e1d56e1c56e1b,
        0x56e1a56e1966e1866e1766e1666e1576e1476e1386e1286e1196e10a6e0fa6e0,
        0xeb6e0dc6e0cd6e0be6e0af6e0a06e0916e0826e0736e0646e0566e0476e0386e,
        0x02a6e01b6e00d6dffe6dff06dfe26dfd36dfc56dfb76dfa96df9b6df8d6df7f6,
        0xdf716df636df556df486df3a6df2c6df1f6df116df046def66dee96dedc6dece,
        0x6dec16deb46dea76de9a6de8d6de806de736de666de596de4c6de3f6de336de2,
        0x66de1a6de0d6de016ddf46dde86dddb6ddcf6ddc36ddb76ddab6dd9f6dd926dd,
        0x876dd7b6dd6f6dd636dd576dd4b6dd406dd346dd296dd1d6dd116dd066dcfb6d,
        0xcef6dce46dcd96dcce6dcc36dcb76dcac6dca16dc976dc8c6dc816dc766dc6b6,
        0xdc616dc566dc4b6dc416dc366dc2c6dc226dc176dc0d6dc036dbf96dbee6dbe4,
        0x6dbda6dbd06dbc66dbbc6dbb36dba96db9f6db956db8c6db826db796db6f6db6,
        0x66db5c6db536db4a6db406db376db2e6db256db1c6db136db0a6db016daf86da,
        0xef6dae76dade6dad56dacd6dac46dabc6dab36daab6daa26da9a6da926da8a6d,
        0xa816da796da716da696da616da596da526da4a6da426da3a6da336da2b6da236,
        0xda1c6da156da0d6da066d9fe6d9f76d9f06d9e96d9e26d9db6d9d46d9cd6d9c6,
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

private def grid := tile 150 216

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
        checkHeight grid (reachTick 150 216) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 216 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 216 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 216 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 216 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 216 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 216 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 216 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 216 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 216 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 216 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P216
