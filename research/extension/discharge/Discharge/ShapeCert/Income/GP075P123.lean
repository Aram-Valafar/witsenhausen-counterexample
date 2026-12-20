import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P123

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000066bff66bfc66bf766bf066be866bdd66bd166bc266bb266ba066b8b66b7,
        0x666b5e66b4466b2966b0b66aec66acc66aa966a8566a5f66a3766a0e669e3669,
        0xb6669886695866926668f3668bf668896685166818667de667a2667646672666,
        0x6e6666a4666626661e665d9665926654b66502664b86646d66421663d3663856,
        0x6336662e56629466242661ee6619a66145660ef660986604065fe865f8f65f35,
        0x65eda65e7f65e2265dc565d6865d0a65cab65c4c65bec65b8b65b2a65ac865a6,
        0x665a04659a16593d658d96587565810657ab65745656df6567965612655ab655,
        0x44654dd654756540d653a56533c652d36526b65201651986512f650c56505b64,
        0xff164f8764f1d64eb364e4864dde64d7364d0964c9e64c3364bc864b5e64af36,
        0x4a8864a1d649b264947648dc64871648076479c64731646c66465c645f164586,
        0x6451c644b264447643dd64373643096429f64235641cb64161640f86408e6402,
        0x563fbc63f5363eea63e8163e1863db063d4763cdf63c7763c0f63ba763b4063a,
        0xd863a7163a0a639a36393c638d56386f63809637a36373d636d7636716360c63,
        0x5a763542634dd6347963414633b06334c632e86328563221631be6315b630f96,
        0x30966303462fd262f7062f0e62eac62e4b62dea62d8962d2862cc862c6862c08,
        0x62ba862b4862ae962a8a62a2b629cc6296d6290f628b162853627f6627986273,
        0xb626de6268162624625c86256c62510624b462459623fe623a362348622ed622,
        0x9362238621de621856212b620d2620796202061fc761f6f61f1661ebe61e6761,
        0xe0f61db861d6061d0961cb361c5c61c0661bb061b5a61b0461aaf61a5961a046,
        0x19af6195b61906618b26185e6180a617b76176361710616bd6166a61618615c5,
        0x6157361521614cf6147e6142c613db6138a61339612e96129961248611f8611a,
        0x9611596110a610ba6106b6101d60fce60f8060f3160ee360e9660e4860dfb60d,
        0xad60d6060d1360cc760c7a60c2e60be260b9660b4a60aff60ab360a6860a1d60,
        0x9d2609886093d608f3608a96085f60815607cc6078260739606f0606a76065f6,
        0x0616605ce605866053e604f6604ae6046760420603d9603926034b60305602be,
        0x6027860232601ec601a6601616011b600d6600916004c600085ffc35ff7f5ff3,
        0xb5fef75feb35fe6f5fe2c5fde85fda55fd625fd1f5fcdc5fc9a5fc575fc155fb,
        0xd35fb915fb4f5fb0e5facc5fa8b5fa4a5fa095f9c85f9875f9475f9065f8c65f,
        0x8865f8465f8065f7c75f7875f7485f7095f6ca5f68b5f64c5f60e5f5cf5f5915,
        0xf5535f5155f4d75f4995f45c5f41f5f3e15f3a45f3675f32a5f2ee5f2b15f275,
        0x5f2395f1fd5f1c15f1855f1495f10e5f0d25f0975f05c5f0215efe65efab5ef7,
        0x15ef365eefc5eec25ee885ee4e5ee145eddb5eda15ed685ed2f5ecf65ecbd5ec,
        0x845ec4b5ec135ebda5eba25eb6a5eb325eafa5eac25ea8b5ea535ea1c5e9e45e,
        0x9ad5e9765e93f5e9095e8d25e89c5e8655e82f5e7f95e7c35e78d5e7585e7225,
        0xe6ec5e6b75e6825e64d5e6185e5e35e5ae5e57a5e5455e5115e4dd5e4a85e474,
        0x5e4415e40d5e3d95e3a65e3725e33f5e30c5e2d95e2a65e2735e2405e20e5e1d,
        0xb5e1a95e1775e1455e1135e0e15e0af5e07d5e04c5e01b5dfe95dfb85df875df,
        0x565df255def55dec45de935de635de335de035ddd35dda35dd735dd435dd135d,
        0xce45dcb55dc855dc565dc275dbf85dbc95db9b5db6c5db3d5db0f5dae15dab35,
        0xda845da565da295d9fb5d9cd5d9a05d9725d9455d9185d8eb5d8be5d8915d864,
        0x5d8375d80b5d7de5d7b25d7855d7595d72d5d7015d6d55d6aa5d67e5d6525d62,
        0x75d5fc5d5d05d5a55d57a5d54f5d5245d4fa5d4cf5d4a45d47a5d4505d4255d3,
        0xfb5d3d15d3a75d37d5d3545d32a5d3005d2d75d2ae5d2845d25b5d2325d2095d,
        0x1e05d1b85d18f5d1665d13e5d1165d0ed5d0c55d09d5d0755d04d5d0255cffe5,
        0xcfd65cfaf5cf875cf605cf395cf125ceeb5cec45ce9d5ce765ce4f5ce295ce02,
        0x5cddc5cdb65cd905cd6a5cd445cd1e5ccf85ccd25ccad5cc875cc625cc3c5cc1,
        0x75cbf25cbcd5cba85cb835cb5e5cb395cb155caf05cacc5caa85ca835ca5f5ca,
        0x3b5ca175c9f35c9d05c9ac5c9885c9655c9415c91e5c8fb5c8d85c8b45c8925c,
        0x86f5c84c5c8295c8065c7e45c7c15c79f5c77d5c75b5c7395c7175c6f55c6d35,
        0xc6b15c68f5c66e5c64c5c62b5c60a5c5e95c5c75c5a65c5855c5655c5445c523,
        0x5c5025c4e25c4c15c4a15c4815c4615c4415c4215c4015c3e15c3c15c3a15c38,
        0x25c3625c3435c3245c3045c2e55c2c65c2a75c2885c26a5c24b5c22c5c20e5c1,
        0xef5c1d15c1b25c1945c1765c1585c13a5c11c5c0fe5c0e15c0c35c0a65c0885c,
        0x06b5c04d5c0305c0135bff65bfd95bfbc5bf9f5bf835bf665bf4a5bf2d5bf115,
        0xbef45bed85bebc5bea05be845be685be4c5be315be155bdfa5bdde5bdc35bda7,
        0x5bd8c5bd715bd565bd3b5bd205bd055bceb5bcd05bcb55bc9b5bc805bc665bc4,
        0xc5bc325bc185bbfe5bbe45bbca5bbb05bb965bb7d5bb635bb4a5bb315bb175ba,
        0xfe5bae55bacc5bab35ba9a5ba815ba695ba505ba385ba1f5ba075b9ee5b9d65b,
        0x9be5b9a65b98e5b9765b95e5b9475b92f5b9185b9005b8e95b8d15b8ba5b8a35,
        0xb88c5b8755b85e5b8475b8305b81a5b8035b7ec5b7d65b7c05b7a95b7935b77d,
        0x5b7675b7515b73b5b7255b7105b6fa5b6e55b6cf5b6ba5b6a45b68f5b67a5b66,
        0x55b6505b63b5b6265b6115b5fd5b5e85b5d45b5bf5b5ab5b5975b5825b56e5b5,
        0x5a5b5465b5325b51f5b50b5b4f75b4e45b4d05b4bd5b4aa5b4965b4835b4705b,
        0x45d5b44a5b4375b4255b4125b3ff5b3ed5b3da5b3c85b3b65b3a45b3925b37f5,
        0xb36e5b35c5b34a5b3385b3275b3155b3045b2f25b2e15b2d05b2bf5b2ad5b29d,
        0x5b28c5b27b5b26a5b2595b2495b2385b2285b2185b2075b1f75b1e75b1d75b1c,
        0x75b1b75b1a85b1985b1885b1795b1695b15a5b14b5b13c5b12c5b11d5b10e5b1,
        0x005b0f15b0e25b0d35b0c55b0b65b0a85b09a5b08c5b07d5b06f5b0615b0545b,
        0x0465b0385b02a5b01d5b00f5b0025aff55afe85afda5afcd5afc05afb35afa75,
        0xaf9a5af8d5af815af745af685af5c5af4f5af435af375af2b5af1f5af135af08,
        0x5aefc5aef15aee55aeda5aece5aec35aeb85aead5aea25ae975ae8c5ae825ae7,
        0x75ae6c5ae625ae585ae4d5ae435ae395ae2f5ae255ae1b5ae115ae085adfe5ad,
        0xf55adeb5ade25add85adcf5adc65adbd5adb45adab5ada35ad9a5ad915ad895a,
        0xd815ad785ad705ad685ad605ad585ad505ad485ad415ad395ad315ad2a5ad235,
        0xad1b5ad145ad0d5ad065acff5acf85acf25aceb5ace55acde5acd85acd15accb,
        0x5acc55acbf5acb95acb35acae5aca85aca25ac9d5ac985ac925ac8d5ac885ac8,
        0x35ac7e5ac795ac755ac705ac6b5ac675ac625ac5e5ac5a5ac565ac525ac4e5ac,
        0x4a5ac475ac435ac3f5ac3c5ac395ac355ac325ac2f5ac2c5ac295ac275ac245a,
        0xc215ac1f5ac1c5ac1a5ac185ac165ac145ac125ac105ac0e5ac0d5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x66c0066bfe66bfa66bf466bec66be266bd766bc966bba66ba966b9566b8066b6,
        0xa66b5166b3666b1a66afc66adc66aba66a9766a7266a4b66a22669f8669cc669,
        0x9f669706693f6690d668d9668a46686d66834667fb667c066783667456670666,
        0x6c56668366640665fb665b56656e66526664dd6649266447663fa663ac6635d6,
        0x630d662bd6626b66218661c46616f6611a660c36606c6601465fbb65f6265f07,
        0x65eac65e5065df465d9765d3965cda65c7b65c1b65bbb65b5a65af965a9765a3,
        0x5659d26596f6590b658a765842657dd6577865712656ac65646655df65578655,
        0x10654a965441653d965370653086529f65236651cd65163650fa650906502664,
        0xfbc64f5264ee864e7d64e1364da864d3e64cd364c6864bfe64b9364b2864abd6,
        0x4a52649e76497d64912648a76483c647d164766646fc6469164626645bc64551,
        0x644e76447c64412643a86433e642d46426a64200641966412c640c36405963ff,
        0x063f8763f1e63eb563e4c63de463d7b63d1363cab63c4363bdb63b7363b0c63a,
        0xa463a3d639d66396f63909638a26383c637d6637706370a636a46363f635d963,
        0x57463510634ab63446633e26337e6331a632b763253631f06318d6312a630c76,
        0x30656300362fa162f3f62edd62e7c62e1a62db962d5962cf862c9862c3862bd8,
        0x62b7862b1862ab962a5a629fb6299d6293e628e06288262824627c7627696270,
        0xc626af62653625f66259a6253e624e2624866242b623d0623756231a622c0622,
        0x656220b621b262158620fe620a56204c61ff361f9b61f4361eea61e9261e3b61,
        0xde361d8c61d3561cde61c8761c3161bdb61b8561b2f61ad961a8461a2f619da6,
        0x198561930618dc6188861834617e06178d6173a616e66169461641615ee6159c,
        0x6154a614f8614a66145561404613b36136261311612c16127061220611d06118,
        0x161131610e2610936104460ff560fa760f5960f0a60ebd60e6f60e2160dd460d,
        0x8760d3a60ced60ca060c5460c0860bbc60b7060b2460ad960a8e60a42609f860,
        0x9ad6096260918608ce608846083a607f0607a76075e60715606cc606836063a6,
        0x05f2605aa605626051a604d26048b60443603fc603b56036e60328602e16029b,
        0x602556020f601c9601846013e600f9600b46006f6002a5ffe55ffa15ff5d5ff1,
        0x95fed55fe915fe4d5fe0a5fdc75fd835fd405fcfe5fcbb5fc785fc365fbf45fb,
        0xb25fb705fb2e5faed5faab5fa6a5fa295f9e85f9a85f9675f9265f8e65f8a65f,
        0x8665f8265f7e75f7a75f7685f7285f6e95f6aa5f66c5f62d5f5ee5f5b05f5725,
        0xf5345f4f65f4b85f47b5f43d5f4005f3c35f3865f3495f30c5f2cf5f2935f257,
        0x5f21b5f1df5f1a35f1675f12b5f0f05f0b55f0795f03e5f0035efc95ef8e5ef5,
        0x35ef195eedf5eea55ee6b5ee315edf75edbe5ed845ed4b5ed125ecd95eca05ec,
        0x675ec2f5ebf65ebbe5eb865eb4e5eb165eade5eaa65ea6f5ea375ea005e9c95e,
        0x9925e95b5e9245e8ed5e8b75e8805e84a5e8145e7de5e7a85e7725e73d5e7075,
        0xe6d25e69c5e6675e6325e5fd5e5c95e5945e55f5e52b5e4f75e4c35e48e5e45b,
        0x5e4275e3f35e3bf5e38c5e3595e3255e2f25e2bf5e28c5e25a5e2275e1f55e1c,
        0x25e1905e15e5e12c5e0fa5e0c85e0965e0655e0335e0025dfd15dfa05df6f5df,
        0x3e5df0d5dedc5deac5de7b5de4b5de1b5ddeb5ddbb5dd8b5dd5b5dd2b5dcfc5d,
        0xccc5dc9d5dc6e5dc3f5dc105dbe15dbb25db835db555db265daf85daca5da9b5,
        0xda6d5da405da125d9e45d9b65d9895d95c5d92e5d9015d8d45d8a75d87a5d84d,
        0x5d8215d7f45d7c85d79c5d76f5d7435d7175d6eb5d6bf5d6945d6685d63d5d61,
        0x15d5e65d5bb5d5905d5655d53a5d50f5d4e45d4ba5d48f5d4655d43a5d4105d3,
        0xe65d3bc5d3925d3695d33f5d3155d2ec5d2c25d2995d2705d2475d21e5d1f55d,
        0x1cc5d1a35d17b5d1525d12a5d1015d0d95d0b15d0895d0615d0395d0125cfea5,
        0xcfc25cf9b5cf745cf4c5cf255cefe5ced75ceb05ce895ce635ce3c5ce165cdef,
        0x5cdc95cda35cd7d5cd575cd315cd0b5cce55ccbf5cc9a5cc745cc4f5cc2a5cc0,
        0x45cbdf5cbba5cb955cb715cb4c5cb275cb035cade5caba5ca955ca715ca4d5ca,
        0x295ca055c9e15c9be5c99a5c9765c9535c9305c90c5c8e95c8c65c8a35c8805c,
        0x85d5c83a5c8185c7f55c7d35c7b05c78e5c76c5c74a5c7285c7065c6e45c6c25,
        0xc6a05c67f5c65d5c63c5c61a5c5f95c5d85c5b75c5965c5755c5545c5335c513,
        0x5c4f25c4d25c4b15c4915c4715c4515c4315c4115c3f15c3d15c3b15c3925c37,
        0x25c3535c3335c3145c2f55c2d65c2b75c2985c2795c25a5c23c5c21d5c1fe5c1,
        0xe05c1c25c1a35c1855c1675c1495c12b5c10d5c0f05c0d25c0b45c0975c0795c,
        0x05c5c03f5c0225c0055bfe85bfcb5bfae5bf915bf745bf585bf3b5bf1f5bf035,
        0xbee65beca5beae5be925be765be5a5be3f5be235be075bdec5bdd05bdb55bd9a,
        0x5bd7f5bd635bd485bd2e5bd135bcf85bcdd5bcc35bca85bc8e5bc735bc595bc3,
        0xf5bc255bc0b5bbf15bbd75bbbd5bba35bb8a5bb705bb575bb3d5bb245bb0b5ba,
        0xf25bad95bac05baa75ba8e5ba755ba5c5ba445ba2b5ba135b9fb5b9e25b9ca5b,
        0x9b25b99a5b9825b96a5b9535b93b5b9235b90c5b8f45b8dd5b8c65b8ae5b8975,
        0xb8805b8695b8525b83c5b8255b80e5b7f85b7e15b7cb5b7b55b79e5b7885b772,
        0x5b75c5b7465b7305b71b5b7055b6ef5b6da5b6c45b6af5b69a5b6855b66f5b65,
        0xa5b6455b6315b61c5b6075b5f25b5de5b5c95b5b55b5a15b58c5b5785b5645b5,
        0x505b53c5b5285b5155b5015b4ed5b4da5b4c75b4b35b4a05b48d5b47a5b4675b,
        0x4545b4415b42e5b41b5b4095b3f65b3e45b3d15b3bf5b3ad5b39b5b3895b3775,
        0xb3655b3535b3415b32f5b31e5b30c5b2fb5b2ea5b2d85b2c75b2b65b2a55b294,
        0x5b2835b2725b2625b2515b2415b2305b2205b20f5b1ff5b1ef5b1df5b1cf5b1b,
        0xf5b1af5b1a05b1905b1815b1715b1625b1525b1435b1345b1255b1165b1075b0,
        0xf85b0e95b0db5b0cc5b0be5b0af5b0a15b0935b0855b0765b0685b05b5b04d5b,
        0x03f5b0315b0245b0165b0095affb5afee5afe15afd45afc75afba5afad5afa05,
        0xaf945af875af7a5af6e5af625af555af495af3d5af315af255af195af0e5af02,
        0x5aef65aeeb5aedf5aed45aec95aebe5aeb25aea75ae9d5ae925ae875ae7c5ae7,
        0x25ae675ae5d5ae525ae485ae3e5ae345ae2a5ae205ae165ae0c5ae035adf95ad,
        0xf05ade65addd5add45adcb5adc25adb95adb05ada75ad9e5ad965ad8d5ad855a,
        0xd7c5ad745ad6c5ad645ad5c5ad545ad4c5ad445ad3d5ad355ad2e5ad265ad1f5,
        0xad185ad115ad0a5ad035acfc5acf55acee5ace85ace15acdb5acd55acce5acc8,
        0x5acc25acbc5acb65acb05acab5aca55aca05ac9a5ac955ac905ac8b5ac855ac8,
        0x15ac7c5ac775ac725ac6e5ac695ac655ac605ac5c5ac585ac545ac505ac4c5ac,
        0x485ac455ac415ac3e5ac3a5ac375ac345ac315ac2e5ac2b5ac285ac255ac235a,
        0xc205ac1e5ac1b5ac195ac175ac155ac135ac115ac0f5ac0d5ac0c5ac0a5ac095,
        0xac085ac075ac055ac045ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 123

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
        checkHeight grid (reachTick 75 123) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 123 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 123 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 123 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P123
