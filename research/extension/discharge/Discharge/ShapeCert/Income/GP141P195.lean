import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bf778bdc78bb078b7278b2278ac478a55789d77894a788b0788097875,
        0x678698785cf784fc784227833f78256781667806f77f7577e7777d7477c6e77b,
        0x6577a5b7794f7784177732776237751477405772f6771e8770d976fcd76ec176,
        0xdb676cae76ba676a9f7699b7689976798766987659b764a0763a7762b0761bb7,
        0x60c875fd775ee975dfc75d1175c2975b4275a5e7597c7589c757bd756e175607,
        0x7552f7545975385752b3751e2751147504874f7d74eb474ded74d2874c6574ba,
        0x374ae374a2574968748ad747f47473c74686745d27451f7446e743bd7430f742,
        0x62741b77410d7406473fbd73f1773e7273dcf73d2d73c8c73bed73b4f73ab273,
        0xa167397c738e37384b737b47371e7368a735f673564734d273442733b3733257,
        0x32987320c73180730f67306d72fe572f5e72ed772e5272dce72d4a72cc872c46,
        0x72bc572b4572ac672a47729ca7294d728d172856727dc72762726ea72672725f,
        0xb725847250e7249a72425723b27233f722cd7225b721ea7217a7210b7209c720,
        0x2e71fc071f5471ee771e7c71e1171da771d3d71cd471c6b71c0371b9c71b3571,
        0xacf71a6971a047199f7193b718d87187571812717b07174f716ee7168e7162e7,
        0x15ce7157071511714b371456713f97139c71340712e57128a7122f711d57117b,
        0x71122710c9710717101970fc170f6a70f1370ebd70e6770e1270dbd70d6870d1,
        0x470cc070c6d70c1970bc770b7470b2270ad170a8070a2f709de7098e7093f708,
        0xef708a07085170803707b5707677071a706cd7068170634705e87059d7055170,
        0x506704bc7047170427703de703947034b70302702ba702727022a701e27019b7,
        0x01547010d700c7700817003b6fff56ffb06ff6b6ff266fee26fe9d6fe596fe16,
        0x6fdd26fd8f6fd4c6fd0a6fcc76fc856fc446fc026fbc16fb806fb3f6fafe6fab,
        0xe6fa7e6fa3e6f9fe6f9bf6f9806f9416f9026f8c46f8866f8486f80a6f7cd6f7,
        0x8f6f7526f7166f6d96f69d6f6606f6246f5e96f5ad6f5726f5376f4fc6f4c16f,
        0x4876f44d6f4136f3d96f39f6f3666f32d6f2f46f2bb6f2826f24a6f2116f1d96,
        0xf1a26f16a6f1336f0fb6f0c46f08d6f0576f0206efea6efb46ef7e6ef486ef12,
        0x6eedd6eea86ee736ee3e6ee096edd56eda06ed6c6ed386ed046ecd16ec9d6ec6,
        0xa6ec376ec046ebd16eb9e6eb6c6eb396eb076ead56eaa36ea726ea406ea0f6e9,
        0xde6e9ad6e97c6e94b6e91a6e8ea6e8ba6e88a6e85a6e82a6e7fa6e7cb6e79b6e,
        0x76c6e73d6e70e6e6df6e6b16e6826e6546e6266e5f86e5ca6e59c6e56e6e5416,
        0xe5136e4e66e4b96e48c6e45f6e4336e4066e3da6e3ae6e3826e3566e32a6e2fe,
        0x6e2d26e2a76e27c6e2506e2256e1fa6e1d06e1a56e17a6e1506e1266e0fb6e0d,
        0x16e0a86e07e6e0546e02a6e0016dfd86dfaf6df856df5d6df346df0b6dee26de,
        0xba6de926de696de416de196ddf16ddca6dda26dd7a6dd536dd2c6dd056dcdd6d,
        0xcb66dc906dc696dc426dc1c6dbf56dbcf6dba96db836db5d6db376db116daeb6,
        0xdac66daa06da7b6da566da316da0c6d9e76d9c26d99d6d9796d9546d9306d90c,
        0x6d8e76d8c36d89f6d87b6d8586d8346d8106d7ed6d7ca6d7a66d7836d7606d73,
        0xd6d71a6d6f76d6d56d6b26d6906d66d6d64b6d6296d6066d5e46d5c36d5a16d5,
        0x7f6d55d6d53c6d51a6d4f96d4d86d4b66d4956d4746d4536d4336d4126d3f16d,
        0x3d16d3b06d3906d3706d34f6d32f6d30f6d2ef6d2cf6d2b06d2906d2706d2516,
        0xd2326d2126d1f36d1d46d1b56d1966d1776d1586d1396d11b6d0fc6d0de6d0bf,
        0x6d0a16d0836d0656d0476d0296d00b6cfed6cfcf6cfb16cf946cf766cf596cf3,
        0xc6cf1e6cf016cee46cec76ceaa6ce8d6ce716ce546ce376ce1b6cdfe6cde26cd,
        0xc66cda96cd8d6cd716cd556cd396cd1d6cd026cce66ccca6ccaf6cc936cc786c,
        0xc5c6cc416cc266cc0b6cbf06cbd56cbba6cb9f6cb856cb6a6cb4f6cb356cb1a6,
        0xcb006cae66cacc6cab16ca976ca7d6ca636ca4a6ca306ca166c9fc6c9e36c9c9,
        0x6c9b06c9976c97d6c9646c94b6c9326c9196c9006c8e76c8ce6c8b56c89d6c88,
        0x46c86c6c8536c83b6c8226c80a6c7f26c7da6c7c26c7aa6c7926c77a6c7626c7,
        0x4b6c7336c71b6c7046c6ec6c6d56c6be6c6a66c68f6c6786c6616c64a6c6336c,
        0x61c6c6056c5ef6c5d86c5c16c5ab6c5946c57e6c5686c5516c53b6c5256c50f6,
        0xc4f96c4e36c4cd6c4b76c4a16c48c6c4766c4606c44b6c4356c4206c40b6c3f5,
        0x6c3e06c3cb6c3b66c3a16c38c6c3776c3626c34d6c3396c3246c30f6c2fb6c2e,
        0x66c2d26c2bd6c2a96c2956c2816c26d6c2586c2446c2316c21d6c2096c1f56c1,
        0xe16c1ce6c1ba6c1a76c1936c1806c16c6c1596c1466c1336c1206c10d6c0fa6c,
        0x0e76c0d46c0c16c0ae6c09b6c0896c0766c0646c0516c03f6c02c6c01a6c0086,
        0xbff66bfe36bfd16bfbf6bfad6bf9c6bf8a6bf786bf666bf546bf436bf316bf20,
        0x6bf0e6befd6beec6beda6bec96beb86bea76be966be856be746be636be526be4,
        0x16be316be206be0f6bdff6bdee6bdde6bdcd6bdbd6bdad6bd9d6bd8c6bd7c6bd,
        0x6c6bd5c6bd4c6bd3c6bd2c6bd1d6bd0d6bcfd6bcee6bcde6bccf6bcbf6bcb06b,
        0xca06bc916bc826bc736bc636bc546bc456bc366bc276bc196bc0a6bbfb6bbec6,
        0xbbde6bbcf6bbc16bbb26bba46bb956bb876bb796bb6a6bb5c6bb4e6bb406bb32,
        0x6bb246bb166bb086bafb6baed6badf6bad16bac46bab66baa96ba9b6ba8e6ba8,
        0x16ba746ba666ba596ba4c6ba3f6ba326ba256ba186ba0b6b9fe6b9f26b9e56b9,
        0xd86b9cc6b9bf6b9b36b9a66b99a6b98e6b9816b9756b9696b95d6b9516b9456b,
        0x9396b92d6b9216b9156b90a6b8fe6b8f26b8e76b8db6b8d06b8c46b8b96b8ae6,
        0xb8a26b8976b88c6b8816b8766b86b6b8606b8556b84a6b83f6b8346b82a6b81f,
        0x6b8146b80a6b7ff6b7f56b7eb6b7e06b7d66b7cc6b7c26b7b76b7ad6b7a36b79,
        0x96b78f6b7866b77c6b7726b7686b75f6b7556b74b6b7426b7386b72f6b7266b7,
        0x1c6b7136b70a6b7016b6f86b6ef6b6e66b6dd6b6d46b6cb6b6c26b6ba6b6b16b,
        0x6a86b6a06b6976b68f6b6866b67e6b6766b66d6b6656b65d6b6556b64d6b6456,
        0xb63d6b6356b62d6b6256b61e6b6166b60e6b6076b5ff6b5f86b5f16b5e96b5e2,
        0x6b5db6b5d36b5cc6b5c56b5be6b5b76b5b06b5a96b5a26b59c6b5956b58e6b58,
        0x86b5816b57b6b5746b56e6b5676b5616b55b6b5556b54f6b5496b5426b53d6b5,
        0x376b5316b52b6b5256b51f6b51a6b5146b50f6b5096b5046b4fe6b4f96b4f46b,
        0x4ef6b4e96b4e46b4df6b4da6b4d56b4d06b4cc6b4c76b4c26b4bd6b4b96b4b46,
        0xb4b06b4ab6b4a76b4a36b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4766b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b4296b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfc78bea78bc678b9078b4a78af378a8c78a1578990788fd7885c787af786f,
        0x778633785657848e783b0782ca781dd780ea77ff177ef577df477cf077be977a,
        0xdf779d4778c7777b9776aa7759a7748b7737c7726e771607705276f4676e3b76,
        0xd3176c2976b2276a1c769197681776717766197651d764237632b76235761417,
        0x604f75f5f75e7175d8675c9c75bb575acf759ec7590b7582c7574f756747559a,
        0x754c3753ee7531b7524a7517a750ad74fe274f1874e5074d8a74cc674c0374b4,
        0x274a83749c67490a7485074798746e17462c74578744c67441574366742b8742,
        0x0c74161740b87401073f6973ec473e2073d7e73cdc73c3c73b9e73b0073a6473,
        0x9c97392f73897737ff73769736d473640735ad7351b7348a733fa7336c732de7,
        0x3251731c67313b730b27302972fa172f1a72e9572e1072d8c72d0972c8672c05,
        0x72b8572b0572a8672a087298b7290f72894728197279f72726726ae72636725b,
        0xf72549724d47245f723eb72378723067229472223721b272142720d37206571f,
        0xf771f8a71f1d71eb171e4671ddc71d7171d0871c9f71c3771bcf71b6871b0271,
        0xa9c71a36719d17196d71909718a671843717e17177f7171e716be7165e715fe7,
        0x159f71540714e27148471427713cb7136e71313712b77125c71202711a87114f,
        0x710f67109d7104570fed70f9670f3f70ee870e9270e3c70de770d9270d3e70ce,
        0xa70c9670c4370bf070b9d70b4b70afa70aa870a5770a07709b67096670917708,
        0xc8708797082a707dc7078e70741706f4706a77065a7060e705c2705777052c70,
        0x4e1704967044c70402703b97037070327702de702967024e70206701be701777,
        0x0130700ea700a47005e700186ffd26ff8d6ff486ff046febf6fe7b6fe386fdf4,
        0x6fdb16fd6e6fd2b6fce96fca66fc646fc236fbe16fba06fb5f6fb1e6fade6fa9,
        0xe6fa5e6fa1e6f9df6f99f6f9606f9226f8e36f8a56f8676f8296f7eb6f7ae6f7,
        0x716f7346f6f76f6bb6f67e6f6426f6076f5cb6f5906f5546f5196f4df6f4a46f,
        0x46a6f4306f3f66f3bc6f3826f3496f3106f2d76f29e6f2666f22e6f1f56f1bd6,
        0xf1866f14e6f1176f0e06f0a96f0726f03b6f0056efcf6ef996ef636ef2d6eef8,
        0x6eec26ee8d6ee586ee236edef6edba6ed866ed526ed1e6ecea6ecb76ec836ec5,
        0x06ec1d6ebea6ebb76eb856eb526eb206eaee6eabc6ea8a6ea596ea276e9f66e9,
        0xc56e9946e9636e9336e9026e8d26e8a26e8716e8426e8126e7e26e7b36e7846e,
        0x7546e7256e6f76e6c86e6996e66b6e63d6e60f6e5e16e5b36e5856e5576e52a6,
        0xe4fd6e4d06e4a36e4766e4496e41c6e3f06e3c46e3986e36b6e3406e3146e2e8,
        0x6e2bd6e2916e2666e23b6e2106e1e56e1ba6e1906e1656e13b6e1116e0e66e0b,
        0xc6e0936e0696e03f6e0166dfec6dfc36df9a6df716df486df1f6def76dece6de,
        0xa66de7d6de556de2d6de056dddd6ddb66dd8e6dd676dd3f6dd186dcf16dcca6d,
        0xca36dc7c6dc566dc2f6dc086dbe26dbbc6db966db706db4a6db246dafe6dad96,
        0xdab36da8e6da696da436da1e6d9f96d9d46d9b06d98b6d9676d9426d91e6d8fa,
        0x6d8d56d8b16d88d6d86a6d8466d8226d7ff6d7db6d7b86d7956d7726d74f6d72,
        0xc6d7096d6e66d6c36d6a16d67e6d65c6d63a6d6186d5f56d5d36d5b26d5906d5,
        0x6e6d54d6d52b6d50a6d4e86d4c76d4a66d4856d4646d4436d4226d4026d3e16d,
        0x3c06d3a06d3806d35f6d33f6d31f6d2ff6d2df6d2c06d2a06d2806d2616d2416,
        0xd2226d2036d1e36d1c46d1a56d1866d1676d1496d12a6d10b6d0ed6d0ce6d0b0,
        0x6d0926d0746d0566d0386d01a6cffc6cfde6cfc06cfa36cf856cf686cf4a6cf2,
        0xd6cf106cef36ced66ceb96ce9c6ce7f6ce626ce466ce296ce0c6cdf06cdd46cd,
        0xb76cd9b6cd7f6cd636cd476cd2b6cd0f6ccf46ccd86ccbc6cca16cc856cc6a6c,
        0xc4f6cc346cc196cbfd6cbe26cbc86cbad6cb926cb776cb5d6cb426cb286cb0d6,
        0xcaf36cad96cabf6caa46ca8a6ca706ca576ca3d6ca236ca096c9f06c9d66c9bd,
        0x6c9a36c98a6c9716c9576c93e6c9256c90c6c8f36c8db6c8c26c8a96c8906c87,
        0x86c85f6c8476c82f6c8166c7fe6c7e66c7ce6c7b66c79e6c7866c76e6c7566c7,
        0x3f6c7276c7106c6f86c6e16c6c96c6b26c69b6c6846c66d6c6556c63f6c6286c,
        0x6116c5fa6c5e36c5cd6c5b66c5a06c5896c5736c55c6c5466c5306c51a6c5046,
        0xc4ee6c4d86c4c26c4ac6c4966c4816c46b6c4566c4406c42b6c4156c4006c3eb,
        0x6c3d56c3c06c3ab6c3966c3816c36c6c3586c3436c32e6c31a6c3056c2f06c2d,
        0xc6c2c86c2b36c29f6c28b6c2776c2636c24e6c23b6c2276c2136c1ff6c1eb6c1,
        0xd86c1c46c1b06c19d6c1896c1766c1636c14f6c13c6c1296c1166c1036c0f06c,
        0x0dd6c0ca6c0b76c0a56c0926c07f6c06d6c05a6c0486c0366c0236c0116bfff6,
        0xbfed6bfda6bfc86bfb66bfa46bf936bf816bf6f6bf5d6bf4c6bf3a6bf296bf17,
        0x6bf066bef46bee36bed26bec06beaf6be9e6be8d6be7c6be6b6be5a6be4a6be3,
        0x96be286be186be076bdf66bde66bdd66bdc56bdb56bda56bd946bd846bd746bd,
        0x646bd546bd446bd346bd256bd156bd056bcf56bce66bcd66bcc76bcb76bca86b,
        0xc996bc896bc7a6bc6b6bc5c6bc4d6bc3e6bc2f6bc206bc116bc026bbf46bbe56,
        0xbbd66bbc86bbb96bbab6bb9c6bb8e6bb806bb726bb636bb556bb476bb396bb2b,
        0x6bb1d6bb0f6bb016baf46bae66bad86bacb6babd6bab06baa26ba956ba876ba7,
        0xa6ba6d6ba606ba536ba456ba386ba2b6ba1f6ba126ba056b9f86b9eb6b9df6b9,
        0xd26b9c66b9b96b9ad6b9a06b9946b9886b97b6b96f6b9636b9576b94b6b93f6b,
        0x9336b9276b91b6b90f6b9046b8f86b8ec6b8e16b8d56b8ca6b8bf6b8b36b8a86,
        0xb89d6b8916b8866b87b6b8706b8656b85a6b84f6b8456b83a6b82f6b8246b81a,
        0x6b80f6b8056b7fa6b7f06b7e56b7db6b7d16b7c76b7bc6b7b26b7a86b79e6b79,
        0x46b78a6b7816b7776b76d6b7636b75a6b7506b7476b73d6b7346b72a6b7216b7,
        0x186b70f6b7056b6fc6b6f36b6ea6b6e16b6d86b6cf6b6c76b6be6b6b56b6ad6b,
        0x6a46b69b6b6936b68b6b6826b67a6b6726b6696b6616b6596b6516b6496b6416,
        0xb6396b6316b6296b6226b61a6b6126b60b6b6036b5fc6b5f46b5ed6b5e66b5de,
        0x6b5d76b5d06b5c96b5c26b5bb6b5b46b5ad6b5a66b59f6b5986b5926b58b6b58,
        0x46b57e6b5776b5716b56b6b5646b55e6b5586b5526b54c6b5456b53f6b53a6b5,
        0x346b52e6b5286b5226b51d6b5176b5116b50c6b5066b5016b4fc6b4f66b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c46b4c06b4bb6b4b66b4b26,
        0xb4ad6b4a96b4a56b4a06b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4786b4756b4716b46d6b46a6b4666b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 195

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
        checkHeight grid (reachTick 141 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 195 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 195 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 195 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 195 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 195 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 195 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P195
