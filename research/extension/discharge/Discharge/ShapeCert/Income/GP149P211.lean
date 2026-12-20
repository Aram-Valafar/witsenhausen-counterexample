import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbe07cb837cae97ca167c9107c7df7c6807c5037c3677c1b27bfea7be1,
        0x67bc377ba4f7b8627b6757b4877b29d7b0b57aed07acf17ab1a7a9477a77b7a5,
        0xb67a3fa7a2447a09579eee79d4e79bb679a257989b797197959c79427792b879,
        0x15078fee78e9278d3b78beb78aa17895c7881c786e1785ac7847b7834f782277,
        0x810577fe677ecd77db777ca577b9777a8d7798777884777857768a775927749d,
        0x773ab772bd771d1770e97700376f2176e4176d6476c8976bb176adc76a097693,
        0x97686b7679f766d67660e7654976486763c6763077624a7618f760d67601f75f,
        0x6a75eb775e0575d5675ca775bfb75b5075aa7759ff7595a758b5758127577175,
        0x6d07563275595754f97545e753c57532d75297752017516d750db7504974fb87,
        0x4f2974e9b74e0e74d8274cf874c6e74be574b5e74ad774a52749cd7494a748c7,
        0x74845747c574745746c674648745cb7454f744d47445a743e074368742f07427,
        0x9742027418d74118740a47403173fbf73f4d73edc73e6c73dfd73d8e73d2073c,
        0xb373c4673bda73b6f73b0473a9a73a31739c873960738f8738917382b737c673,
        0x760736fc7369873635735d2735707350e734ad7344d733ed7338d7332e732d07,
        0x327273214731b87315b730ff730a47304972fef72f9572f3b72ee272e8a72e32,
        0x72dda72d8372d2c72cd672c8072c2a72bd572b8172b2d72ad972a8672a33729e,
        0x07298e7293c728eb7289a7284a727f9727aa7275a7270b726bd7266e72620725,
        0xd37258672539724ec724a07245472409723be7237372329722df722957224b72,
        0x202721b97217172129720e172099720527200b71fc571f7e71f3871ef371ead7,
        0x1e6871e2371ddf71d9a71d5671d1371ccf71c8c71c4971c0771bc571b8271b41,
        0x71aff71abe71a7d71a3c719fc719bc7197c7193c718fd718bd7187e718407180,
        0x1717c371785717477170a716cd716907165371616715da7159e7156271527714,
        0xeb714b0714757143a71400713c57138b7135171318712de712a57126c7123371,
        0x1fb711c27118a711527111a710e3710ab710747103d7100670fd070f9970f637,
        0x0f2d70ef770ec270e8c70e5770e2270ded70db870d8470d4f70d1b70ce770cb3,
        0x70c8070c4c70c1970be670bb370b8070b4d70b1b70ae970ab770a8570a5370a2,
        0x1709f0709bf7098e7095d7092c708fb708cb7089b7086b7083b7080b707db707,
        0xac7077c7074d7071e706ef706c170692706647063570607705d9705ab7057e70,
        0x55070523704f5704c87049b7046e7044270415703e9703bd7039070364703397,
        0x030d702e1702b67028b7025f7023470209701df701b47018a7015f701357010b,
        0x700e1700b77008d700647003a700116ffe76ffbe6ff956ff6d6ff446ff1b6fef,
        0x36feca6fea26fe7a6fe526fe2a6fe026fddb6fdb36fd8c6fd646fd3d6fd166fc,
        0xef6fcc86fca26fc7b6fc556fc2e6fc086fbe26fbbc6fb966fb706fb4a6fb256f,
        0xaff6fada6fab46fa8f6fa6a6fa456fa206f9fc6f9d76f9b36f98e6f96a6f9466,
        0xf9226f8fe6f8da6f8b66f8926f86f6f84b6f8286f8046f7e16f7be6f79b6f778,
        0x6f7566f7336f7106f6ee6f6cb6f6a96f6876f6656f6436f6216f5ff6f5dd6f5b,
        0xc6f59a6f5796f5586f5366f5156f4f46f4d36f4b26f4926f4716f4506f4306f4,
        0x0f6f3ef6f3cf6f3af6f38f6f36f6f34f6f32f6f30f6f2f06f2d06f2b16f2916f,
        0x2726f2536f2346f2156f1f66f1d76f1b86f19a6f17b6f15d6f13e6f1206f1026,
        0xf0e46f0c66f0a86f08a6f06c6f04e6f0316f0136eff66efd86efbb6ef9e6ef80,
        0x6ef636ef466ef296ef0d6eef06eed36eeb76ee9a6ee7e6ee616ee456ee296ee0,
        0xd6edf06edd56edb96ed9d6ed816ed656ed4a6ed2e6ed136ecf76ecdc6ecc16ec,
        0xa66ec8b6ec706ec556ec3a6ec1f6ec056ebea6ebcf6ebb56eb9a6eb806eb666e,
        0xb4c6eb326eb186eafe6eae46eaca6eab06ea966ea7d6ea636ea4a6ea306ea176,
        0xe9fe6e9e56e9cb6e9b26e9996e9816e9686e94f6e9366e91e6e9056e8ed6e8d4,
        0x6e8bc6e8a36e88b6e8736e85b6e8436e82b6e8136e7fb6e7e36e7cc6e7b46e79,
        0xd6e7856e76e6e7566e73f6e7286e7116e6fa6e6e26e6cb6e6b56e69e6e6876e6,
        0x706e65a6e6436e62c6e6166e6006e5e96e5d36e5bd6e5a76e5916e57b6e5656e,
        0x54f6e5396e5236e50d6e4f86e4e26e4cd6e4b76e4a26e48d6e4776e4626e44d6,
        0xe4386e4236e40e6e3f96e3e46e3cf6e3bb6e3a66e3916e37d6e3686e3546e33f,
        0x6e32b6e3176e3036e2ef6e2da6e2c66e2b36e29f6e28b6e2776e2636e2506e23,
        0xc6e2296e2156e2026e1ee6e1db6e1c86e1b46e1a16e18e6e17b6e1686e1556e1,
        0x436e1306e11d6e10a6e0f86e0e56e0d36e0c06e0ae6e09b6e0896e0776e0656e,
        0x0536e0416e02f6e01d6e00b6dff96dfe76dfd56dfc46dfb26dfa16df8f6df7e6,
        0xdf6c6df5b6df4a6df386df276df166df056def46dee36ded26dec16deb16dea0,
        0x6de8f6de7e6de6e6de5d6de4d6de3c6de2c6de1c6de0c6ddfb6ddeb6dddb6ddc,
        0xb6ddbb6ddab6dd9b6dd8b6dd7c6dd6c6dd5c6dd4d6dd3d6dd2e6dd1e6dd0f6dc,
        0xff6dcf06dce16dcd26dcc36dcb36dca46dc956dc866dc786dc696dc5a6dc4b6d,
        0xc3d6dc2e6dc1f6dc116dc026dbf46dbe66dbd76dbc96dbbb6dbad6db9f6db916,
        0xdb836db756db676db596db4b6db3d6db306db226db146db076daf96daec6dadf,
        0x6dad16dac46dab76daaa6da9c6da8f6da826da756da686da5c6da4f6da426da3,
        0x56da296da1c6da0f6da036d9f66d9ea6d9de6d9d16d9c56d9b96d9ad6d9a16d9,
        0x946d9886d97c6d9716d9656d9596d94d6d9416d9366d92a6d91f6d9136d9086d,
        0x8fc6d8f16d8e56d8da6d8cf6d8c46d8b96d8ae6d8a36d8986d88d6d8826d8776,
        0xd86c6d8626d8576d84c6d8426d8376d82d6d8226d8186d80e6d8036d7f96d7ef,
        0x6d7e56d7db6d7d16d7c76d7bd6d7b36d7a96d79f6d7966d78c6d7826d7796d76,
        0xf6d7666d75c6d7536d74a6d7406d7376d72e6d7256d71c6d7136d70a6d7016d6,
        0xf86d6ef6d6e66d6de6d6d56d6cc6d6c46d6bb6d6b36d6aa6d6a26d69a6d6916d,
        0x6896d6816d6796d6716d6696d6616d6596d6516d6496d6416d63a6d6326d62a6,
        0xd6236d61b6d6146d60c6d6056d5fe6d5f66d5ef6d5e86d5e16d5da6d5d36d5cc,
        0x6d5c56d5be6d5b76d5b06d5aa6d5a36d59c6d5966d58f6d5896d5826d57c6d57,
        0x66d5706d5696d5636d55d6d5576d5516d54b6d5456d53f6d5396d5346d52e6d5,
        0x286d5236d51d6d5186d5126d50d6d5086d5026d4fd6d4f86d4f36d4ee6d4e96d,
        0x4e46d4df6d4da6d4d56d4d06d4cb6d4c76d4c26d4be6d4b96d4b56d4b06d4ac6,
        0xd4a86d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d4806d47c6d478,
        0x6d4756d4716d46e6d46a6d4676d4636d4606d45d6d45a6d4576d4536d4506d44,
        0xd6d44b6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4286d4256d4236d4216d4206d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cbf07cbb17cb357ca7f7c9927c8767c72e7c5bf7c4327c28a7c0cb7befd7bd2,
        0x37bb3f7b9547b7687b57a7b38e7b1a57afbe7addd7ac027aa2d7a85e7a6967a4,
        0xd57a31c7a16a79fbf79e1b79c7f79aeb7995e797d879658794df7936e7920279,
        0x09d78f3e78de578c9278b44789fd788ba7877d7864578512783e3782ba781957,
        0x807477f5877e4077d2d77c1d77b1177a097790477804777077760d7751677423,
        0x77333772467715c7707576f9176eb076dd276cf676c1d76b4676a72769a0768d,
        0x1768047673a76671765ab764e77642676366762a8761ec761327607a75fc475f,
        0x1075e5e75dad75cfe75c5175ba575afb75a53759ac7590775863757c17572075,
        0x681755e375546754ab7541175379752e27524c751b775124750917500074f717,
        0x4ee274e5474dc874d3d74cb274c2974ba174b1a74a9474a0f7498b7490874886,
        0x748057478574705746877460a7458d74512744977441d743a47432b742b47423,
        0xd741c874152740de7406b73ff873f8673f1573ea473e3473dc573d5773ce973c,
        0x7c73c1073ba473b3973acf73a65739fc739947392c738c57385e737f87379373,
        0x72e736ca7366673603735a17353f734de7347d7341c733bd7335e732ff732a17,
        0x3243731e6731897312d730d2730767301c72fc272f6872f0f72eb672e5e72e06,
        0x72dae72d5772d0172cab72c5572c0072bab72b5772b0372aaf72a5c72a09729b,
        0x77296572914728c37287272821727d27278272733726e47269572647725fa725,
        0xac7255f72513724c67247a7242f723e3723987234e72304722ba722707222772,
        0x1de721957214d72105720bd720767202f71fe871fa171f5b71f1571ed071e8b7,
        0x1e4671e0171dbd71d7871d3571cf171cae71c6b71c2871be671ba371b6271b20,
        0x71adf71a9d71a5d71a1c719dc7199c7195c7191c718dd7189e7185f71821717e,
        0x2717a47176671729716eb716ae7167171635715f8715bc715807154471509714,
        0xcd71492714587141d713e3713a87136e71335712fb712c271289712507121771,
        0x1de711a67116e71136710fe710c771090710597102270feb70fb470f7e70f487,
        0x0f1270edc70ea770e7170e3c70e0770dd270d9e70d6970d3570d0170ccd70c99,
        0x70c6670c3270bff70bcc70b9970b6770b3470b0270ad070a9e70a6c70a3a70a0,
        0x9709d7709a6709757094470914708e3708b3708837085370823707f3707c3707,
        0x94707657073670707706d8706a97067b7064c7061e705f0705c2705947056770,
        0x5397050c704df704b270485704587042c703ff703d3703a67037a7034f703237,
        0x02f7702cc702a0702757024a7021f701f4701c97019f701747014a70120700f6,
        0x700cc700a2700787004f700256fffc6ffd36ffaa6ff816ff586ff2f6ff076fed,
        0xe6feb66fe8e6fe666fe3e6fe166fdee6fdc76fd9f6fd786fd516fd2a6fd036fc,
        0xdc6fcb56fc8e6fc686fc416fc1b6fbf56fbcf6fba96fb836fb5d6fb376fb126f,
        0xaec6fac76faa26fa7d6fa586fa336fa0e6f9e96f9c56f9a06f97c6f9586f9346,
        0xf9106f8ec6f8c86f8a46f8806f85d6f8396f8166f7f36f7d06f7ad6f78a6f767,
        0x6f7446f7226f6ff6f6dd6f6ba6f6986f6766f6546f6326f6106f5ee6f5cd6f5a,
        0xb6f58a6f5686f5476f5266f5056f4e46f4c36f4a26f4816f4616f4406f4206f3,
        0xff6f3df6f3bf6f39f6f37f6f35f6f33f6f31f6f2ff6f2e06f2c06f2a16f2826f,
        0x2636f2436f2246f2056f1e76f1c86f1a96f18b6f16c6f14e6f12f6f1116f0f36,
        0xf0d56f0b76f0996f07b6f05d6f03f6f0226f0046efe76efc96efac6ef8f6ef72,
        0x6ef556ef386ef1b6eefe6eee16eec56eea86ee8c6ee6f6ee536ee376ee1b6edf,
        0xf6ede26edc76edab6ed8f6ed736ed586ed3c6ed216ed056ecea6eccf6ecb36ec,
        0x986ec7d6ec626ec476ec2d6ec126ebf76ebdd6ebc26eba86eb8d6eb736eb596e,
        0xb3f6eb256eb0b6eaf16ead76eabd6eaa36ea8a6ea706ea576ea3d6ea246ea0a6,
        0xe9f16e9d86e9bf6e9a66e98d6e9746e95b6e9436e92a6e9116e8f96e8e06e8c8,
        0x6e8b06e8976e87f6e8676e84f6e8376e81f6e8076e7ef6e7d86e7c06e7a86e79,
        0x16e7796e7626e74b6e7336e71c6e7056e6ee6e6d76e6c06e6a96e6926e67c6e6,
        0x656e64e6e6386e6216e60b6e5f46e5de6e5c86e5b26e59c6e5866e5706e55a6e,
        0x5446e52e6e5186e5036e4ed6e4d76e4c26e4ad6e4976e4826e46d6e4576e4426,
        0xe42d6e4186e4036e3ee6e3da6e3c56e3b06e39c6e3876e3726e35e6e34a6e335,
        0x6e3216e30d6e2f96e2e56e2d06e2bd6e2a96e2956e2816e26d6e2596e2466e23,
        0x26e21f6e20b6e1f86e1e56e1d16e1be6e1ab6e1986e1856e1726e15f6e14c6e1,
        0x396e1266e1146e1016e0ee6e0dc6e0c96e0b76e0a56e0926e0806e06e6e05c6e,
        0x04a6e0386e0266e0146e0026dff06dfde6dfcd6dfbb6dfa96df986df866df756,
        0xdf646df526df416df306df1f6df0e6defd6deec6dedb6deca6deb96dea86de97,
        0x6de876de766de666de556de456de346de246de146de036ddf36dde36ddd36ddc,
        0x36ddb36dda36dd936dd846dd746dd646dd546dd456dd356dd266dd166dd076dc,
        0xf86dce86dcd96dcca6dcbb6dcac6dc9d6dc8e6dc7f6dc706dc616dc536dc446d,
        0xc356dc276dc186dc0a6dbfb6dbed6dbdf6dbd06dbc26dbb46dba66db986db8a6,
        0xdb7c6db6e6db606db526db446db376db296db1b6db0e6db006daf36dae56dad8,
        0x6dacb6dabd6dab06daa36da966da896da7c6da6f6da626da556da486da3c6da2,
        0xf6da226da166da096d9fd6d9f06d9e46d9d76d9cb6d9bf6d9b36d9a76d99a6d9,
        0x8e6d9826d9776d96b6d95f6d9536d9476d93c6d9306d9246d9196d90d6d9026d,
        0x8f66d8eb6d8e06d8d56d8c96d8be6d8b36d8a86d89d6d8926d8876d87c6d8726,
        0xd8676d85c6d8526d8476d83c6d8326d8286d81d6d8136d8086d7fe6d7f46d7ea,
        0x6d7e06d7d66d7cc6d7c26d7b86d7ae6d7a46d79b6d7916d7876d77e6d7746d76,
        0xb6d7616d7586d74e6d7456d73c6d7336d7296d7206d7176d70e6d7056d6fc6d6,
        0xf46d6eb6d6e26d6d96d6d16d6c86d6c06d6b76d6af6d6a66d69e6d6966d68d6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6456d63e6d6366d62e6d6276,
        0xd61f6d6186d6106d6096d6016d5fa6d5f36d5ec6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5bb6d5b46d5ad6d5a66d5a06d5996d5936d58c6d5866d57f6d5796d57,
        0x36d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5376d5316d52b6d5,
        0x266d5206d51a6d5156d5106d50a6d5056d5006d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d36d4ce6d4c96d4c56d4c06d4bb6d4b76d4b26d4ae6d4aa6,
        0xd4a66d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4446d4416d43e6d43c6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 211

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
        checkHeight grid (reachTick 149 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 211 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 211 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 211 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 211 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 211 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 211 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 211 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 211 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P211
