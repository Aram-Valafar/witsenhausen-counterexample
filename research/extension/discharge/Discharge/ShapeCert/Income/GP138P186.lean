import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fc767f0767dc767bf7679b767707673c76701766bf7667676625765c,
        0xf765717650d764a376434763be76344762c476240761b77612a760997600375f,
        0x6a75ecf75e2f75d8d75ce875c4175b9775aec75a3e7598f758de7582c7577975,
        0x6c47560f75558754a1753ea753327527a751c1751087505074f9774ede74e257,
        0x4d6d74cb574bfe74b4674a8f749d9749237486e747b97470674652745a0744ee,
        0x7443d7438d742de7422f74181740d57402973f7e73ed373e2a73d8273cdb73c3,
        0x473b8e73aea73a46739a47390273861737c17372273684735e77354b734b0734,
        0x167337d732e47324d731b6731217308c72ff872f6572ed372e4272db272d2372,
        0xc9472c0772b7a72aee72a63729d972950728c772840727b972733726ad726297,
        0x25a572522724a07241f7239f7231f722a072221721a472127720ab7203071fb5,
        0x71f3b71ec271e4971dd171d5a71ce471c6e71bf971b8471b1071a9d71a2a719b,
        0x871947718d671866717f7717887171a716ac7163f715d271566714fb71490714,
        0x26713bc71353712eb712837121b711b47114e710e8710837101e70fba70f5670,
        0xef370e9070e2d70dcc70d6a70d0970ca970c4970bea70b8b70b2c70ace70a717,
        0x0a14709b77095b708ff708a370848707ee707947073a706e17068870630705d8,
        0x7058070529704d27047c70426703d07037b70326702d27027e7022a701d67018,
        0x370131700df7008d7003b6ffea6ff996ff496fef96fea96fe596fe0a6fdbc6fd,
        0x6d6fd1f6fcd16fc846fc376fbea6fb9d6fb516fb056faba6fa6f6fa246f9d96f,
        0x98f6f9456f8fb6f8b26f8696f8206f7d76f78f6f7476f7006f6b86f6716f62a6,
        0xf5e46f59e6f5586f5126f4cd6f4876f4436f3fe6f3ba6f3756f3326f2ee6f2ab,
        0x6f2686f2256f1e26f1a06f15e6f11c6f0db6f0996f0586f0176efd76ef966ef5,
        0x66ef166eed76ee976ee586ee196edda6ed9c6ed5e6ed206ece26eca46ec676ec,
        0x2a6ebed6ebb06eb736eb376eafb6eabf6ea846ea486ea0d6e9d26e9976e95c6e,
        0x9226e8e86e8ae6e8746e83a6e8016e7c76e78e6e7566e71d6e6e46e6ac6e6746,
        0xe63c6e6046e5cd6e5966e55e6e5286e4f16e4ba6e4846e44d6e4176e3e26e3ac,
        0x6e3766e3416e30c6e2d76e2a26e26d6e2396e2046e1d06e19c6e1686e1356e10,
        0x16e0ce6e09b6e0686e0356e0026dfd06df9e6df6b6df396df076ded66dea46de,
        0x736de426de106dde06ddaf6dd7e6dd4e6dd1d6dced6dcbd6dc8d6dc5d6dc2e6d,
        0xbfe6dbcf6dba06db716db426db136dae56dab66da886da5a6da2c6d9fe6d9d06,
        0xd9a36d9756d9486d91b6d8ee6d8c16d8946d8676d83b6d80e6d7e26d7b66d78a,
        0x6d75e6d7326d7076d6db6d6b06d6856d65a6d62f6d6046d5d96d5af6d5846d55,
        0xa6d5306d5056d4db6d4b26d4886d45e6d4356d40b6d3e26d3b96d3906d3676d3,
        0x3e6d3166d2ed6d2c56d29c6d2746d24c6d2246d1fc6d1d56d1ad6d1866d15e6d,
        0x1376d1106d0e96d0c26d09b6d0746d04d6d0276d0016cfda6cfb46cf8e6cf686,
        0xcf426cf1c6cef76ced16ceac6ce866ce616ce3c6ce176cdf26cdcd6cda96cd84,
        0x6cd5f6cd3b6cd176ccf26ccce6ccaa6cc866cc636cc3f6cc1b6cbf86cbd46cbb,
        0x16cb8e6cb6b6cb486cb256cb026cadf6cabd6ca9a6ca786ca556ca336ca116c9,
        0xef6c9cd6c9ab6c9896c9676c9466c9246c9036c8e16c8c06c89f6c87e6c85d6c,
        0x83c6c81b6c7fb6c7da6c7b96c7996c7796c7586c7386c7186c6f86c6d86c6b86,
        0xc6996c6796c6596c63a6c61a6c5fb6c5dc6c5bd6c59e6c57f6c5606c5416c522,
        0x6c5046c4e56c4c76c4a86c48a6c46c6c44e6c4306c4126c3f46c3d66c3b86c39,
        0xa6c37d6c35f6c3426c3256c3076c2ea6c2cd6c2b06c2936c2766c2596c23d6c2,
        0x206c2046c1e76c1cb6c1ae6c1926c1766c15a6c13e6c1226c1066c0ea6c0ce6c,
        0x0b36c0976c07c6c0606c0456c02a6c00f6bff36bfd86bfbd6bfa36bf886bf6d6,
        0xbf526bf386bf1d6bf036bee86bece6beb46be9a6be7f6be656be4b6be326be18,
        0x6bdfe6bde46bdcb6bdb16bd986bd7e6bd656bd4c6bd336bd1a6bd006bce76bcc,
        0xf6bcb66bc9d6bc846bc6c6bc536bc3b6bc226bc0a6bbf26bbd96bbc16bba96bb,
        0x916bb796bb616bb496bb326bb1a6bb026baeb6bad36babc6baa46ba8d6ba766b,
        0xa5f6ba486ba316ba1a6ba036b9ec6b9d56b9be6b9a86b9916b97b6b9646b94e6,
        0xb9386b9216b90b6b8f56b8df6b8c96b8b36b89d6b8876b8716b85c6b8466b831,
        0x6b81b6b8066b7f06b7db6b7c66b7b16b79b6b7866b7716b75c6b7476b7336b71,
        0xe6b7096b6f56b6e06b6cb6b6b76b6a36b68e6b67a6b6666b6526b63e6b62a6b6,
        0x166b6026b5ee6b5da6b5c66b5b36b59f6b58b6b5786b5646b5516b53e6b52a6b,
        0x5176b5046b4f16b4de6b4cb6b4b86b4a56b4936b4806b46d6b45a6b4486b4356,
        0xb4236b4116b3fe6b3ec6b3da6b3c86b3b66b3a46b3926b3806b36e6b35c6b34a,
        0x6b3386b3276b3156b3046b2f26b2e16b2cf6b2be6b2ad6b29c6b28b6b27a6b26,
        0x96b2586b2476b2366b2256b2146b2046b1f36b1e26b1d26b1c16b1b16b1a16b1,
        0x906b1806b1706b1606b1506b1406b1306b1206b1106b1006b0f16b0e16b0d16b,
        0x0c26b0b26b0a36b0936b0846b0756b0656b0566b0476b0386b0296b01a6b00b6,
        0xaffc6afed6afdf6afd06afc16afb36afa46af966af876af796af6a6af5c6af4e,
        0x6af406af326af246af166af086aefa6aeec6aede6aed06aec36aeb56aea86ae9,
        0xa6ae8d6ae7f6ae726ae656ae576ae4a6ae3d6ae306ae236ae166ae096adfc6ad,
        0xef6ade26add66adc96adbc6adb06ada36ad976ad8b6ad7e6ad726ad666ad5a6a,
        0xd4d6ad416ad356ad296ad1d6ad126ad066acfa6acee6ace36acd76accb6acc06,
        0xacb46aca96ac9e6ac926ac876ac7c6ac716ac666ac5b6ac506ac456ac3a6ac2f,
        0x6ac246ac1a6ac0f6ac056abfa6abef6abe56abdb6abd06abc66abbc6abb26aba,
        0x86ab9d6ab936ab896ab806ab766ab6c6ab626ab586ab4f6ab456ab3c6ab326ab,
        0x296ab1f6ab166ab0d6ab036aafa6aaf16aae86aadf6aad66aacd6aac46aabc6a,
        0xab36aaaa6aaa16aa996aa906aa886aa7f6aa776aa6f6aa666aa5e6aa566aa4e6,
        0xaa466aa3e6aa366aa2e6aa266aa1e6aa176aa0f6aa076aa006a9f86a9f16a9e9,
        0x6a9e26a9db6a9d36a9cc6a9c56a9be6a9b76a9b06a9a96a9a26a99b6a9956a98,
        0xe6a9876a9816a97a6a9736a96d6a9676a9606a95a6a9546a94e6a9476a9416a9,
        0x3b6a9356a9306a92a6a9246a91e6a9196a9136a90d6a9086a9026a8fd6a8f86a,
        0x8f26a8ed6a8e86a8e36a8de6a8d96a8d46a8cf6a8ca6a8c56a8c06a8bc6a8b76,
        0xa8b26a8ae6a8a96a8a56a8a16a89c6a8986a8946a8906a88c6a8886a8846a880,
        0x6a87c6a8786a8756a8716a86d6a86a6a8666a8636a85f6a85c6a8596a8566a85,
        0x26a84f6a84c6a8496a8466a8446a8416a83e6a83b6a8396a8366a8346a8316a8,
        0x2f6a82c6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767fe767f6767e6767cd767ad76785767567671f766e07669b7664e765fa765a,
        0x07653f764d87646b763f9763817630476282761fb76170760e17604e75fb675f,
        0x1c75e7e75dde75d3a75c9475bec75b4175a95759e67593675885757d27571e75,
        0x669755b3754fd754457538e752d67521d75164750ac74ff374f3a74e8174dc97,
        0x4d1174c5974ba174aea74a347497e748c8748137475f746ac745f97454774495,
        0x743e57433574286741d87412b7407e73fd373f2873e7f73dd673d2e73c8773be,
        0x173b3c73a98739f573952738b17381173771736d37363573599734fd73463733,
        0xc97333073298732017316b730d67304272fae72f1c72e8b72dfa72d6a72cdb72,
        0xc4d72bc072b3472aa872a1e729947290b72883727fc72775726f07266b725e77,
        0x2564724e172460723df7235e722df72260721e272165720e97206d71ff271f78,
        0x71efe71e8571e0d71d9571d1f71ca871c3371bbe71b4a71ad671a63719f17197,
        0xf7190e7189e7182e717bf71751716e371675716087159c71531714c67145b713,
        0xf1713887131f712b77124f711e8711817111b710b57105070fec70f8870f2470,
        0xec170e5e70dfc70d9b70d3a70cd970c7970c1970bba70b5b70afd70a9f70a427,
        0x09e5709897092d708d1708767081b707c1707677070e706b57065c70604705ac,
        0x70554704fd704a770451703fb703a570350702fc702a77025470200701ad7015,
        0xa70108700b670064700136ffc26ff716ff216fed16fe816fe326fde36fd946fd,
        0x466fcf86fcaa6fc5d6fc106fbc46fb776fb2b6fae06fa946fa496f9fe6f9b46f,
        0x96a6f9206f8d66f88d6f8446f7fc6f7b36f76b6f7236f6dc6f6956f64e6f6076,
        0xf5c16f57b6f5356f4ef6f4aa6f4656f4206f3dc6f3976f3546f3106f2cc6f289,
        0x6f2466f2046f1c16f17f6f13d6f0fb6f0ba6f0796f0386eff76efb76ef766ef3,
        0x66eef76eeb76ee786ee396edfa6edbb6ed7d6ed3f6ed016ecc36ec856ec486ec,
        0x0b6ebce6eb926eb556eb196eadd6eaa16ea666ea2a6e9ef6e9b46e97a6e93f6e,
        0x9056e8cb6e8916e8576e81d6e7e46e7ab6e7726e7396e7016e6c86e6906e6586,
        0xe6206e5e96e5b16e57a6e5436e50c6e4d56e49f6e4696e4326e3fc6e3c76e391,
        0x6e35c6e3266e2f16e2bc6e2886e2536e21f6e1ea6e1b66e1826e14f6e11b6e0e,
        0x86e0b46e0816e04e6e01c6dfe96dfb76df846df526df206deef6debd6de8b6de,
        0x5a6de296ddf86ddc76dd966dd666dd356dd056dcd56dca56dc756dc466dc166d,
        0xbe76dbb86db886db5a6db2b6dafc6dace6da9f6da716da436da156d9e76d9b96,
        0xd98c6d95f6d9316d9046d8d76d8aa6d87e6d8516d8256d7f86d7cc6d7a06d774,
        0x6d7486d71d6d6f16d6c66d69a6d66f6d6446d6196d5ee6d5c46d5996d56f6d54,
        0x56d51a6d4f06d4c76d49d6d4736d44a6d4206d3f76d3ce6d3a56d37c6d3536d3,
        0x2a6d3016d2d96d2b16d2886d2606d2386d2106d1e96d1c16d1996d1726d14a6d,
        0x1236d0fc6d0d56d0ae6d0876d0616d03a6d0146cfed6cfc76cfa16cf7b6cf556,
        0xcf2f6cf0a6cee46cebe6ce996ce746ce4f6ce2a6ce056cde06cdbb6cd966cd72,
        0x6cd4d6cd296cd056cce06ccbc6cc986cc756cc516cc2d6cc0a6cbe66cbc36cb9,
        0xf6cb7c6cb596cb366cb136caf16cace6caab6ca896ca666ca446ca226ca006c9,
        0xde6c9bc6c99a6c9786c9566c9356c9136c8f26c8d16c8b06c88e6c86d6c84c6c,
        0x82c6c80b6c7ea6c7ca6c7a96c7896c7686c7486c7286c7086c6e86c6c86c6a86,
        0xc6896c6696c64a6c62a6c60b6c5ec6c5cc6c5ad6c58e6c56f6c5506c5326c513,
        0x6c4f46c4d66c4b76c4996c47b6c45d6c43f6c4216c4036c3e56c3c76c3a96c38,
        0xc6c36e6c3516c3336c3166c2f96c2dc6c2bf6c2a26c2856c2686c24b6c22e6c2,
        0x126c1f56c1d96c1bc6c1a06c1846c1686c14c6c1306c1146c0f86c0dc6c0c16c,
        0x0a56c08a6c06e6c0536c0376c01c6c0016bfe66bfcb6bfb06bf956bf7a6bf606,
        0xbf456bf2a6bf106bef56bedb6bec16bea76be8d6be726be586be3f6be256be0b,
        0x6bdf16bdd86bdbe6bda56bd8b6bd726bd586bd3f6bd266bd0d6bcf46bcdb6bcc,
        0x26bca96bc916bc786bc5f6bc476bc2e6bc166bbfe6bbe56bbcd6bbb56bb9d6bb,
        0x856bb6d6bb556bb3d6bb266bb0e6baf66badf6bac86bab06ba996ba826ba6a6b,
        0xa536ba3c6ba256ba0e6b9f76b9e16b9ca6b9b36b99d6b9866b96f6b9596b9436,
        0xb92c6b9166b9006b8ea6b8d46b8be6b8a86b8926b87c6b8676b8516b83b6b826,
        0x6b8106b7fb6b7e66b7d06b7bb6b7a66b7916b77c6b7676b7526b73d6b7286b71,
        0x46b6ff6b6ea6b6d66b6c16b6ad6b6986b6846b6706b65c6b6486b6346b6206b6,
        0x0c6b5f86b5e46b5d06b5bc6b5a96b5956b5826b56e6b55b6b5476b5346b5216b,
        0x50e6b4fb6b4e86b4d56b4c26b4af6b49c6b4896b4766b4646b4516b43f6b42c6,
        0xb41a6b4076b3f56b3e36b3d16b3bf6b3ad6b39b6b3896b3776b3656b3536b341,
        0x6b3306b31e6b30c6b2fb6b2ea6b2d86b2c76b2b66b2a46b2936b2826b2716b26,
        0x06b24f6b23e6b22d6b21d6b20c6b1fb6b1eb6b1da6b1ca6b1b96b1a96b1996b1,
        0x886b1786b1686b1586b1486b1386b1286b1186b1086b0f86b0e96b0d96b0c96b,
        0x0ba6b0aa6b09b6b08c6b07c6b06d6b05e6b04f6b03f6b0306b0216b0126b0046,
        0xaff56afe66afd76afc96afba6afab6af9d6af8e6af806af726af636af556af47,
        0x6af396af2b6af1d6af0f6af016aef36aee56aed76aeca6aebc6aeae6aea16ae9,
        0x36ae866ae796ae6b6ae5e6ae516ae446ae366ae296ae1c6ae0f6ae036adf66ad,
        0xe96addc6adcf6adc36adb66adaa6ad9d6ad916ad846ad786ad6c6ad606ad536a,
        0xd476ad3b6ad2f6ad236ad176ad0c6ad006acf46ace86acdd6acd16acc66acba6,
        0xacaf6aca36ac986ac8d6ac826ac766ac6b6ac606ac556ac4a6ac406ac356ac2a,
        0x6ac1f6ac146ac0a6abff6abf56abea6abe06abd56abcb6abc16abb76abad6aba,
        0x26ab986ab8e6ab846ab7b6ab716ab676ab5d6ab546ab4a6ab406ab376ab2d6ab,
        0x246ab1b6ab116ab086aaff6aaf66aaed6aae46aadb6aad26aac96aac06aab76a,
        0xaae6aaa66aa9d6aa956aa8c6aa846aa7b6aa736aa6b6aa626aa5a6aa526aa4a6,
        0xaa426aa3a6aa326aa2a6aa226aa1b6aa136aa0b6aa046a9fc6a9f46a9ed6a9e6,
        0x6a9de6a9d76a9d06a9c96a9c26a9ba6a9b36a9ac6a9a66a99f6a9986a9916a98,
        0xa6a9846a97d6a9776a9706a96a6a9636a95d6a9576a9516a94b6a9446a93e6a9,
        0x386a9336a92d6a9276a9216a91b6a9166a9106a90b6a9056a9006a8fa6a8f56a,
        0x8f06a8ea6a8e56a8e06a8db6a8d66a8d16a8cc6a8c76a8c36a8be6a8b96a8b56,
        0xa8b06a8ac6a8a76a8a36a89f6a89a6a8966a8926a88e6a88a6a8866a8826a87e,
        0x6a87a6a8766a8736a86f6a86c6a8686a8656a8616a85e6a85a6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a83f6a83d6a83a6a8376a8356a8326a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8086a8076a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 186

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
        checkHeight grid (reachTick 138 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 186 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 186 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 186 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 186 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 186 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 186 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P186
