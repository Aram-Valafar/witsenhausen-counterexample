import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079fee79fb779f5d79ee079e4279d8979caf79bbe79ab479995798627972,
        0x1795d1794747930d7919f7902b78eb278d3578bb578a35788b578734785b4784,
        0x37782bc7814377fcd77e5a77ceb77b8077a19778b577757775fb774a57735377,
        0x204770bb76f7576e3476cf776bbe76a89769587682c76703765de764bd7639f7,
        0x6286761707605e75f4e75e4375d3b75c3675b3475a357593a758427574c7565a,
        0x7556a7547e75393752ac751c7750e57500674f2974e4e74d7674ca074bcc74af,
        0xb74a2c7495f74894747cb74704746407457d744bc743fd7434074285741cc741,
        0x147405e73faa73ef773e4773d9773cea73c3d73b9373aea73a427399c738f873,
        0x854737b27371273673735d5735387349d734037336a732d37323d731a7731137,
        0x308172fef72f5f72ecf72e4172db372d2772c9c72c1272b8972b0172a79729f3,
        0x7296e728ea72866727e472762726e272662725e372565724e87246c723f07237,
        0x5722fb722827220a721927211c720a67203071fbc71f4871ed571e6371df171d,
        0x8071d1071ca071c3171bc371b5571ae971a7c71a11719a67193b718d17186871,
        0x8007179871730716c971663715fd7159871534714d07146c71409713a7713457,
        0x12e47128371223711c37116471105710a77104970fec70f8f70f3270ed770e7b,
        0x70e2070dc670d6c70d1270cb970c6070c0870bb070b5970b0270aab70a5570a0,
        0x0709aa7095570901708ad7085970806707b3707607070e706bc7066b7061a705,
        0xc97057970529704d97048a7043b703ed7039f7035170304702b67026a7021d70,
        0x1d1701857013a700ef700a4700597000f6ffc56ff7c6ff336feea6fea16fe596,
        0xfe116fdc96fd826fd3b6fcf46fcad6fc676fc216fbdb6fb966fb516fb0c6fac7,
        0x6fa836fa3f6f9fb6f9b86f9756f9326f8ef6f8ad6f86b6f8296f7e76f7a66f76,
        0x46f7246f6e36f6a26f6626f6226f5e36f5a36f5646f5256f4e76f4a86f46a6f4,
        0x2c6f3ee6f3b06f3736f3366f2f96f2bd6f2806f2446f2086f1cc6f1916f1556f,
        0x11a6f0df6f0a56f06a6f0306eff66efbc6ef826ef496ef0f6eed66ee9e6ee656,
        0xee2c6edf46edbc6ed846ed4d6ed156ecde6eca76ec706ec396ec026ebcc6eb96,
        0x6eb606eb2a6eaf46eabf6ea8a6ea556ea206e9eb6e9b66e9826e94e6e91a6e8e,
        0x66e8b26e87f6e84b6e8186e7e56e7b26e7806e74d6e71b6e6e96e6b76e6856e6,
        0x536e6216e5f06e5bf6e58e6e55d6e52c6e4fc6e4cb6e49b6e46b6e43b6e40b6e,
        0x3db6e3ac6e37c6e34d6e31e6e2ef6e2c06e2926e2636e2356e2066e1d86e1aa6,
        0xe17d6e14f6e1216e0f46e0c76e09a6e06d6e0406e0136dfe76dfba6df8e6df62,
        0x6df366df0a6dede6deb36de876de5c6de316de066dddb6ddb06dd856dd5b6dd3,
        0x06dd066dcdc6dcb26dc886dc5e6dc346dc0b6dbe16dbb86db8f6db666db3d6db,
        0x146daeb6dac26da9a6da726da496da216d9f96d9d16d9aa6d9826d95a6d9336d,
        0x90c6d8e46d8bd6d8966d86f6d8496d8226d7fb6d7d56d7af6d7886d7626d73c6,
        0xd7176d6f16d6cb6d6a66d6806d65b6d6356d6106d5eb6d5c66d5a26d57d6d558,
        0x6d5346d50f6d4eb6d4c76d4a36d47f6d45b6d4376d4136d3f06d3cc6d3a96d38,
        0x66d3626d33f6d31c6d2f96d2d76d2b46d2916d26f6d24c6d22a6d2086d1e66d1,
        0xc46d1a26d1806d15e6d13c6d11b6d0f96d0d86d0b76d0966d0746d0536d0336d,
        0x0126cff16cfd06cfb06cf8f6cf6f6cf4f6cf2e6cf0e6ceee6cece6ceae6ce8f6,
        0xce6f6ce4f6ce306ce116cdf16cdd26cdb36cd946cd756cd566cd376cd186ccfa,
        0x6ccdb6ccbd6cc9e6cc806cc626cc436cc256cc076cbea6cbcc6cbae6cb906cb7,
        0x36cb556cb386cb1b6cafd6cae06cac36caa66ca896ca6c6ca4f6ca336ca166c9,
        0xfa6c9dd6c9c16c9a46c9886c96c6c9506c9346c9186c8fc6c8e06c8c56c8a96c,
        0x88e6c8726c8576c83b6c8206c8056c7ea6c7cf6c7b46c7996c77e6c7646c7496,
        0xc72e6c7146c6f96c6df6c6c56c6ab6c6906c6766c65c6c6426c6296c60f6c5f5,
        0x6c5db6c5c26c5a86c58f6c5766c55c6c5436c52a6c5116c4f86c4df6c4c66c4a,
        0xd6c4956c47c6c4636c44b6c4326c41a6c4026c3e96c3d16c3b96c3a16c3896c3,
        0x716c3596c3416c32a6c3126c2fb6c2e36c2cc6c2b46c29d6c2866c26e6c2576c,
        0x2406c2296c2126c1fc6c1e56c1ce6c1b76c1a16c18a6c1746c15d6c1476c1316,
        0xc11b6c1046c0ee6c0d86c0c26c0ac6c0976c0816c06b6c0566c0406c02a6c015,
        0x6c0006bfea6bfd56bfc06bfab6bf966bf816bf6c6bf576bf426bf2d6bf186bf0,
        0x46beef6bedb6bec66beb26be9d6be896be756be616be4d6be396be256be116bd,
        0xfd6bde96bdd56bdc26bdae6bd9a6bd876bd746bd606bd4d6bd3a6bd266bd136b,
        0xd006bced6bcda6bcc76bcb46bca26bc8f6bc7c6bc696bc576bc446bc326bc206,
        0xbc0d6bbfb6bbe96bbd76bbc46bbb26bba06bb8f6bb7d6bb6b6bb596bb476bb36,
        0x6bb246bb136bb016baf06bade6bacd6babc6baab6ba996ba886ba776ba666ba5,
        0x66ba456ba346ba236ba126ba026b9f16b9e16b9d06b9c06b9af6b99f6b98f6b9,
        0x7f6b96f6b95f6b94f6b93f6b92f6b91f6b90f6b8ff6b8f06b8e06b8d06b8c16b,
        0x8b16b8a26b8936b8836b8746b8656b8566b8476b8386b8296b81a6b80b6b7fc6,
        0xb7ed6b7de6b7d06b7c16b7b36b7a46b7966b7876b7796b76b6b75d6b74e6b740,
        0x6b7326b7246b7166b7086b6fa6b6ed6b6df6b6d16b6c46b6b66b6a86b69b6b68,
        0xe6b6806b6736b6666b6586b64b6b63e6b6316b6246b6176b60a6b5fd6b5f16b5,
        0xe46b5d76b5cb6b5be6b5b16b5a56b5996b58c6b5806b5746b5676b55b6b54f6b,
        0x5436b5376b52b6b51f6b5146b5086b4fc6b4f06b4e56b4d96b4ce6b4c26b4b76,
        0xb4ab6b4a06b4956b48a6b47e6b4736b4686b45d6b4526b4476b43d6b4326b427,
        0x6b41c6b4126b4076b3fd6b3f26b3e86b3dd6b3d36b3c96b3bf6b3b56b3aa6b3a,
        0x06b3966b38c6b3836b3796b36f6b3656b35b6b3526b3486b33f6b3356b32c6b3,
        0x226b3196b3106b3076b2fe6b2f46b2eb6b2e26b2d96b2d16b2c86b2bf6b2b66b,
        0x2ad6b2a56b29c6b2946b28b6b2836b27a6b2726b26a6b2626b25a6b2516b2496,
        0xb2416b2396b2326b22a6b2226b21a6b2136b20b6b2036b1fc6b1f46b1ed6b1e6,
        0x6b1de6b1d76b1d06b1c96b1c26b1ba6b1b46b1ad6b1a66b19f6b1986b1916b18,
        0xb6b1846b17e6b1776b1716b16a6b1646b15e6b1576b1516b14b6b1456b13f6b1,
        0x396b1336b12d6b1276b1226b11c6b1166b1116b10b6b1066b1006b0fb6b0f66b,
        0x0f06b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c46b0bf6b0ba6b0b66,
        0xb0b16b0ad6b0a86b0a46b09f6b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0746b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03d6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0286b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ff779fd279f8a79f1e79e9179de579d1b79c3679b3879a23798fa797c07967,
        0x779521793bf79254790e378f6c78df178c7378af378972787f278672784f3783,
        0x77781fd7808677f1177da077c3377acb7796577804776a87754f773fa772aa77,
        0x15e7701776ed376d9476c5976b22769f0768c1767967666f7654c7642d763117,
        0x61fa760e675fd575ec875dbe75cb775bb475ab4759b7758bd757c6756d2755e1,
        0x754f3754087531f75239751567507574f9774ebb74de174d0a74c3574b6374a9,
        0x3749c5748f97482f74767746a2745de7451c7445c7439e742e2742287416f740,
        0xb97400473f5073e9f73dee73d4073c9373be873b3e73a96739ef73949738a673,
        0x80373762736c27362373586734ea73450733b67331e73287731f27315d730ca7,
        0x303872fa772f1772e8872dfa72d6d72ce172c5772bcd72b4472abd72a36729b0,
        0x7292c728a872825727a372722726a272622725a472526724a97242e723b27233,
        0x8722bf72246721ce72157720e17206b71ff671f8271f0e71e9c71e2a71db871d,
        0x4871cd871c6971bfa71b8c71b1f71ab271a46719db71970719067189d7183471,
        0x7cb71764716fd7169671630715cb71566715027149e7143b713d871376713147,
        0x12b371253711f37119371134710d6710787101a70fbd70f6170f0470ea970e4e,
        0x70df370d9970d3f70ce570c8d70c3470bdc70b8470b2d70ad770a8070a2a709d,
        0x5709807092b708d7708837082f707dc7078970737706e57069470642705f1705,
        0xa17055170501704b27046370414703c6703787032a702dd7029070243701f770,
        0x1ab7016070114700c97007f700346ffea6ffa16ff576ff0e6fec56fe7d6fe356,
        0xfded6fda56fd5e6fd176fcd06fc8a6fc446fbfe6fbb96fb736fb2e6faea6faa5,
        0x6fa616fa1d6f9da6f9966f9536f9106f8ce6f88c6f84a6f8086f7c66f7856f74,
        0x46f7036f6c36f6826f6426f6036f5c36f5846f5456f5066f4c76f4896f44b6f4,
        0x0d6f3cf6f3926f3556f3186f2db6f29e6f2626f2266f1ea6f1ae6f1736f1386f,
        0x0fd6f0c26f0876f04d6f0136efd96ef9f6ef656ef2c6eef36eeba6ee816ee496,
        0xee106edd86eda06ed686ed316ecf96ecc26ec8b6ec546ec1e6ebe76ebb16eb7b,
        0x6eb456eb0f6eada6eaa46ea6f6ea3a6ea056e9d16e99c6e9686e9346e9006e8c,
        0xc6e8986e8656e8326e7ff6e7cc6e7996e7666e7346e7026e6d06e69e6e66c6e6,
        0x3a6e6096e5d76e5a66e5756e5446e5146e4e36e4b36e4836e4536e4236e3f36e,
        0x3c36e3946e3656e3356e3066e2d86e2a96e27a6e24c6e21e6e1ef6e1c16e1946,
        0xe1666e1386e10b6e0dd6e0b06e0836e0566e02a6dffd6dfd16dfa46df786df4c,
        0x6df206def46dec96de9d6de726de466de1b6ddf06ddc56dd9b6dd706dd456dd1,
        0xb6dcf16dcc76dc9d6dc736dc496dc1f6dbf66dbcc6dba36db7a6db516db286da,
        0xff6dad76daae6da866da5d6da356da0d6d9e56d9bd6d9966d96e6d9476d91f6d,
        0x8f86d8d16d8aa6d8836d85c6d8356d80f6d7e86d7c26d79c6d7756d74f6d7296,
        0xd7046d6de6d6b86d6936d66d6d6486d6236d5fe6d5d96d5b46d58f6d56b6d546,
        0x6d5226d4fd6d4d96d4b56d4916d46d6d4496d4256d4026d3de6d3bb6d3976d37,
        0x46d3516d32e6d30b6d2e86d2c56d2a36d2806d25e6d23b6d2196d1f76d1d56d1,
        0xb36d1916d16f6d14d6d12c6d10a6d0e96d0c76d0a66d0856d0646d0436d0226d,
        0x0016cfe16cfc06cf9f6cf7f6cf5f6cf3e6cf1e6cefe6cede6cebe6ce9f6ce7f6,
        0xce5f6ce406ce206ce016cde26cdc26cda36cd846cd656cd466cd286cd096ccea,
        0x6cccc6ccad6cc8f6cc716cc536cc346cc166cbf86cbdb6cbbd6cb9f6cb826cb6,
        0x46cb476cb296cb0c6caef6cad26cab46ca976ca7b6ca5e6ca416ca246ca086c9,
        0xeb6c9cf6c9b36c9966c97a6c95e6c9426c9266c90a6c8ee6c8d36c8b76c89b6c,
        0x8806c8646c8496c82e6c8136c7f76c7dc6c7c16c7a66c78c6c7716c7566c73c6,
        0xc7216c7076c6ec6c6d26c6b86c69d6c6836c6696c64f6c6356c61c6c6026c5e8,
        0x6c5cf6c5b56c59c6c5826c5696c5506c5366c51d6c5046c4eb6c4d26c4ba6c4a,
        0x16c4886c4706c4576c43f6c4266c40e6c3f56c3dd6c3c56c3ad6c3956c37d6c3,
        0x656c34d6c3366c31e6c3066c2ef6c2d76c2c06c2a96c2916c27a6c2636c24c6c,
        0x2356c21e6c2076c1f06c1d96c1c36c1ac6c1966c17f6c1696c1526c13c6c1266,
        0xc10f6c0f96c0e36c0cd6c0b76c0a26c08c6c0766c0606c04b6c0356c0206c00a,
        0x6bff56bfe06bfca6bfb56bfa06bf8b6bf766bf616bf4c6bf386bf236bf0e6bef,
        0x96bee56bed06bebc6bea86be936be7f6be6b6be576be436be2f6be1b6be076bd,
        0xf36bddf6bdcb6bdb86bda46bd916bd7d6bd6a6bd566bd436bd306bd1d6bd0a6b,
        0xcf76bce46bcd16bcbe6bcab6bc986bc856bc736bc606bc4e6bc3b6bc296bc166,
        0xbc046bbf26bbe06bbce6bbbb6bba96bb976bb866bb746bb626bb506bb3f6bb2d,
        0x6bb1b6bb0a6baf86bae76bad66bac46bab36baa26ba916ba806ba6f6ba5e6ba4,
        0xd6ba3c6ba2b6ba1b6ba0a6b9fa6b9e96b9d86b9c86b9b86b9a76b9976b9876b9,
        0x776b9676b9576b9476b9376b9276b9176b9076b8f76b8e86b8d86b8c96b8b96b,
        0x8aa6b89a6b88b6b87c6b86c6b85d6b84e6b83f6b8306b8216b8126b8036b7f56,
        0xb7e66b7d76b7c96b7ba6b7ab6b79d6b78f6b7806b7726b7646b7556b7476b739,
        0x6b72b6b71d6b70f6b7016b6f46b6e66b6d86b6ca6b6bd6b6af6b6a26b6946b68,
        0x76b67a6b66c6b65f6b6526b6456b6386b62b6b61e6b6116b6046b5f76b5ea6b5,
        0xde6b5d16b5c46b5b86b5ab6b59f6b5926b5866b57a6b56e6b5616b5556b5496b,
        0x53d6b5316b5256b5196b50e6b5026b4f66b4eb6b4df6b4d36b4c86b4bc6b4b16,
        0xb4a66b49a6b48f6b4846b4796b46e6b4636b4586b44d6b4426b4376b42c6b422,
        0x6b4176b40d6b4026b3f76b3ed6b3e36b3d86b3ce6b3c46b3ba6b3af6b3a56b39,
        0xb6b3916b3876b37e6b3746b36a6b3606b3576b34d6b3436b33a6b3316b3276b3,
        0x1e6b3156b30b6b3026b2f96b2f06b2e76b2de6b2d56b2cc6b2c36b2bb6b2b26b,
        0x2a96b2a16b2986b28f6b2876b27f6b2766b26e6b2666b25e6b2556b24d6b2456,
        0xb23d6b2356b22e6b2266b21e6b2166b20f6b2076b2006b1f86b1f16b1e96b1e2,
        0x6b1db6b1d36b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19b6b1956b18e6b18,
        0x76b1816b17a6b1746b16d6b1676b1616b15a6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1256b11f6b1196b1146b10e6b1086b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e36b0de6b0d96b0d46b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 200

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
        checkHeight grid (reachTick 140 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 200 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 200 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 200 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 200 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 200 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 200 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P200
