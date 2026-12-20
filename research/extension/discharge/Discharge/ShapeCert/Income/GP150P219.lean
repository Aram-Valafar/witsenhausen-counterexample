import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P219

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007ebad7eab87e9317e72e7e4c77e2217df3b7dc3d7d92c7d6137d2fc7cff,
        0x37ccf67ca087c72b7c4637c1ae7bf0f7bc827ba077b7a07b54b7b3077b0d37ae,
        0xaf7ac9b7aa957a89d7a6b17a4d37a3017a13b79f7f79dcf79c2779a8a798f779,
        0x76b795ea7946f792fd791927902f78ed378d7d78c2d78ae5789a2788657872d7,
        0x85fb784ce783a678283781657804b77f3677e2577d1977c1077b0c77a0b7790e,
        0x778147771e7762c7753c7745077367772827719f770bf76fe276f0776e3076d5,
        0xb76c8876bb876aeb76a1f7695776890767cc7670a7664a7658c764d076416763,
        0x5e762a8761f4761427609175fe275f3675e8a75de175d3975c9275bed75b4a75,
        0xaa875a0875969758cc7583075795756fc75664755ce75538754a475412753807,
        0x52f075261751d375146750ba7503074fa674f1e74e9674e1074d8b74d0774c83,
        0x74c0174b8074aff74a8074a0274984749077488c74811747977471e746a57462,
        0xe745b774541744cc74458743e474372743007428f7421e741ae7413f740d1740,
        0x6373ff773f8a73f1f73eb473e4a73de073d7773d0f73ca773c4073bda73b7473,
        0xb0f73aaa73a46739e3739807391e738bc7385b737fa7379a7373b736dc7367d7,
        0x361f735c27356573508734ac73451733f67339c73342732e87328f73237731df,
        0x7318773130730d9730837302d72fd872f8372f2e72eda72e8672e3372de072d8,
        0xe72d3c72cea72c9972c4872bf872ba772b5872b0872aba72a6b72a1d729cf729,
        0x8172934728e87289b7284f72804727b87276d72723726d87268e72645725fb72,
        0x5b27256a72521724d9724917244a72403723bc723767232f722ea722a47225f7,
        0x221a721d5721917214d72109720c5720827203f71ffc71fba71f7871f3671ef4,
        0x71eb371e7271e3171df071db071d7071d3071cf171cb171c7271c3371bf571bb,
        0x771b7971b3b71afd71ac071a8371a4671a09719cd719917195571919718de718,
        0xa3718687182d717f2717b87177e717447170a716d1716977165e71625715ed71,
        0x5b47157c715447150c714d57149d714667142f713f8713c17138b713557131f7,
        0x12e9712b37127e7124871213711de711aa71175711417110d710d9710a571071,
        0x7103e7100a70fd770fa470f7170f3f70f0c70eda70ea870e7670e4470e1370de,
        0x170db070d7f70d4e70d1d70ced70cbc70c8c70c5c70c2c70bfc70bcd70b9d70b,
        0x6e70b3f70b1070ae170ab270a8470a5570a27709f9709cb7099d7096f7094270,
        0x914708e7708ba7088d708607083470807707db707af70783707577072b706ff7,
        0x06d4706a87067d7065270627705fc705d1705a67057c7055270527704fd704d3,
        0x704aa70480704567042d70403703da703b1703887035f703377030e702e6702b,
        0xd702957026d702457021d701f6701ce701a77017f70158701317010a700e3700,
        0xbc700957006f70048700226fffc6ffd66ffb06ff8a6ff646ff3e6ff196fef36f,
        0xece6fea96fe846fe5f6fe3a6fe156fdf06fdcc6fda76fd836fd5f6fd3b6fd166,
        0xfcf36fccf6fcab6fc876fc646fc406fc1d6fbfa6fbd76fbb46fb916fb6e6fb4b,
        0x6fb296fb066fae46fac16fa9f6fa7d6fa5b6fa396fa176f9f56f9d46f9b26f99,
        0x16f96f6f94e6f92d6f90c6f8eb6f8ca6f8a96f8886f8686f8476f8276f8066f7,
        0xe66f7c66f7a66f7866f7666f7466f7266f7076f6e76f6c86f6a86f6896f66a6f,
        0x64b6f62c6f60d6f5ee6f5cf6f5b06f5926f5736f5556f5376f5186f4fa6f4dc6,
        0xf4be6f4a06f4826f4656f4476f4296f40c6f3ee6f3d16f3b46f3976f3796f35c,
        0x6f33f6f3236f3066f2e96f2cc6f2b06f2936f2776f25b6f23f6f2226f2066f1e,
        0xa6f1ce6f1b36f1976f17b6f15f6f1446f1286f10d6f0f26f0d76f0bb6f0a06f0,
        0x856f06a6f04f6f0356f01a6efff6efe56efca6efb06ef956ef7b6ef616ef476e,
        0xf2d6ef136eef96eedf6eec56eeac6ee926ee786ee5f6ee456ee2c6ee136edfa6,
        0xede16edc76edae6ed966ed7d6ed646ed4b6ed336ed1a6ed016ece96ecd16ecb8,
        0x6eca06ec886ec706ec586ec406ec286ec106ebf86ebe06ebc96ebb16eb9a6eb8,
        0x26eb6b6eb546eb3c6eb256eb0e6eaf76eae06eac96eab26ea9b6ea856ea6e6ea,
        0x576ea416ea2a6ea146e9fe6e9e76e9d16e9bb6e9a56e98f6e9796e9636e94d6e,
        0x9376e9226e90c6e8f66e8e16e8cb6e8b66e8a16e88b6e8766e8616e84c6e8376,
        0xe8226e80d6e7f86e7e36e7cf6e7ba6e7a56e7916e77c6e7686e7536e73f6e72b,
        0x6e7176e7026e6ee6e6da6e6c66e6b26e69f6e68b6e6776e6636e6506e63c6e62,
        0x96e6156e6026e5ef6e5db6e5c86e5b56e5a26e58f6e57c6e5696e5566e5436e5,
        0x306e51e6e50b6e4f96e4e66e4d46e4c16e4af6e49c6e48a6e4786e4666e4546e,
        0x4426e4306e41e6e40c6e3fa6e3e96e3d76e3c56e3b46e3a26e3916e37f6e36e6,
        0xe35d6e34b6e33a6e3296e3186e3076e2f66e2e56e2d46e2c36e2b36e2a26e291,
        0x6e2816e2706e2606e24f6e23f6e22e6e21e6e20e6e1fe6e1ee6e1de6e1ce6e1b,
        0xe6e1ae6e19e6e18e6e17e6e16f6e15f6e14f6e1406e1306e1216e1126e1026e0,
        0xf36e0e46e0d56e0c56e0b66e0a76e0986e08a6e07b6e06c6e05d6e04e6e0406e,
        0x0316e0236e0146e0066dff76dfe96dfdb6dfcd6dfbe6dfb06dfa26df946df866,
        0xdf786df6a6df5d6df4f6df416df336df266df186df0b6defd6def06dee26ded5,
        0x6dec86debb6dead6dea06de936de866de796de6c6de606de536de466de396de2,
        0xd6de206de136de076ddfb6ddee6dde26ddd56ddc96ddbd6ddb16dda56dd996dd,
        0x8d6dd816dd756dd696dd5d6dd516dd466dd3a6dd2e6dd236dd176dd0c6dd016d,
        0xcf56dcea6dcdf6dcd36dcc86dcbd6dcb26dca76dc9c6dc916dc866dc7c6dc716,
        0xdc666dc5b6dc516dc466dc3c6dc316dc276dc1d6dc126dc086dbfe6dbf46dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb86dbae6dba46db9a6db916db876db7d6db746db6,
        0xa6db616db586db4e6db456db3c6db336db2a6db206db176db0e6db066dafd6da,
        0xf46daeb6dae26dada6dad16dac86dac06dab76daaf6daa76da9e6da966da8e6d,
        0xa866da7d6da756da6d6da656da5d6da566da4e6da466da3e6da376da2f6da276,
        0xda206da186da116da096da026d9fb6d9f46d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bc6d9b56d9ae6d9a76d9a16d99a6d9946d98d6d9876d9806d97a6d97,
        0x46d96d6d9676d9616d95b6d9556d94f6d9496d9436d93e6d9386d9326d92c6d9,
        0x276d9216d91c6d9166d9116d90b6d9066d9016d8fc6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d96d8d46d8cf6d8ca6d8c66d8c16d8bd6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8836d87f6d87b6d878,
        0x6d8746d8706d86d6d8696d8666d8636d8606d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8456d8426d83f6d83c6d83a6d8376d8356d8336d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7ebd67eb317e9f27e82b7e5f47e36c7e0a57ddb27daaa7d7957d47e7d16e7ce6,
        0xb7cb767c8917c5bf7c3017c0587bdc27bb3e7b8cd7b6707b4247b1e87afbc7ad,
        0xa17ab947a9957a7a37a5be7a3e67a21a7a05a79ea479cf879b56799be7982f79,
        0x6a87952a793b479245790df78f7f78e2678cd378b8778a4278902787c7786927,
        0x85637843978314781f3780d777fc077ead77d9e77c9477b8d77a8a7798b77890,
        0x77798776a4775b3774c6773db772f47720f7712e7705076f7476e9b76dc476cf,
        0x176c1f76b5176a84769ba768f37682d7676a766a9765ea7652d76472763ba763,
        0x037624e7619a760e97603975f8c75ee075e3575d8c75ce575c3f75b9c75af975,
        0xa58759b87591a7587e757e275749756b07561975583754ee7545b753c9753387,
        0x52a8752197518c751007507574feb74f6274eda74e5374dcd74d4874cc574c42,
        0x74bc074b3f74abf74a41749c374945748c97484e747d37475a746e174669745f,
        0x27457c74507744927441e743ab74339742c774256741e674177741087409a740,
        0x2d73fc073f5473ee973e7f73e1573dab73d4373cdb73c7473c0d73ba773b4173,
        0xadc73a7873a14739b17394f738ed7388b7382a737ca7376a7370b736ac7364e7,
        0x35f07359373536734da7347f73423733c97336f73315732bc732637320b731b3,
        0x7315b73104730ae730587300272fad72f5872f0472eb072e5d72e0a72db772d6,
        0x572d1372cc172c7072c2072bcf72b8072b3072ae172a9272a44729f6729a8729,
        0x5b7290e728c17287572829727de7279372748726fd726b37266972620725d772,
        0x58e72545724fd724b57246e72426723df72399723527230c722c7722817223c7,
        0x21f7721b37216f7212b720e7720a3720607201d71fdb71f9971f5771f1571ed3,
        0x71e9271e5171e1071dd071d9071d5071d1071cd171c9271c5371c1471bd671b9,
        0x871b5a71b1c71adf71aa171a6471a28719eb719af7197371937718fb718c0718,
        0x857184a7180f717d57179b7176171727716ed716b47167b7164271609715d071,
        0x5987156071528714f0714b9714817144a71413713dd713a6713707133a713047,
        0x12ce71298712637122e711f9711c47118f7115b71127710f2710bf7108b71057,
        0x7102470ff170fbe70f8b70f5870f2670ef370ec170e8f70e5d70e2c70dfa70dc,
        0x970d9870d6770d3670d0570cd570ca470c7470c4470c1470be570bb570b8670b,
        0x5670b2770af870ac970a9b70a6c70a3e70a10709e2709b470986709597092b70,
        0x8fe708d1708a4708777084a7081d707f1707c5707997076d7074170715706e97,
        0x06be70692706677063c70611705e6705bc70591705677053c70512704e8704be,
        0x704957046b7044270418703ef703c67039d703747034b70322702fa702d2702a,
        0x970281702597023170209701e2701ba701937016b701447011d700f6700cf700,
        0xa9700827005c700357000f6ffe96ffc36ff9d6ff776ff516ff2c6ff066fee16f,
        0xebb6fe966fe716fe4c6fe276fe036fdde6fdba6fd956fd716fd4d6fd286fd046,
        0xfce16fcbd6fc996fc766fc526fc2f6fc0b6fbe86fbc56fba26fb7f6fb5c6fb3a,
        0x6fb176faf56fad26fab06fa8e6fa6c6fa4a6fa286fa066f9e46f9c36f9a16f98,
        0x06f95f6f93d6f91c6f8fb6f8da6f8b96f8996f8786f8576f8376f8166f7f66f7,
        0xd66f7b66f7966f7766f7566f7366f7166f6f76f6d76f6b86f6996f6796f65a6f,
        0x63b6f61c6f5fd6f5de6f5c06f5a16f5836f5646f5466f5276f5096f4eb6f4cd6,
        0xf4af6f4916f4736f4566f4386f41a6f3fd6f3e06f3c26f3a56f3886f36b6f34e,
        0x6f3316f3146f2f76f2db6f2be6f2a26f2856f2696f24d6f2306f2146f1f86f1d,
        0xc6f1c06f1a56f1896f16d6f1526f1366f11b6f0ff6f0e46f0c96f0ae6f0936f0,
        0x786f05d6f0426f0276f00d6eff26efd76efbd6efa36ef886ef6e6ef546ef3a6e,
        0xf206ef066eeec6eed26eeb86ee9f6ee856ee6c6ee526ee396ee206ee066eded6,
        0xedd46edbb6eda26ed896ed706ed586ed3f6ed266ed0e6ecf56ecdd6ecc46ecac,
        0x6ec946ec7c6ec646ec4c6ec346ec1c6ec046ebec6ebd56ebbd6eba56eb8e6eb7,
        0x76eb5f6eb486eb316eb1a6eb036eaec6ead56eabe6eaa76ea906ea796ea636ea,
        0x4c6ea366ea1f6ea096e9f36e9dc6e9c66e9b06e99a6e9846e96e6e9586e9426e,
        0x92d6e9176e9016e8ec6e8d66e8c16e8ab6e8966e8816e86c6e8566e8416e82c6,
        0xe8176e8026e7ee6e7d96e7c46e7b06e79b6e7866e7726e75e6e7496e7356e721,
        0x6e70c6e6f86e6e46e6d06e6bc6e6a86e6956e6816e66d6e65a6e6466e6326e61,
        0xf6e60c6e5f86e5e56e5d26e5be6e5ab6e5986e5856e5726e55f6e54d6e53a6e5,
        0x276e5146e5026e4ef6e4dd6e4ca6e4b86e4a66e4936e4816e46f6e45d6e44b6e,
        0x4396e4276e4156e4036e3f16e3e06e3ce6e3bc6e3ab6e3996e3886e3776e3656,
        0xe3546e3436e3326e3206e30f6e2fe6e2ed6e2dd6e2cc6e2bb6e2aa6e29a6e289,
        0x6e2786e2686e2576e2476e2376e2266e2166e2066e1f66e1e66e1d66e1c66e1b,
        0x66e1a66e1966e1866e1766e1676e1576e1486e1386e1296e1196e10a6e0fb6e0,
        0xeb6e0dc6e0cd6e0be6e0af6e0a06e0916e0826e0736e0656e0566e0476e0396e,
        0x02a6e01b6e00d6dfff6dff06dfe26dfd46dfc56dfb76dfa96df9b6df8d6df7f6,
        0xdf716df636df566df486df3a6df2d6df1f6df116df046def66dee96dedc6dece,
        0x6dec16deb46dea76de9a6de8d6de806de736de666de596de4c6de406de336de2,
        0x66de1a6de0d6de016ddf46dde86dddc6ddcf6ddc36ddb76ddab6dd9f6dd936dd,
        0x876dd7b6dd6f6dd636dd576dd4c6dd406dd346dd296dd1d6dd126dd066dcfb6d,
        0xcf06dce46dcd96dcce6dcc36dcb86dcad6dca26dc976dc8c6dc816dc766dc6b6,
        0xdc616dc566dc4c6dc416dc376dc2c6dc226dc176dc0d6dc036dbf96dbef6dbe4,
        0x6dbda6dbd06dbc66dbbd6dbb36dba96db9f6db956db8c6db826db796db6f6db6,
        0x66db5c6db536db4a6db406db376db2e6db256db1c6db136db0a6db016daf86da,
        0xef6dae76dade6dad56dacd6dac46dabc6dab36daab6daa26da9a6da926da8a6d,
        0xa826da796da716da696da616da5a6da526da4a6da426da3a6da336da2b6da246,
        0xda1c6da156da0d6da066d9ff6d9f76d9f06d9e96d9e26d9db6d9d46d9cd6d9c6,
        0x6d9bf6d9b86d9b16d9ab6d9a46d99d6d9976d9906d98a6d9846d97d6d9776d97,
        0x16d96a6d9646d95e6d9586d9526d94c6d9466d9406d93b6d9356d92f6d92a6d9,
        0x246d91e6d9196d9136d90e6d9096d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b26d8ad6d8a96,
        0xd8a56d8a06d89c6d8986d8946d8906d88c6d8886d8856d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8586d8546d8516d84e6d84,
        0xc6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 219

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
        checkHeight grid (reachTick 150 219) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 219 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 219 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 219 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 219 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 219 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 219 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 219 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 219 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 219 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 219 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P219
