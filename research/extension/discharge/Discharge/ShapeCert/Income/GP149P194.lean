import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787fc787f1787df787c6787a57877e7874f7871b786df7869d786547860,
        0x6785b178557784f77849278427783b878344782cc7824f781cf7814b780c3780,
        0x3777fa977f1777e8377dec77d5377cb777c1a77b7b77ada77a3777993778ee77,
        0x848777a1776f87764f775a6774fc77451773a6772fb77250771a4770f97704d7,
        0x6fa276ef776e4d76da276cf876c4e76ba476afb76a53769ab769047685d767b7,
        0x767127666d765c97652676483763e176340762a07620176162760c47602775f8,
        0xb75ef075e5575dbc75d2375c8b75bf475b5e75ac875a34759a07590d7587b757,
        0xea7575a756cb7563c755af75522754967540b75380752f77526e751e67515f75,
        0x0d97505374fcf74f4b74ec874e4674dc474d4474cc474c4474bc674b4874acb7,
        0x4a4f749d474959748df74865747ed74775746fe74687746117459c74528744b4,
        0x74441743ce7435c742eb7427a7420b7419b7412d740be7405173fe473f7873f0,
        0xc73ea173e3773dcd73d6373cfb73c9373c2b73bc473b5d73af773a9273a2d739,
        0xc973965739017389f7383c737db7377973719736b873659735f97359a7353c73,
        0x4de7348173424733c87336c73310732b57325a73200731a67314d730f47309c7,
        0x304472fec72f9572f3e72ee872e9272e3d72de772d9372d3e72cea72c9772c44,
        0x72bf172b9e72b4c72afb72aaa72a5972a08729b87296872919728ca7287b7282,
        0xc727de7279172743726f6726aa7265d72611725c67257a7252f724e47249a724,
        0x5072406723bd723747232b722e27229a722527220a721c37217c72135720ef72,
        0x0a9720637201d71fd871f9371f4e71f0a71ec671e8271e3e71dfb71db871d757,
        0x1d3271cf071cae71c6c71c2a71be971ba871b6771b2771ae671aa671a6771a27,
        0x719e8719a97196a7192b718ed718af7187171833717f6717b97177c7173f7170,
        0x3716c67168a7164e71613715d77159c7156171526714ec714b2714787143e714,
        0x04713ca71391713587131f712e6712ae712767123e71206711ce711977115f71,
        0x128710f1710ba710847104e7101770fe170fac70f7670f4170f0b70ed670ea17,
        0x0e6d70e3870e0470dd070d9c70d6870d3470d0170cce70c9a70c6770c3570c02,
        0x70bd070b9d70b6b70b3970b0770ad670aa470a7370a4270a11709e0709af7097,
        0xf7094f7091e708ee708be7088f7085f7083070800707d1707a27077470745707,
        0x16706e8706ba7068c7065e7063070602705d5705a77057a7054d70520704f370,
        0x4c67049a7046e7044170415703e9703bd70392703667033b7030f702e4702b97,
        0x028e70263702397020e701e4701b97018f701657013b70111700e8700be70095,
        0x7006c70042700196fff16ffc86ff9f6ff776ff4e6ff266fefe6fed66feae6fe8,
        0x66fe5e6fe366fe0f6fde86fdc06fd996fd726fd4b6fd246fcfe6fcd76fcb16fc,
        0x8a6fc646fc3e6fc186fbf26fbcc6fba76fb816fb5b6fb366fb116faec6fac76f,
        0xaa26fa7d6fa586fa346fa0f6f9eb6f9c66f9a26f97e6f95a6f9366f9126f8ef6,
        0xf8cb6f8a76f8846f8616f83e6f81a6f7f76f7d56f7b26f78f6f76c6f74a6f728,
        0x6f7056f6e36f6c16f69f6f67d6f65b6f6396f6186f5f66f5d56f5b36f5926f57,
        0x16f5506f52f6f50e6f4ed6f4cc6f4ac6f48b6f46b6f44a6f42a6f40a6f3ea6f3,
        0xca6f3aa6f38a6f36a6f34b6f32b6f30b6f2ec6f2cd6f2ae6f28e6f26f6f2506f,
        0x2316f2136f1f46f1d56f1b76f1986f17a6f15c6f13d6f11f6f1016f0e36f0c56,
        0xf0a86f08a6f06c6f04f6f0316f0146eff66efd96efbc6ef9f6ef826ef656ef48,
        0x6ef2b6ef0f6eef26eed66eeb96ee9d6ee816ee646ee486ee2c6ee106edf46edd,
        0x86edbd6eda16ed856ed6a6ed4e6ed336ed186ecfc6ece16ecc66ecab6ec906ec,
        0x756ec5b6ec406ec256ec0b6ebf06ebd66ebbb6eba16eb876eb6d6eb536eb396e,
        0xb1f6eb056eaeb6ead16eab86ea9e6ea856ea6b6ea526ea396ea1f6ea066e9ed6,
        0xe9d46e9bb6e9a26e9896e9716e9586e93f6e9276e90e6e8f66e8de6e8c56e8ad,
        0x6e8956e87d6e8656e84d6e8356e81d6e8066e7ee6e7d66e7bf6e7a76e7906e77,
        0x96e7616e74a6e7336e71c6e7056e6ee6e6d76e6c06e6a96e6936e67c6e6656e6,
        0x4f6e6386e6226e60c6e5f56e5df6e5c96e5b36e59d6e5876e5716e55b6e5466e,
        0x5306e51a6e5056e4ef6e4da6e4c46e4af6e49a6e4846e46f6e45a6e4456e4306,
        0xe41b6e4066e3f26e3dd6e3c86e3b46e39f6e38b6e3766e3626e34d6e3396e325,
        0x6e3116e2fd6e2e96e2d56e2c16e2ad6e2996e2856e2726e25e6e24b6e2376e22,
        0x46e2106e1fd6e1ea6e1d66e1c36e1b06e19d6e18a6e1776e1646e1526e13f6e1,
        0x2c6e1196e1076e0f46e0e26e0cf6e0bd6e0ab6e0986e0866e0746e0626e0506e,
        0x03e6e02c6e01a6e0086dff76dfe56dfd36dfc26dfb06df9f6df8d6df7c6df6b6,
        0xdf596df486df376df266df156df046def36dee26ded16dec06deb06de9f6de8e,
        0x6de7e6de6d6de5d6de4c6de3c6de2c6de1c6de0b6ddfb6ddeb6dddb6ddcb6ddb,
        0xb6ddab6dd9b6dd8c6dd7c6dd6c6dd5d6dd4d6dd3e6dd2e6dd1f6dd0f6dd006dc,
        0xf16dce26dcd36dcc46dcb46dca56dc976dc886dc796dc6a6dc5b6dc4d6dc3e6d,
        0xc2f6dc216dc136dc046dbf66dbe76dbd96dbcb6dbbd6dbaf6dba16db936db856,
        0xdb776db696db5b6db4d6db406db326db246db176db096dafc6daef6dae16dad4,
        0x6dac76dab96daac6da9f6da926da856da786da6b6da5e6da526da456da386da2,
        0xc6da1f6da126da066d9fa6d9ed6d9e16d9d56d9c86d9bc6d9b06d9a46d9986d9,
        0x8c6d9806d9746d9686d95c6d9516d9456d9396d92e6d9226d9176d90b6d9006d,
        0x8f46d8e96d8de6d8d36d8c86d8bd6d8b16d8a66d89c6d8916d8866d87b6d8706,
        0xd8666d85b6d8506d8466d83b6d8316d8266d81c6d8126d8076d7fd6d7f36d7e9,
        0x6d7df6d7d56d7cb6d7c16d7b76d7ad6d7a46d79a6d7906d7876d77d6d7746d76,
        0xa6d7616d7576d74e6d7456d73c6d7326d7296d7206d7176d70e6d7056d6fc6d6,
        0xf46d6eb6d6e26d6d96d6d16d6c86d6c06d6b76d6af6d6a66d69e6d6966d68e6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64e6d6466d63e6d6366d62f6d6276,
        0xd6206d6186d6116d6096d6026d5fb6d5f36d5ec6d5e56d5de6d5d76d5d06d5c9,
        0x6d5c26d5bb6d5b56d5ae6d5a76d5a16d59a6d5946d58d6d5876d5806d57a6d57,
        0x46d56d6d5676d5616d55b6d5556d54f6d5496d5436d53d6d5386d5326d52c6d5,
        0x276d5216d51c6d5166d5116d50b6d5066d5016d4fc6d4f66d4f16d4ec6d4e76d,
        0x4e26d4dd6d4d96d4d46d4cf6d4ca6d4c66d4c16d4bd6d4b86d4b46d4af6d4ab6,
        0xd4a76d4a26d49e6d49a6d4966d4926d48e6d48a6d4866d4836d47f6d47b6d478,
        0x6d4746d4706d46d6d4696d4666d4636d4606d45c6d4596d4566d4536d4506d44,
        0xd6d44a6d4476d4446d4426d43f6d43c6d43a6d4376d4356d4336d4306d42e6d4,
        0x2c6d4296d4276d4256d4236d4216d41f6d41d6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40a6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fe787f7787e8787d2787b5787927876778735786fd786be786787862d785d,
        0xb7858478527784c47845c783f07837e783087828d7820f7818d781067807d77f,
        0xf077f6077ecd77e3777d9f77d0577c6877bca77b2a77a88779e5779407789b77,
        0x7f47774c776a3775fa77550774a6773fb77350772a5771fa7714e770a376ff77,
        0x6f4c76ea176df776d4c76ca276bf976b4f76aa7769ff76957768b07680a76764,
        0x766bf7661b76577764d47643276391762f076250761b1761137607575fd975f3,
        0xd75ea275e0875d6f75cd775c3f75ba975b1375a7e759ea75957758c475833757,
        0xa27571275683755f575568754db75450753c57533b752b27522a751a37511c75,
        0x0967501174f8d74f0974e8774e0574d8474d0374c8474c0574b8774b0974a8d7,
        0x4a11749967491c748a274829747b174739746c27464c745d674562744ed7447a,
        0x744077439574323742b374242741d374164740f5740887401a73fae73f4273ed,
        0x773e6c73e0273d9873d2f73cc673c5f73bf773b9073b2a73ac473a5f739fb739,
        0x9773933738d07386d7380b737aa73749736e87368873629735ca7356b7350d73,
        0x4b073452733f6733997333e732e2732887322d731d37317a73121730c8730707,
        0x301872fc172f6a72f1372ebd72e6772e1272dbd72d6872d1472cc172c6d72c1a,
        0x72bc872b7572b2472ad272a8172a30729e07299072940728f1728a2728547280,
        0x5727b87276a7271d726d07268372637725eb725a0725557250a724bf72475724,
        0x2b723e1723987234f72306722be722767222e721e7721a07215972112720cc72,
        0x0867204071ffb71fb571f7171f2c71ee871ea471e6071e1c71dd971d9671d537,
        0x1d1171ccf71c8d71c4b71c0a71bc971b8871b4771b0771ac671a8771a4771a07,
        0x719c8719897194b7190c718ce718907185271815717d77179a7175d71721716e,
        0x4716a87166c71631715f5715ba7157f7154471509714cf714957145b71421713,
        0xe7713ae713757133c71303712ca712927125a71222711ea711b27117b7114471,
        0x10d710d67109f710697103270ffc70fc770f9170f5b70f2670ef170ebc70e877,
        0x0e5370e1e70dea70db670d8270d4e70d1b70ce770cb470c8170c4e70c1b70be9,
        0x70bb670b8470b5270b2070aef70abd70a8c70a5a70a29709f9709c8709977096,
        0x77093670906708d6708a7708777084770818707e9707ba7078b7075c7072e706,
        0xff706d1706a3706757064770619705eb705be7059170563705367050a704dd70,
        0x4b070484704577042b703ff703d3703a77037c7035070325702fa702ce702a37,
        0x02797024e70223701f9701ce701a47017a7015070126700fd700d3700aa70080,
        0x700577002e700056ffdc6ffb36ff8b6ff626ff3a6ff126feea6fec26fe9a6fe7,
        0x26fe4a6fe236fdfb6fdd46fdad6fd866fd5f6fd386fd116fcea6fcc46fc9d6fc,
        0x776fc516fc2b6fc056fbdf6fbb96fb946fb6e6fb496fb236fafe6fad96fab46f,
        0xa8f6fa6a6fa466fa216f9fd6f9d86f9b46f9906f96c6f9486f9246f9006f8dd6,
        0xf8b96f8966f8726f84f6f82c6f8096f7e66f7c36f7a06f77e6f75b6f7396f716,
        0x6f6f46f6d26f6b06f68e6f66c6f64a6f6286f6076f5e56f5c46f5a36f5816f56,
        0x06f53f6f51e6f4fd6f4dd6f4bc6f49b6f47b6f45a6f43a6f41a6f3fa6f3da6f3,
        0xba6f39a6f37a6f35a6f33b6f31b6f2fc6f2dc6f2bd6f29e6f27f6f2606f2416f,
        0x2226f2036f1e56f1c66f1a86f1896f16b6f14d6f12e6f1106f0f26f0d46f0b66,
        0xf0996f07b6f05d6f0406f0226f0056efe86efcb6efae6ef916ef746ef576ef3a,
        0x6ef1d6ef016eee46eec76eeab6ee8f6ee726ee566ee3a6ee1e6ee026ede66edc,
        0xb6edaf6ed936ed786ed5c6ed416ed256ed0a6ecef6ecd46ecb96ec9e6ec836ec,
        0x686ec4d6ec336ec186ebfd6ebe36ebc96ebae6eb946eb7a6eb606eb466eb2c6e,
        0xb126eaf86eade6eac56eaab6ea916ea786ea5f6ea456ea2c6ea136e9fa6e9e16,
        0xe9c86e9af6e9966e97d6e9646e94c6e9336e91b6e9026e8ea6e8d26e8b96e8a1,
        0x6e8896e8716e8596e8416e8296e8116e7fa6e7e26e7cb6e7b36e79c6e7846e76,
        0xd6e7566e73e6e7276e7106e6f96e6e26e6cb6e6b56e69e6e6876e6716e65a6e6,
        0x446e62d6e6176e6016e5ea6e5d46e5be6e5a86e5926e57c6e5666e5506e53b6e,
        0x5256e50f6e4fa6e4e46e4cf6e4ba6e4a46e48f6e47a6e4656e4506e43b6e4266,
        0xe4116e3fc6e3e76e3d36e3be6e3a96e3956e3806e36c6e3586e3436e32f6e31b,
        0x6e3076e2f36e2df6e2cb6e2b76e2a36e28f6e27c6e2686e2546e2416e22d6e21,
        0xa6e2076e1f36e1e06e1cd6e1ba6e1a76e1946e1816e16e6e15b6e1486e1356e1,
        0x236e1106e0fe6e0eb6e0d96e0c66e0b46e0a26e08f6e07d6e06b6e0596e0476e,
        0x0356e0236e0116e0006dfee6dfdc6dfca6dfb96dfa76df966df856df736df626,
        0xdf516df406df2e6df1d6df0c6defb6deea6deda6dec96deb86dea76de976de86,
        0x6de766de656de556de446de346de246de136de036ddf36dde36ddd36ddc36ddb,
        0x36dda36dd946dd846dd746dd656dd556dd456dd366dd276dd176dd086dcf96dc,
        0xe96dcda6dccb6dcbc6dcad6dc9e6dc8f6dc806dc716dc636dc546dc456dc376d,
        0xc286dc1a6dc0b6dbfd6dbef6dbe06dbd26dbc46dbb66dba86db9a6db8c6db7e6,
        0xdb706db626db546db466db396db2b6db1e6db106db036daf56dae86dadb6dacd,
        0x6dac06dab36daa66da996da8c6da7f6da726da656da586da4b6da3f6da326da2,
        0x56da196da0c6da006d9f36d9e76d9db6d9ce6d9c26d9b66d9aa6d99e6d9926d9,
        0x866d97a6d96e6d9626d9576d94b6d93f6d9346d9286d91c6d9116d9066d8fa6d,
        0x8ef6d8e46d8d86d8cd6d8c26d8b76d8ac6d8a16d8966d88b6d8806d8766d86b6,
        0xd8606d8566d84b6d8406d8366d82c6d8216d8176d80d6d8026d7f86d7ee6d7e4,
        0x6d7da6d7d06d7c66d7bc6d7b26d7a96d79f6d7956d78b6d7826d7786d76f6d76,
        0x56d75c6d7536d7496d7406d7376d72e6d7256d71c6d7136d70a6d7016d6f86d6,
        0xef6d6e66d6de6d6d56d6cd6d6c46d6bb6d6b36d6ab6d6a26d69a6d6926d6896d,
        0x6816d6796d6716d6696d6616d6596d6516d64a6d6426d63a6d6336d62b6d6236,
        0xd61c6d6146d60d6d6066d5fe6d5f76d5f06d5e96d5e26d5db6d5d46d5cd6d5c6,
        0x6d5bf6d5b86d5b16d5ab6d5a46d59d6d5976d5906d58a6d5836d57d6d5776d57,
        0x16d56a6d5646d55e6d5586d5526d54c6d5466d5406d53b6d5356d52f6d5296d5,
        0x246d51e6d5196d5136d50e6d5096d5036d4fe6d4f96d4f46d4ef6d4ea6d4e56d,
        0x4e06d4db6d4d66d4d16d4cd6d4c86d4c36d4bf6d4ba6d4b66d4b16d4ad6d4a96,
        0xd4a56d4a06d49c6d4986d4946d4906d48c6d4886d4846d4816d47d6d4796d476,
        0x6d4726d46f6d46b6d4686d4646d4616d45e6d45b6d4586d4546d4516d44e6d44,
        0xc6d4496d4466d4436d4406d43e6d43b6d4396d4366d4346d4316d42f6d42d6d4,
        0x2b6d4286d4266d4246d4226d4206d41e6d41d6d41b6d4196d4176d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 194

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
        checkHeight grid (reachTick 149 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 194 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 194 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 194 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 194 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 194 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P194
