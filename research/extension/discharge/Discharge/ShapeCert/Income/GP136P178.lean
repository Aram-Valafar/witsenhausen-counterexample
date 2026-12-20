import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P178

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000747fe747f8747ee747e1747cf747ba747a174785747647474074719746e,
        0xe746bf7468d746577461f745e3745a4745627451d744d57448a7443c743ec743,
        0x9974344742ec7429274235741d67417574113740ae7404773fdf73f7573f0973,
        0xe9c73e2d73dbd73d4b73cd873c6473bef73b7973b0173a8973a10739967391b7,
        0x38a073824737a77372a736ac7362e735af73530734b073431733b173330732b0,
        0x7322f731ae7312d730ac7302b72faa72f2972ea872e2772da772d2672ca572c2,
        0x572ba472b2472aa572a25729a572926728a772829727aa7272c726ae72631725,
        0xb472537724bb7243f723c372348722cd72252721d87215f720e57206c71ff471,
        0xf7c71f0471e8d71e1671da071d2a71cb571c4071bcb71b5771ae371a70719fd7,
        0x198b71919718a871837717c671756716e771678716097159b7152d714c071453,
        0x713e77137b7130f712a47123a711d071166710fd710947102c70fc470f5c70ef,
        0x570e8f70e2970dc370d5e70cf970c9570c3170bcd70b6a70b0770aa570a43709,
        0xe27098170920708c07086070801707a270743706e5706877062a705cd7057070,
        0x514704b87045c70401703a77034c702f27029970240701e77018e70136700de7,
        0x0087700306ffd96ff836ff2d6fed86fe826fe2d6fdd96fd856fd316fcdd6fc8a,
        0x6fc376fbe56fb926fb416faef6fa9e6fa4d6f9fc6f9ac6f95c6f90d6f8bd6f86,
        0xe6f8206f7d16f7836f7356f6e86f69b6f64e6f6016f5b56f5696f51d6f4d26f4,
        0x876f43c6f3f16f3a76f35d6f3136f2ca6f2816f2386f1ef6f1a76f15f6f1176f,
        0x0d06f0886f0416effb6efb46ef6e6ef286eee26ee9d6ee586ee136edce6ed8a6,
        0xed466ed026ecbe6ec7a6ec376ebf46ebb26eb6f6eb2d6eaeb6eaa96ea676ea26,
        0x6e9e56e9a46e9646e9236e8e36e8a36e8636e8246e7e46e7a56e7666e7286e6e,
        0x96e6ab6e66d6e62f6e5f26e5b46e5776e53a6e4fe6e4c16e4856e4496e40d6e3,
        0xd16e3956e35a6e31f6e2e46e2a96e26f6e2346e1fa6e1c06e1866e14d6e1136e,
        0x0da6e0a16e0686e0306dff76dfbf6df876df4f6df176dee06dea86de716de3a6,
        0xde036ddcd6dd966dd606dd2a6dcf46dcbe6dc886dc536dc1d6dbe86dbb36db7f,
        0x6db4a6db156dae16daad6da796da456da116d9de6d9ab6d9776d9446d9126d8d,
        0xf6d8ac6d87a6d8486d8166d7e46d7b26d7806d74f6d71d6d6ec6d6bb6d68a6d6,
        0x5a6d6296d5f96d5c86d5986d5686d5386d5086d4d96d4a96d47a6d44b6d41c6d,
        0x3ed6d3be6d3906d3616d3336d3056d2d76d2a96d27b6d24d6d2206d1f26d1c56,
        0xd1986d16b6d13e6d1126d0e56d0b86d08c6d0606d0346d0086cfdc6cfb06cf85,
        0x6cf596cf2e6cf036ced86cead6ce826ce576ce2d6ce026cdd86cdae6cd836cd5,
        0x96cd306cd066ccdc6ccb36cc896cc606cc376cc0e6cbe56cbbc6cb936cb6b6cb,
        0x426cb1a6caf26caca6caa26ca7a6ca526ca2a6ca036c9db6c9b46c98c6c9656c,
        0x93e6c9176c8f16c8ca6c8a36c87d6c8566c8306c80a6c7e46c7be6c7986c7726,
        0xc74c6c7276c7016c6dc6c6b76c6926c66d6c6486c6236c5fe6c5da6c5b56c591,
        0x6c56c6c5486c5246c5006c4dc6c4b86c4946c4716c44d6c42a6c4066c3e36c3c,
        0x06c39d6c37a6c3576c3346c3116c2ef6c2cc6c2aa6c2876c2656c2436c2216c1,
        0xff6c1dd6c1bb6c19a6c1786c1566c1356c1146c0f26c0d16c0b06c08f6c06e6c,
        0x04e6c02d6c00c6bfec6bfcb6bfab6bf8b6bf6a6bf4a6bf2a6bf0a6beeb6becb6,
        0xbeab6be8c6be6c6be4d6be2d6be0e6bdef6bdd06bdb16bd926bd736bd546bd36,
        0x6bd176bcf86bcda6bcbc6bc9d6bc7f6bc616bc436bc256bc076bbe96bbcc6bba,
        0xe6bb916bb736bb566bb386bb1b6bafe6bae16bac46baa76ba8a6ba6d6ba516ba,
        0x346ba176b9fb6b9df6b9c26b9a66b98a6b96e6b9526b9366b91a6b8fe6b8e36b,
        0x8c76b8ab6b8906b8746b8596b83e6b8236b8086b7ec6b7d16b7b76b79c6b7816,
        0xb7666b74c6b7316b7176b6fc6b6e26b6c86b6ae6b6936b6796b65f6b6456b62c,
        0x6b6126b5f86b5df6b5c56b5ac6b5926b5796b55f6b5466b52d6b5146b4fb6b4e,
        0x26b4c96b4b06b4986b47f6b4666b44e6b4366b41d6b4056b3ed6b3d46b3bc6b3,
        0xa46b38c6b3746b35c6b3456b32d6b3156b2fe6b2e66b2cf6b2b76b2a06b2896b,
        0x2716b25a6b2436b22c6b2156b1fe6b1e86b1d16b1ba6b1a36b18d6b1766b1606,
        0xb14a6b1336b11d6b1076b0f16b0db6b0c56b0af6b0996b0836b06d6b0586b042,
        0x6b02d6b0176b0026afec6afd76afc26afad6af976af826af6d6af586af446af2,
        0xf6af1a6af056aef16aedc6aec86aeb36ae9f6ae8a6ae766ae626ae4e6ae3a6ae,
        0x266ae126adfe6adea6add66adc26adaf6ad9b6ad886ad746ad616ad4d6ad3a6a,
        0xd276ad136ad006aced6acda6acc76acb46aca16ac8f6ac7c6ac696ac576ac446,
        0xac326ac1f6ac0d6abfa6abe86abd66abc46abb26aba06ab8e6ab7c6ab6a6ab58,
        0x6ab466ab356ab236ab116ab006aaee6aadd6aacb6aaba6aaa96aa986aa876aa7,
        0x66aa646aa546aa436aa326aa216aa106aa006a9ef6a9de6a9ce6a9bd6a9ad6a9,
        0x9d6a98c6a97c6a96c6a95c6a94c6a93c6a92c6a91c6a90c6a8fc6a8ec6a8dd6a,
        0x8cd6a8bd6a8ae6a89e6a88f6a8806a8706a8616a8526a8436a8346a8256a8166,
        0xa8076a7f86a7e96a7da6a7cb6a7bd6a7ae6a7a06a7916a7836a7746a7666a758,
        0x6a74a6a73b6a72d6a71f6a7116a7036a6f56a6e76a6da6a6cc6a6be6a6b16a6a,
        0x36a6956a6886a67b6a66d6a6606a6536a6456a6386a62b6a61e6a6116a6046a5,
        0xf76a5eb6a5de6a5d16a5c46a5b86a5ab6a59f6a5926a5866a5796a56d6a5616a,
        0x5556a5496a53c6a5306a5246a5196a50d6a5016a4f56a4e96a4de6a4d26a4c76,
        0xa4bb6a4b06a4a46a4996a48e6a4826a4776a46c6a4616a4566a44b6a4406a435,
        0x6a42a6a4206a4156a40a6a4006a3f56a3eb6a3e06a3d66a3cb6a3c16a3b76a3a,
        0xd6a3a36a3996a38f6a3856a37b6a3716a3676a35d6a3546a34a6a3406a3376a3,
        0x2d6a3246a31a6a3116a3086a2ff6a2f56a2ec6a2e36a2da6a2d16a2c86a2c06a,
        0x2b76a2ae6a2a56a29d6a2946a28c6a2836a27b6a2726a26a6a2626a2596a2516,
        0xa2496a2416a2396a2316a2296a2216a21a6a2126a20a6a2036a1fb6a1f46a1ec,
        0x6a1e56a1dd6a1d66a1cf6a1c86a1c16a1b96a1b26a1ab6a1a56a19e6a1976a19,
        0x06a1896a1836a17c6a1766a16f6a1696a1626a15c6a1566a1506a1496a1436a1,
        0x3d6a1376a1316a12b6a1266a1206a11a6a1146a10f6a1096a1046a0fe6a0f96a,
        0x0f46a0ee6a0e96a0e46a0df6a0da6a0d56a0d06a0cb6a0c66a0c16a0bd6a0b86,
        0xa0b36a0af6a0aa6a0a66a0a26a09d6a0996a0956a0916a08d6a0896a0856a081,
        0x6a07d6a0796a0756a0726a06e6a06a6a0676a0636a0606a05d6a0596a0566a05,
        0x36a0506a04d6a04a6a0476a0446a0416a03e6a03c6a0396a0366a0346a0316a0,
        0x2f6a02d6a02a6a0286a0266a0246a0226a0206a01e6a01c6a01a6a0186a0176a,
        0x0156a0136a0126a0106a00f6a00e6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x747ff747fb747f3747e8747d8747c5747ae7479374775747527472c74703746d,
        0x6746a6746727463b74601745c3745837453f744f9744af7446374414743c2743,
        0x6e74318742be7426374205741a674144740e07407a7401373faa73f3f73ed273,
        0xe6473df573d8473d1173c9e73c2973bb473b3d73ac573a4d739d373959738dd7,
        0x3862737e573768736eb7366d735ee7356f734f073470733f073370732f07326f,
        0x731ee7316e730ed7306c72feb72f6a72ee972e6872de772d6672ce572c6572be,
        0x472b6472ae472a64729e572966728e772868727e97276b726ed7266f725f2725,
        0x75724f97247d72401723857230a7228f722157219b72122720a97203071fb871,
        0xf4071ec871e5171ddb71d6571cef71c7a71c0571b9171b1d71aa971a37719c47,
        0x1952718e07186f717ff7178e7171e716af71640715d271564714f6714897141d,
        0x713b171345712da7126f712057119b71131710c87106070ff870f9070f2970ec,
        0x270e5c70df670d9070d2b70cc770c6270bff70b9b70b3870ad670a7470a12709,
        0xb170950708f07089070830707d17077270714706b670658705fb7059e7054270,
        0x4e67048a7042f703d4703797031f702c57026c70213701ba701627010a700b37,
        0x005c700056ffae6ff586ff026fead6fe586fe036fdaf6fd5b6fd076fcb46fc61,
        0x6fc0e6fbbb6fb696fb186fac66fa756fa256f9d46f9846f9346f8e56f8966f84,
        0x76f7f86f7aa6f75c6f70f6f6c16f6746f6276f5db6f58f6f5436f4f86f4ac6f4,
        0x616f4176f3cc6f3826f3386f2ef6f2a56f25c6f2146f1cb6f1836f13b6f0f36f,
        0x0ac6f0656f01e6efd76ef916ef4b6ef056eec06ee7a6ee356edf06edac6ed686,
        0xed246ece06ec9c6ec596ec166ebd36eb906eb4e6eb0c6eaca6ea886ea476ea06,
        0x6e9c56e9846e9436e9036e8c36e8836e8436e8046e7c56e7866e7476e7096e6c,
        0xa6e68c6e64e6e6116e5d36e5966e5596e51c6e4df6e4a36e4676e42b6e3ef6e3,
        0xb36e3786e33c6e3016e2c76e28c6e2526e2176e1dd6e1a36e16a6e1306e0f76e,
        0x0be6e0856e04c6e0146dfdb6dfa36df6b6df336defb6dec46de8d6de566de1f6,
        0xdde86ddb16dd7b6dd456dd0f6dcd96dca36dc6d6dc386dc036dbce6db996db64,
        0x6db306dafb6dac76da936da5f6da2b6d9f86d9c46d9916d95e6d92b6d8f86d8c,
        0x66d8936d8616d82f6d7fd6d7cb6d7996d7676d7366d7056d6d46d6a36d6726d6,
        0x416d6116d5e06d5b06d5806d5506d5206d4f16d4c16d4926d4636d4336d4056d,
        0x3d66d3a76d3796d34a6d31c6d2ee6d2c06d2926d2646d2376d2096d1dc6d1af6,
        0xd1826d1556d1286d0fb6d0cf6d0a26d0766d04a6d01e6cff26cfc66cf9b6cf6f,
        0x6cf446cf186ceed6cec26ce976ce6d6ce426ce176cded6cdc36cd986cd6e6cd4,
        0x56cd1b6ccf16ccc76cc9e6cc756cc4b6cc226cbf96cbd06cba86cb7f6cb576cb,
        0x2e6cb066cade6cab66ca8e6ca666ca3e6ca166c9ef6c9c76c9a06c9796c9526c,
        0x92b6c9046c8dd6c8b66c8906c8696c8436c81d6c7f76c7d16c7ab6c7856c75f6,
        0xc73a6c7146c6ef6c6c96c6a46c67f6c65a6c6356c6116c5ec6c5c76c5a36c57e,
        0x6c55a6c5366c5126c4ee6c4ca6c4a66c4826c45f6c43b6c4186c3f46c3d16c3a,
        0xe6c38b6c3686c3456c3236c3006c2dd6c2bb6c2986c2766c2546c2326c2106c1,
        0xee6c1cc6c1aa6c1896c1676c1466c1246c1036c0e26c0c16c0a06c07f6c05e6c,
        0x03d6c01d6bffc6bfdb6bfbb6bf9b6bf7b6bf5a6bf3a6bf1a6befa6bedb6bebb6,
        0xbe9b6be7c6be5c6be3d6be1e6bdfe6bddf6bdc06bda16bd826bd646bd456bd26,
        0x6bd086bce96bccb6bcac6bc8e6bc706bc526bc346bc166bbf86bbdb6bbbd6bb9,
        0xf6bb826bb646bb476bb2a6bb0d6baef6bad26bab56ba996ba7c6ba5f6ba426ba,
        0x266ba096b9ed6b9d06b9b46b9986b97c6b9606b9446b9286b90c6b8f06b8d56b,
        0x8b96b89e6b8826b8676b84b6b8306b8156b7fa6b7df6b7c46b7a96b78e6b7746,
        0xb7596b73e6b7246b7096b6ef6b6d56b6bb6b6a06b6866b66c6b6526b6396b61f,
        0x6b6056b5eb6b5d26b5b86b59f6b5856b56c6b5536b53a6b5216b5086b4ef6b4d,
        0x66b4bd6b4a46b48b6b4736b45a6b4426b4296b4116b3f96b3e06b3c86b3b06b3,
        0x986b3806b3686b3506b3396b3216b3096b2f26b2da6b2c36b2ac6b2946b27d6b,
        0x2666b24f6b2386b2216b20a6b1f36b1dc6b1c56b1af6b1986b1826b16b6b1556,
        0xb13e6b1286b1126b0fc6b0e66b0d06b0ba6b0a46b08e6b0786b0636b04d6b037,
        0x6b0226b00c6aff76afe26afcc6afb76afa26af8d6af786af636af4e6af396af2,
        0x46af106aefb6aee66aed26aebd6aea96ae956ae806ae6c6ae586ae446ae306ae,
        0x1c6ae086adf46ade06adcc6adb96ada56ad916ad7e6ad6a6ad576ad446ad306a,
        0xd1d6ad0a6acf76ace46acd16acbe6acab6ac986ac856ac736ac606ac4d6ac3b6,
        0xac286ac166ac046abf16abdf6abcd6abbb6aba96ab976ab856ab736ab616ab4f,
        0x6ab3d6ab2c6ab1a6ab096aaf76aae66aad46aac36aab26aaa06aa8f6aa7e6aa6,
        0xd6aa5c6aa4b6aa3a6aa296aa196aa086a9f76a9e76a9d66a9c66a9b56a9a56a9,
        0x946a9846a9746a9646a9546a9446a9346a9246a9146a9046a8f46a8e46a8d56a,
        0x8c56a8b66a8a66a8976a8876a8786a8696a8596a84a6a83b6a82c6a81d6a80e6,
        0xa7ff6a7f06a7e26a7d36a7c46a7b66a7a76a7986a78a6a77c6a76d6a75f6a751,
        0x6a7426a7346a7266a7186a70a6a6fc6a6ee6a6e16a6d36a6c56a6b76a6aa6a69,
        0xc6a68f6a6816a6746a6676a6596a64c6a63f6a6326a6256a6186a60b6a5fe6a5,
        0xf16a5e46a5d76a5cb6a5be6a5b16a5a56a5986a58c6a5806a5736a5676a55b6a,
        0x54f6a5436a5366a52a6a51f6a5136a5076a4fb6a4ef6a4e46a4d86a4cc6a4c16,
        0xa4b56a4aa6a49f6a4936a4886a47d6a4726a4666a45b6a4506a4456a43b6a430,
        0x6a4256a41a6a4106a4056a3fa6a3f06a3e56a3db6a3d16a3c66a3bc6a3b26a3a,
        0x86a39e6a3946a38a6a3806a3766a36c6a3626a3586a34f6a3456a33b6a3326a3,
        0x296a31f6a3166a30c6a3036a2fa6a2f16a2e86a2df6a2d66a2cd6a2c46a2bb6a,
        0x2b26a2aa6a2a16a2986a2906a2876a27f6a2766a26e6a2666a25e6a2556a24d6,
        0xa2456a23d6a2356a22d6a2256a21e6a2166a20e6a2066a1ff6a1f76a1f06a1e8,
        0x6a1e16a1da6a1d26a1cb6a1c46a1bd6a1b66a1af6a1a86a1a16a19a6a1936a18,
        0xd6a1866a17f6a1796a1726a16c6a1666a15f6a1596a1536a14c6a1466a1406a1,
        0x3a6a1346a12e6a1296a1236a11d6a1176a1126a10c6a1076a1016a0fc6a0f66a,
        0x0f16a0ec6a0e76a0e16a0dc6a0d76a0d26a0cd6a0c96a0c46a0bf6a0ba6a0b66,
        0xa0b16a0ad6a0a86a0a46a09f6a09b6a0976a0936a08f6a08b6a0876a0836a07f,
        0x6a07b6a0776a0736a0706a06c6a0696a0656a0626a05e6a05b6a0586a0556a05,
        0x16a04e6a04b6a0486a0456a0436a0406a03d6a03a6a0386a0356a0336a0306a0,
        0x2e6a02b6a0296a0276a0256a0236a0216a01f6a01d6a01b6a0196a0186a0166a,
        0x0146a0136a0116a0106a00e6a00d6a00c6a00b6a00a6a0096a0086a0076a0066,
        0xa0056a0046a0036a0036a0026a0026a0016a0016a0016a0006a0006a0006a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 136 178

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
        checkHeight grid (reachTick 136 178) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 136 178 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 136 178 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 136 178 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 136 178 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 136 178 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 136 178 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 178 138752 139711 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 178 139712 139775 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 136 178 :=
    (Slice.join 139711
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 136 178 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP136P178
