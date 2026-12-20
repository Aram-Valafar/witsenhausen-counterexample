import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3ce7b33b7b24a7b1067af777adb07abad7a9887a7427a4e57a2797a00,
        0x779d9179b19798a579638793d37917978f2778cdf78aa578876786537843a782,
        0x2d7802c77e3677c4b77a6a77894776c8775067734d7719e76ff776e5976cc376,
        0xb35769af76830766b876548763de7627b7611e75fc775e7775d2b75be675aa57,
        0x596a7583475704755d7754b07538d7526e751537503d74f2b74e1c74d1174c0a,
        0x74b0774a077490a748117471a74628745387444b743617427a74196740b473fd,
        0x573ef973e1f73d4873c7373ba073ad073a02739367386d737a5736e07361c735,
        0x5b7349c733de7332373269731b1730fb7304772f9472ee372e3472d8672cda72,
        0xc2f72b8672ade72a3872994728f07284f727ae7270f72671725d57253a724a07,
        0x240772370722da72245721b17211e7208d71ffc71f6d71edf71e5271dc671d3a,
        0x71cb071c2871b9f71b1871a9271a0d7198971906718837180271781717027168,
        0x371605715887150c71490714157139c71322712aa71233711bc71146710d1710,
        0x5c70fe870f7570f0370e9170e2070db070d4070cd270c6370bf670b8970b1c70,
        0xab170a45709db70971709087089f70837707d070769707027069d70637705d37,
        0x056f7050b704a870445703e37038270321702c17026170201701a270144700e6,
        0x700887002b6ffcf6ff736ff176febc6fe616fe076fdad6fd546fcfb6fca36fc4,
        0xa6fbf36fb9c6fb456faee6fa996fa436f9ee6f9996f9456f8f16f89d6f84a6f7,
        0xf76f7a56f7536f7016f6b06f65f6f60e6f5be6f56e6f51f6f4d06f4816f4326f,
        0x3e46f3966f3496f2fc6f2af6f2636f2176f1cb6f17f6f1346f0e96f09f6f0556,
        0xf00b6efc16ef786ef2f6eee66ee9e6ee566ee0e6edc76ed806ed396ecf26ecac,
        0x6ec666ec206ebdb6eb956eb506eb0c6eac76ea836ea3f6e9fc6e9b96e9766e93,
        0x36e8f06e8ae6e86c6e82a6e7e96e7a76e7666e7266e6e56e6a56e6656e6256e5,
        0xe56e5a66e5676e5286e4e96e4ab6e46d6e42f6e3f16e3b46e3766e3396e2fc6e,
        0x2c06e2836e2476e20b6e1d06e1946e1596e11e6e0e36e0a86e06e6e0336dff96,
        0xdfbf6df866df4c6df136deda6dea16de686de306ddf86ddbf6dd886dd506dd18,
        0x6dce16dcaa6dc736dc3c6dc056dbcf6db996db636db2d6daf76dac26da8c6da5,
        0x76da226d9ed6d9b96d9846d9506d91c6d8e86d8b46d8816d84d6d81a6d7e76d7,
        0xb46d7816d74f6d71c6d6ea6d6b86d6866d6546d6226d5f16d5bf6d58e6d55d6d,
        0x52c6d4fc6d4cb6d49b6d46a6d43a6d40a6d3db6d3ab6d37b6d34c6d31d6d2ee6,
        0xd2bf6d2906d2616d2336d2056d1d66d1a86d17a6d14d6d11f6d0f16d0c46d097,
        0x6d06a6d03d6d0106cfe36cfb76cf8a6cf5e6cf326cf066ceda6ceae6ce836ce5,
        0x76ce2c6ce006cdd56cdaa6cd806cd556cd2a6cd006ccd56ccab6cc816cc576cc,
        0x2d6cc036cbda6cbb06cb876cb5e6cb356cb0c6cae36caba6ca916ca696ca406c,
        0xa186c9f06c9c86c9a06c9786c9506c9296c9016c8da6c8b36c88b6c8646c83d6,
        0xc8176c7f06c7c96c7a36c77c6c7566c7306c70a6c6e46c6be6c6986c6736c64d,
        0x6c6286c6026c5dd6c5b86c5936c56e6c54a6c5256c5006c4dc6c4b76c4936c46,
        0xf6c44b6c4276c4036c3df6c3bc6c3986c3756c3516c32e6c30b6c2e86c2c56c2,
        0xa26c27f6c25c6c23a6c2176c1f56c1d26c1b06c18e6c16c6c14a6c1286c1076c,
        0x0e56c0c36c0a26c0806c05f6c03e6c01d6bffc6bfdb6bfba6bf996bf796bf586,
        0xbf386bf176bef76bed76beb76be976be776be576be376be176bdf86bdd86bdb9,
        0x6bd9a6bd7a6bd5b6bd3c6bd1d6bcfe6bcdf6bcc16bca26bc836bc656bc476bc2,
        0x86bc0a6bbec6bbce6bbb06bb926bb746bb566bb396bb1b6bafe6bae06bac36ba,
        0xa56ba886ba6b6ba4e6ba316ba146b9f86b9db6b9be6b9a26b9856b9696b94d6b,
        0x9306b9146b8f86b8dc6b8c06b8a46b8886b86d6b8516b8366b81a6b7ff6b7e36,
        0xb7c86b7ad6b7926b7776b75c6b7416b7266b70b6b6f16b6d66b6bc6b6a16b687,
        0x6b66d6b6526b6386b61e6b6046b5ea6b5d06b5b76b59d6b5836b56a6b5506b53,
        0x76b51d6b5046b4eb6b4d26b4b96b4a06b4876b46e6b4556b43c6b4246b40b6b3,
        0xf36b3da6b3c26b3a96b3916b3796b3616b3496b3316b3196b3016b2e96b2d26b,
        0x2ba6b2a26b28b6b2736b25c6b2456b22e6b2166b1ff6b1e86b1d16b1ba6b1a46,
        0xb18d6b1766b15f6b1496b1326b11c6b1056b0ef6b0d96b0c36b0ad6b0966b080,
        0x6b06b6b0556b03f6b0296b0136affe6afe86afd36afbd6afa86af936af7d6af6,
        0x86af536af3e6af296af146aeff6aeea6aed66aec16aeac6ae986ae836ae6f6ae,
        0x5b6ae466ae326ae1e6ae0a6adf66ade26adce6adba6ada66ad926ad7e6ad6b6a,
        0xd576ad446ad306ad1d6ad0a6acf66ace36acd06acbd6acaa6ac976ac846ac716,
        0xac5e6ac4b6ac396ac266ac136ac016abef6abdc6abca6abb86aba56ab936ab81,
        0x6ab6f6ab5d6ab4b6ab396ab276ab166ab046aaf26aae16aacf6aabe6aaac6aa9,
        0xb6aa8a6aa786aa676aa566aa456aa346aa236aa126aa016a9f16a9e06a9cf6a9,
        0xbf6a9ae6a99e6a98d6a97d6a96c6a95c6a94c6a93c6a92c6a91c6a90c6a8fc6a,
        0x8ec6a8dc6a8cc6a8bd6a8ad6a89d6a88e6a87e6a86f6a8606a8506a8416a8326,
        0xa8236a8146a8046a7f56a7e76a7d86a7c96a7ba6a7ab6a79d6a78e6a7806a771,
        0x6a7636a7546a7466a7386a72a6a71b6a70d6a6ff6a6f16a6e36a6d56a6c86a6b,
        0xa6a6ac6a69e6a6916a6836a6766a6686a65b6a64e6a6406a6336a6266a6196a6,
        0x0c6a5ff6a5f26a5e56a5d86a5cb6a5be6a5b26a5a56a5996a58c6a5806a5736a,
        0x5676a55a6a54e6a5426a5366a52a6a51e6a5126a5066a4fa6a4ee6a4e26a4d76,
        0xa4cb6a4bf6a4b46a4a86a49d6a4916a4866a47b6a4706a4646a4596a44e6a443,
        0x6a4386a42d6a4226a4186a40d6a4026a3f86a3ed6a3e36a3d86a3ce6a3c36a3b,
        0x96a3af6a3a46a39a6a3906a3866a37c6a3726a3686a35f6a3556a34b6a3416a3,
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
        0x7b3e77b3847b2c27b1a67b03c7ae907acaa7aa967a8607a60e7a3a97a13a79ec,
        0x679c4f799d97976979500792a07904b78dfe78bbd7898978760785427832f781,
        0x2977f2e77d3d77b577797c777ab775e47742777273770c876f2576d8b76bfa76,
        0xa70768ed76772765fe764917632b761cb7607175f1d75dcf75c8775b4475a077,
        0x58ce7579b7566c755427541d752fc751df750c774fb374ea274d9674c8d74b87,
        0x74a86749877488c74795746a0745af744c1743d5742ed74207741247404473f6,
        0x673e8b73db373cdc73c0973b3773a687399b738d173808737427367e735bb734,
        0xfb7343d73380732c57320d73156730a072fed72f3b72e8b72ddc72d2f72c8472,
        0xbda72b3272a8b729e6729427289f727fe7275e726c07262372587724ed724537,
        0x23bb723257228f721fb72167720d57204471fb471f2671e9871e0b71d8071cf5,
        0x71c6c71be371b5c71ad571a4f719cb71947718c471842717c171741716c27164,
        0x4715c671549714ce71453713d87135f712e67126e711f7711817110b71096710,
        0x2270faf70f3c70eca70e5970de870d7870d0970c9a70c2c70bbf70b5270ae670,
        0xa7b70a10709a67093c708d37086b708037079c70735706cf7066a70605705a07,
        0x053d704d97047770414703b370351702f17029070231701d27017370115700b7,
        0x7005a6fffd6ffa16ff456fee96fe8f6fe346fdda6fd816fd276fccf6fc766fc1,
        0xf6fbc76fb706fb1a6fac36fa6e6fa186f9c36f96f6f91b6f8c76f8736f8206f7,
        0xce6f77c6f72a6f6d86f6876f6366f5e66f5966f5466f4f76f4a86f4596f40b6f,
        0x3bd6f3706f3226f2d56f2896f23d6f1f16f1a56f15a6f10f6f0c46f07a6f0306,
        0xefe66ef9d6ef546ef0b6eec26ee7a6ee326edeb6eda36ed5c6ed156eccf6ec89,
        0x6ec436ebfd6ebb86eb736eb2e6eaea6eaa56ea616ea1e6e9da6e9976e9546e91,
        0x16e8cf6e88d6e84b6e8096e7c86e7876e7466e7056e6c56e6856e6456e6056e5,
        0xc66e5866e5476e5096e4ca6e48c6e44e6e4106e3d26e3956e3586e31b6e2de6e,
        0x2a26e2656e2296e1ed6e1b26e1766e13b6e1006e0c56e08b6e0506e0166dfdc6,
        0xdfa26df696df306def66debd6de856de4c6de146dddb6dda36dd6c6dd346dcfd,
        0x6dcc56dc8e6dc576dc216dbea6dbb46db7e6db486db126dadc6daa76da726da3,
        0xd6da086d9d36d99f6d96a6d9366d9026d8ce6d89a6d8676d8346d8006d7cd6d7,
        0x9b6d7686d7356d7036d6d16d69f6d66d6d63b6d6096d5d86d5a76d5766d5456d,
        0x5146d4e36d4b36d4836d4526d4226d3f26d3c36d3936d3646d3346d3056d2d66,
        0xd2a76d2796d24a6d21c6d1ed6d1bf6d1916d1636d1366d1086d0db6d0ad6d080,
        0x6d0536d0266cffa6cfcd6cfa16cf746cf486cf1c6cef06cec46ce986ce6d6ce4,
        0x16ce166cdeb6cdc06cd956cd6a6cd3f6cd156cceb6ccc06cc966cc6c6cc426cc,
        0x186cbef6cbc56cb9c6cb726cb496cb206caf76cace6caa66ca7d6ca556ca2c6c,
        0xa046c9dc6c9b46c98c6c9646c93c6c9156c8ed6c8c66c89f6c8786c8516c82a6,
        0xc8036c7dd6c7b66c7906c7696c7436c71d6c6f76c6d16c6ab6c6866c6606c63a,
        0x6c6156c5f06c5cb6c5a66c5816c55c6c5376c5136c4ee6c4ca6c4a56c4816c45,
        0xd6c4396c4156c3f16c3cd6c3aa6c3866c3636c33f6c31c6c2f96c2d66c2b36c2,
        0x906c26e6c24b6c2286c2066c1e46c1c16c19f6c17d6c15b6c1396c1176c0f66c,
        0x0d46c0b36c0916c0706c04f6c02d6c00c6bfeb6bfcb6bfaa6bf896bf686bf486,
        0xbf286bf076bee76bec76bea76be876be676be476be276be086bde86bdc96bda9,
        0x6bd8a6bd6b6bd4c6bd2d6bd0e6bcef6bcd06bcb16bc936bc746bc566bc376bc1,
        0x96bbfb6bbdd6bbbf6bba16bb836bb656bb476bb2a6bb0c6baef6bad16bab46ba,
        0x976ba7a6ba5d6ba406ba236ba066b9e96b9cd6b9b06b9936b9776b95b6b93e6b,
        0x9226b9066b8ea6b8ce6b8b26b8966b87b6b85f6b8436b8286b80c6b7f16b7d66,
        0xb7bb6b79f6b7846b7696b74e6b7346b7196b6fe6b6e46b6c96b6af6b6946b67a,
        0x6b6606b6456b62b6b6116b5f76b5dd6b5c46b5aa6b5906b5776b55d6b5446b52,
        0xa6b5116b4f86b4de6b4c56b4ac6b4936b47a6b4616b4496b4306b4176b3ff6b3,
        0xe66b3ce6b3b66b39d6b3856b36d6b3556b33d6b3256b30d6b2f56b2dd6b2c66b,
        0x2ae6b2976b27f6b2686b2506b2396b2226b20b6b1f46b1dd6b1c66b1af6b1986,
        0xb1816b16b6b1546b13e6b1276b1116b0fa6b0e46b0ce6b0b86b0a16b08b6b075,
        0x6b0606b04a6b0346b01e6b0096aff36afdd6afc86afb36af9d6af886af736af5,
        0xe6af496af346af1f6af0a6aef56aee06aecb6aeb76aea26ae8e6ae796ae656ae,
        0x506ae3c6ae286ae146ae006adec6add86adc46adb06ad9c6ad886ad756ad616a,
        0xd4d6ad3a6ad276ad136ad006aced6acd96acc66acb36aca06ac8d6ac7a6ac686,
        0xac556ac426ac2f6ac1d6ac0a6abf86abe56abd36abc16abae6ab9c6ab8a6ab78,
        0x6ab666ab546ab426ab306ab1f6ab0d6aafb6aaea6aad86aac66aab56aaa46aa9,
        0x26aa816aa706aa5f6aa4e6aa3d6aa2c6aa1b6aa0a6a9f96a9e86a9d86a9c76a9,
        0xb66a9a66a9956a9856a9756a9646a9546a9446a9346a9246a9146a9046a8f46a,
        0x8e46a8d46a8c46a8b56a8a56a8966a8866a8776a8676a8586a8496a8396a82a6,
        0xa81b6a80c6a7fd6a7ee6a7df6a7d06a7c16a7b36a7a46a7956a7876a7786a76a,
        0x6a75c6a74d6a73f6a7316a7226a7146a7066a6f86a6ea6a6dc6a6ce6a6c16a6b,
        0x36a6a56a6986a68a6a67c6a66f6a6626a6546a6476a63a6a62c6a61f6a6126a6,
        0x056a5f86a5eb6a5de6a5d26a5c56a5b86a5ab6a59f6a5926a5866a5796a56d6a,
        0x5616a5546a5486a53c6a5306a5246a5186a50c6a5006a4f46a4e86a4dc6a4d16,
        0xa4c56a4ba6a4ae6a4a36a4976a48c6a4806a4756a46a6a45f6a4546a4496a43e,
        0x6a4336a4286a41d6a4126a4086a3fd6a3f26a3e86a3dd6a3d36a3c86a3be6a3b,
        0x46a3aa6a39f6a3956a38b6a3816a3776a36d6a3636a35a6a3506a3466a33d6a3,
        0x336a3296a3206a3166a30d6a3046a2fb6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b26a2aa6a2a16a2986a2906a2876a27f6a2766a26e6a2656a25d6a2556,
        0xa24d6a2446a23c6a2346a22c6a2256a21d6a2156a20d6a2056a1fe6a1f66a1ef,
        0x6a1e76a1e06a1d86a1d16a1ca6a1c36a1bb6a1b46a1ad6a1a66a19f6a1996a19,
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

private def grid := tile 136 205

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
        checkHeight grid (reachTick 136 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 205 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 205 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 205 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 205 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 205 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P205
