import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7de7a7797a6d37a5f07a4d57a38d7a2147a07b79ec179cee79b067991,
        0x2797137950b792ff790f378ee678cde78ad8788d6786db784e8782fa7811377f,
        0x3577d5f77b90779ca7780a77653774a5772fe7715e76fc676e3576cab76b2976,
        0x9ac76837766c87655f763fc762a07614975ff875eac75d6675c2475ae8759b17,
        0x587e757507562775502753e1752c4751ac7509774f8674e7974d7074c6a74b68,
        0x74a697496d74875747807468d7459e744b2743c8742e2741fe7411c7403e73f6,
        0x273e8873db173cdc73c0a73b3973a6c739a0738d67380f7374973686735c4735,
        0x05734477338c732d27321973163730ae72ffc72f4a72e9b72ded72d4072c9572,
        0xbec72b4472a9e729f972955728b37281272773726d5726387259d72502724697,
        0x23d27233b722a6722127217f720ed7205c71fcc71f3e71eb071e2471d9871d0e,
        0x71c8571bfc71b7571aee71a69719e471961718de7185c717db7175b716dc7165,
        0xe715e071564714e87146d713f3713797130171289712127119b71126710b1710,
        0x3d70fc970f5770ee570e7470e0370d9370d2470cb570c4770bda70b6d70b0170,
        0xa9670a2b709c170957708ee708867081e707b770750706ea7068570620705bb7,
        0x0557704f4704917042f703cd7036c7030b702ab7024b701ec7018d7012f700d1,
        0x70074700176ffbb6ff5f6ff046fea96fe4e6fdf46fd9b6fd416fce96fc906fc3,
        0x86fbe16fb8a6fb336fadd6fa876fa326f9dd6f9886f9346f8e06f88d6f83a6f7,
        0xe76f7956f7436f6f16f6a06f64f6f5ff6f5af6f55f6f5106f4c16f4726f4246f,
        0x3d66f3886f33b6f2ee6f2a16f2556f2096f1bd6f1726f1276f0dc6f0926f0486,
        0xeffe6efb56ef6c6ef236eeda6ee926ee4a6ee026edbb6ed746ed2d6ece66eca0,
        0x6ec5a6ec156ebcf6eb8a6eb456eb016eabc6ea786ea356e9f16e9ae6e96b6e92,
        0x86e8e66e8a46e8626e8206e7df6e79d6e75c6e71c6e6db6e69b6e65b6e61b6e5,
        0xdc6e59d6e55d6e51f6e4e06e4a26e4646e4266e3e86e3ab6e36d6e3306e2f46e,
        0x2b76e27b6e23f6e2036e1c76e18c6e1506e1156e0db6e0a06e0656e02b6dff16,
        0xdfb76df7e6df446df0b6ded26de996de616de286ddf06ddb86dd806dd486dd11,
        0x6dcda6dca36dc6c6dc356dbfe6dbc86db926db5c6db266daf06dabb6da866da5,
        0x16da1c6d9e76d9b26d97e6d94a6d9166d8e26d8ae6d87a6d8476d8146d7e16d7,
        0xae6d77b6d7496d7166d6e46d6b26d6806d64e6d61c6d5eb6d5ba6d5896d5586d,
        0x5276d4f66d4c66d4956d4656d4356d4056d3d56d3a66d3766d3476d3186d2e96,
        0xd2ba6d28b6d25c6d22e6d2006d1d16d1a36d1756d1486d11a6d0ed6d0bf6d092,
        0x6d0656d0386d00b6cfdf6cfb26cf866cf596cf2d6cf016ced56ceaa6ce7e6ce5,
        0x36ce276cdfc6cdd16cda66cd7b6cd516cd266ccfb6ccd16cca76cc7d6cc536cc,
        0x296cbff6cbd66cbac6cb836cb5a6cb316cb086cadf6cab66ca8d6ca656ca3d6c,
        0xa146c9ec6c9c46c99c6c9746c94d6c9256c8fe6c8d66c8af6c8886c8616c83a6,
        0xc8136c7ec6c7c66c79f6c7796c7536c72d6c7066c6e16c6bb6c6956c66f6c64a,
        0x6c6256c5ff6c5da6c5b56c5906c56b6c5466c5226c4fd6c4d96c4b46c4906c46,
        0xc6c4486c4246c4006c3dc6c3b96c3956c3726c34e6c32b6c3086c2e56c2c26c2,
        0x9f6c27c6c2596c2376c2146c1f26c1d06c1ad6c18b6c1696c1476c1266c1046c,
        0x0e26c0c16c09f6c07e6c05d6c03b6c01a6bff96bfd86bfb86bf976bf766bf566,
        0xbf356bf156bef56bed46beb46be946be746be556be356be156bdf66bdd66bdb7,
        0x6bd976bd786bd596bd3a6bd1b6bcfc6bcdd6bcbe6bca06bc816bc636bc446bc2,
        0x66bc086bbea6bbcc6bbae6bb906bb726bb546bb376bb196bafc6bade6bac16ba,
        0xa46ba866ba696ba4c6ba2f6ba126b9f66b9d96b9bc6b9a06b9836b9676b94b6b,
        0x92e6b9126b8f66b8da6b8be6b8a26b8876b86b6b84f6b8346b8186b7fd6b7e26,
        0xb7c66b7ab6b7906b7756b75a6b73f6b7256b70a6b6ef6b6d56b6ba6b6a06b685,
        0x6b66b6b6516b6376b61d6b6036b5e96b5cf6b5b56b59b6b5826b5686b54f6b53,
        0x56b51c6b5036b4e96b4d06b4b76b49e6b4856b46c6b4546b43b6b4226b40a6b3,
        0xf16b3d96b3c06b3a86b3906b3786b3606b3486b3306b3186b3006b2e86b2d06b,
        0x2b96b2a16b28a6b2726b25b6b2446b22c6b2156b1fe6b1e76b1d06b1b96b1a26,
        0xb18c6b1756b15e6b1486b1316b11b6b1046b0ee6b0d86b0c26b0ab6b0956b07f,
        0x6b0696b0546b03e6b0286b0126affd6afe76afd26afbc6afa76af926af7c6af6,
        0x76af526af3d6af286af136aefe6aee96aed56aec06aeab6ae976ae826ae6e6ae,
        0x5a6ae456ae316ae1d6ae096adf56ade16adcd6adb96ada56ad916ad7e6ad6a6a,
        0xd566ad436ad2f6ad1c6ad096acf56ace26accf6acbc6aca96ac966ac836ac706,
        0xac5d6ac4b6ac386ac256ac136ac006abee6abdb6abc96abb76aba56ab926ab80,
        0x6ab6e6ab5c6ab4a6ab396ab276ab156ab036aaf26aae06aacf6aabd6aaac6aa9,
        0xa6aa896aa786aa676aa566aa446aa336aa236aa126aa016a9f06a9df6a9cf6a9,
        0xbe6a9ae6a99d6a98d6a97c6a96c6a95c6a94b6a93b6a92b6a91b6a90b6a8fb6a,
        0x8eb6a8dc6a8cc6a8bc6a8ac6a89d6a88d6a87e6a86e6a85f6a8506a8406a8316,
        0xa8226a8136a8046a7f56a7e66a7d76a7c86a7ba6a7ab6a79c6a78e6a77f6a771,
        0x6a7626a7546a7466a7376a7296a71b6a70d6a6ff6a6f16a6e36a6d56a6c76a6b,
        0x96a6ac6a69e6a6906a6836a6756a6686a65b6a64d6a6406a6336a6266a6186a6,
        0x0b6a5fe6a5f16a5e46a5d86a5cb6a5be6a5b16a5a56a5986a58c6a57f6a5736a,
        0x5666a55a6a54e6a5426a5366a5296a51d6a5116a5066a4fa6a4ee6a4e26a4d66,
        0xa4cb6a4bf6a4b46a4a86a49d6a4916a4866a47b6a46f6a4646a4596a44e6a443,
        0x6a4386a42d6a4226a4176a40d6a4026a3f76a3ed6a3e26a3d86a3cd6a3c36a3b,
        0x96a3ae6a3a46a39a6a3906a3866a37c6a3726a3686a35e6a3556a34b6a3416a3,
        0x386a32e6a3246a31b6a3126a3086a2ff6a2f66a2ed6a2e36a2da6a2d16a2c86a,
        0x2bf6a2b76a2ae6a2a56a29c6a2946a28b6a2836a27a6a2726a2696a2616a2596,
        0xa2516a2486a2406a2386a2306a2286a2206a2196a2116a2096a2016a1fa6a1f2,
        0x6a1eb6a1e36a1dc6a1d56a1cd6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a19,
        0x56a18e6a1886a1816a17a6a1746a16d6a1676a1606a15a6a1546a14d6a1476a1,
        0x416a13b6a1356a12f6a1296a1236a11e6a1186a1126a10d6a1076a1026a0fc6a,
        0x0f76a0f16a0ec6a0e76a0e26a0dd6a0d86a0d36a0ce6a0c96a0c46a0bf6a0ba6,
        0xa0b66a0b16a0ad6a0a86a0a46a09f6a09b6a0976a0926a08e6a08a6a0866a082,
        0x6a07e6a07b6a0776a0736a06f6a06c6a0686a0656a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0356a0326a0,
        0x306a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7ef7a7ab7a7257a6607a5617a42f7a2ce7a14579f9b79dd479bf679a097980,
        0xf7960b79401791f478fe878dde78bd7789d3787d5785de783ed782037802177e,
        0x4777c7477aaa778e77772c77579773cf7722b7709076efb76d6e76be876a6876,
        0x8f07677e76612764ac7634d761f37609f75f5075e0775cc475b8575a4b759167,
        0x57e6756ba75593754707535275237751207500e74eff74df474cec74be874ae8,
        0x749ea748f0747f97470674615745277443c743547426f7418c740ac73fcf73ef,
        0x473e1c73d4673c7273ba173ad273a057393a73872737ab736e77362573564734,
        0xa6733e97332e73275731be731087305572fa372ef272e4372d9672cea72c4072,
        0xb9872af172a4b729a77290472862727c27272472686725ea7254f724b67241d7,
        0x2386722f07225b721c872135720a47201471f8571ef771e6a71dde71d5371cc9,
        0x71c4071bb871b3171aab71a26719a27191f7189d7181c7179b7171b7169d7161,
        0xf715a271526714aa71430713b67133d712c57124d711d671160710eb71077710,
        0x0370f9070f1e70eac70e3b70dcb70d5b70cec70c7e70c1070ba370b3770acb70,
        0xa60709f67098c70923708ba70852707ea707837071d706b770652705ed705897,
        0x0526704c270460703fe7039c7033b702db7027b7021c701bd7015e70100700a3,
        0x700466ffe96ff8d6ff316fed66fe7b6fe216fdc76fd6e6fd156fcbc6fc646fc0,
        0xd6fbb56fb5f6fb086fab26fa5d6fa076f9b36f95e6f90a6f8b76f8636f8106f7,
        0xbe6f76c6f71a6f6c96f6786f6276f5d76f5876f5386f4e86f4996f44b6f3fd6f,
        0x3af6f3626f3146f2c86f27b6f22f6f1e36f1986f14c6f1026f0b76f06d6f0236,
        0xefd96ef906ef476eefe6eeb66ee6e6ee266eddf6ed976ed506ed0a6ecc36ec7d,
        0x6ec376ebf26ebad6eb686eb236eadf6ea9a6ea576ea136e9d06e98c6e94a6e90,
        0x76e8c56e8836e8416e7ff6e7be6e77d6e73c6e6fb6e6bb6e67b6e63b6e5fb6e5,
        0xbc6e57d6e53e6e4ff6e4c16e4836e4456e4076e3c96e38c6e34f6e3126e2d56e,
        0x2996e25d6e2216e1e56e1a96e16e6e1336e0f86e0bd6e0836e0486e00e6dfd46,
        0xdf9b6df616df286deef6deb66de7d6de446de0c6ddd46dd9c6dd646dd2d6dcf5,
        0x6dcbe6dc876dc506dc1a6dbe36dbad6db776db416db0b6dad66daa06da6b6da3,
        0x66da016d9cd6d9986d9646d9306d8fc6d8c86d8946d8616d82d6d7fa6d7c76d7,
        0x946d7626d72f6d6fd6d6cb6d6996d6676d6356d6046d5d26d5a16d5706d53f6d,
        0x50e6d4de6d4ad6d47d6d44d6d41d6d3ed6d3bd6d38e6d35e6d32f6d3006d2d16,
        0xd2a26d2746d2456d2176d1e86d1ba6d18c6d15f6d1316d1036d0d66d0a96d07b,
        0x6d04e6d0226cff56cfc86cf9c6cf706cf436cf176ceeb6cec06ce946ce686ce3,
        0xd6ce126cde76cdbc6cd916cd666cd3b6cd116cce66ccbc6cc926cc686cc3e6cc,
        0x146cbeb6cbc16cb986cb6e6cb456cb1c6caf36caca6caa26ca796ca516ca286c,
        0xa006c9d86c9b06c9886c9606c9396c9116c8ea6c8c36c89b6c8746c84d6c8266,
        0xc8006c7d96c7b36c78c6c7666c7406c7196c6f46c6ce6c6a86c6826c65d6c637,
        0x6c6126c5ed6c5c76c5a26c57e6c5596c5346c50f6c4eb6c4c66c4a26c47e6c45,
        0xa6c4366c4126c3ee6c3ca6c3a76c3836c3606c33d6c3196c2f66c2d36c2b06c2,
        0x8d6c26b6c2486c2266c2036c1e16c1bf6c19c6c17a6c1586c1376c1156c0f36c,
        0x0d16c0b06c08f6c06d6c04c6c02b6c00a6bfe96bfc86bfa76bf876bf666bf456,
        0xbf256bf056bee56bec46bea46be846be646be456be256be056bde66bdc66bda7,
        0x6bd886bd686bd496bd2a6bd0b6bced6bcce6bcaf6bc916bc726bc546bc356bc1,
        0x76bbf96bbdb6bbbd6bb9f6bb816bb636bb456bb286bb0a6baed6bacf6bab26ba,
        0x956ba786ba5b6ba3e6ba216ba046b9e76b9cb6b9ae6b9926b9756b9596b93d6b,
        0x9206b9046b8e86b8cc6b8b06b8956b8796b85d6b8426b8266b80b6b7ef6b7d46,
        0xb7b96b79e6b7836b7686b74d6b7326b7176b6fd6b6e26b6c76b6ad6b6936b678,
        0x6b65e6b6446b62a6b6106b5f66b5dc6b5c26b5a86b58f6b5756b55b6b5426b52,
        0x96b50f6b4f66b4dd6b4c46b4ab6b4926b4796b4606b4476b42f6b4166b3fd6b3,
        0xe56b3cd6b3b46b39c6b3846b36c6b3546b33c6b3246b30c6b2f46b2dc6b2c56b,
        0x2ad6b2956b27e6b2676b24f6b2386b2216b20a6b1f36b1dc6b1c56b1ae6b1976,
        0xb1806b16a6b1536b13c6b1266b10f6b0f96b0e36b0cd6b0b66b0a06b08a6b074,
        0x6b05f6b0496b0336b01d6b0086aff26afdc6afc76afb26af9c6af876af726af5,
        0xd6af486af336af1e6af096aef46aedf6aeca6aeb66aea16ae8d6ae786ae646ae,
        0x4f6ae3b6ae276ae136adff6adeb6add76adc36adaf6ad9b6ad876ad746ad606a,
        0xd4d6ad396ad266ad126acff6acec6acd96acc56acb26ac9f6ac8c6ac7a6ac676,
        0xac546ac416ac2f6ac1c6ac096abf76abe56abd26abc06abae6ab9b6ab896ab77,
        0x6ab656ab536ab416ab306ab1e6ab0c6aafa6aae96aad76aac66aab46aaa36aa9,
        0x26aa806aa6f6aa5e6aa4d6aa3c6aa2b6aa1a6aa096a9f86a9e86a9d76a9c66a9,
        0xb66a9a56a9956a9846a9746a9646a9546a9436a9336a9236a9136a9036a8f36a,
        0x8e36a8d46a8c46a8b46a8a56a8956a8866a8766a8676a8576a8486a8396a82a6,
        0xa81b6a80c6a7fd6a7ee6a7df6a7d06a7c16a7b26a7a46a7956a7866a7786a769,
        0x6a75b6a74d6a73e6a7306a7226a7146a7066a6f86a6ea6a6dc6a6ce6a6c06a6b,
        0x36a6a56a6976a68a6a67c6a66f6a6616a6546a6476a6396a62c6a61f6a6126a6,
        0x056a5f86a5eb6a5de6a5d16a5c46a5b86a5ab6a59e6a5926a5856a5796a56d6a,
        0x5606a5546a5486a53c6a52f6a5236a5176a50b6a5006a4f46a4e86a4dc6a4d06,
        0xa4c56a4b96a4ae6a4a26a4976a48c6a4806a4756a46a6a45f6a4546a4486a43d,
        0x6a4336a4286a41d6a4126a4076a3fd6a3f26a3e86a3dd6a3d36a3c86a3be6a3b,
        0x46a3a96a39f6a3956a38b6a3816a3776a36d6a3636a3596a3506a3466a33c6a3,
        0x336a3296a3206a3166a30d6a3046a2fa6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b26a2a96a2a16a2986a28f6a2876a27e6a2766a26e6a2656a25d6a2556,
        0xa24c6a2446a23c6a2346a22c6a2246a21d6a2156a20d6a2056a1fe6a1f66a1ef,
        0x6a1e76a1e06a1d86a1d16a1ca6a1c36a1bb6a1b46a1ad6a1a66a19f6a1996a19,
        0x26a18b6a1846a17e6a1776a1706a16a6a1646a15d6a1576a1516a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1216a11b6a1156a10f6a10a6a1046a0ff6a0f96a,
        0x0f46a0ef6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bd6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a16a09d6a0996a0956a0906a08c6a0886a0846a080,
        0x6a07c6a0796a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0566a05,
        0x26a04f6a04c6a0496a0466a0436a0416a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0156a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 202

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
        checkHeight grid (reachTick 136 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 202 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 202 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 202 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 202 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 202 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 202 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P202
