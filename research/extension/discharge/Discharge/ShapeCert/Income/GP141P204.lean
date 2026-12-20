import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afe47af927af0b7ae527ad697ac5a7ab207a9c97a8547a6c67a5237a37,
        0x37a1b579fed79e1d79c4b79a76798a1796cd794fa7932b7916278f9c78dda78c,
        0x1f78a6a788ba787117856e783d27823c780ad77f2477da277c2577aaf7794077,
        0x7d67767277513773bb772677711a76fd176e8e76d4f76c1676ae0769b0768847,
        0x675d7663a7651c76401762ea761d7760c875fbd75eb575db175cb075bb275ab8,
        0x759c1758ce757dd756ef756047551c75437753547527575197750bd74fe474f0,
        0xf74e3b74d6a74c9b74bcf74b0574a3c74976748b2747f07473074672745b6744,
        0xfc744437438d742d87422574173740c37401573f6973ebe73e1473d6c73cc673,
        0xc2173b7d73adb73a3b7399b738fe73861737c67372c73693735fc73565734d07,
        0x343c733aa7331873288731f97316a730dd7305172fc672f3d72eb472e2c72da5,
        0x72d1f72c9a72c1672b9372b1172a9072a0f729907291272894728177279b7272,
        0x0726a67262c725b47253c724c57244e723d972364722f07227c7220a72198721,
        0x27720b67204671fd771f6971efb71e8e71e2171db671d4a71ce071c7671c0d71,
        0xba471b3c71ad471a6d71a07719a17193c718d87187371810717ad7174b716e97,
        0x168771627715c67156671507714a87144a713ec7138f71332712d67127a7121f,
        0x711c4711697110f710b67105d7100470fac70f5470efd70ea670e4f70df970da,
        0x470d4f70cfa70ca570c5170bfe70bab70b5870b0570ab370a6270a10709bf709,
        0x6f7091f708cf7087f70830707e27079370745706f7706aa7065d70611705c470,
        0x5787052d704e1704967044c70401703b77036e70324702db702927024a702027,
        0x01ba701727012b700e47009d70057700116ffcb6ff866ff406fefc6feb76fe72,
        0x6fe2e6fdea6fda76fd646fd216fcde6fc9b6fc596fc176fbd56fb946fb536fb1,
        0x26fad16fa906fa506fa106f9d16f9916f9526f9136f8d46f8966f8576f8196f7,
        0xdb6f79e6f7606f7236f6e66f6aa6f66d6f6316f5f56f5b96f57e6f5426f5076f,
        0x4cc6f4916f4576f41d6f3e26f3a96f36f6f3356f2fc6f2c36f28a6f2526f2196,
        0xf1e16f1a96f1716f1396f1026f0ca6f0936f05c6f0266efef6efb96ef836ef4d,
        0x6ef176eee16eeac6ee766ee416ee0c6edd86eda36ed6f6ed3b6ed076ecd36ec9,
        0xf6ec6c6ec386ec056ebd26eb9f6eb6d6eb3a6eb086ead66eaa46ea726ea406ea,
        0x0f6e9dd6e9ac6e97b6e94a6e9196e8e96e8b86e8886e8586e8286e7f86e7c96e,
        0x7996e76a6e73b6e70c6e6dd6e6ae6e67f6e6516e6236e5f46e5c66e5986e56b6,
        0xe53d6e5106e4e26e4b56e4886e45b6e42e6e4026e3d56e3a96e37d6e3516e325,
        0x6e2f96e2cd6e2a26e2766e24b6e2206e1f56e1ca6e19f6e1746e14a6e11f6e0f,
        0x56e0cb6e0a16e0776e04d6e0246dffa6dfd16dfa86df7e6df556df2d6df046de,
        0xdb6deb36de8a6de626de3a6de126ddea6ddc26dd9a6dd726dd4b6dd246dcfc6d,
        0xcd56dcae6dc876dc606dc3a6dc136dbed6dbc66dba06db7a6db546db2e6db086,
        0xdae26dabd6da976da726da4d6da276da026d9dd6d9b96d9946d96f6d94b6d926,
        0x6d9026d8de6d8b96d8956d8716d84e6d82a6d8066d7e36d7bf6d79c6d7796d75,
        0x66d7336d7106d6ed6d6ca6d6a76d6856d6626d6406d61e6d5fc6d5da6d5b86d5,
        0x966d5746d5526d5316d50f6d4ee6d4cd6d4ab6d48a6d4696d4486d4276d4076d,
        0x3e66d3c56d3a56d3846d3646d3446d3246d3046d2e46d2c46d2a46d2846d2656,
        0xd2456d2266d2066d1e76d1c86d1a96d18a6d16b6d14c6d12d6d10f6d0f06d0d2,
        0x6d0b36d0956d0776d0596d03a6d01c6cfff6cfe16cfc36cfa56cf886cf6a6cf4,
        0xd6cf2f6cf126cef56ced86cebb6ce9e6ce816ce646ce476ce2b6ce0e6cdf26cd,
        0xd56cdb96cd9d6cd816cd656cd496cd2d6cd116ccf56ccd96ccbe6cca26cc876c,
        0xc6b6cc506cc356cc196cbfe6cbe36cbc86cbae6cb936cb786cb5d6cb436cb286,
        0xcb0e6caf36cad96cabf6caa56ca8b6ca716ca576ca3d6ca236ca096c9f06c9d6,
        0x6c9bd6c9a36c98a6c9716c9576c93e6c9256c90c6c8f36c8da6c8c16c8a96c89,
        0x06c8776c85f6c8466c82e6c8166c7fd6c7e56c7cd6c7b56c79d6c7856c76d6c7,
        0x566c73e6c7266c70f6c6f76c6e06c6c86c6b16c69a6c6826c66b6c6546c63d6c,
        0x6266c60f6c5f96c5e26c5cb6c5b56c59e6c5886c5716c55b6c5456c52e6c5186,
        0xc5026c4ec6c4d66c4c06c4aa6c4956c47f6c4696c4546c43e6c4296c4136c3fe,
        0x6c3e96c3d46c3be6c3a96c3946c37f6c36a6c3566c3416c32c6c3176c3036c2e,
        0xe6c2da6c2c56c2b16c29d6c2886c2746c2606c24c6c2386c2246c2106c1fd6c1,
        0xe96c1d56c1c16c1ae6c19a6c1876c1736c1606c14d6c13a6c1266c1136c1006c,
        0x0ed6c0da6c0c86c0b56c0a26c08f6c07d6c06a6c0586c0456c0336c0206c00e6,
        0xbffc6bfea6bfd86bfc56bfb36bfa26bf906bf7e6bf6c6bf5a6bf496bf376bf25,
        0x6bf146bf036bef16bee06becf6bebd6beac6be9b6be8a6be796be686be576be4,
        0x76be366be256be146be046bdf36bde36bdd26bdc26bdb26bda16bd916bd816bd,
        0x716bd616bd516bd416bd316bd216bd126bd026bcf26bce36bcd36bcc46bcb46b,
        0xca56bc956bc866bc776bc686bc596bc4a6bc3a6bc2c6bc1d6bc0e6bbff6bbf06,
        0xbbe26bbd36bbc46bbb66bba76bb996bb8b6bb7c6bb6e6bb606bb526bb446bb36,
        0x6bb286bb1a6bb0c6bafe6baf06bae26bad56bac76baba6baac6ba9f6ba916ba8,
        0x46ba776ba696ba5c6ba4f6ba426ba356ba286ba1b6ba0e6ba016b9f56b9e86b9,
        0xdb6b9cf6b9c26b9b66b9a96b99d6b9906b9846b9786b96c6b9606b9536b9476b,
        0x93b6b9306b9246b9186b90c6b9006b8f56b8e96b8dd6b8d26b8c76b8bb6b8b06,
        0xb8a46b8996b88e6b8836b8786b86d6b8626b8576b84c6b8416b8366b82c6b821,
        0x6b8166b80c6b8016b7f76b7ec6b7e26b7d86b7cd6b7c36b7b96b7af6b7a56b79,
        0xb6b7916b7876b77d6b7746b76a6b7606b7576b74d6b7436b73a6b7316b7276b7,
        0x1e6b7156b70b6b7026b6f96b6f06b6e76b6de6b6d56b6cc6b6c46b6bb6b6b26b,
        0x6aa6b6a16b6986b6906b6876b67f6b6776b66f6b6666b65e6b6566b64e6b6466,
        0xb63e6b6366b62e6b6266b61f6b6176b60f6b6086b6006b5f96b5f16b5ea6b5e3,
        0x6b5db6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59c6b5966b58f6b58,
        0x86b5826b57b6b5756b56e6b5686b5626b55c6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4f96b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b56,
        0xb4b06b4ac6b4a76b4a36b49f6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40e6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7aff27afbb7af4e7aeae7addd7ace17abbc7aa737a90c7a78a7a5f27a4487a29,
        0x17a0cd79f0179d3179b5d79988797b4795e079410792437907c78eb878cf978b,
        0x417898f787e37863d7849d783047817277fe677e6177ce277b68779f67788977,
        0x722775c1774657730f771bf7707476f2e76ded76cb176b7a76a4776919767ef7,
        0x66ca765aa7648d763747625f7614e7604175f3875e3275d2f75c3075b3575a3c,
        0x759477585475765756797558f754a9753c5752e475205751297505074f7974ea,
        0x474dd274d0274c3574b6974aa0749d9749147485174790746d17461474558744,
        0x9f743e8743327427e741cb7411b7406c73fbe73f1373e6873dc073d1973c7373,
        0xbcf73b2c73a8b739eb7394c738af7381373778736df73647735b07351a734867,
        0x33f373361732d073240731b173124730977300c72f8172ef872e6f72de872d62,
        0x72cdc72c5872bd472b5272ad072a4f729d072951728d272855727d97275d726e,
        0x372669725f0725777250072489724137239e7232a722b672243721d17215f720,
        0xee7207e7200f71fa071f3271ec471e5771deb71d8071d1571cab71c4171bd871,
        0xb7071b0871aa171a3a719d47196f7190a718a571842717de7177c7171a716b87,
        0x1657715f67159671537714d8714797141b713be7136171304712a87124c711f1,
        0x711977113c710e3710897103070fd870f8070f2870ed170e7b70e2470dcf70d7,
        0x970d2470ccf70c7b70c2770bd470b8170b2e70adc70a8a70a39709e870997709,
        0x47708f7708a77085870809707ba7076c7071e706d17068470637705ea7059e70,
        0x55270507704bc7047170426703dc703927034970300702b77026e70226701de7,
        0x01967014f70108700c17007a700346ffee6ffa86ff636ff1e6fed96fe956fe50,
        0x6fe0c6fdc96fd856fd426fcff6fcbc6fc7a6fc386fbf66fbb56fb736fb326faf,
        0x16fab16fa706fa306f9f06f9b16f9716f9326f8f36f8b56f8766f8386f7fa6f7,
        0xbd6f77f6f7426f7056f6c86f68b6f64f6f6136f5d76f59b6f5606f5256f4ea6f,
        0x4af6f4746f43a6f3ff6f3c56f38c6f3526f3196f2e06f2a76f26e6f2356f1fd6,
        0xf1c56f18d6f1556f11d6f0e66f0af6f0786f0416f00a6efd46ef9e6ef676ef32,
        0x6eefc6eec66ee916ee5c6ee276edf26edbd6ed896ed556ed216eced6ecb96ec8,
        0x56ec526ec1f6ebec6ebb96eb866eb536eb216eaef6eabd6ea8b6ea596ea276e9,
        0xf66e9c56e9936e9636e9326e9016e8d16e8a06e8706e8406e8106e7e06e7b16e,
        0x7816e7526e7236e6f46e6c56e6976e6686e63a6e60b6e5dd6e5af6e5826e5546,
        0xe5266e4f96e4cc6e49f6e4726e4456e4186e3eb6e3bf6e3936e3676e33b6e30f,
        0x6e2e36e2b76e28c6e2616e2356e20a6e1df6e1b46e18a6e15f6e1356e10a6e0e,
        0x06e0b66e08c6e0626e0396e00f6dfe66dfbc6df936df6a6df416df186deef6de,
        0xc76de9e6de766de4e6de266ddfe6ddd66ddae6dd866dd5f6dd376dd106dce96d,
        0xcc26dc9b6dc746dc4d6dc266dc006dbd96dbb36db8d6db676db416db1b6daf56,
        0xdad06daaa6da856da5f6da3a6da156d9f06d9cb6d9a66d9816d95d6d9386d914,
        0x6d8f06d8cb6d8a76d8836d8606d83c6d8186d7f56d7d16d7ae6d78a6d7676d74,
        0x46d7216d6fe6d6db6d6b96d6966d6746d6516d62f6d60d6d5eb6d5c96d5a76d5,
        0x856d5636d5426d5206d4ff6d4dd6d4bc6d49b6d47a6d4596d4386d4176d3f66d,
        0x3d66d3b56d3956d3746d3546d3346d3146d2f46d2d46d2b46d2946d2756d2556,
        0xd2366d2166d1f76d1d86d1b86d1996d17a6d15c6d13d6d11e6d0ff6d0e16d0c2,
        0x6d0a46d0866d0686d0496d02b6d00d6cff06cfd26cfb46cf966cf796cf5b6cf3,
        0xe6cf216cf046cee66cec96ceac6ce8f6ce736ce566ce396ce1d6ce006cde46cd,
        0xc76cdab6cd8f6cd736cd576cd3b6cd1f6cd036cce76cccb6ccb06cc946cc796c,
        0xc5e6cc426cc276cc0c6cbf16cbd66cbbb6cba06cb856cb6b6cb506cb356cb1b6,
        0xcb016cae66cacc6cab26ca986ca7e6ca646ca4a6ca306ca166c9fd6c9e36c9c9,
        0x6c9b06c9976c97d6c9646c94b6c9326c9196c9006c8e76c8ce6c8b56c89c6c88,
        0x46c86b6c8536c83a6c8226c80a6c7f16c7d96c7c16c7a96c7916c7796c7616c7,
        0x4a6c7326c71a6c7036c6eb6c6d46c6bd6c6a56c68e6c6776c6606c6496c6326c,
        0x61b6c6046c5ed6c5d76c5c06c5a96c5936c57c6c5666c5506c53a6c5236c50d6,
        0xc4f76c4e16c4cb6c4b56c4a06c48a6c4746c45f6c4496c4336c41e6c4096c3f3,
        0x6c3de6c3c96c3b46c39f6c38a6c3756c3606c34b6c3366c3226c30d6c2f96c2e,
        0x46c2d06c2bb6c2a76c2936c27e6c26a6c2566c2426c22e6c21a6c2066c1f36c1,
        0xdf6c1cb6c1b86c1a46c1916c17d6c16a6c1576c1436c1306c11d6c10a6c0f76c,
        0x0e46c0d16c0be6c0ab6c0996c0866c0736c0616c04e6c03c6c02a6c0176c0056,
        0xbff36bfe16bfce6bfbc6bfaa6bf996bf876bf756bf636bf516bf406bf2e6bf1d,
        0x6bf0b6befa6bee96bed76bec66beb56bea46be936be826be716be606be4f6be3,
        0xe6be2d6be1d6be0c6bdfc6bdeb6bddb6bdca6bdba6bdaa6bd996bd896bd796bd,
        0x696bd596bd496bd396bd296bd196bd0a6bcfa6bcea6bcdb6bccb6bcbc6bcac6b,
        0xc9d6bc8e6bc7e6bc6f6bc606bc516bc426bc336bc246bc156bc066bbf86bbe96,
        0xbbda6bbcc6bbbd6bbaf6bba06bb926bb836bb756bb676bb596bb4b6bb3d6bb2f,
        0x6bb216bb136bb056baf76bae96badc6bace6bac06bab36baa56ba986ba8b6ba7,
        0xd6ba706ba636ba566ba496ba3b6ba2e6ba226ba156ba086b9fb6b9ee6b9e26b9,
        0xd56b9c86b9bc6b9af6b9a36b9976b98a6b97e6b9726b9666b9596b94d6b9416b,
        0x9356b92a6b91e6b9126b9066b8fa6b8ef6b8e36b8d86b8cc6b8c16b8b56b8aa6,
        0xb89f6b8946b8886b87d6b8726b8676b85c6b8516b8476b83c6b8316b8266b81c,
        0x6b8116b8076b7fc6b7f26b7e76b7dd6b7d36b7c86b7be6b7b46b7aa6b7a06b79,
        0x66b78c6b7826b7786b76f6b7656b75b6b7526b7486b73f6b7356b72c6b7226b7,
        0x196b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6bf6b6b66b6ae6b,
        0x6a56b69d6b6946b68c6b6836b67b6b6736b66a6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62a6b6236b61b6b6136b60c6b6046b5fd6b5f56b5ee6b5e66b5df,
        0x6b5d86b5d16b5ca6b5c26b5bb6b5b46b5ae6b5a76b5a06b5996b5926b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5296b5236b51d6b5176b5126b50c6b5076b5026b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4ca6b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43e6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 204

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
        checkHeight grid (reachTick 141 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 204 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 204 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 204 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 204 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 204 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 204 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P204
