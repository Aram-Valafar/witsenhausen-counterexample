import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P250

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000867e38678d866ff8663f8654f86439862fb861a18602e85ea685d0e85b6,
        0xc859c2858128565f854ad852fc8514f84fa584dff84c6084ac784934847a7846,
        0x21844a28432a841ba8404f83eec83d8f83c3a83aea839a28385f83722835eb83,
        0x4ba8338f83269831488302c82f1682e0482cf682bee82aea829ea828ee827f68,
        0x270382613825278243f8235a822788219a820bf81fe881f1381e4281d7381ca7,
        0x81bde81b1881a5481993818d4818188175e816a7815f28153f8148e813df8133,
        0x381288811e0811398109580ff280f5180eb280e1480d7880cde80c4680baf80b,
        0x1a80a86809f480963808d480846807ba8072f806a58061c805958050f8048b80,
        0x40880385803048028580206801888010c80091800167ff9d7ff257feae7fe387,
        0xfdc37fd4e7fcdb7fc697fbf87fb877fb187faa97fa3b7f9ce7f9627f8f77f88c,
        0x7f8237f7ba7f7527f6eb7f6847f61e7f5b97f5557f4f17f48e7f42c7f3cb7f36,
        0xa7f30a7f2aa7f24c7f1ed7f1907f1337f0d77f07b7f0207efc67ef6c7ef137ee,
        0xba7ee627ee0a7edb37ed5d7ed077ecb27ec5d7ec097ebb57eb627eb0f7eabd7e,
        0xa6b7ea1a7e9c97e9797e9297e8d97e88a7e83c7e7ee7e7a07e7537e7077e6bb7,
        0xe66f7e6237e5d87e58e7e5447e4fa7e4b17e4687e4207e3d77e3907e3487e301,
        0x7e2bb7e2757e22f7e1e97e1a47e1607e11b7e0d77e0937e0507e00d7dfca7df8,
        0x87df467df047dec37de827de417de017ddc17dd817dd427dd037dcc47dc857dc,
        0x477dc097dbcc7db8e7db517db147dad87da9c7da607da247d9e97d9ae7d9737d,
        0x9387d8fe7d8c47d88a7d8517d8187d7df7d7a67d76d7d7357d6fd7d6c57d68e7,
        0xd6577d6207d5e97d5b27d57c7d5467d5107d4db7d4a57d4707d43b7d4067d3d2,
        0x7d39e7d36a7d3367d3027d2cf7d29b7d2687d2367d2037d1d17d19f7d16d7d13,
        0xb7d1097d0d87d0a77d0767d0457d0147cfe47cfb47cf847cf547cf247cef57ce,
        0xc67ce977ce687ce397ce0b7cddc7cdae7cd807cd527cd247ccf77ccca7cc9d7c,
        0xc707cc437cc167cbea7cbbd7cb917cb657cb397cb0e7cae27cab77ca8c7ca617,
        0xca367ca0b7c9e17c9b67c98c7c9627c9387c90e7c8e47c8bb7c8927c8687c83f,
        0x7c8167c7ee7c7c57c79d7c7747c74c7c7247c6fc7c6d47c6ad7c6857c65e7c63,
        0x77c60f7c5e97c5c27c59b7c5747c54e7c5287c5027c4db7c4b67c4907c46a7c4,
        0x457c41f7c3fa7c3d57c3b07c38b7c3667c3417c31d7c2f87c2d47c2b07c28c7c,
        0x2687c2447c2207c1fd7c1d97c1b67c1937c16f7c14c7c12a7c1077c0e47c0c17,
        0xc09f7c07d7c05a7c0387c0167bff47bfd27bfb17bf8f7bf6e7bf4c7bf2b7bf0a,
        0x7bee97bec87bea77be867be667be457be257be047bde47bdc47bda47bd847bd6,
        0x47bd447bd257bd057bce57bcc67bca77bc887bc697bc4a7bc2b7bc0c7bbed7bb,
        0xcf7bbb07bb927bb737bb557bb377bb197bafb7badd7babf7baa27ba847ba667b,
        0xa497ba2c7ba0e7b9f17b9d47b9b77b99a7b97d7b9617b9447b9277b90b7b8ef7,
        0xb8d27b8b67b89a7b87e7b8627b8467b82a7b80e7b7f37b7d77b7bc7b7a07b785,
        0x7b76a7b74f7b7337b7187b6fe7b6e37b6c87b6ad7b6937b6787b65e7b6437b62,
        0x97b60f7b5f47b5da7b5c07b5a67b58d7b5737b5597b53f7b5267b50c7b4f37b4,
        0xda7b4c07b4a77b48e7b4757b45c7b4437b42a7b4117b3f97b3e07b3c77b3af7b,
        0x3977b37e7b3667b34e7b3367b31d7b3057b2ee7b2d67b2be7b2a67b28e7b2777,
        0xb25f7b2487b2307b2197b2027b1eb7b1d37b1bc7b1a57b18e7b1787b1617b14a,
        0x7b1337b11d7b1067b0f07b0d97b0c37b0ad7b0967b0807b06a7b0547b03e7b02,
        0x87b0127affc7afe77afd17afbb7afa67af907af7b7af657af507af3b7af267af,
        0x117aefb7aee67aed17aebd7aea87ae937ae7e7ae697ae557ae407ae2c7ae177a,
        0xe037adef7adda7adc67adb27ad9e7ad8a7ad767ad627ad4e7ad3a7ad277ad137,
        0xacff7acec7acd87acc57acb17ac9e7ac8b7ac777ac647ac517ac3e7ac2b7ac18,
        0x7ac057abf27abdf7abcc7abba7aba77ab947ab827ab6f7ab5d7ab4a7ab387ab2,
        0x67ab137ab017aaef7aadd7aacb7aab97aaa77aa957aa837aa727aa607aa4e7aa,
        0x3d7aa2b7aa197aa087a9f77a9e57a9d47a9c37a9b17a9a07a98f7a97e7a96d7a,
        0x95c7a94b7a93a7a9297a9187a9087a8f77a8e67a8d67a8c57a8b57a8a47a8947,
        0xa8847a8737a8637a8537a8437a8337a8227a8127a8027a7f37a7e37a7d37a7c3,
        0x7a7b37a7a47a7947a7847a7757a7657a7567a7477a7377a7287a7197a7097a6f,
        0xa7a6eb7a6dc7a6cd7a6be7a6af7a6a07a6917a6827a6747a6657a6567a6487a6,
        0x397a62a7a61c7a60e7a5ff7a5f17a5e27a5d47a5c67a5b87a5aa7a59b7a58d7a,
        0x57f7a5717a5647a5567a5487a53a7a52c7a51f7a5117a5037a4f67a4e87a4db7,
        0xa4cd7a4c07a4b27a4a57a4987a48b7a47d7a4707a4637a4567a4497a43c7a42f,
        0x7a4227a4157a4097a3fc7a3ef7a3e27a3d67a3c97a3bd7a3b07a3a47a3977a38,
        0xb7a37f7a3727a3667a35a7a34e7a3417a3357a3297a31d7a3117a3057a2f97a2,
        0xee7a2e27a2d67a2ca7a2bf7a2b37a2a77a29c7a2907a2857a2797a26e7a2637a,
        0x2577a24c7a2417a2367a22a7a21f7a2147a2097a1fe7a1f37a1e87a1dd7a1d37,
        0xa1c87a1bd7a1b27a1a87a19d7a1927a1887a17d7a1737a1687a15e7a1547a149,
        0x7a13f7a1357a12b7a1207a1167a10c7a1027a0f87a0ee7a0e47a0da7a0d17a0c,
        0x77a0bd7a0b37a0aa7a0a07a0967a08d7a0837a07a7a0707a0677a05d7a0547a0,
        0x4b7a0427a0387a02f7a0267a01d7a0147a00b7a00279ff979ff079fe779fde79,
        0xfd579fcd79fc479fbb79fb379faa79fa279f9979f9079f8879f8079f7779f6f7,
        0x9f6779f5e79f5679f4e79f4679f3e79f3679f2e79f2679f1e79f1679f0e79f06,
        0x79efe79ef779eef79ee779ee079ed879ed079ec979ec179eba79eb379eab79ea,
        0x479e9d79e9579e8e79e8779e8079e7979e7279e6b79e6479e5d79e5679e4f79e,
        0x4879e4179e3b79e3479e2d79e2779e2079e1979e1379e0c79e0679e0079df979,
        0xdf379ded79de679de079dda79dd479dce79dc879dc279dbc79db679db079daa7,
        0x9da479d9e79d9979d9379d8d79d8879d8279d7c79d7779d7179d6c79d6779d61,
        0x79d5c79d5779d5179d4c79d4779d4279d3d79d3879d3379d2e79d2979d2479d1,
        0xf79d1a79d1679d1179d0c79d0779d0379cfe79cfa79cf579cf179cec79ce879c,
        0xe479cdf79cdb79cd779cd379ccf79cca79cc679cc279cbe79cba79cb779cb379,
        0xcaf79cab79ca779ca479ca079c9c79c9979c9579c9279c8e79c8b79c8779c847,
        0x9c8179c7e79c7a79c7779c7479c7179c6e79c6b79c6879c6579c6279c5f79c5c,
        0x79c5a79c5779c5479c5179c4f79c4c79c4a79c4779c4579c4279c4079c3e79c3,
        0xb79c3979c3779c3579c3379c3179c2f79c2d79c2b79c2979c2779c2579c2379c,
        0x2279c2079c1e79c1d79c1b79c1a79c1879c1779c1579c1479c1379c1179c1079,
        0xc0f79c0e79c0d79c0c79c0b79c0a79c0979c0879c0779c0679c0679c0579c047,
        0x9c0479c0379c0379c0279c0279c0179c0179c0179c0179c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x867f1867b8867468669e865c5864c2863988624c860e585f6785dd685c3a85a9,
        0x4858e68573585583853d1852228507784ecf84d2c84b90849fa8486a846e1845,
        0x5f843e48426f8410283f9b83e3b83ce383b9083a44838fe837be836858355183,
        0x423832fa831d7830b882f9f82e8b82d7c82c7182b6b82a698296b828718277c8,
        0x268a8259c824b2823cb822e8822088212c8205381f7d81eaa81dd981d0c81c42,
        0x81b7a81ab5819f38193381875817bb817028164c81598814e68143681389812d,
        0xd812348118c810e78104380fa180f0180e6380dc680d2b80c9280bfa80b6480a,
        0xd080a3d809ab8091b8088d807ff80774806e980660805d980552804cd8044980,
        0x3c680345802c480245801c78014a800ce800537ffda7ff617fee97fe737fdfd7,
        0xfd887fd157fca27fc307fbbf7fb4f7fae07fa727fa047f9987f92c7f8c17f857,
        0x7f7ee7f7867f71e7f6b77f6517f5eb7f5877f5237f4c07f45d7f3fb7f39a7f33,
        0xa7f2da7f27b7f21c7f1bf7f1617f1057f0a97f04e7eff37ef997ef3f7eee67ee,
        0x8e7ee367eddf7ed887ed327ecdc7ec877ec337ebdf7eb8b7eb387eae67ea947e,
        0xa427e9f17e9a17e9507e9017e8b27e8637e8157e7c77e77a7e72d7e6e17e6957,
        0xe6497e5fe7e5b37e5697e51f7e4d57e48c7e4447e3fb7e3b37e36c7e3257e2de,
        0x7e2987e2527e20c7e1c77e1827e13d7e0f97e0b57e0727e02e7dfec7dfa97df6,
        0x77df257dee47dea37de627de217dde17dda17dd617dd227dce37dca57dc667dc,
        0x287dbea7dbad7db707db337daf67daba7da7e7da427da077d9cb7d9907d9567d,
        0x91b7d8e17d8a77d86e7d8347d7fb7d7c27d78a7d7517d7197d6e17d6aa7d6727,
        0xd63b7d6047d5ce7d5977d5617d52b7d4f57d4c07d48b7d4567d4217d3ec7d3b8,
        0x7d3847d3507d31c7d2e87d2b57d2827d24f7d21c7d1ea7d1b87d1867d1547d12,
        0x27d0f17d0bf7d08e7d05d7d02d7cffc7cfcc7cf9c7cf6c7cf3c7cf0d7cedd7ce,
        0xae7ce7f7ce507ce227cdf37cdc57cd977cd697cd3b7cd0e7cce07ccb37cc867c,
        0xc597cc2c7cc007cbd37cba77cb7b7cb4f7cb247caf87cacd7caa17ca767ca4b7,
        0xca207c9f67c9cb7c9a17c9777c94d7c9237c8f97c8d07c8a67c87d7c8547c82b,
        0x7c8027c7d97c7b17c7887c7607c7387c7107c6e87c6c07c6997c6717c64a7c62,
        0x37c5fc7c5d57c5ae7c5887c5617c53b7c5157c4ee7c4c97c4a37c47d7c4577c4,
        0x327c40d7c3e77c3c27c39d7c3787c3547c32f7c30b7c2e67c2c27c29e7c27a7c,
        0x2567c2327c20e7c1eb7c1c87c1a47c1817c15e7c13b7c1187c0f57c0d37c0b07,
        0xc08e7c06b7c0497c0277c0057bfe37bfc27bfa07bf7e7bf5d7bf3c7bf1a7bef9,
        0x7bed87beb77be977be767be557be357be147bdf47bdd47bdb47bd947bd747bd5,
        0x47bd347bd157bcf57bcd67bcb67bc977bc787bc597bc3a7bc1b7bbfd7bbde7bb,
        0xbf7bba17bb827bb647bb467bb287bb0a7baec7bace7bab07ba937ba757ba587b,
        0xa3a7ba1d7ba007b9e37b9c67b9a97b98c7b96f7b9527b9367b9197b8fd7b8e07,
        0xb8c47b8a87b88c7b8707b8547b8387b81c7b8017b7e57b7c97b7ae7b7937b777,
        0x7b75c7b7417b7267b70b7b6f07b6d57b6bb7b6a07b6857b66b7b6507b6367b61,
        0xc7b6017b5e77b5cd7b5b37b5997b5807b5667b54c7b5337b5197b5007b4e67b4,
        0xcd7b4b47b49a7b4817b4687b44f7b4377b41e7b4057b3ec7b3d47b3bb7b3a37b,
        0x38a7b3727b35a7b3427b32a7b3117b2f97b2e27b2ca7b2b27b29a7b2837b26b7,
        0xb2547b23c7b2257b20d7b1f67b1df7b1c87b1b17b19a7b1837b16c7b1557b13f,
        0x7b1287b1117b0fb7b0e47b0ce7b0b87b0a17b08b7b0757b05f7b0497b0337b01,
        0xd7b0077aff17afdc7afc67afb17af9b7af867af707af5b7af457af307af1b7af,
        0x067aef17aedc7aec77aeb27ae9d7ae897ae747ae5f7ae4b7ae367ae227ae0d7a,
        0xdf97ade57add07adbc7ada87ad947ad807ad6c7ad587ad447ad307ad1d7ad097,
        0xacf57ace27acce7acbb7aca87ac947ac817ac6e7ac5a7ac477ac347ac217ac0e,
        0x7abfb7abe97abd67abc37abb07ab9e7ab8b7ab787ab667ab547ab417ab2f7ab1,
        0xd7ab0a7aaf87aae67aad47aac27aab07aa9e7aa8c7aa7a7aa697aa577aa457aa,
        0x347aa227aa117a9ff7a9ee7a9dc7a9cb7a9ba7a9a97a9987a9867a9757a9647a,
        0x9537a9437a9327a9217a9107a8ff7a8ef7a8de7a8ce7a8bd7a8ad7a89c7a88c7,
        0xa87b7a86b7a85b7a84b7a83b7a82a7a81a7a80a7a7fb7a7eb7a7db7a7cb7a7bb,
        0x7a7ac7a79c7a78c7a77d7a76d7a75e7a74e7a73f7a72f7a7207a7117a7027a6f,
        0x37a6e37a6d47a6c57a6b67a6a87a6997a68a7a67b7a66c7a65e7a64f7a6407a6,
        0x327a6237a6157a6067a5f87a5ea7a5db7a5cd7a5bf7a5b17a5a37a5947a5867a,
        0x5787a56a7a55d7a54f7a5417a5337a5257a5187a50a7a4fc7a4ef7a4e17a4d47,
        0xa4c77a4b97a4ac7a49e7a4917a4847a4777a46a7a45d7a4507a4437a4367a429,
        0x7a41c7a40f7a4027a3f67a3e97a3dc7a3d07a3c37a3b67a3aa7a39d7a3917a38,
        0x57a3787a36c7a3607a3547a3477a33b7a32f7a3237a3177a30b7a2ff7a2f47a2,
        0xe87a2dc7a2d07a2c47a2b97a2ad7a2a27a2967a28b7a27f7a2747a2687a25d7a,
        0x2527a2467a23b7a2307a2257a21a7a20f7a2047a1f97a1ee7a1e37a1d87a1cd7,
        0xa1c27a1b87a1ad7a1a27a1987a18d7a1837a1787a16e7a1637a1597a14e7a144,
        0x7a13a7a1307a1257a11b7a1117a1077a0fd7a0f37a0e97a0df7a0d57a0cc7a0c,
        0x27a0b87a0ae7a0a57a09b7a0917a0887a07e7a0757a06c7a0627a0597a04f7a0,
        0x467a03d7a0347a02b7a0217a0187a00f7a00679ffd79ff479fec79fe379fda79,
        0xfd179fc879fc079fb779fae79fa679f9d79f9579f8c79f8479f7b79f7379f6b7,
        0x9f6379f5a79f5279f4a79f4279f3a79f3279f2a79f2279f1a79f1279f0a79f02,
        0x79efb79ef379eeb79ee379edc79ed479ecd79ec579ebe79eb679eaf79ea879ea,
        0x079e9979e9279e8b79e8379e7c79e7579e6e79e6779e6079e5979e5279e4c79e,
        0x4579e3e79e3779e3179e2a79e2379e1d79e1679e1079e0979e0379dfc79df679,
        0xdf079de979de379ddd79dd779dd179dcb79dc579dbf79db979db379dad79da77,
        0x9da179d9c79d9679d9079d8a79d8579d7f79d7a79d7479d6f79d6979d6479d5f,
        0x79d5979d5479d4f79d4a79d4579d3f79d3a79d3579d3079d2b79d2679d2279d1,
        0xd79d1879d1379d0e79d0a79d0579d0179cfc79cf879cf379cef79cea79ce679c,
        0xe279cdd79cd979cd579cd179ccc79cc879cc479cc079cbc79cb879cb579cb179,
        0xcad79ca979ca579ca279c9e79c9b79c9779c9379c9079c8d79c8979c8679c827,
        0x9c7f79c7c79c7979c7679c7279c6f79c6c79c6979c6679c6379c6179c5e79c5b,
        0x79c5879c5579c5379c5079c4e79c4b79c4979c4679c4479c4179c3f79c3d79c3,
        0xa79c3879c3679c3479c3279c3079c2e79c2c79c2a79c2879c2679c2479c2379c,
        0x2179c1f79c1e79c1c79c1a79c1979c1779c1679c1579c1379c1279c1179c1079,
        0xc0f79c0d79c0c79c0b79c0a79c0979c0979c0879c0779c0679c0579c0579c047,
        0x9c0479c0379c0279c0279c0279c0179c0179c0179c0079c0079c0079c0079c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 199 250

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
        checkHeight grid (reachTick 199 250) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 199 250 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 199 250 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP199P250
