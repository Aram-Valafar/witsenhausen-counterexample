import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffe75ff975ff075fe375fd375fbf75fa875f8d75f6f75f4e75f2975f0,
        0x175ed575ea775e7575e4075e0875dcd75d9075d4f75d0c75cc675c7e75c3275b,
        0xe575b9575b4375aef75a9875a3f759e5759887592a758ca75868758047579f75,
        0x739756d175667755fd7559175524754b675446753d675365752f3752807520c7,
        0x519875123750ae7503774fc174f4974ed274e5a74de174d6874cef74c7674bfd,
        0x74b8374b0974a8f74a157499b74920748a67482c747b274738746be74644745c,
        0xa74550744d77445d743e47436b742f27427a7420174189741117409a7402373f,
        0xac73f3573ebf73e4973dd373d5e73ce973c7473c0073b8c73b1873aa573a3273,
        0x9c07394e738dc7386b737fa7378a7371a736ab7363b735cd7355e734f1734837,
        0x3416733a97333d732d173266731fb7319173127730bd7305472feb72f8372f1b,
        0x72eb372e4c72de672d7f72d1a72cb472c4f72beb72b8772b2372ac072a5d729f,
        0xa7299872937728d67287572814727b472755726f67269772639725db7257d725,
        0x20724c3724677240b723af72354722f97229e72244721eb7219172138720e072,
        0x0877203071fd871f8171f2a71ed471e7e71e2871dd371d7e71d2971cd571c817,
        0x1c2d71bda71b8771b3571ae271a9071a3f719ee7199d7194c718fc718ac7185c,
        0x7180d717be7176f71721716d37168571638715eb7159e7155171505714b97146,
        0xe71422713d77138c71342712f8712ae712647121b711d27118971141710f9710,
        0xb1710697102270fdb70f9470f4e70f0770ec170e7c70e3670df170dac70d6770,
        0xd2370cdf70c9b70c5770c1370bd070b8d70b4b70b0870ac670a8470a4270a017,
        0x09bf7097e7093e708fd708bd7087d7083d707fd707be7077f7074070701706c2,
        0x706847064670608705cb7058d7055070513704d67049a7045d70421703e5703a,
        0x97036e70333702f7702bd70282702477020d701d3701997015f70126700ec700,
        0xb37007a70041700096ffd06ff986ff606ff286fef16feb96fe826fe4b6fe146f,
        0xddd6fda76fd706fd3a6fd046fcce6fc996fc636fc2e6fbf96fbc46fb8f6fb5a6,
        0xfb266faf26fabe6fa8a6fa566fa226f9ef6f9bb6f9886f9556f9236f8f06f8bd,
        0x6f88b6f8596f8276f7f56f7c36f7926f7606f72f6f6fe6f6cd6f69c6f66c6f63,
        0xb6f60b6f5db6f5ab6f57b6f54b6f51b6f4ec6f4bd6f48d6f45e6f4306f4016f3,
        0xd26f3a46f3756f3476f3196f2eb6f2be6f2906f2626f2356f2086f1db6f1ae6f,
        0x1816f1546f1286f0fb6f0cf6f0a36f0776f04b6f01f6eff46efc86ef9d6ef726,
        0xef476ef1c6eef16eec66ee9b6ee716ee466ee1c6edf26edc86ed9e6ed746ed4b,
        0x6ed216ecf86eccf6eca56ec7c6ec546ec2b6ec026ebd96ebb16eb896eb606eb3,
        0x86eb106eae86eac16ea996ea716ea4a6ea236e9fb6e9d46e9ad6e9876e9606e9,
        0x396e9136e8ec6e8c66e8a06e8796e8536e82d6e8086e7e26e7bc6e7976e7726e,
        0x74c6e7276e7026e6dd6e6b86e6936e66f6e64a6e6266e6016e5dd6e5b96e5956,
        0xe5716e54d6e5296e5066e4e26e4bf6e49b6e4786e4556e4326e40f6e3ec6e3c9,
        0x6e3a66e3846e3616e33f6e31d6e2fa6e2d86e2b66e2946e2726e2516e22f6e20,
        0xd6e1ec6e1cb6e1a96e1886e1676e1466e1256e1046e0e36e0c36e0a26e0826e0,
        0x616e0416e0216e0006dfe06dfc06dfa06df816df616df416df226df026dee36d,
        0xec46dea46de856de666de476de286de0a6ddeb6ddcc6ddae6dd8f6dd716dd536,
        0xdd346dd166dcf86dcda6dcbc6dc9f6dc816dc636dc466dc286dc0b6dbed6dbd0,
        0x6dbb36db966db796db5c6db3f6db226db056dae96dacc6dab06da936da776da5,
        0xb6da3f6da226da066d9ea6d9cf6d9b36d9976d97b6d9606d9446d9296d90d6d8,
        0xf26d8d76d8bc6d8a16d8866d86b6d8506d8356d81b6d8006d7e56d7cb6d7b06d,
        0x7966d77c6d7626d7476d72d6d7136d6f96d6e06d6c66d6ac6d6926d6796d65f6,
        0xd6466d62d6d6136d5fa6d5e16d5c86d5af6d5966d57d6d5646d54b6d5336d51a,
        0x6d5016d4e96d4d16d4b86d4a06d4886d4706d4576d43f6d4286d4106d3f86d3e,
        0x06d3c86d3b16d3996d3826d36a6d3536d33c6d3246d30d6d2f66d2df6d2c86d2,
        0xb16d29a6d2836d26d6d2566d23f6d2296d2126d1fc6d1e66d1cf6d1b96d1a36d,
        0x18d6d1776d1616d14b6d1356d11f6d1096d0f46d0de6d0c96d0b36d09e6d0886,
        0xd0736d05e6d0496d0336d01e6d0096cff46cfe06cfcb6cfb66cfa16cf8d6cf78,
        0x6cf646cf4f6cf3b6cf266cf126cefe6ceea6ced56cec16cead6ce996ce866ce7,
        0x26ce5e6ce4a6ce376ce236ce106cdfc6cde96cdd56cdc26cdaf6cd9c6cd886cd,
        0x756cd626cd4f6cd3c6cd2a6cd176cd046ccf16ccdf6cccc6ccba6cca76cc956c,
        0xc836cc706cc5e6cc4c6cc3a6cc286cc166cc046cbf26cbe06cbce6cbbd6cbab6,
        0xcb996cb886cb766cb656cb536cb426cb316cb1f6cb0e6cafd6caec6cadb6caca,
        0x6cab96caa86ca986ca876ca766ca666ca556ca446ca346ca246ca136ca036c9f,
        0x36c9e26c9d26c9c26c9b26c9a26c9926c9826c9726c9636c9536c9436c9346c9,
        0x246c9156c9056c8f66c8e66c8d76c8c86c8b96c8a96c89a6c88b6c87c6c86d6c,
        0x85f6c8506c8416c8326c8246c8156c8066c7f86c7e96c7db6c7cd6c7be6c7b06,
        0xc7a26c7946c7866c7786c76a6c75c6c74e6c7406c7326c7246c7176c7096c6fb,
        0x6c6ee6c6e06c6d36c6c66c6b86c6ab6c69e6c6916c6846c6766c6696c65c6c65,
        0x06c6436c6366c6296c61c6c6106c6036c5f76c5ea6c5de6c5d16c5c56c5b96c5,
        0xac6c5a06c5946c5886c57c6c5706c5646c5586c54c6c5406c5346c5296c51d6c,
        0x5126c5066c4fb6c4ef6c4e46c4d86c4cd6c4c26c4b76c4ab6c4a06c4956c48a6,
        0xc47f6c4756c46a6c45f6c4546c4496c43f6c4346c42a6c41f6c4156c40a6c400,
        0x6c3f66c3ec6c3e16c3d76c3cd6c3c36c3b96c3af6c3a56c39c6c3926c3886c37,
        0xe6c3756c36b6c3626c3586c34f6c3456c33c6c3336c3296c3206c3176c30e6c3,
        0x056c2fc6c2f36c2ea6c2e26c2d96c2d06c2c76c2bf6c2b66c2ae6c2a56c29d6c,
        0x2946c28c6c2846c27c6c2736c26b6c2636c25b6c2536c24b6c2446c23c6c2346,
        0xc22c6c2256c21d6c2156c20e6c2076c1ff6c1f86c1f06c1e96c1e26c1db6c1d4,
        0x6c1cd6c1c66c1bf6c1b86c1b16c1aa6c1a46c19d6c1966c1906c1896c1836c17,
        0xc6c1766c1706c1696c1636c15d6c1576c1516c14b6c1456c13f6c1396c1336c1,
        0x2e6c1286c1226c11d6c1176c1126c10c6c1076c1016c0fc6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0ca6c0c66c0c16c0bc6c0b86c0b36c0af6,
        0xc0ab6c0a66c0a26c09e6c09a6c0966c0916c08d6c08a6c0866c0826c07e6c07a,
        0x6c0776c0736c06f6c06c6c0686c0656c0626c05e6c05b6c0586c0556c0526c04,
        0xf6c04c6c0496c0466c0436c0416c03e6c03b6c0396c0366c0346c0316c02f6c0,
        0x2d6c02a6c0286c0266c0246c0226c0206c01e6c01c6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75fff75ffb75ff475fe975fdb75fc975fb475f9b75f7e75f5e75f3b75f1575ee,
        0xb75ebe75e8e75e5a75e2475deb75dae75d6f75d2d75ce975ca275c5875c0c75b,
        0xbd75b6c75b1975ac375a6c75a12759b675959758fa7589975836757d27576c75,
        0x7057569c75632755c67555a754ec7547e7540e7539d7532c752b975246751d27,
        0x515d750e87507274ffc74f8574f0d74e9574e1d74da574d2c74cb374c3974bbf,
        0x74b4674acc74a52749d87495d748e374869747ef74775746fb74681746077458,
        0xd745137449a74420743a77432e742b67423d741c57414d740d57405e73fe773f,
        0x7073efa73e8373e0e73d9873d2373cae73c3a73bc673b5273adf73a6c739f973,
        0x98773915738a473833737c273752736e273673736047359573527734ba7344c7,
        0x33e073373733077329c73231731c67315c730f2730887301f72fb772f4f72ee7,
        0x72e8072e1972db272d4c72ce772c8272c1d72bb972b5572af172a8e72a2c729c,
        0x97296872906728a572845727e47278572725726c67266872609725ac7254e724,
        0xf17249572439723dd7238172326722cc7227172217721be721657210c720b372,
        0x05b7200471fac71f5671eff71ea971e5371dfd71da871d5371cff71cab71c577,
        0x1c0471bb071b5e71b0b71ab971a6871a16719c57197471924718d47188471834,
        0x717e57179771748716fa716ac7165e71611715c4715777152b714df714937144,
        0x8713fd713b2713677131d712d37128971240711f7711ae711657111d710d5710,
        0x8d7104670ffe70fb770f7170f2a70ee470e9e70e5970e1370dce70d8970d4570,
        0xd0170cbc70c7970c3570bf270baf70b6c70b2970ae770aa570a6370a21709e07,
        0x099f7095e7091d708dd7089d7085d7081d707dd7079e7075f70720706e2706a3,
        0x7066570627705e9705ac7056e70531704f4704b87047b7043f70403703c77038,
        0xc7035070315702da7029f702647022a701f0701b67017c7014270109700d0700,
        0x977005e700256ffed6ffb46ff7c6ff446ff0d6fed56fe9e6fe676fe306fdf96f,
        0xdc26fd8c6fd556fd1f6fce96fcb46fc7e6fc496fc136fbde6fba96fb756fb406,
        0xfb0c6fad86faa46fa706fa3c6fa086f9d56f9a26f96f6f93c6f9096f8d76f8a4,
        0x6f8726f8406f80e6f7dc6f7aa6f7796f7486f7176f6e56f6b56f6846f6536f62,
        0x36f5f36f5c36f5936f5636f5336f5046f4d46f4a56f4766f4476f4186f3e96f3,
        0xbb6f38d6f35e6f3306f3026f2d46f2a76f2796f24c6f21f6f1f16f1c46f1976f,
        0x16b6f13e6f1126f0e56f0b96f08d6f0616f0356f00a6efde6efb36ef876ef5c6,
        0xef316ef066eedb6eeb16ee866ee5c6ee316ee076eddd6edb36ed896ed606ed36,
        0x6ed0d6ece36ecba6ec916ec686ec3f6ec166ebee6ebc56eb9d6eb756eb4c6eb2,
        0x46eafc6ead56eaad6ea856ea5e6ea366ea0f6e9e86e9c16e99a6e9736e94c6e9,
        0x266e8ff6e8d96e8b36e88c6e8666e8406e81b6e7f56e7cf6e7aa6e7846e75f6e,
        0x73a6e7156e6f06e6cb6e6a66e6816e65c6e6386e6146e5ef6e5cb6e5a76e5836,
        0xe55f6e53b6e5186e4f46e4d06e4ad6e48a6e4666e4436e4206e3fd6e3db6e3b8,
        0x6e3956e3736e3506e32e6e30b6e2e96e2c76e2a56e2836e2626e2406e21e6e1f,
        0xd6e1db6e1ba6e1996e1776e1566e1356e1146e0f46e0d36e0b26e0926e0716e0,
        0x516e0316e0106dff06dfd06dfb06df916df716df516df326df126def36ded36d,
        0xeb46de956de766de576de386de196ddfa6dddc6ddbd6dd9f6dd806dd626dd436,
        0xdd256dd076dce96dccb6dcad6dc906dc726dc546dc376dc196dbfc6dbdf6dbc1,
        0x6dba46db876db6a6db4d6db306db146daf76dada6dabe6daa16da856da696da4,
        0xd6da306da146d9f86d9dc6d9c16d9a56d9896d96e6d9526d9376d91b6d9006d8,
        0xe56d8c96d8ae6d8936d8786d85d6d8436d8286d80d6d7f36d7d86d7be6d7a36d,
        0x7896d76f6d7556d73a6d7206d7066d6ed6d6d36d6b96d69f6d6866d66c6d6536,
        0xd6396d6206d6076d5ed6d5d46d5bb6d5a26d5896d5716d5586d53f6d5266d50e,
        0x6d4f56d4dd6d4c46d4ac6d4946d47c6d4646d44b6d4336d41c6d4046d3ec6d3d,
        0x46d3bd6d3a56d38d6d3766d35f6d3476d3306d3196d3026d2ea6d2d36d2bc6d2,
        0xa66d28f6d2786d2616d24b6d2346d21e6d2076d1f16d1da6d1c46d1ae6d1986d,
        0x1826d16c6d1566d1406d12a6d1146d0ff6d0e96d0d36d0be6d0a86d0936d07e6,
        0xd0686d0536d03e6d0296d0146cfff6cfea6cfd56cfc06cfac6cf976cf826cf6e,
        0x6cf596cf456cf306cf1c6cf086cef46cee06cecb6ceb76cea36ce906ce7c6ce6,
        0x86ce546ce406ce2d6ce196ce066cdf26cddf6cdcc6cdb86cda56cd926cd7f6cd,
        0x6c6cd596cd466cd336cd206cd0d6ccfb6cce86ccd66ccc36ccb16cc9e6cc8c6c,
        0xc796cc676cc556cc436cc316cc1f6cc0d6cbfb6cbe96cbd76cbc56cbb46cba26,
        0xcb906cb7f6cb6d6cb5c6cb4b6cb396cb286cb176cb066caf56cae46cad36cac2,
        0x6cab16caa06ca8f6ca7e6ca6e6ca5d6ca4d6ca3c6ca2c6ca1b6ca0b6c9fb6c9e,
        0xa6c9da6c9ca6c9ba6c9aa6c99a6c98a6c97a6c96b6c95b6c94b6c93b6c92c6c9,
        0x1c6c90d6c8fd6c8ee6c8df6c8cf6c8c06c8b16c8a26c8936c8846c8756c8666c,
        0x8576c8486c83a6c82b6c81c6c80e6c7ff6c7f16c7e26c7d46c7c56c7b76c7a96,
        0xc79b6c78d6c77f6c7716c7636c7556c7476c7396c72b6c71e6c7106c7026c6f5,
        0x6c6e76c6da6c6cc6c6bf6c6b26c6a46c6976c68a6c67d6c6706c6636c6566c64,
        0x96c63c6c62f6c6236c6166c6096c5fd6c5f06c5e46c5d76c5cb6c5bf6c5b26c5,
        0xa66c59a6c58e6c5826c5766c56a6c55e6c5526c5466c53a6c52f6c5236c5176c,
        0x50c6c5006c4f56c4e96c4de6c4d36c4c76c4bc6c4b16c4a66c49b6c4906c4856,
        0xc47a6c46f6c4646c45a6c44f6c4446c43a6c42f6c4246c41a6c4106c4056c3fb,
        0x6c3f16c3e66c3dc6c3d26c3c86c3be6c3b46c3aa6c3a06c3976c38d6c3836c37,
        0xa6c3706c3666c35d6c3536c34a6c3416c3376c32e6c3256c31c6c3136c30a6c3,
        0x016c2f86c2ef6c2e66c2dd6c2d46c2cc6c2c36c2ba6c2b26c2a96c2a16c2996c,
        0x2906c2886c2806c2786c26f6c2676c25f6c2576c24f6c2476c2406c2386c2306,
        0xc2286c2216c2196c2126c20a6c2036c1fb6c1f46c1ed6c1e66c1de6c1d76c1d0,
        0x6c1c96c1c26c1bb6c1b56c1ae6c1a76c1a06c19a6c1936c18c6c1866c1806c17,
        0x96c1736c16c6c1666c1606c15a6c1546c14e6c1486c1426c13c6c1366c1306c1,
        0x2b6c1256c11f6c11a6c1146c10f6c1096c1046c0ff6c0fa6c0f46c0ef6c0ea6c,
        0x0e56c0e06c0db6c0d66c0d16c0cd6c0c86c0c36c0bf6c0ba6c0b66c0b16c0ad6,
        0xc0a86c0a46c0a06c09c6c0986c0946c08f6c08c6c0886c0846c0806c07c6c078,
        0x6c0756c0716c06e6c06a6c0676c0636c0606c05d6c05a6c0566c0536c0506c04,
        0xd6c04a6c0486c0456c0426c03f6c03d6c03a6c0376c0356c0336c0306c02e6c0,
        0x2c6c0296c0276c0256c0236c0216c01f6c01d6c01b6c01a6c0186c0166c0156c,
        0x0136c0126c0106c00f6c00e6c00c6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 184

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
        checkHeight grid (reachTick 144 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 144 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 144 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 144 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 184 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 184 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P184
