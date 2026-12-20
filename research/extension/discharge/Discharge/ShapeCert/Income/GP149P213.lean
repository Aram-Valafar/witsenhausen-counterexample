import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3d77d35d7d2967d1887d0397ceba7cd057cb2e7c9397c72c7c50e7c2e,
        0x77c0b97be877bc547ba277b7fd7b5db7b3bf7b1aa7afa07ad9f7aba77a9b87a7,
        0xd37a5f97a4277a25f7a0a079eea79d3d79b9a799fd7986b796de7955b793df79,
        0x269790fc78f9478e3378cd978b8578a37788ef787ac786707853878405782d77,
        0x81af7808b77f6b77e5077d3a77c2777b1877a0e7790777805777057760a77511,
        0x7741c7732b7723c771517706976f8476ea176dc276ce576c0b76b3376a5e7698,
        0xc768bc767ee767237665a76593764cf7640c7634c7628e761d1761177605f75f,
        0xa875ef475e4175d9075ce175c3375b8775add75a347598d758e875844757a275,
        0x70175661755c3755267548b753f175359752c17522b75196751037507174fe07,
        0x4f5074ec174e3374da774d1c74c9174c0874b8074af974a73749ee7496a748e7,
        0x74865747e474764746e474666745e97456c744f174476743fc743837430b7429,
        0x37421d741a774132740be7404a73fd773f6573ef473e8473e1473da573d3773c,
        0xc973c5c73bf073b8473b1973aaf73a45739dd739747390c738a57383f737d973,
        0x7747370f736ab73647735e47358273520734bf7345e733fe7339e7333f732e17,
        0x328373225731c87316b7310f730b47305972ffe72fa472f4a72ef172e9872e40,
        0x72de872d9172d3a72ce472c8e72c3872be372b8e72b3a72ae672a9372a40729e,
        0xd7299b72949728f8728a77285672806727b67276672717726c87267a7262c725,
        0xde7259172544724f7724ab7245f72414723c97237e72333722e97229f7225672,
        0x20c721c47217b72133720eb720a37205c7201571fce71f8871f4271efc71eb67,
        0x1e7171e2c71de871da371d5f71d1c71cd871c9571c5271c0f71bcd71b8b71b49,
        0x71b0771ac671a8571a4471a04719c4719847194471904718c571886718477180,
        0x9717cb7178d7174f71711716d4716977165a7161d715e1715a5715697152d714,
        0xf2714b77147c7144171406713cc71392713587131e712e5712ab712727123971,
        0x201711c8711907115871120710e9710b17107a710437100c70fd570f9f70f697,
        0x0f3370efd70ec770e9270e5c70e2770df270dbd70d8970d5570d2070cec70cb8,
        0x70c8570c5170c1e70beb70bb870b8570b5270b2070aee70abc70a8a70a5870a2,
        0x6709f5709c470992709617093170900708d07089f7086f7083f7080f707e0707,
        0xb0707817075170722706f3706c57069670668706397060b705dd705af7058270,
        0x55470527704f9704cc7049f704727044670419703ed703c070394703687033c7,
        0x0311702e5702ba7028e70263702387020d701e2701b87018d70163701387010e,
        0x700e4700ba70091700677003d700146ffeb6ffc26ff996ff706ff476ff1e6fef,
        0x66fecd6fea56fe7d6fe556fe2d6fe056fdde6fdb66fd8f6fd676fd406fd196fc,
        0xf26fccb6fca56fc7e6fc576fc316fc0b6fbe56fbbe6fb996fb736fb4d6fb276f,
        0xb026fadc6fab76fa926fa6d6fa486fa236f9fe6f9da6f9b56f9916f96c6f9486,
        0xf9246f9006f8dc6f8b86f8956f8716f84e6f82a6f8076f7e46f7c16f79e6f77b,
        0x6f7586f7356f7136f6f06f6ce6f6ab6f6896f6676f6456f6236f6016f5e06f5b,
        0xe6f59c6f57b6f55a6f5386f5176f4f66f4d56f4b46f4946f4736f4526f4326f4,
        0x116f3f16f3d16f3b16f3916f3716f3516f3316f3116f2f26f2d26f2b36f2936f,
        0x2746f2556f2366f2176f1f86f1d96f1ba6f19c6f17d6f15f6f1406f1226f1046,
        0xf0e56f0c76f0a96f08b6f06e6f0506f0326f0156eff76efda6efbc6ef9f6ef82,
        0x6ef656ef486ef2b6ef0e6eef16eed56eeb86ee9c6ee7f6ee636ee466ee2a6ee0,
        0xe6edf26edd66edba6ed9e6ed836ed676ed4b6ed306ed146ecf96ecde6ecc26ec,
        0xa76ec8c6ec716ec566ec3b6ec216ec066ebeb6ebd16ebb66eb9c6eb816eb676e,
        0xb4d6eb336eb196eaff6eae56eacb6eab16ea986ea7e6ea646ea4b6ea326ea186,
        0xe9ff6e9e66e9cd6e9b46e99b6e9826e9696e9506e9376e91f6e9066e8ee6e8d5,
        0x6e8bd6e8a56e88c6e8746e85c6e8446e82c6e8146e7fc6e7e56e7cd6e7b56e79,
        0xe6e7866e76f6e7576e7406e7296e7126e6fb6e6e36e6cc6e6b66e69f6e6886e6,
        0x716e65b6e6446e62d6e6176e6016e5ea6e5d46e5be6e5a86e5926e57b6e5666e,
        0x5506e53a6e5246e50e6e4f96e4e36e4ce6e4b86e4a36e48d6e4786e4636e44e6,
        0xe4396e4246e40f6e3fa6e3e56e3d06e3bb6e3a76e3926e37d6e3696e3556e340,
        0x6e32c6e3186e3036e2ef6e2db6e2c76e2b36e29f6e28c6e2786e2646e2506e23,
        0xd6e2296e2166e2026e1ef6e1dc6e1c86e1b56e1a26e18f6e17c6e1696e1566e1,
        0x436e1306e11e6e10b6e0f86e0e66e0d36e0c16e0ae6e09c6e08a6e0786e0656e,
        0x0536e0416e02f6e01d6e00b6dff96dfe86dfd66dfc46dfb36dfa16df906df7e6,
        0xdf6d6df5b6df4a6df396df286df176df066def56dee46ded36dec26deb16dea0,
        0x6de906de7f6de6e6de5e6de4d6de3d6de2d6de1c6de0c6ddfc6ddec6dddc6ddc,
        0xc6ddbc6ddac6dd9c6dd8c6dd7c6dd6c6dd5d6dd4d6dd3e6dd2e6dd1f6dd0f6dd,
        0x006dcf16dce16dcd26dcc36dcb46dca56dc966dc876dc786dc696dc5a6dc4c6d,
        0xc3d6dc2e6dc206dc116dc036dbf46dbe66dbd86dbc96dbbb6dbad6db9f6db916,
        0xdb836db756db676db596db4b6db3e6db306db226db156db076dafa6daec6dadf,
        0x6dad26dac46dab76daaa6da9d6da906da836da766da696da5c6da4f6da426da3,
        0x66da296da1c6da106da036d9f76d9ea6d9de6d9d26d9c56d9b96d9ad6d9a16d9,
        0x956d9896d97d6d9716d9656d9596d94d6d9426d9366d92a6d91f6d9136d9086d,
        0x8fc6d8f16d8e66d8da6d8cf6d8c46d8b96d8ae6d8a36d8986d88d6d8826d8776,
        0xd86c6d8626d8576d84c6d8426d8376d82d6d8226d8186d80e6d8046d7f96d7ef,
        0x6d7e56d7db6d7d16d7c76d7bd6d7b36d7a96d7a06d7966d78c6d7836d7796d76,
        0xf6d7666d75d6d7536d74a6d7416d7376d72e6d7256d71c6d7136d70a6d7016d6,
        0xf86d6ef6d6e76d6de6d6d56d6cd6d6c46d6bb6d6b36d6ab6d6a26d69a6d6926d,
        0x6896d6816d6796d6716d6696d6616d6596d6516d6496d6416d63a6d6326d62a6,
        0xd6236d61b6d6146d60c6d6056d5fe6d5f66d5ef6d5e86d5e16d5da6d5d36d5cc,
        0x6d5c56d5be6d5b76d5b06d5aa6d5a36d59c6d5966d58f6d5896d5836d57c6d57,
        0x66d5706d5696d5636d55d6d5576d5516d54b6d5456d53f6d53a6d5346d52e6d5,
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
        0x7d3eb7d39a7d2f97d20e7d0df7cf777cddc7cc167ca307c82e7c6187c3f57c1c,
        0xb7bf9b7bd697bb397b90d7b6e77b4c87b2b07b0a17ae9b7ac9f7aaac7a8c27a6,
        0xe37a50d7a3407a17c79fc279e1179c6979ac979932797a27961a7949a7932279,
        0x1b07904678ee278d8478c2d78add789927884c7870d785d27849d7836d782427,
        0x811b77ffa77edd77dc477caf77b9f77a927798a7788577784776877758d77496,
        0x773a3772b3771c6770dc76ff576f1276e3176d5376c7776b9e76ac8769f47692,
        0x37685476788766be765f6765307646d763ab762ec7622f76174760ba7600375f,
        0x4e75e9a75de875d3875c8975bdd75b3275a88759e07593a75895757f27575175,
        0x6b07561275574754d87543e753a57530d75276751e17514c750ba7502874f977,
        0x4f0874e7a74ded74d6174cd674c4d74bc474b3c74ab674a30749ac74928748a6,
        0x74824747a474724746a574627745aa7452e744b374439743bf74347742cf7425,
        0x8741e27416c740f8740847401173f9e73f2d73ebc73e4c73ddc73d6e73d0073c,
        0x9273c2673bba73b4f73ae473a7a73a11739a873940738d9738727380c737a673,
        0x741736dd7367973616735b373551734ef7348e7342e733ce7336f73310732b17,
        0x3254731f6731997313d730e1730867302b72fd172f7772f1e72ec572e6c72e14,
        0x72dbd72d6672d0f72cb972c6372c0e72bb972b6472b1072abc72a6972a16729c,
        0x47297272920728cf7287e7282e727de7278e7273f726f0726a17265372605725,
        0xb87256a7251e724d17248572439723ee723a3723587230e722c47227a7223172,
        0x1e87219f721577210f720c77207f7203871ff171fab71f6571f1f71ed971e947,
        0x1e4f71e0a71dc571d8171d3d71cfa71cb671c7371c3171bee71bac71b6a71b28,
        0x71ae771aa671a6571a24719e4719a37196471924718e5718a57186771828717e,
        0xa717ab7176e71730716f2716b5716787163c715ff715c3715877154b71510714,
        0xd4714997145e71424713e9713af713757133b71301712c87128f712567121d71,
        0x1e5711ac711747113c71104710cd710967105e7102770ff170fba70f8470f4e7,
        0x0f1870ee270eac70e7770e4270e0d70dd870da370d6f70d3a70d0670cd270c9f,
        0x70c6b70c3870c0470bd170b9e70b6c70b3970b0770ad570aa370a7170a3f70a0,
        0xd709dc709ab7097a7094970918708e8708b7708877085770827707f7707c8707,
        0x98707697073a7070b706dc706ad7067f7065070622705f4705c6705987056b70,
        0x53d70510704e3704b6704897045c7042f70403703d6703aa7037e70352703267,
        0x02fb702cf702a4702797024d70222701f8701cd701a2701787014d70123700f9,
        0x700cf700a57007c70052700296ffff6ffd66ffad6ff846ff5b6ff336ff0a6fee,
        0x26feb96fe916fe696fe416fe196fdf16fdca6fda26fd7b6fd546fd2d6fd066fc,
        0xdf6fcb86fc916fc6b6fc446fc1e6fbf86fbd16fbab6fb866fb606fb3a6fb156f,
        0xaef6faca6faa56fa7f6fa5a6fa366fa116f9ec6f9c76f9a36f97f6f95a6f9366,
        0xf9126f8ee6f8ca6f8a66f8836f85f6f83c6f8196f7f56f7d26f7af6f78c6f769,
        0x6f7476f7246f7016f6df6f6bd6f69a6f6786f6566f6346f6126f5f06f5cf6f5a,
        0xd6f58c6f56a6f5496f5286f5076f4e66f4c56f4a46f4836f4636f4426f4226f4,
        0x016f3e16f3c16f3a16f3816f3616f3416f3216f3016f2e26f2c26f2a36f2846f,
        0x2646f2456f2266f2076f1e86f1ca6f1ab6f18c6f16e6f14f6f1316f1136f0f46,
        0xf0d66f0b86f09a6f07d6f05f6f0416f0236f0066efe86efcb6efae6ef916ef73,
        0x6ef566ef396ef1d6ef006eee36eec66eeaa6ee8d6ee716ee556ee386ee1c6ee0,
        0x06ede46edc86edac6ed906ed756ed596ed3d6ed226ed076eceb6ecd06ecb56ec,
        0x9a6ec7f6ec646ec496ec2e6ec136ebf96ebde6ebc36eba96eb8f6eb746eb5a6e,
        0xb406eb266eb0c6eaf26ead86eabe6eaa56ea8b6ea716ea586ea3e6ea256ea0c6,
        0xe9f26e9d96e9c06e9a76e98e6e9756e95c6e9446e92b6e9126e8fa6e8e16e8c9,
        0x6e8b16e8986e8806e8686e8506e8386e8206e8086e7f06e7d96e7c16e7a96e79,
        0x26e77a6e7636e74c6e7346e71d6e7066e6ef6e6d86e6c16e6aa6e6936e67d6e6,
        0x666e64f6e6396e6226e60c6e5f56e5df6e5c96e5b36e59d6e5866e5716e55b6e,
        0x5456e52f6e5196e5036e4ee6e4d86e4c36e4ad6e4986e4836e46d6e4586e4436,
        0xe42e6e4196e4046e3ef6e3da6e3c66e3b16e39c6e3886e3736e35f6e34a6e336,
        0x6e3226e30e6e2f96e2e56e2d16e2bd6e2a96e2956e2826e26e6e25a6e2476e23,
        0x36e21f6e20c6e1f96e1e56e1d26e1bf6e1ac6e1986e1856e1726e15f6e14d6e1,
        0x3a6e1276e1146e1026e0ef6e0dd6e0ca6e0b86e0a56e0936e0816e06e6e05c6e,
        0x04a6e0386e0266e0146e0026dff16dfdf6dfcd6dfbb6dfaa6df986df876df756,
        0xdf646df536df426df306df1f6df0e6defd6deec6dedb6deca6deb96dea96de98,
        0x6de876de776de666de566de456de356de246de146de046ddf46dde46ddd46ddc,
        0x46ddb46dda46dd946dd846dd746dd656dd556dd456dd366dd266dd176dd076dc,
        0xf86dce96dcda6dccb6dcbb6dcac6dc9d6dc8e6dc7f6dc716dc626dc536dc446d,
        0xc366dc276dc196dc0a6dbfc6dbed6dbdf6dbd16dbc26dbb46dba66db986db8a6,
        0xdb7c6db6e6db606db526db456db376db296db1c6db0e6db016daf36dae66dad8,
        0x6dacb6dabe6dab06daa36da966da896da7c6da6f6da626da556da496da3c6da2,
        0xf6da236da166da096d9fd6d9f06d9e46d9d86d9cb6d9bf6d9b36d9a76d99b6d9,
        0x8f6d9836d9776d96b6d95f6d9536d9476d93c6d9306d9256d9196d90e6d9026d,
        0x8f76d8eb6d8e06d8d56d8ca6d8be6d8b36d8a86d89d6d8926d8876d87d6d8726,
        0xd8676d85c6d8526d8476d83d6d8326d8286d81d6d8136d8096d7fe6d7f46d7ea,
        0x6d7e06d7d66d7cc6d7c26d7b86d7ae6d7a46d79b6d7916d7876d77e6d7746d76,
        0xb6d7616d7586d74e6d7456d73c6d7336d72a6d7206d7176d70e6d7056d6fd6d6,
        0xf46d6eb6d6e26d6d96d6d16d6c86d6c06d6b76d6af6d6a66d69e6d6966d68d6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6456d63e6d6366d62e6d6276,
        0xd61f6d6186d6106d6096d6016d5fa6d5f36d5ec6d5e56d5dd6d5d66d5cf6d5c8,
        0x6d5c26d5bb6d5b46d5ad6d5a66d5a06d5996d5936d58c6d5866d57f6d5796d57,
        0x36d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5376d5316d52b6d5,
        0x266d5206d51b6d5156d5106d50a6d5056d5006d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d36d4ce6d4c96d4c56d4c06d4bb6d4b76d4b36d4ae6d4aa6,
        0xd4a66d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4446d4416d43e6d43c6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4276d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 213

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
        checkHeight grid (reachTick 149 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 213 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 213 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 213 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 213 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 213 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 213 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 213 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 213 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 213 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P213
