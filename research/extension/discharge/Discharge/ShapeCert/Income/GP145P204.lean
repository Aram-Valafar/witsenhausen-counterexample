import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afed7afb57af587aed87ae367ad777ac997aba17aa927a96d7a8347a6e,
        0xd7a5987a4367a2ca7a15879fdf79e6379ce379b61799de7985d796db7955b793,
        0xdc79262790e978f7478e0278c9478b2a789c57886378707785ad784597830a78,
        0x1be7807877f3577df677cbc77b8777a5577928777fe776d9775b77749a773807,
        0x726a771577704976f3d76e3576d3176c2f76b3176a377693f7684a767597666a,
        0x7657e76495763af762cb761ea7610b7603075f5675e7f75dab75cd875c0875b3,
        0xa75a6f759a5758de758197575675694755d5755187545c753a3752eb75235751,
        0x81750ce7501d74f6e74ec074e1474d6a74cc174c1a74b7474ad074a2d7498b74,
        0x8eb7484c747af7471374678745df74547744b07441a74386742f274260741cf7,
        0x413f740b17402373f9773f0b73e8173df773d6f73ce873c6273bdc73b5873ad4,
        0x73a52739d073950738d073851737d373756736da7365f735e47356a734f27347,
        0xa734027338c73316732a17322d731b973147730d57306372ff372f8372f1472e,
        0xa572e3772dca72d5e72cf272c8772c1c72bb272b4972ae072a7872a11729aa72,
        0x944728de7287972815727b17274d726ea7268872626725c57256572504724a57,
        0x2446723e7723897232b722ce7227272216721ba7215f72104720aa7205071ff7,
        0x71f9e71f4671eee71e9671e3f71de871d9271d3c71ce771c9271c3e71be971b9,
        0x671b4271aef71a9d71a4b719f9719a87195771906718b67186671817717c8717,
        0x797172a716dc7168f71641715f4715a87155c71510714c4714797142e713e371,
        0x3997134f71305712bc712737122a711e27119a711527110b710c37107d710367,
        0x0ff070faa70f6470f1f70eda70e9570e5070e0c70dc870d8470d4170cfe70cbb,
        0x70c7870c3670bf470bb270b7170b2f70aee70aad70a6d70a2d709ed709ad7096,
        0xd7092e708ef708b07087270833707f5707b77077a7073c706ff706c270686706,
        0x497060d705d1705957055a7051e704e3704a87046e70433703f9703bf7038570,
        0x34b70312702d9702a0702677022e701f6701be701867014e70116700df700a87,
        0x00717003a700036ffcd6ff966ff606ff2a6fef56febf6fe8a6fe556fe206fdeb,
        0x6fdb66fd826fd4e6fd1a6fce66fcb26fc7e6fc4b6fc186fbe56fbb26fb7f6fb4,
        0xd6fb1a6fae86fab66fa846fa536fa216f9f06f9bf6f98e6f95d6f92c6f8fb6f8,
        0xcb6f89b6f86b6f83b6f80b6f7db6f7ac6f77c6f74d6f71e6f6ef6f6c16f6926f,
        0x6646f6356f6076f5d96f5ab6f57e6f5506f5236f4f56f4c86f49b6f46e6f4426,
        0xf4156f3e96f3bc6f3906f3646f3386f30c6f2e16f2b56f28a6f25f6f2346f209,
        0x6f1de6f1b36f1896f15e6f1346f10a6f0e06f0b66f08c6f0626f0396f00f6efe,
        0x66efbd6ef946ef6b6ef426ef196eef16eec86eea06ee786ee4f6ee286ee006ed,
        0xd86edb06ed896ed616ed3a6ed136ecec6ecc56ec9e6ec776ec516ec2a6ec046e,
        0xbde6ebb86eb926eb6c6eb466eb206eafa6ead56eab06ea8a6ea656ea406ea1b6,
        0xe9f66e9d26e9ad6e9886e9646e9406e91b6e8f76e8d36e8af6e88c6e8686e844,
        0x6e8216e7fd6e7da6e7b76e7946e7716e74e6e72b6e7086e6e66e6c36e6a16e67,
        0xe6e65c6e63a6e6186e5f66e5d46e5b26e5916e56f6e54e6e52c6e50b6e4ea6e4,
        0xc96e4a86e4876e4666e4456e4256e4046e3e46e3c36e3a36e3836e3636e3436e,
        0x3236e3036e2e36e2c46e2a46e2856e2656e2466e2276e2086e1e86e1ca6e1ab6,
        0xe18c6e16d6e14f6e1306e1126e0f36e0d56e0b76e0996e07b6e05d6e03f6e021,
        0x6e0036dfe66dfc86dfab6df8d6df706df536df366df186defb6dedf6dec26dea,
        0x56de886de6c6de4f6de336de166ddfa6ddde6ddc26dda66dd8a6dd6e6dd526dd,
        0x366dd1b6dcff6dce46dcc86dcad6dc926dc766dc5b6dc406dc256dc0a6dbf06d,
        0xbd56dbba6db9f6db856db6a6db506db366db1b6db016dae76dacd6dab36da996,
        0xda7f6da666da4c6da326da196d9ff6d9e66d9cd6d9b36d99a6d9816d9686d94f,
        0x6d9366d91d6d9056d8ec6d8d36d8bb6d8a26d88a6d8726d8596d8416d8296d81,
        0x16d7f96d7e16d7c96d7b16d7996d7826d76a6d7526d73b6d7246d70c6d6f56d6,
        0xde6d6c76d6af6d6986d6816d66b6d6546d63d6d6266d6106d5f96d5e36d5cc6d,
        0x5b66d59f6d5896d5736d55d6d5476d5316d51b6d5056d4ef6d4d96d4c46d4ae6,
        0xd4986d4836d46e6d4586d4436d42e6d4186d4036d3ee6d3d96d3c46d3af6d39a,
        0x6d3866d3716d35c6d3486d3336d31f6d30a6d2f66d2e26d2ce6d2b96d2a56d29,
        0x16d27d6d2696d2556d2426d22e6d21a6d2076d1f36d1df6d1cc6d1b96d1a56d1,
        0x926d17f6d16c6d1596d1456d1326d1206d10d6d0fa6d0e76d0d46d0c26d0af6d,
        0x09d6d08a6d0786d0656d0536d0416d02f6d01d6d00a6cff86cfe66cfd56cfc36,
        0xcfb16cf9f6cf8d6cf7c6cf6a6cf596cf476cf366cf256cf136cf026cef16cee0,
        0x6cecf6cebe6cead6ce9c6ce8b6ce7a6ce696ce596ce486ce386ce276ce176ce0,
        0x66cdf66cde56cdd56cdc56cdb56cda56cd956cd856cd756cd656cd556cd456cd,
        0x366cd266cd166cd076ccf76cce86ccd96ccc96ccba6ccab6cc9c6cc8c6cc7d6c,
        0xc6e6cc5f6cc516cc426cc336cc246cc156cc076cbf86cbea6cbdb6cbcd6cbbe6,
        0xcbb06cba26cb946cb856cb776cb696cb5b6cb4d6cb3f6cb326cb246cb166cb08,
        0x6cafb6caed6cadf6cad26cac56cab76caaa6ca9d6ca8f6ca826ca756ca686ca5,
        0xb6ca4e6ca416ca346ca276ca1b6ca0e6ca016c9f56c9e86c9dc6c9cf6c9c36c9,
        0xb66c9aa6c99e6c9926c9856c9796c96d6c9616c9556c94a6c93e6c9326c9266c,
        0x91a6c90f6c9036c8f86c8ec6c8e16c8d56c8ca6c8bf6c8b46c8a86c89d6c8926,
        0xc8876c87c6c8716c8666c85c6c8516c8466c83b6c8316c8266c81c6c8116c807,
        0x6c7fd6c7f26c7e86c7de6c7d46c7ca6c7bf6c7b56c7ac6c7a26c7986c78e6c78,
        0x46c77b6c7716c7676c75e6c7546c74b6c7416c7386c72f6c7266c71c6c7136c7,
        0x0a6c7016c6f86c6ef6c6e66c6dd6c6d56c6cc6c6c36c6bb6c6b26c6aa6c6a16c,
        0x6996c6906c6886c6806c6776c66f6c6676c65f6c6576c64f6c6476c63f6c6386,
        0xc6306c6286c6206c6196c6116c60a6c6026c5fb6c5f46c5ec6c5e56c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a66c5a06c5996c5926c58c6c5856c57,
        0xf6c5786c5726c56c6c5656c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x2f6c52a6c5246c51e6c5196c5136c50e6c5086c5036c4fe6c4f96c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cc6c4c76c4c26c4be6c4b96c4b56c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4966c4926c48e6c48a6c4866c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4366c4346c4326c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7aff77afd17af867af187ae877add67ad077ac1c7ab197a9fe7a8cf7a78f7a64,
        0x17a4e57a37e7a20f7a09a79f1f79da179c2079a9d7991b7979a7961979499793,
        0x1d791a37902c78eb978d4978bdd78a7678912787b37865878502783b07826278,
        0x11977fd577e9477d5877c2077aed779bd778927776a77647775277740c772f47,
        0x71df770cf76fc276eb876db276caf76baf76ab3769ba768c4767d1766e1765f3,
        0x76509764217633c7625a7617a7609d75fc275eea75e1475d4175c6f75ba175ad,
        0x475a09759417587b757b7756f47563475576754b9753ff753467528f751da751,
        0x277507574fc574f1774e6a74dbf74d1574c6d74bc774b2274a7e749dc7493b74,
        0x89b747fd74761746c57462b74593744fb74465743d07433c742a974217741877,
        0x40f87406a73fdd73f5173ec673e3c73db373d2b73ca473c1f73b9a73b1673a93,
        0x73a117399073910738907381273795737187369c73621735a77352e734b57343,
        0xe733c773351732db73267731f3731807310d7309c7302b72fbb72f4b72edc72e,
        0x6e72e0172d9472d2872cbc72c5172be772b7e72b1572aac72a45729dd7297772,
        0x911728ac72847727e27277f7271c726b972657725f67259572534724d4724757,
        0x2416723b87235a722fd722a072244721e87218c72131720d77207d7202371fca,
        0x71f7271f1971ec271e6a71e1471dbd71d6771d1271cbc71c6871c1371bbf71b6,
        0xc71b1971ac671a7471a22719d07197f7192e718de7188e7183e717ef717a0717,
        0x5271703716b6716687161b715ce7158271536714ea7149e7145371408713be71,
        0x3747132a712e1712977124f71206711be711767112e710e7710a071059710137,
        0x0fcd70f8770f4170efc70eb770e7370e2e70dea70da670d6370d1f70cdc70c9a,
        0x70c5770c1570bd370b9170b5070b0f70ace70a8d70a4d70a0d709cd7098d7094,
        0xe7090e708d0708917085270814707d6707997075b7071e706e1706a470667706,
        0x2b705ef705b3705777053c70501704c67048b7045070416703dc703a27036870,
        0x32f702f5702bc702837024b70212701da701a27016a70132700fa700c37008c7,
        0x00557001e6ffe86ffb16ff7b6ff456ff106feda6fea56fe6f6fe3a6fe056fdd1,
        0x6fd9c6fd686fd346fd006fccc6fc986fc656fc316fbfe6fbcb6fb996fb666fb3,
        0x46fb016facf6fa9d6fa6b6fa3a6fa086f9d76f9a66f9756f9446f9146f8e36f8,
        0xb36f8836f8536f8236f7f36f7c36f7946f7656f7366f7076f6d86f6a96f67b6f,
        0x64c6f61e6f5f06f5c26f5946f5676f5396f50c6f4df6f4b26f4856f4586f42b6,
        0xf3ff6f3d26f3a66f37a6f34e6f3226f2f76f2cb6f2a06f2746f2496f21e6f1f3,
        0x6f1c86f19e6f1736f1496f11f6f0f56f0cb6f0a16f0776f04d6f0246effb6efd,
        0x16efa86ef7f6ef566ef2d6ef056eedc6eeb46ee8c6ee646ee3b6ee146edec6ed,
        0xc46ed9d6ed756ed4e6ed266ecff6ecd86ecb26ec8b6ec646ec3e6ec176ebf16e,
        0xbcb6eba56eb7f6eb596eb336eb0d6eae86eac26ea9d6ea786ea536ea2e6ea096,
        0xe9e46e9bf6e99b6e9766e9526e92e6e9096e8e56e8c16e89d6e87a6e8566e832,
        0x6e80f6e7ec6e7c86e7a56e7826e75f6e73c6e71a6e6f76e6d46e6b26e6906e66,
        0xd6e64b6e6296e6076e5e56e5c36e5a26e5806e55e6e53d6e51c6e4fb6e4d96e4,
        0xb86e4976e4766e4566e4356e4146e3f46e3d46e3b36e3936e3736e3536e3336e,
        0x3136e2f36e2d36e2b46e2946e2756e2566e2366e2176e1f86e1d96e1ba6e19b6,
        0xe17c6e15e6e13f6e1216e1026e0e46e0c66e0a86e08a6e06c6e04e6e0306e012,
        0x6dff46dfd76dfb96df9c6df7f6df616df446df276df0a6deed6ded06deb36de9,
        0x76de7a6de5d6de416de256de086ddec6ddd06ddb46dd986dd7c6dd606dd446dd,
        0x296dd0d6dcf16dcd66dcbb6dc9f6dc846dc696dc4e6dc336dc186dbfd6dbe26d,
        0xbc76dbad6db926db786db5d6db436db296db0e6daf46dada6dac06daa66da8c6,
        0xda736da596da3f6da266da0c6d9f36d9d96d9c06d9a76d98e6d9756d95c6d943,
        0x6d92a6d9116d8f86d8e06d8c76d8af6d8966d87e6d8656d84d6d8356d81d6d80,
        0x56d7ed6d7d56d7bd6d7a56d78d6d7766d75e6d7476d72f6d7186d7016d6e96d6,
        0xd26d6bb6d6a46d68d6d6766d65f6d6486d6326d61b6d6046d5ee6d5d76d5c16d,
        0x5ab6d5946d57e6d5686d5526d53c6d5266d5106d4fa6d4e46d4ce6d4b96d4a36,
        0xd48e6d4786d4636d44d6d4386d4236d40e6d3f96d3e46d3cf6d3ba6d3a56d390,
        0x6d37b6d3676d3526d33e6d3296d3156d3006d2ec6d2d86d2c36d2af6d29b6d28,
        0x76d2736d25f6d24c6d2386d2246d2106d1fd6d1e96d1d66d1c26d1af6d19c6d1,
        0x886d1756d1626d14f6d13c6d1296d1166d1036d0f06d0de6d0cb6d0b86d0a66d,
        0x0936d0816d06f6d05c6d04a6d0386d0266d0136d0016cfef6cfdd6cfcc6cfba6,
        0xcfa86cf966cf856cf736cf626cf506cf3f6cf2d6cf1c6cf0b6cef96cee86ced7,
        0x6cec66ceb56cea46ce936ce836ce726ce616ce506ce406ce2f6ce1f6ce0e6cdf,
        0xe6cdee6cddd6cdcd6cdbd6cdad6cd9d6cd8d6cd7d6cd6d6cd5d6cd4d6cd3e6cd,
        0x2e6cd1e6cd0f6ccff6ccf06cce06ccd16ccc26ccb26cca36cc946cc856cc766c,
        0xc676cc586cc496cc3a6cc2c6cc1d6cc0e6cc006cbf16cbe26cbd46cbc66cbb76,
        0xcba96cb9b6cb8d6cb7e6cb706cb626cb546cb466cb386cb2b6cb1d6cb0f6cb01,
        0x6caf46cae66cad96cacb6cabe6cab16caa36ca966ca896ca7c6ca6f6ca616ca5,
        0x46ca486ca3b6ca2e6ca216ca146ca086c9fb6c9ee6c9e26c9d56c9c96c9bd6c9,
        0xb06c9a46c9986c98c6c97f6c9736c9676c95b6c94f6c9446c9386c92c6c9206c,
        0x9156c9096c8fd6c8f26c8e76c8db6c8d06c8c46c8b96c8ae6c8a36c8986c88d6,
        0xc8826c8776c86c6c8616c8566c84c6c8416c8366c82c6c8216c8176c80c6c802,
        0x6c7f76c7ed6c7e36c7d96c7cf6c7c56c7ba6c7b16c7a76c79d6c7936c7896c77,
        0xf6c7766c76c6c7636c7596c7506c7466c73d6c7336c72a6c7216c7186c70f6c7,
        0x066c6fd6c6f46c6eb6c6e26c6d96c6d06c6c86c6bf6c6b66c6ae6c6a56c69d6c,
        0x6946c68c6c6846c67c6c6736c66b6c6636c65b6c6536c64b6c6436c63c6c6346,
        0xc62c6c6246c61d6c6156c60e6c6066c5ff6c5f76c5f06c5e96c5e26c5da6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b06c5aa6c5a36c59c6c5966c58f6c5886c5826c57,
        0xc6c5756c56f6c5696c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5006c4fb6c4f66c4f16c4ec6c,
        0x4e76c4e26c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4a96c4a56c4a16c49d6c4996c4946c4906c48c6c4886c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 204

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
        checkHeight grid (reachTick 145 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 204 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 204 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 204 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 204 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 204 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 204 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P204
