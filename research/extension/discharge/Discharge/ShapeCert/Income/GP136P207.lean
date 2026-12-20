import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbc07bb017b9ce7b8337b6417b40f7b19d7af0a7ac5a7a9987a6cd7a40,
        0x47a13d79e7c79bc57991c7967f793f37917478f0478ca478a5478811785dc783,
        0xb67819e77f9277d9377b9f779b8777dd7760d774477728c770d876f3076d9076,
        0xbf976a6a768e376764765ec7647c76313761b07605375efd75dad75c6375b1e7,
        0x59df758a5757707564075515753ef752cd751af7509674f8174e7074d6374c59,
        0x74b5474a5274953748587475f7466b745797448b7439f742b6741d1740ee7400,
        0xd73f2f73e5473d7c73ca673bd273b0173a32739657389a737d27370b73647735,
        0x85734c5734077334a73290731d7731207306b72fb872f0672e5672da872cfb72,
        0xc5072ba672afe72a57729b27290e7286c727cb7272b7268d725f072555724ba7,
        0x24217238a722f37225e721c972136720a47201471f8471ef571e6871ddb71d50,
        0x71cc671c3c71bb471b2d71aa671a217199c71919718967181571794717147169,
        0x571617715997151d714a171426713ac71333712ba71243711cc71156710e0710,
        0x6b70ff770f8470f1270ea070e2f70dbe70d4e70cdf70c7170c0370b9670b2970,
        0xabd70a52709e87097e70914708ab70843707dc707757070e706a870643705de7,
        0x057a70516704b370450703ee7038d7032c702cb7026b7020b701ac7014e700f0,
        0x70092700356ffd86ff7c6ff216fec56fe6b6fe106fdb66fd5d6fd046fcab6fc5,
        0x36fbfb6fba46fb4d6faf76faa16fa4b6f9f66f9a16f94d6f8f96f8a56f8526f7,
        0xff6f7ac6f75a6f7096f6b76f6666f6166f5c56f5756f5266f4d76f4886f4396f,
        0x3eb6f39d6f3506f3036f2b66f2696f21d6f1d16f1866f13b6f0f06f0a56f05b6,
        0xf0116efc76ef7e6ef356eeec6eea46ee5c6ee146edcd6ed856ed3e6ecf86ecb1,
        0x6ec6b6ec266ebe06eb9b6eb566eb116eacd6ea896ea456ea016e9be6e97b6e93,
        0x86e8f56e8b36e8716e82f6e7ed6e7ac6e76b6e72a6e6ea6e6a96e6696e6296e5,
        0xea6e5aa6e56b6e52c6e4ee6e4af6e4716e4336e3f56e3b86e37b6e33d6e3016e,
        0x2c46e2886e24b6e20f6e1d46e1986e15d6e1226e0e76e0ac6e0716e0376dffd6,
        0xdfc36df896df506df176dede6dea56de6c6de336ddfb6ddc36dd8b6dd536dd1c,
        0x6dce46dcad6dc766dc3f6dc096dbd26db9c6db666db306dafb6dac56da906da5,
        0xa6da256d9f16d9bc6d9886d9536d91f6d8eb6d8b76d8846d8506d81d6d7ea6d7,
        0xb76d7846d7516d71f6d6ed6d6bb6d6896d6576d6256d5f46d5c26d5916d5606d,
        0x52f6d4fe6d4ce6d49d6d46d6d43d6d40d6d3dd6d3ad6d37e6d34f6d31f6d2f06,
        0xd2c16d2936d2646d2356d2076d1d96d1ab6d17d6d14f6d1216d0f46d0c66d099,
        0x6d06c6d03f6d0126cfe66cfb96cf8d6cf606cf346cf086cedc6ceb06ce856ce5,
        0x96ce2e6ce036cdd86cdad6cd826cd576cd2c6cd026ccd76ccad6cc836cc596cc,
        0x2f6cc056cbdc6cbb26cb896cb606cb376cb0e6cae56cabc6ca936ca6b6ca426c,
        0xa1a6c9f26c9ca6c9a26c97a6c9526c92a6c9036c8dc6c8b46c88d6c8666c83f6,
        0xc8186c7f26c7cb6c7a46c77e6c7586c7326c70c6c6e66c6c06c69a6c6746c64f,
        0x6c6296c6046c5df6c5ba6c5956c5706c54b6c5266c5026c4dd6c4b96c4956c47,
        0x06c44c6c4286c4046c3e16c3bd6c3996c3766c3536c32f6c30c6c2e96c2c66c2,
        0xa36c2806c25e6c23b6c2186c1f66c1d46c1b26c18f6c16d6c14b6c12a6c1086c,
        0x0e66c0c56c0a36c0826c0606c03f6c01e6bffd6bfdc6bfbb6bf9b6bf7a6bf596,
        0xbf396bf196bef86bed86beb86be986be786be586be386be196bdf96bdd96bdba,
        0x6bd9b6bd7b6bd5c6bd3d6bd1e6bcff6bce06bcc26bca36bc846bc666bc486bc2,
        0x96bc0b6bbed6bbcf6bbb16bb936bb756bb576bb3a6bb1c6baff6bae16bac46ba,
        0xa66ba896ba6c6ba4f6ba326ba156b9f96b9dc6b9bf6b9a36b9866b96a6b94d6b,
        0x9316b9156b8f96b8dd6b8c16b8a56b8896b86e6b8526b8366b81b6b8006b7e46,
        0xb7c96b7ae6b7936b7786b75d6b7426b7276b70c6b6f26b6d76b6bd6b6a26b688,
        0x6b66d6b6536b6396b61f6b6056b5eb6b5d16b5b76b59e6b5846b56a6b5516b53,
        0x86b51e6b5056b4ec6b4d26b4b96b4a06b4876b46f6b4566b43d6b4246b40c6b3,
        0xf36b3db6b3c26b3aa6b3926b37a6b3626b3496b3326b31a6b3026b2ea6b2d26b,
        0x2bb6b2a36b28c6b2746b25d6b2456b22e6b2176b2006b1e96b1d26b1bb6b1a46,
        0xb18d6b1776b1606b1496b1336b11c6b1066b0f06b0d96b0c36b0ad6b0976b081,
        0x6b06b6b0556b03f6b02a6b0146affe6afe96afd36afbe6afa86af936af7e6af6,
        0x96af546af3f6af2a6af156af006aeeb6aed66aec16aead6ae986ae846ae6f6ae,
        0x5b6ae476ae326ae1e6ae0a6adf66ade26adce6adba6ada66ad936ad7f6ad6b6a,
        0xd586ad446ad316ad1d6ad0a6acf76ace36acd06acbd6acaa6ac976ac846ac716,
        0xac5e6ac4c6ac396ac266ac146ac016abef6abdc6abca6abb86aba66ab936ab81,
        0x6ab6f6ab5d6ab4b6ab3a6ab286ab166ab046aaf36aae16aad06aabe6aaad6aa9,
        0xb6aa8a6aa796aa686aa566aa456aa346aa236aa136aa026a9f16a9e06a9d06a9,
        0xbf6a9ae6a99e6a98d6a97d6a96d6a95c6a94c6a93c6a92c6a91c6a90c6a8fc6a,
        0x8ec6a8dc6a8cd6a8bd6a8ad6a89e6a88e6a87f6a86f6a8606a8506a8416a8326,
        0xa8236a8146a8056a7f66a7e76a7d86a7c96a7ba6a7ac6a79d6a78e6a7806a771,
        0x6a7636a7556a7466a7386a72a6a71c6a70d6a6ff6a6f16a6e36a6d66a6c86a6b,
        0xa6a6ac6a69f6a6916a6836a6766a6686a65b6a64e6a6406a6336a6266a6196a6,
        0x0c6a5ff6a5f26a5e56a5d86a5cb6a5bf6a5b26a5a56a5996a58c6a5806a5736a,
        0x5676a55b6a54e6a5426a5366a52a6a51e6a5126a5066a4fa6a4ee6a4e26a4d76,
        0xa4cb6a4bf6a4b46a4a86a49d6a4926a4866a47b6a4706a4656a4596a44e6a443,
        0x6a4386a42d6a4236a4186a40d6a4026a3f86a3ed6a3e36a3d86a3ce6a3c36a3b,
        0x96a3af6a3a56a39a6a3906a3866a37c6a3726a3686a35f6a3556a34b6a3416a3,
        0x386a32e6a3256a31b6a3126a3096a2ff6a2f66a2ed6a2e46a2db6a2d26a2c96a,
        0x2c06a2b76a2ae6a2a56a29d6a2946a28b6a2836a27a6a2726a26a6a2616a2596,
        0xa2516a2496a2406a2386a2306a2296a2216a2196a2116a2096a2026a1fa6a1f2,
        0x6a1eb6a1e46a1dc6a1d56a1ce6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a19,
        0x56a18e6a1886a1816a17a6a1746a16d6a1676a1606a15a6a1546a14e6a1476a1,
        0x416a13b6a1356a12f6a1296a1246a11e6a1186a1126a10d6a1076a1026a0fc6a,
        0x0f76a0f16a0ec6a0e76a0e26a0dd6a0d86a0d36a0ce6a0c96a0c46a0bf6a0ba6,
        0xa0b66a0b16a0ad6a0a86a0a46a09f6a09b6a0976a0936a08e6a08a6a0866a082,
        0x6a07e6a07b6a0776a0736a06f6a06c6a0686a0656a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0356a0326a0,
        0x306a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbe07bb607ba667b8fe7b7367b5237b2d07b04c7adaa7aaf17a82a7a5607a29,
        0x979fd579d1979a69797c779533792ae7903678dce78b767892d786f2784c4782,
        0xa57809477e8e77c9677aa8778c7776f27752777366771af7700176e5d76cc276,
        0xb2f769a576821766a676532763c67625f7610075fa775e5475d0675bbf75a7d7,
        0x594075809756d7755aa754817535d7523d751227500b74ef874de874cdd74bd6,
        0x74ad2749d1748d4747db746e4745f174501744147432a742437415e7407d73f9,
        0xe73ec173de873d1073c3b73b6973a99739cb738ff738367376e736a9735e6735,
        0x2573465733a8732ec732337317b730c57301172f5e72eae72dfe72d5172ca572,
        0xbfa72b5172aaa72a0472960728bd7281b7277b726dc7263e725a2725077246e7,
        0x23d57233e722a87221372180720ed7205c71fcc71f3c71eae71e2171d9671d0b,
        0x71c8171bf871b7071ae971a63719de7195a718d771855717d471754716d47165,
        0x6715d87155b714df71463713e97136f712f67127e71207711907111b710a6710,
        0x3170fbe70f4b70ed970e6770df670d8670d1770ca870c3a70bcc70b5f70af370,
        0xa8870a1d709b370949708e0708777080f707a870741706db7067570610705ac7,
        0x0548704e4704817041f703bd7035c702fb7029b7023b701dc7017d7011f700c1,
        0x70064700076ffaa6ff4e6fef36fe986fe3d6fde36fd8a6fd306fcd86fc7f6fc2,
        0x76fbd06fb796fb226facc6fa766fa216f9cb6f9776f9236f8cf6f87b6f8286f7,
        0xd66f7836f7316f6e06f68f6f63e6f5ed6f59d6f54e6f4fe6f4af6f4606f4126f,
        0x3c46f3766f3296f2dc6f28f6f2436f1f76f1ab6f1606f1156f0ca6f0806f0366,
        0xefec6efa36ef5a6ef116eec86ee806ee386edf06eda96ed626ed1b6ecd56ec8e,
        0x6ec486ec036ebbd6eb786eb336eaef6eaab6ea676ea236e9df6e99c6e9596e91,
        0x66e8d46e8926e8506e80e6e7cd6e78c6e74b6e70a6e6c96e6896e6496e60a6e5,
        0xca6e58b6e54c6e50d6e4cf6e4906e4526e4146e3d76e3996e35c6e31f6e2e26e,
        0x2a66e2696e22d6e1f16e1b66e17a6e13f6e1046e0c96e08f6e0546e01a6dfe06,
        0xdfa66df6d6df336defa6dec16de886de506de176dddf6dda76dd6f6dd386dd00,
        0x6dcc96dc926dc5b6dc246dbee6dbb76db816db4b6db156dae06daaa6da756da4,
        0x06da0b6d9d66d9a26d96d6d9396d9056d8d16d89d6d86a6d8376d8036d7d06d7,
        0x9d6d76b6d7386d7066d6d46d6a26d6706d63e6d60c6d5db6d5aa6d5786d5486d,
        0x5176d4e66d4b66d4856d4556d4256d3f56d3c56d3966d3666d3376d3086d2d96,
        0xd2aa6d27b6d24d6d21e6d1f06d1c26d1946d1666d1386d10b6d0dd6d0b06d083,
        0x6d0566d0296cffc6cfcf6cfa36cf766cf4a6cf1e6cef26cec66ce9b6ce6f6ce4,
        0x46ce186cded6cdc26cd976cd6c6cd426cd176cced6ccc26cc986cc6e6cc446cc,
        0x1a6cbf16cbc76cb9e6cb746cb4b6cb226caf96cad06caa86ca7f6ca566ca2e6c,
        0xa066c9de6c9b66c98e6c9666c93e6c9176c8ef6c8c86c8a16c87a6c8536c82c6,
        0xc8056c7de6c7b86c7916c76b6c7456c71f6c6f96c6d36c6ad6c6876c6626c63c,
        0x6c6176c5f16c5cc6c5a76c5826c55d6c5396c5146c4f06c4cb6c4a76c4826c45,
        0xe6c43a6c4166c3f36c3cf6c3ab6c3886c3646c3416c31e6c2fb6c2d76c2b56c2,
        0x926c26f6c24c6c22a6c2076c1e56c1c36c1a06c17e6c15c6c13a6c1196c0f76c,
        0x0d56c0b46c0926c0716c0506c02f6c00e6bfed6bfcc6bfab6bf8a6bf6a6bf496,
        0xbf296bf086bee86bec86bea86be886be686be486be286be096bde96bdca6bdaa,
        0x6bd8b6bd6c6bd4d6bd2e6bd0f6bcf06bcd16bcb26bc946bc756bc576bc386bc1,
        0xa6bbfc6bbde6bbc06bba26bb846bb666bb486bb2b6bb0d6baf06bad26bab56ba,
        0x986ba7b6ba5e6ba416ba246ba076b9ea6b9cd6b9b16b9946b9786b95c6b93f6b,
        0x9236b9076b8eb6b8cf6b8b36b8976b87b6b8606b8446b8296b80d6b7f26b7d76,
        0xb7bb6b7a06b7856b76a6b74f6b7346b71a6b6ff6b6e46b6ca6b6af6b6956b67b,
        0x6b6606b6466b62c6b6126b5f86b5de6b5c46b5ab6b5916b5776b55e6b5446b52,
        0xb6b5116b4f86b4df6b4c66b4ad6b4946b47b6b4626b4496b4316b4186b4006b3,
        0xe76b3cf6b3b66b39e6b3866b36e6b3566b33d6b3266b30e6b2f66b2de6b2c66b,
        0x2af6b2976b2806b2686b2516b23a6b2236b20b6b1f46b1dd6b1c66b1b06b1996,
        0xb1826b16b6b1556b13e6b1286b1116b0fb6b0e56b0ce6b0b86b0a26b08c6b076,
        0x6b0606b04a6b0346b01f6b0096aff46afde6afc96afb36af9e6af896af736af5,
        0xe6af496af346af1f6af0a6aef56aee16aecc6aeb76aea36ae8e6ae7a6ae656ae,
        0x516ae3d6ae286ae146ae006adec6add86adc46adb06ad9c6ad896ad756ad616a,
        0xd4e6ad3a6ad276ad146ad006aced6acda6acc76acb46aca16ac8e6ac7b6ac686,
        0xac556ac426ac306ac1d6ac0b6abf86abe66abd36abc16abaf6ab9d6ab8a6ab78,
        0x6ab666ab546ab426ab316ab1f6ab0d6aafb6aaea6aad86aac76aab56aaa46aa9,
        0x36aa816aa706aa5f6aa4e6aa3d6aa2c6aa1b6aa0a6a9f96a9e96a9d86a9c76a9,
        0xb76a9a66a9966a9856a9756a9656a9546a9446a9346a9246a9146a9046a8f46a,
        0x8e46a8d46a8c56a8b56a8a56a8966a8866a8776a8676a8586a8496a83a6a82a6,
        0xa81b6a80c6a7fd6a7ee6a7df6a7d16a7c26a7b36a7a46a7966a7876a7796a76a,
        0x6a75c6a74d6a73f6a7316a7236a7156a7066a6f86a6ea6a6dd6a6cf6a6c16a6b,
        0x36a6a56a6986a68a6a67d6a66f6a6626a6546a6476a63a6a62d6a61f6a6126a6,
        0x056a5f86a5eb6a5df6a5d26a5c56a5b86a5ac6a59f6a5926a5866a5796a56d6a,
        0x5616a5546a5486a53c6a5306a5246a5186a50c6a5006a4f46a4e86a4dd6a4d16,
        0xa4c56a4ba6a4ae6a4a36a4976a48c6a4816a4756a46a6a45f6a4546a4496a43e,
        0x6a4336a4286a41d6a4126a4086a3fd6a3f26a3e86a3dd6a3d36a3c96a3be6a3b,
        0x46a3aa6a39f6a3956a38b6a3816a3776a36d6a3646a35a6a3506a3466a33d6a3,
        0x336a3296a3206a3176a30d6a3046a2fb6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b26a2aa6a2a16a2986a2906a2876a27f6a2766a26e6a2656a25d6a2556,
        0xa24d6a2456a23c6a2346a22c6a2256a21d6a2156a20d6a2056a1fe6a1f66a1ef,
        0x6a1e76a1e06a1d86a1d16a1ca6a1c36a1bc6a1b46a1ad6a1a66a1a06a1996a19,
        0x26a18b6a1846a17e6a1776a1716a16a6a1646a15d6a1576a1516a14b6a1446a1,
        0x3e6a1386a1326a12c6a1266a1216a11b6a1156a1106a10a6a1046a0ff6a0f96a,
        0x0f46a0ef6a0ea6a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c26a0bd6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a26a09d6a0996a0956a0906a08c6a0886a0846a080,
        0x6a07c6a0796a0756a0716a06e6a06a6a0666a0636a05f6a05c6a0596a0566a05,
        0x26a04f6a04c6a0496a0466a0436a0416a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0286a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0156a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 207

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
        checkHeight grid (reachTick 136 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 207 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 207 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P207
