import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfdc7cf717cec27cdd37ccab7cb557c9cd7c8257c65e7c47e7c28c7c08,
        0xf7be897bc7c7ba6c7b85f7b6537b44c7b24a7b04d7ae587ac6b7aa867a8a77a6,
        0xd27a5067a3427a18679fd279e2779c8479aea79956797cb79646794c97935479,
        0x1e47907d78f1a78dbf78c6978b1a789d07888c7874d78614784df783b0782857,
        0x815f7803d77f2177e0877cf477be377ad7779cf778ca777c9776cb775d1774db,
        0x773e7772f77720a771207703976f5576e7476d9676cba76be176b0a76a367696,
        0x576896767c9766ff7663776571764ad763eb7632b7626e761b2760f97604175f,
        0x8b75ed775e2575d7575cc675c1975b6d75ac475a1c75975758d07582d7578b75,
        0x6ea7564b755ad7551175476753dd75344752ad7521875183750f07505e74fcd7,
        0x4f3e74eaf74e2274d9674d0b74c8174bf874b7074ae974a63749df7495b748d8,
        0x74856747d574755746d674658745db7455f744e374469743ef74376742fe7428,
        0x7742107419b74126740b27403f73fcc73f5a73ee973e7973e0973d9a73d2c73c,
        0xbf73c5273be673b7a73b0f73aa573a3c739d37396b739037389c73836737d073,
        0x76b73706736a27363f735dc7357a73518734b773456733f67339673337732d97,
        0x327b7321d731c07316473108730ac7305172ff772f9d72f4372eea72e9272e39,
        0x72de272d8a72d3472cdd72c8772c3272bdd72b8872b3472ae072a8d72a3a729e,
        0x77299572943728f2728a17285072800727b07276172712726c37267572627725,
        0xd97258c7253f724f2724a67245a7240f723c4723797232e722e47229a7225172,
        0x208721bf721767212e720e67209f720577201071fca71f8371f3d71ef871eb27,
        0x1e6d71e2871de371d9f71d5b71d1771cd471c9171c4e71c0b71bc971b8771b45,
        0x71b0471ac271a8171a4171a00719c0719807194071901718c171883718447180,
        0x5717c7717897174b7170e716d171694716577161a715de715a2715667152a714,
        0xef714b4714797143e71403713c97138f713557131b712e2712a87126f7123771,
        0x1fe711c67118d711557111d710e6710ae71077710407100970fd370f9c70f667,
        0x0f3070efa70ec570e8f70e5a70e2570df070dbb70d8670d5270d1e70cea70cb6,
        0x70c8270c4f70c1c70be870bb570b8370b5070b1e70aeb70ab970a8770a5670a2,
        0x4709f3709c1709907095f7092e708fe708cd7089d7086d7083d7080d707de707,
        0xae7077f7074f70720706f2706c370694706667063770609705db705ad7058070,
        0x55270525704f8704ca7049d704717044470417703eb703bf70392703667033b7,
        0x030f702e3702b87028c70261702367020b701e1701b67018b70161701377010d,
        0x700e3700b97008f700657003c700126ffe96ffc06ff976ff6e6ff456ff1d6fef,
        0x46fecc6fea46fe7c6fe546fe2c6fe046fddc6fdb56fd8d6fd666fd3f6fd186fc,
        0xf16fcca6fca36fc7d6fc566fc306fc096fbe36fbbd6fb976fb716fb4c6fb266f,
        0xb016fadb6fab66fa916fa6c6fa476fa226f9fd6f9d96f9b46f9906f96b6f9476,
        0xf9236f8ff6f8db6f8b76f8946f8706f84c6f8296f8066f7e36f7bf6f79c6f77a,
        0x6f7576f7346f7126f6ef6f6cd6f6aa6f6886f6666f6446f6226f6006f5df6f5b,
        0xd6f59b6f57a6f5596f5376f5166f4f56f4d46f4b36f4936f4726f4516f4316f4,
        0x106f3f06f3d06f3b06f3906f3706f3506f3306f3106f2f16f2d16f2b26f2926f,
        0x2736f2546f2356f2166f1f76f1d86f1b96f19b6f17c6f15e6f13f6f1216f1036,
        0xf0e56f0c76f0a96f08b6f06d6f04f6f0316f0146eff66efd96efbc6ef9e6ef81,
        0x6ef646ef476ef2a6ef0d6eef16eed46eeb76ee9b6ee7e6ee626ee466ee296ee0,
        0xd6edf16edd56edb96ed9e6ed826ed666ed4b6ed2f6ed146ecf86ecdd6ecc26ec,
        0xa76ec8b6ec706ec566ec3b6ec206ec056ebeb6ebd06ebb66eb9b6eb816eb676e,
        0xb4c6eb326eb186eafe6eae46eacb6eab16ea976ea7d6ea646ea4a6ea316ea186,
        0xe9fe6e9e56e9cc6e9b36e99a6e9816e9686e9506e9376e91e6e9066e8ed6e8d5,
        0x6e8bc6e8a46e88c6e8746e85c6e8436e82c6e8146e7fc6e7e46e7cc6e7b56e79,
        0xd6e7866e76e6e7576e7406e7286e7116e6fa6e6e36e6cc6e6b56e69e6e6876e6,
        0x716e65a6e6446e62d6e6176e6006e5ea6e5d46e5bd6e5a76e5916e57b6e5656e,
        0x54f6e5396e5246e50e6e4f86e4e36e4cd6e4b86e4a26e48d6e4786e4626e44d6,
        0xe4386e4236e40e6e3f96e3e46e3d06e3bb6e3a66e3926e37d6e3696e3546e340,
        0x6e32c6e3176e3036e2ef6e2db6e2c76e2b36e29f6e28b6e2776e2646e2506e23,
        0xc6e2296e2156e2026e1ef6e1db6e1c86e1b56e1a26e18f6e17c6e1696e1566e1,
        0x436e1306e11d6e10b6e0f86e0e56e0d36e0c16e0ae6e09c6e0896e0776e0656e,
        0x0536e0416e02f6e01d6e00b6dff96dfe76dfd66dfc46dfb26dfa16df8f6df7e6,
        0xdf6d6df5b6df4a6df396df276df166df056def46dee36ded26dec26deb16dea0,
        0x6de8f6de7f6de6e6de5e6de4d6de3d6de2c6de1c6de0c6ddfc6ddeb6dddb6ddc,
        0xb6ddbb6ddab6dd9c6dd8c6dd7c6dd6c6dd5d6dd4d6dd3d6dd2e6dd1e6dd0f6dd,
        0x006dcf06dce16dcd26dcc36dcb46dca56dc966dc876dc786dc696dc5a6dc4b6d,
        0xc3d6dc2e6dc206dc116dc036dbf46dbe66dbd86dbc96dbbb6dbad6db9f6db916,
        0xdb836db756db676db596db4b6db3e6db306db226db156db076dafa6daec6dadf,
        0x6dad16dac46dab76daaa6da9d6da906da836da766da696da5c6da4f6da426da3,
        0x56da296da1c6da106da036d9f76d9ea6d9de6d9d16d9c56d9b96d9ad6d9a16d9,
        0x956d9896d97d6d9716d9656d9596d94d6d9426d9366d92a6d91f6d9136d9086d,
        0x8fc6d8f16d8e66d8da6d8cf6d8c46d8b96d8ae6d8a36d8986d88d6d8826d8776,
        0xd86c6d8626d8576d84c6d8426d8376d82d6d8226d8186d80e6d8036d7f96d7ef,
        0x6d7e56d7db6d7d16d7c76d7bd6d7b36d7a96d79f6d7966d78c6d7826d7796d76,
        0xf6d7666d75c6d7536d74a6d7406d7376d72e6d7256d71c6d7136d70a6d7016d6,
        0xf86d6ef6d6e66d6de6d6d56d6cc6d6c46d6bb6d6b36d6aa6d6a26d69a6d6916d,
        0x6896d6816d6796d6716d6696d6616d6596d6516d6496d6416d63a6d6326d62a6,
        0xd6236d61b6d6146d60c6d6056d5fe6d5f66d5ef6d5e86d5e16d5da6d5d36d5cc,
        0x6d5c56d5be6d5b76d5b06d5aa6d5a36d59c6d5966d58f6d5896d5826d57c6d57,
        0x66d5706d5696d5636d55d6d5576d5516d54b6d5456d53f6d5396d5346d52e6d5,
        0x286d5236d51d6d5186d5126d50d6d5086d5026d4fd6d4f86d4f36d4ee6d4e96d,
        0x4e46d4df6d4da6d4d56d4d06d4cc6d4c76d4c26d4be6d4b96d4b56d4b06d4ac6,
        0xd4a86d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d4806d47c6d478,
        0x6d4756d4716d46e6d46a6d4676d4636d4606d45d6d45a6d4576d4536d4506d44,
        0xd6d44b6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4286d4256d4236d4216d4206d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cfee7cfa67cf197ce4a7cd3e7cbfe7ca8e7c8f67c73e7c56a7c3817c1897bf8,
        0x87bd7e7bb707b9617b7557b54b7b3477b1477af4e7ad5e7ab757a9937a7b97a5,
        0xe97a4217a2617a0a979efa79d5379bb479a1d7988e79706795867940d7929a79,
        0x12f78fca78e6b78d1278bc078a737892c787eb786af785787844678319781f17,
        0x80cd77fae77e9377d7d77c6b77b5c77a527794b77848777497764d7755577460,
        0x7736e7728077194770ac76fc676ee476e0476d2776c4d76b7576aa0769cd768f,
        0xd7682f767637669a765d37650e7644b7638b762cc76210761557609c75fe675f,
        0x3175e7e75dcc75d1d75c6f75bc375b1875a6f759c8759227587e757db7573a75,
        0x69a755fc7555f754c37542975390752f975262751cd75139750a77501574f857,
        0x4ef674e6874ddc74d5074cc674c3c74bb474b2c74aa674a217499c7491974897,
        0x74816747957471674697746197459d74521744a67442c743b27433a742c27424,
        0xb741d574160740ec740787400573f9373f2173eb173e4173dd273d6373cf573c,
        0x8873c1c73bb073b4573ada73a7073a077399f73937738cf73869738037379d73,
        0x738736d4736707360d735ab73549734e77348673426733c67336773308732aa7,
        0x324c731ef7319273136730da7307f7302472fca72f7072f1772ebe72e6572e0d,
        0x72db672d5f72d0872cb272c5c72c0772bb272b5e72b0a72ab672a6372a10729b,
        0xe7296c7291a728c97287872828727d87278872739726ea7269c7264d72600725,
        0xb27256572518724cc7248072434723e97239e7235372309722bf722757222c72,
        0x1e37219a721527210a720c27207b7203471fed71fa671f6071f1a71ed571e8f7,
        0x1e4a71e0671dc171d7d71d3971cf671cb271c6f71c2d71bea71ba871b6671b24,
        0x71ae371aa271a6171a20719e0719a07196071920718e1718a27186371824717e,
        0x6717a87176a7172d716ef716b27167571638715fc715c071584715487150c714,
        0xd1714967145b71420713e6713ac7137271338712fe712c57128c712537121a71,
        0x1e2711a9711717113971102710ca710937105c7102570fee70fb870f8170f4b7,
        0x0f1570edf70eaa70e7470e3f70e0a70dd570da170d6c70d3870d0470cd070c9c,
        0x70c6970c3570c0270bcf70b9c70b6970b3770b0570ad270aa070a6e70a3d70a0,
        0xb709da709a9709787094770916708e6708b5708857085570825707f5707c6707,
        0x96707677073870709706da706ab7067d7064f70620705f2705c4705977056970,
        0x53b7050e704e1704b4704877045a7042e70401703d5703a97037c70350703257,
        0x02f9702ce702a2702777024c70221701f6701cb701a1701767014c70122700f8,
        0x700ce700a47007a70051700276fffe6ffd56ffac6ff836ff5a6ff316ff096fee,
        0x06feb86fe906fe686fe406fe186fdf06fdc86fda16fd7a6fd526fd2b6fd046fc,
        0xdd6fcb76fc906fc696fc436fc1d6fbf66fbd06fbaa6fb846fb5f6fb396fb136f,
        0xaee6fac96faa36fa7e6fa596fa346fa0f6f9eb6f9c66f9a26f97d6f9596f9356,
        0xf9116f8ed6f8c96f8a56f8826f85e6f83b6f8176f7f46f7d16f7ae6f78b6f768,
        0x6f7456f7236f7006f6de6f6bb6f6996f6776f6556f6336f6116f5ef6f5ce6f5a,
        0xc6f58b6f5696f5486f5276f5066f4e56f4c46f4a36f4826f4626f4416f4216f4,
        0x006f3e06f3c06f3a06f3806f3606f3406f3206f3016f2e16f2c16f2a26f2836f,
        0x2646f2446f2256f2066f1e86f1c96f1aa6f18b6f16d6f14f6f1306f1126f0f46,
        0xf0d66f0b86f09a6f07c6f05e6f0406f0236f0056efe86efca6efad6ef906ef73,
        0x6ef566ef396ef1c6eeff6eee26eec66eea96ee8d6ee706ee546ee386ee1b6edf,
        0xf6ede36edc76edab6ed906ed746ed586ed3d6ed216ed066eceb6eccf6ecb46ec,
        0x996ec7e6ec636ec486ec2d6ec136ebf86ebdd6ebc36eba86eb8e6eb746eb596e,
        0xb3f6eb256eb0b6eaf16ead76eabe6eaa46ea8a6ea716ea576ea3e6ea246ea0b6,
        0xe9f26e9d96e9c06e9a76e98e6e9756e95c6e9436e92b6e9126e8f96e8e16e8c8,
        0x6e8b06e8986e8806e8686e84f6e8386e8206e8086e7f06e7d86e7c16e7a96e79,
        0x16e77a6e7636e74b6e7346e71d6e7066e6ef6e6d86e6c16e6aa6e6936e67c6e6,
        0x656e64f6e6386e6226e60b6e5f56e5df6e5c86e5b26e59c6e5866e5706e55a6e,
        0x5446e52e6e5196e5036e4ed6e4d86e4c26e4ad6e4986e4826e46d6e4586e4436,
        0xe42e6e4196e4046e3ef6e3da6e3c56e3b16e39c6e3876e3736e35e6e34a6e336,
        0x6e3216e30d6e2f96e2e56e2d16e2bd6e2a96e2956e2816e26e6e25a6e2466e23,
        0x36e21f6e20c6e1f86e1e56e1d26e1be6e1ab6e1986e1856e1726e15f6e14c6e1,
        0x396e1276e1146e1016e0ef6e0dc6e0ca6e0b76e0a56e0936e0806e06e6e05c6e,
        0x04a6e0386e0266e0146e0026dff06dfdf6dfcd6dfbb6dfaa6df986df876df756,
        0xdf646df536df416df306df1f6df0e6defd6deec6dedb6deca6deb96dea86de98,
        0x6de876de766de666de556de456de356de246de146de046ddf46dde36ddd36ddc,
        0x36ddb36dda36dd946dd846dd746dd646dd556dd456dd366dd266dd176dd076dc,
        0xf86dce96dcd96dcca6dcbb6dcac6dc9d6dc8e6dc7f6dc706dc626dc536dc446d,
        0xc366dc276dc186dc0a6dbfb6dbed6dbdf6dbd06dbc26dbb46dba66db986db8a6,
        0xdb7c6db6e6db606db526db446db376db296db1b6db0e6db006daf36dae56dad8,
        0x6dacb6dabe6dab06daa36da966da896da7c6da6f6da626da556da496da3c6da2,
        0xf6da226da166da096d9fd6d9f06d9e46d9d86d9cb6d9bf6d9b36d9a76d99b6d9,
        0x8f6d9836d9776d96b6d95f6d9536d9476d93c6d9306d9246d9196d90d6d9026d,
        0x8f76d8eb6d8e06d8d56d8ca6d8be6d8b36d8a86d89d6d8926d8876d87d6d8726,
        0xd8676d85c6d8526d8476d83d6d8326d8286d81d6d8136d8096d7fe6d7f46d7ea,
        0x6d7e06d7d66d7cc6d7c26d7b86d7ae6d7a46d79b6d7916d7876d77e6d7746d76,
        0xb6d7616d7586d74e6d7456d73c6d7336d72a6d7206d7176d70e6d7056d6fd6d6,
        0xf46d6eb6d6e26d6d96d6d16d6c86d6c06d6b76d6af6d6a66d69e6d6966d68d6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6456d63e6d6366d62e6d6276,
        0xd61f6d6186d6106d6096d6016d5fa6d5f36d5ec6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5bb6d5b46d5ad6d5a66d5a06d5996d5936d58c6d5866d57f6d5796d57,
        0x36d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5376d5316d52b6d5,
        0x266d5206d51a6d5156d5106d50a6d5056d5006d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d36d4ce6d4c96d4c56d4c06d4bb6d4b76d4b36d4ae6d4aa6,
        0xd4a66d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4446d4416d43e6d43c6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 212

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
        checkHeight grid (reachTick 149 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 212 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 212 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 212 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 212 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 212 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 212 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 212 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 212 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 212 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P212
