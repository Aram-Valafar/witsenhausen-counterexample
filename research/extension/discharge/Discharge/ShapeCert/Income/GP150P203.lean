import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abf67abd87aba57ab5f7ab067aa9c7aa1f7a9937a8f67a84a7a7907a6c,
        0xb7a5f97a51d7a4367a3477a2517a1547a05179f4879e3b79d2b79c1879b02799,
        0xea798d1797b67969c79580794657934b79232791197900278eeb78dd778cc578,
        0xbb378aa5789977888c787837867d7857978477783777827a7817f7808677f907,
        0x7e9c77dab77cbc77bcf77ae5779fd7791777833777527767377597774bc773e4,
        0x7730e7723a771687709876fca76efe76e3476d6d76ca776be376b2176a60769a,
        0x2768e57682a76771766b976604765507649d763ec7633d7628f761e376139760,
        0x8f75fe875f4275e9d75df975d5775cb775c1875b7a75add75a42759a87590f75,
        0x877757e17574c756b875625755937550375473753e575358752cc75241751b77,
        0x512e750a57501e74f9874f1374e8f74e0c74d8a74d0974c8874c0974b8a74b0d,
        0x74a9074a14749997491e748a57482c747b47473d746c774651745dd74569744f,
        0x57448374411743a074330742c074251741e374175741087409c7403073fc573f,
        0x5b73ef173e8873e2073db873d5173cea73c8473c1f73bba73b5673af273a8f73,
        0xa2c739ca7396973908738a873848737e8737897372b736cd7367073613735b77,
        0x355b73500734a57344b733f1733977333e732e67328e73236731df7318873132,
        0x730dc730867303172fdd72f8972f3572ee172e8e72e3c72dea72d9872d4772cf,
        0x672ca572c5572c0572bb572b6672b1872ac972a7b72a2e729e07299372947728,
        0xfb728af7286372818727cd7278372738726ef726a57265c72613725ca7258272,
        0x53a724f2724ab724647241d723d7723917234b72305722c07227b72237721f27,
        0x21ae7216a72127720e3720a07205e7201b71fd971f9771f5671f1471ed371e92,
        0x71e5271e1171dd171d9271d5271d1371cd471c9571c5671c1871bda71b9c71b5,
        0xe71b2171ae471aa771a6a71a2e719f2719b67197a7193e71903718c87188d718,
        0x5271818717de717a47176a71730716f7716be716857164c71614715db715a371,
        0x56b71534714fc714c57148e7145771420713ea713b37137d7134771311712dc7,
        0x12a6712717123c71207711d37119e7116a7113671102710ce7109a7106771034,
        0x7100170fce70f9b70f6970f3670f0470ed270ea070e6f70e3d70e0c70dda70da,
        0x970d7970d4870d1770ce770cb770c8770c5770c2770bf770bc870b9970b6970b,
        0x3a70b0c70add70aae70a8070a5270a24709f6709c87099a7096d7093f7091270,
        0x8e5708b87088b7085f7083270806707da707ad70782707567072a706fe706d37,
        0x06a87067d7065270627705fc705d1705a77057d7055270528704fe704d4704ab,
        0x70481704587042e70405703dc703b37038a703627033970311702e8702c07029,
        0x8702707024870220701f9701d1701aa701837015b701347010d700e7700c0700,
        0x99700737004c70026700006ffda6ffb46ff8e6ff696ff436ff1e6fef86fed36f,
        0xeae6fe896fe646fe3f6fe1a6fdf66fdd16fdad6fd896fd646fd406fd1c6fcf96,
        0xfcd56fcb16fc8e6fc6a6fc476fc236fc006fbdd6fbba6fb976fb756fb526fb2f,
        0x6fb0d6faeb6fac86faa66fa846fa626fa406fa1e6f9fd6f9db6f9ba6f9986f97,
        0x76f9566f9346f9136f8f26f8d26f8b16f8906f8706f84f6f82f6f80e6f7ee6f7,
        0xce6f7ae6f78e6f76e6f74e6f72f6f70f6f6f06f6d06f6b16f6926f6736f6536f,
        0x6346f6166f5f76f5d86f5b96f59b6f57c6f55e6f5406f5216f5036f4e56f4c76,
        0xf4a96f48c6f46e6f4506f4336f4156f3f86f3da6f3bd6f3a06f3836f3666f349,
        0x6f32c6f3106f2f36f2d66f2ba6f29d6f2816f2656f2486f22c6f2106f1f46f1d,
        0x86f1bd6f1a16f1856f16a6f14e6f1336f1176f0fc6f0e16f0c66f0ab6f0906f0,
        0x756f05a6f03f6f0246f00a6efef6efd56efba6efa06ef866ef6c6ef516ef376e,
        0xf1d6ef036eeea6eed06eeb66ee9d6ee836ee6a6ee506ee376ee1e6ee046edeb6,
        0xedd26edb96eda06ed876ed6f6ed566ed3d6ed256ed0c6ecf46ecdb6ecc36ecab,
        0x6ec936ec7b6ec636ec4b6ec336ec1b6ec036ebeb6ebd46ebbc6eba56eb8d6eb7,
        0x66eb5f6eb476eb306eb196eb026eaeb6ead46eabd6eaa76ea906ea796ea636ea,
        0x4c6ea366ea1f6ea096e9f26e9dc6e9c66e9b06e99a6e9846e96e6e9586e9436e,
        0x92d6e9176e9026e8ec6e8d76e8c16e8ac6e8976e8816e86c6e8576e8426e82d6,
        0xe8186e8036e7ee6e7da6e7c56e7b06e79c6e7876e7736e75e6e74a6e7366e722,
        0x6e70e6e6f96e6e56e6d16e6be6e6aa6e6966e6826e66e6e65b6e6476e6346e62,
        0x06e60d6e5fa6e5e66e5d36e5c06e5ad6e59a6e5876e5746e5616e54e6e53b6e5,
        0x296e5166e5036e4f16e4de6e4cc6e4ba6e4a76e4956e4836e4716e45f6e44d6e,
        0x43b6e4296e4176e4056e3f36e3e26e3d06e3be6e3ad6e39b6e38a6e3796e3676,
        0xe3566e3456e3346e3236e3126e3016e2f06e2df6e2ce6e2bd6e2ac6e29c6e28b,
        0x6e27b6e26a6e25a6e2496e2396e2296e2186e2086e1f86e1e86e1d86e1c86e1b,
        0x86e1a86e1986e1896e1796e1696e15a6e14a6e13b6e12b6e11c6e10d6e0fd6e0,
        0xee6e0df6e0d06e0c16e0b26e0a36e0946e0856e0766e0676e0596e04a6e03b6e,
        0x02d6e01e6e0106e0016dff36dfe56dfd66dfc86dfba6dfac6df9e6df906df826,
        0xdf746df666df596df4b6df3d6df2f6df226df146df076def96deec6dedf6ded1,
        0x6dec46deb76deaa6de9d6de906de836de766de696de5c6de4f6de436de366de2,
        0x96de1d6de106de046ddf76ddeb6dddf6ddd26ddc66ddba6ddae6dda26dd966dd,
        0x8a6dd7e6dd726dd666dd5a6dd4f6dd436dd376dd2c6dd206dd156dd096dcfe6d,
        0xcf36dce76dcdc6dcd16dcc66dcbb6dcb06dca56dc9a6dc8f6dc846dc796dc6e6,
        0xdc646dc596dc4f6dc446dc3a6dc2f6dc256dc1a6dc106dc066dbfc6dbf26dbe7,
        0x6dbdd6dbd36dbc96dbc06dbb66dbac6dba26db986db8f6db856db7c6db726db6,
        0x96db5f6db566db4d6db436db3a6db316db286db1f6db166db0d6db046dafb6da,
        0xf26daea6dae16dad86dad06dac76dabf6dab66daae6daa56da9d6da956da8d6d,
        0xa846da7c6da746da6c6da646da5c6da546da4d6da456da3d6da356da2e6da266,
        0xda1f6da176da106da086da016d9fa6d9f36d9eb6d9e46d9dd6d9d66d9cf6d9c8,
        0x6d9c26d9bb6d9b46d9ad6d9a76d9a06d9996d9936d98c6d9866d9806d9796d97,
        0x36d96d6d9676d9606d95a6d9546d94e6d9496d9436d93d6d9376d9316d92c6d9,
        0x266d9216d91b6d9166d9106d90b6d9066d9006d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d36d8cf6d8ca6d8c56d8c16d8bc6d8b86d8b36d8af6d8ab6,
        0xd8a66d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8826d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abfb7abe77abbe7ab827ab337aad17aa5d7a9d97a9447a8a07a7ed7a72d7a66,
        0x17a58a7a4a97a3be7a2cb7a1d17a0d179fcb79ec179db279ca179b8c79a74799,
        0x5c79842797287960d794f2793d7792bd791a47908c78f7678e6078d4d78c3b78,
        0xb2b78a1d7891178807786ff785fa784f7783f6782f8781fb781027800a77f157,
        0x7e2377d3277c4577b5977a7077989778a4777c2776e277604775297744f77378,
        0x772a3771d0770ff7703076f6476e9976dd076d0976c4476b8176ac076a007694,
        0x376887767cd767157665e765a9764f67644476394762e6762397618d760e4760,
        0x3b75f9475eef75e4b75da875d0775c6775bc875b2b75a8f759f47595b758c375,
        0x82c75796757017566e755dc7554b754bb7542c7539e7531175286751fb751727,
        0x50e97506274fdb74f5674ed174e4e74dcb74d4974cc874c4874bc974b4b74ace,
        0x74a52749d67495b748e174868747f074779747027468c74617745a27452f744b,
        0xc7444a743d874368742f8742887421a741ac7413f740d27406673ffb73f9073f,
        0x2673ebd73e5473dec73d8473d1d73cb773c5173bec73b8873b2473ac073a5e73,
        0x9fb7399973938738d87387773818737b97375a736fc7369f73642735e5735897,
        0x352d734d2734787341d733c47336b73312732ba732627320a731b37315d73107,
        0x730b17305c7300772fb372f5f72f0b72eb872e6572e1372dc172d6f72d1e72cc,
        0xd72c7d72c2d72bdd72b8e72b3f72af072aa272a5472a07729ba7296d72921728,
        0xd5728897283e727f3727a87275d72713726ca7268072637725ee725a67255e72,
        0x516724cf7248772441723fa723b47236e72328722e37229e7225972214721d07,
        0x218c7214872105720c27207f7203d71ffa71fb871f7671f3571ef471eb371e72,
        0x71e3271df171db171d7271d3271cf371cb471c7571c3771bf971bbb71b7d71b4,
        0x071b0271ac571a8971a4c71a10719d4719987195c71921718e6718ab71870718,
        0x35717fb717c1717877174d71714716db716a17166971630715f8715bf7158771,
        0x55071518714e0714a9714727143b71405713ce71398713627132c712f7712c17,
        0x128c7125771222711ed711b871184711507111c710e8710b4710817104d7101a,
        0x70fe770fb570f8270f4f70f1d70eeb70eb970e8770e5670e2470df370dc270d9,
        0x170d6070d3070cff70ccf70c9f70c6f70c3f70c0f70be070bb070b8170b5270b,
        0x2370af470ac670a9770a6970a3b70a0d709df709b1709837095670929708fc70,
        0x8cf708a270875708487081c707f0707c4707977076c7074070714706e9706bd7,
        0x0692706677063c70611705e7705bc70592705677053d70513704e9704c070496,
        0x7046c704437041a703f1703c87039f703767034d70325702fc702d4702ac7028,
        0x47025c702347020d701e5701bd701967016f7014870121700fa700d3700ad700,
        0x867006070039700136ffed6ffc76ffa16ff7c6ff566ff306ff0b6fee66fec06f,
        0xe9b6fe766fe526fe2d6fe086fde46fdbf6fd9b6fd776fd526fd2e6fd0a6fce76,
        0xfcc36fc9f6fc7c6fc586fc356fc126fbef6fbcc6fba96fb866fb636fb416fb1e,
        0x6fafc6fad96fab76fa956fa736fa516fa2f6fa0d6f9ec6f9ca6f9a96f9876f96,
        0x66f9456f9246f9036f8e26f8c16f8a06f8806f85f6f83f6f81f6f7fe6f7de6f7,
        0xbe6f79e6f77e6f75e6f73f6f71f6f6ff6f6e06f6c16f6a16f6826f6636f6446f,
        0x6256f6066f5e76f5c96f5aa6f58c6f56d6f54f6f5316f5126f4f46f4d66f4b86,
        0xf49a6f47d6f45f6f4416f4246f4066f3e96f3cc6f3af6f3926f3756f3586f33b,
        0x6f31e6f3016f2e56f2c86f2ac6f28f6f2736f2576f23a6f21e6f2026f1e66f1c,
        0xa6f1af6f1936f1776f15c6f1406f1256f10a6f0ee6f0d36f0b86f09d6f0826f0,
        0x676f04c6f0326f0176effc6efe26efc76efad6ef936ef796ef5e6ef446ef2a6e,
        0xf106eef76eedd6eec36eea96ee906ee766ee5d6ee446ee2a6ee116edf86eddf6,
        0xedc66edad6ed946ed7b6ed626ed4a6ed316ed196ed006ece86eccf6ecb76ec9f,
        0x6ec876ec6f6ec576ec3f6ec276ec0f6ebf76ebe06ebc86ebb06eb996eb826eb6,
        0xa6eb536eb3c6eb256eb0e6eaf76eae06eac96eab26ea9b6ea846ea6e6ea576ea,
        0x416ea2a6ea146e9fe6e9e76e9d16e9bb6e9a56e98f6e9796e9636e94d6e9386e,
        0x9226e90c6e8f76e8e16e8cc6e8b66e8a16e88c6e8776e8626e84c6e8376e8236,
        0xe80e6e7f96e7e46e7cf6e7bb6e7a66e7926e77d6e7696e7546e7406e72c6e718,
        0x6e7036e6ef6e6db6e6c76e6b46e6a06e68c6e6786e6656e6516e63e6e62a6e61,
        0x76e6036e5f06e5dd6e5ca6e5b66e5a36e5906e57d6e56a6e5586e5456e5326e5,
        0x1f6e50d6e4fa6e4e86e4d56e4c36e4b16e49e6e48c6e47a6e4686e4566e4446e,
        0x4326e4206e40e6e3fc6e3eb6e3d96e3c76e3b66e3a46e3936e3816e3706e35f6,
        0xe34d6e33c6e32b6e31a6e3096e2f86e2e76e2d66e2c66e2b56e2a46e2946e283,
        0x6e2726e2626e2516e2416e2316e2216e2106e2006e1f06e1e06e1d06e1c06e1b,
        0x06e1a06e1916e1816e1716e1626e1526e1426e1336e1246e1146e1056e0f66e0,
        0xe66e0d76e0c86e0b96e0aa6e09b6e08c6e07d6e06f6e0606e0516e0436e0346e,
        0x0256e0176e0096dffa6dfec6dfde6dfcf6dfc16dfb36dfa56df976df896df7b6,
        0xdf6d6df5f6df526df446df366df296df1b6df0e6df006def36dee56ded86decb,
        0x6debe6deb06dea36de966de896de7c6de6f6de636de566de496de3c6de306de2,
        0x36de166de0a6ddfe6ddf16dde56ddd86ddcc6ddc06ddb46dda86dd9c6dd906dd,
        0x846dd786dd6c6dd606dd546dd496dd3d6dd326dd266dd1a6dd0f6dd046dcf86d,
        0xced6dce26dcd66dccb6dcc06dcb56dcaa6dc9f6dc946dc896dc7f6dc746dc696,
        0xdc5e6dc546dc496dc3f6dc346dc2a6dc206dc156dc0b6dc016dbf76dbec6dbe2,
        0x6dbd86dbce6dbc46dbbb6dbb16dba76db9d6db946db8a6db806db776db6d6db6,
        0x46db5b6db516db486db3f6db366db2c6db236db1a6db116db086db006daf76da,
        0xee6dae56dadd6dad46dacb6dac36daba6dab26daa96daa16da996da916da886d,
        0xa806da786da706da686da606da586da506da496da416da396da326da2a6da226,
        0xda1b6da146da0c6da056d9fd6d9f66d9ef6d9e86d9e16d9da6d9d36d9cc6d9c5,
        0x6d9be6d9b76d9b16d9aa6d9a36d99d6d9966d9906d9896d9836d97c6d9766d97,
        0x06d96a6d9646d95d6d9576d9516d94b6d9466d9406d93a6d9346d92f6d9296d9,
        0x236d91e6d9186d9136d90e6d9086d9036d8fe6d8f96d8f36d8ee6d8e96d8e46d,
        0x8df6d8db6d8d66d8d16d8cc6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a46d8a06d89c6d8986d8946d8906d88c6d8886d8846d8806d87d6d8796d875,
        0x6d8726d86e6d86b6d8686d8646d8616d85e6d85b6d8576d8546d8516d84e6d84,
        0xb6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2a6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 203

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
        checkHeight grid (reachTick 150 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 203 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 203 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 203 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 203 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P203
