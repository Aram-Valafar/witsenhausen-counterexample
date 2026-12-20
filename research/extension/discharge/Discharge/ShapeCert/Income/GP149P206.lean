import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7f07b7be7b76d7b6fd7b66f7b5c77b5027b4287b3367b2317b1197aff,
        0x47aec07ad807ac367aae47a98c7a82f7a6ce7a5697a4037a29d7a13679fcf79e,
        0x6979d0579ba379a44798e67978c79636794e37939379247790fe78fb978e7978,
        0xd3c78c0378acd7899c7886e787457861e784fc783dd782c3781ab7809877f877,
        0x7e7a77d7177c6b77b6877a687796c778727777c7768877598774aa773bf772d8,
        0x771f27710f7702f76f5276e7776d9e76cc876bf476b2376a5476987768bc767f,
        0x37672d76668765a6764e5764277636a762b0761f7761407608b75fd775f2575e,
        0x7575dc775d1a75c6f75bc575b1d75a77759d27592e7588c757eb7574c756ae75,
        0x61275576754dc75444753ac7531675281751ee7515b750ca7503a74fab74f1d7,
        0x4e9074e0574d7a74cf074c6874be174b5a74ad574a50749cd7494a748c974848,
        0x747c874749746cb7464e745d274557744dc74463743ea74372742fb742847420,
        0xf7419a74126740b37404073fce73f5d73eed73e7d73e0e73da073d3273cc573c,
        0x5973bee73b8373b1873aaf73a46739dd739767390e738a873842737dd7377873,
        0x714736b07364d735eb7358973527734c77346673406733a773349732ea7328d7,
        0x3230731d3731777311b730c0730657300b72fb172f5872eff72ea672e4f72df7,
        0x72da072d4972cf372c9d72c4872bf372b9f72b4b72af772aa472a51729ff729a,
        0xd7295b7290a728b97286972818727c9727797272b726dc7268e72640725f2725,
        0xa5725587250c724c07247472429723de7239372349722ff722b57226b7222272,
        0x1da721917214972101720ba720727202c71fe571f9f71f5971f1371ece71e887,
        0x1e4471dff71dbb71d7771d3371cf071cad71c6a71c2771be571ba371b6171b20,
        0x71ade71a9d71a5d71a1c719dc7199c7195c7191d718de7189f7186071822717e,
        0x3717a6717687172a716ed716b07167371637715fa715be71582715477150b714,
        0xd0714957145a71420713e5713ab7137171338712fe712c57128c712537121a71,
        0x1e2711aa711727113a71102710cb710947105d7102670fef70fb970f8370f4c7,
        0x0f1770ee170eab70e7670e4170e0c70dd770da370d6e70d3a70d0670cd270c9f,
        0x70c6b70c3870c0570bd270b9f70b6c70b3a70b0770ad570aa370a7270a4070a0,
        0xf709dd709ac7097b7094a7091a708e9708b9708897085970829707f9707ca707,
        0x9a7076b7073c7070d706de706b0706817065370625705f7705c97059b7056d70,
        0x54070513704e6704b97048c7045f7043270406703da703ad70381703557032a7,
        0x02fe702d3702a77027c7025170226701fb701d1701a67017c7015170127700fd,
        0x700d3700a970080700567002d700036ffda6ffb16ff886ff606ff376ff0e6fee,
        0x66febe6fe966fe6d6fe466fe1e6fdf66fdce6fda76fd806fd586fd316fd0a6fc,
        0xe36fcbd6fc966fc6f6fc496fc236fbfd6fbd66fbb06fb8b6fb656fb3f6fb1a6f,
        0xaf46facf6faaa6fa856fa606fa3b6fa166f9f16f9cd6f9a86f9846f9606f93c6,
        0xf9186f8f46f8d06f8ac6f8886f8656f8416f81e6f7fb6f7d86f7b56f7926f76f,
        0x6f74c6f72a6f7076f6e56f6c26f6a06f67e6f65c6f63a6f6186f5f66f5d56f5b,
        0x36f5926f5706f54f6f52e6f50d6f4ec6f4cb6f4aa6f4896f4696f4486f4286f4,
        0x076f3e76f3c76f3a76f3876f3676f3476f3276f3086f2e86f2c96f2a96f28a6f,
        0x26b6f24c6f22c6f20e6f1ef6f1d06f1b16f1936f1746f1566f1376f1196f0fb6,
        0xf0dd6f0bf6f0a16f0836f0656f0476f02a6f00c6efef6efd16efb46ef976ef7a,
        0x6ef5d6ef406ef236ef066eee96eecd6eeb06ee946ee776ee5b6ee3f6ee236ee0,
        0x66edea6edcf6edb36ed976ed7b6ed606ed446ed286ed0d6ecf26ecd66ecbb6ec,
        0xa06ec856ec6a6ec4f6ec346ec1a6ebff6ebe46ebca6ebb06eb956eb7b6eb616e,
        0xb466eb2c6eb126eaf86eadf6eac56eaab6ea916ea786ea5e6ea456ea2b6ea126,
        0xe9f96e9e06e9c76e9ae6e9956e97c6e9636e94a6e9326e9196e9006e8e86e8d0,
        0x6e8b76e89f6e8876e86f6e8576e83f6e8276e80f6e7f76e7df6e7c86e7b06e79,
        0x86e7816e76a6e7526e73b6e7246e70d6e6f56e6de6e6c86e6b16e69a6e6836e6,
        0x6c6e6566e63f6e6296e6126e5fc6e5e66e5cf6e5b96e5a36e58d6e5776e5616e,
        0x54b6e5356e5206e50a6e4f46e4df6e4c96e4b46e49e6e4896e4746e45f6e44a6,
        0xe4346e41f6e40b6e3f66e3e16e3cc6e3b76e3a36e38e6e37a6e3656e3516e33c,
        0x6e3286e3146e3006e2ec6e2d86e2c46e2b06e29c6e2886e2746e2606e24d6e23,
        0x96e2266e2126e1ff6e1eb6e1d86e1c56e1b26e19f6e18c6e1796e1666e1536e1,
        0x406e12d6e11a6e1086e0f56e0e36e0d06e0be6e0ab6e0996e0876e0756e0626e,
        0x0506e03e6e02c6e01a6e0086dff76dfe56dfd36dfc16dfb06df9e6df8d6df7b6,
        0xdf6a6df596df476df366df256df146df036def26dee16ded06debf6deae6de9e,
        0x6de8d6de7c6de6c6de5b6de4b6de3b6de2a6de1a6de0a6ddf96dde96ddd96ddc,
        0x96ddb96dda96dd996dd8a6dd7a6dd6a6dd5b6dd4b6dd3b6dd2c6dd1c6dd0d6dc,
        0xfe6dcee6dcdf6dcd06dcc16dcb26dca36dc946dc856dc766dc676dc586dc4a6d,
        0xc3b6dc2c6dc1e6dc0f6dc016dbf36dbe46dbd66dbc86dbba6dbab6db9d6db8f6,
        0xdb816db736db656db586db4a6db3c6db2e6db216db136db066daf86daeb6dadd,
        0x6dad06dac36dab66daa86da9b6da8e6da816da746da676da5a6da4e6da416da3,
        0x46da276da1b6da0e6da026d9f56d9e96d9dd6d9d06d9c46d9b86d9ac6d9a06d9,
        0x936d9876d97b6d9706d9646d9586d94c6d9406d9356d9296d91e6d9126d9076d,
        0x8fb6d8f06d8e56d8d96d8ce6d8c36d8b86d8ad6d8a26d8976d88c6d8816d8766,
        0xd86b6d8616d8566d84c6d8416d8366d82c6d8226d8176d80d6d8036d7f86d7ee,
        0x6d7e46d7da6d7d06d7c66d7bc6d7b26d7a96d79f6d7956d78b6d7826d7786d76,
        0xf6d7656d75c6d7526d7496d7406d7376d72d6d7246d71b6d7126d7096d7006d6,
        0xf86d6ef6d6e66d6dd6d6d56d6cc6d6c36d6bb6d6b26d6aa6d6a26d6996d6916d,
        0x6896d6816d6786d6706d6686d6606d6586d6516d6496d6416d6396d6326d62a6,
        0xd6226d61b6d6136d60c6d6056d5fd6d5f66d5ef6d5e86d5e16d5d96d5d26d5cb,
        0x6d5c56d5be6d5b76d5b06d5a96d5a36d59c6d5966d58f6d5896d5826d57c6d57,
        0x66d56f6d5696d5636d55d6d5576d5516d54b6d5456d53f6d5396d5336d52e6d5,
        0x286d5236d51d6d5186d5126d50d6d5076d5026d4fd6d4f86d4f36d4ed6d4e86d,
        0x4e36d4df6d4da6d4d56d4d06d4cb6d4c76d4c26d4be6d4b96d4b56d4b06d4ac6,
        0xd4a86d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d47f6d47c6d478,
        0x6d4756d4716d46d6d46a6d4676d4636d4606d45d6d45a6d4566d4536d4506d44,
        0xd6d44a6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4286d4256d4236d4216d4206d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7f87b7d77b7967b7357b6b67b61b7b5647b4947b3ae7b2b37b1a47b0857af5,
        0x87ae1e7acd97ab8b7aa367a8dc7a77d7a6197a4b47a34e7a1e77a08079f1a79d,
        0xb579c5279af27999379838796df7958b79439792eb791a17905a78f1878dd978,
        0xc9e78b6778a3378903787d8786b07858c7846b7834f78236781207800e77eff7,
        0x7df477ced77be877ae7779e9778ee777f6777017760f77520774347734b77264,
        0x771807709f76fc076ee476e0a76d3376c5e76b8b76abb769ed76921768577679,
        0x0766ca766077654576486763c87630d762537619b760e57603075f7e75ecd75e,
        0x1e75d7075cc475c1a75b7175aca75a2475980758dd7583b7579b756fd7566075,
        0x5c47552975490753f875361752cc75237751a4751127508274ff274f6474ed67,
        0x4e4a74dbf74d3574cac74c2474b9d74b1774a9274a0e7498b749097488874808,
        0x747897470a7468d7461074594745197449f74426743ae74336742bf74249741d,
        0x474160740ec740797400773f9573f2573eb573e4573dd773d6973cfc73c8f73c,
        0x2373bb873b4d73ae373a7a73a11739a973942738db738757380f737aa7374673,
        0x6e27367f7361c735ba73558734f77349673436733d77337873319732bb7325e7,
        0x3201731a573149730ed730927303872fde72f8472f2b72ed372e7a72e2372dcb,
        0x72d7572d1e72cc872c7372c1e72bc972b7572b2172acd72a7a72a28729d67298,
        0x472932728e17289172840727f1727a17275272703726b57266772619725cc725,
        0x7f72532724e67249a7244e72403723b87236e72324722da7229072247721fe72,
        0x1b57216d72125720dd720967204f7200871fc271f7c71f3671ef071eab71e667,
        0x1e2171ddd71d9971d5571d1171cce71c8b71c4971c0671bc471b8271b4071aff,
        0x71abe71a7d71a3c719fc719bc7197c7193d718fd718be7187f7184171803717c,
        0x471787717497170c716ce716927165571618715dc715a07156471529714ee714,
        0xb3714787143d71403713c87138e713557131b712e2712a87126f71237711fe71,
        0x1c67118e711567111e710e7710af71078710417100a70fd470f9e70f6770f317,
        0x0efc70ec670e9170e5c70e2670df270dbd70d8870d5470d2070cec70cb870c85,
        0x70c5170c1e70beb70bb870b8570b5370b2170aee70abc70a8a70a5970a27709f,
        0x6709c570994709637093270901708d1708a1708717084170811707e1707b2707,
        0x837075370724706f6706c7706987066a7063c7060e705e0705b2705847055770,
        0x529704fc704cf704a270475704497041c703f0703c3703977036b70340703147,
        0x02e8702bd70292702667023b70211701e6701bb70191701667013c70112700e8,
        0x700be700947006b70041700186ffef6ffc66ff9d6ff746ff4b6ff236fefa6fed,
        0x26feaa6fe816fe596fe326fe0a6fde26fdbb6fd936fd6c6fd456fd1e6fcf76fc,
        0xd06fca96fc836fc5c6fc366fc106fbe96fbc36fb9e6fb786fb526fb2c6fb076f,
        0xae26fabc6fa976fa726fa4d6fa286fa046f9df6f9bb6f9966f9726f94e6f92a6,
        0xf9066f8e26f8be6f89a6f8776f8536f8306f80c6f7e96f7c66f7a36f7806f75e,
        0x6f73b6f7186f6f66f6d36f6b16f68f6f66d6f64b6f6296f6076f5e56f5c46f5a,
        0x26f5816f5606f53e6f51d6f4fc6f4db6f4ba6f49a6f4796f4586f4386f4176f3,
        0xf76f3d76f3b76f3976f3776f3576f3376f3176f2f86f2d86f2b96f2996f27a6f,
        0x25b6f23c6f21d6f1fe6f1df6f1c16f1a26f1836f1656f1466f1286f10a6f0ec6,
        0xf0ce6f0b06f0926f0746f0566f0396f01b6effe6efe06efc36efa66ef886ef6b,
        0x6ef4e6ef316ef156eef86eedb6eebf6eea26ee866ee696ee4d6ee316ee156edf,
        0x86eddc6edc16eda56ed896ed6d6ed526ed366ed1b6ecff6ece46ecc96ecae6ec,
        0x936ec786ec5d6ec426ec276ec0c6ebf26ebd76ebbd6eba26eb886eb6e6eb546e,
        0xb396eb1f6eb056eaeb6ead26eab86ea9e6ea856ea6b6ea526ea386ea1f6ea066,
        0xe9ec6e9d36e9ba6e9a16e9886e96f6e9576e93e6e9256e90d6e8f46e8dc6e8c3,
        0x6e8ab6e8936e87b6e8636e84b6e8336e81b6e8036e7eb6e7d36e7bc6e7a46e78,
        0xd6e7756e75e6e7476e72f6e7186e7016e6ea6e6d36e6bc6e6a56e68e6e6786e6,
        0x616e64a6e6346e61d6e6076e5f16e5da6e5c46e5ae6e5986e5826e56c6e5566e,
        0x5406e52a6e5156e4ff6e4ea6e4d46e4bf6e4a96e4946e47e6e4696e4546e43f6,
        0xe42a6e4156e4006e3eb6e3d66e3c26e3ad6e3986e3846e36f6e35b6e3476e332,
        0x6e31e6e30a6e2f66e2e26e2ce6e2ba6e2a66e2926e27e6e26a6e2576e2436e22,
        0xf6e21c6e2096e1f56e1e26e1cf6e1bb6e1a86e1956e1826e16f6e15c6e1496e1,
        0x376e1246e1116e0fe6e0ec6e0d96e0c76e0b46e0a26e0906e07e6e06b6e0596e,
        0x0476e0356e0236e0116e0006dfee6dfdc6dfca6dfb96dfa76df966df846df736,
        0xdf616df506df3f6df2e6df1d6df0b6defa6dee96ded96dec86deb76dea66de95,
        0x6de856de746de646de536de436de326de226de126de026ddf16dde16ddd16ddc,
        0x16ddb16dda16dd926dd826dd726dd626dd536dd436dd346dd246dd156dd056dc,
        0xf66dce76dcd86dcc86dcb96dcaa6dc9b6dc8c6dc7d6dc6f6dc606dc516dc426d,
        0xc346dc256dc176dc086dbfa6dbeb6dbdd6dbcf6dbc16dbb26dba46db966db886,
        0xdb7a6db6c6db5f6db516db436db356db286db1a6db0c6daff6daf16dae46dad7,
        0x6dac96dabc6daaf6daa26da956da886da7b6da6e6da616da546da476da3b6da2,
        0xe6da216da156da086d9fc6d9ef6d9e36d9d66d9ca6d9be6d9b26d9a66d9996d9,
        0x8d6d9816d9766d96a6d95e6d9526d9466d93b6d92f6d9236d9186d90c6d9016d,
        0x8f66d8ea6d8df6d8d46d8c96d8bd6d8b26d8a76d89c6d8916d8866d87c6d8716,
        0xd8666d85b6d8516d8466d83c6d8316d8276d81c6d8126d8086d7fe6d7f36d7e9,
        0x6d7df6d7d56d7cb6d7c16d7b76d7ad6d7a46d79a6d7906d7876d77d6d7736d76,
        0xa6d7616d7576d74e6d7446d73b6d7326d7296d7206d7176d70e6d7056d6fc6d6,
        0xf36d6ea6d6e26d6d96d6d06d6c86d6bf6d6b76d6ae6d6a66d69d6d6956d68d6d,
        0x6856d67d6d6746d66c6d6646d65c6d6556d64d6d6456d63d6d6356d62e6d6266,
        0xd61f6d6176d6106d6086d6016d5fa6d5f26d5eb6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5ba6d5b46d5ad6d5a66d59f6d5996d5926d58c6d5856d57f6d5796d57,
        0x26d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5366d5316d52b6d5,
        0x256d5206d51a6d5156d50f6d50a6d5056d4ff6d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d26d4ce6d4c96d4c46d4c06d4bb6d4b76d4b26d4ae6d4aa6,
        0xd4a56d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 206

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
        checkHeight grid (reachTick 149 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 206 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 206 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 206 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 206 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 206 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P206
