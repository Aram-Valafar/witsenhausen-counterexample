import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfe87bfa27bf2f7be907bdc87bcdf7bbcf7baa47b95d7b7ff7b68e7b50,
        0xe7b3807b1e77b0467aea07acf67ab4b7a99f7a7f27a6487a4a17a2fc7a15a79f,
        0xbd79e2579c9179b0379979797f579677794ff7938b7921e790b578f5278df578,
        0xc9d78b4a789fc788b47877078632784f8783c278291781667803e77f1a77dfb7,
        0x7cdf77bc877ab5779a57789a777927768d7758c7748e773947729d771a9770b8,
        0x76fca76ee076df876d1376c3076b5076a7476999768c1767ec76719766487657,
        0xa764ae763e47631d7625776194760d37601375f5675e9b75de175d2a75c7475b,
        0xc075b0e75a5d759af7590175856757ac757047565d755b87551475472753d175,
        0x33275293751f77515c750c27502974f9274efc74e6774dd374d4174caf74c1f7,
        0x4b9074b0374a76749ea74960748d67484e747c774740746bb74637745b374531,
        0x744af7442f743af74331742b374236741ba7413f740c47404b73fd273f5a73ee,
        0x373e6d73df873d8373d0f73c9c73c2a73bb873b4773ad773a67739f87398a739,
        0x1d738b073844737d97376e737047369a73631735c973562734fb734947342e73,
        0x3c973365733017329d7323a731d87317673115730b47305472ff572f9572f377,
        0x2ed972e7b72e1e72dc272d6672d0a72caf72c5472bfa72ba172b4772aef72a96,
        0x72a3f729e7729907293a728e47288e72839727e4727907273c726e8726957264,
        0x2725f07259e7254d724fc724ab7245a7240a723bb7236c7231d722ce72280722,
        0x32721e5721987214b720ff720b3720677201c71fd171f8671f3c71ef271ea871,
        0xe5f71e1671dcd71d8571d3d71cf571cad71c6671c1f71bd971b9371b4d71b077,
        0x1ac271a7d71a38719f3719af7196b71928718e4718a17185f7181c717da71798,
        0x7175671715716d3716927165271611715d1715917155271512714d3714947145,
        0x571417713d97139b7135d71320712e2712a5712697122c711f0711b471178711,
        0x3c71101710c67108b710507101570fdb70fa170f6770f2e70ef470ebb70e8270,
        0xe4970e1070dd870da070d6870d3070cf870cc170c8a70c5370c1c70be570baf7,
        0x0b7970b4270b0d70ad770aa170a6c70a3770a02709cd709997096470930708fc,
        0x708c870895708617082e707fb707c8707957076270730706fe706cb706997066,
        0x87063670605705d3705a2705717054070510704df704af7047f7044f7041f703,
        0xef703c070390703617033270303702d4702a670277702497021b701ed701bf70,
        0x191701637013670109700db700ae7008170055700286fffc6ffcf6ffa36ff776,
        0xff4b6ff1f6fef46fec86fe9d6fe726fe476fe1c6fdf16fdc66fd9b6fd716fd47,
        0x6fd1d6fcf26fcc96fc9f6fc756fc4c6fc226fbf96fbd06fba76fb7e6fb556fb2,
        0xc6fb046fadb6fab36fa8b6fa636fa3b6fa136f9eb6f9c36f99c6f9756f94d6f9,
        0x266f8ff6f8d86f8b26f88b6f8646f83e6f8186f7f16f7cb6f7a56f77f6f75a6f,
        0x7346f70e6f6e96f6c46f69e6f6796f6546f62f6f60a6f5e66f5c16f59d6f5786,
        0xf5546f5306f50c6f4e86f4c46f4a06f47d6f4596f4366f4126f3ef6f3cc6f3a9,
        0x6f3866f3636f3406f31e6f2fb6f2d96f2b66f2946f2726f2506f22e6f20c6f1e,
        0xa6f1c86f1a76f1856f1646f1436f1216f1006f0df6f0be6f09d6f07d6f05c6f0,
        0x3b6f01b6effb6efda6efba6ef9a6ef7a6ef5a6ef3a6ef1a6eefb6eedb6eebc6e,
        0xe9c6ee7d6ee5e6ee3f6ee1f6ee006ede26edc36eda46ed856ed676ed486ed2a6,
        0xed0c6ecee6eccf6ecb16ec936ec766ec586ec3a6ec1c6ebff6ebe16ebc46eba7,
        0x6eb896eb6c6eb4f6eb326eb156eaf86eadc6eabf6eaa26ea866ea6a6ea4d6ea3,
        0x16ea156e9f96e9dd6e9c16e9a56e9896e96d6e9516e9366e91a6e8ff6e8e46e8,
        0xc86e8ad6e8926e8776e85c6e8416e8266e80b6e7f16e7d66e7bc6e7a16e7876e,
        0x76c6e7526e7386e71e6e7046e6ea6e6d06e6b66e69c6e6836e6696e6506e6366,
        0xe61d6e6036e5ea6e5d16e5b86e59f6e5866e56d6e5546e53b6e5236e50a6e4f2,
        0x6e4d96e4c16e4a86e4906e4786e4606e4476e42f6e4186e4006e3e86e3d06e3b,
        0x86e3a16e3896e3726e35a6e3436e32c6e3146e2fd6e2e66e2cf6e2b86e2a16e2,
        0x8a6e2746e25d6e2466e2306e2196e2036e1ec6e1d66e1c06e1aa6e1936e17d6e,
        0x1676e1516e13c6e1266e1106e0fa6e0e56e0cf6e0ba6e0a46e08f6e0796e0646,
        0xe04f6e03a6e0256e0106dffb6dfe66dfd16dfbc6dfa86df936df7e6df6a6df55,
        0x6df416df2c6df186df046def06dedc6dec86deb46dea06de8c6de786de646de5,
        0x06de3d6de296de166de026ddef6dddb6ddc86ddb56dda26dd8f6dd7c6dd696dd,
        0x566dd436dd306dd1d6dd0a6dcf86dce56dcd36dcc06dcae6dc9b6dc896dc776d,
        0xc646dc526dc406dc2e6dc1c6dc0a6dbf86dbe66dbd56dbc36dbb16dba06db8e6,
        0xdb7d6db6b6db5a6db496db376db266db156db046daf36dae26dad16dac06daaf,
        0x6da9e6da8e6da7d6da6c6da5c6da4b6da3b6da2a6da1a6da0a6d9fa6d9e96d9d,
        0x96d9c96d9b96d9a96d9996d9896d97a6d96a6d95a6d94b6d93b6d92b6d91c6d9,
        0x0c6d8fd6d8ee6d8de6d8cf6d8c06d8b16d8a26d8936d8846d8756d8666d8576d,
        0x8496d83a6d82b6d81d6d80e6d8006d7f16d7e36d7d46d7c66d7b86d7aa6d79c6,
        0xd78e6d7806d7726d7646d7566d7486d73a6d72c6d71f6d7116d7046d6f66d6e9,
        0x6d6db6d6ce6d6c16d6b36d6a66d6996d68c6d67f6d6726d6656d6586d64b6d63,
        0xe6d6326d6256d6186d60c6d5ff6d5f36d5e66d5da6d5cd6d5c16d5b56d5a96d5,
        0x9d6d5916d5846d5796d56d6d5616d5556d5496d53d6d5326d5266d51a6d50f6d,
        0x5036d4f86d4ed6d4e16d4d66d4cb6d4c06d4b46d4a96d49e6d4936d4886d47e6,
        0xd4736d4686d45d6d4536d4486d43d6d4336d4286d41e6d4146d4096d3ff6d3f5,
        0x6d3eb6d3e06d3d66d3cc6d3c26d3b86d3af6d3a56d39b6d3916d3886d37e6d37,
        0x46d36b6d3616d3586d34f6d3456d33c6d3336d32a6d3206d3176d30e6d3056d2,
        0xfc6d2f46d2eb6d2e26d2d96d2d16d2c86d2bf6d2b76d2ae6d2a66d29e6d2956d,
        0x28d6d2856d27d6d2746d26c6d2646d25c6d2546d24d6d2456d23d6d2356d22e6,
        0xd2266d21e6d2176d20f6d2086d2016d1f96d1f26d1eb6d1e46d1dd6d1d56d1ce,
        0x6d1c76d1c16d1ba6d1b36d1ac6d1a56d19f6d1986d1926d18b6d1856d17e6d17,
        0x86d1726d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1356d1306d1,
        0x2a6d1246d11f6d1196d1146d10e6d1096d1046d0fe6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bff47bfc57bf687bedf7be2c7bd537bc557bb387b9ff7b8ac7b7447b5cb7b44,
        0x47b2b17b1147af707adc87ac1e7aa727a8c57a71a7a5717a3cc7a2287a08979e,
        0xee79d5979bc879a3c798b579734795b979443792d2791677900278ea278d4778,
        0xbf278aa27895678810786cf785937845c78328781fa780d077fab77e8977d6c7,
        0x7c5377b3e77a2c7791f778157770e7760c7750c7741077318772227713077041,
        0x76f5476e6b76d8476ca176bc076ae176a067692c7685676782766b0765e17651,
        0x37644976380762b9761f5761337607375fb475ef875e3e75d8575cce75c1a75b,
        0x6675ab575a0675958758ab7580175757756b07560a75566754c3754217538175,
        0x2e275245751a97510e7507574fdd74f4674eb174e1d74d8a74cf874c6774bd87,
        0x4b4974abc74a30749a57491b748927480a74783746fd74679745f574572744f0,
        0x7446f743ef74370742f174274741f87417c74101740877400e73f9673f1f73ea,
        0x873e3273dbd73d4973cd573c6373bf173b7f73b0f73a9f73a30739c173953738,
        0xe67387a7380e737a373739736cf73666735fd735957352e734c773461733fc73,
        0x39773333732cf7326c73209731a773145730e5730847302472fc572f6672f087,
        0x2eaa72e4d72df072d9472d3872cdc72c8272c2772bcd72b7472b1b72ac272a6a,
        0x72a13729bc729657290f728b9728637280e727ba7276672712726bf7266c7261,
        0x9725c77257572524724d37248372432723e37239372344722f5722a772259722,
        0x0c721be7217172125720d97208d7204171ff671fab71f6171f1771ecd71e8371,
        0xe3a71df171da971d6171d1971cd171c8a71c4371bfc71bb671b7071b2a71ae47,
        0x1a9f71a5a71a16719d17198d7194a71906718c3718807183d717fb717b971777,
        0x71735716f4716b37167271631715f1715b17157171532714f3714b3714757143,
        0x6713f8713ba7137c7133e71301712c4712877124a7120e711d2711967115a711,
        0x1f710e3710a87106d7103370ff870fbe70f8470f4a70f1170ed770e9e70e6570,
        0xe2d70df470dbc70d8470d4c70d1470cdd70ca570c6e70c3770c0070bca70b947,
        0x0b5d70b2870af270abc70a8770a5270a1d709e8709b37097f7094a70916708e2,
        0x708ae7087b7084770814707e1707ae7077c7074970717706e4706b2706817064,
        0xf7061d705ec705bb7058a7055970528704f7704c770497704677043770407703,
        0xd7703a870379703497031a702ec702bd7028e702607023270204701d6701a870,
        0x17a7014d7011f700f2700c5700987006b7003e700126ffe56ffb96ff8d6ff616,
        0xff356ff0a6fede6feb36fe876fe5c6fe316fe066fddb6fdb16fd866fd5c6fd32,
        0x6fd076fcdd6fcb46fc8a6fc606fc376fc0d6fbe46fbbb6fb926fb696fb406fb1,
        0x86faef6fac76fa9f6fa776fa4f6fa276f9ff6f9d76f9b06f9886f9616f93a6f9,
        0x136f8ec6f8c56f89e6f8786f8516f82b6f8046f7de6f7b86f7926f76c6f7476f,
        0x7216f6fc6f6d66f6b16f68c6f6676f6426f61d6f5f86f5d36f5af6f58a6f5666,
        0xf5426f51e6f4fa6f4d66f4b26f48e6f46b6f4476f4246f4016f3dd6f3ba6f397,
        0x6f3746f3526f32f6f30c6f2ea6f2c76f2a56f2836f2616f23f6f21d6f1fb6f1d,
        0x96f1b86f1966f1756f1536f1326f1116f0f06f0cf6f0ae6f08d6f06c6f04c6f0,
        0x2b6f00b6efea6efca6efaa6ef8a6ef6a6ef4a6ef2a6ef0b6eeeb6eecb6eeac6e,
        0xe8d6ee6d6ee4e6ee2f6ee106edf16edd26edb36ed956ed766ed586ed396ed1b6,
        0xecfd6ecde6ecc06eca26ec846ec676ec496ec2b6ec0e6ebf06ebd36ebb56eb98,
        0x6eb7b6eb5e6eb416eb246eb076eaea6eacd6eab16ea946ea786ea5b6ea3f6ea2,
        0x36ea076e9eb6e9cf6e9b36e9976e97b6e95f6e9446e9286e90d6e8f16e8d66e8,
        0xbb6e8a06e8846e8696e84e6e8346e8196e7fe6e7e36e7c96e7ae6e7946e77a6e,
        0x75f6e7456e72b6e7116e6f76e6dd6e6c36e6a96e6906e6766e65c6e6436e6296,
        0xe6106e5f76e5de6e5c46e5ab6e5926e5796e5616e5486e52f6e5166e4fe6e4e5,
        0x6e4cd6e4b46e49c6e4846e46c6e4546e43b6e4236e40c6e3f46e3dc6e3c46e3a,
        0xd6e3956e37d6e3666e34f6e3376e3206e3096e2f26e2db6e2c46e2ad6e2966e2,
        0x7f6e2686e2526e23b6e2246e20e6e1f86e1e16e1cb6e1b56e19f6e1886e1726e,
        0x15c6e1466e1316e11b6e1056e0ef6e0da6e0c46e0af6e0996e0846e06f6e05a6,
        0xe0446e02f6e01a6e0056dff06dfdb6dfc76dfb26df9d6df896df746df5f6df4b,
        0x6df376df226df0e6defa6dee66ded26debe6deaa6de966de826de6e6de5a6de4,
        0x76de336de1f6de0c6ddf96dde56ddd26ddbf6ddab6dd986dd856dd726dd5f6dd,
        0x4c6dd396dd266dd146dd016dcee6dcdc6dcc96dcb76dca46dc926dc806dc6d6d,
        0xc5b6dc496dc376dc256dc136dc016dbef6dbde6dbcc6dbba6dba96db976db856,
        0xdb746db636db516db406db2f6db1e6db0c6dafb6daea6dad96dac86dab86daa7,
        0x6da966da856da756da646da546da436da336da226da126da026d9f16d9e16d9d,
        0x16d9c16d9b16d9a16d9916d9826d9726d9626d9526d9436d9336d9246d9146d9,
        0x056d8f56d8e66d8d76d8c86d8b96d8a96d89a6d88b6d87c6d86e6d85f6d8506d,
        0x8416d8336d8246d8156d8076d7f86d7ea6d7dc6d7cd6d7bf6d7b16d7a36d7956,
        0xd7876d7796d76b6d75d6d74f6d7416d7336d7266d7186d70a6d6fd6d6ef6d6e2,
        0x6d6d56d6c76d6ba6d6ad6d6a06d6926d6856d6786d66b6d65e6d6526d6456d63,
        0x86d62b6d61f6d6126d6056d5f96d5ec6d5e06d5d46d5c76d5bb6d5af6d5a36d5,
        0x976d58b6d57e6d5736d5676d55b6d54f6d5436d5376d52c6d5206d5156d5096d,
        0x4fe6d4f26d4e76d4dc6d4d06d4c56d4ba6d4af6d4a46d4996d48e6d4836d4786,
        0xd46d6d4636d4586d44d6d4436d4386d42e6d4236d4196d40e6d4046d3fa6d3f0,
        0x6d3e56d3db6d3d16d3c76d3bd6d3b36d3aa6d3a06d3966d38c6d3836d3796d37,
        0x06d3666d35d6d3536d34a6d3416d3376d32e6d3256d31c6d3136d30a6d3016d2,
        0xf86d2ef6d2e66d2de6d2d56d2cc6d2c46d2bb6d2b36d2aa6d2a26d2996d2916d,
        0x2896d2816d2786d2706d2686d2606d2586d2506d2496d2416d2396d2316d22a6,
        0xd2226d21b6d2136d20c6d2046d1fd6d1f66d1ee6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1b06d1a96d1a26d19b6d1956d18e6d1886d1816d17b6d17,
        0x56d16f6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1066d1016d0fc6d0f76d0f26d0ec6d0e76d,
        0x0e26d0de6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bc6d0b86d0b46d0af6d0ab6,
        0xd0a66d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0666d0626d05f6d05c6d0596d0556d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 208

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
        checkHeight grid (reachTick 148 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 208 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 208 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 208 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 208 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 208 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 208 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 208 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P208
