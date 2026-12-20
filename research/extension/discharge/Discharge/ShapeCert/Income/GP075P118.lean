import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P118

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000657ff657fd657fa657f6657f0657e8657e0657d6657cb657bf657b1657a,
        0x365792657816576e6575b657466572f65718656ff656e5656ca656ae65691656,
        0x72656526563265610655ed655c8655a36557d655556552d65504654d9654ae65,
        0x4816545365425653f5653c565394653616532e652fa652c56528f65258652206,
        0x51e8651af651746513a650fe650c165084650466500764fc864f8864f4764f05,
        0x64ec364e8064e3d64df964db464d6e64d2864ce264c9b64c5364c0b64bc264b7,
        0x964b2f64ae564a9a64a4f64a03649b76496a6491d648d06488264833647e5647,
        0x9664746646f6646a66465664605645b46456264511644bf6446c6441a643c764,
        0x37464320642cd6427964225641d16417c64128640d36407e6402863fd363f7d6,
        0x3f2863ed263e7c63e2663dcf63d7963d2263ccc63c7563c1e63bc763b7063b19,
        0x63ac263a6b63a13639bc639656390d638b66385e63807637af6375763700636a,
        0x863650635f9635a163549634f16349a63442633ea633936333b632e36328c632,
        0x34631dd631856312e630d76307f6302862fd162f7a62f2362ecb62e7462e1e62,
        0xdc762d7062d1962cc362c6c62c1662bbf62b6962b1362abd62a6762a11629bb6,
        0x296562910628ba628656280f627ba6276562710626bb6266662612625bd62569,
        0x62514624c06246c62418623c4623716231d622c96227662223621d06217d6212,
        0xa620d7620856203261fe061f8e61f3c61eea61e9861e4761df561da461d5361d,
        0x0261cb161c6061c0f61bbf61b6e61b1e61ace61a7e61a2f619df6198f6194061,
        0x8f1618a26185361804617b66176761719616cb6167d6162f615e161593615466,
        0x14f9614ac6145f61412613c5613796132c612e06129461248611fc611b161165,
        0x6111a610cf610846103960fee60fa460f5960f0f60ec560e7b60e3160de760d9,
        0xe60d5560d0b60cc260c7960c3160be860ba060b5760b0f60ac760a7f60a37609,
        0xf0609a8609616091a608d36088c60846607ff607b9607736072c606e6606a160,
        0x65b60616605d06058b6054660501604bc6047860433603ef603ab60367603236,
        0x02df6029b6025860215601d26018f6014c60109600c660084600425ffff5ffbd,
        0x5ff7b5ff3a5fef85feb75fe755fe345fdf35fdb25fd715fd315fcf05fcb05fc7,
        0x05fc305fbf05fbb05fb705fb315faf15fab25fa735fa345f9f55f9b75f9785f9,
        0x3a5f8fb5f8bd5f87f5f8415f8035f7c65f7885f74b5f70e5f6d15f6945f6575f,
        0x61a5f5de5f5a15f5655f5295f4ed5f4b15f4755f4395f3fe5f3c25f3875f34c5,
        0xf3115f2d65f29b5f2615f2265f1ec5f1b25f1785f13e5f1045f0ca5f0905f057,
        0x5f01d5efe45efab5ef725ef395ef015eec85ee8f5ee575ee1f5ede75edaf5ed7,
        0x75ed3f5ed075ecd05ec985ec615ec2a5ebf35ebbc5eb855eb4f5eb185eae25ea,
        0xab5ea755ea3f5ea095e9d35e99d5e9685e9325e8fd5e8c85e8935e85e5e8295e,
        0x7f45e7bf5e78b5e7565e7225e6ee5e6ba5e6865e6525e61e5e5ea5e5b75e5835,
        0xe5505e51d5e4ea5e4b75e4845e4515e41e5e3ec5e3b95e3875e3555e3235e2f1,
        0x5e2bf5e28d5e25c5e22a5e1f95e1c75e1965e1655e1345e1035e0d25e0a25e07,
        0x15e0415e0105dfe05dfb05df805df505df205def05dec15de915de625de335de,
        0x035ddd45dda55dd765dd485dd195dcea5dcbc5dc8e5dc5f5dc315dc035dbd55d,
        0xba75db7a5db4c5db1e5daf15dac45da965da695da3c5da0f5d9e25d9b65d9895,
        0xd95d5d9305d9045d8d85d8ab5d87f5d8535d8285d7fc5d7d05d7a55d7795d74e,
        0x5d7235d6f75d6cc5d6a15d6775d64c5d6215d5f75d5cc5d5a25d5775d54d5d52,
        0x35d4f95d4cf5d4a65d47c5d4525d4295d3ff5d3d65d3ad5d3845d35b5d3325d3,
        0x095d2e05d2b75d28f5d2665d23e5d2165d1ed5d1c55d19d5d1755d14e5d1265d,
        0x0fe5d0d75d0af5d0885d0615d0395d0125cfeb5cfc45cf9e5cf775cf505cf2a5,
        0xcf035cedd5ceb75ce905ce6a5ce445ce1e5cdf95cdd35cdad5cd885cd625cd3d,
        0x5cd185ccf25cccd5cca85cc835cc5e5cc3a5cc155cbf05cbcc5cba85cb835cb5,
        0xf5cb3b5cb175caf35cacf5caab5ca875ca645ca405ca1d5c9fa5c9d65c9b35c9,
        0x905c96d5c94a5c9275c9055c8e25c8bf5c89d5c87a5c8585c8365c8145c7f25c,
        0x7d05c7ae5c78c5c76a5c7495c7275c7065c6e45c6c35c6a25c6805c65f5c63e5,
        0xc61e5c5fd5c5dc5c5bb5c59b5c57a5c55a5c53a5c51a5c4f95c4d95c4b95c49a,
        0x5c47a5c45a5c43a5c41b5c3fb5c3dc5c3bd5c39e5c37e5c35f5c3405c3225c30,
        0x35c2e45c2c55c2a75c2885c26a5c24c5c22d5c20f5c1f15c1d35c1b55c1975c1,
        0x7a5c15c5c13e5c1215c1045c0e65c0c95c0ac5c08f5c0725c0555c0385c01b5b,
        0xffe5bfe25bfc55bfa95bf8d5bf705bf545bf385bf1c5bf005bee45bec85bead5,
        0xbe915be755be5a5be3e5be235be085bded5bdd25bdb75bd9c5bd815bd665bd4b,
        0x5bd315bd165bcfc5bce15bcc75bcad5bc935bc795bc5f5bc455bc2b5bc115bbf,
        0x85bbde5bbc55bbab5bb925bb795bb5f5bb465bb2d5bb145bafb5bae35baca5ba,
        0xb15ba995ba805ba685ba505ba375ba1f5ba075b9ef5b9d75b9bf5b9a85b9905b,
        0x9785b9615b9495b9325b91b5b9035b8ec5b8d55b8be5b8a75b8915b87a5b8635,
        0xb84d5b8365b8205b8095b7f35b7dd5b7c75b7b15b79b5b7855b76f5b7595b744,
        0x5b72e5b7185b7035b6ee5b6d85b6c35b6ae5b6995b6845b66f5b65b5b6465b63,
        0x15b61d5b6085b5f45b5df5b5cb5b5b75b5a35b58f5b57b5b5675b5535b5405b5,
        0x2c5b5185b5055b4f25b4de5b4cb5b4b85b4a55b4925b47f5b46c5b4595b4475b,
        0x4345b4215b40f5b3fd5b3ea5b3d85b3c65b3b45b3a25b3905b37e5b36c5b35b5,
        0xb3495b3385b3265b3155b3045b2f25b2e15b2d05b2bf5b2af5b29e5b28d5b27c,
        0x5b26c5b25b5b24b5b23b5b22a5b21a5b20a5b1fa5b1ea5b1da5b1cb5b1bb5b1a,
        0xb5b19c5b18c5b17d5b16e5b15e5b14f5b1405b1315b1225b1135b1055b0f65b0,
        0xe85b0d95b0cb5b0bc5b0ae5b0a05b0925b0845b0765b0685b05a5b04c5b03f5b,
        0x0315b0245b0165b0095affc5afef5afe25afd55afc85afbb5afae5afa25af955,
        0xaf895af7c5af705af645af585af4c5af405af345af285af1c5af105af055aef9,
        0x5aeee5aee35aed75aecc5aec15aeb65aeab5aea05ae955ae8b5ae805ae765ae6,
        0xb5ae615ae575ae4c5ae425ae385ae2e5ae255ae1b5ae115ae085adfe5adf55ad,
        0xeb5ade25add95add05adc75adbe5adb55adac5ada45ad9b5ad925ad8a5ad825a,
        0xd795ad715ad695ad615ad595ad525ad4a5ad425ad3b5ad335ad2c5ad245ad1d5,
        0xad165ad0f5ad085ad015acfb5acf45aced5ace75ace05acda5acd45acce5acc7,
        0x5acc25acbc5acb65acb05acaa5aca55ac9f5ac9a5ac955ac905ac8b5ac865ac8,
        0x15ac7c5ac775ac725ac6e5ac695ac655ac615ac5c5ac585ac545ac505ac4d5ac,
        0x495ac455ac425ac3e5ac3b5ac385ac345ac315ac2e5ac2b5ac295ac265ac235a,
        0xc215ac1e5ac1c5ac1a5ac175ac155ac135ac125ac105ac0e5ac0c5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x65800657fe657fc657f8657f3657ec657e4657db657d1657c5657b8657aa6579,
        0xb6578a6577865765657506573b657246570c656f2656d8656bc6569f65681656,
        0x626564265621655fe655db655b665590655696554165518654ee654c36549765,
        0x46a6543c6540d653dd653ac6537a6534865314652df652aa652736523c652046,
        0x51cb65191651576511c650e0650a3650656502764fe864fa864f6764f2664ee4,
        0x64ea264e5e64e1b64dd664d9164d4b64d0564cbe64c7764c2f64be664b9d64b5,
        0x464b0a64abf64a7464a29649dd6499064943648f6648a96485a6480c647bd647,
        0x6e6471e646ce6467e6462d645dc6458b64539644e86449564443643f06439d64,
        0x34a642f7642a36424f641fb641a664152640fd640a86405363ffe63fa863f526,
        0x3efd63ea763e5163dfa63da463d4e63cf763ca063c4a63bf363b9c63b4563aed,
        0x63a9663a3f639e86399063939638e16388a63832637db637836372b636d46367,
        0xc63624635cd635756351d634c66346e63416633be633676330f632b863260632,
        0x09631b16315a63102630ab6305462ffc62fa562f4e62ef762ea062e4962df262,
        0xd9b62d4562cee62c9762c4162bea62b9462b3e62ae862a9262a3c629e6629906,
        0x293a628e56288f6283a627e56278f6273a626e5626916263c625e7625936253e,
        0x624ea6249662442623ee6239a62347622f3622a06224c621f9621a6621536210,
        0x1620ae6205c6200961fb761f6561f1361ec161e6f61e1e61dcd61d7b61d2a61c,
        0xd961c8861c3861be761b9761b4661af661aa661a5661a07619b7619686191861,
        0x8c96187a6182b617dd6178e61740616f2616a46165661608615ba6156d6151f6,
        0x14d26148561438613ec6139f6135261306612ba6126e61222611d76118b61140,
        0x610f4610a96105e6101360fc960f7e60f3460eea60ea060e5660e0c60dc360d7,
        0x960d3060ce760c9e60c5560c0c60bc460b7b60b3360aeb60aa360a5b60a14609,
        0xcc609856093e608f7608b06086960822607dc607966074f60709606c46067e60,
        0x638605f3605ae6056860523604df6049a6045560411603cd6038960345603016,
        0x02bd6027a60236601f3601b06016d6012a600e8600a560063600205ffde5ff9c,
        0x5ff5b5ff195fed75fe965fe555fe145fdd35fd925fd515fd115fcd05fc905fc5,
        0x05fc105fbd05fb905fb515fb115fad25fa935fa545fa155f9d65f9975f9595f9,
        0x1a5f8dc5f89e5f8605f8225f7e55f7a75f76a5f72c5f6ef5f6b25f6755f6385f,
        0x5fc5f5bf5f5835f5475f50b5f4cf5f4935f4575f41c5f3e05f3a55f36a5f32e5,
        0xf2f45f2b95f27e5f2435f2095f1cf5f1955f15b5f1215f0e75f0ad5f0745f03a,
        0x5f0015efc85ef8f5ef565ef1d5eee45eeac5ee735ee3b5ee035edcb5ed935ed5,
        0xb5ed235ecec5ecb45ec7d5ec465ec0f5ebd85eba15eb6a5eb335eafd5eac65ea,
        0x905ea5a5ea245e9ee5e9b85e9835e94d5e9185e8e25e8ad5e8785e8435e80e5e,
        0x7da5e7a55e7705e73c5e7085e6d45e69f5e66c5e6385e6045e5d05e59d5e56a5,
        0xe5365e5035e4d05e49d5e46a5e4385e4055e3d35e3a05e36e5e33c5e30a5e2d8,
        0x5e2a65e2745e2435e2115e1e05e1af5e17e5e14c5e11b5e0eb5e0ba5e0895e05,
        0x95e0285dff85dfc85df985df685df385df085ded95dea95de7a5de4a5de1b5dd,
        0xec5ddbd5dd8e5dd5f5dd305dd025dcd35dca55dc765dc485dc1a5dbec5dbbe5d,
        0xb905db635db355db085dada5daad5da805da535da265d9f95d9cc5d99f5d9735,
        0xd9465d91a5d8ee5d8c15d8955d8695d83d5d8125d7e65d7ba5d78f5d7645d738,
        0x5d70d5d6e25d6b75d68c5d6615d6365d60c5d5e15d5b75d58d5d5625d5385d50,
        0xe5d4e45d4ba5d4915d4675d43d5d4145d3eb5d3c15d3985d36f5d3465d31d5d2,
        0xf45d2cc5d2a35d27b5d2525d22a5d2025d1d95d1b15d1895d1615d13a5d1125d,
        0x0ea5d0c35d09c5d0745d04d5d0265cfff5cfd85cfb15cf8a5cf645cf3d5cf165,
        0xcef05ceca5cea35ce7d5ce575ce315ce0b5cde65cdc05cd9a5cd755cd4f5cd2a,
        0x5cd055cce05ccbb5cc965cc715cc4c5cc275cc035cbde5cbba5cb955cb715cb4,
        0xd5cb295cb055cae15cabd5ca995ca765ca525ca2f5ca0b5c9e85c9c55c9a25c9,
        0x7f5c95c5c9395c9165c8f35c8d15c8ae5c88c5c8695c8475c8255c8035c7e15c,
        0x7bf5c79d5c77b5c7595c7385c7165c6f55c6d35c6b25c6915c6705c64f5c62e5,
        0xc60d5c5ec5c5cc5c5ab5c58b5c56a5c54a5c52a5c50a5c4e95c4c95c4aa5c48a,
        0x5c46a5c44a5c42b5c40b5c3ec5c3cc5c3ad5c38e5c36f5c3505c3315c3125c2f,
        0x35c2d55c2b65c2985c2795c25b5c23c5c21e5c2005c1e25c1c45c1a65c1895c1,
        0x6b5c14d5c1305c1125c0f55c0d85c0ba5c09d5c0805c0635c0465c02a5c00d5b,
        0xff05bfd45bfb75bf9b5bf7e5bf625bf465bf2a5bf0e5bef25bed65beba5be9f5,
        0xbe835be685be4c5be315be155bdfa5bddf5bdc45bda95bd8e5bd735bd595bd3e,
        0x5bd245bd095bcef5bcd45bcba5bca05bc865bc6c5bc525bc385bc1e5bc055bbe,
        0xb5bbd15bbb85bb9f5bb855bb6c5bb535bb3a5bb215bb085baef5bad65babe5ba,
        0xa55ba8d5ba745ba5c5ba445ba2b5ba135b9fb5b9e35b9cb5b9b45b99c5b9845b,
        0x96d5b9555b93e5b9265b90f5b8f85b8e15b8ca5b8b35b89c5b8855b86e5b8585,
        0xb8415b82b5b8145b7fe5b7e85b7d25b7bc5b7a65b7905b77a5b7645b74e5b739,
        0x5b7235b70e5b6f85b6e35b6ce5b6b95b6a45b68f5b67a5b6655b6505b63b5b62,
        0x75b6125b5fe5b5ea5b5d55b5c15b5ad5b5995b5855b5715b55d5b5495b5365b5,
        0x225b50f5b4fb5b4e85b4d55b4c15b4ae5b49b5b4885b4755b4635b4505b43d5b,
        0x42b5b4185b4065b3f35b3e15b3cf5b3bd5b3ab5b3995b3875b3755b3645b3525,
        0xb3405b32f5b31e5b30c5b2fb5b2ea5b2d95b2c85b2b75b2a65b2955b2855b274,
        0x5b2645b2535b2435b2325b2225b2125b2025b1f25b1e25b1d25b1c35b1b35b1a,
        0x35b1945b1855b1755b1665b1575b1485b1395b12a5b11b5b10c5b0fd5b0ef5b0,
        0xe05b0d25b0c35b0b55b0a75b0995b08b5b07d5b06f5b0615b0535b0465b0385b,
        0x02b5b01d5b0105b0035aff55afe85afdb5afce5afc25afb55afa85af9b5af8f5,
        0xaf825af765af6a5af5e5af525af465af3a5af2e5af225af165af0b5aeff5aef4,
        0x5aee85aedd5aed25aec75aebb5aeb15aea65ae9b5ae905ae855ae7b5ae705ae6,
        0x65ae5c5ae525ae475ae3d5ae335ae295ae205ae165ae0c5ae035adf95adf05ad,
        0xe75addd5add45adcb5adc25adb95adb15ada85ad9f5ad975ad8e5ad865ad7e5a,
        0xd755ad6d5ad655ad5d5ad555ad4e5ad465ad3e5ad375ad2f5ad285ad215ad1a5,
        0xad135ad0c5ad055acfe5acf75acf15acea5ace45acdd5acd75acd15accb5acc4,
        0x5acbf5acb95acb35acad5aca85aca25ac9d5ac975ac925ac8d5ac885ac835ac7,
        0xe5ac795ac755ac705ac6c5ac675ac635ac5f5ac5a5ac565ac525ac4f5ac4b5ac,
        0x475ac435ac405ac3d5ac395ac365ac335ac305ac2d5ac2a5ac275ac245ac225a,
        0xc1f5ac1d5ac1b5ac195ac165ac145ac125ac115ac0f5ac0d5ac0c5ac0a5ac095,
        0xac085ac065ac055ac045ac045ac035ac025ac015ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 118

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
        checkHeight grid (reachTick 75 118) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 118 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 118 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 118 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P118
