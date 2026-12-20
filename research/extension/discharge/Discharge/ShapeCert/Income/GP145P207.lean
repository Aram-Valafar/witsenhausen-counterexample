import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbe47bb927bb0a7ba507b9687b8587b71e7b5c67b4527b2c47b1227af7,
        0x37adb67abf07aa227a8527a6807a4ae7a2dd7a10d79f4279d7c79bba799fc798,
        0x4479693794e879343791a47900c78e7b78cf078b6c789ee78876787047859978,
        0x433782d47817a7802577ed677d8d77c4877b09779cf77899777687763d775157,
        0x73f1772d2771b8770a176f8e76e7f76d7476c6c76b6876a687696b768717677b,
        0x7668776597764aa763c0762d8761f4761127603375f5775e7d75da675cd175bf,
        0xe75b2e75a6075995758cb758047573f7567c755bb754fc7544075384752cb752,
        0x147515f750ab74ff974f4874e9a74ded74d4274c9874bf074b4974aa474a0074,
        0x95e748bd7481e74780746e374648745ae745167447e743e874353742bf7422d7,
        0x419c7410b7407c73fee73f6273ed673e4b73dc273d3973cb273c2b73ba673b21,
        0x73a9d73a1b7399973918738987381a7379c7371e736a273627735ac73532734b,
        0x973441733ca73353732de73269731f4731817310e7309c7302b72fba72f4a72e,
        0xdb72e6d72dff72d9272d2572cba72c4e72be472b7a72b1172aa872a40729d972,
        0x9727290c728a672841727dd7277972716726b372651725ef7258e7252d724cd7,
        0x246e7240f723b072352722f5722987223b721df7218472128720ce720747201a,
        0x71fc171f6871f1071eb871e6171e0a71db371d5d71d0771cb271c5d71c0971bb,
        0x571b6171b0e71abb71a6971a17719c57197471923718d37188271833717e3717,
        0x9471746716f7716aa7165c7160f715c27157571529714dd7149271447713fc71,
        0x3b1713677131d712d47128b71242711f9711b17116971121710da710937104c7,
        0x100670fc070f7a70f3470eef70eaa70e6570e2170ddd70d9970d5570d1270ccf,
        0x70c8c70c4a70c0770bc570b8470b4270b0170ac070a8070a3f709ff709bf7097,
        0xf7094070901708c2708837084570806707c97078b7074d70710706d370696706,
        0x5a7061d705e1705a57056a7052e704f3704b87047d7044270408703ce7039470,
        0x35a70321702e7702ae702757023d70204701cc701947015c70124700ed700b57,
        0x007e70047700106ffda6ffa46ff6d6ff376ff026fecc6fe976fe616fe2c6fdf7,
        0x6fdc36fd8e6fd5a6fd266fcf26fcbe6fc8a6fc576fc246fbf16fbbe6fb8b6fb5,
        0x86fb266faf46fac16fa906fa5e6fa2c6f9fb6f9c96f9986f9676f9376f9066f8,
        0xd56f8a56f8756f8456f8156f7e56f7b66f7866f7576f7286f6f96f6ca6f69c6f,
        0x66d6f63f6f6116f5e36f5b56f5876f5596f52c6f4ff6f4d16f4a46f4776f44b6,
        0xf41e6f3f16f3c56f3996f36d6f3416f3156f2e96f2be6f2926f2676f23c6f211,
        0x6f1e66f1bb6f1916f1666f13c6f1126f0e86f0be6f0946f06a6f0406f0176efe,
        0xe6efc46ef9b6ef726ef496ef216eef86eecf6eea76ee7f6ee576ee2f6ee076ed,
        0xdf6edb76ed906ed686ed416ed1a6ecf36eccc6eca56ec7e6ec586ec316ec0b6e,
        0xbe46ebbe6eb986eb726eb4c6eb266eb016eadb6eab66ea916ea6b6ea466ea216,
        0xe9fc6e9d86e9b36e98e6e96a6e9466e9216e8fd6e8d96e8b56e8916e86e6e84a,
        0x6e8266e8036e7e06e7bc6e7996e7766e7536e7306e70e6e6eb6e6c86e6a66e68,
        0x46e6616e63f6e61d6e5fb6e5d96e5b86e5966e5746e5536e5316e5106e4ef6e4,
        0xce6e4ad6e48c6e46b6e44a6e4296e4096e3e86e3c86e3a86e3886e3676e3476e,
        0x3276e3086e2e86e2c86e2a96e2896e26a6e24a6e22b6e20c6e1ed6e1ce6e1af6,
        0xe1906e1716e1536e1346e1166e0f76e0d96e0bb6e09d6e07f6e0616e0436e025,
        0x6e0076dfe96dfcc6dfae6df916df746df566df396df1c6deff6dee26dec56dea,
        0x96de8c6de6f6de536de366de1a6ddfe6dde26ddc56dda96dd8d6dd716dd566dd,
        0x3a6dd1e6dd036dce76dccc6dcb06dc956dc7a6dc5f6dc436dc286dc0e6dbf36d,
        0xbd86dbbd6dba36db886db6e6db536db396db1f6db046daea6dad06dab66da9c6,
        0xda826da696da4f6da356da1c6da026d9e96d9d06d9b66d99d6d9846d96b6d952,
        0x6d9396d9206d9076d8ef6d8d66d8bd6d8a56d88c6d8746d85c6d8446d82b6d81,
        0x36d7fb6d7e36d7cb6d7b46d79c6d7846d76c6d7556d73d6d7266d70f6d6f76d6,
        0xe06d6c96d6b26d69b6d6846d66d6d6566d63f6d6286d6126d5fb6d5e56d5ce6d,
        0x5b86d5a26d58b6d5756d55f6d5496d5336d51d6d5076d4f16d4db6d4c66d4b06,
        0xd49a6d4856d46f6d45a6d4456d42f6d41a6d4056d3f06d3db6d3c66d3b16d39c,
        0x6d3886d3736d35e6d34a6d3356d3216d30c6d2f86d2e46d2cf6d2bb6d2a76d29,
        0x36d27f6d26b6d2576d2436d2306d21c6d2086d1f56d1e16d1ce6d1ba6d1a76d1,
        0x946d1806d16d6d15a6d1476d1346d1216d10e6d0fb6d0e96d0d66d0c36d0b16d,
        0x09e6d08c6d0796d0676d0546d0426d0306d01e6d00c6cffa6cfe86cfd66cfc46,
        0xcfb26cfa06cf8f6cf7d6cf6c6cf5a6cf496cf376cf266cf156cf036cef26cee1,
        0x6ced06cebf6ceae6ce9d6ce8c6ce7b6ce6b6ce5a6ce496ce396ce286ce186ce0,
        0x76cdf76cde76cdd66cdc66cdb66cda66cd966cd866cd766cd666cd566cd466cd,
        0x376cd276cd176cd086ccf86cce96ccda6ccca6ccbb6ccac6cc9d6cc8d6cc7e6c,
        0xc6f6cc606cc516cc436cc346cc256cc166cc086cbf96cbeb6cbdc6cbce6cbbf6,
        0xcbb16cba36cb946cb866cb786cb6a6cb5c6cb4e6cb406cb326cb246cb176cb09,
        0x6cafb6caee6cae06cad36cac56cab86caab6ca9d6ca906ca836ca766ca696ca5,
        0xc6ca4f6ca426ca356ca286ca1b6ca0f6ca026c9f56c9e96c9dc6c9d06c9c36c9,
        0xb76c9ab6c99e6c9926c9866c97a6c96e6c9626c9566c94a6c93e6c9326c9276c,
        0x91b6c90f6c9046c8f86c8ed6c8e16c8d66c8cb6c8bf6c8b46c8a96c89e6c8936,
        0xc8886c87d6c8726c8676c85c6c8516c8476c83c6c8316c8276c81c6c8126c807,
        0x6c7fd6c7f36c7e86c7de6c7d46c7ca6c7c06c7b66c7ac6c7a26c7986c78e6c78,
        0x56c77b6c7716c7686c75e6c7556c74b6c7426c7386c72f6c7266c71d6c7146c7,
        0x0a6c7016c6f86c6ef6c6e76c6de6c6d56c6cc6c6c46c6bb6c6b26c6aa6c6a16c,
        0x6996c6916c6886c6806c6786c6706c6676c65f6c6576c64f6c6486c6406c6386,
        0xc6306c6286c6216c6196c6126c60a6c6036c5fb6c5f46c5ed6c5e56c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a66c5a06c5996c5926c58c6c5856c57,
        0xf6c5786c5726c56c6c5666c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x306c52a6c5246c51f6c5196c5136c50e6c5096c5036c4fe6c4f96c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4976c4926c48e6c48a6c4876c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4376c4346c4326c42f6c4,
        0x2d6c42b6c4296c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbf27bbbb7bb4e7baad7b9db7b8df7b7ba7b6717b50a7b3887b1f07b0477ae9,
        0x17acd07ab067a9377a7667a5947a3c27a1f27a02479e5c79c9879ad87991d797,
        0x69795bb7941379271790d678f4178db378c2c78aab78930787bb7864d784e478,
        0x38278225780ce77f7c77e3077ce977ba777a6a7793377800776d1775a7774827,
        0x7361772447712b7701676f0576df876cef76be976ae7769e9768ed767f576700,
        0x7660f76520764347634b7626576182760a275fc475ee975e1175d3a75c6775b9,
        0x575ac7759fa7592f75867757a1756dd7561b7555b7549d753e1753277526f751,
        0xb9751047505174fa074ef174e4374d9774cec74c4374b9c74af674a52749af74,
        0x90d7486d747cf7473174695745fb74562744ca744337439d7430974276741e47,
        0x4153740c47403573fa873f1c73e9073e0673d7d73cf573c6e73be873b6373adf,
        0x73a5c739da73959738d873859737da7375d736e073664735e97356f734f67347,
        0xd734057338e73318732a37322e731ba73147730d57306372ff272f8272f1372e,
        0xa472e3672dc872d5b72cef72c8472c1972baf72b4572adc72a7472a0c729a572,
        0x93f728d9728747280f727ab72747726e47268272620725be7255d724fd7249d7,
        0x243e723df7238172323722c6722697220d721b172156720fb720a17204771fed,
        0x71f9471f3c71ee471e8c71e3571dde71d8871d3271cdd71c8871c3371bdf71b8,
        0xb71b3771ae471a9271a40719ee7199c7194b718fb718aa7185a7180b717bc717,
        0x6d7171f716d07168371635715e87159c7154f71503714b87146c71421713d771,
        0x38c71342712f9712af712667121d711d57118d71145710fe710b671070710297,
        0x0fe370f9d70f5770f1270ecc70e8870e4370dff70dbb70d7770d3470cf070cad,
        0x70c6b70c2870be670ba570b6370b2270ae170aa070a5f70a1f709df7099f7096,
        0x070920708e1708a27086470826707e7707aa7076c7072f706f1706b570678706,
        0x3b705ff705c3705877054c70510704d57049a7046070425703eb703b17037770,
        0x33d70304702cb702927025970220701e8701b0701787014070108700d17009a7,
        0x00637002c6fff56ffbf6ff886ff526ff1d6fee76feb16fe7c6fe476fe126fddd,
        0x6fda96fd746fd406fd0c6fcd86fca46fc716fc3d6fc0a6fbd76fba46fb726fb3,
        0xf6fb0d6fada6faa86fa776fa456fa136f9e26f9b16f9806f94f6f91e6f8ee6f8,
        0xbd6f88d6f85d6f82d6f7fd6f7ce6f79e6f76f6f7406f7116f6e26f6b36f6846f,
        0x6566f6286f5fa6f5cc6f59e6f5706f5436f5156f4e86f4bb6f48e6f4616f4346,
        0xf4086f3db6f3af6f3836f3576f32b6f2ff6f2d46f2a86f27d6f2526f2266f1fc,
        0x6f1d16f1a66f17b6f1516f1276f0fd6f0d36f0a96f07f6f0556f02c6f0026efd,
        0x96efb06ef876ef5e6ef356ef0c6eee46eebb6ee936ee6b6ee436ee1b6edf36ed,
        0xcb6eda46ed7c6ed556ed2d6ed066ecdf6ecb86ec926ec6b6ec446ec1e6ebf76e,
        0xbd16ebab6eb856eb5f6eb396eb146eaee6eac96eaa36ea7e6ea596ea346ea0f6,
        0xe9ea6e9c56e9a16e97c6e9586e9336e90f6e8eb6e8c76e8a36e87f6e85c6e838,
        0x6e8156e7f16e7ce6e7ab6e7886e7656e7426e71f6e6fc6e6da6e6b76e6956e67,
        0x36e6506e62e6e60c6e5ea6e5c86e5a76e5856e5646e5426e5216e4ff6e4de6e4,
        0xbd6e49c6e47b6e45b6e43a6e4196e3f96e3d86e3b86e3986e3776e3576e3376e,
        0x3176e2f86e2d86e2b86e2996e2796e25a6e23b6e21b6e1fc6e1dd6e1be6e19f6,
        0xe1816e1626e1436e1256e1066e0e86e0ca6e0ac6e08e6e0706e0526e0346e016,
        0x6dff86dfdb6dfbd6dfa06df826df656df486df2b6df0e6def16ded46deb76de9,
        0xa6de7e6de616de456de286de0c6ddf06ddd36ddb76dd9b6dd7f6dd646dd486dd,
        0x2c6dd106dcf56dcd96dcbe6dca36dc876dc6c6dc516dc366dc1b6dc006dbe56d,
        0xbcb6dbb06db956db7b6db606db466db2c6db116daf76dadd6dac36daa96da8f6,
        0xda766da5c6da426da296da0f6d9f66d9dc6d9c36d9aa6d9916d9776d95e6d945,
        0x6d92d6d9146d8fb6d8e26d8ca6d8b16d8996d8806d8686d8506d8376d81f6d80,
        0x76d7ef6d7d76d7bf6d7a86d7906d7786d7616d7496d7326d71a6d7036d6ec6d6,
        0xd46d6bd6d6a66d68f6d6786d6616d64b6d6346d61d6d6076d5f06d5d96d5c36d,
        0x5ad6d5966d5806d56a6d5546d53e6d5286d5126d4fc6d4e66d4d16d4bb6d4a56,
        0xd4906d47a6d4656d44f6d43a6d4256d4106d3fb6d3e66d3d16d3bc6d3a76d392,
        0x6d37d6d3696d3546d33f6d32b6d3166d3026d2ee6d2d96d2c56d2b16d29d6d28,
        0x96d2756d2616d24d6d2396d2266d2126d1fe6d1eb6d1d76d1c46d1b16d19d6d1,
        0x8a6d1776d1646d1516d13d6d12b6d1186d1056d0f26d0df6d0cd6d0ba6d0a76d,
        0x0956d0826d0706d05e6d04b6d0396d0276d0156d0036cff16cfdf6cfcd6cfbb6,
        0xcfa96cf986cf866cf746cf636cf516cf406cf2f6cf1d6cf0c6cefb6ceea6ced8,
        0x6cec76ceb66cea56ce956ce846ce736ce626ce526ce416ce306ce206ce0f6cdf,
        0xf6cdef6cdde6cdce6cdbe6cdae6cd9e6cd8e6cd7e6cd6e6cd5e6cd4e6cd3f6cd,
        0x2f6cd1f6cd106cd006ccf16cce16ccd26ccc36ccb36cca46cc956cc866cc776c,
        0xc686cc596cc4a6cc3b6cc2c6cc1e6cc0f6cc006cbf26cbe36cbd56cbc66cbb86,
        0xcbaa6cb9c6cb8d6cb7f6cb716cb636cb556cb476cb396cb2b6cb1e6cb106cb02,
        0x6caf56cae76cad96cacc6cabf6cab16caa46ca976ca896ca7c6ca6f6ca626ca5,
        0x56ca486ca3b6ca2e6ca226ca156ca086c9fc6c9ef6c9e26c9d66c9ca6c9bd6c9,
        0xb16c9a56c9986c98c6c9806c9746c9686c95c6c9506c9446c9386c92d6c9216c,
        0x9156c90a6c8fe6c8f26c8e76c8dc6c8d06c8c56c8ba6c8ae6c8a36c8986c88d6,
        0xc8826c8776c86c6c8616c8576c84c6c8416c8376c82c6c8216c8176c80d6c802,
        0x6c7f86c7ee6c7e36c7d96c7cf6c7c56c7bb6c7b16c7a76c79d6c7936c7896c78,
        0x06c7766c76c6c7636c7596c7506c7466c73d6c7346c72a6c7216c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e26c6d96c6d16c6c86c6bf6c6b76c6ae6c6a66c69d6c,
        0x6956c68c6c6846c67c6c6746c66c6c6636c65b6c6536c64b6c6446c63c6c6346,
        0xc62c6c6256c61d6c6156c60e6c6066c5ff6c5f86c5f06c5e96c5e26c5db6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b16c5aa6c5a36c59c6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5016c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4946c4906c48c6c4886c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4176c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 207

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
        checkHeight grid (reachTick 145 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 207 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 207 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 207 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 207 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 207 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 207 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 207 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P207
