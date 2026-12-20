import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfe75bf775beb75bda75bc575bab75b8d75b6a75b4375b1775ae775ab,
        0x375a7b75a3f759fe759ba7597275927758d8758857582f757d67577a7571b756,
        0xb875654755ec7558275515754a675435753c27534c752d57525c751e17516575,
        0x0e77506774fe674f6474ee174e5d74dd874d5174cca74c4274bba74b3074aa67,
        0x4a1c74991749067487a747ee74761746d574648745bb7452e744a17441474387,
        0x742fa7426d741e174154740c87403b73faf73f2473e9873e0d73d8273cf873c6,
        0xd73be373b5a73ad173a48739c073938738b17382a737a47371e7369873613735,
        0x8f7350b734887340573382733007327f731fe7317e730fe7307f7300072f8272,
        0xf0572e8872e0b72d8f72d1472c9972c1f72ba572b2c72ab472a3c729c47294d7,
        0x28d772861727ec7277772703726907261d725aa72538724c772456723e572376,
        0x723067229872229721bc7214e720e2720767200a71f9f71f3471eca71e6071df,
        0x771d8e71d2671cbf71c5771bf171b8b71b2571abf71a5b719f6719927192f718,
        0xcc7186a71808717a671745716e47168471624715c57156671507714a97144b71,
        0x3ee7139171335712d97127d71222711c87116d71113710ba710607100870faf7,
        0x0f5770f0070ea870e5270dfb70da570d4f70cfa70ca570c5070bfc70ba870b55,
        0x70b0170aaf70a5c70a0a709b87096770916708c57087470824707d4707857073,
        0x6706e7706997064a705fd705af7056270515704c87047c70430703e470399703,
        0x4e70303702b97026f70225701db701927014970100700b87006f700286ffe06f,
        0xf996ff526ff0b6fec46fe7e6fe386fdf26fdad6fd686fd236fcde6fc9a6fc566,
        0xfc126fbce6fb8b6fb486fb056fac26fa806fa3e6f9fc6f9ba6f9796f9376f8f6,
        0x6f8b66f8756f8356f7f56f7b56f7766f7366f6f76f6b86f67a6f63b6f5fd6f5b,
        0xf6f5816f5446f5076f4c96f48d6f4506f4136f3d76f39b6f35f6f3246f2e86f2,
        0xad6f2726f2376f1fc6f1c26f1886f14e6f1146f0da6f0a16f0686f02f6eff66e,
        0xfbd6ef856ef4c6ef146eedc6eea56ee6d6ee366edfe6edc86ed916ed5a6ed246,
        0xeced6ecb76ec816ec4c6ec166ebe16ebab6eb766eb416eb0d6ead86eaa46ea70,
        0x6ea3c6ea086e9d46e9a06e96d6e93a6e9076e8d46e8a16e86f6e83c6e80a6e7d,
        0x86e7a66e7746e7426e7116e6e06e6ae6e67d6e64d6e61c6e5eb6e5bb6e58b6e5,
        0x5a6e52a6e4fb6e4cb6e49b6e46c6e43d6e40e6e3df6e3b06e3816e3536e3246e,
        0x2f66e2c86e29a6e26c6e23e6e2116e1e36e1b66e1896e15c6e12f6e1026e0d66,
        0xe0a96e07d6e0516e0256dff96dfcd6dfa16df756df4a6df1f6def36dec86de9d,
        0x6de736de486de1d6ddf36ddc96dd9e6dd746dd4a6dd216dcf76dccd6dca46dc7,
        0xa6dc516dc286dbff6dbd66dbad6db856db5c6db346db0b6dae36dabb6da936da,
        0x6b6da446da1c6d9f46d9cd6d9a66d97f6d9586d9316d90a6d8e36d8bc6d8966d,
        0x86f6d8496d8236d7fd6d7d76d7b16d78b6d7666d7406d71b6d6f56d6d06d6ab6,
        0xd6866d6616d63c6d6176d5f36d5ce6d5aa6d5856d5616d53d6d5196d4f56d4d1,
        0x6d4ad6d48a6d4666d4436d41f6d3fc6d3d96d3b66d3936d3706d34d6d32b6d30,
        0x86d2e66d2c36d2a16d27f6d25d6d23b6d2196d1f76d1d56d1b36d1926d1706d1,
        0x4f6d12e6d10d6d0ec6d0cb6d0aa6d0896d0686d0476d0276d0066cfe66cfc66c,
        0xfa56cf856cf656cf456cf256cf066cee66cec66cea76ce876ce686ce496ce296,
        0xce0a6cdeb6cdcc6cdae6cd8f6cd706cd516cd336cd156ccf66ccd86ccba6cc9c,
        0x6cc7e6cc606cc426cc246cc066cbe96cbcb6cbae6cb906cb736cb566cb386cb1,
        0xb6cafe6cae16cac56caa86ca8b6ca6f6ca526ca366ca196c9fd6c9e16c9c46c9,
        0xa86c98c6c9706c9556c9396c91d6c9016c8e66c8ca6c8af6c8946c8786c85d6c,
        0x8426c8276c80c6c7f16c7d66c7bc6c7a16c7866c76c6c7516c7376c71d6c7026,
        0xc6e86c6ce6c6b46c69a6c6806c6676c64d6c6336c6196c6006c5e66c5cd6c5b4,
        0x6c59b6c5816c5686c54f6c5366c51d6c5046c4ec6c4d36c4ba6c4a26c4896c47,
        0x16c4586c4406c4286c4106c3f86c3df6c3c76c3b06c3986c3806c3686c3516c3,
        0x396c3226c30a6c2f36c2db6c2c46c2ad6c2966c27f6c2686c2516c23a6c2236c,
        0x20c6c1f66c1df6c1c96c1b26c19c6c1856c16f6c1596c1436c12d6c1166c1016,
        0xc0eb6c0d56c0bf6c0a96c0946c07e6c0686c0536c03e6c0286c0136bffe6bfe8,
        0x6bfd36bfbe6bfa96bf946bf7f6bf6b6bf566bf416bf2d6bf186bf046beef6bed,
        0xb6bec66beb26be9e6be8a6be766be626be4e6be3a6be266be126bdfe6bdeb6bd,
        0xd76bdc46bdb06bd9d6bd896bd766bd636bd4f6bd3c6bd296bd166bd036bcf06b,
        0xcdd6bccb6bcb86bca56bc936bc806bc6d6bc5b6bc496bc366bc246bc126bc006,
        0xbbed6bbdb6bbc96bbb76bba66bb946bb826bb706bb5f6bb4d6bb3b6bb2a6bb18,
        0x6bb076baf66bae46bad36bac26bab16baa06ba8f6ba7e6ba6d6ba5c6ba4b6ba3,
        0xb6ba2a6ba196ba096b9f86b9e86b9d86b9c76b9b76b9a76b9976b9866b9766b9,
        0x666b9566b9476b9376b9276b9176b9086b8f86b8e86b8d96b8c96b8ba6b8ab6b,
        0x89b6b88c6b87d6b86e6b85f6b8506b8416b8326b8236b8146b8056b7f66b7e86,
        0xb7d96b7cb6b7bc6b7ae6b79f6b7916b7836b7746b7666b7586b74a6b73c6b72e,
        0x6b7206b7126b7046b6f76b6e96b6db6b6ce6b6c06b6b36b6a56b6986b68b6b67,
        0xd6b6706b6636b6566b6496b63c6b62f6b6226b6156b6086b5fb6b5ef6b5e26b5,
        0xd56b5c96b5bc6b5b06b5a36b5976b58b6b57f6b5726b5666b55a6b54e6b5426b,
        0x5366b52a6b51f6b5136b5076b4fb6b4f06b4e46b4d96b4cd6b4c26b4b76b4ab6,
        0xb4a06b4956b48a6b47f6b4746b4696b45e6b4536b4486b43d6b4326b4286b41d,
        0x6b4136b4086b3fe6b3f36b3e96b3de6b3d46b3ca6b3c06b3b66b3ac6b3a26b39,
        0x86b38e6b3846b37a6b3706b3676b35d6b3536b34a6b3406b3376b32e6b3246b3,
        0x1b6b3126b3096b2ff6b2f66b2ed6b2e46b2db6b2d36b2ca6b2c16b2b86b2b06b,
        0x2a76b29f6b2966b28e6b2856b27d6b2756b26c6b2646b25c6b2546b24c6b2446,
        0xb23c6b2346b22c6b2256b21d6b2156b20e6b2066b1ff6b1f76b1f06b1e86b1e1,
        0x6b1da6b1d36b1cc6b1c46b1bd6b1b66b1b06b1a96b1a26b19b6b1946b18e6b18,
        0x76b1816b17a6b1746b16d6b1676b1616b15a6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1256b11f6b1196b1146b10e6b1096b1036b0fe6b0f96b0f36b,
        0x0ee6b0e96b0e46b0df6b0da6b0d56b0d06b0cb6b0c66b0c26b0bd6b0b86b0b46,
        0xb0af6b0ab6b0a76b0a26b09e6b09a6b0966b0916b08d6b0896b0856b0826b07e,
        0x6b07a6b0766b0736b06f6b06b6b0686b0656b0616b05e6b05b6b0576b0546b05,
        0x16b04e6b04b6b0486b0456b0426b0406b03d6b03a6b0386b0356b0336b0306b0,
        0x2e6b02c6b0296b0276b0256b0236b0216b01f6b01d6b01b6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00d6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0026b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bff75bfa75bf175be275bcf75bb875b9c75b7c75b5775b2d75aff75acd75a9,
        0x775a5d75a1f759dc759967594d758ff758ae7585a75803757a87574a756e9756,
        0x8675620755b77554b754dd7546d753fb7538775310752987521e751a37512575,
        0x0a77502774fa574f2374e9f74e1a74d9474d0e74c8674bfe74b7574aeb74a617,
        0x49d67494b748bf74833747a77471b7468e7460174574744e87445a743cd74340,
        0x742b4742277419a7410e7408173ff573f6973ede73e5273dc773d3d73cb273c2,
        0x873b9f73b1573a8c73a047397c738f57386d737e773761736db73656735d1735,
        0x4d734c973446733c373341732bf7323e731be7313e730be7303f72fc172f4372,
        0xec672e4972dcd72d5172cd672c5c72be272b6972af072a7872a0072989729127,
        0x289c72826727b27273d726c972656725e372571724ff7248e7241d723ad7233e,
        0x722cf72260721f27218572118720ab7204071fd471f6971eff71e9571e2c71dc,
        0x371d5a71cf271c8b71c2471bbd71b5771af271a8d71a28719c471961718fd718,
        0x9b71838717d77177571714716b471654715f47159571536714d87147a7141d71,
        0x3c07136371307712ab71250711f57119a71140710e67108d7103470fdb70f837,
        0x0f2b70ed470e7d70e2670dd070d7a70d2570ccf70c7b70c2670bd270b7e70b2b,
        0x70ad870a8570a33709e17098f7093e708ed7089c7084c707fc707ad7075d7070,
        0xe706c07067170623705d6705887053b704ef704a2704567040a703bf70373703,
        0x29702de702947024a70200701b67016d70124700dc700937004b700046ffbc6f,
        0xf756ff2e6fee76fea16fe5b6fe156fdd06fd8a6fd456fd006fcbc6fc786fc346,
        0xfbf06fbac6fb696fb266fae36faa16fa5f6fa1d6f9db6f9996f9586f9176f8d6,
        0x6f8966f8556f8156f7d56f7956f7566f7176f6d86f6996f65b6f61c6f5de6f5a,
        0x06f5636f5256f4e86f4ab6f46e6f4326f3f56f3b96f37d6f3416f3066f2cb6f2,
        0x8f6f2546f21a6f1df6f1a56f16b6f1316f0f76f0be6f0846f04b6f0126efd96e,
        0xfa16ef686ef306eef86eec06ee896ee516ee1a6ede36edac6ed756ed3f6ed086,
        0xecd26ec9c6ec666ec316ebfb6ebc66eb916eb5c6eb276eaf26eabe6ea8a6ea56,
        0x6ea226e9ee6e9ba6e9876e9536e9206e8ed6e8ba6e8886e8556e8236e7f16e7b,
        0xf6e78d6e75b6e72a6e6f86e6c76e6966e6656e6346e6036e5d36e5a36e5726e5,
        0x426e5136e4e36e4b36e4846e4546e4256e3f66e3c76e3996e36a6e33b6e30d6e,
        0x2df6e2b16e2836e2556e2286e1fa6e1cd6e1a06e1726e1466e1196e0ec6e0bf6,
        0xe0936e0676e03b6e00f6dfe36dfb76df8b6df606df346df096dede6deb36de88,
        0x6de5d6de336de086ddde6ddb36dd896dd5f6dd356dd0c6dce26dcb86dc8f6dc6,
        0x66dc3d6dc136dbeb6dbc26db996db706db486db206daf76dacf6daa76da7f6da,
        0x576da306da086d9e16d9b96d9926d96b6d9446d91d6d8f66d8d06d8a96d8836d,
        0x85c6d8366d8106d7ea6d7c46d79e6d7786d7536d72d6d7086d6e36d6bd6d6986,
        0xd6736d64e6d62a6d6056d5e06d5bc6d5976d5736d54f6d52b6d5076d4e36d4bf,
        0x6d49c6d4786d4546d4316d40e6d3eb6d3c76d3a46d3826d35f6d33c6d3196d2f,
        0x76d2d46d2b26d2906d26e6d24c6d22a6d2086d1e66d1c46d1a36d1816d1606d1,
        0x3e6d11d6d0fc6d0db6d0ba6d0996d0786d0586d0376d0176cff66cfd66cfb56c,
        0xf956cf756cf556cf356cf156cef66ced66ceb66ce976ce786ce586ce396ce1a6,
        0xcdfb6cddc6cdbd6cd9e6cd7f6cd616cd426cd246cd056cce76ccc96ccab6cc8d,
        0x6cc6f6cc516cc336cc156cbf76cbda6cbbc6cb9f6cb816cb646cb476cb2a6cb0,
        0xd6caf06cad36cab66ca996ca7d6ca606ca446ca276ca0b6c9ef6c9d36c9b66c9,
        0x9a6c97e6c9636c9476c92b6c90f6c8f46c8d86c8bd6c8a16c8866c86b6c8506c,
        0x8356c81a6c7ff6c7e46c7c96c7ae6c7946c7796c75f6c7446c72a6c7106c6f56,
        0xc6db6c6c16c6a76c68d6c6736c65a6c6406c6266c60d6c5f36c5da6c5c06c5a7,
        0x6c58e6c5756c55c6c5436c52a6c5116c4f86c4df6c4c76c4ae6c4956c47d6c46,
        0x56c44c6c4346c41c6c4046c3eb6c3d36c3bc6c3a46c38c6c3746c35c6c3456c3,
        0x2d6c3166c2fe6c2e76c2d06c2b96c2a16c28a6c2736c25c6c2456c22f6c2186c,
        0x2016c1ea6c1d46c1bd6c1a76c1916c17a6c1646c14e6c1386c1226c10c6c0f66,
        0xc0e06c0ca6c0b46c09e6c0896c0736c05e6c0486c0336c01e6c0086bff36bfde,
        0x6bfc96bfb46bf9f6bf8a6bf756bf606bf4c6bf376bf226bf0e6bef96bee56bed,
        0x16bebc6bea86be946be806be6c6be586be446be306be1c6be086bdf56bde16bd,
        0xcd6bdba6bda66bd936bd806bd6c6bd596bd466bd336bd206bd0d6bcfa6bce76b,
        0xcd46bcc16bcae6bc9c6bc896bc776bc646bc526bc3f6bc2d6bc1b6bc096bbf66,
        0xbbe46bbd26bbc06bbae6bb9d6bb8b6bb796bb676bb566bb446bb336bb216bb10,
        0x6bafe6baed6badc6bacb6bab96baa86ba976ba866ba766ba656ba546ba436ba3,
        0x26ba226ba116ba016b9f06b9e06b9cf6b9bf6b9af6b99f6b98f6b97e6b96e6b9,
        0x5e6b94f6b93f6b92f6b91f6b90f6b9006b8f06b8e16b8d16b8c26b8b26b8a36b,
        0x8946b8846b8756b8666b8576b8486b8396b82a6b81b6b80d6b7fe6b7ef6b7e16,
        0xb7d26b7c36b7b56b7a76b7986b78a6b77c6b76d6b75f6b7516b7436b7356b727,
        0x6b7196b70b6b6fe6b6f06b6e26b6d56b6c76b6b96b6ac6b69f6b6916b6846b67,
        0x76b6696b65c6b64f6b6426b6356b6286b61b6b60f6b6026b5f56b5e86b5dc6b5,
        0xcf6b5c36b5b66b5aa6b59d6b5916b5856b5796b56c6b5606b5546b5486b53c6b,
        0x5306b5256b5196b50d6b5016b4f66b4ea6b4df6b4d36b4c86b4bc6b4b16b4a66,
        0xb49a6b48f6b4846b4796b46e6b4636b4586b44d6b4436b4386b42d6b4226b418,
        0x6b40d6b4036b3f86b3ee6b3e46b3d96b3cf6b3c56b3bb6b3b16b3a76b39d6b39,
        0x36b3896b37f6b3756b36c6b3626b3586b34f6b3456b33c6b3326b3296b3206b3,
        0x166b30d6b3046b2fb6b2f26b2e96b2e06b2d76b2ce6b2c56b2bd6b2b46b2ab6b,
        0x2a36b29a6b2926b2896b2816b2796b2706b2686b2606b2586b2506b2486b2406,
        0xb2386b2306b2286b2216b2196b2116b20a6b2026b1fb6b1f36b1ec6b1e56b1dd,
        0x6b1d66b1cf6b1c86b1c16b1ba6b1b36b1ac6b1a56b19e6b1986b1916b18a6b18,
        0x46b17d6b1776b1706b16a6b1646b15d6b1576b1516b14b6b1456b13f6b1396b1,
        0x336b12d6b1286b1226b11c6b1176b1116b10b6b1066b1016b0fb6b0f66b0f16b,
        0x0ec6b0e66b0e16b0dc6b0d76b0d36b0ce6b0c96b0c46b0bf6b0bb6b0b66b0b26,
        0xb0ad6b0a96b0a46b0a06b09c6b0986b0946b08f6b08b6b0876b0846b0806b07c,
        0x6b0786b0746b0716b06d6b06a6b0666b0636b05f6b05c6b0596b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0416b03e6b03c6b0396b0366b0346b0316b02f6b0,
        0x2d6b02b6b0286b0266b0246b0226b0206b01e6b01c6b01a6b0196b0176b0156b,
        0x0146b0126b0116b00f6b00e6b00d6b00c6b00a6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 183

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
        checkHeight grid (reachTick 140 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 140 183 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 183 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 140 183 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 183 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 183 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 183 :=
    (Slice.join 143807
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 183 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 183 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 183 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 183 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P183
