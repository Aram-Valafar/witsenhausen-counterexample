import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P180

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074ffe74ffa74ff274fe874fda74fc974fb674f9f74f8674f6a74f4a74f2,
        0x874f0474edc74eb274e8574e5674e2474def74db874d7f74d4374d0574cc574c,
        0x8274c3e74bf774bae74b6374b1774ac874a7874a26749d37497d74926748ce74,
        0x87474819747bd7475f747007469f7463e745db7457874514744ae74448743e07,
        0x437874310742a67423c741d174166740fa7408d7402073fb373f4573ed773e68,
        0x73df973d8a73d1a73cab73c3b73bca73b5a73aea73a7973a087399873927738b,
        0x673845737d473764736f37368273611735a173530734c073450733e073370733,
        0x007329173221731b273143730d47306672ff872f8a72f1c72eae72e4172dd472,
        0xd6772cfb72c8f72c2372bb872b4c72ae272a7772a0d729a372939728d0728677,
        0x27fe727967272e726c67265f725f8725927252c724c672460723fb7239672332,
        0x722ce7226a72207721a472141720df7207d7201b71fba71f5971ef971e9971e3,
        0x971dda71d7b71d1c71cbe71c6071c0271ba571b4871aeb71a8f71a33719d8719,
        0x7d71922718c87186e71814717ba7176171709716b07165871601715a97155271,
        0x4fc714a57144f713fa713a47134f712fb712a671252711ff711ab71158711057,
        0x10b3710617100f70fbe70f6c70f1c70ecb70e7b70e2b70ddb70d8c70d3d70cee,
        0x70ca070c5270c0470bb670b6970b1c70acf70a8370a37709eb7099f709547090,
        0x9708bf708747082a707e0707977074d70704706bb706737062b705e37059b705,
        0x537050c704c57047f70438703f2703ac7036770321702dc70297702527020e70,
        0x1ca7018670142700ff700bc70079700366fff36ffb16ff6f6ff2d6feec6feaa6,
        0xfe696fe286fde86fda76fd676fd276fce76fca86fc686fc296fbea6fbac6fb6d,
        0x6fb2f6faf16fab36fa766fa386f9fb6f9be6f9816f9456f9086f8cc6f8906f85,
        0x46f8196f7de6f7a26f7676f72d6f6f26f6b86f67d6f6436f60a6f5d06f5976f5,
        0x5d6f5246f4eb6f4b36f47a6f4426f40a6f3d26f39a6f3626f32b6f2f46f2bd6f,
        0x2866f24f6f2196f1e26f1ac6f1766f1406f10b6f0d56f0a06f06b6f0366f0016,
        0xefcc6ef986ef636ef2f6eefb6eec76ee946ee606ee2d6edfa6edc66ed946ed61,
        0x6ed2e6ecfc6ecca6ec976ec666ec346ec026ebd16eb9f6eb6e6eb3d6eb0c6ead,
        0xb6eaab6ea7a6ea4a6ea1a6e9ea6e9ba6e98a6e95b6e92b6e8fc6e8cd6e89e6e8,
        0x6f6e8406e8116e7e36e7b56e7866e7586e72a6e6fd6e6cf6e6a26e6746e6476e,
        0x61a6e5ed6e5c06e5936e5676e53a6e50e6e4e26e4b66e48a6e45e6e4326e4076,
        0xe3db6e3b06e3856e35a6e32f6e3046e2d96e2af6e2846e25a6e2306e2056e1db,
        0x6e1b26e1886e15e6e1356e10b6e0e26e0b96e0906e0676e03e6e0166dfed6dfc,
        0x56df9c6df746df4c6df246defc6ded46dead6de856de5e6de366de0f6dde86dd,
        0xc16dd9a6dd736dd4c6dd266dcff6dcd96dcb36dc8d6dc676dc416dc1b6dbf56d,
        0xbcf6dbaa6db846db5f6db3a6db156daf06dacb6daa66da816da5d6da386da146,
        0xd9f06d9cb6d9a76d9836d95f6d93b6d9186d8f46d8d16d8ad6d88a6d8676d843,
        0x6d8206d7fd6d7db6d7b86d7956d7736d7506d72e6d70b6d6e96d6c76d6a56d68,
        0x36d6616d63f6d61e6d5fc6d5db6d5b96d5986d5776d5566d5356d5146d4f36d4,
        0xd26d4b16d4916d4706d4506d4306d40f6d3ef6d3cf6d3af6d38f6d36f6d3506d,
        0x3306d3116d2f16d2d26d2b26d2936d2746d2556d2366d2176d1f86d1d96d1bb6,
        0xd19c6d17e6d15f6d1416d1236d1056d0e76d0c96d0ab6d08d6d06f6d0516d034,
        0x6d0166cff96cfdb6cfbe6cfa16cf846cf676cf4a6cf2d6cf106cef36ced76ceb,
        0xa6ce9d6ce816ce656ce486ce2c6ce106cdf46cdd86cdbc6cda06cd846cd696cd,
        0x4d6cd326cd166ccfb6ccdf6ccc46cca96cc8e6cc736cc586cc3d6cc226cc076c,
        0xbed6cbd26cbb76cb9d6cb836cb686cb4e6cb346cb1a6cb006cae66cacc6cab26,
        0xca986ca7f6ca656ca4b6ca326ca186c9ff6c9e66c9cd6c9b36c99a6c9816c968,
        0x6c9506c9376c91e6c9056c8ed6c8d46c8bc6c8a36c88b6c8736c85b6c8426c82,
        0xa6c8126c7fa6c7e26c7cb6c7b36c79b6c7846c76c6c7556c73d6c7266c70f6c6,
        0xf76c6e06c6c96c6b26c69b6c6846c66d6c6576c6406c6296c6136c5fc6c5e66c,
        0x5cf6c5b96c5a36c58c6c5766c5606c54a6c5346c51e6c5086c4f36c4dd6c4c76,
        0xc4b26c49c6c4876c4716c45c6c4466c4316c41c6c4076c3f26c3dd6c3c86c3b3,
        0x6c39e6c38a6c3756c3606c34c6c3376c3236c30e6c2fa6c2e66c2d16c2bd6c2a,
        0x96c2956c2816c26d6c2596c2466c2326c21e6c20a6c1f76c1e36c1d06c1bd6c1,
        0xa96c1966c1836c1706c15c6c1496c1366c1236c1116c0fe6c0eb6c0d86c0c66c,
        0x0b36c0a06c08e6c07b6c0696c0576c0456c0326c0206c00e6bffc6bfea6bfd86,
        0xbfc66bfb46bfa36bf916bf7f6bf6e6bf5c6bf4b6bf396bf286bf176bf056bef4,
        0x6bee36bed26bec16beb06be9f6be8e6be7d6be6d6be5c6be4b6be3b6be2a6be1,
        0x96be096bdf96bde86bdd86bdc86bdb86bda86bd976bd876bd786bd686bd586bd,
        0x486bd386bd296bd196bd096bcfa6bcea6bcdb6bccc6bcbc6bcad6bc9e6bc8f6b,
        0xc806bc706bc616bc536bc446bc356bc266bc176bc096bbfa6bbeb6bbdd6bbce6,
        0xbbc06bbb26bba36bb956bb876bb796bb6b6bb5d6bb4f6bb416bb336bb256bb17,
        0x6bb096bafc6baee6bae06bad36bac56bab86baab6ba9d6ba906ba836ba766ba6,
        0x96ba5c6ba4f6ba426ba356ba286ba1b6ba0e6ba026b9f56b9e86b9dc6b9cf6b9,
        0xc36b9b66b9aa6b99e6b9926b9856b9796b96d6b9616b9556b9496b93d6b9326b,
        0x9266b91a6b90e6b9036b8f76b8ec6b8e06b8d56b8c96b8be6b8b36b8a86b89d6,
        0xb8916b8866b87b6b8706b8656b85b6b8506b8456b83a6b8306b8256b81b6b810,
        0x6b8066b7fb6b7f16b7e76b7dc6b7d26b7c86b7be6b7b46b7aa6b7a06b7966b78,
        0xc6b7836b7796b76f6b7666b75c6b7526b7496b7406b7366b72d6b7246b71a6b7,
        0x116b7086b6ff6b6f66b6ed6b6e46b6db6b6d36b6ca6b6c16b6b86b6b06b6a76b,
        0x69f6b6966b68e6b6866b67d6b6756b66d6b6656b65d6b6556b64d6b6456b63d6,
        0xb6356b62d6b6266b61e6b6166b60f6b6076b6006b5f86b5f16b5ea6b5e26b5db,
        0x6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59d6b5966b58f6b5896b58,
        0x26b57c6b5756b56f6b5696b5636b55c6b5566b5506b54a6b5446b53e6b5386b5,
        0x326b52d6b5276b5216b51c6b5166b5106b50b6b5066b5006b4fb6b4f66b4f06b,
        0x4eb6b4e66b4e16b4dc6b4d76b4d26b4ce6b4c96b4c46b4bf6b4bb6b4b66b4b26,
        0xb4ad6b4a96b4a56b4a06b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45d6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4426b43f6b43c6b43a6b4376b4356b4326b4306b4,
        0x2d6b42b6b4296b4276b4256b4236b4216b41f6b41d6b41b6b4196b4186b4166b,
        0x4146b4136b4116b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74fff74ffc74ff674fed74fe174fd274fc074faa74f9374f7874f5a74f3974f1,
        0x674ef074ec774e9b74e6d74e3d74e0974dd474d9b74d6174d2474ce574ca374c,
        0x6074c1a74bd274b8974b3d74aef74aa074a4f749fc749a874952748fa748a174,
        0x847747eb7478d7472f746cf7466f7460d745aa74546744e17447b74414743ac7,
        0x4344742db74271742067419b74130740c37405773fe973f7c73f0e73e9f73e30,
        0x73dc173d5273ce273c7273c0273b9273b2273ab173a41739d07395f738ee7387,
        0xd7380d7379c7372b736ba7364a735d973568734f87348873418733a873338732,
        0xc873259731ea7317a7310c7309d7302f72fc072f5372ee572e7872e0a72d9e72,
        0xd3172cc572c5972bed72b8272b1772aac72a42729d77296e729047289b728327,
        0x27ca72762726fa726937262c725c57255f724f8724937242e723c97236472300,
        0x7229c72238721d57217272110720ae7204c71feb71f8a71f2971ec971e6971e0,
        0x971daa71d4b71ced71c8f71c3171bd371b7671b1a71abd71a6171a06719aa719,
        0x4f718f57189b71841717e77178e71735716dc716847162c715d57157e7152771,
        0x4d07147a71424713cf7137a71325712d07127c71228711d5711827112f710dc7,
        0x108a7103870fe670f9570f4470ef370ea370e5370e0370db470d6470d1570cc7,
        0x70c7970c2b70bdd70b8f70b4270af670aa970a5d70a11709c57097a7092f708e,
        0x4708997084f70805707bb7077270729706e0706977064f70607705bf70577705,
        0x30704e9704a27045b70415703cf7038970344702fe702b97027570230701ec70,
        0x1a87016470120700dd7009a70057700156ffd26ff906ff4e6ff0c6fecb6fe8a6,
        0xfe496fe086fdc76fd876fd476fd076fcc86fc886fc496fc0a6fbcb6fb8d6fb4e,
        0x6fb106fad26fa946fa576fa1a6f9dd6f9a06f9636f9266f8ea6f8ae6f8726f83,
        0x76f7fb6f7c06f7856f74a6f70f6f6d56f69b6f6606f6276f5ed6f5b36f57a6f5,
        0x416f5086f4cf6f4966f45e6f4266f3ee6f3b66f37e6f3476f30f6f2d86f2a16f,
        0x26a6f2346f1fd6f1c76f1916f15b6f1256f0f06f0ba6f0856f0506f01b6efe66,
        0xefb26ef7d6ef496ef156eee16eead6ee7a6ee466ee136ede06edad6ed7a6ed48,
        0x6ed156ece36ecb16ec7e6ec4d6ec1b6ebe96ebb86eb876eb566eb256eaf46eac,
        0x36ea926ea626ea326ea026e9d26e9a26e9726e9436e9136e8e46e8b56e8866e8,
        0x576e8296e7fa6e7cc6e79e6e76f6e7416e7146e6e66e6b86e68b6e65e6e6306e,
        0x6036e5d66e5aa6e57d6e5506e5246e4f86e4cc6e4a06e4746e4486e41c6e3f16,
        0xe3c56e39a6e36f6e3446e3196e2ee6e2c46e2996e26f6e2456e21a6e1f06e1c6,
        0x6e19d6e1736e1496e1206e0f76e0ce6e0a46e07b6e0536e02a6e0016dfd96dfb,
        0x06df886df606df386df106dee86dec06de996de716de4a6de236ddfb6ddd46dd,
        0xad6dd876dd606dd396dd136dcec6dcc66dca06dc7a6dc546dc2e6dc086dbe26d,
        0xbbd6db976db726db4d6db276db026dadd6dab86da946da6f6da4a6da266da026,
        0xd9dd6d9b96d9956d9716d94d6d92a6d9066d8e26d8bf6d89b6d8786d8556d832,
        0x6d80f6d7ec6d7c96d7a66d7846d7616d73f6d71c6d6fa6d6d86d6b66d6946d67,
        0x26d6506d62f6d60d6d5ec6d5ca6d5a96d5876d5666d5456d5246d5036d4e36d4,
        0xc26d4a16d4816d4606d4406d4206d3ff6d3df6d3bf6d39f6d37f6d3606d3406d,
        0x3206d3016d2e16d2c26d2a36d2846d2646d2456d2266d2086d1e96d1ca6d1ac6,
        0xd18d6d16f6d1506d1326d1146d0f66d0d86d0ba6d09c6d07e6d0606d0436d025,
        0x6d0076cfea6cfcd6cfaf6cf926cf756cf586cf3b6cf1e6cf026cee56cec86cea,
        0xc6ce8f6ce736ce566ce3a6ce1e6ce026cde66cdca6cdae6cd926cd776cd5b6cd,
        0x3f6cd246cd086cced6ccd26ccb66cc9b6cc806cc656cc4a6cc2f6cc156cbfa6c,
        0xbdf6cbc56cbaa6cb906cb756cb5b6cb416cb276cb0d6caf36cad96cabf6caa56,
        0xca8b6ca726ca586ca3f6ca256ca0c6c9f26c9d96c9c06c9a76c98e6c9756c95c,
        0x6c9436c92a6c9126c8f96c8e06c8c86c8b06c8976c87f6c8676c84e6c8366c81,
        0xe6c8066c7ee6c7d76c7bf6c7a76c78f6c7786c7606c7496c7326c71a6c7036c6,
        0xec6c6d56c6be6c6a76c6906c6796c6626c64b6c6346c61e6c6076c5f16c5da6c,
        0x5c46c5ae6c5976c5816c56b6c5556c53f6c5296c5136c4fd6c4e86c4d26c4bc6,
        0xc4a76c4916c47c6c4666c4516c43c6c4276c4126c3fc6c3e76c3d26c3be6c3a9,
        0x6c3946c37f6c36b6c3566c3416c32d6c3186c3046c2f06c2dc6c2c76c2b36c29,
        0xf6c28b6c2776c2636c24f6c23c6c2286c2146c2016c1ed6c1da6c1c66c1b36c1,
        0xa06c18c6c1796c1666c1536c1406c12d6c11a6c1076c0f46c0e26c0cf6c0bc6c,
        0x0aa6c0976c0856c0726c0606c04e6c03b6c0296c0176c0056bff36bfe16bfcf6,
        0xbfbd6bfac6bf9a6bf886bf776bf656bf536bf426bf316bf1f6bf0e6befd6beec,
        0x6beda6bec96beb86bea76be976be866be756be646be536be436be326be226be1,
        0x16be016bdf16bde06bdd06bdc06bdb06bda06bd8f6bd7f6bd706bd606bd506bd,
        0x406bd306bd216bd116bd026bcf26bce36bcd36bcc46bcb56bca56bc966bc876b,
        0xc786bc696bc5a6bc4b6bc3c6bc2d6bc1f6bc106bc016bbf36bbe46bbd66bbc76,
        0xbbb96bbaa6bb9c6bb8e6bb806bb726bb646bb566bb486bb3a6bb2c6bb1e6bb10,
        0x6bb036baf56bae76bada6bacc6babf6bab16baa46ba976ba896ba7c6ba6f6ba6,
        0x26ba556ba486ba3b6ba2e6ba216ba156ba086b9fb6b9ef6b9e26b9d66b9c96b9,
        0xbd6b9b06b9a46b9986b98b6b97f6b9736b9676b95b6b94f6b9436b9376b92c6b,
        0x9206b9146b9096b8fd6b8f16b8e66b8db6b8cf6b8c46b8b96b8ad6b8a26b8976,
        0xb88c6b8816b8766b86b6b8606b8556b84a6b8406b8356b82a6b8206b8156b80b,
        0x6b8006b7f66b7ec6b7e26b7d76b7cd6b7c36b7b96b7af6b7a56b79b6b7916b78,
        0x76b77e6b7746b76a6b7616b7576b74e6b7446b73b6b7326b7286b71f6b7166b7,
        0x0d6b7046b6fb6b6f26b6e96b6e06b6d76b6ce6b6c56b6bd6b6b46b6ac6b6a36b,
        0x69b6b6926b68a6b6816b6796b6716b6696b6616b6596b6516b6496b6416b6396,
        0xb6316b6296b6226b61a6b6126b60b6b6036b5fc6b5f56b5ed6b5e66b5df6b5d8,
        0x6b5d16b5c96b5c26b5bb6b5b56b5ae6b5a76b5a06b5996b5936b58c6b5866b57,
        0xf6b5796b5726b56c6b5666b55f6b5596b5536b54d6b5476b5416b53b6b5356b5,
        0x2f6b52a6b5246b51e6b5196b5136b50e6b5086b5036b4fe6b4f86b4f36b4ee6b,
        0x4e96b4e46b4df6b4da6b4d56b4d06b4cb6b4c66b4c26b4bd6b4b96b4b46b4b06,
        0xb4ab6b4a76b4a26b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e6b47a,
        0x6b4776b4736b46f6b46c6b4686b4656b4626b45e6b45b6b4586b4556b4526b44,
        0xf6b44c6b4496b4466b4436b4406b43e6b43b6b4386b4366b4336b4316b42f6b4,
        0x2c6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4186b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40b6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 180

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
        checkHeight grid (reachTick 141 180) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 180 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 141 180 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 141 180 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 141 180 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 180 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P180
