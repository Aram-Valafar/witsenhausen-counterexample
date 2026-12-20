import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bf079bc079b7079b0179a75799d07990e798367974879645795307940,
        0xc792da7919b7905278f0178da878c4b78ae8789827881a786b178547783dc782,
        0x737810b77fa577e4077cde77b7e77a22778c97777377622774d2773877724077,
        0x0fc76fbc76e7f76d4776c1276ae2769b47688b76765766437652476409762f17,
        0x61dd760cc75fbf75eb475dad75ca975ba975aab759b0758b9757c4756d2755e3,
        0x754f67540d75325752417515f7507f74fa274ec774def74d1974c4574b7474aa,
        0x5749d77490c748437477c746b7745f47453374474743b6742fb7424174189740,
        0xd37401e73f6b73eba73e0a73d5c73caf73c0473b5b73ab373a0c73967738c473,
        0x82173780736e173642735a5735097346f733d67333e732a7732117317d730ea7,
        0x305872fc772f3772ea872e1a72d8d72d0272c7772bee72b6572add72a57729d1,
        0x7294c728c972846727c472742726c272643725c572547724ca7244e723d37235,
        0x9722df72267721ef72177721017208b7201671fa271f2f71ebc71e4a71dd971d,
        0x6871cf871c8971c1a71bac71b3f71ad271a66719fb7199071926718bc7185371,
        0x7eb717837171c716b57164f715ea7158571521714bd7145a713f771395713337,
        0x12d27127171211711b271153710f4710967103870fdb70f7f70f2270ec770e6b,
        0x70e1170db670d5c70d0370caa70c5170bf970ba270b4a70af470a9d70a47709f,
        0x27099c70948708f37089f7084c707f8707a67075370701706b07065e7060d705,
        0xbd7056d7051d704cd7047e70430703e17039370345702f8702ab7025e7021270,
        0x1c67017a7012f700e4700997004f700056ffbb6ff726ff286fee06fe976fe4f6,
        0xfe076fdbf6fd786fd316fcea6fca46fc5e6fc186fbd26fb8d6fb486fb036fabe,
        0x6fa7a6fa366f9f36f9af6f96c6f9296f8e76f8a46f8626f8206f7df6f79d6f75,
        0xc6f71b6f6db6f69b6f65a6f61b6f5db6f59c6f55d6f51e6f4df6f4a16f4626f4,
        0x246f3e76f3a96f36c6f32f6f2f26f2b56f2796f23d6f2016f1c56f18a6f14f6f,
        0x1136f0d96f09e6f0636f0296efef6efb56ef7c6ef426ef096eed06ee976ee5f6,
        0xee266edee6edb66ed7e6ed476ed0f6ecd86eca16ec6a6ec336ebfd6ebc66eb90,
        0x6eb5a6eb256eaef6eaba6ea846ea4f6ea1a6e9e66e9b16e97d6e9496e9156e8e,
        0x16e8ad6e87a6e8466e8136e7e06e7ad6e77b6e7486e7166e6e46e6b26e6806e6,
        0x4e6e61d6e5eb6e5ba6e5896e5586e5286e4f76e4c76e4966e4666e4366e4066e,
        0x3d76e3a76e3786e3496e31a6e2eb6e2bc6e28d6e25f6e2316e2026e1d46e1a66,
        0xe1796e14b6e11e6e0f06e0c36e0966e0696e03c6e0106dfe36dfb76df8a6df5e,
        0x6df326df066dedb6deaf6de846de586de2d6de026ddd76ddac6dd826dd576dd2,
        0xd6dd026dcd86dcae6dc846dc5b6dc316dc076dbde6dbb56db8b6db626db396db,
        0x116dae86dabf6da976da6e6da466da1e6d9f66d9ce6d9a66d97f6d9576d9306d,
        0x9096d8e16d8ba6d8936d86c6d8466d81f6d7f96d7d26d7ac6d7866d7606d73a6,
        0xd7146d6ee6d6c86d6a36d67d6d6586d6336d60e6d5e96d5c46d59f6d57a6d556,
        0x6d5316d50d6d4e96d4c46d4a06d47c6d4586d4356d4116d3ed6d3ca6d3a76d38,
        0x36d3606d33d6d31a6d2f76d2d46d2b26d28f6d26d6d24a6d2286d2066d1e36d1,
        0xc16d1a06d17e6d15c6d13a6d1196d0f76d0d66d0b56d0936d0726d0516d0306d,
        0x0106cfef6cfce6cfae6cf8d6cf6d6cf4d6cf2c6cf0c6ceec6cecc6cead6ce8d6,
        0xce6d6ce4e6ce2e6ce0f6cdef6cdd06cdb16cd926cd736cd546cd356cd166ccf8,
        0x6ccd96ccbb6cc9c6cc7e6cc606cc426cc246cc066cbe86cbca6cbac6cb8f6cb7,
        0x16cb546cb366cb196cafc6cade6cac16caa46ca876ca6b6ca4e6ca316ca156c9,
        0xf86c9dc6c9bf6c9a36c9876c96b6c94e6c9326c9176c8fb6c8df6c8c36c8a86c,
        0x88c6c8716c8556c83a6c81f6c8046c7e86c7cd6c7b36c7986c77d6c7626c7486,
        0xc72d6c7126c6f86c6de6c6c36c6a96c68f6c6756c65b6c6416c6276c60e6c5f4,
        0x6c5da6c5c16c5a76c58e6c5746c55b6c5426c5296c5106c4f76c4de6c4c56c4a,
        0xc6c4936c47b6c4626c44a6c4316c4196c4006c3e86c3d06c3b86c3a06c3886c3,
        0x706c3586c3406c3296c3116c2fa6c2e26c2cb6c2b36c29c6c2856c26d6c2566c,
        0x23f6c2286c2116c1fb6c1e46c1cd6c1b66c1a06c1896c1736c15c6c1466c1306,
        0xc11a6c1046c0ed6c0d76c0c16c0ac6c0966c0806c06a6c0556c03f6c02a6c014,
        0x6bfff6bfe96bfd46bfbf6bfaa6bf956bf806bf6b6bf566bf416bf2c6bf186bf0,
        0x36beee6beda6bec56beb16be9d6be886be746be606be4c6be386be246be106bd,
        0xfc6bde86bdd56bdc16bdad6bd9a6bd866bd736bd5f6bd4c6bd396bd266bd136b,
        0xcff6bcec6bcd96bcc76bcb46bca16bc8e6bc7b6bc696bc566bc446bc316bc1f6,
        0xbc0d6bbfa6bbe86bbd66bbc46bbb26bba06bb8e6bb7c6bb6a6bb596bb476bb35,
        0x6bb246bb126bb016baef6bade6bacd6babb6baaa6ba996ba886ba776ba666ba5,
        0x56ba446ba336ba236ba126ba016b9f16b9e06b9d06b9bf6b9af6b99f6b98e6b9,
        0x7e6b96e6b95e6b94e6b93e6b92e6b91e6b90f6b8ff6b8ef6b8e06b8d06b8c06b,
        0x8b16b8a26b8926b8836b8746b8646b8556b8466b8376b8286b8196b80a6b7fc6,
        0xb7ed6b7de6b7cf6b7c16b7b26b7a46b7956b7876b7796b76a6b75c6b74e6b740,
        0x6b7326b7246b7166b7086b6fa6b6ec6b6df6b6d16b6c36b6b66b6a86b69b6b68,
        0xd6b6806b6736b6656b6586b64b6b63e6b6316b6246b6176b60a6b5fd6b5f06b5,
        0xe46b5d76b5ca6b5be6b5b16b5a56b5986b58c6b5806b5736b5676b55b6b54f6b,
        0x5436b5376b52b6b51f6b5136b5086b4fc6b4f06b4e46b4d96b4cd6b4c26b4b76,
        0xb4ab6b4a06b4956b4896b47e6b4736b4686b45d6b4526b4476b43c6b4326b427,
        0x6b41c6b4126b4076b3fd6b3f26b3e86b3dd6b3d36b3c96b3be6b3b46b3aa6b3a,
        0x06b3966b38c6b3826b3796b36f6b3656b35b6b3526b3486b33f6b3356b32c6b3,
        0x226b3196b3106b3076b2fd6b2f46b2eb6b2e26b2d96b2d06b2c86b2bf6b2b66b,
        0x2ad6b2a56b29c6b2946b28b6b2836b27a6b2726b26a6b2626b2596b2516b2496,
        0xb2416b2396b2316b22a6b2226b21a6b2126b20b6b2036b1fc6b1f46b1ed6b1e5,
        0x6b1de6b1d76b1d06b1c96b1c16b1ba6b1b36b1ac6b1a66b19f6b1986b1916b18,
        0xb6b1846b17d6b1776b1716b16a6b1646b15d6b1576b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1276b1226b11c6b1166b1116b10b6b1066b1006b0fb6b0f66b,
        0x0f06b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c36b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b09f6b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03d6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bf879bd879b9879b3879abb79a227996f798a1797be796c5795b97949d7937,
        0x279239790f578fa878e5378cf878b9878a33788cc78764785fa7849078326781,
        0xbd7805677ef177d8d77c2c77acf779747781d776c9775787742b772e27719c77,
        0x05a76f1c76de276cab76b7876a4a7691e767f6766d2765b2764957637c762667,
        0x61537604475f3875e3075d2a75c2875b2975a2d759347583d7574a7565a7556c,
        0x7548175398752b2751cf750ee7501074f3474e5b74d8474caf74bdc74b0c74a3,
        0xd74971748a7747df747197465574593744d374415743587429d741e57412d740,
        0x7873fc473f1273e6273db373d0573c5a73baf73b0773a5f739b9739157387273,
        0x7d07373073691735f373557734bc734227338a732f27325c731c773133730a07,
        0x300f72f7e72eef72e6172dd472d4772cbc72c3272ba972b2172a9a72a147298e,
        0x7290a72887728047278372702726827260472586725087248c72410723967231,
        0xc722a37222a721b37213c720c67205171fdc71f6871ef571e8371e1171da071d,
        0x3071cc071c5171be371b7571b0871a9c71a30719c57195b718f1718877181f71,
        0x7b77174f716e8716827161c715b771553714ef7148b71428713c671364713027,
        0x12a271241711e17118271123710c5710677100a70fad70f5070ef470e9970e3e,
        0x70de370d8970d3070cd670c7e70c2570bcd70b7670b1f70ac870a7270a1c709c,
        0x7709727091d708c97087570822707cf7077c7072a706d87068770636705e5705,
        0x9570545704f5704a67045770408703ba7036c7031f702d27028570238701ec70,
        0x1a07015570109700bf700747002a6ffe06ff966ff4d6ff046febb6fe736fe2b6,
        0xfde36fd9c6fd546fd0d6fcc76fc816fc3b6fbf56fbaf6fb6a6fb256fae16fa9c,
        0x6fa586fa146f9d16f98e6f94b6f9086f8c56f8836f8416f7ff6f7be6f77d6f73,
        0xc6f6fb6f6bb6f67a6f63a6f5fb6f5bb6f57c6f53d6f4fe6f4c06f4816f4436f4,
        0x066f3c86f38b6f34d6f3106f2d46f2976f25b6f21f6f1e36f1a86f16c6f1316f,
        0x0f66f0bb6f0816f0466f00c6efd26ef996ef5f6ef266eeed6eeb46ee7b6ee426,
        0xee0a6edd26ed9a6ed626ed2b6ecf36ecbc6ec856ec4f6ec186ebe26ebab6eb75,
        0x6eb3f6eb0a6ead46ea9f6ea6a6ea356ea006e9cb6e9976e9636e92f6e8fb6e8c,
        0x76e8936e8606e82d6e7fa6e7c76e7946e7616e72f6e6fd6e6cb6e6996e6676e6,
        0x356e6046e5d36e5a26e5716e5406e50f6e4df6e4ae6e47e6e44e6e41e6e3ef6e,
        0x3bf6e3906e3606e3316e3026e2d36e2a56e2766e2486e2196e1eb6e1bd6e18f6,
        0xe1626e1346e1076e0da6e0ac6e07f6e0536e0266dff96dfcd6dfa06df746df48,
        0x6df1c6def16dec56de996de6e6de436de186dded6ddc26dd976dd6c6dd426dd1,
        0x86dced6dcc36dc996dc6f6dc466dc1c6dbf36dbc96dba06db776db4e6db256da,
        0xfc6dad46daab6da836da5a6da326da0a6d9e26d9ba6d9936d96b6d9446d91c6d,
        0x8f56d8ce6d8a76d8806d8596d8326d80c6d7e56d7bf6d7996d7736d74d6d7276,
        0xd7016d6db6d6b66d6906d66b6d6456d6206d5fb6d5d66d5b16d58d6d5686d543,
        0x6d51f6d4fb6d4d66d4b26d48e6d46a6d4476d4236d3ff6d3dc6d3b86d3956d37,
        0x26d34e6d32b6d3096d2e66d2c36d2a06d27e6d25b6d2396d2176d1f56d1d26d1,
        0xb06d18f6d16d6d14b6d12a6d1086d0e76d0c56d0a46d0836d0626d0416d0206c,
        0xfff6cfdf6cfbe6cf9d6cf7d6cf5d6cf3c6cf1c6cefc6cedc6cebc6ce9d6ce7d6,
        0xce5d6ce3e6ce1e6cdff6cde06cdc16cda16cd826cd636cd456cd266cd076cce9,
        0x6ccca6ccac6cc8d6cc6f6cc516cc336cc156cbf76cbd96cbbb6cb9d6cb806cb6,
        0x26cb456cb286cb0a6caed6cad06cab36ca966ca796ca5c6ca3f6ca236ca066c9,
        0xea6c9cd6c9b16c9956c9796c95c6c9406c9246c9096c8ed6c8d16c8b56c89a6c,
        0x87e6c8636c8486c82c6c8116c7f66c7db6c7c06c7a56c78a6c7706c7556c73a6,
        0xc7206c7056c6eb6c6d16c6b66c69c6c6826c6686c64e6c6346c61a6c6016c5e7,
        0x6c5cd6c5b46c59a6c5816c5686c54e6c5356c51c6c5036c4ea6c4d16c4b86c4a,
        0x06c4876c46e6c4566c43d6c4256c40d6c3f46c3dc6c3c46c3ac6c3946c37c6c3,
        0x646c34c6c3356c31d6c3056c2ee6c2d66c2bf6c2a86c2906c2796c2626c24b6c,
        0x2346c21d6c2066c1ef6c1d86c1c26c1ab6c1956c17e6c1686c1516c13b6c1256,
        0xc10f6c0f86c0e26c0cc6c0b76c0a16c08b6c0756c05f6c04a6c0346c01f6c009,
        0x6bff46bfdf6bfca6bfb46bf9f6bf8a6bf756bf606bf4c6bf376bf226bf0d6bef,
        0x96bee46bed06bebb6bea76be936be7e6be6a6be566be426be2e6be1a6be066bd,
        0xf26bdde6bdcb6bdb76bda46bd906bd7d6bd696bd566bd436bd2f6bd1c6bd096b,
        0xcf66bce36bcd06bcbd6bcaa6bc986bc856bc726bc606bc4d6bc3b6bc286bc166,
        0xbc046bbf16bbdf6bbcd6bbbb6bba96bb976bb856bb736bb616bb506bb3e6bb2c,
        0x6bb1b6bb096baf86bae76bad56bac46bab36baa26ba906ba7f6ba6e6ba5d6ba4,
        0xd6ba3c6ba2b6ba1a6ba0a6b9f96b9e86b9d86b9c86b9b76b9a76b9976b9866b9,
        0x766b9666b9566b9466b9366b9266b9166b9076b8f76b8e76b8d86b8c86b8b96b,
        0x8a96b89a6b88b6b87b6b86c6b85d6b84e6b83f6b8306b8216b8126b8036b7f46,
        0xb7e56b7d76b7c86b7ba6b7ab6b79d6b78e6b7806b7726b7636b7556b7476b739,
        0x6b72b6b71d6b70f6b7016b6f36b6e56b6d86b6ca6b6bc6b6af6b6a16b6946b68,
        0x76b6796b66c6b65f6b6526b6446b6376b62a6b61d6b6106b6046b5f76b5ea6b5,
        0xdd6b5d16b5c46b5b76b5ab6b59f6b5926b5866b57a6b56d6b5616b5556b5496b,
        0x53d6b5316b5256b5196b50d6b5026b4f66b4ea6b4df6b4d36b4c86b4bc6b4b16,
        0xb4a56b49a6b48f6b4846b4796b46e6b4636b4586b44d6b4426b4376b42c6b422,
        0x6b4176b40c6b4026b3f76b3ed6b3e26b3d86b3ce6b3c46b3b96b3af6b3a56b39,
        0xb6b3916b3876b37d6b3746b36a6b3606b3576b34d6b3436b33a6b3306b3276b3,
        0x1e6b3146b30b6b3026b2f96b2f06b2e76b2de6b2d56b2cc6b2c36b2ba6b2b26b,
        0x2a96b2a06b2986b28f6b2876b27f6b2766b26e6b2666b25d6b2556b24d6b2456,
        0xb23d6b2356b22e6b2266b21e6b2166b20f6b2076b1ff6b1f86b1f16b1e96b1e2,
        0x6b1db6b1d36b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19b6b1956b18e6b18,
        0x76b1816b17a6b1746b16d6b1676b1616b15a6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1246b11f6b1196b1136b10e6b1086b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e36b0de6b0d96b0d46b0d06b0cb6b0c66b0c16b0bc6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0756b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 199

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
        checkHeight grid (reachTick 140 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 199 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 199 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 199 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 199 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 199 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 199 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P199
