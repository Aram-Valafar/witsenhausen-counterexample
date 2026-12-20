import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P179

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074bfe74bf974bf074be374bd374bbf74ba874b8d74b6f74b4e74b2974b0,
        0x174ad574aa774a7574a4074a08749ce749907494f7490c748c67487e74832747,
        0xe57479574742746ee746977463e745e37458674528744c774465744017439b74,
        0x334742cc74262741f67418a7411c740ad7403d73fcc73f5a73ee773e7473dff7,
        0x3d8a73d1473c9d73c2673bae73b3673abd73a43739ca73950738d57385b737e0,
        0x73765736ea7366e735f273577734fb7347f73403733887330c73290732157319,
        0x97311d730a27302772fac72f3172eb772e3c72dc272d4872cce72c5572bdc72b,
        0x6372aea72a72729fa729827290b728947281d727a772731726bb72646725d172,
        0x55d724e872475724017238f7231c722aa72238721c772156720e672075720067,
        0x1f9771f2871eb971e4b71dde71d7171d0471c9871c2c71bc171b5671aeb71a81,
        0x71a17719ae71945718dd718747180d717a67173f716d9716737160d715a87154,
        0x3714df7147b71418713b571352712f07128e7122d711cc7116b7110b710ab710,
        0x4c70fed70f8e70f3070ed270e7570e1870dbb70d5f70d0370ca770c4c70bf270,
        0xb9770b3d70ae370a8a70a31709d97098070929708d17087a70823707cd707777,
        0x0721706cc7067770622705cd7057970526704d27047f7042d703da7038870337,
        0x702e57029470244701f3701a37015370104700b570066700176ffc96ff7b6ff2,
        0xd6fee06fe936fe466fdfa6fdae6fd626fd166fccb6fc806fc356fbeb6fba16fb,
        0x576fb0d6fac46fa7b6fa326f9ea6f9a16f9596f9126f8ca6f8836f83c6f7f66f,
        0x7af6f7696f7236f6de6f6986f6536f60e6f5ca6f5866f5416f4fe6f4ba6f4776,
        0xf4346f3f16f3ae6f36c6f3296f2e86f2a66f2646f2236f1e26f1a16f1616f121,
        0x6f0e06f0a16f0616f0216efe26efa36ef656ef266eee86eeaa6ee6c6ee2e6edf,
        0x06edb36ed766ed396ecfd6ecc06ec846ec486ec0c6ebd06eb956eb5a6eb1f6ea,
        0xe46eaa96ea6f6ea346e9fa6e9c06e9876e94d6e9146e8db6e8a26e8696e8316e,
        0x7f86e7c06e7886e7506e7196e6e16e6aa6e6736e63c6e6056e5ce6e5986e5626,
        0xe52c6e4f66e4c06e48b6e4556e4206e3eb6e3b66e3816e34d6e3196e2e46e2b0,
        0x6e27c6e2496e2156e1e26e1ae6e17b6e1486e1166e0e36e0b16e07e6e04c6e01,
        0xa6dfe86dfb76df856df546df226def16dec06de906de5f6de2e6ddfe6ddce6dd,
        0x9e6dd6e6dd3e6dd0f6dcdf6dcb06dc816dc516dc236dbf46dbc56db976db686d,
        0xb3a6db0c6dade6dab06da826da556da276d9fa6d9cd6d9a06d9736d9466d91a6,
        0xd8ed6d8c16d8956d8696d83d6d8116d7e56d7b96d78e6d7636d7376d70c6d6e1,
        0x6d6b66d68c6d6616d6376d60c6d5e26d5b86d58e6d5646d53a6d5106d4e76d4b,
        0xd6d4946d46b6d4426d4196d3f06d3c76d39f6d3766d34e6d3266d2fe6d2d66d2,
        0xae6d2866d25e6d2366d20f6d1e86d1c06d1996d1726d14b6d1246d0fe6d0d76d,
        0x0b16d08a6d0646d03e6d0186cff26cfcc6cfa66cf806cf5b6cf356cf106ceeb6,
        0xcec66cea06ce7c6ce576ce326ce0d6cde96cdc46cda06cd7c6cd586cd336cd10,
        0x6ccec6ccc86cca46cc816cc5d6cc3a6cc176cbf36cbd06cbad6cb8a6cb686cb4,
        0x56cb226cb006cadd6cabb6ca996ca776ca556ca336ca116c9ef6c9cd6c9ac6c9,
        0x8a6c9696c9476c9266c9056c8e46c8c36c8a26c8816c8616c8406c81f6c7ff6c,
        0x7df6c7be6c79e6c77e6c75e6c73e6c71e6c6ff6c6df6c6bf6c6a06c6806c6616,
        0xc6426c6236c6046c5e56c5c66c5a76c5886c5696c54b6c52c6c50e6c4ef6c4d1,
        0x6c4b36c4956c4776c4596c43b6c41d6c4006c3e26c3c46c3a76c38a6c36c6c34,
        0xf6c3326c3156c2f86c2db6c2be6c2a16c2856c2686c24b6c22f6c2136c1f66c1,
        0xda6c1be6c1a26c1866c16a6c14e6c1326c1166c0fb6c0df6c0c46c0a86c08d6c,
        0x0726c0576c03b6c0206c0056bfea6bfd06bfb56bf9a6bf806bf656bf4b6bf306,
        0xbf166befc6bee16bec76bead6be936be796be606be466be2c6be126bdf96bddf,
        0x6bdc66bdad6bd936bd7a6bd616bd486bd2f6bd166bcfd6bce46bccc6bcb36bc9,
        0xa6bc826bc696bc516bc396bc206bc086bbf06bbd86bbc06bba86bb906bb786bb,
        0x616bb496bb316bb1a6bb026baeb6bad36babc6baa56ba8e6ba776ba606ba496b,
        0xa326ba1b6ba046b9ee6b9d76b9c06b9aa6b9936b97d6b9676b9506b93a6b9246,
        0xb90e6b8f86b8e26b8cc6b8b66b8a16b88b6b8756b8606b84a6b8356b81f6b80a,
        0x6b7f56b7e06b7ca6b7b56b7a06b78b6b7776b7626b74d6b7386b7246b70f6b6f,
        0xa6b6e66b6d16b6bd6b6a96b6956b6806b66c6b6586b6446b6306b61c6b6096b5,
        0xf56b5e16b5cd6b5ba6b5a66b5936b57f6b56c6b5596b5466b5326b51f6b50c6b,
        0x4f96b4e66b4d36b4c16b4ae6b49b6b4886b4766b4636b4516b43e6b42c6b41a6,
        0xb4076b3f56b3e36b3d16b3bf6b3ad6b39b6b3896b3776b3666b3546b3426b331,
        0x6b31f6b30e6b2fc6b2eb6b2da6b2c86b2b76b2a66b2956b2846b2736b2626b25,
        0x16b2416b2306b21f6b20e6b1fe6b1ed6b1dd6b1cd6b1bc6b1ac6b19c6b18b6b1,
        0x7b6b16b6b15b6b14b6b13b6b12b6b11c6b10c6b0fc6b0ed6b0dd6b0cd6b0be6b,
        0x0ae6b09f6b0906b0816b0716b0626b0536b0446b0356b0266b0176b0086affa6,
        0xafeb6afdc6afce6afbf6afb06afa26af946af856af776af696af5b6af4c6af3e,
        0x6af306af226af146af066aef96aeeb6aedd6aed06aec26aeb46aea76ae996ae8,
        0xc6ae7f6ae716ae646ae576ae4a6ae3d6ae306ae236ae166ae096adfc6adef6ad,
        0xe36add66adc96adbd6adb06ada46ad986ad8b6ad7f6ad736ad666ad5a6ad4e6a,
        0xd426ad366ad2a6ad1e6ad136ad076acfb6acf06ace46acd86accd6acc16acb66,
        0xacab6ac9f6ac946ac896ac7e6ac736ac686ac5d6ac526ac476ac3c6ac316ac27,
        0x6ac1c6ac116ac076abfc6abf26abe76abdd6abd36abc86abbe6abb46abaa6aba,
        0x06ab966ab8c6ab826ab786ab6f6ab656ab5b6ab526ab486ab3e6ab356ab2c6ab,
        0x226ab196ab106ab066aafd6aaf46aaeb6aae26aad96aad06aac76aabf6aab66a,
        0xaad6aaa56aa9c6aa946aa8b6aa836aa7a6aa726aa6a6aa626aa596aa516aa496,
        0xaa416aa396aa316aa2a6aa226aa1a6aa126aa0b6aa036a9fc6a9f46a9ed6a9e5,
        0x6a9de6a9d76a9d06a9c96a9c16a9ba6a9b36a9ad6a9a66a99f6a9986a9916a98,
        0xb6a9846a97e6a9776a9716a96a6a9646a95e6a9576a9516a94b6a9456a93f6a9,
        0x396a9336a92d6a9276a9226a91c6a9166a9116a90b6a9066a9006a8fb6a8f66a,
        0x8f06a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c46a8bf6a8ba6a8b66,
        0xa8b16a8ad6a8a86a8a46a89f6a89b6a8976a8936a88f6a88b6a8876a8836a87f,
        0x6a87b6a8776a8746a8706a86c6a8696a8656a8626a85f6a85b6a8586a8556a85,
        0x26a84f6a84c6a8496a8466a8436a8406a83d6a83b6a8386a8366a8336a8316a8,
        0x2e6a82c6a82a6a8286a8256a8236a8216a81f6a81d6a81c6a81a6a8186a8166a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74bff74bfb74bf474be974bdb74bc974bb474b9b74b7e74b5f74b3b74b1574ae,
        0xb74abe74a8e74a5a74a24749eb749af7496f7492d748e9748a2748587480b747,
        0xbd7476b74718746c27466a74610745b574557744f77449674433743ce7436874,
        0x300742977422c741c074153740e5740757400473f9373f2173ead73e3973dc47,
        0x3d4e73cd873c6173bea73b7273af973a8073a067398d73912738987381d737a2,
        0x73727736ac73630735b473539734bd73441733c57334a732ce73252731d77315,
        0xb730e07306472fe972f6e72ef472e7972dff72d8572d0b72c9172c1872b9f72b,
        0x2672aae72a36729be72946728cf72858727e27276c726f6726807260b7259772,
        0x522724ae7243b723c872355722e372271721ff7218e7211e720ad7203d71fce7,
        0x1f5f71ef071e8271e1571da771d3a71cce71c6271bf671b8b71b2071ab671a4c,
        0x719e27197971911718a871841717d9717727170c716a671640715db715767151,
        0x1714ad7144a713e67138371321712bf7125d711fc7119c7113b710db7107c710,
        0x1c70fbe70f5f70f0170ea470e4670de970d8d70d3170cd570c7a70c1f70bc470,
        0xb6a70b1070ab770a5e70a05709ac70954708fd708a57084f707f8707a27074c7,
        0x06f6706a17064c705f8705a370550704fc704a97045670403703b17035f7030e,
        0x702bd7026c7021b701cb7017b7012b700dc7008d7003e6fff06ffa26ff546ff0,
        0x76feb96fe6d6fe206fdd46fd886fd3c6fcf06fca56fc5a6fc106fbc66fb7c6fb,
        0x326fae86fa9f6fa566fa0e6f9c56f97d6f9366f8ee6f8a76f8606f8196f7d26f,
        0x78c6f7466f7006f6bb6f6766f6316f5ec6f5a86f5636f51f6f4dc6f4986f4556,
        0xf4126f3cf6f38d6f34a6f3086f2c76f2856f2446f2036f1c26f1816f1416f100,
        0x6f0c06f0816f0416f0026efc36ef846ef456ef076eec96ee8b6ee4d6ee0f6edd,
        0x26ed956ed586ed1b6ecde6eca26ec666ec2a6ebee6ebb36eb776eb3c6eb016ea,
        0xc66ea8c6ea526ea176e9dd6e9a46e96a6e9316e8f76e8be6e8866e84d6e8146e,
        0x7dc6e7a46e76c6e7346e6fd6e6c56e68e6e6576e6206e5ea6e5b36e57d6e5476,
        0xe5116e4db6e4a56e4706e43b6e4056e3d16e39c6e3676e3336e2fe6e2ca6e296,
        0x6e2626e22f6e1fb6e1c86e1956e1626e12f6e0fc6e0ca6e0976e0656e0336e00,
        0x16dfcf6df9e6df6c6df3b6df0a6ded96dea86de776de476de166dde66ddb66dd,
        0x866dd566dd266dcf76dcc76dc986dc696dc3a6dc0b6dbdc6dbae6db7f6db516d,
        0xb236daf56dac76da996da6c6da3e6da116d9e46d9b76d98a6d95d6d9306d9036,
        0xd8d76d8ab6d87f6d8536d8276d7fb6d7cf6d7a46d7786d74d6d7226d6f76d6cc,
        0x6d6a16d6766d64c6d6216d5f76d5cd6d5a36d5796d54f6d5256d4fc6d4d26d4a,
        0x96d4806d4566d42d6d4056d3dc6d3b36d38b6d3626d33a6d3126d2ea6d2c26d2,
        0x9a6d2726d24a6d2236d1fb6d1d46d1ad6d1866d15f6d1386d1116d0ea6d0c46d,
        0x09d6d0776d0516d02b6d0056cfdf6cfb96cf936cf6e6cf486cf236cefd6ced86,
        0xceb36ce8e6ce696ce446ce206cdfb6cdd66cdb26cd8e6cd6a6cd466cd226ccfe,
        0x6ccda6ccb66cc926cc6f6cc4c6cc286cc056cbe26cbbf6cb9c6cb796cb566cb3,
        0x46cb116caef6cacc6caaa6ca886ca666ca446ca226ca006c9de6c9bc6c99b6c9,
        0x796c9586c9376c9166c8f56c8d36c8b36c8926c8716c8506c8306c80f6c7ef6c,
        0x7cf6c7ae6c78e6c76e6c74e6c72e6c70e6c6ef6c6cf6c6b06c6906c6716c6516,
        0xc6326c6136c5f46c5d56c5b66c5976c5796c55a6c53b6c51d6c4ff6c4e06c4c2,
        0x6c4a46c4866c4686c44a6c42c6c40e6c3f16c3d36c3b66c3986c37b6c35e6c34,
        0x06c3236c3066c2e96c2cc6c2b06c2936c2766c25a6c23d6c2216c2046c1e86c1,
        0xcc6c1b06c1946c1786c15c6c1406c1246c1096c0ed6c0d16c0b66c09b6c07f6c,
        0x0646c0496c02e6c0136bff86bfdd6bfc26bfa86bf8d6bf726bf586bf3d6bf236,
        0xbf096beee6bed46beba6bea06be866be6c6be536be396be1f6be066bdec6bdd3,
        0x6bdb96bda06bd876bd6e6bd546bd3b6bd226bd096bcf16bcd86bcbf6bca76bc8,
        0xe6bc756bc5d6bc456bc2c6bc146bbfc6bbe46bbcc6bbb46bb9c6bb846bb6c6bb,
        0x556bb3d6bb256bb0e6baf76badf6bac86bab16ba996ba826ba6b6ba546ba3d6b,
        0xa266ba106b9f96b9e26b9cc6b9b56b99f6b9886b9726b95c6b9456b92f6b9196,
        0xb9036b8ed6b8d76b8c16b8ac6b8966b8806b86b6b8556b8406b82a6b8156b7ff,
        0x6b7ea6b7d56b7c06b7ab6b7966b7816b76c6b7576b7436b72e6b7196b7056b6f,
        0x06b6dc6b6c76b6b36b69f6b68a6b6766b6626b64e6b63a6b6266b6126b5ff6b5,
        0xeb6b5d76b5c46b5b06b59d6b5896b5766b5626b54f6b53c6b5296b5166b5036b,
        0x4f06b4dd6b4ca6b4b76b4a46b4926b47f6b46d6b45a6b4486b4356b4236b4116,
        0xb3fe6b3ec6b3da6b3c86b3b66b3a46b3926b3806b36f6b35d6b34b6b33a6b328,
        0x6b3176b3056b2f46b2e26b2d16b2c06b2af6b29e6b28d6b27c6b26b6b25a6b24,
        0x96b2386b2276b2176b2066b1f66b1e56b1d56b1c46b1b46b1a46b1946b1836b1,
        0x736b1636b1536b1436b1336b1246b1146b1046b0f46b0e56b0d56b0c66b0b66b,
        0x0a76b0976b0886b0796b06a6b05b6b04c6b03d6b02e6b01f6b0106b0016aff26,
        0xafe46afd56afc66afb86afa96af9b6af8c6af7e6af706af626af536af456af37,
        0x6af296af1b6af0d6af006aef26aee46aed66aec96aebb6aeae6aea06ae936ae8,
        0x56ae786ae6b6ae5e6ae506ae436ae366ae296ae1c6ae0f6ae036adf66ade96ad,
        0xdc6add06adc36adb76adaa6ad9e6ad916ad856ad796ad6d6ad606ad546ad486a,
        0xd3c6ad306ad246ad196ad0d6ad016acf56acea6acde6acd36acc76acbc6acb06,
        0xaca56ac9a6ac8f6ac836ac786ac6d6ac626ac576ac4c6ac416ac376ac2c6ac21,
        0x6ac176ac0c6ac016abf76abed6abe26abd86abce6abc36abb96abaf6aba56ab9,
        0xb6ab916ab876ab7d6ab736ab6a6ab606ab566ab4d6ab436ab3a6ab306ab276ab,
        0x1e6ab146ab0b6ab026aaf96aaf06aae76aade6aad56aacc6aac36aaba6aab26a,
        0xaa96aaa06aa986aa8f6aa876aa7e6aa766aa6e6aa666aa5d6aa556aa4d6aa456,
        0xaa3d6aa356aa2e6aa266aa1e6aa166aa0f6aa076a9ff6a9f86a9f16a9e96a9e2,
        0x6a9db6a9d36a9cc6a9c56a9be6a9b76a9b06a9a96a9a26a99b6a9956a98e6a98,
        0x76a9816a97a6a9746a96d6a9676a9616a95a6a9546a94e6a9486a9426a93c6a9,
        0x366a9306a92a6a9256a91f6a9196a9146a90e6a9086a9036a8fe6a8f86a8f36a,
        0x8ee6a8e96a8e36a8de6a8d96a8d46a8d06a8cb6a8c66a8c16a8bd6a8b86a8b36,
        0xa8af6a8aa6a8a66a8a26a89d6a8996a8956a8916a88d6a8896a8856a8816a87d,
        0x6a8796a8766a8726a86e6a86b6a8676a8646a8606a85d6a85a6a8576a8536a85,
        0x06a84d6a84a6a8476a8446a8426a83f6a83c6a83a6a8376a8346a8326a8306a8,
        0x2d6a82b6a8296a8266a8246a8226a8206a81e6a81c6a81b6a8196a8176a8166a,
        0x8146a8126a8116a8106a80e6a80d6a80c6a80b6a8096a8086a8076a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 179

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
        checkHeight grid (reachTick 138 179) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 179 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 138 179 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 138 179 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 179 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 179 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 179 :=
    (Slice.join 141759
        range330_0
        range330_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P179
