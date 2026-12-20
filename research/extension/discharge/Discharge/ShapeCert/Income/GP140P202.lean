import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7e87a7a27a72f7a6907a5c87a4dd7a3cc7a2a07a15879ff879e8379d0,
        0x079b6e799d17982b79680794d07931f7916c78fb978e0878c5978aad78903787,
        0x5e785be784227828b780f977f6d77de677c6577ae97797377801776967753077,
        0x3cf772747711e76fcd76e8076d3a76bf776aba769807684c7671c765f1764c97,
        0x63a6762877616c7605475f4175e3175d2575c1c75b1775a15759177581c75724,
        0x7562f7553d7544e753617527875191750ae74fcc74eee74e1274d3874c6174b8,
        0xc74aba749e97491b7485074786746bf745f97453674474743b5742f77423b741,
        0x82740c97401373f5f73eac73dfa73d4b73c9d73bf173b4673a9d739f57394f73,
        0x8aa7380673764736c47362573587734ea7344f733b57331c73285731ee731597,
        0x30c57303372fa172f1172e8172df372d6672cda72c4e72bc472b3b72ab372a2c,
        0x729a6729217289d7281a7279772716726967261672597725197249c72420723a,
        0x57232a722b172238721c072148720d27205c71fe771f7271eff71e8c71e1a71d,
        0xa871d3871cc871c5871be971b7b71b0e71aa171a35719ca7195f718f57188b71,
        0x822717ba71752716eb716847161e715b971554714ef7148c71428713c6713637,
        0x1302712a171240711e07118071121710c3710657100770faa70f4d70ef170e96,
        0x70e3a70de070d8570d2c70cd270c7970c2170bc970b7170b1a70ac370a6d70a1,
        0x7709c17096c70917708c37086f7081c707c97077670723706d1706807062f705,
        0xde7058d7053d704ee7049e7044f70400703b27036470317702c97027c7023070,
        0x1e3701987014c70101700b67006b700216ffd76ff8d6ff446fefb6feb26fe696,
        0xfe216fdd96fd926fd4b6fd046fcbd6fc776fc316fbeb6fba56fb606fb1b6fad6,
        0x6fa926fa4e6fa0a6f9c66f9836f9406f8fd6f8bb6f8786f8366f7f56f7b36f77,
        0x26f7316f6f06f6b06f66f6f62f6f5f06f5b06f5716f5326f4f36f4b46f4766f4,
        0x386f3fa6f3bd6f37f6f3426f3056f2c86f28c6f24f6f2136f1d86f19c6f1606f,
        0x1256f0ea6f0b06f0756f03b6f0006efc66ef8d6ef536ef1a6eee16eea86ee6f6,
        0xee376edfe6edc66ed8e6ed566ed1f6ece76ecb06ec796ec436ec0c6ebd56eb9f,
        0x6eb696eb336eafe6eac86ea936ea5e6ea296e9f46e9bf6e98b6e9576e9226e8e,
        0xf6e8bb6e8876e8546e8216e7ee6e7bb6e7886e7556e7236e6f16e6bf6e68d6e6,
        0x5b6e6296e5f86e5c76e5956e5656e5346e5036e4d36e4a26e4726e4426e4126e,
        0x3e26e3b36e3836e3546e3256e2f66e2c76e2986e26a6e23c6e20d6e1df6e1b16,
        0xe1836e1566e1286e0fb6e0cd6e0a06e0736e0466e01a6dfed6dfc16df946df68,
        0x6df3c6df106dee56deb96de8d6de626de376de0c6dde16ddb66dd8b6dd606dd3,
        0x66dd0c6dce16dcb76dc8d6dc636dc3a6dc106dbe76dbbd6db946db6b6db426db,
        0x196daf06dac86da9f6da776da4f6da266d9fe6d9d66d9af6d9876d95f6d9386d,
        0x9106d8e96d8c26d89b6d8746d84d6d8276d8006d7da6d7b36d78d6d7676d7416,
        0xd71b6d6f56d6d06d6aa6d6856d65f6d63a6d6156d5f06d5cb6d5a66d5816d55d,
        0x6d5386d5146d4ef6d4cb6d4a76d4836d45f6d43b6d4176d3f46d3d06d3ad6d38,
        0xa6d3666d3436d3206d2fd6d2da6d2b86d2956d2736d2506d22e6d20c6d1e96d1,
        0xc76d1a56d1846d1626d1406d11e6d0fd6d0dc6d0ba6d0996d0786d0576d0366d,
        0x0156cff46cfd46cfb36cf936cf726cf526cf326cf126cef16ced26ceb26ce926,
        0xce726ce536ce336ce146cdf46cdd56cdb66cd976cd786cd596cd3a6cd1b6ccfd,
        0x6ccde6ccc06cca16cc836cc656cc466cc286cc0a6cbec6cbcf6cbb16cb936cb7,
        0x66cb586cb3b6cb1d6cb006cae36cac66caa96ca8c6ca6f6ca526ca356ca196c9,
        0xfc6c9e06c9c36c9a76c98b6c96e6c9526c9366c91a6c8ff6c8e36c8c76c8ab6c,
        0x8906c8746c8596c83e6c8226c8076c7ec6c7d16c7b66c79b6c7806c7666c74b6,
        0xc7316c7166c6fc6c6e16c6c76c6ad6c6936c6786c65e6c6446c62b6c6116c5f7,
        0x6c5dd6c5c46c5aa6c5916c5786c55e6c5456c52c6c5136c4fa6c4e16c4c86c4a,
        0xf6c4966c47e6c4656c44d6c4346c41c6c4036c3eb6c3d36c3bb6c3a36c38b6c3,
        0x736c35b6c3436c32c6c3146c2fc6c2e56c2cd6c2b66c29f6c2876c2706c2596c,
        0x2426c22b6c2146c1fd6c1e66c1d06c1b96c1a26c18c6c1756c15f6c1496c1326,
        0xc11c6c1066c0f06c0da6c0c46c0ae6c0986c0826c06d6c0576c0416c02c6c016,
        0x6c0016bfec6bfd66bfc16bfac6bf976bf826bf6d6bf586bf436bf2e6bf1a6bf0,
        0x56bef06bedc6bec76beb36be9f6be8a6be766be626be4e6be3a6be266be126bd,
        0xfe6bdea6bdd76bdc36bdaf6bd9c6bd886bd756bd616bd4e6bd3b6bd276bd146b,
        0xd016bcee6bcdb6bcc86bcb56bca36bc906bc7d6bc6b6bc586bc456bc336bc216,
        0xbc0e6bbfc6bbea6bbd86bbc56bbb36bba16bb8f6bb7e6bb6c6bb5a6bb486bb37,
        0x6bb256bb146bb026baf16badf6bace6babd6baac6ba9a6ba896ba786ba676ba5,
        0x66ba456ba356ba246ba136ba036b9f26b9e26b9d16b9c16b9b06b9a06b9906b9,
        0x806b96f6b95f6b94f6b93f6b92f6b9206b9106b9006b8f06b8e16b8d16b8c26b,
        0x8b26b8a36b8936b8846b8756b8656b8566b8476b8386b8296b81a6b80b6b7fd6,
        0xb7ee6b7df6b7d06b7c26b7b36b7a56b7966b7886b77a6b76b6b75d6b74f6b741,
        0x6b7336b7256b7176b7096b6fb6b6ed6b6df6b6d26b6c46b6b76b6a96b69b6b68,
        0xe6b6816b6736b6666b6596b64c6b63f6b6326b6256b6186b60b6b5fe6b5f16b5,
        0xe46b5d86b5cb6b5be6b5b26b5a56b5996b58d6b5806b5746b5686b55c6b5506b,
        0x5446b5386b52c6b5206b5146b5086b4fc6b4f16b4e56b4d96b4ce6b4c36b4b76,
        0xb4ac6b4a06b4956b48a6b47f6b4746b4696b45e6b4536b4486b43d6b4326b427,
        0x6b41d6b4126b4086b3fd6b3f36b3e86b3de6b3d36b3c96b3bf6b3b56b3ab6b3a,
        0x16b3976b38d6b3836b3796b36f6b3656b35c6b3526b3496b33f6b3366b32c6b3,
        0x236b3196b3106b3076b2fe6b2f56b2ec6b2e36b2da6b2d16b2c86b2bf6b2b66b,
        0x2ae6b2a56b29c6b2946b28b6b2836b27b6b2726b26a6b2626b25a6b2526b24a6,
        0xb2426b23a6b2326b22a6b2226b21a6b2136b20b6b2036b1fc6b1f46b1ed6b1e6,
        0x6b1de6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1916b18,
        0xb6b1846b17e6b1776b1716b16a6b1646b15e6b1576b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1276b1226b11c6b1166b1116b10b6b1066b1006b0fb6b0f66b,
        0x0f06b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b09f6b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03e6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7f47a7c57a7687a6df7a62b7a5517a4547a3357a1fa7a0a679f3b79dbf79c3,
        0x579a9d798fb79753795a5793f5792437909078edd78d2e78b80789d57882e786,
        0x8c784ee78354781c07803177ea777d2377ba577a2c778b87774a775e17747e77,
        0x320771c77707476f2576ddb76c9776b5776a1c768e5767b3766857655c764367,
        0x6315761f8760df75fca75eb875daa75ca075b9975a9575995758987579f756a8,
        0x755b5754c4753d7752ec752047511f7503c74f5c74e7f74da474ccc74bf674b2,
        0x274a5174982748b5747ea747227465b74597744d4744147435574299741de741,
        0x257406e73fb873f0573e5373da273cf473c4673b9b73af173a48739a1738fc73,
        0x858737b57371473674735d5735387349c7340273368732d073239731a37310f7,
        0x307c72fe972f5872ec972e3a72dac72d1f72c9472c0972b8072af772a70729e9,
        0x72964728df7285b727d872757726d672656725d672558724db7245e723e27236,
        0x7722ed72274721fc721847210d720977202171fac71f3971ec571e5371de171d,
        0x7071cff71c9071c2171bb271b4571ad771a6b719ff719947192a718c07185671,
        0x7ee717867171e716b771651715eb7158671521714bd7145a713f771394713337,
        0x12d17127071210711b071151710f2710947103670fd970f7c70f1f70ec370e68,
        0x70e0d70db270d5870cff70ca670c4d70bf570b9d70b4570aee70a9870a42709e,
        0xc7099770942708ed7089970845707f27079f7074d706fa706a97065770606705,
        0xb67056570515704c67047770428703d97038b7033d702f0702a3702567020970,
        0x1bd7017270126700db70090700466fffc6ffb26ff686ff1f6fed66fe8e6fe456,
        0xfdfd6fdb66fd6e6fd276fce06fc9a6fc546fc0e6fbc86fb836fb3d6faf96fab4,
        0x6fa706fa2c6f9e86f9a56f9616f91f6f8dc6f89a6f8576f8156f7d46f7926f75,
        0x16f7116f6d06f6906f64f6f6106f5d06f5906f5516f5126f4d46f4956f4576f4,
        0x196f3db6f39e6f3616f3236f2e76f2aa6f26e6f2316f1f56f1ba6f17e6f1436f,
        0x1086f0cd6f0926f0586f01d6efe36efaa6ef706ef376eefd6eec46ee8b6ee536,
        0xee1a6ede26edaa6ed726ed3b6ed036eccc6ec956ec5e6ec276ebf16ebba6eb84,
        0x6eb4e6eb186eae36eaad6ea786ea436ea0e6e9da6e9a56e9716e93d6e9086e8d,
        0x56e8a16e86e6e83a6e8076e7d46e7a16e76f6e73c6e70a6e6d86e6a66e6746e6,
        0x426e6116e5df6e5ae6e57d6e54c6e51b6e4eb6e4ba6e48a6e45a6e42a6e3fa6e,
        0x3cb6e39b6e36c6e33d6e30d6e2df6e2b06e2816e2536e2246e1f66e1c86e19a6,
        0xe16c6e13f6e1116e0e46e0b76e08a6e05d6e0306e0036dfd76dfab6df7e6df52,
        0x6df266defa6decf6dea36de786de4c6de216ddf66ddcb6dda06dd766dd4b6dd2,
        0x16dcf66dccc6dca26dc786dc4f6dc256dbfb6dbd26dba96db7f6db566db2e6db,
        0x056dadc6dab36da8b6da636da3a6da126d9ea6d9c26d99b6d9736d94c6d9246d,
        0x8fd6d8d66d8af6d8886d8616d83a6d8136d7ed6d7c76d7a06d77a6d7546d72e6,
        0xd7086d6e26d6bd6d6976d6726d64d6d6276d6026d5dd6d5b86d5946d56f6d54a,
        0x6d5266d5016d4dd6d4b96d4956d4716d44d6d4296d4066d3e26d3bf6d39b6d37,
        0x86d3556d3326d30f6d2ec6d2c96d2a66d2846d2616d23f6d21d6d1fa6d1d86d1,
        0xb66d1946d1736d1516d12f6d10e6d0ec6d0cb6d0aa6d0886d0676d0466d0266d,
        0x0056cfe46cfc36cfa36cf826cf626cf426cf226cf026cee26cec26cea26ce826,
        0xce626ce436ce236ce046cde56cdc56cda66cd876cd686cd496cd2b6cd0c6cced,
        0x6cccf6ccb06cc926cc746cc556cc376cc196cbfb6cbdd6cbc06cba26cb846cb6,
        0x76cb496cb2c6cb0f6caf16cad46cab76ca9a6ca7d6ca606ca446ca276ca0a6c9,
        0xee6c9d16c9b56c9996c97d6c9606c9446c9286c90d6c8f16c8d56c8b96c89e6c,
        0x8826c8676c84b6c8306c8156c7fa6c7df6c7c46c7a96c78e6c7736c7586c73e6,
        0xc7236c7096c6ee6c6d46c6ba6c6a06c6856c66b6c6516c6386c61e6c6046c5ea,
        0x6c5d16c5b76c59e6c5846c56b6c5526c5386c51f6c5066c4ed6c4d46c4bc6c4a,
        0x36c48a6c4716c4596c4406c4286c4106c3f76c3df6c3c76c3af6c3976c37f6c3,
        0x676c34f6c3376c3206c3086c2f06c2d96c2c26c2aa6c2936c27c6c2656c24d6c,
        0x2366c21f6c2096c1f26c1db6c1c46c1ae6c1976c1816c16a6c1546c13d6c1276,
        0xc1116c0fb6c0e56c0cf6c0b96c0a36c08d6c0776c0626c04c6c0376c0216c00c,
        0x6bff66bfe16bfcc6bfb76bfa16bf8c6bf776bf636bf4e6bf396bf246bf0f6bef,
        0xb6bee66bed26bebd6bea96be956be806be6c6be586be446be306be1c6be086bd,
        0xf46bde06bdcd6bdb96bda56bd926bd7e6bd6b6bd586bd446bd316bd1e6bd0b6b,
        0xcf86bce56bcd26bcbf6bcac6bc996bc866bc746bc616bc4f6bc3c6bc2a6bc176,
        0xbc056bbf36bbe16bbcf6bbbc6bbaa6bb986bb876bb756bb636bb516bb3f6bb2e,
        0x6bb1c6bb0b6baf96bae86bad76bac56bab46baa36ba926ba816ba706ba5f6ba4,
        0xe6ba3d6ba2c6ba1c6ba0b6b9fa6b9ea6b9d96b9c96b9b86b9a86b9986b9886b9,
        0x776b9676b9576b9476b9376b9276b9186b9086b8f86b8e86b8d96b8c96b8ba6b,
        0x8aa6b89b6b88c6b87c6b86d6b85e6b84f6b8406b8316b8226b8136b8046b7f56,
        0xb7e66b7d86b7c96b7bb6b7ac6b79e6b78f6b7816b7726b7646b7566b7486b73a,
        0x6b72c6b71e6b7106b7026b6f46b6e66b6d96b6cb6b6bd6b6b06b6a26b6956b68,
        0x76b67a6b66d6b65f6b6526b6456b6386b62b6b61e6b6116b6046b5f76b5eb6b5,
        0xde6b5d16b5c56b5b86b5ac6b59f6b5936b5876b57a6b56e6b5626b5566b54a6b,
        0x53e6b5326b5266b51a6b50e6b5026b4f76b4eb6b4df6b4d46b4c86b4bd6b4b16,
        0xb4a66b49b6b4906b4846b4796b46e6b4636b4586b44d6b4426b4386b42d6b422,
        0x6b4176b40d6b4026b3f86b3ed6b3e36b3d96b3ce6b3c46b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3746b36a6b3616b3576b34d6b3446b33a6b3316b3276b3,
        0x1e6b3156b30c6b3026b2f96b2f06b2e76b2de6b2d56b2cc6b2c36b2bb6b2b26b,
        0x2a96b2a16b2986b2906b2876b27f6b2766b26e6b2666b25e6b2566b24e6b2466,
        0xb23e6b2366b22e6b2266b21e6b2166b20f6b2076b2006b1f86b1f16b1e96b1e2,
        0x6b1db6b1d46b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19c6b1956b18e6b18,
        0x86b1816b17a6b1746b16d6b1676b1616b15b6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e46b0de6b0d96b0d56b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 202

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
        checkHeight grid (reachTick 140 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 202 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 202 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 202 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 202 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 202 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 202 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P202
