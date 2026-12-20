import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P127

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000067bff67bfb67bf467bea67bde67bd067bbe67bab67b9467b7b67b5f67b4,
        0x167b2167afd67ad867ab067a8567a5867a29679f7679c46798e679556791b678,
        0xde6789f6785f6781c677d76779067747676fd676b06766267612675c06756c67,
        0x517674c1674686740e673b367356672f86729967238671d6671726710d670a76,
        0x704066fd866f6f66f0566e9a66e2d66dc066d5266ce366c7366c0366b9166b1f,
        0x66aad66a39669c566950668db66865667ee6677766700666886660f665966651,
        0xd664a366429663af66334662b96623e661c366147660cb6604f65fd265f5665e,
        0xd965e5d65de065d6365ce665c6965beb65b6e65af165a74659f665979658fc65,
        0x87e6580165784657076568a6560d6559065513654976541a6539e65321652a56,
        0x5229651ad65132650b66503b64fc064f4564eca64e4f64dd564d5b64ce164c67,
        0x64bed64b7464afb64a8264a096499164918648a164829647b16473a646c36464,
        0xd645d664560644ea64474643ff6438a64315642a16422c641b864145640d1640,
        0x5e63feb63f7963f0763e9563e2363db263d4063cd063c5f63bef63b7f63b0f63,
        0xaa063a31639c263954638e5638786380a6379d63730636c363657635eb6357f6,
        0x3513634a86343d633d363368632fe632956322b631c263159630f16308863020,
        0x62fb962f5162eea62e8362e1d62db762d5162ceb62c8662c2162bbc62b5762af,
        0x362a8f62a2b629c86296562902628a06283d627db6277a62718626b762656625,
        0xf66259562535624d66247662417623b862359622fb6229d6223f621e16218462,
        0x127620ca6206d6201161fb561f5961efe61ea261e4761ded61d9261d3861cde6,
        0x1c8461c2b61bd261b7961b2061ac761a6f61a17619bf6196861911618ba61863,
        0x6180c617b6617606170a616b46165f6160a615b5615606150c614b8614646141,
        0x0613bd6136961316612c4612716121f611cd6117b61129610d7610866103560f,
        0xe460f9460f4360ef360ea360e5460e0460db560d6660d1760cc860c7a60c2c60,
        0xbde60b9060b4260af560aa860a5b60a0e609c16097560929608dd60891608456,
        0x07fa607af6076460719606cf606846063a605f0605a66055d60513604ca60481,
        0x60438603ef603a76035f60317602cf602876023f601f8601b16016a60123600d,
        0xd60096600506000a5ffc45ff7e5ff395fef35feae5fe695fe245fde05fd9b5fd,
        0x575fd135fccf5fc8b5fc475fc045fbc15fb7e5fb3b5faf85fab55fa735fa315f,
        0x9ef5f9ad5f96b5f9295f8e85f8a75f8665f8255f7e45f7a35f7635f7225f6e25,
        0xf6a25f6635f6235f5e35f5a45f5655f5265f4e75f4a85f46a5f42b5f3ed5f3af,
        0x5f3715f3335f2f65f2b85f27b5f23d5f2005f1c45f1875f14a5f10e5f0d15f09,
        0x55f0595f01d5efe25efa65ef6b5ef305eef45eeb95ee7f5ee445ee095edcf5ed,
        0x955ed5a5ed205ece75ecad5ec735ec3a5ec015ebc75eb8e5eb565eb1d5eae45e,
        0xaac5ea735ea3b5ea035e9cb5e9935e95c5e9245e8ed5e8b65e87f5e8485e8115,
        0xe7da5e7a35e76d5e7375e7005e6ca5e6945e65f5e6295e5f35e5be5e5895e553,
        0x5e51e5e4e95e4b55e4805e44b5e4175e3e35e3ae5e37a5e3475e3135e2df5e2a,
        0xb5e2785e2455e2125e1df5e1ac5e1795e1465e1135e0e15e0af5e07c5e04a5e0,
        0x185dfe75dfb55df835df525df205deef5debe5de8d5de5c5de2b5ddfa5ddca5d,
        0xd995dd695dd395dd095dcd95dca95dc795dc495dc1a5dbea5dbbb5db8c5db5d5,
        0xdb2e5daff5dad05daa25da735da455da165d9e85d9ba5d98c5d95e5d9315d903,
        0x5d8d55d8a85d87b5d84d5d8205d7f35d7c65d79a5d76d5d7405d7145d6e85d6b,
        0xb5d68f5d6635d6375d60b5d5e05d5b45d5895d55d5d5325d5075d4dc5d4b15d4,
        0x865d45b5d4305d4065d3db5d3b15d3875d35c5d3325d3085d2de5d2b55d28b5d,
        0x2625d2385d20f5d1e55d1bc5d1935d16a5d1415d1195d0f05d0c85d09f5d0775,
        0xd04e5d0265cffe5cfd65cfae5cf875cf5f5cf375cf105cee95cec15ce9a5ce73,
        0x5ce4c5ce255cdfe5cdd85cdb15cd8b5cd645cd3e5cd185ccf25cccc5cca65cc8,
        0x05cc5a5cc345cc0f5cbe95cbc45cb9f5cb7a5cb555cb305cb0b5cae65cac15ca,
        0x9d5ca785ca545ca2f5ca0b5c9e75c9c35c99f5c97b5c9575c9345c9105c8ed5c,
        0x8c95c8a65c8835c85f5c83c5c8195c7f75c7d45c7b15c78e5c76c5c74a5c7275,
        0xc7055c6e35c6c15c69f5c67d5c65b5c63a5c6185c5f65c5d55c5b45c5925c571,
        0x5c5505c52f5c50e5c4ed5c4cd5c4ac5c48c5c46b5c44b5c42a5c40a5c3ea5c3c,
        0xa5c3aa5c38a5c36b5c34b5c32b5c30c5c2ed5c2cd5c2ae5c28f5c2705c2515c2,
        0x325c2135c1f45c1d65c1b75c1995c17a5c15c5c13e5c1205c1025c0e45c0c65c,
        0x0a85c08b5c06d5c04f5c0325c0155bff75bfda5bfbd5bfa05bf835bf665bf4a5,
        0xbf2d5bf105bef45bed75bebb5be9f5be835be675be4b5be2f5be135bdf75bddc,
        0x5bdc05bda45bd895bd6e5bd535bd375bd1c5bd015bce65bccc5bcb15bc965bc7,
        0xc5bc615bc475bc2c5bc125bbf85bbde5bbc45bbaa5bb905bb765bb5d5bb435bb,
        0x2a5bb105baf75bade5bac55baab5ba925ba7a5ba615ba485ba2f5ba175b9fe5b,
        0x9e65b9cd5b9b55b99d5b9855b96d5b9555b93d5b9255b90e5b8f65b8de5b8c75,
        0xb8b05b8985b8815b86a5b8535b83c5b8255b80e5b7f85b7e15b7cb5b7b45b79e,
        0x5b7875b7715b75b5b7455b72f5b7195b7035b6ee5b6d85b6c25b6ad5b6985b68,
        0x25b66d5b6585b6435b62e5b6195b6045b5ef5b5db5b5c65b5b15b59d5b5895b5,
        0x745b5605b54c5b5385b5245b5105b4fd5b4e95b4d55b4c25b4ae5b49b5b4885b,
        0x4745b4615b44e5b43b5b4285b4165b4035b3f05b3de5b3cb5b3b95b3a65b3945,
        0xb3825b3705b35e5b34c5b33a5b3295b3175b3055b2f45b2e25b2d15b2c05b2af,
        0x5b29e5b28d5b27c5b26b5b25a5b2495b2395b2285b2185b2085b1f75b1e75b1d,
        0x75b1c75b1b75b1a75b1975b1885b1785b1695b1595b14a5b13b5b12b5b11c5b1,
        0x0d5b0fe5b0ef5b0e15b0d25b0c35b0b55b0a65b0985b08a5b07b5b06d5b05f5b,
        0x0515b0445b0365b0285b01a5b00d5afff5aff25afe55afd85afca5afbd5afb15,
        0xafa45af975af8a5af7e5af715af655af585af4c5af405af345af285af1c5af10,
        0x5af045aef85aeed5aee15aed65aecb5aebf5aeb45aea95ae9e5ae935ae885ae7,
        0xe5ae735ae685ae5e5ae535ae495ae3f5ae355ae2b5ae215ae175ae0d5ae035ad,
        0xfa5adf05ade75addd5add45adcb5adc25adb95adb05ada75ad9e5ad965ad8d5a,
        0xd855ad7c5ad745ad6c5ad645ad5b5ad545ad4c5ad445ad3c5ad355ad2d5ad265,
        0xad1e5ad175ad105ad095ad025acfb5acf45aced5ace75ace05acda5acd45accd,
        0x5acc75acc15acbb5acb55acaf5acaa5aca45ac9f5ac995ac945ac8f5ac895ac8,
        0x45ac7f5ac7b5ac765ac715ac6c5ac685ac645ac5f5ac5b5ac575ac535ac4f5ac,
        0x4b5ac475ac445ac405ac3d5ac395ac365ac335ac305ac2d5ac2a5ac275ac245a,
        0xc225ac1f5ac1d5ac1a5ac185ac165ac145ac125ac105ac0e5ac0d5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x67bff67bfd67bf767bef67be467bd767bc767bb567b9f67b8867b6d67b5067b3,
        0x167b0f67aea67ac467a9a67a6f67a4167a10679dd679a96797167938678fc678,
        0xbf6787f6783d677f9677b36776b67722676d6676896763a675e9675966754267,
        0x4ec674946743b673e16738567327672c86726867206671a467140670da670746,
        0x700c66fa466f3a66ecf66e6366df766d8966d1b66cab66c3b66bca66b5866ae6,
        0x66a73669ff6698a66915668a066829667b36673b666c36664b665d366559664e,
        0x066466663ec66371662f76627c6620066185661096608d6601165f9465f1865e,
        0x9b65e1e65da165d2465ca765c2a65bad65b2f65ab265a35659b76593a658bd65,
        0x840657c365745656c86564b655ce65552654d565458653dc6535f652e3652676,
        0x51eb6516f650f46507864ffd64f8264f0764e8c64e1264d9864d1d64ca364c2a,
        0x64bb064b3764abe64a45649cd64954648dc64865647ed64776646ff646886461,
        0x16459b64525644af6443a643c46434f642db64266641f26417e6410b64098640,
        0x2563fb263f4063ecd63e5c63dea63d7963d0863c9763c2763bb763b4763ad763,
        0xa68639f96398b6391c638ae63841637d363766636f96368d63621635b5635496,
        0x34de63473634086339d63333632c963260631f66318d63125630bc6305462fec,
        0x62f8562f1e62eb762e5062dea62d8462d1e62cb862c5362bee62b8962b2562ac,
        0x162a5d629fa6299662934628d16286e6280c627ab62749626e86268762626625,
        0xc66256562505624a662446623e7623896232a622cc6226e62210621b26215562,
        0x0f86209c6203f61fe361f8761f2b61ed061e7561e1a61dbf61d6561d0b61cb16,
        0x1c5761bfe61ba561b4c61af361a9b61a43619eb619936193c618e56188e61837,
        0x617e16178b61735616df6168a61634615df6158b61536614e26148e6143a613e,
        0x66139361340612ed6129a61248611f6611a46115261100610af6105e6100d60f,
        0xbc60f6c60f1b60ecb60e7b60e2c60ddc60d8d60d3e60cf060ca160c5360c0560,
        0xbb760b6960b1b60ace60a8160a34609e86099b6094f60903608b76086b608206,
        0x07d4607896073f606f4606a96065f60615605cb6058160538604ef604a56045c,
        0x60414603cb603836033b602f3602ab602636021c601d56018d6014760100600b,
        0x9600736002d5ffe75ffa15ff5b5ff165fed15fe8c5fe475fe025fdbd5fd795fd,
        0x355fcf15fcad5fc695fc265fbe25fb9f5fb5c5fb195fad75fa945fa525fa105f,
        0x9ce5f98c5f94a5f9095f8c75f8865f8455f8045f7c35f7835f7435f7025f6c25,
        0xf6825f6435f6035f5c45f5845f5455f5065f4c85f4895f44a5f40c5f3ce5f390,
        0x5f3525f3145f2d75f2995f25c5f21f5f1e25f1a55f1685f12c5f0f05f0b35f07,
        0x75f03b5f0005efc45ef885ef4d5ef125eed75ee9c5ee615ee275edec5edb25ed,
        0x785ed3d5ed045ecca5ec905ec575ec1d5ebe45ebab5eb725eb395eb015eac85e,
        0xa905ea575ea1f5e9e75e9af5e9785e9405e9095e8d15e89a5e8635e82c5e7f55,
        0xe7bf5e7885e7525e71b5e6e55e6af5e6795e6445e60e5e5d95e5a35e56e5e539,
        0x5e5045e4cf5e49a5e4665e4315e3fd5e3c95e3945e3605e32d5e2f95e2c55e29,
        0x25e25e5e22b5e1f85e1c55e1925e15f5e12d5e0fa5e0c85e0965e0635e0315df,
        0xff5dfce5df9c5df6a5df395df085ded65dea55de745de435de135dde25ddb25d,
        0xd815dd515dd215dcf15dcc15dc915dc615dc325dc025dbd35dba45db745db455,
        0xdb165dae85dab95da8a5da5c5da2e5d9ff5d9d15d9a35d9755d9475d91a5d8ec,
        0x5d8bf5d8915d8645d8375d80a5d7dd5d7b05d7835d7575d72a5d6fe5d6d15d6a,
        0x55d6795d64d5d6215d5f55d5ca5d59e5d5735d5475d51c5d4f15d4c65d49b5d4,
        0x705d4465d41b5d3f05d3c65d39c5d3715d3475d31d5d2f35d2ca5d2a05d2765d,
        0x24d5d2235d1fa5d1d15d1a85d17f5d1565d12d5d1045d0dc5d0b35d08b5d0635,
        0xd03a5d0125cfea5cfc25cf9b5cf735cf4b5cf245cefc5ced55ceae5ce875ce60,
        0x5ce395ce125cdeb5cdc45cd9e5cd775cd515cd2b5cd055ccdf5ccb95cc935cc6,
        0xd5cc475cc225cbfc5cbd75cbb15cb8c5cb675cb425cb1d5caf85cad45caaf5ca,
        0x8a5ca665ca415ca1d5c9f95c9d55c9b15c98d5c9695c9455c9225c8fe5c8db5c,
        0x8b75c8945c8715c84e5c82b5c8085c7e55c7c25c7a05c77d5c75b5c7385c7165,
        0xc6f45c6d25c6b05c68e5c66c5c64a5c6295c6075c5e65c5c45c5a35c5825c561,
        0x5c5405c51f5c4fe5c4dd5c4bc5c49c5c47b5c45b5c43b5c41a5c3fa5c3da5c3b,
        0xa5c39a5c37b5c35b5c33b5c31c5c2fc5c2dd5c2be5c29e5c27f5c2605c2415c2,
        0x235c2045c1e55c1c65c1a85c18a5c16b5c14d5c12f5c1115c0f35c0d55c0b75c,
        0x0995c07c5c05e5c0415c0235c0065bfe95bfcc5bfaf5bf925bf755bf585bf3b5,
        0xbf1f5bf025bee65bec95bead5be915be755be595be3d5be215be055bde95bdce,
        0x5bdb25bd975bd7b5bd605bd455bd2a5bd0f5bcf45bcd95bcbe5bca35bc895bc6,
        0xe5bc545bc3a5bc1f5bc055bbeb5bbd15bbb75bb9d5bb835bb6a5bb505bb365bb,
        0x1d5bb045baea5bad15bab85ba9f5ba865ba6d5ba545ba3c5ba235ba0a5b9f25b,
        0x9da5b9c15b9a95b9915b9795b9615b9495b9315b9195b9025b8ea5b8d35b8bb5,
        0xb8a45b88d5b8765b85f5b8485b8315b81a5b8035b7ec5b7d65b7bf5b7a95b793,
        0x5b77c5b7665b7505b73a5b7245b70e5b6f85b6e35b6cd5b6b85b6a25b68d5b67,
        0x85b6625b64d5b6385b6235b60e5b5fa5b5e55b5d05b5bc5b5a75b5935b57f5b5,
        0x6a5b5565b5425b52e5b51a5b5065b4f35b4df5b4cb5b4b85b4a55b4915b47e5b,
        0x46b5b4585b4455b4325b41f5b40c5b3fa5b3e75b3d45b3c25b3b05b39d5b38b5,
        0xb3795b3675b3555b3435b3315b3205b30e5b2fd5b2eb5b2da5b2c95b2b75b2a6,
        0x5b2955b2845b2735b2625b2525b2415b2315b2205b2105b1ff5b1ef5b1df5b1c,
        0xf5b1bf5b1af5b19f5b1905b1805b1705b1615b1525b1425b1335b1245b1155b1,
        0x065b0f75b0e85b0d95b0cb5b0bc5b0ae5b09f5b0915b0835b0745b0665b0585b,
        0x04a5b03d5b02f5b0215b0145b0065aff95afeb5afde5afd15afc45afb75afaa5,
        0xaf9d5af915af845af775af6b5af5e5af525af465af3a5af2e5af225af165af0a,
        0x5aefe5aef35aee75aedc5aed05aec55aeba5aeaf5aea45ae995ae8e5ae835ae7,
        0x85ae6e5ae635ae595ae4e5ae445ae3a5ae305ae265ae1c5ae125ae085adff5ad,
        0xf55adeb5ade25add95add05adc65adbd5adb45adab5ada35ad9a5ad915ad895a,
        0xd805ad785ad705ad685ad605ad585ad505ad485ad405ad385ad315ad295ad225,
        0xad1b5ad135ad0c5ad055acfe5acf85acf15acea5ace45acdd5acd75acd05acca,
        0x5acc45acbe5acb85acb25acad5aca75aca15ac9c5ac965ac915ac8c5ac875ac8,
        0x25ac7d5ac785ac735ac6f5ac6a5ac665ac615ac5d5ac595ac555ac515ac4d5ac,
        0x495ac455ac425ac3e5ac3b5ac385ac345ac315ac2e5ac2b5ac285ac265ac235a,
        0xc205ac1e5ac1b5ac195ac175ac155ac135ac115ac0f5ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 127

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
        checkHeight grid (reachTick 75 127) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 127 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 127 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 127 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P127
