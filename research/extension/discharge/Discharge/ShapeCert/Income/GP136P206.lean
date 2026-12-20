import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7c77b7207b6107b4a37b2e47b0ea7aeb27ac577a9de7a74f7a4b37a21,
        0x679f7879cdb79a45797ba79538792c47905c78dff78bb1789717873d78516782,
        0xfc780ef77eed77cf877b0d7792e7775a77591773d17721c7706e76eca76d3076,
        0xb9c76a127688f767137659f76432762cb7616b7601175ebe75d7075c2875ae57,
        0x59a8758707573d7560f754e6753c1752a0751847506c74f5974e4974d3c74c34,
        0x74b2f74a2e74931748367473f7464b7455b7446d743827429a741b5740d373ff,
        0x373f1673e3b73d6373c8e73bbb73aea73a1b7394f73885737bd736f773633735,
        0x71734b2733f4733387327e731c57310f7305a72fa772ef672e4672d9872ceb72,
        0xc4072b9772aef72a49729a4729007285e727be7271e72680725e472548724ae7,
        0x24157237e722e772252721be7212b720997200971f7971eeb71e5d71dd171d46,
        0x71cbc71c3371baa71b2371a9d71a1871993719107188d7180c7178b7170b7168,
        0xc7160e7159171515714997141e713a47132b712b37123b711c47114e710d9710,
        0x6470ff070f7d70f0b70e9970e2870db870d4870cd970c6a70bfd70b9070b2370,
        0xab770a4c709e2709787090e708a67083e707d67076f70709706a37063d705d97,
        0x057570511704ae7044b703e97038870327702c67026670207701a870149700eb,
        0x7008e700316ffd46ff786ff1c6fec16fe666fe0c6fdb26fd596fd006fca76fc4,
        0xf6fbf76fba06fb496faf36fa9d6fa476f9f26f99d6f9496f8f56f8a16f84e6f7,
        0xfb6f7a96f7576f7056f6b46f6636f6126f5c26f5726f5226f4d36f4846f4366f,
        0x3e86f39a6f34d6f2ff6f2b36f2666f21a6f1ce6f1836f1386f0ed6f0a26f0586,
        0xf00e6efc56ef7b6ef326eeea6eea16ee596ee116edca6ed836ed3c6ecf56ecaf,
        0x6ec696ec236ebdd6eb986eb536eb0f6eaca6ea866ea426e9ff6e9bb6e9786e93,
        0x56e8f36e8b16e86f6e82d6e7eb6e7aa6e7696e7286e6e76e6a76e6676e6276e5,
        0xe86e5a86e5696e52a6e4ec6e4ad6e46f6e4316e3f36e3b66e3796e33c6e2ff6e,
        0x2c26e2866e2496e20d6e1d26e1966e15b6e1206e0e56e0aa6e0706e0356dffb6,
        0xdfc16df886df4e6df156dedc6dea36de6a6de326ddf96ddc16dd896dd526dd1a,
        0x6dce36dcac6dc756dc3e6dc076dbd16db9b6db656db2f6daf96dac36da8e6da5,
        0x96da246d9ef6d9bb6d9866d9526d91e6d8ea6d8b66d8826d84f6d81c6d7e86d7,
        0xb66d7836d7506d71e6d6eb6d6b96d6876d6556d6246d5f26d5c16d5906d55f6d,
        0x52e6d4fd6d4cd6d49c6d46c6d43c6d40c6d3dc6d3ac6d37d6d34d6d31e6d2ef6,
        0xd2c06d2916d2636d2346d2066d1d86d1aa6d17c6d14e6d1206d0f36d0c56d098,
        0x6d06b6d03e6d0116cfe56cfb86cf8c6cf5f6cf336cf076cedb6ceaf6ce846ce5,
        0x86ce2d6ce026cdd76cdac6cd816cd566cd2b6cd016ccd66ccac6cc826cc586cc,
        0x2e6cc056cbdb6cbb16cb886cb5f6cb366cb0d6cae46cabb6ca926ca6a6ca416c,
        0xa196c9f16c9c96c9a16c9796c9516c92a6c9026c8db6c8b36c88c6c8656c83e6,
        0xc8186c7f16c7ca6c7a46c77d6c7576c7316c70b6c6e56c6bf6c6996c6746c64e,
        0x6c6296c6036c5de6c5b96c5946c56f6c54a6c5266c5016c4dd6c4b86c4946c47,
        0x06c44c6c4286c4046c3e06c3bc6c3996c3756c3526c32f6c30b6c2e86c2c56c2,
        0xa26c2806c25d6c23a6c2186c1f56c1d36c1b16c18f6c16d6c14b6c1296c1076c,
        0x0e66c0c46c0a36c0816c0606c03f6c01e6bffd6bfdc6bfbb6bf9a6bf796bf596,
        0xbf386bf186bef86bed76beb76be976be776be586be386be186bdf86bdd96bdba,
        0x6bd9a6bd7b6bd5c6bd3d6bd1e6bcff6bce06bcc16bca36bc846bc656bc476bc2,
        0x96bc0b6bbec6bbce6bbb06bb926bb756bb576bb396bb1c6bafe6bae16bac36ba,
        0xa66ba896ba6c6ba4f6ba326ba156b9f86b9db6b9bf6b9a26b9866b9696b94d6b,
        0x9316b9156b8f96b8dc6b8c16b8a56b8896b86d6b8526b8366b81b6b7ff6b7e46,
        0xb7c96b7ad6b7926b7776b75c6b7416b7276b70c6b6f16b6d76b6bc6b6a26b687,
        0x6b66d6b6536b6396b61f6b6056b5eb6b5d16b5b76b59d6b5846b56a6b5516b53,
        0x76b51e6b5056b4eb6b4d26b4b96b4a06b4876b46e6b4556b43d6b4246b40b6b3,
        0xf36b3da6b3c26b3aa6b3926b3796b3616b3496b3316b3196b3016b2ea6b2d26b,
        0x2ba6b2a36b28b6b2746b25c6b2456b22e6b2176b2006b1e96b1d26b1bb6b1a46,
        0xb18d6b1766b1606b1496b1336b11c6b1066b0ef6b0d96b0c36b0ad6b0976b081,
        0x6b06b6b0556b03f6b0296b0146affe6afe96afd36afbe6afa86af936af7e6af6,
        0x86af536af3e6af296af146af006aeeb6aed66aec16aead6ae986ae846ae6f6ae,
        0x5b6ae466ae326ae1e6ae0a6adf66ade26adce6adba6ada66ad926ad7f6ad6b6a,
        0xd576ad446ad306ad1d6ad0a6acf66ace36acd06acbd6acaa6ac976ac846ac716,
        0xac5e6ac4c6ac396ac266ac146ac016abef6abdc6abca6abb86aba56ab936ab81,
        0x6ab6f6ab5d6ab4b6ab396ab286ab166ab046aaf26aae16aacf6aabe6aaad6aa9,
        0xb6aa8a6aa796aa676aa566aa456aa346aa236aa126aa026a9f16a9e06a9cf6a9,
        0xbf6a9ae6a99e6a98d6a97d6a96d6a95c6a94c6a93c6a92c6a91c6a90c6a8fc6a,
        0x8ec6a8dc6a8cc6a8bd6a8ad6a89d6a88e6a87e6a86f6a8606a8506a8416a8326,
        0xa8236a8146a8056a7f66a7e76a7d86a7c96a7ba6a7ac6a79d6a78e6a7806a771,
        0x6a7636a7546a7466a7386a72a6a71b6a70d6a6ff6a6f16a6e36a6d56a6c86a6b,
        0xa6a6ac6a69f6a6916a6836a6766a6686a65b6a64e6a6406a6336a6266a6196a6,
        0x0c6a5ff6a5f26a5e56a5d86a5cb6a5bf6a5b26a5a56a5996a58c6a5806a5736a,
        0x5676a55b6a54e6a5426a5366a52a6a51e6a5126a5066a4fa6a4ee6a4e26a4d76,
        0xa4cb6a4bf6a4b46a4a86a49d6a4926a4866a47b6a4706a4646a4596a44e6a443,
        0x6a4386a42d6a4236a4186a40d6a4026a3f86a3ed6a3e36a3d86a3ce6a3c36a3b,
        0x96a3af6a3a56a39a6a3906a3866a37c6a3726a3686a35f6a3556a34b6a3416a3,
        0x386a32e6a3256a31b6a3126a3086a2ff6a2f66a2ed6a2e46a2db6a2d26a2c96a,
        0x2c06a2b76a2ae6a2a56a29d6a2946a28b6a2836a27a6a2726a2696a2616a2596,
        0xa2516a2496a2406a2386a2306a2286a2216a2196a2116a2096a2026a1fa6a1f2,
        0x6a1eb6a1e36a1dc6a1d56a1cd6a1c66a1bf6a1b86a1b16a1aa6a1a36a19c6a19,
        0x56a18e6a1886a1816a17a6a1746a16d6a1676a1606a15a6a1546a14e6a1476a1,
        0x416a13b6a1356a12f6a1296a1236a11e6a1186a1126a10d6a1076a1026a0fc6a,
        0x0f76a0f16a0ec6a0e76a0e26a0dd6a0d86a0d36a0ce6a0c96a0c46a0bf6a0ba6,
        0xa0b66a0b16a0ad6a0a86a0a46a09f6a09b6a0976a0936a08e6a08a6a0866a082,
        0x6a07e6a07b6a0776a0736a06f6a06c6a0686a0656a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04b6a0486a0456a0426a03f6a03c6a03a6a0376a0356a0326a0,
        0x306a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7e47b7737b6977b5577b3c17b1e37afc97ad7f7ab147a8907a5fa7a35e7a0c,
        0x079e2379b89798f979673793f87918a78f2878cd378a8c788527862578404781,
        0xf177fea77def77bff77a1a7784177673774ae772f47714276f9a76dfb76c6476,
        0xad57694e767cf76657764e77637d7621a760bd75f6675e1675ccb75b8575a457,
        0x590b757d5756a575579754527532f75211750f774fe174ed074dc274cb774bb1,
        0x74aae749af748b3747ba746c4745d2744e3743f77430d74227741437406273f8,
        0x473ea873dcf73cf873c2473b5273a82739b5738e9738207375973695735d2735,
        0x117345273395732da732217316a730b47300072f4e72e9d72dee72d4172c9572,
        0xbeb72b4372a9c729f672952728af7280e7276e726cf7263272596724fb724617,
        0x23c9723327229c7220872174720e27205171fc171f3271ea471e1771d8b71d01,
        0x71c7771bee71b6771ae071a5a719d571951718ce7184c717cb7174b716cc7164,
        0xd715d071553714d77145c713e171368712ef712777120071189711137109e710,
        0x2a70fb770f4470ed270e6070df070d8070d1070ca270c3370bc670b5970aed70,
        0xa8270a17709ad70943708da708717080a707a27073c706d6706707060b705a67,
        0x0543704df7047c7041a703b870357702f67029670236701d7701787011a700bc,
        0x7005f700026ffa66ff4a6feee6fe946fe396fddf6fd856fd2c6fcd36fc7b6fc2,
        0x36fbcc6fb756fb1e6fac86fa726fa1d6f9c86f9736f91f6f8cb6f8786f8256f7,
        0xd26f7806f72e6f6dc6f68b6f63a6f5ea6f59a6f54a6f4fb6f4ac6f45d6f40f6f,
        0x3c16f3736f3266f2d96f28c6f2406f1f46f1a86f15d6f1126f0c76f07d6f0336,
        0xefe96efa06ef576ef0e6eec56ee7d6ee356edee6eda66ed5f6ed186ecd26ec8c,
        0x6ec466ec006ebbb6eb766eb316eaec6eaa86ea646ea206e9dd6e99a6e9576e91,
        0x46e8d26e88f6e84e6e80c6e7ca6e7896e7486e7086e6c76e6876e6476e6076e5,
        0xc86e5896e54a6e50b6e4cc6e48e6e4506e4126e3d56e3976e35a6e31d6e2e06e,
        0x2a46e2686e22b6e1f06e1b46e1786e13d6e1026e0c76e08d6e0526e0186dfde6,
        0xdfa46df6b6df316def86debf6de876de4e6de166dddd6dda56dd6e6dd366dcfe,
        0x6dcc76dc906dc596dc236dbec6dbb66db806db4a6db146dade6daa96da746da3,
        0xe6da0a6d9d56d9a06d96c6d9386d9046d8d06d89c6d8696d8356d8026d7cf6d7,
        0x9c6d7696d7376d7046d6d26d6a06d66e6d63d6d60b6d5da6d5a86d5776d5466d,
        0x5156d4e56d4b46d4846d4546d4246d3f46d3c46d3946d3656d3366d3076d2d86,
        0xd2a96d27a6d24b6d21d6d1ef6d1c16d1936d1656d1376d1096d0dc6d0af6d082,
        0x6d0546d0286cffb6cfce6cfa26cf756cf496cf1d6cef16cec56ce9a6ce6e6ce4,
        0x36ce176cdec6cdc16cd966cd6b6cd416cd166ccec6ccc16cc976cc6d6cc436cc,
        0x196cbf06cbc66cb9d6cb736cb4a6cb216caf86cacf6caa76ca7e6ca566ca2d6c,
        0xa056c9dd6c9b56c98d6c9656c93d6c9166c8ee6c8c76c8a06c8796c8526c82b6,
        0xc8046c7dd6c7b76c7906c76a6c7446c71e6c6f86c6d26c6ac6c6866c6616c63b,
        0x6c6166c5f16c5cc6c5a76c5826c55d6c5386c5136c4ef6c4ca6c4a66c4826c45,
        0xe6c43a6c4166c3f26c3ce6c3ab6c3876c3646c3406c31d6c2fa6c2d76c2b46c2,
        0x916c26e6c24c6c2296c2076c1e46c1c26c1a06c17e6c15c6c13a6c1186c0f66c,
        0x0d56c0b36c0926c0706c04f6c02e6c00d6bfec6bfcb6bfaa6bf8a6bf696bf496,
        0xbf286bf086bee86bec76bea76be876be676be486be286be086bde96bdc96bdaa,
        0x6bd8b6bd6b6bd4c6bd2d6bd0e6bcef6bcd16bcb26bc936bc756bc566bc386bc1,
        0xa6bbfb6bbdd6bbbf6bba16bb836bb666bb486bb2a6bb0d6baef6bad26bab56ba,
        0x976ba7a6ba5d6ba406ba236ba066b9ea6b9cd6b9b06b9946b9786b95b6b93f6b,
        0x9236b9076b8ea6b8cf6b8b36b8976b87b6b85f6b8446b8286b80d6b7f16b7d66,
        0xb7bb6b7a06b7856b76a6b74f6b7346b7196b6ff6b6e46b6c96b6af6b6956b67a,
        0x6b6606b6466b62c6b6126b5f86b5de6b5c46b5aa6b5906b5776b55d6b5446b52,
        0xa6b5116b4f86b4df6b4c66b4ad6b4946b47b6b4626b4496b4306b4186b3ff6b3,
        0xe76b3ce6b3b66b39e6b3856b36d6b3556b33d6b3256b30d6b2f66b2de6b2c66b,
        0x2af6b2976b2806b2686b2516b2396b2226b20b6b1f46b1dd6b1c66b1af6b1986,
        0xb1826b16b6b1546b13e6b1276b1116b0fb6b0e46b0ce6b0b86b0a26b08c6b076,
        0x6b0606b04a6b0346b01f6b0096aff36afde6afc86afb36af9e6af886af736af5,
        0xe6af496af346af1f6af0a6aef56aee06aecc6aeb76aea26ae8e6ae796ae656ae,
        0x516ae3c6ae286ae146ae006adec6add86adc46adb06ad9c6ad896ad756ad616a,
        0xd4e6ad3a6ad276ad136ad006aced6acda6acc66acb36aca06ac8d6ac7b6ac686,
        0xac556ac426ac306ac1d6ac0a6abf86abe66abd36abc16abaf6ab9c6ab8a6ab78,
        0x6ab666ab546ab426ab306ab1f6ab0d6aafb6aaea6aad86aac76aab56aaa46aa9,
        0x36aa816aa706aa5f6aa4e6aa3d6aa2c6aa1b6aa0a6a9f96a9e86a9d86a9c76a9,
        0xb76a9a66a9966a9856a9756a9646a9546a9446a9346a9246a9146a9046a8f46a,
        0x8e46a8d46a8c56a8b56a8a56a8966a8866a8776a8676a8586a8496a8396a82a6,
        0xa81b6a80c6a7fd6a7ee6a7df6a7d06a7c26a7b36a7a46a7966a7876a7786a76a,
        0x6a75c6a74d6a73f6a7316a7236a7146a7066a6f86a6ea6a6dc6a6cf6a6c16a6b,
        0x36a6a56a6986a68a6a67d6a66f6a6626a6546a6476a63a6a62d6a61f6a6126a6,
        0x056a5f86a5eb6a5de6a5d26a5c56a5b86a5ac6a59f6a5926a5866a5796a56d6a,
        0x5616a5546a5486a53c6a5306a5246a5186a50c6a5006a4f46a4e86a4dd6a4d16,
        0xa4c56a4ba6a4ae6a4a36a4976a48c6a4816a4756a46a6a45f6a4546a4496a43e,
        0x6a4336a4286a41d6a4126a4086a3fd6a3f26a3e86a3dd6a3d36a3c86a3be6a3b,
        0x46a3aa6a39f6a3956a38b6a3816a3776a36d6a3636a35a6a3506a3466a33d6a3,
        0x336a3296a3206a3176a30d6a3046a2fb6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b26a2aa6a2a16a2986a2906a2876a27f6a2766a26e6a2656a25d6a2556,
        0xa24d6a2446a23c6a2346a22c6a2256a21d6a2156a20d6a2056a1fe6a1f66a1ef,
        0x6a1e76a1e06a1d86a1d16a1ca6a1c36a1bc6a1b46a1ad6a1a66a19f6a1996a19,
        0x26a18b6a1846a17e6a1776a1716a16a6a1646a15d6a1576a1516a14a6a1446a1,
        0x3e6a1386a1326a12c6a1266a1216a11b6a1156a10f6a10a6a1046a0ff6a0f96a,
        0x0f46a0ef6a0ea6a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c26a0bd6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a16a09d6a0996a0956a0906a08c6a0886a0846a080,
        0x6a07c6a0796a0756a0716a06e6a06a6a0666a0636a05f6a05c6a0596a0566a05,
        0x26a04f6a04c6a0496a0466a0436a0416a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0286a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0156a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 206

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
        checkHeight grid (reachTick 136 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 206 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 206 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 206 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 206 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P206
