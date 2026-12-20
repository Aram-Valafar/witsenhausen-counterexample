import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773f9773e4773c277392773547730a772b377250771e277168770e37705,
        0x476fbc76f1a76e6f76dbd76d0376c4376b7c76aaf769dd769077682c7674d766,
        0x6a765857649d763b3762c7761d9760ea75ffb75f0a75e1975d2675c3575b4375,
        0xa5275961758707578075691755a3754b6753c9752de751f47510c7502474f3e7,
        0x4e5a74d7774c9574bb574ad7749fa7491e748447476c74696745c1744ed7441c,
        0x7434b7427d741b0740e57401b73f5373e8d73dc873d0473c4273b8273ac373a0,
        0x67394a73890737d7737207366a735b67350373451733a1732f27324573198730,
        0xee7304472f9c72ef572e4f72dab72d0872c6672bc572b2672a87729ea7294e72,
        0x8b37281972781726e972653725bd72529724967240472372722e272253721c57,
        0x2138720ab7202071f9671f0c71e8471dfc71d7671cf071c6b71be771b6471ae1,
        0x71a60719df7195f718e071862717e571768716ec71671715f77157d715047148,
        0xc714157139e71328712b37123e711ca71157710e4710727100170f9170f2170e,
        0xb270e4370dd570d6770cfb70c8e70c2370bb870b4d70ae470a7a70a12709aa70,
        0x942708db708757080f707a970745706e07067c70619705b770554704f3704917,
        0x0431703d07037170311702b370254701f6701997013c700e070084700286ffcd,
        0x6ff726ff186febe6fe656fe0c6fdb36fd5b6fd036fcac6fc556fbff6fba86fb5,
        0x36fafe6faa96fa546fa006f9ac6f9596f9066f8b36f8616f80f6f7bd6f76c6f7,
        0x1b6f6cb6f67b6f62b6f5dc6f58d6f53e6f4ef6f4a16f4546f4066f3b96f36c6f,
        0x3206f2d46f2886f23d6f1f26f1a76f15c6f1126f0c86f07e6f0356efec6efa36,
        0xef5b6ef136eecb6ee836ee3c6edf56edaf6ed686ed226ecdc6ec966ec516ec0c,
        0x6ebc76eb836eb3f6eafb6eab76ea736ea306e9ed6e9ab6e9686e9266e8e46e8a,
        0x26e8616e8206e7df6e79e6e75d6e71d6e6dd6e69d6e65e6e61f6e5e06e5a16e5,
        0x626e5246e4e66e4a86e46a6e42c6e3ef6e3b26e3756e3396e2fc6e2c06e2846e,
        0x2486e20d6e1d26e1966e15b6e1216e0e66e0ac6e0726e0386dffe6dfc56df8b6,
        0xdf526df196dee16dea86de706de386de006ddc86dd906dd596dd226dceb6dcb4,
        0x6dc7d6dc476dc106dbda6dba46db6f6db396db046dace6da996da646da306d9f,
        0xb6d9c76d9936d95e6d92b6d8f76d8c36d8906d85d6d82a6d7f76d7c46d7926d7,
        0x5f6d72d6d6fb6d6c96d6976d6666d6346d6036d5d26d5a16d5706d53f6d50f6d,
        0x4de6d4ae6d47e6d44e6d41e6d3ef6d3bf6d3906d3616d3326d3036d2d46d2a56,
        0xd2776d2496d21a6d1ec6d1be6d1916d1636d1356d1086d0db6d0ae6d0816d054,
        0x6d0276cffb6cfce6cfa26cf766cf4a6cf1e6cef26cec76ce9b6ce706ce446ce1,
        0x96cdee6cdc36cd996cd6e6cd446cd196ccef6ccc56cc9b6cc716cc476cc1e6cb,
        0xf46cbcb6cba16cb786cb4f6cb266cafd6cad56caac6ca846ca5b6ca336ca0b6c,
        0x9e36c9bb6c9936c96c6c9446c91d6c8f56c8ce6c8a76c8806c8596c8336c80c6,
        0xc7e56c7bf6c7996c7726c74c6c7266c7006c6db6c6b56c68f6c66a6c6456c61f,
        0x6c5fa6c5d56c5b06c58b6c5676c5426c51d6c4f96c4d56c4b06c48c6c4686c44,
        0x46c4206c3fd6c3d96c3b66c3926c36f6c34c6c3286c3056c2e26c2c06c29d6c2,
        0x7a6c2586c2356c2136c1f06c1ce6c1ac6c18a6c1686c1466c1256c1036c0e26c,
        0x0c06c09f6c07e6c05c6c03b6c01a6bff96bfd96bfb86bf976bf776bf566bf366,
        0xbf166bef56bed56beb56be956be756be566be366be176bdf76bdd86bdb86bd99,
        0x6bd7a6bd5b6bd3c6bd1d6bcfe6bcdf6bcc16bca26bc846bc656bc476bc296bc0,
        0xb6bbed6bbcf6bbb16bb936bb756bb576bb3a6bb1c6baff6bae26bac46baa76ba,
        0x8a6ba6d6ba506ba336ba166b9fa6b9dd6b9c06b9a46b9886b96b6b94f6b9336b,
        0x9176b8fb6b8df6b8c36b8a76b88b6b8706b8546b8396b81d6b8026b7e76b7cc6,
        0xb7b06b7956b77a6b7606b7456b72a6b70f6b6f56b6da6b6c06b6a56b68b6b671,
        0x6b6576b63d6b6236b6096b5ef6b5d56b5bb6b5a26b5886b56e6b5556b53c6b52,
        0x26b5096b4f06b4d76b4be6b4a56b48c6b4736b45a6b4426b4296b4106b3f86b3,
        0xe06b3c76b3af6b3976b37f6b3676b34f6b3376b31f6b3076b2ef6b2d86b2c06b,
        0x2a86b2916b27a6b2626b24b6b2346b21d6b2066b1ef6b1d86b1c16b1aa6b1936,
        0xb17c6b1666b14f6b1396b1226b10c6b0f66b0e06b0c96b0b36b09d6b0876b071,
        0x6b05c6b0466b0306b01a6b0056afef6afda6afc46afaf6af9a6af856af6f6af5,
        0xa6af456af306af1b6af076aef26aedd6aec86aeb46ae9f6ae8b6ae766ae626ae,
        0x4e6ae3a6ae256ae116adfd6ade96add56adc16adae6ad9a6ad866ad736ad5f6a,
        0xd4b6ad386ad256ad116acfe6aceb6acd86acc56acb26ac9f6ac8c6ac796ac666,
        0xac536ac416ac2e6ac1b6ac096abf76abe46abd26abc06abad6ab9b6ab896ab77,
        0x6ab656ab536ab416ab306ab1e6ab0c6aafa6aae96aad76aac66aab56aaa36aa9,
        0x26aa816aa706aa5e6aa4d6aa3c6aa2b6aa1b6aa0a6a9f96a9e86a9d86a9c76a9,
        0xb66a9a66a9956a9856a9756a9656a9546a9446a9346a9246a9146a9046a8f46a,
        0x8e46a8d56a8c56a8b56a8a66a8966a8876a8776a8686a8596a8496a83a6a82b6,
        0xa81c6a80d6a7fe6a7ef6a7e06a7d16a7c26a7b46a7a56a7966a7886a7796a76b,
        0x6a75d6a74e6a7406a7326a7246a7166a7076a6f96a6ec6a6de6a6d06a6c26a6b,
        0x46a6a76a6996a68b6a67e6a6706a6636a6566a6486a63b6a62e6a6216a6146a6,
        0x076a5fa6a5ed6a5e06a5d36a5c66a5ba6a5ad6a5a16a5946a5886a57b6a56f6a,
        0x5626a5566a54a6a53e6a5326a5266a51a6a50e6a5026a4f66a4ea6a4de6a4d36,
        0xa4c76a4bc6a4b06a4a56a4996a48e6a4826a4776a46c6a4616a4566a44b6a440,
        0x6a4356a42a6a41f6a4146a40a6a3ff6a3f46a3ea6a3df6a3d56a3cb6a3c06a3b,
        0x66a3ac6a3a26a3976a38d6a3836a3796a36f6a3666a35c6a3526a3486a33f6a3,
        0x356a32c6a3226a3196a30f6a3066a2fd6a2f46a2ea6a2e16a2d86a2cf6a2c66a,
        0x2bd6a2b56a2ac6a2a36a29a6a2926a2896a2816a2786a2706a2686a25f6a2576,
        0xa24f6a2476a23f6a2376a22f6a2276a21f6a2176a20f6a2086a2006a1f86a1f1,
        0x6a1e96a1e26a1db6a1d36a1cc6a1c56a1be6a1b76a1b06a1a96a1a26a19b6a19,
        0x46a18d6a1866a1806a1796a1736a16c6a1666a15f6a1596a1536a14d6a1466a1,
        0x406a13a6a1346a12e6a1286a1236a11d6a1176a1116a10c6a1066a1016a0fb6a,
        0x0f66a0f16a0eb6a0e66a0e16a0dc6a0d76a0d26a0cd6a0c86a0c36a0bf6a0ba6,
        0xa0b56a0b16a0ac6a0a86a0a36a09f6a09b6a0966a0926a08e6a08a6a0866a082,
        0x6a07e6a07a6a0766a0736a06f6a06b6a0686a0646a0616a05e6a05a6a0576a05,
        0x46a0516a04d6a04a6a0476a0456a0426a03f6a03c6a03a6a0376a0346a0326a0,
        0x2f6a02d6a02b6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0196a0176a,
        0x0156a0146a0126a0116a00f6a00e6a00d6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fd773ef773d3773aa773737732f772df7728277219771a5771257709b7700,
        0x876f6a76ec476e1576d5f76ca276bdf76b1576a457697176899767bc766db765,
        0xf776511764287633c7624f761617607275f8175e9075d9f75cad75bbb75aca75,
        0x9d8758e8757f775708756197552b7543f75353752687517f7509774fb174ecb7,
        0x4de774d0574c2474b4574a677498b748b1747d8747007462b7455674484743b3,
        0x742e4742167414a7407f73fb673eef73e2a73d6573ca373be273b2273a64739a,
        0x8738ed738337377b736c5736107355c734aa733f9733497329b731ee73143730,
        0x9972ff072f4872ea272dfd72d5972cb672c1572b7572ad672a387299c7290072,
        0x866727cd727357269e7260872573724df7244d723bb7232a7229a7220c7217e7,
        0x20f17206671fdb71f5171ec871e4071db971d3371cad71c2971ba571b2271aa0,
        0x71a1f7199f71920718a171823717a67172a716ae71634715ba71540714c87145,
        0x0713d971363712ed7127871204711907111d710ab7103a70fc970f5970ee970e,
        0x7a70e0c70d9e70d3170cc470c5870bed70b8370b1870aaf70a46709de7097670,
        0x90e708a870842707dc7077770712706ae7064b705e87058570523704c2704617,
        0x0400703a070341702e27028370225701c87016a7010e700b1700566fffa6ff9f,
        0x6ff456feeb6fe916fe386fddf6fd876fd2f6fcd86fc806fc2a6fbd36fb7e6fb2,
        0x86fad36fa7e6fa2a6f9d66f9826f92f6f8dc6f88a6f8386f7e66f7956f7446f6,
        0xf36f6a36f6536f6036f5b46f5656f5176f4c86f47a6f42d6f3e06f3936f3466f,
        0x2fa6f2ae6f2626f2176f1cc6f1816f1376f0ed6f0a36f05a6f0116efc86ef7f6,
        0xef376eeef6eea76ee606ee196edd26ed8b6ed456ecff6ecb96ec746ec2f6ebea,
        0x6eba56eb616eb1d6ead96ea956ea526ea0f6e9cc6e9896e9476e9056e8c36e88,
        0x26e8406e7ff6e7be6e77e6e73d6e6fd6e6bd6e67e6e63e6e5ff6e5c06e5816e5,
        0x436e5056e4c76e4896e44b6e40e6e3d16e3946e3576e31b6e2de6e2a26e2666e,
        0x22b6e1ef6e1b46e1796e13e6e1046e0c96e08f6e0556e01b6dfe16dfa86df6f6,
        0xdf366defd6dec46de8c6de546de1c6dde46ddac6dd756dd3d6dd066dccf6dc98,
        0x6dc626dc2b6dbf56dbbf6db896db546db1e6dae96dab46da7f6da4a6da156d9e,
        0x16d9ad6d9786d9456d9116d8dd6d8aa6d8766d8436d8106d7dd6d7ab6d7786d7,
        0x466d7146d6e26d6b06d67e6d64d6d61b6d5ea6d5b96d5886d5586d5276d4f76d,
        0x4c66d4966d4666d4366d4066d3d76d3a86d3786d3496d31a6d2eb6d2bd6d28e6,
        0xd2606d2316d2036d1d56d1a76d17a6d14c6d11f6d0f16d0c46d0976d06a6d03e,
        0x6d0116cfe46cfb86cf8c6cf606cf346cf086cedc6ceb16ce856ce5a6ce2f6ce0,
        0x46cdd96cdae6cd836cd596cd2e6cd046ccda6ccb06cc866cc5c6cc326cc096cb,
        0xdf6cbb66cb8d6cb646cb3b6cb126cae96cac06ca986ca706ca476ca1f6c9f76c,
        0x9cf6c9a76c9806c9586c9306c9096c8e26c8bb6c8946c86d6c8466c81f6c7f96,
        0xc7d26c7ac6c7866c75f6c7396c7136c6ee6c6c86c6a26c67d6c6576c6326c60d,
        0x6c5e86c5c36c59e6c5796c5546c5306c50b6c4e76c4c36c49e6c47a6c4566c43,
        0x26c40f6c3eb6c3c76c3a46c3806c35d6c33a6c3176c2f46c2d16c2ae6c28b6c2,
        0x696c2466c2246c2026c1df6c1bd6c19b6c1796c1576c1366c1146c0f26c0d16c,
        0x0af6c08e6c06d6c04c6c02b6c00a6bfe96bfc86bfa86bf876bf666bf466bf266,
        0xbf056bee56bec56bea56be856be666be466be266be076bde76bdc86bda96bd89,
        0x6bd6a6bd4b6bd2c6bd0e6bcef6bcd06bcb16bc936bc746bc566bc386bc1a6bbf,
        0xc6bbde6bbc06bba26bb846bb666bb496bb2b6bb0e6baf06bad36bab66ba996ba,
        0x7b6ba5e6ba426ba256ba086b9eb6b9cf6b9b26b9966b9796b95d6b9416b9256b,
        0x9096b8ed6b8d16b8b56b8996b87e6b8626b8466b82b6b8106b7f46b7d96b7be6,
        0xb7a36b7886b76d6b7526b7376b71d6b7026b6e76b6cd6b6b36b6986b67e6b664,
        0x6b64a6b6306b6166b5fc6b5e26b5c86b5ae6b5956b57b6b5626b5486b52f6b51,
        0x66b4fc6b4e36b4ca6b4b16b4986b47f6b4676b44e6b4356b41d6b4046b3ec6b3,
        0xd36b3bb6b3a36b38b6b3736b35b6b3436b32b6b3136b2fb6b2e36b2cc6b2b46b,
        0x29d6b2856b26e6b2576b23f6b2286b2116b1fa6b1e36b1cc6b1b56b19f6b1886,
        0xb1716b15b6b1446b12e6b1176b1016b0eb6b0d46b0be6b0a86b0926b07c6b066,
        0x6b0516b03b6b0256b0106affa6afe56afcf6afba6afa46af8f6af7a6af656af5,
        0x06af3b6af266af116aefc6aee76aed36aebe6aeaa6ae956ae816ae6c6ae586ae,
        0x446ae2f6ae1b6ae076adf36addf6adcb6adb86ada46ad906ad7c6ad696ad556a,
        0xd426ad2e6ad1b6ad086acf46ace16acce6acbb6aca86ac956ac826ac6f6ac5d6,
        0xac4a6ac376ac256ac126ac006abed6abdb6abc96abb66aba46ab926ab806ab6e,
        0x6ab5c6ab4a6ab386ab276ab156ab036aaf26aae06aacf6aabd6aaac6aa9b6aa8,
        0x96aa786aa676aa566aa456aa346aa236aa126aa016a9f16a9e06a9cf6a9bf6a9,
        0xae6a99e6a98d6a97d6a96d6a95c6a94c6a93c6a92c6a91c6a90c6a8fc6a8ec6a,
        0x8dd6a8cd6a8bd6a8ad6a89e6a88e6a87f6a8706a8606a8516a8426a8336a8236,
        0xa8146a8056a7f66a7e76a7d96a7ca6a7bb6a7ac6a79e6a78f6a7816a7726a764,
        0x6a7556a7476a7396a72b6a71d6a70e6a7006a6f26a6e56a6d76a6c96a6bb6a6a,
        0xd6a6a06a6926a6856a6776a66a6a65c6a64f6a6426a6356a6276a61a6a60d6a6,
        0x006a5f36a5e66a5da6a5cd6a5c06a5b36a5a76a59a6a58e6a5816a5756a5696a,
        0x55c6a5506a5446a5386a52c6a5206a5146a5086a4fc6a4f06a4e46a4d96a4cd6,
        0xa4c16a4b66a4aa6a49f6a4936a4886a47d6a4726a4666a45b6a4506a4456a43a,
        0x6a42f6a4256a41a6a40f6a4046a3fa6a3ef6a3e56a3da6a3d06a3c56a3bb6a3b,
        0x16a3a76a39d6a3926a3886a37e6a3746a36b6a3616a3576a34d6a3446a33a6a3,
        0x306a3276a31d6a3146a30b6a3016a2f86a2ef6a2e66a2dd6a2d46a2cb6a2c26a,
        0x2b96a2b06a2a76a29f6a2966a28e6a2856a27d6a2746a26c6a2636a25b6a2536,
        0xa24b6a2436a23b6a2336a22b6a2236a21b6a2136a20c6a2046a1fc6a1f56a1ed,
        0x6a1e66a1de6a1d76a1d06a1c86a1c16a1ba6a1b36a1ac6a1a56a19e6a1976a19,
        0x16a18a6a1836a17d6a1766a16f6a1696a1636a15c6a1566a1506a1496a1436a1,
        0x3d6a1376a1316a12b6a1266a1206a11a6a1146a10f6a1096a1046a0fe6a0f96a,
        0x0f36a0ee6a0e96a0e46a0de6a0d96a0d46a0cf6a0cb6a0c66a0c16a0bc6a0b86,
        0xa0b36a0ae6a0aa6a0a56a0a16a09d6a0986a0946a0906a08c6a0886a0846a080,
        0x6a07c6a0786a0756a0716a06d6a06a6a0666a0636a05f6a05c6a0596a0556a05,
        0x26a04f6a04c6a0496a0466a0436a0406a03e6a03b6a0386a0366a0336a0316a0,
        0x2e6a02c6a02a6a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00f6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0046a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 189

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
        checkHeight grid (reachTick 136 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 136 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 136 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 189 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 189 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 136 189 :=
    (Slice.join 139711
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 189 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 189 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 136 189 :=
    (Slice.join 139711
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P189
