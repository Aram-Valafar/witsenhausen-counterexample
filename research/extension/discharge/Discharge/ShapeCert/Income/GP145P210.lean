import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7d77c75e7c6987c58a7c43d7c2be7c10a7bf347bd3e7bb307b9117b6e,
        0x97b4b97b2847b04f7ae1e7abf07a9ca7a7aa7a5917a3827a17e79f8179d8d79b,
        0xa3799c4797ed796217945c792a2790f078f4778da678c0f78a7e788f57877478,
        0x5fa784887831c781b67805777eff77dad77c6077b19779d87789b77765776327,
        0x7505773dd772ba7719b7708076f6976e5776d4876c3e76b3776a347693576839,
        0x767407664b765597646a7637e76295761af760cc75fec75f0f75e3475d5b75c8,
        0x675bb275ae175a13759477587d757b5756f07562c7556b754ab753ee75333752,
        0x79751c27510c7505874fa674ef574e4774d9a74cee74c4574b9c74af674a5174,
        0x9ad7490b7486a747cb7472d74690745f57455b744c37442b74395743007426d7,
        0x41db74149740b97402a73f9d73f1073e8473dfa73d7173ce873c6173bdb73b55,
        0x73ad173a4e739cb7394a738c97384a737cb7374d736d073654735d97355e734e,
        0x57346c733f47337d73307732917321d731a873135730c37305172fe072f7072f,
        0x0072e9172e2372db572d4872cdc72c7172c0672b9b72b3272ac972a60729f972,
        0x9927292b728c572860727fb7279772733726d07266d7260b725aa72549724e97,
        0x24897242a723cb7236c7230f722b172255721f87219d72141720e67208c72032,
        0x71fd971f8071f2771ecf71e7771e2071dc971d7371d1d71cc871c7371c1e71bc,
        0xa71b7671b2371ad071a7d71a2b719d97198871937718e67189671846717f6717,
        0xa7717587170a716bc7166e71621715d4715877153b714ef714a3714587140d71,
        0x3c2713787132e712e47129b7125271209711c17117971131710e9710a27105b7,
        0x101570fce70f8870f4370efd70eb870e7470e2f70deb70da770d6370d2070cdc,
        0x70c9a70c5770c1570bd370b9170b4f70b0e70acd70a8c70a4c70a0b709cb7098,
        0xc7094c7090d708ce7088f7085070812707d470796707597071b706de706a1706,
        0x6570628705ec705b07057470539704fd704c2704877044d70412703d87039e70,
        0x3647032b702f1702b87027f702467020e701d57019d701657012d700f6700bf7,
        0x0087700507001a6ffe36ffad6ff766ff406ff0a6fed56fe9f6fe6a6fe356fe00,
        0x6fdcb6fd976fd626fd2e6fcfa6fcc66fc926fc5f6fc2c6fbf86fbc66fb936fb6,
        0x06fb2e6fafb6fac96fa976fa656fa346fa026f9d16f9a06f96f6f93e6f90d6f8,
        0xdd6f8ac6f87c6f84c6f81c6f7ec6f7bd6f78d6f75e6f72f6f7006f6d16f6a26f,
        0x6746f6456f6176f5e96f5bb6f58d6f5606f5326f5056f4d86f4aa6f47e6f4516,
        0xf4246f3f86f3cb6f39f6f3736f3476f31b6f2ef6f2c46f2986f26d6f2426f217,
        0x6f1ec6f1c16f1966f16c6f1416f1176f0ed6f0c36f0996f06f6f0466f01c6eff,
        0x36efc96efa06ef776ef4e6ef266eefd6eed46eeac6ee846ee5c6ee346ee0c6ed,
        0xe46edbc6ed956ed6d6ed466ed1e6ecf76ecd06eca96ec836ec5c6ec366ec0f6e,
        0xbe96ebc36eb9c6eb766eb516eb2b6eb056eae06eaba6ea956ea706ea4a6ea256,
        0xea016e9dc6e9b76e9926e96e6e94a6e9256e9016e8dd6e8b96e8956e8716e84e,
        0x6e82a6e8076e7e36e7c06e79d6e77a6e7576e7346e7116e6ef6e6cc6e6aa6e68,
        0x76e6656e6436e6216e5ff6e5dd6e5bb6e5996e5786e5566e5356e5136e4f26e4,
        0xd16e4b06e48f6e46e6e44d6e42d6e40c6e3ec6e3cb6e3ab6e38b6e36b6e34a6e,
        0x32a6e30b6e2eb6e2cb6e2ac6e28c6e26d6e24d6e22e6e20f6e1f06e1d16e1b26,
        0xe1936e1746e1566e1376e1186e0fa6e0dc6e0bd6e09f6e0816e0636e0456e028,
        0x6e00a6dfec6dfcf6dfb16df946df766df596df3c6df1f6df026dee56dec86dea,
        0xb6de8e6de726de556de396de1c6de006dde46ddc86ddac6dd906dd746dd586dd,
        0x3c6dd206dd056dce96dcce6dcb26dc976dc7c6dc616dc466dc2b6dc106dbf56d,
        0xbda6dbbf6dba56db8a6db706db556db3b6db216db066daec6dad26dab86da9e6,
        0xda846da6b6da516da376da1e6da046d9eb6d9d16d9b86d99f6d9866d96d6d954,
        0x6d93b6d9226d9096d8f06d8d86d8bf6d8a76d88e6d8766d85e6d8456d82d6d81,
        0x56d7fd6d7e56d7cd6d7b56d79d6d7866d76e6d7576d73f6d7286d7106d6f96d6,
        0xe26d6ca6d6b36d69c6d6856d66e6d6586d6416d62a6d6136d5fd6d5e66d5d06d,
        0x5b96d5a36d58d6d5776d5606d54a6d5346d51e6d5086d4f36d4dd6d4c76d4b16,
        0xd49c6d4866d4716d45b6d4466d4316d41c6d4066d3f16d3dc6d3c76d3b26d39e,
        0x6d3896d3746d35f6d34b6d3366d3226d30d6d2f96d2e56d2d06d2bc6d2a86d29,
        0x46d2806d26c6d2586d2446d2316d21d6d2096d1f66d1e26d1cf6d1bb6d1a86d1,
        0x956d1816d16e6d15b6d1486d1356d1226d10f6d0fc6d0ea6d0d76d0c46d0b26d,
        0x09f6d08d6d07a6d0686d0556d0436d0316d01f6d00d6cffb6cfe96cfd76cfc56,
        0xcfb36cfa16cf906cf7e6cf6c6cf5b6cf496cf386cf276cf156cf046cef36cee2,
        0x6ced16cec06ceaf6ce9e6ce8d6ce7c6ce6b6ce5b6ce4a6ce396ce296ce186ce0,
        0x86cdf86cde76cdd76cdc76cdb76cda76cd976cd876cd776cd676cd576cd476cd,
        0x376cd286cd186cd096ccf96ccea6ccda6cccb6ccbc6ccac6cc9d6cc8e6cc7f6c,
        0xc706cc616cc526cc436cc346cc266cc176cc086cbfa6cbeb6cbdd6cbce6cbc06,
        0xcbb16cba36cb956cb876cb796cb6b6cb5d6cb4f6cb416cb336cb256cb176cb0a,
        0x6cafc6caee6cae16cad36cac66cab86caab6ca9e6ca916ca836ca766ca696ca5,
        0xc6ca4f6ca426ca356ca286ca1c6ca0f6ca026c9f66c9e96c9dd6c9d06c9c46c9,
        0xb76c9ab6c99f6c9936c9866c97a6c96e6c9626c9566c94a6c93f6c9336c9276c,
        0x91b6c9106c9046c8f96c8ed6c8e26c8d66c8cb6c8c06c8b46c8a96c89e6c8936,
        0xc8886c87d6c8726c8676c85c6c8526c8476c83c6c8326c8276c81d6c8126c808,
        0x6c7fd6c7f36c7e96c7de6c7d46c7ca6c7c06c7b66c7ac6c7a26c7986c78f6c78,
        0x56c77b6c7716c7686c75e6c7556c74b6c7426c7396c72f6c7266c71d6c7146c7,
        0x0b6c7026c6f96c6f06c6e76c6de6c6d56c6cc6c6c46c6bb6c6b36c6aa6c6a26c,
        0x6996c6916c6886c6806c6786c6706c6686c6606c6586c6506c6486c6406c6386,
        0xc6306c6296c6216c6196c6126c60a6c6036c5fb6c5f46c5ed6c5e56c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a76c5a06c5996c5936c58c6c5856c57,
        0xf6c5796c5726c56c6c5666c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x306c52a6c5246c51f6c5196c5136c50e6c5096c5036c4fe6c4f96c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d16c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4976c4926c48e6c48a6c4876c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4376c4346c4326c42f6c4,
        0x2d6c42b6c4296c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7ec7c79a7c6fa7c6107c4e27c37b7c1e17c01b7be357bc337ba1c7b7f87b5c,
        0xc7b3997b1647af317ad027aad97a8b67a6997a4867a27c7a07b79e8379c9579a,
        0xb0798d5797047953b7937c791c67901978e7478cd878b44789b778832786b578,
        0x53f783d0782677810577fa977e5477d0577bbb77a7777938777ff776ca7759b7,
        0x74707734a772297710c76ff476edf76dcf76cc276bba76ab5769b4768b6767bc,
        0x766c5765d1764e1763f376309762227613d7605b75f7d75ea075dc775cf075c1,
        0xb75b4975a7a759ac758e175818757527568d755cb7550b7544c75390752d6752,
        0x1d75166750b274fff74f4d74e9e74df074d4474c9974bf074b4974aa3749fe74,
        0x95b748ba7481a7477b746de74642745a87450f74477743e07434b742b6742237,
        0x4192741017407273fe373f5673eca73e3f73db573d2c73ca473c1e73b9873b13,
        0x73a8f73a0c7398a73909738897380a7378c7370e73692736167359b73521734a,
        0x873430733b873342732cc73257731e27316f730fc7308a7301872fa872f3872e,
        0xc872e5a72dec72d7f72d1272ca672c3b72bd072b6772afd72a9572a2c729c572,
        0x95e728f8728927282d727c972765727017269f7263c725db7257972519724b97,
        0x2459723fa7239c7233d722e07228372226721ca7216f72114720b97205f72005,
        0x71fac71f5371efb71ea371e4c71df571d9e71d4871cf271c9d71c4871bf471ba,
        0x071b4c71af971aa671a5471a02719b07195f7190e718be7186e7181e717cf717,
        0x8071731716e37169571647715fa715ad7156171515714c97147d71432713e771,
        0x39d7135371309712bf712767122d711e57119d711557110d710c67107f710387,
        0x0ff270fab70f6670f2070edb70e9670e5170e0d70dc970d8570d4170cfe70cbb,
        0x70c7870c3670bf470bb270b7070b2f70aed70aac70a6c70a2b709eb709ab7096,
        0xc7092c708ed708ae7087070831707f3707b5707777073a706fd706c070683706,
        0x467060a705ce70592705567051b704e0704a57046a70430703f5703bb7038170,
        0x3477030e702d57029c702637022a701f2701b9701817014970112700da700a37,
        0x006c700356fffe6ffc86ff916ff5b6ff256fef06feba6fe856fe4f6fe1a6fde6,
        0x6fdb16fd7c6fd486fd146fce06fcac6fc796fc456fc126fbdf6fbac6fb796fb4,
        0x76fb146fae26fab06fa7e6fa4c6fa1b6f9e96f9b86f9876f9566f9256f8f56f8,
        0xc46f8946f8646f8346f8046f7d56f7a56f7766f7466f7176f6e86f6ba6f68b6f,
        0x65d6f62e6f6006f5d26f5a46f5776f5496f51b6f4ee6f4c16f4946f4676f43a6,
        0xf40e6f3e16f3b56f3896f35d6f3316f3056f2d96f2ae6f2826f2576f22c6f201,
        0x6f1d66f1ac6f1816f1576f12c6f1026f0d86f0ae6f0846f05a6f0316f0076efd,
        0xe6efb56ef8c6ef636ef3a6ef116eee96eec06ee986ee706ee486ee206edf86ed,
        0xd06eda86ed816ed596ed326ed0b6ece46ecbd6ec966ec6f6ec496ec226ebfc6e,
        0xbd66ebaf6eb896eb636eb3e6eb186eaf26eacd6eaa76ea826ea5d6ea386ea136,
        0xe9ee6e9c96e9a56e9806e95c6e9376e9136e8ef6e8cb6e8a76e8836e8606e83c,
        0x6e8186e7f56e7d26e7af6e78b6e7686e7456e7236e7006e6dd6e6bb6e6986e67,
        0x66e6546e6326e6106e5ee6e5cc6e5aa6e5886e5676e5456e5246e5036e4e26e4,
        0xc16e4a06e47f6e45e6e43d6e41c6e3fc6e3db6e3bb6e39b6e37b6e35a6e33a6e,
        0x31b6e2fb6e2db6e2bb6e29c6e27c6e25d6e23e6e21e6e1ff6e1e06e1c16e1a26,
        0xe1846e1656e1466e1286e1096e0eb6e0cd6e0ae6e0906e0726e0546e0366e019,
        0x6dffb6dfdd6dfc06dfa26df856df686df4a6df2d6df106def36ded66deba6de9,
        0xd6de806de646de476de2b6de0e6ddf26ddd66ddba6dd9e6dd826dd666dd4a6dd,
        0x2e6dd136dcf76dcdc6dcc06dca56dc8a6dc6e6dc536dc386dc1d6dc026dbe76d,
        0xbcd6dbb26db976db7d6db626db486db2e6db136daf96dadf6dac56daab6da916,
        0xda786da5e6da446da2b6da116d9f86d9de6d9c56d9ac6d9926d9796d9606d947,
        0x6d92e6d9166d8fd6d8e46d8cb6d8b36d89a6d8826d86a6d8516d8396d8216d80,
        0x96d7f16d7d96d7c16d7a96d7926d77a6d7626d74b6d7336d71c6d7056d6ed6d6,
        0xd66d6bf6d6a86d6916d67a6d6636d64c6d6356d61f6d6086d5f16d5db6d5c56d,
        0x5ae6d5986d5826d56b6d5556d53f6d5296d5136d4fd6d4e86d4d26d4bc6d4a76,
        0xd4916d47c6d4666d4516d43b6d4266d4116d3fc6d3e76d3d26d3bd6d3a86d393,
        0x6d37e6d36a6d3556d3416d32c6d3186d3036d2ef6d2db6d2c66d2b26d29e6d28,
        0xa6d2766d2626d24e6d23b6d2276d2136d2006d1ec6d1d86d1c56d1b26d19e6d1,
        0x8b6d1786d1656d1526d13f6d12c6d1196d1066d0f36d0e06d0ce6d0bb6d0a86d,
        0x0966d0836d0716d05f6d04c6d03a6d0286d0166d0046cff26cfe06cfce6cfbc6,
        0xcfaa6cf996cf876cf756cf646cf526cf416cf2f6cf1e6cf0d6cefc6ceea6ced9,
        0x6cec86ceb76cea66ce956ce856ce746ce636ce526ce426ce316ce216ce106ce0,
        0x06cdef6cddf6cdcf6cdbf6cdaf6cd9f6cd8f6cd7f6cd6f6cd5f6cd4f6cd3f6cd,
        0x306cd206cd106cd016ccf16cce26ccd36ccc36ccb46cca56cc966cc876cc776c,
        0xc686cc5a6cc4b6cc3c6cc2d6cc1e6cc106cc016cbf26cbe46cbd56cbc76cbb96,
        0xcbaa6cb9c6cb8e6cb806cb726cb646cb566cb486cb3a6cb2c6cb1e6cb106cb03,
        0x6caf56cae86cada6cacd6cabf6cab26caa46ca976ca8a6ca7d6ca706ca636ca5,
        0x66ca496ca3c6ca2f6ca226ca156ca096c9fc6c9ef6c9e36c9d66c9ca6c9be6c9,
        0xb16c9a56c9996c98d6c9806c9746c9686c95c6c9506c9456c9396c92d6c9216c,
        0x9166c90a6c8fe6c8f36c8e76c8dc6c8d16c8c56c8ba6c8af6c8a46c8996c88e6,
        0xc8836c8786c86d6c8626c8576c84c6c8426c8376c82c6c8226c8176c80d6c802,
        0x6c7f86c7ee6c7e46c7d96c7cf6c7c56c7bb6c7b16c7a76c79d6c7936c78a6c78,
        0x06c7766c76d6c7636c75a6c7506c7476c73d6c7346c72b6c7216c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e26c6da6c6d16c6c86c6bf6c6b76c6ae6c6a66c69d6c,
        0x6956c68d6c6846c67c6c6746c66c6c6646c65c6c6546c64c6c6446c63c6c6346,
        0xc62c6c6256c61d6c6156c60e6c6066c5ff6c5f86c5f06c5e96c5e26c5db6c5d4,
        0x6c5cc6c5c56c5bf6c5b86c5b16c5aa6c5a36c59c6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5636c55c6c5566c5506c54a6c5446c53e6c5386c5336c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5016c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4956c4906c48c6c4896c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4176c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 210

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
        checkHeight grid (reachTick 145 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 210 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 210 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 210 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 210 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 210 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 210 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 210 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P210
