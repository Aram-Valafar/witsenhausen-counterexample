import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P218

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e7b77e6e17e5897e3c07e19b7df367dc937d9d47d6fd7d4197d1337ce5,
        0x47cb7d7c8b17c5f27c3457c0a87be1e7bba47b9397b6e17b49b7b2637b0397ae,
        0x207ac157aa177a8267a6427a4697a29d7a0dd79f2679d7a79bd779a3e798ae79,
        0x726795a879430792c07915878ff878e9d78d4a78bfc78ab67897478839787037,
        0x85d2784a7783817825f781427802977f1577e0577cfa77bf277aef779ef778f2,
        0x777fa77704776127752477438773507726b77189770a976fcd76ef376e1c76d4,
        0x776c7576ba676ad976a0e769457687f767bb766fa7663a7657c764c176407763,
        0x507629a761e6761347608475fd575f2975e7e75dd475d2d75c8675be275b3f75,
        0xa9d759fd7595f758c1758267578b756f27565b755c47552f7549b75409753777,
        0x52e775258751ca7513d750b27502774f9e74f1674e8f74e0874d8374cff74c7c,
        0x74bfa74b7974af874a79749fb7497d74901748857480a74790747177469f7462,
        0x8745b17453b744c674452743df7436c742fa7428974219741a97413a740cc740,
        0x5e73ff173f8573f1a73eaf73e4573ddb73d7273d0a73ca373c3c73bd573b6f73,
        0xb0a73aa673a42739de7397c73919738b873857737f67379673737736d8736797,
        0x361b735be7356173505734a97344d733f3733987333e732e57328c73233731db,
        0x731847312d730d6730807302a72fd572f8072f2b72ed772e8372e3072ddd72d8,
        0xb72d3972ce772c9672c4572bf572ba572b5572b0672ab772a6872a1a729cc729,
        0x7f72932728e5728997284d72801727b67276b72720726d67268c72642725f972,
        0x5b0725677251f724d77248f7244872401723ba723737232d722e7722a27225d7,
        0x2218721d37218f7214a72107720c3720807203d71ffa71fb871f7671f3471ef2,
        0x71eb171e7071e2f71dee71dae71d6e71d2e71cef71cb071c7171c3271bf371bb,
        0x571b7771b3971afc71abe71a8171a4471a08719cb7198f7195371918718dc718,
        0xa1718667182b717f1717b67177c7174271709716cf716967165d71624715eb71,
        0x5b37157b715437150b714d37149c714657142e713f7713c07138a713537131d7,
        0x12e8712b27127c7124771212711dd711a8711747113f7110b710d7710a371070,
        0x7103c7100970fd670fa370f7070f3e70f0b70ed970ea770e7570e4370e1270de,
        0x070daf70d7e70d4d70d1c70cec70cbb70c8b70c5b70c2b70bfb70bcc70b9c70b,
        0x6d70b3e70b0f70ae070ab170a8370a5470a26709f8709ca7099c7096e7094170,
        0x914708e6708b97088c708607083370806707da707ae70782707567072a706fe7,
        0x06d3706a77067c7065170626705fb705d0705a67057b7055170527704fd704d3,
        0x704a97047f704557042c70403703da703b0703887035f703367030d702e5702b,
        0xd702957026c702447021d701f5701cd701a67017e701577013070109700e2700,
        0xbb700957006e70048700216fffb6ffd56ffaf6ff896ff636ff3e6ff186fef36f,
        0xecd6fea86fe836fe5e6fe396fe146fdf06fdcb6fda76fd826fd5e6fd3a6fd166,
        0xfcf26fcce6fcaa6fc876fc636fc406fc1c6fbf96fbd66fbb36fb906fb6d6fb4b,
        0x6fb286fb056fae36fac16fa9e6fa7c6fa5a6fa386fa176f9f56f9d36f9b26f99,
        0x06f96f6f94d6f92c6f90b6f8ea6f8c96f8a86f8886f8676f8476f8266f8066f7,
        0xe66f7c56f7a56f7856f7656f7466f7266f7066f6e76f6c76f6a86f6896f6696f,
        0x64a6f62b6f60c6f5ed6f5cf6f5b06f5916f5736f5546f5366f5186f4fa6f4dc6,
        0xf4be6f4a06f4826f4646f4466f4296f40b6f3ee6f3d16f3b36f3966f3796f35c,
        0x6f33f6f3226f3056f2e96f2cc6f2b06f2936f2776f25a6f23e6f2226f2066f1e,
        0xa6f1ce6f1b26f1966f17b6f15f6f1446f1286f10d6f0f16f0d66f0bb6f0a06f0,
        0x856f06a6f04f6f0346f01a6efff6efe46efca6efb06ef956ef7b6ef616ef476e,
        0xf2d6ef136eef96eedf6eec56eeab6ee926ee786ee5f6ee456ee2c6ee136edf96,
        0xede06edc76edae6ed956ed7c6ed646ed4b6ed326ed1a6ed016ece96ecd06ecb8,
        0x6eca06ec886ec6f6ec576ec3f6ec286ec106ebf86ebe06ebc96ebb16eb9a6eb8,
        0x26eb6b6eb536eb3c6eb256eb0e6eaf76eae06eac96eab26ea9b6ea846ea6e6ea,
        0x576ea416ea2a6ea146e9fd6e9e76e9d16e9bb6e9a56e98f6e9796e9636e94d6e,
        0x9376e9216e90c6e8f66e8e16e8cb6e8b66e8a06e88b6e8766e8616e84c6e8376,
        0xe8226e80d6e7f86e7e36e7ce6e7ba6e7a56e7906e77c6e7686e7536e73f6e72b,
        0x6e7166e7026e6ee6e6da6e6c66e6b26e69e6e68b6e6776e6636e6506e63c6e62,
        0x96e6156e6026e5ee6e5db6e5c86e5b56e5a26e58f6e57c6e5696e5566e5436e5,
        0x306e51e6e50b6e4f86e4e66e4d36e4c16e4af6e49c6e48a6e4786e4666e4546e,
        0x4426e4306e41e6e40c6e3fa6e3e86e3d76e3c56e3b36e3a26e3916e37f6e36e6,
        0xe35c6e34b6e33a6e3296e3186e3076e2f66e2e56e2d46e2c36e2b26e2a26e291,
        0x6e2806e2706e25f6e24f6e23f6e22e6e21e6e20e6e1fe6e1ee6e1dd6e1cd6e1b,
        0xd6e1ae6e19e6e18e6e17e6e16f6e15f6e14f6e1406e1306e1216e1116e1026e0,
        0xf36e0e46e0d56e0c56e0b66e0a76e0986e0896e07b6e06c6e05d6e04e6e0406e,
        0x0316e0236e0146e0066dff76dfe96dfdb6dfcc6dfbe6dfb06dfa26df946df866,
        0xdf786df6a6df5c6df4f6df416df336df266df186df0b6defd6def06dee26ded5,
        0x6dec86debb6dead6dea06de936de866de796de6c6de606de536de466de396de2,
        0xd6de206de136de076ddfa6ddee6dde26ddd56ddc96ddbd6ddb16dda56dd996dd,
        0x8d6dd816dd756dd696dd5d6dd516dd466dd3a6dd2e6dd236dd176dd0c6dd006d,
        0xcf56dcea6dcdf6dcd36dcc86dcbd6dcb26dca76dc9c6dc916dc866dc7c6dc716,
        0xdc666dc5b6dc516dc466dc3c6dc316dc276dc1c6dc126dc086dbfe6dbf46dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb86dbae6dba46db9a6db916db876db7d6db746db6,
        0xa6db616db586db4e6db456db3c6db336db2a6db206db176db0e6db066dafd6da,
        0xf46daeb6dae26dada6dad16dac86dac06dab76daaf6daa76da9e6da966da8e6d,
        0xa866da7d6da756da6d6da656da5d6da566da4e6da466da3e6da376da2f6da276,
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
        0x7e7dc7e74b7e6337e4a17e2a87e0627dddd7db2b7d85f7d5827d29d7cfbb7cce,
        0x07ca0f7c7497c4947c1ef7bf5c7bcda7ba687b8087b5b97b37a7b1497af287ad,
        0x167ab127a91b7a7307a5527a3807a1ba79ffe79e4d79ca679b0879974797e879,
        0x665794ea793767920a790a678f4978df278ca178b5778a13788d57879c786697,
        0x853b78412782ee781cf780b477f9e77e8c77d7f77c7577b7077a6e7797077875,
        0x7777e7768b7759a774ad773c4772dd771f9771187703a76f5f76e8776db176cd,
        0xe76c0d76b3f76a73769a9768e27681d7675a76699765db7651e76464763ab762,
        0xf4762407618d760dc7602c75f7f75ed375e2975d8075cd975c3475b9075aee75,
        0xa4d759ae7591075873757d87573e756a67560f75579754e575452753c07532f7,
        0x529f7521175183750f77506c74fe274f5a74ed274e4b74dc674d4174cbd74c3b,
        0x74bb974b3874ab974a3a749bc7493f748c374847747cd74754746db74663745e,
        0xc74576745017448c74418743a574333742c174251741e1741717410374095740,
        0x2873fbb73f4f73ee473e7a73e1073da773d3e73cd673c6f73c0873ba273b3d73,
        0xad873a7473a10739ad7394a738e87388773826737c67376673707736a87364a7,
        0x35ed7358f73533734d77347b73420733c57336b73311732b87325f73207731af,
        0x7315873101730ab7305572fff72faa72f5572f0172ead72e5a72e0772db472d6,
        0x272d1072cbf72c6d72c1d72bcd72b7d72b2d72ade72a8f72a41729f3729a6729,
        0x587290b728bf7287372827727db7279072745726fb726b1726677261d725d472,
        0x58b72543724fb724b37246b72424723dd72397723507230a722c57227f7223a7,
        0x21f5721b17216c72129720e5720a17205e7201c71fd971f9771f5571f1371ed1,
        0x71e9071e4f71e0f71dce71d8e71d4e71d0e71ccf71c9071c5171c1271bd471b9,
        0x671b5871b1a71add71aa071a6371a26719ea719ad7197171935718fa718bf718,
        0x83718497180e717d3717997175f71725716ec716b2716797164071608715cf71,
        0x5977155f71527714ef714b7714807144971412713db713a57136e71338713027,
        0x12cd71297712627122d711f8711c37118e7115a71125710f1710bd7108a71056,
        0x7102370ff070fbd70f8a70f5770f2470ef270ec070e8e70e5c70e2b70df970dc,
        0x870d9770d6670d3570d0470cd470ca370c7370c4370c1370be370bb470b8570b,
        0x5570b2670af770ac970a9a70a6b70a3d70a0f709e1709b370985709587092a70,
        0x8fd708d0708a370876708497081d707f0707c4707987076c7074070714706e87,
        0x06bd70692706667063b70610705e6705bb70590705667053c70512704e8704be,
        0x704947046a7044170417703ee703c57039c703737034a70322702f9702d1702a,
        0x970280702587023170209701e1701ba701927016b701447011d700f6700cf700,
        0xa8700817005b700357000e6ffe86ffc26ff9c6ff766ff516ff2b6ff056fee06f,
        0xebb6fe966fe716fe4c6fe276fe026fddd6fdb96fd956fd706fd4c6fd286fd046,
        0xfce06fcbc6fc996fc756fc516fc2e6fc0b6fbe86fbc56fba26fb7f6fb5c6fb39,
        0x6fb176faf46fad26fab06fa8d6fa6b6fa496fa276fa066f9e46f9c26f9a16f97,
        0xf6f95e6f93d6f91c6f8fb6f8da6f8b96f8986f8776f8576f8366f8166f7f66f7,
        0xd56f7b56f7956f7756f7556f7366f7166f6f66f6d76f6b86f6986f6796f65a6f,
        0x63b6f61c6f5fd6f5de6f5bf6f5a16f5826f5646f5456f5276f5096f4eb6f4cd6,
        0xf4af6f4916f4736f4556f4386f41a6f3fd6f3df6f3c26f3a56f3886f36b6f34e,
        0x6f3316f3146f2f76f2da6f2be6f2a16f2856f2696f24c6f2306f2146f1f86f1d,
        0xc6f1c06f1a46f1896f16d6f1516f1366f11a6f0ff6f0e46f0c96f0ad6f0926f0,
        0x776f05d6f0426f0276f00c6eff26efd76efbd6efa26ef886ef6e6ef546ef3a6e,
        0xf206ef066eeec6eed26eeb86ee9e6ee856ee6b6ee526ee396ee1f6ee066eded6,
        0xedd46edbb6eda26ed896ed706ed576ed3f6ed266ed0d6ecf56ecdd6ecc46ecac,
        0x6ec946ec7c6ec636ec4b6ec346ec1c6ec046ebec6ebd46ebbd6eba56eb8e6eb7,
        0x66eb5f6eb486eb316eb196eb026eaeb6ead46eabd6eaa76ea906ea796ea636ea,
        0x4c6ea356ea1f6ea096e9f26e9dc6e9c66e9b06e99a6e9846e96e6e9586e9426e,
        0x92c6e9176e9016e8eb6e8d66e8c16e8ab6e8966e8816e86b6e8566e8416e82c6,
        0xe8176e8026e7ed6e7d96e7c46e7af6e79b6e7866e7726e75d6e7496e7356e720,
        0x6e70c6e6f86e6e46e6d06e6bc6e6a86e6946e6816e66d6e6596e6466e6326e61,
        0xf6e60b6e5f86e5e56e5d26e5be6e5ab6e5986e5856e5726e55f6e54c6e53a6e5,
        0x276e5146e5026e4ef6e4dd6e4ca6e4b86e4a56e4936e4816e46f6e45d6e44b6e,
        0x4396e4276e4156e4036e3f16e3e06e3ce6e3bc6e3ab6e3996e3886e3766e3656,
        0xe3546e3436e3316e3206e30f6e2fe6e2ed6e2dc6e2cc6e2bb6e2aa6e2996e289,
        0x6e2786e2686e2576e2476e2366e2266e2166e2066e1f66e1e56e1d56e1c56e1b,
        0x66e1a66e1966e1866e1766e1676e1576e1486e1386e1296e1196e10a6e0fb6e0,
        0xeb6e0dc6e0cd6e0be6e0af6e0a06e0916e0826e0736e0646e0566e0476e0386e,
        0x02a6e01b6e00d6dffe6dff06dfe26dfd46dfc56dfb76dfa96df9b6df8d6df7f6,
        0xdf716df636df566df486df3a6df2c6df1f6df116df046def66dee96dedc6dece,
        0x6dec16deb46dea76de9a6de8d6de806de736de666de596de4c6de406de336de2,
        0x66de1a6de0d6de016ddf46dde86dddc6ddcf6ddc36ddb76ddab6dd9f6dd936dd,
        0x876dd7b6dd6f6dd636dd576dd4c6dd406dd346dd296dd1d6dd126dd066dcfb6d,
        0xcef6dce46dcd96dcce6dcc36dcb86dcad6dca26dc976dc8c6dc816dc766dc6b6,
        0xdc616dc566dc4c6dc416dc366dc2c6dc226dc176dc0d6dc036dbf96dbee6dbe4,
        0x6dbda6dbd06dbc66dbbd6dbb36dba96db9f6db956db8c6db826db796db6f6db6,
        0x66db5c6db536db4a6db406db376db2e6db256db1c6db136db0a6db016daf86da,
        0xef6dae76dade6dad56dacd6dac46dabc6dab36daab6daa26da9a6da926da8a6d,
        0xa826da796da716da696da616da596da526da4a6da426da3a6da336da2b6da246,
        0xda1c6da156da0d6da066d9fe6d9f76d9f06d9e96d9e26d9db6d9d46d9cd6d9c6,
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

private def grid := tile 150 218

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
        checkHeight grid (reachTick 150 218) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 218 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 218 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 218 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 218 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 218 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 218 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 218 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 218 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 218 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 218 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P218
