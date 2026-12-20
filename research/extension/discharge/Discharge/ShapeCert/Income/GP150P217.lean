import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P217

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e3c07e3057e1d67e0427de587dc317d9cc7d7497d4aa7d1fc7cf457cc9,
        0x27c9e27c7397c49a7c2097bf867bd127baac7b8547b60d7b3d57b1aa7af8d7ad,
        0x7e7ab7e7a9897a7a17a5c47a3f37a22d7a07279ec179d1b79b7c799e77985c79,
        0x6d87955c793e87927c7911678fb978e6178d1078bc578a807894178807786d37,
        0x85a47847a78355782357811a7800277eef77de177cd677bd077acd779ce778d3,
        0x777db776e7775f6775087741d7733677251771707709176fb576edc76e0576d3,
        0x176c5f76b9176ac4769fa769327686c767a9766e7766287656b764b0763f6763,
        0x3f7628a761d6761257607575fc775f1a75e7075dc675d1f75c7975bd575b3275,
        0xa91759f175952758b57581a75780756e77564f755b97552475490753fe7536d7,
        0x52dd7524e751c075134750a87501e74f9574f0d74e8674e0074d7a74cf774c73,
        0x74bf174b7074af074a71749f374976748f97487e748037478974710746987462,
        0x1745aa74534744c07444b743d874366742f47428374212741a374134740c6740,
        0x5873fec73f7f73f1473ea973e3f73dd673d6d73d0573c9d73c3673bd073b6a73,
        0xb0573aa173a3d739da7397773915738b373852737f17379173732736d3736757,
        0x3617735ba7355d73500734a573449733ee733947333a732e1732887322f731d7,
        0x7318073129730d27307c7302672fd172f7c72f2872ed372e8072e2d72dda72d8,
        0x772d3572ce472c9372c4272bf172ba172b5272b0372ab472a6572a17729c9729,
        0x7c7292f728e2728967284a727fe727b3727687271d726d3726897263f725f672,
        0x5ad725657251c724d47248d72445723fe723b7723717232b722e57229f7225a7,
        0x2215721d17218c7214872104720c17207e7203b71ff871fb671f7371f3271ef0,
        0x71eaf71e6e71e2d71dec71dac71d6c71d2c71ced71cae71c6f71c3071bf171bb,
        0x371b7571b3771afa71abc71a7f71a4271a06719ca7198d7195271916718da718,
        0x9f7186471829717ef717b57177a7174171707716cd716947165b71622715ea71,
        0x5b1715797154171509714d27149a714637142c713f5713bf71388713527131c7,
        0x12e6712b07127b7124671211711dc711a7711727113e7110a710d6710a27106f,
        0x7103b7100870fd570fa270f6f70f3c70f0a70ed870ea670e7470e4270e1170dd,
        0xf70dae70d7d70d4c70d1b70ceb70cba70c8a70c5a70c2a70bfa70bcb70b9b70b,
        0x6c70b3d70b0e70adf70ab070a8270a5370a25709f7709c97099b7096d7094070,
        0x913708e5708b87088b7085e7083270805707d9707ad707817075570729706fd7,
        0x06d2706a67067b7065070625705fa705cf705a57057a7055070526704fc704d2,
        0x704a87047e704557042b70402703d9703b0703877035e703357030d702e4702b,
        0xc702947026c702447021c701f4701cc701a57017e701567012f70108700e1700,
        0xbb700947006d70047700216fffa6ffd46ffae6ff886ff636ff3d6ff176fef26f,
        0xecd6fea86fe826fe5d6fe396fe146fdef6fdca6fda66fd826fd5d6fd396fd156,
        0xfcf16fccd6fcaa6fc866fc636fc3f6fc1c6fbf96fbd56fbb26fb906fb6d6fb4a,
        0x6fb276fb056fae26fac06fa9e6fa7c6fa5a6fa386fa166f9f46f9d36f9b16f99,
        0x06f96e6f94d6f92c6f90b6f8ea6f8c96f8a86f8876f8676f8466f8266f8056f7,
        0xe56f7c56f7a56f7856f7656f7456f7256f7066f6e66f6c76f6a76f6886f6696f,
        0x64a6f62b6f60c6f5ed6f5ce6f5b06f5916f5726f5546f5366f5176f4f96f4db6,
        0xf4bd6f49f6f4816f4646f4466f4286f40b6f3ed6f3d06f3b36f3966f3796f35c,
        0x6f33f6f3226f3056f2e86f2cc6f2af6f2936f2766f25a6f23e6f2226f2066f1e,
        0xa6f1ce6f1b26f1966f17a6f15f6f1436f1286f10c6f0f16f0d66f0bb6f0a06f0,
        0x856f06a6f04f6f0346f0196efff6efe46efca6efaf6ef956ef7b6ef606ef466e,
        0xf2c6ef126eef86eede6eec56eeab6ee916ee786ee5e6ee456ee2c6ee126edf96,
        0xede06edc76edae6ed956ed7c6ed636ed4b6ed326ed196ed016ece86ecd06ecb8,
        0x6ec9f6ec876ec6f6ec576ec3f6ec276ec0f6ebf86ebe06ebc86ebb16eb996eb8,
        0x26eb6a6eb536eb3c6eb256eb0e6eaf76eae06eac96eab26ea9b6ea846ea6e6ea,
        0x576ea406ea2a6ea146e9fd6e9e76e9d16e9bb6e9a46e98e6e9786e9636e94d6e,
        0x9376e9216e90c6e8f66e8e06e8cb6e8b66e8a06e88b6e8766e8616e84b6e8366,
        0xe8216e80d6e7f86e7e36e7ce6e7b96e7a56e7906e77c6e7676e7536e73f6e72a,
        0x6e7166e7026e6ee6e6da6e6c66e6b26e69e6e68a6e6776e6636e64f6e63c6e62,
        0x86e6156e6026e5ee6e5db6e5c86e5b56e5a16e58e6e57b6e5696e5566e5436e5,
        0x306e51d6e50b6e4f86e4e66e4d36e4c16e4ae6e49c6e48a6e4786e4666e4546e,
        0x4426e4306e41e6e40c6e3fa6e3e86e3d76e3c56e3b36e3a26e3906e37f6e36e6,
        0xe35c6e34b6e33a6e3296e3186e3076e2f66e2e56e2d46e2c36e2b26e2a26e291,
        0x6e2806e2706e25f6e24f6e23e6e22e6e21e6e20e6e1fe6e1ed6e1dd6e1cd6e1b,
        0xd6e1ad6e19e6e18e6e17e6e16e6e15f6e14f6e1406e1306e1216e1116e1026e0,
        0xf36e0e46e0d46e0c56e0b66e0a76e0986e0896e07b6e06c6e05d6e04e6e0406e,
        0x0316e0236e0146e0066dff76dfe96dfdb6dfcc6dfbe6dfb06dfa26df946df866,
        0xdf786df6a6df5c6df4f6df416df336df266df186df0b6defd6def06dee26ded5,
        0x6dec86deba6dead6dea06de936de866de796de6c6de5f6de536de466de396de2,
        0xd6de206de136de076ddfa6ddee6dde26ddd56ddc96ddbd6ddb16dda56dd996dd,
        0x8d6dd816dd756dd696dd5d6dd516dd466dd3a6dd2e6dd236dd176dd0c6dd006d,
        0xcf56dcea6dcdf6dcd36dcc86dcbd6dcb26dca76dc9c6dc916dc866dc7b6dc716,
        0xdc666dc5b6dc516dc466dc3c6dc316dc276dc1c6dc126dc086dbfe6dbf36dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb86dbae6dba46db9a6db916db876db7d6db746db6,
        0xa6db616db586db4e6db456db3c6db336db2a6db206db176db0e6db066dafd6da,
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
        0x7e3e07e3627e26c7e1097df497dd3f7daf87d8847d5f27d34b7d0997cde47cb3,
        0x37c8867c5e27c34b7c0c17be467bbd97b97b7b72b7b4ec7b2bb7b0977ae817ac,
        0x7a7aa7f7a8917a6af7a4d87a30d7a14d79f9779deb79c4979aaf7991f7979779,
        0x618794a079330791c77906678f0b78db778c6878b21789df788a27876c7863a7,
        0x850e783e6782c4781a67808d77f7877e6777d5b77c5277b4e77a4d7795077856,
        0x777607766d7757e77492773a9772c3771e0771007702276f4876e7076d9a76cc,
        0x876bf776b2a76a5e76995768ce7680a7674776687765c97650d764537639a762,
        0xe4762307617d760cc7601d75f7075ec475e1b75d7275ccc75c2675b8375ae175,
        0xa40759a17590475867757cc757337569b756047556e754da75447753b5753257,
        0x5295752077517a750ee7506374fd974f5074ec974e4274dbd74d3874cb574c32,
        0x74bb174b3074ab074a32749b474937748bb74840747c67474c746d47465c745e,
        0x57456f744fa74485744127439f7432d742bb7424a741da7416b740fd7408f740,
        0x2273fb573f4a73edf73e7473e0a73da173d3973cd173c6a73c0373b9d73b3873,
        0xad373a6f73a0b739a873946738e47388273822737c17376273702736a4736467,
        0x35e87358b7352e734d2734777341c733c1733677330d732b47325c73203731ac,
        0x73154730fd730a77305172ffb72fa672f5272efd72eaa72e5672e0372db172d5,
        0xe72d0d72cbb72c6a72c1a72bc972b7a72b2a72adb72a8c72a3e729f0729a2729,
        0x5572908728bc7287072824727d87278d72743726f8726ae726647261b725d272,
        0x58972540724f8724b07246972422723db723947234e72308722c27227d722387,
        0x21f3721ae7216a72126720e37209f7205c7201971fd771f9471f5271f1171ecf,
        0x71e8e71e4d71e0d71dcc71d8c71d4c71d0c71ccd71c8e71c4f71c1071bd271b9,
        0x471b5671b1871adb71a9e71a6171a24719e8719ab7196f71934718f8718bd718,
        0x82718477180c717d2717977175d71724716ea716b1716787163f71606715cd71,
        0x5957155d71525714ed714b67147f7144771411713da713a37136d71337713017,
        0x12cb71296712607122b711f6711c17118d7115871124710f0710bc7108871055,
        0x7102170fee70fbb70f8870f5670f2370ef170ebf70e8d70e5b70e2970df870dc,
        0x770d9570d6470d3470d0370cd270ca270c7270c4270c1270be270bb370b8370b,
        0x5470b2570af670ac770a9970a6a70a3c70a0e709e0709b270984709577092970,
        0x8fc708cf708a270875708487081c707ef707c3707977076b7073f70713706e77,
        0x06bc70691706657063a7060f705e5705ba7058f705657053b70511704e7704bd,
        0x70493704697044070417703ed703c47039b703727034a70321702f8702d0702a,
        0x870280702587023070208701e0701b9701917016a701437011c700f5700ce700,
        0xa7700817005a700347000d6ffe76ffc16ff9b6ff766ff506ff2a6ff056fedf6f,
        0xeba6fe956fe706fe4b6fe266fe016fddd6fdb86fd946fd706fd4b6fd276fd036,
        0xfcdf6fcbc6fc986fc746fc516fc2d6fc0a6fbe76fbc46fba16fb7e6fb5b6fb39,
        0x6fb166faf46fad16faaf6fa8d6fa6b6fa496fa276fa056f9e36f9c26f9a06f97,
        0xf6f95d6f93c6f91b6f8fa6f8d96f8b86f8986f8776f8566f8366f8156f7f56f7,
        0xd56f7b56f7956f7756f7556f7356f7166f6f66f6d66f6b76f6986f6786f6596f,
        0x63a6f61b6f5fc6f5de6f5bf6f5a06f5826f5636f5456f5276f5086f4ea6f4cc6,
        0xf4ae6f4906f4736f4556f4376f41a6f3fc6f3df6f3c26f3a46f3876f36a6f34d,
        0x6f3306f3136f2f76f2da6f2bd6f2a16f2846f2686f24c6f2306f2146f1f86f1d,
        0xc6f1c06f1a46f1886f16d6f1516f1356f11a6f0ff6f0e36f0c86f0ad6f0926f0,
        0x776f05c6f0416f0276f00c6eff16efd76efbc6efa26ef886ef6d6ef536ef396e,
        0xf1f6ef056eeeb6eed26eeb86ee9e6ee856ee6b6ee526ee386ee1f6ee066edec6,
        0xedd36edba6eda16ed896ed706ed576ed3e6ed266ed0d6ecf56ecdc6ecc46ecac,
        0x6ec936ec7b6ec636ec4b6ec336ec1b6ec046ebec6ebd46ebbd6eba56eb8e6eb7,
        0x66eb5f6eb476eb306eb196eb026eaeb6ead46eabd6eaa66ea906ea796ea626ea,
        0x4c6ea356ea1f6ea086e9f26e9dc6e9c66e9b06e9996e9836e96e6e9586e9426e,
        0x92c6e9166e9016e8eb6e8d66e8c06e8ab6e8966e8806e86b6e8566e8416e82c6,
        0xe8176e8026e7ed6e7d86e7c46e7af6e79b6e7866e7726e75d6e7496e7346e720,
        0x6e70c6e6f86e6e46e6d06e6bc6e6a86e6946e6816e66d6e6596e6466e6326e61,
        0xf6e60b6e5f86e5e56e5d16e5be6e5ab6e5986e5856e5726e55f6e54c6e5396e5,
        0x276e5146e5016e4ef6e4dc6e4ca6e4b86e4a56e4936e4816e46f6e45d6e44b6e,
        0x4396e4276e4156e4036e3f16e3df6e3ce6e3bc6e3ab6e3996e3886e3766e3656,
        0xe3546e3426e3316e3206e30f6e2fe6e2ed6e2dc6e2cb6e2bb6e2aa6e2996e289,
        0x6e2786e2686e2576e2476e2366e2266e2166e2066e1f56e1e56e1d56e1c56e1b,
        0x56e1a66e1966e1866e1766e1676e1576e1476e1386e1286e1196e10a6e0fa6e0,
        0xeb6e0dc6e0cd6e0be6e0af6e0a06e0916e0826e0736e0646e0566e0476e0386e,
        0x02a6e01b6e00d6dffe6dff06dfe26dfd36dfc56dfb76dfa96df9b6df8d6df7f6,
        0xdf716df636df556df486df3a6df2c6df1f6df116df046def66dee96dedc6dece,
        0x6dec16deb46dea76de9a6de8d6de806de736de666de596de4c6de406de336de2,
        0x66de1a6de0d6de016ddf46dde86dddb6ddcf6ddc36ddb76ddab6dd9f6dd936dd,
        0x876dd7b6dd6f6dd636dd576dd4b6dd406dd346dd296dd1d6dd126dd066dcfb6d,
        0xcef6dce46dcd96dcce6dcc36dcb86dcac6dca26dc976dc8c6dc816dc766dc6b6,
        0xdc616dc566dc4b6dc416dc366dc2c6dc226dc176dc0d6dc036dbf96dbee6dbe4,
        0x6dbda6dbd06dbc66dbbc6dbb36dba96db9f6db956db8c6db826db796db6f6db6,
        0x66db5c6db536db4a6db406db376db2e6db256db1c6db136db0a6db016daf86da,
        0xef6dae76dade6dad56dacd6dac46dabc6dab36daab6daa26da9a6da926da8a6d,
        0xa826da796da716da696da616da596da526da4a6da426da3a6da336da2b6da246,
        0xda1c6da156da0d6da066d9fe6d9f76d9f06d9e96d9e26d9db6d9d46d9cd6d9c6,
        0x6d9bf6d9b86d9b16d9ab6d9a46d99d6d9976d9906d98a6d9836d97d6d9776d97,
        0x16d96a6d9646d95e6d9586d9526d94c6d9466d9406d93b6d9356d92f6d92a6d9,
        0x246d91e6d9196d9136d90e6d9096d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a56d8a06d89c6d8986d8946d8906d88c6d8886d8856d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8586d8546d8516d84e6d84,
        0xc6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 217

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
        checkHeight grid (reachTick 150 217) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 217 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 217 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 217 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 217 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 217 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 217 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 217 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 217 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 217 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 217 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P217
