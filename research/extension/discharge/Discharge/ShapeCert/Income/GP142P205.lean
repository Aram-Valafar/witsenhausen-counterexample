import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3e37b38f7b3037b2447b1547b03d7aefa7ad997ac1a7aa827a8d67a71,
        0xc7a5567a3857a1ad79fd479df779c1c79a427986a79696794c7792fd7913778f,
        0x7878dc078c0e78a62788bc7871e78586783f67826b780e877f6a77df377c8277,
        0xb17779b377854776fa775a67745977310771cc7708d76f5476e1e76cee76bc27,
        0x6a9b769787685a7673f766287651676407762fc761f4760f175ff075ef375df9,
        0x75d0375c1075b1f75a3275947758607577b75699755ba754dd754037532b7525,
        0x675183750b274fe474f1874e4e74d8774cc174bfd74b3c74a7d749bf74903748,
        0x4a74792746dc7462774575744c47441474367742bb7421074167740c07401a73,
        0xf7673ed373e3173d9173cf273c5573bb973b1e73a85739ed73956738c07382c7,
        0x37987370673675735e573557734c97343c733b1733267329d732157318d73107,
        0x7308272ffd72f7a72ef772e7672df572d7572cf672c7872bfb72b7f72b0372a8,
        0x972a0f729967291e728a672830727ba72745726d07265d725ea7257872506724,
        0x9572425723b672347722d97226c721ff7219372128720bd7205371fea71f8171,
        0xf1971eb171e4a71de371d7e71d1871cb471c4f71bec71b8971b2671ac471a637,
        0x1a02719a171942718e27188371825717c77176a7170d716b071655715f97159e,
        0x71544714ea7149071437713de713867132e712d77128071229711d37117e7112,
        0x8710d47107f7102b70fd770f8470f3170edf70e8d70e3b70dea70d9970d4870c,
        0xf870ca970c5970c0a70bbb70b6d70b1f70ad170a8470a37709ea7099e7095270,
        0x907708bb7087070826707db7079170748706fe706b57066d70624705dc705947,
        0x054d70506704bf7047870432703ec703a6703607031b702d6702927024d70209,
        0x701c6701827013f700fc700b970077700346fff36ffb16ff6f6ff2e6feed6fea,
        0xd6fe6c6fe2c6fdec6fdad6fd6d6fd2e6fcef6fcb06fc726fc346fbf66fbb86fb,
        0x7b6fb3d6fb006fac36fa876fa4a6fa0e6f9d26f9976f95b6f9206f8e56f8aa6f,
        0x86f6f8356f7fb6f7c16f7876f74d6f7146f6db6f6a26f6696f6306f5f86f5c06,
        0xf5886f5506f5186f4e16f4aa6f4736f43c6f4056f3cf6f3986f3626f32d6f2f7,
        0x6f2c16f28c6f2576f2226f1ed6f1b86f1846f1506f11c6f0e86f0b46f0806f04,
        0xd6f01a6efe76efb46ef816ef4e6ef1c6eeea6eeb86ee866ee546ee226edf16ed,
        0xc06ed8f6ed5e6ed2d6ecfc6eccc6ec9c6ec6b6ec3b6ec0c6ebdc6ebac6eb7d6e,
        0xb4e6eb1f6eaf06eac16ea926ea646ea356ea076e9d96e9ab6e97d6e9506e9226,
        0xe8f56e8c86e89a6e86e6e8416e8146e7e86e7bb6e78f6e7636e7376e70b6e6df,
        0x6e6b46e6886e65d6e6326e6076e5dc6e5b16e5866e55c6e5316e5076e4dd6e4b,
        0x36e4896e45f6e4356e40c6e3e26e3b96e3906e3676e33e6e3156e2ed6e2c46e2,
        0x9c6e2736e24b6e2236e1fb6e1d36e1ab6e1846e15c6e1356e10e6e0e66e0bf6e,
        0x0986e0726e04b6e0246dffe6dfd76dfb16df8b6df656df3f6df196def36dece6,
        0xdea86de836de5e6de386de136ddee6ddca6dda56dd806dd5c6dd376dd136dcef,
        0x6dcca6dca66dc826dc5f6dc3b6dc176dbf46dbd06dbad6db8a6db676db446db2,
        0x16dafe6dadb6dab86da966da736da516da2f6da0d6d9eb6d9c96d9a76d9856d9,
        0x636d9426d9206d8ff6d8dd6d8bc6d89b6d87a6d8596d8386d8186d7f76d7d66d,
        0x7b66d7956d7756d7556d7356d7156d6f56d6d56d6b56d6956d6766d6566d6376,
        0xd6176d5f86d5d96d5ba6d59b6d57c6d55d6d53e6d5206d5016d4e36d4c46d4a6,
        0x6d4886d46a6d44c6d42e6d4106d3f26d3d46d3b66d3996d37b6d35e6d3416d32,
        0x36d3066d2e96d2cc6d2af6d2926d2756d2596d23c6d2206d2036d1e76d1ca6d1,
        0xae6d1926d1766d15a6d13e6d1226d1066d0eb6d0cf6d0b36d0986d07d6d0616d,
        0x0466d02b6d0106cff56cfda6cfbf6cfa46cf896cf6f6cf546cf3a6cf1f6cf056,
        0xceeb6ced06ceb66ce9c6ce826ce686ce4e6ce356ce1b6ce016cde86cdce6cdb5,
        0x6cd9b6cd826cd696cd506cd376cd1e6cd056ccec6ccd36ccba6cca26cc896cc7,
        0x16cc586cc406cc276cc0f6cbf76cbdf6cbc76cbaf6cb976cb7f6cb676cb4f6cb,
        0x386cb206cb096caf16cada6cac36caab6ca946ca7d6ca666ca4f6ca386ca216c,
        0xa0a6c9f46c9dd6c9c66c9b06c9996c9836c96d6c9566c9406c92a6c9146c8fe6,
        0xc8e86c8d26c8bc6c8a66c8916c87b6c8656c8506c83b6c8256c8106c7fb6c7e5,
        0x6c7d06c7bb6c7a66c7916c77c6c7676c7536c73e6c7296c7156c7006c6ec6c6d,
        0x76c6c36c6ae6c69a6c6866c6726c65e6c64a6c6366c6226c60e6c5fb6c5e76c5,
        0xd36c5c06c5ac6c5996c5856c5726c55f6c54b6c5386c5256c5126c4ff6c4ec6c,
        0x4d96c4c66c4b46c4a16c48e6c47c6c4696c4576c4446c4326c4206c40e6c3fb6,
        0xc3e96c3d76c3c56c3b36c3a16c38f6c37e6c36c6c35a6c3496c3376c3266c314,
        0x6c3036c2f16c2e06c2cf6c2be6c2ad6c29c6c28b6c27a6c2696c2586c2476c23,
        0x76c2266c2156c2056c1f46c1e46c1d36c1c36c1b36c1a36c1926c1826c1726c1,
        0x626c1526c1426c1336c1236c1136c1036c0f46c0e46c0d56c0c56c0b66c0a66c,
        0x0976c0886c0796c06a6c05b6c04c6c03d6c02e6c01f6c0106c0016bff36bfe46,
        0xbfd56bfc76bfb86bfaa6bf9b6bf8d6bf7f6bf716bf626bf546bf466bf386bf2a,
        0x6bf1c6bf0f6bf016bef36bee56bed86beca6bebd6beaf6bea26be946be876be7,
        0xa6be6d6be5f6be526be456be386be2b6be1e6be116be056bdf86bdeb6bddf6bd,
        0xd26bdc66bdb96bdad6bda06bd946bd886bd7b6bd6f6bd636bd576bd4b6bd3f6b,
        0xd336bd276bd1c6bd106bd046bcf86bced6bce16bcd66bcca6bcbf6bcb46bca86,
        0xbc9d6bc926bc876bc7c6bc716bc666bc5b6bc506bc456bc3a6bc306bc256bc1a,
        0x6bc106bc056bbfb6bbf16bbe66bbdc6bbd26bbc86bbbd6bbb36bba96bb9f6bb9,
        0x56bb8b6bb826bb786bb6e6bb646bb5b6bb516bb486bb3e6bb356bb2b6bb226bb,
        0x196bb106bb076bafd6baf46baeb6bae26bada6bad16bac86babf6bab76baae6b,
        0xaa56ba9d6ba946ba8c6ba846ba7b6ba736ba6b6ba636ba5a6ba526ba4a6ba426,
        0xba3a6ba336ba2b6ba236ba1b6ba146ba0c6ba056b9fd6b9f66b9ee6b9e76b9e0,
        0x6b9d96b9d16b9ca6b9c36b9bc6b9b56b9ae6b9a76b9a16b99a6b9936b98d6b98,
        0x66b97f6b9796b9736b96c6b9666b9606b9596b9536b94d6b9476b9416b93b6b9,
        0x356b92f6b92a6b9246b91e6b9196b9136b90d6b9086b9036b8fd6b8f86b8f36b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8cb6b8c66b8c16b8bd6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a26b89e6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b87a6b8766b8726b86f6b86b6b8686b8646b8616b85e6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8386b8356b8336b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8156b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3f27b3b97b3487b2a37b1cb7b0c77af9a7ae487acd77ab4c7a9a97a7f67a63,
        0x67a46a7a2967a0bd79ee279d0679b2c799527977c795ab793df792177905578e,
        0x9978ce478b357898d787eb78650784bc7832e781a77802777eac77d3977bcb77,
        0xa6377901777a57764f774fe773b37726c7712b76fef76eb876d8576c5776b2d7,
        0x6a08768e8767cb766b37659e7648d7638076277761727607075f7175e7575d7d,
        0x75c8875b9675aa8759bc758d3757ed75709756297554b7546f75396752c0751e,
        0xc7511a7504b74f7d74eb274dea74d2374c5f74b9c74adc74a1d74961748a6747,
        0xed7473674681745cd7451c7446b743bd7431074265741bb741137406d73fc873,
        0xf2473e8273de173d4273ca373c0773b6b73ad173a38739a17390b73876737e27,
        0x374f736bd7362d7359e7350f73482733f67336b732e273259731d17314a730c4,
        0x7303f72fbb72f3872eb672e3572db572d3572cb772c3972bbd72b4172ac672a4,
        0xb729d272959728e27286b727f47277f7270a7269672623725b17253f724ce724,
        0x5d723ee7237f72310722a372236721c97215e720f3720887201e71fb571f4d71,
        0xee571e7d71e1771db071d4b71ce671c8171c1d71bba71b5771af571a9371a327,
        0x19d17197171912718b371854717f6717987173b716df7168271627715cc71571,
        0x71517714bd714637140a713b27135a71302712ab71255711fe711a871153710f,
        0xe710a9710557100170fae70f5b70f0870eb670e6470e1270dc170d7170d2070c,
        0xd070c8170c3170be370b9470b4670af870aab70a5d70a11709c4709787092c70,
        0x8e1708967084b70800707b67076c70723706da706917064870600705b8705707,
        0x0529704e27049b704557040f703c9703837033e702f9702b4702707022b701e7,
        0x701a4701607011d700da7009870056700136ffd26ff906ff4f6ff0e6fecd6fe8,
        0xd6fe4c6fe0c6fdcc6fd8d6fd4e6fd0f6fcd06fc916fc536fc156fbd76fb996fb,
        0x5c6fb1f6fae26faa56fa696fa2c6f9f06f9b46f9796f93d6f9026f8c76f88c6f,
        0x8526f8186f7de6f7a46f76a6f7306f6f76f6be6f6856f64c6f6146f5dc6f5a46,
        0xf56c6f5346f4fd6f4c56f48e6f4576f4206f3ea6f3b46f37d6f3476f3126f2dc,
        0x6f2a76f2716f23c6f2076f1d36f19e6f16a6f1366f1026f0ce6f09a6f0676f03,
        0x36f0006efcd6ef9a6ef686ef356ef036eed16ee9f6ee6d6ee3b6ee0a6edd86ed,
        0xa76ed766ed456ed156ece46ecb46ec836ec536ec236ebf46ebc46eb956eb656e,
        0xb366eb076ead86eaa96ea7b6ea4c6ea1e6e9f06e9c26e9946e9666e9396e90b6,
        0xe8de6e8b16e8846e8576e82a6e7fe6e7d16e7a56e7796e74d6e7216e6f56e6c9,
        0x6e69e6e6726e6476e61c6e5f16e5c66e59c6e5716e5466e51c6e4f26e4c86e49,
        0xe6e4746e44a6e4216e3f76e3ce6e3a56e37b6e3526e32a6e3016e2d86e2b06e2,
        0x876e25f6e2376e20f6e1e76e1bf6e1986e1706e1496e1216e0fa6e0d36e0ac6e,
        0x0856e05e6e0386e0116dfeb6dfc46df9e6df786df526df2c6df066dee16debb6,
        0xde966de706de4b6de266de016dddc6ddb76dd926dd6e6dd496dd256dd016dcdc,
        0x6dcb86dc946dc716dc4d6dc296dc056dbe26dbbf6db9b6db786db556db326db0,
        0xf6daec6daca6daa76da856da626da406da1e6d9fc6d9da6d9b86d9966d9746d9,
        0x526d9316d90f6d8ee6d8cd6d8ac6d88b6d86a6d8496d8286d8076d7e76d7c66d,
        0x7a66d7856d7656d7456d7256d7056d6e56d6c56d6a56d6866d6666d6476d6276,
        0xd6086d5e96d5ca6d5aa6d58c6d56d6d54e6d52f6d5116d4f26d4d46d4b56d497,
        0x6d4796d45b6d43d6d41f6d4016d3e36d3c56d3a86d38a6d36d6d34f6d3326d31,
        0x56d2f86d2da6d2bd6d2a16d2846d2676d24a6d22e6d2116d1f56d1d86d1bc6d1,
        0xa06d1846d1686d14c6d1306d1146d0f86d0dd6d0c16d0a66d08a6d06f6d0546d,
        0x0386d01d6d0026cfe76cfcc6cfb16cf976cf7c6cf616cf476cf2c6cf126cef86,
        0xcedd6cec36cea96ce8f6ce756ce5b6ce416ce286ce0e6cdf46cddb6cdc16cda8,
        0x6cd8f6cd756cd5c6cd436cd2a6cd116ccf86ccdf6ccc76ccae6cc956cc7d6cc6,
        0x46cc4c6cc336cc1b6cc036cbeb6cbd36cbbb6cba36cb8b6cb736cb5b6cb446cb,
        0x2c6cb146cafd6cae66cace6cab76caa06ca896ca726ca5a6ca446ca2d6ca166c,
        0x9ff6c9e86c9d26c9bb6c9a56c98e6c9786c9626c94b6c9356c91f6c9096c8f36,
        0xc8dd6c8c76c8b16c89c6c8866c8706c85b6c8456c8306c81a6c8056c7f06c7db,
        0x6c7c66c7b16c79c6c7876c7726c75d6c7486c7336c71f6c70a6c6f66c6e16c6c,
        0xd6c6b96c6a46c6906c67c6c6686c6546c6406c62c6c6186c6046c5f16c5dd6c5,
        0xc96c5b66c5a26c58f6c57c6c5686c5556c5426c52f6c51c6c5096c4f66c4e36c,
        0x4d06c4bd6c4aa6c4986c4856c4736c4606c44e6c43b6c4296c4176c4046c3f26,
        0xc3e06c3ce6c3bc6c3aa6c3986c3876c3756c3636c3516c3406c32e6c31d6c30b,
        0x6c2fa6c2e96c2d86c2c66c2b56c2a46c2936c2826c2716c2606c2506c23f6c22,
        0xe6c21e6c20d6c1fc6c1ec6c1dc6c1cb6c1bb6c1ab6c19a6c18a6c17a6c16a6c1,
        0x5a6c14a6c13a6c12b6c11b6c10b6c0fc6c0ec6c0dc6c0cd6c0be6c0ae6c09f6c,
        0x0906c0806c0716c0626c0536c0446c0356c0266c0176c0096bffa6bfeb6bfdd6,
        0xbfce6bfbf6bfb16bfa36bf946bf866bf786bf6a6bf5b6bf4d6bf3f6bf316bf23,
        0x6bf156bf086befa6beec6bedf6bed16bec36beb66bea86be9b6be8e6be806be7,
        0x36be666be596be4c6be3f6be326be256be186be0b6bdfe6bdf26bde56bdd86bd,
        0xcc6bdbf6bdb36bda66bd9a6bd8e6bd826bd756bd696bd5d6bd516bd456bd396b,
        0xd2d6bd216bd166bd0a6bcfe6bcf36bce76bcdc6bcd06bcc56bcb96bcae6bca36,
        0xbc986bc8c6bc816bc766bc6b6bc606bc556bc4b6bc406bc356bc2a6bc206bc15,
        0x6bc0b6bc006bbf66bbeb6bbe16bbd76bbcd6bbc26bbb86bbae6bba46bb9a6bb9,
        0x06bb876bb7d6bb736bb696bb606bb566bb4c6bb436bb3a6bb306bb276bb1e6bb,
        0x146bb0b6bb026baf96baf06bae76bade6bad56bacc6bac46babb6bab26baaa6b,
        0xaa16ba996ba906ba886ba7f6ba776ba6f6ba676ba5e6ba566ba4e6ba466ba3e6,
        0xba376ba2f6ba276ba1f6ba186ba106ba086ba016b9f96b9f26b9eb6b9e36b9dc,
        0x6b9d56b9ce6b9c76b9c06b9b96b9b26b9ab6b9a46b99d6b9976b9906b9896b98,
        0x36b97c6b9766b96f6b9696b9636b95c6b9566b9506b94a6b9446b93e6b9386b9,
        0x326b92c6b9276b9216b91b6b9166b9106b90b6b9056b9006b8fb6b8f56b8f06b,
        0x8eb6b8e66b8e16b8dc6b8d76b8d26b8cd6b8c86b8c46b8bf6b8ba6b8b66b8b16,
        0xb8ad6b8a86b8a46b8a06b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87c,
        0x6b8786b8746b8706b86d6b8696b8666b8636b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8446b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 205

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
        checkHeight grid (reachTick 142 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 205 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 205 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 205 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 205 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 205 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 205 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P205
