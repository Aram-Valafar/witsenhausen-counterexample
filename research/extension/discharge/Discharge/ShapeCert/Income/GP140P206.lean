import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7d97b7657b6a67b5a47b4637b2f17b14b7af837ad9b7ab997a9857a76,
        0x77a5407a3147a0e579eb979c9079a6d79850796387942a792257902878e3378c,
        0x4878a677888e786be784f7783397818477fd877e3377c9877b0377976777f177,
        0x672774fc7738b77221770be76f6176e0a76cb976b6d76a28768e7767ac766757,
        0x654376416762ef761cb760ac75f9175e7a75d6775c5875b4d75a457594275841,
        0x757447564b755547546175371752847519a750b374fcf74eed74e0e74d3274c5,
        0x874b8174aac749da7490a7483c74770746a7745e07451b7445874397742d8742,
        0x1b7415f740a673fef73f3973e8573dd373d2273c7373bc673b1a73a70739c873,
        0x9217387b737d77373573694735f473555734b87341c73382732e973251731ba7,
        0x31257309072ffd72f6b72edb72e4b72dbc72d2f72ca372c1772b8d72b0472a7c,
        0x729f47296e728e972865727e17275f726dd7265d725dd7255e724e072463723e,
        0x77236c722f172277721fe721867210f720987202271fad71f3971ec571e5271d,
        0xe071d6f71cfe71c8e71c1f71bb071b4271ad571a68719fc7199071926718bb71,
        0x852717e97178171719716b27164b715e5715807151b714b771453713f07138d7,
        0x132b712ca7126971208711a871149710ea7108b7102d70fd070f7370f1670eba,
        0x70e5f70e0370da970d4f70cf570c9c70c4370bea70b9270b3b70ae470a8d70a3,
        0x7709e17098c70937708e27088e7083a707e77079470741706ef7069d7064b705,
        0xfa705aa7055970509704ba7046a7041b703cd7037f70331702e3702967024970,
        0x1fd701b17016570119700ce70083700396ffef6ffa56ff5b6ff126fec96fe806,
        0xfe386fdf06fda86fd616fd1a6fcd36fc8c6fc466fc006fbba6fb756fb306faeb,
        0x6faa66fa626fa1e6f9da6f9976f9546f9116f8ce6f88c6f84a6f8086f7c66f78,
        0x56f7436f7036f6c26f6826f6416f6026f5c26f5826f5436f5046f4c66f4876f4,
        0x496f40b6f3cd6f3906f3526f3156f2d86f29c6f25f6f2236f1e76f1ac6f1706f,
        0x1356f0fa6f0bf6f0846f04a6f00f6efd56ef9b6ef626ef286eeef6eeb66ee7d6,
        0xee456ee0c6edd46ed9c6ed646ed2c6ecf56ecbe6ec876ec506ec196ebe36ebac,
        0x6eb766eb406eb0a6ead56ea9f6ea6a6ea356ea006e9cb6e9976e9636e92e6e8f,
        0xa6e8c76e8936e85f6e82c6e7f96e7c66e7936e7616e72e6e6fc6e6ca6e6986e6,
        0x666e6346e6036e5d16e5a06e56f6e53e6e50e6e4dd6e4ad6e47c6e44c6e41c6e,
        0x3ec6e3bd6e38d6e35e6e32f6e3006e2d16e2a26e2736e2456e2176e1e96e1ba6,
        0xe18d6e15f6e1316e1046e0d66e0a96e07c6e04f6e0236dff66dfc96df9d6df71,
        0x6df456df196deed6dec16de966de6a6de3f6de146dde96ddbe6dd936dd686dd3,
        0xe6dd146dce96dcbf6dc956dc6b6dc416dc186dbee6dbc56db9c6db726db496db,
        0x206daf86dacf6daa66da7e6da566da2d6da056d9dd6d9b66d98e6d9666d93f6d,
        0x9176d8f06d8c96d8a26d87b6d8546d82d6d8076d7e06d7ba6d7946d76d6d7476,
        0xd7216d6fc6d6d66d6b06d68b6d6656d6406d61b6d5f66d5d16d5ac6d5876d562,
        0x6d53e6d5196d4f56d4d16d4ad6d4896d4656d4416d41d6d3f96d3d66d3b26d38,
        0xf6d36c6d3496d3266d3036d2e06d2bd6d29a6d2786d2556d2336d2116d1ef6d1,
        0xcc6d1aa6d1896d1676d1456d1236d1026d0e06d0bf6d09e6d07d6d05c6d03b6d,
        0x01a6cff96cfd86cfb86cf976cf776cf566cf366cf166cef66ced66ceb66ce966,
        0xce776ce576ce376ce186cdf96cdd96cdba6cd9b6cd7c6cd5d6cd3e6cd1f6cd01,
        0x6cce26ccc46cca56cc876cc686cc4a6cc2c6cc0e6cbf06cbd26cbb56cb976cb7,
        0x96cb5c6cb3e6cb216cb046cae66cac96caac6ca8f6ca726ca566ca396ca1c6ca,
        0x006c9e36c9c76c9aa6c98e6c9726c9566c93a6c91e6c9026c8e66c8ca6c8af6c,
        0x8936c8786c85c6c8416c8266c80a6c7ef6c7d46c7b96c79e6c7846c7696c74e6,
        0xc7346c7196c6ff6c6e46c6ca6c6b06c6956c67b6c6616c6476c62d6c6146c5fa,
        0x6c5e06c5c76c5ad6c5946c57a6c5616c5486c52f6c5156c4fc6c4e36c4cb6c4b,
        0x26c4996c4806c4686c44f6c4376c41e6c4066c3ee6c3d56c3bd6c3a56c38d6c3,
        0x756c35d6c3466c32e6c3166c2ff6c2e76c2d06c2b86c2a16c28a6c2726c25b6c,
        0x2446c22d6c2166c1ff6c1e96c1d26c1bb6c1a56c18e6c1776c1616c14b6c1346,
        0xc11e6c1086c0f26c0dc6c0c66c0b06c09a6c0846c06f6c0596c0436c02e6c018,
        0x6c0036bfee6bfd86bfc36bfae6bf996bf846bf6f6bf5a6bf456bf306bf1c6bf0,
        0x76bef26bede6bec96beb56bea06be8c6be786be646be506be3c6be286be146be,
        0x006bdec6bdd86bdc46bdb16bd9d6bd8a6bd766bd636bd4f6bd3c6bd296bd166b,
        0xd036bcf06bcdd6bcca6bcb76bca46bc916bc7f6bc6c6bc596bc476bc346bc226,
        0xbc106bbfd6bbeb6bbd96bbc76bbb56bba36bb916bb7f6bb6d6bb5b6bb4a6bb38,
        0x6bb266bb156bb036baf26bae06bacf6babe6baad6ba9c6ba8a6ba796ba686ba5,
        0x86ba476ba366ba256ba146ba046b9f36b9e36b9d26b9c26b9b16b9a16b9916b9,
        0x816b9706b9606b9506b9406b9306b9216b9116b9016b8f16b8e26b8d26b8c26b,
        0x8b36b8a46b8946b8856b8766b8666b8576b8486b8396b82a6b81b6b80c6b7fd6,
        0xb7ef6b7e06b7d16b7c36b7b46b7a66b7976b7896b77a6b76c6b75e6b7506b742,
        0x6b7336b7256b7186b70a6b6fc6b6ee6b6e06b6d26b6c56b6b76b6aa6b69c6b68,
        0xf6b6816b6746b6676b65a6b64c6b63f6b6326b6256b6186b60b6b5ff6b5f26b5,
        0xe56b5d86b5cc6b5bf6b5b36b5a66b59a6b58d6b5816b5756b5686b55c6b5506b,
        0x5446b5386b52c6b5206b5146b5096b4fd6b4f16b4e66b4da6b4ce6b4c36b4b86,
        0xb4ac6b4a16b4966b48a6b47f6b4746b4696b45e6b4536b4486b43d6b4336b428,
        0x6b41d6b4136b4086b3fd6b3f36b3e96b3de6b3d46b3ca6b3bf6b3b56b3ab6b3a,
        0x16b3976b38d6b3836b3796b3706b3666b35c6b3526b3496b33f6b3366b32c6b3,
        0x236b31a6b3106b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2bf6b2b76b,
        0x2ae6b2a56b29d6b2946b28c6b2836b27b6b2736b26a6b2626b25a6b2526b24a6,
        0xb2426b23a6b2326b22a6b2226b21b6b2136b20b6b2046b1fc6b1f56b1ed6b1e6,
        0x6b1df6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1926b18,
        0xb6b1846b17e6b1776b1716b16a6b1646b15e6b1586b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1286b1226b11c6b1166b1116b10b6b1066b1006b0fb6b0f66b,
        0x0f16b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b0a06b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06d6b0696b0666b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03e6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7ec7b79f7b7057b6247b5027b3a87b21b7b0647ae8b7ac967aa8b7a8727a64,
        0xf7a4257a1f779fca79da079b7a7995a797407952d793247912378f2a78d3a78b,
        0x5478977787a3785d8784157825c780ab77f0377d6377bcb77a3a778b17773077,
        0x5b577442772d47716e7700e76eb476d6076c1276ac976986768487670f765db7,
        0x64ac763817625c7613a7601d75f0475def75cde75bd175ac8759c3758c1757c2,
        0x756c7755cf754da753e9752fa7520f751267504074f5d74e7d74d9f74cc474be,
        0xc74b1674a4274971748a2747d67470b746437457d744b9743f77433774279741,
        0xbd741027404a73f9373ede73e2b73d7a73cca73c1c73b7073ac573a1c7397473,
        0x8ce7382973786736e473643735a4735077346a733cf733357329d732057316f7,
        0x30da7304772fb472f2372e9372e0372d7572ce972c5d72bd272b4872abf72a38,
        0x729b17292b728a772823727a07271e7269d7261d7259d7251f724a272425723a,
        0x97232e722b47223b721c27214a720d37205d71fe871f7371eff71e8c71e1971d,
        0xa771d3671cc671c5671be771b7971b0b71a9e71a32719c67195b718f07188771,
        0x81d717b57174d716e57167e71618715b27154d714e97148571421713be7135c7,
        0x12fa7129971238711d87117871119710ba7105c70ffe70fa170f4470ee870e8c,
        0x70e3170dd670d7c70d2270cc870c6f70c1670bbe70b6770b0f70ab870a6270a0,
        0xc709b6709617090c708b87086470810707bd7076a70718706c67067470623705,
        0xd27058170531704e17049270443703f4703a6703587030a702bd702707022370,
        0x1d77018b7013f700f4700a97005e700146ffca6ff806ff366feed6fea56fe5c6,
        0xfe146fdcc6fd846fd3d6fcf66fcb06fc696fc236fbdd6fb986fb526fb0d6fac9,
        0x6fa846fa406f9fc6f9b96f9756f9326f8ef6f8ad6f86b6f8286f7e76f7a56f76,
        0x46f7236f6e26f6a26f6616f6216f5e26f5a26f5636f5246f4e56f4a66f4686f4,
        0x2a6f3ec6f3ae6f3716f3346f2f76f2ba6f27e6f2416f2056f1c96f18e6f1526f,
        0x1176f0dc6f0a16f0676f02c6eff26efb86ef7f6ef456ef0c6eed36ee9a6ee616,
        0xee286edf06edb86ed806ed486ed116ecd96eca26ec6b6ec346ebfe6ebc76eb91,
        0x6eb5b6eb256eaef6eaba6ea856ea506ea1b6e9e66e9b16e97d6e9486e9146e8e,
        0x06e8ad6e8796e8466e8136e7df6e7ad6e77a6e7476e7156e6e36e6b16e67f6e6,
        0x4d6e61b6e5ea6e5b96e5886e5576e5266e4f56e4c56e4946e4646e4346e4046e,
        0x3d56e3a56e3766e3466e3176e2e86e2b96e28b6e25c6e22e6e2006e1d16e1a46,
        0xe1766e1486e11a6e0ed6e0c06e0936e0666e0396e00c6dfe06dfb36df876df5b,
        0x6df2f6df036ded76deab6de806de556de296ddfe6ddd36dda86dd7e6dd536dd2,
        0x96dcfe6dcd46dcaa6dc806dc566dc2d6dc036dbda6dbb06db876db5e6db356db,
        0x0c6dae36dabb6da926da6a6da426da196d9f16d9c96d9a26d97a6d9526d92b6d,
        0x9046d8dc6d8b56d88e6d8676d8416d81a6d7f36d7cd6d7a76d7806d75a6d7346,
        0xd70e6d6e96d6c36d69d6d6786d6536d62d6d6086d5e36d5be6d5996d5756d550,
        0x6d52c6d5076d4e36d4bf6d49b6d4776d4536d42f6d40b6d3e86d3c46d3a16d37,
        0xd6d35a6d3376d3146d2f16d2ce6d2ac6d2896d2676d2446d2226d2006d1dd6d1,
        0xbb6d1996d1786d1566d1346d1136d0f16d0d06d0ae6d08d6d06c6d04b6d02a6d,
        0x0096cfe96cfc86cfa76cf876cf676cf466cf266cf066cee66cec66cea66ce866,
        0xce676ce476ce286ce086cde96cdca6cdab6cd8b6cd6c6cd4e6cd2f6cd106ccf1,
        0x6ccd36ccb46cc966cc786cc596cc3b6cc1d6cbff6cbe16cbc36cba66cb886cb6,
        0xb6cb4d6cb306cb126caf56cad86cabb6ca9e6ca816ca646ca476ca2b6ca0e6c9,
        0xf16c9d56c9b96c99c6c9806c9646c9486c92c6c9106c8f46c8d86c8bd6c8a16c,
        0x8856c86a6c84f6c8336c8186c7fd6c7e26c7c76c7ac6c7916c7766c75b6c7416,
        0xc7266c70c6c6f16c6d76c6bd6c6a36c6886c66e6c6546c63a6c6216c6076c5ed,
        0x6c5d36c5ba6c5a06c5876c56e6c5546c53b6c5226c5096c4f06c4d76c4be6c4a,
        0x56c48d6c4746c45b6c4436c42a6c4126c3fa6c3e26c3c96c3b16c3996c3816c3,
        0x696c3526c33a6c3226c30a6c2f36c2db6c2c46c2ad6c2956c27e6c2676c2506c,
        0x2396c2226c20b6c1f46c1dd6c1c66c1b06c1996c1836c16c6c1566c1406c1296,
        0xc1136c0fd6c0e76c0d16c0bb6c0a56c08f6c0796c0646c04e6c0396c0236c00e,
        0x6bff86bfe36bfce6bfb86bfa36bf8e6bf796bf646bf4f6bf3b6bf266bf116bef,
        0xd6bee86bed36bebf6beab6be966be826be6e6be5a6be466be326be1e6be0a6bd,
        0xf66bde26bdce6bdbb6bda76bd936bd806bd6d6bd596bd466bd336bd1f6bd0c6b,
        0xcf96bce66bcd36bcc06bcad6bc9b6bc886bc756bc636bc506bc3e6bc2b6bc196,
        0xbc066bbf46bbe26bbd06bbbe6bbac6bb9a6bb886bb766bb646bb526bb416bb2f,
        0x6bb1e6bb0c6bafb6bae96bad86bac76bab56baa46ba936ba826ba716ba606ba4,
        0xf6ba3e6ba2d6ba1d6ba0c6b9fb6b9eb6b9da6b9ca6b9ba6b9a96b9996b9896b9,
        0x796b9686b9586b9486b9386b9286b9196b9096b8f96b8e96b8da6b8ca6b8bb6b,
        0x8ab6b89c6b88d6b87d6b86e6b85f6b8506b8416b8326b8236b8146b8056b7f66,
        0xb7e76b7d96b7ca6b7bb6b7ad6b79e6b7906b7826b7736b7656b7576b7496b73b,
        0x6b72c6b71e6b7116b7036b6f56b6e76b6d96b6cc6b6be6b6b06b6a36b6956b68,
        0x86b67b6b66d6b6606b6536b6466b6396b62c6b61f6b6126b6056b5f86b5eb6b5,
        0xdf6b5d26b5c56b5b96b5ac6b5a06b5936b5876b57b6b56f6b5626b5566b54a6b,
        0x53e6b5326b5266b51a6b50f6b5036b4f76b4eb6b4e06b4d46b4c96b4bd6b4b26,
        0xb4a76b49b6b4906b4856b47a6b46f6b4646b4596b44e6b4436b4386b42d6b423,
        0x6b4186b40d6b4036b3f86b3ee6b3e36b3d96b3cf6b3c46b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3746b36b6b3616b3576b34e6b3446b33b6b3316b3286b3,
        0x1e6b3156b30c6b3036b2fa6b2f06b2e76b2de6b2d56b2cd6b2c46b2bb6b2b26b,
        0x2aa6b2a16b2986b2906b2876b27f6b2776b26e6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21e6b2176b20f6b2076b2006b1f86b1f16b1ea6b1e2,
        0x6b1db6b1d46b1cd6b1c56b1be6b1b76b1b06b1a96b1a36b19c6b1956b18e6b18,
        0x86b1816b17b6b1746b16e6b1676b1616b15b6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0276b0246b0226b0206b01e6b01d6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 206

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
        checkHeight grid (reachTick 140 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 206 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 206 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 206 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 206 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 206 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 206 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P206
