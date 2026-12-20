import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7e17a7847a6ed7a61d7a5197a3eb7a28e7a11279f7779dc379bf979a2,
        0x37984079653794617926d7907878e8578c9378aa5788bc786d9784fb78323781,
        0x5277f8977dc677c0b77a56778a97770477566773ce7723f770b476f3276db676,
        0xc4076ad17696876804766a776550763fd762b1761697602775eea75db175c7d7,
        0x5b4e75a24758fe757dc756be755a57548f7537d7526f751657505e74f5b74e5b,
        0x74d5e74c6574b6e74a7b7498b7489e747b4746cc745e77450574426743497426,
        0xe74196740c173fee73f1d73e4e73d8273cb873bef73b2973a65739a3738e3738,
        0x2573769736ae735f67353f7348a733d67332573274731c6731197306e72fc472,
        0xf1c72e7572dd072d2c72c8972be872b4872aaa72a0d72971728d77283d727a57,
        0x270e72679725e472551724bf7242e7239e7230f72282721f572169720df72055,
        0x71fcd71f4571ebe71e3971db471d3071cad71c2b71baa71b2a71aab71a2c719a,
        0xf71932718b67183b717c171747716cf71657715df71569714f37147f7140a713,
        0x9771324712b271241711d071160710f1710827101470fa770f3a70ece70e6370,
        0xdf870d8e70d2470cbb70c5370beb70b8470b1d70ab770a51709ec70988709247,
        0x08c17085e707fc7079a70739706d87067870618705b97055a704fc7049f70441,
        0x703e5703887032c702d1702767021c701c2701687010f700b67005e700066ffa,
        0xf6ff586ff016feab6fe556fe006fdab6fd576fd026fcaf6fc5b6fc086fbb66fb,
        0x646fb126fac06fa6f6fa1f6f9ce6f97e6f92f6f8df6f8906f8426f7f46f7a66f,
        0x7586f70b6f6be6f6716f6256f5d96f58e6f5436f4f86f4ad6f4636f4196f3cf6,
        0xf3866f33d6f2f46f2ab6f2636f21b6f1d46f18d6f1466f0ff6f0b96f0726f02d,
        0x6efe76efa26ef5d6ef186eed46ee8f6ee4b6ee086edc46ed816ed3e6ecfc6ecb,
        0x96ec776ec366ebf46ebb36eb726eb316eaf06eab06ea706ea306e9f06e9b16e9,
        0x726e9336e8f46e8b66e8776e8396e7fc6e7be6e7816e7446e7076e6ca6e68e6e,
        0x6526e6166e5da6e59e6e5636e5286e4ed6e4b26e4786e43d6e4036e3c96e3906,
        0xe3566e31d6e2e46e2ab6e2726e23a6e2016e1c96e1916e15a6e1226e0eb6e0b3,
        0x6e07c6e0466e00f6dfd96dfa26df6c6df366df016decb6de966de616de2c6ddf,
        0x76ddc26dd8e6dd5a6dd256dcf26dcbe6dc8a6dc576dc236dbf06dbbd6db8b6db,
        0x586db266daf36dac16da8f6da5d6da2c6d9fa6d9c96d9986d9676d9366d9056d,
        0x8d56d8a46d8746d8446d8146d7e46d7b46d7856d7566d7266d6f76d6c86d69a6,
        0xd66b6d63d6d60e6d5e06d5b26d5846d5566d5296d4fb6d4ce6d4a16d4746d447,
        0x6d41a6d3ed6d3c16d3946d3686d33c6d3106d2e46d2b86d28d6d2616d2366d20,
        0xb6d1df6d1b46d18a6d15f6d1346d10a6d0e06d0b56d08b6d0616d0376d00e6cf,
        0xe46cfbb6cf916cf686cf3f6cf166ceed6cec46ce9c6ce736ce4b6ce236cdfa6c,
        0xdd26cdaa6cd836cd5b6cd336cd0c6cce56ccbd6cc966cc6f6cc486cc216cbfb6,
        0xcbd46cbae6cb876cb616cb3b6cb156caef6cac96caa46ca7e6ca586ca336ca0e,
        0x6c9e96c9c36c99f6c97a6c9556c9306c90c6c8e76c8c36c89f6c87a6c8566c83,
        0x26c80f6c7eb6c7c76c7a46c7806c75d6c73a6c7176c6f36c6d16c6ae6c68b6c6,
        0x686c6466c6236c6016c5df6c5bc6c59a6c5786c5566c5356c5136c4f16c4d06c,
        0x4ae6c48d6c46c6c44a6c4296c4086c3e86c3c76c3a66c3856c3656c3446c3246,
        0xc3046c2e46c2c46c2a46c2846c2646c2446c2246c2056c1e56c1c66c1a76c187,
        0x6c1686c1496c12a6c10b6c0ed6c0ce6c0af6c0916c0726c0546c0366c0176bff,
        0x96bfdb6bfbd6bf9f6bf826bf646bf466bf296bf0b6beee6bed16beb36be966be,
        0x796be5c6be3f6be226be066bde96bdcc6bdb06bd936bd776bd5b6bd3e6bd226b,
        0xd066bcea6bcce6bcb36bc976bc7b6bc5f6bc446bc296bc0d6bbf26bbd76bbbb6,
        0xbba06bb856bb6a6bb506bb356bb1a6baff6bae56baca6bab06ba966ba7b6ba61,
        0x6ba476ba2d6ba136b9f96b9df6b9c66b9ac6b9926b9796b95f6b9466b92d6b91,
        0x36b8fa6b8e16b8c86b8af6b8966b87d6b8646b84c6b8336b81a6b8026b7ea6b7,
        0xd16b7b96b7a16b7886b7706b7586b7406b7296b7116b6f96b6e16b6ca6b6b26b,
        0x69b6b6836b66c6b6556b63d6b6266b60f6b5f86b5e16b5ca6b5b36b59d6b5866,
        0xb56f6b5596b5426b52c6b5156b4ff6b4e96b4d36b4bd6b4a66b4916b47b6b465,
        0x6b44f6b4396b4246b40e6b3f86b3e36b3cd6b3b86b3a36b38e6b3786b3636b34,
        0xe6b3396b3246b3106b2fb6b2e66b2d16b2bd6b2a86b2946b27f6b26b6b2576b2,
        0x426b22e6b21a6b2066b1f26b1de6b1ca6b1b66b1a36b18f6b17b6b1686b1546b,
        0x1416b12d6b11a6b1076b0f46b0e06b0cd6b0ba6b0a76b0946b0816b06f6b05c6,
        0xb0496b0376b0246b0126afff6afed6afda6afc86afb66afa46af926af806af6e,
        0x6af5c6af4a6af386af266af156af036aef16aee06aece6aebd6aeac6ae9a6ae8,
        0x96ae786ae676ae566ae456ae346ae236ae126ae016adf16ade06adcf6adbf6ad,
        0xae6ad9e6ad8d6ad7d6ad6d6ad5d6ad4c6ad3c6ad2c6ad1c6ad0c6acfc6aced6a,
        0xcdd6accd6acbd6acae6ac9e6ac8f6ac7f6ac706ac616ac516ac426ac336ac246,
        0xac156ac066abf76abe86abd96abca6abbc6abad6ab9e6ab906ab816ab736ab65,
        0x6ab566ab486ab3a6ab2b6ab1d6ab0f6ab016aaf36aae56aad86aaca6aabc6aaa,
        0xe6aaa16aa936aa866aa786aa6b6aa5d6aa506aa436aa366aa296aa1b6aa0e6aa,
        0x016a9f56a9e86a9db6a9ce6a9c16a9b56a9a86a99c6a98f6a9836a9766a96a6a,
        0x95e6a9516a9456a9396a92d6a9216a9156a9096a8fd6a8f16a8e66a8da6a8ce6,
        0xa8c36a8b76a8ac6a8a06a8956a88a6a87e6a8736a8686a85d6a8526a8476a83c,
        0x6a8316a8266a81b6a8116a8066a7fb6a7f16a7e66a7dc6a7d16a7c76a7bd6a7b,
        0x36a7a86a79e6a7946a78a6a7806a7766a76c6a7636a7596a74f6a7456a73c6a7,
        0x326a7296a71f6a7166a70d6a7036a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a,
        0x6bb6a6b26a6a96a6a16a6986a68f6a6876a67e6a6766a66e6a6656a65d6a6556,
        0xa64d6a6456a63d6a6356a62d6a6256a61d6a6156a60d6a6066a5fe6a5f76a5ef,
        0x6a5e86a5e06a5d96a5d26a5ca6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x26a58c6a5856a57e6a5786a5716a56b6a5646a55e6a5586a5526a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5226a51c6a5166a5106a50b6a5056a5006a4fa6a,
        0x4f56a4f06a4eb6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96,
        0xa4b56a4b06a4ab6a4a76a4a36a49e6a49a6a4966a4926a48d6a4896a4856a481,
        0x6a47e6a47a6a4766a4726a46f6a46b6a4676a4646a4616a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7f07a7b37a7387a6847a59a7a4807a33b7a1ce7a04279e9a79cdb79b0b7992,
        0xe7974679556793637916f78f7b78d8878b98789ad787c7785e77840c78238780,
        0x6b77ea577ce677b2e7797d777d47763377498773047717776ff176e7276cf976,
        0xb8776a1b768b476754765f9764a5763557620b760c775f8775e4c75d1675be57,
        0x5ab8759907586c7574c756307551975405752f5751e9750e074fdb74eda74ddb,
        0x74ce074be974af474a0274914748287473f746597457674495743b7742db7420,
        0x27412b7405773f8573eb573de773d1c73c5373b8c73ac773a047394373884737,
        0xc67370b736527359a734e47342f7337d732cc7321d7316f730c37301972f7072,
        0xec872e2272d7d72cda72c3872b9872af972a5b729bf729247288a727f17275a7,
        0x26c37262e7259a7250872476723e672356722c87223b721af721247209a72011,
        0x71f8971f0171e7b71df671d7271cef71c6c71beb71b6a71aea71a6b719ed7197,
        0x0718f471878717fe717847170b716927161b715a47152e714b971444713d0713,
        0x5d712eb71279712087119871128710b97104b70fdd70f7070f0470e9870e2d70,
        0xdc370d5970cef70c8770c1f70bb770b5070aea70a8470a1f709ba70956708f27,
        0x088f7082d707cb7076970708706a870648705e97058a7052b704cd7047070413,
        0x703b67035a702ff702a370249701ef701957013b700e37008a700326ffda6ff8,
        0x36ff2d6fed66fe806fe2b6fdd66fd816fd2c6fcd96fc856fc326fbdf6fb8d6fb,
        0x3b6fae96fa986fa476f9f66f9a66f9566f9076f8b86f8696f81b6f7cd6f77f6f,
        0x7316f6e46f6986f64b6f5ff6f5b36f5686f51d6f4d26f4886f43e6f3f46f3aa6,
        0xf3616f3186f2d06f2876f23f6f1f86f1b06f1696f1226f0dc6f0956f04f6f00a,
        0x6efc46ef7f6ef3a6eef66eeb16ee6d6ee2a6ede66eda36ed606ed1d6ecdb6ec9,
        0x86ec566ec156ebd36eb926eb516eb106ead06ea906ea506ea106e9d06e9916e9,
        0x526e9136e8d56e8966e8586e81a6e7dd6e79f6e7626e7256e6e86e6ac6e6706e,
        0x6346e5f86e5bc6e5806e5456e50a6e4cf6e4956e45a6e4206e3e66e3ac6e3736,
        0xe3396e3006e2c76e28e6e2566e21d6e1e56e1ad6e1756e13e6e1066e0cf6e098,
        0x6e0616e02a6dff46dfbd6df876df516df1c6dee66deb16de7b6de466de116ddd,
        0xd6dda86dd746dd406dd0b6dcd86dca46dc706dc3d6dc0a6dbd76dba46db716db,
        0x3f6db0c6dada6daa86da766da456da136d9e26d9b06d97f6d94e6d91d6d8ed6d,
        0x8bc6d88c6d85c6d82c6d7fc6d7cc6d79d6d76d6d73e6d70f6d6e06d6b16d6826,
        0xd6546d6256d5f76d5c96d59b6d56d6d53f6d5126d4e46d4b76d48a6d45d6d430,
        0x6d4036d3d76d3aa6d37e6d3526d3266d2fa6d2ce6d2a26d2776d24b6d2206d1f,
        0x56d1ca6d19f6d1746d14a6d11f6d0f56d0ca6d0a06d0766d04c6d0236cff96cf,
        0xcf6cfa66cf7d6cf546cf2b6cf026ced96ceb06ce886ce5f6ce376ce0f6cde66c,
        0xdbe6cd976cd6f6cd476cd206ccf86ccd16ccaa6cc836cc5c6cc356cc0e6cbe76,
        0xcbc16cb9b6cb746cb4e6cb286cb026cadc6cab66ca916ca6b6ca466ca206c9fb,
        0x6c9d66c9b16c98c6c9676c9436c91e6c8f96c8d56c8b16c88d6c8686c8446c82,
        0x16c7fd6c7d96c7b56c7926c76f6c74b6c7286c7056c6e26c6bf6c69c6c67a6c6,
        0x576c6346c6126c5f06c5cd6c5ab6c5896c5676c5456c5246c5026c4e06c4bf6c,
        0x49e6c47c6c45b6c43a6c4196c3f86c3d76c3b66c3966c3756c3556c3346c3146,
        0xc2f46c2d46c2b46c2946c2746c2546c2346c2156c1f56c1d66c1b66c1976c178,
        0x6c1596c13a6c11b6c0fc6c0dd6c0bf6c0a06c0826c0636c0456c0276c0086bfe,
        0xa6bfcc6bfae6bf906bf736bf556bf376bf1a6befd6bedf6bec26bea56be886be,
        0x6b6be4e6be316be146bdf76bddb6bdbe6bda16bd856bd696bd4d6bd306bd146b,
        0xcf86bcdc6bcc06bca56bc896bc6d6bc526bc366bc1b6bbff6bbe46bbc96bbae6,
        0xbb936bb786bb5d6bb426bb276bb0d6baf26bad86babd6baa36ba896ba6e6ba54,
        0x6ba3a6ba206ba066b9ec6b9d26b9b96b99f6b9866b96c6b9536b9396b9206b90,
        0x76b8ed6b8d46b8bb6b8a26b88a6b8716b8586b83f6b8276b80e6b7f66b7dd6b7,
        0xc56b7ad6b7956b77c6b7646b74c6b7346b71d6b7056b6ed6b6d56b6be6b6a66b,
        0x68f6b6776b6606b6496b6326b61b6b6046b5ed6b5d66b5bf6b5a86b5916b57b6,
        0xb5646b54d6b5376b5216b50a6b4f46b4de6b4c86b4b26b49b6b4866b4706b45a,
        0x6b4446b42e6b4196b4036b3ee6b3d86b3c36b3ad6b3986b3836b36e6b3596b34,
        0x46b32f6b31a6b3056b2f06b2dc6b2c76b2b26b29e6b2896b2756b2616b24c6b2,
        0x386b2246b2106b1fc6b1e86b1d46b1c06b1ad6b1996b1856b1726b15e6b14a6b,
        0x1376b1246b1106b0fd6b0ea6b0d76b0c46b0b16b09e6b08b6b0786b0656b0536,
        0xb0406b02d6b01b6b0086aff66afe46afd16afbf6afad6af9b6af896af776af65,
        0x6af536af416af2f6af1d6af0c6aefa6aee96aed76aec66aeb46aea36ae926ae8,
        0x06ae6f6ae5e6ae4d6ae3c6ae2b6ae1a6ae0a6adf96ade86add86adc76adb66ad,
        0xa66ad966ad856ad756ad656ad546ad446ad346ad246ad146ad046acf46ace56a,
        0xcd56acc56acb66aca66ac976ac876ac786ac686ac596ac4a6ac3b6ac2b6ac1c6,
        0xac0d6abfe6abef6abe16abd26abc36abb46aba66ab976ab896ab7a6ab6c6ab5d,
        0x6ab4f6ab416ab336ab246ab166ab086aafa6aaec6aadf6aad16aac36aab56aaa,
        0x86aa9a6aa8c6aa7f6aa716aa646aa576aa496aa3c6aa2f6aa226aa156aa086a9,
        0xfb6a9ee6a9e16a9d46a9c86a9bb6a9ae6a9a26a9956a9896a97c6a9706a9646a,
        0x9576a94b6a93f6a9336a9276a91b6a90f6a9036a8f76a8ec6a8e06a8d46a8c96,
        0xa8bd6a8b26a8a66a89b6a88f6a8846a8796a86e6a8636a8576a84c6a8416a837,
        0x6a82c6a8216a8166a80b6a8016a7f66a7ec6a7e16a7d76a7cc6a7c26a7b86a7a,
        0xd6a7a36a7996a78f6a7856a77b6a7716a7676a75e6a7546a74a6a7416a7376a7,
        0x2d6a7246a71b6a7116a7086a6ff6a6f56a6ec6a6e36a6da6a6d16a6c86a6bf6a,
        0x6b76a6ae6a6a56a69c6a6946a68b6a6836a67a6a6726a66a6a6616a6596a6516,
        0xa6496a6416a6396a6316a6296a6216a6196a6116a60a6a6026a5fa6a5f36a5eb,
        0x6a5e46a5dd6a5d56a5ce6a5c76a5c06a5b96a5b26a5ab6a5a46a59d6a5966a58,
        0xf6a5886a5826a57b6a5756a56e6a5686a5616a55b6a5556a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f26a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bc6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a48f6a48b6a4876a4836a47f,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45c6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 202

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
        checkHeight grid (reachTick 137 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 202 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 202 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 202 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 202 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 202 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 202 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P202
