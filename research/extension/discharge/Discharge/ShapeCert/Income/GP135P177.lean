import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P177

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000743fe743f8743ef743e1743d0743bc743a37438774367743447431d742f,
        0x3742c5742947426074228741ed741b07416f7412b740e47409b7404e73fff73f,
        0xae73f5a73f0373eab73e5073df273d9373d3273ccf73c6a73c0373b9a73b3073,
        0xac473a57739e873978739077389573821737ac73736736c073648735d0735567,
        0x34dc73461733e67336a732ee73271731f373175730f77307972ffa72f7a72efb,
        0x72e7c72dfc72d7c72cfc72c7c72bfc72b7c72afc72a7c729fc7297c728fd7287,
        0xd727fe7277e726ff7268072602725837250572487724097238c7230f72292722,
        0x16721997211e720a27202771fac71f3271eb871e3e71dc571d4c71cd371c5b71,
        0xbe471b6c71af671a7f71a09719947191f718aa71836717c27174e716db716697,
        0x15f77158571514714a371433713c371354712e571276712087119b7112e710c1,
        0x7105570fe970f7e70f1370ea870e3e70dd470d6b70d0370c9a70c3270bcb70b6,
        0x470afe70a9770a32709cc70968709037089f7083c707d97077670714706b2706,
        0x50705ef7058e7052e704ce7046f70410703b170353702f5702977023a701de70,
        0x18170125700ca7006f700146ffb96ff5f6ff066feac6fe536fdfb6fda36fd4b6,
        0xfcf36fc9c6fc456fbef6fb996fb436faee6fa986fa446f9ef6f99b6f9486f8f4,
        0x6f8a16f84f6f7fc6f7aa6f7596f7076f6b66f6656f6156f5c56f5756f5256f4d,
        0x66f4876f4396f3eb6f39d6f34f6f3026f2b56f2686f21b6f1cf6f1836f1386f0,
        0xec6f0a16f0576f00c6efc26ef786ef2e6eee56ee9c6ee536ee0b6edc26ed7a6e,
        0xd336eceb6eca46ec5d6ec166ebd06eb8a6eb446eafe6eab96ea746ea2f6e9ea6,
        0xe9a66e9626e91e6e8da6e8976e8536e8116e7ce6e78b6e7496e7076e6c56e684,
        0x6e6426e6016e5c16e5806e5406e4ff6e4bf6e4806e4406e4016e3c26e3836e34,
        0x46e3066e2c86e28a6e24c6e20e6e1d16e1946e1576e11a6e0dd6e0a16e0656e0,
        0x296dfed6dfb26df766df3b6df006dec56de8b6de506de166dddc6dda26dd696d,
        0xd2f6dcf66dcbd6dc846dc4c6dc136dbdb6dba36db6b6db336dafb6dac46da8d6,
        0xda566da1f6d9e86d9b16d97b6d9456d90f6d8d96d8a36d86e6d8386d8036d7ce,
        0x6d7996d7656d7306d6fc6d6c86d6946d6606d62c6d5f86d5c56d5926d55f6d52,
        0xc6d4f96d4c66d4946d4626d42f6d3fd6d3cc6d39a6d3686d3376d3066d2d56d2,
        0xa46d2736d2426d2126d1e16d1b16d1816d1516d1216d0f26d0c26d0936d0646d,
        0x0346d0056cfd76cfa86cf796cf4b6cf1d6ceef6cec16ce936ce656ce386ce0a6,
        0xcddd6cdb06cd826cd566cd296ccfc6ccd06cca36cc776cc4b6cc1f6cbf36cbc7,
        0x6cb9b6cb706cb446cb196caee6cac36ca986ca6d6ca436ca186c9ee6c9c36c99,
        0x96c96f6c9456c91b6c8f16c8c86c89e6c8756c84c6c8236c7fa6c7d16c7a86c7,
        0x7f6c7576c72e6c7066c6de6c6b66c68e6c6666c63e6c6166c5ef6c5c76c5a06c,
        0x5796c5526c52b6c5046c4dd6c4b66c4906c4696c4436c41d6c3f66c3d06c3aa6,
        0xc3856c35f6c3396c3146c2ee6c2c96c2a46c27f6c25a6c2356c2106c1eb6c1c6,
        0x6c1a26c17d6c1596c1356c1116c0ed6c0c96c0a56c0816c05e6c03a6c0176bff,
        0x36bfd06bfad6bf8a6bf676bf446bf216befe6bedc6beb96be976be756be526be,
        0x306be0e6bdec6bdca6bda96bd876bd656bd446bd226bd016bce06bcbf6bc9e6b,
        0xc7d6bc5c6bc3b6bc1a6bbfa6bbd96bbb96bb986bb786bb586bb386bb186baf86,
        0xbad86bab86ba986ba796ba596ba3a6ba1b6b9fb6b9dc6b9bd6b99e6b97f6b960,
        0x6b9426b9236b9046b8e66b8c76b8a96b88b6b86d6b84e6b8306b8136b7f56b7d,
        0x76b7b96b79c6b77e6b7606b7436b7266b7096b6eb6b6ce6b6b16b6946b6786b6,
        0x5b6b63e6b6216b6056b5e86b5cc6b5b06b5936b5776b55b6b53f6b5236b5076b,
        0x4ec6b4d06b4b46b4996b47d6b4626b4466b42b6b4106b3f56b3da6b3bf6b3a46,
        0xb3896b36e6b3546b3396b31f6b3046b2ea6b2cf6b2b56b29b6b2816b2676b24d,
        0x6b2336b2196b1ff6b1e66b1cc6b1b26b1996b17f6b1666b14d6b1346b11a6b10,
        0x16b0e86b0cf6b0b76b09e6b0856b06c6b0546b03b6b0236b00a6aff26afda6af,
        0xc26afaa6af916af7a6af626af4a6af326af1a6af036aeeb6aed36aebc6aea56a,
        0xe8d6ae766ae5f6ae486ae316ae1a6ae036adec6add56adbe6ada76ad916ad7a6,
        0xad646ad4d6ad376ad216ad0a6acf46acde6acc86acb26ac9c6ac866ac706ac5b,
        0x6ac456ac2f6ac1a6ac046abef6abda6abc46abaf6ab9a6ab856ab706ab5b6ab4,
        0x66ab316ab1c6ab076aaf36aade6aac96aab56aaa16aa8c6aa786aa646aa4f6aa,
        0x3b6aa276aa136a9ff6a9eb6a9d76a9c46a9b06a99c6a9896a9756a9626a94e6a,
        0x93b6a9276a9146a9016a8ee6a8db6a8c86a8b56a8a26a88f6a87c6a8696a8576,
        0xa8446a8326a81f6a80d6a7fa6a7e86a7d66a7c46a7b16a79f6a78d6a77b6a769,
        0x6a7576a7466a7346a7226a7116a6ff6a6ee6a6dc6a6cb6a6b96a6a86a6976a68,
        0x66a6746a6636a6526a6416a6316a6206a60f6a5fe6a5ed6a5dd6a5cc6a5bc6a5,
        0xab6a59b6a58b6a57a6a56a6a55a6a54a6a53a6a52a6a51a6a50a6a4fa6a4ea6a,
        0x4db6a4cb6a4bb6a4ac6a49c6a48d6a47d6a46e6a45f6a44f6a4406a4316a4226,
        0xa4136a4046a3f56a3e66a3d86a3c96a3ba6a3ab6a39d6a38e6a3806a3716a363,
        0x6a3556a3476a3386a32a6a31c6a30e6a3006a2f26a2e46a2d66a2c96a2bb6a2a,
        0xd6a2a06a2926a2856a2776a26a6a25c6a24f6a2426a2356a2286a21b6a20e6a2,
        0x016a1f46a1e76a1da6a1cd6a1c16a1b46a1a76a19b6a18e6a1826a1766a1696a,
        0x15d6a1516a1456a1396a12c6a1206a1156a1096a0fd6a0f16a0e56a0da6a0ce6,
        0xa0c26a0b76a0ab6a0a06a0956a0896a07e6a0736a0686a05d6a0526a0476a03c,
        0x6a0316a0266a01b6a0116a00669ffb69ff169fe669fdc69fd169fc769fbd69fb,
        0x269fa869f9e69f9469f8a69f8069f7669f6c69f6269f5969f4f69f4569f3c69f,
        0x3269f2969f1f69f1669f0d69f0369efa69ef169ee869edf69ed669ecd69ec469,
        0xebb69eb269ea969ea169e9869e8f69e8769e7e69e7669e6e69e6569e5d69e556,
        0x9e4d69e4569e3d69e3569e2d69e2569e1d69e1569e0d69e0669dfe69df769def,
        0x69de869de069dd969dd269dca69dc369dbc69db569dae69da769da069d9969d9,
        0x369d8c69d8569d7e69d7869d7169d6b69d6569d5e69d5869d5269d4b69d4569d,
        0x3f69d3969d3369d2d69d2769d2269d1c69d1669d1169d0b69d0569d0069cfb69,
        0xcf569cf069ceb69ce569ce069cdb69cd669cd169ccc69cc769cc369cbe69cb96,
        0x9cb569cb069cac69ca769ca369c9e69c9a69c9669c9269c8d69c8969c8569c81,
        0x69c7e69c7a69c7669c7269c6f69c6b69c6769c6469c6169c5d69c5a69c5769c5,
        0x369c5069c4d69c4a69c4769c4469c4269c3f69c3c69c3969c3769c3469c3269c,
        0x2f69c2d69c2b69c2869c2669c2469c2269c2069c1e69c1c69c1a69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x743ff743fb743f4743e8743d9743c6743af7439574377743567433174308742d,
        0xc742ad7427a742447420b741ce7418f7414d74107740bf740747402773fd673f,
        0x8473f2f73ed773e7d73e2173dc373d6273d0073c9c73c3673bce73b6573afa73,
        0xa8e73a20739b073940738ce7385b737e673771736fb736847360c73593735197,
        0x349f73424733a87332c732af73232731b473136730b87303972fba72f3b72ebb,
        0x72e3c72dbc72d3c72cbc72c3c72bbc72b3c72abc72a3c729bc7293c728bd7283,
        0xd727be7273f726c072641725c272544724c672448723ca7234d722d072254721,
        0xd77215b720e07206471fe971f6f71ef471e7b71e0171d8871d0f71c9771c1f71,
        0xba871b3171aba71a44719ce71959718e471870717fb7178871715716a2716307,
        0x15be7154c714dc7146b713fb7138b7131c712ae7123f711d171164710f77108b,
        0x7101f70fb370f4870edd70e7370e0970da070d3770cce70c6670bff70b9770b3,
        0x170aca70a64709ff7099a70935708d17086d7080a707a770745706e270681706,
        0x1f705bf7055e704fe7049e7043f703e07038270324702c6702697020c701af70,
        0x153700f77009c700416ffe66ff8c6ff326fed96fe806fe276fdcf6fd766fd1f6,
        0xfcc76fc716fc1a6fbc46fb6e6fb186fac36fa6e6fa1a6f9c56f9716f91e6f8cb,
        0x6f8786f8256f7d36f7816f7306f6df6f68e6f63d6f5ed6f59d6f54d6f4fe6f4a,
        0xf6f4606f4126f3c46f3766f3286f2db6f28e6f2416f1f56f1a96f15d6f1126f0,
        0xc76f07c6f0316efe76ef9d6ef536ef0a6eec06ee786ee2f6ede66ed9e6ed576e,
        0xd0f6ecc86ec816ec3a6ebf36ebad6eb676eb216eadc6ea966ea516ea0c6e9c86,
        0xe9846e9406e8fc6e8b86e8756e8326e7ef6e7ad6e76a6e7286e6e66e6a56e663,
        0x6e6226e5e16e5a06e5606e51f6e4df6e49f6e4606e4206e3e16e3a26e3646e32,
        0x56e2e76e2a96e26b6e22d6e1ef6e1b26e1756e1386e0fc6e0bf6e0836e0476e0,
        0x0b6dfcf6df946df596df1e6dee36dea86de6e6de336ddf96ddbf6dd866dd4c6d,
        0xd136dcda6dca16dc686dc2f6dbf76dbbf6db876db4f6db176dae06daa86da716,
        0xda3a6da036d9cd6d9966d9606d92a6d8f46d8be6d8886d8536d81e6d7e96d7b4,
        0x6d77f6d74a6d7166d6e26d6ad6d67a6d6466d6126d5df6d5ab6d5786d5456d51,
        0x26d4e06d4ad6d47b6d4486d4166d3e46d3b36d3816d3506d31e6d2ed6d2bc6d2,
        0x8b6d25a6d22a6d1f96d1c96d1996d1696d1396d1096d0da6d0aa6d07b6d04c6d,
        0x01d6cfee6cfbf6cf916cf626cf346cf066ced86ceaa6ce7c6ce4e6ce216cdf36,
        0xcdc66cd996cd6c6cd3f6cd126cce66ccb96cc8d6cc616cc356cc096cbdd6cbb1,
        0x6cb866cb5a6cb2f6cb036cad86caad6ca836ca586ca2d6ca036c9d86c9ae6c98,
        0x46c95a6c9306c9066c8dd6c8b36c88a6c8606c8376c80e6c7e56c7bc6c7946c7,
        0x6b6c7436c71a6c6f26c6ca6c6a26c67a6c6526c62a6c6036c5db6c5b46c58c6c,
        0x5656c53e6c5176c4f06c4ca6c4a36c47c6c4566c4306c4096c3e36c3bd6c3976,
        0xc3726c34c6c3266c3016c2dc6c2b66c2916c26c6c2476c2226c1fd6c1d96c1b4,
        0x6c1906c16b6c1476c1236c0ff6c0db6c0b76c0936c06f6c04c6c0286c0056bfe,
        0x26bfbe6bf9b6bf786bf556bf326bf106beed6becb6bea86be866be636be416be,
        0x1f6bdfd6bddb6bdb96bd986bd766bd546bd336bd126bcf06bccf6bcae6bc8d6b,
        0xc6c6bc4b6bc2b6bc0a6bbe96bbc96bba86bb886bb686bb486bb286bb086bae86,
        0xbac86baa86ba896ba696ba4a6ba2a6ba0b6b9ec6b9cd6b9ae6b98f6b9706b951,
        0x6b9326b9146b8f56b8d76b8b86b89a6b87c6b85e6b83f6b8216b8046b7e66b7c,
        0x86b7aa6b78d6b76f6b7526b7346b7176b6fa6b6dd6b6c06b6a36b6866b6696b6,
        0x4c6b6306b6136b5f76b5da6b5be6b5a26b5856b5696b54d6b5316b5156b4fa6b,
        0x4de6b4c26b4a76b48b6b4706b4546b4396b41e6b4026b3e76b3cc6b3b16b3976,
        0xb37c6b3616b3466b32c6b3116b2f76b2dc6b2c26b2a86b28e6b2746b25a6b240,
        0x6b2266b20c6b1f26b1d96b1bf6b1a66b18c6b1736b1596b1406b1276b10e6b0f,
        0x56b0dc6b0c36b0aa6b0916b0796b0606b0486b02f6b0176affe6afe66afce6af,
        0xb66af9e6af856af6e6af566af3e6af266af0e6aef76aedf6aec86aeb06ae996a,
        0xe826ae6a6ae536ae3c6ae256ae0e6adf76ade06adc96adb36ad9c6ad866ad6f6,
        0xad596ad426ad2c6ad166acff6ace96acd36acbd6aca76ac916ac7b6ac666ac50,
        0x6ac3a6ac256ac0f6abfa6abe46abcf6abba6aba46ab8f6ab7a6ab656ab506ab3,
        0xb6ab276ab126aafd6aae86aad46aabf6aaab6aa966aa826aa6e6aa596aa456aa,
        0x316aa1d6aa096a9f56a9e16a9cd6a9ba6a9a66a9926a97f6a96b6a9586a9446a,
        0x9316a91e6a90b6a8f76a8e46a8d16a8be6a8ab6a8986a8866a8736a8606a84d6,
        0xa83b6a8286a8166a8046a7f16a7df6a7cd6a7ba6a7a86a7966a7846a7726a760,
        0x6a74f6a73d6a72b6a7196a7086a6f66a6e56a6d36a6c26a6b16a69f6a68e6a67,
        0xd6a66c6a65b6a64a6a6396a6286a6176a6076a5f66a5e56a5d56a5c46a5b46a5,
        0xa36a5936a5826a5726a5626a5526a5426a5326a5226a5126a5026a4f26a4e26a,
        0x4d36a4c36a4b36a4a46a4946a4856a4766a4666a4576a4486a4396a42a6a41b6,
        0xa40c6a3fd6a3ee6a3df6a3d06a3c16a3b36a3a46a3966a3876a3796a36a6a35c,
        0x6a34e6a33f6a3316a3236a3156a3076a2f96a2eb6a2dd6a2d06a2c26a2b46a2a,
        0x66a2996a28b6a27e6a2716a2636a2566a2496a23b6a22e6a2216a2146a2076a1,
        0xfa6a1ed6a1e06a1d46a1c76a1ba6a1ae6a1a16a1956a1886a17c6a16f6a1636a,
        0x1576a14b6a13f6a1336a1266a11b6a10f6a1036a0f76a0eb6a0df6a0d46a0c86,
        0xa0bd6a0b16a0a66a09a6a08f6a0846a0796a06d6a0626a0576a04c6a0416a036,
        0x6a02b6a0216a0166a00b6a00169ff669feb69fe169fd769fcc69fc269fb869fa,
        0xd69fa369f9969f8f69f8569f7b69f7169f6769f5e69f5469f4a69f4169f3769f,
        0x2d69f2469f1b69f1169f0869eff69ef569eec69ee369eda69ed169ec869ebf69,
        0xeb769eae69ea569e9c69e9469e8b69e8369e7a69e7269e6a69e6169e5969e516,
        0x9e4969e4169e3969e3169e2969e2169e1969e1169e0a69e0269dfa69df369deb,
        0x69de469ddd69dd569dce69dc769dc069db969db269dab69da469d9d69d9669d8,
        0xf69d8869d8269d7b69d7569d6e69d6869d6169d5b69d5569d4f69d4869d4269d,
        0x3c69d3669d3069d2a69d2569d1f69d1969d1369d0e69d0869d0369cfd69cf869,
        0xcf369ced69ce869ce369cde69cd969cd469ccf69cca69cc569cc069cbc69cb76,
        0x9cb269cae69ca969ca569ca069c9c69c9869c9469c9069c8b69c8769c8369c80,
        0x69c7c69c7869c7469c7069c6d69c6969c6669c6269c5f69c5c69c5869c5569c5,
        0x269c4f69c4c69c4969c4669c4369c4069c3d69c3b69c3869c3569c3369c3069c,
        0x2e69c2c69c2969c2769c2569c2369c2169c1f69c1d69c1b69c1969c1869c1669,
        0xc1469c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 177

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
        checkHeight grid (reachTick 135 177) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 177 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 177 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 177 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 177 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 177 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 177 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 177 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 177 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 177 :=
    (Slice.join 138687
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 177 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P177
