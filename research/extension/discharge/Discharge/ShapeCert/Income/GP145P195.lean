import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bfa78be878bc978b9f78b6878b2778ada78a8378a21789b57893f788c,
        0x078839787a87871078671785ca7851e7846c783b3782f6782357816f780a577f,
        0xd877f0877e3577d5f77c8877baf77ad4779f87791b7783e7775f77680775a277,
        0x4c2773e47730577227771497706c76f8f76eb376dd876cff76c2676b4e76a777,
        0x69a1768cd767fa767287665776588764ba763ee763227625976191760ca76004,
        0x75f4075e7d75dbc75cfc75c3e75b8175ac675a0c759537589c757e6757317567,
        0xe755cc7551c7546d753c07531375268751be751167506f74fc974f2474e8174d,
        0xdf74d3e74c9e74c0074b6274ac674a2b74991748f874861747ca74734746a074,
        0x60d7457a744e974459743ca7433c742ae74222741977410d7408373ffb73f747,
        0x3eed73e6773de373d5f73cdc73c5a73bd973b5873ad973a5a739dc7395f738e3,
        0x73868737ed73773736fa736817360a735937351d734a773433733bf7334c732d,
        0x973267731f67318573115730a67303872fca72f5c72ef072e8472e1872dae72d,
        0x4372cda72c7172c0972ba172b3972ad372a6d72a07729a27293e728da7287772,
        0x814727b272750726ef7268e7262e725ce7256f72510724b272454723f77239a7,
        0x233e722e2722877222c721d1721777211e720c57206c7201471fbc71f6471f0e,
        0x71eb771e6171e0b71db671d6171d0d71cb871c6571c1171bbf71b6c71b1a71ac,
        0x871a7771a26719d57198571935718e57189671847717f9717ab7175d71710716,
        0xc27167671629715dd7159171546714fb714b0714667141c713d2713887133f71,
        0x2f6712ae712657121d711d67118e7114771100710ba710747102e70fe870fa37,
        0x0f5e70f1970ed570e9070e4c70e0970dc570d8270d3f70cfd70cba70c7870c36,
        0x70bf570bb470b7270b3270af170ab170a7170a31709f1709b27097370934708f,
        0x5708b7708797083b707fd707c0707837074670709706cc706907065470618705,
        0xdc705a1705667052b704f0704b57047b7044170407703cd703947035a7032170,
        0x2e8702b0702777023f70207701cf701977015f70128700f1700ba700837004d7,
        0x00166ffe06ffaa6ff746ff3e6ff096fed46fe9f6fe6a6fe356fe006fdcc6fd98,
        0x6fd646fd306fcfc6fcc96fc956fc626fc2f6fbfc6fbc96fb976fb656fb326fb0,
        0x06facf6fa9d6fa6b6fa3a6fa096f9d86f9a76f9766f9456f9156f8e56f8b56f8,
        0x856f8556f8256f7f66f7c66f7976f7686f7396f70b6f6dc6f6ad6f67f6f6516f,
        0x6236f5f56f5c76f59a6f56c6f53f6f5126f4e56f4b86f48b6f45e6f4326f4066,
        0xf3d96f3ad6f3816f3566f32a6f2fe6f2d36f2a86f27d6f2526f2276f1fc6f1d1,
        0x6f1a76f17c6f1526f1286f0fe6f0d46f0aa6f0816f0576f02e6f0056efdc6efb,
        0x36ef8a6ef616ef386ef106eee76eebf6ee976ee6f6ee476ee1f6edf86edd06ed,
        0xa96ed816ed5a6ed336ed0c6ece56ecbe6ec976ec716ec4a6ec246ebfe6ebd86e,
        0xbb26eb8c6eb666eb406eb1b6eaf56ead06eaab6ea866ea616ea3c6ea176e9f26,
        0xe9ce6e9a96e9856e9606e93c6e9186e8f46e8d06e8ac6e8896e8656e8426e81e,
        0x6e7fb6e7d86e7b56e7926e76f6e74c6e7296e7076e6e46e6c26e69f6e67d6e65,
        0xb6e6396e6176e5f56e5d46e5b26e5906e56f6e54e6e52c6e50b6e4ea6e4c96e4,
        0xa86e4876e4676e4466e4256e4056e3e56e3c46e3a46e3846e3646e3446e3246e,
        0x3046e2e56e2c56e2a66e2866e2676e2486e2296e20a6e1eb6e1cc6e1ad6e18e6,
        0xe1706e1516e1336e1146e0f66e0d86e0ba6e09c6e07e6e0606e0426e0246e007,
        0x6dfe96dfcb6dfae6df916df746df566df396df1c6deff6dee36dec66dea96de8,
        0xd6de706de546de376de1b6ddff6dde36ddc66ddaa6dd8f6dd736dd576dd3b6dd,
        0x206dd046dce96dccd6dcb26dc976dc7c6dc616dc466dc2b6dc106dbf56dbda6d,
        0xbc06dba56db8b6db706db566db3c6db216db076daed6dad36dab96da9f6da866,
        0xda6c6da526da396da1f6da066d9ec6d9d36d9ba6d9a16d9886d96f6d9566d93d,
        0x6d9246d90b6d8f36d8da6d8c26d8a96d8916d8786d8606d8486d8306d8186d80,
        0x06d7e86d7d06d7b86d7a16d7896d7716d75a6d7426d72b6d7146d6fc6d6e56d6,
        0xce6d6b76d6a06d6896d6726d65b6d6456d62e6d6176d6016d5ea6d5d46d5bd6d,
        0x5a76d5916d57b6d5656d54f6d5396d5236d50d6d4f76d4e16d4cc6d4b66d4a16,
        0xd48b6d4766d4606d44b6d4366d4216d40b6d3f66d3e16d3cc6d3b86d3a36d38e,
        0x6d3796d3656d3506d33c6d3276d3136d2fe6d2ea6d2d66d2c26d2ae6d29a6d28,
        0x66d2726d25e6d24a6d2366d2236d20f6d1fc6d1e86d1d56d1c16d1ae6d19b6d1,
        0x876d1746d1616d14e6d13b6d1286d1156d1036d0f06d0dd6d0ca6d0b86d0a56d,
        0x0936d0816d06e6d05c6d04a6d0376d0256d0136d0016cfef6cfdd6cfcc6cfba6,
        0xcfa86cf966cf856cf736cf626cf506cf3f6cf2d6cf1c6cf0b6cefa6cee96ced8,
        0x6cec76ceb66cea56ce946ce836ce726ce626ce516ce406ce306ce1f6ce0f6cdf,
        0xf6cdee6cdde6cdce6cdbe6cdae6cd9e6cd8e6cd7e6cd6e6cd5e6cd4e6cd3f6cd,
        0x2f6cd1f6cd106cd006ccf16cce16ccd26ccc36ccb46cca46cc956cc866cc776c,
        0xc686cc596cc4a6cc3c6cc2d6cc1e6cc106cc016cbf26cbe46cbd66cbc76cbb96,
        0xcbab6cb9c6cb8e6cb806cb726cb646cb566cb486cb3a6cb2c6cb1f6cb116cb03,
        0x6caf66cae86cadb6cacd6cac06cab26caa56ca986ca8b6ca7e6ca706ca636ca5,
        0x66ca496ca3d6ca306ca236ca166ca0a6c9fd6c9f06c9e46c9d76c9cb6c9bf6c9,
        0xb26c9a66c99a6c98e6c9826c9756c9696c95e6c9526c9466c93a6c92e6c9236c,
        0x9176c90b6c9006c8f46c8e96c8dd6c8d26c8c76c8bb6c8b06c8a56c89a6c88f6,
        0xc8846c8796c86e6c8636c8596c84e6c8436c8396c82e6c8236c8196c80f6c804,
        0x6c7fa6c7f06c7e56c7db6c7d16c7c76c7bd6c7b36c7a96c79f6c7956c78c6c78,
        0x26c7786c76f6c7656c75b6c7526c7496c73f6c7366c72d6c7236c71a6c7116c7,
        0x086c6ff6c6f66c6ed6c6e46c6dc6c6d36c6ca6c6c16c6b96c6b06c6a86c69f6c,
        0x6976c68f6c6866c67e6c6766c66e6c6666c65e6c6566c64e6c6466c63e6c6366,
        0xc62e6c6276c61f6c6176c6106c6086c6016c5fa6c5f26c5eb6c5e46c5dd6c5d6,
        0x6c5ce6c5c76c5c06c5ba6c5b36c5ac6c5a56c59e6c5986c5916c58b6c5846c57,
        0xe6c5776c5716c56b6c5646c55e6c5586c5526c54c6c5466c5406c53a6c5346c5,
        0x2f6c5296c5236c51e6c5186c5136c50d6c5086c5026c4fd6c4f86c4f36c4ee6c,
        0x4e86c4e36c4de6c4da6c4d56c4d06c4cb6c4c66c4c26c4bd6c4b96c4b46c4b06,
        0xc4ab6c4a76c4a36c49e6c49a6c4966c4926c48e6c48a6c4866c4826c47e6c47b,
        0x6c4776c4736c4706c46c6c4696c4656c4626c45f6c45c6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4446c4416c43e6c43b6c4396c4366c4346c4316c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfd78bf178bd878bb478b8378b4878b0178aaf78a52789eb7897a788ff7887,
        0xc787f07875c786c07861d78574784c47840f7835478295781d1781097803e77f,
        0x6f77e9e77dc977cf377c1a77b4177a6577989778ac777ce776ef776107753177,
        0x4527737477295771b7770da76ffd76f2176e4576d6b76c9276bb976ae276a0b7,
        0x69367686376790766bf765ef765207645376387762bd761f47612c7606675fa1,
        0x75ede75e1c75d5c75c9d75bdf75b2375a68759af758f7758407578b756d77562,
        0x575574754c47541675369752bd752137516a750c27501c74f7674ed274e2f74d,
        0x8e74cee74c4e74bb074b1474a78749de74944748ac748157477f746ea7465674,
        0x5c374531744a17441174382742f574268741dc74152740c87403f73fb773f307,
        0x3eaa73e2573da173d1d73c9b73c1973b9873b1873a9973a1b7399e73921738a5,
        0x7382a737b073736736bd73645735ce73558734e27346d733f97338573312732a,
        0x07322e731bd7314d730de7306f7300172f9372f2672eba72e4e72de372d7872d,
        0x0f72ca572c3d72bd572b6d72b0672aa072a3a729d5729707290c728a87284572,
        0x7e3727817271f726be7265e725fe7259e7253f724e17248372425723c87236c7,
        0x2310722b472259721fe721a47214a720f1720987204071fe871f9071f3971ee2,
        0x71e8c71e3671de071d8b71d3771ce271c8f71c3b71be871b9571b4371af171a9,
        0xf71a4e719fd719ad7195d7190d718be7186f71820717d27178471736716e9716,
        0x9c7164f71603715b77156c71520714d57148b71441713f7713ad713647131a71,
        0x2d27128971241711f9711b27116b71124710dd71097710517100b70fc570f807,
        0x0f3b70ef770eb270e6e70e2a70de770da470d6170d1e70cdb70c9970c5770c16,
        0x70bd470b9370b5270b1170ad170a9170a5170a11709d2709927095370915708d,
        0x6708987085a7081c707df707a17076470727706eb706ae7067270636705fa705,
        0xbf70583705487050d704d3704987045e70424703ea703b0703777033e7030570,
        0x2cc702937025b70223701eb701b37017b701447010c700d57009e70068700316,
        0xfffb6ffc56ff8f6ff596ff246feee6feb96fe846fe4f6fe1b6fde66fdb26fd7e,
        0x6fd4a6fd166fce26fcaf6fc7c6fc486fc166fbe36fbb06fb7e6fb4b6fb196fae,
        0x76fab66fa846fa536fa216f9f06f9bf6f98e6f95e6f92d6f8fd6f8cd6f89d6f8,
        0x6d6f83d6f80d6f7de6f7af6f7806f7516f7226f6f36f6c56f6966f6686f63a6f,
        0x60c6f5de6f5b06f5836f5566f5286f4fb6f4ce6f4a16f4756f4486f41c6f3f06,
        0xf3c36f3976f36b6f3406f3146f2e96f2bd6f2926f2676f23c6f2116f1e76f1bc,
        0x6f1926f1676f13d6f1136f0e96f0bf6f0966f06c6f0436f0196eff06efc76ef9,
        0xe6ef756ef4d6ef246eefc6eed36eeab6ee836ee5b6ee336ee0b6ede46edbc6ed,
        0x956ed6e6ed466ed1f6ecf86ecd26ecab6ec846ec5e6ec376ec116ebeb6ebc56e,
        0xb9f6eb796eb536eb2e6eb086eae36eabd6ea986ea736ea4e6ea296ea056e9e06,
        0xe9bb6e9976e9736e94e6e92a6e9066e8e26e8be6e89b6e8776e8536e8306e80d,
        0x6e7e96e7c66e7a36e7806e75d6e73b6e7186e6f56e6d36e6b16e68e6e66c6e64,
        0xa6e6286e6066e5e46e5c36e5a16e5806e55e6e53d6e51c6e4fb6e4d96e4b96e4,
        0x986e4776e4566e4366e4156e3f56e3d46e3b46e3946e3746e3546e3346e3146e,
        0x2f56e2d56e2b56e2966e2776e2576e2386e2196e1fa6e1db6e1bc6e19e6e17f6,
        0xe1606e1426e1236e1056e0e76e0c96e0ab6e08d6e06f6e0516e0336e0156dff8,
        0x6dfda6dfbd6df9f6df826df656df486df2b6df0e6def16ded46deb76de9b6de7,
        0xe6de626de456de296de0d6ddf16ddd46ddb86dd9d6dd816dd656dd496dd2d6dd,
        0x126dcf66dcdb6dcc06dca46dc896dc6e6dc536dc386dc1d6dc026dbe86dbcd6d,
        0xbb26db986db7d6db636db496db2e6db146dafa6dae06dac66daac6da926da796,
        0xda5f6da456da2c6da126d9f96d9e06d9c76d9ad6d9946d97b6d9626d9496d930,
        0x6d9186d8ff6d8e66d8ce6d8b56d89d6d8856d86c6d8546d83c6d8246d80c6d7f,
        0x46d7dc6d7c46d7ac6d7956d77d6d7666d74e6d7376d71f6d7086d6f16d6da6d6,
        0xc26d6ab6d6946d67e6d6676d6506d6396d6236d60c6d5f56d5df6d5c96d5b26d,
        0x59c6d5866d5706d55a6d5446d52e6d5186d5026d4ec6d4d76d4c16d4ab6d4966,
        0xd4806d46b6d4566d4406d42b6d4166d4016d3ec6d3d76d3c26d3ad6d3986d384,
        0x6d36f6d35a6d3466d3316d31d6d3096d2f46d2e06d2cc6d2b86d2a46d2906d27,
        0xc6d2686d2546d2406d22d6d2196d2056d1f26d1de6d1cb6d1b86d1a46d1916d1,
        0x7e6d16b6d1586d1456d1326d11f6d10c6d0f96d0e66d0d46d0c16d0af6d09c6d,
        0x08a6d0776d0656d0536d0416d02e6d01c6d00a6cff86cfe66cfd46cfc36cfb16,
        0xcf9f6cf8e6cf7c6cf6a6cf596cf476cf366cf256cf146cf026cef16cee06cecf,
        0x6cebe6cead6ce9c6ce8b6ce7b6ce6a6ce596ce496ce386ce286ce176ce076cdf,
        0x76cde66cdd66cdc66cdb66cda66cd966cd866cd766cd666cd566cd466cd376cd,
        0x276cd186cd086ccf96cce96ccda6ccca6ccbb6ccac6cc9d6cc8e6cc7f6cc706c,
        0xc616cc526cc436cc346cc266cc176cc086cbfa6cbeb6cbdd6cbce6cbc06cbb26,
        0xcba36cb956cb876cb796cb6b6cb5d6cb4f6cb416cb336cb256cb186cb0a6cafc,
        0x6caef6cae16cad46cac66cab96caac6ca9e6ca916ca846ca776ca6a6ca5d6ca5,
        0x06ca436ca366ca296ca1d6ca106ca036c9f76c9ea6c9de6c9d16c9c56c9b86c9,
        0xac6c9a06c9946c9886c97c6c96f6c9646c9586c94c6c9406c9346c9286c91d6c,
        0x9116c9056c8fa6c8ee6c8e36c8d86c8cc6c8c16c8b66c8ab6c8a06c8956c88a6,
        0xc87f6c8746c8696c85e6c8536c8496c83e6c8336c8296c81e6c8146c8096c7ff,
        0x6c7f56c7ea6c7e06c7d66c7cc6c7c26c7b86c7ae6c7a46c79a6c7906c7876c77,
        0xd6c7736c76a6c7606c7576c74d6c7446c73b6c7316c7286c71f6c7166c70d6c7,
        0x046c6fb6c6f26c6e96c6e06c6d76c6ce6c6c66c6bd6c6b56c6ac6c6a46c69b6c,
        0x6936c68a6c6826c67a6c6726c66a6c6626c65a6c6526c64a6c6426c63a6c6326,
        0xc62b6c6236c61b6c6146c60c6c6056c5fd6c5f66c5ef6c5e76c5e06c5d96c5d2,
        0x6c5cb6c5c46c5bd6c5b66c5af6c5a96c5a26c59b6c5946c58e6c5876c5816c57,
        0xb6c5746c56e6c5686c5616c55b6c5556c54f6c5496c5436c53d6c5376c5326c5,
        0x2c6c5266c5206c51b6c5156c5106c50a6c5056c5006c4fa6c4f56c4f06c4eb6c,
        0x4e66c4e16c4dc6c4d76c4d26c4cd6c4c96c4c46c4bf6c4bb6c4b66c4b26c4ad6,
        0xc4a96c4a56c4a06c49c6c4986c4946c4906c48c6c4886c4846c4806c47d6c479,
        0x6c4756c4726c46e6c46b6c4676c4646c4606c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c43f6c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c4296c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 195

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
        checkHeight grid (reachTick 145 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 195 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 195 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 195 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 195 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 195 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 195 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P195
