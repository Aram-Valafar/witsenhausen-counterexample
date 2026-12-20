import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfb77bedf7bd847bbb67b9897b71b7b46c7b19d7aeb57abbf7a8c47a5c,
        0xf7a2e179ffd79d2579a60797aa795077927378ff078d7f78b20788d07868e784,
        0x5c7823a7802577e1d77c2277a34778527767b774af772ef7713776f8a76de676,
        0xc4a76ab87692e767ab76631764be76352761ec7608d75f3575de375c9775b507,
        0x5a0f758d37579d7566c7553f75418752f4751d6750bb74fa574e9374d8574c7a,
        0x74b7374a7074971748757477c7468674594744a5743b9742cf741e9741057402,
        0x473f4673e6b73d9173cbb73be773b1573a4573978738ad737e47371d73659735,
        0x96734d6734177335a732a0731e77312f7307a72fc672f1472e6472db572d0972,
        0xc5d72bb372b0b72a64729be7291a72878727d77273772699725fc72560724c57,
        0x242c72394722fd72268721d372140720ae7201d71f8d71eff71e7171de571d59,
        0x71ccf71c4571bbd71b3571aaf71a29719a5719217189e7181c7179b7171b7169,
        0xc7161e715a071524714a87142d713b37133a712c171249711d27115c710e6710,
        0x7270ffe70f8a70f1870ea670e3470dc470d5470ce570c7670c0970b9b70b2f70,
        0xac370a58709ed7098370919708b070848707e07077970713706ad70648705e37,
        0x057e7051b704b770455703f37039170330702cf7026f70210701b170152700f4,
        0x70096700396ffdc6ff806ff246fec96fe6e6fe146fdba6fd616fd086fcaf6fc5,
        0x76fbff6fba86fb516fafa6faa46fa4f6f9f96f9a46f9506f8fc6f8a86f8556f8,
        0x026f7b06f75d6f70c6f6ba6f6696f6196f5c86f5786f5296f4d96f48b6f43c6f,
        0x3ee6f3a06f3536f3056f2b86f26c6f2206f1d46f1886f13d6f0f26f0a86f05e6,
        0xf0146efca6ef816ef386eeef6eea66ee5e6ee176edcf6ed886ed416ecfa6ecb4,
        0x6ec6e6ec286ebe26eb9d6eb586eb136eacf6ea8b6ea476ea036e9c06e97d6e93,
        0xa6e8f76e8b56e8736e8316e7ef6e7ae6e76d6e72c6e6ec6e6ab6e66b6e62b6e5,
        0xec6e5ac6e56d6e52e6e4f06e4b16e4736e4356e3f76e3ba6e37c6e33f6e3026e,
        0x2c66e2896e24d6e2116e1d56e19a6e15e6e1236e0e86e0ae6e0736e0396dfff6,
        0xdfc56df8b6df516df186dedf6dea66de6d6de356ddfd6ddc46dd8d6dd556dd1d,
        0x6dce66dcaf6dc786dc416dc0a6dbd46db9e6db676db326dafc6dac66da916da5,
        0xc6da276d9f26d9bd6d9896d9556d9206d8ec6d8b96d8856d8526d81e6d7eb6d7,
        0xb86d7856d7536d7206d6ee6d6bc6d68a6d6586d6266d5f56d5c36d5926d5616d,
        0x5306d4ff6d4cf6d49e6d46e6d43e6d40e6d3de6d3af6d37f6d3506d3206d2f16,
        0xd2c26d2946d2656d2366d2086d1da6d1ac6d17e6d1506d1226d0f56d0c76d09a,
        0x6d06d6d0406d0136cfe76cfba6cf8d6cf616cf356cf096cedd6ceb16ce866ce5,
        0xa6ce2f6ce046cdd86cdad6cd836cd586cd2d6cd036ccd86ccae6cc846cc5a6cc,
        0x306cc066cbdd6cbb36cb8a6cb616cb376cb0e6cae56cabd6ca946ca6b6ca436c,
        0xa1b6c9f26c9ca6c9a26c97b6c9536c92b6c9046c8dc6c8b56c88e6c8676c8406,
        0xc8196c7f26c7cc6c7a56c77f6c7586c7326c70c6c6e66c6c06c69b6c6756c64f,
        0x6c62a6c6056c5e06c5ba6c5956c5706c54c6c5276c5026c4de6c4ba6c4956c47,
        0x16c44d6c4296c4056c3e16c3be6c39a6c3776c3536c3306c30d6c2ea6c2c76c2,
        0xa46c2816c25e6c23c6c2196c1f76c1d46c1b26c1906c16e6c14c6c12a6c1086c,
        0x0e76c0c56c0a46c0826c0616c0406c01f6bffe6bfdd6bfbc6bf9b6bf7a6bf5a6,
        0xbf396bf196bef96bed86beb86be986be786be596be396be196bdf96bdda6bdbb,
        0x6bd9b6bd7c6bd5d6bd3e6bd1f6bd006bce16bcc26bca36bc856bc666bc486bc2,
        0xa6bc0b6bbed6bbcf6bbb16bb936bb756bb586bb3a6bb1c6baff6bae16bac46ba,
        0xa76ba8a6ba6d6ba506ba336ba166b9f96b9dc6b9c06b9a36b9876b96a6b94e6b,
        0x9326b9156b8f96b8dd6b8c16b8a56b88a6b86e6b8526b8376b81b6b8006b7e56,
        0xb7c96b7ae6b7936b7786b75d6b7426b7276b70d6b6f26b6d76b6bd6b6a26b688,
        0x6b66e6b6546b6396b61f6b6056b5eb6b5d16b5b86b59e6b5846b56b6b5516b53,
        0x86b51e6b5056b4ec6b4d36b4ba6b4a16b4886b46f6b4566b43d6b4256b40c6b3,
        0xf46b3db6b3c36b3aa6b3926b37a6b3626b34a6b3326b31a6b3026b2ea6b2d36b,
        0x2bb6b2a36b28c6b2746b25d6b2466b22e6b2176b2006b1e96b1d26b1bb6b1a46,
        0xb18e6b1776b1606b14a6b1336b11d6b1066b0f06b0da6b0c36b0ad6b0976b081,
        0x6b06b6b0556b0406b02a6b0146afff6afe96afd36afbe6afa96af936af7e6af6,
        0x96af546af3f6af2a6af156af006aeeb6aed66aec26aead6ae986ae846ae706ae,
        0x5b6ae476ae336ae1e6ae0a6adf66ade26adce6adba6ada76ad936ad7f6ad6b6a,
        0xd586ad446ad316ad1d6ad0a6acf76ace46acd06acbd6acaa6ac976ac846ac716,
        0xac5f6ac4c6ac396ac276ac146ac016abef6abdd6abca6abb86aba66ab946ab82,
        0x6ab6f6ab5d6ab4c6ab3a6ab286ab166ab046aaf36aae16aad06aabe6aaad6aa9,
        0xb6aa8a6aa796aa686aa576aa466aa356aa246aa136aa026a9f16a9e06a9d06a9,
        0xbf6a9af6a99e6a98e6a97d6a96d6a95d6a94c6a93c6a92c6a91c6a90c6a8fc6a,
        0x8ec6a8dc6a8cd6a8bd6a8ad6a89e6a88e6a87f6a86f6a8606a8516a8416a8326,
        0xa8236a8146a8056a7f66a7e76a7d86a7c96a7ba6a7ac6a79d6a78e6a7806a771,
        0x6a7636a7556a7466a7386a72a6a71c6a70e6a6ff6a6f16a6e46a6d66a6c86a6b,
        0xa6a6ac6a69f6a6916a6836a6766a6696a65b6a64e6a6416a6336a6266a6196a6,
        0x0c6a5ff6a5f26a5e56a5d86a5cb6a5bf6a5b26a5a56a5996a58c6a5806a5736a,
        0x5676a55b6a54e6a5426a5366a52a6a51e6a5126a5066a4fa6a4ee6a4e36a4d76,
        0xa4cb6a4c06a4b46a4a86a49d6a4926a4866a47b6a4706a4656a4596a44e6a443,
        0x6a4386a42e6a4236a4186a40d6a4026a3f86a3ed6a3e36a3d86a3ce6a3c36a3b,
        0x96a3af6a3a56a39a6a3906a3866a37c6a3726a3686a35f6a3556a34b6a3416a3,
        0x386a32e6a3256a31b6a3126a3096a2ff6a2f66a2ed6a2e46a2db6a2d26a2c96a,
        0x2c06a2b76a2ae6a2a56a29d6a2946a28b6a2836a27a6a2726a26a6a2616a2596,
        0xa2516a2496a2416a2386a2306a2296a2216a2196a2116a2096a2026a1fa6a1f2,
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
        0x7bfdb7bf4a7be2f7bc9a7ba9b7b84c7b5bc7b2fd7b0217ad317aa387a7417a45,
        0x07a16779e8979bbb798fe79651793b77912b78eb278c4a789f3787aa78570783,
        0x477812b77f1d77d1c77b277793f7776377592773cc772107705e76eb576d1676,
        0xb7f769f17686a766ec76575764067629d7613b75fe075e8b75d3b75bf275aae7,
        0x59707583775703755d4754aa7538575264751477502f74f1b74e0b74cfe74bf6,
        0x74af1749f0748f2747f8747007460c7451c7442e743437425b741767409473fb,
        0x573ed873dfd73d2573c5073b7d73aad739de739127384873780736bb735f7735,
        0x3673476733b8732fd732437318b730d47302072f6d72ebc72e0c72d5f72cb272,
        0xc0872b5f72ab772a117296c728c97282772787726e77264a725ad72512724787,
        0x23e072348722b27221d7218a720f77206571fd571f4671eb871e2b71d9e71d13,
        0x71c8a71c0171b7971af271a6c719e771962718df7185d717dc7175b716dc7165,
        0xd715df71562714e67146a713f071376712fd712857120e7119771121710ac710,
        0x3770fc470f5170edf70e6d70dfc70d8c70d1c70cae70c3f70bd270b6570af970,
        0xa8d70a22709b87094e708e57087c70814707ad70746706e07067a70615705b07,
        0x054c704e97048670424703c270360702ff7029f7023f701e07018170123700c5,
        0x700687000b6ffae6ff526fef76fe9c6fe416fde76fd8d6fd346fcdb6fc836fc2,
        0xb6fbd36fb7c6fb256facf6fa796fa246f9cf6f97a6f9266f8d26f87f6f82b6f7,
        0xd96f7866f7346f6e36f6926f6416f5f06f5a06f5506f5016f4b26f4636f4156f,
        0x3c76f3796f32c6f2df6f2926f2466f1fa6f1ae6f1636f1186f0cd6f0836f0386,
        0xefef6efa56ef5c6ef136eecb6ee826ee3a6edf36edab6ed646ed1d6ecd76ec91,
        0x6ec4b6ec056ebc06eb7a6eb366eaf16eaad6ea696ea256e9e16e99e6e95b6e91,
        0x96e8d66e8946e8526e8106e7cf6e78e6e74d6e70c6e6cb6e68b6e64b6e60b6e5,
        0xcc6e58d6e54e6e50f6e4d06e4926e4546e4166e3d86e39b6e35e6e3216e2e46e,
        0x2a76e26b6e22f6e1f36e1b76e17c6e1416e1066e0cb6e0906e0566e01c6dfe26,
        0xdfa86df6e6df356defc6dec36de8a6de516de196dde06dda86dd716dd396dd02,
        0x6dcca6dc936dc5c6dc266dbef6dbb96db826db4c6db176dae16daac6da766da4,
        0x16da0c6d9d86d9a36d96f6d93a6d9066d8d26d89f6d86b6d8386d8056d7d26d7,
        0x9f6d76c6d7396d7076d6d56d6a36d6716d63f6d60d6d5dc6d5ab6d57a6d5496d,
        0x5186d4e76d4b76d4866d4566d4266d3f66d3c66d3976d3676d3386d3096d2da6,
        0xd2ab6d27c6d24e6d21f6d1f16d1c36d1956d1676d1396d10c6d0de6d0b16d084,
        0x6d0576d02a6cffd6cfd06cfa46cf776cf4b6cf1f6cef36cec76ce9b6ce706ce4,
        0x46ce196cdee6cdc36cd986cd6d6cd426cd186cced6ccc36cc996cc6f6cc456cc,
        0x1b6cbf16cbc86cb9e6cb756cb4c6cb236cafa6cad16caa86ca806ca576ca2f6c,
        0xa076c9de6c9b66c98e6c9676c93f6c9176c8f06c8c96c8a16c87a6c8536c82c6,
        0xc8066c7df6c7b86c7926c76c6c7456c71f6c6f96c6d36c6ae6c6886c6626c63d,
        0x6c6176c5f26c5cd6c5a86c5836c55e6c5396c5156c4f06c4cc6c4a76c4836c45,
        0xf6c43b6c4176c3f36c3cf6c3ac6c3886c3656c3416c31e6c2fb6c2d86c2b56c2,
        0x926c2706c24d6c22a6c2086c1e56c1c36c1a16c17f6c15d6c13b6c1196c0f86c,
        0x0d66c0b46c0936c0726c0506c02f6c00e6bfed6bfcc6bfab6bf8b6bf6a6bf4a6,
        0xbf296bf096bee96bec86bea86be886be686be496be296be096bdea6bdca6bdab,
        0x6bd8c6bd6c6bd4d6bd2e6bd0f6bcf06bcd26bcb36bc946bc766bc576bc396bc1,
        0xb6bbfc6bbde6bbc06bba26bb846bb676bb496bb2b6bb0e6baf06bad36bab56ba,
        0x986ba7b6ba5e6ba416ba246ba076b9eb6b9ce6b9b16b9956b9786b95c6b9406b,
        0x9236b9076b8eb6b8cf6b8b36b8986b87c6b8606b8456b8296b80e6b7f26b7d76,
        0xb7bc6b7a16b7866b76b6b7506b7356b71a6b6ff6b6e56b6ca6b6b06b6956b67b,
        0x6b6616b6466b62c6b6126b5f86b5de6b5c56b5ab6b5916b5786b55e6b5456b52,
        0xb6b5126b4f96b4df6b4c66b4ad6b4946b47b6b4626b44a6b4316b4186b4006b3,
        0xe76b3cf6b3b76b39e6b3866b36e6b3566b33e6b3266b30e6b2f66b2de6b2c76b,
        0x2af6b2986b2806b2696b2516b23a6b2236b20c6b1f56b1de6b1c76b1b06b1996,
        0xb1826b16b6b1556b13e6b1286b1116b0fb6b0e56b0cf6b0b86b0a26b08c6b076,
        0x6b0606b04a6b0356b01f6b0096aff46afde6afc96afb36af9e6af896af736af5,
        0xe6af496af346af1f6af0a6aef66aee16aecc6aeb76aea36ae8e6ae7a6ae656ae,
        0x516ae3d6ae296ae146ae006adec6add86adc46adb06ad9d6ad896ad756ad626a,
        0xd4e6ad3b6ad276ad146ad006aced6acda6acc76acb46aca16ac8e6ac7b6ac686,
        0xac556ac436ac306ac1d6ac0b6abf86abe66abd36abc16abaf6ab9d6ab8b6ab78,
        0x6ab666ab556ab436ab316ab1f6ab0d6aafc6aaea6aad86aac76aab56aaa46aa9,
        0x36aa826aa706aa5f6aa4e6aa3d6aa2c6aa1b6aa0a6a9f96a9e96a9d86a9c76a9,
        0xb76a9a66a9966a9856a9756a9656a9546a9446a9346a9246a9146a9046a8f46a,
        0x8e46a8d56a8c56a8b56a8a66a8966a8866a8776a8686a8586a8496a83a6a82b6,
        0xa81b6a80c6a7fd6a7ee6a7df6a7d16a7c26a7b36a7a46a7966a7876a7796a76a,
        0x6a75c6a74d6a73f6a7316a7236a7156a7076a6f86a6eb6a6dd6a6cf6a6c16a6b,
        0x36a6a66a6986a68a6a67d6a66f6a6626a6546a6476a63a6a62d6a6206a6126a6,
        0x056a5f86a5eb6a5df6a5d26a5c56a5b86a5ac6a59f6a5926a5866a57a6a56d6a,
        0x5616a5556a5486a53c6a5306a5246a5186a50c6a5006a4f46a4e86a4dd6a4d16,
        0xa4c56a4ba6a4ae6a4a36a4976a48c6a4816a4756a46a6a45f6a4546a4496a43e,
        0x6a4336a4286a41d6a4126a4086a3fd6a3f26a3e86a3dd6a3d36a3c96a3be6a3b,
        0x46a3aa6a3a06a3956a38b6a3816a3776a36d6a3646a35a6a3506a3466a33d6a3,
        0x336a32a6a3206a3176a30d6a3046a2fb6a2f16a2e86a2df6a2d66a2cd6a2c46a,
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

private def grid := tile 136 208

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
        checkHeight grid (reachTick 136 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 208 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 208 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P208
