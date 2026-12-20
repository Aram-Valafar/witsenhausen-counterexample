import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3eb7b3ab7b3417b2b07b1fa7b1237b0297af157ade67aca17ab487a9e,
        0x07a86a7a6e87a55d7a3cc7a2367a09e79f0379d6779bcc79a337989b79706795,
        0x74793e67925c790d678f5478dd878c6078aee7897f78817786b378554783fb78,
        0x2a6781567800b77ec577d8377c4677b0e779da778aa7777f7765877535774167,
        0x72fb771e4770d176fc176eb676dad76ca876ba776aa9769ae768b6767c1766d0,
        0x765e1764f57640d7632676243761627608475fa975ed075df975d2575c5375b8,
        0x475ab6759eb759227585c75797756d4756147555575498753dd753247526d751,
        0xb8751047505274fa274ef374e4674d9b74cf174c4974ba374afd74a5a749b774,
        0x91674877747d97473c746a1746067456e744d674440743ab7431774284741f27,
        0x4162740d37404573fb873f2c73ea173e1773d8e73d0673c8073bfa73b7573af1,
        0x73a6e739ec7396b738eb7386c737ee73770736f473678735fd735837350a7349,
        0x27341a733a37332d732b873243731d07315c730ea730797300872f9872f2872e,
        0xba72e4c72dde72d7172d0572c9a72c2f72bc572b5c72af372a8a72a23729bc72,
        0x955728ef7288a72825727c17275e726fb7269872636725d57257472514724b47,
        0x2455723f6723987233a722dd7228072224721c87216d72112720b77205e72004,
        0x71fab71f5371efa71ea371e4c71df571d9f71d4971cf371c9e71c4971bf571ba,
        0x171b4e71afb71aa871a5671a04719b37196271911718c17187171821717d2717,
        0x8371735716e7716997164b715fe715b27156571519714ce7148271437713ec71,
        0x3a2713587130e712c57127c71233711eb711a37115b71113710cc710857103e7,
        0x0ff870fb270f6c70f2770ee270e9d70e5870e1470dd070d8c70d4970d0570cc2,
        0x70c8070c3d70bfb70bb970b7870b3670af570ab470a7470a34709f4709b47097,
        0x470935708f6708b7708787083a707fc707be707807074370706706c97068c706,
        0x4f70613705d77059b7056070524704e9704ae7047370439703ff703c47038b70,
        0x35170317702de702a57026c70234701fb701c37018b701537011b700e4700ad7,
        0x00767003f700086ffd26ff9b6ff656ff2f6fefa6fec46fe8f6fe5a6fe256fdf0,
        0x6fdbb6fd876fd526fd1e6fcea6fcb76fc836fc506fc1c6fbe96fbb66fb846fb5,
        0x16fb1f6faed6faba6fa896fa576fa256f9f46f9c36f9926f9616f9306f8ff6f8,
        0xcf6f89f6f86f6f83f6f80f6f7df6f7b06f7806f7516f7226f6f36f6c46f6966f,
        0x6676f6396f60b6f5dd6f5af6f5816f5546f5266f4f96f4cc6f49f6f4726f4456,
        0xf4186f3ec6f3c06f3936f3676f33b6f3106f2e46f2b96f28d6f2626f2376f20c,
        0x6f1e16f1b66f18c6f1616f1376f10d6f0e36f0b96f08f6f0656f03c6f0126efe,
        0x96efc06ef966ef6e6ef456ef1c6eef36eecb6eea36ee7a6ee526ee2a6ee026ed,
        0xdb6edb36ed8b6ed646ed3d6ed166ecee6ecc86eca16ec7a6ec536ec2d6ec066e,
        0xbe06ebba6eb946eb6e6eb486eb226eafd6ead76eab26ea8d6ea676ea426ea1d6,
        0xe9f96e9d46e9af6e98b6e9666e9426e91e6e8f96e8d56e8b26e88e6e86a6e846,
        0x6e8236e7ff6e7dc6e7b96e7966e7736e7506e72d6e70a6e6e86e6c56e6a36e68,
        0x06e65e6e63c6e61a6e5f86e5d66e5b46e5936e5716e5506e52e6e50d6e4ec6e4,
        0xcb6e4aa6e4896e4686e4476e4276e4066e3e56e3c56e3a56e3856e3656e3456e,
        0x3256e3056e2e56e2c56e2a66e2866e2676e2486e2286e2096e1ea6e1cb6e1ac6,
        0xe18d6e16f6e1506e1326e1136e0f56e0d66e0b86e09a6e07c6e05e6e0406e022,
        0x6e0056dfe76dfc96dfac6df8f6df716df546df376df1a6defd6dee06dec36dea,
        0x66de8a6de6d6de516de346de186ddfc6dddf6ddc36dda76dd8b6dd6f6dd536dd,
        0x386dd1c6dd006dce56dcca6dcae6dc936dc786dc5d6dc416dc266dc0c6dbf16d,
        0xbd66dbbb6dba16db866db6c6db516db376db1d6db026dae86dace6dab46da9a6,
        0xda816da676da4d6da346da1a6da016d9e76d9ce6d9b56d99b6d9826d9696d950,
        0x6d9376d91e6d9066d8ed6d8d46d8bc6d8a36d88b6d8726d85a6d8426d82a6d81,
        0x26d7fa6d7e26d7ca6d7b26d79a6d7836d76b6d7536d73c6d7246d70d6d6f66d6,
        0xdf6d6c76d6b06d6996d6826d66b6d6556d63e6d6276d6106d5fa6d5e36d5cd6d,
        0x5b76d5a06d58a6d5746d55e6d5486d5326d51c6d5066d4f06d4da6d4c46d4af6,
        0xd4996d4846d46e6d4596d4446d42e6d4196d4046d3ef6d3da6d3c56d3b06d39b,
        0x6d3866d3726d35d6d3486d3346d31f6d30b6d2f76d2e26d2ce6d2ba6d2a66d29,
        0x26d27e6d26a6d2566d2426d22f6d21b6d2076d1f46d1e06d1cd6d1b96d1a66d1,
        0x936d17f6d16c6d1596d1466d1336d1206d10d6d0fa6d0e86d0d56d0c26d0b06d,
        0x09d6d08b6d0786d0666d0546d0416d02f6d01d6d00b6cff96cfe76cfd56cfc36,
        0xcfb16cfa06cf8e6cf7c6cf6b6cf596cf486cf366cf256cf146cf036cef16cee0,
        0x6cecf6cebe6cead6ce9c6ce8b6ce7b6ce6a6ce596ce496ce386ce276ce176ce0,
        0x76cdf66cde66cdd66cdc56cdb56cda56cd956cd856cd756cd656cd566cd466cd,
        0x366cd266cd176cd076ccf86cce86ccd96ccca6ccba6ccab6cc9c6cc8d6cc7e6c,
        0xc6f6cc606cc516cc426cc336cc246cc166cc076cbf96cbea6cbdc6cbcd6cbbf6,
        0xcbb06cba26cb946cb866cb786cb6a6cb5c6cb4e6cb406cb326cb246cb166cb09,
        0x6cafb6caed6cae06cad26cac56cab76caaa6ca9d6ca906ca826ca756ca686ca5,
        0xb6ca4e6ca416ca346ca286ca1b6ca0e6ca016c9f56c9e86c9dc6c9cf6c9c36c9,
        0xb76c9aa6c99e6c9926c9866c97a6c96e6c9626c9566c94a6c93e6c9326c9266c,
        0x91b6c90f6c9036c8f86c8ec6c8e16c8d66c8ca6c8bf6c8b46c8a96c89d6c8926,
        0xc8876c87c6c8716c8676c85c6c8516c8466c83c6c8316c8266c81c6c8116c807,
        0x6c7fd6c7f26c7e86c7de6c7d46c7ca6c7c06c7b66c7ac6c7a26c7986c78e6c78,
        0x46c77b6c7716c7676c75e6c7546c74b6c7426c7386c72f6c7266c71c6c7136c7,
        0x0a6c7016c6f86c6ef6c6e66c6de6c6d56c6cc6c6c36c6bb6c6b26c6aa6c6a16c,
        0x6996c6906c6886c6806c6786c66f6c6676c65f6c6576c64f6c6476c63f6c6386,
        0xc6306c6286c6216c6196c6116c60a6c6026c5fb6c5f46c5ec6c5e56c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a66c5a06c5996c5926c58c6c5856c57,
        0xf6c5786c5726c56c6c5656c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x2f6c52a6c5246c51e6c5196c5136c50e6c5086c5036c4fe6c4f96c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4966c4926c48e6c48a6c4876c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4376c4346c4326c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3f57b3cb7b3767b2f97b2547b18e7b0a57af9e7ae7c7ad427abf27aa927a92,
        0x37a7a77a6207a4927a2ff7a16779fce79e3279c9779afd79965797ce7963a794,
        0xab7931f791977901378e9478d1a78ba578a35788ca7876378602784a67834f78,
        0x1fc780af77f6677e2277ce377ba977a737794177813776ea775c5774a5773887,
        0x726f7715a7704876f3b76e3076d2a76c2776b2776a2a769317683b7674876658,
        0x7656b7648076399762b4761d2760f37601675f3c75e6475d8e75cbb75beb75b1,
        0xc75a5075986758be757f97573575674755b4754f67543a75380752c875212751,
        0x5e750ab74ffa74f4a74e9d74df074d4674c9d74bf674b5074aab74a087496674,
        0x8c6748277478a746ee74653745ba745227448b743f574360742cd7423b741aa7,
        0x411a7408b73ffe73f7173ee673e5c73dd273d4a73cc373c3c73bb773b3373aaf,
        0x73a2d739ac7392b738ab7382d737af73732736b67363a735c073546734ce7345,
        0x6733de73368732f27327d732097319673123730b17304072fd072f6072ef172e,
        0x8272e1572da872d3b72ccf72c6472bfa72b9072b2772abe72a56729ef7298872,
        0x922728bd72858727f37278f7272c726c97266772605725a472544724e4724847,
        0x2425723c7723697230b722ae72252721f67219a7213f720e47208a7203171fd7,
        0x71f7f71f2671ecf71e7771e2071dca71d7471d1e71cc971c7471c1f71bcb71b7,
        0x871b2471ad271a7f71a2d719db7198a71939718e97189971849717fa717ab717,
        0x5c7170e716c07167271625715d87158b7153f714f3714a87145d71412713c771,
        0x37d71333712ea712a0712577120f711c77117f71137710f0710a8710627101b7,
        0x0fd570f8f70f4a70f0470ebf70e7a70e3670df270dae70d6a70d2770ce470ca1,
        0x70c5f70c1c70bda70b9970b5770b1670ad570a9470a5470a14709d4709947095,
        0x470915708d670897708597081b707dd7079f7076170724706e7706aa7066e706,
        0x31705f5705b97057d7054270507704cc70491704567041c703e1703a77036e70,
        0x334702fb702c2702897025070217701df701a77016f7013770100700c8700917,
        0x005a700236ffed6ffb66ff806ff4a6ff146fedf6fea96fe746fe3f6fe0a6fdd5,
        0x6fda16fd6c6fd386fd046fcd06fc9d6fc696fc366fc036fbd06fb9d6fb6a6fb3,
        0x86fb066fad36faa16fa706fa3e6fa0d6f9db6f9aa6f9796f9486f9186f8e76f8,
        0xb76f8876f8566f8276f7f76f7c76f7986f7696f7396f70a6f6dc6f6ad6f67e6f,
        0x6506f6226f5f46f5c66f5986f56a6f53d6f50f6f4e26f4b56f4886f45b6f42f6,
        0xf4026f3d66f3aa6f37d6f3516f3266f2fa6f2ce6f2a36f2786f24c6f2216f1f6,
        0x6f1cc6f1a16f1766f14c6f1226f0f86f0ce6f0a46f07a6f0506f0276effd6efd,
        0x46efab6ef826ef596ef306ef086eedf6eeb76ee8e6ee666ee3e6ee166edee6ed,
        0xc76ed9f6ed786ed506ed296ed026ecdb6ecb46ec8d6ec676ec406ec1a6ebf36e,
        0xbcd6eba76eb816eb5b6eb356eb106eaea6eac56ea9f6ea7a6ea556ea306ea0b6,
        0xe9e66e9c16e99d6e9786e9546e9306e90c6e8e76e8c36e8a06e87c6e8586e835,
        0x6e8116e7ee6e7ca6e7a76e7846e7616e73e6e71c6e6f96e6d66e6b46e6926e66,
        0xf6e64d6e62b6e6096e5e76e5c56e5a46e5826e5606e53f6e51e6e4fc6e4db6e4,
        0xba6e4996e4786e4586e4376e4166e3f66e3d56e3b56e3956e3756e3556e3356e,
        0x3156e2f56e2d56e2b66e2966e2776e2576e2386e2196e1fa6e1db6e1bc6e19d6,
        0xe17e6e15f6e1416e1226e1046e0e66e0c76e0a96e08b6e06d6e04f6e0316e014,
        0x6dff66dfd86dfbb6df9d6df806df636df456df286df0b6deee6ded26deb56de9,
        0x86de7b6de5f6de426de266de0a6dded6ddd16ddb56dd996dd7d6dd616dd466dd,
        0x2a6dd0e6dcf36dcd76dcbc6dca06dc856dc6a6dc4f6dc346dc196dbfe6dbe36d,
        0xbc96dbae6db936db796db5e6db446db2a6db106daf56dadb6dac16daa76da8d6,
        0xda746da5a6da406da276da0d6d9f46d9da6d9c16d9a86d98f6d9766d95d6d944,
        0x6d92b6d9126d8f96d8e16d8c86d8b06d8976d87f6d8666d84e6d8366d81e6d80,
        0x66d7ee6d7d66d7be6d7a66d78e6d7776d75f6d7486d7306d7196d7016d6ea6d6,
        0xd36d6bc6d6a56d68e6d6776d6606d6496d6326d61c6d6056d5ef6d5d86d5c26d,
        0x5ab6d5956d57f6d5696d5536d53d6d5276d5116d4fb6d4e56d4cf6d4ba6d4a46,
        0xd48e6d4796d4646d44e6d4396d4246d40f6d3f96d3e46d3cf6d3ba6d3a66d391,
        0x6d37c6d3676d3536d33e6d32a6d3156d3016d2ed6d2d86d2c46d2b06d29c6d28,
        0x86d2746d2606d24c6d2386d2256d2116d1fd6d1ea6d1d66d1c36d1b06d19c6d1,
        0x896d1766d1636d1506d13d6d12a6d1176d1046d0f16d0de6d0cc6d0b96d0a66d,
        0x0946d0816d06f6d05d6d04a6d0386d0266d0146d0026cff06cfde6cfcc6cfba6,
        0xcfa96cf976cf856cf746cf626cf516cf3f6cf2e6cf1c6cf0b6cefa6cee96ced8,
        0x6cec76ceb66cea56ce946ce836ce726ce626ce516ce406ce306ce1f6ce0f6cdf,
        0xe6cdee6cdde6cdce6cdbd6cdad6cd9d6cd8d6cd7d6cd6d6cd5e6cd4e6cd3e6cd,
        0x2e6cd1f6cd0f6cd006ccf06cce16ccd16ccc26ccb36cca46cc946cc856cc766c,
        0xc676cc586cc496cc3b6cc2c6cc1d6cc0e6cc006cbf16cbe36cbd46cbc66cbb86,
        0xcba96cb9b6cb8d6cb7f6cb716cb636cb556cb476cb396cb2b6cb1d6cb0f6cb02,
        0x6caf46cae76cad96cacc6cabe6cab16caa36ca966ca896ca7c6ca6f6ca626ca5,
        0x56ca486ca3b6ca2e6ca216ca146ca086c9fb6c9ef6c9e26c9d66c9c96c9bd6c9,
        0xb06c9a46c9986c98c6c9806c9746c9686c95c6c9506c9446c9386c92c6c9206c,
        0x9156c9096c8fe6c8f26c8e76c8db6c8d06c8c56c8b96c8ae6c8a36c8986c88d6,
        0xc8826c8776c86c6c8616c8566c84c6c8416c8366c82c6c8216c8176c80c6c802,
        0x6c7f86c7ed6c7e36c7d96c7cf6c7c56c7bb6c7b16c7a76c79d6c7936c7896c78,
        0x06c7766c76c6c7636c7596c7506c7466c73d6c7346c72a6c7216c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e26c6d96c6d06c6c86c6bf6c6b66c6ae6c6a56c69d6c,
        0x6956c68c6c6846c67c6c6746c66b6c6636c65b6c6536c64b6c6436c63c6c6346,
        0xc62c6c6246c61d6c6156c60e6c6066c5ff6c5f76c5f06c5e96c5e26c5da6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b16c5aa6c5a36c59c6c5966c58f6c5886c5826c57,
        0xc6c5756c56f6c5696c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5006c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4aa6c4a56c4a16c49d6c4996c4946c4906c48c6c4886c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 205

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
        checkHeight grid (reachTick 145 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 205 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 205 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 205 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 205 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 205 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 205 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P205
