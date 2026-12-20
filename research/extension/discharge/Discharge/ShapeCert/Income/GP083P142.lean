import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P142

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006b7fd6b7f46b7e56b7d06b7b56b7956b76e6b7426b7106b6d96b69c6b65,
        0xa6b6126b5c66b5746b51d6b4c26b4626b3fd6b3946b3276b2b66b2416b1c76b1,
        0x4a6b0ca6b0466afbf6af356aea76ae176ad846acef6ac576abbc6ab206aa816a,
        0x9e06a93e6a8996a7f36a74b6a6a36a5f86a54c6a49f6a3f26a3436a2936a1e26,
        0xa1316a07f69fcc69f1969e6569db169cfd69c4869b9369ade69a2969973698be,
        0x69808697536969e695e9695346947f693ca6931669262691ae690fb6904868f9,
        0x568ee368e3168d8068ccf68c1f68b6f68abf68a1068962688b4688076875a686,
        0xae6860368558684ad684046835a682b26820a68163680bd6801767f7167ecd67,
        0xe2967d8567ce367c4167ba067aff67a5f679c06792167883677e667749676ad6,
        0x761267577674dd67444673ab673136727c671e56714f670ba6702566f9166efd,
        0x66e6a66dd866d4766cb666c2566b9666b0766a78669ea6695d668d166845667b,
        0x96672f666a56661b665926650a66482663fb66374662ee66269661e46615f660,
        0xdc6605865fd665f5465ed265e5165dd065d5165cd165c5265bd465b5665ad965,
        0xa5c659e065964658e96586e657f46577a6570165689656106559965521654ab6,
        0x5434653be65349652d465260651ec6517965105650936502164faf64f3e64ecd,
        0x64e5d64ded64d7e64d0e64ca064c3264bc464b5764aea64a7d64a11649a56493,
        0xa648cf64865647fb6479164728646bf64657645ef6458764520644b964452643,
        0xec6438664321642bc64257641f36418f6412b640c8640656400263fa063f3e63,
        0xedd63e7c63e1b63dba63d5a63cfa63c9b63c3c63bdd63b7f63b2063ac363a656,
        0x3a08639ab6394f638f2638966383b637e0637856372a636d0636766361c635c2,
        0x6356963510634b86346063408633b06335963301632ab63254631fe631a86315,
        0x2630fd630a86305362ffe62faa62f5662f0262eaf62e5b62e0862db662d6362d,
        0x1162cbf62c6d62c1c62bcb62b7a62b2962ad962a8962a39629e96299a6294a62,
        0x8fc628ad6285e62810627c26277562727626da6268d62640625f3625a76255b6,
        0x250f624c4624786242d623e2623976234d62302622b86226f62225621db62192,
        0x6214962101620b8620706202761fe061f9861f5061f0961ec261e7b61e3461de,
        0xe61da861d6261d1c61cd661c9061c4b61c0661bc161b7d61b3861af461ab061a,
        0x6c61a28619e4619a16195e6191b618d8618966185361811617cf6178d6174b61,
        0x70a616c9616876164761606615c5615856154561504614c56148561445614066,
        0x13c761388613496130a612cc6128d6124f61211611d361196611586111b610de,
        0x610a1610646102760feb60fae60f7260f3660efa60ebe60e8360e4760e0c60dd,
        0x160d9660d5b60d2160ce660cac60c7260c3860bfe60bc460b8b60b5160b1860a,
        0xdf60aa660a6d60a35609fc609c46098b609536091c608e4608ac608756083d60,
        0x806607cf60798607616072b606f4606be60688606526061c605e6605b06057b6,
        0x054560510604db604a6604716043c60408603d36039f6036b6033760303602cf,
        0x6029c602686023560202601ce6019b601696013660103600d16009e6006c6003,
        0xa600085ffd65ffa55ff735ff425ff105fedf5feae5fe7d5fe4c5fe1c5fdeb5fd,
        0xba5fd8a5fd5a5fd2a5fcfa5fcca5fc9a5fc6b5fc3b5fc0c5fbdc5fbad5fb7e5f,
        0xb4f5fb215faf25fac35fa955fa675fa385fa0a5f9dc5f9ae5f9815f9535f9265,
        0xf8f85f8cb5f89e5f8715f8445f8175f7ea5f7be5f7915f7655f7385f70c5f6e0,
        0x5f6b45f6885f65d5f6315f6065f5da5f5af5f5845f5595f52e5f5035f4d85f4a,
        0xd5f4835f4585f42e5f4045f3da5f3b05f3865f35c5f3325f3095f2df5f2b65f2,
        0x8d5f2645f23a5f2125f1e95f1c05f1975f16f5f1465f11e5f0f65f0ce5f0a65f,
        0x07e5f0565f02e5f0065efdf5efb75ef905ef695ef425ef1b5eef45eecd5eea65,
        0xee805ee595ee335ee0c5ede65edc05ed9a5ed745ed4e5ed285ed035ecdd5ecb8,
        0x5ec925ec6d5ec485ec235ebfe5ebd95ebb45eb8f5eb6b5eb465eb225eafd5ead,
        0x95eab55ea915ea6d5ea495ea255ea025e9de5e9bb5e9975e9745e9515e92e5e9,
        0x0b5e8e85e8c55e8a25e8805e85d5e83a5e8185e7f65e7d45e7b25e78f5e76e5e,
        0x74c5e72a5e7085e6e75e6c55e6a45e6835e6615e6405e61f5e5fe5e5dd5e5bd5,
        0xe59c5e57b5e55b5e53a5e51a5e4fa5e4da5e4ba5e49a5e47a5e45a5e43a5e41b,
        0x5e3fb5e3dc5e3bc5e39d5e37e5e35f5e3405e3215e3025e2e35e2c45e2a65e28,
        0x75e2695e24b5e22c5e20e5e1f05e1d25e1b45e1965e1795e15b5e13d5e1205e1,
        0x025e0e55e0c85e0ab5e08e5e0715e0545e0375e01a5dffe5dfe15dfc55dfa85d,
        0xf8c5df705df535df375df1b5deff5dee45dec85deac5de915de755de5a5de3e5,
        0xde235de085dded5ddd25ddb75dd9c5dd815dd675dd4c5dd325dd175dcfd5dce3,
        0x5dcc85dcae5dc945dc7a5dc605dc475dc2d5dc135dbfa5dbe05dbc75dbae5db9,
        0x45db7b5db625db495db305db175daff5dae65dacd5dab55da9d5da845da6c5da,
        0x545da3c5da245da0c5d9f45d9dc5d9c45d9ad5d9955d97e5d9665d94f5d9385d,
        0x9215d9095d8f35d8dc5d8c55d8ae5d8975d8815d86a5d8545d83d5d8275d8115,
        0xd7fb5d7e55d7cf5d7b95d7a35d78d5d7785d7625d74d5d7375d7225d70c5d6f7,
        0x5d6e25d6cd5d6b85d6a35d68f5d67a5d6655d6515d63c5d6285d6135d5ff5d5e,
        0xb5d5d75d5c35d5af5d59b5d5875d5735d5605d54c5d5395d5255d5125d4ff5d4,
        0xec5d4d95d4c65d4b35d4a05d48d5d47a5d4685d4555d4435d4305d41e5d40c5d,
        0x3fa5d3e85d3d65d3c45d3b25d3a05d38e5d37d5d36b5d35a5d3485d3375d3265,
        0xd3155d3045d2f35d2e25d2d15d2c05d2af5d29f5d28e5d27e5d26d5d25d5d24d,
        0x5d23d5d22d5d21d5d20d5d1fd5d1ed5d1de5d1ce5d1bf5d1af5d1a05d1915d18,
        0x15d1725d1635d1545d1455d1365d1285d1195d10b5d0fc5d0ee5d0df5d0d15d0,
        0xc35d0b55d0a75d0995d08b5d07d5d06f5d0625d0545d0475d0395d02c5d01f5d,
        0x0125d0055cff85cfeb5cfde5cfd15cfc45cfb85cfab5cf9f5cf925cf865cf7a5,
        0xcf6e5cf625cf565cf4a5cf3e5cf325cf275cf1b5cf105cf045cef95ceee5cee2,
        0x5ced75cecc5cec15ceb75ceac5cea15ce965ce8c5ce815ce775ce6d5ce635ce5,
        0x95ce4e5ce455ce3b5ce315ce275ce1d5ce145ce0a5ce015cdf85cdee5cde55cd,
        0xdc5cdd35cdca5cdc25cdb95cdb05cda85cd9f5cd975cd8e5cd865cd7e5cd765c,
        0xd6e5cd665cd5e5cd565cd4f5cd475cd405cd385cd315cd2a5cd235cd1b5cd145,
        0xcd0e5cd075cd005ccf95ccf35ccec5cce65cce05ccd95ccd35cccd5ccc75ccc1,
        0x5ccbc5ccb65ccb05ccab5cca55cca05cc9b5cc955cc905cc8b5cc865cc815cc7,
        0xd5cc785cc735cc6f5cc6a5cc665cc625cc5e5cc5a5cc565cc525cc4e5cc4a5cc,
        0x475cc435cc405cc3c5cc395cc365cc335cc305cc2d5cc2a5cc275cc255cc225c,
        0xc205cc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc095,
        0xcc085cc075cc065cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6b7fe6b7f86b7ec6b7da6b7c26b7a56b7816b7586b7296b6f46b6ba6b67b6b63,
        0x66b5ec6b59d6b5486b4ef6b4926b4306b3c96b35e6b2ee6b27b6b2046b1896b1,
        0x0a6b0886b0026af7a6aeee6ae5f6adcd6ad396aca26ac096ab6e6aad06aa306a,
        0x98f6a8eb6a8466a79f6a6f76a64d6a5a26a4f66a4486a39a6a2ea6a23a6a1896,
        0xa0d76a02569f7269ebf69e0b69d5669ca269bed69b3869a83699ce6991869863,
        0x697ae696f8696436958e694d96942469370692bc6920869154690a168fee68f3,
        0xc68e8a68dd868d2768c7668bc668b1768a67689b96890b6885d687b068704686,
        0x58685ad6850268458683af683066825e681b6681106806967fc467f1f67e7b67,
        0xdd767d3467c9267bf067b4f67aaf67a0f67970678d26783467797676fb6765f6,
        0x75c46752a67490673f76735f672c7672306719a671046706f66fda66f4766eb4,
        0x66e2166d8f66cfe66c6d66bdd66b4e66abf66a31669a4669176688b667ff6677,
        0x4666e966660665d66654e664c66643e663b766331662ab66226661a16611d660,
        0x9a6601765f9465f1365e9165e1165d9065d1165c9265c1365b9565b1765a9a65,
        0xa1e659a265927658ac65831657b76573e656c56564c655d46555d654e66546f6,
        0x53f9653846530f6529a65226651b26513f650cc6505a64fe864f7664f0564e95,
        0x64e2564db564d4664cd764c6964bfb64b8d64b2064ab364a47649db649706490,
        0x56489a64830647c66475d646f36468b64623645bb64553644ec644856441f643,
        0xb964353642ee6428964225641c06415d640f9640966403363fd163f6f63f0d63,
        0xeac63e4b63dea63d8a63d2a63ccb63c6b63c0c63bae63b4f63af163a9463a366,
        0x39d96397d63920638c4638696380d637b263757636fd636a363649635ef63596,
        0x6353d634e46348c63434633dc633846332d632d66327f63229631d36317d6312,
        0x7630d26307d6302862fd462f8062f2c62ed862e8562e3262ddf62d8c62d3a62c,
        0xe862c9662c4562bf362ba262b5162b0162ab162a6162a11629c1629726292362,
        0x8d46288662837627e96279b6274e62700626b3626666261a625cd62581625356,
        0x24e96249e6245362407623bd6237262328622dd622936224a62200621b76216e,
        0x62125620dc620946204c6200361fbc61f7461f2d61ee561e9e61e5861e1161dc,
        0xb61d8561d3f61cf961cb361c6e61c2961be461b9f61b5a61b1661ad261a8e61a,
        0x4a61a06619c3619806193c618fa618b76187461832617f0617ae6176c6172b61,
        0x6e9616a86166761626615e5615a56156561524614e4614a56146561426613e66,
        0x13a76136861329612eb612ac6126e61230611f2611b46117761139610fc610bf,
        0x61082610456100960fcc60f9060f5460f1860edc60ea160e6560e2a60def60db,
        0x460d7960d3e60d0460cc960c8f60c5560c1b60be160ba760b6e60b3560afc60a,
        0xc260a8a60a5160a18609e0609a86096f6093760900608c860890608596082260,
        0x7eb607b46077d607466070f606d9606a36066d6063760601605cb60595605606,
        0x052b604f5604c06048c6045760422603ee603b960385603516031d602e9602b5,
        0x602826024e6021b601e8601b5601826014f6011d600ea600b860085600536002,
        0x15ffef5ffbe5ff8c5ff5a5ff295fef85fec75fe965fe655fe345fe035fdd35fd,
        0xa25fd725fd425fd125fce25fcb25fc825fc535fc235fbf45fbc55fb965fb675f,
        0xb385fb095fadb5faac5fa7e5fa4f5fa215f9f35f9c55f9985f96a5f93c5f90f5,
        0xf8e25f8b45f8875f85a5f82d5f8005f7d45f7a75f77b5f74e5f7225f6f65f6ca,
        0x5f69e5f6725f6475f61b5f5f05f5c45f5995f56e5f5435f5185f4ed5f4c35f49,
        0x85f46e5f4435f4195f3ef5f3c55f39b5f3715f3475f31e5f2f45f2cb5f2a15f2,
        0x785f24f5f2265f1fd5f1d45f1ac5f1835f15b5f1325f10a5f0e25f0ba5f0925f,
        0x06a5f0425f01a5eff35efcb5efa45ef7d5ef555ef2e5ef075eee05eeba5ee935,
        0xee6c5ee465ee1f5edf95edd35edad5ed875ed615ed3b5ed155ecf05ecca5eca5,
        0x5ec805ec5a5ec355ec105ebeb5ebc65eba25eb7d5eb585eb345eb105eaeb5eac,
        0x75eaa35ea7f5ea5b5ea375ea145e9f05e9cc5e9a95e9865e9625e93f5e91c5e8,
        0xf95e8d65e8b45e8915e86e5e84c5e8295e8075e7e55e7c35e7a05e77f5e75d5e,
        0x73b5e7195e6f85e6d65e6b55e6935e6725e6515e6305e60f5e5ee5e5cd5e5ac5,
        0xe58c5e56b5e54b5e52a5e50a5e4ea5e4ca5e4aa5e48a5e46a5e44a5e42a5e40b,
        0x5e3eb5e3cc5e3ad5e38d5e36e5e34f5e3305e3115e2f35e2d45e2b55e2975e27,
        0x85e25a5e23b5e21d5e1ff5e1e15e1c35e1a55e1875e16a5e14c5e12f5e1115e0,
        0xf45e0d75e0b95e09c5e07f5e0625e0455e0295e00c5dfef5dfd35dfb65df9a5d,
        0xf7e5df615df455df295df0d5def25ded65deba5de9e5de835de675de4c5de315,
        0xde165ddfa5dddf5ddc45ddaa5dd8f5dd745dd595dd3f5dd245dd0a5dcf05dcd5,
        0x5dcbb5dca15dc875dc6d5dc535dc3a5dc205dc075dbed5dbd45dbba5dba15db8,
        0x85db6f5db565db3d5db245db0b5daf25dada5dac15daa95da905da785da605da,
        0x485da305da185da005d9e85d9d05d9b85d9a15d9895d9725d95b5d9435d92c5d,
        0x9155d8fe5d8e75d8d05d8b95d8a35d88c5d8755d85f5d8495d8325d81c5d8065,
        0xd7f05d7da5d7c45d7ae5d7985d7825d76d5d7575d7425d72c5d7175d7025d6ed,
        0x5d6d85d6c35d6ae5d6995d6845d66f5d65b5d6465d6325d61e5d6095d5f55d5e,
        0x15d5cd5d5b95d5a55d5915d57d5d56a5d5565d5435d52f5d51c5d5085d4f55d4,
        0xe25d4cf5d4bc5d4a95d4965d4845d4715d45e5d44c5d43a5d4275d4155d4035d,
        0x3f15d3df5d3cd5d3bb5d3a95d3975d3865d3745d3625d3515d3405d32e5d31d5,
        0xd30c5d2fb5d2ea5d2d95d2c85d2b85d2a75d2975d2865d2765d2655d2555d245,
        0x5d2355d2255d2155d2055d1f55d1e65d1d65d1c65d1b75d1a75d1985d1895d17,
        0xa5d16b5d15c5d14d5d13e5d12f5d1205d1125d1035d0f55d0e65d0d85d0ca5d0,
        0xbc5d0ae5d0a05d0925d0845d0765d0695d05b5d04d5d0405d0335d0255d0185d,
        0x00b5cffe5cff15cfe45cfd75cfcb5cfbe5cfb15cfa55cf995cf8c5cf805cf745,
        0xcf685cf5c5cf505cf445cf385cf2c5cf215cf155cf0a5ceff5cef35cee85cedd,
        0x5ced25cec75cebc5ceb15cea65ce9c5ce915ce875ce7c5ce725ce685ce5e5ce5,
        0x35ce495ce405ce365ce2c5ce225ce195ce0f5ce065cdfc5cdf35cdea5cde15cd,
        0xd85cdcf5cdc65cdbd5cdb55cdac5cda35cd9b5cd935cd8a5cd825cd7a5cd725c,
        0xd6a5cd625cd5a5cd535cd4b5cd435cd3c5cd355cd2d5cd265cd1f5cd185cd115,
        0xcd0a5cd035ccfd5ccf65ccf05cce95cce35ccdc5ccd65ccd05ccca5ccc45ccbe,
        0x5ccb95ccb35ccad5cca85cca25cc9d5cc985cc935cc8e5cc895cc845cc7f5cc7,
        0xa5cc765cc715cc6d5cc685cc645cc605cc5c5cc585cc545cc505cc4c5cc485cc,
        0x455cc415cc3e5cc3b5cc375cc345cc315cc2e5cc2b5cc295cc265cc235cc215c,
        0xc1e5cc1c5cc1a5cc185cc165cc145cc125cc105cc0e5cc0d5cc0b5cc0a5cc095,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 142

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
        checkHeight grid (reachTick 83 142) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 142 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 142 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 142 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 142 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 142 :=
    scanned valid (by decide +kernel)

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 83 142 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P142
