import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P201

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a3eb7a3ad7a3477a2ba7a2097a1387a04479f3779e0f79cd179b7e79a1,
        0xd798ad79731795ab794207928e790f978f6178dc778c2f78a97789017876c785,
        0xda7844c782c17813b77fb877e3a77cc177b4c779dc778727770b775aa7744d77,
        0x2f5771a37705476f0b76dc676c8676b4a76a12768df767b1766867655f7643c7,
        0x631e76203760ec75fd975ec975dbd75cb475baf75aad759ae758b3757ba756c5,
        0x755d2754e3753f67530c75225751407505f74f7f74ea374dc874cf074c1b74b4,
        0x874a77749a8748dc748117474974683745bf744fc7443c7437e742c174207741,
        0x4e7409773fe273f2e73e7c73dcc73d1d73c7073bc573b1b73a72739cb7392673,
        0x882737df7373e7369e735ff73562734c67342b73392732fa73263731cd731387,
        0x30a57301372f8272ef272e6372dd572d4872cbd72c3272ba872b2072a9872a11,
        0x7298c7290772883728017277f726fe7267d725fe7258072502724857240a7238,
        0xf723147229b72222721aa72133720bd7204771fd371f5f71eeb71e7971e0771d,
        0x9571d2571cb571c4671bd771b6a71afc71a9071a24719b97194e718e47187b71,
        0x812717aa71742716db716757160f715a971545714e17147d7141a713b7713557,
        0x12f47129371232711d27117371114710b67105870ffa70f9d70f4170ee570e89,
        0x70e2e70dd470d7970d2070cc670c6e70c1570bbd70b6670b0f70ab870a6270a0,
        0xc709b6709617090d708b97086570811707be7076c70719706c87067670625705,
        0xd47058470534704e47049570446703f7703a97035b7030e702c0702747022770,
        0x1db7018f70143700f8700ad70063700196ffcf6ff856ff3c6fef36feaa6fe626,
        0xfe1a6fdd26fd8a6fd436fcfc6fcb66fc6f6fc296fbe46fb9e6fb596fb146facf,
        0x6fa8b6fa476fa036f9c06f97c6f9396f8f76f8b46f8726f8306f7ee6f7ad6f76,
        0xc6f72b6f6ea6f6aa6f6696f6296f5ea6f5aa6f56b6f52c6f4ed6f4af6f4706f4,
        0x326f3f46f3b76f37a6f33c6f2ff6f2c36f2866f24a6f20e6f1d26f1976f15b6f,
        0x1206f0e56f0aa6f0706f0356effb6efc16ef886ef4e6ef156eedc6eea36ee6a6,
        0xee326edf96edc16ed896ed526ed1a6ece36ecac6ec756ec3e6ec076ebd16eb9b,
        0x6eb656eb2f6eaf96eac46ea8f6ea596ea256e9f06e9bb6e9876e9526e91e6e8e,
        0xb6e8b76e8836e8506e81d6e7ea6e7b76e7846e7516e71f6e6ed6e6bb6e6896e6,
        0x576e6266e5f46e5c36e5926e5616e5306e5006e4cf6e49f6e46f6e43f6e40f6e,
        0x3df6e3af6e3806e3516e3226e2f36e2c46e2956e2676e2386e20a6e1dc6e1ae6,
        0xe1806e1536e1256e0f86e0ca6e09d6e0706e0436e0176dfea6dfbe6df916df65,
        0x6df396df0d6dee26deb66de8b6de5f6de346de096ddde6ddb36dd886dd5e6dd3,
        0x36dd096dcdf6dcb56dc8b6dc616dc376dc0e6dbe46dbbb6db926db686db3f6db,
        0x176daee6dac56da9d6da746da4c6da246d9fc6d9d46d9ac6d9856d95d6d9356d,
        0x90e6d8e76d8c06d8996d8726d84b6d8256d7fe6d7d86d7b16d78b6d7656d73f6,
        0xd7196d6f36d6cd6d6a86d6826d65d6d6386d6136d5ee6d5c96d5a46d57f6d55b,
        0x6d5366d5126d4ed6d4c96d4a56d4816d45d6d4396d4166d3f26d3ce6d3ab6d38,
        0x86d3656d3416d31e6d2fb6d2d96d2b66d2936d2716d24e6d22c6d20a6d1e86d1,
        0xc66d1a46d1826d1606d13e6d11d6d0fb6d0da6d0b96d0976d0766d0556d0346d,
        0x0136cff36cfd26cfb26cf916cf716cf506cf306cf106cef06ced06ceb06ce906,
        0xce716ce516ce326ce126cdf36cdd46cdb46cd956cd766cd576cd396cd1a6ccfb,
        0x6ccdd6ccbe6cca06cc816cc636cc456cc276cc096cbeb6cbcd6cbaf6cb926cb7,
        0x46cb576cb396cb1c6caff6cae16cac46caa76ca8a6ca6e6ca516ca346ca176c9,
        0xfb6c9de6c9c26c9a66c9896c96d6c9516c9356c9196c8fd6c8e26c8c66c8aa6c,
        0x88f6c8736c8586c83d6c8216c8066c7eb6c7d06c7b56c79a6c77f6c7656c74a6,
        0xc72f6c7156c6fb6c6e06c6c66c6ac6c6926c6776c65d6c6446c62a6c6106c5f6,
        0x6c5dd6c5c36c5a96c5906c5776c55d6c5446c52b6c5126c4f96c4e06c4c76c4a,
        0xe6c4966c47d6c4646c44c6c4336c41b6c4036c3ea6c3d26c3ba6c3a26c38a6c3,
        0x726c35a6c3426c32b6c3136c2fb6c2e46c2cc6c2b56c29e6c2876c26f6c2586c,
        0x2416c22a6c2136c1fc6c1e66c1cf6c1b86c1a26c18b6c1756c15e6c1486c1326,
        0xc11b6c1056c0ef6c0d96c0c36c0ad6c0976c0826c06c6c0566c0416c02b6c016,
        0x6c0006bfeb6bfd66bfc16bfab6bf966bf816bf6c6bf576bf436bf2e6bf196bf0,
        0x46bef06bedb6bec76beb26be9e6be8a6be766be616be4d6be396be256be116bd,
        0xfe6bdea6bdd66bdc26bdaf6bd9b6bd886bd746bd616bd4d6bd3a6bd276bd146b,
        0xd016bcee6bcdb6bcc86bcb56bca26bc8f6bc7d6bc6a6bc576bc456bc336bc206,
        0xbc0e6bbfb6bbe96bbd76bbc56bbb36bba16bb8f6bb7d6bb6b6bb5a6bb486bb36,
        0x6bb256bb136bb026baf06badf6bace6babc6baab6ba9a6ba896ba786ba676ba5,
        0x66ba456ba346ba246ba136ba026b9f26b9e16b9d16b9c06b9b06b9a06b98f6b9,
        0x7f6b96f6b95f6b94f6b93f6b92f6b91f6b90f6b9006b8f06b8e06b8d16b8c16b,
        0x8b26b8a26b8936b8846b8746b8656b8566b8476b8386b8296b81a6b80b6b7fc6,
        0xb7ee6b7df6b7d06b7c26b7b36b7a46b7966b7886b7796b76b6b75d6b74f6b741,
        0x6b7326b7246b7166b7096b6fb6b6ed6b6df6b6d16b6c46b6b66b6a96b69b6b68,
        0xe6b6806b6736b6666b6596b64b6b63e6b6316b6246b6176b60b6b5fe6b5f16b5,
        0xe46b5d76b5cb6b5be6b5b26b5a56b5996b58c6b5806b5746b5686b55c6b54f6b,
        0x5436b5376b52b6b5206b5146b5086b4fc6b4f16b4e56b4d96b4ce6b4c26b4b76,
        0xb4ac6b4a06b4956b48a6b47f6b4746b4686b45d6b4536b4486b43d6b4326b427,
        0x6b41d6b4126b4076b3fd6b3f26b3e86b3de6b3d36b3c96b3bf6b3b56b3ab6b3a,
        0x16b3976b38d6b3836b3796b36f6b3656b35c6b3526b3486b33f6b3356b32c6b3,
        0x236b3196b3106b3076b2fe6b2f56b2eb6b2e26b2da6b2d16b2c86b2bf6b2b66b,
        0x2ae6b2a56b29c6b2946b28b6b2836b27b6b2726b26a6b2626b25a6b2526b2496,
        0xb2416b23a6b2326b22a6b2226b21a6b2136b20b6b2036b1fc6b1f46b1ed6b1e6,
        0x6b1de6b1d76b1d06b1c96b1c26b1bb6b1b46b1ad6b1a66b19f6b1986b1916b18,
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
        0x7a3f67a3cc7a37a7a3017a2617a1a07a0bd79fbc79ea279d6f79c2679acc7996,
        0x3797ed7966c794e379354791c17902b78e9278cf878b60789ca78834786a0785,
        0x1178385781fc7807777ef777d7b77c0477a9277925777bc77658774fa773a077,
        0x24a770fa76fae76e6776d2476be676aad76977768477671a765f1764cd763ac7,
        0x628f761767606175f5075e4275d3775c3075b2d75a2c7592f758357573e7564b,
        0x7555a7546b7538075298751b2750cf74fee74f1074e3574d5c74c8574bb174ad,
        0xf74a0f7494174876747ad746e5746207455d7449c743dd7431f74264741aa740,
        0xf27403c73f8773ed573e2473d7473cc673c1a73b6f73ac673a1e73978738d373,
        0x8307378e736ed7364e735b07351473478733de73345732ae7321873182730ef7,
        0x305c72fca72f3a72eaa72e1c72d8e72d0272c7772bed72b6472adc72a55729ce,
        0x72949728c572842727bf7273e726bd7263e725bf72541724c472447723cc7235,
        0x1722d77225e721e67216f720f8720827200d71f9871f2571eb271e3f71dce71d,
        0x5d71ced71c7d71c0f71ba071b3371ac671a5a719ee7198371919718af7184671,
        0x7de717767170e716a871642715dc7157771513714af7144b713e871386713247,
        0x12c37126271202711a371143710e5710877102970fcc70f6f70f1370eb770e5c,
        0x70e0170da670d4c70cf370c9a70c4170be970b9170b3a70ae370a8d70a37709e,
        0x17098c70937708e37088f7083b707e87079570742706f07069f7064d705fc705,
        0xac7055c7050c704bc7046d7041f703d07038270334702e77029a7024d7020170,
        0x1b5701697011e700d3700887003e6fff46ffaa6ff606ff176fece6fe866fe3e6,
        0xfdf66fdae6fd676fd206fcd96fc926fc4c6fc066fbc16fb7b6fb366faf26faad,
        0x6fa696fa256f9e16f99e6f95b6f9186f8d56f8936f8516f80f6f7cd6f78c6f74,
        0xb6f70a6f6ca6f6896f6496f6096f5ca6f58a6f54b6f50d6f4ce6f48f6f4516f4,
        0x136f3d66f3986f35b6f31e6f2e16f2a46f2686f22c6f1f06f1b46f1796f13e6f,
        0x1036f0c86f08d6f0536f0186efde6efa56ef6b6ef326eef86eebf6ee876ee4e6,
        0xee166eddd6eda56ed6e6ed366ecff6ecc76ec906ec596ec236ebec6ebb66eb80,
        0x6eb4a6eb146eadf6eaa96ea746ea3f6ea0a6e9d56e9a16e96d6e9386e9046e8d,
        0x16e89d6e86a6e8366e8036e7d06e79d6e76b6e7386e7066e6d46e6a26e6706e6,
        0x3e6e60d6e5dc6e5aa6e5796e5496e5186e4e76e4b76e4876e4576e4276e3f76e,
        0x3c76e3986e3686e3396e30a6e2db6e2ad6e27e6e24f6e2216e1f36e1c56e1976,
        0xe1696e13c6e10e6e0e16e0b46e0876e05a6e02d6e0006dfd46dfa86df7b6df4f,
        0x6df236def86decc6dea06de756de4a6de1e6ddf36ddc86dd9e6dd736dd486dd1,
        0xe6dcf46dcca6dca06dc766dc4c6dc226dbf96dbcf6dba66db7d6db546db2b6db,
        0x026dada6dab16da896da606da386da106d9e86d9c06d9986d9716d9496d9226d,
        0x8fb6d8d36d8ac6d8856d85f6d8386d8116d7eb6d7c46d79e6d7786d7526d72c6,
        0xd7066d6e06d6bb6d6956d6706d64a6d6256d6006d5db6d5b66d5926d56d6d548,
        0x6d5246d4ff6d4db6d4b76d4936d46f6d44b6d4276d4046d3e06d3bd6d3996d37,
        0x66d3536d3306d30d6d2ea6d2c76d2a56d2826d2606d23d6d21b6d1f96d1d76d1,
        0xb56d1936d1716d14f6d12e6d10c6d0eb6d0c96d0a86d0876d0666d0456d0246d,
        0x0036cfe26cfc26cfa16cf816cf606cf406cf206cf006cee06cec06cea06ce816,
        0xce616ce416ce226ce026cde36cdc46cda56cd866cd676cd486cd296cd0b6ccec,
        0x6cccd6ccaf6cc916cc726cc546cc366cc186cbfa6cbdc6cbbe6cba16cb836cb6,
        0x56cb486cb2b6cb0d6caf06cad36cab66ca996ca7c6ca5f6ca426ca266ca096c9,
        0xed6c9d06c9b46c9986c97b6c95f6c9436c9276c90b6c8f06c8d46c8b86c89d6c,
        0x8816c8666c84a6c82f6c8146c7f96c7de6c7c36c7a86c78d6c7726c7576c73d6,
        0xc7226c7086c6ed6c6d36c6b96c69f6c6846c66a6c6506c6376c61d6c6036c5e9,
        0x6c5d06c5b66c59d6c5836c56a6c5516c5386c51e6c5056c4ec6c4d36c4bb6c4a,
        0x26c4896c4716c4586c43f6c4276c40f6c3f66c3de6c3c66c3ae6c3966c37e6c3,
        0x666c34e6c3376c31f6c3076c2f06c2d86c2c16c2a96c2926c27b6c2646c24d6c,
        0x2366c21f6c2086c1f16c1da6c1c46c1ad6c1966c1806c1696c1536c13d6c1266,
        0xc1106c0fa6c0e46c0ce6c0b86c0a26c08d6c0776c0616c04b6c0366c0206c00b,
        0x6bff66bfe06bfcb6bfb66bfa16bf8c6bf776bf626bf4d6bf386bf236bf0f6bef,
        0xa6bee66bed16bebd6bea86be946be806be6c6be576be436be2f6be1b6be076bd,
        0xf46bde06bdcc6bdb86bda56bd916bd7e6bd6a6bd576bd446bd316bd1d6bd0a6b,
        0xcf76bce46bcd16bcbe6bcab6bc996bc866bc736bc616bc4e6bc3c6bc296bc176,
        0xbc056bbf26bbe06bbce6bbbc6bbaa6bb986bb866bb746bb626bb516bb3f6bb2d,
        0x6bb1c6bb0a6baf96bae86bad66bac56bab46baa36ba916ba806ba6f6ba5e6ba4,
        0xe6ba3d6ba2c6ba1b6ba0b6b9fa6b9e96b9d96b9c86b9b86b9a86b9976b9876b9,
        0x776b9676b9576b9476b9376b9276b9176b9086b8f86b8e86b8d96b8c96b8b96b,
        0x8aa6b89b6b88b6b87c6b86d6b85e6b84e6b83f6b8306b8216b8136b8046b7f56,
        0xb7e66b7d76b7c96b7ba6b7ac6b79d6b78f6b7806b7726b7646b7566b7486b739,
        0x6b72b6b71d6b7106b7026b6f46b6e66b6d86b6cb6b6bd6b6af6b6a26b6956b68,
        0x76b67a6b66d6b65f6b6526b6456b6386b62b6b61e6b6116b6046b5f76b5ea6b5,
        0xde6b5d16b5c56b5b86b5ab6b59f6b5936b5866b57a6b56e6b5626b5556b5496b,
        0x53d6b5316b5266b51a6b50e6b5026b4f66b4eb6b4df6b4d46b4c86b4bd6b4b16,
        0xb4a66b49b6b48f6b4846b4796b46e6b4636b4586b44d6b4426b4376b42d6b422,
        0x6b4176b40d6b4026b3f86b3ed6b3e36b3d86b3ce6b3c46b3ba6b3b06b3a66b39,
        0xc6b3926b3886b37e6b3746b36a6b3606b3576b34d6b3446b33a6b3316b3276b3,
        0x1e6b3156b30b6b3026b2f96b2f06b2e76b2de6b2d56b2cc6b2c36b2bb6b2b26b,
        0x2a96b2a16b2986b2906b2876b27f6b2766b26e6b2666b25e6b2566b24d6b2456,
        0xb23d6b2366b22e6b2266b21e6b2166b20f6b2076b2006b1f86b1f16b1e96b1e2,
        0x6b1db6b1d36b1cc6b1c56b1be6b1b76b1b06b1a96b1a26b19c6b1956b18e6b18,
        0x76b1816b17a6b1746b16d6b1676b1616b15a6b1546b14e6b1486b1426b13c6b1,
        0x366b1306b12a6b1256b11f6b1196b1146b10e6b1086b1036b0fe6b0f86b0f36b,
        0x0ee6b0e96b0e46b0de6b0d96b0d46b0d06b0cb6b0c66b0c16b0bd6b0b86b0b36,
        0xb0af6b0aa6b0a66b0a26b09d6b0996b0956b0916b08d6b0896b0856b0816b07d,
        0x6b0796b0766b0726b06e6b06b6b0676b0646b0606b05d6b05a6b0576b0536b05,
        0x06b04d6b04a6b0476b0446b0426b03f6b03c6b03a6b0376b0346b0326b0306b0,
        0x2d6b02b6b0296b0266b0246b0226b0206b01e6b01c6b01b6b0196b0176b0166b,
        0x0146b0126b0116b0106b00e6b00d6b00c6b00b6b0096b0086b0076b0076b0066,
        0xb0056b0046b0036b0036b0026b0026b0016b0016b0016b0006b0006b0006b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 140 201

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
        checkHeight grid (reachTick 140 201) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 140 201 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 140 201 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 140 201 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 140 201 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 140 201 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 140 201 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 201 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 201 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 140 201 :=
    (Slice.join 143807
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 140 201 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 201 142848 143807 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 201 143808 143871 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 140 201 :=
    (Slice.join 143807
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP140P201
