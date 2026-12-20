import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bed79bb279b5379ace79a27799627987c7977d7966479535793f3792a,
        0x27914178fd578e5e78ce078b5c789d478849786bb7852d783a0782137808777e,
        0xfd77d7777bf477a74778f77777e7760a7749b7732f771c97706576f0776dae76,
        0xc5976b09769bd7687576732765f4764b976383762517612475ffa75ed475db27,
        0x5c9475b7975a637594f75840757347562b75526754237532575229751307503a,
        0x74f4874e5874d6a74c8074b9874ab3749d1748f17481474739746607458a744b,
        0x6743e474315742487417c740b373fec73f2773e6473da373ce473c2673b6b73a,
        0xb1739f9739437388e737dc7372a7367b735cd7352073475733cc733247327d73,
        0x1d8731357309272ff272f5272eb472e1772d7b72ce172c4872bb072b1972a837,
        0x29ef7295c728ca72839727a97271a7268d7260072574724ea72460723d772350,
        0x722c972244721bf7213b720b87203671fb571f3571eb571e3771db971d3c71cc,
        0x171c4571bcb71b5171ad971a61719e971973718fd7188871814717a07172d716,
        0xbb7164a715d971569714fa7148b7141d713b071343712d77126b712007119671,
        0x12c710c37105b70ff370f8b70f2570ebf70e5970df470d8f70d2c70cc870c657,
        0x0c0370ba170b4070adf70a7f70a1f709c07096170903708a570848707eb7078f,
        0x70733706d77067c70622705c87056e70515704bc704647040c703b47035d7030,
        0x7702b17025b70205701b07015c70108700b4700617000e6ffbb6ff696ff176fe,
        0xc56fe746fe236fdd36fd836fd336fce46fc956fc466fbf86fbaa6fb5d6fb0f6f,
        0xac26fa766fa2a6f9de6f9926f9476f8fc6f8b16f8676f81d6f7d36f78a6f7416,
        0xf6f86f6b06f6676f61f6f5d86f5916f54a6f5036f4bd6f4766f4316f3eb6f3a6,
        0x6f3616f31c6f2d76f2936f24f6f20c6f1c86f1856f1426f1006f0bd6f07b6f03,
        0x96eff86efb66ef756ef356eef46eeb46ee736ee346edf46edb56ed756ed376ec,
        0xf86ecb96ec7b6ec3d6ebff6ebc26eb856eb486eb0b6eace6ea926ea556ea196e,
        0x9de6e9a26e9676e92c6e8f16e8b66e87c6e8416e8076e7cd6e7946e75a6e7216,
        0xe6e86e6af6e6766e63e6e6056e5cd6e5956e55e6e5266e4ef6e4b86e4816e44a,
        0x6e4136e3dd6e3a76e3716e33b6e3056e2d06e29a6e2656e2306e1fc6e1c76e19,
        0x36e15e6e12a6e0f66e0c36e08f6e05c6e0286dff56dfc26df906df5d6df2b6de,
        0xf86dec66de946de636de316ddff6ddce6dd9d6dd6c6dd3b6dd0b6dcda6dcaa6d,
        0xc796dc496dc196dbea6dbba6db8b6db5b6db2c6dafd6dace6da9f6da716da426,
        0xda146d9e66d9b86d98a6d95c6d92f6d9016d8d46d8a76d87a6d84d6d8206d7f3,
        0x6d7c76d79b6d76e6d7426d7166d6ea6d6bf6d6936d6686d63c6d6116d5e66d5b,
        0xb6d5916d5666d53b6d5116d4e76d4bc6d4926d4686d43f6d4156d3eb6d3c26d3,
        0x996d3706d3466d31e6d2f56d2cc6d2a36d27b6d2536d22a6d2026d1da6d1b26d,
        0x18b6d1636d13b6d1146d0ed6d0c56d09e6d0776d0506d02a6d0036cfdd6cfb66,
        0xcf906cf6a6cf436cf1d6cef86ced26ceac6ce876ce616ce3c6ce176cdf16cdcc,
        0x6cda76cd836cd5e6cd396cd156ccf06cccc6cca86cc846cc606cc3c6cc186cbf,
        0x46cbd16cbad6cb8a6cb676cb436cb206cafd6cada6cab76ca956ca726ca506ca,
        0x2d6ca0b6c9e96c9c66c9a46c9826c9616c93f6c91d6c8fc6c8da6c8b96c8976c,
        0x8766c8556c8346c8136c7f26c7d16c7b16c7906c7706c74f6c72f6c70f6c6ef6,
        0xc6cf6c6af6c68f6c66f6c64f6c6306c6106c5f16c5d16c5b26c5936c5746c555,
        0x6c5366c5176c4f86c4da6c4bb6c49c6c47e6c4606c4416c4236c4056c3e76c3c,
        0x96c3ab6c38e6c3706c3526c3356c3176c2fa6c2dd6c2c06c2a26c2856c2686c2,
        0x4c6c22f6c2126c1f56c1d96c1bc6c1a06c1846c1676c14b6c12f6c1136c0f76c,
        0x0db6c0bf6c0a46c0886c06c6c0516c0366c01a6bfff6bfe46bfc96bfae6bf936,
        0xbf786bf5d6bf426bf286bf0d6bef26bed86bebe6bea36be896be6f6be556be3b,
        0x6be216be076bded6bdd36bdba6bda06bd876bd6d6bd546bd3a6bd216bd086bce,
        0xf6bcd66bcbd6bca46bc8b6bc736bc5a6bc416bc296bc106bbf86bbdf6bbc76bb,
        0xaf6bb976bb7f6bb676bb4f6bb376bb1f6bb086baf06bad86bac16baa96ba926b,
        0xa7b6ba636ba4c6ba356ba1e6ba076b9f06b9d96b9c26b9ac6b9956b97e6b9686,
        0xb9516b93b6b9246b90e6b8f86b8e26b8cc6b8b66b8a06b88a6b8746b85e6b848,
        0x6b8336b81d6b8086b7f26b7dd6b7c86b7b26b79d6b7886b7736b75e6b7496b73,
        0x46b71f6b70a6b6f66b6e16b6cc6b6b86b6a36b68f6b67b6b6666b6526b63e6b6,
        0x2a6b6166b6026b5ee6b5da6b5c66b5b26b59f6b58b6b5786b5646b5516b53d6b,
        0x52a6b5176b5036b4f06b4dd6b4ca6b4b76b4a46b4916b47f6b46c6b4596b4476,
        0xb4346b4226b40f6b3fd6b3ea6b3d86b3c66b3b46b3a26b3906b37e6b36c6b35a,
        0x6b3486b3366b3256b3136b3016b2f06b2de6b2cd6b2bc6b2aa6b2996b2886b27,
        0x76b2666b2556b2446b2336b2226b2116b2016b1f06b1df6b1cf6b1be6b1ae6b1,
        0x9d6b18d6b17d6b16d6b15c6b14c6b13c6b12c6b11c6b10c6b0fd6b0ed6b0dd6b,
        0x0cd6b0be6b0ae6b09f6b08f6b0806b0716b0616b0526b0436b0346b0256b0166,
        0xb0076aff86afe96afda6afcc6afbd6afae6afa06af916af836af746af666af58,
        0x6af496af3b6af2d6af1f6af116af036aef56aee76aeda6aecc6aebe6aeb06aea,
        0x36ae956ae886ae7a6ae6d6ae606ae526ae456ae386ae2b6ae1e6ae116ae046ad,
        0xf76adea6addd6add16adc46adb76adab6ad9e6ad926ad856ad796ad6d6ad606a,
        0xd546ad486ad3c6ad306ad246ad186ad0c6ad006acf56ace96acdd6acd26acc66,
        0xacbb6acaf6aca46ac986ac8d6ac826ac776ac6b6ac606ac556ac4a6ac3f6ac35,
        0x6ac2a6ac1f6ac146ac0a6abff6abf56abea6abe06abd56abcb6abc16abb66aba,
        0xc6aba26ab986ab8e6ab846ab7a6ab706ab666ab5d6ab536ab496ab406ab366ab,
        0x2d6ab236ab1a6ab116ab076aafe6aaf56aaec6aae36aada6aad16aac86aabf6a,
        0xab66aaad6aaa56aa9c6aa946aa8b6aa836aa7a6aa726aa696aa616aa596aa516,
        0xaa496aa416aa396aa316aa296aa216aa196aa126aa0a6aa026a9fb6a9f36a9ec,
        0x6a9e46a9dd6a9d66a9ce6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9966a99,
        0x06a9896a9826a97c6a9756a96f6a9686a9626a95c6a9556a94f6a9496a9436a9,
        0x3d6a9376a9316a92b6a9256a9206a91a6a9146a90f6a9096a9046a8fe6a8f96a,
        0x8f36a8ee6a8e96a8e46a8df6a8da6a8d56a8d06a8cb6a8c66a8c16a8bd6a8b86,
        0xa8b36a8af6a8aa6a8a66a8a16a89d6a8996a8956a8916a88c6a8886a8846a881,
        0x6a87d6a8796a8756a8716a86e6a86a6a8676a8636a8606a85d6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83c6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bf679bcf79b8279b1079a7a799c4798ee797fb796ef795cb7949379349791f,
        0x07908978f1778d9d78c1c78a967890c78780785f278464782d77814a77fc077e,
        0x3877cb377b32779b377839776c277551773e37727a7711576fb576e5976d0276,
        0xbaf76a6176918767d276692765557641d762e9761b97608d75f6675e4275d217,
        0x5c0575aed759d8758c7757b9756ae755a7754a4753a3752a6751ac750b474fc0,
        0x74ecf74de074cf574c0b74b2574a417496074882747a6746cc745f47451f7444,
        0xd7437c742ae741e1741177404f73f8973ec573e0373d4373c8573bc873b0e73a,
        0x557399e738e87383573782736d27362373576734ca7342073377732d07322b73,
        0x186730e37304272fa172f0372e6572dc972d2e72c9472bfb72b6472ace72a397,
        0x29a57291372881727f172761726d372646725ba7252f724a57241c723937230c,
        0x72286722017217d720f97207771ff571f7571ef571e7671df871d7b71cfe71c8,
        0x371c0871b8e71b1571a9c71a25719ae71938718c27184e717da71767716f4716,
        0x8371611715a171531714c271454713e6713797130d712a171235711cb7116171,
        0x0f87108f7102770fbf70f5870ef270e8c70e2670dc270d5d70cfa70c9770c347,
        0x0bd270b7070b0f70aaf70a4f709ef7099070932708d47087670819707bd70760,
        0x70705706aa7064f705f57059b70541704e87049070438703e07038970332702d,
        0xc7028670230701db7018670132700de7008a700376ffe46ff926ff406feee6fe,
        0x9d6fe4c6fdfb6fdab6fd5b6fd0c6fcbc6fc6e6fc1f6fbd16fb836fb366fae96f,
        0xa9c6fa506fa046f9b86f96c6f9216f8d66f88c6f8426f7f86f7ae6f7656f71c6,
        0xf6d46f68b6f6436f5fc6f5b46f56d6f5266f4e06f4996f4536f40e6f3c86f383,
        0x6f33e6f2fa6f2b56f2716f22d6f1ea6f1a76f1646f1216f0de6f09c6f05a6f01,
        0x96efd76ef966ef556ef146eed46ee946ee546ee146edd46ed956ed566ed176ec,
        0xd96ec9a6ec5c6ec1e6ebe16eba36eb666eb296eaec6eab06ea746ea376e9fc6e,
        0x9c06e9846e9496e90e6e8d36e8996e85e6e8246e7ea6e7b06e7776e73d6e7046,
        0xe6cb6e6936e65a6e6226e5e96e5b16e57a6e5426e50b6e4d36e49c6e4656e42f,
        0x6e3f86e3c26e38c6e3566e3206e2eb6e2b56e2806e24b6e2166e1e16e1ad6e17,
        0x86e1446e1106e0dc6e0a96e0756e0426e00f6dfdc6dfa96df766df446df116de,
        0xdf6dead6de7b6de4a6de186dde76ddb66dd856dd546dd236dcf26dcc26dc926d,
        0xc616dc316dc026dbd26dba26db736db446db156dae66dab76da886da5a6da2b6,
        0xd9fd6d9cf6d9a16d9736d9466d9186d8eb6d8bd6d8906d8636d8366d80a6d7dd,
        0x6d7b16d7846d7586d72c6d7006d6d56d6a96d67d6d6526d6276d5fc6d5d16d5a,
        0x66d57b6d5516d5266d4fc6d4d16d4a76d47d6d4546d42a6d4006d3d76d3ad6d3,
        0x846d35b6d3326d3096d2e06d2b86d28f6d2676d23e6d2166d1ee6d1c66d19e6d,
        0x1776d14f6d1286d1006d0d96d0b26d08b6d0646d03d6d0166cff06cfc96cfa36,
        0xcf7d6cf566cf306cf0b6cee56cebf6ce996ce746ce4e6ce296ce046cddf6cdba,
        0x6cd956cd706cd4c6cd276cd036ccde6ccba6cc966cc726cc4e6cc2a6cc066cbe,
        0x36cbbf6cb9c6cb786cb556cb326cb0f6caec6cac96caa66ca836ca616ca3e6ca,
        0x1c6c9fa6c9d76c9b56c9936c9716c9506c92e6c90c6c8eb6c8c96c8a86c8876c,
        0x8666c8446c8236c8036c7e26c7c16c7a06c7806c75f6c73f6c71f6c6ff6c6df6,
        0xc6bf6c69f6c67f6c65f6c63f6c6206c6006c5e16c5c26c5a26c5836c5646c545,
        0x6c5266c5086c4e96c4ca6c4ac6c48d6c46f6c4516c4326c4146c3f66c3d86c3b,
        0xa6c39c6c37f6c3616c3446c3266c3096c2eb6c2ce6c2b16c2946c2776c25a6c2,
        0x3d6c2206c2046c1e76c1cb6c1ae6c1926c1756c1596c13d6c1216c1056c0e96c,
        0x0cd6c0b26c0966c07a6c05f6c0436c0286c00d6bff16bfd66bfbb6bfa06bf856,
        0xbf6a6bf506bf356bf1a6bf006bee56becb6beb06be966be7c6be626be486be2e,
        0x6be146bdfa6bde06bdc76bdad6bd936bd7a6bd606bd476bd2e6bd156bcfc6bce,
        0x26bcc96bcb16bc986bc7f6bc666bc4e6bc356bc1c6bc046bbec6bbd36bbbb6bb,
        0xa36bb8b6bb736bb5b6bb436bb2b6bb136bafc6bae46bacc6bab56ba9e6ba866b,
        0xa6f6ba586ba416ba296ba126b9fb6b9e56b9ce6b9b76b9a06b98a6b9736b95c6,
        0xb9466b9306b9196b9036b8ed6b8d76b8c16b8ab6b8956b87f6b8696b8536b83e,
        0x6b8286b8126b7fd6b7e86b7d26b7bd6b7a86b7926b77d6b7686b7536b73e6b72,
        0x96b7156b7006b6eb6b6d76b6c26b6ae6b6996b6856b6706b65c6b6486b6346b6,
        0x206b60c6b5f86b5e46b5d06b5bc6b5a96b5956b5816b56e6b55a6b5476b5346b,
        0x5206b50d6b4fa6b4e76b4d46b4c16b4ae6b49b6b4886b4756b4636b4506b43d6,
        0xb42b6b4186b4066b3f46b3e16b3cf6b3bd6b3ab6b3996b3876b3756b3636b351,
        0x6b33f6b32d6b31c6b30a6b2f96b2e76b2d66b2c46b2b36b2a26b2916b27f6b26,
        0xe6b25d6b24c6b23b6b22b6b21a6b2096b1f86b1e86b1d76b1c76b1b66b1a66b1,
        0x956b1856b1756b1656b1546b1446b1346b1246b1146b1056b0f56b0e56b0d56b,
        0x0c66b0b66b0a76b0976b0886b0786b0696b05a6b04b6b03b6b02c6b01d6b00e6,
        0xafff6aff16afe26afd36afc46afb66afa76af986af8a6af7c6af6d6af5f6af51,
        0x6af426af346af266af186af0a6aefc6aeee6aee06aed36aec56aeb76aeaa6ae9,
        0xc6ae8f6ae816ae746ae666ae596ae4c6ae3f6ae316ae246ae176ae0a6adfd6ad,
        0xf16ade46add76adca6adbe6adb16ada56ad986ad8c6ad7f6ad736ad676ad5a6a,
        0xd4e6ad426ad366ad2a6ad1e6ad126ad066acfa6acef6ace36acd76accc6acc06,
        0xacb56aca96ac9e6ac936ac876ac7c6ac716ac666ac5b6ac506ac456ac3a6ac2f,
        0x6ac246ac1a6ac0f6ac046abfa6abef6abe56abda6abd06abc66abbb6abb16aba,
        0x76ab9d6ab936ab896ab7f6ab756ab6b6ab626ab586ab4e6ab456ab3b6ab316ab,
        0x286ab1f6ab156ab0c6ab036aaf96aaf06aae76aade6aad56aacc6aac36aabb6a,
        0xab26aaa96aaa06aa986aa8f6aa876aa7e6aa766aa6e6aa656aa5d6aa556aa4d6,
        0xaa456aa3d6aa356aa2d6aa256aa1d6aa156aa0e6aa066a9fe6a9f76a9ef6a9e8,
        0x6a9e16a9d96a9d26a9cb6a9c46a9bd6a9b66a9af6a9a86a9a16a99a6a9936a98,
        0xc6a9866a97f6a9796a9726a96c6a9656a95f6a9596a9526a94c6a9466a9406a9,
        0x3a6a9346a92e6a9286a9226a91d6a9176a9116a90c6a9066a9016a8fb6a8f66a,
        0x8f16a8ec6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a89f6a89b6a8976a8936a88f6a88a6a8866a8836a87f,
        0x6a87b6a8776a8736a8706a86c6a8686a8656a8626a85e6a85b6a8586a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8336a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 199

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
        checkHeight grid (reachTick 138 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 199 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 199 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 199 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 199 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 199 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 199 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P199
