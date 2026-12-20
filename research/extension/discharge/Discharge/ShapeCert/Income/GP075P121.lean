import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P121

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000663ff663fd663f9663f3663eb663e2663d7663cb663bd663ae6639c6638,
        0xa6637566360663486632f66314662f8662db662bc6629b662796625666231662,
        0x0a661e3661b96618f661636613666107660d7660a666074660406600b65fd565,
        0xf9d65f6565f2b65ef065eb465e7765e3865df965db965d7765d3565cf165cad6,
        0x5c6865c2165bda65b9265b4965aff65ab465a6965a1c659cf6598165932658e3,
        0x6589365842657f06579e6574b656f7656a36564e655f9655a36554c654f56549,
        0xe65446653ed653946533a652e0652866522b651d06517465118650bc6505f650,
        0x0264fa464f4764ee864e8a64e2b64dcc64d6d64d0e64cae64c4e64bee64b8e64,
        0xb2d64acc64a6c64a0a649a964948648e66488564823647c16475f646fd6469b6,
        0x4638645d66457364511644ae6444c643e96438764324642c16425e641fc64199,
        0x64136640d3640716400e63fab63f4863ee663e8363e2163dbe63d5c63cf963c9,
        0x763c3563bd363b7063b0e63aac63a4a639e96398763925638c46386263801637,
        0xa06373f636de6367d6361c635bb6355b634fb6349a6343a633da6337a6331b63,
        0x2bb6325c631fc6319d6313e630df630816302262fc462f6562f0762ea962e4c6,
        0x2dee62d9162d3362cd662c7962c1c62bc062b6362b0762aab62a4f629f362998,
        0x6293c628e1628866282b627d0627766271b626c1626676260d625b46255a6250,
        0x1624a86244f623f66239e62345622ed622956223d621e66218e62137620e0620,
        0x896203361fdc61f8661f3061eda61e8461e2e61dd961d8461d2f61cda61c8561,
        0xc3161bdd61b8961b3561ae161a8d61a3a619e76199461941618ef6189c6184a6,
        0x17f8617a66175561703616b26166161610615bf6156f6151e614ce6147e6142e,
        0x613df6138f61340612f1612a26125361205611b6611686111a610cc6107f6103,
        0x160fe460f9760f4a60efd60eb160e6460e1860dcc60d8060d3560ce960c9e60c,
        0x5360c0860bbd60b7260b2860add60a9360a4960a00609b66096d60923608da60,
        0x8916084960800607b86076f60727606e0606986065060609605c26057b605346,
        0x04ed604a6604606041a603d46038e6034860302602bd6027860233601ee601a9,
        0x6016460120600db6009760053600105ffcc5ff885ff455ff025febf5fe7c5fe3,
        0x95fdf75fdb45fd725fd305fcee5fcac5fc6a5fc295fbe75fba65fb655fb245fa,
        0xe45faa35fa625fa225f9e25f9a25f9625f9225f8e35f8a35f8645f8255f7e65f,
        0x7a75f7685f72a5f6ec5f6ad5f66f5f6315f5f35f5b65f5785f53b5f4fd5f4c05,
        0xf4835f4465f40a5f3cd5f3915f3545f3185f2dc5f2a05f2655f2295f1ee5f1b2,
        0x5f1775f13c5f1015f0c65f08c5f0515f0175efdd5efa25ef685ef2f5eef55eeb,
        0xb5ee825ee485ee0f5edd65ed9d5ed645ed2c5ecf35ecbb5ec835ec4a5ec125eb,
        0xda5eba35eb6b5eb335eafc5eac55ea8e5ea575ea205e9e95e9b25e97c5e9455e,
        0x90f5e8d95e8a35e86d5e8375e8025e7cc5e7975e7615e72c5e6f75e6c25e68d5,
        0xe6595e6245e5f05e5bb5e5875e5535e51f5e4eb5e4b85e4845e4505e41d5e3ea,
        0x5e3b75e3845e3515e31e5e2eb5e2b95e2865e2545e2225e1ef5e1bd5e18c5e15,
        0xa5e1285e0f75e0c55e0945e0635e0325e0015dfd05df9f5df6e5df3e5df0d5de,
        0xdd5dead5de7d5de4d5de1d5dded5ddbd5dd8e5dd5e5dd2f5dd005dcd15dca25d,
        0xc735dc445dc155dbe75dbb85db8a5db5c5db2d5daff5dad15daa45da765da485,
        0xda1b5d9ed5d9c05d9935d9665d9395d90c5d8df5d8b25d8865d8595d82d5d801,
        0x5d7d45d7a85d77c5d7505d7255d6f95d6cd5d6a25d6775d64b5d6205d5f55d5c,
        0xa5d59f5d5755d54a5d51f5d4f55d4ca5d4a05d4765d44c5d4225d3f85d3ce5d3,
        0xa55d37b5d3525d3285d2ff5d2d65d2ad5d2845d25b5d2325d2095d1e15d1b85d,
        0x1905d1675d13f5d1175d0ef5d0c75d09f5d0775d0505d0285d0015cfd95cfb25,
        0xcf8b5cf645cf3d5cf165ceef5cec85cea25ce7b5ce555ce2e5ce085cde25cdbc,
        0x5cd965cd705cd4a5cd255ccff5ccd95ccb45cc8f5cc695cc445cc1f5cbfa5cbd,
        0x55cbb15cb8c5cb675cb435cb1e5cafa5cad65cab25ca8e5ca6a5ca465ca225c9,
        0xfe5c9db5c9b75c9945c9705c94d5c92a5c9075c8e45c8c15c89e5c87b5c8595c,
        0x8365c8135c7f15c7cf5c7ad5c78a5c7685c7465c7255c7035c6e15c6c05c69e5,
        0xc67d5c65b5c63a5c6195c5f85c5d75c5b65c5955c5745c5545c5335c5125c4f2,
        0x5c4d25c4b25c4915c4715c4515c4315c4125c3f25c3d25c3b35c3935c3745c35,
        0x55c3355c3165c2f75c2d85c2b95c29b5c27c5c25d5c23f5c2205c2025c1e45c1,
        0xc55c1a75c1895c16b5c14d5c1305c1125c0f45c0d75c0b95c09c5c07f5c0615c,
        0x0445c0275c00a5bfed5bfd15bfb45bf975bf7b5bf5e5bf425bf255bf095beed5,
        0xbed15beb55be995be7d5be625be465be2a5be0f5bdf35bdd85bdbd5bda25bd87,
        0x5bd6c5bd515bd365bd1b5bd005bce65bccb5bcb15bc975bc7c5bc625bc485bc2,
        0xe5bc145bbfa5bbe05bbc75bbad5bb935bb7a5bb615bb475bb2e5bb155bafc5ba,
        0xe35baca5bab15ba985ba805ba675ba4f5ba365ba1e5ba065b9ed5b9d55b9bd5b,
        0x9a55b98d5b9765b95e5b9465b92f5b9175b9005b8e95b8d15b8ba5b8a35b88c5,
        0xb8755b85e5b8485b8315b81a5b8045b7ee5b7d75b7c15b7ab5b7955b77f5b769,
        0x5b7535b73d5b7275b7125b6fc5b6e75b6d15b6bc5b6a75b6915b67c5b6675b65,
        0x25b63e5b6295b6145b6005b5eb5b5d75b5c25b5ae5b59a5b5865b5725b55e5b5,
        0x4a5b5365b5225b50f5b4fb5b4e85b4d45b4c15b4ae5b49a5b4875b4745b4615b,
        0x44e5b43c5b4295b4165b4045b3f15b3df5b3cd5b3bb5b3a85b3965b3845b3725,
        0xb3615b34f5b33d5b32c5b31a5b3095b2f75b2e65b2d55b2c45b2b35b2a25b291,
        0x5b2805b2705b25f5b24e5b23e5b22e5b21d5b20d5b1fd5b1ed5b1dd5b1cd5b1b,
        0xd5b1ae5b19e5b18e5b17f5b16f5b1605b1515b1425b1335b1245b1155b1065b0,
        0xf75b0e85b0da5b0cb5b0bd5b0ae5b0a05b0925b0845b0765b0685b05a5b04c5b,
        0x03e5b0315b0235b0165b0085affb5afee5afe15afd45afc75afba5afad5afa05,
        0xaf945af875af7b5af6e5af625af565af4a5af3e5af325af265af1a5af0e5af03,
        0x5aef75aeec5aee05aed55aeca5aebe5aeb35aea85ae9e5ae935ae885ae7d5ae7,
        0x35ae685ae5e5ae545ae495ae3f5ae355ae2b5ae215ae185ae0e5ae045adfb5ad,
        0xf15ade85addf5add55adcc5adc35adba5adb15ada95ada05ad975ad8f5ad865a,
        0xd7e5ad765ad6e5ad665ad5e5ad565ad4e5ad465ad3e5ad375ad2f5ad285ad215,
        0xad1a5ad125ad0b5ad045acfe5acf75acf05acea5ace35acdd5acd65acd05acca,
        0x5acc45acbe5acb85acb25acac5aca75aca15ac9c5ac975ac915ac8c5ac875ac8,
        0x25ac7d5ac785ac745ac6f5ac6b5ac665ac625ac5e5ac595ac555ac515ac4e5ac,
        0x4a5ac465ac425ac3f5ac3c5ac385ac355ac325ac2f5ac2c5ac295ac265ac245a,
        0xc215ac1f5ac1c5ac1a5ac185ac165ac145ac125ac105ac0e5ac0d5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x66400663fe663fb663f6663ef663e7663dd663d1663c4663b5663a5663936638,
        0x06636b663546633c6632266306662ea662cb662ab6628a66267662436621e661,
        0xf6661ce661a4661796614c6611e660ef660bf6608d6605a6602565ff065fb965,
        0xf8165f4865f0d65ed265e9565e5865e1965dd965d9865d5665d1365ccf65c8a6,
        0x5c4465bfe65bb665b6d65b2465ad965a8e65a42659f5659a86595a6590a658bb,
        0x6586a65819657c76577465721656cd6567965623655ce6557865521654c96547,
        0x265419653c0653676530d652b365258651fd651a265146650ea6508d6503064f,
        0xd364f7564f1764eb964e5b64dfc64d9d64d3d64cde64c7e64c1e64bbe64b5d64,
        0xafd64a9c64a3b649da6497864917648b564854647f2647906472e646cc646696,
        0x4607645a564542644e06447d6441a643b864355642f2642906422d641ca64167,
        0x64105640a26403f63fdc63f7a63f1763eb463e5263def63d8d63d2a63cc863c6,
        0x663c0463ba163b3f63add63a7b63a19639b863956638f56389363832637d0637,
        0x6f6370e636ad6364c635ec6358b6352b634ca6346a6340a633aa6334a632eb63,
        0x28b6322c631cd6316e6310f630b06305162ff362f9462f3662ed862e7a62e1d6,
        0x2dbf62d6262d0562ca862c4b62bee62b9162b3562ad962a7d62a21629c56296a,
        0x6290e628b362858627fe627a362748626ee626946263a625e0625876252e624d,
        0x46247b62423623ca6237162319622c16226962212621ba621636210c620b5620,
        0x5e6200761fb161f5b61f0561eaf61e5961e0461dae61d5961d0461cb061c5b61,
        0xc0761bb261b5f61b0b61ab761a6461a10619bd6196b61918618c561873618216,
        0x17cf6177d6172c616da6168961638615e76159761546614f6614a66145661406,
        0x613b76136761318612c96127b6122c611dd6118f61141610f3610a5610586100,
        0xb60fbd60f7060f2460ed760e8a60e3e60df260da660d5a60d0f60cc360c7860c,
        0x2d60be260b9760b4d60b0360ab860a6e60a25609db6099160948608ff608b660,
        0x86d60824607dc607946074b60703606bc606746062d605e56059e60557605106,
        0x04ca604836043d603f7603b16036b60325602e06029a6025560210601cb60187,
        0x60142600fe600b960075600315ffee5ffaa5ff675ff235fee05fe9d5fe5a5fe1,
        0x85fdd55fd935fd515fd0f5fccd5fc8b5fc4a5fc085fbc75fb865fb455fb045fa,
        0xc35fa835fa425fa025f9c25f9825f9425f9035f8c35f8845f8455f8055f7c75f,
        0x7885f7495f70b5f6cc5f68e5f6505f6125f5d45f5975f5595f51c5f4df5f4a25,
        0xf4655f4285f3eb5f3af5f3735f3365f2fa5f2be5f2835f2475f20b5f1d05f195,
        0x5f15a5f11f5f0e45f0a95f06e5f0345effa5efbf5ef855ef4b5ef125eed85ee9,
        0xe5ee655ee2c5edf35edba5ed815ed485ed0f5ecd75ec9f5ec665ec2e5ebf65eb,
        0xbf5eb875eb4f5eb185eae05eaa95ea725ea3b5ea045e9ce5e9975e9615e92a5e,
        0x8f45e8be5e8885e8525e81c5e7e75e7b15e77c5e7475e7125e6dd5e6a85e6735,
        0xe63e5e60a5e5d65e5a15e56d5e5395e5055e4d15e49e5e46a5e4375e4035e3d0,
        0x5e39d5e36a5e3375e3045e2d25e29f5e26d5e23b5e2085e1d65e1a45e1735e14,
        0x15e10f5e0de5e0ac5e07b5e04a5e0195dfe85dfb75df875df565df255def55de,
        0xc55de955de655de355de055ddd55dda65dd765dd475dd175dce85dcb95dc8a5d,
        0xc5b5dc2d5dbfe5dbcf5dba15db735db455db165dae85dabb5da8d5da5f5da315,
        0xda045d9d75d9a95d97c5d94f5d9225d8f55d8c95d89c5d86f5d8435d8175d7ea,
        0x5d7be5d7925d7665d73b5d70f5d6e35d6b85d68c5d6615d6365d60b5d5e05d5b,
        0x55d58a5d55f5d5355d50a5d4e05d4b55d48b5d4615d4375d40d5d3e35d3ba5d3,
        0x905d3665d33d5d3145d2ea5d2c15d2985d26f5d2465d21e5d1f55d1cc5d1a45d,
        0x17c5d1535d12b5d1035d0db5d0b35d08b5d0645d03c5d0145cfed5cfc65cf9f5,
        0xcf775cf505cf295cf035cedc5ceb55ce8f5ce685ce425ce1b5cdf55cdcf5cda9,
        0x5cd835cd5d5cd375cd125ccec5ccc75cca15cc7c5cc575cc325cc0d5cbe85cbc,
        0x35cb9e5cb7a5cb555cb315cb0c5cae85cac45caa05ca7c5ca585ca345ca105c9,
        0xec5c9c95c9a55c9825c95f5c93b5c9185c8f55c8d25c8af5c88d5c86a5c8475c,
        0x8255c8025c7e05c7be5c79b5c7795c7575c7365c7145c6f25c6d05c6af5c68d5,
        0xc66c5c64b5c6295c6085c5e75c5c65c5a55c5855c5645c5435c5235c5025c4e2,
        0x5c4c25c4a15c4815c4615c4415c4225c4025c3e25c3c35c3a35c3845c3645c34,
        0x55c3265c3075c2e85c2c95c2aa5c28b5c26d5c24e5c22f5c2115c1f35c1d45c1,
        0xb65c1985c17a5c15c5c13e5c1215c1035c0e55c0c85c0ab5c08d5c0705c0535c,
        0x0365c0195bffc5bfdf5bfc25bfa55bf895bf6c5bf505bf345bf175befb5bedf5,
        0xbec35bea75be8b5be6f5be545be385be1d5be015bde65bdca5bdaf5bd945bd79,
        0x5bd5e5bd435bd285bd0e5bcf35bcd95bcbe5bca45bc895bc6f5bc555bc3b5bc2,
        0x15bc075bbed5bbd35bbba5bba05bb875bb6d5bb545bb3b5bb215bb085baef5ba,
        0xd65babe5baa55ba8c5ba735ba5b5ba425ba2a5ba125b9f95b9e15b9c95b9b15b,
        0x9995b9825b96a5b9525b93b5b9235b90c5b8f45b8dd5b8c65b8af5b8985b8815,
        0xb86a5b8535b83c5b8265b80f5b7f95b7e25b7cc5b7b65b7a05b78a5b7745b75e,
        0x5b7485b7325b71c5b7075b6f15b6dc5b6c75b6b15b69c5b6875b6725b65d5b64,
        0x85b6335b61f5b60a5b5f55b5e15b5cc5b5b85b5a45b5905b57c5b5685b5545b5,
        0x405b52c5b5185b5055b4f15b4de5b4ca5b4b75b4a45b4915b47e5b46b5b4585b,
        0x4455b4325b4205b40d5b3fb5b3e85b3d65b3c45b3b15b39f5b38d5b37b5b36a5,
        0xb3585b3465b3345b3235b3115b3005b2ef5b2de5b2cc5b2bb5b2aa5b29a5b289,
        0x5b2785b2675b2575b2465b2365b2255b2155b2055b1f55b1e55b1d55b1c55b1b,
        0x55b1a65b1965b1875b1775b1685b1585b1495b13a5b12b5b11c5b10d5b0fe5b0,
        0xf05b0e15b0d25b0c45b0b65b0a75b0995b08b5b07d5b06f5b0615b0535b0455b,
        0x0385b02a5b01d5b00f5b0025aff55afe75afda5afcd5afc05afb45afa75af9a5,
        0xaf8e5af815af755af685af5c5af505af445af385af2c5af205af145af085aefd,
        0x5aef15aee65aeda5aecf5aec45aeb95aeae5aea35ae985ae8d5ae835ae785ae6,
        0xe5ae635ae595ae4e5ae445ae3a5ae305ae265ae1c5ae135ae095adff5adf65ad,
        0xed5ade35adda5add15adc85adbf5adb65adad5ada45ad9c5ad935ad8b5ad825a,
        0xd7a5ad725ad6a5ad625ad5a5ad525ad4a5ad425ad3b5ad335ad2c5ad245ad1d5,
        0xad165ad0f5ad085ad015acfa5acf35aced5ace65ace05acd95acd35accd5acc7,
        0x5acc15acbb5acb55acaf5acaa5aca45ac9f5ac995ac945ac8f5ac8a5ac855ac8,
        0x05ac7b5ac765ac715ac6d5ac685ac645ac605ac5c5ac575ac535ac4f5ac4c5ac,
        0x485ac445ac415ac3d5ac3a5ac375ac335ac305ac2d5ac2a5ac285ac255ac225a,
        0xc205ac1d5ac1b5ac195ac175ac155ac135ac115ac0f5ac0d5ac0c5ac0a5ac095,
        0xac085ac075ac055ac045ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 121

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
        checkHeight grid (reachTick 75 121) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 121 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 121 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 121 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P121
