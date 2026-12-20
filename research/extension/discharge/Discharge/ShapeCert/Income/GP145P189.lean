import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fd773f4773e5773d1773b677396773707734577314772de772a37726,
        0x27721d771d2771837712f770d77707b7701a76fb576f4d76ee176e7176dfe76d,
        0x8876d0f76c9376c1476b9376b0f76a8976a0176977768eb7685d767ce7673d76,
        0x6aa7661776582764ec76456763be763267628d761f376159760be7602375f887,
        0x5eec75e5175db575d1975c7d75be175b4575aaa75a0e75973758d87583d757a3,
        0x757097566f755d67553d754a57540d75376752df75249751b37511e7508974ff,
        0x574f6274ecf74e3d74dab74d1a74c8a74bfb74b6c74ade74a50749c374937748,
        0xac74821747977470d74685745fd74575744ef74469743e47435f742db7425874,
        0x1d674154740d37405273fd373f5473ed573e5873ddb73d5e73ce373c6873bed7,
        0x3b7473afb73a8273a0a739937391d738a773832737bd73749736d673663735f1,
        0x7357f7350e7349e7342e733bf73350732e273275732087319c73130730c57305,
        0xa72ff072f8772f1e72eb572e4d72de672d7f72d1972cb372c4d72be972b8472b,
        0x2072abd72a5a729f87299672935728d47287372813727b472755726f67269872,
        0x63b725dd7258172524724c97246d72412723b77235d72304722aa72251721f97,
        0x21a172149720f27209b7204571fef71f9971f4471eef71e9a71e4671df271d9f,
        0x71d4c71cf971ca771c5571c0471bb271b6171b1171ac171a7171a22719d37198,
        0x471935718e7718997184c717ff717b2717667171a716ce7168271637715ec715,
        0xa2715587150e714c47147b71432713e9713a07135871310712c9712827123b71,
        0x1f4711ad7116771121710dc71097710517100d70fc870f8470f4070efc70eb97,
        0x0e7670e3370df070dae70d6b70d2a70ce870ca770c6570c2470be470ba370b63,
        0x70b2370ae470aa470a6570a26709e7709a97096a7092c708ee708b1708737083,
        0x6707f9707bc707807074470708706cc706907065570619705de705a470569705,
        0x2f704f4704ba70481704477040e703d47039c703637032a702f2702ba7028270,
        0x24a70212701db701a37016c70136700ff700c8700927005c700266fff06ffbb6,
        0xff856ff506ff1b6fee66feb16fe7d6fe496fe146fde06fdad6fd796fd456fd12,
        0x6fcdf6fcac6fc796fc466fc146fbe26fbaf6fb7d6fb4c6fb1a6fae86fab76fa8,
        0x66fa556fa246f9f36f9c26f9926f9626f9326f9026f8d26f8a26f8736f8436f8,
        0x146f7e56f7b66f7876f7586f72a6f6fc6f6cd6f69f6f6716f6446f6166f5e86f,
        0x5bb6f58e6f5616f5346f5076f4da6f4ae6f4816f4556f4296f3fd6f3d16f3a56,
        0xf37a6f34e6f3236f2f76f2cc6f2a16f2776f24c6f2216f1f76f1cc6f1a26f178,
        0x6f14e6f1246f0fb6f0d16f0a86f07e6f0556f02c6f0036efda6efb16ef896ef6,
        0x06ef386ef106eee76eebf6ee976ee706ee486ee206edf96edd26edaa6ed836ed,
        0x5c6ed356ed0e6ece86ecc16ec9b6ec746ec4e6ec286ec026ebdc6ebb66eb916e,
        0xb6b6eb466eb206eafb6ead66eab16ea8c6ea676ea426ea1d6e9f96e9d56e9b06,
        0xe98c6e9686e9446e9206e8fc6e8d86e8b56e8916e86e6e84a6e8276e8046e7e1,
        0x6e7be6e79b6e7786e7566e7336e7116e6ee6e6cc6e6aa6e6886e6666e6446e62,
        0x26e6016e5df6e5bd6e59c6e57b6e5596e5386e5176e4f66e4d56e4b56e4946e4,
        0x736e4536e4326e4126e3f26e3d26e3b16e3916e3726e3526e3326e3126e2f36e,
        0x2d36e2b46e2956e2756e2566e2376e2186e1f96e1db6e1bc6e19d6e17f6e1606,
        0xe1426e1246e1066e0e76e0c96e0ab6e08e6e0706e0526e0346e0176dff96dfdc,
        0x6dfbf6dfa16df846df676df4a6df2d6df106def46ded76deba6de9e6de816de6,
        0x56de496de2c6de106ddf46ddd86ddbc6dda06dd856dd696dd4d6dd326dd166dc,
        0xfb6dce06dcc46dca96dc8e6dc736dc586dc3d6dc226dc086dbed6dbd26dbb86d,
        0xb9d6db836db696db4f6db346db1a6db006dae66dacd6dab36da996da7f6da666,
        0xda4c6da336da196da006d9e76d9ce6d9b56d99b6d9836d96a6d9516d9386d91f,
        0x6d9076d8ee6d8d66d8bd6d8a56d88d6d8746d85c6d8446d82c6d8146d7fc6d7e,
        0x46d7cd6d7b56d79d6d7866d76e6d7576d73f6d7286d7116d6fa6d6e36d6cc6d6,
        0xb56d69e6d6876d6706d6596d6436d62c6d6166d5ff6d5e96d5d26d5bc6d5a66d,
        0x5906d57a6d5646d54e6d5386d5226d50c6d4f66d4e16d4cb6d4b66d4a06d48b6,
        0xd4756d4606d44b6d4366d4216d40b6d3f76d3e26d3cd6d3b86d3a36d38e6d37a,
        0x6d3656d3516d33c6d3286d3146d2ff6d2eb6d2d76d2c36d2af6d29b6d2876d27,
        0x36d25f6d24c6d2386d2246d2116d1fd6d1ea6d1d66d1c36d1b06d19d6d1896d1,
        0x766d1636d1506d13d6d12a6d1186d1056d0f26d0e06d0cd6d0ba6d0a86d0966d,
        0x0836d0716d05f6d04c6d03a6d0286d0166d0046cff26cfe06cfcf6cfbd6cfab6,
        0xcf9a6cf886cf766cf656cf546cf426cf316cf206cf0f6cefd6ceec6cedb6ceca,
        0x6ceb96cea86ce986ce876ce766ce666ce556ce446ce346ce246ce136ce036cdf,
        0x36cde26cdd26cdc26cdb26cda26cd926cd826cd726cd636cd536cd436cd336cd,
        0x246cd146cd056ccf66cce66ccd76ccc86ccb86cca96cc9a6cc8b6cc7c6cc6d6c,
        0xc5e6cc4f6cc416cc326cc236cc156cc066cbf86cbe96cbdb6cbcc6cbbe6cbb06,
        0xcba16cb936cb856cb776cb696cb5b6cb4d6cb3f6cb326cb246cb166cb096cafb,
        0x6caed6cae06cad36cac56cab86caab6ca9d6ca906ca836ca766ca696ca5c6ca4,
        0xf6ca426ca356ca296ca1c6ca0f6ca036c9f66c9ea6c9dd6c9d16c9c46c9b86c9,
        0xac6c9a06c9936c9876c97b6c96f6c9636c9576c94c6c9406c9346c9286c91d6c,
        0x9116c9066c8fa6c8ef6c8e36c8d86c8cd6c8c16c8b66c8ab6c8a06c8956c88a6,
        0xc87f6c8746c8696c85e6c8546c8496c83e6c8346c8296c81f6c8146c80a6c800,
        0x6c7f56c7eb6c7e16c7d76c7cd6c7c36c7b96c7af6c7a56c79b6c7916c7886c77,
        0xe6c7746c76b6c7616c7586c74e6c7456c73c6c7326c7296c7206c7176c70e6c7,
        0x056c6fc6c6f36c6ea6c6e16c6d86c6d06c6c76c6be6c6b66c6ad6c6a56c69c6c,
        0x6946c68c6c6836c67b6c6736c66b6c6636c65b6c6536c64b6c6436c63b6c6346,
        0xc62c6c6246c61d6c6156c60e6c6066c5ff6c5f76c5f06c5e96c5e26c5db6c5d4,
        0x6c5cc6c5c66c5bf6c5b86c5b16c5aa6c5a36c59d6c5966c58f6c5896c5826c57,
        0xc6c5766c56f6c5696c5636c55d6c5576c5516c54b6c5456c53f6c5396c5336c5,
        0x2d6c5286c5226c51c6c5176c5116c50c6c5076c5016c4fc6c4f76c4f26c4ed6c,
        0x4e76c4e26c4dd6c4d96c4d46c4cf6c4ca6c4c66c4c16c4bc6c4b86c4b36c4af6,
        0xc4aa6c4a66c4a26c49e6c49a6c4956c4916c48d6c4896c4866c4826c47e6c47a,
        0x6c4776c4736c46f6c46c6c4686c4656c4626c45e6c45b6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4436c4416c43e6c43b6c4396c4366c4346c4316c42f6c4,
        0x2d6c42a6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4126c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773ff773f9773ed773db773c3773a6773837735b7732d772f9772c0772827723,
        0xf771f7771ab7715977103770a97704a76fe776f8176f1776ea976e3876dc376d,
        0x4c76cd176c5476bd376b5176acc76a45769bc76931768a47681576785766f376,
        0x660765cc76537764a17640a76372762d976240761a67610b7607075fd575f3a7,
        0x5e9e75e0275d6775ccb75c2f75b9375af775a5c759c0759257588a757f075756,
        0x756bc7562275589754f175459753c17532a75293751fd75168750d37503f74fa,
        0xb74f1874e8674df474d6374cd274c4274bb374b2474a9774a097497d748f1748,
        0x66747dc74752746c974640745b974532744ac74426743a17431d742997421774,
        0x19574113740927401273f9373f1473e9673e1973d9c73d2073ca573c2a73bb07,
        0x3b3773abe73a46739cf73958738e27386c737f7737837370f7369c7362a735b8,
        0x73547734d673466733f77338873319732ac7323e731d273166730fa7308f7302,
        0x572fbb72f5272ee972e8172e1972db272d4c72ce672c8072c1b72bb672b5272a,
        0xef72a8c72a29729c77296572904728a472843727e47278472726726c77266972,
        0x60c725af72552724f67249b7243f723e57238a72330722d77227e72225721cd7,
        0x21757211d720c6720707201a71fc471f6e71f1971ec471e7071e1c71dc971d75,
        0x71d2371cd071c7e71c2c71bdb71b8a71b3971ae971a9971a49719fa719ab7195,
        0xc7190e718c07187371825717d97178c71740716f4716a87165d71612715c7715,
        0x7d71532714e97149f714567140d713c57137c71334712ed712a57125e7121771,
        0x1d17118a71144710ff710b9710747102f70fea70fa670f6270f1e70eda70e977,
        0x0e5470e1170dcf70d8d70d4a70d0970cc770c8670c4570c0470bc470b8370b43,
        0x70b0370ac470a8470a4570a06709c8709897094b7090d708cf70892708557081,
        0x8707db7079e7076270726706ea706ae7067270637705fc705c1705867054c705,
        0x11704d77049d704647042a703f1703b87037f703467030e702d67029e7026670,
        0x22e701f6701bf70188701517011a700e4700ad70077700417000b6ffd56ffa06,
        0xff6b6ff356ff016fecc6fe976fe636fe2e6fdfa6fdc66fd936fd5f6fd2c6fcf8,
        0x6fcc56fc926fc606fc2d6fbfb6fbc86fb966fb646fb336fb016fad06fa9e6fa6,
        0xd6fa3c6fa0b6f9db6f9aa6f97a6f94a6f91a6f8ea6f8ba6f88a6f85b6f82b6f7,
        0xfc6f7cd6f79e6f7706f7416f7136f6e46f6b66f6886f65a6f62d6f5ff6f5d26f,
        0x5a46f5776f54a6f51d6f4f06f4c46f4976f46b6f43f6f4136f3e76f3bb6f38f6,
        0xf3646f3386f30d6f2e26f2b76f28c6f2616f2366f20c6f1e26f1b76f18d6f163,
        0x6f1396f10f6f0e66f0bc6f0936f06a6f0406f0176efee6efc66ef9d6ef746ef4,
        0xc6ef246eefb6eed36eeab6ee836ee5c6ee346ee0d6ede56edbe6ed976ed706ed,
        0x496ed226ecfb6ecd46ecae6ec886ec616ec3b6ec156ebef6ebc96eba36eb7e6e,
        0xb586eb336eb0e6eae86eac36ea9e6ea796ea546ea306ea0b6e9e76e9c26e99e6,
        0xe97a6e9566e9326e90e6e8ea6e8c66e8a36e87f6e85c6e8396e8166e7f26e7cf,
        0x6e7ad6e78a6e7676e7456e7226e7006e6dd6e6bb6e6996e6776e6556e6336e61,
        0x16e5f06e5ce6e5ad6e58b6e56a6e5496e5286e5076e4e66e4c56e4a46e4846e4,
        0x636e4436e4226e4026e3e26e3c26e3a16e3826e3626e3426e3226e3036e2e36e,
        0x2c46e2a46e2856e2666e2476e2286e2096e1ea6e1cb6e1ad6e18e6e1706e1516,
        0xe1336e1156e0f66e0d86e0ba6e09c6e07f6e0616e0436e0266e0086dfeb6dfcd,
        0x6dfb06df936df766df596df3c6df1f6df026dee56dec96deac6de906de736de5,
        0x76de3a6de1e6de026dde66ddca6ddae6dd936dd776dd5b6dd406dd246dd096dc,
        0xed6dcd26dcb76dc9c6dc816dc666dc4b6dc306dc156dbfa6dbe06dbc56dbab6d,
        0xb906db766db5c6db416db276db0d6daf36dad96dac06daa66da8c6da736da596,
        0xda3f6da266da0d6d9f36d9da6d9c16d9a86d98f6d9766d95d6d9446d92c6d913,
        0x6d8fa6d8e26d8c96d8b16d8996d8806d8686d8506d8386d8206d8086d7f06d7d,
        0x96d7c16d7a96d7926d77a6d7636d74b6d7346d71d6d7056d6ee6d6d76d6c06d6,
        0xa96d6926d67b6d6656d64e6d6376d6216d60a6d5f46d5de6d5c76d5b16d59b6d,
        0x5856d56f6d5596d5436d52d6d5176d5016d4ec6d4d66d4c06d4ab6d4956d4806,
        0xd46b6d4556d4406d42b6d4166d4016d3ec6d3d76d3c26d3ae6d3996d3846d370,
        0x6d35b6d3476d3326d31e6d3096d2f56d2e16d2cd6d2b96d2a56d2916d27d6d26,
        0x96d2556d2426d22e6d21b6d2076d1f46d1e06d1cd6d1b96d1a66d1936d1806d1,
        0x6d6d15a6d1476d1346d1216d10e6d0fc6d0e96d0d66d0c46d0b16d09f6d08c6d,
        0x07a6d0686d0566d0436d0316d01f6d00d6cffb6cfe96cfd86cfc66cfb46cfa26,
        0xcf916cf7f6cf6e6cf5c6cf4b6cf3a6cf286cf176cf066cef56cee46ced36cec2,
        0x6ceb16cea06ce8f6ce7f6ce6e6ce5d6ce4d6ce3c6ce2c6ce1b6ce0b6cdfb6cde,
        0xa6cdda6cdca6cdba6cdaa6cd9a6cd8a6cd7a6cd6a6cd5b6cd4b6cd3b6cd2c6cd,
        0x1c6cd0d6ccfd6ccee6ccde6cccf6ccc06ccb16cca26cc936cc846cc756cc666c,
        0xc576cc486cc396cc2b6cc1c6cc0d6cbff6cbf06cbe26cbd36cbc56cbb76cba96,
        0xcb9a6cb8c6cb7e6cb706cb626cb546cb466cb396cb2b6cb1d6cb0f6cb026caf4,
        0x6cae76cad96cacc6cabf6cab16caa46ca976ca8a6ca7d6ca6f6ca626ca566ca4,
        0x96ca3c6ca2f6ca226ca166ca096c9fc6c9f06c9e36c9d76c9ca6c9be6c9b26c9,
        0xa66c9996c98d6c9816c9756c9696c95d6c9516c9466c93a6c92e6c9226c9176c,
        0x90b6c9006c8f46c8e96c8dd6c8d26c8c76c8bc6c8b16c8a56c89a6c88f6c8846,
        0xc8796c86f6c8646c8596c84e6c8446c8396c82e6c8246c81a6c80f6c8056c7fa,
        0x6c7f06c7e66c7dc6c7d26c7c86c7be6c7b46c7aa6c7a06c7966c78c6c7836c77,
        0x96c76f6c7666c75c6c7536c74a6c7406c7376c72e6c7246c71b6c7126c7096c7,
        0x006c6f76c6ee6c6e66c6dd6c6d46c6cb6c6c36c6ba6c6b26c6a96c6a16c6986c,
        0x6906c6886c67f6c6776c66f6c6676c65f6c6576c64f6c6476c63f6c6386c6306,
        0xc6286c6206c6196c6116c60a6c6036c5fb6c5f46c5ed6c5e56c5de6c5d76c5d0,
        0x6c5c96c5c26c5bb6c5b46c5ad6c5a76c5a06c5996c5936c58c6c5866c57f6c57,
        0x96c5736c56c6c5666c5606c55a6c5546c54e6c5486c5426c53c6c5366c5306c5,
        0x2b6c5256c51f6c51a6c5146c50f6c5096c5046c4ff6c4f96c4f46c4ef6c4ea6c,
        0x4e56c4e06c4db6c4d66c4d16c4cd6c4c86c4c36c4bf6c4ba6c4b66c4b16c4ad6,
        0xc4a86c4a46c4a06c49c6c4976c4936c48f6c48b6c4886c4846c4806c47c6c478,
        0x6c4756c4716c46e6c46a6c4676c4636c4606c45d6c45a6c4566c4536c4506c44,
        0xd6c44a6c4476c4456c4426c43f6c43d6c43a6c4376c4356c4326c4306c42e6c4,
        0x2c6c4296c4276c4256c4236c4216c41f6c41d6c41b6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40c6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 189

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
        checkHeight grid (reachTick 145 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 189 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 189 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 189 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 189 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 189 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 189 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P189
