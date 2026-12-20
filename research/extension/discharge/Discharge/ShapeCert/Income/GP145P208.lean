import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfe17bf837bee97be177bd107bbdf7ba807b9027b7657b5af7b3e57b20,
        0xf7b02d7ae437ac537aa637a8727a6847a4987a2af7a0cc79ef079d1a79b49799,
        0x80797be7960479451792a47910078f6378dce78c3f78ab878936787bc7864978,
        0x4dc7837678215780ba77f6577e1777ccd77b8977a4a77910777db776ab7757f7,
        0x74597733677218770fe76fe976ed776dc976cbf76bb876ab6769b6768bb767c2,
        0x766cd765db764ec7640076317762307614d7606d75f8f75eb475ddb75d0575c3,
        0x175b6075a91759c4758fa758327576c756a8755e67552675468753ac752f2752,
        0x3a75184750cf7501d74f6c74ebc74e0f74d6374cb874c1074b6874ac374a1f74,
        0x97c748da7483b7479c746ff74663745c97453074498744017436c742d8742457,
        0x41b374123740937400573f7873eec73e6173dd773d4e73cc673c3f73bba73b35,
        0x73ab173a2e739ac7392b738ab7382c737ad73730736b373638735bd73543734c,
        0xa73451733da73363732ed7327873203731907311d730ab7303972fc872f5872e,
        0xe972e7a72e0c72d9f72d3372cc772c5b72bf172b8772b1d72ab572a4c729e572,
        0x97e72918728b27284d727e87278472721726be7265b725fa7259872538724d87,
        0x247872419723ba7235c722fe722a172245721e97218d72132720d77207d72023,
        0x71fca71f7171f1971ec171e6971e1271dbc71d6571d1071cba71c6571c1171bb,
        0xd71b6971b1671ac371a7071a1e719cd7197b7192a718da7188a7183a717ea717,
        0x9b7174d716fe716b07166371616715c97157c71530714e4714987144d7140271,
        0x3b87136e71324712da7129171248711ff711b77116f71127710e071099710527,
        0x100b70fc570f7f70f3a70ef470eaf70e6b70e2670de270d9e70d5a70d1770cd4,
        0x70c9170c4f70c0c70bca70b8970b4770b0670ac570a8470a4470a04709c47098,
        0x47094570905708c670888708497080b707cd7078f7075270714706d77069a706,
        0x5e70621705e5705a97056e70532704f7704bc70481704467040c703d27039870,
        0x35e70324702eb702b2702797024070208701cf701977015f70128700f0700b97,
        0x00827004b700146ffdd6ffa76ff716ff3b6ff056fecf6fe9a6fe656fe306fdfb,
        0x6fdc66fd916fd5d6fd296fcf56fcc16fc8d6fc5a6fc276fbf46fbc16fb8e6fb5,
        0xb6fb296faf66fac46fa926fa616fa2f6f9fe6f9cc6f99b6f96a6f9396f9096f8,
        0xd86f8a86f8786f8486f8186f7e86f7b86f7896f75a6f72b6f6fc6f6cd6f69e6f,
        0x6706f6416f6136f5e56f5b76f5896f55c6f52e6f5016f4d46f4a76f47a6f44d6,
        0xf4206f3f46f3c76f39b6f36f6f3436f3176f2ec6f2c06f2956f2696f23e6f213,
        0x6f1e86f1bd6f1936f1686f13e6f1146f0ea6f0c06f0966f06c6f0426f0196efe,
        0xf6efc66ef9d6ef746ef4b6ef236eefa6eed16eea96ee816ee596ee316ee096ed,
        0xe16edb96ed926ed6a6ed436ed1c6ecf46ecce6eca76ec806ec596ec336ec0c6e,
        0xbe66ebc06eb9a6eb746eb4e6eb286eb026eadd6eab76ea926ea6d6ea486ea236,
        0xe9fe6e9d96e9b46e9906e96b6e9476e9236e8ff6e8db6e8b76e8936e86f6e84b,
        0x6e8286e8046e7e16e7be6e79b6e7786e7556e7326e70f6e6ec6e6ca6e6a76e68,
        0x56e6636e6416e61e6e5fd6e5db6e5b96e5976e5766e5546e5336e5116e4f06e4,
        0xcf6e4ae6e48d6e46c6e44b6e42b6e40a6e3ea6e3c96e3a96e3896e3696e3496e,
        0x3296e3096e2e96e2c96e2aa6e28a6e26b6e24b6e22c6e20d6e1ee6e1cf6e1b06,
        0xe1916e1726e1546e1356e1176e0f86e0da6e0bc6e09e6e0806e0626e0446e026,
        0x6e0086dfea6dfcd6dfaf6df926df756df576df3a6df1d6df006dee36dec66dea,
        0xa6de8d6de706de546de376de1b6ddff6dde26ddc66ddaa6dd8e6dd726dd566dd,
        0x3b6dd1f6dd036dce86dccc6dcb16dc966dc7b6dc5f6dc446dc296dc0e6dbf36d,
        0xbd96dbbe6dba36db896db6e6db546db3a6db1f6db056daeb6dad16dab76da9d6,
        0xda836da696da506da366da1d6da036d9ea6d9d06d9b76d99e6d9856d96c6d953,
        0x6d93a6d9216d9086d8ef6d8d76d8be6d8a66d88d6d8756d85c6d8446d82c6d81,
        0x46d7fc6d7e46d7cc6d7b46d79c6d7856d76d6d7566d73e6d7276d70f6d6f86d6,
        0xe16d6c96d6b26d69b6d6846d66d6d6576d6406d6296d6126d5fc6d5e56d5cf6d,
        0x5b86d5a26d58c6d5766d55f6d5496d5336d51d6d5086d4f26d4dc6d4c66d4b16,
        0xd49b6d4856d4706d45b6d4456d4306d41b6d4066d3f16d3dc6d3c76d3b26d39d,
        0x6d3886d3736d35f6d34a6d3366d3216d30d6d2f86d2e46d2d06d2bc6d2a76d29,
        0x36d27f6d26b6d2586d2446d2306d21c6d2096d1f56d1e26d1ce6d1bb6d1a76d1,
        0x946d1816d16e6d15a6d1476d1346d1216d10f6d0fc6d0e96d0d66d0c46d0b16d,
        0x09e6d08c6d07a6d0676d0556d0436d0306d01e6d00c6cffa6cfe86cfd66cfc46,
        0xcfb36cfa16cf8f6cf7d6cf6c6cf5a6cf496cf386cf266cf156cf046cef26cee1,
        0x6ced06cebf6ceae6ce9d6ce8c6ce7c6ce6b6ce5a6ce4a6ce396ce286ce186ce0,
        0x86cdf76cde76cdd76cdc66cdb66cda66cd966cd866cd766cd666cd576cd476cd,
        0x376cd276cd186cd086ccf96cce96ccda6cccb6ccbb6ccac6cc9d6cc8e6cc7f6c,
        0xc706cc616cc526cc436cc346cc256cc176cc086cbf96cbeb6cbdc6cbce6cbbf6,
        0xcbb16cba36cb956cb866cb786cb6a6cb5c6cb4e6cb406cb326cb256cb176cb09,
        0x6cafc6caee6cae06cad36cac56cab86caab6ca9d6ca906ca836ca766ca696ca5,
        0xc6ca4f6ca426ca356ca286ca1b6ca0f6ca026c9f56c9e96c9dc6c9d06c9c36c9,
        0xb76c9ab6c99f6c9926c9866c97a6c96e6c9626c9566c94a6c93e6c9336c9276c,
        0x91b6c90f6c9046c8f86c8ed6c8e16c8d66c8cb6c8bf6c8b46c8a96c89e6c8936,
        0xc8886c87d6c8726c8676c85c6c8516c8476c83c6c8316c8276c81c6c8126c807,
        0x6c7fd6c7f36c7e96c7de6c7d46c7ca6c7c06c7b66c7ac6c7a26c7986c78e6c78,
        0x56c77b6c7716c7686c75e6c7556c74b6c7426c7386c72f6c7266c71d6c7146c7,
        0x0b6c7016c6f96c6f06c6e76c6de6c6d56c6cc6c6c46c6bb6c6b26c6aa6c6a16c,
        0x6996c6916c6886c6806c6786c6706c6686c65f6c6576c64f6c6486c6406c6386,
        0xc6306c6286c6216c6196c6126c60a6c6036c5fb6c5f46c5ed6c5e56c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a66c5a06c5996c5926c58c6c5856c57,
        0xf6c5786c5726c56c6c5666c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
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
        0x7bff07bfb17bf357be7f7bd927bc767bb2e7b9bf7b8317b6877b4c77b2f77b11,
        0xb7af347ad477ab577a9677a7777a58a7a3a07a1ba79fdb79e0279c2e79a61798,
        0x9c796de7952779378791cf7902f78e9678d0478b79789f578877787017859178,
        0x427782c4781667800e77ebc77d7077c2977ae8779ac778747774277614774eb7,
        0x73c6772a67718a7707276f5f76e4f76d4376c3b76b3676a35769387683d76747,
        0x7665376562764757638a762a3761be760dc75ffd75f2175e4775d6f75c9a75bc,
        0x875af875a2a7595e75895757ce757097564675585754c77540a7534f75296751,
        0xdf751297507674fc474f1474e6574db874d0d74c6474bbc74b1574a70749cd74,
        0x92b7488a747eb7474d746b1746167457c744e47444c743b6743227428e741fc7,
        0x416b740db7404c73fbe73f3273ea673e1c73d9273d0a73c8373bfc73b7773af2,
        0x73a6f739ed7396b738eb7386b737ec7376e736f173675735fa73580735067348,
        0xd734157339e73328732b27323e731c973156730e4730727300172f9072f2172e,
        0xb272e4372dd672d6972cfc72c9172c2672bbc72b5272ae972a8072a18729b172,
        0x94b728e57287f7281a727b672752726ef7268d7262a725c97256872508724a87,
        0x2448723e97238b7232d722d07227372217721bb7215f72104720aa7205071ff6,
        0x71f9d71f4571eed71e9571e3e71de771d9071d3a71ce571c9071c3b71be771b9,
        0x371b3f71aec71a9a71a47719f5719a47195371902718b27186271812717c3717,
        0x7471725716d77168a7163c715ef715a2715567150a714be7147371428713dd71,
        0x39371348712ff712b57126c71223711db711937114b71103710bc710757102f7,
        0x0fe870fa270f5c70f1770ed270e8d70e4870e0470dc070d7c70d3970cf670cb3,
        0x70c7070c2d70beb70ba970b6870b2770ae570aa570a6470a24709e4709a47096,
        0x470925708e6708a7708687082a707ec707ae7077070733706f6706b97067c706,
        0x4070603705c77058b7055070514704d97049e7046470429703ef703b57037b70,
        0x34170308702ce702957025d70224701ec701b37017b701437010c700d47009d7,
        0x00667002f6fff96ffc26ff8c6ff566ff206feea6feb56fe7f6fe4a6fe156fde0,
        0x6fdac6fd776fd436fd0f6fcdb6fca76fc746fc406fc0d6fbda6fba76fb746fb4,
        0x26fb106fadd6faab6fa796fa486fa166f9e56f9b46f9836f9526f9216f8f06f8,
        0xc06f8906f8606f8306f8006f7d06f7a16f7716f7426f7136f6e46f6b66f6876f,
        0x6596f62a6f5fc6f5ce6f5a06f5736f5456f5186f4ea6f4bd6f4906f4636f4376,
        0xf40a6f3de6f3b16f3856f3596f32d6f3016f2d66f2aa6f27f6f2546f2296f1fe,
        0x6f1d36f1a86f17e6f1536f1296f0ff6f0d56f0ab6f0816f0576f02e6f0046efd,
        0xb6efb26ef896ef606ef376ef0e6eee66eebd6ee956ee6d6ee456ee1d6edf56ed,
        0xcd6eda56ed7e6ed566ed2f6ed086ece16ecba6ec936ec6d6ec466ec1f6ebf96e,
        0xbd36ebad6eb876eb616eb3b6eb156eaf06eaca6eaa56ea806ea5a6ea356ea106,
        0xe9ec6e9c76e9a26e97e6e9596e9356e9116e8ed6e8c96e8a56e8816e85d6e83a,
        0x6e8166e7f36e7cf6e7ac6e7896e7666e7436e7206e6fe6e6db6e6b96e6966e67,
        0x46e6526e6306e60d6e5ec6e5ca6e5a86e5866e5656e5436e5226e5016e4e06e4,
        0xbe6e49d6e47d6e45c6e43b6e41a6e3fa6e3d96e3b96e3996e3796e3596e3396e,
        0x3196e2f96e2d96e2b96e29a6e27a6e25b6e23c6e21d6e1fd6e1de6e1bf6e1a16,
        0xe1826e1636e1446e1266e1086e0e96e0cb6e0ad6e08f6e0716e0536e0356e017,
        0x6dff96dfdc6dfbe6dfa16df836df666df496df2c6df0f6def26ded56deb86de9,
        0xb6de7f6de626de466de296de0d6ddf16ddd46ddb86dd9c6dd806dd646dd496dd,
        0x2d6dd116dcf66dcda6dcbf6dca36dc886dc6d6dc526dc376dc1c6dc016dbe66d,
        0xbcb6dbb16db966db7c6db616db476db2c6db126daf86dade6dac46daaa6da906,
        0xda766da5d6da436da296da106d9f66d9dd6d9c46d9aa6d9916d9786d95f6d946,
        0x6d92d6d9146d8fc6d8e36d8ca6d8b26d8996d8816d8696d8506d8386d8206d80,
        0x86d7f06d7d86d7c06d7a86d7916d7796d7616d74a6d7326d71b6d7046d6ec6d6,
        0xd56d6be6d6a76d6906d6796d6626d64b6d6346d61e6d6076d5f16d5da6d5c46d,
        0x5ad6d5976d5816d56b6d5546d53e6d5286d5126d4fd6d4e76d4d16d4bb6d4a66,
        0xd4906d47b6d4656d4506d43b6d4256d4106d3fb6d3e66d3d16d3bc6d3a76d392,
        0x6d37e6d3696d3546d3406d32b6d3176d3026d2ee6d2da6d2c66d2b16d29d6d28,
        0x96d2756d2616d24e6d23a6d2266d2126d1ff6d1eb6d1d86d1c46d1b16d19e6d1,
        0x8a6d1776d1646d1516d13e6d12b6d1186d1056d0f26d0e06d0cd6d0ba6d0a86d,
        0x0956d0836d0706d05e6d04c6d0396d0276d0156d0036cff16cfdf6cfcd6cfbb6,
        0xcfaa6cf986cf866cf756cf636cf526cf406cf2f6cf1e6cf0c6cefb6ceea6ced9,
        0x6cec86ceb76cea66ce956ce846ce736ce636ce526ce416ce316ce206ce106cdf,
        0xf6cdef6cddf6cdcf6cdbe6cdae6cd9e6cd8e6cd7e6cd6e6cd5e6cd4f6cd3f6cd,
        0x2f6cd206cd106cd006ccf16cce26ccd26ccc36ccb46cca46cc956cc866cc776c,
        0xc686cc596cc4a6cc3b6cc2d6cc1e6cc0f6cc016cbf26cbe46cbd56cbc76cbb86,
        0xcbaa6cb9c6cb8e6cb7f6cb716cb636cb556cb476cb396cb2c6cb1e6cb106cb02,
        0x6caf56cae76cada6cacc6cabf6cab16caa46ca976ca8a6ca7c6ca6f6ca626ca5,
        0x56ca486ca3b6ca2f6ca226ca156ca086c9fc6c9ef6c9e36c9d66c9ca6c9bd6c9,
        0xb16c9a56c9986c98c6c9806c9746c9686c95c6c9506c9446c9386c92d6c9216c,
        0x9156c90a6c8fe6c8f36c8e76c8dc6c8d06c8c56c8ba6c8af6c8a36c8986c88d6,
        0xc8826c8776c86c6c8626c8576c84c6c8416c8376c82c6c8226c8176c80d6c802,
        0x6c7f86c7ee6c7e36c7d96c7cf6c7c56c7bb6c7b16c7a76c79d6c7936c78a6c78,
        0x06c7766c76d6c7636c7596c7506c7476c73d6c7346c72b6c7216c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e26c6d96c6d16c6c86c6bf6c6b76c6ae6c6a66c69d6c,
        0x6956c68c6c6846c67c6c6746c66c6c6636c65b6c6536c64c6c6446c63c6c6346,
        0xc62c6c6256c61d6c6156c60e6c6066c5ff6c5f86c5f06c5e96c5e26c5db6c5d3,
        0x6c5cc6c5c56c5be6c5b86c5b16c5aa6c5a36c59c6c5966c58f6c5896c5826c57,
        0xc6c5756c56f6c5696c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5016c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4946c4906c48c6c4896c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4176c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 208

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
        checkHeight grid (reachTick 145 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 208 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 208 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 208 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 208 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 208 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 208 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 208 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P208
