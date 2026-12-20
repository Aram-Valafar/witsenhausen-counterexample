import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797f6797d9797a97976579710796aa79631795a9795127946b793b7792f,
        0x87922c791567907578f8c78e9b78da478ca678ba278a9a7898f788807876d786,
        0x59785437842b78313781fa780e177fc877eb077d9977c8377b6c77a587794677,
        0x83477725776187750c77402772fb771f5770f176ff076ef176df476cfa76c017,
        0x6b0c76a1876927768377674b766607657876491763ae762cc761ed7610f76034,
        0x75f5b75e8475daf75cdc75c0b75b3c75a6f759a4758db758147574e7568b755c,
        0x9755097544b7538e752d47521b75163750ad74ff974f4774e9674de674d3874c,
        0x8c74be174b3874a8f749e974943748a0747fd7475c746bc7461d74580744e474,
        0x449743b07431774280741ea74155740c27402f73f9e73f0d73e7e73df073d637,
        0x3cd673c4b73bc173b3873ab073a29739a37391d7389973816737937371273691,
        0x736117359273514734977341b7339f73324732aa73231731b973141730ca7305,
        0x472fdf72f6a72ef672e8372e1172d9f72d2e72cbe72c4e72bdf72b7172b0372a,
        0x9672a2a729be72953728e87287e72815727ac72744726dd7267672610725aa72,
        0x545724e07247c72419723b672353722f2722907222f721cf7216f72110720b17,
        0x205371ff571f9871f3b71edf71e8371e2871dcd71d7271d1871cbf71c6671c0d,
        0x71bb571b5d71b0671aaf71a5871a02719ac7195771902718ae7185a71806717b,
        0x3717607170e716bc7166a71619715c87157771527714d77148871439713ea713,
        0x9b7134d71300712b27126571219711cd7118171135710ea7109f710547100a70,
        0xfc070f7670f2d70ee370e9b70e5270e0a70dc270d7b70d3470ced70ca670c607,
        0x0c1970bd470b8e70b4970b0470abf70a7b70a37709f3709b07096c70929708e7,
        0x708a47086270820707de7079d7075c7071b706da7069a706597061a705da7059,
        0xa7055b7051c704de7049f7046170423703e5703a87036a7032d702f0702b4702,
        0x777023b701ff701c3701887014d70111700d77009c70062700276ffed6ffb36f,
        0xf7a6ff406ff076fece6fe956fe5d6fe246fdec6fdb46fd7c6fd456fd0d6fcd66,
        0xfc9f6fc686fc326fbfb6fbc56fb8f6fb596fb236faee6fab86fa836fa4e6fa19,
        0x6f9e56f9b06f97c6f9486f9146f8e06f8ad6f8796f8466f8136f7e06f7ad6f77,
        0xb6f7486f7166f6e46f6b26f6816f64f6f61e6f5ec6f5bb6f58a6f55a6f5296f4,
        0xf86f4c86f4986f4686f4386f4086f3d96f3aa6f37a6f34b6f31c6f2ed6f2bf6f,
        0x2906f2626f2346f2066f1d86f1aa6f17c6f14f6f1226f0f46f0c76f09a6f06e6,
        0xf0416f0146efe86efbc6ef906ef646ef386ef0c6eee16eeb56ee8a6ee5f6ee34,
        0x6ee096edde6edb36ed896ed5e6ed346ed0a6ece06ecb66ec8c6ec636ec396ec1,
        0x06ebe66ebbd6eb946eb6b6eb436eb1a6eaf16eac96eaa16ea786ea506ea286ea,
        0x016e9d96e9b16e98a6e9626e93b6e9146e8ed6e8c66e89f6e8796e8526e82c6e,
        0x8056e7df6e7b96e7936e76d6e7476e7216e6fc6e6d66e6b16e68c6e6676e6426,
        0xe61d6e5f86e5d36e5ae6e58a6e5656e5416e51d6e4f96e4d56e4b16e48d6e469,
        0x6e4466e4226e3ff6e3dc6e3b86e3956e3726e34f6e32c6e30a6e2e76e2c56e2a,
        0x26e2806e25e6e23b6e2196e1f86e1d66e1b46e1926e1716e14f6e12e6e10d6e0,
        0xeb6e0ca6e0a96e0886e0676e0476e0266e0066dfe56dfc56dfa46df846df646d,
        0xf446df246df046dee56dec56dea56de866de666de476de286de096ddea6ddcb6,
        0xddac6dd8d6dd6e6dd506dd316dd136dcf46dcd66dcb86dc996dc7b6dc5d6dc40,
        0x6dc226dc046dbe66dbc96dbab6db8e6db716db536db366db196dafc6dadf6dac,
        0x26daa66da896da6c6da506da336da176d9fb6d9de6d9c26d9a66d98a6d96e6d9,
        0x526d9376d91b6d8ff6d8e46d8c86d8ad6d8926d8776d85b6d8406d8256d80a6d,
        0x7ef6d7d56d7ba6d79f6d7856d76a6d7506d7366d71b6d7016d6e76d6cd6d6b36,
        0xd6996d67f6d6656d64c6d6326d6186d5ff6d5e66d5cc6d5b36d59a6d5816d567,
        0x6d54e6d5366d51d6d5046d4eb6d4d36d4ba6d4a16d4896d4716d4586d4406d42,
        0x86d4106d3f86d3e06d3c86d3b06d3986d3806d3696d3516d33a6d3226d30b6d2,
        0xf46d2dc6d2c56d2ae6d2976d2806d2696d2526d23b6d2256d20e6d1f76d1e16d,
        0x1ca6d1b46d19e6d1876d1716d15b6d1456d12f6d1196d1036d0ed6d0d76d0c26,
        0xd0ac6d0966d0816d06b6d0566d0416d02b6d0166d0016cfec6cfd76cfc26cfad,
        0x6cf986cf836cf6f6cf5a6cf456cf316cf1c6cf086cef36cedf6cecb6ceb76cea,
        0x26ce8e6ce7a6ce666ce536ce3f6ce2b6ce176ce046cdf06cddc6cdc96cdb66cd,
        0xa26cd8f6cd7c6cd686cd556cd426cd2f6cd1c6cd096ccf76cce46ccd16ccbe6c,
        0xcac6cc996cc876cc746cc626cc506cc3d6cc2b6cc196cc076cbf56cbe36cbd16,
        0xcbbf6cbad6cb9b6cb8a6cb786cb666cb556cb436cb326cb216cb0f6cafe6caed,
        0x6cadc6cacb6caba6caa96ca986ca876ca766ca656ca556ca446ca336ca236ca1,
        0x26ca026c9f26c9e16c9d16c9c16c9b16c9a06c9906c9806c9706c9616c9516c9,
        0x416c9316c9226c9126c9026c8f36c8e36c8d46c8c56c8b56c8a66c8976c8886c,
        0x8796c86a6c85b6c84c6c83d6c82e6c81f6c8116c8026c7f36c7e56c7d66c7c86,
        0xc7ba6c7ab6c79d6c78f6c7816c7726c7646c7566c7486c73a6c72d6c71f6c711,
        0x6c7036c6f66c6e86c6da6c6cd6c6bf6c6b26c6a56c6976c68a6c67d6c6706c66,
        0x36c6566c6496c63c6c62f6c6226c6156c6096c5fc6c5ef6c5e36c5d66c5ca6c5,
        0xbd6c5b16c5a56c5996c58c6c5806c5746c5686c55c6c5506c5446c5386c52d6c,
        0x5216c5156c5096c4fe6c4f26c4e76c4db6c4d06c4c56c4b96c4ae6c4a36c4986,
        0xc48d6c4826c4776c46c6c4616c4566c44b6c4416c4366c42b6c4216c4166c40c,
        0x6c4026c3f76c3ed6c3e36c3d86c3ce6c3c46c3ba6c3b06c3a66c39c6c3926c38,
        0x96c37f6c3756c36c6c3626c3586c34f6c3466c33c6c3336c32a6c3206c3176c3,
        0x0e6c3056c2fc6c2f36c2ea6c2e16c2d86c2cf6c2c76c2be6c2b56c2ad6c2a46c,
        0x29c6c2946c28b6c2836c27b6c2726c26a6c2626c25a6c2526c24a6c2426c23a6,
        0xc2336c22b6c2236c21c6c2146c20c6c2056c1fd6c1f66c1ef6c1e86c1e06c1d9,
        0x6c1d26c1cb6c1c46c1bd6c1b66c1af6c1a86c1a26c19b6c1946c18e6c1876c18,
        0x16c17a6c1746c16d6c1676c1616c15b6c1556c14f6c1496c1436c13d6c1376c1,
        0x316c12b6c1256c1206c11a6c1156c10f6c10a6c1046c0ff6c0fa6c0f56c0ef6c,
        0x0ea6c0e56c0e06c0db6c0d66c0d16c0cd6c0c86c0c36c0bf6c0ba6c0b56c0b16,
        0xc0ad6c0a86c0a46c0a06c09b6c0976c0936c08f6c08b6c0876c0836c07f6c07c,
        0x6c0786c0746c0716c06d6c06a6c0666c0636c0606c05c6c0596c0566c0536c05,
        0x06c04d6c04a6c0476c0446c0416c03f6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0276c0246c0226c0206c01f6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00f6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fb797e8797c1797877973a796dc7966d795ed7955d794be79411793577929,
        0x1791c0790e57900078f1378e1f78d2478c2378b1d78a1478906787f5786e2785,
        0xcd784b67839e782857816c7805477f3b77e2377d0c77bf677ae1779ce778bc77,
        0x7ac7769d77591774867737d77277771727707076f7076e7276d7676c7d76b867,
        0x6a917699e768ae767c0766d5765eb765047641f7633c7625c7617d760a175fc7,
        0x75eef75e1975d4575c7375ba375ad575a097593f75877757b0756ec756297556,
        0x8754a9753ec7533075277751be751087505374f9f74eee74e3e74d8f74ce274c,
        0x3674b8c74ae374a3c74996748f17484e747ac7470c7466c745ce745327449674,
        0x3fc74363742cb742357419f7410b7407873fe673f5573ec573e3773da973d1c7,
        0x3c9173c0673b7c73af473a6c739e673960738db73857737d473752736d173651,
        0x735d273553734d573459733dd73361732e77326d731f57317d731057308f7301,
        0x972fa472f3072ebd72e4a72dd872d6672cf672c8672c1672ba872b3a72acc72a,
        0x60729f4729887291d728b37284a727e17277872711726a972643725dd7257772,
        0x512724ae7244a723e77238572322722c172260721ff7219f72140720e1720827,
        0x202471fc671f6971f0d71eb171e5571dfa71d9f71d4571ceb71c9271c3971be1,
        0x71b8971b3171ada71a8371a2d719d7719827192d718d87188471830717dc7178,
        0x971737716e57169371641715f07159f7154f714ff714af7146071411713c3713,
        0x7471327712d97128c7123f711f3711a67115b7110f710c4710797102f70fe570,
        0xf9b70f5170f0870ebf70e7670e2e70de670d9e70d5770d1070cc970c8370c3c7,
        0x0bf770bb170b6c70b2670ae270a9d70a5970a15709d17098e7094b70908708c5,
        0x7088370841707ff707be7077c7073b706fa706ba7067a70639705fa705ba7057,
        0xb7053c704fd704be704807044270404703c6703897034c7030f702d270295702,
        0x597021d701e1701a67016a7012f700f4700b97007f700447000a6ffd06ff976f,
        0xf5d6ff246feeb6feb26fe796fe416fe086fdd06fd986fd616fd296fcf26fcbb6,
        0xfc846fc4d6fc166fbe06fbaa6fb746fb3e6fb096fad36fa9e6fa696fa346f9ff,
        0x6f9cb6f9966f9626f92e6f8fa6f8c76f8936f8606f82d6f7fa6f7c76f7946f76,
        0x26f72f6f6fd6f6cb6f6996f6686f6366f6056f5d46f5a36f5726f5416f5116f4,
        0xe06f4b06f4806f4506f4206f3f16f3c16f3926f3636f3346f3056f2d66f2a86f,
        0x2796f24b6f21d6f1ef6f1c16f1936f1666f1386f10b6f0de6f0b16f0846f0576,
        0xf02b6effe6efd26efa66ef7a6ef4e6ef226eef66eecb6ee9f6ee746ee496ee1e,
        0x6edf36edc96ed9e6ed746ed496ed1f6ecf56eccb6eca16ec776ec4e6ec246ebf,
        0xb6ebd26eba96eb806eb576eb2e6eb066eadd6eab56ea8d6ea646ea3c6ea156e9,
        0xed6e9c56e99e6e9766e94f6e9286e9016e8da6e8b36e88c6e8656e83f6e8186e,
        0x7f26e7cc6e7a66e7806e75a6e7346e70f6e6e96e6c46e69e6e6796e6546e62f6,
        0xe60a6e5e56e5c16e59c6e5786e5536e52f6e50b6e4e76e4c36e49f6e47b6e458,
        0x6e4346e4116e3ed6e3ca6e3a76e3846e3616e33e6e31b6e2f86e2d66e2b36e29,
        0x16e26f6e24d6e22a6e2086e1e76e1c56e1a36e1816e1606e13f6e11d6e0fc6e0,
        0xdb6e0ba6e0996e0786e0576e0366e0166dff56dfd56dfb56df946df746df546d,
        0xf346df146def46ded56deb56de966de766de576de376de186ddf96ddda6ddbb6,
        0xdd9c6dd7e6dd5f6dd406dd226dd036dce56dcc76dca96dc8a6dc6c6dc4e6dc31,
        0x6dc136dbf56dbd86dbba6db9d6db7f6db626db456db286db0b6daee6dad16dab,
        0x46da976da7b6da5e6da426da256da096d9ed6d9d06d9b46d9986d97c6d9606d9,
        0x456d9296d90d6d8f26d8d66d8bb6d89f6d8846d8696d84e6d8336d8186d7fd6d,
        0x7e26d7c76d7ad6d7926d7786d75d6d7436d7286d70e6d6f46d6da6d6c06d6a66,
        0xd68c6d6726d6586d63f6d6256d60c6d5f26d5d96d5c06d5a66d58d6d5746d55b,
        0x6d5426d5296d5106d4f86d4df6d4c66d4ae6d4956d47d6d4646d44c6d4346d41,
        0xc6d4046d3ec6d3d46d3bc6d3a46d38c6d3756d35d6d3456d32e6d3176d2ff6d2,
        0xe86d2d16d2ba6d2a26d28b6d2746d25e6d2476d2306d2196d2036d1ec6d1d66d,
        0x1bf6d1a96d1926d17c6d1666d1506d13a6d1246d10e6d0f86d0e26d0cc6d0b76,
        0xd0a16d08c6d0766d0616d04b6d0366d0216d00b6cff66cfe16cfcc6cfb76cfa2,
        0x6cf8e6cf796cf646cf506cf3b6cf266cf126cefe6cee96ced56cec16cead6ce9,
        0x86ce846ce706ce5d6ce496ce356ce216ce0d6cdfa6cde66cdd36cdbf6cdac6cd,
        0x996cd856cd726cd5f6cd4c6cd396cd266cd136cd006cced6ccda6ccc86ccb56c,
        0xca26cc906cc7d6cc6b6cc596cc466cc346cc226cc106cbfe6cbec6cbda6cbc86,
        0xcbb66cba46cb936cb816cb6f6cb5e6cb4c6cb3b6cb296cb186cb076caf66cae4,
        0x6cad36cac26cab16caa06ca8f6ca7e6ca6e6ca5d6ca4c6ca3c6ca2b6ca1b6ca0,
        0xa6c9fa6c9e96c9d96c9c96c9b96c9a96c9986c9886c9786c9696c9596c9496c9,
        0x396c9296c91a6c90a6c8fb6c8eb6c8dc6c8cc6c8bd6c8ae6c89f6c88f6c8806c,
        0x8716c8626c8536c8446c8366c8276c8186c8096c7fb6c7ec6c7de6c7cf6c7c16,
        0xc7b26c7a46c7966c7886c7796c76b6c75d6c74f6c7416c7336c7266c7186c70a,
        0x6c6fc6c6ef6c6e16c6d46c6c66c6b96c6ab6c69e6c6916c6846c6766c6696c65,
        0xc6c64f6c6426c6356c6296c61c6c60f6c6026c5f66c5e96c5dd6c5d06c5c46c5,
        0xb76c5ab6c59f6c5926c5866c57a6c56e6c5626c5566c54a6c53e6c5326c5276c,
        0x51b6c50f6c5046c4f86c4ed6c4e16c4d66c4ca6c4bf6c4b46c4a96c49d6c4926,
        0xc4876c47c6c4716c4676c45c6c4516c4466c43b6c4316c4266c41c6c4116c407,
        0x6c3fc6c3f26c3e86c3de6c3d36c3c96c3bf6c3b56c3ab6c3a16c3976c38e6c38,
        0x46c37a6c3706c3676c35d6c3546c34a6c3416c3376c32e6c3256c31c6c3136c3,
        0x096c3006c2f76c2ee6c2e66c2dd6c2d46c2cb6c2c26c2ba6c2b16c2a96c2a06c,
        0x2986c28f6c2876c27f6c2776c26e6c2666c25e6c2566c24e6c2466c23e6c2376,
        0xc22f6c2276c21f6c2186c2106c2096c2016c1fa6c1f26c1eb6c1e46c1dd6c1d6,
        0x6c1ce6c1c76c1c06c1b96c1b36c1ac6c1a56c19e6c1986c1916c18a6c1846c17,
        0xd6c1776c1716c16a6c1646c15e6c1586c1526c14c6c1466c1406c13a6c1346c1,
        0x2e6c1286c1236c11d6c1176c1126c10c6c1076c1026c0fc6c0f76c0f26c0ed6c,
        0x0e86c0e36c0de6c0d96c0d46c0cf6c0ca6c0c66c0c16c0bc6c0b86c0b36c0af6,
        0xc0aa6c0a66c0a26c09d6c0996c0956c0916c08d6c0896c0856c0816c07e6c07a,
        0x6c0766c0726c06f6c06b6c0686c0656c0616c05e6c05b6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0436c0406c03d6c03b6c0386c0366c0336c0316c02e6c0,
        0x2c6c02a6c0286c0256c0236c0216c01f6c01e6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0116c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 198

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
        checkHeight grid (reachTick 144 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 198 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 198 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 198 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 198 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 198 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 198 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P198
