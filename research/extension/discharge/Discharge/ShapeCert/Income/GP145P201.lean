import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3f37a3cd7a38d7a3347a2c47a23f7a1a27a0f27a02f79f5b79e7679d8,
        0x479c8479b7979a63799457981e796f2795c0794897934f79213790d478f9478e,
        0x5378d1278bd178a917895178813786d77859d784647832f781fb780ca77f9d77,
        0xe7177d4977c2377b00779e0778c4777aa776937757f7746f77361772577714f7,
        0x704a76f4876e4976d4d76c5376b5d76a6976978768897679d766b4765cd764e9,
        0x76407763287624a761707609775fc175eed75e1c75d4c75c7f75bb375aea75a2,
        0x37595d7589a757d9757197565b755a0754e67542d75377752c27520e7515d750,
        0xad74fff74f5274ea674dfd74d5474cae74c0874b6474ac274a2174981748e374,
        0x845747aa7470f74676745de74547744b17441d7438a742f774266741d7741487,
        0x40ba7402d73fa273f1773e8e73e0573d7e73cf773c7273bed73b6a73ae773a65,
        0x739e473964738e573867737ea7376d736f273677735fd735847350b734947341,
        0xd733a773331732bd73249731d673164730f2730817301172fa172f3272ec472e,
        0x5772dea72d7e72d1272ca772c3d72bd372b6a72b0272a9a72a33729cc7296672,
        0x9017289c72837727d4727707270e726ab7264a725e97258872528724c97246a7,
        0x240b723ad72350722f3722967223a721df7218472129720cf720757201c71fc3,
        0x71f6b71f1371ebc71e6571e0e71db871d6271d0d71cb871c6371c0f71bbc71b6,
        0x871b1571ac371a7171a1f719ce7197d7192c718dc7188c7183d717ee7179f717,
        0x5171703716b5716687161b715ce7158271536714ea7149f7145471409713bf71,
        0x3757132b712e2712997125071208711c07117871131710e9710a37105c710167,
        0x0fd070f8a70f4570eff70ebb70e7670e3270dee70daa70d6770d2370ce070c9e,
        0x70c5b70c1970bd770b9670b5570b1370ad370a9270a5270a12709d2709927095,
        0x370914708d570896708587081a707dc7079e7076170724706e7706aa7066e706,
        0x31705f5705b97057e7054270507704cc70492704577041d703e3703a97036f70,
        0x336702fc702c37028a7025270219701e1701a9701717013970102700cb700947,
        0x005d700266fff06ffb96ff836ff4d6ff176fee26feac6fe776fe426fe0d6fdd9,
        0x6fda46fd706fd3c6fd086fcd46fca06fc6d6fc3a6fc076fbd46fba16fb6e6fb3,
        0xc6fb0a6fad86faa66fa746fa426fa116f9e06f9af6f97e6f94d6f91c6f8ec6f8,
        0xbc6f88b6f85b6f82c6f7fc6f7cc6f79d6f76e6f73f6f7106f6e16f6b26f6846f,
        0x6556f6276f5f96f5cb6f59d6f5706f5426f5156f4e86f4bb6f48e6f4616f4346,
        0xf4086f3dc6f3af6f3836f3576f32c6f3006f2d46f2a96f27e6f2526f2276f1fd,
        0x6f1d26f1a76f17d6f1526f1286f0fe6f0d46f0aa6f0806f0576f02d6f0046efd,
        0xb6efb26ef896ef606ef376ef0e6eee66eebd6ee956ee6d6ee456ee1d6edf56ed,
        0xce6eda66ed7e6ed576ed306ed096ece26ecbb6ec946ec6e6ec476ec216ebfa6e,
        0xbd46ebae6eb886eb626eb3c6eb176eaf16eacc6eaa66ea816ea5c6ea376ea126,
        0xe9ed6e9c96e9a46e9806e95b6e9376e9136e8ef6e8cb6e8a76e8836e85f6e83c,
        0x6e8186e7f56e7d26e7af6e78c6e7696e7466e7236e7006e6de6e6bb6e6996e67,
        0x76e6546e6326e6106e5ee6e5cd6e5ab6e5896e5686e5466e5256e5046e4e36e4,
        0xc26e4a16e4806e45f6e43e6e41e6e3fd6e3dd6e3bd6e39c6e37c6e35c6e33c6e,
        0x31c6e2fc6e2dd6e2bd6e29e6e27e6e25f6e23f6e2206e2016e1e26e1c36e1a46,
        0xe1866e1676e1486e12a6e10b6e0ed6e0cf6e0b16e0936e0756e0576e0396e01b,
        0x6dffd6dfe06dfc26dfa56df886df6a6df4d6df306df136def66ded96debc6dea,
        0x06de836de666de4a6de2e6de116ddf56ddd96ddbd6dda16dd856dd696dd4d6dd,
        0x316dd166dcfa6dcdf6dcc36dca86dc8d6dc726dc576dc3b6dc216dc066dbeb6d,
        0xbd06dbb56db9b6db806db666db4c6db316db176dafd6dae36dac96daaf6da956,
        0xda7b6da616da486da2e6da156d9fb6d9e26d9c96d9af6d9966d97d6d9646d94b,
        0x6d9326d9196d9016d8e86d8cf6d8b76d89e6d8866d86e6d8556d83d6d8256d80,
        0xd6d7f56d7dd6d7c56d7ad6d7966d77e6d7666d74f6d7376d7206d7096d6f16d6,
        0xda6d6c36d6ac6d6956d67e6d6676d6506d63a6d6236d60c6d5f66d5df6d5c96d,
        0x5b36d59c6d5866d5706d55a6d5446d52e6d5186d5026d4ec6d4d66d4c16d4ab6,
        0xd4966d4806d46b6d4556d4406d42b6d4166d4006d3eb6d3d66d3c16d3ad6d398,
        0x6d3836d36e6d35a6d3456d3316d31c6d3086d2f36d2df6d2cb6d2b76d2a36d28,
        0xf6d27b6d2676d2536d23f6d22b6d2186d2046d1f16d1dd6d1ca6d1b66d1a36d1,
        0x906d17c6d1696d1566d1436d1306d11d6d10a6d0f86d0e56d0d26d0c06d0ad6d,
        0x09a6d0886d0766d0636d0516d03f6d02d6d01a6d0086cff66cfe46cfd36cfc16,
        0xcfaf6cf9d6cf8c6cf7a6cf686cf576cf456cf346cf236cf116cf006ceef6cede,
        0x6cecd6cebc6ceab6ce9a6ce896ce786ce686ce576ce466ce366ce256ce156ce0,
        0x56cdf46cde46cdd46cdc36cdb36cda36cd936cd836cd736cd636cd546cd446cd,
        0x346cd256cd156cd056ccf66cce76ccd76ccc86ccb96cca96cc9a6cc8b6cc7c6c,
        0xc6d6cc5e6cc4f6cc406cc326cc236cc146cc066cbf76cbe86cbda6cbcc6cbbd6,
        0xcbaf6cba16cb926cb846cb766cb686cb5a6cb4c6cb3e6cb306cb236cb156cb07,
        0x6cafa6caec6cade6cad16cac46cab66caa96ca9c6ca8e6ca816ca746ca676ca5,
        0xa6ca4d6ca406ca336ca266ca1a6ca0d6ca006c9f46c9e76c9db6c9ce6c9c26c9,
        0xb56c9a96c99d6c9916c9856c9796c96c6c9616c9556c9496c93d6c9316c9256c,
        0x91a6c90e6c9026c8f76c8eb6c8e06c8d56c8c96c8be6c8b36c8a86c89d6c8926,
        0xc8876c87c6c8716c8666c85b6c8506c8456c83b6c8306c8266c81b6c8116c806,
        0x6c7fc6c7f26c7e76c7dd6c7d36c7c96c7bf6c7b56c7ab6c7a16c7976c78d6c78,
        0x46c77a6c7706c7676c75d6c7546c74a6c7416c7386c72e6c7256c71c6c7136c7,
        0x0a6c7016c6f86c6ef6c6e66c6dd6c6d46c6cc6c6c36c6ba6c6b26c6a96c6a16c,
        0x6986c6906c6886c67f6c6776c66f6c6676c65f6c6576c64f6c6476c63f6c6376,
        0xc6306c6286c6206c6196c6116c60a6c6026c5fb6c5f36c5ec6c5e56c5de6c5d7,
        0x6c5cf6c5c86c5c16c5bb6c5b46c5ad6c5a66c59f6c5996c5926c58b6c5856c57,
        0xe6c5786c5726c56b6c5656c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x2f6c52a6c5246c51e6c5196c5136c50e6c5086c5036c4fe6c4f86c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cb6c4c76c4c26c4bd6c4b96c4b46c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4966c4926c48e6c48a6c4866c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4466c4446c4416c43e6c43c6c4396c4366c4346c4326c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a3fa7a3e07a3ad7a3607a2fc7a2817a1f07a14a7a09079fc479ee879dfc79d0,
        0x379bfe79aed799d2798b0797877965879523793eb792b0791727903278ef178d,
        0xb178c7078b2f789ef788b07877378638784ff783c878294781617803277f0577,
        0xddb77cb477b9077a6f77951778367771e77608774f6773e7772db771d2770cb7,
        0x6fc876ec876dca76ccf76bd776ae2769ef768ff7681276728766407655a76477,
        0x76396762b8761dc761037602c75f5775e8475db375ce575c1875b4e75a86759c,
        0x0758fb7583975778756ba755fd7554275489753d17531c75268751b575104750,
        0x5574fa874efc74e5174da874d0174c5b74bb674b1374a71749d0749317489474,
        0x7f77475c746c27462974592744fc74467743d374340742af7421e7418f741017,
        0x407473fe773f5c73ed273e4973dc173d3a73cb473c2f73bab73b2873aa673a25,
        0x739a473925738a673828737ab7372f736b47363a735c073547734cf73458733e,
        0x27336c732f7732837320f7319d7312b730b97304972fd972f6a72efb72e8d72e,
        0x2072db472d4872cdd72c7272c0872b9f72b3672ace72a66729ff729997293372,
        0x8ce7286972805727a27273f726dc7267b72619725b872558724f8724997243a7,
        0x23dc7237e72321722c4722687220c721b172156720fc720a27204971ff071f97,
        0x71f3f71ee771e9071e3971de371d8d71d3771ce271c8e71c3971be571b9271b3,
        0xf71aec71a9a71a48719f6719a57195571904718b47186471815717c671778717,
        0x2a716dc7168e71641715f4715a87155c71510714c4714797142f713e47139a71,
        0x35071307712bd712757122c711e47119c711547110d710c67107f7103970ff37,
        0x0fad70f6770f2270edd70e9870e5470e1070dcc70d8870d4570d0270cbf70c7d,
        0x70c3a70bf870bb770b7570b3470af370ab270a7270a32709f2709b2709737093,
        0x3708f4708b67087770839707fb707bd707807074270705706c87068c7064f706,
        0x13705d77059c7056070525704ea704af704747043a70400703c67038c7035270,
        0x319702e0702a77026e70235701fd701c57018d701557011e700e6700af700787,
        0x00417000b6ffd46ff9e6ff686ff326fefd6fec76fe926fe5d6fe286fdf36fdbe,
        0x6fd8a6fd566fd226fcee6fcba6fc876fc536fc206fbed6fbba6fb886fb556fb2,
        0x36faf16fabf6fa8d6fa5b6fa2a6f9f86f9c76f9966f9656f9356f9046f8d46f8,
        0xa36f8736f8436f8146f7e46f7b56f7856f7566f7276f6f86f6ca6f69b6f66d6f,
        0x63e6f6106f5e26f5b46f5876f5596f52c6f4fe6f4d16f4a46f4776f44b6f41e6,
        0xf3f26f3c56f3996f36d6f3416f3166f2ea6f2bf6f2936f2686f23d6f2126f1e7,
        0x6f1bc6f1926f1676f13d6f1136f0e96f0bf6f0956f06c6f0426f0196efef6efc,
        0x66ef9d6ef746ef4b6ef236eefa6eed26eea96ee816ee596ee316ee096ede16ed,
        0xba6ed926ed6b6ed446ed1c6ecf56ecce6eca86ec816ec5a6ec346ec0d6ebe76e,
        0xbc16eb9b6eb756eb4f6eb2a6eb046eade6eab96ea946ea6f6ea4a6ea256ea006,
        0xe9db6e9b66e9926e96d6e9496e9256e9016e8dd6e8b96e8956e8716e84e6e82a,
        0x6e8076e7e36e7c06e79d6e77a6e7576e7346e7126e6ef6e6cd6e6aa6e6886e66,
        0x66e6436e6216e5ff6e5de6e5bc6e59a6e5796e5576e5366e5146e4f36e4d26e4,
        0xb16e4906e46f6e44f6e42e6e40d6e3ed6e3cd6e3ac6e38c6e36c6e34c6e32c6e,
        0x30c6e2ed6e2cd6e2ad6e28e6e26e6e24f6e2306e2116e1f26e1d36e1b46e1956,
        0xe1766e1586e1396e11b6e0fc6e0de6e0c06e0a26e0846e0666e0486e02a6e00c,
        0x6dfef6dfd16dfb46df966df796df5c6df3f6df216df046dee86decb6deae6de9,
        0x16de756de586de3c6de1f6de036dde76ddcb6ddaf6dd936dd776dd5b6dd3f6dd,
        0x246dd086dced6dcd16dcb66dc9a6dc7f6dc646dc496dc2e6dc136dbf86dbdd6d,
        0xbc36dba86db8e6db736db596db3e6db246db0a6daf06dad66dabc6daa26da886,
        0xda6e6da556da3b6da216da086d9ef6d9d56d9bc6d9a36d98a6d9716d9586d93f,
        0x6d9266d90d6d8f46d8dc6d8c36d8ab6d8926d87a6d8626d8496d8316d8196d80,
        0x16d7e96d7d16d7b96d7a26d78a6d7726d75b6d7436d72c6d7146d6fd6d6e66d6,
        0xcf6d6b86d6a16d68a6d6736d65c6d6456d62e6d6186d6016d5eb6d5d46d5be6d,
        0x5a76d5916d57b6d5656d54f6d5396d5236d50d6d4f76d4e16d4cc6d4b66d4a06,
        0xd48b6d4756d4606d44b6d4356d4206d40b6d3f66d3e16d3cc6d3b76d3a26d38d,
        0x6d3796d3646d34f6d33b6d3266d3126d2fe6d2e96d2d56d2c16d2ad6d2996d28,
        0x56d2716d25d6d2496d2356d2226d20e6d1fa6d1e76d1d36d1c06d1ad6d1996d1,
        0x866d1736d1606d14d6d13a6d1276d1146d1016d0ee6d0dc6d0c96d0b66d0a46d,
        0x0916d07f6d06c6d05a6d0486d0366d0246d0116cfff6cfed6cfdc6cfca6cfb86,
        0xcfa66cf946cf836cf716cf606cf4e6cf3d6cf2b6cf1a6cf096cef86cee76ced5,
        0x6cec46ceb36cea26ce926ce816ce706ce5f6ce4f6ce3e6ce2e6ce1d6ce0d6cdf,
        0xc6cdec6cddc6cdcc6cdbb6cdab6cd9b6cd8b6cd7b6cd6b6cd5c6cd4c6cd3c6cd,
        0x2c6cd1d6cd0d6ccfe6ccee6ccdf6ccd06ccc06ccb16cca26cc936cc846cc756c,
        0xc666cc576cc486cc396cc2a6cc1c6cc0d6cbfe6cbf06cbe16cbd36cbc46cbb66,
        0xcba86cb996cb8b6cb7d6cb6f6cb616cb536cb456cb376cb296cb1c6cb0e6cb00,
        0x6caf36cae56cad86caca6cabd6caaf6caa26ca956ca886ca7b6ca6d6ca606ca5,
        0x36ca476ca3a6ca2d6ca206ca136ca076c9fa6c9ed6c9e16c9d46c9c86c9bc6c9,
        0xaf6c9a36c9976c98b6c97f6c9736c9666c95b6c94f6c9436c9376c92b6c9206c,
        0x9146c9086c8fd6c8f16c8e66c8da6c8cf6c8c46c8b86c8ad6c8a26c8976c88c6,
        0xc8816c8766c86b6c8606c8566c84b6c8406c8366c82b6c8206c8166c80c6c801,
        0x6c7f76c7ed6c7e26c7d86c7ce6c7c46c7ba6c7b06c7a66c79c6c7926c7896c77,
        0xf6c7756c76c6c7626c7586c74f6c7466c73c6c7336c72a6c7206c7176c70e6c7,
        0x056c6fc6c6f36c6ea6c6e16c6d96c6d06c6c76c6bf6c6b66c6ad6c6a56c69c6c,
        0x6946c68c6c6836c67b6c6736c66b6c6636c65b6c6536c64b6c6436c63b6c6336,
        0xc62c6c6246c61c6c6156c60d6c6066c5fe6c5f76c5f06c5e86c5e16c5da6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b06c5a96c5a36c59c6c5956c58f6c5886c5826c57,
        0xb6c5756c56f6c5686c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2c6c5276c5216c51b6c5166c5106c50b6c5066c5006c4fb6c4f66c4f16c4eb6c,
        0x4e66c4e16c4dc6c4d86c4d36c4ce6c4c96c4c46c4c06c4bb6c4b76c4b26c4ae6,
        0xc4a96c4a56c4a16c49d6c4986c4946c4906c48c6c4886c4846c4816c47d6c479,
        0x6c4756c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 201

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
        checkHeight grid (reachTick 145 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 201 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 201 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 201 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 201 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 201 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 201 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P201
