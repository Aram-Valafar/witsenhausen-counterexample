import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079ff879fe179fbb79f8679f4279ef179e9279e2579dac79d2779c9679bf,
        0xb79b5679aa7799ee7992f798687979a796c6795ec7950e7942b793447925a791,
        0x6d7907d78f8c78e9878da378cad78bb778ac0789c9788d2787db786e4785ee78,
        0x4f978405783117821f7812e7803e77f5077e6377d7877c8e77ba677abf779da7,
        0x78f77781677736776587757c774a2773c9772f27721e7714b7707976faa76edc,
        0x76e1076d4676c7d76bb776af276a2e7696d768ad767ee7673276677765bd7650,
        0x67644f7639b762e87623676186760d77602a75f7e75ed475e2b75d8375cdd75c,
        0x3975b9575af375a52759b37591475878757dc75741756a87561075579754e375,
        0x44e753bb75329752977520775178750ea7505d74fd174f4674ebc74e3374dab7,
        0x4d2474c9e74c1974b9574b1274a8f74a0e7498d7490e7488f748117479474718,
        0x7469c74622745a87452f744b77443f743c974353742dd74269741f5741827411,
        0x07409f7402e73fbe73f4e73ee073e7273e0473d9773d2b73cc073c5573beb73b,
        0x8173b1873ab073a48739e17397a73914738af7384a737e6737827371f736bc73,
        0x65a735f97359873538734d87347873419733bb7335d73300732a373246731ea7,
        0x318f73134730d97307f7302672fcd72f7472f1c72ec472e6d72e1672dbf72d69,
        0x72d1372cbe72c6972c1572bc172b6e72b1a72ac872a7572a23729d2729807293,
        0x0728df7288f7283f727f0727a17275372704726b6726697261c725cf72582725,
        0x36724eb7249f7245472409723bf723757232b722e1722987224f72207721bf72,
        0x1777212f720e8720a17205a7201471fce71f8871f4271efd71eb871e7371e2f7,
        0x1deb71da771d6471d2071cdd71c9b71c5871c1671bd471b9371b5171b1071acf,
        0x71a8f71a4e71a0e719ce7198f7194f71910718d1718937185471816717d87179,
        0xb7175d71720716e3716a67166a7162e715f2715b67157a7153f71504714c9714,
        0x8e7145471419713df713a57136c71332712f9712c0712877124f71216711de71,
        0x1a67116e71137710ff710c8710917105a7102470fed70fb770f8170f4b70f157,
        0x0ee070eaa70e7570e4070e0c70dd770da370d6e70d3a70d0770cd370c9f70c6c,
        0x70c3970c0670bd370ba070b6e70b3c70b0a70ad870aa670a7470a4370a11709e,
        0x0709af7097e7094e7091d708ed708bd7088d7085d7082d707fd707ce7079f707,
        0x707074170712706e3706b570686706587062a705fc705ce705a1705737054670,
        0x519704ec704bf7049270465704397040d703e0703b4703887035d70331703057,
        0x02da702af70284702597022e70203701d8701ae70184701597012f70105700db,
        0x700b2700887005f700357000c6ffe36ffba6ff916ff696ff406ff186feef6fec,
        0x76fe9f6fe776fe4f6fe276fe006fdd86fdb16fd896fd626fd3b6fd146fced6fc,
        0xc76fca06fc7a6fc536fc2d6fc076fbe16fbbb6fb956fb6f6fb4a6fb246faff6f,
        0xada6fab56fa8f6fa6b6fa466fa216f9fc6f9d86f9b36f98f6f96b6f9476f9236,
        0xf8ff6f8db6f8b76f8946f8706f84d6f82a6f8066f7e36f7c06f79d6f77b6f758,
        0x6f7356f7136f6f06f6ce6f6ac6f68a6f6686f6466f6246f6026f5e16f5bf6f59,
        0xe6f57c6f55b6f53a6f5196f4f86f4d76f4b66f4966f4756f4546f4346f4146f3,
        0xf36f3d36f3b36f3936f3736f3546f3346f3146f2f56f2d56f2b66f2976f2776f,
        0x2586f2396f21a6f1fb6f1dd6f1be6f19f6f1816f1626f1446f1266f1086f0ea6,
        0xf0cc6f0ae6f0906f0726f0546f0376f0196effc6efdf6efc16efa46ef876ef6a,
        0x6ef4d6ef306ef136eef76eeda6eebd6eea16ee856ee686ee4c6ee306ee146edf,
        0x86eddc6edc06eda46ed886ed6d6ed516ed366ed1a6ecff6ece46ecc96ecad6ec,
        0x926ec776ec5d6ec426ec276ec0c6ebf26ebd76ebbd6eba26eb886eb6e6eb546e,
        0xb3a6eb206eb066eaec6ead26eab86ea9f6ea856ea6c6ea526ea396ea206ea066,
        0xe9ed6e9d46e9bb6e9a26e9896e9706e9586e93f6e9266e90e6e8f56e8dd6e8c5,
        0x6e8ac6e8946e87c6e8646e84c6e8346e81c6e8046e7ec6e7d56e7bd6e7a66e78,
        0xe6e7776e75f6e7486e7316e71a6e7036e6ec6e6d56e6be6e6a76e6906e67a6e6,
        0x636e64c6e6366e61f6e6096e5f36e5dc6e5c66e5b06e59a6e5846e56e6e5586e,
        0x5426e52d6e5176e5016e4ec6e4d66e4c16e4ab6e4966e4816e46c6e4566e4416,
        0xe42c6e4176e4036e3ee6e3d96e3c46e3b06e39b6e3866e3726e35d6e3496e335,
        0x6e3216e30c6e2f86e2e46e2d06e2bc6e2a86e2956e2816e26d6e2596e2466e23,
        0x26e21f6e20b6e1f86e1e56e1d16e1be6e1ab6e1986e1856e1726e15f6e14c6e1,
        0x3a6e1276e1146e1026e0ef6e0dc6e0ca6e0b86e0a56e0936e0816e06f6e05c6e,
        0x04a6e0386e0266e0156e0036dff16dfdf6dfce6dfbc6dfaa6df996df876df766,
        0xdf656df536df426df316df206df0f6defe6deed6dedc6decb6deba6dea96de99,
        0x6de886de786de676de576de466de366de256de156de056ddf56dde56ddd56ddc,
        0x56ddb56dda56dd956dd856dd766dd666dd566dd476dd376dd286dd186dd096dc,
        0xfa6dcea6dcdb6dccc6dcbd6dcae6dc9f6dc906dc816dc726dc636dc556dc466d,
        0xc376dc296dc1a6dc0c6dbfd6dbef6dbe16dbd26dbc46dbb66dba86db9a6db8c6,
        0xdb7e6db706db626db546db476db396db2b6db1e6db106db036daf56dae86dada,
        0x6dacd6dac06dab36daa56da986da8b6da7e6da716da646da586da4b6da3e6da3,
        0x16da256da186da0c6d9ff6d9f36d9e66d9da6d9ce6d9c16d9b56d9a96d99d6d9,
        0x916d9856d9796d96d6d9616d9566d94a6d93e6d9336d9276d91b6d9106d9046d,
        0x8f96d8ee6d8e26d8d76d8cc6d8c16d8b66d8ab6d8a06d8956d88a6d87f6d8746,
        0xd86a6d85f6d8546d84a6d83f6d8356d82a6d8206d8156d80b6d8016d7f76d7ed,
        0x6d7e26d7d86d7ce6d7c46d7bb6d7b16d7a76d79d6d7946d78a6d7806d7776d76,
        0xd6d7646d75a6d7516d7486d73e6d7356d72c6d7236d71a6d7116d7086d6ff6d6,
        0xf66d6ed6d6e56d6dc6d6d36d6cb6d6c26d6ba6d6b16d6a96d6a06d6986d6906d,
        0x6886d6806d6776d66f6d6676d65f6d6576d6506d6486d6406d6386d6316d6296,
        0xd6226d61a6d6136d60b6d6046d5fc6d5f56d5ee6d5e76d5e06d5d96d5d26d5cb,
        0x6d5c46d5bd6d5b66d5af6d5a96d5a26d59b6d5956d58e6d5886d5826d57b6d57,
        0x56d56f6d5686d5626d55c6d5566d5506d54a6d5446d53f6d5396d5336d52d6d5,
        0x286d5226d51d6d5176d5126d50c6d5076d5026d4fc6d4f76d4f26d4ed6d4e86d,
        0x4e36d4de6d4d96d4d56d4d06d4cb6d4c66d4c26d4bd6d4b96d4b46d4b06d4ac6,
        0xd4a76d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d47f6d47c6d478,
        0x6d4746d4716d46d6d46a6d4666d4636d4606d45d6d4596d4566d4536d4506d44,
        0xd6d44a6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4276d4256d4236d4216d41f6d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ffc79fed79fce79fa179f6479f1a79ec179e5b79de979d6979cde79c4879ba,
        0x879afe79a4a7998e798cb798007972f796587957c7949c793b7792ce791e2790,
        0xf47900478f1178e1d78d2778c3178b3b78a447894d788557875e786687857378,
        0x47e7838a78297781a6780b577fc677ed977dec77d0277c1977b3277a4c779687,
        0x7886777a5776c6775e97750e774357735d77287771b3770e17701176f4276e75,
        0x76daa76ce176c1976b5476a8f769cd7690c7684d76790766d47661a76561764a,
        0xa763f5763417628e761dd7612e7608075fd475f2975e7f75dd775d3075c8b75b,
        0xe775b4475aa275a0275963758c6758297578e756f47565c755c47552e7549875,
        0x40475371752e07524f751bf75131750a37501774f8b74f0174e7774def74d677,
        0x4ce174c5b74bd774b5374ad074a4e749cd7494d748ce74850747d274756746da,
        0x7465f745e57456b744f37447b744047438d74318742a37422f741bc74149740d,
        0x77406673ff673f8673f1773ea873e3b73dce73d6173cf573c8a73c2073bb673b,
        0x4d73ae473a7c73a14739ae73947738e27387d73818737b473751736ee7368b73,
        0x62a735c87356873507734a873449733ea7338c7332e732d17327473218731bc7,
        0x316173106730ac7305272ff972fa072f4872ef072e9872e4172dea72d9472d3e,
        0x72ce972c9472c3f72beb72b9772b4472af172a9e72a4c729fa729a9729587290,
        0x7728b77286772818727c97277a7272b726dd7269072642725f5725a97255c725,
        0x10724c5724797242f723e47239a7235072306722bd722747222b721e37219b72,
        0x1537210b720c47207d7203771ff171fab71f6571f2071eda71e9671e5171e0d7,
        0x1dc971d8571d4271cff71cbc71c7971c3771bf571bb371b7271b3171af071aaf,
        0x71a6e71a2e719ee719ae7196f71930718f1718b27187471835717f7717b97177,
        0xc7173f71702716c5716887164c71610715d4715987155c71521714e6714ab714,
        0x7171436713fc713c2713887134f71316712dc712a47126b71232711fa711c271,
        0x18a711527111b710e4710ac710767103f7100870fd270f9c70f6670f3070efa7,
        0x0ec570e9070e5b70e2670df170dbd70d8970d5470d2070ced70cb970c8670c52,
        0x70c1f70bec70bba70b8770b5570b2370af170abf70a8d70a5b70a2a709f9709c,
        0x870997709667093570905708d5708a5708757084570815707e6707b670787707,
        0x5870729706fb706cc7069e7066f7064170613705e5705b87058a7055d7052f70,
        0x502704d5704a87047c7044f70423703f6703ca7039e70372703477031b702f07,
        0x02c4702997026e7024370218701ee701c3701997016e701447011a700f0700c7,
        0x7009d700737004a700216fff86ffcf6ffa66ff7d6ff546ff2c6ff036fedb6feb,
        0x36fe8b6fe636fe3b6fe136fdec6fdc46fd9d6fd766fd4f6fd286fd016fcda6fc,
        0xb36fc8d6fc666fc406fc1a6fbf46fbce6fba86fb826fb5d6fb376fb126faec6f,
        0xac76faa26fa7d6fa586fa336fa0f6f9ea6f9c66f9a16f97d6f9596f9356f9116,
        0xf8ed6f8c96f8a66f8826f85f6f83b6f8186f7f56f7d26f7af6f78c6f7696f747,
        0x6f7246f7026f6df6f6bd6f69b6f6796f6576f6356f6136f5f26f5d06f5ae6f58,
        0xd6f56c6f54b6f5296f5086f4e86f4c76f4a66f4856f4656f4446f4246f4046f3,
        0xe36f3c36f3a36f3836f3636f3446f3246f3046f2e56f2c66f2a66f2876f2686f,
        0x2496f22a6f20b6f1ec6f1cd6f1af6f1906f1726f1536f1356f1176f0f96f0db6,
        0xf0bd6f09f6f0816f0636f0466f0286f00b6efed6efd06efb36ef956ef786ef5b,
        0x6ef3f6ef226ef056eee86eecc6eeaf6ee936ee766ee5a6ee3e6ee226ee066ede,
        0xa6edce6edb26ed966ed7b6ed5f6ed436ed286ed0d6ecf16ecd66ecbb6eca06ec,
        0x856ec6a6ec4f6ec346ec1a6ebff6ebe56ebca6ebb06eb956eb7b6eb616eb476e,
        0xb2d6eb136eaf96eadf6eac56eaac6ea926ea786ea5f6ea456ea2c6ea136e9fa6,
        0xe9e16e9c76e9af6e9966e97d6e9646e94b6e9336e91a6e9016e8e96e8d16e8b8,
        0x6e8a06e8886e8706e8586e8406e8286e8106e7f86e7e16e7c96e7b16e79a6e78,
        0x26e76b6e7546e73d6e7256e70e6e6f76e6e06e6c96e6b26e69c6e6856e66e6e6,
        0x586e6416e62b6e6146e5fe6e5e86e5d16e5bb6e5a56e58f6e5796e5636e54d6e,
        0x5386e5226e50c6e4f76e4e16e4cc6e4b66e4a16e48b6e4766e4616e44c6e4376,
        0xe4226e40d6e3f86e3e36e3cf6e3ba6e3a56e3916e37c6e3686e3536e33f6e32b,
        0x6e3176e3026e2ee6e2da6e2c66e2b26e29e6e28b6e2776e2636e2506e23c6e22,
        0x96e2156e2026e1ee6e1db6e1c86e1b56e1a26e18f6e17c6e1696e1566e1436e1,
        0x306e11d6e10b6e0f86e0e66e0d36e0c16e0ae6e09c6e08a6e0786e0666e0536e,
        0x0416e02f6e01d6e00c6dffa6dfe86dfd66dfc56dfb36dfa26df906df7f6df6d6,
        0xdf5c6df4b6df3a6df286df176df066def56dee46ded36dec36deb26dea16de90,
        0x6de806de6f6de5f6de4e6de3e6de2e6de1d6de0d6ddfd6dded6dddd6ddcd6ddb,
        0xd6ddad6dd9d6dd8d6dd7d6dd6e6dd5e6dd4e6dd3f6dd2f6dd206dd116dd016dc,
        0xf26dce36dcd46dcc46dcb56dca66dc976dc886dc7a6dc6b6dc5c6dc4d6dc3f6d,
        0xc306dc226dc136dc056dbf66dbe86dbda6dbcb6dbbd6dbaf6dba16db936db856,
        0xdb776db696db5b6db4d6db406db326db246db176db096dafc6daee6dae16dad4,
        0x6dac66dab96daac6da9f6da926da856da786da6b6da5e6da516da446da386da2,
        0xb6da1e6da126da056d9f96d9ed6d9e06d9d46d9c86d9bb6d9af6d9a36d9976d9,
        0x8b6d97f6d9736d9676d95b6d9506d9446d9386d92d6d9216d9166d90a6d8ff6d,
        0x8f36d8e86d8dd6d8d26d8c66d8bb6d8b06d8a56d89a6d88f6d8856d87a6d86f6,
        0xd8646d85a6d84f6d8446d83a6d82f6d8256d81b6d8106d8066d7fc6d7f26d7e8,
        0x6d7dd6d7d36d7c96d7c06d7b66d7ac6d7a26d7986d78f6d7856d77b6d7726d76,
        0x86d75f6d7566d74c6d7436d73a6d7316d7286d71e6d7156d70c6d7046d6fb6d6,
        0xf26d6e96d6e06d6d86d6cf6d6c66d6be6d6b56d6ad6d6a56d69c6d6946d68c6d,
        0x6846d67b6d6736d66b6d6636d65b6d6546d64c6d6446d63c6d6356d62d6d6256,
        0xd61e6d6166d60f6d6076d6006d5f96d5f26d5ea6d5e36d5dc6d5d56d5ce6d5c7,
        0x6d5c06d5ba6d5b36d5ac6d5a56d59f6d5986d5926d58b6d5856d57e6d5786d57,
        0x26d56c6d5656d55f6d5596d5536d54d6d5476d5416d53c6d5366d5306d52a6d5,
        0x256d51f6d51a6d5146d50f6d50a6d5046d4ff6d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d26d4cd6d4c96d4c46d4c06d4bb6d4b76d4b26d4ae6d4a96,
        0xd4a56d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47d6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4616d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 200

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
        checkHeight grid (reachTick 149 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 200 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 200 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 200 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 200 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 200 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P200
