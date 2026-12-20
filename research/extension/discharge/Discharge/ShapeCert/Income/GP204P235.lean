import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P235

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082bfe82bfa82bf282be782bda82bc982bb582b9f82b8582b6982b4982b2,
        0x782b0382adb82ab182a8482a5582a24829f0829b9829808294682909828c9828,
        0x888284582800827b98277182726826da8268d8263e825ee8259c82549824f582,
        0x49f82449823f1823988233f822e4822898222d821d08217282114820b5820558,
        0x1ff581f9581f3481ed381e7181e0f81dad81d4b81ce881c8581c2281bbf81b5b,
        0x81af881a9581a31819ce8196a81907818a381840817dd8177981716816b48165,
        0x1815ee8158c8152a814c88146681405813a381342812e18128181221811c1811,
        0x6181102810a38104480fe680f8880f2a80ecc80e6f80e1380db680d5a80cff80,
        0xca380c4880bee80b9380b3980ae080a8780a2e809d68097d80926808ce808788,
        0x0821807cb8077580720806cb8067680621805ce8057a80527804d4804818042f,
        0x803de8038c8033b802eb8029a8024a801fb801ac8015d8010e800c0800738002,
        0x57ffd87ff8b7ff3f7fef37fea77fe5c7fe117fdc67fd7c7fd327fce87fc9f7fc,
        0x567fc0e7fbc57fb7d7fb367faee7faa77fa617fa1a7f9d47f98e7f9497f9047f,
        0x8bf7f87a7f8367f7f27f7af7f76b7f7287f6e67f6a37f6617f61f7f5de7f59c7,
        0xf55b7f51b7f4da7f49a7f45a7f41b7f3db7f39c7f35e7f31f7f2e17f2a37f265,
        0x7f2287f1ea7f1ae7f1717f1347f0f87f0bc7f0817f0457f00a7efcf7ef947ef5,
        0xa7ef207eee67eeac7ee737ee3a7ee017edc87ed8f7ed577ed1f7ece77ecaf7ec,
        0x787ec417ec0a7ebd37eb9d7eb667eb307eafa7eac57ea8f7ea5a7ea257e9f07e,
        0x9bb7e9877e9537e91f7e8eb7e8b77e8847e8517e81e7e7eb7e7b87e7867e7547,
        0xe7227e6f07e6be7e68d7e65b7e62a7e5f97e5c97e5987e5687e5377e5077e4d8,
        0x7e4a87e4797e4497e41a7e3eb7e3bc7e38e7e35f7e3317e3037e2d57e2a77e27,
        0xa7e24c7e21f7e1f27e1c57e1987e16b7e13f7e1137e0e67e0ba7e08f7e0637e0,
        0x377e00c7dfe17dfb67df8b7df607df357df0b7dee07deb67de8c7de627de387d,
        0xe0f7dde57ddbc7dd937dd6a7dd417dd187dcef7dcc77dc9f7dc767dc4e7dc267,
        0xdbff7dbd77dbaf7db887db617db397db127daec7dac57da9e7da787da517da2b,
        0x7da057d9df7d9b97d9937d96d7d9487d9237d8fd7d8d87d8b37d88e7d8697d84,
        0x57d8207d7fc7d7d77d7b37d78f7d76b7d7477d7237d7007d6dc7d6b97d6967d6,
        0x727d64f7d62c7d60a7d5e77d5c47d5a27d57f7d55d7d53b7d5197d4f77d4d57d,
        0x4b37d4917d4707d44e7d42d7d40b7d3ea7d3c97d3a87d3877d3677d3467d3257,
        0xd3057d2e57d2c47d2a47d2847d2647d2447d2247d2057d1e57d1c67d1a67d187,
        0x7d1687d1497d12a7d10b7d0ec7d0cd7d0ae7d0907d0717d0537d0357d0177cff,
        0x87cfda7cfbc7cf9f7cf817cf637cf467cf287cf0b7ceed7ced07ceb37ce967ce,
        0x797ce5c7ce3f7ce227ce067cde97cdcd7cdb07cd947cd787cd5c7cd407cd247c,
        0xd087ccec7ccd07ccb47cc997cc7d7cc627cc467cc2b7cc107cbf57cbda7cbbf7,
        0xcba47cb897cb6e7cb547cb397cb1f7cb047caea7cad07cab57ca9b7ca817ca67,
        0x7ca4d7ca337ca1a7ca007c9e67c9cd7c9b37c99a7c9817c9677c94e7c9357c91,
        0xc7c9037c8ea7c8d17c8b87c8a07c8877c86f7c8567c83e7c8257c80d7c7f57c7,
        0xdd7c7c47c7ac7c7947c77d7c7657c74d7c7357c71e7c7067c6ef7c6d77c6c07c,
        0x6a97c6917c67a7c6637c64c7c6357c61e7c6077c5f07c5da7c5c37c5ad7c5967,
        0xc5807c5697c5537c53c7c5267c5107c4fa7c4e47c4ce7c4b87c4a27c48c7c477,
        0x7c4617c44b7c4367c4207c40b7c3f57c3e07c3cb7c3b67c3a17c38b7c3767c36,
        0x17c34d7c3387c3237c30e7c2f97c2e57c2d07c2bc7c2a77c2937c27f7c26a7c2,
        0x567c2427c22e7c21a7c2067c1f27c1de7c1ca7c1b67c1a27c18f7c17b7c1687c,
        0x1547c1417c12d7c11a7c1067c0f37c0e07c0cd7c0ba7c0a77c0947c0817c06e7,
        0xc05b7c0487c0367c0237c0107bffe7bfeb7bfd97bfc67bfb47bfa27bf8f7bf7d,
        0x7bf6b7bf597bf477bf357bf237bf117beff7beed7bedc7beca7beb87bea77be9,
        0x57be847be727be617be4f7be3e7be2d7be1c7be0a7bdf97bde87bdd77bdc67bd,
        0xb57bda57bd947bd837bd727bd617bd517bd407bd307bd1f7bd0f7bcfe7bcee7b,
        0xcde7bccd7bcbd7bcad7bc9d7bc8d7bc7d7bc6d7bc5d7bc4d7bc3d7bc2d7bc1e7,
        0xbc0e7bbfe7bbef7bbdf7bbd07bbc07bbb17bba17bb927bb837bb737bb647bb55,
        0x7bb467bb377bb287bb197bb0a7bafb7baec7badd7bacf7bac07bab17baa27ba9,
        0x47ba857ba777ba687ba5a7ba4c7ba3d7ba2f7ba217ba137ba047b9f67b9e87b9,
        0xda7b9cc7b9be7b9b07b9a27b9957b9877b9797b96b7b95e7b9507b9437b9357b,
        0x9287b91a7b90d7b8ff7b8f27b8e57b8d87b8ca7b8bd7b8b07b8a37b8967b8897,
        0xb87c7b86f7b8627b8567b8497b83c7b82f7b8237b8167b80a7b7fd7b7f17b7e4,
        0x7b7d87b7cb7b7bf7b7b37b7a67b79a7b78e7b7827b7767b76a7b75e7b7527b74,
        0x67b73a7b72e7b7227b7177b70b7b6ff7b6f47b6e87b6dc7b6d17b6c57b6ba7b6,
        0xae7b6a37b6987b68c7b6817b6767b66b7b6607b6557b6497b63e7b6337b6297b,
        0x61e7b6137b6087b5fd7b5f27b5e87b5dd7b5d27b5c87b5bd7b5b37b5a87b59e7,
        0xb5937b5897b57f7b5747b56a7b5607b5567b54c7b5417b5377b52d7b5237b519,
        0x7b5107b5067b4fc7b4f27b4e87b4df7b4d57b4cb7b4c27b4b87b4af7b4a57b49,
        0xc7b4927b4897b4807b4767b46d7b4647b45b7b4517b4487b43f7b4367b42d7b4,
        0x247b41b7b4127b40a7b4017b3f87b3ef7b3e67b3de7b3d57b3cd7b3c47b3bc7b,
        0x3b37b3ab7b3a27b39a7b3917b3897b3817b3797b3717b3687b3607b3587b3507,
        0xb3487b3407b3387b3307b3297b3217b3197b3117b30a7b3027b2fa7b2f37b2eb,
        0x7b2e47b2dc7b2d57b2cd7b2c67b2bf7b2b77b2b07b2a97b2a27b29b7b2937b28,
        0xc7b2857b27e7b2777b2707b26a7b2637b25c7b2557b24e7b2487b2417b23a7b2,
        0x347b22d7b2277b2207b21a7b2137b20d7b2077b2007b1fa7b1f47b1ee7b1e87b,
        0x1e27b1dc7b1d57b1cf7b1ca7b1c47b1be7b1b87b1b27b1ac7b1a77b1a17b19b7,
        0xb1967b1907b18a7b1857b17f7b17a7b1757b16f7b16a7b1657b15f7b15a7b155,
        0x7b1507b14b7b1467b1417b13c7b1377b1327b12d7b1287b1237b11f7b11a7b11,
        0x57b1117b10c7b1077b1037b0fe7b0fa7b0f57b0f17b0ed7b0e87b0e47b0e07b0,
        0xdc7b0d87b0d47b0cf7b0cb7b0c77b0c37b0c07b0bc7b0b87b0b47b0b07b0ac7b,
        0x0a97b0a57b0a27b09e7b09a7b0977b0937b0907b08d7b0897b0867b0837b0807,
        0xb07c7b0797b0767b0737b0707b06d7b06a7b0677b0647b0617b05f7b05c7b059,
        0x7b0567b0547b0517b04f7b04c7b04a7b0477b0457b0427b0407b03e7b03c7b03,
        0x97b0377b0357b0337b0317b02f7b02d7b02b7b0297b0277b0267b0247b0227b0,
        0x217b01f7b01d7b01c7b01a7b0197b0177b0167b0157b0137b0127b0117b0107b,
        0x00f7b00d7b00c7b00b7b00a7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82bff82bfc82bf682bed82be182bd182bbf82baa82b9282b7782b5982b3882b1,
        0x582aef82ac682a9b82a6d82a3c82a0a829d48299d8296382927828e9828a9828,
        0x6782822827dd827958274b82700826b48266582616825c5825728251f824ca82,
        0x4748241d823c48236b82311822b68225a821fe821a182143820e482085820258,
        0x1fc581f6581f0381ea281e4081dde81d7c81d1981cb681c5381bf081b8d81b2a,
        0x81ac681a63819ff8199c81938818d5818718180e817ab81748816e5816828161,
        0xf815bd8155b814f98149781435813d48137381312812b181251811f181191811,
        0x31810d2810738101580fb680f5980efb80e9e80e4180de480d8880d2c80cd180,
        0xc7680c1b80bc080b6680b0d80ab380a5a80a02809a980952808fa808a38084c8,
        0x07f6807a08074a806f5806a08064c805f7805a480550804fd804ab8045880406,
        0x803b58036480313802c28027280223801d38018480136800e7800998004c7fff,
        0xf7ffb27ff657ff197fecd7fe827fe367fdec7fda17fd577fd0d7fcc47fc7b7fc,
        0x327fbe97fba17fb597fb127facb7fa847fa3d7f9f77f9b17f96c7f9267f8e17f,
        0x89d7f8587f8147f7d07f78d7f74a7f7077f6c47f6827f6407f5fe7f5bd7f57c7,
        0xf53b7f4fa7f4ba7f47a7f43a7f3fb7f3bc7f37d7f33e7f3007f2c27f2847f246,
        0x7f2097f1cc7f18f7f1537f1167f0da7f09e7f0637f0287efed7efb27ef777ef3,
        0xd7ef037eec97ee8f7ee567ee1d7ede47edab7ed737ed3b7ed037eccb7ec947ec,
        0x5c7ec257ebee7ebb87eb817eb4b7eb157eadf7eaaa7ea747ea3f7ea0a7e9d67e,
        0x9a17e96d7e9397e9057e8d17e89e7e86a7e8377e8047e7d27e79f7e76d7e73b7,
        0xe7097e6d77e6a57e6747e6437e6127e5e17e5b07e5807e5507e51f7e4f07e4c0,
        0x7e4907e4617e4327e4037e3d47e3a57e3767e3487e31a7e2ec7e2be7e2907e26,
        0x37e2357e2087e1db7e1ae7e1827e1557e1297e0fc7e0d07e0a47e0797e04d7e0,
        0x227dff67dfcb7dfa07df757df4a7df207def67decb7dea17de777de4d7de247d,
        0xdfa7ddd17dda77dd7e7dd557dd2c7dd047dcdb7dcb37dc8a7dc627dc3a7dc127,
        0xdbeb7dbc37db9c7db747db4d7db267daff7dad87dab17da8b7da647da3e7da18,
        0x7d9f27d9cc7d9a67d9807d95b7d9357d9107d8eb7d8c67d8a17d87c7d8577d83,
        0x27d80e7d7ea7d7c57d7a17d77d7d7597d7357d7127d6ee7d6cb7d6a77d6847d6,
        0x617d63e7d61b7d5f87d5d57d5b37d5907d56e7d54c7d52a7d5087d4e67d4c47d,
        0x4a27d4807d45f7d43d7d41c7d3fb7d3da7d3b97d3987d3777d3567d3367d3157,
        0xd2f57d2d47d2b47d2947d2747d2547d2347d2157d1f57d1d57d1b67d1977d177,
        0x7d1587d1397d11a7d0fb7d0dc7d0be7d09f7d0817d0627d0447d0267d0077cfe,
        0x97cfcb7cfae7cf907cf727cf547cf377cf197cefc7cedf7cec17cea47ce877ce,
        0x6a7ce4e7ce317ce147cdf77cddb7cdbe7cda27cd867cd6a7cd4e7cd327cd167c,
        0xcfa7ccde7ccc27cca77cc8b7cc707cc547cc397cc1e7cc027cbe77cbcc7cbb17,
        0xcb977cb7c7cb617cb467cb2c7cb117caf77cadd7cac27caa87ca8e7ca747ca5a,
        0x7ca407ca277ca0d7c9f37c9da7c9c07c9a77c98d7c9747c95b7c9427c9287c90,
        0xf7c8f67c8de7c8c57c8ac7c8937c87b7c8627c84a7c8317c8197c8017c7e97c7,
        0xd07c7b87c7a07c7897c7717c7597c7417c72a7c7127c6fa7c6e37c6cc7c6b47c,
        0x69d7c6867c66f7c6587c6417c62a7c6137c5fc7c5e57c5ce7c5b87c5a17c58b7,
        0xc5747c55e7c5487c5317c51b7c5057c4ef7c4d97c4c37c4ad7c4977c4817c46c,
        0x7c4567c4417c42b7c4167c4007c3eb7c3d57c3c07c3ab7c3967c3817c36c7c35,
        0x77c3427c32d7c3187c3047c2ef7c2db7c2c67c2b17c29d7c2897c2747c2607c2,
        0x4c7c2387c2247c2107c1fc7c1e87c1d47c1c07c1ac7c1997c1857c1717c15e7c,
        0x14a7c1377c1237c1107c0fd7c0ea7c0d67c0c37c0b07c09d7c08a7c0777c0657,
        0xc0527c03f7c02c7c01a7c0077bff57bfe27bfd07bfbd7bfab7bf997bf867bf74,
        0x7bf627bf507bf3e7bf2c7bf1a7bf087bef67bee57bed37bec17beb07be9e7be8,
        0xc7be7b7be697be587be477be357be247be137be027bdf17bde07bdcf7bdbe7bd,
        0xad7bd9c7bd8b7bd7b7bd6a7bd597bd497bd387bd277bd177bd077bcf67bce67b,
        0xcd67bcc57bcb57bca57bc957bc857bc757bc657bc557bc457bc357bc267bc167,
        0xbc067bbf67bbe77bbd77bbc87bbb87bba97bb9a7bb8a7bb7b7bb6c7bb5d7bb4d,
        0x7bb3e7bb2f7bb207bb117bb027baf47bae57bad67bac77bab87baaa7ba9b7ba8,
        0xd7ba7e7ba707ba617ba537ba447ba367ba287ba1a7ba0b7b9fd7b9ef7b9e17b9,
        0xd37b9c57b9b77b9a97b99c7b98e7b9807b9727b9657b9577b9497b93c7b92e7b,
        0x9217b9137b9067b8f97b8eb7b8de7b8d17b8c47b8b77b8aa7b89d7b8907b8837,
        0xb8767b8697b85c7b84f7b8427b8367b8297b81c7b8107b8037b7f77b7ea7b7de,
        0x7b7d17b7c57b7b97b7ad7b7a07b7947b7887b77c7b7707b7647b7587b74c7b74,
        0x07b7347b7287b71c7b7117b7057b6f97b6ee7b6e27b6d77b6cb7b6c07b6b47b6,
        0xa97b69d7b6927b6877b67c7b6707b6657b65a7b64f7b6447b6397b62e7b6237b,
        0x6187b60d7b6037b5f87b5ed7b5e27b5d87b5cd7b5c27b5b87b5ad7b5a37b5997,
        0xb58e7b5847b57a7b56f7b5657b55b7b5517b5477b53c7b5327b5287b51e7b515,
        0x7b50b7b5017b4f77b4ed7b4e37b4da7b4d07b4c67b4bd7b4b37b4aa7b4a07b49,
        0x77b48e7b4847b47b7b4727b4687b45f7b4567b44d7b4447b43b7b4327b4297b4,
        0x207b4177b40e7b4057b3fc7b3f47b3eb7b3e27b3d97b3d17b3c87b3c07b3b77b,
        0x3af7b3a67b39e7b3967b38d7b3857b37d7b3757b36c7b3647b35c7b3547b34c7,
        0xb3447b33c7b3347b32d7b3257b31d7b3157b30d7b3067b2fe7b2f67b2ef7b2e7,
        0x7b2e07b2d87b2d17b2ca7b2c27b2bb7b2b47b2ac7b2a57b29e7b2977b2907b28,
        0x97b2827b27b7b2747b26d7b2667b25f7b2597b2527b24b7b2447b23e7b2377b2,
        0x317b22a7b2247b21d7b2177b2107b20a7b2047b1fd7b1f77b1f17b1eb7b1e57b,
        0x1df7b1d87b1d27b1cc7b1c77b1c17b1bb7b1b57b1af7b1a97b1a47b19e7b1987,
        0xb1937b18d7b1887b1827b17d7b1777b1727b16d7b1677b1627b15d7b1587b152,
        0x7b14d7b1487b1437b13e7b1397b1347b12f7b12b7b1267b1217b11c7b1187b11,
        0x37b10e7b10a7b1057b1017b0fc7b0f87b0f37b0ef7b0eb7b0e67b0e27b0de7b0,
        0xda7b0d67b0d17b0cd7b0c97b0c57b0c17b0be7b0ba7b0b67b0b27b0ae7b0ab7b,
        0x0a77b0a37b0a07b09c7b0997b0957b0927b08e7b08b7b0887b0847b0817b07e7,
        0xb07b7b0787b0757b0717b06e7b06b7b0697b0667b0637b0607b05d7b05a7b058,
        0x7b0557b0537b0507b04d7b04b7b0487b0467b0447b0417b03f7b03d7b03b7b03,
        0x87b0367b0347b0327b0307b02e7b02c7b02a7b0287b0277b0257b0237b0217b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0157b0147b0137b0117b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 235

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
        checkHeight grid (reachTick 204 235) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 235 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 235 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P235
