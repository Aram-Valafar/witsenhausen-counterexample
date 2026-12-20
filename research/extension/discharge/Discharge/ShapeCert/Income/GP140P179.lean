import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P179

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074bff74bfa74bf374be874bdb74bca74bb774ba174b8874b6c74b4e74b2,
        0xc74b0874ae174ab874a8c74a5d74a2c749f8749c27498a7494f74912748d3748,
        0x927484e74808747c1747777472c746df746907463f745ed7459874543744ec74,
        0x49374439743de7438174324742c57426474203741a17413e740d9740747400e7,
        0x3fa773f4073ed873e6f73e0573d9b73d3073cc473c5873bec73b7f73b1273aa5,
        0x73a37739c87395a738eb7387c7380d7379d7372e736be7364e735de7356e734f,
        0xe7348e7341e733ae7333e732ce7325e731ef7317f7310f730a07303072fc172f,
        0x5272ee372e7472e0572d9772d2972cbb72c4d72bdf72b7272b0572a9872a2c72,
        0x9c072954728e87287c72811727a67273c726d272668725fe725957252c724c37,
        0x245b723f37238b72324722bd72256721f07218a72124720bf7205a71ff571f91,
        0x71f2d71eca71e6771e0471da171d3f71cdd71c7c71c1b71bba71b5a71afa71a9,
        0xa71a3b719dc7197d7191f718c17186471806717a97174d716f1716957163a715,
        0xde7158471529714cf714757141c713c37136a71312712ba712627120b711b471,
        0x15d71107710b17105b7100670fb070f5c70f0770eb370e5f70e0c70db970d667,
        0x0d1470cc170c6f70c1e70bcd70b7c70b2b70adb70a8b70a3b709eb7099c7094d,
        0x708ff708b17086370815707c87077b7072e706e17069570649705fd705b27056,
        0x77051c704d2704877043d703f4703aa7036170318702cf702877023f701f7701,
        0xaf7016870121700da700937004d700076ffc16ff7c6ff366fef16feac6fe686f,
        0xe236fddf6fd9c6fd586fd156fcd16fc8f6fc4c6fc096fbc76fb856fb446fb026,
        0xfac16fa806fa3f6f9fe6f9be6f97e6f93e6f8fe6f8bf6f87f6f8406f8016f7c3,
        0x6f7846f7466f7086f6ca6f68d6f64f6f6126f5d56f5986f55c6f51f6f4e36f4a,
        0x76f46c6f4306f3f56f3ba6f37f6f3446f3096f2cf6f2956f25b6f2216f1e76f1,
        0xae6f1746f13b6f1036f0ca6f0916f0596f0216efe96efb16ef7a6ef426ef0b6e,
        0xed46ee9d6ee666ee306edf96edc36ed8d6ed576ed216ecec6ecb76ec816ec4c6,
        0xec176ebe36ebae6eb7a6eb466eb126eade6eaaa6ea776ea436ea106e9dd6e9aa,
        0x6e9776e9456e9126e8e06e8ae6e87c6e84a6e8186e7e76e7b56e7846e7536e72,
        0x26e6f16e6c06e6906e6606e62f6e5ff6e5cf6e5a06e5706e5416e5116e4e26e4,
        0xb36e4846e4556e4276e3f86e3ca6e39b6e36d6e33f6e3116e2e46e2b66e2896e,
        0x25b6e22e6e2016e1d46e1a86e17b6e14e6e1226e0f66e0ca6e09e6e0726e0466,
        0xe01a6dfef6dfc36df986df6d6df426df176deec6dec26de976de6d6de436de18,
        0x6ddee6ddc46dd9b6dd716dd476dd1e6dcf56dccb6dca26dc796dc516dc286dbf,
        0xf6dbd76dbae6db866db5e6db366db0e6dae66dabe6da976da6f6da486da206d9,
        0xf96d9d26d9ab6d9846d95d6d9376d9106d8ea6d8c46d89d6d8776d8516d82b6d,
        0x8056d7e06d7ba6d7956d76f6d74a6d7256d7006d6db6d6b66d6916d66c6d6486,
        0xd6236d5ff6d5db6d5b66d5926d56e6d54b6d5276d5036d4df6d4bc6d4996d475,
        0x6d4526d42f6d40c6d3e96d3c66d3a36d3816d35e6d33c6d3196d2f76d2d56d2b,
        0x36d2916d26f6d24d6d22b6d20a6d1e86d1c76d1a56d1846d1636d1426d1216d1,
        0x006d0df6d0be6d09d6d07d6d05c6d03c6d01c6cffb6cfdb6cfbb6cf9b6cf7b6c,
        0xf5c6cf3c6cf1c6cefd6cedd6cebe6ce9f6ce7f6ce606ce416ce226ce036cde46,
        0xcdc66cda76cd896cd6a6cd4c6cd2d6cd0f6ccf16ccd36ccb56cc976cc796cc5b,
        0x6cc3e6cc206cc036cbe56cbc86cbab6cb8d6cb706cb536cb366cb196cafc6cae,
        0x06cac36caa66ca8a6ca6d6ca516ca356ca196c9fc6c9e06c9c46c9a96c98d6c9,
        0x716c9556c93a6c91e6c9036c8e76c8cc6c8b16c8956c87a6c85f6c8446c8296c,
        0x80f6c7f46c7d96c7bf6c7a46c78a6c76f6c7556c73b6c7206c7066c6ec6c6d26,
        0xc6b86c69f6c6856c66b6c6526c6386c61f6c6056c5ec6c5d36c5b96c5a06c587,
        0x6c56e6c5556c53c6c5246c50b6c4f26c4da6c4c16c4a96c4906c4786c4606c44,
        0x76c42f6c4176c3ff6c3e76c3cf6c3b76c3a06c3886c3706c3596c3416c32a6c3,
        0x136c2fb6c2e46c2cd6c2b66c29f6c2886c2716c25a6c2436c22d6c2166c1ff6c,
        0x1e96c1d26c1bc6c1a66c18f6c1796c1636c14d6c1376c1216c10b6c0f56c0df6,
        0xc0ca6c0b46c09f6c0896c0746c05e6c0496c0336c01e6c0096bff46bfdf6bfca,
        0x6bfb56bfa06bf8b6bf776bf626bf4d6bf396bf246bf106befb6bee76bed36beb,
        0xf6beaa6be966be826be6e6be5a6be476be336be1f6be0b6bdf86bde46bdd16bd,
        0xbd6bdaa6bd966bd836bd706bd5d6bd4a6bd376bd246bd116bcfe6bceb6bcd86b,
        0xcc66bcb36bca06bc8e6bc7b6bc696bc576bc446bc326bc206bc0e6bbfc6bbea6,
        0xbbd86bbc66bbb46bba26bb906bb7f6bb6d6bb5b6bb4a6bb386bb276bb166bb04,
        0x6baf36bae26bad16bac06baaf6ba9e6ba8d6ba7c6ba6b6ba5a6ba4a6ba396ba2,
        0x86ba186ba076b9f76b9e76b9d66b9c66b9b66b9a66b9966b9866b9766b9666b9,
        0x566b9466b9366b9266b9176b9076b8f86b8e86b8d96b8c96b8ba6b8ab6b89b6b,
        0x88c6b87d6b86e6b85f6b8506b8416b8326b8236b8156b8066b7f76b7e96b7da6,
        0xb7cb6b7bd6b7af6b7a06b7926b7846b7766b7676b7596b74b6b73d6b7306b722,
        0x6b7146b7066b6f86b6eb6b6dd6b6d06b6c26b6b56b6a76b69a6b68d6b67f6b67,
        0x26b6656b6586b64b6b63e6b6316b6246b6176b60b6b5fe6b5f16b5e56b5d86b5,
        0xcb6b5bf6b5b36b5a66b59a6b58e6b5816b5756b5696b55d6b5516b5456b5396b,
        0x52d6b5226b5166b50a6b4ff6b4f36b4e86b4dc6b4d16b4c56b4ba6b4af6b4a36,
        0xb4986b48d6b4826b4776b46c6b4616b4566b44b6b4416b4366b42b6b4216b416,
        0x6b40c6b4016b3f76b3ec6b3e26b3d86b3ce6b3c46b3ba6b3af6b3a56b39c6b39,
        0x26b3886b37e6b3746b36b6b3616b3576b34e6b3446b33b6b3326b3286b31f6b3,
        0x166b30d6b3046b2fb6b2f16b2e96b2e06b2d76b2ce6b2c56b2bd6b2b46b2ab6b,
        0x2a36b29a6b2926b2896b2816b2796b2716b2686b2606b2586b2506b2486b2406,
        0xb2386b2316b2296b2216b2196b2126b20a6b2036b1fb6b1f46b1ed6b1e56b1de,
        0x6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1926b18b6b18,
        0x56b17e6b1786b1716b16b6b1656b15e6b1586b1526b14c6b1466b1406b13a6b1,
        0x346b12e6b1296b1236b11d6b1186b1126b10d6b1076b1026b0fc6b0f76b0f26b,
        0x0ed6b0e86b0e26b0dd6b0d96b0d46b0cf6b0ca6b0c56b0c16b0bc6b0b76b0b36,
        0xb0ae6b0aa6b0a66b0a16b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0616b05d6b05a6b0576b0546b05,
        0x16b04e6b04b6b0486b0456b0426b03f6b03d6b03a6b0376b0356b0326b0306b0,
        0x2e6b02b6b0296b0276b0256b0236b0216b01f6b01d6b01b6b0196b0186b0166b,
        0x0146b0136b0116b0106b00f6b00d6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0026b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74bff74bfc74bf674bed74be174bd374bc174bac74b9574b7a74b5d74b3d74b1,
        0xa74af574acd74aa274a7474a4574a12749dd749a67496d74931748f3748b2748,
        0x707482b747e57479c7475174705746b77466774616745c27456d74517744bf74,
        0x4667440c743b074352742f47429474234741d27416f7410b740a77404173fdb7,
        0x3f7373f0c73ea373e3a73dd073d6573cfa73c8e73c2273bb673b4973adb73a6d,
        0x739ff7399173922738b373844737d573765736f67368673616735a673536734c,
        0x673456733e673376733067329673226731b673147730d77306872ff872f8972f,
        0x1a72eab72e3d72dce72d6072cf272c8472c1672ba972b3c72acf72a62729f672,
        0x9897291e728b272847727dc72771727077269d72633725c972560724f77248f7,
        0x2427723bf72357722f07228972223721bd72157720f27208c7202871fc371f5f,
        0x71efb71e9871e3571dd271d7071d0e71cad71c4b71bea71b8a71b2a71aca71a6,
        0xa71a0b719ac7194e718f07189271835717d87177b7171f716c3716677160c715,
        0xb171556714fc714a271449713ef713977133e712e67128e71236711df7118871,
        0x132710dc710867103070fdb70f8670f3170edd70e8970e3670de270d8f70d3d7,
        0x0cea70c9870c4770bf570ba470b5370b0370ab370a6370a13709c47097570926,
        0x708d87088a7083c707ee707a17075470707706bb7066f70623705d87058c7054,
        0x1704f7704ac7046270418703cf703857033c702f4702ab702637021b701d3701,
        0x8c70144700fd700b7700707002a6ffe46ff9e6ff596ff146fecf6fe8a6fe466f,
        0xe016fdbd6fd7a6fd366fcf36fcb06fc6d6fc2b6fbe86fba66fb646fb236fae16,
        0xfaa06fa5f6fa1e6f9de6f99e6f95e6f91e6f8de6f89f6f8606f8216f7e26f7a3,
        0x6f7656f7276f6e96f6ab6f66e6f6316f5f46f5b76f57a6f53e6f5016f4c56f48,
        0x96f44e6f4126f3d76f39c6f3616f3266f2ec6f2b26f2786f23e6f2046f1ca6f1,
        0x916f1586f11f6f0e66f0ae6f0756f03d6f0056efcd6ef956ef5e6ef266eeef6e,
        0xeb86ee816ee4b6ee146edde6eda86ed726ed3c6ed076ecd16ec9c6ec676ec326,
        0xebfd6ebc96eb946eb606eb2c6eaf86eac46ea906ea5d6ea2a6e9f66e9c36e991,
        0x6e95e6e92b6e8f96e8c76e8956e8636e8316e7ff6e7ce6e79d6e76b6e73a6e70,
        0x96e6d96e6a86e6786e6476e6176e5e76e5b86e5886e5586e5296e4fa6e4ca6e4,
        0x9b6e46d6e43e6e40f6e3e16e3b26e3846e3566e3286e2fb6e2cd6e29f6e2726e,
        0x2456e2186e1eb6e1be6e1916e1656e1386e10c6e0e06e0b46e0886e05c6e0306,
        0xe0056dfd96dfae6df836df586df2d6df026ded76deac6de826de586de2d6de03,
        0x6ddd96ddb06dd866dd5c6dd336dd096dce06dcb76dc8e6dc656dc3c6dc136dbe,
        0xb6dbc26db9a6db726db4a6db226dafa6dad26daaa6da836da5b6da346da0d6d9,
        0xe66d9bf6d9986d9716d94a6d9246d8fd6d8d76d8b06d88a6d8646d83e6d8186d,
        0x7f36d7cd6d7a76d7826d75d6d7376d7126d6ed6d6c86d6a36d67f6d65a6d6366,
        0xd6116d5ed6d5c96d5a46d5806d55c6d5396d5156d4f16d4ce6d4aa6d4876d464,
        0x6d4406d41d6d3fa6d3d76d3b56d3926d36f6d34d6d32a6d3086d2e66d2c46d2a,
        0x26d2806d25e6d23c6d21a6d1f96d1d76d1b66d1956d1736d1526d1316d1106d0,
        0xef6d0ce6d0ae6d08d6d06d6d04c6d02c6d00c6cfeb6cfcb6cfab6cf8b6cf6b6c,
        0xf4c6cf2c6cf0c6ceed6cecd6ceae6ce8f6ce706ce516ce326ce136cdf46cdd56,
        0xcdb66cd986cd796cd5b6cd3c6cd1e6cd006cce26ccc46cca66cc886cc6a6cc4d,
        0x6cc2f6cc116cbf46cbd66cbb96cb9c6cb7f6cb626cb456cb286cb0b6caee6cad,
        0x16cab56ca986ca7c6ca5f6ca436ca276ca0b6c9ee6c9d26c9b66c99b6c97f6c9,
        0x636c9476c92c6c9106c8f56c8da6c8be6c8a36c8886c86d6c8526c8376c81c6c,
        0x8016c7e76c7cc6c7b16c7976c77c6c7626c7486c72e6c7136c6f96c6df6c6c56,
        0xc6ac6c6926c6786c65e6c6456c62b6c6126c5f86c5df6c5c66c5ad6c5946c57b,
        0x6c5626c5496c5306c5176c4fe6c4e66c4cd6c4b56c49c6c4846c46c6c4536c43,
        0xb6c4236c40b6c3f36c3db6c3c36c3ac6c3946c37c6c3656c34d6c3366c31e6c3,
        0x076c2f06c2d96c2c16c2aa6c2936c27c6c2666c24f6c2386c2216c20b6c1f46c,
        0x1de6c1c76c1b16c19b6c1846c16e6c1586c1426c12c6c1166c1006c0ea6c0d56,
        0xc0bf6c0a96c0946c07e6c0696c0536c03e6c0296c0146bfff6bfe96bfd46bfbf,
        0x6bfab6bf966bf816bf6c6bf586bf436bf2e6bf1a6bf066bef16bedd6bec96beb,
        0x46bea06be8c6be786be646be506be3d6be296be156be026bdee6bdda6bdc76bd,
        0xb36bda06bd8d6bd7a6bd666bd536bd406bd2d6bd1a6bd076bcf46bce26bccf6b,
        0xcbc6bcaa6bc976bc856bc726bc606bc4d6bc3b6bc296bc176bc056bbf36bbe16,
        0xbbcf6bbbd6bbab6bb996bb876bb766bb646bb536bb416bb306bb1e6bb0d6bafc,
        0x6baea6bad96bac86bab76baa66ba956ba846ba736ba636ba526ba416ba316ba2,
        0x06ba106b9ff6b9ef6b9de6b9ce6b9be6b9ae6b99e6b98e6b97e6b96e6b95e6b9,
        0x4e6b93e6b92e6b91f6b90f6b8ff6b8f06b8e06b8d16b8c16b8b26b8a36b8946b,
        0x8856b8756b8666b8576b8486b83a6b82b6b81c6b80d6b7fe6b7f06b7e16b7d36,
        0xb7c46b7b66b7a76b7996b78b6b77d6b76f6b7606b7526b7446b7366b7296b71b,
        0x6b70d6b6ff6b6f26b6e46b6d66b6c96b6bb6b6ae6b6a16b6936b6866b6796b66,
        0xc6b65e6b6516b6446b6376b62b6b61e6b6116b6046b5f76b5eb6b5de6b5d26b5,
        0xc56b5b96b5ac6b5a06b5946b5886b57b6b56f6b5636b5576b54b6b53f6b5336b,
        0x5286b51c6b5106b5046b4f96b4ed6b4e26b4d66b4cb6b4c06b4b46b4a96b49e6,
        0xb4936b4886b47d6b4726b4676b45c6b4516b4466b43b6b4316b4266b41b6b411,
        0x6b4066b3fc6b3f26b3e76b3dd6b3d36b3c96b3bf6b3b46b3aa6b3a16b3976b38,
        0xd6b3836b3796b36f6b3666b35c6b3536b3496b3406b3366b32d6b3246b31a6b3,
        0x116b3086b2ff6b2f66b2ed6b2e46b2db6b2d26b2ca6b2c16b2b86b2b06b2a76b,
        0x29e6b2966b28e6b2856b27d6b2756b26c6b2646b25c6b2546b24c6b2446b23c6,
        0xb2346b22d6b2256b21d6b2166b20e6b2066b1ff6b1f86b1f06b1e96b1e26b1da,
        0x6b1d36b1cc6b1c56b1be6b1b76b1b06b1a96b1a36b19c6b1956b18e6b1886b18,
        0x16b17b6b1746b16e6b1686b1616b15b6b1556b14f6b1496b1436b13d6b1376b1,
        0x316b12b6b1266b1206b11a6b1156b10f6b10a6b1046b0ff6b0fa6b0f46b0ef6b,
        0x0ea6b0e56b0e06b0db6b0d66b0d16b0cc6b0c86b0c36b0be6b0ba6b0b56b0b16,
        0xb0ac6b0a86b0a36b09f6b09b6b0976b0936b08f6b08b6b0876b0836b07f6b07b,
        0x6b0776b0746b0706b06d6b0696b0666b0626b05f6b05c6b0586b0556b0526b04,
        0xf6b04c6b0496b0466b0436b0416b03e6b03b6b0396b0366b0346b0316b02f6b0,
        0x2c6b02a6b0286b0266b0246b0226b0206b01e6b01c6b01a6b0196b0176b0156b,
        0x0146b0126b0116b00f6b00e6b00d6b00c6b00a6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 179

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
        checkHeight grid (reachTick 140 179) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 179 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 140 179 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 140 179 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 140 179 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P179
