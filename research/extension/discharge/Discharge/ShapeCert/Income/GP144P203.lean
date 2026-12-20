import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abee7abb77ab5d7aae17aa447a98a7a8b17a7c17a6b87a59a7a4697a32,
        0x97a1db7a08079f1c79db079c3e79ac87994e797d179654794d77935a791de790,
        0x6478eec78d7778c0578a967892b787c47866178502783a778250780fd77faf77,
        0xe6577d2077bde77aa1779677783377702775d5774ac773887726677149770307,
        0x6f1a76e0876cf976bee76ae6769e2768e0767e3766e8765f0764fb764097631b,
        0x7622e761457605f75f7b75e9975dbb75cdf75c0575b2e75a5975986758b6757e,
        0x87571c756527558a754c5754017533f75280751c2751067504c74f9474edd74e,
        0x2974d7674cc574c1574b6774aba74a1074966748be7481874773746d07462e74,
        0x58e744ee74451743b4743197427f741e67414f740b97402473f9073efd73e6c7,
        0x3ddc73d4d73cbe73c3173ba673b1b73a9173a0873980738fa73874737ef7376b,
        0x736e873666735e573565734e673467733ea7336d732f173276731fc731837310,
        0xa730937301c72fa572f3072ebb72e4872dd472d6272cf072c7f72c0f72b9f72b,
        0x3072ac272a55729e87297b72910728a57283a727d172768726ff726977263072,
        0x5c972563724fe7249972435723d17236e7230b722a972247721e672185721257,
        0x20c6720677200871faa71f4d71ef071e9371e3771ddc71d8171d2671ccc71c72,
        0x71c1971bc071b6871b1071ab971a6271a0b719b57195f7190a718b5718607180,
        0xc717b97176571712716c07166e7161c715cb7157a71529714d9714897143a713,
        0xeb7139c7134e71300712b27126571218711cb7117f71133710e77109c7105171,
        0x00670fbc70f7270f2870edf70e9670e4d70e0570dbd70d7570d2e70ce670c9f7,
        0x0c5970c1370bcd70b8770b4170afc70ab770a7370a2f709eb709a77096370920,
        0x708dd7089b7085870816707d4707937075170710706cf7068f7064e7060e705c,
        0xe7058f7055070510704d2704937045570416703d97039b7035d70320702e3702,
        0xa67026a7022e701f2701b67017a7013f70103700c87008e70053700196ffdf6f,
        0xfa56ff6b6ff326fef86febf6fe866fe4e6fe156fddd6fda56fd6d6fd356fcfe6,
        0xfcc66fc8f6fc586fc226fbeb6fbb56fb7f6fb496fb136fadd6faa86fa736fa3e,
        0x6fa096f9d46f9a06f96b6f9376f9036f8cf6f89c6f8686f8356f8026f7cf6f79,
        0xc6f7696f7376f7056f6d36f6a16f66f6f63d6f60c6f5da6f5a96f5786f5486f5,
        0x176f4e66f4b66f4866f4566f4266f3f66f3c76f3976f3686f3396f30a6f2db6f,
        0x2ac6f27e6f24f6f2216f1f36f1c56f1976f16a6f13c6f10f6f0e26f0b46f0886,
        0xf05b6f02e6f0026efd56efa96ef7d6ef516ef256eef96eece6eea26ee776ee4c,
        0x6ee216edf66edcb6eda06ed766ed4b6ed216ecf76eccd6eca36ec796ec4f6ec2,
        0x66ebfd6ebd36ebaa6eb816eb586eb2f6eb076eade6eab66ea8d6ea656ea3d6ea,
        0x156e9ed6e9c66e99e6e9776e94f6e9286e9016e8da6e8b36e88c6e8656e83f6e,
        0x8186e7f26e7cc6e7a66e7806e75a6e7346e70e6e6e96e6c36e69e6e6786e6536,
        0xe62e6e6096e5e46e5c06e59b6e5776e5526e52e6e50a6e4e56e4c16e49e6e47a,
        0x6e4566e4326e40f6e3ec6e3c86e3a56e3826e35f6e33c6e3196e2f76e2d46e2b,
        0x16e28f6e26d6e24a6e2286e2066e1e46e1c36e1a16e17f6e15e6e13c6e11b6e0,
        0xfa6e0d86e0b76e0966e0756e0546e0346e0136dff36dfd26dfb26df926df716d,
        0xf516df316df116def16ded26deb26de936de736de546de346de156ddf66ddd76,
        0xddb86dd996dd7a6dd5c6dd3d6dd1e6dd006dce26dcc36dca56dc876dc696dc4b,
        0x6dc2d6dc0f6dbf26dbd46dbb66db996db7c6db5e6db416db246db076daea6dac,
        0xd6dab06da936da776da5a6da3e6da216da056d9e96d9cc6d9b06d9946d9786d9,
        0x5c6d9416d9256d9096d8ee6d8d26d8b76d89b6d8806d8656d84a6d82f6d8146d,
        0x7f96d7de6d7c36d7a86d78e6d7736d7596d73e6d7246d70a6d6f06d6d56d6bb6,
        0xd6a16d6886d66e6d6546d63a6d6216d6076d5ee6d5d46d5bb6d5a26d5896d56f,
        0x6d5566d53d6d5246d50c6d4f36d4da6d4c26d4a96d4906d4786d4606d4476d42,
        0xf6d4176d3ff6d3e76d3cf6d3b76d39f6d3876d3706d3586d3416d3296d3126d2,
        0xfa6d2e36d2cc6d2b56d29e6d2876d2706d2596d2426d22b6d2146d1fe6d1e76d,
        0x1d16d1ba6d1a46d18d6d1776d1616d14b6d1356d11f6d1096d0f36d0dd6d0c76,
        0xd0b26d09c6d0876d0716d05c6d0466d0316d01c6d0066cff16cfdc6cfc76cfb2,
        0x6cf9d6cf896cf746cf5f6cf4a6cf366cf216cf0d6cef86cee46ced06cebc6cea,
        0x76ce936ce7f6ce6b6ce576ce446ce306ce1c6ce086cdf56cde16cdce6cdba6cd,
        0xa76cd936cd806cd6d6cd5a6cd476cd346cd216cd0e6ccfb6cce86ccd56ccc36c,
        0xcb06cc9d6cc8b6cc786cc666cc546cc416cc2f6cc1d6cc0b6cbf96cbe76cbd56,
        0xcbc36cbb16cb9f6cb8d6cb7c6cb6a6cb596cb476cb366cb246cb136cb026caf0,
        0x6cadf6cace6cabd6caac6ca9b6ca8a6ca796ca696ca586ca476ca376ca266ca1,
        0x66ca056c9f56c9e46c9d46c9c46c9b46c9a46c9936c9836c9736c9646c9546c9,
        0x446c9346c9246c9156c9056c8f66c8e66c8d76c8c76c8b86c8a96c89a6c88b6c,
        0x87b6c86c6c85d6c84e6c8406c8316c8226c8136c8056c7f66c7e76c7d96c7ca6,
        0xc7bc6c7ae6c79f6c7916c7836c7756c7676c7596c74b6c73d6c72f6c7216c713,
        0x6c7056c6f86c6ea6c6dd6c6cf6c6c26c6b46c6a76c6996c68c6c67f6c6726c66,
        0x56c6586c64b6c63e6c6316c6246c6176c60b6c5fe6c5f16c5e56c5d86c5cc6c5,
        0xbf6c5b36c5a76c59a6c58e6c5826c5766c56a6c55e6c5526c5466c53a6c52e6c,
        0x5226c5176c50b6c4ff6c4f46c4e86c4dd6c4d26c4c66c4bb6c4b06c4a46c4996,
        0xc48e6c4836c4786c46d6c4626c4586c44d6c4426c4376c42d6c4226c4186c40d,
        0x6c4036c3f86c3ee6c3e46c3da6c3cf6c3c56c3bb6c3b16c3a76c39d6c3946c38,
        0xa6c3806c3766c36d6c3636c3596c3506c3466c33d6c3346c32a6c3216c3186c3,
        0x0f6c3066c2fd6c2f46c2eb6c2e26c2d96c2d06c2c86c2bf6c2b66c2ae6c2a56c,
        0x29d6c2946c28c6c2846c27b6c2736c26b6c2636c25b6c2536c24b6c2436c23b6,
        0xc2336c22c6c2246c21c6c2156c20d6c2066c1fe6c1f76c1ef6c1e86c1e16c1da,
        0x6c1d36c1cb6c1c46c1bd6c1b76c1b06c1a96c1a26c19b6c1956c18e6c1886c18,
        0x16c17b6c1746c16e6c1686c1616c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12c6c1266c1206c11b6c1156c10f6c10a6c1056c0ff6c0fa6c0f56c0f06c,
        0x0ea6c0e56c0e06c0db6c0d66c0d26c0cd6c0c86c0c36c0bf6c0ba6c0b66c0b16,
        0xc0ad6c0a86c0a46c0a06c09c6c0976c0936c08f6c08b6c0876c0836c0806c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c0306c0,
        0x2d6c02b6c0296c0276c0246c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abf77abd27ab8a7ab1f7aa927a9e67a91d7a8387a73b7a6287a5007a3c77a28,
        0x07a12c79fcc79e6479cf579b8179a097988d7971079593794167929a7911e78f,
        0xa678e3078cbc78b4c789df7887678711785af78453782fa781a57805577f0877,
        0xdc177c7d77b3e77a03778cc777997766a7753f77419772f6771d7770bb76fa47,
        0x6e9076d7f76c7376b6976a637696076861767647666b765757648276391762a4,
        0x761b9760d175fec75f0975e2975d4c75c7175b9975ac3759ef7591d7584e7578,
        0x1756b6755ed7552775462753a0752df7522075163750a974fef74f3874e8374d,
        0xcf74d1d74c6c74bbd74b1074a65749bb749127486b747c5747217467f745dd74,
        0x53e7449f7440274366742cc742327419a741047406e73fda73f4673eb473e247,
        0x3d9473d0573c7873beb73b6073ad673a4c739c47393d738b673831737ad73729,
        0x736a773625735a573525734a673428733ab7332f732b473239731bf73146730c,
        0xe7305772fe072f6b72ef672e8172e0e72d9b72d2972cb872c4772bd772b6872a,
        0xf972a8b72a1e729b172945728da72870728057279c72733726cb72664725fd72,
        0x59672530724cb72467724037239f7233c722da7227872216721b672155720f67,
        0x20967203871fd971f7c71f1e71ec271e6571e0a71dae71d5371cf971c9f71c46,
        0x71bed71b9471b3c71ae471a8d71a36719e07198a71934718df7188b71836717e,
        0x27178f7173c716e97169771645715f3715a27155271501714b17146271412713,
        0xc37137571327712d97128b7123e711f1711a5711597110d710c1710767102c70,
        0xfe170f9770f4d70f0470eba70e7270e2970de170d9970d5170d0a70cc370c7c7,
        0x0c3670bf070baa70b6470b1f70ada70a9570a5170a0d709c97098570942708ff,
        0x708bc7087970837707f5707b37077270731706f0706af7066e7062e705ee705a,
        0xf7056f70530704f1704b27047470435703f7703ba7037c7033f70302702c5702,
        0x887024c70210701d4701987015c70121700e6700ab70070700366fffc6ffc26f,
        0xf886ff4e6ff156fedc6fea36fe6a6fe316fdf96fdc16fd896fd516fd196fce26,
        0xfcab6fc746fc3d6fc066fbd06fb9a6fb646fb2e6faf86fac36fa8d6fa586fa23,
        0x6f9ee6f9ba6f9856f9516f91d6f8e96f8b56f8826f84e6f81b6f7e86f7b56f78,
        0x36f7506f71e6f6ec6f6ba6f6886f6566f6246f5f36f5c26f5916f5606f52f6f4,
        0xff6f4ce6f49e6f46e6f43e6f40e6f3de6f3af6f3806f3506f3216f2f26f2c46f,
        0x2956f2676f2386f20a6f1dc6f1ae6f1816f1536f1256f0f86f0cb6f09e6f0716,
        0xf0446f0186efeb6efbf6ef936ef676ef3b6ef0f6eee36eeb86ee8c6ee616ee36,
        0x6ee0b6ede06edb56ed8b6ed606ed366ed0c6ece26ecb86ec8e6ec646ec3b6ec1,
        0x16ebe86ebbf6eb966eb6d6eb446eb1b6eaf26eaca6eaa26ea796ea516ea296ea,
        0x016e9d96e9b26e98a6e9636e93b6e9146e8ed6e8c66e89f6e8796e8526e82b6e,
        0x8056e7df6e7b96e7936e76d6e7476e7216e6fb6e6d66e6b06e68b6e6666e6416,
        0xe61c6e5f76e5d26e5ad6e5896e5646e5406e51c6e4f86e4d36e4b06e48c6e468,
        0x6e4446e4216e3fd6e3da6e3b76e3946e3706e34e6e32b6e3086e2e56e2c36e2a,
        0x06e27e6e25c6e2396e2176e1f56e1d36e1b26e1906e16e6e14d6e12b6e10a6e0,
        0xe96e0c86e0a76e0866e0656e0446e0236e0036dfe26dfc26dfa26df816df616d,
        0xf416df216df016dee26dec26dea26de836de636de446de256de066dde66ddc76,
        0xdda86dd8a6dd6b6dd4c6dd2e6dd0f6dcf16dcd26dcb46dc966dc786dc5a6dc3c,
        0x6dc1e6dc006dbe36dbc56dba86db8a6db6d6db506db326db156daf86dadb6dab,
        0xf6daa26da856da686da4c6da2f6da136d9f76d9da6d9be6d9a26d9866d96a6d9,
        0x4e6d9336d9176d8fb6d8e06d8c46d8a96d88e6d8726d8576d83c6d8216d8066d,
        0x7eb6d7d06d7b66d79b6d7806d7666d74b6d7316d7176d6fd6d6e26d6c86d6ae6,
        0xd6946d67b6d6616d6476d62d6d6146d5fa6d5e16d5c86d5ae6d5956d57c6d563,
        0x6d54a6d5316d5186d4ff6d4e66d4ce6d4b56d49d6d4846d46c6d4546d43b6d42,
        0x36d40b6d3f36d3db6d3c36d3ab6d3936d37c6d3646d34c6d3356d31d6d3066d2,
        0xef6d2d76d2c06d2a96d2926d27b6d2646d24d6d2366d2206d2096d1f26d1dc6d,
        0x1c56d1af6d1996d1826d16c6d1566d1406d12a6d1146d0fe6d0e86d0d26d0bd6,
        0xd0a76d0916d07c6d0666d0516d03c6d0266d0116cffc6cfe76cfd26cfbd6cfa8,
        0x6cf936cf7e6cf696cf556cf406cf2c6cf176cf036ceee6ceda6cec66ceb26ce9,
        0xd6ce896ce756ce616ce4d6ce3a6ce266ce126cdfe6cdeb6cdd76cdc46cdb06cd,
        0x9d6cd8a6cd776cd636cd506cd3d6cd2a6cd176cd046ccf16ccdf6cccc6ccb96c,
        0xca76cc946cc826cc6f6cc5d6cc4a6cc386cc266cc146cc026cbf06cbde6cbcc6,
        0xcbba6cba86cb966cb856cb736cb616cb506cb3e6cb2d6cb1c6cb0a6caf96cae8,
        0x6cad76cac66cab56caa46ca936ca826ca716ca606ca506ca3f6ca2e6ca1e6ca0,
        0xd6c9fd6c9ed6c9dc6c9cc6c9bc6c9ac6c99b6c98b6c97b6c96c6c95c6c94c6c9,
        0x3c6c92c6c91d6c90d6c8fd6c8ee6c8df6c8cf6c8c06c8b16c8a16c8926c8836c,
        0x8746c8656c8566c8476c8386c8296c81b6c80c6c7fd6c7ef6c7e06c7d26c7c36,
        0xc7b56c7a66c7986c78a6c77c6c76e6c7606c7526c7446c7366c7286c71a6c70c,
        0x6c6ff6c6f16c6e36c6d66c6c86c6bb6c6ad6c6a06c6936c6866c6786c66b6c65,
        0xe6c6516c6446c6376c62a6c61e6c6116c6046c5f86c5eb6c5de6c5d26c5c56c5,
        0xb96c5ad6c5a06c5946c5886c57c6c5706c5646c5586c54c6c5406c5346c5286c,
        0x51d6c5116c5056c4fa6c4ee6c4e36c4d76c4cc6c4c16c4b56c4aa6c49f6c4946,
        0xc4896c47e6c4736c4686c45d6c4526c4476c43d6c4326c4276c41d6c4126c408,
        0x6c3fe6c3f36c3e96c3df6c3d46c3ca6c3c06c3b66c3ac6c3a26c3986c38f6c38,
        0x56c37b6c3716c3686c35e6c3556c34b6c3426c3386c32f6c3266c31d6c3136c3,
        0x0a6c3016c2f86c2ef6c2e66c2de6c2d56c2cc6c2c36c2bb6c2b26c2a96c2a16c,
        0x2996c2906c2886c27f6c2776c26f6c2676c25f6c2576c24f6c2476c23f6c2376,
        0xc22f6c2286c2206c2186c2116c2096c2026c1fa6c1f36c1ec6c1e46c1dd6c1d6,
        0x6c1cf6c1c86c1c16c1ba6c1b36c1ac6c1a56c19f6c1986c1916c18b6c1846c17,
        0xe6c1776c1716c16b6c1646c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2e6c1296c1236c11d6c1186c1126c10d6c1076c1026c0fd6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0ca6c0c66c0c16c0bc6c0b86c0b36c0af6,
        0xc0ab6c0a66c0a26c09e6c0996c0956c0916c08d6c0896c0856c0826c07e6c07a,
        0x6c0766c0736c06f6c06c6c0686c0656c0616c05e6c05b6c0586c0546c0516c04,
        0xe6c04b6c0486c0466c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0266c0236c0216c0206c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0066,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 203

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
        checkHeight grid (reachTick 144 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 203 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 203 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 203 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 203 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 203 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 203 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P203
