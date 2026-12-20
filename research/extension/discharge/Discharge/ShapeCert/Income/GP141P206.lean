import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7dc7b7727b6c57b5d87b4b27b35d7b1d77b0307ae697ac887aa957a89,
        0x67a68c7a47b7a2677a05479e4279c3579a2b798267962979435792477906078e,
        0x8278cad78adf7891a7875d785a8783fc78258780bb77f2777d9977c1377a9477,
        0x91b777aa7763f774da7737b77223770d176f8476e3c76cfa76bbd76a85769527,
        0x6824766fa765d5764b476398762807616b7605b75f4f75e4675d4175c3f75b41,
        0x75a477594f7585b7576a7567c75590754a8753c3752e075201751237504974f7,
        0x074e9b74dc874cf774c2874b5c74a92749ca74904748407477e746bf74601745,
        0x457448b743d37431d74268741b5741047405573fa773efb73e5073da773d0073,
        0xc5a73bb573b1273a71739d17393273894737f87375d736c47362b73594734ff7,
        0x346a733d773344732b37322373195731077307a72fef72f6472edb72e5272dcb,
        0x72d4472cbf72c3a72bb772b3472ab272a32729b272933728b572837727bb7274,
        0x0726c57264b725d27255a724e27246b723f5723807230c7229872225721b3721,
        0x41720d17206071ff171f8271f1471ea771e3a71dce71d6271cf871c8d71c2471,
        0xbbb71b5271aeb71a8371a1d719b771952718ed7188871825717c17175f716fd7,
        0x169b7163a715da7157a7151a714bb7145d713ff713a171344712e87128c71230,
        0x711d57117a71120710c77106d7101570fbc70f6470f0d70eb670e5f70e0970db,
        0x370d5e70d0970cb470c6070c0c70bb970b6670b1370ac170a7070a1e709cd709,
        0x7c7092c708dc7088d7083d707ef707a07075270704706b77066a7061d705d070,
        0x58470539704ed704a2704577040d703c37037970330702e67029d702557020d7,
        0x01c57017d70136700ef700a8700617001b6ffd56ff906ff4b6ff066fec16fe7c,
        0x6fe386fdf46fdb16fd6d6fd2a6fce76fca56fc626fc206fbde6fb9d6fb5c6fb1,
        0xb6fada6fa996fa596fa196f9d96f99a6f95a6f91b6f8dc6f89e6f85f6f8216f7,
        0xe36f7a66f7686f72b6f6ee6f6b16f6756f6396f5fd6f5c16f5856f54a6f50e6f,
        0x4d36f4996f45e6f4246f3ea6f3b06f3766f33c6f3036f2ca6f2916f2586f2206,
        0xf1e76f1af6f1776f1406f1086f0d16f09a6f0636f02c6eff56efbf6ef896ef53,
        0x6ef1d6eee76eeb26ee7c6ee476ee126edde6eda96ed756ed406ed0c6ecd86eca,
        0x56ec716ec3e6ec0b6ebd86eba56eb726eb406eb0d6eadb6eaa96ea776ea456ea,
        0x146e9e26e9b16e9806e94f6e91e6e8ee6e8bd6e88d6e85d6e82d6e7fd6e7cd6e,
        0x79e6e76f6e73f6e7106e6e16e6b36e6846e6556e6276e5f96e5cb6e59d6e56f6,
        0xe5416e5146e4e76e4b96e48c6e45f6e4336e4066e3d96e3ad6e3816e3556e329,
        0x6e2fd6e2d16e2a66e27a6e24f6e2246e1f96e1ce6e1a36e1786e14e6e1236e0f,
        0x96e0cf6e0a56e07b6e0516e0276dffe6dfd46dfab6df826df596df306df076de,
        0xdf6deb66de8e6de656de3d6de156dded6ddc56dd9d6dd766dd4e6dd276dd006d,
        0xcd86dcb16dc8a6dc646dc3d6dc166dbf06dbc96dba36db7d6db576db316db0b6,
        0xdae56dac06da9a6da756da506da2a6da056d9e06d9bb6d9976d9726d94d6d929,
        0x6d9056d8e06d8bc6d8986d8746d8506d82d6d8096d7e56d7c26d79f6d77b6d75,
        0x86d7356d7126d6ef6d6cd6d6aa6d6876d6656d6436d6206d5fe6d5dc6d5ba6d5,
        0x986d5766d5556d5336d5126d4f06d4cf6d4ae6d48c6d46b6d44a6d42a6d4096d,
        0x3e86d3c86d3a76d3876d3666d3466d3266d3066d2e66d2c66d2a66d2866d2676,
        0xd2476d2286d2096d1e96d1ca6d1ab6d18c6d16d6d14e6d12f6d1116d0f26d0d4,
        0x6d0b56d0976d0796d05a6d03c6d01e6d0006cfe36cfc56cfa76cf8a6cf6c6cf4,
        0xf6cf316cf146cef76ceda6cebd6cea06ce836ce666ce496ce2d6ce106cdf46cd,
        0xd76cdbb6cd9f6cd826cd666cd4a6cd2e6cd126ccf76ccdb6ccbf6cca46cc886c,
        0xc6d6cc516cc366cc1b6cc006cbe56cbca6cbaf6cb946cb796cb5f6cb446cb2a6,
        0xcb0f6caf56cadb6cac06caa66ca8c6ca726ca586ca3e6ca246ca0b6c9f16c9d8,
        0x6c9be6c9a56c98b6c9726c9596c93f6c9266c90d6c8f46c8dc6c8c36c8aa6c89,
        0x16c8796c8606c8486c82f6c8176c7ff6c7e66c7ce6c7b66c79e6c7866c76f6c7,
        0x576c73f6c7276c7106c6f86c6e16c6c96c6b26c69b6c6846c66c6c6556c63e6c,
        0x6276c6116c5fa6c5e36c5cc6c5b66c59f6c5896c5726c55c6c5466c52f6c5196,
        0xc5036c4ed6c4d76c4c16c4ab6c4966c4806c46a6c4556c43f6c42a6c4146c3ff,
        0x6c3ea6c3d46c3bf6c3aa6c3956c3806c36b6c3566c3426c32d6c3186c3046c2e,
        0xf6c2db6c2c66c2b26c29e6c2896c2756c2616c24d6c2396c2256c2116c1fd6c1,
        0xea6c1d66c1c26c1af6c19b6c1886c1746c1616c14e6c13a6c1276c1146c1016c,
        0x0ee6c0db6c0c86c0b56c0a36c0906c07d6c06b6c0586c0466c0336c0216c00f6,
        0xbffc6bfea6bfd86bfc66bfb46bfa26bf906bf7e6bf6d6bf5b6bf496bf386bf26,
        0x6bf156bf036bef26bee06becf6bebe6bead6be9c6be8b6be7a6be696be586be4,
        0x76be366be266be156be046bdf46bde36bdd36bdc26bdb26bda26bd926bd826bd,
        0x716bd616bd516bd416bd326bd226bd126bd026bcf36bce36bcd36bcc46bcb56b,
        0xca56bc966bc876bc776bc686bc596bc4a6bc3b6bc2c6bc1d6bc0e6bbff6bbf16,
        0xbbe26bbd36bbc56bbb66bba86bb996bb8b6bb7d6bb6e6bb606bb526bb446bb36,
        0x6bb286bb1a6bb0c6bafe6baf16bae36bad56bac86baba6baac6ba9f6ba926ba8,
        0x46ba776ba6a6ba5d6ba4f6ba426ba356ba286ba1b6ba0f6ba026b9f56b9e86b9,
        0xdc6b9cf6b9c26b9b66b9a96b99d6b9916b9846b9786b96c6b9606b9546b9486b,
        0x93c6b9306b9246b9186b90c6b9016b8f56b8e96b8de6b8d26b8c76b8bb6b8b06,
        0xb8a56b8996b88e6b8836b8786b86d6b8626b8576b84c6b8416b8376b82c6b821,
        0x6b8176b80c6b8016b7f76b7ed6b7e26b7d86b7ce6b7c36b7b96b7af6b7a56b79,
        0xb6b7916b7876b77e6b7746b76a6b7606b7576b74d6b7446b73a6b7316b7276b7,
        0x1e6b7156b70c6b7026b6f96b6f06b6e76b6de6b6d56b6cd6b6c46b6bb6b6b26b,
        0x6aa6b6a16b6996b6906b6886b67f6b6776b66f6b6666b65e6b6566b64e6b6466,
        0xb63e6b6366b62e6b6276b61f6b6176b6106b6086b6006b5f96b5f26b5ea6b5e3,
        0x6b5dc6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a36b59d6b5966b58f6b58,
        0x86b5826b57b6b5756b56f6b5686b5626b55c6b5556b54f6b5496b5436b53d6b5,
        0x376b5316b52b6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4fa6b4f46b,
        0x4ef6b4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c76b4c26b4be6b4b96b4b56,
        0xb4b06b4ac6b4a76b4a36b49f6b49a6b4966b4926b48e6b48a6b4866b4826b47e,
        0x6b47a6b4776b4736b46f6b46c6b4686b4656b4616b45e6b45b6b4586b4546b45,
        0x16b44e6b44b6b4486b4456b4436b4406b43d6b43a6b4386b4356b4336b4306b4,
        0x2e6b42c6b42a6b4276b4256b4236b4216b41f6b41d6b41b6b41a6b4186b4166b,
        0x4156b4136b4126b4106b40f6b40e6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7ee7b7a77b71b7b64e7b5447b4067b2987b1007af497ad757ab8b7a9917a78,
        0xd7a57f7a36d7a15979f4779d3779b2c79925797247952b7933a7915078f6d78d,
        0x9478bc3789fa7883978680784cf783287818777fef77e5e77cd377b51779d577,
        0x861776f37758b77429772ce771787702876ede76d9976c5a76b20769ea768b97,
        0x678e7666676544764257630b761f4760e275fd475ec975dc375cbf75bc075ac3,
        0x759ca758d4757e2756f2756057551c75435753517527075191750b574fdc74f0,
        0x574e3074d5e74c8f74bc174af674a2d74966748a1747df7471e7465f745a2744,
        0xe87442f74377742c27420e7415c740ac73ffe73f5173ea573dfb73d5373cad73,
        0xc0773b6473ac173a2073981738e373846737aa7371073677735e073549734b47,
        0x34207338d732fc7326b731dc7314d730c07303472fa972f1f72e9672e0e72d87,
        0x72d0172c7c72bf872b7572af372a72729f272972728f472876727f97277d7270,
        0x2726887260e725967251e724a772430723bb72346722d27225e721ec7217a721,
        0x09720987202871fb971f4b71edd71e7071e0471d9871d2d71cc271c5871bef71,
        0xb8671b1e71ab771a50719ea719847191f718ba71856717f3717907172e716cc7,
        0x166b7160a715aa7154a714eb7148c7142e713d07137371316712ba7125e71203,
        0x711a87114d710f37109a7104170fe870f9070f3870ee170e8a70e3470dde70d8,
        0x870d3370cde70c8a70c3670be370b8f70b3d70aea70a9870a47709f5709a5709,
        0x5470904708b47086570816707c7707797072b706dd7069070643705f7705aa70,
        0x55e70513704c87047d70432703e87039e703547030b702c27027970231701e97,
        0x01a17015970112700cb700857003e6fff86ffb36ff6d6ff286fee36fe9e6fe5a,
        0x6fe166fdd26fd8f6fd4c6fd096fcc66fc836fc416fbff6fbbe6fb7c6fb3b6faf,
        0xa6fab96fa796fa396f9f96f9b96f97a6f93b6f8fc6f8bd6f87f6f8406f8026f7,
        0xc56f7876f74a6f70d6f6d06f6936f6576f61b6f5df6f5a36f5676f52c6f4f16f,
        0x4b66f47b6f4416f4076f3cd6f3936f3596f3206f2e66f2ad6f2756f23c6f2046,
        0xf1cb6f1936f15c6f1246f0ec6f0b56f07e6f0476f0116efda6efa46ef6e6ef38,
        0x6ef026eecc6ee976ee626ee2d6edf86edc36ed8f6ed5a6ed266ecf26ecbf6ec8,
        0xb6ec576ec246ebf16ebbe6eb8b6eb596eb266eaf46eac26ea906ea5e6ea2d6e9,
        0xfb6e9ca6e9996e9686e9376e9066e8d66e8a56e8756e8456e8156e7e56e7b66e,
        0x7866e7576e7286e6f96e6ca6e69b6e66d6e63e6e6106e5e26e5b46e5866e5586,
        0xe52b6e4fd6e4d06e4a36e4766e4496e41c6e3f06e3c36e3976e36b6e33f6e313,
        0x6e2e76e2bb6e2906e2646e2396e20e6e1e36e1b86e18e6e1636e1386e10e6e0e,
        0x46e0ba6e0906e0666e03c6e0136dfe96dfc06df976df6e6df456df1c6def36de,
        0xca6dea26de796de516de296de016ddd96ddb16dd8a6dd626dd3b6dd136dcec6d,
        0xcc56dc9e6dc776dc506dc2a6dc036dbdd6dbb66db906db6a6db446db1e6daf86,
        0xdad36daad6da886da626da3d6da186d9f36d9ce6d9a96d9846d9606d93b6d917,
        0x6d8f26d8ce6d8aa6d8866d8626d83e6d81b6d7f76d7d46d7b06d78d6d76a6d74,
        0x76d7246d7016d6de6d6bb6d6996d6766d6546d6316d60f6d5ed6d5cb6d5a96d5,
        0x876d5666d5446d5226d5016d4e06d4be6d49d6d47c6d45b6d43a6d4196d3f86d,
        0x3d86d3b76d3976d3766d3566d3366d3166d2f66d2d66d2b66d2966d2776d2576,
        0xd2386d2186d1f96d1da6d1bb6d19b6d17c6d15e6d13f6d1206d1016d0e36d0c4,
        0x6d0a66d0886d06a6d04b6d02d6d00f6cff16cfd46cfb66cf986cf7b6cf5d6cf4,
        0x06cf236cf056cee86cecb6ceae6ce916ce746ce586ce3b6ce1e6ce026cde56cd,
        0xc96cdad6cd906cd746cd586cd3c6cd206cd056cce96cccd6ccb16cc966cc7b6c,
        0xc5f6cc446cc296cc0d6cbf26cbd76cbbc6cba26cb876cb6c6cb526cb376cb1c6,
        0xcb026cae86cacd6cab36ca996ca7f6ca656ca4b6ca316ca186c9fe6c9e46c9cb,
        0x6c9b16c9986c97f6c9656c94c6c9336c91a6c9016c8e86c8cf6c8b66c89e6c88,
        0x56c86c6c8546c83b6c8236c80b6c7f36c7da6c7c26c7aa6c7926c77a6c7636c7,
        0x4b6c7336c71c6c7046c6ec6c6d56c6be6c6a66c68f6c6786c6616c64a6c6336c,
        0x61c6c6056c5ee6c5d86c5c16c5aa6c5946c57d6c5676c5516c53b6c5246c50e6,
        0xc4f86c4e26c4cc6c4b66c4a16c48b6c4756c45f6c44a6c4346c41f6c40a6c3f4,
        0x6c3df6c3ca6c3b56c3a06c38b6c3766c3616c34c6c3376c3236c30e6c2f96c2e,
        0x56c2d06c2bc6c2a86c2936c27f6c26b6c2576c2436c22f6c21b6c2076c1f36c1,
        0xe06c1cc6c1b86c1a56c1916c17e6c16b6c1576c1446c1316c11e6c10b6c0f86c,
        0x0e56c0d26c0bf6c0ac6c0996c0876c0746c0616c04f6c03d6c02a6c0186c0066,
        0xbff36bfe16bfcf6bfbd6bfab6bf996bf876bf766bf646bf526bf406bf2f6bf1d,
        0x6bf0c6befa6bee96bed86bec76beb56bea46be936be826be716be606be4f6be3,
        0xf6be2e6be1d6be0d6bdfc6bdec6bddb6bdcb6bdba6bdaa6bd9a6bd8a6bd796bd,
        0x696bd596bd496bd3a6bd2a6bd1a6bd0a6bcfa6bceb6bcdb6bccc6bcbc6bcad6b,
        0xc9d6bc8e6bc7f6bc706bc616bc516bc426bc336bc256bc166bc076bbf86bbe96,
        0xbbdb6bbcc6bbbe6bbaf6bba16bb926bb846bb766bb676bb596bb4b6bb3d6bb2f,
        0x6bb216bb136bb056baf76baea6badc6bace6bac16bab36baa66ba986ba8b6ba7,
        0xe6ba706ba636ba566ba496ba3c6ba2f6ba226ba156ba086b9fb6b9ef6b9e26b9,
        0xd56b9c96b9bc6b9b06b9a36b9976b98b6b97e6b9726b9666b95a6b94e6b9426b,
        0x9366b92a6b91e6b9126b9066b8fb6b8ef6b8e46b8d86b8cd6b8c16b8b66b8aa6,
        0xb89f6b8946b8896b87e6b8736b8686b85d6b8526b8476b83c6b8316b8276b81c,
        0x6b8116b8076b7fc6b7f26b7e76b7dd6b7d36b7c96b7be6b7b46b7aa6b7a06b79,
        0x66b78c6b7826b7796b76f6b7656b75b6b7526b7486b73f6b7356b72c6b7236b7,
        0x196b7106b7076b6fe6b6f56b6ec6b6e36b6da6b6d16b6c86b6bf6b6b76b6ae6b,
        0x6a56b69d6b6946b68c6b6836b67b6b6736b66b6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62a6b6236b61b6b6136b60c6b6046b5fd6b5f56b5ee6b5e66b5df,
        0x6b5d86b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a76b5a06b5996b5926b58c6b58,
        0x56b57f6b5786b5726b56b6b5656b55f6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5296b5236b51d6b5186b5126b50c6b5076b5026b4fc6b4f76b4f26b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4ca6b4c56b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45c6b4596b4566b4536b45,
        0x06b44d6b44a6b4476b4446b4416b43f6b43c6b4396b4376b4346b4326b42f6b4,
        0x2d6b42b6b4286b4266b4246b4226b4206b41e6b41c6b41b6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40b6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 206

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
        checkHeight grid (reachTick 141 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 206 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 206 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 206 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 206 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 206 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 206 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P206
