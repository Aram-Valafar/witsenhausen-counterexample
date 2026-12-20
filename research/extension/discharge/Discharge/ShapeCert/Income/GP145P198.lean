import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797f7797dd797b17977379725796c97965a795de79554794bc794177936,
        0x7792ab791e5791157903e78f5e78e7878d8b78c9978ba278aa7789a8788a6787,
        0xa17869b78592784897837e78272781677805c77f5177e4777d3d77c3477b2c77,
        0xa25779217781d7771a7761a7751b7741e773237722a771337703d76f4a76e597,
        0x6d6976c7c76b9176aa8769c1768dc767fa767197663a7655e76483763aa762d4,
        0x761ff7612c7605c75f8d75ec075df575d2c75c6475b9f75adb75a19759597589,
        0xa757dd7572275669755b1754fb7544675393752e27523275183750d67502b74f,
        0x8174ed874e3174d8b74ce774c4374ba274b0174a62749c4749277488c747f274,
        0x759746c17462b74595745017446e743dc7434b742bb7422c7419e74111740867,
        0x3ffb73f7173ee973e6173dda73d5573cd073c4c73bc973b4773ac573a45739c6,
        0x73947738c97384c737d073755736db73661735e873570734f9734827340c7339,
        0x773323732af7323c731ca73159730e8730787300872f9a72f2c72ebe72e5172d,
        0xe572d7a72d0f72ca572c3b72bd272b6a72b0272a9b72a34729ce729687290472,
        0x89f7283b727d87277572713726b272650725f07259072530724d172473724147,
        0x23b77235a722fd722a172245721ea7218f72135720db720827202971fd171f79,
        0x71f2171eca71e7371e1d71dc771d7271d1c71cc871c7471c2071bcc71b7971b2,
        0x771ad471a8271a31719e07198f7193f718ef7189f7185071801717b271764717,
        0x16716c97167c7162f715e2715967154a714ff714b4714697141f713d47138b71,
        0x341712f8712af712667121e711d67118e7114771100710b9710737102d70fe77,
        0x0fa170f5c70f1770ed270e8d70e4970e0570dc270d7e70d3b70cf870cb670c73,
        0x70c3170bf070bae70b6d70b2c70aeb70aab70a6a70a2a709eb709ab7096c7092,
        0xd708ee708af7087170833707f5707b77077a7073d70700706c3706877064b706,
        0x0f705d3705977055c70521704e6704ab7047170436703fc703c2703897034f70,
        0x316702dd702a47026b70233701fb701c37018b701537011c700e4700ad700777,
        0x0040700096ffd36ff9d6ff676ff316fefc6fec66fe916fe5c6fe276fdf36fdbe,
        0x6fd8a6fd566fd226fcee6fcba6fc876fc546fc216fbee6fbbb6fb886fb566fb2,
        0x46faf26fac06fa8e6fa5c6fa2b6f9fa6f9c86f9986f9676f9366f9066f8d56f8,
        0xa56f8756f8456f8166f7e66f7b76f7876f7586f7296f6fb6f6cc6f69d6f66f6f,
        0x6416f6136f5e56f5b76f5896f55c6f52f6f5016f4d46f4a76f47a6f44e6f4216,
        0xf3f56f3c96f39d6f3716f3456f3196f2ee6f2c26f2976f26c6f2416f2166f1eb,
        0x6f1c06f1966f16b6f1416f1176f0ed6f0c36f0996f0706f0466f01d6eff36efc,
        0xa6efa16ef786ef506ef276eefe6eed66eeae6ee866ee5d6ee366ee0e6ede66ed,
        0xbe6ed976ed706ed486ed216ecfa6ecd36ecac6ec866ec5f6ec396ec126ebec6e,
        0xbc66eba06eb7a6eb546eb2f6eb096eae46eabe6ea996ea746ea4f6ea2a6ea056,
        0xe9e06e9bc6e9976e9736e94f6e92a6e9066e8e26e8be6e89b6e8776e8536e830,
        0x6e80c6e7e96e7c66e7a36e7806e75d6e73a6e7176e6f56e6d26e6b06e68e6e66,
        0xb6e6496e6276e6056e5e46e5c26e5a06e57f6e55d6e53c6e51a6e4f96e4d86e4,
        0xb76e4966e4756e4556e4346e4146e3f36e3d36e3b36e3926e3726e3526e3326e,
        0x3136e2f36e2d36e2b46e2946e2756e2556e2366e2176e1f86e1d96e1ba6e19b6,
        0xe17d6e15e6e1406e1216e1036e0e46e0c66e0a86e08a6e06c6e04e6e0306e013,
        0x6dff56dfd86dfba6df9d6df7f6df626df456df286df0b6deee6ded16deb46de9,
        0x86de7b6de5f6de426de266de0a6dded6ddd16ddb56dd996dd7d6dd626dd466dd,
        0x2a6dd0f6dcf36dcd86dcbc6dca16dc866dc6b6dc506dc356dc1a6dbff6dbe46d,
        0xbc96dbaf6db946db7a6db5f6db456db2b6db116daf66dadc6dac26daa96da8f6,
        0xda756da5b6da426da286da0f6d9f56d9dc6d9c36d9a96d9906d9776d95e6d945,
        0x6d92c6d9146d8fb6d8e26d8ca6d8b16d8996d8806d8686d8506d8386d8206d80,
        0x86d7f06d7d86d7c06d7a86d7906d7796d7616d74a6d7326d71b6d7046d6ec6d6,
        0xd56d6be6d6a76d6906d6796d6626d64c6d6356d61e6d6086d5f16d5db6d5c46d,
        0x5ae6d5986d5816d56b6d5556d53f6d5296d5136d4fd6d4e86d4d26d4bc6d4a76,
        0xd4916d47c6d4666d4516d43c6d4276d4116d3fc6d3e76d3d26d3bd6d3a96d394,
        0x6d37f6d36a6d3566d3416d32d6d3186d3046d2f06d2db6d2c76d2b36d29f6d28,
        0xb6d2776d2636d24f6d23c6d2286d2146d2016d1ed6d1da6d1c66d1b36d1a06d1,
        0x8c6d1796d1666d1536d1406d12d6d11a6d1076d0f46d0e26d0cf6d0bc6d0aa6d,
        0x0976d0856d0736d0606d04e6d03c6d02a6d0186d0056cff36cfe26cfd06cfbe6,
        0xcfac6cf9a6cf896cf776cf666cf546cf436cf316cf206cf0f6cefe6ceec6cedb,
        0x6ceca6ceb96cea86ce986ce876ce766ce656ce556ce446ce336ce236ce126ce0,
        0x26cdf26cde26cdd16cdc16cdb16cda16cd916cd816cd716cd616cd516cd426cd,
        0x326cd226cd136cd036ccf46cce46ccd56ccc66ccb76cca76cc986cc896cc7a6c,
        0xc6b6cc5c6cc4d6cc3e6cc306cc216cc126cc046cbf56cbe76cbd86cbca6cbbb6,
        0xcbad6cb9f6cb916cb826cb746cb666cb586cb4a6cb3d6cb2f6cb216cb136cb06,
        0x6caf86caea6cadd6cacf6cac26cab56caa76ca9a6ca8d6ca806ca736ca666ca5,
        0x96ca4c6ca3f6ca326ca256ca186ca0c6c9ff6c9f26c9e66c9d96c9cd6c9c16c9,
        0xb46c9a86c99c6c98f6c9836c9776c96b6c95f6c9536c9486c93c6c9306c9246c,
        0x9196c90d6c9016c8f66c8ea6c8df6c8d46c8c86c8bd6c8b26c8a76c89c6c8916,
        0xc8856c87b6c8706c8656c85a6c84f6c8456c83a6c82f6c8256c81a6c8106c805,
        0x6c7fb6c7f16c7e76c7dc6c7d26c7c86c7be6c7b46c7aa6c7a06c7966c78d6c78,
        0x36c7796c7706c7666c75d6c7536c74a6c7406c7376c72e6c7246c71b6c7126c7,
        0x096c7006c6f76c6ee6c6e56c6dc6c6d46c6cb6c6c26c6ba6c6b16c6a96c6a06c,
        0x6986c68f6c6876c67f6c6776c66e6c6666c65e6c6566c64e6c6466c63f6c6376,
        0xc62f6c6276c6206c6186c6116c6096c6026c5fa6c5f36c5ec6c5e46c5dd6c5d6,
        0x6c5cf6c5c86c5c16c5ba6c5b36c5ac6c5a66c59f6c5986c5926c58b6c5856c57,
        0xe6c5786c5716c56b6c5656c55f6c5596c5526c54c6c5466c5406c53b6c5356c5,
        0x2f6c5296c5246c51e6c5186c5136c50d6c5086c5036c4fd6c4f86c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cb6c4c76c4c26c4bd6c4b96c4b46c4b06,
        0xc4ab6c4a76c4a36c49f6c49a6c4966c4926c48e6c48a6c4866c4826c47f6c47b,
        0x6c4776c4746c4706c46c6c4696c4666c4626c45f6c45c6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4446c4416c43e6c43c6c4396c4366c4346c4326c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fc797ea797c7797927974c796f7796917961c795997950879469793be7930,
        0x8792477917d790a978fcd78eea78e0178d1178c1c78b2378a277892678822787,
        0x1d786157850c78402782f7781ec780e177fd577ecb77dc177cb777baf77aa877,
        0x9a27789e7779b776997759a7749c773a0772a5771ad770b776fc376ed076de07,
        0x6cf276c0676b1c76a347694e7686a76788766a9765cb764f0764167633e76269,
        0x76195760c375ff475f2675e5a75d9075cc775c0175b3c75a7a759b8758f97583,
        0xb7577f756c57560d75556754a0753ec7533a75289751da7512c7508074fd574f,
        0x2c74e8474dde74d3874c9574bf274b5174ab174a1374976748d97483f747a574,
        0x70d74676745e07454b744b774424743937430274273741e574158740cb740407,
        0x3fb673f2d73ea573e1d73d9773d1273c8d73c0a73b8873b0673a8573a0573986,
        0x739087388b7380e73792737187369e73624735ac73534734bd73447733d27335,
        0xd732e973276732037319173120730b07304072fd172f6372ef572e8872e1b72d,
        0xb072d4472cda72c7072c0772b9e72b3672ace72a6772a017299b72936728d172,
        0x86d7280a727a772744726e27268172620725c07256072501724a272443723e67,
        0x23887232b722cf7227372218721bd7216272108720af7205671ffd71fa571f4d,
        0x71ef571e9e71e4871df271d9c71d4771cf271c9e71c4a71bf671ba371b5071af,
        0xd71aab71a5a71a08719b77196771917718c77187771828717da7178b7173d716,
        0xef716a27165571609715bc7157071525714d97148e71444713f9713af7136671,
        0x31c712d37128b71242711fa711b27116b71123710dd71096710507100a70fc47,
        0x0f7e70f3970ef470eb070e6b70e2770de370da070d5d70d1a70cd770c9570c52,
        0x70c1070bcf70b8d70b4c70b0b70acb70a8a70a4a70a0a709cb7098b7094c7090,
        0xd708cf708907085270814707d6707997075b7071e706e2706a5706697062d705,
        0xf1705b5705797053e70503704c87048e7045370419703df703a57036c7033370,
        0x2f9702c0702887024f70217701df701a77016f7013770100700c9700927005b7,
        0x00256ffee6ffb86ff826ff4c6ff166fee16feac6fe776fe426fe0d6fdd86fda4,
        0x6fd706fd3c6fd086fcd46fca16fc6d6fc3a6fc076fbd46fba26fb6f6fb3d6fb0,
        0xb6fad96faa76fa756fa446fa126f9e16f9b06f97f6f94e6f91e6f8ed6f8bd6f8,
        0x8d6f85d6f82d6f7fe6f7ce6f79f6f7706f7416f7126f6e36f6b56f6866f6586f,
        0x62a6f5fc6f5ce6f5a06f5736f5456f5186f4eb6f4be6f4916f4646f4386f40b6,
        0xf3df6f3b36f3876f35b6f32f6f3036f2d86f2ac6f2816f2566f22b6f2006f1d6,
        0x6f1ab6f1806f1566f12c6f1026f0d86f0ae6f0846f05b6f0316f0086efdf6efb,
        0x66ef8d6ef646ef3b6ef136eeea6eec26ee9a6ee716ee496ee226edfa6edd26ed,
        0xab6ed836ed5c6ed356ed0e6ece76ecc06ec996ec736ec4c6ec266ebff6ebd96e,
        0xbb36eb8d6eb676eb426eb1c6eaf66ead16eaac6ea866ea616ea3c6ea186e9f36,
        0xe9ce6e9a96e9856e9616e93c6e9186e8f46e8d06e8ac6e8896e8656e8426e81e,
        0x6e7fb6e7d76e7b46e7916e76e6e74c6e7296e7066e6e46e6c16e69f6e67c6e65,
        0xa6e6386e6166e5f46e5d36e5b16e58f6e56e6e54c6e52b6e50a6e4e96e4c86e4,
        0xa76e4866e4656e4446e4246e4036e3e36e3c36e3a26e3826e3626e3426e3226e,
        0x3036e2e36e2c36e2a46e2846e2656e2466e2276e2086e1e96e1ca6e1ab6e18c6,
        0xe16d6e14f6e1306e1126e0f46e0d56e0b76e0996e07b6e05d6e03f6e0226e004,
        0x6dfe66dfc96dfab6df8e6df716df546df366df196defd6dee06dec36dea66de8,
        0xa6de6d6de506de346de186ddfc6dddf6ddc36dda76dd8b6dd706dd546dd386dd,
        0x1c6dd016dce56dcca6dcaf6dc936dc786dc5d6dc426dc276dc0c6dbf16dbd76d,
        0xbbc6dba16db876db6d6db526db386db1e6db036dae96dacf6dab56da9c6da826,
        0xda686da4e6da356da1b6da026d9e96d9cf6d9b66d99d6d9846d96b6d9526d939,
        0x6d9206d9076d8ef6d8d66d8be6d8a56d88d6d8746d85c6d8446d82c6d8146d7f,
        0xc6d7e46d7cc6d7b46d79c6d7856d76d6d7566d73e6d7276d70f6d6f86d6e16d6,
        0xca6d6b36d69c6d6856d66e6d6576d6406d62a6d6136d5fc6d5e66d5cf6d5b96d,
        0x5a36d58d6d5766d5606d54a6d5346d51e6d5086d4f36d4dd6d4c76d4b26d49c6,
        0xd4876d4716d45c6d4466d4316d41c6d4076d3f26d3dd6d3c86d3b36d39e6d389,
        0x6d3756d3606d34c6d3376d3236d30e6d2fa6d2e66d2d16d2bd6d2a96d2956d28,
        0x16d26d6d2596d2456d2326d21e6d20a6d1f76d1e36d1d06d1bd6d1a96d1966d1,
        0x836d1706d15c6d1496d1366d1246d1116d0fe6d0eb6d0d86d0c66d0b36d0a16d,
        0x08e6d07c6d0696d0576d0456d0336d0216d00e6cffc6cfeb6cfd96cfc76cfb56,
        0xcfa36cf926cf806cf6e6cf5d6cf4b6cf3a6cf296cf176cf066cef56cee46ced3,
        0x6cec26ceb16cea06ce8f6ce7e6ce6e6ce5d6ce4c6ce3c6ce2b6ce1b6ce0a6cdf,
        0xa6cdea6cdd96cdc96cdb96cda96cd996cd896cd796cd696cd596cd4a6cd3a6cd,
        0x2a6cd1b6cd0b6ccfc6ccec6ccdd6cccd6ccbe6ccaf6cca06cc916cc826cc736c,
        0xc646cc556cc466cc376cc286cc1a6cc0b6cbfc6cbee6cbdf6cbd16cbc36cbb46,
        0xcba66cb986cb8a6cb7b6cb6d6cb5f6cb516cb446cb366cb286cb1a6cb0c6caff,
        0x6caf16cae46cad66cac96cabb6caae6caa16ca936ca866ca796ca6c6ca5f6ca5,
        0x26ca456ca386ca2b6ca1f6ca126ca056c9f96c9ec6c9e06c9d36c9c76c9ba6c9,
        0xae6c9a26c9966c9896c97d6c9716c9656c9596c94d6c9426c9366c92a6c91e6c,
        0x9136c9076c8fc6c8f06c8e56c8d96c8ce6c8c36c8b76c8ac6c8a16c8966c88b6,
        0xc8806c8756c86a6c85f6c8556c84a6c83f6c8356c82a6c8206c8156c80b6c800,
        0x6c7f66c7ec6c7e16c7d76c7cd6c7c36c7b96c7af6c7a56c79b6c7926c7886c77,
        0xe6c7746c76b6c7616c7586c74e6c7456c73c6c7326c7296c7206c7176c70e6c7,
        0x056c6fc6c6f36c6ea6c6e16c6d86c6cf6c6c76c6be6c6b56c6ad6c6a46c69c6c,
        0x6946c68b6c6836c67b6c6736c66a6c6626c65a6c6526c64a6c6436c63b6c6336,
        0xc62b6c6246c61c6c6146c60d6c6056c5fe6c5f76c5ef6c5e86c5e16c5da6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b06c5a96c5a26c59c6c5956c58e6c5886c5816c57,
        0xb6c5756c56e6c5686c5626c55c6c5556c54f6c5496c5436c53e6c5386c5326c5,
        0x2c6c5266c5216c51b6c5166c5106c50b6c5056c5006c4fb6c4f66c4f06c4eb6c,
        0x4e66c4e16c4dc6c4d76c4d26c4ce6c4c96c4c46c4c06c4bb6c4b76c4b26c4ae6,
        0xc4a96c4a56c4a16c49c6c4986c4946c4906c48c6c4886c4846c4816c47d6c479,
        0x6c4756c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 198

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
        checkHeight grid (reachTick 145 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 198 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 198 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 198 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 198 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 198 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 198 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P198
