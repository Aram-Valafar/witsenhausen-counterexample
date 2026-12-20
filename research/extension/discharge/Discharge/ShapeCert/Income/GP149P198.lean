import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797fa797e8797ca797a17976c7972c796e17968c7962c795c27954f794d,
        0x37944e793c17932c79291791ee791457909778fe278f2978e6c78daa78ce478c,
        0x1b78b5078a81789b0788dd78808787327865a78582784a9783ce782f47821a78,
        0x13f7806577f8a77eb077dd677cfe77c2577b4e77a77779a1778cc777f8777257,
        0x765477583774b4773e6773197724e77184770bb76ff376f2e76e6976da676ce4,
        0x76c2376b6476aa6769ea7692f76876767be76707766527659e764eb7643a7638,
        0xa762db7622e76182760d87602f75f8775ee075e3b75d9675cf475c5275bb175b,
        0x1275a74759d77593b758a1758077576f756d875642755ad7551975486753f575,
        0x364752d475246751b87512c750a07501574f8c74f0374e7b74df474d6f74cea7,
        0x4c6674be274b6074adf74a5e749de7495f748e174864747e87476c746f274677,
        0x745fe745867450e7449774421743ac74337742c374250741dd7416b740fa7408,
        0xa7401a73fab73f3c73ecf73e6173df573d8973d1e73cb373c4973be073b7773b,
        0x0f73aa773a40739da739747390f738aa73846737e27377f7371c736ba7365973,
        0x5f87359873538734d8734797341b733bd7336073303732a67324a731ef731947,
        0x3139730df730857302c72fd472f7b72f2372ecc72e7572e1e72dc872d7372d1d,
        0x72cc872c7472c2072bcc72b7972b2672ad472a8272a30729de7298e7293d728e,
        0xd7289d7284e727fe727b07276172713726c6726787262b725df7259372547724,
        0xfb724b0724657241a723d0723867233c722f3722aa7226172219721d17218972,
        0x142720fb720b47206d7202771fe171f9b71f5671f1171ecc71e8771e4371dff7,
        0x1dbb71d7871d3571cf271caf71c6d71c2b71be971ba871b6671b2571ae571aa4,
        0x71a6471a24719e4719a47196571926718e7718a97186a7182c717ef717b17177,
        0x471737716fa716bd716817164471608715cd71591715567151b714e0714a5714,
        0x6b71430713f6713bd713837134971310712d77129f712667122e711f5711bd71,
        0x1867114e71117710e0710a9710727103b7100570fcf70f9970f6370f2d70ef87,
        0x0ec270e8d70e5870e2470def70dbb70d8670d5270d1f70ceb70cb770c8470c51,
        0x70c1e70beb70bb870b8670b5470b2270af070abe70a8c70a5b70a29709f8709c,
        0x770996709667093570905708d5708a5708757084570816707e6707b770788707,
        0x597072a706fb706cd7069e706707064270614705e6705b97058b7055e7053170,
        0x504704d7704aa7047d7045170425703f8703cc703a070374703497031d702f27,
        0x02c77029b70270702467021b701f0701c67019b70171701477011d700f3700c9,
        0x700a0700767004d700246fffb6ffd26ffa96ff806ff586ff2f6ff076fede6feb,
        0x66fe8e6fe666fe3f6fe176fdef6fdc86fda16fd7a6fd526fd2b6fd056fcde6fc,
        0xb76fc916fc6a6fc446fc1e6fbf86fbd26fbac6fb866fb616fb3b6fb166faf16f,
        0xacb6faa66fa816fa5c6fa386fa136f9ef6f9ca6f9a66f9816f95d6f9396f9156,
        0xf8f26f8ce6f8aa6f8876f8636f8406f81d6f7fa6f7d76f7b46f7916f76e6f74c,
        0x6f7296f7076f6e46f6c26f6a06f67e6f65c6f63a6f6186f5f76f5d56f5b46f59,
        0x26f5716f5506f52f6f50e6f4ed6f4cc6f4ab6f48b6f46a6f44a6f4296f4096f3,
        0xe96f3c96f3a96f3896f3696f3496f3296f30a6f2ea6f2cb6f2ac6f28d6f26d6f,
        0x24e6f22f6f2116f1f26f1d36f1b46f1966f1776f1596f13b6f11d6f0fe6f0e06,
        0xf0c26f0a56f0876f0696f04b6f02e6f0106eff36efd66efb96ef9b6ef7e6ef61,
        0x6ef446ef286ef0b6eeee6eed26eeb56ee996ee7c6ee606ee446ee286ee0c6edf,
        0x06edd46edb86ed9c6ed816ed656ed496ed2e6ed136ecf76ecdc6ecc16eca66ec,
        0x8b6ec706ec556ec3a6ec206ec056ebeb6ebd06ebb66eb9b6eb816eb676eb4d6e,
        0xb336eb196eaff6eae56eacb6eab26ea986ea7f6ea656ea4c6ea326ea196ea006,
        0xe9e76e9ce6e9b56e99c6e9836e96a6e9516e9396e9206e9086e8ef6e8d76e8bf,
        0x6e8a66e88e6e8766e85e6e8466e82e6e8166e7ff6e7e76e7cf6e7b86e7a06e78,
        0x96e7716e75a6e7436e72c6e7146e6fd6e6e66e6cf6e6b96e6a26e68b6e6746e6,
        0x5e6e6476e6316e61a6e6046e5ee6e5d76e5c16e5ab6e5956e57f6e5696e5536e,
        0x53e6e5286e5126e4fd6e4e76e4d26e4bc6e4a76e4926e47c6e4676e4526e43d6,
        0xe4286e4136e3fe6e3e96e3d56e3c06e3ab6e3976e3826e36e6e3596e3456e331,
        0x6e31d6e3086e2f46e2e06e2cc6e2b86e2a56e2916e27d6e2696e2566e2426e22,
        0xf6e21b6e2086e1f46e1e16e1ce6e1bb6e1a86e1956e1826e16f6e15c6e1496e1,
        0x366e1236e1116e0fe6e0ec6e0d96e0c76e0b46e0a26e0906e07e6e06b6e0596e,
        0x0476e0356e0236e0116e0006dfee6dfdc6dfcb6dfb96dfa76df966df846df736,
        0xdf626df506df3f6df2e6df1d6df0c6defb6deea6ded96dec86deb86dea76de96,
        0x6de866de756de646de546de446de336de236de136de036ddf26dde26ddd26ddc,
        0x26ddb26dda26dd936dd836dd736dd646dd546dd446dd356dd256dd166dd076dc,
        0xf76dce86dcd96dcca6dcbb6dcac6dc9d6dc8e6dc7f6dc706dc616dc536dc446d,
        0xc356dc276dc186dc0a6dbfb6dbed6dbdf6dbd06dbc26dbb46dba66db986db8a6,
        0xdb7c6db6e6db606db536db456db376db296db1c6db0e6db016daf36dae66dad9,
        0x6dacb6dabe6dab16daa46da976da8a6da7d6da706da636da566da496da3d6da3,
        0x06da236da176da0a6d9fe6d9f16d9e56d9d96d9cc6d9c06d9b46d9a86d99c6d9,
        0x906d9846d9786d96c6d9606d9546d9496d93d6d9316d9266d91a6d90f6d9036d,
        0x8f86d8ed6d8e16d8d66d8cb6d8c06d8b56d8aa6d89f6d8946d8896d87e6d8736,
        0xd8696d85e6d8536d8496d83e6d8346d8296d81f6d8146d80a6d8006d7f66d7ec,
        0x6d7e26d7d86d7ce6d7c46d7ba6d7b06d7a66d79c6d7936d7896d77f6d7766d76,
        0xc6d7636d75a6d7506d7476d73e6d7356d72b6d7226d7196d7106d7076d6fe6d6,
        0xf66d6ed6d6e46d6db6d6d36d6ca6d6c26d6b96d6b16d6a86d6a06d6986d68f6d,
        0x6876d67f6d6776d66f6d6676d65f6d6576d64f6d6476d6406d6386d6306d6296,
        0xd6216d61a6d6126d60b6d6036d5fc6d5f56d5ee6d5e66d5df6d5d86d5d16d5ca,
        0x6d5c36d5bd6d5b66d5af6d5a86d5a26d59b6d5956d58e6d5886d5816d57b6d57,
        0x56d56e6d5686d5626d55c6d5566d5506d54a6d5446d53e6d5386d5336d52d6d5,
        0x276d5226d51c6d5176d5116d50c6d5076d5016d4fc6d4f76d4f26d4ed6d4e86d,
        0x4e36d4de6d4d96d4d46d4d06d4cb6d4c66d4c26d4bd6d4b96d4b46d4b06d4ab6,
        0xd4a76d4a36d49f6d49b6d4976d4926d48f6d48b6d4876d4836d47f6d47b6d478,
        0x6d4746d4716d46d6d46a6d4666d4636d4606d45d6d4596d4566d4536d4506d44,
        0xd6d44a6d4476d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4276d4256d4236d4216d41f6d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fd797f1797d9797b6797867974c79707796b67965c795f779588795117949,
        0x17940879377792de7923f79199790ee7903c78f8578eca78e0a78d4778c7f78b,
        0xb578ae878a1878946788727879c786c5785ed785157843b7836178286781ac78,
        0x0d177ff777f1c77e4277d6977c9177bb977ae177a0b77936778627778e776bc7,
        0x75eb7751b7744d7737f772b3771e87711f7705776f9076ecb76e0776d4476c83,
        0x76bc376b0576a487698c768d27681976762766ac765f77654476492763e17633,
        0x276284761d87612d7608375fda75f3375e8d75de875d4575ca275c0175b6175a,
        0xc375a2575989758ee75854757bb757237568d755f775563754d07543d753ac75,
        0x31c7528d751ff75172750e57505a74fd074f4774ebf74e3874db174d2c74ca77,
        0x4c2474ba174b1f74a9e74a1e7499f74920748a374826747aa7472f746b47463b,
        0x745c27454a744d37445c743e674371742fd7428974216741a474133740c27405,
        0x273fe273f7373f0573e9873e2b73dbf73d5373ce873c7e73c1473bab73b4373a,
        0xdb73a7473a0d739a773941738dc7387873814737b07374e736eb736897362873,
        0x5c87356773508734a97344a733ec7338e73331732d4732787321c731c1731667,
        0x310c730b2730597300072fa772f4f72ef872ea072e4a72df372d9d72d4872cf3,
        0x72c9e72c4a72bf672ba272b4f72afd72aaa72a5972a07729b67296572915728c,
        0x57287572826727d7727887273a726ec7269f7265272605725b97256d72521724,
        0xd57248a7243f723f5723ab7236172318722ce722867223d721f5721ad7216572,
        0x11e720d7720907204a7200471fbe71f7871f3371eee71eaa71e6571e2171ddd7,
        0x1d9a71d5671d1371cd171c8e71c4c71c0a71bc871b8771b4671b0571ac471a84,
        0x71a4471a04719c4719857194671907718c87188a7184b7180d717d0717927175,
        0x571718716db7169f7166271626715ea715af7157371538714fd714c271488714,
        0x4d71413713d9713a0713667132d712f4712bb712827124a71211711d9711a271,
        0x16a71132710fb710c47108d710567102070fea70fb470f7e70f4870f1270edd7,
        0x0ea870e7370e3e70e0970dd570da070d6c70d3870d0570cd170c9e70c6a70c37,
        0x70c0470bd270b9f70b6d70b3b70b0970ad770aa570a7370a4270a11709e0709a,
        0xf7097e7094e7091d708ed708bd7088d7085d7082d707fe707ce7079f70770707,
        0x4170713706e4706b670687706597062b705fd705d0705a270575705477051a70,
        0x4ed704c070494704677043b7040e703e2703b67038a7035f7033370308702dc7,
        0x02b1702867025b7023070205701db701b0701867015c7013270108700de700b5,
        0x7008b70062700387000f6ffe66ffbd6ff946ff6c6ff436ff1b6fef36feca6fea,
        0x26fe7a6fe526fe2b6fe036fddc6fdb46fd8d6fd666fd3f6fd186fcf16fccb6fc,
        0xa46fc7e6fc576fc316fc0b6fbe56fbbf6fb996fb746fb4e6fb296fb036fade6f,
        0xab96fa946fa6f6fa4a6fa256fa016f9dc6f9b86f9946f96f6f94b6f9276f9036,
        0xf8e06f8bc6f8986f8756f8526f82e6f80b6f7e86f7c56f7a26f7806f75d6f73a,
        0x6f7186f6f56f6d36f6b16f68f6f66d6f64b6f6296f6086f5e66f5c46f5a36f58,
        0x26f5606f53f6f51e6f4fd6f4dc6f4bc6f49b6f47a6f45a6f4396f4196f3f96f3,
        0xd96f3b96f3996f3796f3596f3396f31a6f2fa6f2db6f2bb6f29c6f27d6f25e6f,
        0x23f6f2206f2016f1e26f1c46f1a56f1876f1686f14a6f12c6f10d6f0ef6f0d16,
        0xf0b36f0966f0786f05a6f03d6f01f6f0026efe46efc76efaa6ef8d6ef706ef53,
        0x6ef366ef196eefc6eee06eec36eea76ee8a6ee6e6ee526ee366ee1a6edfe6ede,
        0x26edc66edaa6ed8e6ed736ed576ed3c6ed206ed056ecea6eccf6ecb46ec986ec,
        0x7e6ec636ec486ec2d6ec126ebf86ebdd6ebc36eba96eb8e6eb746eb5a6eb406e,
        0xb266eb0c6eaf26ead86eabf6eaa56ea8b6ea726ea586ea3f6ea266ea0c6e9f36,
        0xe9da6e9c16e9a86e98f6e9776e95e6e9456e92c6e9146e8fb6e8e36e8cb6e8b2,
        0x6e89a6e8826e86a6e8526e83a6e8226e80a6e7f36e7db6e7c36e7ac6e7946e77,
        0xd6e7666e74e6e7376e7206e7096e6f26e6db6e6c46e6ad6e6966e6806e6696e6,
        0x536e63c6e6266e60f6e5f96e5e36e5cc6e5b66e5a06e58a6e5746e55e6e5496e,
        0x5336e51d6e5076e4f26e4dc6e4c76e4b26e49c6e4876e4726e45d6e4486e4326,
        0xe41e6e4096e3f46e3df6e3ca6e3b66e3a16e38c6e3786e3646e34f6e33b6e327,
        0x6e3126e2fe6e2ea6e2d66e2c26e2ae6e29b6e2876e2736e25f6e24c6e2386e22,
        0x56e2116e1fe6e1eb6e1d76e1c46e1b16e19e6e18b6e1786e1656e1526e13f6e1,
        0x2d6e11a6e1076e0f56e0e26e0d06e0bd6e0ab6e0996e0876e0746e0626e0506e,
        0x03e6e02c6e01a6e0096dff76dfe56dfd36dfc26dfb06df9f6df8d6df7c6df6a6,
        0xdf596df486df376df266df146df036def26dee26ded16dec06deaf6de9e6de8e,
        0x6de7d6de6d6de5c6de4c6de3b6de2b6de1b6de0b6ddfa6ddea6ddda6ddca6ddb,
        0xa6ddaa6dd9b6dd8b6dd7b6dd6b6dd5c6dd4c6dd3d6dd2d6dd1e6dd0e6dcff6dc,
        0xf06dce16dcd16dcc26dcb36dca46dc956dc866dc786dc696dc5a6dc4b6dc3d6d,
        0xc2e6dc206dc116dc036dbf46dbe66dbd86dbc96dbbb6dbad6db9f6db916db836,
        0xdb756db676db596db4c6db3e6db306db236db156db086dafa6daed6dadf6dad2,
        0x6dac56dab86daaa6da9d6da906da836da766da696da5d6da506da436da366da2,
        0xa6da1d6da106da046d9f86d9eb6d9df6d9d26d9c66d9ba6d9ae6d9a26d9966d9,
        0x8a6d97e6d9726d9666d95a6d94e6d9436d9376d92c6d9206d9146d9096d8fe6d,
        0x8f26d8e76d8dc6d8d06d8c56d8ba6d8af6d8a46d8996d88e6d8836d8796d86e6,
        0xd8636d8596d84e6d8436d8396d82e6d8246d81a6d80f6d8056d7fb6d7f16d7e7,
        0x6d7dd6d7d36d7c96d7bf6d7b56d7ab6d7a16d7986d78e6d7846d77b6d7716d76,
        0x86d75e6d7556d74c6d7426d7396d7306d7276d71e6d7156d70c6d7036d6fa6d6,
        0xf16d6e86d6e06d6d76d6ce6d6c66d6bd6d6b56d6ac6d6a46d69c6d6936d68b6d,
        0x6836d67b6d6736d66b6d6636d65b6d6536d64b6d6436d63c6d6346d62c6d6256,
        0xd61d6d6166d60e6d6076d6006d5f86d5f16d5ea6d5e36d5dc6d5d56d5ce6d5c7,
        0x6d5c06d5b96d5b26d5ac6d5a56d59e6d5986d5916d58b6d5846d57e6d5786d57,
        0x16d56b6d5656d55f6d5596d5536d54d6d5476d5416d53b6d5366d5306d52a6d5,
        0x256d51f6d51a6d5146d50f6d5096d5046d4ff6d4fa6d4f46d4ef6d4ea6d4e56d,
        0x4e06d4dc6d4d76d4d26d4cd6d4c96d4c46d4bf6d4bb6d4b66d4b26d4ae6d4a96,
        0xd4a56d4a16d49d6d4996d4946d4906d48d6d4896d4856d4816d47d6d47a6d476,
        0x6d4726d46f6d46b6d4686d4656d4616d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4316d42f6d42d6d4,
        0x2b6d4286d4266d4246d4226d4206d41e6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 198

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
        checkHeight grid (reachTick 149 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 198 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 198 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 198 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 198 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 198 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P198
