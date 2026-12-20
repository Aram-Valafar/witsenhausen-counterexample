import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3dc7c3717c2c37c1d57c0ad7bf577bdcf7bc277ba5f7b87f7b68b7b48,
        0xd7b2847b0757ae627ac517aa427a8387a6317a4307a2377a04679e5c79c7979a,
        0x9f798ce79705795457938c791dc7903478e9578cfc78b6d789e378862786e778,
        0x57378407782a07814077fe577e9277d4377bfb77ab77797a778417770d775de7,
        0x74b47738f7726e771517703976f2576e1476d0876bff76afb769f9768fb76801,
        0x7670a7661676526764387634e76266761817609f75fc075ee475e0a75d3375c5,
        0xe75b8b75abc759ee759237585a75793756ce7560b7554a7548c753cf75315752,
        0x5c751a5750f07503c74f8b74edb74e2d74d8074cd574c2c74b8474ade74a3974,
        0x996748f474854747b5747177467b745e074547744af7441874382742ed7425a7,
        0x41c874137740a87401973f8c73eff73e7473dea73d6073cd873c5173bcb73b46,
        0x73ac273a3f739bd7393b738bb7383c737bd7373f736c373647735cc73552734d,
        0x873460733e873371732fb73285732117319d7312a730b87304672fd572f6572e,
        0xf572e8772e1872dab72d3e72cd272c6772bfc72b9272b2872abf72a57729ef72,
        0x98872922728bc72857727f27278e7272a726c77266572603725a272541724e17,
        0x248172422723c37236572307722aa7224d721f1721957213a720df720857202b,
        0x71fd271f7971f2071ec871e7171e1a71dc371d6d71d1771cc171c6c71c1871bc,
        0x471b7071b1d71aca71a7771a25719d37198271931718e07189071840717f1717,
        0xa27175371704716b6716697161b715ce7158271536714ea7149e714537140871,
        0x3bd7137371329712df712967124d71204711bc711747112c710e57109e710577,
        0x101070fca70f8470f3f70ef970eb470e6f70e2b70de770da370d5f70d1c70cd9,
        0x70c9670c5370c1170bcf70b8d70b4b70b0a70ac970a8870a4870a08709c87098,
        0x87094970909708ca7088c7084d7080f707d1707937075570718706db7069e706,
        0x6170625705e9705ad7057170536704fa704bf704847044a7040f703d57039b70,
        0x36170328702ee702b57027c702447020b701d37019a701637012b700f3700bc7,
        0x00857004e700176ffe06ffaa6ff746ff3e6ff086fed26fe9d6fe686fe326fdfe,
        0x6fdc96fd946fd606fd2c6fcf86fcc46fc906fc5d6fc296fbf66fbc36fb906fb5,
        0xe6fb2b6faf96fac76fa956fa636fa316fa006f9cf6f99e6f96d6f93c6f90b6f8,
        0xdb6f8aa6f87a6f84a6f81a6f7ea6f7bb6f78b6f75c6f72d6f6fe6f6cf6f6a06f,
        0x6726f6446f6156f5e76f5b96f58c6f55e6f5306f5036f4d66f4a96f47c6f44f6,
        0xf4226f3f66f3c96f39d6f3716f3456f3196f2ed6f2c26f2976f26b6f2406f215,
        0x6f1ea6f1bf6f1956f16a6f1406f1156f0eb6f0c16f0976f06e6f0446f01b6eff,
        0x16efc86ef9f6ef766ef4d6ef246eefc6eed36eeab6ee826ee5a6ee326ee0a6ed,
        0xe26edbb6ed936ed6c6ed446ed1d6ecf66eccf6eca86ec816ec5b6ec346ec0e6e,
        0xbe76ebc16eb9b6eb756eb4f6eb2a6eb046eade6eab96ea946ea6e6ea496ea246,
        0xe9ff6e9db6e9b66e9916e96d6e9486e9246e9006e8dc6e8b86e8946e8706e84d,
        0x6e8296e8066e7e26e7bf6e79c6e7796e7566e7336e7106e6ee6e6cb6e6a96e68,
        0x66e6646e6426e6206e5fe6e5dc6e5ba6e5986e5776e5556e5346e5126e4f16e4,
        0xd06e4af6e48e6e46d6e44c6e42c6e40b6e3eb6e3ca6e3aa6e38a6e36a6e34a6e,
        0x32a6e30a6e2ea6e2ca6e2ab6e28b6e26c6e24c6e22d6e20e6e1ef6e1d06e1b16,
        0xe1926e1736e1556e1366e1186e0f96e0db6e0bd6e09f6e0806e0626e0456e027,
        0x6e0096dfeb6dfce6dfb06df936df766df586df3b6df1e6df016dee46dec76dea,
        0xa6de8e6de716de556de386de1c6ddff6dde36ddc76ddab6dd8f6dd736dd576dd,
        0x3b6dd206dd046dce96dccd6dcb26dc966dc7b6dc606dc456dc2a6dc0f6dbf46d,
        0xbd96dbbf6dba46db896db6f6db556db3a6db206db066daec6dad26dab86da9e6,
        0xda846da6a6da506da376da1d6da046d9ea6d9d16d9b86d99e6d9856d96c6d953,
        0x6d93a6d9216d9096d8f06d8d76d8bf6d8a66d88e6d8756d85d6d8456d82d6d81,
        0x56d7fc6d7e46d7cd6d7b56d79d6d7856d76e6d7566d73f6d7276d7106d6f86d6,
        0xe16d6ca6d6b36d69c6d6856d66e6d6576d6406d62a6d6136d5fc6d5e66d5cf6d,
        0x5b96d5a36d58c6d5766d5606d54a6d5346d51e6d5086d4f26d4dc6d4c76d4b16,
        0xd49b6d4866d4706d45b6d4466d4306d41b6d4066d3f16d3dc6d3c76d3b26d39d,
        0x6d3886d3746d35f6d34a6d3366d3216d30d6d2f96d2e46d2d06d2bc6d2a86d29,
        0x46d2806d26c6d2586d2446d2306d21d6d2096d1f56d1e26d1ce6d1bb6d1a86d1,
        0x946d1816d16e6d15b6d1486d1356d1226d10f6d0fc6d0e96d0d76d0c46d0b16d,
        0x09f6d08c6d07a6d0676d0556d0436d0316d01f6d00c6cffa6cfe86cfd76cfc56,
        0xcfb36cfa16cf8f6cf7e6cf6c6cf5b6cf496cf386cf266cf156cf046cef36cee2,
        0x6ced06cebf6ceae6ce9e6ce8d6ce7c6ce6b6ce5a6ce4a6ce396ce296ce186ce0,
        0x86cdf76cde76cdd76cdc76cdb66cda66cd966cd866cd766cd676cd576cd476cd,
        0x376cd286cd186cd086ccf96cce96ccda6cccb6ccbb6ccac6cc9d6cc8e6cc7f6c,
        0xc706cc616cc526cc436cc346cc256cc176cc086cbfa6cbeb6cbdc6cbce6cbc06,
        0xcbb16cba36cb956cb876cb796cb6a6cb5c6cb4e6cb416cb336cb256cb176cb09,
        0x6cafc6caee6cae16cad36cac66cab86caab6ca9e6ca906ca836ca766ca696ca5,
        0xc6ca4f6ca426ca356ca286ca1c6ca0f6ca026c9f66c9e96c9dc6c9d06c9c46c9,
        0xb76c9ab6c99f6c9926c9866c97a6c96e6c9626c9566c94a6c93e6c9336c9276c,
        0x91b6c9106c9046c8f86c8ed6c8e26c8d66c8cb6c8c06c8b46c8a96c89e6c8936,
        0xc8886c87d6c8726c8676c85c6c8526c8476c83c6c8326c8276c81c6c8126c808,
        0x6c7fd6c7f36c7e96c7de6c7d46c7ca6c7c06c7b66c7ac6c7a26c7986c78f6c78,
        0x56c77b6c7716c7686c75e6c7556c74b6c7426c7396c72f6c7266c71d6c7146c7,
        0x0b6c7026c6f96c6f06c6e76c6de6c6d56c6cc6c6c46c6bb6c6b36c6aa6c6a16c,
        0x6996c6916c6886c6806c6786c6706c6686c6606c6576c6506c6486c6406c6386,
        0xc6306c6286c6216c6196c6126c60a6c6036c5fb6c5f46c5ed6c5e56c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a76c5a06c5996c5926c58c6c5856c57,
        0xf6c5796c5726c56c6c5666c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x306c52a6c5246c51f6c5196c5136c50e6c5096c5036c4fe6c4f96c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4976c4926c48e6c48a6c4876c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4376c4346c4326c42f6c4,
        0x2d6c42b6c4296c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3ee7c3a77c31a7c24b7c13f7c0007be917bcf87bb407b96b7b7817b5887b38,
        0x47b1787af677ad557ab457a9387a7307a52c7a32f7a13a79f4d79d6779b88799,
        0xb3797e67962279465792b17910578f6278dc678c3278aa678920787a27862b78,
        0x4bb78351781ee7809177f3a77de977c9d77b5777a17778dc777a677675775487,
        0x7420772fd771de770c476fae76e9b76d8d76c8376b7c76a79769797687d76785,
        0x7668f7659d764ae763c2762d9761f3761107602f75f5175e7675d9e75cc875bf,
        0x475b2375a5475988758bd757f6757307566c755aa754eb7542d75371752b8752,
        0x007514a7509674fe374f3274e8374dd674d2a74c8074bd874b3174a8b749e774,
        0x945748a47480474766746c97462d74593744fa74463743cd74337742a4742117,
        0x417f740ef7406073fd273f4573eb973e2e73da573d1c73c9573c0e73b8873b04,
        0x73a80739fd7397c738fb7387b737fc7377e7370173684736097358e735157349,
        0xc73424733ac73336732c07324b731d773163730f17307f7300d72f9d72f2d72e,
        0xbe72e4f72de272d7472d0872c9c72c3172bc772b5d72af472a8b72a23729bc72,
        0x955728ef7288972824727c07275c726f97269672634725d27257172511724b17,
        0x2451723f27239472336722d87227b7221f721c3721687210d720b27205871ffe,
        0x71fa571f4c71ef471e9c71e4571dee71d9871d4271cec71c9771c4271bee71b9,
        0xa71b4671af371aa071a4e719fc719aa7195971908718b87186871818717c9717,
        0x7a7172c716dd7169071642715f5715a87155c71510714c4714787142d713e271,
        0x3987134e71304712bb7127271229711e0711987115071109710c17107a710347,
        0x0fed70fa770f6170f1c70ed770e9270e4d70e0970dc570d8170d3d70cfa70cb7,
        0x70c7470c3270bf070bae70b6c70b2b70aea70aa970a6870a28709e8709a87096,
        0x870929708ea708ab7086c7082e707f0707b27077470737706f9706bc70680706,
        0x4370607705cb7058f7055370518704dd704a2704677042d703f2703b87037e70,
        0x3457030b702d2702997026070227701ef701b67017e701477010f700d7700a07,
        0x0069700326fffc6ffc56ff8f6ff596ff236feed6feb76fe826fe4d6fe186fde3,
        0x6fdae6fd7a6fd466fd126fcde6fcaa6fc766fc436fc106fbdd6fbaa6fb776fb4,
        0x56fb126fae06faae6fa7c6fa4a6fa196f9e76f9b66f9856f9546f9236f8f36f8,
        0xc26f8926f8626f8326f8026f7d36f7a36f7746f7446f7156f6e76f6b86f6896f,
        0x65b6f62c6f5fe6f5d06f5a26f5756f5476f51a6f4ec6f4bf6f4926f4656f4396,
        0xf40c6f3e06f3b36f3876f35b6f32f6f3036f2d86f2ac6f2816f2566f22a6f200,
        0x6f1d56f1aa6f17f6f1556f12b6f1006f0d66f0ac6f0836f0596f02f6f0066efd,
        0xd6efb36ef8a6ef616ef396ef106eee76eebf6ee966ee6e6ee466ee1e6edf66ed,
        0xcf6eda76ed7f6ed586ed316ed0a6ece36ecbc6ec956ec6e6ec476ec216ebfb6e,
        0xbd46ebae6eb886eb626eb3c6eb176eaf16eacc6eaa66ea816ea5c6ea376ea126,
        0xe9ed6e9c86e9a46e97f6e95b6e9366e9126e8ee6e8ca6e8a66e8826e85e6e83b,
        0x6e8176e7f46e7d16e7ad6e78a6e7676e7446e7226e6ff6e6dc6e6ba6e6976e67,
        0x56e6536e6316e60f6e5ed6e5cb6e5a96e5876e5666e5446e5236e5026e4e16e4,
        0xc06e49f6e47e6e45d6e43c6e41b6e3fb6e3da6e3ba6e39a6e37a6e35a6e33a6e,
        0x31a6e2fa6e2da6e2ba6e29b6e27b6e25c6e23d6e21e6e1fe6e1df6e1c06e1a26,
        0xe1836e1646e1456e1276e1086e0ea6e0cc6e0ae6e08f6e0716e0546e0366e018,
        0x6dffa6dfdd6dfbf6dfa26df846df676df4a6df2d6df0f6def36ded66deb96de9,
        0xc6de7f6de636de466de2a6de0e6ddf16ddd56ddb96dd9d6dd816dd656dd496dd,
        0x2e6dd126dcf66dcdb6dcbf6dca46dc896dc6e6dc536dc376dc1d6dc026dbe76d,
        0xbcc6dbb16db976db7c6db626db476db2d6db136daf96dadf6dac56daab6da916,
        0xda776da5d6da446da2a6da106d9f76d9de6d9c46d9ab6d9926d9796d9606d947,
        0x6d92e6d9156d8fc6d8e46d8cb6d8b26d89a6d8826d8696d8516d8396d8216d80,
        0x86d7f06d7d96d7c16d7a96d7916d7796d7626d74a6d7336d71b6d7046d6ed6d6,
        0xd66d6be6d6a76d6906d6796d6626d64c6d6356d61e6d6086d5f16d5db6d5c46d,
        0x5ae6d5976d5816d56b6d5556d53f6d5296d5136d4fd6d4e76d4d26d4bc6d4a66,
        0xd4916d47b6d4666d4506d43b6d4266d4116d3fc6d3e66d3d16d3bd6d3a86d393,
        0x6d37e6d3696d3556d3406d32c6d3176d3036d2ef6d2da6d2c66d2b26d29e6d28,
        0xa6d2766d2626d24e6d23a6d2266d2136d1ff6d1ec6d1d86d1c56d1b16d19e6d1,
        0x8b6d1786d1646d1516d13e6d12b6d1186d1056d0f36d0e06d0cd6d0bb6d0a86d,
        0x0966d0836d0716d05e6d04c6d03a6d0286d0166d0036cff16cfdf6cfce6cfbc6,
        0xcfaa6cf986cf876cf756cf636cf526cf406cf2f6cf1e6cf0d6cefb6ceea6ced9,
        0x6cec86ceb76cea66ce956ce846ce746ce636ce526ce426ce316ce206ce106ce0,
        0x06cdef6cddf6cdcf6cdbf6cdae6cd9e6cd8e6cd7e6cd6e6cd5f6cd4f6cd3f6cd,
        0x2f6cd206cd106cd016ccf16cce26ccd26ccc36ccb46cca56cc956cc866cc776c,
        0xc686cc596cc4a6cc3c6cc2d6cc1e6cc0f6cc016cbf26cbe46cbd56cbc76cbb86,
        0xcbaa6cb9c6cb8e6cb806cb716cb636cb556cb476cb3a6cb2c6cb1e6cb106cb03,
        0x6caf56cae76cada6cacc6cabf6cab26caa46ca976ca8a6ca7d6ca706ca626ca5,
        0x56ca496ca3c6ca2f6ca226ca156ca096c9fc6c9ef6c9e36c9d66c9ca6c9bd6c9,
        0xb16c9a56c9996c98c6c9806c9746c9686c95c6c9506c9446c9396c92d6c9216c,
        0x9156c90a6c8fe6c8f36c8e76c8dc6c8d16c8c56c8ba6c8af6c8a46c8986c88d6,
        0xc8826c8776c86d6c8626c8576c84c6c8416c8376c82c6c8226c8176c80d6c802,
        0x6c7f86c7ee6c7e36c7d96c7cf6c7c56c7bb6c7b16c7a76c79d6c7936c78a6c78,
        0x06c7766c76d6c7636c75a6c7506c7476c73d6c7346c72b6c7216c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e26c6da6c6d16c6c86c6bf6c6b76c6ae6c6a66c69d6c,
        0x6956c68d6c6846c67c6c6746c66c6c6646c65c6c6546c64c6c6446c63c6c6346,
        0xc62c6c6256c61d6c6156c60e6c6066c5ff6c5f86c5f06c5e96c5e26c5db6c5d4,
        0x6c5cc6c5c56c5be6c5b86c5b16c5aa6c5a36c59c6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5626c55c6c5566c5506c54a6c5446c53e6c5386c5336c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5016c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4956c4906c48c6c4896c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4176c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 209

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
        checkHeight grid (reachTick 145 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 209 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 209 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 209 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 209 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 209 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 209 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 209 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P209
