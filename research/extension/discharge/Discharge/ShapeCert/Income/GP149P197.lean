import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793fb793eb793d1793ac7937d7934579302792b679261792037919c7912,
        0xe790b77903978fb378f2778e9478dfc78d5e78cba78c1278b6678ab578a00789,
        0x487888d787cf7870f7864b78586784c0783f87832e7826478197780cb77fff77,
        0xf3177e6477d9677cc877bfa77b2e77a6077994778c8777fd77732776687759e7,
        0x74d67740e7734877282771be770fa7703876f7776eb776df876d3a76c7d76bc2,
        0x76b0876a4f76997768e07682b76777766c47661376562764b37640576359762a,
        0xd762037615a760b27600c75f6775ec275e1f75d7d75cdd75c3d75b9f75b0275a,
        0x66759cb7593175898758007576a756d475640755ac7551a75488753f87536875,
        0x2da7524d751c075135750aa7502174f9874f1074e8974e0474d7f74cfa74c777,
        0x4bf574b7374af374a73749f474976748f87487c74800747857470b7469174619,
        0x745a17452a744b37443d743c874354742e17426e741fc7418a74119740a97403,
        0xa73fcb73f5d73eef73e8373e1673dab73d4073cd573c6c73c0373b9a73b3273a,
        0xcb73a64739fe7399873933738ce7386a73807737a473742736e07367e7361e73,
        0x5bd7355d734fe7349f73441733e37338673329732cd7327173216731bb731607,
        0x3106730ad7305372ffb72fa372f4b72ef372e9c72e4672df072d9a72d4572cf0,
        0x72c9c72c4872bf472ba172b4e72afb72aa972a5872a06729b57296572915728c,
        0x57287572826727d8727897273b726ee726a07265372607725ba7256e72523724,
        0xd87248d72442723f8723ae723647231b722d27228972241721f8721b17216972,
        0x122720db720947204e7200871fc271f7d71f3871ef371eae71e6a71e2671de27,
        0x1d9f71d5c71d1971cd671c9471c5271c1071bce71b8d71b4c71b0b71aca71a8a,
        0x71a4a71a0a719cb7198b7194c7190d718cf718907185271814717d7717997175,
        0xc7171f716e3716a67166a7162e715f2715b67157b7154071505714ca71490714,
        0x557141b713e1713a87136e71335712fc712c37128a712527121a711e2711aa71,
        0x1727113b71104710cd710967105f7102970ff270fbc70f8670f5170f1b70ee67,
        0x0eb170e7c70e4770e1270dde70daa70d7570d4270d0e70cda70ca770c7470c41,
        0x70c0e70bdb70ba970b7670b4470b1270ae070aae70a7d70a4b70a1a709e9709b,
        0x8709887095770927708f6708c670896708677083770807707d8707a97077a707,
        0x4b7071c706ee706bf70691706637063570607705d9705ac7057e705517052470,
        0x4f7704ca7049e704717044570418703ec703c070394703697033d70311702e67,
        0x02bb70290702657023a7020f701e5701ba70190701667013c70112700e8700bf,
        0x700957006c70042700196fff06ffc76ff9e6ff766ff4d6ff256fefd6fed46fea,
        0xc6fe846fe5c6fe356fe0d6fde66fdbe6fd976fd706fd496fd226fcfb6fcd56fc,
        0xae6fc886fc616fc3b6fc156fbef6fbc96fba36fb7e6fb586fb326fb0d6fae86f,
        0xac36fa9e6fa796fa546fa2f6fa0b6f9e66f9c26f99e6f9796f9556f9316f90d6,
        0xf8ea6f8c66f8a26f87f6f85c6f8386f8156f7f26f7cf6f7ac6f7896f7676f744,
        0x6f7226f6ff6f6dd6f6bb6f6996f6776f6556f6336f6116f5f06f5ce6f5ad6f58,
        0xb6f56a6f5496f5286f5076f4e66f4c56f4a56f4846f4636f4436f4236f4026f3,
        0xe26f3c26f3a26f3826f3636f3436f3236f3046f2e46f2c56f2a66f2876f2676f,
        0x2486f2296f20b6f1ec6f1cd6f1af6f1906f1726f1536f1356f1176f0f96f0db6,
        0xf0bd6f09f6f0816f0646f0466f0286f00b6efee6efd06efb36ef966ef796ef5c,
        0x6ef3f6ef226ef066eee96eecd6eeb06ee946ee776ee5b6ee3f6ee236ee076ede,
        0xb6edcf6edb36ed986ed7c6ed606ed456ed296ed0e6ecf36ecd86ecbd6eca26ec,
        0x876ec6c6ec516ec366ec1b6ec016ebe66ebcc6ebb16eb976eb7d6eb636eb496e,
        0xb2f6eb156eafb6eae16eac76eaae6ea946ea7b6ea616ea486ea2e6ea156e9fc6,
        0xe9e36e9ca6e9b16e9986e97f6e9666e94e6e9356e91d6e9046e8ec6e8d36e8bb,
        0x6e8a36e88b6e8736e85b6e8436e82b6e8136e7fb6e7e36e7cc6e7b46e79d6e78,
        0x56e76e6e7576e73f6e7286e7116e6fa6e6e36e6cc6e6b56e69f6e6886e6716e6,
        0x5b6e6446e62e6e6176e6016e5eb6e5d56e5be6e5a86e5926e57c6e5666e5516e,
        0x53b6e5256e50f6e4fa6e4e46e4cf6e4b96e4a46e48f6e47a6e4646e44f6e43a6,
        0xe4256e4106e3fc6e3e76e3d26e3bd6e3a96e3946e3806e36b6e3576e3436e32e,
        0x6e31a6e3066e2f26e2de6e2ca6e2b66e2a26e28e6e27b6e2676e2536e2406e22,
        0xc6e2196e2056e1f26e1df6e1cc6e1b96e1a56e1926e17f6e16c6e15a6e1476e1,
        0x346e1216e10f6e0fc6e0ea6e0d76e0c56e0b26e0a06e08e6e07c6e0696e0576e,
        0x0456e0336e0216e0106dffe6dfec6dfda6dfc96dfb76dfa66df946df836df716,
        0xdf606df4f6df3e6df2c6df1b6df0a6def96dee86ded76dec76deb66dea56de95,
        0x6de846de736de636de526de426de326de216de116de016ddf16dde16ddd16ddc,
        0x16ddb16dda16dd916dd816dd726dd626dd536dd436dd346dd246dd156dd056dc,
        0xf66dce76dcd86dcc96dcb96dcaa6dc9b6dc8d6dc7e6dc6f6dc606dc516dc436d,
        0xc346dc266dc176dc096dbfa6dbec6dbde6dbcf6dbc16dbb36dba56db976db896,
        0xdb7b6db6d6db5f6db516db446db366db286db1b6db0d6db006daf26dae56dad8,
        0x6daca6dabd6dab06daa36da966da896da7c6da6f6da626da556da486da3c6da2,
        0xf6da226da166da096d9fd6d9f06d9e46d9d86d9cb6d9bf6d9b36d9a76d99b6d9,
        0x8f6d9836d9776d96b6d95f6d9546d9486d93c6d9316d9256d9196d90e6d9036d,
        0x8f76d8ec6d8e16d8d56d8ca6d8bf6d8b46d8a96d89e6d8936d8886d87d6d8736,
        0xd8686d85d6d8536d8486d83e6d8336d8296d81e6d8146d80a6d7ff6d7f56d7eb,
        0x6d7e16d7d76d7cd6d7c36d7b96d7af6d7a66d79c6d7926d7896d77f6d7756d76,
        0xc6d7636d7596d7506d7476d73d6d7346d72b6d7226d7196d7106d7076d6fe6d6,
        0xf56d6ec6d6e46d6db6d6d26d6ca6d6c16d6b96d6b06d6a86d69f6d6976d68f6d,
        0x6876d67f6d6776d66e6d6666d65f6d6576d64f6d6476d63f6d6386d6306d6286,
        0xd6216d6196d6126d60a6d6036d5fc6d5f56d5ed6d5e66d5df6d5d86d5d16d5ca,
        0x6d5c36d5bc6d5b66d5af6d5a86d5a16d59b6d5946d58e6d5876d5816d57b6d57,
        0x46d56e6d5686d5626d55c6d5566d5506d54a6d5446d53e6d5386d5336d52d6d5,
        0x276d5226d51c6d5176d5116d50c6d5076d5016d4fc6d4f76d4f26d4ed6d4e86d,
        0x4e36d4de6d4d96d4d46d4cf6d4cb6d4c66d4c26d4bd6d4b86d4b46d4b06d4ab6,
        0xd4a76d4a36d49f6d49a6d4966d4926d48e6d48b6d4876d4836d47f6d47b6d478,
        0x6d4746d4716d46d6d46a6d4666d4636d4606d45c6d4596d4566d4536d4506d44,
        0xd6d44a6d4476d4456d4426d43f6d43d6d43a6d4376d4356d4336d4306d42e6d4,
        0x2c6d42a6d4276d4256d4236d4216d41f6d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40a6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fd793f3793de793be793947936179323792dc7928c79232791d079165790f,
        0x27907878ff678f6d78edd78e4878dad78d0c78c6678bbc78b0d78a5a789a4788,
        0xea7882e7876e786ac785e8785227845b78392782c8781fd781317806477f9777,
        0xeca77dfc77d2e77c6177b9377ac6779fa7792d7786277796776cc776027753a7,
        0x7472773ab772e5772207715c7709976fd776f1676e5776d9876cdb76c1f76b64,
        0x76aab769f27693b76885767d17671d7666b765ba7650a7645c763af763037625,
        0x8761ae761067605f75fb975f1475e7175dce75d2d75c8d75bee75b5075ab375a,
        0x187597d758e47584c757b57571e75689755f575563754d175440753b07532175,
        0x293752067517a750ef7506574fdc74f5474ecd74e4674dc174d3c74cb974c367,
        0x4bb474b3374ab274a33749b474937748ba7483e747c274748746ce74655745dc,
        0x74565744ee74478744037438e7431a742a774235741c374152740e1740717400,
        0x273f9473f2673eb973e4c73de073d7573d0a73ca073c3773bce73b6673afe73a,
        0x9773a31739cb73965739007389c73838737d57377373710736af7364e735ed73,
        0x58d7352e734cf7347073412733b573357732fb7329f73243731e87318d731337,
        0x30d9730807302772fcf72f7772f1f72ec872e7172e1b72dc572d6f72d1a72cc6,
        0x72c7172c1e72bca72b7772b2572ad272a8072a2f729de7298d7293d728ed7289,
        0xd7284e727ff727b07276272714726c77267a7262d725e07259472549724fd724,
        0xb2724677241d723d3723897233f722f6722ad722657221c721d47218d7214572,
        0x0fe720b8720717202b71fe571fa071f5a71f1571ed171e8c71e4871e0471dc17,
        0x1d7d71d3a71cf771cb571c7371c3171bef71bae71b6c71b2b71aeb71aaa71a6a,
        0x71a2a719ea719ab7196c7192d718ee718b07187171833717f6717b87177b7173,
        0xe71701716c4716887164c71610715d4715997155d71522714e7714ad71472714,
        0x38713fe713c57138b7135271318712e0712a77126e71236711fe711c67118e71,
        0x1577111f710e8710b17107a710447100d70fd770fa170f6b70f3670f0070ecb7,
        0x0e9670e6170e2c70df870dc470d8f70d5b70d2870cf470cc170c8d70c5a70c27,
        0x70bf470bc270b8f70b5d70b2b70af970ac770a9670a6470a3370a02709d1709a,
        0x07096f7093f7090e708de708ae7087e7084f7081f707f0707c17079170762707,
        0x3470705706d7706a87067a7064c7061e705f0705c370595705687053b7050e70,
        0x4e1704b4704877045b7042e70402703d6703aa7037e7035370327702fc702d07,
        0x02a57027a7024f70225701fa701d0701a57017b7015170127700fd700d3700aa,
        0x70080700577002e700056ffdc6ffb36ff8a6ff616ff396ff116fee86fec06fe9,
        0x86fe706fe496fe216fdf96fdd26fdab6fd836fd5c6fd356fd0f6fce86fcc16fc,
        0x9b6fc746fc4e6fc286fc026fbdc6fbb66fb906fb6b6fb456fb206fafb6fad56f,
        0xab06fa8b6fa666fa426fa1d6f9f86f9d46f9b06f98b6f9676f9436f91f6f8fb6,
        0xf8d86f8b46f8916f86d6f84a6f8276f8046f7e16f7be6f79b6f7786f7556f733,
        0x6f7106f6ee6f6cc6f6aa6f6886f6666f6446f6226f6006f5df6f5bd6f59c6f57,
        0xb6f55a6f5386f5176f4f66f4d66f4b56f4946f4746f4536f4336f4136f3f26f3,
        0xd26f3b26f3926f3736f3536f3336f3146f2f46f2d56f2b56f2966f2776f2586f,
        0x2396f21a6f1fb6f1dd6f1be6f19f6f1816f1626f1446f1266f1086f0ea6f0cc6,
        0xf0ae6f0906f0726f0556f0376f01a6effc6efdf6efc26efa56ef886ef6b6ef4e,
        0x6ef316ef146eef76eedb6eebe6eea26ee866ee696ee4d6ee316ee156edf96edd,
        0xd6edc16eda56ed8a6ed6e6ed536ed376ed1c6ed006ece56ecca6ecaf6ec946ec,
        0x796ec5e6ec436ec296ec0e6ebf46ebd96ebbf6eba46eb8a6eb706eb566eb3c6e,
        0xb226eb086eaee6ead46eaba6eaa16ea876ea6e6ea546ea3b6ea226ea096e9ef6,
        0xe9d66e9bd6e9a46e98c6e9736e95a6e9416e9296e9106e8f86e8df6e8c76e8af,
        0x6e8976e87f6e8676e84f6e8376e81f6e8076e7ef6e7d86e7c06e7a86e7916e77,
        0xa6e7626e74b6e7346e71d6e7066e6ef6e6d86e6c16e6aa6e6936e67d6e6666e6,
        0x4f6e6396e6236e60c6e5f66e5e06e5c96e5b36e59d6e5876e5716e55b6e5466e,
        0x5306e51a6e5056e4ef6e4da6e4c46e4af6e4996e4846e46f6e45a6e4456e4306,
        0xe41b6e4066e3f16e3dc6e3c86e3b36e39e6e38a6e3766e3616e34d6e3386e324,
        0x6e3106e2fc6e2e86e2d46e2c06e2ac6e2986e2856e2716e25d6e24a6e2366e22,
        0x36e20f6e1fc6e1e96e1d56e1c26e1af6e19c6e1896e1766e1636e1506e13d6e1,
        0x2b6e1186e1056e0f36e0e06e0ce6e0bb6e0a96e0976e0856e0736e0606e04e6e,
        0x03c6e02a6e0196e0076dff56dfe36dfd26dfc06dfae6df9d6df8b6df7a6df696,
        0xdf576df466df356df246df136df026def16dee06decf6debe6deae6de9d6de8c,
        0x6de7c6de6b6de5b6de4a6de3a6de2a6de196de096ddf96dde96ddd96ddc96ddb,
        0x96dda96dd996dd896dd7a6dd6a6dd5a6dd4b6dd3b6dd2c6dd1c6dd0d6dcfe6dc,
        0xee6dcdf6dcd06dcc16dcb26dca36dc946dc856dc766dc686dc596dc4a6dc3b6d,
        0xc2d6dc1e6dc106dc016dbf36dbe56dbd66dbc86dbba6dbac6db9e6db906db826,
        0xdb746db666db586db4b6db3d6db2f6db226db146db076daf96daec6dade6dad1,
        0x6dac46dab76daa96da9c6da8f6da826da756da686da5c6da4f6da426da356da2,
        0x96da1c6da106da036d9f76d9ea6d9de6d9d26d9c56d9b96d9ad6d9a16d9956d9,
        0x896d97d6d9716d9656d9596d94e6d9426d9366d92b6d91f6d9146d9086d8fd6d,
        0x8f26d8e66d8db6d8d06d8c56d8ba6d8af6d8a46d8996d88e6d8836d8786d86d6,
        0xd8636d8586d84d6d8436d8386d82e6d8236d8196d80f6d8056d7fa6d7f06d7e6,
        0x6d7dc6d7d26d7c86d7be6d7b46d7aa6d7a16d7976d78d6d7846d77a6d7716d76,
        0x76d75e6d7546d74b6d7426d7396d7306d7266d71d6d7146d70b6d7026d6fa6d6,
        0xf16d6e86d6df6d6d76d6ce6d6c56d6bd6d6b46d6ac6d6a46d69b6d6936d68b6d,
        0x6836d67b6d6726d66a6d6626d65b6d6536d64b6d6436d63b6d6346d62c6d6256,
        0xd61d6d6166d60e6d6076d5ff6d5f86d5f16d5ea6d5e36d5dc6d5d56d5ce6d5c7,
        0x6d5c06d5b96d5b26d5ab6d5a56d59e6d5986d5916d58b6d5846d57e6d5786d57,
        0x16d56b6d5656d55f6d5596d5536d54d6d5476d5416d53b6d5356d5306d52a6d5,
        0x246d51f6d5196d5146d50f6d5096d5046d4ff6d4fa6d4f46d4ef6d4ea6d4e56d,
        0x4e06d4db6d4d76d4d26d4cd6d4c86d4c46d4bf6d4bb6d4b66d4b26d4ad6d4a96,
        0xd4a56d4a16d49d6d4986d4946d4906d48c6d4896d4856d4816d47d6d47a6d476,
        0x6d4726d46f6d46b6d4686d4656d4616d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4316d42f6d42d6d4,
        0x2b6d4286d4266d4246d4226d4206d41e6d41d6d41b6d4196d4176d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 197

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
        checkHeight grid (reachTick 149 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 197 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 197 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 197 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 197 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 197 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P197
