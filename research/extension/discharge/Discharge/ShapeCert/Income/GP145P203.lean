import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abef7abbe7ab6c7aafb7aa6b7a9c27a8fc7a81f7a72c7a6247a5097a3e,
        0x17a2aa7a1677a01979ec579d6879c0879aa37993a797d079665794fa7938f792,
        0x25790bd78f5678df378c9178b32789d7788807872b785dc7848e783457820078,
        0x0be77f8177e4877d1277be077ab277988778617773f7762077504773ed772d87,
        0x71c7770ba76fb076ea976da676ca576ba876aae769b7768c3767d2766e3765f8,
        0x7650f76429763457626476186760aa75fd075ef975e2475d5275c8275bb475ae,
        0x875a1e7595675891757cd7570c7564c7558e754d27541975360752aa751f5751,
        0x427509174fe174f3374e8774ddc74d3374c8b74be574b4074a9c749fa7495a74,
        0x8ba7481d74780746e57464b745b27451b74485743f07435c742c974238741a77,
        0x41187408a73ffd73f7173ee673e5d73dd473d4c73cc573c3f73bbb73b3773ab4,
        0x73a32739b173931738b173833737b573739736bd73642735c87354f734d67345,
        0xe733e773371732fc7328773213731a07312e730bc7304b72fdb72f6b72efc72e,
        0x8e72e2172db472d4872cdc72c7172c0772b9d72b3472acc72a64729fd7299672,
        0x930728cb72866728027279e7273b726d87267672614725b372553724f3724937,
        0x2435723d6723787231b722be7226172206721aa7214f720f57209a7204171fe8,
        0x71f8f71f3771edf71e8871e3171dda71d8471d2e71cd971c8471c3071bdc71b8,
        0x871b3571ae271a9071a3e719ec7199b7194a718fa718aa7185a7180b717bc717,
        0x6d7171f716d17168371636715e97159d7155171505714b97146e71423713d971,
        0x38e71345712fb712b27126971220711d8711907114871101710ba710737102d7,
        0x0fe670fa170f5b70f1670ed170e8c70e4770e0370dbf70d7c70d3870cf570cb2,
        0x70c7070c2e70bec70baa70b6870b2770ae670aa570a6570a25709e5709a57096,
        0x670926708e7708a97086a7082c707ee707b07077370735706f8706bb7067f706,
        0x4270606705ca7058e7055370518704dc704a2704677042d703f2703b87037f70,
        0x3457030c702d2702997026170228701f0701b8701807014870110700d9700a27,
        0x006b700346fffd6ffc76ff916ff5b6ff256feef6feba6fe846fe4f6fe1a6fde6,
        0x6fdb16fd7d6fd486fd146fce16fcad6fc796fc466fc136fbe06fbad6fb7a6fb4,
        0x86fb166fae36fab16fa806fa4e6fa1c6f9eb6f9ba6f9896f9586f9276f8f76f8,
        0xc66f8966f8666f8366f8066f7d76f7a76f7786f7496f71a6f6eb6f6bc6f68e6f,
        0x65f6f6316f6036f5d56f5a76f57a6f54c6f51f6f4f16f4c46f4976f46a6f43e6,
        0xf4116f3e56f3b96f38c6f3606f3356f3096f2dd6f2b26f2866f25b6f2306f205,
        0x6f1da6f1b06f1856f15b6f1306f1066f0dc6f0b26f0886f05f6f0356f00c6efe,
        0x36efb96ef906ef676ef3f6ef166eeed6eec56ee9d6ee746ee4c6ee246edfd6ed,
        0xd56edad6ed866ed5e6ed376ed106ece96ecc26ec9b6ec756ec4e6ec286ec016e,
        0xbdb6ebb56eb8f6eb696eb436eb1d6eaf86ead26eaad6ea886ea636ea3d6ea196,
        0xe9f46e9cf6e9aa6e9866e9616e93d6e9196e8f56e8d16e8ad6e8896e8656e842,
        0x6e81e6e7fb6e7d86e7b46e7916e76e6e74b6e7296e7066e6e36e6c16e69e6e67,
        0xc6e65a6e6386e6166e5f46e5d26e5b06e58f6e56d6e54c6e52a6e5096e4e86e4,
        0xc76e4a66e4856e4646e4436e4236e4026e3e26e3c16e3a16e3816e3616e3416e,
        0x3216e3016e2e16e2c26e2a26e2836e2636e2446e2256e2066e1e76e1c86e1a96,
        0xe18a6e16b6e14d6e12e6e1106e0f16e0d36e0b56e0976e0796e05b6e03d6e01f,
        0x6e0026dfe46dfc66dfa96df8c6df6e6df516df346df176defa6dedd6dec06dea,
        0x36de876de6a6de4e6de316de156ddf96dddc6ddc06dda46dd886dd6d6dd516dd,
        0x356dd196dcfe6dce26dcc76dcab6dc906dc756dc5a6dc3f6dc246dc096dbee6d,
        0xbd36dbb96db9e6db846db696db4f6db346db1a6db006dae66dacc6dab26da986,
        0xda7e6da646da4b6da316da186d9fe6d9e56d9cc6d9b26d9996d9806d9676d94e,
        0x6d9356d91c6d9046d8eb6d8d26d8ba6d8a16d8896d8706d8586d8406d8286d81,
        0x06d7f86d7e06d7c86d7b06d7986d7816d7696d7516d73a6d7236d70b6d6f46d6,
        0xdd6d6c66d6ae6d6976d6806d66a6d6536d63c6d6256d60f6d5f86d5e26d5cb6d,
        0x5b56d59e6d5886d5726d55c6d5466d5306d51a6d5046d4ee6d4d86d4c36d4ad6,
        0xd4986d4826d46d6d4576d4426d42d6d4186d4026d3ed6d3d86d3c36d3af6d39a,
        0x6d3856d3706d35c6d3476d3326d31e6d30a6d2f56d2e16d2cd6d2b96d2a56d29,
        0x06d27c6d2696d2556d2416d22d6d2196d2066d1f26d1df6d1cb6d1b86d1a56d1,
        0x916d17e6d16b6d1586d1456d1326d11f6d10c6d0f96d0e66d0d46d0c16d0af6d,
        0x09c6d08a6d0776d0656d0526d0406d02e6d01c6d00a6cff86cfe66cfd46cfc26,
        0xcfb06cf9f6cf8d6cf7b6cf6a6cf586cf476cf356cf246cf136cf026cef06cedf,
        0x6cece6cebd6ceac6ce9b6ce8a6ce7a6ce696ce586ce486ce376ce276ce166ce0,
        0x66cdf56cde56cdd56cdc56cdb46cda46cd946cd846cd746cd656cd556cd456cd,
        0x356cd266cd166cd076ccf76cce86ccd86ccc96ccba6ccaa6cc9b6cc8c6cc7d6c,
        0xc6e6cc5f6cc506cc416cc336cc246cc156cc066cbf86cbe96cbdb6cbcc6cbbe6,
        0xcbb06cba16cb936cb856cb776cb696cb5b6cb4d6cb3f6cb316cb236cb166cb08,
        0x6cafa6caed6cadf6cad26cac46cab76caaa6ca9c6ca8f6ca826ca756ca686ca5,
        0xb6ca4e6ca416ca346ca276ca1a6ca0e6ca016c9f46c9e86c9db6c9cf6c9c26c9,
        0xb66c9aa6c99e6c9916c9856c9796c96d6c9616c9556c9496c93d6c9326c9266c,
        0x91a6c90f6c9036c8f76c8ec6c8e16c8d56c8ca6c8bf6c8b36c8a86c89d6c8926,
        0xc8876c87c6c8716c8666c85b6c8516c8466c83b6c8316c8266c81c6c8116c807,
        0x6c7fc6c7f26c7e86c7de6c7d36c7c96c7bf6c7b56c7ab6c7a16c7986c78e6c78,
        0x46c77a6c7716c7676c75e6c7546c74b6c7416c7386c72f6c7256c71c6c7136c7,
        0x0a6c7016c6f86c6ef6c6e66c6dd6c6d56c6cc6c6c36c6bb6c6b26c6a96c6a16c,
        0x6996c6906c6886c6806c6776c66f6c6676c65f6c6576c64f6c6476c63f6c6386,
        0xc6306c6286c6206c6196c6116c60a6c6026c5fb6c5f46c5ec6c5e56c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a66c59f6c5996c5926c58c6c5856c57,
        0xf6c5786c5726c56c6c5656c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x2f6c52a6c5246c51e6c5196c5136c50e6c5086c5036c4fe6c4f86c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cc6c4c76c4c26c4be6c4b96c4b46c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4966c4926c48e6c48a6c4866c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4366c4346c4326c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abf87abd77ab957ab337aab37aa167a95e7a88d7a7a47a6a77a5957a4747a34,
        0x47a2077a0be79f6d79e1579cb679b53799ec7988379719795ae79442792d8791,
        0x6f7900878ea378d4078be078a837892a787d47868278533783e8782a17815e78,
        0x01e77ee377dab77c7777b4877a1c778f3777cf776ae7759177477773617724f7,
        0x71407703476f2c76e2776d2576c2676b2a76a327693c7684a7675a7666d76582,
        0x7649b763b6762d4761f4761177603c75f6475e8e75dba75ce975c1a75b4d75a8,
        0x2759ba758f37582f7576c756ab755ed7553075475753bc753057524f7519b750,
        0xe97503974f8a74edd74e3174d8774cde74c3774b9274aee74a4b749aa7490a74,
        0x86b747ce7473274698745fe74566744cf7443a743a57431274280741ef741607,
        0x40d17404373fb773f2c73ea173e1873d9073d0873c8273bfd73b7873af573a73,
        0x739f173970738f173872737f473777736fb7367f736057358b735127349a7342,
        0x3733ac73336732c17324d731da73167730f5730837301372fa372f3472ec572e,
        0x5772dea72d7e72d1272ca672c3c72bd272b6972b0072a9872a30729c97296372,
        0x8fd7289872834727d07276c72709726a772645725e47258372523724c3724647,
        0x2405723a772349722ec7229072233721d87217c72122720c77206e7201471fbb,
        0x71f6371f0b71eb371e5c71e0571daf71d5971d0471caf71c5a71c0671bb271b5,
        0xf71b0c71ab971a6771a15719c47197371922718d27188271832717e371794717,
        0x46716f8716aa7165d71610715c3715777152b714df7149371448713fe713b371,
        0x36971320712d67128d71244711fc711b47116c71125710dd7109671050710097,
        0x0fc370f7e70f3870ef370eae70e6a70e2570de170d9d70d5a70d1770cd470c91,
        0x70c4f70c0d70bcb70b8970b4870b0770ac670a8570a4570a05709c5709857094,
        0x670907708c8708897084b7080d707cf707917075470717706da7069d70660706,
        0x24705e8705ac7057170535704fa704bf704847044a7040f703d57039b7036270,
        0x328702ef702b67027d702447020c701d47019c701647012c700f5700bd700867,
        0x004f700196ffe26ffac6ff766ff406ff0a6fed46fe9f6fe6a6fe356fe006fdcb,
        0x6fd976fd636fd2e6fcfa6fcc76fc936fc606fc2c6fbf96fbc66fb946fb616fb2,
        0xf6fafc6faca6fa986fa676fa356fa046f9d26f9a16f9706f9406f90f6f8df6f8,
        0xae6f87e6f84e6f81e6f7ef6f7bf6f7906f7616f7316f7036f6d46f6a56f6776f,
        0x6486f61a6f5ec6f5be6f5906f5636f5356f5086f4db6f4ae6f4816f4546f4276,
        0xf3fb6f3cf6f3a26f3766f34a6f31f6f2f36f2c76f29c6f2716f2466f21b6f1f0,
        0x6f1c56f19a6f1706f1466f11b6f0f16f0c76f09d6f0746f04a6f0216eff76efc,
        0xe6efa56ef7c6ef536ef2a6ef026eed96eeb16ee896ee606ee386ee106ede96ed,
        0xc16ed996ed726ed4b6ed246ecfc6ecd56ecaf6ec886ec616ec3b6ec146ebee6e,
        0xbc86eba26eb7c6eb566eb306eb0b6eae56eac06ea9a6ea756ea506ea2b6ea066,
        0xe9e16e9bd6e9986e9746e94f6e92b6e9076e8e36e8bf6e89b6e8776e8546e830,
        0x6e80d6e7e96e7c66e7a36e7806e75d6e73a6e7176e6f56e6d26e6b06e68d6e66,
        0xb6e6496e6276e6056e5e36e5c16e59f6e57e6e55c6e53b6e51a6e4f86e4d76e4,
        0xb66e4956e4746e4546e4336e4126e3f26e3d26e3b16e3916e3716e3516e3316e,
        0x3116e2f16e2d26e2b26e2926e2736e2546e2346e2156e1f66e1d76e1b86e1996,
        0xe17b6e15c6e13d6e11f6e1016e0e26e0c46e0a66e0886e06a6e04c6e02e6e010,
        0x6dff36dfd56dfb86df9a6df7d6df606df426df256df086deeb6decf6deb26de9,
        0x56de786de5c6de3f6de236de076ddeb6ddce6ddb26dd966dd7a6dd5f6dd436dd,
        0x276dd0c6dcf06dcd56dcb96dc9e6dc836dc676dc4c6dc316dc166dbfc6dbe16d,
        0xbc66dbab6db916db766db5c6db426db276db0d6daf36dad96dabf6daa56da8b6,
        0xda716da586da3e6da246da0b6d9f26d9d86d9bf6d9a66d98d6d9736d95a6d942,
        0x6d9296d9106d8f76d8df6d8c66d8ad6d8956d87d6d8646d84c6d8346d81c6d80,
        0x46d7ec6d7d46d7bc6d7a46d78c6d7756d75d6d7466d72e6d7176d7006d6e86d6,
        0xd16d6ba6d6a36d68c6d6756d65e6d6476d6316d61a6d6036d5ed6d5d66d5c06d,
        0x5aa6d5936d57d6d5676d5516d53b6d5256d50f6d4f96d4e36d4ce6d4b86d4a26,
        0xd48d6d4776d4626d44d6d4376d4226d40d6d3f86d3e36d3ce6d3b96d3a46d38f,
        0x6d37b6d3666d3516d33d6d3286d3146d2ff6d2eb6d2d76d2c36d2af6d29a6d28,
        0x66d2736d25f6d24b6d2376d2236d2106d1fc6d1e96d1d56d1c26d1ae6d19b6d1,
        0x886d1756d1616d14e6d13b6d1286d1156d1036d0f06d0dd6d0ca6d0b86d0a56d,
        0x0936d0806d06e6d05c6d0496d0376d0256d0136d0016cfef6cfdd6cfcb6cfb96,
        0xcfa76cf966cf846cf736cf616cf4f6cf3e6cf2d6cf1b6cf0a6cef96cee86ced7,
        0x6cec66ceb56cea46ce936ce826ce716ce616ce506ce3f6ce2f6ce1e6ce0e6cdf,
        0xd6cded6cddd6cdcd6cdbd6cdac6cd9c6cd8c6cd7c6cd6d6cd5d6cd4d6cd3d6cd,
        0x2d6cd1e6cd0e6ccff6ccef6cce06ccd16ccc16ccb26cca36cc946cc856cc766c,
        0xc676cc586cc496cc3a6cc2b6cc1c6cc0e6cbff6cbf16cbe26cbd46cbc56cbb76,
        0xcba96cb9a6cb8c6cb7e6cb706cb626cb546cb466cb386cb2a6cb1d6cb0f6cb01,
        0x6caf46cae66cad86cacb6cabe6cab06caa36ca966ca886ca7b6ca6e6ca616ca5,
        0x46ca476ca3a6ca2d6ca216ca146ca076c9fb6c9ee6c9e26c9d56c9c96c9bc6c9,
        0xb06c9a46c9976c98b6c97f6c9736c9676c95b6c94f6c9436c9386c92c6c9206c,
        0x9146c9096c8fd6c8f26c8e66c8db6c8d06c8c46c8b96c8ae6c8a36c8986c88d6,
        0xc8826c8776c86c6c8616c8566c84b6c8416c8366c82b6c8216c8166c80c6c802,
        0x6c7f76c7ed6c7e36c7d96c7ce6c7c46c7ba6c7b06c7a66c79d6c7936c7896c77,
        0xf6c7766c76c6c7626c7596c74f6c7466c73d6c7336c72a6c7216c7186c70f6c7,
        0x056c6fc6c6f46c6eb6c6e26c6d96c6d06c6c86c6bf6c6b66c6ae6c6a56c69d6c,
        0x6946c68c6c6846c67b6c6736c66b6c6636c65b6c6536c64b6c6436c63b6c6346,
        0xc62c6c6246c61d6c6156c60e6c6066c5ff6c5f76c5f06c5e96c5e16c5da6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b06c5aa6c5a36c59c6c5966c58f6c5886c5826c57,
        0xb6c5756c56f6c5686c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2d6c5276c5216c51c6c5166c5116c50b6c5066c5006c4fb6c4f66c4f16c4ec6c,
        0x4e66c4e16c4dd6c4d86c4d36c4ce6c4c96c4c56c4c06c4bb6c4b76c4b26c4ae6,
        0xc4a96c4a56c4a16c49d6c4996c4946c4906c48c6c4886c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 203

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
        checkHeight grid (reachTick 145 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 203 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 203 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 203 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 203 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 203 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 203 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P203
