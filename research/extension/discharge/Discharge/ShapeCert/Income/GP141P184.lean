import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffe75ff675fea75fd975fc475faa75f8a75f6775f3f75f1375ee275ea,
        0xd75e7375e3675df475daf75d6575d1875cc875c7375c1c75bc175b6475b0275a,
        0x9f75a38759cf75963758f475883758107579b75724756ab75630755b47553575,
        0x4b675435753b27532e752a9752247519d751157508c7500274f7874eed74e627,
        0x4dd674d4974cbd74c3074ba274b1474a87749f97496a748dc7484e747c074732,
        0x746a47461674588744fb7446d743e074353742c67423a741ae74122740977400,
        0xc73f8173ef773e6e73de473d5b73cd373c4b73bc373b3d73ab673a30739ab739,
        0x26738a17381d7379a73717736957361373592735117349173412733937331473,
        0x296732197319c73120730a57302a72faf72f3672ebc72e4372dcb72d5472cdd7,
        0x2c6672bf072b7b72b0672a9272a1e729ab72939728c772855727e47277472704,
        0x7269572626725b87254a724dd7247072404723987232d722c272258721ef7218,
        0x67211d720b57204d71fe671f8071f1971eb471e4e71dea71d8671d2271cbe71c,
        0x5c71bf971b9771b3671ad571a7471a14719b471955718f6718987183a717dd71,
        0x77f71723716c77166b7160f715b47155a714ff714a67144c713f37139b713427,
        0x12eb712937123c711e67118f71139710e47108f7103a70fe570f9170f3e70eea,
        0x70e9770e4570df270da070d4f70cfd70cad70c5c70c0c70bbc70b6c70b1d70ac,
        0xe70a8070a31709e37099670948708fb708af7086270816707cb7077f70734706,
        0xe97069f706547060a705c1705777052e704e57049d704557040d703c57037e70,
        0x337702f0702a9702637021d701d7701927014d70108700c37007f7003a6fff66,
        0xffb36ff6f6ff2c6fee96fea76fe646fe226fde06fd9f6fd5d6fd1c6fcdb6fc9a,
        0x6fc5a6fc1a6fbda6fb9a6fb5a6fb1b6fadc6fa9d6fa5e6fa206f9e26f9a46f96,
        0x66f9286f8eb6f8ae6f8716f8346f7f86f7bc6f7806f7446f7086f6cd6f6926f6,
        0x576f61c6f5e16f5a76f56d6f5336f4f96f4bf6f4866f44d6f4146f3db6f3a26f,
        0x36a6f3326f2f96f2c26f28a6f2526f21b6f1e46f1ad6f1766f1406f1096f0d36,
        0xf09d6f0676f0316effc6efc76ef916ef5c6ef276eef36eebe6ee8a6ee566ee22,
        0x6edee6edba6ed876ed546ed206eced6ecbb6ec886ec556ec236ebf16ebbf6eb8,
        0xd6eb5b6eb2a6eaf86eac76ea966ea656ea346ea036e9d36e9a36e9726e9426e9,
        0x126e8e36e8b36e8846e8546e8256e7f66e7c76e7986e76a6e73b6e70d6e6df6e,
        0x6b16e6836e6556e6276e5fa6e5cd6e59f6e5726e5456e5196e4ec6e4bf6e4936,
        0xe4676e43a6e40e6e3e36e3b76e38b6e3606e3346e3096e2de6e2b36e2886e25d,
        0x6e2336e2086e1de6e1b46e1896e15f6e1366e10c6e0e26e0b96e08f6e0666e03,
        0xd6e0146dfeb6dfc26df996df716df486df206def86ded06dea86de806de586de,
        0x306de096dde16ddba6dd936dd6c6dd456dd1e6dcf76dcd06dcaa6dc836dc5d6d,
        0xc376dc116dbeb6dbc56db9f6db796db546db2e6db096dae46dabe6da996da746,
        0xda506da2b6da066d9e26d9bd6d9996d9756d9506d92c6d9086d8e56d8c16d89d,
        0x6d87a6d8566d8336d80f6d7ec6d7c96d7a66d7836d7616d73e6d71b6d6f96d6d,
        0x66d6b46d6926d6706d64e6d62c6d60a6d5e86d5c76d5a56d5846d5626d5416d5,
        0x206d4ff6d4de6d4bd6d49c6d47b6d45a6d43a6d4196d3f96d3d96d3b86d3986d,
        0x3786d3586d3386d3186d2f96d2d96d2ba6d29a6d27b6d25c6d23c6d21d6d1fe6,
        0xd1df6d1c06d1a26d1836d1646d1466d1276d1096d0eb6d0cc6d0ae6d0906d072,
        0x6d0546d0376d0196cffb6cfde6cfc06cfa36cf866cf686cf4b6cf2e6cf116cef,
        0x46ced76cebb6ce9e6ce816ce656ce486ce2c6ce106cdf36cdd76cdbb6cd9f6cd,
        0x836cd676cd4c6cd306cd146ccf96ccdd6ccc26cca66cc8b6cc706cc556cc3a6c,
        0xc1f6cc046cbe96cbce6cbb46cb996cb7f6cb646cb4a6cb2f6cb156cafb6cae16,
        0xcac76caad6ca936ca796ca5f6ca466ca2c6ca136c9f96c9e06c9c66c9ad6c994,
        0x6c97b6c9626c9496c9306c9176c8fe6c8e66c8cd6c8b46c89c6c8836c86b6c85,
        0x36c83a6c8226c80a6c7f26c7da6c7c26c7aa6c7936c77b6c7636c74c6c7346c7,
        0x1d6c7056c6ee6c6d76c6c06c6a86c6916c67a6c6636c64d6c6366c61f6c6086c,
        0x5f26c5db6c5c56c5ae6c5986c5826c56b6c5556c53f6c5296c5136c4fd6c4e76,
        0xc4d26c4bc6c4a66c4916c47b6c4666c4506c43b6c4256c4106c3fb6c3e66c3d1,
        0x6c3bc6c3a76c3926c37d6c3686c3546c33f6c32b6c3166c3026c2ed6c2d96c2c,
        0x56c2b06c29c6c2886c2746c2606c24c6c2386c2256c2116c1fd6c1ea6c1d66c1,
        0xc26c1af6c19c6c1886c1756c1626c14f6c13c6c1296c1166c1036c0f06c0dd6c,
        0x0ca6c0b76c0a56c0926c0806c06d6c05b6c0486c0366c0246c0126c0006bfee6,
        0xbfdc6bfca6bfb86bfa66bf946bf826bf716bf5f6bf4d6bf3c6bf2b6bf196bf08,
        0x6bef76bee56bed46bec36beb26bea16be906be7f6be6e6be5d6be4d6be3c6be2,
        0xb6be1b6be0a6bdfa6bde96bdd96bdc96bdb96bda86bd986bd886bd786bd686bd,
        0x586bd486bd396bd296bd196bd0a6bcfa6bcea6bcdb6bccb6bcbc6bcad6bc9e6b,
        0xc8e6bc7f6bc706bc616bc526bc436bc346bc256bc176bc086bbf96bbea6bbdc6,
        0xbbcd6bbbf6bbb06bba26bb946bb866bb776bb696bb5b6bb4d6bb3f6bb316bb23,
        0x6bb156bb086bafa6baec6badf6bad16bac46bab66baa96ba9b6ba8e6ba816ba7,
        0x36ba666ba596ba4c6ba3f6ba326ba256ba196ba0c6b9ff6b9f26b9e66b9d96b9,
        0xcd6b9c06b9b46b9a76b99b6b98f6b9826b9766b96a6b95e6b9526b9466b93a6b,
        0x92e6b9236b9176b90b6b8ff6b8f46b8e86b8dd6b8d16b8c66b8bb6b8af6b8a46,
        0xb8996b88e6b8836b8786b86d6b8626b8576b84c6b8416b8376b82c6b8216b817,
        0x6b80c6b8026b7f76b7ed6b7e36b7d96b7ce6b7c46b7ba6b7b06b7a66b79c6b79,
        0x26b7886b77f6b7756b76b6b7616b7586b74e6b7456b73b6b7326b7296b71f6b7,
        0x166b70d6b7046b6fb6b6f26b6e96b6e06b6d76b6ce6b6c66b6bd6b6b46b6ac6b,
        0x6a36b69b6b6926b68a6b6816b6796b6716b6696b6616b6586b6506b6486b6416,
        0xb6396b6316b6296b6216b61a6b6126b60a6b6036b5fc6b5f46b5ed6b5e56b5de,
        0x6b5d76b5d06b5c96b5c26b5bb6b5b46b5ad6b5a66b59f6b5996b5926b58b6b58,
        0x56b57e6b5786b5716b56b6b5656b55e6b5586b5526b54c6b5466b5406b53a6b5,
        0x346b52e6b5296b5236b51d6b5186b5126b50d6b5076b5026b4fc6b4f76b4f26b,
        0x4ed6b4e86b4e36b4de6b4d96b4d46b4cf6b4ca6b4c56b4c16b4bc6b4b76b4b36,
        0xb4ae6b4aa6b4a66b4a16b49d6b4996b4956b4916b48d6b4896b4856b4816b47d,
        0x6b4796b4766b4726b46e6b46b6b4676b4646b4616b45d6b45a6b4576b4546b45,
        0x16b44e6b44b6b4486b4456b4426b43f6b43d6b43a6b4376b4356b4326b4306b4,
        0x2e6b42b6b4296b4276b4256b4236b4216b41f6b41d6b41b6b4196b4186b4166b,
        0x4146b4136b4116b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4026b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75fff75ffa75ff075fe275fce75fb775f9a75f7975f5375f2975efa75ec775e9,
        0x075e5475e1575dd175d8a75d3f75cf075c9d75c4875bef75b9275b3375ad075a,
        0x6b75a03759987592b758bc7584a757d67575f756e77566d755f275574754f575,
        0x475753f375370752ec75266751e075158750d07504774fbd74f3274ea774e1c7,
        0x4d8f74d0374c7674be974b5b74acd74a3f749b174923748957480774779746eb,
        0x7465d745cf74541744b474426743997430c74280741f474168740dc7405173fc,
        0x673f3c73eb273e2973da073d1773c8f73c0773b8073af973a73739ed73968738,
        0xe37385f737db73758736d673654735d273551734d173451733d273353732d573,
        0x258731db7315e730e27306772fec72f7272ef972e8072e0772d8f72d1872ca17,
        0x2c2b72bb572b4072acc72a58729e572972728ff7288e7281c727ac7273c726cc,
        0x7265d725ef7258172513724a67243a723ce72362722f87228d72223721ba7215,
        0x1720e9720817201a71fb371f4c71ee671e8171e1c71db871d5471cf071c8d71c,
        0x2a71bc871b6671b0571aa471a44719e47198571926718c7718697180b717ae71,
        0x751716f5716997163d715e2715877152c714d27147971420713c77136f713177,
        0x12bf7126871211711ba711647110e710b9710647101070fbb70f6770f1470ec1,
        0x70e6e70e1b70dc970d7770d2670cd570c8470c3470be470b9470b4570af570aa,
        0x770a5870a0a709bc7096f70922708d5708887083c707f0707a5707597070e706,
        0xc4706797062f705e57059c705537050a704c17047970431703e9703a17035a70,
        0x313702cd7028670240701fa701b47016f7012a700e5700a17005c700186ffd56,
        0xff916ff4e6ff0b6fec86fe856fe436fe016fdbf6fd7e6fd3c6fcfb6fcbb6fc7a,
        0x6fc3a6fbf96fbba6fb7a6fb3a6fafb6fabc6fa7e6fa3f6fa016f9c36f9856f94,
        0x76f90a6f8cd6f8906f8536f8166f7da6f79e6f7626f7266f6eb6f6af6f6746f6,
        0x396f5ff6f5c46f58a6f5506f5166f4dc6f4a36f4696f4306f3f76f3bf6f3866f,
        0x34e6f3156f2de6f2a66f26e6f2376f2006f1c86f1926f15b6f1246f0ee6f0b86,
        0xf0826f04c6f0176efe16efac6ef776ef426ef0d6eed96eea46ee706ee3c6ee08,
        0x6edd46eda16ed6d6ed3a6ed076ecd46eca16ec6f6ec3c6ec0a6ebd86eba66eb7,
        0x46eb426eb116eae06eaae6ea7d6ea4c6ea1c6e9eb6e9bb6e98a6e95a6e92a6e8,
        0xfb6e8cb6e89b6e86c6e83d6e80e6e7df6e7b06e7816e7536e7246e6f66e6c86e,
        0x69a6e66c6e63e6e6116e5e36e5b66e5896e55c6e52f6e5026e4d66e4a96e47d6,
        0xe4516e4246e3f96e3cd6e3a16e3756e34a6e31f6e2f36e2c86e29d6e2736e248,
        0x6e21d6e1f36e1c96e19e6e1746e14a6e1216e0f76e0cd6e0a46e07b6e0516e02,
        0x86dfff6dfd66dfae6df856df5d6df346df0c6dee46debc6de946de6c6de446de,
        0x1d6ddf56ddce6dda66dd7f6dd586dd316dd0a6dce46dcbd6dc976dc706dc4a6d,
        0xc246dbfe6dbd86dbb26db8c6db676db416db1c6daf66dad16daac6da876da626,
        0xda3d6da186d9f46d9cf6d9ab6d9876d9626d93e6d91a6d8f66d8d36d8af6d88b,
        0x6d8686d8446d8216d7fe6d7db6d7b86d7956d7726d74f6d72d6d70a6d6e86d6c,
        0x56d6a36d6816d65f6d63d6d61b6d5f96d5d76d5b66d5946d5736d5516d5306d5,
        0x0f6d4ee6d4cd6d4ac6d48b6d46b6d44a6d4296d4096d3e96d3c86d3a86d3886d,
        0x3686d3486d3286d3096d2e96d2c96d2aa6d28a6d26b6d24c6d22d6d20e6d1ef6,
        0xd1d06d1b16d1926d1746d1556d1376d1186d0fa6d0dc6d0bd6d09f6d0816d063,
        0x6d0466d0286d00a6cfed6cfcf6cfb26cf946cf776cf5a6cf3d6cf206cf036cee,
        0x66cec96ceac6ce906ce736ce566ce3a6ce1e6ce016cde56cdc96cdad6cd916cd,
        0x756cd596cd3e6cd226cd066cceb6cccf6ccb46cc996cc7e6cc626cc476cc2c6c,
        0xc116cbf76cbdc6cbc16cba66cb8c6cb716cb576cb3d6cb226cb086caee6cad46,
        0xcaba6caa06ca866ca6c6ca536ca396ca1f6ca066c9ec6c9d36c9ba6c9a16c987,
        0x6c96e6c9556c93c6c9236c90b6c8f26c8d96c8c16c8a86c8906c8776c85f6c84,
        0x76c82e6c8166c7fe6c7e66c7ce6c7b66c79f6c7876c76f6c7576c7406c7286c7,
        0x116c6fa6c6e26c6cb6c6b46c69d6c6866c66f6c6586c6416c62a6c6146c5fd6c,
        0x5e76c5d06c5ba6c5a36c58d6c5776c5606c54a6c5346c51e6c5086c4f26c4dc6,
        0xc4c76c4b16c49b6c4866c4706c45b6c4456c4306c41b6c4066c3f06c3db6c3c6,
        0x6c3b16c39c6c3886c3736c35e6c3496c3356c3206c30c6c2f76c2e36c2cf6c2b,
        0xb6c2a66c2926c27e6c26a6c2566c2426c22e6c21b6c2076c1f36c1e06c1cc6c1,
        0xb96c1a56c1926c17f6c16b6c1586c1456c1326c11f6c10c6c0f96c0e66c0d46c,
        0x0c16c0ae6c09c6c0896c0766c0646c0526c03f6c02d6c01b6c0096bff76bfe56,
        0xbfd36bfc16bfaf6bf9d6bf8b6bf7a6bf686bf566bf456bf336bf226bf106beff,
        0x6beee6bedd6becc6beba6bea96be986be886be776be666be556be446be346be2,
        0x36be136be026bdf26bde16bdd16bdc16bdb06bda06bd906bd806bd706bd606bd,
        0x506bd416bd316bd216bd116bd026bcf26bce36bcd36bcc46bcb46bca56bc966b,
        0xc876bc786bc686bc596bc4a6bc3c6bc2d6bc1e6bc0f6bc006bbf26bbe36bbd56,
        0xbbc66bbb86bba96bb9b6bb8d6bb7e6bb706bb626bb546bb466bb386bb2a6bb1c,
        0x6bb0f6bb016baf36bae56bad86baca6babd6baaf6baa26ba956ba876ba7a6ba6,
        0xd6ba606ba536ba466ba396ba2c6ba1f6ba126ba056b9f96b9ec6b9df6b9d36b9,
        0xc66b9ba6b9ad6b9a16b9956b9896b97c6b9706b9646b9586b94c6b9406b9346b,
        0x9286b91d6b9116b9056b8fa6b8ee6b8e36b8d76b8cc6b8c06b8b56b8aa6b89f6,
        0xb8936b8886b87d6b8726b8676b85c6b8526b8476b83c6b8316b8276b81c6b812,
        0x6b8076b7fd6b7f26b7e86b7de6b7d36b7c96b7bf6b7b56b7ab6b7a16b7976b78,
        0xd6b7836b77a6b7706b7666b75d6b7536b74a6b7406b7376b72d6b7246b71b6b7,
        0x126b7096b6ff6b6f66b6ed6b6e46b6dc6b6d36b6ca6b6c16b6b96b6b06b6a76b,
        0x69f6b6966b68e6b6866b67d6b6756b66d6b6656b65c6b6546b64c6b6446b63d6,
        0xb6356b62d6b6256b61d6b6166b60e6b6076b5ff6b5f86b5f06b5e96b5e26b5db,
        0x6b5d36b5cc6b5c56b5be6b5b76b5b06b5aa6b5a36b59c6b5956b58f6b5886b58,
        0x26b57b6b5756b56e6b5686b5626b55b6b5556b54f6b5496b5436b53d6b5376b5,
        0x316b52c6b5266b5206b51a6b5156b50f6b50a6b5046b4ff6b4fa6b4f56b4ef6b,
        0x4ea6b4e56b4e06b4db6b4d66b4d16b4cc6b4c86b4c36b4be6b4ba6b4b56b4b16,
        0xb4ac6b4a86b4a36b49f6b49b6b4976b4936b48f6b48b6b4876b4836b47f6b47b,
        0x6b4776b4746b4706b46d6b4696b4666b4626b45f6b45c6b4586b4556b4526b44,
        0xf6b44c6b4496b4466b4436b4416b43e6b43b6b4396b4366b4346b4316b42f6b4,
        0x2d6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4196b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 184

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
        checkHeight grid (reachTick 141 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 141 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 141 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 141 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 141 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 141 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 141 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 141 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 141 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 141 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 141 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 184 143872 144831 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 184 144832 144895 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 184 :=
    (Slice.join 144831
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P184
