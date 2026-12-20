import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3e27a3897a2f67a22c7a1317a00c79eb979d4779bb779a0d7984e7968,
        0x1794a8792c4790da78eef78d0178b1478929787407855d7837f781a577fd177e,
        0x0477c3e77a7e778c67771377568773c5772297709376f0476d7b76bfa76a7f76,
        0x90a7679b76632764d0763727621c760ca75f7d75e3675cf475bb675a7e7594a7,
        0x581b756f0755ca754a87538a752707515a7504874f3974e2f74d2874c2474b24,
        0x74a267492d748367474274652745647447974391742ac741c9740e97400c73f3,
        0x173e5873d8273caf73bdd73b0e73a4173976738ad737e773722736607359f734,
        0xe07342373368732af731f8731427308e72fdc72f2b72e7c72dcf72d2372c7872,
        0xbcf72b2872a82729de7293b72899727f97275a726bc7262072585724eb724527,
        0x23bb7232572290721fc72169720d87204771fb871f2a71e9c71e1071d8571cfb,
        0x71c7271bea71b6371add71a57719d371950718cd7184c717cb7174b716cc7164,
        0xe715d171554714d97145e713e47136b712f27127b712047118e71118710a3710,
        0x3070fbc70f4a70ed870e6770df670d8770d1770ca970c3b70bce70b6170af670,
        0xa8a70a20709b67094c708e37087b70813707ac70746706e07067a70615705b17,
        0x054d704ea7048770425703c47036370302702a270242701e37018470126700c9,
        0x7006b7000f6ffb26ff576fefb6fea06fe466fdec6fd936fd396fce16fc896fc3,
        0x16fbd96fb826fb2c6fad66fa806fa2b6f9d66f9816f92d6f8d96f8866f8336f7,
        0xe06f78e6f73c6f6eb6f69a6f6496f5f96f5a96f5596f50a6f4bb6f46c6f41e6f,
        0x3d06f3826f3356f2e86f29b6f24f6f2036f1b86f16c6f1216f0d76f08c6f0426,
        0xeff96efaf6ef666ef1d6eed56ee8d6ee456edfd6edb66ed6f6ed286ece26ec9b,
        0x6ec556ec106ebca6eb856eb416eafc6eab86ea746ea306e9ed6e9a96e9666e92,
        0x46e8e16e89f6e85d6e81c6e7da6e7996e7586e7176e6d76e6976e6576e6176e5,
        0xd86e5986e5596e51b6e4dc6e49e6e4606e4226e3e46e3a76e36a6e32d6e2f06e,
        0x2b36e2776e23b6e1ff6e1c46e1886e14d6e1126e0d76e09c6e0626e0286dfee6,
        0xdfb46df7a6df416df086decf6de966de5d6de256dded6ddb56dd7d6dd456dd0e,
        0x6dcd76dca06dc696dc326dbfb6dbc56db8f6db596db236daee6dab86da836da4,
        0xe6da196d9e46d9b06d97b6d9476d9136d8df6d8ab6d8786d8446d8116d7de6d7,
        0xab6d7786d7466d7146d6e16d6af6d67d6d64c6d61a6d5e96d5b76d5866d5556d,
        0x5246d4f46d4c36d4936d4636d4336d4036d3d36d3a36d3746d3446d3156d2e66,
        0xd2b76d2896d25a6d22c6d1fd6d1cf6d1a16d1736d1466d1186d0ea6d0bd6d090,
        0x6d0636d0366d0096cfdd6cfb06cf846cf576cf2b6ceff6ced36cea86ce7c6ce5,
        0x16ce256cdfa6cdcf6cda46cd796cd4f6cd246ccfa6cccf6cca56cc7b6cc516cc,
        0x276cbfe6cbd46cbab6cb816cb586cb2f6cb066cadd6cab46ca8c6ca636ca3b6c,
        0xa136c9ea6c9c26c99b6c9736c94b6c9236c8fc6c8d56c8ad6c8866c85f6c8386,
        0xc8126c7eb6c7c46c79e6c7776c7516c72b6c7056c6df6c6b96c6946c66e6c648,
        0x6c6236c5fe6c5d96c5b46c58f6c56a6c5456c5206c4fc6c4d76c4b36c48f6c46,
        0xb6c4466c4236c3ff6c3db6c3b76c3946c3706c34d6c32a6c3076c2e36c2c16c2,
        0x9e6c27b6c2586c2366c2136c1f16c1ce6c1ac6c18a6c1686c1466c1246c1036c,
        0x0e16c0c06c09e6c07d6c05b6c03a6c0196bff86bfd76bfb76bf966bf756bf556,
        0xbf346bf146bef46bed36beb36be936be736be546be346be146bdf56bdd56bdb6,
        0x6bd966bd776bd586bd396bd1a6bcfb6bcdc6bcbe6bc9f6bc806bc626bc436bc2,
        0x56bc076bbe96bbcb6bbad6bb8f6bb716bb536bb366bb186bafb6badd6bac06ba,
        0xa36ba866ba686ba4b6ba2e6ba126b9f56b9d86b9bc6b99f6b9836b9666b94a6b,
        0x92e6b9126b8f56b8d96b8be6b8a26b8866b86a6b84f6b8336b8186b7fc6b7e16,
        0xb7c66b7ab6b78f6b7746b75a6b73f6b7246b7096b6ef6b6d46b6b96b69f6b685,
        0x6b66a6b6506b6366b61c6b6026b5e86b5ce6b5b46b59b6b5816b5686b54e6b53,
        0x56b51b6b5026b4e96b4d06b4b76b49e6b4856b46c6b4536b43a6b4226b4096b3,
        0xf16b3d86b3c06b3a86b38f6b3776b35f6b3476b32f6b3176b2ff6b2e86b2d06b,
        0x2b86b2a16b2896b2726b25a6b2436b22c6b2156b1fe6b1e76b1d06b1b96b1a26,
        0xb18b6b1746b15e6b1476b1316b11a6b1046b0ee6b0d76b0c16b0ab6b0956b07f,
        0x6b0696b0536b03d6b0286b0126affc6afe76afd16afbc6afa66af916af7c6af6,
        0x76af526af3d6af286af136aefe6aee96aed46aec06aeab6ae976ae826ae6e6ae,
        0x596ae456ae316ae1d6ae086adf46ade06adcc6adb96ada56ad916ad7d6ad6a6a,
        0xd566ad436ad2f6ad1c6ad086acf56ace26accf6acbc6aca96ac966ac836ac706,
        0xac5d6ac4a6ac386ac256ac126ac006abed6abdb6abc96abb66aba46ab926ab80,
        0x6ab6e6ab5c6ab4a6ab386ab266ab156ab036aaf16aae06aace6aabd6aaab6aa9,
        0xa6aa896aa786aa666aa556aa446aa336aa226aa116aa016a9f06a9df6a9ce6a9,
        0xbe6a9ad6a99d6a98c6a97c6a96c6a95b6a94b6a93b6a92b6a91b6a90b6a8fb6a,
        0x8eb6a8db6a8cc6a8bc6a8ac6a89d6a88d6a87e6a86e6a85f6a8506a8406a8316,
        0xa8226a8136a8046a7f56a7e66a7d76a7c86a7b96a7ab6a79c6a78e6a77f6a770,
        0x6a7626a7546a7456a7376a7296a71b6a70d6a6ff6a6f16a6e36a6d56a6c76a6b,
        0x96a6ac6a69e6a6906a6836a6756a6686a65a6a64d6a6406a6336a6256a6186a6,
        0x0b6a5fe6a5f16a5e46a5d76a5cb6a5be6a5b16a5a56a5986a58c6a57f6a5736a,
        0x5666a55a6a54e6a5426a5356a5296a51d6a5116a5056a4fa6a4ee6a4e26a4d66,
        0xa4cb6a4bf6a4b36a4a86a49c6a4916a4866a47a6a46f6a4646a4596a44e6a443,
        0x6a4386a42d6a4226a4176a40d6a4026a3f76a3ed6a3e26a3d86a3cd6a3c36a3b,
        0x96a3ae6a3a46a39a6a3906a3866a37c6a3726a3686a35e6a3546a34b6a3416a3,
        0x376a32e6a3246a31b6a3126a3086a2ff6a2f66a2ec6a2e36a2da6a2d16a2c86a,
        0x2bf6a2b76a2ae6a2a56a29c6a2946a28b6a2836a27a6a2726a2696a2616a2596,
        0xa2506a2486a2406a2386a2306a2286a2206a2196a2116a2096a2016a1fa6a1f2,
        0x6a1eb6a1e36a1dc6a1d56a1cd6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a19,
        0x56a18e6a1886a1816a17a6a1746a16d6a1676a1606a15a6a1546a14d6a1476a1,
        0x416a13b6a1356a12f6a1296a1236a11e6a1186a1126a10d6a1076a1026a0fc6a,
        0x0f76a0f16a0ec6a0e76a0e26a0dd6a0d76a0d26a0ce6a0c96a0c46a0bf6a0ba6,
        0xa0b66a0b16a0ad6a0a86a0a46a09f6a09b6a0976a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0776a0736a06f6a06c6a0686a0656a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0356a0326a0,
        0x306a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3f17a3b57a33f7a2907a1ae7a09d79f6179dfe79c7d79adf7992a797647959,
        0x1793b2791cc78fe178df478c0778a1b788317864b7846a7828f780b877ee777d,
        0x1e77b5b7799f777ea7763b77494772f47715b76fc976e3e76cb876b3a769c276,
        0x851766e57657f7641f762c5761717602275ed875d9375c5475b19759e3758b17,
        0x57847565c7553875418752fc751e4750d074fc074eb374daa74ca574ba374aa4,
        0x749a9748b0747bb746c9745da744ee744047431e7423a741597407a73f9e73ec,
        0x473ded73d1873c4573b7573aa7739db739117384a73784736c0735ff7353f734,
        0x81733c57330b732537319c730e87303472f8372ed372e2572d7872ccd72c2472,
        0xb7b72ad572a307298c728e972849727a97270b7266e725d2725377249e724067,
        0x2370722da72246721b2721207208f71fff71f7171ee371e5671dca71d4071cb6,
        0x71c2e71ba671b1f71a9a71a15719917190e7188c7180b7178b7170b7168d7160,
        0xf71592715167149b71421713a77132e712b67123f711c871153710de7106970f,
        0xf670f8370f1170e9f70e2e70dbe70d4f70ce070c7270c0470b9870b2b70ac070,
        0xa55709ea7098170918708af70847707e07077970713706ad70648705e37057f7,
        0x051c704b970456703f47039370332702d27027270213701b470155700f77009a,
        0x7003d6ffe06ff846ff296fece6fe736fe196fdbf6fd666fd0d6fcb56fc5d6fc0,
        0x56fbae6fb576fb016faab6fa556fa006f9ab6f9576f9036f8b06f85c6f80a6f7,
        0xb76f7656f7146f6c26f6716f6216f5d16f5816f5316f4e26f4936f4456f3f76f,
        0x3a96f35c6f30e6f2c26f2756f2296f1dd6f1926f1476f0fc6f0b26f0676f01d6,
        0xefd46ef8b6ef426eef96eeb16ee696ee216edd96ed926ed4b6ed056ecbe6ec78,
        0x6ec336ebed6eba86eb636eb1e6eada6ea966ea526ea0e6e9cb6e9886e9456e90,
        0x36e8c06e87e6e83c6e7fb6e7ba6e7796e7386e6f76e6b76e6776e6376e5f76e5,
        0xb86e5796e53a6e4fb6e4bd6e47f6e4416e4036e3c66e3886e34b6e30e6e2d26e,
        0x2956e2596e21d6e1e16e1a66e16a6e12f6e0f46e0ba6e07f6e0456e00b6dfd16,
        0xdf976df5e6df246deeb6deb26de7a6de416de096ddd16dd996dd616dd2a6dcf2,
        0x6dcbb6dc846dc4d6dc176dbe06dbaa6db746db3e6db086dad36da9d6da686da3,
        0x36d9fe6d9ca6d9956d9616d92d6d8f96d8c56d8916d85e6d82b6d7f86d7c56d7,
        0x926d75f6d72d6d6fa6d6c86d6966d6646d6336d6016d5d06d59f6d56e6d53d6d,
        0x50c6d4db6d4ab6d47b6d44b6d41b6d3eb6d3bb6d38b6d35c6d32d6d2fe6d2cf6,
        0xd2a06d2716d2436d2146d1e66d1b86d18a6d15c6d12f6d1016d0d46d0a76d079,
        0x6d04c6d0206cff36cfc66cf9a6cf6e6cf416cf156cee96cebe6ce926ce666ce3,
        0xb6ce106cde56cdba6cd8f6cd646cd396cd0f6cce46ccba6cc906cc666cc3c6cc,
        0x126cbe96cbbf6cb966cb6d6cb436cb1a6caf26cac96caa06ca776ca4f6ca276c,
        0x9ff6c9d66c9ae6c9876c95f6c9376c9106c8e86c8c16c89a6c8736c84c6c8256,
        0xc7fe6c7d86c7b16c78b6c7646c73e6c7186c6f26c6cc6c6a66c6816c65b6c636,
        0x6c6106c5eb6c5c66c5a16c57c6c5576c5336c50e6c4ea6c4c56c4a16c47d6c45,
        0x96c4356c4116c3ed6c3c96c3a66c3826c35f6c33b6c3186c2f56c2d26c2af6c2,
        0x8c6c26a6c2476c2246c2026c1e06c1bd6c19b6c1796c1576c1356c1146c0f26c,
        0x0d06c0af6c08d6c06c6c04b6c02a6c0096bfe86bfc76bfa66bf856bf656bf446,
        0xbf246bf046bee36bec36bea36be836be636be446be246be046bde56bdc56bda6,
        0x6bd876bd686bd486bd296bd0a6bcec6bccd6bcae6bc906bc716bc536bc346bc1,
        0x66bbf86bbda6bbbc6bb9e6bb806bb626bb456bb276bb096baec6bacf6bab16ba,
        0x946ba776ba5a6ba3d6ba206ba036b9e76b9ca6b9ad6b9916b9746b9586b93c6b,
        0x9206b9036b8e76b8cb6b8b06b8946b8786b85c6b8416b8256b80a6b7ef6b7d36,
        0xb7b86b79d6b7826b7676b74c6b7316b7166b6fc6b6e16b6c76b6ac6b6926b678,
        0x6b65d6b6436b6296b60f6b5f56b5db6b5c16b5a86b58e6b5746b55b6b5416b52,
        0x86b50f6b4f56b4dc6b4c36b4aa6b4916b4786b45f6b4476b42e6b4156b3fd6b3,
        0xe46b3cc6b3b46b39b6b3836b36b6b3536b33b6b3236b30b6b2f36b2dc6b2c46b,
        0x2ac6b2956b27d6b2666b24f6b2376b2206b2096b1f26b1db6b1c46b1ad6b1966,
        0xb1806b1696b1526b13c6b1256b10f6b0f96b0e26b0cc6b0b66b0a06b08a6b074,
        0x6b05e6b0486b0326b01d6b0076aff26afdc6afc76afb16af9c6af876af716af5,
        0xc6af476af326af1d6af086aef36aedf6aeca6aeb56aea16ae8c6ae786ae636ae,
        0x4f6ae3b6ae276ae126adfe6adea6add66adc26adaf6ad9b6ad876ad736ad606a,
        0xd4c6ad396ad256ad126acff6aceb6acd86acc56acb26ac9f6ac8c6ac796ac666,
        0xac546ac416ac2e6ac1c6ac096abf76abe46abd26abc06abad6ab9b6ab896ab77,
        0x6ab656ab536ab416ab2f6ab1e6ab0c6aafa6aae96aad76aac66aab46aaa36aa9,
        0x16aa806aa6f6aa5e6aa4d6aa3c6aa2b6aa1a6aa096a9f86a9e76a9d76a9c66a9,
        0xb66a9a56a9956a9846a9746a9646a9536a9436a9336a9236a9136a9036a8f36a,
        0x8e36a8d36a8c46a8b46a8a46a8956a8856a8766a8676a8576a8486a8396a8296,
        0xa81a6a80b6a7fc6a7ed6a7de6a7d06a7c16a7b26a7a36a7956a7866a7786a769,
        0x6a75b6a74d6a73e6a7306a7226a7146a7066a6f86a6ea6a6dc6a6ce6a6c06a6b,
        0x26a6a56a6976a6896a67c6a66e6a6616a6546a6466a6396a62c6a61f6a6126a6,
        0x056a5f86a5eb6a5de6a5d16a5c46a5b86a5ab6a59e6a5926a5856a5796a56c6a,
        0x5606a5546a5486a53b6a52f6a5236a5176a50b6a4ff6a4f46a4e86a4dc6a4d06,
        0xa4c56a4b96a4ae6a4a26a4976a48b6a4806a4756a46a6a45f6a4536a4486a43d,
        0x6a4326a4286a41d6a4126a4076a3fd6a3f26a3e76a3dd6a3d36a3c86a3be6a3b,
        0x36a3a96a39f6a3956a38b6a3816a3776a36d6a3636a3596a3506a3466a33c6a3,
        0x336a3296a3206a3166a30d6a3046a2fa6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b26a2a96a2a16a2986a28f6a2876a27e6a2766a26d6a2656a25d6a2556,
        0xa24c6a2446a23c6a2346a22c6a2246a21c6a2156a20d6a2056a1fe6a1f66a1ef,
        0x6a1e76a1e06a1d86a1d16a1ca6a1c26a1bb6a1b46a1ad6a1a66a19f6a1986a19,
        0x26a18b6a1846a17e6a1776a1706a16a6a1646a15d6a1576a1516a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1206a11b6a1156a10f6a10a6a1046a0ff6a0f96a,
        0x0f46a0ef6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bd6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a16a09d6a0996a0956a0906a08c6a0886a0846a080,
        0x6a07c6a0796a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0566a05,
        0x26a04f6a04c6a0496a0466a0436a0416a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 201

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
        checkHeight grid (reachTick 136 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 201 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 201 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 201 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 201 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 201 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 201 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P201
