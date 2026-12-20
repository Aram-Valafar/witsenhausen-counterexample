import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P214

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d7bb7d6ee7d5a57d3ef7d1df7cf8f7cd007ca527c78b7c4b57c1d97bf0,
        0x47bc337b96c7b6b07b4057b1697aedf7ac637a9f77a79c7a5537a3177a0ea79e,
        0xcc79cbd79aba798c4796db794fd7932c7916678faa78df978c5078ab27891c78,
        0x78f7860b7848e78319781ab7804677ee677d8d77c3a77aee779a8778677772c7,
        0x75f6774c67739b77274771527703576f1c76e0776cf776beb76ae2769de768dd,
        0x767e0766e6765ef764fd7640d7632076237761507606c75f8c75eae75dd275cf,
        0xa75c2475b5075a7f759b0758e47581a757527568c755c975508754487538b752,
        0xd0752177515f750aa74ff674f4474e9474de574d3874c8d74be374b3b74a9574,
        0x9f07494d748ab7480a7476b746ce7463174597744fd74465743ce74338742a37,
        0x42107417e740ed7405e73fcf73f4273eb573e2a73da073d1773c8f73c0873b82,
        0x73afd73a79739f673974738f273872737f373775736f77367a735ff735847350,
        0xa7349173418733a17332a732b47323f731ca73157730e4730717300072f8f72f,
        0x1f72eb072e4172dd372d6672cfa72c8e72c2272bb872b4e72ae572a7c72a1472,
        0x9ac72945728df7287a72814727b07274c726e97268672624725c272561725007,
        0x24a072440723e17238372325722c77226a7220e721b272156720fb720a172046,
        0x71fed71f9471f3b71ee371e8b71e3371ddc71d8671d3071cda71c8571c3071bd,
        0xc71b8871b3471ae171a8e71a3c719ea7199871947718f6718a67185671806717,
        0xb77176871719716cb7167d71630715e37159671549714fd714b2714667141b71,
        0x3d0713867133c712f2712a87125f71217711ce711867113e710f6710af710687,
        0x102170fdb70f9570f4f70f0a70ec470e8070e3b70df770db270d6f70d2b70ce8,
        0x70ca570c6270c2070bde70b9c70b5a70b1970ad870a9770a5670a16709d67099,
        0x67095670917708d8708997085a7081c707de707a07076270725706e8706ab706,
        0x6e70632705f5705b97057d7054270506704cb70490704567041b703e1703a770,
        0x36d70333702fa702c0702877024f70216701de701a57016d70135700fe700c67,
        0x008f70058700216ffeb6ffb46ff7e6ff486ff126fedc6fea76fe716fe3c6fe07,
        0x6fdd26fd9e6fd696fd356fd016fccd6fc996fc666fc326fbff6fbcc6fb996fb6,
        0x76fb346fb026fad06fa9e6fa6c6fa3a6fa086f9d76f9a66f9756f9446f9136f8,
        0xe36f8b26f8826f8526f8226f7f26f7c36f7936f7646f7356f7066f6d76f6a86f,
        0x6796f64b6f61d6f5ef6f5c16f5936f5656f5386f50a6f4dd6f4b06f4836f4566,
        0xf4296f3fd6f3d06f3a46f3786f34c6f3206f2f46f2c86f29d6f2726f2466f21b,
        0x6f1f06f1c66f19b6f1706f1466f11c6f0f26f0c76f09e6f0746f04a6f0216eff,
        0x76efce6efa56ef7c6ef536ef2a6ef016eed96eeb06ee886ee606ee386ee106ed,
        0xe86edc06ed996ed716ed4a6ed226ecfb6ecd46ecad6ec876ec606ec396ec136e,
        0xbed6ebc66eba06eb7a6eb546eb2e6eb096eae36eabe6ea986ea736ea4e6ea296,
        0xea046e9df6e9ba6e9966e9716e94d6e9296e9046e8e06e8bc6e8986e8756e851,
        0x6e82d6e80a6e7e76e7c36e7a06e77d6e75a6e7376e7146e6f26e6cf6e6ad6e68,
        0xa6e6686e6466e6246e6026e5e06e5be6e59c6e57b6e5596e5386e5166e4f56e4,
        0xd46e4b36e4926e4716e4506e42f6e40f6e3ee6e3ce6e3ae6e38d6e36d6e34d6e,
        0x32d6e30d6e2ed6e2ce6e2ae6e28f6e26f6e2506e2306e2116e1f26e1d36e1b46,
        0xe1956e1776e1586e1396e11b6e0fc6e0de6e0c06e0a26e0846e0666e0486e02a,
        0x6e00c6dfee6dfd16dfb36df966df786df5b6df3e6df216df046dee76deca6dea,
        0xd6de916de746de576de3b6de1e6de026dde66ddca6ddae6dd926dd766dd5a6dd,
        0x3e6dd226dd076dceb6dcd06dcb46dc996dc7e6dc636dc486dc2c6dc126dbf76d,
        0xbdc6dbc16dba66db8c6db716db576db3d6db226db086daee6dad46daba6daa06,
        0xda866da6c6da536da396da1f6da066d9ec6d9d36d9ba6d9a16d9876d96e6d955,
        0x6d93c6d9246d90b6d8f26d8d96d8c16d8a86d8906d8776d85f6d8476d82f6d81,
        0x66d7fe6d7e66d7cf6d7b76d79f6d7876d7706d7586d7406d7296d7126d6fa6d6,
        0xe36d6cc6d6b56d69e6d6876d6706d6596d6426d62b6d6156d5fe6d5e76d5d16d,
        0x5bb6d5a46d58e6d5786d5626d54b6d5356d51f6d50a6d4f46d4de6d4c86d4b36,
        0xd49d6d4876d4726d45d6d4476d4326d41d6d4086d3f26d3dd6d3c86d3b46d39f,
        0x6d38a6d3756d3606d34c6d3376d3236d30e6d2fa6d2e66d2d16d2bd6d2a96d29,
        0x56d2816d26d6d2596d2456d2326d21e6d20a6d1f76d1e36d1d06d1bc6d1a96d1,
        0x966d1826d16f6d15c6d1496d1366d1236d1106d0fd6d0ea6d0d86d0c56d0b26d,
        0x0a06d08d6d07b6d0696d0566d0446d0326d0206d00e6cffb6cfea6cfd86cfc66,
        0xcfb46cfa26cf906cf7f6cf6d6cf5c6cf4a6cf396cf276cf166cf056cef46cee2,
        0x6ced16cec06ceaf6ce9e6ce8e6ce7d6ce6c6ce5b6ce4b6ce3a6ce2a6ce196ce0,
        0x96cdf86cde86cdd86cdc76cdb76cda76cd976cd876cd776cd676cd586cd486cd,
        0x386cd286cd196cd096ccfa6ccea6ccdb6cccb6ccbc6ccad6cc9e6cc8f6cc806c,
        0xc706cc626cc536cc446cc356cc266cc176cc096cbfa6cbec6cbdd6cbcf6cbc06,
        0xcbb26cba46cb956cb876cb796cb6b6cb5d6cb4f6cb416cb336cb256cb186cb0a,
        0x6cafc6caef6cae16cad46cac66cab96caab6ca9e6ca916ca846ca776ca6a6ca5,
        0xc6ca4f6ca436ca366ca296ca1c6ca0f6ca036c9f66c9e96c9dd6c9d16c9c46c9,
        0xb86c9ab6c99f6c9936c9876c97b6c96f6c9636c9576c94b6c93f6c9336c9276c,
        0x91c6c9106c9046c8f96c8ed6c8e26c8d76c8cb6c8c06c8b56c8aa6c89e6c8936,
        0xc8886c87d6c8726c8676c85d6c8526c8476c83c6c8326c8276c81d6c8126c808,
        0x6c7fd6c7f36c7e96c7df6c7d56c7ca6c7c06c7b66c7ac6c7a26c7996c78f6c78,
        0x56c77b6c7726c7686c75f6c7556c74c6c7426c7396c7306c7266c71d6c7146c7,
        0x0b6c7026c6f96c6f06c6e76c6de6c6d56c6cd6c6c46c6bb6c6b36c6aa6c6a26c,
        0x6996c6916c6896c6806c6786c6706c6686c6606c6586c6506c6486c6406c6386,
        0xc6306c6296c6216c6196c6126c60a6c6036c5fb6c5f46c5ed6c5e66c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a76c5a06c5996c5936c58c6c5866c57,
        0xf6c5796c5726c56c6c5666c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x306c52a6c5246c51f6c5196c5146c50e6c5096c5036c4fe6c4f96c4f46c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d16c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4976c4936c48e6c48b6c4876c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4566c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4376c4346c4326c42f6c4,
        0x2d6c42b6c4296c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d7dd7d7547d6487d4c77d2e27d0b17ce407cba17c8e67c6177c33e7c0667bd9,
        0x37bac87b8067b5537b2b07b01d7ad9b7ab277a8c47a6727a4307a1fc79fd679d,
        0xc079bb7799bb797cc795e979411792467908578ece78d2278b7e789e57885378,
        0x6cb7854a783d178260780f777f9477e3877ce277b9377a4977906777c8776907,
        0x755d7742f77306771e2770c276fa776e9076d7e76c7076b6676a5f7695c7685d,
        0x767627666a765757648476396762ab761c3760dd75ffb75f1c75e3f75d6575c8,
        0xe75bb975ae775a177594a7587e757b6756ef7562a75568754a8753e97532d752,
        0x73751ba751047504f74f9c74eeb74e3c74d8e74ce274c3874b8f74ae874a4274,
        0x99e748fb7485a747ba7471c7467f745e474549744b07441974382742ed7425a7,
        0x41c774135740a57401673f8873efb73e6f73de573d5b73cd373c4b73bc473b3f,
        0x73abb73a37739b473933738b273832737b473736736b97363c735c173547734c,
        0xd73454733dc73365732ef7327973204731907311d730aa7303972fc772f5772e,
        0xe772e7872e0a72d9d72d3072cc372c5872bed72b8372b1972ab072a48729e072,
        0x97972912728ac72847727e27277e7271a726b772655725f37259172530724d07,
        0x247072411723b272354722f6722997223c721e07218472129720ce720737201a,
        0x71fc071f6771f0f71eb771e5f71e0871db171d5b71d0571cb071c5b71c0671bb,
        0x271b5e71b0b71ab871a6571a13719c1719707191f718ce7187e7182e717de717,
        0x8f71741716f2716a47165771609715bc7157071523714d77148c71440713f671,
        0x3ab7136171317712cd712847123b711f2711aa711627111a710d37108b710457,
        0x0ffe70fb870f7270f2c70ee770ea270e5d70e1970dd470d9170d4d70d0a70cc6,
        0x70c8470c4170bff70bbd70b7b70b3970af870ab770a7670a36709f6709b67097,
        0x670937708f7708b87087a7083b707fd707bf707817074470706706c97068c706,
        0x5070613705d77059b7056070524704e9704ae7047370438703fe703c47038a70,
        0x35070316702dd702a47026b70232701fa701c170189701517011a700e2700ab7,
        0x00747003d700066ffcf6ff996ff636ff2d6fef76fec16fe8c6fe576fe226fded,
        0x6fdb86fd836fd4f6fd1b6fce76fcb36fc806fc4c6fc196fbe66fbb36fb806fb4,
        0xd6fb1b6fae96fab76fa856fa536fa216f9f06f9be6f98d6f95c6f92c6f8fb6f8,
        0xca6f89a6f86a6f83a6f80a6f7da6f7ab6f77b6f74c6f71d6f6ee6f6bf6f6916f,
        0x6626f6346f6066f5d86f5aa6f57c6f54e6f5216f4f36f4c66f4996f46c6f4406,
        0xf4136f3e66f3ba6f38e6f3626f3366f30a6f2de6f2b36f2876f25c6f2316f206,
        0x6f1db6f1b06f1866f15b6f1316f1076f0dc6f0b26f0896f05f6f0356f00c6efe,
        0x26efb96ef906ef676ef3e6ef166eeed6eec46ee9c6ee746ee4c6ee246edfc6ed,
        0xd46edac6ed856ed5d6ed366ed0f6ece86ecc16ec9a6ec736ec4d6ec266ec006e,
        0xbd96ebb36eb8d6eb676eb416eb1c6eaf66ead06eaab6ea866ea616ea3b6ea166,
        0xe9f26e9cd6e9a86e9846e95f6e93b6e9176e8f26e8ce6e8aa6e8876e8636e83f,
        0x6e81c6e7f86e7d56e7b26e78f6e76c6e7496e7266e7036e6e06e6be6e69b6e67,
        0x96e6576e6356e6136e5f16e5cf6e5ad6e58b6e56a6e5486e5276e5066e4e46e4,
        0xc36e4a26e4816e4616e4406e41f6e3ff6e3de6e3be6e39d6e37d6e35d6e33d6e,
        0x31d6e2fd6e2de6e2be6e29e6e27f6e25f6e2406e2216e2026e1e36e1c46e1a56,
        0xe1866e1676e1496e12a6e10c6e0ed6e0cf6e0b16e0936e0756e0576e0396e01b,
        0x6dffd6dfe06dfc26dfa56df876df6a6df4d6df2f6df126def56ded86debc6de9,
        0xf6de826de666de496de2d6de106ddf46ddd86ddbc6dda06dd846dd686dd4c6dd,
        0x306dd156dcf96dcdd6dcc26dca76dc8b6dc706dc556dc3a6dc1f6dc046dbe96d,
        0xbce6dbb46db996db7f6db646db4a6db2f6db156dafb6dae16dac76daad6da936,
        0xda796da5f6da466da2c6da136d9f96d9e06d9c66d9ad6d9946d97b6d9626d949,
        0x6d9306d9176d8fe6d8e66d8cd6d8b46d89c6d8846d86b6d8536d83b6d8236d80,
        0xa6d7f26d7da6d7c36d7ab6d7936d77b6d7646d74c6d7356d71d6d7066d6ef6d6,
        0xd76d6c06d6a96d6926d67b6d6646d64d6d6376d6206d6096d5f36d5dc6d5c66d,
        0x5af6d5996d5836d56d6d5576d5406d52a6d5156d4ff6d4e96d4d36d4bd6d4a86,
        0xd4926d47d6d4676d4526d43d6d4276d4126d3fd6d3e86d3d36d3be6d3a96d394,
        0x6d3806d36b6d3566d3426d32d6d3196d3046d2f06d2dc6d2c76d2b36d29f6d28,
        0xb6d2776d2636d24f6d23c6d2286d2146d2006d1ed6d1d96d1c66d1b36d19f6d1,
        0x8c6d1796d1666d1526d13f6d12c6d11a6d1076d0f46d0e16d0ce6d0bc6d0a96d,
        0x0976d0846d0726d05f6d04d6d03b6d0296d0176d0056cff26cfe16cfcf6cfbd6,
        0xcfab6cf996cf886cf766cf646cf536cf416cf306cf1f6cf0d6cefc6ceeb6ceda,
        0x6cec96ceb86cea76ce966ce856ce746ce646ce536ce426ce326ce216ce116ce0,
        0x06cdf06cde06cdd06cdbf6cdaf6cd9f6cd8f6cd7f6cd6f6cd5f6cd506cd406cd,
        0x306cd216cd116cd016ccf26cce36ccd36ccc46ccb56cca56cc966cc876cc786c,
        0xc696cc5a6cc4b6cc3c6cc2e6cc1f6cc106cc016cbf36cbe46cbd66cbc76cbb96,
        0xcbab6cb9d6cb8e6cb806cb726cb646cb566cb486cb3a6cb2c6cb1f6cb116cb03,
        0x6caf66cae86cada6cacd6cac06cab26caa56ca986ca8a6ca7d6ca706ca636ca5,
        0x66ca496ca3c6ca2f6ca226ca166ca096c9fc6c9f06c9e36c9d76c9ca6c9be6c9,
        0xb26c9a56c9996c98d6c9816c9756c9696c95d6c9516c9456c9396c92d6c9226c,
        0x9166c90a6c8ff6c8f36c8e86c8dc6c8d16c8c66c8ba6c8af6c8a46c8996c88e6,
        0xc8836c8786c86d6c8626c8576c84d6c8426c8376c82d6c8226c8186c80d6c803,
        0x6c7f86c7ee6c7e46c7da6c7cf6c7c56c7bb6c7b16c7a76c79e6c7946c78a6c78,
        0x06c7776c76d6c7636c75a6c7506c7476c73e6c7346c72b6c7226c7196c70f6c7,
        0x066c6fd6c6f46c6eb6c6e36c6da6c6d16c6c86c6c06c6b76c6ae6c6a66c69d6c,
        0x6956c68d6c6846c67c6c6746c66c6c6646c65c6c6546c64c6c6446c63c6c6346,
        0xc62c6c6256c61d6c6166c60e6c6076c5ff6c5f86c5f06c5e96c5e26c5db6c5d4,
        0x6c5cd6c5c66c5bf6c5b86c5b16c5aa6c5a36c59d6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5636c55c6c5566c5506c54a6c5446c53e6c5386c5336c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5016c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4956c4906c48d6c4896c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4686c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4176c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 214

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
        checkHeight grid (reachTick 145 214) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 214 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 214 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 214 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 214 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 214 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 214 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 214 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 214 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 214 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 214 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 214 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P214
