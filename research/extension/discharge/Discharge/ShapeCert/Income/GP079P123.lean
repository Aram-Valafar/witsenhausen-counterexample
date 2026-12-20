import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P123

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000066bff66bfd66bf966bf466bed66be566bdb66bcf66bc266bb466ba466b9,
        0x366b8066b6c66b5666b3f66b2766b0d66af266ad566ab766a9766a7766a5466a,
        0x3166a0c669e6669bf669966696c6694166915668e7668b966889668586682566,
        0x7f2667be66788667516671a666e1666a76666c66631665f4665b666577665386,
        0x64f7664b66647466430663ed663a8663626631c662d46628d66244661fa661b0,
        0x661656611a660ce660816603365fe565f9765f4765ef765ea765e5665e0565db,
        0x365d6065d0d65cba65c6665c1165bbc65b6765b1265abb65a6565a0e659b7659,
        0x6065908658b065857657fe657a56574c656f2656986563e655e4655896552e65,
        0x4d3654786541d653c16536565309652ad65251651f5651986513b650df650826,
        0x502564fc864f6b64f0d64eb064e5364df564d9864d3a64cdd64c7f64c2164bc4,
        0x64b6664b0964aab64a4d649ef6499264934648d6648796481b647be647606470,
        0x3646a564648645ea6458d64530644d36447664419643bc6435f64302642a5642,
        0x49641ec6419064133640d76407b6401f63fc363f6763f0b63eb063e5463df963,
        0xd9e63d4363ce863c8d63c3263bd763b7d63b2263ac863a6e63a14639ba639616,
        0x3907638ae63855637fc637a36374a636f16369963641635e86359063538634e1,
        0x6348963432633db633846332d632d66327f63229631d36317d63127630d16307,
        0xb6302662fd162f7c62f2762ed262e7d62e2962dd562d8162d2d62cd962c8662c,
        0x3262bdf62b8c62b3962ae762a9462a42629f06299e6294c628fa628a96285762,
        0x806627b56276562714626c46267362623625d36258462534624e562496624476,
        0x23f8623a96235b6230c622be6227062222621d5621876213a620ed620a062053,
        0x6200761fba61f6e61f2261ed661e8a61e3f61df361da861d5d61d1261cc761c7,
        0xd61c3361be861b9e61b5461b0b61ac161a7861a2f619e66199d619546190c618,
        0xc36187b61833617eb617a46175c61715616cd6168661640615f9615b26156c61,
        0x526614e06149a614546140e613c9613846133f612fa612b5612706122c611e86,
        0x11a36115f6111c610d861094610516100e60fcb60f8860f4560f0360ec060e7e,
        0x60e3c60dfa60db860d7660d3560cf360cb260c7160c3060bef60baf60b6e60b2,
        0xe60aee60aae60a6e60a2e609ef609af6097060931608f2608b36087460836607,
        0xf7607b96077b6073d606ff606c1606846064660609605cc6058f605526051560,
        0x4d96049c6046060424603e8603ac6037060334602f9602be60282602476020c6,
        0x01d1601976015c60122600e8600ad600736003a600005ffc65ff8d5ff535ff1a,
        0x5fee15fea85fe6f5fe375fdfe5fdc65fd8d5fd555fd1d5fce55fcae5fc765fc3,
        0xe5fc075fbd05fb995fb625fb2b5faf45fabd5fa875fa505fa1a5f9e45f9ae5f9,
        0x785f9425f90c5f8d75f8a25f86c5f8375f8025f7cd5f7985f7645f72f5f6fb5f,
        0x6c65f6925f65e5f62a5f5f65f5c25f58f5f55b5f5285f4f55f4c15f48e5f45b5,
        0xf4295f3f65f3c35f3915f35f5f32c5f2fa5f2c85f2965f2655f2335f2015f1d0,
        0x5f19f5f16d5f13c5f10b5f0da5f0aa5f0795f0495f0185efe85efb85ef885ef5,
        0x85ef285eef85eec85ee995ee695ee3a5ee0b5eddc5edad5ed7e5ed4f5ed205ec,
        0xf25ecc35ec955ec675ec385ec0a5ebdc5ebaf5eb815eb535eb265eaf85eacb5e,
        0xa9e5ea715ea445ea175e9ea5e9bd5e9915e9645e9385e90b5e8df5e8b35e8875,
        0xe85b5e8305e8045e7d85e7ad5e7825e7565e72b5e7005e6d55e6aa5e67f5e655,
        0x5e62a5e6005e5d55e5ab5e5815e5575e52d5e5035e4d95e4af5e4865e45c5e43,
        0x35e40a5e3e05e3b75e38e5e3655e33d5e3145e2eb5e2c35e29a5e2725e24a5e2,
        0x215e1f95e1d15e1aa5e1825e15a5e1335e10b5e0e45e0bc5e0955e06e5e0475e,
        0x0205dff95dfd25dfac5df855df5f5df385df125deec5dec65dea05de7a5de545,
        0xde2e5de095dde35ddbe5dd985dd735dd4e5dd295dd035dcdf5dcba5dc955dc70,
        0x5dc4c5dc275dc035dbdf5dbba5db965db725db4e5db2a5db075dae35dabf5da9,
        0xc5da785da555da325da0f5d9eb5d9c85d9a65d9835d9605d93d5d91b5d8f85d8,
        0xd65d8b45d8915d86f5d84d5d82b5d8095d7e85d7c65d7a45d7835d7615d7405d,
        0x71f5d6fe5d6dc5d6bb5d69b5d67a5d6595d6385d6185d5f75d5d75d5b65d5965,
        0xd5765d5565d5365d5165d4f65d4d65d4b75d4975d4775d4585d4395d4195d3fa,
        0x5d3db5d3bc5d39d5d37e5d3605d3415d3225d3045d2e55d2c75d2a95d28a5d26,
        0xc5d24e5d2305d2125d1f55d1d75d1b95d19c5d17e5d1615d1445d1265d1095d0,
        0xec5d0cf5d0b25d0955d0795d05c5d03f5d0235d0075cfea5cfce5cfb25cf965c,
        0xf7a5cf5e5cf425cf265cf0a5ceef5ced35ceb85ce9c5ce815ce665ce4b5ce305,
        0xce155cdfa5cddf5cdc45cda95cd8f5cd745cd5a5cd3f5cd255cd0b5ccf15ccd7,
        0x5ccbd5cca35cc895cc6f5cc565cc3c5cc235cc095cbf05cbd75cbbd5cba45cb8,
        0xb5cb725cb595cb415cb285cb0f5caf75cade5cac65caad5ca955ca7d5ca655ca,
        0x4d5ca355ca1d5ca055c9ee5c9d65c9be5c9a75c9905c9785c9615c94a5c9335c,
        0x91c5c9055c8ee5c8d75c8c05c8aa5c8935c87d5c8665c8505c83a5c8245c80d5,
        0xc7f75c7e15c7cc5c7b65c7a05c78a5c7755c75f5c74a5c7355c71f5c70a5c6f5,
        0x5c6e05c6cb5c6b65c6a25c68d5c6785c6645c64f5c63b5c6265c6125c5fe5c5e,
        0xa5c5d65c5c25c5ae5c59a5c5865c5735c55f5c54c5c5385c5255c5125c4ff5c4,
        0xeb5c4d85c4c55c4b35c4a05c48d5c47a5c4685c4555c4435c4315c41e5c40c5c,
        0x3fa5c3e85c3d65c3c45c3b25c3a15c38f5c37d5c36c5c35a5c3495c3385c3275,
        0xc3165c3055c2f45c2e35c2d25c2c15c2b05c2a05c28f5c27f5c26f5c25e5c24e,
        0x5c23e5c22e5c21e5c20e5c1fe5c1ef5c1df5c1cf5c1c05c1b05c1a15c1925c18,
        0x35c1745c1655c1565c1475c1385c1295c11b5c10c5c0fd5c0ef5c0e15c0d25c0,
        0xc45c0b65c0a85c09a5c08c5c07f5c0715c0635c0565c0485c03b5c02e5c0205c,
        0x0135c0065bff95bfec5bfdf5bfd25bfc65bfb95bfad5bfa05bf945bf885bf7b5,
        0xbf6f5bf635bf575bf4b5bf3f5bf345bf285bf1c5bf115bf065befa5beef5bee4,
        0x5bed95bece5bec35beb85bead5bea25be985be8d5be835be785be6e5be645be5,
        0xa5be505be465be3c5be325be285be1f5be155be0b5be025bdf95bdf05bde65bd,
        0xdd5bdd45bdcb5bdc35bdba5bdb15bda95bda05bd985bd8f5bd875bd7f5bd775b,
        0xd6f5bd675bd5f5bd575bd505bd485bd405bd395bd325bd2a5bd235bd1c5bd155,
        0xbd0e5bd075bd015bcfa5bcf35bced5bce65bce05bcda5bcd45bcce5bcc85bcc2,
        0x5bcbc5bcb65bcb15bcab5bca65bca05bc9b5bc965bc915bc8c5bc875bc825bc7,
        0xd5bc785bc745bc6f5bc6b5bc665bc625bc5e5bc5a5bc565bc525bc4e5bc4a5bc,
        0x475bc435bc405bc3c5bc395bc365bc335bc305bc2d5bc2a5bc275bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x66c0066bfe66bfb66bf666bf066be966be066bd566bc966bbb66bac66b9c66b8,
        0xa66b7666b6166b4b66b3366b1a66aff66ae366ac666aa766a8766a6566a4366a,
        0x1f669f9669d2669aa66981669576692b668fe668d0668a1668706683e6680c66,
        0x7d8667a36676d66735666fd666c46668a6664e66612665d56659766558665186,
        0x64d766495664526640e663ca663856633f662f8662b0662686621f661d56618b,
        0x66140660f4660a76605a6600c65fbe65f6f65f1f65ecf65e7f65e2d65ddc65d8,
        0x965d3665ce365c9065c3b65be765b9265b3c65ae665a9065a3a659e36598b659,
        0x34658dc658836582b657d2657786571f656c56566b65611655b66555c6550165,
        0x4a66544a653ef6539365337652db6527f65223651c66516a6510d650b0650536,
        0x4ff664f9964f3c64edf64e8164e2464dc664d6964d0b64cae64c5064bf364b95,
        0x64b3764ada64a7c64a1e649c06496364905648a76484a647ec6478f64731646d,
        0x46467664619645bc6455e64501644a464447643ea6438d64330642d464277642,
        0x1a641be6416164105640a96404d63ff163f9563f3963ede63e8263e2763dcb63,
        0xd7063d1563cba63c5f63c0563baa63b5063af563a9b63a41639e76398e639346,
        0x38db6388163828637cf637766371e636c56366d63614635bc635646350d634b5,
        0x6345d63406633af6335863301632ab63254631fe631a863152630fc630a66305,
        0x162ffb62fa662f5162efc62ea862e5362dff62dab62d5762d0362caf62c5c62c,
        0x0962bb562b6362b1062abd62a6b62a19629c66297562923628d1628806282f62,
        0x7de6278d6273c626ec6269b6264b625fb625ab6255c6250c624bd6246e6241f6,
        0x23d06238262333622e56229762249621fb621ae6216162113620c6620796202d,
        0x61fe061f9461f4861efc61eb061e6461e1961dce61d8361d3861ced61ca261c5,
        0x861c0d61bc361b7961b3061ae661a9d61a5361a0a619c16197861930618e7618,
        0x9f618576180f617c76178061738616f1616aa616636161c615d66158f6154961,
        0x503614bd6147761431613ec613a6613616131c612d7612936124e6120a611c56,
        0x11816113e610fa610b6610736102f60fec60fa960f6760f2460ee160e9f60e5d,
        0x60e1b60dd960d9760d5560d1460cd360c9260c5160c1060bcf60b8e60b4e60b0,
        0xe60ace60a8e60a4e60a0e609cf6098f6095060911608d2608936085560816607,
        0xd86079a6075c6071e606e0606a26066560627605ea605ad6057060533604f760,
        0x4ba6047e6044260406603ca6038e6035260317602db602a0602656022a601ef6,
        0x01b46017a6013f60105600cb60090600576001d5ffe35ffaa5ff705ff375fefe,
        0x5fec55fe8c5fe535fe1a5fde25fdaa5fd715fd395fd015fcc95fc925fc5a5fc2,
        0x35fbeb5fbb45fb7d5fb465fb0f5fad85faa25fa6b5fa355f9ff5f9c95f9935f9,
        0x5d5f9275f8f25f8bc5f8875f8525f81c5f7e75f7b35f77e5f7495f7155f6e05f,
        0x6ac5f6785f6445f6105f5dc5f5a85f5755f5415f50e5f4db5f4a85f4755f4425,
        0xf40f5f3dd5f3aa5f3785f3455f3135f2e15f2af5f27d5f24c5f21a5f1e95f1b7,
        0x5f1865f1555f1245f0f35f0c25f0915f0615f0305f0005efd05efa05ef705ef4,
        0x05ef105eee05eeb05ee815ee525ee225edf35edc45ed955ed665ed385ed095ec,
        0xda5ecac5ec7e5ec4f5ec215ebf35ebc55eb985eb6a5eb3c5eb0f5eae25eab45e,
        0xa875ea5a5ea2d5ea005e9d45e9a75e97a5e94e5e9225e8f55e8c95e89d5e8715,
        0xe8455e81a5e7ee5e7c35e7975e76c5e7415e7165e6eb5e6c05e6955e66a5e63f,
        0x5e6155e5ea5e5c05e5965e56c5e5425e5185e4ee5e4c45e49b5e4715e4485e41,
        0xe5e3f55e3cc5e3a35e37a5e3515e3285e2ff5e2d75e2ae5e2865e25e5e2365e2,
        0x0d5e1e55e1be5e1965e16e5e1465e11f5e0f75e0d05e0a95e0825e05a5e0335e,
        0x00d5dfe65dfbf5df985df725df4c5df255deff5ded95deb35de8d5de675de415,
        0xde1b5ddf65ddd05ddab5dd855dd605dd3b5dd165dcf15dccc5dca75dc835dc5e,
        0x5dc395dc155dbf15dbcc5dba85db845db605db3c5db185daf55dad15daad5da8,
        0xa5da675da435da205d9fd5d9da5d9b75d9945d9715d94f5d92c5d90a5d8e75d8,
        0xc55d8a35d8805d85e5d83c5d81a5d7f95d7d75d7b55d7945d7725d7515d72f5d,
        0x70e5d6ed5d6cc5d6ab5d68a5d6695d6495d6285d6075d5e75d5c65d5a65d5865,
        0xd5665d5465d5265d5065d4e65d4c65d4a75d4875d4685d4485d4295d40a5d3eb,
        0x5d3cc5d3ad5d38e5d36f5d3505d3325d3135d2f45d2d65d2b85d29a5d27b5d25,
        0xd5d23f5d2215d2045d1e65d1c85d1ab5d18d5d1705d1525d1355d1185d0fb5d0,
        0xde5d0c15d0a45d0875d06a5d04e5d0315d0155cff85cfdc5cfc05cfa45cf885c,
        0xf6c5cf505cf345cf185cefc5cee15cec55ceaa5ce8f5ce735ce585ce3d5ce225,
        0xce075cdec5cdd15cdb75cd9c5cd815cd675cd4d5cd325cd185ccfe5cce45ccca,
        0x5ccb05cc965cc7c5cc635cc495cc2f5cc165cbfd5cbe35cbca5cbb15cb985cb7,
        0xf5cb665cb4d5cb345cb1c5cb035caea5cad25caba5caa15ca895ca715ca595ca,
        0x415ca295ca115c9f95c9e25c9ca5c9b35c99b5c9845c96d5c9555c93e5c9275c,
        0x9105c8f95c8e25c8cc5c8b55c89e5c8885c8715c85b5c8455c82f5c8185c8025,
        0xc7ec5c7d75c7c15c7ab5c7955c7805c76a5c7555c73f5c72a5c7155c7005c6eb,
        0x5c6d65c6c15c6ac5c6975c6835c66e5c6595c6455c6315c61c5c6085c5f45c5e,
        0x05c5cc5c5b85c5a45c5905c57d5c5695c5565c5425c52f5c51b5c5085c4f55c4,
        0xe25c4cf5c4bc5c4a95c4965c4845c4715c45f5c44c5c43a5c4275c4155c4035c,
        0x3f15c3df5c3cd5c3bb5c3a95c3985c3865c3755c3635c3525c3405c32f5c31e5,
        0xc30d5c2fc5c2eb5c2da5c2c95c2b95c2a85c2985c2875c2775c2665c2565c246,
        0x5c2365c2265c2165c2065c1f65c1e75c1d75c1c85c1b85c1a95c19a5c18a5c17,
        0xb5c16c5c15d5c14e5c13f5c1315c1225c1135c1055c0f65c0e85c0da5c0cb5c0,
        0xbd5c0af5c0a15c0935c0855c0785c06a5c05c5c04f5c0425c0345c0275c01a5c,
        0x00d5c0005bff35bfe65bfd95bfcc5bfbf5bfb35bfa65bf9a5bf8e5bf815bf755,
        0xbf695bf5d5bf515bf455bf3a5bf2e5bf225bf175bf0b5bf005bef55bee95bede,
        0x5bed35bec85bebd5beb25bea85be9d5be925be885be7e5be735be695be5f5be5,
        0x55be4b5be415be375be2d5be235be1a5be105be075bdfd5bdf45bdeb5bde25bd,
        0xd95bdd05bdc75bdbe5bdb55bdad5bda45bd9c5bd935bd8b5bd835bd7b5bd735b,
        0xd6b5bd635bd5b5bd535bd4c5bd445bd3d5bd355bd2e5bd275bd205bd195bd125,
        0xbd0b5bd045bcfd5bcf75bcf05bcea5bce35bcdd5bcd75bcd15bccb5bcc55bcbf,
        0x5bcb95bcb35bcae5bca85bca35bc9e5bc985bc935bc8e5bc895bc845bc7f5bc7,
        0xb5bc765bc715bc6d5bc695bc645bc605bc5c5bc585bc545bc505bc4c5bc495bc,
        0x455bc425bc3e5bc3b5bc385bc345bc315bc2e5bc2c5bc295bc265bc235bc215b,
        0xc1f5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5bc095,
        0xbc075bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 123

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
        checkHeight grid (reachTick 79 123) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 123 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 123 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 123 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 123 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 123 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P123
