import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777f8777e1777ba777847773f776ec7768a7761c775a07751877483773e,
        0x57733b77288771cb771077703a76f6776e8d76dad76cc876bdf76af276a00769,
        0x0b768147671a7661f76522764237632476225761247602575f2475e2475d2575,
        0xc2675b2875a2b7592f758347573b756437554c75456753637527175180750917,
        0x4fa474eb874dcf74ce774c0174b1d74a3a7495a7487b7479e746c3745e974512,
        0x7443c7436874296741c5740f77402a73f5f73e9573dcd73d0773c4373b8073ab,
        0xf73a007394273885737cb737117365a735a4734ef7343c7338a732d97322b731,
        0x7d730d17302672f7d72ed572e2e72d8872ce472c4172ba072aff72a60729c272,
        0x9257288a727ef72756726be7262772591724fc72468723d572344722b3722237,
        0x2195721077207a71fef71f6471eda71e5171dc971d4271cbc71c3771bb371b2f,
        0x71aad71a2b719aa7192a718ab7182c717af71732716b67163b715c071547714c,
        0xe71455713de71367712f17127c712077119371120710ad7103b70fca70f5970e,
        0xe970e7a70e0b70d9d70d3070cc370c5770beb70b8070b1670aac70a43709da70,
        0x9727090b708a47083d707d7707727070d706a970645705e27057f7051d704bc7,
        0x045a703fa7039a7033a702db7027c7021e701c07016370106700a97004d6fff2,
        0x6ff976ff3c6fee26fe886fe2f6fdd66fd7e6fd266fcce6fc776fc206fbc96fb7,
        0x36fb1e6fac96fa746fa1f6f9cb6f9786f9246f8d16f87f6f82d6f7db6f78a6f7,
        0x386f6e86f6976f6476f5f86f5a86f5596f50b6f4bc6f46f6f4216f3d46f3876f,
        0x33a6f2ee6f2a26f2566f20b6f1c06f1756f12a6f0e06f0976f04d6f0046efbb6,
        0xef726ef2a6eee26ee9a6ee536ee0c6edc56ed7e6ed386ecf26ecac6ec666ec21,
        0x6ebdc6eb986eb536eb0f6eacb6ea886ea446ea016e9be6e97c6e9396e8f76e8b,
        0x56e8746e8326e7f16e7b16e7706e7306e6ef6e6af6e6706e6306e5f16e5b26e5,
        0x746e5356e4f76e4b96e47b6e43d6e4006e3c36e3866e3496e30d6e2d06e2946e,
        0x2586e21d6e1e16e1a66e16b6e1306e0f56e0bb6e0816e0476e00d6dfd36df9a6,
        0xdf616df286deef6deb66de7e6de466de0e6ddd66dd9e6dd676dd2f6dcf86dcc1,
        0x6dc8a6dc546dc1d6dbe76dbb16db7b6db466db106dadb6daa66da716da3c6da0,
        0x76d9d36d99f6d96a6d9376d9036d8cf6d89c6d8686d8356d8026d7d06d79d6d7,
        0x6a6d7386d7066d6d46d6a26d6716d63f6d60e6d5dc6d5ab6d57a6d54a6d5196d,
        0x4e96d4b86d4886d4586d4286d3f96d3c96d39a6d36b6d33b6d30c6d2de6d2af6,
        0xd2806d2526d2246d1f66d1c86d19a6d16c6d13f6d1116d0e46d0b76d08a6d05d,
        0x6d0306d0046cfd76cfab6cf7e6cf526cf266cefb6cecf6cea36ce786ce4d6ce2,
        0x16cdf66cdcc6cda16cd766cd4c6cd216ccf76cccd6cca36cc796cc4f6cc256cb,
        0xfc6cbd26cba96cb806cb576cb2e6cb056cadc6cab36ca8b6ca636ca3a6ca126c,
        0x9ea6c9c26c99a6c9736c94b6c9246c8fc6c8d56c8ae6c8876c8606c8396c8136,
        0xc7ec6c7c56c79f6c7796c7536c72d6c7076c6e16c6bb6c6966c6706c64b6c625,
        0x6c6006c5db6c5b66c5916c56d6c5486c5236c4ff6c4da6c4b66c4926c46e6c44,
        0xa6c4266c4026c3df6c3bb6c3986c3746c3516c32e6c30b6c2e86c2c56c2a26c2,
        0x7f6c25d6c23a6c2186c1f66c1d36c1b16c18f6c16d6c14b6c12a6c1086c0e66c,
        0x0c56c0a46c0826c0616c0406c01f6bffe6bfdd6bfbd6bf9c6bf7b6bf5b6bf3a6,
        0xbf1a6befa6beda6beba6be9a6be7a6be5a6be3a6be1b6bdfb6bddc6bdbd6bd9d,
        0x6bd7e6bd5f6bd406bd216bd026bce36bcc56bca66bc886bc696bc4b6bc2d6bc0,
        0xf6bbf06bbd26bbb46bb976bb796bb5b6bb3e6bb206bb036bae56bac86baab6ba,
        0x8e6ba716ba546ba376ba1a6b9fd6b9e16b9c46b9a76b98b6b96f6b9526b9366b,
        0x91a6b8fe6b8e26b8c66b8aa6b88f6b8736b8576b83c6b8216b8056b7ea6b7cf6,
        0xb7b46b7996b77e6b7636b7486b72d6b7126b6f86b6dd6b6c36b6a86b68e6b674,
        0x6b65a6b63f6b6256b60b6b5f26b5d86b5be6b5a46b58b6b5716b5586b53e6b52,
        0x56b50c6b4f36b4d96b4c06b4a76b48f6b4766b45d6b4446b42c6b4136b3fb6b3,
        0xe26b3ca6b3b16b3996b3816b3696b3516b3396b3216b3096b2f26b2da6b2c26b,
        0x2ab6b2936b27c6b2656b24d6b2366b21f6b2086b1f16b1da6b1c36b1ac6b1956,
        0xb17f6b1686b1516b13b6b1256b10e6b0f86b0e26b0cb6b0b56b09f6b0896b073,
        0x6b05e6b0486b0326b01c6b0076aff16afdc6afc66afb16af9c6af866af716af5,
        0xc6af476af326af1d6af086aef46aedf6aeca6aeb66aea16ae8d6ae786ae646ae,
        0x4f6ae3b6ae276ae136adff6adeb6add76adc36adaf6ad9b6ad886ad746ad616a,
        0xd4d6ad3a6ad266ad136ad006acec6acd96acc66acb36aca06ac8d6ac7a6ac686,
        0xac556ac426ac2f6ac1d6ac0a6abf86abe66abd36abc16abaf6ab9d6ab8a6ab78,
        0x6ab666ab556ab436ab316ab1f6ab0d6aafc6aaea6aad96aac76aab66aaa46aa9,
        0x36aa826aa716aa606aa4f6aa3e6aa2d6aa1c6aa0b6a9fa6a9e96a9d96a9c86a9,
        0xb76a9a76a9976a9866a9766a9666a9556a9456a9356a9256a9156a9056a8f56a,
        0x8e56a8d66a8c66a8b66a8a76a8976a8886a8786a8696a8596a84a6a83b6a82c6,
        0xa81d6a80e6a7ff6a7f06a7e16a7d26a7c36a7b56a7a66a7976a7896a77a6a76c,
        0x6a75d6a74f6a7416a7336a7246a7166a7086a6fa6a6ec6a6de6a6d16a6c36a6b,
        0x56a6a76a69a6a68c6a67f6a6716a6646a6566a6496a63c6a62f6a6226a6146a6,
        0x076a5fa6a5ee6a5e16a5d46a5c76a5ba6a5ae6a5a16a5956a5886a57c6a56f6a,
        0x5636a5576a54a6a53e6a5326a5266a51a6a50e6a5026a4f66a4eb6a4df6a4d36,
        0xa4c86a4bc6a4b16a4a56a49a6a48e6a4836a4786a46d6a4616a4566a44b6a440,
        0x6a4356a42a6a4206a4156a40a6a3ff6a3f56a3ea6a3e06a3d56a3cb6a3c16a3b,
        0x66a3ac6a3a26a3986a38e6a3846a37a6a3706a3666a35c6a3526a3496a33f6a3,
        0x366a32c6a3236a3196a3106a3066a2fd6a2f46a2eb6a2e26a2d96a2d06a2c76a,
        0x2be6a2b56a2ac6a2a36a29b6a2926a28a6a2816a2796a2706a2686a2606a2576,
        0xa24f6a2476a23f6a2376a22f6a2276a21f6a2176a2106a2086a2006a1f96a1f1,
        0x6a1ea6a1e26a1db6a1d46a1cc6a1c56a1be6a1b76a1b06a1a96a1a26a19b6a19,
        0x46a18d6a1876a1806a1796a1736a16c6a1666a1606a1596a1536a14d6a1476a1,
        0x406a13a6a1346a12e6a1296a1236a11d6a1176a1126a10c6a1066a1016a0fb6a,
        0x0f66a0f16a0ec6a0e66a0e16a0dc6a0d76a0d26a0cd6a0c86a0c36a0bf6a0ba6,
        0xa0b56a0b16a0ac6a0a86a0a36a09f6a09b6a0966a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0766a0736a06f6a06b6a0686a0646a0616a05e6a05a6a0576a05,
        0x46a0516a04e6a04a6a0486a0456a0426a03f6a03c6a03a6a0376a0346a0326a0,
        0x2f6a02d6a02b6a0296a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fc777ec777cd7779f7776177715776bb77653775dd7755b774cd774347739,
        0x0772e17722977168770a076fd076efa76e1d76d3a76c5376b6876a7876985768,
        0x8f767967669c765a0764a2763a3762a4761a4760a475fa375ea375da475ca575,
        0xba675aa9759ac758b1757b7756be755c6754d0753dc752e9751f8751087501a7,
        0x4f2d74e4374d5a74c7374b8e74aab749c9748e97480c74730746557457d744a6,
        0x743d1742fe7422d7415d7409073fc473ef973e3173d6a73ca573be173b1f73a5,
        0xf739a0738e3738287376e736b5735fe7354973495733e27333173282731d3731,
        0x277307b72fd172f2872e8172ddb72d3672c9372bf072b4f72aaf72a117297372,
        0x8d77283c727a27270a72672725db72546724b27241e7238c722fb7226b721dc7,
        0x214e720c07203471fa971f1f71e9571e0d71d8671cff71c7971bf571b7171aee,
        0x71a6c719ea7196a718ea7186b717ed71770716f471678715fd715837150a7149,
        0x171419713a27132c712b671241711cd71159710e6710747100270f9170f2170e,
        0xb270e4270dd470d6670cf970c8d70c2170bb670b4b70ae170a7770a0e709a670,
        0x93e708d7708707080a707a570740706db7067770614705b17054e704ec7048b7,
        0x042a703ca7036a7030a702ab7024d701ef7019170134700d77007b7001f6ffc4,
        0x6ff696ff0f6feb56fe5b6fe026fdaa6fd516fcfa6fca26fc4b6fbf56fb9e6fb4,
        0x96faf36fa9e6fa4a6f9f56f9a16f94e6f8fb6f8a86f8566f8046f7b26f7616f7,
        0x106f6bf6f66f6f61f6f5d06f5816f5326f4e46f4956f4486f3fa6f3ad6f3606f,
        0x3146f2c86f27c6f2306f1e56f19a6f1506f1056f0bb6f0726f0286efdf6ef976,
        0xef4e6ef066eebe6ee766ee2f6ede86eda16ed5b6ed156eccf6ec896ec446ebff,
        0x6ebba6eb756eb316eaed6eaa96ea666ea236e9e06e99d6e95a6e9186e8d66e89,
        0x56e8536e8126e7d16e7906e7506e70f6e6cf6e6906e6506e6116e5d26e5936e5,
        0x546e5166e4d86e49a6e45c6e41f6e3e16e3a46e3676e32b6e2ee6e2b26e2766e,
        0x23a6e1ff6e1c46e1886e14d6e1136e0d86e09e6e0646e02a6dff06dfb76df7d6,
        0xdf446df0b6ded36de9a6de626de2a6ddf26ddba6dd826dd4b6dd146dcdd6dca6,
        0x6dc6f6dc396dc026dbcc6db966db606db2b6daf56dac06da8b6da566da226d9e,
        0xd6d9b96d9846d9506d91d6d8e96d8b56d8826d84f6d81c6d7e96d7b66d7846d7,
        0x516d71f6d6ed6d6bb6d6896d6586d6266d5f56d5c46d5936d5626d5316d5016d,
        0x4d16d4a06d4706d4406d4116d3e16d3b16d3826d3536d3246d2f56d2c66d2986,
        0xd2696d23b6d20d6d1df6d1b16d1836d1556d1286d0fb6d0cd6d0a06d0736d046,
        0x6d01a6cfed6cfc16cf956cf686cf3c6cf116cee56ceb96ce8e6ce626ce376ce0,
        0xc6cde16cdb66cd8b6cd616cd366cd0c6cce26ccb86cc8e6cc646cc3a6cc106cb,
        0xe76cbbd6cb946cb6b6cb426cb196caf06cac86ca9f6ca776ca4e6ca266c9fe6c,
        0x9d66c9ae6c9876c95f6c9376c9106c8e96c8c16c89a6c8736c84d6c8266c7ff6,
        0xc7d96c7b26c78c6c7666c7406c71a6c6f46c6ce6c6a86c6836c65d6c6386c613,
        0x6c5ee6c5c96c5a46c57f6c55a6c5366c5116c4ed6c4c86c4a46c4806c45c6c43,
        0x86c4146c3f16c3cd6c3a96c3866c3636c33f6c31c6c2f96c2d66c2b46c2916c2,
        0x6e6c24c6c2296c2076c1e46c1c26c1a06c17e6c15c6c13b6c1196c0f76c0d66c,
        0x0b46c0936c0726c0516c0306c00f6bfee6bfcd6bfac6bf8c6bf6b6bf4b6bf2a6,
        0xbf0a6beea6beca6beaa6be8a6be6a6be4a6be2b6be0b6bdec6bdcc6bdad6bd8e,
        0x6bd6f6bd4f6bd316bd126bcf36bcd46bcb66bc976bc786bc5a6bc3c6bc1e6bbf,
        0xf6bbe16bbc36bba66bb886bb6a6bb4c6bb2f6bb116baf46bad76bab96ba9c6ba,
        0x7f6ba626ba456ba286ba0c6b9ef6b9d26b9b66b9996b97d6b9616b9446b9286b,
        0x90c6b8f06b8d46b8b86b89d6b8816b8656b84a6b82e6b8136b7f86b7dc6b7c16,
        0xb7a66b78b6b7706b7556b73a6b7206b7056b6ea6b6d06b6b66b69b6b6816b667,
        0x6b64d6b6326b6186b5ff6b5e56b5cb6b5b16b5986b57e6b5646b54b6b5326b51,
        0x86b4ff6b4e66b4cd6b4b46b49b6b4826b4696b4516b4386b41f6b4076b3ee6b3,
        0xd66b3be6b3a56b38d6b3756b35d6b3456b32d6b3156b2fd6b2e66b2ce6b2b76b,
        0x29f6b2886b2706b2596b2426b22a6b2136b1fc6b1e56b1ce6b1b86b1a16b18a6,
        0xb1736b15d6b1466b1306b1196b1036b0ed6b0d76b0c06b0aa6b0946b07e6b068,
        0x6b0536b03d6b0276b0126affc6afe66afd16afbc6afa66af916af7c6af676af5,
        0x26af3d6af286af136aefe6aee96aed46aec06aeab6ae976ae826ae6e6ae5a6ae,
        0x456ae316ae1d6ae096adf56ade16adcd6adb96ada56ad926ad7e6ad6a6ad576a,
        0xd436ad306ad1d6ad096acf66ace36acd06acbd6acaa6ac976ac846ac716ac5e6,
        0xac4b6ac396ac266ac146ac016abef6abdc6abca6abb86aba66ab946ab816ab6f,
        0x6ab5d6ab4c6ab3a6ab286ab166ab056aaf36aae16aad06aabe6aaad6aa9c6aa8,
        0xb6aa796aa686aa576aa466aa356aa246aa136aa026a9f26a9e16a9d06a9c06a9,
        0xaf6a99f6a98e6a97e6a96e6a95d6a94d6a93d6a92d6a91d6a90d6a8fd6a8ed6a,
        0x8de6a8ce6a8be6a8ae6a89f6a88f6a8806a8706a8616a8526a8436a8336a8246,
        0xa8156a8066a7f76a7e86a7d96a7cb6a7bc6a7ad6a79f6a7906a7816a7736a765,
        0x6a7566a7486a73a6a72b6a71d6a70f6a7016a6f36a6e56a6d76a6ca6a6bc6a6a,
        0xe6a6a16a6936a6856a6786a66a6a65d6a6506a6426a6356a6286a61b6a60e6a6,
        0x016a5f46a5e76a5da6a5cd6a5c16a5b46a5a76a59b6a58e6a5826a5756a5696a,
        0x55d6a5516a5446a5386a52c6a5206a5146a5086a4fc6a4f16a4e56a4d96a4cd6,
        0xa4c26a4b66a4ab6a49f6a4946a4896a47d6a4726a4676a45c6a4516a4466a43b,
        0x6a4306a4256a41a6a4106a4056a3fa6a3f06a3e56a3db6a3d06a3c66a3bc6a3b,
        0x16a3a76a39d6a3936a3896a37f6a3756a36b6a3616a3576a34e6a3446a33a6a3,
        0x316a3276a31e6a3146a30b6a3026a2f96a2ef6a2e66a2dd6a2d46a2cb6a2c26a,
        0x2b96a2b16a2a86a29f6a2966a28e6a2856a27d6a2746a26c6a2646a25b6a2536,
        0xa24b6a2436a23b6a2336a22b6a2236a21b6a2136a20c6a2046a1fc6a1f56a1ed,
        0x6a1e66a1df6a1d76a1d06a1c96a1c16a1ba6a1b36a1ac6a1a56a19e6a1986a19,
        0x16a18a6a1836a17d6a1766a1706a1696a1636a15c6a1566a1506a14a6a1436a1,
        0x3d6a1376a1316a12b6a1266a1206a11a6a1146a10f6a1096a1046a0fe6a0f96a,
        0x0f36a0ee6a0e96a0e46a0df6a0da6a0d46a0d06a0cb6a0c66a0c16a0bc6a0b86,
        0xa0b36a0ae6a0aa6a0a56a0a16a09d6a0986a0946a0906a08c6a0886a0846a080,
        0x6a07c6a0786a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a01a6a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 190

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
        checkHeight grid (reachTick 136 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 190 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 190 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 190 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 190 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 190 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 190 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P190
