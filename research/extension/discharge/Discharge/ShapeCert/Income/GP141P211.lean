import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbbc7caf37c9ae7c7fe7c5f37c3a97c11f7be767bbb27b8de7b6037b32,
        0xe7b05c7ad937aad57a8277a5877a2f97a07979e0979ba97995b7971b794e8792,
        0xc5790b078ea878cad78abe788dc787057853a78378781c27801477e7177cd677,
        0xb44779bb77839776bf7754c773e27727d7712076fc876e7876d2d76be876aa87,
        0x696e768397670a765de764b8763977627a761617604d75f3d75e3075d2875c23,
        0x75b2275a247592a758337574075650755627547875391752ad751cb750ec7501,
        0x074f3774e6074d8c74cba74bea74b1d74a5274989748c2747fe7473b7467b745,
        0xbd74500744467438d742d6742217416e740bd7400d73f5f73eb273e0873d5e73,
        0xcb773c1073b6c73ac973a2773986738e87384a737ae7371373679735e17354a7,
        0x34b4734207338c732fa73269731d97314a730bd7303072fa472f1a72e9172e08,
        0x72d8172cfb72c7572bf172b6d72aeb72a69729e972969728ea7286c727ef7277,
        0x3726f77267d726037258a725127249b72424723ae72339722c572251721df721,
        0x6d720fb7208a7201b71fab71f3d71ecf71e6271df571d8971d1e71cb371c4971,
        0xbe071b7771b0f71aa771a40719da719747190f718aa71846717e27177f7171d7,
        0x16bb7165a715f97159971539714da7147b7141c713bf7136171305712a87124c,
        0x711f1711967113c710e2710887102f70fd770f7e70f2770ecf70e7870e2270dc,
        0xc70d7670d2170ccc70c7870c2470bd070b7d70b2a70ad870a8670a34709e3709,
        0x9270942708f2708a27085370804707b57076770719706cb7067e70631705e470,
        0x5987054c70500704b57046a70420703d57038b70342702f8702af702677021e7,
        0x01d67018e7014770100700b9700727002c6ffe66ffa06ff5b6ff166fed16fe8c,
        0x6fe486fe046fdc06fd7d6fd396fcf66fcb46fc716fc2f6fbed6fbab6fb6a6fb2,
        0x96fae86faa76fa676fa276f9e76f9a76f9686f9296f8ea6f8ab6f86d6f82e6f7,
        0xf06f7b36f7756f7386f6fb6f6be6f6816f6456f6096f5cd6f5916f5566f51a6f,
        0x4df6f4a46f46a6f42f6f3f56f3bb6f3816f3486f30e6f2d56f29c6f2636f22b6,
        0xf1f26f1ba6f1826f14a6f1136f0db6f0a46f06d6f0366f0006efc96ef936ef5d,
        0x6ef276eef16eebb6ee866ee516ee1c6ede76edb26ed7e6ed4a6ed166ece26eca,
        0xe6ec7a6ec476ec146ebe16ebae6eb7b6eb486eb166eae46eab16ea806ea4e6ea,
        0x1c6e9eb6e9b96e9886e9576e9276e8f66e8c56e8956e8656e8356e8056e7d56e,
        0x7a66e7766e7476e7186e6e96e6ba6e68b6e65d6e62e6e6006e5d26e5a46e5766,
        0xe5496e51b6e4ee6e4c06e4936e4666e43a6e40d6e3e06e3b46e3886e35b6e32f,
        0x6e3036e2d86e2ac6e2816e2556e22a6e1ff6e1d46e1a96e17e6e1546e1296e0f,
        0xf6e0d56e0ab6e0816e0576e02d6e0046dfda6dfb16df886df5f6df366df0d6de,
        0xe46debc6de936de6b6de436de1a6ddf26ddcb6dda36dd7b6dd546dd2c6dd056d,
        0xcde6dcb76dc906dc696dc426dc1b6dbf56dbce6dba86db826db5c6db366db106,
        0xdaea6dac56da9f6da7a6da546da2f6da0a6d9e56d9c06d99b6d9776d9526d92d,
        0x6d9096d8e56d8c16d89d6d8796d8556d8316d80d6d7ea6d7c66d7a36d7806d75,
        0xc6d7396d7166d6f46d6d16d6ae6d68c6d6696d6476d6246d6026d5e06d5be6d5,
        0x9c6d57a6d5596d5376d5156d4f46d4d36d4b16d4906d46f6d44e6d42d6d40c6d,
        0x3ec6d3cb6d3ab6d38a6d36a6d34a6d3296d3096d2e96d2c96d2aa6d28a6d26a6,
        0xd24b6d22b6d20c6d1ed6d1cd6d1ae6d18f6d1706d1516d1336d1146d0f56d0d7,
        0x6d0b86d09a6d07c6d05e6d03f6d0216d0036cfe66cfc86cfaa6cf8c6cf6f6cf5,
        0x16cf346cf176cefa6cedc6cebf6cea26ce866ce696ce4c6ce2f6ce136cdf66cd,
        0xda6cdbd6cda16cd856cd696cd4d6cd316cd156ccf96ccdd6ccc26cca66cc8b6c,
        0xc6f6cc546cc396cc1e6cc026cbe76cbcc6cbb16cb976cb7c6cb616cb476cb2c6,
        0xcb126caf76cadd6cac36caa86ca8e6ca746ca5a6ca416ca276ca0d6c9f36c9da,
        0x6c9c06c9a76c98d6c9746c95b6c9426c9286c90f6c8f66c8de6c8c56c8ac6c89,
        0x36c87b6c8626c84a6c8316c8196c8016c7e86c7d06c7b86c7a06c7886c7706c7,
        0x596c7416c7296c7126c6fa6c6e36c6cb6c6b46c69d6c6856c66e6c6576c6406c,
        0x6296c6126c5fb6c5e56c5ce6c5b76c5a16c58a6c5746c55e6c5476c5316c51b6,
        0xc5056c4ef6c4d96c4c36c4ad6c4976c4816c46c6c4566c4416c42b6c4166c400,
        0x6c3eb6c3d66c3c16c3ac6c3976c3826c36d6c3586c3436c32e6c31a6c3056c2f,
        0x06c2dc6c2c86c2b36c29f6c28b6c2766c2626c24e6c23a6c2266c2126c1ff6c1,
        0xeb6c1d76c1c36c1b06c19c6c1896c1756c1626c14f6c13c6c1286c1156c1026c,
        0x0ef6c0dc6c0c96c0b76c0a46c0916c07e6c06c6c0596c0476c0346c0226c0106,
        0xbffe6bfeb6bfd96bfc76bfb56bfa36bf916bf7f6bf6e6bf5c6bf4a6bf396bf27,
        0x6bf166bf046bef36bee16bed06bebf6beae6be9d6be8c6be7b6be6a6be596be4,
        0x86be376be266be166be056bdf56bde46bdd46bdc36bdb36bda36bd936bd826bd,
        0x726bd626bd526bd426bd326bd236bd136bd036bcf36bce46bcd46bcc56bcb56b,
        0xca66bc976bc876bc786bc696bc5a6bc4b6bc3c6bc2d6bc1e6bc0f6bc006bbf16,
        0xbbe36bbd46bbc56bbb76bba86bb9a6bb8c6bb7d6bb6f6bb616bb536bb456bb37,
        0x6bb296bb1b6bb0d6baff6baf16bae36bad66bac86babb6baad6baa06ba926ba8,
        0x56ba786ba6a6ba5d6ba506ba436ba366ba296ba1c6ba0f6ba026b9f56b9e96b9,
        0xdc6b9cf6b9c36b9b66b9aa6b99d6b9916b9856b9796b96c6b9606b9546b9486b,
        0x93c6b9306b9246b9186b90d6b9016b8f56b8ea6b8de6b8d36b8c76b8bc6b8b06,
        0xb8a56b89a6b88f6b8836b8786b86d6b8626b8576b84d6b8426b8376b82c6b822,
        0x6b8176b80c6b8026b7f76b7ed6b7e36b7d86b7ce6b7c46b7ba6b7b06b7a56b79,
        0xb6b7926b7886b77e6b7746b76a6b7616b7576b74d6b7446b73a6b7316b7286b7,
        0x1e6b7156b70c6b7036b6f96b6f06b6e76b6de6b6d66b6cd6b6c46b6bb6b6b26b,
        0x6aa6b6a16b6996b6906b6886b67f6b6776b66f6b6676b65e6b6566b64e6b6466,
        0xb63e6b6366b62f6b6276b61f6b6176b6106b6086b6016b5f96b5f26b5ea6b5e3,
        0x6b5dc6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59d6b5966b58f6b58,
        0x96b5826b57c6b5756b56f6b5686b5626b55c6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52c6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4fa6b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b56,
        0xb4b06b4ac6b4a76b4a36b49f6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43b6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40e6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cbde7cb577ca4f7c8d37c6f47c4c97c25e7bfc37bd0c7ba3f7b7687b4907b1b,
        0xd7aef07ac2c7a9777a6d07a43a7a1b379f3b79cd379a7d79836795fc793d2791,
        0xb678fa878da778bb2789ca787ed7861c784567829a780e877f4077da177c0b77,
        0xa7d778f87777a77604774957732e771cd7707276f1e76dd176c8976b4676a097,
        0x68d2767a0766737654a7642676307761ec760d675fc475eb575dab75ca475ba1,
        0x75aa2759a6758ae757b9756c7755d8754ed754047531e7523b7515b7507e74fa,
        0x374ecb74df574d2274c5174b8374ab7749ed749257485f7479c746db7461b745,
        0x5e744a2743e9743317427b741c7741157406473fb573f0873e5d73db373d0a73,
        0xc6373bbe73b1a73a77739d67393773899737fc73760736c67362d73595734ff7,
        0x346a733d673343732b17322173191731037307672fea72f5f72ed572e4c72dc4,
        0x72d3d72cb872c3372baf72b2c72aaa72a29729a972929728ab7282d727b17273,
        0x5726ba72640725c67254e724d67245f723e972374722ff7228b72218721a5721,
        0x34720c37205271fe371f7471f0671e9871e2b71dbf71d5371ce871c7e71c1471,
        0xbab71b4371adb71a7471a0d719a771941718dc7187871814717b17174e716ec7,
        0x168a71629715c97156971509714aa7144b713ed7139071333712d67127a7121f,
        0x711c3711697110f710b57105c7100370faa70f5270efb70ea470e4d70df770da,
        0x170d4c70cf770ca270c4e70bfa70ba770b5470b0170aaf70a5d70a0c709bb709,
        0x6a7091a708ca7087a7082b707dc7078e70740706f2706a4706577060a705be70,
        0x57270526704db7049070445703fa703b0703677031d702d47028b70243701fa7,
        0x01b27016b70123700dc700967004f700096ffc36ff7e6ff386fef36feae6fe6a,
        0x6fe266fde26fd9e6fd5b6fd186fcd56fc926fc506fc0e6fbcc6fb8b6fb496fb0,
        0x86fac86fa876fa476fa076f9c76f9886f9486f9096f8ca6f88c6f84e6f80f6f7,
        0xd26f7946f7576f7196f6dc6f6a06f6636f6276f5eb6f5af6f5736f5386f4fd6f,
        0x4c26f4876f44d6f4126f3d86f39e6f3646f32b6f2f26f2b96f2806f2476f20e6,
        0xf1d66f19e6f1666f12e6f0f76f0c06f0886f0526f01b6efe46efae6ef786ef42,
        0x6ef0c6eed66eea16ee6c6ee366ee016edcd6ed986ed646ed306ecfc6ecc86ec9,
        0x46ec616ec2d6ebfa6ebc76eb946eb626eb2f6eafd6eacb6ea986ea676ea356ea,
        0x036e9d26e9a16e9706e93f6e90e6e8de6e8ad6e87d6e84d6e81d6e7ed6e7bd6e,
        0x78e6e75f6e72f6e7006e6d16e6a36e6746e6466e6176e5e96e5bb6e58d6e55f6,
        0xe5326e5046e4d76e4aa6e47d6e4506e4236e3f76e3ca6e39e6e3716e3456e319,
        0x6e2ee6e2c26e2966e26b6e2406e2146e1e96e1bf6e1946e1696e13f6e1146e0e,
        0xa6e0c06e0966e06c6e0426e0196dfef6dfc66df9c6df736df4a6df216def96de,
        0xd06dea76de7f6de576de2e6de066ddde6ddb76dd8f6dd676dd406dd186dcf16d,
        0xcca6dca36dc7c6dc556dc2f6dc086dbe26dbbb6db956db6f6db496db236dafd6,
        0xdad76dab26da8c6da676da426da1c6d9f76d9d26d9ae6d9896d9646d9406d91b,
        0x6d8f76d8d36d8af6d88b6d8676d8436d81f6d7fc6d7d86d7b56d7916d76e6d74,
        0xb6d7286d7056d6e26d6bf6d69d6d67a6d6586d6356d6136d5f16d5cf6d5ad6d5,
        0x8b6d5696d5486d5266d5056d4e36d4c26d4a16d4806d45f6d43e6d41d6d3fc6d,
        0x3db6d3bb6d39a6d37a6d35a6d3396d3196d2f96d2d96d2ba6d29a6d27a6d25a6,
        0xd23b6d21c6d1fc6d1dd6d1be6d19f6d1806d1616d1426d1236d1056d0e66d0c8,
        0x6d0a96d08b6d06d6d04e6d0306d0126cff46cfd76cfb96cf9b6cf7e6cf606cf4,
        0x36cf256cf086ceeb6cece6ceb16ce946ce776ce5a6ce3e6ce216ce046cde86cd,
        0xcc6cdaf6cd936cd776cd5b6cd3f6cd236cd076cceb6ccd06ccb46cc986cc7d6c,
        0xc626cc466cc2b6cc106cbf56cbda6cbbf6cba46cb896cb6f6cb546cb396cb1f6,
        0xcb046caea6cad06cab66ca9b6ca816ca676ca4d6ca346ca1a6ca006c9e66c9cd,
        0x6c9b36c99a6c9816c9676c94e6c9356c91c6c9036c8ea6c8d16c8b86c8a06c88,
        0x76c86e6c8566c83d6c8256c80d6c7f56c7dc6c7c46c7ac6c7946c77c6c7646c7,
        0x4d6c7356c71d6c7066c6ee6c6d76c6bf6c6a86c6916c67a6c6636c64c6c6356c,
        0x61e6c6076c5f06c5d96c5c36c5ac6c5966c57f6c5696c5526c53c6c5266c5106,
        0xc4fa6c4e46c4ce6c4b86c4a26c48c6c4776c4616c44b6c4366c4206c40b6c3f6,
        0x6c3e06c3cb6c3b66c3a16c38c6c3776c3626c34d6c3396c3246c30f6c2fb6c2e,
        0x66c2d26c2bd6c2a96c2956c2816c26c6c2586c2446c2306c21c6c2086c1f56c1,
        0xe16c1cd6c1ba6c1a66c1936c17f6c16c6c1586c1456c1326c11f6c10c6c0f96c,
        0x0e66c0d36c0c06c0ad6c09a6c0886c0756c0636c0506c03e6c02b6c0196c0076,
        0xbff46bfe26bfd06bfbe6bfac6bf9a6bf886bf776bf656bf536bf416bf306bf1e,
        0x6bf0d6befb6beea6bed96bec86beb66bea56be946be836be726be616be506be4,
        0x06be2f6be1e6be0e6bdfd6bdec6bddc6bdcc6bdbb6bdab6bd9b6bd8a6bd7a6bd,
        0x6a6bd5a6bd4a6bd3a6bd2a6bd1b6bd0b6bcfb6bcec6bcdc6bccc6bcbd6bcae6b,
        0xc9e6bc8f6bc806bc706bc616bc526bc436bc346bc256bc166bc086bbf96bbea6,
        0xbbdb6bbcd6bbbe6bbb06bba16bb936bb856bb766bb686bb5a6bb4c6bb3e6bb30,
        0x6bb226bb146bb066baf86baea6badd6bacf6bac16bab46baa66ba996ba8c6ba7,
        0xe6ba716ba646ba576ba496ba3c6ba2f6ba226ba156ba096b9fc6b9ef6b9e26b9,
        0xd66b9c96b9bd6b9b06b9a46b9976b98b6b97f6b9726b9666b95a6b94e6b9426b,
        0x9366b92a6b91e6b9136b9076b8fb6b8f06b8e46b8d86b8cd6b8c16b8b66b8ab6,
        0xb89f6b8946b8896b87e6b8736b8686b85d6b8526b8476b83c6b8326b8276b81c,
        0x6b8126b8076b7fd6b7f26b7e86b7dd6b7d36b7c96b7bf6b7b56b7aa6b7a06b79,
        0x66b78d6b7836b7796b76f6b7656b75c6b7526b7496b73f6b7366b72c6b7236b7,
        0x1a6b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6c06b6b76b6ae6b,
        0x6a66b69d6b6946b68c6b6846b67b6b6736b66b6b6636b65a6b6526b64a6b6426,
        0xb63a6b6326b62b6b6236b61b6b6146b60c6b6046b5fd6b5f56b5ee6b5e76b5df,
        0x6b5d86b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a76b5a06b5996b5936b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5596b5526b54c6b5466b5406b53a6b5,
        0x346b52f6b5296b5236b51d6b5186b5126b50d6b5076b5026b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4ca6b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45d6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43f6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40b6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 211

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
        checkHeight grid (reachTick 141 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 211 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 211 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 211 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 211 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P211
