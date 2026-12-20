import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777fd777f3777e2777cb777ad777897775e7772e776f7776ba776777762,
        0xf775e27758e77536774d8774767740f773a477334772c077249771cd7714e770,
        0xcc7704776fbe76f3376ea676e1576d8376cee76c5876bc076b2576a8a769ed76,
        0x94f768b07680f7676e766cc7662976585764e17643d76398762f37624e761a87,
        0x61037605e75fb875f1375e6e75dc975d2575c8075bdc75b3975a96759f375951,
        0x758af7580e7576e756ce7562e75590754f275454753b87531c75280751e67514,
        0xc750b37501a74f8374eec74e5674dc074d2c74c9874c0574b7374ae174a50749,
        0xc074931748a37481574789746fd74671745e77455d744d57444c743c57433e74,
        0x2b974233741af7412c740a97402773fa573f2573ea573e2673da773d2a73cad7,
        0x3c3073bb573b3a73ac073a46739cd73955738dd73867737f07377b7370673692,
        0x7361e735ab73539734c773456733e67337673307732987322a731bc7314f730e,
        0x3730777300c72fa272f3872ece72e6572dfd72d9572d2e72cc772c6172bfb72b,
        0x9672b3272acd72a6a72a07729a472942728e07287f7281f727be7275f7270072,
        0x6a172643725e5725877252a724ce7247272416723bb7236172306722ad722537,
        0x21fa721a27214a720f27209b7204471fed71f9771f4171eec71e9771e4371dee,
        0x71d9b71d4771cf471ca271c4f71bfd71bac71b5b71b0a71ab971a6971a1a719c,
        0xa7197b7192c718de7189071842717f5717a87175b7170f716c3716777162c715,
        0xe1715967154b71501714b77146e71425713dc713937134b71303712bb7127371,
        0x22c711e57119f7115871112710cd710877104270ffd70fb870f7470f3070eec7,
        0x0ea870e6570e2270ddf70d9d70d5a70d1870cd670c9570c5470c1370bd270b91,
        0x70b5170b1170ad170a9270a5270a13709d4709967095770919708db7089d7086,
        0x070823707e6707a97076c70730706f4706b87067c7064170605705ca7058f705,
        0x557051a704e0704a67046c70432703f9703c0703877034e70315702dd702a570,
        0x26c70235701fd701c57018e7015770120700e9700b37007d70046700106ffdb6,
        0xffa56ff706ff3a6ff056fed06fe9c6fe676fe336fdfe6fdca6fd976fd636fd2f,
        0x6fcfc6fcc96fc966fc636fc306fbfe6fbcb6fb996fb676fb356fb046fad26faa,
        0x16fa6f6fa3e6fa0d6f9dd6f9ac6f97c6f94b6f91b6f8eb6f8bb6f88c6f85c6f8,
        0x2d6f7fd6f7ce6f79f6f7716f7426f7136f6e56f6b76f6896f65b6f62d6f5ff6f,
        0x5d26f5a46f5776f54a6f51d6f4f06f4c46f4976f46b6f43e6f4126f3e66f3ba6,
        0xf38f6f3636f3376f30c6f2e16f2b66f28b6f2606f2356f20b6f1e06f1b66f18c,
        0x6f1626f1386f10e6f0e46f0bb6f0916f0686f03f6f0156efec6efc46ef9b6ef7,
        0x26ef4a6ef216eef96eed16eea96ee816ee596ee326ee0a6ede36edbb6ed946ed,
        0x6d6ed466ed1f6ecf86ecd26ecab6ec856ec5e6ec386ec126ebec6ebc66eba06e,
        0xb7b6eb556eb306eb0a6eae56eac06ea9b6ea766ea516ea2c6ea086e9e36e9bf6,
        0xe99a6e9766e9526e92e6e90a6e8e66e8c36e89f6e87b6e8586e8356e8126e7ee,
        0x6e7cb6e7a86e7866e7636e7406e71e6e6fb6e6d96e6b76e6956e6736e6516e62,
        0xf6e60d6e5eb6e5ca6e5a86e5876e5656e5446e5236e5026e4e16e4c06e4a06e4,
        0x7f6e45e6e43e6e41d6e3fd6e3dd6e3bd6e39d6e37d6e35d6e33d6e31d6e2fe6e,
        0x2de6e2bf6e29f6e2806e2616e2426e2236e2046e1e56e1c66e1a86e1896e16a6,
        0xe14c6e12e6e10f6e0f16e0d36e0b56e0976e0796e05c6e03e6e0206e0036dfe5,
        0x6dfc86dfab6df8d6df706df536df366df196defd6dee06dec36dea76de8a6de6,
        0xe6de516de356de196ddfd6dde16ddc56dda96dd8d6dd716dd566dd3a6dd1e6dd,
        0x036dce86dccc6dcb16dc966dc7b6dc606dc456dc2a6dc0f6dbf56dbda6dbbf6d,
        0xba56db8b6db706db566db3c6db226db086daee6dad46daba6daa06da866da6d6,
        0xda536da3a6da206da076d9ee6d9d46d9bb6d9a26d9896d9706d9576d93f6d926,
        0x6d90d6d8f56d8dc6d8c46d8ab6d8936d87b6d8626d84a6d8326d81a6d8026d7e,
        0xa6d7d36d7bb6d7a36d78c6d7746d75d6d7456d72e6d7176d6ff6d6e86d6d16d6,
        0xba6d6a36d68c6d6766d65f6d6486d6316d61b6d6046d5ee6d5d86d5c16d5ab6d,
        0x5956d57f6d5696d5536d53d6d5276d5116d4fb6d4e66d4d06d4ba6d4a56d48f6,
        0xd47a6d4656d4506d43a6d4256d4106d3fb6d3e66d3d16d3bc6d3a86d3936d37e,
        0x6d36a6d3556d3416d32c6d3186d3046d2ef6d2db6d2c76d2b36d29f6d28b6d27,
        0x76d2636d2506d23c6d2286d2156d2016d1ee6d1da6d1c76d1b46d1a06d18d6d1,
        0x7a6d1676d1546d1416d12e6d11b6d1096d0f66d0e36d0d16d0be6d0ab6d0996d,
        0x0876d0746d0626d0506d03e6d02c6d01a6d0086cff66cfe46cfd26cfc06cfae6,
        0xcf9d6cf8b6cf7a6cf686cf576cf456cf346cf236cf126cf006ceef6cede6cecd,
        0x6cebc6ceab6ce9b6ce8a6ce796ce686ce586ce476ce376ce266ce166ce056cdf,
        0x56cde56cdd56cdc56cdb56cda56cd956cd856cd756cd656cd556cd466cd366cd,
        0x266cd176cd076ccf86cce96ccd96ccca6ccbb6ccac6cc9c6cc8d6cc7e6cc6f6c,
        0xc606cc526cc436cc346cc256cc176cc086cbfa6cbeb6cbdd6cbce6cbc06cbb26,
        0xcba36cb956cb876cb796cb6b6cb5d6cb4f6cb416cb346cb266cb186cb0a6cafd,
        0x6caef6cae26cad46cac76caba6caac6ca9f6ca926ca856ca786ca6b6ca5e6ca5,
        0x16ca446ca376ca2a6ca1d6ca116ca046c9f86c9eb6c9df6c9d26c9c66c9b96c9,
        0xad6c9a16c9956c9896c97d6c9716c9656c9596c94d6c9416c9356c92a6c91e6c,
        0x9126c9076c8fb6c8f06c8e46c8d96c8ce6c8c26c8b76c8ac6c8a16c8966c88b6,
        0xc8806c8756c86a6c85f6c8556c84a6c83f6c8356c82a6c8206c8156c80b6c801,
        0x6c7f66c7ec6c7e26c7d86c7ce6c7c46c7ba6c7b06c7a66c79c6c7926c7886c77,
        0xf6c7756c76c6c7626c7586c74f6c7466c73c6c7336c72a6c7216c7186c70e6c7,
        0x056c6fc6c6f46c6eb6c6e26c6d96c6d06c6c86c6bf6c6b66c6ae6c6a56c69d6c,
        0x6956c68c6c6846c67c6c6746c66c6c6646c65b6c6546c64c6c6446c63c6c6346,
        0xc62c6c6256c61d6c6166c60e6c6076c5ff6c5f86c5f16c5e96c5e26c5db6c5d4,
        0x6c5cd6c5c66c5bf6c5b86c5b16c5aa6c5a46c59d6c5966c5906c5896c5836c57,
        0xc6c5766c5706c5696c5636c55d6c5576c5516c54b6c5456c53f6c5396c5336c5,
        0x2e6c5286c5226c51d6c5176c5126c50c6c5076c5026c4fc6c4f76c4f26c4ed6c,
        0x4e86c4e36c4de6c4d96c4d46c4cf6c4ca6c4c66c4c16c4bc6c4b86c4b36c4af6,
        0xc4ab6c4a66c4a26c49e6c49a6c4966c4926c48e6c48a6c4866c4826c47e6c47a,
        0x6c4776c4736c46f6c46c6c4696c4656c4626c45e6c45b6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4436c4416c43e6c43b6c4396c4366c4346c4316c42f6c4,
        0x2d6c42a6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fe777f8777ea777d6777bc7779b777747774677712776d977699776537760,
        0x8775b87756277507774a777442773d97736c772fa772847720b7718e7710d770,
        0x897700276f7976eec76e5d76dcc76d3876ca376c0b76b7276ad776a3b7699e76,
        0x8ff7685f767be7671c7667a765d7765337648f763ea76345762a0761fb761557,
        0x60b07600b75f6575ec075e1b75d7775cd275c2e75b8a75ae775a44759a275900,
        0x7585e757be7571d7567e755df75540754a37540675369752ce7523375198750f,
        0xf7506674fce74f3774ea074e0b74d7674ce174c4e74bbb74b2974a9874a08749,
        0x79748ea7485c747cf74742746b77462c745a274519744907440874381742fb74,
        0x276741f17416d740ea7406873fe673f6573ee573e6573de673d6873ceb73c6e7,
        0x3bf273b7773afc73a8373a097399173919738a27382b737b573740736cc73658,
        0x735e573572735007348e7341e733ae7333e732cf73261731f37318673119730a,
        0xd7304272fd772f6d72f0372e9a72e3172dc972d6172cfa72c9472c2e72bc972b,
        0x6472aff72a9b72a38729d57297372911728b07284f727ee7278f7272f726d072,
        0x67272614725b672559724fc724a072444723e97238e72333722d972280722277,
        0x21ce721767211e720c67206f7201871fc271f6c71f1771ec171e6d71e1871dc4,
        0x71d7171d1e71ccb71c7871c2671bd571b8371b3271ae271a9171a41719f2719a,
        0x37195471905718b7718697181c717ce7178271735716e97169d7165171606715,
        0xbb7157071526714dc714927144971400713b77136f71326712df712977125071,
        0x209711c27117b71135710ef710aa710647101f70fdb70f9670f5270f0e70eca7,
        0x0e8770e4370e0070dbe70d7b70d3970cf770cb670c7470c3370bf270bb270b71,
        0x70b3170af170ab170a7270a33709f4709b57097670938708fa708bc7087f7084,
        0x170804707c77078a7074e70712706d67069a7065e70623705e8705ad70572705,
        0x37704fd704c3704897044f70416703dc703a37036a70331702f9702c17028870,
        0x25070219701e1701aa701737013c70105700ce70098700617002b6fff56ffc06,
        0xff8a6ff556ff206feeb6feb66fe816fe4d6fe186fde46fdb06fd7d6fd496fd16,
        0x6fce26fcaf6fc7c6fc4a6fc176fbe46fbb26fb806fb4e6fb1c6faeb6fab96fa8,
        0x86fa576fa266f9f56f9c46f9946f9636f9336f9036f8d36f8a36f8746f8446f8,
        0x156f7e66f7b76f7886f7596f72b6f6fc6f6ce6f6a06f6726f6446f6166f5e86f,
        0x5bb6f58e6f5616f5346f5076f4da6f4ad6f4816f4546f4286f3fc6f3d06f3a46,
        0xf3796f34d6f3226f2f66f2cb6f2a06f2756f24b6f2206f1f56f1cb6f1a16f177,
        0x6f14d6f1236f0f96f0cf6f0a66f07c6f0536f02a6f0016efd86efaf6ef876ef5,
        0xe6ef366ef0d6eee56eebd6ee956ee6d6ee456ee1e6edf66edcf6eda86ed806ed,
        0x596ed326ed0c6ece56ecbe6ec986ec716ec4b6ec256ebff6ebd96ebb36eb8d6e,
        0xb686eb426eb1d6eaf86ead26eaad6ea886ea636ea3f6ea1a6e9f56e9d16e9ad6,
        0xe9886e9646e9406e91c6e8f86e8d46e8b16e88d6e86a6e8466e8236e8006e7dd,
        0x6e7ba6e7976e7746e7526e72f6e70d6e6ea6e6c86e6a66e6846e6626e6406e61,
        0xe6e5fc6e5da6e5b96e5976e5766e5556e5346e5136e4f26e4d16e4b06e48f6e4,
        0x6f6e44e6e42e6e40d6e3ed6e3cd6e3ad6e38d6e36d6e34d6e32d6e30d6e2ee6e,
        0x2ce6e2af6e2906e2706e2516e2326e2136e1f46e1d66e1b76e1986e17a6e15b6,
        0xe13d6e11f6e1006e0e26e0c46e0a66e0886e06a6e04d6e02f6e0116dff46dfd7,
        0x6dfb96df9c6df7f6df626df456df286df0b6deee6ded16deb56de986de7c6de5,
        0xf6de436de276de0b6ddef6ddd36ddb76dd9b6dd7f6dd636dd486dd2c6dd116dc,
        0xf56dcda6dcbf6dca46dc886dc6d6dc526dc386dc1d6dc026dbe76dbcd6dbb26d,
        0xb986db7d6db636db496db2f6db156dafb6dae16dac76daad6da936da7a6da606,
        0xda466da2d6da146d9fa6d9e16d9c86d9af6d9966d97d6d9646d94b6d9326d919,
        0x6d9016d8e86d8d06d8b76d89f6d8876d86e6d8566d83e6d8266d80e6d7f66d7d,
        0xf6d7c76d7af6d7976d7806d7686d7516d73a6d7226d70b6d6f46d6dd6d6c66d6,
        0xaf6d6986d6816d66a6d6536d63d6d6266d6106d5f96d5e36d5cc6d5b66d5a06d,
        0x58a6d5746d55e6d5486d5326d51c6d5066d4f06d4db6d4c56d4b06d49a6d4856,
        0xd46f6d45a6d4456d4306d41b6d4066d3f16d3dc6d3c76d3b26d39d6d3896d374,
        0x6d35f6d34b6d3366d3226d30e6d2fa6d2e56d2d16d2bd6d2a96d2956d2816d26,
        0xd6d25a6d2466d2326d21e6d20b6d1f76d1e46d1d16d1bd6d1aa6d1976d1846d1,
        0x716d15e6d14b6d1386d1256d1126d0ff6d0ec6d0da6d0c76d0b56d0a26d0906d,
        0x07d6d06b6d0596d0476d0356d0236d0116cfff6cfed6cfdb6cfc96cfb76cfa66,
        0xcf946cf826cf716cf5f6cf4e6cf3d6cf2b6cf1a6cf096cef86cee76ced66cec5,
        0x6ceb46cea36ce926ce816ce716ce606ce4f6ce3f6ce2e6ce1e6ce0e6cdfd6cde,
        0xd6cddd6cdcd6cdbd6cdad6cd9d6cd8d6cd7d6cd6d6cd5d6cd4d6cd3e6cd2e6cd,
        0x1f6cd0f6cd006ccf06cce16ccd26ccc26ccb36cca46cc956cc866cc776cc686c,
        0xc596cc4a6cc3b6cc2d6cc1e6cc0f6cc016cbf26cbe46cbd56cbc76cbb96cbab6,
        0xcb9c6cb8e6cb806cb726cb646cb566cb486cb3a6cb2d6cb1f6cb116cb046caf6,
        0x6cae96cadb6cace6cac06cab36caa66ca986ca8b6ca7e6ca716ca646ca576ca4,
        0xa6ca3d6ca316ca246ca176ca0a6c9fe6c9f16c9e56c9d86c9cc6c9c06c9b36c9,
        0xa76c99b6c98f6c9836c9776c96b6c95f6c9536c9476c93b6c92f6c9246c9186c,
        0x90d6c9016c8f66c8ea6c8df6c8d36c8c86c8bd6c8b26c8a76c89c6c8906c8866,
        0xc87b6c8706c8656c85a6c84f6c8456c83a6c8306c8256c81b6c8106c8066c7fb,
        0x6c7f16c7e76c7dd6c7d36c7c96c7bf6c7b56c7ab6c7a16c7976c78d6c7846c77,
        0xa6c7706c7676c75d6c7546c74a6c7416c7386c72e6c7256c71c6c7136c70a6c7,
        0x016c6f86c6ef6c6e66c6dd6c6d56c6cc6c6c36c6bb6c6b26c6aa6c6a16c6996c,
        0x6906c6886c6806c6786c6706c6686c65f6c6586c6506c6486c6406c6386c6306,
        0xc6296c6216c6196c6126c60a6c6036c5fc6c5f46c5ed6c5e66c5df6c5d86c5d0,
        0x6c5c96c5c26c5bc6c5b56c5ae6c5a76c5a06c59a6c5936c58d6c5866c5806c57,
        0x96c5736c56d6c5666c5606c55a6c5546c54e6c5486c5426c53c6c5366c5316c5,
        0x2b6c5256c51f6c51a6c5146c50f6c50a6c5046c4ff6c4fa6c4f46c4ef6c4ea6c,
        0x4e56c4e06c4db6c4d66c4d26c4cd6c4c86c4c36c4bf6c4ba6c4b66c4b16c4ad6,
        0xc4a86c4a46c4a06c49c6c4986c4946c4906c48c6c4886c4846c4806c47c6c479,
        0x6c4756c4716c46e6c46a6c4676c4636c4606c45d6c45a6c4566c4536c4506c44,
        0xd6c44a6c4486c4456c4426c43f6c43d6c43a6c4376c4356c4336c4306c42e6c4,
        0x2c6c4296c4276c4256c4236c4216c41f6c41d6c41b6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40c6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 190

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
        checkHeight grid (reachTick 145 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 190 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 190 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 190 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 190 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 190 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 190 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P190
