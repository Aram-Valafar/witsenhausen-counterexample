import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7e87b79f7b7287b6837b5b57b4c47b3ab7b2777b1277afbf7ae427acb,
        0x87ab1f7a97c7a7d07a6207a46c7a2b77a10179f4b79d9779be879a3a79890796,
        0xeb7954c793b07921b7908a78eff78d7a78bfc78a827890f787a078637784d578,
        0x3777821f780cc77f7e77e3677cf377bb477a7a7794577814776e8775c07749d7,
        0x737d772627714b7703876f2876e1c76d1476c0f76b0e76a10769167681e7672a,
        0x766397654b764607637876292761af760d075ff275f1775e3f75d6975c9675bc,
        0x575af675a297595f75897757d17570d7564b7558b754cd75412753577529f751,
        0xe9751347508174fd074f2174e7374dc774d1c74c7374bcc74b2674a81749de74,
        0x93c7489c747fe74760746c47462974590744f874461743cb74337742a4742117,
        0x4181740f17406273fd573f4873ebd73e3373da973d2173c9a73c1473b8f73b0b,
        0x73a8773a0573984739037388473805737877370a7368e73613735997351f734a,
        0x77342f733b873341732cc73257731e373170730fd7308c7301a72faa72f3a72e,
        0xcb72e5d72df072d8372d1672cab72c4072bd572b6c72b0372a9a72a32729cb72,
        0x965728ff7289972834727d07276c72709726a672644725e37258272521724c17,
        0x246272403723a572347722e97228d72230721d4721797211e720c37206972010,
        0x71fb771f5e71f0671eae71e5771e0071da971d5371cfe71ca971c5471c0071ba,
        0xc71b5871b0571ab271a6071a0e719bd7196b7191b718ca7187a7182b717db717,
        0x8c7173e716f0716a27165471607715ba7156e71522714d67148b7143f713f571,
        0x3aa7136071316712cd712847123b711f2711aa711627111b710d37108c710467,
        0x0fff70fb970f7370f2e70ee970ea470e5f70e1b70dd770d9370d4f70d0c70cc9,
        0x70c8670c4470c0270bc070b7e70b3d70afc70abb70a7a70a3a709fa709ba7097,
        0xa7093b708fc708bd7087e7084070801707c470786707487070b706ce70691706,
        0x5570619705dc705a17056570529704ee704b3704787043e70404703c97039070,
        0x3567031c702e3702aa702717023870200701c8701907015870120700e9700b17,
        0x007a700437000d6ffd66ffa06ff6a6ff346fefe6fec86fe936fe5e6fe296fdf4,
        0x6fdbf6fd8b6fd566fd226fcee6fcbb6fc876fc536fc206fbed6fbba6fb876fb5,
        0x56fb226faf06fabe6fa8c6fa5b6fa296f9f86f9c66f9956f9646f9336f9036f8,
        0xd26f8a26f8726f8426f8126f7e26f7b36f7846f7546f7256f6f66f6c86f6996f,
        0x66a6f63c6f60e6f5e06f5b26f5846f5576f5296f4fc6f4cf6f4a26f4756f4486,
        0xf41b6f3ef6f3c36f3966f36a6f33e6f3136f2e76f2bb6f2906f2656f23a6f20f,
        0x6f1e46f1b96f18e6f1646f13a6f10f6f0e56f0bb6f0916f0686f03e6f0156efe,
        0xb6efc26ef996ef706ef476ef1e6eef66eecd6eea56ee7d6ee556ee2d6ee056ed,
        0xdd6edb56ed8e6ed666ed3f6ed186ecf16ecca6eca36ec7c6ec566ec2f6ec096e,
        0xbe26ebbc6eb966eb706eb4a6eb256eaff6ead96eab46ea8f6ea6a6ea446ea1f6,
        0xe9fb6e9d66e9b16e98d6e9686e9446e9206e8fb6e8d76e8b36e8906e86c6e848,
        0x6e8256e8016e7de6e7bb6e7986e7756e7526e72f6e70c6e6e96e6c76e6a46e68,
        0x26e6606e63e6e61c6e5fa6e5d86e5b66e5946e5736e5516e5306e50f6e4ed6e4,
        0xcc6e4ab6e48a6e46a6e4496e4286e4086e3e76e3c76e3a66e3866e3666e3466e,
        0x3266e3066e2e66e2c76e2a76e2886e2686e2496e22a6e20b6e1ec6e1cd6e1ae6,
        0xe18f6e1706e1516e1336e1146e0f66e0d86e0ba6e09b6e07d6e05f6e0426e024,
        0x6e0066dfe86dfcb6dfad6df906df736df556df386df1b6defe6dee16dec46dea,
        0x86de8b6de6e6de526de356de196ddfd6dde06ddc46dda86dd8c6dd706dd556dd,
        0x396dd1d6dd026dce66dccb6dcaf6dc946dc796dc5e6dc436dc286dc0d6dbf26d,
        0xbd76dbbc6dba26db876db6d6db526db386db1e6db036dae96dacf6dab56da9b6,
        0xda826da686da4e6da346da1b6da016d9e86d9cf6d9b56d99c6d9836d96a6d951,
        0x6d9386d91f6d9076d8ee6d8d56d8bd6d8a46d88c6d8736d85b6d8436d82b6d81,
        0x36d7fb6d7e36d7cb6d7b36d79b6d7836d76c6d7546d73d6d7256d70e6d6f76d6,
        0xdf6d6c86d6b16d69a6d6836d66c6d6556d63f6d6286d6116d5fb6d5e46d5ce6d,
        0x5b76d5a16d58b6d5746d55e6d5486d5326d51c6d5066d4f16d4db6d4c56d4af6,
        0xd49a6d4846d46f6d45a6d4446d42f6d41a6d4056d3f06d3da6d3c66d3b16d39c,
        0x6d3876d3726d35e6d3496d3356d3206d30c6d2f76d2e36d2cf6d2bb6d2a66d29,
        0x26d27e6d26b6d2576d2436d22f6d21b6d2086d1f46d1e16d1cd6d1ba6d1a66d1,
        0x936d1806d16d6d15a6d1476d1346d1216d10e6d0fb6d0e86d0d56d0c36d0b06d,
        0x09e6d08b6d0796d0666d0546d0426d0306d01d6d00b6cff96cfe76cfd66cfc46,
        0xcfb26cfa06cf8e6cf7d6cf6b6cf5a6cf486cf376cf256cf146cf036cef26cee1,
        0x6ced06cebf6ceae6ce9d6ce8c6ce7b6ce6a6ce5a6ce496ce386ce286ce176ce0,
        0x76cdf76cde66cdd66cdc66cdb66cda66cd966cd866cd766cd666cd566cd466cd,
        0x366cd276cd176cd086ccf86cce96ccd96ccca6ccbb6ccab6cc9c6cc8d6cc7e6c,
        0xc6f6cc606cc516cc426cc346cc256cc166cc076cbf96cbea6cbdc6cbcd6cbbf6,
        0xcbb16cba26cb946cb866cb786cb6a6cb5c6cb4e6cb406cb326cb246cb176cb09,
        0x6cafb6caee6cae06cad36cac56cab86caaa6ca9d6ca906ca836ca766ca686ca5,
        0xb6ca4e6ca426ca356ca286ca1b6ca0e6ca026c9f56c9e96c9dc6c9d06c9c36c9,
        0xb76c9aa6c99e6c9926c9866c97a6c96e6c9626c9566c94a6c93e6c9326c9276c,
        0x91b6c90f6c9046c8f86c8ed6c8e16c8d66c8ca6c8bf6c8b46c8a96c89e6c8936,
        0xc8886c87d6c8726c8676c85c6c8516c8466c83c6c8316c8276c81c6c8126c807,
        0x6c7fd6c7f36c7e86c7de6c7d46c7ca6c7c06c7b66c7ac6c7a26c7986c78e6c78,
        0x46c77b6c7716c7686c75e6c7546c74b6c7426c7386c72f6c7266c71d6c7136c7,
        0x0a6c7016c6f86c6ef6c6e76c6de6c6d56c6cc6c6c36c6bb6c6b26c6aa6c6a16c,
        0x6996c6906c6886c6806c6786c6706c6676c65f6c6576c64f6c6476c6406c6386,
        0xc6306c6286c6216c6196c6116c60a6c6036c5fb6c5f46c5ec6c5e56c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a66c5a06c5996c5926c58c6c5856c57,
        0xf6c5786c5726c56c6c5656c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x306c52a6c5246c51e6c5196c5136c50e6c5096c5036c4fe6c4f96c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4976c4926c48e6c48a6c4876c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4376c4346c4326c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7f47b7c37b7637b6d57b61c7b53c7b4367b3107b1cd7b0717aefe7ad7a7abe,
        0x97aa4b7a8a37a6f57a5437a38e7a1d97a02379e6e79cbd79b0e79963797bb796,
        0x197947c792e37915078fc278e3b78cb978b3d789c678855786ea785847842478,
        0x2c9781747802477ed877d9377c5277b15779de778ab7777d776537752d7740c7,
        0x72ef771d6770c076faf76ea176d9776c9176b8e76a8e7699276899767a4766b1,
        0x765c1764d5763eb76304762207613f7606075f8475eab75dd375cff75c2d75b5,
        0xd75a8f759c4758fa758337576e756ac755eb7552c7546f753b4752fb75243751,
        0x8e750da7502874f7874ec974e1c74d7174cc774c1f74b7874ad374a2f7498d74,
        0x8ec7484d747af7471274676745dc74544744ac7441674381742ed7425a741c97,
        0x4138740a97401b73f8e73f0273e7873dee73d6573cdd73c5773bd173b4c73ac9,
        0x73a46739c473943738c373844737c673749736cc73651735d67355c734e37346,
        0xb733f37337c73306732917321d731a973136730c47305372fe272f7272f0372e,
        0x9472e2672db972d4c72ce072c7572c0b72ba172b3772ace72a66729ff7299872,
        0x931728cc72867728027279e7273a726d87267572613725b272551724f1724927,
        0x2432723d47237672318722bb7225e72202721a67214b720f0720967203c71fe3,
        0x71f8a71f3271eda71e8271e2b71dd571d7e71d2971cd371c7e71c2a71bd671b8,
        0x271b2f71adc71a8971a37719e57199471943718f2718a27185271803717b4717,
        0x6571717716c97167b7162e715e17159471548714fc714b0714657141a713cf71,
        0x3857133b712f2712a87125f71217711ce711867113e710f7710b071069710237,
        0x0fdc70f9670f5170f0b70ec670e8170e3d70df970db570d7170d2e70ceb70ca8,
        0x70c6570c2370be170b9f70b5d70b1c70adb70a9a70a5a70a1a709da7099a7095,
        0xa7091b708dc7089d7085f70820707e2707a5707677072a706ed706b070673706,
        0x37705fa705be70583705477050c704d1704967045b70421703e6703ac7037370,
        0x33970300702c67028d702557021c701e4701ac701747013c70104700cd700967,
        0x005f700286fff16ffbb6ff856ff4f6ff196fee36feae6fe786fe436fe0e6fdd9,
        0x6fda56fd716fd3c6fd086fcd46fca16fc6d6fc3a6fc076fbd46fba16fb6e6fb3,
        0xc6fb096fad76faa56fa736fa426fa106f9df6f9ae6f97d6f94c6f91b6f8eb6f8,
        0xba6f88a6f85a6f82a6f7fa6f7cb6f79b6f76c6f73d6f70e6f6df6f6b06f6826f,
        0x6536f6256f5f76f5c96f59b6f56d6f5406f5126f4e56f4b86f48b6f45e6f4326,
        0xf4056f3d96f3ac6f3806f3546f3286f2fd6f2d16f2a66f27a6f24f6f2246f1f9,
        0x6f1ce6f1a46f1796f14f6f1246f0fa6f0d06f0a66f07d6f0536f0296f0006efd,
        0x76efae6ef846ef5c6ef336ef0a6eee26eeb96ee916ee696ee416ee196edf16ed,
        0xc96eda16ed7a6ed536ed2b6ed046ecdd6ecb66ec906ec696ec426ec1c6ebf56e,
        0xbcf6eba96eb836eb5d6eb376eb126eaec6eac76eaa16ea7c6ea576ea326ea0d6,
        0xe9e86e9c36e99f6e97a6e9566e9326e90d6e8e96e8c56e8a26e87e6e85a6e836,
        0x6e8136e7f06e7cc6e7a96e7866e7636e7406e71d6e6fb6e6d86e6b66e6936e67,
        0x16e64f6e62d6e60b6e5e96e5c76e5a56e5846e5626e5416e51f6e4fe6e4dd6e4,
        0xbc6e49b6e47a6e4596e4386e4186e3f76e3d76e3b76e3966e3766e3566e3366e,
        0x3166e2f66e2d76e2b76e2976e2786e2596e2396e21a6e1fb6e1dc6e1bd6e19e6,
        0xe17f6e1616e1426e1246e1056e0e76e0c96e0aa6e08c6e06e6e0506e0336e015,
        0x6dff76dfda6dfbc6df9f6df816df646df476df2a6df0d6def06ded36deb66de9,
        0x96de7d6de606de446de276de0b6ddef6ddd26ddb66dd9a6dd7e6dd626dd476dd,
        0x2b6dd0f6dcf46dcd86dcbd6dca26dc866dc6b6dc506dc356dc1a6dbff6dbe46d,
        0xbca6dbaf6db946db7a6db5f6db456db2b6db116daf66dadc6dac26daa86da8e6,
        0xda756da5b6da416da286da0e6d9f56d9db6d9c26d9a96d9906d9776d95e6d945,
        0x6d92c6d9136d8fa6d8e26d8c96d8b06d8986d8806d8676d84f6d8376d81f6d80,
        0x76d7ef6d7d76d7bf6d7a76d78f6d7786d7606d7486d7316d71a6d7026d6eb6d6,
        0xd46d6bd6d6a66d68f6d6786d6616d64a6d6336d61d6d6066d5ef6d5d96d5c26d,
        0x5ac6d5966d5806d5696d5536d53d6d5276d5116d4fb6d4e66d4d06d4ba6d4a56,
        0xd48f6d47a6d4646d44f6d43a6d4246d40f6d3fa6d3e56d3d06d3bb6d3a66d391,
        0x6d37d6d3686d3536d33f6d32a6d3166d3016d2ed6d2d96d2c56d2b16d29c6d28,
        0x86d2746d2616d24d6d2396d2256d2126d1fe6d1ea6d1d76d1c36d1b06d19d6d1,
        0x896d1766d1636d1506d13d6d12a6d1176d1046d0f26d0df6d0cc6d0b96d0a76d,
        0x0946d0826d0706d05d6d04b6d0396d0276d0146d0026cff06cfde6cfcd6cfbb6,
        0xcfa96cf976cf866cf746cf626cf516cf406cf2e6cf1d6cf0c6cefa6cee96ced8,
        0x6cec76ceb66cea56ce946ce836ce736ce626ce516ce416ce306ce206ce0f6cdf,
        0xf6cdee6cdde6cdce6cdbe6cdae6cd9e6cd8e6cd7e6cd6e6cd5e6cd4e6cd3e6cd,
        0x2f6cd1f6cd0f6cd006ccf06cce16ccd26ccc26ccb36cca46cc956cc866cc776c,
        0xc686cc596cc4a6cc3b6cc2c6cc1d6cc0f6cc006cbf26cbe36cbd56cbc66cbb86,
        0xcbaa6cb9b6cb8d6cb7f6cb716cb636cb556cb476cb396cb2b6cb1d6cb106cb02,
        0x6caf46cae76cad96cacc6cabe6cab16caa46ca966ca896ca7c6ca6f6ca626ca5,
        0x56ca486ca3b6ca2e6ca216ca156ca086c9fb6c9ef6c9e26c9d66c9c96c9bd6c9,
        0xb16c9a46c9986c98c6c9806c9746c9686c95c6c9506c9446c9386c92c6c9216c,
        0x9156c9096c8fe6c8f26c8e76c8db6c8d06c8c56c8ba6c8ae6c8a36c8986c88d6,
        0xc8826c8776c86c6c8616c8576c84c6c8416c8366c82c6c8216c8176c80c6c802,
        0x6c7f86c7ed6c7e36c7d96c7cf6c7c56c7bb6c7b16c7a76c79d6c7936c7896c78,
        0x06c7766c76c6c7636c7596c7506c7466c73d6c7346c72a6c7216c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e26c6d96c6d16c6c86c6bf6c6b76c6ae6c6a66c69d6c,
        0x6956c68c6c6846c67c6c6746c66b6c6636c65b6c6536c64b6c6446c63c6c6346,
        0xc62c6c6246c61d6c6156c60e6c6066c5ff6c5f76c5f06c5e96c5e26c5da6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b16c5aa6c5a36c59c6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5006c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4946c4906c48c6c4886c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4176c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 206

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
        checkHeight grid (reachTick 145 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 206 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 206 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 206 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 206 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 206 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 206 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P206
