import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bf979be579bc379b9479b5879b1179abc79a5c799f079979798f87986,
        0xd797d97973c79696795e9795357947b793ba792f379228791597908578fad78e,
        0xd378df678d1678c3478b5078a6b789847889e787b6786ce785e5784fc7841478,
        0x32c782457815e7807777f9277eae77dca77ce877c0677b2777a487796b7788e7,
        0x77b4776db776037752d7745877385772b4771e4771157704976f7e76eb476dec,
        0x76d2576c6176b9d76adc76a1b7695d768a0767e47672a76672765bb765067645,
        0x27639f762ee7623e76190760e37603875f8e75ee575e3e75d9875cf375c4f75b,
        0xad75b0c75a6d759ce7593175895757fb75761756c9756327559b755067547375,
        0x3e07534e752be7522e7519f751127508674ffa74f7074ee674e5e74dd674d507,
        0x4cca74c4674bc274b3f74abd74a3c749bc7493c748be74840747c374747746cc,
        0x74652745d87455f744e874470743fa743847430f7429b74227741b474142740d,
        0x17406073ff073f8173f1273ea473e3773dca73d5e73cf373c8873c1e73bb473b,
        0x4b73ae373a7b73a14739ae73948738e27387d73819737b673752736f07368e73,
        0x62c735cb7356b7350b734ab7344c733ee7339073333732d6732797321d731c27,
        0x31677310c730b27305872fff72fa672f4e72ef672e9f72e4872df172d9b72d45,
        0x72cf072c9b72c4772bf372b9f72b4c72af972aa772a5572a03729b2729617291,
        0x0728c07287072821727d27278372735726e7726997264c725ff725b372566725,
        0x1a724cf7248472439723ee723a47235a72311722c77227e72236721ed721a572,
        0x15e72116720cf720887204271ffc71fb671f7071f2b71ee671ea171e5d71e197,
        0x1dd571d9171d4e71d0b71cc871c8571c4371c0171bbf71b7e71b3d71afc71abb,
        0x71a7a71a3a719fa719bb7197b7193c718fd718be718807184271804717c67178,
        0x87174b7170e716d171695716587161c715e0715a5715697152e714f3714b8714,
        0x7d7144371409713cf713957135c71322712e9712b0712787123f71207711cf71,
        0x1977115f71128710f0710b9710827104c7101570fdf70fa970f7370f3d70f077,
        0x0ed270e9d70e6870e3370dfe70dca70d9570d6170d2d70cfa70cc670c9370c5f,
        0x70c2c70bf970bc770b9470b6270b2f70afd70acb70a9a70a6870a3770a06709d,
        0x5709a4709737094270912708e2708b1708817085270822707f3707c370794707,
        0x657073670707706d9706aa7067c7064e70620705f2705c470597705697053c70,
        0x50f704e2704b5704887045c7042f70403703d7703ab7037f7035370328702fc7,
        0x02d1702a67027b7025070225701fa701d0701a57017b7015170127700fd700d3,
        0x700a970080700567002d700046ffdb6ffb26ff896ff616ff386ff106fee76feb,
        0xf6fe976fe6f6fe476fe206fdf86fdd16fda96fd826fd5b6fd346fd0d6fce66fc,
        0xbf6fc996fc726fc4c6fc266fc006fbda6fbb46fb8e6fb696fb436fb1e6faf86f,
        0xad36faae6fa896fa646fa3f6fa1a6f9f66f9d16f9ad6f9896f9656f9406f91c6,
        0xf8f96f8d56f8b16f88e6f86a6f8476f8246f8006f7dd6f7ba6f7986f7756f752,
        0x6f7306f70d6f6eb6f6c86f6a66f6846f6626f6406f61f6f5fd6f5db6f5ba6f59,
        0x86f5776f5566f5356f5146f4f36f4d26f4b16f4906f4706f44f6f42f6f40f6f3,
        0xee6f3ce6f3ae6f38e6f36e6f34f6f32f6f30f6f2f06f2d06f2b16f2926f2736f,
        0x2546f2356f2166f1f76f1d86f1b96f19b6f17c6f15e6f1406f1216f1036f0e56,
        0xf0c76f0a96f08c6f06e6f0506f0336f0156eff86efda6efbd6efa06ef836ef66,
        0x6ef496ef2c6ef0f6eef36eed66eeb96ee9d6ee816ee646ee486ee2c6ee106edf,
        0x46edd86edbc6eda06ed856ed696ed4e6ed326ed176ecfb6ece06ecc56ecaa6ec,
        0x8f6ec746ec596ec3e6ec246ec096ebee6ebd46ebba6eb9f6eb856eb6b6eb516e,
        0xb366eb1c6eb036eae96eacf6eab56ea9c6ea826ea696ea4f6ea366ea1c6ea036,
        0xe9ea6e9d16e9b86e99f6e9866e96d6e9556e93c6e9236e90b6e8f26e8da6e8c2,
        0x6e8a96e8916e8796e8616e8496e8316e8196e8026e7ea6e7d26e7bb6e7a36e78,
        0xc6e7746e75d6e7466e72e6e7176e7006e6e96e6d26e6bb6e6a56e68e6e6776e6,
        0x606e64a6e6336e61d6e6076e5f06e5da6e5c46e5ae6e5986e5826e56c6e5566e,
        0x5406e52a6e5156e4ff6e4ea6e4d46e4bf6e4a96e4946e47f6e46a6e4546e43f6,
        0xe42a6e4156e4006e3ec6e3d76e3c26e3ae6e3996e3846e3706e35c6e3476e333,
        0x6e31f6e30b6e2f66e2e26e2ce6e2ba6e2a76e2936e27f6e26b6e2586e2446e23,
        0x16e21d6e20a6e1f66e1e36e1d06e1bd6e1a96e1966e1836e1706e15e6e14b6e1,
        0x386e1256e1136e1006e0ed6e0db6e0c86e0b66e0a46e0916e07f6e06d6e05b6e,
        0x0496e0376e0256e0136e0016dfef6dfde6dfcc6dfbb6dfa96df976df866df756,
        0xdf636df526df416df306df1f6df0d6defc6deeb6dedb6deca6deb96dea86de98,
        0x6de876de766de666de556de456de356de246de146de046ddf46dde46ddd46ddc,
        0x46ddb46dda46dd946dd846dd746dd656dd556dd466dd366dd276dd176dd086dc,
        0xf96dce96dcda6dccb6dcbc6dcad6dc9e6dc8f6dc806dc716dc626dc546dc456d,
        0xc366dc286dc196dc0b6dbfc6dbee6dbe06dbd26dbc36dbb56dba76db996db8b6,
        0xdb7d6db6f6db616db536db466db386db2a6db1d6db0f6db026daf46dae76dada,
        0x6dacc6dabf6dab26daa56da986da8b6da7e6da716da646da576da4a6da3d6da3,
        0x16da246da186da0b6d9fe6d9f26d9e66d9d96d9cd6d9c16d9b56d9a96d99c6d9,
        0x906d9846d9786d96d6d9616d9556d9496d93e6d9326d9266d91b6d90f6d9046d,
        0x8f96d8ed6d8e26d8d76d8cc6d8c06d8b56d8aa6d89f6d8946d8896d87f6d8746,
        0xd8696d85e6d8546d8496d83f6d8346d82a6d81f6d8156d80b6d8006d7f66d7ec,
        0x6d7e26d7d86d7ce6d7c46d7ba6d7b06d7a76d79d6d7936d7896d7806d7766d76,
        0xd6d7636d75a6d7516d7476d73e6d7356d72c6d7236d71a6d7116d7086d6ff6d6,
        0xf66d6ed6d6e46d6dc6d6d36d6ca6d6c26d6b96d6b16d6a96d6a06d6986d6906d,
        0x6876d67f6d6776d66f6d6676d65f6d6576d64f6d6486d6406d6386d6306d6296,
        0xd6216d61a6d6126d60b6d6046d5fc6d5f56d5ee6d5e76d5e06d5d96d5d26d5cb,
        0x6d5c46d5bd6d5b66d5af6d5a96d5a26d59b6d5956d58e6d5886d5816d57b6d57,
        0x56d56f6d5686d5626d55c6d5566d5506d54a6d5446d53e6d5396d5336d52d6d5,
        0x286d5226d51c6d5176d5126d50c6d5076d5026d4fc6d4f76d4f26d4ed6d4e86d,
        0x4e36d4de6d4d96d4d46d4d06d4cb6d4c66d4c26d4bd6d4b96d4b46d4b06d4ab6,
        0xd4a76d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d47f6d47c6d478,
        0x6d4746d4716d46d6d46a6d4666d4636d4606d45d6d4596d4566d4536d4506d44,
        0xd6d44a6d4476d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4276d4256d4236d4216d41f6d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bfd79bef79bd479bac79b7679b3579ae679a8c79a26799b479938798b27982,
        0x37978a796e97963f7958f794d77941a793567928d791c0790ee7901978f3f78e,
        0x6378d8578ca478bc178adc789f77891078829787417865978570784887839f78,
        0x2b8781d1780ea7800477f1f77e3b77d5877c7677b9677ab6779d8778fc778207,
        0x77467766e77597774c2773ee7731c7724b7717c770ae76fe376f1876e4f76d88,
        0x76cc276bfe76b3c76a7b769bc768fe7684276787766ce7661676560764ab763f,
        0x87634676296761e7761397608d75fe275f3975e9175dea75d4575ca175bfe75b,
        0x5d75abc75a1d75980758e375848757ae757157567d755e675551754bc7542975,
        0x3977530675275751e675158750cc7504074fb574f2b74ea274e1a74d9374d0d7,
        0x4c8874c0374b8074afe74a7c749fc7497c748fd7487f74802747857470a7468f,
        0x746157459c74523744ac74435743bf74349742d574261741ee7417b741097409,
        0x87402873fb873f4973edb73e6d73e0073d9473d2873cbd73c5373be973b8073b,
        0x1773aaf73a48739e17397b73915738b07384b737e77378473721736bf7365d73,
        0x5fb7359b7353b734db7347c7341d733bf7336173304732a77324b731ef731947,
        0x3139730df730857302c72fd372f7a72f2272eca72e7372e1c72dc672d7072d1b,
        0x72cc672c7172c1d72bc972b7572b2272ad072a7e72a2c729da7298972938728e,
        0x87289872849727f9727aa7275c7270e726c07267372626725d97258c72540724,
        0xf5724a97245e72414723c97237f72335722ec722a37225a72212721c97218272,
        0x13a720f3720ac720657201f71fd971f9371f4e71f0871ec471e7f71e3b71df77,
        0x1db371d6f71d2c71ce971ca671c6471c2271be071b9e71b5d71b1c71adb71a9b,
        0x71a5a71a1a719da7199b7195c7191c718de7189f7186171823717e5717a77176,
        0xa7172d716f0716b3716767163a715fe715c2715877154b71510714d57149b714,
        0x6071426713ec713b2713787133f71306712cd712947125b71223711eb711b371,
        0x17b711437110c710d57109e710677103070ffa70fc470f8e70f5870f2270eed7,
        0x0eb770e8270e4d70e1870de470db070d7b70d4770d1370ce070cac70c7970c46,
        0x70c1370be070bad70b7b70b4970b1670ae470ab370a8170a4f70a1e709ed709b,
        0xc7098b7095b7092a708fa708c9708997086a7083a7080a707db707ac7077c707,
        0x4d7071f706f0706c270693706657063770609705db705ae70580705537052570,
        0x4f8704cb7049f704727044670419703ed703c170395703697033d70312702e77,
        0x02bb70290702657023a7020f701e5701ba70190701667013c70112700e8700be,
        0x700957006b70042700196ffef6ffc66ff9e6ff756ff4c6ff246fefb6fed36fea,
        0xb6fe836fe5b6fe336fe0c6fde46fdbd6fd966fd6e6fd476fd206fcfa6fcd36fc,
        0xac6fc866fc5f6fc396fc136fbed6fbc76fba16fb7b6fb566fb306fb0b6fae66f,
        0xac06fa9b6fa766fa526fa2d6fa086f9e46f9bf6f99b6f9776f9526f92e6f90b6,
        0xf8e76f8c36f89f6f87c6f8596f8356f8126f7ef6f7cc6f7a96f7866f7636f741,
        0x6f71e6f6fc6f6da6f6b76f6956f6736f6516f62f6f60e6f5ec6f5cb6f5a96f58,
        0x86f5666f5456f5246f5036f4e26f4c16f4a16f4806f4606f43f6f41f6f3ff6f3,
        0xde6f3be6f39e6f37e6f35f6f33f6f31f6f3006f2e06f2c16f2a16f2826f2636f,
        0x2446f2256f2066f1e76f1c96f1aa6f18c6f16d6f14f6f1316f1126f0f46f0d66,
        0xf0b86f09a6f07d6f05f6f0416f0246f0066efe96efcc6efaf6ef916ef746ef57,
        0x6ef3b6ef1e6ef016eee46eec86eeab6ee8f6ee726ee566ee3a6ee1e6ee026ede,
        0x66edca6edae6ed936ed776ed5b6ed406ed246ed096ecee6ecd36ecb76ec9c6ec,
        0x816ec676ec4c6ec316ec166ebfc6ebe16ebc76ebac6eb926eb786eb5e6eb436e,
        0xb296eb106eaf66eadc6eac26eaa86ea8f6ea756ea5c6ea426ea296ea106e9f76,
        0xe9de6e9c56e9ac6e9936e97a6e9616e9486e9306e9176e8ff6e8e66e8ce6e8b6,
        0x6e89d6e8856e86d6e8556e83d6e8256e80d6e7f66e7de6e7c66e7af6e7976e78,
        0x06e7696e7516e73a6e7236e70c6e6f56e6de6e6c76e6b06e6996e6826e66c6e6,
        0x556e63f6e6286e6126e5fb6e5e56e5cf6e5b96e5a36e58d6e5776e5616e54b6e,
        0x5356e5206e50a6e4f46e4df6e4c96e4b46e49f6e4896e4746e45f6e44a6e4356,
        0xe4206e40b6e3f66e3e16e3cd6e3b86e3a36e38f6e37a6e3666e3516e33d6e329,
        0x6e3156e3006e2ec6e2d86e2c46e2b06e29d6e2896e2756e2616e24e6e23a6e22,
        0x76e2136e2006e1ed6e1d96e1c66e1b36e1a06e18d6e17a6e1676e1546e1416e1,
        0x2f6e11c6e1096e0f76e0e46e0d26e0bf6e0ad6e09b6e0886e0766e0646e0526e,
        0x0406e02e6e01c6e00a6dff86dfe76dfd56dfc36dfb26dfa06df8f6df7d6df6c6,
        0xdf5b6df496df386df276df166df056def46dee36ded26dec16deb16dea06de8f,
        0x6de7f6de6e6de5e6de4d6de3d6de2c6de1c6de0c6ddfc6ddec6dddc6ddcc6ddb,
        0xc6ddac6dd9c6dd8c6dd7c6dd6d6dd5d6dd4d6dd3e6dd2e6dd1f6dd106dd006dc,
        0xf16dce26dcd36dcc36dcb46dca56dc966dc886dc796dc6a6dc5b6dc4c6dc3e6d,
        0xc2f6dc216dc126dc046dbf56dbe76dbd96dbca6dbbc6dbae6dba06db926db846,
        0xdb766db686db5a6db4d6db3f6db316db246db166db086dafb6daee6dae06dad3,
        0x6dac66dab86daab6da9e6da916da846da776da6a6da5d6da516da446da376da2,
        0xa6da1e6da116da056d9f86d9ec6d9e06d9d36d9c76d9bb6d9af6d9a26d9966d9,
        0x8a6d97e6d9736d9676d95b6d94f6d9436d9386d92c6d9216d9156d90a6d8fe6d,
        0x8f36d8e86d8dc6d8d16d8c66d8bb6d8b06d8a56d89a6d88f6d8846d8796d86e6,
        0xd8646d8596d84e6d8446d8396d82f6d8256d81a6d8106d8066d7fb6d7f16d7e7,
        0x6d7dd6d7d36d7c96d7bf6d7b56d7ab6d7a26d7986d78e6d7856d77b6d7726d76,
        0x86d75f6d7556d74c6d7436d73a6d7306d7276d71e6d7156d70c6d7036d6fa6d6,
        0xf26d6e96d6e06d6d76d6cf6d6c66d6be6d6b56d6ad6d6a46d69c6d6946d68c6d,
        0x6836d67b6d6736d66b6d6636d65b6d6536d64b6d6446d63c6d6346d62d6d6256,
        0xd61e6d6166d60f6d6076d6006d5f96d5f16d5ea6d5e36d5dc6d5d56d5ce6d5c7,
        0x6d5c06d5b96d5b36d5ac6d5a56d59f6d5986d5926d58b6d5856d57e6d5786d57,
        0x26d56b6d5656d55f6d5596d5536d54d6d5476d5416d53c6d5366d5306d52a6d5,
        0x256d51f6d51a6d5146d50f6d5096d5046d4ff6d4fa6d4f56d4f06d4ea6d4e56d,
        0x4e16d4dc6d4d76d4d26d4cd6d4c96d4c46d4bf6d4bb6d4b66d4b26d4ae6d4a96,
        0xd4a56d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47d6d47a6d476,
        0x6d4726d46f6d46c6d4686d4656d4616d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4316d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 199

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
        checkHeight grid (reachTick 149 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 199 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 199 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 199 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 199 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 199 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P199
