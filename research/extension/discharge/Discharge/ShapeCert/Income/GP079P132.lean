import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P132

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000068ffe68ffa68ff268fe668fd868fc668fb268f9a68f7f68f6168f4068f1,
        0xc68ef568ecb68e9f68e6f68e3c68e0768dcf68d9468d5768d1768cd568c9068c,
        0x4868bfe68bb268b6368b1268abf68a6a68a13689ba6895e68901688a26884168,
        0x7de6877968713686ab68642685d76856a684fd6848d6841d683ab68338682c36,
        0x824e681d768160680e76806e67ff367f7867efb67e7e67e0167d8267d0367c83,
        0x67c0267b8167b0067a7d679fb67977678f467870677eb67767676e26765c675d,
        0x767551674cb67444673be67337672b067229671a26711b670946700d66f8666e,
        0xff66e7766df066d6966ce266c5b66bd466b4d66ac666a3f669b966932668ac66,
        0x826667a06671b66695666106658a6650666481663fc66378662f466270661ed6,
        0x616a660e76606465fe165f5f65edd65e5c65ddb65d5a65cd965c5965bd965b59,
        0x65ad965a5a659dc6595d658df65861657e465767656ea6566d655f165576654f,
        0xa6547f654046538a65310652966521d651a46512b650b36503b64fc464f4d64e,
        0xd664e5f64de964d7364cfe64c8964c1464ba064b2c64ab864a45649d26495f64,
        0x8ed6487b6480a6479964728646b764647645d764568644f96448a6441c643ae6,
        0x4340642d364266641f96418d64121640b56404a63fdf63f7463f0a63ea063e36,
        0x63dcd63d6463cfb63c9363c2b63bc463b5c63af563a8f63a28639c26395c638f,
        0x7638926382d637c963765637016369d6363a635d76357463512634b06344f633,
        0xed6338c6332b632cb6326b6320b631ab6314c630ed6308e6303062fd262f7462,
        0xf1662eb962e5c62dff62da362d4762ceb62c8f62c3462bd962b7e62b2462ac96,
        0x2a7062a16629bc629636290a628b26285a62801627aa62752626fb626a46264d,
        0x625f6625a06254a624f46249f6244a623f5623a06234b622f7622a36224f621f,
        0xc621a96215662103620b06205e6200c61fba61f6861f1761ec661e7561e2461d,
        0xd461d8461d3461ce461c9461c4561bf661ba761b5961b0a61abc61a6e61a2061,
        0x9d36198561938618eb6189f6185261806617ba6176e61723616d76168c616416,
        0x15f6615ac6156161517614cd614846143a613f1613a76135f61316612cd61285,
        0x6123d611f5611ad611656111e610d761090610496100360fbc60f7660f3060ee,
        0xa60ea460e5f60e1a60dd460d9060d4b60d0660cc260c7e60c3a60bf660bb260b,
        0x6f60b2b60ae860aa560a6360a20609dd6099b6095960917608d6608946085360,
        0x811607d06078f6074f6070e606ce6068e6064e6060e605ce6058e6054f605106,
        0x04d1604926045360415603d6603986035a6031c602de602a16026360226601e9,
        0x601ac6016f60132600f6600b96007d60041600055ffc95ff8e5ff525ff175fed,
        0xc5fea15fe665fe2b5fdf05fdb65fd7c5fd425fd085fcce5fc945fc5b5fc215fb,
        0xe85fbaf5fb765fb3d5fb045facc5fa935fa5b5fa235f9eb5f9b35f97b5f9445f,
        0x90c5f8d55f89e5f8675f8305f7f95f7c25f78c5f7565f71f5f6e95f6b35f67d5,
        0xf6485f6125f5dd5f5a75f5725f53d5f5085f4d45f49f5f46a5f4365f4025f3ce,
        0x5f39a5f3665f3325f2fe5f2cb5f2975f2645f2315f1fe5f1cb5f1985f1665f13,
        0x35f1015f0cf5f09c5f06a5f0395f0075efd55efa45ef725ef415ef105eedf5ee,
        0xae5ee7d5ee4c5ee1c5edeb5edbb5ed8b5ed5b5ed2b5ecfb5eccb5ec9b5ec6c5e,
        0xc3c5ec0d5ebde5ebaf5eb805eb515eb225eaf45eac55ea975ea695ea3b5ea0d5,
        0xe9df5e9b15e9835e9555e9285e8fb5e8cd5e8a05e8735e8465e8195e7ed5e7c0,
        0x5e7945e7675e73b5e70f5e6e35e6b75e68b5e65f5e6335e6085e5dd5e5b15e58,
        0x65e55b5e5305e5055e4da5e4af5e4855e45a5e4305e4065e3dc5e3b25e3885e3,
        0x5e5e3345e30a5e2e15e2b75e28e5e2655e23c5e2135e1ea5e1c15e1985e16f5e,
        0x1475e11e5e0f65e0ce5e0a65e07e5e0565e02e5e0065dfdf5dfb75df905df685,
        0xdf415df1a5def35decc5dea55de7e5de575de315de0a5dde45ddbe5dd985dd72,
        0x5dd4c5dd265dd005dcda5dcb55dc8f5dc6a5dc445dc1f5dbfa5dbd55dbb05db8,
        0xb5db665db425db1d5daf95dad45dab05da8c5da685da445da205d9fc5d9d85d9,
        0xb45d9915d96d5d94a5d9275d9035d8e05d8bd5d89a5d8785d8555d8325d8105d,
        0x7ed5d7cb5d7a95d7865d7645d7425d7205d6fe5d6dd5d6bb5d6995d6785d6575,
        0xd6355d6145d5f35d5d25d5b15d5905d56f5d54f5d52e5d50e5d4ed5d4cd5d4ad,
        0x5d48c5d46c5d44c5d42c5d40d5d3ed5d3cd5d3ae5d38e5d36f5d34f5d3305d31,
        0x15d2f25d2d35d2b45d2965d2775d2585d23a5d21b5d1fd5d1df5d1c05d1a25d1,
        0x845d1665d1495d12b5d10d5d0ef5d0d25d0b55d0975d07a5d05d5d0405d0235d,
        0x0065cfe95cfcc5cfb05cf935cf765cf5a5cf3e5cf215cf055cee95cecd5ceb15,
        0xce955ce7a5ce5e5ce425ce275ce0b5cdf05cdd55cdba5cd9f5cd845cd695cd4e,
        0x5cd335cd185ccfe5cce35ccc95ccae5cc945cc7a5cc605cc465cc2c5cc125cbf,
        0x85cbde5cbc55cbab5cb925cb785cb5f5cb465cb2d5cb145cafb5cae25cac95ca,
        0xb05ca985ca7f5ca665ca4e5ca365ca1d5ca055c9ed5c9d55c9bd5c9a55c98e5c,
        0x9765c95e5c9475c92f5c9185c9015c8e95c8d25c8bb5c8a45c88d5c8775c8605,
        0xc8495c8335c81c5c8065c7ef5c7d95c7c35c7ad5c7975c7815c76b5c7555c73f,
        0x5c72a5c7145c6ff5c6e95c6d45c6bf5c6aa5c6955c6805c66b5c6565c6415c62,
        0xd5c6185c6045c5ef5c5db5c5c65c5b25c59e5c58a5c5765c5625c54f5c53b5c5,
        0x275c5145c5005c4ed5c4d95c4c65c4b35c4a05c48d5c47a5c4675c4545c4425c,
        0x42f5c41d5c40a5c3f85c3e55c3d35c3c15c3af5c39d5c38b5c3795c3685c3565,
        0xc3445c3335c3215c3105c2ff5c2ee5c2dd5c2cc5c2bb5c2aa5c2995c2885c278,
        0x5c2675c2575c2465c2365c2265c2165c2055c1f55c1e65c1d65c1c65c1b65c1a,
        0x75c1975c1885c1785c1695c15a5c14b5c13c5c12d5c11e5c10f5c1015c0f25c0,
        0xe35c0d55c0c65c0b85c0aa5c09c5c08e5c0805c0725c0645c0565c0495c03b5c,
        0x02d5c0205c0135c0055bff85bfeb5bfde5bfd15bfc45bfb85bfab5bf9e5bf925,
        0xbf855bf795bf6d5bf605bf545bf485bf3c5bf305bf255bf195bf0d5bf025bef6,
        0x5beeb5bee05bed45bec95bebe5beb35bea85be9e5be935be885be7e5be735be6,
        0x95be5e5be545be4a5be405be365be2c5be225be195be0f5be055bdfc5bdf25bd,
        0xe95bde05bdd75bdce5bdc55bdbc5bdb35bdaa5bda25bd995bd915bd885bd805b,
        0xd785bd705bd685bd605bd585bd505bd485bd415bd395bd325bd2a5bd235bd1c5,
        0xbd155bd0e5bd075bd005bcf95bcf35bcec5bce65bcdf5bcd95bcd35bccd5bcc7,
        0x5bcc15bcbb5bcb55bcaf5bcaa5bca45bc9f5bc995bc945bc8f5bc8a5bc855bc8,
        0x05bc7b5bc765bc725bc6d5bc695bc655bc605bc5c5bc585bc545bc505bc4c5bc,
        0x495bc455bc415bc3e5bc3b5bc375bc345bc315bc2e5bc2b5bc285bc265bc235b,
        0xc205bc1e5bc1c5bc195bc175bc155bc135bc115bc105bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x68fff68ffc68ff668fec68fdf68fcf68fbc68fa668f8d68f7068f5168f2e68f0,
        0x968ee068eb568e8768e5668e2268deb68db268d7668d3768cf668cb268c6c68c,
        0x2368bd868b8b68b3b68ae968a9568a3e689e66898c68930688d1688716880f68,
        0x7ac68746686df686766860c685a168533684c568455683e468371682fd682896,
        0x82136819c68123680aa6803067fb567f3967ebd67e3f67dc167d4267cc367c43,
        0x67bc267b4067abe67a3c679b967935678b26782d677a9677246769f676196759,
        0x36750d67487674016737a672f46726d671e66715f670d86705066fc966f4266e,
        0xbb66e3466dac66d2566c9e66c1766b9066b0966a83669fc66975668ef6686966,
        0x7e36675d666d866652665cd66548664c36643e663ba66336662b26622e661ab6,
        0x6128660a56602265fa065f1e65e9c65e1b65d9a65d1965c9965c1865b9865b19,
        0x65a9a65a1b6599c6591e658a065822657a565728656ab6562f655b365538654b,
        0xd65442653c76534d652d36525a651e065168650ef6507764fff64f8864f1164e,
        0x9a64e2464dae64d3964cc364c4e64bda64b6664af264a7e64a0b649996492664,
        0x8b464842647d164760646ef6467f6460f645a064530644c164453643e5643776,
        0x43096429c6422f641c364157640eb6407f6401463faa63f3f63ed563e6b63e02,
        0x63d9963d3063cc763c5f63bf763b9063b2963ac263a5b639f56398f6392a638c,
        0x46385f637fb6379763733636cf6366c63608635a663543634e16347f6341e633,
        0xbd6335c632fb6329b6323b631db6317b6311c630bd6305f6300162fa362f4562,
        0xee762e8a62e2e62dd162d7562d1962cbd62c6262c0662bab62b5162af662a9c6,
        0x2a43629e96299062937628de628866282d627d56277e62726626cf6267862622,
        0x625cb625756251f624ca624746241f623ca6237662321622cd6227962226621d,
        0x26217f6212c620da620876203561fe361f9161f4061eee61e9d61e4d61dfc61d,
        0xac61d5c61d0c61cbc61c6d61c1e61bcf61b8061b3161ae361a9561a47619f961,
        0x9ac6195f61912618c5618786182c617e06179461748616fd616b2616676161c6,
        0x15d1615876153c614f2614a86145f61415613cc613836133a612f1612a961261,
        0x61219611d16118961142610fa610b36106c6102660fdf60f9960f5360f0d60ec,
        0x760e8260e3c60df760db260d6d60d2860ce460ca060c5c60c1860bd460b9060b,
        0x4d60b0a60ac760a8460a41609ff609bc6097a60938608f6608b5608736083260,
        0x7f1607b06076f6072e606ee606ae6066e6062e605ee605ae6056f6052f604f06,
        0x04b16047360434603f5603b7603796033b602fd602bf602826024460207601ca,
        0x6018d6015060114600d76009b6005f600235ffe75ffab5ff705ff345fef95feb,
        0xe5fe835fe485fe0e5fdd35fd995fd5f5fd255fceb5fcb15fc775fc3e5fc045fb,
        0xcb5fb925fb595fb215fae85faaf5fa775fa3f5fa075f9cf5f9975f95f5f9285f,
        0x8f05f8b95f8825f84b5f8145f7de5f7a75f7715f73a5f7045f6ce5f6985f6635,
        0xf62d5f5f75f5c25f58d5f5585f5235f4ee5f4b95f4855f4505f41c5f3e85f3b4,
        0x5f3805f34c5f3185f2e55f2b15f27e5f24b5f2185f1e55f1b25f17f5f14d5f11,
        0xa5f0e85f0b65f0835f0525f0205efee5efbc5ef8b5ef5a5ef285eef75eec65ee,
        0x955ee655ee345ee045edd35eda35ed735ed435ed135ece35ecb35ec845ec545e,
        0xc255ebf65ebc65eb975eb695eb3a5eb0b5eadd5eaae5ea805ea525ea245e9f65,
        0xe9c85e99a5e96c5e93f5e9115e8e45e8b75e88a5e85d5e8305e8035e7d65e7aa,
        0x5e77d5e7515e7255e6f95e6cd5e6a15e6755e6495e61e5e5f25e5c75e59c5e57,
        0x05e5455e51a5e4f05e4c55e49a5e4705e4455e41b5e3f15e3c75e39d5e3735e3,
        0x495e31f5e2f65e2cc5e2a35e2795e2505e2275e1fe5e1d55e1ac5e1845e15b5e,
        0x1335e10a5e0e25e0ba5e0925e06a5e0425e01a5dff25dfcb5dfa35df7c5df555,
        0xdf2d5df065dedf5deb85de925de6b5de445de1e5ddf75ddd15ddab5dd855dd5f,
        0x5dd395dd135dced5dcc75dca25dc7c5dc575dc325dc0c5dbe75dbc25db9d5db7,
        0x95db545db2f5db0b5dae65dac25da9e5da7a5da565da325da0e5d9ea5d9c65d9,
        0xa35d97f5d95c5d9385d9155d8f25d8cf5d8ac5d8895d8665d8445d8215d7fe5d,
        0x7dc5d7ba5d7975d7755d7535d7315d70f5d6ee5d6cc5d6aa5d6895d6675d6465,
        0xd6255d6045d5e25d5c15d5a15d5805d55f5d53e5d51e5d4fd5d4dd5d4bd5d49c,
        0x5d47c5d45c5d43c5d41c5d3fd5d3dd5d3bd5d39e5d37e5d35f5d3405d3215d30,
        0x25d2e35d2c45d2a55d2865d2685d2495d22a5d20c5d1ee5d1d05d1b15d1935d1,
        0x755d1575d13a5d11c5d0fe5d0e15d0c35d0a65d0895d06b5d04e5d0315d0145c,
        0xff75cfdb5cfbe5cfa15cf855cf685cf4c5cf305cf135cef75cedb5cebf5cea35,
        0xce875ce6c5ce505ce355ce195cdfe5cde25cdc75cdac5cd915cd765cd5b5cd40,
        0x5cd265cd0b5ccf05ccd65ccbb5cca15cc875cc6d5cc535cc395cc1f5cc055cbe,
        0xb5cbd25cbb85cb9e5cb855cb6c5cb525cb395cb205cb075caee5cad55cabd5ca,
        0xa45ca8b5ca735ca5a5ca425ca2a5ca115c9f95c9e15c9c95c9b15c9995c9825c,
        0x96a5c9525c93b5c9245c90c5c8f55c8de5c8c75c8b05c8995c8825c86b5c8545,
        0xc83e5c8275c8115c7fa5c7e45c7ce5c7b85c7a25c78c5c7765c7605c74a5c735,
        0x5c71f5c70a5c6f45c6df5c6ca5c6b45c69f5c68a5c6755c6605c64c5c6375c62,
        0x25c60e5c5f95c5e55c5d15c5bc5c5a85c5945c5805c56c5c5585c5455c5315c5,
        0x1d5c50a5c4f65c4e35c4d05c4bd5c4a95c4965c4835c4715c45e5c44b5c4385c,
        0x4265c4135c4015c3ef5c3dc5c3ca5c3b85c3a65c3945c3825c3705c35f5c34d5,
        0xc33c5c32a5c3195c3075c2f65c2e55c2d45c2c35c2b25c2a15c2915c2805c26f,
        0x5c25f5c24e5c23e5c22e5c21e5c20d5c1fd5c1ee5c1de5c1ce5c1be5c1af5c19,
        0xf5c18f5c1805c1715c1625c1525c1435c1345c1255c1175c1085c0f95c0eb5c0,
        0xdc5c0ce5c0bf5c0b15c0a35c0955c0875c0795c06b5c05d5c04f5c0425c0345c,
        0x0275c0195c00c5bfff5bff25bfe55bfd85bfcb5bfbe5bfb15bfa55bf985bf8c5,
        0xbf7f5bf735bf675bf5a5bf4e5bf425bf365bf2b5bf1f5bf135bf085befc5bef1,
        0x5bee55beda5becf5bec45beb95beae5bea35be985be8d5be835be785be6e5be6,
        0x45be595be4f5be455be3b5be315be275be1d5be145be0a5be015bdf75bdee5bd,
        0xe55bddb5bdd25bdc95bdc05bdb85bdaf5bda65bd9d5bd955bd8d5bd845bd7c5b,
        0xd745bd6c5bd645bd5c5bd545bd4c5bd455bd3d5bd365bd2e5bd275bd205bd185,
        0xbd115bd0a5bd045bcfd5bcf65bcef5bce95bce35bcdc5bcd65bcd05bcca5bcc4,
        0x5bcbe5bcb85bcb25bcac5bca75bca15bc9c5bc975bc925bc8c5bc875bc825bc7,
        0xe5bc795bc745bc705bc6b5bc675bc625bc5e5bc5a5bc565bc525bc4e5bc4a5bc,
        0x475bc435bc405bc3c5bc395bc365bc335bc305bc2d5bc2a5bc275bc245bc225b,
        0xc1f5bc1d5bc1b5bc185bc165bc145bc125bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc065bc055bc045bc045bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 132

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
        checkHeight grid (reachTick 79 132) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 132 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 132 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 132 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 132 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 132 :=
    scanned valid (by decide +kernel)

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 79 132 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P132
