import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079fea79fa879f3c79ea679dea79d0d79c0b79aef799b879869797057959,
        0x37941279285790ef78f5378db178c0d78a67788bf7871978574783d178230780,
        0x9377efb77d6577bd577a48778c17773f775c37744a772d87716a7700176e9e76,
        0xd4076be776a9276943767f8766b37657276435762fd761c97609a75f6f75e477,
        0x5d2575c0675aeb759d3758c0757b0756a37559b75495753937529475198750a0,
        0x74faa74eb874dc874cdb74bf174b0a74a26749437486474787746ad745d5744f,
        0xf7442c7435b7428c741bf740f57402c73f6673ea173ddf73d1f73c6073ba373a,
        0xe873a2f73978738c27380e7375c736ac735fd7354f734a4733f973351732a973,
        0x2037315f730bc7301a72f7a72edb72e3e72da172d0672c6d72bd472b3d72aa77,
        0x2a127297e728eb7285a727ca7273a726ac7261f72593725087247e723f57236d,
        0x722e672260721da72156720d37205171fcf71f4e71ecf71e5071dd271d5571cd,
        0x971c5d71be271b6871aef71a7771a0071989719137189e71829717b571742716,
        0xd07165e715ed7157d7150d7149e71430713c271355712e97127d71212711a771,
        0x13e710d47106c7100470f9c70f3570ecf70e6970e0470d9f70d3b70cd870c757,
        0x0c1270bb070b4f70aee70a8d70a2d709ce7096f70911708b370855707f87079c,
        0x70740706e4706897062f705d47057b70521704c87047070418703c0703697031,
        0x3702bc7026670211701bc7016770113700bf7006b700186ffc66ff736ff216fe,
        0xd06fe7e6fe2e6fddd6fd8d6fd3d6fcee6fc9f6fc506fc026fbb46fb666fb196f,
        0xacc6fa7f6fa336f9e76f99b6f9506f9056f8ba6f8706f8266f7dc6f7926f7496,
        0xf7006f6b86f6706f6286f5e06f5996f5526f50b6f4c46f47e6f4386f3f36f3ad,
        0x6f3686f3236f2df6f29b6f2576f2136f1cf6f18c6f1496f1076f0c46f0826f04,
        0x06efff6efbd6ef7c6ef3b6eefb6eeba6ee7a6ee3a6edfa6edbb6ed7c6ed3d6ec,
        0xfe6ecc06ec816ec436ec056ebc86eb8b6eb4d6eb116ead46ea976ea5b6ea1f6e,
        0x9e36e9a86e96c6e9316e8f66e8bc6e8816e8476e80d6e7d36e7996e75f6e7266,
        0xe6ed6e6b46e67b6e6436e60a6e5d26e59a6e5636e52b6e4f46e4bd6e4866e44f,
        0x6e4186e3e26e3ab6e3756e3406e30a6e2d46e29f6e26a6e2356e2006e1cb6e19,
        0x76e1636e12f6e0fb6e0c76e0936e0606e02c6dff96dfc66df946df616df2f6de,
        0xfc6deca6de986de666de356de036ddd26dda16dd706dd3f6dd0e6dcde6dcad6d,
        0xc7d6dc4d6dc1d6dbed6dbbe6db8e6db5f6db306db016dad26daa36da746da466,
        0xda186d9e96d9bb6d98d6d9606d9326d9056d8d76d8aa6d87d6d8506d8236d7f7,
        0x6d7ca6d79e6d7716d7456d7196d6ee6d6c26d6966d66b6d63f6d6146d5e96d5b,
        0xe6d5936d5696d53e6d5146d4e96d4bf6d4956d46b6d4416d4186d3ee6d3c56d3,
        0x9b6d3726d3496d3206d2f76d2cf6d2a66d27e6d2556d22d6d2056d1dd6d1b56d,
        0x18d6d1656d13e6d1166d0ef6d0c86d0a16d07a6d0536d02c6d0056cfdf6cfb86,
        0xcf926cf6c6cf466cf206cefa6ced46ceae6ce896ce636ce3e6ce196cdf46cdcf,
        0x6cdaa6cd856cd606cd3b6cd176ccf26ccce6ccaa6cc866cc626cc3e6cc1a6cbf,
        0x66cbd36cbaf6cb8c6cb686cb456cb226caff6cadc6cab96ca976ca746ca516ca,
        0x2f6ca0d6c9ea6c9c86c9a66c9846c9626c9416c91f6c8fd6c8dc6c8ba6c8996c,
        0x8786c8576c8366c8156c7f46c7d36c7b26c7926c7716c7516c7316c7106c6f06,
        0xc6d06c6b06c6906c6706c6516c6316c6126c5f26c5d36c5b46c5946c5756c556,
        0x6c5376c5186c4fa6c4db6c4bc6c49e6c47f6c4616c4436c4256c4076c3e96c3c,
        0xb6c3ad6c38f6c3716c3546c3366c3196c2fb6c2de6c2c16c2a46c2876c26a6c2,
        0x4d6c2306c2136c1f76c1da6c1be6c1a16c1856c1696c14c6c1306c1146c0f86c,
        0x0dc6c0c16c0a56c0896c06e6c0526c0376c01b6c0006bfe56bfca6bfaf6bf946,
        0xbf796bf5e6bf436bf296bf0e6bef36bed96bebf6bea46be8a6be706be566be3c,
        0x6be226be086bdee6bdd46bdbb6bda16bd886bd6e6bd556bd3b6bd226bd096bcf,
        0x06bcd76bcbe6bca56bc8c6bc736bc5b6bc426bc2a6bc116bbf96bbe06bbc86bb,
        0xb06bb986bb806bb686bb506bb386bb206bb086baf16bad96bac26baaa6ba936b,
        0xa7b6ba646ba4d6ba366ba1f6ba086b9f16b9da6b9c36b9ac6b9966b97f6b9686,
        0xb9526b93c6b9256b90f6b8f96b8e36b8cc6b8b66b8a06b88b6b8756b85f6b849,
        0x6b8346b81e6b8086b7f36b7de6b7c86b7b36b79e6b7896b7736b75e6b7496b73,
        0x56b7206b70b6b6f66b6e26b6cd6b6b86b6a46b6906b67b6b6676b6536b63e6b6,
        0x2a6b6166b6026b5ee6b5db6b5c76b5b36b59f6b58c6b5786b5656b5516b53e6b,
        0x52a6b5176b5046b4f16b4de6b4cb6b4b86b4a56b4926b47f6b46c6b45a6b4476,
        0xb4356b4226b4106b3fd6b3eb6b3d96b3c66b3b46b3a26b3906b37e6b36c6b35a,
        0x6b3496b3376b3256b3136b3026b2f06b2df6b2cd6b2bc6b2ab6b29a6b2886b27,
        0x76b2666b2556b2446b2336b2236b2126b2016b1f06b1e06b1cf6b1bf6b1ae6b1,
        0x9e6b18d6b17d6b16d6b15d6b14d6b13d6b12d6b11d6b10d6b0fd6b0ed6b0dd6b,
        0x0ce6b0be6b0af6b09f6b0906b0806b0716b0626b0526b0436b0346b0256b0166,
        0xb0076aff86afe96afdb6afcc6afbd6afaf6afa06af926af836af756af666af58,
        0x6af4a6af3c6af2d6af1f6af116af036aef56aee86aeda6aecc6aebe6aeb16aea,
        0x36ae966ae886ae7b6ae6d6ae606ae536ae456ae386ae2b6ae1e6ae116ae046ad,
        0xf76adea6adde6add16adc46adb86adab6ad9e6ad926ad866ad796ad6d6ad616a,
        0xd546ad486ad3c6ad306ad246ad186ad0c6ad016acf56ace96acdd6acd26acc66,
        0xacbb6acaf6aca46ac996ac8d6ac826ac776ac6c6ac616ac566ac4b6ac406ac35,
        0x6ac2a6ac1f6ac146ac0a6abff6abf56abea6abe06abd56abcb6abc16abb66aba,
        0xc6aba26ab986ab8e6ab846ab7a6ab706ab676ab5d6ab536ab496ab406ab366ab,
        0x2d6ab236ab1a6ab116ab076aafe6aaf56aaec6aae36aada6aad16aac86aabf6a,
        0xab66aaae6aaa56aa9c6aa946aa8b6aa836aa7a6aa726aa6a6aa616aa596aa516,
        0xaa496aa416aa396aa316aa296aa216aa196aa126aa0a6aa026a9fb6a9f36a9ec,
        0x6a9e46a9dd6a9d66a9cf6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9976a99,
        0x06a9896a9826a97c6a9756a96f6a9686a9626a95c6a9556a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a9206a91a6a9146a90f6a9096a9046a8fe6a8f96a,
        0x8f36a8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c16a8bd6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a26a89d6a8996a8956a8916a88c6a8886a8846a881,
        0x6a87d6a8796a8756a8716a86e6a86a6a8676a8636a8606a85d6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ff579fc979f7279ef179e4879d7b79c8b79b7c79a527990e797b57964a794d,
        0x17934a791b87901e78e7f78cdd78b3878990787e978644784a0782fe7815f77f,
        0xc577e2e77c9b77b0c77983777fe7767f775047738f7721f770b476f4e76ded76,
        0xc9276b3b769e97689c7675476611764d27639776262761307600375eda75db57,
        0x5c9475b7775a5e7594975837757297561e755177541375313752167511b75024,
        0x74f3074e3f74d5174c6674b7d74a97749b4748d3747f57471974640745697449,
        0x5743c3742f374225741597409073fc973f0373e4073d7e73cbf73c0173b4573a,
        0x8b739d37391d73868737b57370473654735a6734f97344e733a5732fd7325673,
        0x1b17310d7306b72fca72f2a72e8c72def72d5472cb972c2072b8872af172a5c7,
        0x29c872934728a27281172782726f372665725d97254d724c272439723b072329,
        0x722a27221d7219872114720917201071f8f71f0e71e8f71e1171d9371d1671c9,
        0xb71c1f71ba571b2c71ab371a3b719c47194e718d871863717ef7177b71709716,
        0x9771625715b571545714d571467713f97138c7131f712b371247711dd7117271,
        0x109710a07103870fd070f6970f0270e9c70e3670dd170d6d70d0970ca670c437,
        0x0be170b7f70b1e70abd70a5d709fe7099e70940708e27088470827707ca7076e,
        0x70712706b77065c70601705a77054e704f57049c70444703ec703957033e702e,
        0x7702917023c701e6701917013d700e970095700426ffef6ff9c6ff4a6fef86fe,
        0xa76fe566fe056fdb56fd656fd156fcc66fc776fc296fbdb6fb8d6fb3f6faf26f,
        0xaa56fa596fa0d6f9c16f9756f92a6f8df6f8956f84a6f8016f7b76f76e6f7256,
        0xf6dc6f6946f64b6f6046f5bc6f5756f52e6f4e76f4a16f45b6f4156f3d06f38b,
        0x6f3466f3016f2bd6f2796f2356f1f16f1ae6f16b6f1286f0e56f0a36f0616f01,
        0xf6efde6ef9d6ef5c6ef1b6eeda6ee9a6ee5a6ee1a6eddb6ed9b6ed5c6ed1d6ec,
        0xdf6eca06ec626ec246ebe76eba96eb6c6eb2f6eaf26eab66ea796ea3d6ea016e,
        0x9c66e98a6e94f6e9146e8d96e89e6e8646e82a6e7f06e7b66e77c6e7436e7096,
        0xe6d06e6986e65f6e6276e5ee6e5b66e57e6e5476e50f6e4d86e4a16e46a6e433,
        0x6e3fd6e3c76e3906e35a6e3256e2ef6e2ba6e2846e24f6e21a6e1e66e1b16e17,
        0xd6e1496e1156e0e16e0ad6e0796e0466e0136dfe06dfad6df7a6df486df156de,
        0xe36deb16de7f6de4e6de1c6ddeb6ddb96dd886dd576dd276dcf66dcc66dc956d,
        0xc656dc356dc056dbd56dba66db766db476db186dae96daba6da8c6da5d6da2f6,
        0xda006d9d26d9a46d9776d9496d91b6d8ee6d8c16d8936d8666d83a6d80d6d7e0,
        0x6d7b46d7886d75b6d72f6d7036d6d86d6ac6d6806d6556d62a6d5ff6d5d46d5a,
        0x96d57e6d5536d5296d4ff6d4d46d4aa6d4806d4566d42d6d4036d3d96d3b06d3,
        0x876d35e6d3356d30c6d2e36d2ba6d2926d2696d2416d2196d1f16d1c96d1a16d,
        0x1796d1526d12a6d1036d0db6d0b46d08d6d0666d03f6d0196cff26cfcc6cfa56,
        0xcf7f6cf596cf336cf0d6cee76cec16ce9c6ce766ce516ce2b6ce066cde16cdbc,
        0x6cd976cd726cd4e6cd296cd056cce06ccbc6cc986cc746cc506cc2c6cc086cbe,
        0x56cbc16cb9d6cb7a6cb576cb346cb116caee6cacb6caa86ca856ca636ca406ca,
        0x1e6c9fc6c9d96c9b76c9956c9736c9516c9306c90e6c8ed6c8cb6c8aa6c8886c,
        0x8676c8466c8256c8046c7e36c7c36c7a26c7826c7616c7416c7206c7006c6e06,
        0xc6c06c6a06c6806c6616c6416c6216c6026c5e26c5c36c5a46c5856c5666c547,
        0x6c5286c5096c4ea6c4cc6c4ad6c48f6c4706c4526c4346c4166c3f86c3da6c3b,
        0xc6c39e6c3806c3626c3456c3276c30a6c2ed6c2cf6c2b26c2956c2786c25b6c2,
        0x3e6c2226c2056c1e86c1cc6c1af6c1936c1776c15a6c13e6c1226c1066c0ea6c,
        0x0ce6c0b36c0976c07b6c0606c0446c0296c00e6bff36bfd76bfbc6bfa16bf866,
        0xbf6b6bf516bf366bf1b6bf016bee66becc6beb16be976be7d6be636be496be2f,
        0x6be156bdfb6bde16bdc86bdae6bd946bd7b6bd616bd486bd2f6bd166bcfd6bce,
        0x36bcca6bcb26bc996bc806bc676bc4e6bc366bc1d6bc056bbed6bbd46bbbc6bb,
        0xa46bb8c6bb746bb5c6bb446bb2c6bb146bafd6bae56bacd6bab66ba9e6ba876b,
        0xa706ba586ba416ba2a6ba136b9fc6b9e56b9ce6b9b86b9a16b98a6b9746b95d6,
        0xb9476b9306b91a6b9046b8ee6b8d76b8c16b8ab6b8956b8806b86a6b8546b83e,
        0x6b8296b8136b7fe6b7e86b7d36b7be6b7a86b7936b77e6b7696b7546b73f6b72,
        0xa6b7156b7016b6ec6b6d76b6c36b6ae6b69a6b6856b6716b65d6b6496b6346b6,
        0x206b60c6b5f86b5e46b5d16b5bd6b5a96b5956b5826b56e6b55b6b5476b5346b,
        0x5216b50e6b4fa6b4e76b4d46b4c16b4ae6b49b6b4896b4766b4636b4506b43e6,
        0xb42b6b4196b4066b3f46b3e26b3cf6b3bd6b3ab6b3996b3876b3756b3636b351,
        0x6b3406b32e6b31c6b30b6b2f96b2e86b2d66b2c56b2b36b2a26b2916b2806b26,
        0xf6b25e6b24d6b23c6b22b6b21a6b2096b1f96b1e86b1d76b1c76b1b66b1a66b1,
        0x966b1856b1756b1656b1556b1456b1356b1256b1156b1056b0f56b0e56b0d66b,
        0x0c66b0b66b0a76b0976b0886b0796b0696b05a6b04b6b03c6b02d6b01e6b00f6,
        0xb0006aff16afe26afd36afc56afb66afa76af996af8a6af7c6af6d6af5f6af51,
        0x6af436af356af266af186af0a6aefc6aeef6aee16aed36aec56aeb76aeaa6ae9,
        0xc6ae8f6ae816ae746ae676ae596ae4c6ae3f6ae326ae256ae186ae0b6adfe6ad,
        0xf16ade46add76adcb6adbe6adb16ada56ad986ad8c6ad7f6ad736ad676ad5b6a,
        0xd4e6ad426ad366ad2a6ad1e6ad126ad066acfb6acef6ace36acd86accc6acc06,
        0xacb56acaa6ac9e6ac936ac886ac7c6ac716ac666ac5b6ac506ac456ac3a6ac2f,
        0x6ac256ac1a6ac0f6ac056abfa6abef6abe56abdb6abd06abc66abbc6abb16aba,
        0x76ab9d6ab936ab896ab7f6ab756ab6b6ab626ab586ab4e6ab456ab3b6ab326ab,
        0x286ab1f6ab156ab0c6ab036aafa6aaf06aae76aade6aad56aacc6aac46aabb6a,
        0xab26aaa96aaa16aa986aa8f6aa876aa7e6aa766aa6e6aa656aa5d6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1d6aa156aa0e6aa066a9ff6a9f76a9f06a9e8,
        0x6a9e16a9d96a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99a6a9936a98,
        0xc6a9866a97f6a9796a9726a96c6a9656a95f6a9596a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9226a91d6a9176a9116a90c6a9066a9016a8fb6a8f66a,
        0x8f16a8ec6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a89f6a89b6a8976a8936a88f6a88a6a8866a8836a87f,
        0x6a87b6a8776a8736a8706a86c6a8696a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8186a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 200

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
        checkHeight grid (reachTick 138 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 200 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 200 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 200 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 200 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 200 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 200 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P200
