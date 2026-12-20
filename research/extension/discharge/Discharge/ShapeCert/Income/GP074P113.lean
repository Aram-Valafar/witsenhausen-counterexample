import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P113

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000064400643fe643fc643f8643f4643ef643e9643e2643da643d1643c7643b,
        0xd643b1643a464397643896437964369643586434664334643206430c642f6642,
        0xe0642c9642b1642986427f64264642496422d64210641f3641d4641b56419564,
        0x17464153641316410e640ea640c6640a06407a640546402c6400463fdc63fb26,
        0x3f8863f5d63f3263f0663ed963eac63e7e63e5063e2063df163dc063d8f63d5e,
        0x63d2c63cf963cc663c9263c5e63c2963bf463bbe63b8763b5063b1963ae163aa,
        0x963a7063a37639fd639c3639886394d63912638d66389a6385d63820637e3637,
        0xa56376763728636e9636aa6366a6362a635ea635a96356863527634e6634a463,
        0x4626341f633dc633996335663313632cf6328b6324763202631bd63179631336,
        0x30ee630a8630636301d62fd662f9062f4962f0362ebc62e7562e2e62de662d9f,
        0x62d5762d0f62cc762c7f62c3762bee62ba662b5d62b1562acc62a8362a3a629f,
        0x1629a86295e62915628cb6288262838627ef627a56275b62711626c76267d626,
        0x33625e96259f625556250b624c0624766242c623e2623976234d62303622b862,
        0x26e62223621d96218f62144620fa620af620656201b61fd061f8661f3c61ef16,
        0x1ea761e5d61e1261dc861d7e61d3461cea61ca061c5661c0c61bc161b7861b2e,
        0x61ae461a9a61a5061a06619bd619736192a618e0618976184d61804617bb6177,
        0x161728616df616966164d61604615bc615736152a614e1614996145161408613,
        0xc06137861330612e76129f6125861210611c86118061139610f1610aa6106361,
        0x01b60fd460f8d60f4660f0060eb960e7260e2c60de560d9f60d5860d1260ccc6,
        0x0c8660c4060bfa60bb560b6f60b2a60ae460a9f60a5a60a15609d06098b60946,
        0x60901608bd6087860834607f0607ab6076760723606e06069c6065860615605d,
        0x16058e6054b60508604c5604826043f603fc603ba6037760335602f3602b1602,
        0x6f6022d601eb601a96016860126600e5600a460063600225ffe15ffa05ff5f5f,
        0xf1f5fede5fe9e5fe5e5fe1e5fdde5fd9e5fd5e5fd1f5fcdf5fca05fc605fc215,
        0xfbe25fba35fb645fb255fae75faa85fa6a5fa2b5f9ed5f9af5f9715f9335f8f6,
        0x5f8b85f87b5f83d5f8005f7c35f7865f7495f70c5f6cf5f6935f6565f61a5f5d,
        0xd5f5a15f5655f5295f4ed5f4b25f4765f43b5f3ff5f3c45f3895f34e5f3135f2,
        0xd85f29d5f2635f2285f1ee5f1b45f17a5f1405f1065f0cc5f0925f0595f01f5e,
        0xfe65efad5ef735ef3a5ef015eec95ee905ee575ee1f5ede65edae5ed765ed3e5,
        0xed065ecce5ec965ec5f5ec275ebf05ebb95eb815eb4a5eb135eadd5eaa65ea6f,
        0x5ea395ea025e9cc5e9965e9605e92a5e8f45e8be5e8885e8535e81d5e7e85e7b,
        0x35e77d5e7485e7135e6df5e6aa5e6755e6415e60c5e5d85e5a45e5705e53c5e5,
        0x085e4d45e4a05e46d5e4395e4065e3d35e3a05e36c5e3395e3075e2d45e2a15e,
        0x26f5e23c5e20a5e1d85e1a55e1735e1425e1105e0de5e0ac5e07b5e0495e0185,
        0xdfe75dfb65df855df545df235def25dec15de915de605de305de005ddd05dda0,
        0x5dd705dd405dd105dce15dcb15dc825dc525dc235dbf45dbc55db965db675db3,
        0x85db095dadb5daac5da7e5da505da225d9f35d9c55d9985d96a5d93c5d90e5d8,
        0xe15d8b45d8865d8595d82c5d7ff5d7d25d7a55d7785d74c5d71f5d6f35d6c65d,
        0x69a5d66e5d6425d6165d5ea5d5be5d5925d5665d53b5d50f5d4e45d4b95d48e5,
        0xd4635d4385d40d5d3e25d3b75d38d5d3625d3385d30d5d2e35d2b95d28f5d265,
        0x5d23b5d2115d1e75d1be5d1945d16b5d1415d1185d0ef5d0c65d09d5d0745d04,
        0xb5d0225cffa5cfd15cfa95cf805cf585cf305cf085cee05ceb85ce905ce685ce,
        0x405ce195cdf15cdca5cda35cd7b5cd545cd2d5cd065ccdf5ccb95cc925cc6b5c,
        0xc455cc1e5cbf85cbd25cbab5cb855cb5f5cb395cb135caee5cac85caa25ca7d5,
        0xca575ca325ca0d5c9e85c9c35c99e5c9795c9545c92f5c90a5c8e65c8c15c89d,
        0x5c8795c8545c8305c80c5c7e85c7c45c7a05c77d5c7595c7365c7125c6ef5c6c,
        0xb5c6a85c6855c6625c63f5c61c5c5f95c5d65c5b45c5915c56f5c54c5c52a5c5,
        0x085c4e55c4c35c4a15c47f5c45e5c43c5c41a5c3f95c3d75c3b65c3945c3735c,
        0x3525c3315c3105c2ef5c2ce5c2ad5c28c5c26c5c24b5c22b5c20a5c1ea5c1ca5,
        0xc1aa5c18a5c16a5c14a5c12a5c10a5c0eb5c0cb5c0ab5c08c5c06d5c04d5c02e,
        0x5c00f5bff05bfd15bfb25bf945bf755bf565bf385bf195befb5bedc5bebe5bea,
        0x05be825be645be465be285be0b5bded5bdcf5bdb25bd945bd775bd5a5bd3c5bd,
        0x1f5bd025bce55bcc85bcac5bc8f5bc725bc565bc395bc1d5bc005bbe45bbc85b,
        0xbac5bb905bb745bb585bb3c5bb205bb055bae95bace5bab25ba975ba7c5ba605,
        0xba455ba2a5ba0f5b9f45b9da5b9bf5b9a45b98a5b96f5b9555b93a5b9205b906,
        0x5b8ec5b8d25b8b85b89e5b8845b86a5b8515b8375b81e5b8045b7eb5b7d25b7b,
        0x95b79f5b7865b76d5b7555b73c5b7235b70a5b6f25b6d95b6c15b6a95b6905b6,
        0x785b6605b6485b6305b6185b6005b5e95b5d15b5b95b5a25b58a5b5735b55c5b,
        0x5455b52d5b5165b4ff5b4e95b4d25b4bb5b4a45b48e5b4775b4615b44a5b4345,
        0xb41e5b4085b3f25b3dc5b3c65b3b05b39a5b3855b36f5b3595b3445b32f5b319,
        0x5b3045b2ef5b2da5b2c55b2b05b29b5b2865b2725b25d5b2495b2345b2205b20,
        0xb5b1f75b1e35b1cf5b1bb5b1a75b1935b17f5b16c5b1585b1455b1315b11e5b1,
        0x0a5b0f75b0e45b0d15b0be5b0ab5b0985b0855b0735b0605b04d5b03b5b0295b,
        0x0165b0045aff25afe05afce5afbc5afaa5af985af875af755af635af525af405,
        0xaf2f5af1e5af0d5aefc5aeeb5aeda5aec95aeb85aea75ae975ae865ae765ae65,
        0x5ae555ae455ae355ae255ae155ae055adf55ade55add55adc65adb65ada75ad9,
        0x75ad885ad795ad6a5ad5b5ad4c5ad3d5ad2e5ad1f5ad105ad025acf35ace55ac,
        0xd65acc85acba5acac5ac9e5ac905ac825ac745ac665ac595ac4b5ac3e5ac305a,
        0xc235ac165ac085abfb5abee5abe15abd45abc85abbb5abae5aba25ab955ab895,
        0xab7d5ab705ab645ab585ab4c5ab405ab345ab295ab1d5ab115ab065aafa5aaef,
        0x5aae45aad95aace5aac35aab85aaad5aaa25aa975aa8d5aa825aa785aa6d5aa6,
        0x35aa595aa4f5aa455aa3b5aa315aa275aa1d5aa145aa0a5aa015a9f75a9ee5a9,
        0xe55a9dc5a9d35a9ca5a9c15a9b85a9af5a9a75a99e5a9965a98d5a9855a97d5a,
        0x9755a96d5a9655a95d5a9555a94d5a9465a93e5a9375a92f5a9285a9215a91a5,
        0xa9135a90c5a9055a8fe5a8f75a8f15a8ea5a8e45a8dd5a8d75a8d15a8cb5a8c5,
        0x5a8bf5a8b95a8b35a8ae5a8a85a8a35a89d5a8985a8935a88e5a8895a8845a87,
        0xf5a87a5a8755a8715a86c5a8685a8645a85f5a85b5a8575a8535a84f5a84c5a8,
        0x485a8445a8415a83d5a83a5a8375a8345a8315a82e5a82b5a8285a8255a8235a,
        0x8205a81e5a81b5a8195a8175a8155a8135a8115a8105a80e5a80c5a80b5a8095,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x64400643ff643fd643fa643f6643f2643ec643e5643de643d6643cc643c2643b,
        0x7643ab6439e643906438164371643616434f6433d6432a6431664301642eb642,
        0xd4642bd642a56428b64271642576423b6421f64201641e3641c5641a56418564,
        0x164641426411f640fc640d8640b36408d64067640406401863ff063fc763f9d6,
        0x3f7363f4863f1c63ef063ec363e9563e6763e3863e0863dd863da863d7763d45,
        0x63d1263cdf63cac63c7863c4363c0e63bd963ba263b6c63b3563afd63ac563a8,
        0xc63a5363a1a639e0639a66396b63930638f4638b86387b6383f63801637c4637,
        0x866374763709636c96368a6364a6360a635ca635896354863506634c56348363,
        0x440633fe633bb6337863334632f1632ad6326963224631e06319b63156631116,
        0x30cb630856304062ff962fb362f6d62f2662edf62e9862e5162e0a62dc262d7b,
        0x62d3362ceb62ca362c5b62c1362bca62b8262b3962af062aa762a5e62a15629c,
        0xc629836293a628f0628a76285d62813627ca6278062736626ec626a262658626,
        0x0e625c46257a62530624e66249b6245162407623bc6237262328622dd6229362,
        0x249621fe621b4621696211f620d56208a6204061ff561fab61f6161f1661ecc6,
        0x1e8261e3861ded61da361d5961d0f61cc561c7b61c3061be661b9c61b5361b09,
        0x61abf61a7561a2b619e2619986194e61905618bb6187261829617df617966174,
        0xd61704616bb6167261629615e0615976154e61506614bd614756142c613e4613,
        0x9c613546130b612c36127b61234611ec611a46115d61115610ce610866103f60,
        0xff860fb160f6a60f2360edc60e9560e4f60e0860dc260d7c60d3560cef60ca96,
        0x0c6360c1d60bd860b9260b4c60b0760ac260a7c60a37609f2609ad6096860924,
        0x608df6089a6085660812607cd607896074560701606be6067a60636605f3605b,
        0x06056c60529604e6604a3604606041e603db603996035660314602d260290602,
        0x4e6020c601ca601896014760106600c46008360042600015ffc05ff805ff3f5f,
        0xeff5febe5fe7e5fe3e5fdfe5fdbe5fd7e5fd3e5fcff5fcbf5fc805fc415fc015,
        0xfbc25fb845fb455fb065fac75fa895fa4b5fa0c5f9ce5f9905f9525f9155f8d7,
        0x5f8995f85c5f81f5f7e15f7a45f7675f72a5f6ee5f6b15f6745f6385f5fc5f5b,
        0xf5f5835f5475f50b5f4d05f4945f4585f41d5f3e25f3a75f36b5f3305f2f65f2,
        0xbb5f2805f2465f20b5f1d15f1975f15d5f1235f0e95f0af5f0755f03c5f0025e,
        0xfc95ef905ef575ef1e5eee55eeac5ee745ee3b5ee035edca5ed925ed5a5ed225,
        0xecea5ecb25ec7b5ec435ec0c5ebd45eb9d5eb665eb2f5eaf85eac15ea8a5ea54,
        0x5ea1d5e9e75e9b15e97b5e9455e90f5e8d95e8a35e86d5e8385e8035e7cd5e79,
        0x85e7635e72e5e6f95e6c45e6905e65b5e6275e5f25e5be5e58a5e5565e5225e4,
        0xee5e4ba5e4875e4535e4205e3ec5e3b95e3865e3535e3205e2ed5e2bb5e2885e,
        0x2555e2235e1f15e1bf5e18c5e15a5e1295e0f75e0c55e0945e0625e0315dfff5,
        0xdfce5df9d5df6c5df3b5df0a5deda5dea95de795de485de185dde85ddb85dd88,
        0x5dd585dd285dcf85dcc95dc995dc6a5dc3b5dc0b5dbdc5dbad5db7e5db505db2,
        0x15daf25dac45da955da675da395da0b5d9dc5d9af5d9815d9535d9255d8f85d8,
        0xca5d89d5d8705d8425d8155d7e85d7bb5d78f5d7625d7355d7095d6dc5d6b05d,
        0x6845d6585d62c5d6005d5d45d5a85d57c5d5515d5255d4fa5d4ce5d4a35d4785,
        0xd44d5d4225d3f75d3cc5d3a25d3775d34d5d3225d2f85d2ce5d2a45d27a5d250,
        0x5d2265d1fc5d1d25d1a95d17f5d1565d12d5d1035d0da5d0b15d0885d05f5d03,
        0x75d00e5cfe55cfbd5cf945cf6c5cf445cf1c5cef45cecc5cea45ce7c5ce545ce,
        0x2d5ce055cdde5cdb65cd8f5cd685cd415cd1a5ccf35cccc5cca55cc7e5cc585c,
        0xc315cc0b5cbe55cbbe5cb985cb725cb4c5cb265cb015cadb5cab55ca905ca6a5,
        0xca455ca1f5c9fa5c9d55c9b05c98b5c9665c9415c91d5c8f85c8d45c8af5c88b,
        0x5c8675c8425c81e5c7fa5c7d65c7b25c78f5c76b5c7475c7245c7005c6dd5c6b,
        0xa5c6965c6735c6505c62d5c60a5c5e85c5c55c5a25c5805c55d5c53b5c5195c4,
        0xf75c4d45c4b25c4905c46f5c44d5c42b5c4095c3e85c3c65c3a55c3845c3625c,
        0x3415c3205c2ff5c2de5c2bd5c29d5c27c5c25b5c23b5c21b5c1fa5c1da5c1ba5,
        0xc19a5c17a5c15a5c13a5c11a5c0fa5c0db5c0bb5c09c5c07c5c05d5c03e5c01f,
        0x5c0005bfe15bfc25bfa35bf845bf665bf475bf285bf0a5beec5becd5beaf5be9,
        0x15be735be555be375be195bdfc5bdde5bdc05bda35bd865bd685bd4b5bd2e5bd,
        0x115bcf45bcd75bcba5bc9d5bc805bc645bc475bc2b5bc0e5bbf25bbd65bbba5b,
        0xb9e5bb825bb665bb4a5bb2e5bb125baf75badb5bac05baa45ba895ba6e5ba535,
        0xba385ba1d5ba025b9e75b9cc5b9b25b9975b97c5b9625b9485b92d5b9135b8f9,
        0x5b8df5b8c55b8ab5b8915b8775b85e5b8445b82a5b8115b7f85b7de5b7c55b7a,
        0xc5b7935b77a5b7615b7485b72f5b7175b6fe5b6e65b6cd5b6b55b69c5b6845b6,
        0x6c5b6545b63c5b6245b60c5b5f45b5dd5b5c55b5ae5b5965b57f5b5675b5505b,
        0x5395b5225b50b5b4f45b4dd5b4c65b4b05b4995b4825b46c5b4565b43f5b4295,
        0xb4135b3fd5b3e75b3d15b3bb5b3a55b38f5b37a5b3645b34f5b3395b3245b30f,
        0x5b2fa5b2e45b2cf5b2ba5b2a65b2915b27c5b2675b2535b23e5b22a5b2165b20,
        0x15b1ed5b1d95b1c55b1b15b19d5b1895b1765b1625b14e5b13b5b1275b1145b1,
        0x015b0ee5b0da5b0c75b0b45b0a25b08f5b07c5b0695b0575b0445b0325b01f5b,
        0x00d5affb5afe95afd75afc55afb35afa15af8f5af7e5af6c5af5b5af495af385,
        0xaf275af155af045aef35aee25aed15aec05aeb05ae9f5ae8e5ae7e5ae6e5ae5d,
        0x5ae4d5ae3d5ae2d5ae1d5ae0d5adfd5aded5addd5adcd5adbe5adae5ad9f5ad9,
        0x05ad805ad715ad625ad535ad445ad355ad265ad185ad095acfa5acec5acde5ac,
        0xcf5acc15acb35aca55ac975ac895ac7b5ac6d5ac5f5ac525ac445ac375ac295a,
        0xc1c5ac0f5ac025abf55abe85abdb5abce5abc15abb55aba85ab9c5ab8f5ab835,
        0xab765ab6a5ab5e5ab525ab465ab3a5ab2f5ab235ab175ab0c5ab005aaf55aaea,
        0x5aade5aad35aac85aabd5aab25aaa75aa9d5aa925aa875aa7d5aa735aa685aa5,
        0xe5aa545aa4a5aa405aa365aa2c5aa225aa195aa0f5aa055a9fc5a9f35a9e95a9,
        0xe05a9d75a9ce5a9c55a9bc5a9b45a9ab5a9a25a99a5a9915a9895a9815a9795a,
        0x9715a9695a9615a9595a9515a9495a9425a93a5a9335a92c5a9245a91d5a9165,
        0xa90f5a9085a9015a8fb5a8f45a8ed5a8e75a8e15a8da5a8d45a8ce5a8c85a8c2,
        0x5a8bc5a8b65a8b15a8ab5a8a55a8a05a89b5a8955a8905a88b5a8865a8815a87,
        0xd5a8785a8735a86f5a86a5a8665a8625a85d5a8595a8555a8515a84e5a84a5a8,
        0x465a8435a83f5a83c5a8385a8355a8325a82f5a82c5a8295a8275a8245a8215a,
        0x81f5a81d5a81a5a8185a8165a8145a8125a8105a80f5a80d5a80c5a80a5a8095,
        0xa8085a8065a8055a8045a8035a8035a8025a8015a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 113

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
        checkHeight grid (reachTick 74 113) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 113 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 113 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 113 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P113
