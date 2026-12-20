import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfd75bf275be175bc975baa75b8575b5975b2775aef75ab075a6b75a2,
        0x1759d07597a7591f758bf75859757ef757807570d756957561a7559b75518754,
        0x91754087537b752eb75259751c47512c7509374ff774f5a74ebb74e1a74d7874,
        0xcd474c2f74b8974ae374a3b74993748e97484074795746eb7464074595744ea7,
        0x443f74393742e87423d74192740e87403d73f9373ee973e4073d9773cee73c46,
        0x73b9e73af873a51739ab7390673861737be7371a73678735d67353573494733f,
        0x573356732b87321a7317e730e27304772fad72f1372e7b72de372d4c72cb572c,
        0x2072b8b72af872a65729d272941728b072820727917270372676725e97255d72,
        0x4d272448723be72335722ad72226721a07211a720957201171f8d71f0a71e887,
        0x1e0771d8671d0671c8771c0971b8b71b0e71a9271a167199b71921718a77182e,
        0x717b67173e716c771651715db71566714f17147d7140a7139771325712b47124,
        0x3711d371163710f4710867101870fab70f3e70ed270e6670dfb70d9070d2670c,
        0xbd70c5470bec70b8470b1d70ab670a4f709ea7098470920708bb70858707f470,
        0x7917072f706cd7066c7060b705aa7054b704eb7048c7042d703cf70371703147,
        0x02b77025b701ff701a370148700ed70093700396ffe06ff876ff2e6fed66fe7e,
        0x6fe266fdcf6fd796fd226fccc6fc776fc226fbcd6fb796fb246fad16fa7d6fa2,
        0xb6f9d86f9866f9346f8e26f8916f8406f7f06f7a06f7506f7006f6b16f6626f6,
        0x146f5c66f5786f52a6f4dd6f4906f4446f3f76f3ab6f3606f3146f2c96f27f6f,
        0x2346f1ea6f1a06f1576f10d6f0c46f07c6f0336efeb6efa36ef5c6ef156eece6,
        0xee876ee406edfa6edb46ed6f6ed296ece46ec9f6ec5b6ec176ebd36eb8f6eb4b,
        0x6eb086eac56ea826ea3f6e9fd6e9bb6e9796e9386e8f66e8b56e8746e8346e7f,
        0x36e7b36e7736e7346e6f46e6b56e6766e6376e5f96e5ba6e57c6e53e6e5016e4,
        0xc36e4866e4496e40c6e3d06e3936e3576e31b6e2df6e2a46e2686e22d6e1f26e,
        0x1b86e17d6e1436e1096e0cf6e0956e05b6e0226dfe96dfb06df776df3f6df066,
        0xdece6de966de5e6de266ddef6ddb86dd806dd4a6dd136dcdc6dca66dc706dc3a,
        0x6dc046dbce6db996db636db2e6daf96dac46da906da5b6da276d9f36d9bf6d98,
        0xb6d9576d9246d8f06d8bd6d88a6d8576d8256d7f26d7c06d78e6d75c6d72a6d6,
        0xf86d6c66d6956d6646d6336d6026d5d16d5a06d5706d53f6d50f6d4df6d4af6d,
        0x47f6d4506d4206d3f16d3c26d3936d3646d3356d3066d2d86d2a96d27b6d24d6,
        0xd21f6d1f16d1c46d1966d1696d13b6d10e6d0e16d0b46d0886d05b6d02f6d002,
        0x6cfd66cfaa6cf7e6cf526cf276cefb6ced06cea46ce796ce4e6ce236cdf86cdc,
        0xe6cda36cd796cd4e6cd246ccfa6ccd06cca66cc7d6cc536cc2a6cc006cbd76cb,
        0xae6cb856cb5c6cb336cb0b6cae26caba6ca926ca696ca416ca196c9f26c9ca6c,
        0x9a26c97b6c9536c92c6c9056c8de6c8b76c8906c8696c8436c81c6c7f66c7cf6,
        0xc7a96c7836c75d6c7376c7126c6ec6c6c66c6a16c67c6c6566c6316c60c6c5e7,
        0x6c5c26c59e6c5796c5546c5306c50c6c4e76c4c36c49f6c47b6c4586c4346c41,
        0x06c3ed6c3c96c3a66c3836c35f6c33c6c3196c2f76c2d46c2b16c28f6c26c6c2,
        0x4a6c2276c2056c1e36c1c16c19f6c17d6c15c6c13a6c1186c0f76c0d66c0b46c,
        0x0936c0726c0516c0306c00f6bfef6bfce6bfad6bf8d6bf6c6bf4c6bf2c6bf0c6,
        0xbeec6becc6beac6be8c6be6c6be4d6be2d6be0e6bdef6bdcf6bdb06bd916bd72,
        0x6bd536bd346bd156bcf76bcd86bcba6bc9b6bc7d6bc5f6bc406bc226bc046bbe,
        0x66bbc86bbab6bb8d6bb6f6bb526bb346bb176bafa6badc6babf6baa26ba856ba,
        0x686ba4b6ba2f6ba126b9f56b9d96b9bc6b9a06b9846b9686b94b6b92f6b9136b,
        0x8f76b8dc6b8c06b8a46b8896b86d6b8526b8366b81b6b8006b7e46b7c96b7ae6,
        0xb7936b7786b75e6b7436b7286b70e6b6f36b6d96b6be6b6a46b68a6b6706b656,
        0x6b63c6b6226b6086b5ee6b5d46b5bb6b5a16b5886b56e6b5556b53c6b5226b50,
        0x96b4f06b4d76b4be6b4a56b48c6b4746b45b6b4426b42a6b4116b3f96b3e16b3,
        0xc86b3b06b3986b3806b3686b3506b3386b3206b3096b2f16b2d96b2c26b2aa6b,
        0x2936b27c6b2646b24d6b2366b21f6b2086b1f16b1da6b1c36b1ac6b1966b17f6,
        0xb1696b1526b13c6b1256b10f6b0f96b0e36b0cc6b0b66b0a06b08a6b0756b05f,
        0x6b0496b0336b01e6b0086aff36afdd6afc86afb36af9e6af886af736af5e6af4,
        0x96af346af1f6af0b6aef66aee16aecd6aeb86aea46ae8f6ae7b6ae666ae526ae,
        0x3e6ae2a6ae166ae026adee6adda6adc66adb26ad9f6ad8b6ad776ad646ad506a,
        0xd3d6ad2a6ad166ad036acf06acdd6acca6acb76aca46ac916ac7e6ac6b6ac596,
        0xac466ac346ac216ac0f6abfc6abea6abd76abc56abb36aba16ab8f6ab7d6ab6b,
        0x6ab596ab476ab356ab246ab126ab006aaef6aadd6aacc6aabb6aaa96aa986aa8,
        0x76aa766aa656aa546aa436aa326aa216aa106a9ff6a9ee6a9de6a9cd6a9bd6a9,
        0xac6a99c6a98b6a97b6a96b6a95b6a94b6a93b6a92b6a91b6a90b6a8fb6a8eb6a,
        0x8db6a8cc6a8bc6a8ac6a89d6a88d6a87e6a86f6a85f6a8506a8416a8326a8236,
        0xa8146a8056a7f66a7e76a7d86a7c96a7bb6a7ac6a79d6a78f6a7806a7726a763,
        0x6a7556a7476a7396a72a6a71c6a70e6a7006a6f26a6e56a6d76a6c96a6bb6a6a,
        0xe6a6a06a6926a6856a6776a66a6a65d6a64f6a6426a6356a6286a61b6a60e6a6,
        0x016a5f46a5e76a5da6a5cd6a5c16a5b46a5a76a59b6a58e6a5826a5766a5696a,
        0x55d6a5516a5456a5396a52c6a5206a5156a5096a4fd6a4f16a4e56a4da6a4ce6,
        0xa4c26a4b76a4ab6a4a06a4956a4896a47e6a4736a4686a45d6a4526a4476a43c,
        0x6a4316a4266a41b6a4106a4066a3fb6a3f16a3e66a3dc6a3d16a3c76a3bd6a3b,
        0x26a3a86a39e6a3946a38a6a3806a3766a36c6a3626a3596a34f6a3456a33c6a3,
        0x326a3296a31f6a3166a30c6a3036a2fa6a2f16a2e86a2df6a2d66a2cd6a2c46a,
        0x2bb6a2b26a2a96a2a16a2986a28f6a2876a27e6a2766a26e6a2656a25d6a2556,
        0xa24d6a2456a23d6a2356a22d6a2256a21d6a2156a20d6a2066a1fe6a1f76a1ef,
        0x6a1e86a1e06a1d96a1d26a1ca6a1c36a1bc6a1b56a1ae6a1a76a1a06a1996a19,
        0x26a18c6a1856a17e6a1786a1716a16b6a1646a15e6a1586a1526a14b6a1456a1,
        0x3f6a1396a1336a12d6a1276a1226a11c6a1166a1106a10b6a1056a1006a0fa6a,
        0x0f56a0f06a0eb6a0e56a0e06a0db6a0d66a0d16a0cc6a0c76a0c36a0be6a0b96,
        0xa0b56a0b06a0ab6a0a76a0a36a09e6a09a6a0966a0926a08d6a0896a0856a081,
        0x6a07e6a07a6a0766a0726a06f6a06b6a0676a0646a0616a05d6a05a6a0576a05,
        0x36a0506a04d6a04a6a0476a0446a0416a03f6a03c6a0396a0376a0346a0326a0,
        0x2f6a02d6a02b6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bfe75bf775bea75bd575bba75b9875b6f75b4075b0b75acf75a8d75a46759f,
        0x8759a57594d758ef7588c75824757b875746756d175658755da75559754d4754,
        0x4c753c175333752a27520e75178750df7504574fa874f0a74e6a74dc874d2674,
        0xc8174bdc74b3674a8e749e67493e74894747ea7474074695745ea7453f744947,
        0x43e97433e74292741e77413d7409273fe873f3e73e9473deb73d4273c9a73bf2,
        0x73b4b73aa4739fe73958738b37380f7376c736c97362773585734e473444733a,
        0x57330773269731cc731307309472ffa72f6072ec772e2e72d9772d0072c6a72b,
        0xd572b4172aae72a1b72989728f872868727d97274a726bc7262f725a37251772,
        0x48d7240372379722f172269721e37215c720d77205271fcf71f4b71ec971e477,
        0x1dc671d4671cc771c4871bca71b4c71ad071a54719d87195e718e47186a717f2,
        0x7177a717027168c71615715a07152b714b771443713d17135e712ed7127b7120,
        0xb7119b7112c710bd7104f70fe170f7470f0870e9c70e3070dc670d5b70cf270c,
        0x8870c2070bb870b5070ae970a8270a1c709b770952708ed7088970826707c370,
        0x760706fe7069c7063b705db7057a7051b704bb7045c703fe703a070343702e67,
        0x02897022d701d1701767011b700c0700667000c6ffb36ff5a6ff026feaa6fe52,
        0x6fdfb6fda46fd4d6fcf76fca26fc4c6fbf76fba36fb4e6fafb6faa76fa546fa0,
        0x16f9af6f95d6f90b6f8ba6f8696f8186f7c86f7786f7286f6d96f68a6f63b6f5,
        0xed6f59f6f5516f5046f4b66f46a6f41d6f3d16f3856f33a6f2ef6f2a46f2596f,
        0x20f6f1c56f17b6f1326f0e96f0a06f0576f00f6efc76ef806ef386eef16eeaa6,
        0xee646ee1d6edd76ed926ed4c6ed076ecc26ec7d6ec396ebf56ebb16eb6d6eb29,
        0x6eae66eaa36ea616ea1e6e9dc6e99a6e9586e9176e8d66e8956e8546e8146e7d,
        0x36e7936e7546e7146e6d56e6966e6576e6186e5da6e59b6e55d6e5206e4e26e4,
        0xa56e4676e42b6e3ee6e3b16e3756e3396e2fd6e2c26e2866e24b6e2106e1d56e,
        0x19a6e1606e1266e0ec6e0b26e0786e03f6e0056dfcc6df936df5b6df226deea6,
        0xdeb26de7a6de426de0b6ddd36dd9c6dd656dd2e6dcf86dcc16dc8b6dc556dc1f,
        0x6dbe96dbb36db7e6db496db146dadf6daaa6da756da416da0d6d9d96d9a56d97,
        0x16d93e6d90a6d8d76d8a46d8716d83e6d80c6d7d96d7a76d7756d7436d7116d6,
        0xdf6d6ae6d67c6d64b6d61a6d5e96d5b86d5886d5576d5276d4f76d4c76d4976d,
        0x4676d4386d4086d3d96d3aa6d37b6d34c6d31d6d2ef6d2c06d2926d2646d2366,
        0xd2086d1da6d1ad6d17f6d1526d1256d0f86d0cb6d09e6d0716d0456d0196cfec,
        0x6cfc06cf946cf686cf3c6cf116cee56ceba6ce8f6ce646ce396ce0e6cde36cdb,
        0x86cd8e6cd646cd396cd0f6cce56ccbb6cc926cc686cc3e6cc156cbec6cbc36cb,
        0x9a6cb716cb486cb1f6caf76cace6caa66ca7d6ca556ca2d6ca056c9de6c9b66c,
        0x98e6c9676c9406c9186c8f16c8ca6c8a36c87d6c8566c82f6c8096c7e36c7bc6,
        0xc7966c7706c74a6c7246c6ff6c6d96c6b46c68e6c6696c6446c61f6c5fa6c5d5,
        0x6c5b06c58b6c5676c5426c51e6c4fa6c4d56c4b16c48d6c4696c4466c4226c3f,
        0xe6c3db6c3b86c3946c3716c34e6c32b6c3086c2e56c2c36c2a06c27d6c25b6c2,
        0x396c2166c1f46c1d26c1b06c18e6c16d6c14b6c1296c1086c0e66c0c56c0a46c,
        0x0836c0626c0416c0206bfff6bfde6bfbe6bf9d6bf7d6bf5c6bf3c6bf1c6befc6,
        0xbedc6bebc6be9c6be7c6be5d6be3d6be1e6bdfe6bddf6bdc06bda16bd816bd62,
        0x6bd446bd256bd066bce76bcc96bcaa6bc8c6bc6e6bc4f6bc316bc136bbf56bbd,
        0x76bbba6bb9c6bb7e6bb616bb436bb266bb086baeb6bace6bab16ba946ba776ba,
        0x5a6ba3d6ba206ba046b9e76b9cb6b9ae6b9926b9766b9596b93d6b9216b9056b,
        0x8e96b8ce6b8b26b8966b87b6b85f6b8446b8286b80d6b7f26b7d76b7bc6b7a16,
        0xb7866b76b6b7506b7366b71b6b7006b6e66b6cc6b6b16b6976b67d6b6636b649,
        0x6b62f6b6156b5fb6b5e16b5c86b5ae6b5946b57b6b5616b5486b52f6b5166b4f,
        0xd6b4e46b4cb6b4b26b4996b4806b4676b44f6b4366b41e6b4056b3ed6b3d46b3,
        0xbc6b3a46b38c6b3746b35c6b3446b32c6b3146b2fd6b2e56b2cd6b2b66b29f6b,
        0x2876b2706b2596b2416b22a6b2136b1fc6b1e56b1cf6b1b86b1a16b18a6b1746,
        0xb15d6b1476b1306b11a6b1046b0ee6b0d76b0c16b0ab6b0956b0806b06a6b054,
        0x6b03e6b0296b0136affe6afe86afd36afbd6afa86af936af7e6af696af546af3,
        0xf6af2a6af156af006aeec6aed76aec26aeae6ae996ae856ae716ae5c6ae486ae,
        0x346ae206ae0c6adf86ade46add06adbc6ada96ad956ad816ad6e6ad5a6ad476a,
        0xd336ad206ad0d6acfa6ace66acd36acc06acad6ac9a6ac886ac756ac626ac4f6,
        0xac3d6ac2a6ac186ac056abf36abe16abce6abbc6abaa6ab986ab866ab746ab62,
        0x6ab506ab3e6ab2d6ab1b6ab096aaf86aae66aad56aac36aab26aaa16aa8f6aa7,
        0xe6aa6d6aa5c6aa4b6aa3a6aa296aa186aa086a9f76a9e66a9d66a9c56a9b56a9,
        0xa46a9946a9836a9736a9636a9536a9436a9336a9236a9136a9036a8f36a8e36a,
        0x8d36a8c46a8b46a8a56a8956a8866a8766a8676a8586a8486a8396a82a6a81b6,
        0xa80c6a7fd6a7ee6a7df6a7d16a7c26a7b36a7a56a7966a7876a7796a76b6a75c,
        0x6a74e6a7406a7326a7236a7156a7076a6f96a6eb6a6de6a6d06a6c26a6b46a6a,
        0x76a6996a68c6a67e6a6716a6636a6566a6496a63c6a62e6a6216a6146a6076a5,
        0xfa6a5ed6a5e16a5d46a5c76a5ba6a5ae6a5a16a5956a5886a57c6a56f6a5636a,
        0x5576a54b6a53f6a5336a5266a51b6a50f6a5036a4f76a4eb6a4df6a4d46a4c86,
        0xa4bd6a4b16a4a66a49a6a48f6a4846a4786a46d6a4626a4576a44c6a4416a436,
        0x6a42b6a4216a4166a40b6a4006a3f66a3eb6a3e16a3d66a3cc6a3c26a3b76a3a,
        0xd6a3a36a3996a38f6a3856a37b6a3716a3676a35d6a3546a34a6a3406a3376a3,
        0x2d6a3246a31a6a3116a3086a2ff6a2f56a2ec6a2e36a2da6a2d16a2c86a2bf6a,
        0x2b66a2ae6a2a56a29c6a2946a28b6a2836a27a6a2726a2696a2616a2596a2516,
        0xa2496a2416a2396a2316a2296a2216a2196a2116a20a6a2026a1fa6a1f36a1eb,
        0x6a1e46a1dd6a1d56a1ce6a1c76a1c06a1b96a1b16a1aa6a1a46a19d6a1966a18,
        0xf6a1886a1826a17b6a1756a16e6a1686a1616a15b6a1556a14e6a1486a1426a1,
        0x3c6a1366a1306a12a6a1246a11f6a1196a1136a10e6a1086a1036a0fd6a0f86a,
        0x0f26a0ed6a0e86a0e36a0de6a0d96a0d46a0cf6a0ca6a0c56a0c06a0bb6a0b76,
        0xa0b26a0ae6a0a96a0a56a0a06a09c6a0986a0946a08f6a08b6a0876a0836a07f,
        0x6a07c6a0786a0746a0706a06d6a0696a0666a0626a05f6a05c6a0586a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03d6a03b6a0386a0356a0336a0306a0,
        0x2e6a02c6a0296a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 183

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
        checkHeight grid (reachTick 136 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 136 183 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 183 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 136 183 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 183 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 183 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 183 :=
    (Slice.join 139711
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 183 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 183 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 183 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 183 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P183
