import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P194

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000787f7787dd787b27877578728786cd78660785e57855c784c6784227837,
        0x4782ba781f6781287805277f7377e8f77da377cb177bbb77ac1779c3778c1777,
        0xbc776b6775ad774a3773987728c771807707476f6876e5d76d5176c4776b3e76,
        0xa357692e768297672476622765217642276324762287612f7603775f4175e4d7,
        0x5d5b75c6b75b7e75a92759a8758c0757db756f77561575536754587537d752a3,
        0x751cb750f67502274f5074e8074db274ce574c1b74b5274a8c749c6749037484,
        0x274782746c3746077454c74493743db7432574270741bd7410c7405c73fad73f,
        0x0073e5473daa73d0173c5a73bb473b0f73a6c739c97392973889737eb7374e73,
        0x6b2736177357e734e57344e733b8733237328f731fd7316b730da7304b72fbc7,
        0x2f2f72ea372e1772d8d72d0372c7b72bf372b6d72ae772a62729de7295b728d9,
        0x72858727d872758726d97265b725de72562724e77246c723f272379723017228,
        0x9722137219c72127720b27203f71fcb71f5971ee771e7671e0571d9671d2671c,
        0xb871c4a71bdd71b7071b0471a9971a2e719c47195b718f27188971822717ba71,
        0x754716ee7168871623715bf7155b714f87149571433713d1713707130f712af7,
        0x124f711f07119171133710d5710787101b70fbe70f6370f0770eac70e5270df7,
        0x70d9e70d4570cec70c9470c3c70be470b8d70b3770ae070a8a70a35709e07098,
        0xb70937708e3708907083d707ea7079870746706f4706a37065370602705b2705,
        0x6270513704c47047570427703d97038b7033e702f1702a4702587020c701c170,
        0x1757012a700e0700957004b700016ffb86ff6f6ff266fede6fe956fe4d6fe066,
        0xfdbe6fd776fd316fcea6fca46fc5e6fc196fbd36fb8e6fb496fb056fac16fa7d,
        0x6fa396f9f56f9b26f96f6f92d6f8ea6f8a86f8666f8256f7e36f7a26f7616f72,
        0x16f6e06f6a06f6606f6216f5e16f5a26f5636f5246f4e66f4a86f46a6f42c6f3,
        0xee6f3b16f3746f3376f2fa6f2be6f2826f2466f20a6f1ce6f1936f1586f11d6f,
        0x0e26f0a86f06d6f0336eff96efc06ef866ef4d6ef146eedb6eea26ee6a6ee316,
        0xedf96edc16ed8a6ed526ed1b6ece46ecad6ec766ec3f6ec096ebd36eb9d6eb67,
        0x6eb316eafc6eac66ea916ea5c6ea276e9f36e9be6e98a6e9566e9226e8ee6e8b,
        0xb6e8876e8546e8216e7ee6e7bb6e7896e7566e7246e6f26e6c06e68e6e65d6e6,
        0x2b6e5fa6e5c96e5986e5676e5366e5066e4d66e4a56e4756e4456e4166e3e66e,
        0x3b76e3876e3586e3296e2fa6e2cc6e29d6e26f6e2406e2126e1e46e1b66e1896,
        0xe15b6e12e6e1006e0d36e0a66e0796e04c6e0206dff36dfc76df9b6df6f6df43,
        0x6df176deeb6dec06de946de696de3e6de136dde86ddbd6dd926dd686dd3e6dd1,
        0x36dce96dcbf6dc956dc6b6dc426dc186dbef6dbc66db9c6db736db4a6db226da,
        0xf96dad06daa86da806da576da2f6da076d9e06d9b86d9906d9696d9416d91a6d,
        0x8f36d8cc6d8a56d87e6d8576d8316d80a6d7e46d7bd6d7976d7716d74b6d7256,
        0xd7006d6da6d6b46d68f6d66a6d6446d61f6d5fa6d5d56d5b16d58c6d5676d543,
        0x6d51e6d4fa6d4d66d4b26d48e6d46a6d4466d4236d3ff6d3dc6d3b86d3956d37,
        0x26d34f6d32c6d3096d2e66d2c36d2a16d27e6d25c6d2396d2176d1f56d1d36d1,
        0xb16d18f6d16e6d14c6d12a6d1096d0e86d0c66d0a56d0846d0636d0426d0216d,
        0x0016cfe06cfbf6cf9f6cf7e6cf5e6cf3e6cf1e6cefe6cede6cebe6ce9e6ce7f6,
        0xce5f6ce406ce206ce016cde26cdc26cda36cd846cd656cd476cd286cd096cceb,
        0x6cccc6ccae6cc906cc716cc536cc356cc176cbf96cbdb6cbbe6cba06cb826cb6,
        0x56cb476cb2a6cb0d6caf06cad36cab66ca996ca7c6ca5f6ca426ca266ca096c9,
        0xed6c9d06c9b46c9986c97c6c9606c9446c9286c90c6c8f06c8d46c8b96c89d6c,
        0x8826c8666c84b6c8306c8146c7f96c7de6c7c36c7a96c78e6c7736c7586c73e6,
        0xc7236c7096c6ee6c6d46c6ba6c6a06c6866c66c6c6526c6386c61e6c6046c5eb,
        0x6c5d16c5b86c59e6c5856c56c6c5526c5396c5206c5076c4ee6c4d56c4bc6c4a,
        0x46c48b6c4726c45a6c4416c4296c4116c3f86c3e06c3c86c3b06c3986c3806c3,
        0x686c3506c3396c3216c3096c2f26c2da6c2c36c2ac6c2946c27d6c2666c24f6c,
        0x2386c2216c20a6c1f36c1dd6c1c66c1af6c1996c1826c16c6c1566c13f6c1296,
        0xc1136c0fd6c0e76c0d16c0bb6c0a56c08f6c07a6c0646c04e6c0396c0236c00e,
        0x6bff96bfe36bfce6bfb96bfa46bf8f6bf7a6bf656bf506bf3b6bf276bf126bef,
        0xd6bee96bed46bec06beab6be976be836be6f6be5b6be476be336be1f6be0b6bd,
        0xf76bde36bdcf6bdbc6bda86bd956bd816bd6e6bd5a6bd476bd346bd216bd0e6b,
        0xcfb6bce86bcd56bcc26bcaf6bc9c6bc8a6bc776bc646bc526bc3f6bc2d6bc1b6,
        0xbc086bbf66bbe46bbd26bbc06bbae6bb9c6bb8a6bb786bb666bb546bb436bb31,
        0x6bb206bb0e6bafd6baeb6bada6bac96bab76baa66ba956ba846ba736ba626ba5,
        0x16ba406ba306ba1f6ba0e6b9fe6b9ed6b9dd6b9cc6b9bc6b9ac6b99b6b98b6b9,
        0x7b6b96b6b95b6b94b6b93b6b92b6b91b6b90b6b8fc6b8ec6b8dc6b8cd6b8bd6b,
        0x8ae6b89e6b88f6b8806b8716b8616b8526b8436b8346b8256b8166b8086b7f96,
        0xb7ea6b7db6b7cd6b7be6b7b06b7a16b7936b7846b7766b7686b75a6b74b6b73d,
        0x6b72f6b7216b7136b7066b6f86b6ea6b6dc6b6cf6b6c16b6b36b6a66b6986b68,
        0xb6b67e6b6706b6636b6566b6496b63c6b62f6b6226b6156b6086b5fb6b5ee6b5,
        0xe26b5d56b5c86b5bc6b5af6b5a36b5966b58a6b57e6b5726b5656b5596b54d6b,
        0x5416b5356b5296b51d6b5126b5066b4fa6b4ee6b4e36b4d76b4cc6b4c06b4b56,
        0xb4aa6b49e6b4936b4886b47d6b4726b4676b45c6b4516b4466b43b6b4306b426,
        0x6b41b6b4106b4066b3fb6b3f16b3e66b3dc6b3d26b3c76b3bd6b3b36b3a96b39,
        0xf6b3956b38b6b3816b3776b36e6b3646b35a6b3516b3476b33e6b3346b32b6b3,
        0x216b3186b30f6b3066b2fc6b2f36b2ea6b2e16b2d86b2cf6b2c76b2be6b2b56b,
        0x2ac6b2a46b29b6b2936b28a6b2826b27a6b2716b2696b2616b2596b2516b2496,
        0xb2416b2396b2316b2296b2216b2196b2126b20a6b2036b1fb6b1f46b1ec6b1e5,
        0x6b1de6b1d66b1cf6b1c86b1c16b1ba6b1b36b1ac6b1a56b19e6b1986b1916b18,
        0xa6b1846b17d6b1766b1706b16a6b1636b15d6b1576b1516b14b6b1446b13e6b1,
        0x396b1336b12d6b1276b1216b11c6b1166b1106b10b6b1056b1006b0fb6b0f56b,
        0x0f06b0eb6b0e66b0e16b0dc6b0d76b0d26b0cd6b0c86b0c36b0bf6b0ba6b0b56,
        0xb0b16b0ac6b0a86b0a46b09f6b09b6b0976b0936b08f6b08b6b0876b0836b07f,
        0x6b07b6b0776b0736b0706b06c6b0696b0656b0626b05f6b05b6b0586b0556b05,
        0x26b04f6b04c6b0496b0466b0436b0406b03d6b03b6b0386b0366b0336b0316b0,
        0x2e6b02c6b02a6b0276b0256b0236b0216b01f6b01d6b01c6b01a6b0186b0166b,
        0x0156b0136b0126b0106b00f6b00e6b00c6b00b6b00a6b0096b0086b0076b0066,
        0xb0056b0046b0046b0036b0036b0026b0026b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x787fc787ea787c7787937874f786fa7869678622785a17851178474783cb7831,
        0x7782577818e780bc77fe277f0077e1877d2977c3577b3d77a41779417783e777,
        0x3877631775277741d7731177205770f976fed76ee176dd676ccb76bc176ab876,
        0x9b1768ab767a5766a2765a0764a0763a2762a5761ab760b275fbb75ec675dd37,
        0x5ce375bf475b0775a1c759347584d7576875685755a5754c6753ea7530f75236,
        0x751607508b74fb874ee774e1874d4b74c8074bb674aee74a2874964748a2747e,
        0x17472274665745a9744ef7443674380742ca7421674164740b37400473f5673e,
        0xaa73dff73d5573cad73c0673b6173abd73a1a73979738d8738397379c736ff73,
        0x664735ca7353173499734037336d732d973246731b373122730927300372f757,
        0x2ee972e5d72dd272d4872cbf72c3772bb072b2972aa472a207299d7291a72898,
        0x7281872798727187269a7261d725a072524724a97242f723b67233d722c57224,
        0xe721d772162720ed720787200571f9271f2071eae71e3d71dcd71d5e71cef71c,
        0x8171c1371ba671b3a71ace71a63719f97198f71926718bd71855717ee7178771,
        0x721716bb71656715f17158d71529714c67146471402713a07133f712df7127f7,
        0x121f711c07116271104710a67104970fec70f9070f3570ed970e7f70e2470dcb,
        0x70d7170d1870cc070c6870c1070bb970b6270b0b70ab570a6070a0a709b67096,
        0x17090d708ba7086670813707c17076f7071d706cc7067b7062a705da7058a705,
        0x3b704eb7049c7044e70400703b27036570317702cb7027e70232701e67019b70,
        0x15070105700ba70070700266ffdd6ff936ff4a6ff026feb96fe716fe2a6fde26,
        0xfd9b6fd546fd0d6fcc76fc816fc3b6fbf66fbb16fb6c6fb276fae36fa9f6fa5b,
        0x6fa176f9d46f9916f94e6f90c6f8c96f8876f8466f8046f7c36f7826f7416f70,
        0x16f6c06f6806f6406f6016f5c26f5836f5446f5056f4c76f4896f44b6f40d6f3,
        0xd06f3936f3566f3196f2dc6f2a06f2646f2286f1ec6f1b16f1756f13a6f1006f,
        0x0c56f08b6f0506f0166efdd6efa36ef6a6ef306eef76eebf6ee866ee4e6ee156,
        0xeddd6eda66ed6e6ed366ecff6ecc86ec916ec5b6ec246ebee6ebb86eb826eb4c,
        0x6eb166eae16eaac6ea776ea426ea0d6e9d96e9a46e9706e93c6e9086e8d56e8a,
        0x16e86e6e83b6e8086e7d56e7a26e7706e73d6e70b6e6d96e6a76e6766e6446e6,
        0x136e5e26e5b06e5806e54f6e51e6e4ee6e4bd6e48d6e45d6e42e6e3fe6e3ce6e,
        0x39f6e3706e3416e3126e2e36e2b46e2866e2576e2296e1fb6e1cd6e19f6e1726,
        0xe1446e1176e0ea6e0bd6e0906e0636e0366e00a6dfdd6dfb16df856df596df2d,
        0x6df016ded56deaa6de7f6de536de286ddfd6ddd36dda86dd7d6dd536dd286dcf,
        0xe6dcd46dcaa6dc806dc576dc2d6dc046dbda6dbb16db886db5f6db366db0d6da,
        0xe56dabc6da946da6c6da436da1b6d9f36d9cc6d9a46d97c6d9556d92e6d9066d,
        0x8df6d8b86d8916d86b6d8446d81d6d7f76d7d06d7aa6d7846d75e6d7386d7126,
        0xd6ed6d6c76d6a26d67c6d6576d6326d60d6d5e86d5c36d59e6d57a6d5556d531,
        0x6d50c6d4e86d4c46d4a06d47c6d4586d4346d4116d3ed6d3ca6d3a76d3836d36,
        0x06d33d6d31a6d2f76d2d56d2b26d28f6d26d6d24b6d2286d2066d1e46d1c26d1,
        0xa06d17e6d15d6d13b6d11a6d0f86d0d76d0b66d0956d0736d0536d0326d0116c,
        0xff06cfd06cfaf6cf8f6cf6e6cf4e6cf2e6cf0e6ceee6cece6ceae6ce8e6ce6f6,
        0xce4f6ce306ce106cdf16cdd26cdb36cd946cd756cd566cd376cd196ccfa6ccdb,
        0x6ccbd6cc9f6cc806cc626cc446cc266cc086cbea6cbcc6cbaf6cb916cb746cb5,
        0x66cb396cb1c6cafe6cae16cac46caa76ca8a6ca6d6ca516ca346ca176c9fb6c9,
        0xde6c9c26c9a66c98a6c96e6c9516c9366c91a6c8fe6c8e26c8c66c8ab6c88f6c,
        0x8746c8596c83d6c8226c8076c7ec6c7d16c7b66c79b6c7806c7666c74b6c7306,
        0xc7166c6fc6c6e16c6c76c6ad6c6936c6796c65f6c6456c62b6c6116c5f86c5de,
        0x6c5c46c5ab6c5926c5786c55f6c5466c52d6c5146c4fb6c4e26c4c96c4b06c49,
        0x76c47f6c4666c44e6c4356c41d6c4056c3ec6c3d46c3bc6c3a46c38c6c3746c3,
        0x5c6c3456c32d6c3156c2fe6c2e66c2cf6c2b76c2a06c2896c2726c25b6c2446c,
        0x22d6c2166c1ff6c1e86c1d16c1bb6c1a46c18e6c1776c1616c14b6c1346c11e6,
        0xc1086c0f26c0dc6c0c66c0b06c09a6c0846c06f6c0596c0446c02e6c0196c003,
        0x6bfee6bfd96bfc46bfae6bf996bf846bf6f6bf5a6bf466bf316bf1c6bf086bef,
        0x36bede6beca6beb66bea16be8d6be796be656be516be3d6be296be156be016bd,
        0xed6bdd96bdc66bdb26bd9e6bd8b6bd786bd646bd516bd3e6bd2a6bd176bd046b,
        0xcf16bcde6bccb6bcb86bca66bc936bc806bc6e6bc5b6bc496bc366bc246bc116,
        0xbbff6bbed6bbdb6bbc96bbb76bba56bb936bb816bb6f6bb5d6bb4c6bb3a6bb28,
        0x6bb176bb056baf46bae36bad16bac06baaf6ba9e6ba8d6ba7c6ba6b6ba5a6ba4,
        0x96ba386ba276ba176ba066b9f56b9e56b9d46b9c46b9b46b9a36b9936b9836b9,
        0x736b9636b9536b9436b9336b9236b9136b9036b8f46b8e46b8d56b8c56b8b66b,
        0x8a66b8976b8876b8786b8696b85a6b84b6b83c6b82d6b81e6b80f6b8006b7f16,
        0xb7e36b7d46b7c56b7b76b7a86b79a6b78c6b77d6b76f6b7616b7536b7446b736,
        0x6b7286b71a6b70c6b6ff6b6f16b6e36b6d56b6c86b6ba6b6ad6b69f6b6926b68,
        0x46b6776b66a6b65d6b64f6b6426b6356b6286b61b6b60e6b6016b5f56b5e86b5,
        0xdb6b5cf6b5c26b5b66b5a96b59d6b5906b5846b5786b56b6b55f6b5536b5476b,
        0x53b6b52f6b5236b5176b50c6b5006b4f46b4e96b4dd6b4d26b4c66b4bb6b4af6,
        0xb4a46b4996b48d6b4826b4776b46c6b4616b4566b44b6b4406b4366b42b6b420,
        0x6b4166b40b6b4006b3f66b3ec6b3e16b3d76b3cd6b3c26b3b86b3ae6b3a46b39,
        0xa6b3906b3866b37c6b3726b3696b35f6b3556b34c6b3426b3396b32f6b3266b3,
        0x1d6b3136b30a6b3016b2f86b2ef6b2e66b2dd6b2d46b2cb6b2c26b2b96b2b16b,
        0x2a86b2a06b2976b28f6b2866b27e6b2756b26d6b2656b25d6b2556b24d6b2456,
        0xb23d6b2356b22d6b2256b21d6b2166b20e6b2066b1ff6b1f76b1f06b1e96b1e1,
        0x6b1da6b1d36b1cc6b1c46b1bd6b1b66b1af6b1a96b1a26b19b6b1946b18d6b18,
        0x76b1806b17a6b1736b16d6b1666b1606b15a6b1546b14e6b1486b1416b13b6b1,
        0x366b1306b12a6b1246b11e6b1196b1136b10e6b1086b1036b0fd6b0f86b0f36b,
        0x0ed6b0e86b0e36b0de6b0d96b0d46b0cf6b0ca6b0c66b0c16b0bc6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a16b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0756b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0566b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b0396b0376b0346b0326b02f6b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0066b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 194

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
        checkHeight grid (reachTick 140 194) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 194 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 194 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 194 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 194 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 194 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 194 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 194 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 194 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 194 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 194 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 194 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 194 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 194 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P194
