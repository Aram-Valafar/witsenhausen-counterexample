import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P141

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006b3fb6b3ed6b3d66b3b56b38b6b3596b31e6b2da6b28d6b2386b1da6b17,
        0x66b1096b0946b0196af966af0d6ae7d6ade86ad4c6acaa6ac046ab586aaa76a9,
        0xf26a9396a87b6a7ba6a6f46a62c6a5606a4926a3c16a2ee6a2186a1406a06769,
        0xf8b69eaf69dd069cf169c1069b2f69a4c6996969885697a1696bc695d8694f36,
        0x940d69328692446915f6907a68f9668eb268dce68ceb68c0968b2768a4568965,
        0x68884687a5686c6685e96850b6842f6835468279681a0680c767fef67f1867e4,
        0x367d6e67c9a67bc767af567a246795467885677b7676ea6761e6755367489673,
        0xc0672f9672326716c670a766fe366f2166e5f66d9e66cdf66c2066b6266aa666,
        0x9ea6692f66875667bd667056664e66598664e36642f6637c662ca66219661696,
        0x60ba6600b65f5e65eb165e0665d5b65cb165c0865b6065ab865a126596c658c8,
        0x6582465781656de6563d6559c654fd6545e653bf6532265285651e96514e650b,
        0x46501a64f8264eea64e5264dbc64d2664c9064bfc64b6864ad564a43649b1649,
        0x20648906480064771646e364655645c86453c644b0644256439b643116428864,
        0x1ff64177640f06406963fe363f5d63ed963e5463dd063d4d63ccb63c4863bc76,
        0x3b4663ac663a46639c663948638c96384c637ce63752636d66365a635df63564,
        0x634ea63471633f86337f633076328f63218631a26312b630b66304062fcc62f5,
        0x762ee462e7062dfd62d8b62d1962ca762c3662bc562b5562ae562a7662a07629,
        0x986292a628bc6284f627e262775627096269e62632625c76255d624f36248962,
        0x420623b76234e622e66227e62217621b062149620e36207d6201761fb261f4d6,
        0x1ee861e8461e2061dbd61d5a61cf761c9461c3261bd161b6f61b0e61aad61a4d,
        0x619ed6198d6192d618ce6186f61811617b361755616f76169a6163d615e06158,
        0x461528614cc6147161416613bb6136061306612ac61253611f9611a061147610,
        0xef610976103f60fe760f9060f3960ee260e8b60e3560ddf60d8960d3460cde60,
        0xc8960c3560be060b8c60b3860ae460a9160a3e609eb6099860946608f4608a26,
        0x0850607ff607ae6075d6070c606bc6066c6061c605cc6057c6052d604de6048f,
        0x60441603f3603a46035760309602bc6026e60221601d5601886013c600f0600a,
        0x4600586000d5ffc25ff775ff2c5fee25fe975fe4d5fe035fdb95fd705fd275fc,
        0xde5fc955fc4c5fc045fbbb5fb735fb2b5fae45fa9c5fa555fa0e5f9c75f9805f,
        0x93a5f8f45f8ad5f8685f8225f7dc5f7975f7525f70d5f6c85f6845f63f5f5fb5,
        0xf5b75f5735f52f5f4ec5f4a95f4665f4235f3e05f39d5f35b5f3195f2d75f295,
        0x5f2535f2125f1d05f18f5f14e5f10d5f0cd5f08c5f04c5f00c5efcc5ef8c5ef4,
        0xc5ef0d5eece5ee8e5ee505ee115edd25ed945ed555ed175ecd95ec9b5ec5e5ec,
        0x205ebe35eba65eb695eb2c5eaef5eab25ea765ea3a5e9fe5e9c25e9865e94a5e,
        0x90f5e8d45e8985e85d5e8225e7e85e7ad5e7735e7385e6fe5e6c45e68b5e6515,
        0xe6175e5de5e5a55e56c5e5335e4fa5e4c15e4895e4505e4185e3e05e3a85e370,
        0x5e3385e3015e2ca5e2925e25b5e2245e1ed5e1b75e1805e14a5e1135e0dd5e0a,
        0x75e0715e03c5e0065dfd05df9b5df665df315defc5dec75de925de5e5de295dd,
        0xf55ddc15dd8d5dd595dd255dcf15dcbe5dc8b5dc575dc245dbf15dbbe5db8b5d,
        0xb595db265daf45dac25da905da5e5da2c5d9fa5d9c85d9975d9655d9345d9035,
        0xd8d25d8a15d8705d8405d80f5d7df5d7ae5d77e5d74e5d71e5d6ee5d6bf5d68f,
        0x5d65f5d6305d6015d5d25d5a35d5745d5455d5165d4e85d4b95d48b5d45d5d42,
        0xf5d4015d3d35d3a55d3785d34a5d31d5d2ef5d2c25d2955d2685d23b5d20f5d1,
        0xe25d1b55d1895d15d5d1315d1055d0d95d0ad5d0815d0555d02a5cffe5cfd35c,
        0xfa85cf7d5cf525cf275cefc5ced25cea75ce7d5ce525ce285cdfe5cdd45cdaa5,
        0xcd805cd565cd2d5cd035ccda5ccb15cc875cc5e5cc355cc0d5cbe45cbbb5cb93,
        0x5cb6a5cb425cb195caf15cac95caa15ca795ca525ca2a5ca035c9db5c9b45c98,
        0xd5c9655c93e5c9175c8f15c8ca5c8a35c87d5c8565c8305c80a5c7e35c7bd5c7,
        0x985c7725c74c5c7265c7015c6db5c6b65c6915c66b5c6465c6215c5fd5c5d85c,
        0x5b35c58e5c56a5c5465c5215c4fd5c4d95c4b55c4915c46d5c44a5c4265c4025,
        0xc3df5c3bc5c3985c3755c3525c32f5c30c5c2ea5c2c75c2a45c2825c25f5c23d,
        0x5c21b5c1f95c1d75c1b55c1935c1715c14f5c12e5c10c5c0eb5c0ca5c0a95c08,
        0x75c0665c0455c0255c0045bfe35bfc35bfa25bf825bf625bf415bf215bf015be,
        0xe15bec15bea25be825be625be435be245be045bde55bdc65bda75bd885bd695b,
        0xd4a5bd2c5bd0d5bcef5bcd05bcb25bc945bc765bc585bc3a5bc1c5bbfe5bbe05,
        0xbbc35bba55bb885bb6a5bb4d5bb305bb135baf65bad95babc5ba9f5ba835ba66,
        0x5ba4a5ba2d5ba115b9f55b9d95b9bd5b9a15b9855b9695b94d5b9325b9165b8f,
        0xb5b8e05b8c45b8a95b88e5b8735b8585b83d5b8235b8085b7ed5b7d35b7b95b7,
        0x9e5b7845b76a5b7505b7365b71c5b7025b6e85b6cf5b6b55b69c5b6835b6695b,
        0x6505b6375b61e5b6055b5ec5b5d35b5bb5b5a25b58a5b5715b5595b5415b5285,
        0xb5105b4f85b4e05b4c95b4b15b4995b4825b46a5b4535b43b5b4245b40d5b3f6,
        0x5b3df5b3c85b3b15b39a5b3845b36d5b3575b3405b32a5b3145b2fe5b2e85b2d,
        0x25b2bc5b2a65b2905b27b5b2655b24f5b23a5b2255b2105b1fa5b1e55b1d05b1,
        0xbc5b1a75b1925b17d5b1695b1545b1405b12c5b1185b1035b0ef5b0db5b0c85b,
        0x0b45b0a05b08c5b0795b0655b0525b03f5b02c5b0195b0065aff35afe05afcd5,
        0xafba5afa85af955af835af705af5e5af4c5af3a5af285af165af045aef25aee1,
        0x5aecf5aebd5aeac5ae9b5ae895ae785ae675ae565ae455ae345ae245ae135ae0,
        0x25adf25ade25add15adc15adb15ada15ad915ad815ad715ad615ad525ad425ad,
        0x335ad235ad145ad055acf65ace75acd85acc95acba5acab5ac9d5ac8e5ac805a,
        0xc715ac635ac555ac475ac395ac2b5ac1d5ac0f5ac025abf45abe65abd95abcc5,
        0xabbe5abb15aba45ab975ab8a5ab7e5ab715ab645ab585ab4b5ab3f5ab335ab26,
        0x5ab1a5ab0e5ab025aaf75aaeb5aadf5aad45aac85aabd5aab15aaa65aa9b5aa9,
        0x05aa855aa7a5aa6f5aa655aa5a5aa4f5aa455aa3b5aa305aa265aa1c5aa125aa,
        0x085a9fe5a9f55a9eb5a9e25a9d85a9cf5a9c55a9bc5a9b35a9aa5a9a15a9985a,
        0x9905a9875a97f5a9765a96e5a9655a95d5a9555a94d5a9455a93d5a9365a92e5,
        0xa9275a91f5a9185a9105a9095a9025a8fb5a8f45a8ed5a8e75a8e05a8da5a8d3,
        0x5a8cd5a8c75a8c05a8ba5a8b45a8af5a8a95a8a35a89e5a8985a8935a88d5a88,
        0x85a8835a87e5a8795a8745a8705a86b5a8665a8625a85e5a8595a8555a8515a8,
        0x4d5a8495a8465a8425a83e5a83b5a8375a8345a8315a82e5a82b5a8285a8255a,
        0x8235a8205a81d5a81b5a8195a8175a8155a8135a8115a80f5a80d5a80c5a80a5,
        0xa8095a8075a8065a8055a8045a8035a8035a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6b3fe6b3f46b3e26b3c66b3a06b3726b33b6b2fb6b2b36b2626b2096b1a86b13,
        0xf6b0ce6b0566afd76af516aec56ae326ad996acfb6ac576abae6aaff6aa4c6a9,
        0x956a8d96a81a6a7566a6906a5c66a4f96a4296a3576a2836a1ac6a0d369ff969,
        0xf1c69e3f69d6069c8069b9f69abd699da698f6698136972e6964a695656947f6,
        0x939a692b6691d1690ec6900768f2368e3f68d5c68c7968b9768ab6689d4688f4,
        0x6881468735686576857a6849d683c1682e66820c681336805b67f8367ead67dd,
        0x867d0367c3067b5d67a8c679bb678ec6781d6775067684675b8674ee67424673,
        0x5c67295671ce671096704566f8266ebf66dfe66d3e66c7f66bc166b0366a4766,
        0x98c668d26681966760666a9665f36653d66489663d56632366271661c1661116,
        0x606265fb465f0765e5b65db065d0665c5c65bb465b0c65a65659bf6591a65875,
        0x657d26572f6568e655ed6554c654ad6540e65371652d3652376519c651016506,
        0x764fce64f3564e9e64e0764d7064cdb64c4664bb264b1e64a8c649fa64968648,
        0xd864848647b86472a6469c6460f64582644f66446b643e064356642cc6424364,
        0x1bb64133640ac6402663fa063f1b63e9663e1263d8f63d0c63c8963c0863b866,
        0x3b0663a8563a0663987639086388a6380d6379063714636986361c635a263527,
        0x634ad63434633bb63343632cb63254631dd63166630f06307b6300662f9162f1,
        0xd62eaa62e3762dc462d5262ce062c6e62bfe62b8d62b1d62aad62a3e629cf629,
        0x61628f36288562818627ac6273f626d362668625fd6259262528624be6245462,
        0x3eb623826231a622b26224a621e36217c62116620b06204a61fe461f7f61f1a6,
        0x1eb661e5261dee61d8b61d2861cc661c6361c0161ba061b3e61ade61a7d61a1d,
        0x619bd6195d618fe6189f61840617e26178461726616c96166c6160f615b26155,
        0x6614fa6149f61443613e86138e61333612d96127f61226611cd611746111b610,
        0xc36106b6101360fbb60f6460f0d60eb660e6060e0a60db460d5e60d0960cb460,
        0xc5f60c0a60bb660b6260b0e60abb60a6760a14609c26096f6091d608cb608796,
        0x0828607d66078560734606e46069460644605f4605a46055560506604b760468,
        0x6041a603cb6037e60330602e26029560248601fb601ae6016260116600ca6007,
        0xe600335ffe75ff9c5ff515ff075febc5fe725fe285fdde5fd955fd4b5fd025fc,
        0xb95fc705fc285fbdf5fb975fb4f5fb075fac05fa795fa315f9ea5f9a45f95d5f,
        0x9175f8d05f88a5f8455f7ff5f7ba5f7745f72f5f6ea5f6a65f6615f61d5f5d95,
        0xf5955f5515f50e5f4ca5f4875f4445f4015f3bf5f37c5f33a5f2f85f2b65f274,
        0x5f2325f1f15f1b05f16f5f12e5f0ed5f0ac5f06c5f02c5efec5efac5ef6c5ef2,
        0xd5eeed5eeae5ee6f5ee305edf15edb35ed745ed365ecf85ecba5ec7c5ec3f5ec,
        0x015ebc45eb875eb4a5eb0d5ead15ea945ea585ea1c5e9e05e9a45e9685e92d5e,
        0x8f15e8b65e87b5e8405e8055e7ca5e7905e7565e71b5e6e15e6a75e66e5e6345,
        0xe5fb5e5c15e5885e54f5e5165e4dd5e4a55e46c5e4345e3fc5e3c45e38c5e354,
        0x5e31d5e2e55e2ae5e2775e2405e2095e1d25e19b5e1655e12e5e0f85e0c25e08,
        0xc5e0565e0215dfeb5dfb65df805df4b5df165dee15dead5de785de445de0f5dd,
        0xdb5dda75dd735dd3f5dd0b5dcd85dca45dc715dc3e5dc0b5dbd85dba55db725d,
        0xb405db0d5dadb5daa95da775da455da135d9e15d9af5d97e5d94d5d91b5d8ea5,
        0xd8b95d8895d8585d8275d7f75d7c65d7965d7665d7365d7065d6d65d6a75d677,
        0x5d6485d6185d5e95d5ba5d58b5d55c5d52e5d4ff5d4d15d4a25d4745d4465d41,
        0x85d3ea5d3bc5d38e5d3615d3335d3065d2d95d2ac5d27f5d2525d2255d1f85d1,
        0xcc5d19f5d1735d1475d11b5d0ef5d0c35d0975d06b5d0405d0145cfe95cfbe5c,
        0xf925cf675cf3c5cf125cee75cebc5ce925ce675ce3d5ce135cde95cdbf5cd955,
        0xcd6b5cd425cd185ccef5ccc55cc9c5cc735cc4a5cc215cbf85cbcf5cba75cb7e,
        0x5cb565cb2e5cb055cadd5cab55ca8d5ca665ca3e5ca165c9ef5c9c75c9a05c97,
        0x95c9525c92b5c9045c8dd5c8b75c8905c8695c8435c81d5c7f75c7d05c7aa5c7,
        0x855c75f5c7395c7135c6ee5c6c95c6a35c67e5c6595c6345c60f5c5ea5c5c55c,
        0x5a15c57c5c5585c5335c50f5c4eb5c4c75c4a35c47f5c45b5c4385c4145c3f15,
        0xc3cd5c3aa5c3875c3645c3415c31e5c2fb5c2d85c2b65c2935c2715c24e5c22c,
        0x5c20a5c1e85c1c65c1a45c1825c1605c13f5c11d5c0fc5c0da5c0b95c0985c07,
        0x75c0565c0355c0145bff45bfd35bfb25bf925bf725bf515bf315bf115bef15be,
        0xd15beb25be925be725be535be335be145bdf55bdd65bdb65bd985bd795bd5a5b,
        0xd3b5bd1c5bcfe5bcdf5bcc15bca35bc855bc675bc495bc2b5bc0d5bbef5bbd15,
        0xbbb45bb965bb795bb5c5bb3e5bb215bb045bae75bacb5baae5ba915ba745ba58,
        0x5ba3c5ba1f5ba035b9e75b9cb5b9af5b9935b9775b95b5b9405b9245b9095b8e,
        0xd5b8d25b8b75b89c5b8815b8665b84b5b8305b8155b7fb5b7e05b7c65b7ab5b7,
        0x915b7775b75d5b7435b7295b70f5b6f55b6dc5b6c25b6a95b68f5b6765b65d5b,
        0x6435b62a5b6115b5f95b5e05b5c75b5ae5b5965b57d5b5655b54d5b5345b51c5,
        0xb5045b4ec5b4d45b4bd5b4a55b48d5b4765b45e5b4475b4305b4185b4015b3ea,
        0x5b3d35b3bd5b3a65b38f5b3785b3625b34b5b3355b31f5b3095b2f35b2dd5b2c,
        0x75b2b15b29b5b2855b2705b25a5b2455b22f5b21a5b2055b1f05b1db5b1c65b1,
        0xb15b19c5b1885b1735b15f5b14a5b1365b1225b10d5b0f95b0e55b0d25b0be5b,
        0x0aa5b0965b0835b06f5b05c5b0485b0355b0225b00f5affc5afe95afd65afc45,
        0xafb15af9e5af8c5af795af675af555af435af315af1f5af0d5aefb5aee95aed8,
        0x5aec65aeb55aea35ae925ae815ae705ae5f5ae4e5ae3d5ae2c5ae1b5ae0b5adf,
        0xa5adea5add95adc95adb95ada95ad995ad895ad795ad695ad5a5ad4a5ad3a5ad,
        0x2b5ad1c5ad0c5acfd5acee5acdf5acd05acc15acb35aca45ac955ac875ac785a,
        0xc6a5ac5c5ac4e5ac405ac325ac245ac165ac085abfb5abed5abe05abd25abc55,
        0xabb85abab5ab9e5ab915ab845ab775ab6b5ab5e5ab515ab455ab395ab2d5ab20,
        0x5ab145ab085aafc5aaf15aae55aad95aace5aac25aab75aaac5aaa05aa955aa8,
        0xa5aa7f5aa755aa6a5aa5f5aa555aa4a5aa405aa355aa2b5aa215aa175aa0d5aa,
        0x035a9fa5a9f05a9e65a9dd5a9d35a9ca5a9c15a9b85a9af5a9a65a99d5a9945a,
        0x98b5a9835a97a5a9725a96a5a9615a9595a9515a9495a9415a93a5a9325a92a5,
        0xa9235a91b5a9145a90d5a9065a8ff5a8f85a8f15a8ea5a8e35a8dd5a8d65a8d0,
        0x5a8ca5a8c45a8bd5a8b75a8b25a8ac5a8a65a8a05a89b5a8955a8905a88b5a88,
        0x65a8815a87c5a8775a8725a86d5a8695a8645a8605a85b5a8575a8535a84f5a8,
        0x4b5a8475a8445a8405a83d5a8395a8365a8335a82f5a82c5a8295a8275a8245a,
        0x8215a81f5a81c5a81a5a8185a8165a8145a8125a8105a80e5a80c5a80b5a8095,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 141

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
        checkHeight grid (reachTick 74 141) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 141 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 141 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 141 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P141
