import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3c97b3287b2227b0c17af107ad257aafc7a8b17a6467a3c57a13679ea,
        0x579c107997d796ef7946c791f178f8378d1f78ac77887c786407840f781ea77f,
        0xd377dc877bc8779d4777ea7760c7743977270770b176efc76d4e76bab76a1076,
        0x87d766f37656f763f37627f7611275fab75e4a75cf075b9c75a4e75905757c27,
        0x56847554c75418752e9751bf7509a74f7874e5c74d4374c2f74b1e74a1174909,
        0x74803747017460374508744107431b7422a7413b7405073f6773e8273d9e73cb,
        0xe73be073b0573a2c7395673882737b1736e2736157354a73481733bb732f6732,
        0x3473173730b572ff872f3d72e8472dcd72d1772c6472bb272b0172a53729a672,
        0x8fa72850727a7727007265b725b77251472473723d37233472297721fb721607,
        0x20c77202e71f9771f0271e6d71dd971d4771cb671c2671b9771b0971a7c719f0,
        0x71966718dc71853717cb71744716bf7163a715b671533714b07142f713af7132,
        0xf712b171233711b67113a710bf7104470fca70f5170ed970e6270deb70d7670d,
        0x0070c8c70c1870ba570b3370ac170a51709e070971709027089470826707b970,
        0x74d706e1706767060c705a270539704d070468704017039a70334702ce702697,
        0x0204701a07013c700d970077700156ffb36ff526fef26fe926fe336fdd46fd75,
        0x6fd176fcba6fc5d6fc006fba46fb486faed6fa926fa386f9de6f9856f92c6f8d,
        0x46f87b6f8246f7cc6f7766f71f6f6c96f6746f61e6f5ca6f5756f5216f4ce6f4,
        0x7a6f4276f3d56f3836f3316f2e06f28f6f23e6f1ee6f19e6f14e6f0ff6f0b06f,
        0x0626f0146efc66ef786ef2b6eede6ee926ee466edfa6edae6ed636ed186eccd6,
        0xec836ec396ebf06eba66eb5d6eb146eacc6ea846ea3c6e9f46e9ad6e9666e91f,
        0x6e8d96e8936e84d6e8086e7c26e77d6e7386e6f46e6b06e66c6e6286e5e56e5a,
        0x26e55f6e51c6e4da6e4976e4566e4146e3d36e3916e3516e3106e2d06e28f6e2,
        0x4f6e2106e1d06e1916e1526e1136e0d56e0976e0596e01b6dfdd6dfa06df636d,
        0xf266dee96deac6de706de346ddf86ddbd6dd816dd466dd0b6dcd06dc956dc5b6,
        0xdc216dbe76dbad6db736db3a6db016dac86da8f6da576da1e6d9e66d9ae6d976,
        0x6d93e6d9076d8d06d8996d8626d82b6d7f46d7be6d7886d7526d71c6d6e76d6b,
        0x16d67c6d6476d6126d5dd6d5a86d5746d5406d50c6d4d86d4a46d4716d43d6d4,
        0x0a6d3d76d3a46d3716d33f6d30c6d2da6d2a86d2766d2446d2136d1e16d1b06d,
        0x17f6d14e6d11d6d0ec6d0bc6d08b6d05b6d02b6cffb6cfcb6cf9c6cf6c6cf3d6,
        0xcf0e6cedf6ceb06ce816ce526ce246cdf66cdc76cd996cd6b6cd3e6cd106cce3,
        0x6ccb56cc886cc5b6cc2e6cc016cbd56cba86cb7c6cb4f6cb236caf76cacb6caa,
        0x06ca746ca486ca1d6c9f26c9c76c99c6c9716c9466c91c6c8f16c8c76c89d6c8,
        0x726c8496c81f6c7f56c7cb6c7a26c7786c74f6c7266c6fd6c6d46c6ab6c6836c,
        0x65a6c6326c60a6c5e16c5b96c5916c5696c5426c51a6c4f36c4cb6c4a46c47d6,
        0xc4566c42f6c4086c3e16c3bb6c3946c36e6c3476c3216c2fb6c2d56c2af6c28a,
        0x6c2646c23f6c2196c1f46c1cf6c1a96c1846c1606c13b6c1166c0f16c0cd6c0a,
        0x96c0846c0606c03c6c0186bff46bfd06bfad6bf896bf666bf426bf1f6befc6be,
        0xd96beb66be936be706be4d6be2b6be086bde66bdc36bda16bd7f6bd5d6bd3b6b,
        0xd196bcf76bcd66bcb46bc936bc716bc506bc2f6bc0e6bbed6bbcc6bbab6bb8a6,
        0xbb696bb496bb286bb086bae86bac86baa76ba876ba676ba486ba286ba086b9e8,
        0x6b9c96b9a96b98a6b96b6b94c6b92d6b90e6b8ef6b8d06b8b16b8926b8746b85,
        0x56b8376b8196b7fa6b7dc6b7be6b7a06b7826b7646b7466b7296b70b6b6ee6b6,
        0xd06b6b36b6966b6786b65b6b63e6b6216b6046b5e86b5cb6b5ae6b5926b5756b,
        0x5596b53c6b5206b5046b4e86b4cc6b4b06b4946b4786b45d6b4416b4256b40a6,
        0xb3ee6b3d36b3b86b39d6b3826b3676b34c6b3316b3166b2fb6b2e06b2c66b2ab,
        0x6b2916b2766b25c6b2426b2286b20e6b1f46b1da6b1c06b1a66b18c6b1736b15,
        0x96b1406b1266b10d6b0f36b0da6b0c16b0a86b08f6b0766b05d6b0446b02c6b0,
        0x136affa6afe26afc96afb16af996af806af686af506af386af206af086aef06a,
        0xed86aec16aea96ae916ae7a6ae626ae4b6ae346ae1d6ae056adee6add76adc06,
        0xada96ad926ad7c6ad656ad4e6ad386ad216ad0b6acf46acde6acc86acb16ac9b,
        0x6ac856ac6f6ac596ac436ac2e6ac186ac026abed6abd76abc16abac6ab976ab8,
        0x16ab6c6ab576ab426ab2d6ab186ab036aaee6aad96aac46aab06aa9b6aa866aa,
        0x726aa5e6aa496aa356aa216aa0c6a9f86a9e46a9d06a9bc6a9a86a9956a9816a,
        0x96d6a9596a9466a9326a91f6a90b6a8f86a8e56a8d26a8be6a8ab6a8986a8856,
        0xa8726a85f6a84d6a83a6a8276a8156a8026a7f06a7dd6a7cb6a7b86a7a66a794,
        0x6a7826a7706a75e6a74c6a73a6a7286a7166a7046a6f36a6e16a6cf6a6be6a6a,
        0xc6a69b6a68a6a6786a6676a6566a6456a6346a6236a6126a6016a5f06a5df6a5,
        0xcf6a5be6a5ad6a59d6a58c6a57c6a56c6a55b6a54b6a53b6a52b6a51b6a50b6a,
        0x4fb6a4eb6a4db6a4cb6a4bb6a4ac6a49c6a48c6a47d6a46d6a45e6a44f6a43f6,
        0xa4306a4216a4126a4036a3f46a3e56a3d66a3c76a3b86a3a96a39b6a38c6a37d,
        0x6a36f6a3606a3526a3446a3356a3276a3196a30b6a2fd6a2ef6a2e16a2d36a2c,
        0x56a2b76a2a96a29c6a28e6a2806a2736a2656a2586a24b6a23d6a2306a2236a2,
        0x166a2096a1fc6a1ef6a1e26a1d56a1c86a1bb6a1ae6a1a26a1956a1896a17c6a,
        0x1706a1636a1576a14b6a13e6a1326a1266a11a6a10e6a1026a0f66a0ea6a0df6,
        0xa0d36a0c76a0bc6a0b06a0a46a0996a08e6a0826a0776a06c6a0616a0556a04a,
        0x6a03f6a0346a0296a01e6a0146a00969ffe69ff469fe969fde69fd469fc969fb,
        0xf69fb569faa69fa069f9669f8c69f8269f7869f6e69f6469f5a69f5069f4769f,
        0x3d69f3369f2a69f2069f1769f0d69f0469efb69ef269ee869edf69ed669ecd69,
        0xec469ebb69eb269eaa69ea169e9869e9069e8769e7e69e7669e6d69e6569e5d6,
        0x9e5569e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0d69e0569dfd69df6,
        0x69dee69de769ddf69dd869dd069dc969dc269dbb69db469dad69da669d9f69d9,
        0x869d9169d8a69d8369d7d69d7669d7069d6969d6369d5c69d5669d5069d4a69d,
        0x4369d3d69d3769d3169d2b69d2569d2069d1a69d1469d0e69d0969d0369cfe69,
        0xcf869cf369cee69ce869ce369cde69cd969cd469ccf69cca69cc569cc069cbc6,
        0x9cb769cb269cae69ca969ca569ca069c9c69c9869c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7869c7469c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x569c5169c4e69c4b69c4869c4569c4269c4069c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3e57b3787b2a47b16f7afe67ae177ac0c7a9d17a7757a4ff7a27779fe779d5,
        0x479ac079830795a779328790b478e4b78bed7899c7875978523782f8780da77e,
        0xc977cc477aca778dc776f877520773527718e76fd476e2376c7a76adb7694476,
        0x7b67662f764af76337761c67605c75ef975d9b75c4475af3759a875862757227,
        0x55e6754b17537f752537512b7500874ee974dce74cb874ba674a977498c74885,
        0x7478174681745847448b74395742a2741b2740c573fdb73ef473e0f73d2e73c4,
        0xf73b7273a98739c1738ec73819737497367b735af734e57341d7335873294731,
        0xd3731137305672f9a72ee072e2872d7272cbd72c0a72b5972aaa729fc7294f72,
        0x8a4727fb72754726ad7260872565724c37242272383722e572248721ad721137,
        0x207a71fe371f4c71eb771e2371d9071cfe71c6e71bde71b5071ac271a36719ab,
        0x71920718977180f71788717017167c715f771574714f171470713ef7136f712f,
        0x071272711f471178710fc710817100770f8e70f1570e9e70e2770db070d3b70c,
        0xc670c5270bdf70b6c70afa70a8970a18709a970939708cb7085d707f07078370,
        0x717706ac70641705d77056d705047049c70434703cd70367703017029b702367,
        0x01d27016e7010b700a8700466ffe46ff836ff226fec26fe626fe036fda46fd46,
        0x6fce86fc8b6fc2e6fbd26fb766fb1b6fac06fa656fa0b6f9b26f9586f9006f8a,
        0x76f84f6f7f86f7a16f74a6f6f46f69e6f6496f5f46f59f6f54b6f4f76f4a46f4,
        0x516f3fe6f3ac6f35a6f3086f2b76f2666f2166f1c66f1766f1276f0d86f0896f,
        0x03b6efed6ef9f6ef526ef056eeb86ee6c6ee206edd46ed886ed3d6ecf36eca86,
        0xec5e6ec146ebcb6eb826eb396eaf06eaa86ea606ea186e9d16e98a6e9436e8fc,
        0x6e8b66e8706e82a6e7e56e7a06e75b6e7166e6d26e68e6e64a6e6066e5c36e58,
        0x06e53d6e4fb6e4b86e4766e4356e3f36e3b26e3716e3306e2f06e2af6e26f6e2,
        0x306e1f06e1b16e1726e1336e0f46e0b66e0786e03a6dffc6dfbe6df816df446d,
        0xf076decb6de8e6de526de166ddda6dd9f6dd636dd286dced6dcb36dc786dc3e6,
        0xdc046dbca6db906db576db1d6dae46daab6da736da3a6da026d9ca6d9926d95a,
        0x6d9236d8eb6d8b46d87d6d8466d8106d7d96d7a36d76d6d7376d7016d6cc6d69,
        0x66d6616d62c6d5f76d5c36d58e6d55a6d5266d4f26d4be6d48a6d4576d4246d3,
        0xf06d3bd6d38b6d3586d3256d2f36d2c16d28f6d25d6d22b6d1fa6d1c96d1976d,
        0x1666d1356d1056d0d46d0a46d0736d0436d0136cfe36cfb46cf846cf556cf256,
        0xcef66cec76ce986ce6a6ce3b6ce0d6cdde6cdb06cd826cd556cd276ccf96cccc,
        0x6cc9f6cc716cc446cc186cbeb6cbbe6cb926cb656cb396cb0d6cae16cab56ca8,
        0xa6ca5e6ca336ca076c9dc6c9b16c9866c95c6c9316c9066c8dc6c8b26c8886c8,
        0x5d6c8346c80a6c7e06c7b76c78d6c7646c73b6c7126c6e96c6c06c6976c66e6c,
        0x6466c61e6c5f56c5cd6c5a56c57d6c5566c52e6c5066c4df6c4b86c4906c4696,
        0xc4426c41b6c3f56c3ce6c3a76c3816c35b6c3346c30e6c2e86c2c26c29d6c277,
        0x6c2516c22c6c2066c1e16c1bc6c1976c1726c14d6c1286c1046c0df6c0bb6c09,
        0x66c0726c04e6c02a6c0066bfe26bfbf6bf9b6bf776bf546bf316bf0d6beea6be,
        0xc76bea46be816be5f6be3c6be196bdf76bdd56bdb26bd906bd6e6bd4c6bd2a6b,
        0xd086bce76bcc56bca36bc826bc616bc3f6bc1e6bbfd6bbdc6bbbb6bb9b6bb7a6,
        0xbb596bb396bb186baf86bad86bab76ba976ba776ba576ba386ba186b9f86b9d9,
        0x6b9b96b99a6b97a6b95b6b93c6b91d6b8fe6b8df6b8c06b8a26b8836b8656b84,
        0x66b8286b8096b7eb6b7cd6b7af6b7916b7736b7556b7386b71a6b6fc6b6df6b6,
        0xc26b6a46b6876b66a6b64d6b6306b6136b5f66b5d96b5bd6b5a06b5836b5676b,
        0x54b6b52e6b5126b4f66b4da6b4be6b4a26b4866b46a6b44f6b4336b4186b3fc6,
        0xb3e16b3c56b3aa6b38f6b3746b3596b33e6b3236b3086b2ee6b2d36b2b96b29e,
        0x6b2846b2696b24f6b2356b21b6b2016b1e76b1cd6b1b36b1996b17f6b1666b14,
        0xc6b1336b1196b1006b0e76b0ce6b0b56b09b6b0826b06a6b0516b0386b01f6b0,
        0x076afee6afd66afbd6afa56af8c6af746af5c6af446af2c6af146aefc6aee46a,
        0xecd6aeb56ae9d6ae866ae6e6ae576ae3f6ae286ae116adfa6ade36adcc6adb56,
        0xad9e6ad876ad706ad5a6ad436ad2c6ad166acff6ace96acd36acbd6aca66ac90,
        0x6ac7a6ac646ac4e6ac386ac236ac0d6abf76abe26abcc6abb76aba16ab8c6ab7,
        0x76ab616ab4c6ab376ab226ab0d6aaf86aae36aacf6aaba6aaa56aa916aa7c6aa,
        0x686aa536aa3f6aa2b6aa166aa026a9ee6a9da6a9c66a9b26a99e6a98b6a9776a,
        0x9636a9506a93c6a9296a9156a9026a8ee6a8db6a8c86a8b56a8a26a88f6a87c6,
        0xa8696a8566a8436a8316a81e6a80b6a7f96a7e66a7d46a7c26a7af6a79d6a78b,
        0x6a7796a7676a7556a7436a7316a71f6a70d6a6fb6a6ea6a6d86a6c76a6b56a6a,
        0x46a6926a6816a6706a65f6a64d6a63c6a62b6a61a6a6096a5f96a5e86a5d76a5,
        0xc66a5b66a5a56a5956a5846a5746a5636a5536a5436a5336a5236a5136a5036a,
        0x4f36a4e36a4d36a4c36a4b36a4a46a4946a4856a4756a4666a4566a4476a4386,
        0xa4286a4196a40a6a3fb6a3ec6a3dd6a3ce6a3bf6a3b16a3a26a3936a3856a376,
        0x6a3686a3596a34b6a33c6a32e6a3206a3126a3046a2f66a2e86a2da6a2cc6a2b,
        0xe6a2b06a2a26a2956a2876a27a6a26c6a25f6a2516a2446a2376a2296a21c6a2,
        0x0f6a2026a1f56a1e86a1db6a1ce6a1c26a1b56a1a86a19b6a18f6a1826a1766a,
        0x1696a15d6a1516a1456a1386a12c6a1206a1146a1086a0fc6a0f06a0e56a0d96,
        0xa0cd6a0c16a0b66a0aa6a09f6a0936a0886a07d6a0716a0666a05b6a0506a045,
        0x6a03a6a02f6a0246a0196a00e6a00469ff969fee69fe469fd969fcf69fc469fb,
        0xa69fb069fa569f9b69f9169f8769f7d69f7369f6969f5f69f5569f4c69f4269f,
        0x3869f2f69f2569f1c69f1269f0969eff69ef669eed69ee469edb69ed269ec969,
        0xec069eb769eae69ea569e9c69e9469e8b69e8369e7a69e7269e6969e6169e596,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1169e0969e0169df969df2,
        0x69dea69de369ddb69dd469dcd69dc669dbe69db769db069da969da269d9b69d9,
        0x469d8e69d8769d8069d7a69d7369d6c69d6669d6069d5969d5369d4d69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1d69d1769d1169d0c69d0669d0169cfb69,
        0xcf669cf069ceb69ce669ce169cdc69cd669cd169ccc69cc869cc369cbe69cb96,
        0x9cb569cb069cab69ca769ca369c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6469c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 205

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
        checkHeight grid (reachTick 135 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 205 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 205 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 205 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 205 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P205
