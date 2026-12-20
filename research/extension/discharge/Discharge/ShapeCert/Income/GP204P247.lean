import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bf785bda85bab85b6a85b1785ab485a40859be8592d8588f857e48572,
        0xf8566f855a6854d5853fc8531e8523a851518506484f7484e8384d8e84c9884b,
        0xa184aaa849b2848ba847c3846cc845d7844e3843f0842ff8420f841218403583,
        0xf4b83e6483d7e83c9a83bb883ad9839fc8392183849837738369f835cd834fe8,
        0x3431833668329d831d6831128305082f9082ed282e1682d5c82ca582bef82b3b,
        0x82a89829d98292b8287e827d48272b82684825df8253b8249a823f98235b822b,
        0xe8222382189820f08205a81fc481f3081e9e81e0d81d7d81cef81c6281bd681b,
        0x4c81ac381a3b819b48192f818ab81828817a681725816a681627815aa8152d81,
        0x4b281438813be81346812cf81259811e38116f810fc810898101780fa780f378,
        0x0ec880e5a80ded80d8080d1580caa80c4080bd780b6e80b0780aa080a3a809d4,
        0x809708090c808a980846807e48078380723806c38066480605805a78054a804e,
        0xd8049180436803db8038180327802ce802768021e801c78017080119800c4800,
        0x6f8001a7ffc67ff727ff1f7fecd7fe7b7fe297fdd87fd877fd377fce77fc987f,
        0xc4a7fbfb7fbad7fb607fb137fac77fa7b7fa2f7f9e47f9997f94f7f9057f8bb7,
        0xf8727f8297f7e17f7997f7517f70a7f6c37f67d7f6377f5f17f5ac7f5677f522,
        0x7f4de7f49a7f4577f4147f3d17f38e7f34c7f30a7f2c97f2887f2477f2067f1c,
        0x67f1867f1477f1077f0c87f08a7f04b7f00d7efd07ef927ef557ef187eedb7ee,
        0x9f7ee637ee277edec7edb17ed767ed3b7ed017ecc77ec8d7ec537ec1a7ebe17e,
        0xba87eb6f7eb377eaff7eac77ea907ea587ea217e9eb7e9b47e97e7e9487e9127,
        0xe8dc7e8a77e8717e83c7e8087e7d37e79f7e76b7e7377e7037e6d07e69d7e66a,
        0x7e6377e6047e5d27e5a07e56e7e53c7e50a7e4d97e4a87e4777e4467e4167e3e,
        0x57e3b57e3857e3557e3267e2f67e2c77e2987e2697e23a7e20c7e1de7e1af7e1,
        0x817e1547e1267e0f97e0cb7e09e7e0717e0447e0187dfeb7dfbf7df937df677d,
        0xf3b7df107dee47deb97de8e7de637de387de0e7dde37ddb97dd8f7dd657dd3b7,
        0xdd117dce77dcbe7dc957dc6c7dc437dc1a7dbf17dbc87dba07db787db507db28,
        0x7db007dad87dab17da897da627da3b7da147d9ed7d9c67d9a07d9797d9537d92,
        0xd7d9067d8e17d8bb7d8957d86f7d84a7d8257d7ff7d7da7d7b57d7917d76c7d7,
        0x477d7237d6ff7d6da7d6b67d6927d66f7d64b7d6277d6047d5e07d5bd7d59a7d,
        0x5777d5547d5317d50e7d4ec7d4c97d4a77d4857d4637d4417d41f7d3fd7d3db7,
        0xd3ba7d3987d3777d3567d3347d3137d2f27d2d17d2b17d2907d2707d24f7d22f,
        0x7d20f7d1ee7d1ce7d1ae7d18f7d16f7d14f7d1307d1107d0f17d0d27d0b37d09,
        0x37d0747d0567d0377d0187cffa7cfdb7cfbd7cf9e7cf807cf627cf447cf267cf,
        0x087ceeb7cecd7ceaf7ce927ce747ce577ce3a7ce1d7ce007cde37cdc67cda97c,
        0xd8c7cd707cd537cd377cd1a7ccfe7cce27ccc67ccaa7cc8e7cc727cc567cc3b7,
        0xcc1f7cc037cbe87cbcd7cbb17cb967cb7b7cb607cb457cb2a7cb0f7caf57cada,
        0x7cabf7caa57ca8a7ca707ca567ca3c7ca217ca077c9ed7c9d47c9ba7c9a07c98,
        0x67c96d7c9537c93a7c9207c9077c8ee7c8d57c8bc7c8a37c88a7c8717c8587c8,
        0x3f7c8277c80e7c7f67c7dd7c7c57c7ac7c7947c77c7c7647c74c7c7347c71c7c,
        0x7047c6ec7c6d57c6bd7c6a67c68e7c6777c65f7c6487c6317c61a7c6037c5ec7,
        0xc5d57c5be7c5a77c5907c5797c5637c54c7c5367c51f7c5097c4f37c4dc7c4c6,
        0x7c4b07c49a7c4847c46e7c4587c4427c42c7c4177c4017c3ec7c3d67c3c17c3a,
        0xb7c3967c3817c36b7c3567c3417c32c7c3177c3027c2ed7c2d87c2c47c2af7c2,
        0x9a7c2867c2717c25d7c2487c2347c2207c20c7c1f77c1e37c1cf7c1bb7c1a77c,
        0x1937c1807c16c7c1587c1457c1317c11d7c10a7c0f67c0e37c0d07c0bc7c0a97,
        0xc0967c0837c0707c05d7c04a7c0377c0247c0117bfff7bfec7bfd97bfc77bfb4,
        0x7bfa27bf8f7bf7d7bf6b7bf587bf467bf347bf227bf107befe7beec7beda7bec,
        0x87beb67bea47be937be817be6f7be5e7be4c7be3b7be2a7be187be077bdf67bd,
        0xe47bdd37bdc27bdb17bda07bd8f7bd7e7bd6d7bd5d7bd4c7bd3b7bd2a7bd1a7b,
        0xd097bcf97bce87bcd87bcc77bcb77bca77bc977bc867bc767bc667bc567bc467,
        0xbc367bc267bc167bc077bbf77bbe77bbd77bbc87bbb87bba97bb997bb8a7bb7a,
        0x7bb6b7bb5c7bb4c7bb3d7bb2e7bb1f7bb107bb017baf27bae37bad47bac57bab,
        0x67baa87ba997ba8a7ba7b7ba6d7ba5e7ba507ba417ba337ba257ba167ba087b9,
        0xfa7b9ec7b9dd7b9cf7b9c17b9b37b9a57b9977b9897b97c7b96e7b9607b9527b,
        0x9457b9377b9297b91c7b90e7b9017b8f47b8e67b8d97b8cc7b8be7b8b17b8a47,
        0xb8977b88a7b87d7b8707b8637b8567b8497b83c7b82f7b8237b8167b8097b7fd,
        0x7b7f07b7e37b7d77b7ca7b7be7b7b27b7a57b7997b78d7b7817b7747b7687b75,
        0xc7b7507b7447b7387b72c7b7207b7157b7097b6fd7b6f17b6e67b6da7b6ce7b6,
        0xc37b6b77b6ac7b6a07b6957b68a7b67e7b6737b6687b65c7b6517b6467b63b7b,
        0x6307b6257b61a7b60f7b6047b5f97b5ef7b5e47b5d97b5ce7b5c47b5b97b5af7,
        0xb5a47b5997b58f7b5857b57a7b5707b5667b55b7b5517b5477b53d7b5337b529,
        0x7b51f7b5157b50b7b5017b4f77b4ed7b4e37b4d97b4d07b4c67b4bc7b4b37b4a,
        0x97b4a07b4967b48d7b4837b47a7b4717b4677b45e7b4557b44c7b4427b4397b4,
        0x307b4277b41e7b4157b40c7b4037b3fb7b3f27b3e97b3e07b3d87b3cf7b3c67b,
        0x3be7b3b57b3ad7b3a47b39c7b3937b38b7b3837b37a7b3727b36a7b3627b35a7,
        0xb3527b34a7b3427b33a7b3327b32a7b3227b31a7b3127b30b7b3037b2fb7b2f3,
        0x7b2ec7b2e47b2dd7b2d57b2ce7b2c67b2bf7b2b87b2b07b2a97b2a27b29b7b29,
        0x47b28c7b2857b27e7b2777b2707b2697b2637b25c7b2557b24e7b2477b2417b2,
        0x3a7b2337b22d7b2267b2207b2197b2137b20c7b2067b2007b1f97b1f37b1ed7b,
        0x1e77b1e17b1db7b1d57b1cf7b1c97b1c37b1bd7b1b77b1b17b1ab7b1a57b1a07,
        0xb19a7b1947b18f7b1897b1847b17e7b1797b1737b16e7b1697b1637b15e7b159,
        0x7b1547b14e7b1497b1447b13f7b13a7b1357b1307b12b7b1277b1227b11d7b11,
        0x87b1147b10f7b10a7b1067b1017b0fd7b0f87b0f47b0ef7b0eb7b0e77b0e27b0,
        0xde7b0da7b0d67b0d27b0ce7b0ca7b0c67b0c27b0be7b0ba7b0b67b0b27b0ae7b,
        0x0ab7b0a77b0a37b0a07b09c7b0997b0957b0927b08e7b08b7b0877b0847b0817,
        0xb07e7b07a7b0777b0747b0717b06e7b06b7b0687b0657b0627b0607b05d7b05a,
        0x7b0577b0557b0527b04f7b04d7b04a7b0487b0467b0437b0417b03f7b03c7b03,
        0xa7b0387b0367b0347b0327b0307b02e7b02c7b02a7b0287b0267b0247b0237b0,
        0x217b01f7b01e7b01c7b01b7b0197b0187b0167b0157b0147b0127b0117b0107b,
        0x00f7b00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bfb85be885bc385b8a85b4085ae685a7a859ff85975858de8583985789856c,
        0xe8560a8553d854688538c852ab851c5850da84feb84efa84e0784d1284c1b84b,
        0x2484a2d849358483d84747846518455c84468843778428684197840aa83fbf83,
        0xed683df083d0b83c2883b4883a6a8398e838b4837dd837088363583565834968,
        0x33ca833018323983174830b082fef82f3082e7382db982d0082c4982b9482ae1,
        0x82a3082981828d4828288277f826d7826318258d824ea82449823aa8230c8227,
        0x0821d58213c820a58200f81f7a81ee781e5581dc581d3681ca881c1c81b9181b,
        0x0781a7f819f781971818ed81869817e681765816e581666815e88156b814ef81,
        0x474813fb813828130a812938121e811a981135810c28105080fdf80f6f80eff8,
        0x0e9180e2380db680d4a80cdf80c7580c0b80ba280b3a80ad380a6d80a07809a2,
        0x8093e808da8087780815807b380753806f28069380634805d6805788051b804b,
        0xf8046380408803ae80354802fb802a28024a801f28019b80144800ef80099800,
        0x447fff07ff9c7ff497fef67fea37fe527fe007fdaf7fd5f7fd0f7fcc07fc717f,
        0xc227fbd47fb877fb3a7faed7faa17fa557fa097f9be7f9747f92a7f8e07f8967,
        0xf84e7f8057f7bd7f7757f72e7f6e77f6a07f65a7f6147f5cf7f5897f5457f500,
        0x7f4bc7f4787f4357f3f27f3af7f36d7f32b7f2e97f2a87f2677f2267f1e67f1a,
        0x67f1667f1277f0e87f0a97f06a7f02c7efee7efb17ef737ef367eefa7eebd7ee,
        0x817ee457ee0a7edce7ed937ed587ed1e7ece47ecaa7ec707ec377ebfd7ebc47e,
        0xb8c7eb537eb1b7eae37eaab7ea747ea3d7ea067e9cf7e9997e9637e92d7e8f77,
        0xe8c17e88c7e8577e8227e7ed7e7b97e7857e7517e71d7e6e97e6b67e6837e650,
        0x7e61d7e5eb7e5b97e5877e5557e5237e4f27e4c07e48f7e45f7e42e7e3fd7e3c,
        0xd7e39d7e36d7e33d7e30e7e2df7e2af7e2807e2527e2237e1f57e1c67e1987e1,
        0x6a7e13d7e10f7e0e27e0b57e0887e05b7e02e7e0027dfd57dfa97df7d7df517d,
        0xf267defa7decf7dea47de787de4e7de237ddf87ddce7dda47dd7a7dd507dd267,
        0xdcfc7dcd37dca97dc807dc577dc2e7dc057dbdd7dbb47db8c7db647db3c7db14,
        0x7daec7dac47da9d7da767da4e7da277da007d9da7d9b37d98c7d9667d9407d91,
        0x97d8f37d8ce7d8a87d8827d85d7d8377d8127d7ed7d7c87d7a37d77e7d75a7d7,
        0x357d7117d6ed7d6c87d6a47d6807d65d7d6397d6157d5f27d5cf7d5ab7d5887d,
        0x5657d5437d5207d4fd7d4db7d4b87d4967d4747d4527d4307d40e7d3ec7d3ca7,
        0xd3a97d3877d3667d3457d3247d3037d2e27d2c17d2a07d2807d25f7d23f7d21f,
        0x7d1fe7d1de7d1be7d19f7d17f7d15f7d13f7d1207d1017d0e17d0c27d0a37d08,
        0x47d0657d0467d0287d0097cfea7cfcc7cfae7cf8f7cf717cf537cf357cf177ce,
        0xf97cedc7cebe7cea17ce837ce667ce487ce2b7ce0e7cdf17cdd47cdb77cd9b7c,
        0xd7e7cd617cd457cd297cd0c7ccf07ccd47ccb87cc9c7cc807cc647cc487cc2d7,
        0xcc117cbf67cbda7cbbf7cba47cb897cb6d7cb527cb387cb1d7cb027cae77cacd,
        0x7cab27ca987ca7d7ca637ca497ca2e7ca147c9fa7c9e07c9c77c9ad7c9937c97,
        0xa7c9607c9467c92d7c9147c8fa7c8e17c8c87c8af7c8967c87d7c8647c84c7c8,
        0x337c81a7c8027c7e97c7d17c7b97c7a07c7887c7707c7587c7407c7287c7107c,
        0x6f87c6e17c6c97c6b17c69a7c6827c66b7c6547c63c7c6257c60e7c5f77c5e07,
        0xc5c97c5b27c59b7c5857c56e7c5577c5417c52a7c5147c4fe7c4e77c4d17c4bb,
        0x7c4a57c48f7c4797c4637c44d7c4377c4227c40c7c3f67c3e17c3cb7c3b67c3a,
        0x07c38b7c3767c3617c34c7c3377c3227c30d7c2f87c2e37c2ce7c2b97c2a57c2,
        0x907c27c7c2677c2537c23e7c22a7c2167c2027c1ed7c1d97c1c57c1b17c19d7c,
        0x18a7c1767c1627c14e7c13b7c1277c1147c1007c0ed7c0d97c0c67c0b37c0a07,
        0xc08c7c0797c0667c0537c0407c02e7c01b7c0087bff57bfe37bfd07bfbd7bfab,
        0x7bf987bf867bf747bf617bf4f7bf3d7bf2b7bf197bf077bef57bee37bed17beb,
        0xf7bead7be9c7be8a7be787be677be557be447be327be217be107bdfe7bded7bd,
        0xdc7bdcb7bdba7bda97bd987bd877bd767bd657bd547bd437bd337bd227bd127b,
        0xd017bcf07bce07bcd07bcbf7bcaf7bc9f7bc8e7bc7e7bc6e7bc5e7bc4e7bc3e7,
        0xbc2e7bc1e7bc0e7bbff7bbef7bbdf7bbd07bbc07bbb07bba17bb917bb827bb73,
        0x7bb637bb547bb457bb367bb267bb177bb087baf97baea7badb7bacd7babe7baa,
        0xf7baa07ba917ba837ba747ba667ba577ba497ba3a7ba2c7ba1d7ba0f7ba017b9,
        0xf37b9e57b9d67b9c87b9ba7b9ac7b99e7b9907b9837b9757b9677b9597b94b7b,
        0x93e7b9307b9237b9157b9087b8fa7b8ed7b8df7b8d27b8c57b8b87b8aa7b89d7,
        0xb8907b8837b8767b8697b85c7b84f7b8437b8367b8297b81c7b8107b8037b7f6,
        0x7b7ea7b7dd7b7d17b7c47b7b87b7ac7b79f7b7937b7877b77b7b76e7b7627b75,
        0x67b74a7b73e7b7327b7267b71a7b70f7b7037b6f77b6eb7b6e07b6d47b6c97b6,
        0xbd7b6b17b6a67b69b7b68f7b6847b6797b66d7b6627b6577b64c7b6417b6367b,
        0x62b7b6207b6157b60a7b5ff7b5f47b5e97b5de7b5d47b5c97b5be7b5b47b5a97,
        0xb59f7b5947b58a7b57f7b5757b56b7b5607b5567b54c7b5427b5387b52e7b524,
        0x7b51a7b5107b5067b4fc7b4f27b4e87b4de7b4d57b4cb7b4c17b4b87b4ae7b4a,
        0x47b49b7b4917b4887b47f7b4757b46c7b4637b4597b4507b4477b43e7b4357b4,
        0x2c7b4237b41a7b4117b4087b3ff7b3f67b3ed7b3e57b3dc7b3d37b3cb7b3c27b,
        0x3b97b3b17b3a87b3a07b3987b38f7b3877b37f7b3767b36e7b3667b35e7b3567,
        0xb34e7b3467b33e7b3367b32e7b3267b31e7b3167b30e7b3077b2ff7b2f77b2f0,
        0x7b2e87b2e17b2d97b2d27b2ca7b2c37b2bb7b2b47b2ad7b2a67b29e7b2977b29,
        0x07b2897b2827b27b7b2747b26d7b2667b25f7b2587b2527b24b7b2447b23d7b2,
        0x377b2307b22a7b2237b21d7b2167b2107b2097b2037b1fd7b1f67b1f07b1ea7b,
        0x1e47b1de7b1d87b1d27b1cc7b1c67b1c07b1ba7b1b47b1ae7b1a87b1a37b19d7,
        0xb1977b1927b18c7b1867b1817b17b7b1767b1717b16b7b1667b1617b15b7b156,
        0x7b1517b14c7b1477b1427b13d7b1387b1337b12e7b1297b1247b11f7b11b7b11,
        0x67b1117b10d7b1087b1037b0ff7b0fa7b0f67b0f27b0ed7b0e97b0e57b0e07b0,
        0xdc7b0d87b0d47b0d07b0cc7b0c87b0c47b0c07b0bc7b0b87b0b47b0b07b0ac7b,
        0x0a97b0a57b0a17b09e7b09a7b0977b0937b0907b08c7b0897b0867b0837b07f7,
        0xb07c7b0797b0767b0737b0707b06d7b06a7b0677b0647b0617b05e7b05b7b059,
        0x7b0567b0537b0517b04e7b04c7b0497b0477b0447b0427b0407b03d7b03b7b03,
        0x97b0377b0357b0337b0317b02f7b02d7b02b7b0297b0277b0257b0237b0227b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0167b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 247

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
        checkHeight grid (reachTick 204 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P247
