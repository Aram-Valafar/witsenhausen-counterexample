import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7e17c7877c6f27c6257c5277c3ff7c2a97c1367bfa47bdf97bc3b7ba7,
        0x07b8997b6ba7b4d47b2ef7b1087af237ad417ab617a9877a7b47a5e67a41d7a2,
        0x5b7a0a179eee79d4279b9c799fe79868796d87954f793ce79252790de78f7078,
        0xe0878ca778b4b789f5788a57875b78616784d67839c78266781357800a77ee27,
        0x7dbf77ca077b8677a707795e77850777457763f7753c7743d773417724877153,
        0x7706176f7276e8676d9d76cb776bd476af476a167693b768637678d766ba765e,
        0x97651a7644e76384762bc761f6761337607275fb275ef575e3a75d8075cc975c,
        0x1375b5f75aad759fd7594e758a1757f67574c756a4755fd75558754b57541375,
        0x372752d37523575199750fe7506474fcc74f3574e9f74e0a74d7774ce574c547,
        0x4bc474b3574aa874a1c74990749067487d747f57476e746e874663745df7455c,
        0x744da74459743d874359742db7425d741e174165740ea7407073ff773f7f73f0,
        0x773e9073e1a73da573d3173cbd73c4b73bd873b6773af673a8773a17739a9739,
        0x3b738ce73861737f67378b73720736b67364d735e57357d73515734af7344973,
        0x3e37337e7331a732b673253731f07318e7312d730cc7306c7300c72fac72f4d7,
        0x2eef72e9172e3472dd772d7b72d1f72cc472c6972c0f72bb572b5c72b0372aaa,
        0x72a52729fa729a37294d728f6728a17284b727f6727a27274e726fa726a77265,
        0x472601725af7255e7250c724bb7246b7241b723cb7237c7232d722de72290722,
        0x42721f4721a77215a7210e720c1720767202a71fdf71f9471f4a71f0071eb671,
        0xe6d71e2371ddb71d9271d4a71d0271cba71c7371c2c71be671b9f71b5971b147,
        0x1ace71a8971a44719ff719bb7197771933718f0718ad7186a71827717e5717a3,
        0x7176171720716de7169d7165c7161c715dc7159c7155c7151c714dd7149e7145,
        0xf71421713e3713a57136771329712ec712af7127271236711f9711bd71181711,
        0x457110a710cf71094710597101e70fe470faa70f7070f3670efd70ec370e8a70,
        0xe5170e1970de070da870d7070d3870d0070cc970c9270c5a70c2470bed70bb67,
        0x0b8070b4a70b1470ade70aa970a7370a3e70a09709d5709a07096b7093770903,
        0x708cf7089c708687083570801707ce7079c707697073670704706d2706a07066,
        0xe7063c7060b705da705a8705777054770516704e5704b5704857045570425703,
        0xf5703c570396703677033870309702da702ab7027d7024e70220701f2701c470,
        0x196701697013b7010e700e1700b4700877005a7002d700016ffd46ffa86ff7c6,
        0xff506ff246fef96fecd6fea26fe766fe4b6fe206fdf56fdcb6fda06fd766fd4b,
        0x6fd216fcf76fccd6fca36fc7a6fc506fc276fbfd6fbd46fbab6fb826fb596fb3,
        0x06fb086fadf6fab76fa8f6fa676fa3f6fa176f9ef6f9c86f9a06f9796f9516f9,
        0x2a6f9036f8dc6f8b56f88f6f8686f8426f81b6f7f56f7cf6f7a96f7836f75d6f,
        0x7386f7126f6ed6f6c76f6a26f67d6f6586f6336f60e6f5e96f5c56f5a06f57c6,
        0xf5576f5336f50f6f4eb6f4c76f4a46f4806f45c6f4396f4156f3f26f3cf6f3ac,
        0x6f3896f3666f3436f3216f2fe6f2dc6f2b96f2976f2756f2536f2316f20f6f1e,
        0xd6f1cb6f1aa6f1886f1676f1456f1246f1036f0e26f0c16f0a06f07f6f05f6f0,
        0x3e6f01e6effd6efdd6efbd6ef9d6ef7d6ef5d6ef3d6ef1d6eefd6eede6eebe6e,
        0xe9f6ee7f6ee606ee416ee226ee036ede46edc56eda66ed886ed696ed4b6ed2c6,
        0xed0e6ecf06ecd26ecb46ec966ec786ec5a6ec3c6ec1f6ec016ebe46ebc66eba9,
        0x6eb8c6eb6e6eb516eb346eb176eafb6eade6eac16eaa56ea886ea6c6ea4f6ea3,
        0x36ea176e9fb6e9df6e9c36e9a76e98b6e96f6e9536e9386e91c6e9016e8e66e8,
        0xca6e8af6e8946e8796e85e6e8436e8286e80d6e7f36e7d86e7bd6e7a36e7896e,
        0x76e6e7546e73a6e7206e7066e6ec6e6d26e6b86e69e6e6846e66b6e6516e6386,
        0xe61e6e6056e5ec6e5d36e5ba6e5a06e5876e56f6e5566e53d6e5246e50c6e4f3,
        0x6e4db6e4c26e4aa6e4916e4796e4616e4496e4316e4196e4016e3e96e3d16e3b,
        0xa6e3a26e38b6e3736e35c6e3446e32d6e3166e2ff6e2e86e2d06e2b96e2a36e2,
        0x8c6e2756e25e6e2486e2316e21a6e2046e1ee6e1d76e1c16e1ab6e1956e17f6e,
        0x1696e1536e13d6e1276e1116e0fb6e0e66e0d06e0bb6e0a56e0906e07b6e0656,
        0xe0506e03b6e0266e0116dffc6dfe76dfd26dfbd6dfa96df946df7f6df6b6df56,
        0x6df426df2e6df196df056def16dedd6dec96deb56dea16de8d6de796de656de5,
        0x16de3e6de2a6de176de036ddf06dddc6ddc96ddb66dda36dd906dd7c6dd696dd,
        0x566dd446dd316dd1e6dd0b6dcf96dce66dcd36dcc16dcae6dc9c6dc8a6dc776d,
        0xc656dc536dc416dc2f6dc1d6dc0b6dbf96dbe76dbd56dbc46dbb26dba06db8f6,
        0xdb7d6db6c6db5b6db496db386db276db166db056daf36dae26dad26dac16dab0,
        0x6da9f6da8e6da7e6da6d6da5c6da4c6da3b6da2b6da1b6da0a6d9fa6d9ea6d9d,
        0xa6d9ca6d9ba6d9aa6d99a6d98a6d97a6d96a6d95b6d94b6d93b6d92c6d91c6d9,
        0x0d6d8fe6d8ee6d8df6d8d06d8c16d8b16d8a26d8936d8846d8766d8676d8586d,
        0x8496d83a6d82c6d81d6d80f6d8006d7f26d7e36d7d56d7c76d7b86d7aa6d79c6,
        0xd78e6d7806d7726d7646d7566d7486d73b6d72d6d71f6d7126d7046d6f76d6e9,
        0x6d6dc6d6ce6d6c16d6b46d6a76d6996d68c6d67f6d6726d6656d6586d64b6d63,
        0xf6d6326d6256d6196d60c6d5ff6d5f36d5e76d5da6d5ce6d5c26d5b56d5a96d5,
        0x9d6d5916d5856d5796d56d6d5616d5556d5496d53e6d5326d5266d51b6d50f6d,
        0x5046d4f86d4ed6d4e26d4d66d4cb6d4c06d4b56d4aa6d49f6d4946d4896d47e6,
        0xd4736d4686d45e6d4536d4486d43e6d4336d4296d41e6d4146d4096d3ff6d3f5,
        0x6d3eb6d3e16d3d76d3cd6d3c36d3b96d3af6d3a56d39b6d3916d3886d37e6d37,
        0x56d36b6d3626d3586d34f6d3456d33c6d3336d32a6d3216d3176d30e6d3056d2,
        0xfd6d2f46d2eb6d2e26d2d96d2d16d2c86d2bf6d2b76d2ae6d2a66d29e6d2956d,
        0x28d6d2856d27d6d2756d26c6d2646d25c6d2556d24d6d2456d23d6d2356d22e6,
        0xd2266d21e6d2176d20f6d2086d2016d1f96d1f26d1eb6d1e46d1dd6d1d66d1cf,
        0x6d1c86d1c16d1ba6d1b36d1ac6d1a66d19f6d1986d1926d18b6d1856d17e6d17,
        0x86d1726d16b6d1656d15f6d1596d1536d14d6d1476d1416d13b6d1366d1306d1,
        0x2a6d1246d11f6d1196d1146d10e6d1096d1046d0ff6d0f96d0f46d0ef6d0ea6d,
        0x0e56d0e06d0db6d0d66d0d16d0cd6d0c86d0c36d0bf6d0ba6d0b66d0b16d0ad6,
        0xd0a96d0a46d0a06d09c6d0986d0946d0906d08c6d0886d0846d0806d07d6d079,
        0x6d0756d0726d06e6d06b6d0676d0646d0616d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0436d0406d03d6d03b6d0386d0366d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0196d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d00a6d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7f17c7b47c73c7c68b7c5a57c4917c3527c1ed7c06a7becc7bd177bb527b98,
        0x17b7a67b5c37b3de7b1f87b0127ae2f7ac4d7aa717a89a7a6c97a4fe7a3397a1,
        0x7b79fc579e1579c6c79acb799307979e796127948d7930e791967902578eba78,
        0xd5678bf778a9f7894c787ff786b7785757843778300781cc7809e77f7477e4f7,
        0x7d2e77c1277afa779e6778d6777ca776c1775bc774bb773be772c4771cd770d9,
        0x76fe976efb76e1176d2976c4576b6376a84769a8768ce767f776723766507658,
        0x1764b3763e87631f7625976194760d27601175f5375e9775ddc75d2475c6d75b,
        0xb975b0675a54759a5758f77584b757a0756f775650755aa7550675463753c275,
        0x32275284751e77514b750b17501874f8074ee974e5474dc074d2e74c9c74c0c7,
        0x4b7c74aee74a61749d67494b748c174839747b17472b746a5746217459d7451a,
        0x7449974418743987431a7429c7421f741a374127740ad7403373fbb73f4373ec,
        0xc73e5573de073d6b73cf773c8473c1173ba073b2f73abe73a4f739e073972739,
        0x04738987382b737c073755736eb7368273619735b173549734e27347c7341673,
        0x3b17334c732e87328573222731bf7315e730fc7309c7303b72fdc72f7d72f1e7,
        0x2ec072e6372e0672da972d4d72cf172c9672c3c72be272b8872b2f72ad672a7e,
        0x72a26729cf7297872921728cb7287672821727cc7277872724726d07267d7262,
        0xa725d87258672535724e47249372443723f3723a37235472305722b772269722,
        0x1b721cd7218072134720e77209c720507200571fba71f6f71f2571edb71e9171,
        0xe4871dff71db671d6e71d2671cde71c9771c5071c0971bc271b7c71b3671af17,
        0x1aab71a6671a22719dd719997195571912718ce7188b7184971806717c471782,
        0x71740716ff716be7167d7163c715fc715bc7157c7153c714fd714be7147f7144,
        0x071402713c471386713487130b712cd712917125471217711db7119f71163711,
        0x28710ec710b1710767103c7100170fc770f8d70f5370f1970ee070ea770e6e70,
        0xe3570dfc70dc470d8c70d5470d1c70ce470cad70c7670c3f70c0870bd270b9b7,
        0x0b6570b2f70af970ac470a8e70a5970a24709ef709ba70986709517091d708e9,
        0x708b5708827084e7081b707e8707b570782707507071d706eb706b9706877065,
        0x570624705f2705c1705907055f7052e704fe704cd7049d7046d7043d7040d703,
        0xdd703ae7037e7034f70320702f1702c270294702657023770209701db701ad70,
        0x17f7015270124700f7700ca7009d7007070044700176ffeb6ffbe6ff926ff666,
        0xff3a6ff0e6fee36feb76fe8c6fe616fe366fe0b6fde06fdb56fd8b6fd606fd36,
        0x6fd0c6fce26fcb86fc8e6fc656fc3b6fc126fbe96fbbf6fb966fb6e6fb456fb1,
        0xc6faf46facb6faa36fa7b6fa536fa2b6fa036f9db6f9b46f98c6f9656f93e6f9,
        0x176f8f06f8c96f8a26f87b6f8556f82f6f8086f7e26f7bc6f7966f7706f74a6f,
        0x7256f6ff6f6da6f6b46f68f6f66a6f6456f6206f5fc6f5d76f5b26f58e6f56a6,
        0xf5456f5216f4fd6f4d96f4b56f4926f46e6f44b6f4276f4046f3e16f3bd6f39a,
        0x6f3786f3556f3326f30f6f2ed6f2ca6f2a86f2866f2646f2426f2206f1fe6f1d,
        0xc6f1ba6f1996f1776f1566f1356f1146f0f36f0d26f0b16f0906f06f6f04e6f0,
        0x2e6f00d6efed6efcd6efad6ef8d6ef6d6ef4d6ef2d6ef0d6eeed6eece6eeae6e,
        0xe8f6ee706ee516ee316ee126edf36edd56edb66ed976ed796ed5a6ed3c6ed1d6,
        0xecff6ece16ecc36eca56ec876ec696ec4b6ec2d6ec106ebf26ebd56ebb86eb9a,
        0x6eb7d6eb606eb436eb266eb096eaec6ead06eab36ea966ea7a6ea5d6ea416ea2,
        0x56ea096e9ed6e9d16e9b56e9996e97d6e9616e9466e92a6e90f6e8f36e8d86e8,
        0xbd6e8a16e8866e86b6e8506e8356e81b6e8006e7e56e7cb6e7b06e7966e77b6e,
        0x7616e7476e72d6e7136e6f96e6df6e6c56e6ab6e6916e6786e65e6e6456e62b6,
        0xe6126e5f86e5df6e5c66e5ad6e5946e57b6e5626e5496e5316e5186e4ff6e4e7,
        0x6e4ce6e4b66e49e6e4856e46d6e4556e43d6e4256e40d6e3f56e3dd6e3c66e3a,
        0xe6e3966e37f6e3676e3506e3396e3216e30a6e2f36e2dc6e2c56e2ae6e2976e2,
        0x806e26a6e2536e23c6e2266e20f6e1f96e1e26e1cc6e1b66e1a06e18a6e1746e,
        0x15e6e1486e1326e11c6e1066e0f16e0db6e0c56e0b06e09b6e0856e0706e05b6,
        0xe0456e0306e01b6e0066dff16dfdc6dfc86dfb36df9e6df8a6df756df616df4c,
        0x6df386df236df0f6defb6dee76ded36debf6deab6de976de836de6f6de5b6de4,
        0x86de346de206de0d6ddf96dde66ddd36ddbf6ddac6dd996dd866dd736dd606dd,
        0x4d6dd3a6dd276dd156dd026dcef6dcdd6dcca6dcb86dca56dc936dc816dc6e6d,
        0xc5c6dc4a6dc386dc266dc146dc026dbf06dbde6dbcd6dbbb6dba96db986db866,
        0xdb756db636db526db416db2f6db1e6db0d6dafc6daeb6dada6dac96dab86daa7,
        0x6da976da866da756da656da546da446da336da236da136da026d9f26d9e26d9d,
        0x26d9c26d9b26d9a26d9926d9826d9726d9636d9536d9436d9346d9246d9156d9,
        0x056d8f66d8e76d8d76d8c86d8b96d8aa6d89b6d88c6d87d6d86e6d85f6d8506d,
        0x8426d8336d8246d8166d8076d7f96d7ea6d7dc6d7ce6d7c06d7b16d7a36d7956,
        0xd7876d7796d76b6d75d6d74f6d7416d7346d7266d7186d70b6d6fd6d6f06d6e2,
        0x6d6d56d6c86d6ba6d6ad6d6a06d6936d6866d6796d66c6d65f6d6526d6456d63,
        0x86d62c6d61f6d6126d6066d5f96d5ed6d5e06d5d46d5c86d5bb6d5af6d5a36d5,
        0x976d58b6d57f6d5736d5676d55b6d54f6d5446d5386d52c6d5216d5156d5096d,
        0x4fe6d4f36d4e76d4dc6d4d16d4c56d4ba6d4af6d4a46d4996d48e6d4836d4786,
        0xd46e6d4636d4586d44e6d4436d4386d42e6d4236d4196d40f6d4046d3fa6d3f0,
        0x6d3e66d3dc6d3d26d3c86d3be6d3b46d3aa6d3a06d3966d38d6d3836d3796d37,
        0x06d3666d35d6d3536d34a6d3416d3376d32e6d3256d31c6d3136d30a6d3016d2,
        0xf86d2ef6d2e66d2de6d2d56d2cc6d2c46d2bb6d2b36d2aa6d2a26d2996d2916d,
        0x2896d2816d2796d2706d2686d2606d2586d2516d2496d2416d2396d2326d22a6,
        0xd2226d21b6d2136d20c6d2046d1fd6d1f66d1ef6d1e76d1e06d1d96d1d26d1cb,
        0x6d1c46d1bd6d1b66d1b06d1a96d1a26d19c6d1956d18e6d1886d1826d17b6d17,
        0x56d16f6d1686d1626d15c6d1566d1506d14a6d1446d13e6d1386d1336d12d6d1,
        0x276d1226d11c6d1176d1116d10c6d1066d1016d0fc6d0f76d0f26d0ed6d0e76d,
        0x0e26d0de6d0d96d0d46d0cf6d0ca6d0c66d0c16d0bd6d0b86d0b46d0af6d0ab6,
        0xd0a76d0a26d09e6d09a6d0966d0926d08e6d08a6d0866d0826d07e6d07b6d077,
        0x6d0736d0706d06c6d0696d0666d0626d05f6d05c6d0596d0556d0526d04f6d04,
        0xc6d04a6d0476d0446d0416d03e6d03c6d0396d0376d0346d0326d0306d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0156d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 210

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
        checkHeight grid (reachTick 148 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 210 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 210 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 210 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 210 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 210 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 210 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 210 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P210
