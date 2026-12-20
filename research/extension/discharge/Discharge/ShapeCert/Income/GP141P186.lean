import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fd767f4767e5767cf767b4767937676c7673f7670d766d5766987665,
        0x67660e765c17656f76519764be7645f763fc7639476328762b976247761d0761,
        0x57760da7605b75fd875f5375ecc75e4275db675d2875c9975c0775b7475adf75,
        0xa49759b1759197587f757e475749756ad7561075572754d47543575397752f77,
        0x5258751b8751197507974fd974f3a74e9a74dfb74d5c74cbd74c1e74b8074ae2,
        0x74a44749a77490a7486e747d2747377469c7460274568744cf744377439f7430,
        0x774271741db74145740b17401d73f8973ef773e6473dd373d4373cb373c2473b,
        0x9573b0773a7a739ee73962738d77384d737c47373b736b37362c735a57351f73,
        0x49a73415733927330e7328c7320a7318973109730897300a72f8c72f0f72e927,
        0x2e1672d9a72d1f72ca572c2b72bb272b3a72ac272a4b729d57295f728ea72875,
        0x728027278e7271c726aa72638725c772557724e7724787240a7239c7232e722c,
        0x172255721e97217e72114720aa7204071fd771f6f71f0771e9f71e3871dd271d,
        0x6c71d0771ca271c3e71bda71b7671b1371ab171a4f719ee7198d7192c718cc71,
        0x86d7180e717af71751716f37169671639715dc7158071525714ca7146f714157,
        0x13bb7136171308712af71257711ff711a871151710fa710a47104e70ff970fa4,
        0x70f4f70efa70ea670e5370e0070dad70d5a70d0870cb670c6570c1470bc370b7,
        0x370b2370ad370a8370a34709e67099770949708fc708ae7086170814707c8707,
        0x7c70730706e57069a7064f70604705ba7057070526704dd704947044b7040370,
        0x3ba703727032b702e47029c702567020f701c9701837013d700f8700b37006e7,
        0x00296ffe56ffa16ff5d6ff1a6fed66fe936fe516fe0e6fdcc6fd8a6fd486fd06,
        0x6fcc56fc846fc436fc036fbc26fb826fb426fb036fac36fa846fa456fa076f9c,
        0x86f98a6f94c6f90e6f8d06f8936f8566f8196f7dc6f7a06f7646f7286f6ec6f6,
        0xb06f6756f6396f5fe6f5c46f5896f54f6f5146f4da6f4a16f4676f42e6f3f46f,
        0x3bb6f3836f34a6f3116f2d96f2a16f2696f2326f1fa6f1c36f18c6f1556f11e6,
        0xf0e86f0b16f07b6f0456f00f6efd96efa46ef6f6ef3a6ef056eed06ee9b6ee67,
        0x6ee326edfe6edca6ed976ed636ed306ecfc6ecc96ec966ec646ec316ebfe6ebc,
        0xc6eb9a6eb686eb366eb056ead36eaa26ea716ea406ea0f6e9de6e9ad6e97d6e9,
        0x4d6e91d6e8ed6e8bd6e88d6e85e6e82e6e7ff6e7d06e7a16e7726e7436e7156e,
        0x6e66e6b86e68a6e65c6e62e6e6016e5d36e5a66e5796e54b6e51e6e4f26e4c56,
        0xe4986e46c6e43f6e4136e3e76e3bb6e3906e3646e3386e30d6e2e26e2b66e28b,
        0x6e2616e2366e20b6e1e16e1b66e18c6e1626e1386e10e6e0e46e0ba6e0916e06,
        0x86e03e6e0156dfec6dfc36df9a6df726df496df206def86ded06dea86de806de,
        0x586de306de086dde16ddb96dd926dd6b6dd446dd1d6dcf66dccf6dca96dc826d,
        0xc5c6dc356dc0f6dbe96dbc36db9d6db776db526db2c6db066dae16dabc6da976,
        0xda726da4d6da286da036d9de6d9ba6d9956d9716d94d6d9296d9056d8e16d8bd,
        0x6d8996d8766d8526d82f6d80b6d7e86d7c56d7a26d77f6d75c6d7396d7176d6f,
        0x46d6d16d6af6d68d6d66b6d6496d6276d6056d5e36d5c16d59f6d57e6d55c6d5,
        0x3b6d51a6d4f96d4d86d4b76d4966d4756d4546d4336d4136d3f26d3d26d3b26d,
        0x3926d3716d3516d3326d3126d2f26d2d26d2b36d2936d2746d2546d2356d2166,
        0xd1f76d1d86d1b96d19a6d17b6d15d6d13e6d1206d1016d0e36d0c56d0a76d089,
        0x6d06b6d04d6d02f6d0116cff36cfd66cfb86cf9b6cf7d6cf606cf436cf266cf0,
        0x96ceec6cecf6ceb26ce956ce796ce5c6ce406ce236ce076cdeb6cdce6cdb26cd,
        0x966cd7a6cd5e6cd436cd276cd0b6ccf06ccd46ccb96cc9d6cc826cc676cc4c6c,
        0xc316cc166cbfb6cbe06cbc56cbaa6cb906cb756cb5b6cb406cb266cb0c6caf16,
        0xcad76cabd6caa36ca896ca706ca566ca3c6ca226ca096c9ef6c9d66c9bd6c9a3,
        0x6c98a6c9716c9586c93f6c9266c90d6c8f46c8dc6c8c36c8aa6c8926c8796c86,
        0x16c8496c8306c8186c8006c7e86c7d06c7b86c7a06c7886c7716c7596c7416c7,
        0x2a6c7126c6fb6c6e46c6cd6c6b56c69e6c6876c6706c6596c6426c62b6c6156c,
        0x5fe6c5e76c5d16c5ba6c5a46c58e6c5776c5616c54b6c5356c51f6c5096c4f36,
        0xc4dd6c4c76c4b16c49c6c4866c4716c45b6c4466c4306c41b6c4066c3f06c3db,
        0x6c3c66c3b16c39c6c3876c3736c35e6c3496c3356c3206c30b6c2f76c2e36c2c,
        0xe6c2ba6c2a66c2926c27e6c26a6c2566c2426c22e6c21a6c2066c1f36c1df6c1,
        0xcb6c1b86c1a46c1916c17e6c16a6c1576c1446c1316c11e6c10b6c0f86c0e56c,
        0x0d26c0c06c0ad6c09a6c0886c0756c0636c0506c03e6c02c6c0196c0076bff56,
        0xbfe36bfd16bfbf6bfad6bf9b6bf8a6bf786bf666bf556bf436bf326bf206bf0f,
        0x6befd6beec6bedb6beca6beb96bea86be976be866be756be646be536be426be3,
        0x26be216be116be006bdf06bddf6bdcf6bdbf6bdae6bd9e6bd8e6bd7e6bd6e6bd,
        0x5e6bd4e6bd3e6bd2e6bd1f6bd0f6bcff6bcf06bce06bcd16bcc16bcb26bca36b,
        0xc946bc846bc756bc666bc576bc486bc396bc2a6bc1b6bc0d6bbfe6bbef6bbe16,
        0xbbd26bbc46bbb56bba76bb986bb8a6bb7c6bb6e6bb606bb516bb436bb356bb28,
        0x6bb1a6bb0c6bafe6baf06bae36bad56bac86baba6baad6ba9f6ba926ba856ba7,
        0x76ba6a6ba5d6ba506ba436ba366ba296ba1c6ba0f6ba036b9f66b9e96b9dd6b9,
        0xd06b9c36b9b76b9ab6b99e6b9926b9866b97a6b96d6b9616b9556b9496b93d6b,
        0x9316b9266b91a6b90e6b9026b8f76b8eb6b8e06b8d46b8c96b8bd6b8b26b8a76,
        0xb89c6b8916b8856b87a6b86f6b8646b8596b84f6b8446b8396b82e6b8246b819,
        0x6b80f6b8046b7fa6b7ef6b7e56b7db6b7d16b7c66b7bc6b7b26b7a86b79e6b79,
        0x46b78a6b7816b7776b76d6b7636b75a6b7506b7476b73d6b7346b72b6b7216b7,
        0x186b70f6b7066b6fd6b6f46b6eb6b6e26b6d96b6d06b6c76b6be6b6b66b6ad6b,
        0x6a56b69c6b6946b68b6b6836b67a6b6726b66a6b6626b65a6b6526b64a6b6426,
        0xb63a6b6326b62a6b6236b61b6b6136b60c6b6046b5fd6b5f56b5ee6b5e76b5df,
        0x6b5d86b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a76b5a06b59a6b5936b58c6b58,
        0x66b57f6b5796b5726b56c6b5666b55f6b5596b5536b54d6b5476b5416b53b6b5,
        0x356b52f6b5296b5246b51e6b5186b5136b50d6b5086b5026b4fd6b4f86b4f26b,
        0x4ed6b4e86b4e36b4de6b4d96b4d46b4cf6b4ca6b4c66b4c16b4bc6b4b86b4b36,
        0xb4af6b4aa6b4a66b4a26b49d6b4996b4956b4916b48d6b4896b4856b4816b47d,
        0x6b47a6b4766b4726b46f6b46b6b4686b4646b4616b45d6b45a6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b43f6b43d6b43a6b4376b4356b4336b4306b4,
        0x2e6b42b6b4296b4276b4256b4236b4216b41f6b41d6b41b6b4196b4186b4166b,
        0x4146b4136b4116b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767fe767f8767ec767da767c2767a37677f7675676726766f1766b6766777663,
        0x2765e77659876544764ec7648f7642d763c87635e762f1762807620b76193761,
        0x187609a7601975f9675f0f75e8775dfc75d6f75ce075c4f75bbd75b2975a9375,
        0x9fd75965758cb7583175796756fa7565e755c07552375484753e675347752a77,
        0x520875168750c97502974f8974eea74e4a74dab74d0c74c6d74bcf74b3174a93,
        0x749f574958748bc7482074784746e97464f745b57451b74483743ea74353742b,
        0xc7422574190740fb7406673fd373f4073ead73e1c73d8b73cfa73c6b73bdc73b,
        0x4e73ac173a34739a87391d73892738087377f736f77366f735e873562734dc73,
        0x457733d373350732cd7324b731ca73149730c97304a72fcb72f4d72ed072e537,
        0x2dd872d5c72ce272c6872bef72b7672afe72a8772a107299a72924728b07283b,
        0x727c872755726e272671726007258f7251f724b072441723d272365722f87228,
        0xb7221f721b472149720df720757200b71fa371f3b71ed371e6c71e0571d9f71d,
        0x3971cd471c7071c0c71ba871b4571ae271a8071a1e719bd7195c718fc7189c71,
        0x83d717de7178071722716c4716677160a715ae71552714f77149c71442713e77,
        0x138e71335712dc712837122b711d47117c71125710cf710797102370fce70f79,
        0x70f2570ed070e7d70e2970dd670d8370d3170cdf70c8d70c3c70beb70b9b70b4,
        0xb70afb70aab70a5c70a0d709be7097070922708d5708887083b707ee707a2707,
        0x567070a706bf7067470629705df705957054b70502704b87046f70427703de70,
        0x3967034f70307702c07027970232701ec701a6701607011b700d5700907004c7,
        0x00076ffc36ff7f6ff3b6fef86feb56fe726fe2f6fded6fdab6fd696fd276fce6,
        0x6fca56fc646fc236fbe26fba26fb626fb236fae36faa46fa656fa266f9e76f9a,
        0x96f96b6f92d6f8ef6f8b26f8746f8376f7fb6f7be6f7826f7456f70a6f6ce6f6,
        0x926f6576f61c6f5e16f5a66f56c6f5316f4f76f4bd6f4846f44a6f4116f3d86f,
        0x39f6f3666f32e6f2f56f2bd6f2856f24d6f2166f1de6f1a76f1706f1396f1036,
        0xf0cc6f0966f0606f02a6eff46efbf6ef896ef546ef1f6eeea6eeb56ee816ee4d,
        0x6ee186ede46edb16ed7d6ed496ed166ece36ecb06ec7d6ec4a6ec186ebe56ebb,
        0x36eb816eb4f6eb1d6eaec6eaba6ea896ea586ea276e9f66e9c66e9956e9656e9,
        0x356e9056e8d56e8a56e8756e8466e8166e7e76e7b86e7896e75b6e72c6e6fe6e,
        0x6cf6e6a16e6736e6456e6186e5ea6e5bc6e58f6e5626e5356e5086e4db6e4af6,
        0xe4826e4566e4296e3fd6e3d16e3a56e37a6e34e6e3236e2f76e2cc6e2a16e276,
        0x6e24b6e2206e1f66e1cb6e1a16e1776e14d6e1236e0f96e0cf6e0a66e07c6e05,
        0x36e02a6e0006dfd76dfaf6df866df5d6df356df0c6dee46debc6de946de6c6de,
        0x446de1c6ddf56ddcd6dda66dd7f6dd576dd306dd096dce36dcbc6dc956dc6f6d,
        0xc486dc226dbfc6dbd66dbb06db8a6db646db3f6db196daf46dace6daa96da846,
        0xda5f6da3a6da156d9f16d9cc6d9a86d9836d95f6d93b6d9176d8f36d8cf6d8ab,
        0x6d8876d8646d8406d81d6d7fa6d7d66d7b36d7906d76d6d74b6d7286d7056d6e,
        0x36d6c06d69e6d67c6d65a6d6386d6166d5f46d5d26d5b06d58f6d56d6d54c6d5,
        0x2a6d5096d4e86d4c76d4a66d4856d4646d4446d4236d4036d3e26d3c26d3a26d,
        0x3826d3616d3416d3226d3026d2e26d2c26d2a36d2836d2646d2456d2266d2066,
        0xd1e76d1c86d1aa6d18b6d16c6d14e6d12f6d1116d0f26d0d46d0b66d0986d079,
        0x6d05c6d03e6d0206d0026cfe46cfc76cfa96cf8c6cf6f6cf526cf346cf176cef,
        0xa6cedd6cec06cea46ce876ce6a6ce4e6ce316ce156cdf96cddd6cdc06cda46cd,
        0x886cd6c6cd516cd356cd196ccfd6cce26ccc66ccab6cc906cc746cc596cc3e6c,
        0xc236cc086cbed6cbd26cbb86cb9d6cb826cb686cb4e6cb336cb196caff6cae46,
        0xcaca6cab06ca966ca7c6ca636ca496ca2f6ca166c9fc6c9e36c9c96c9b06c997,
        0x6c97e6c9646c94b6c9326c91a6c9016c8e86c8cf6c8b76c89e6c8866c86d6c85,
        0x56c83d6c8246c80c6c7f46c7dc6c7c46c7ac6c7946c77d6c7656c74d6c7366c7,
        0x1e6c7076c6ef6c6d86c6c16c6aa6c6936c67c6c6656c64e6c6376c6206c6096c,
        0x5f36c5dc6c5c66c5af6c5996c5826c56c6c5566c5406c52a6c5146c4fe6c4e86,
        0xc4d26c4bc6c4a76c4916c47b6c4666c4506c43b6c4266c4106c3fb6c3e66c3d1,
        0x6c3bc6c3a76c3926c37d6c3686c3546c33f6c32a6c3166c3016c2ed6c2d86c2c,
        0x46c2b06c29c6c2886c2746c2606c24c6c2386c2246c2106c1fc6c1e96c1d56c1,
        0xc26c1ae6c19b6c1876c1746c1616c14e6c13b6c1276c1146c1016c0ef6c0dc6c,
        0x0c96c0b66c0a46c0916c07e6c06c6c05a6c0476c0356c0236c0106bffe6bfec6,
        0xbfda6bfc86bfb66bfa46bf926bf816bf6f6bf5d6bf4c6bf3a6bf296bf176bf06,
        0x6bef56bee36bed26bec16beb06be9f6be8e6be7d6be6c6be5b6be4b6be3a6be2,
        0x96be196be086bdf86bde76bdd76bdc76bdb66bda66bd966bd866bd766bd666bd,
        0x566bd466bd366bd276bd176bd076bcf86bce86bcd96bcc96bcba6bcaa6bc9b6b,
        0xc8c6bc7d6bc6e6bc5f6bc506bc416bc326bc236bc146bc056bbf76bbe86bbd96,
        0xbbcb6bbbc6bbae6bba06bb916bb836bb756bb676bb586bb4a6bb3c6bb2e6bb21,
        0x6bb136bb056baf76baea6badc6bace6bac16bab36baa66ba996ba8b6ba7e6ba7,
        0x16ba646ba566ba496ba3c6ba2f6ba236ba166ba096b9fc6b9ef6b9e36b9d66b9,
        0xca6b9bd6b9b16b9a46b9986b98c6b9806b9736b9676b95b6b94f6b9436b9376b,
        0x92c6b9206b9146b9086b8fd6b8f16b8e56b8da6b8cf6b8c36b8b86b8ad6b8a16,
        0xb8966b88b6b8806b8756b86a6b85f6b8546b8496b83e6b8346b8296b81e6b814,
        0x6b8096b7ff6b7f56b7ea6b7e06b7d66b7cb6b7c16b7b76b7ad6b7a36b7996b78,
        0xf6b7856b77c6b7726b7686b75f6b7556b74c6b7426b7396b72f6b7266b71d6b7,
        0x136b70a6b7016b6f86b6ef6b6e66b6dd6b6d46b6cc6b6c36b6ba6b6b16b6a96b,
        0x6a06b6986b68f6b6876b67f6b6766b66e6b6666b65e6b6566b64e6b6466b63e6,
        0xb6366b62e6b6266b61f6b6176b60f6b6086b6006b5f96b5f26b5ea6b5e36b5dc,
        0x6b5d46b5cd6b5c66b5bf6b5b86b5b16b5aa6b5a46b59d6b5966b5906b5896b58,
        0x26b57c6b5756b56f6b5696b5626b55c6b5566b5506b54a6b5446b53e6b5386b5,
        0x326b52c6b5266b5216b51b6b5166b5106b50a6b5056b5006b4fa6b4f56b4f06b,
        0x4eb6b4e66b4e16b4dc6b4d76b4d26b4cd6b4c86b4c36b4bf6b4ba6b4b66b4b16,
        0xb4ad6b4a86b4a46b4a06b49b6b4976b4936b48f6b48b6b4876b4836b47f6b47b,
        0x6b4786b4746b4706b46d6b4696b4666b4626b45f6b45c6b4596b4556b4526b44,
        0xf6b44c6b4496b4466b4446b4416b43e6b43b6b4396b4366b4346b4316b42f6b4,
        0x2d6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 186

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
        checkHeight grid (reachTick 141 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 186 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 186 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 186 :=
    (Slice.join 144831
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 186 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 186 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 186 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P186
