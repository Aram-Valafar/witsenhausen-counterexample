import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bfc85bf185bdf85bc585ba485b7d85b4e85b1985add85a9b85a5285a0,
        0x4859b085956858f8858948582b857bf8574e856d985660855e485565854e2854,
        0x5d853d58534b852bf85231851a1851108507d84fe984f5584ebe84e2884d9084,
        0xcf884c6084bc884b2f84a96849fd84964848cb848338479b847028466b845d48,
        0x453d844a7844128437d842e984255841c2841308409f8400e83f7e83eef83e61,
        0x83dd483d4783cbc83c3183ba783b1e83a9683a0e83988839038387e837fa8377,
        0x8836f683675835f583575834f783479833fd83381833068328c832138319b831,
        0x23830ac8303782fc182f4d82eda82e6782df582d8482d1482ca582c3682bc882,
        0xb5b82aef82a8382a18829ae82944828dc828738280c827a58273f826da826758,
        0x2611825ae8254b824e98248882427823c78236882309822aa8224d821f082193,
        0x82137820dc820818202781fcd81f7481f1c81ec481e6c81e1581dbf81d6981d1,
        0x381cbf81c6a81c1681bc381b7081b1e81acc81a7a81a2a819d98198981939818,
        0xea8189c8184d81800817b28176581719816cd8168181636815eb815a18155781,
        0x50d814c48147b81433813eb813a38135c81315812cf8128881243811fd811b88,
        0x11738112f810eb810a7810648102180fdf80f9c80f5a80f1980ed780e9680e56,
        0x80e1580dd580d9680d5680d1780cd880c9a80c5c80c1e80be080ba380b6680b2,
        0x980aed80ab080a7480a39809fe809c2809888094d80913808d98089f80866808,
        0x2d807f4807bb807828074a80712806db806a38066c80635805fe805c88059280,
        0x55c80526804f0804bb80486804518041c803e8803b4803808034c80319802e58,
        0x02b28027f8024d8021a801e8801b6801848015280121800ef800be8008e8005d,
        0x8002c7fffc7ffcc7ff9c7ff6d7ff3d7ff0e7fedf7feb07fe817fe527fe247fdf,
        0x67fdc87fd9a7fd6c7fd3f7fd117fce47fcb77fc8a7fc5e7fc317fc057fbd97fb,
        0xad7fb817fb557fb2a7fafe7fad37faa87fa7d7fa537fa287f9fe7f9d47f9aa7f,
        0x9807f9567f92c7f9037f8da7f8b07f8877f85f7f8367f80d7f7e57f7bd7f7947,
        0xf76c7f7457f71d7f6f57f6ce7f6a77f67f7f6587f6327f60b7f5e47f5be7f597,
        0x7f5717f54b7f5257f4ff7f4da7f4b47f48f7f4697f4447f41f7f3fa7f3d57f3b,
        0x17f38c7f3687f3437f31f7f2fb7f2d77f2b37f2907f26c7f2497f2257f2027f1,
        0xdf7f1bc7f1997f1767f1537f1317f10e7f0ec7f0ca7f0a87f0867f0647f0427f,
        0x0207efff7efdd7efbc7ef9b7ef7a7ef597ef387ef177eef67eed67eeb57ee957,
        0xee747ee547ee347ee147edf47edd47edb57ed957ed767ed567ed377ed187ecf9,
        0x7ecda7ecbb7ec9c7ec7d7ec5f7ec407ec227ec037ebe57ebc77eba97eb8b7eb6,
        0xd7eb4f7eb317eb147eaf67ead97eabb7ea9e7ea817ea647ea477ea2a7ea0d7e9,
        0xf17e9d47e9b77e99b7e97e7e9627e9467e92a7e90e7e8f27e8d67e8ba7e89e7e,
        0x8837e8677e84c7e8307e8157e7fa7e7df7e7c47e7a97e78e7e7737e7587e73d7,
        0xe7237e7087e6ee7e6d37e6b97e69f7e6857e66b7e6517e6377e61d7e6037e5ea,
        0x7e5d07e5b67e59d7e5847e56a7e5517e5387e51f7e5067e4ed7e4d47e4bb7e4a,
        0x27e48a7e4717e4597e4407e4287e40f7e3f77e3df7e3c77e3af7e3977e37f7e3,
        0x677e34f7e3387e3207e3097e2f17e2da7e2c27e2ab7e2947e27d7e2657e24e7e,
        0x2377e2217e20a7e1f37e1dc7e1c67e1af7e1997e1827e16c7e1557e13f7e1297,
        0xe1137e0fd7e0e77e0d17e0bb7e0a57e08f7e0797e0647e04e7e0397e0237e00e,
        0x7dff97dfe37dfce7dfb97dfa47df8f7df7a7df657df507df3b7df267df127def,
        0xd7dee87ded47debf7deab7de977de827de6e7de5a7de467de327de1e7de0a7dd,
        0xf67dde27ddce7ddbb7dda77dd937dd807dd6c7dd597dd457dd327dd1f7dd0b7d,
        0xcf87dce57dcd27dcbf7dcac7dc997dc867dc737dc617dc4e7dc3b7dc297dc167,
        0xdc047dbf17dbdf7dbcc7dbba7dba87db967db847db727db607db4e7db3c7db2a,
        0x7db187db067daf47dae37dad17dabf7daae7da9c7da8b7da7a7da687da577da4,
        0x67da357da247da127da017d9f07d9df7d9cf7d9be7d9ad7d99c7d98b7d97b7d9,
        0x6a7d95a7d9497d9397d9287d9187d9087d8f77d8e77d8d77d8c77d8b77d8a77d,
        0x8977d8877d8777d8677d8577d8477d8387d8287d8187d8097d7f97d7ea7d7da7,
        0xd7cb7d7bc7d7ac7d79d7d78e7d77f7d76f7d7607d7517d7427d7337d7247d716,
        0x7d7077d6f87d6e97d6db7d6cc7d6bd7d6af7d6a07d6927d6837d6757d6677d65,
        0x87d64a7d63c7d62e7d6207d6117d6037d5f57d5e77d5da7d5cc7d5be7d5b07d5,
        0xa27d5957d5877d5797d56c7d55e7d5517d5437d5367d5287d51b7d50e7d5017d,
        0x4f37d4e67d4d97d4cc7d4bf7d4b27d4a57d4987d48b7d47e7d4727d4657d4587,
        0xd44c7d43f7d4327d4267d4197d40d7d4007d3f47d3e87d3db7d3cf7d3c37d3b7,
        0x7d3aa7d39e7d3927d3867d37a7d36e7d3627d3577d34b7d33f7d3337d3277d31,
        0xc7d3107d3057d2f97d2ed7d2e27d2d77d2cb7d2c07d2b47d2a97d29e7d2937d2,
        0x887d27c7d2717d2667d25b7d2507d2457d23a7d2307d2257d21a7d20f7d2057d,
        0x1fa7d1ef7d1e57d1da7d1d07d1c57d1bb7d1b07d1a67d19c7d1917d1877d17d7,
        0xd1737d1697d15e7d1547d14a7d1407d1367d12c7d1237d1197d10f7d1057d0fb,
        0x7d0f27d0e87d0df7d0d57d0cb7d0c27d0b87d0af7d0a67d09c7d0937d08a7d08,
        0x07d0777d06e7d0657d05c7d0537d04a7d0417d0387d02f7d0267d01d7d0147d0,
        0x0c7d0037cffa7cff27cfe97cfe07cfd87cfcf7cfc77cfbe7cfb67cfae7cfa57c,
        0xf9d7cf957cf8d7cf847cf7c7cf747cf6c7cf647cf5c7cf547cf4c7cf447cf3c7,
        0xcf357cf2d7cf257cf1d7cf167cf0e7cf077ceff7cef77cef07cee97cee17ceda,
        0x7ced27cecb7cec47cebd7ceb57ceae7cea77cea07ce997ce927ce8b7ce847ce7,
        0xd7ce767ce6f7ce697ce627ce5b7ce547ce4e7ce477ce417ce3a7ce347ce2d7ce,
        0x277ce207ce1a7ce147ce0d7ce077ce017cdfb7cdf47cdee7cde87cde27cddc7c,
        0xdd67cdd07cdca7cdc57cdbf7cdb97cdb37cdae7cda87cda27cd9d7cd977cd927,
        0xcd8c7cd877cd817cd7c7cd767cd717cd6c7cd677cd617cd5c7cd577cd527cd4d,
        0x7cd487cd437cd3e7cd397cd347cd2f7cd2b7cd267cd217cd1d7cd187cd137cd0,
        0xf7cd0a7cd067cd017ccfd7ccf87ccf47ccf07cceb7cce77cce37ccdf7ccdb7cc,
        0xd77ccd37cccf7cccb7ccc77ccc37ccbf7ccbb7ccb77ccb37ccb07ccac7cca87c,
        0xca57cca17cc9e7cc9a7cc977cc937cc907cc8d7cc897cc867cc837cc807cc7c7,
        0xcc797cc767cc737cc707cc6d7cc6a7cc677cc657cc627cc5f7cc5c7cc5a7cc57,
        0x7cc547cc527cc4f7cc4d7cc4a7cc487cc467cc437cc417cc3f7cc3c7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc277cc257cc237cc217cc,
        0x207cc1e7cc1d7cc1b7cc1a7cc187cc177cc157cc147cc137cc127cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bfe85bf785be885bd285bb585b9185b6585b3385afb85abc85a7685a2b859d,
        0xa8598385927858c685860857f585786857138569c85622855a4855238549f854,
        0x19853908530585278851e985158850c68503384f9e84f0984e7384ddc84d4484,
        0xcac84c1384b7b84ae284a49849b0849178487e847e68474e846b68461f845888,
        0x44f28445c843c7843328429e8420b84179840e78405683fc683f3683ea883e1a,
        0x83d8d83d0183c7683bec83b6283ad983a52839cb83945838c08383c837b98373,
        0x6836b583634835b583536834b88343b833bf83343832c98324f831d68315f830,
        0xe78307182ffc82f8782f1382ea082e2e82dbd82d4c82cdc82c6d82bff82b9182,
        0xb2582ab982a4d829e38297982910828a782840827d8827728270d826a8826438,
        0x25e08257d8251a824b982457823f78239782338822d98227b8221e821c182165,
        0x82109820ae8205481ffa81fa181f4881eef81e9881e4081dea81d9481d3e81ce,
        0x981c9481c4081bed81b9a81b4781af581aa381a5281a01819b18196181912818,
        0xc38187481826817d98178c8173f816f3816a78165c81611815c68157c8153281,
        0x4e9814a0814578140f813c78138081338812f2812ab8126581220811db811968,
        0x11518110d810c981086810438100080fbd80f7b80f3980ef880eb780e7680e35,
        0x80df580db580d7680d3780cf880cb980c7b80c3d80bff80bc180b8480b4780b0,
        0xb80ace80a9280a5780a1b809e0809a58096a80930808f6808bc8088280849808,
        0x10807d78079f807668072e806f6806bf80688806508061a805e3805ad8057780,
        0x5418050b804d6804a08046b8043780402803ce8039a8036680332802ff802cc8,
        0x0299802668023380201801cf8019d8016b8013980108800d7800a68007580045,
        0x800147ffe47ffb47ff847ff557ff257fef67fec77fe987fe6a7fe3b7fe0d7fdd,
        0xf7fdb17fd837fd557fd287fcfb7fcce7fca17fc747fc477fc1b7fbef7fbc37fb,
        0x977fb6b7fb3f7fb147fae97fabe7fa937fa687fa3d7fa137f9e97f9bf7f9957f,
        0x96b7f9417f9187f8ee7f8c57f89c7f8737f84a7f8227f7f97f7d17f7a87f7807,
        0xf7587f7317f7097f6e27f6ba7f6937f66c7f6457f61e7f5f77f5d17f5aa7f584,
        0x7f55e7f5387f5127f4ec7f4c77f4a17f47c7f4577f4327f40d7f3e87f3c37f39,
        0xe7f37a7f3557f3317f30d7f2e97f2c57f2a17f27e7f25a7f2377f2137f1f07f1,
        0xcd7f1aa7f1877f1657f1427f1207f0fd7f0db7f0b97f0977f0757f0537f0317f,
        0x0107efee7efcd7efab7ef8a7ef697ef487ef277ef077eee67eec57eea57ee857,
        0xee647ee447ee247ee047ede47edc57eda57ed857ed667ed477ed277ed087ece9,
        0x7ecca7ecab7ec8d7ec6e7ec4f7ec317ec127ebf47ebd67ebb87eb9a7eb7c7eb5,
        0xe7eb407eb237eb057eae87eaca7eaad7ea907ea737ea557ea397ea1c7e9ff7e9,
        0xe27e9c67e9a97e98d7e9707e9547e9387e91c7e9007e8e47e8c87e8ac7e8917e,
        0x8757e8597e83e7e8237e8077e7ec7e7d17e7b67e79b7e7807e7657e74b7e7307,
        0xe7167e6fb7e6e17e6c67e6ac7e6927e6787e65e7e6447e62a7e6107e5f67e5dd,
        0x7e5c37e5aa7e5907e5777e55e7e5457e52b7e5127e4f97e4e07e4c87e4af7e49,
        0x67e47d7e4657e44c7e4347e41c7e4037e3eb7e3d37e3bb7e3a37e38b7e3737e3,
        0x5b7e3447e32c7e3147e2fd7e2e57e2ce7e2b77e29f7e2887e2717e25a7e2437e,
        0x22c7e2157e1fe7e1e87e1d17e1ba7e1a47e18d7e1777e1607e14a7e1347e11e7,
        0xe1087e0f27e0dc7e0c67e0b07e09a7e0847e06f7e0597e0437e02e7e0197e003,
        0x7dfee7dfd97dfc37dfae7df997df847df6f7df5a7df457df317df1c7df077def,
        0x37dede7deca7deb57dea17de8d7de787de647de507de3c7de287de147de007dd,
        0xec7ddd87ddc47ddb17dd9d7dd897dd767dd627dd4f7dd3c7dd287dd157dd027d,
        0xcef7dcdc7dcc97dcb67dca37dc907dc7d7dc6a7dc577dc457dc327dc1f7dc0d7,
        0xdbfa7dbe87dbd67dbc37dbb17db9f7db8d7db7b7db697db577db457db337db21,
        0x7db0f7dafd7daec7dada7dac87dab77daa57da947da827da717da607da4e7da3,
        0xd7da2c7da1b7da0a7d9f97d9e87d9d77d9c67d9b57d9a57d9947d9837d9727d9,
        0x627d9517d9417d9307d9207d9107d8ff7d8ef7d8df7d8cf7d8bf7d8af7d89f7d,
        0x88f7d87f7d86f7d85f7d84f7d83f7d8307d8207d8117d8017d7f17d7e27d7d37,
        0xd7c37d7b47d7a57d7957d7867d7777d7687d7597d74a7d73b7d72c7d71d7d70e,
        0x7d6ff7d6f17d6e27d6d37d6c57d6b67d6a77d6997d68b7d67c7d66e7d65f7d65,
        0x17d6437d6357d6277d6187d60a7d5fc7d5ee7d5e07d5d37d5c57d5b77d5a97d5,
        0x9b7d58e7d5807d5737d5657d5577d54a7d53d7d52f7d5227d5157d5077d4fa7d,
        0x4ed7d4e07d4d37d4c67d4b97d4ac7d49f7d4927d4857d4787d46b7d45f7d4527,
        0xd4457d4397d42c7d4207d4137d4077d3fa7d3ee7d3e17d3d57d3c97d3bd7d3b1,
        0x7d3a47d3987d38c7d3807d3747d3687d35c7d3517d3457d3397d32d7d3227d31,
        0x67d30a7d2ff7d2f37d2e87d2dc7d2d17d2c57d2ba7d2af7d2a47d2987d28d7d2,
        0x827d2777d26c7d2617d2567d24b7d2407d2357d22a7d21f7d2157d20a7d1ff7d,
        0x1f57d1ea7d1df7d1d57d1ca7d1c07d1b57d1ab7d1a17d1967d18c7d1827d1787,
        0xd16e7d1637d1597d14f7d1457d13b7d1317d1287d11e7d1147d10a7d1007d0f7,
        0x7d0ed7d0e37d0da7d0d07d0c77d0bd7d0b47d0aa7d0a17d0987d08e7d0857d07,
        0xc7d0737d06a7d0607d0577d04e7d0457d03c7d0337d02a7d0227d0197d0107d0,
        0x077cfff7cff67cfed7cfe57cfdc7cfd47cfcb7cfc37cfba7cfb27cfaa7cfa17c,
        0xf997cf917cf897cf807cf787cf707cf687cf607cf587cf507cf487cf407cf397,
        0xcf317cf297cf217cf1a7cf127cf0a7cf037cefb7cef47ceec7cee57cedd7ced6,
        0x7cecf7cec77cec07ceb97ceb27ceab7cea47ce9c7ce957ce8e7ce877ce817ce7,
        0xa7ce737ce6c7ce657ce5e7ce587ce517ce4a7ce447ce3d7ce377ce307ce2a7ce,
        0x237ce1d7ce177ce107ce0a7ce047cdfe7cdf87cdf17cdeb7cde57cddf7cdd97c,
        0xdd37cdcd7cdc87cdc27cdbc7cdb67cdb07cdab7cda57cd9f7cd9a7cd947cd8f7,
        0xcd897cd847cd7e7cd797cd747cd6e7cd697cd647cd5f7cd5a7cd557cd507cd4a,
        0x7cd467cd417cd3c7cd377cd327cd2d7cd287cd247cd1f7cd1a7cd167cd117cd0,
        0xc7cd087cd037ccff7ccfb7ccf67ccf27ccee7cce97cce57cce17ccdd7ccd97cc,
        0xd57ccd17cccd7ccc97ccc57ccc17ccbd7ccb97ccb57ccb27ccae7ccaa7cca77c,
        0xca37cc9f7cc9c7cc987cc957cc927cc8e7cc8b7cc887cc847cc817cc7e7cc7b7,
        0xcc787cc757cc727cc6f7cc6c7cc697cc667cc637cc607cc5e7cc5b7cc587cc56,
        0x7cc537cc517cc4e7cc4c7cc497cc477cc447cc427cc407cc3e7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc277cc267cc247cc227cc217cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc187cc167cc157cc147cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 247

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
        checkHeight grid (reachTick 211 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P247
