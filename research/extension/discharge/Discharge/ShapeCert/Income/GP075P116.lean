import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P116

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000064fff64ffe64ffb64ff764ff264fec64fe564fdc64fd364fc864fbd64fb,
        0x064fa264f9364f8364f7264f6064f4d64f3964f2464f0e64ef764ede64ec564e,
        0xab64e9064e7364e5664e3864e1964df964dd864db664d9364d6f64d4a64d2564,
        0xcfe64cd764caf64c8664c5c64c3164c0564bd964bac64b7e64b4f64b1f64aef6,
        0x4abe64a8c64a5964a26649f2649bd64987649516491a648e3648ab6487264839,
        0x647fe647c4647886474d64710646d3646966465764619645d96459a645596451,
        0x9644d7644966445364411643ce6438a6434664302642bd6427764232641ec641,
        0xa56415e64117640cf640886403f63ff763fae63f6563f1b63ed163e8763e3d63,
        0xdf263da763d5c63d1063cc463c7863c2c63be063b9363b4663af963aac63a5e6,
        0x3a10639c36397563926638d8638896383b637ec6379d6374e636fe636af63660,
        0x63610635c06357063521634d06348063430633e0633906333f632ef6329e6324,
        0xe631fd631ac6315b6310b630ba630696301862fc762f7662f2562ed462e8362e,
        0x3262de162d9062d3f62cee62c9d62c4c62bfb62baa62b5962b0862ab762a6762,
        0xa16629c56297462923628d36288262831627e16279062740626ef6269f6264f6,
        0x25ff625ae6255e6250e624be6246e6241e623cf6237f6232f622e06229062241,
        0x621f2621a26215362104620b5620666201861fc961f7a61f2c61edd61e8f61e4,
        0x161df361da561d5761d0961cbb61c6e61c2061bd361b8561b3861aeb61a9e61a,
        0x5161a04619b86196b6191f618d2618866183a617ee617a2617576170b616c061,
        0x67461629615de6159361548614fd614b3614686141e613d3613896133f612f56,
        0x12ab6126261218611cf611856113c610f3610aa610626101960fd060f8860f40,
        0x60ef860eb060e6860e2060dd860d9160d4a60d0260cbb60c7460c2d60be760ba,
        0x060b5a60b1360acd60a8760a41609fb609b6609706092b608e5608a06085b608,
        0x16607d26078d6074860704606c06067c60638605f4605b06056d60529604e660,
        0x4a3604606041d603da603976035560312602d06028e6024c6020a601c8601876,
        0x014560104600c36008260041600005ffbf5ff7e5ff3e5fefe5febe5fe7d5fe3e,
        0x5fdfe5fdbe5fd7e5fd3f5fd005fcc15fc825fc435fc045fbc55fb875fb485fb0,
        0xa5facc5fa8e5fa505fa125f9d45f9975f95a5f91c5f8df5f8a25f8655f8285f7,
        0xec5f7af5f7735f7375f6fa5f6be5f6825f6475f60b5f5cf5f5945f5595f51e5f,
        0x4e25f4a85f46d5f4325f3f85f3bd5f3835f3495f30e5f2d45f29b5f2615f2275,
        0xf1ee5f1b45f17b5f1425f1095f0d05f0975f05f5f0265efee5efb65ef7d5ef45,
        0x5ef0d5eed65ee9e5ee665ee2f5edf75edc05ed895ed525ed1b5ece45ecae5ec7,
        0x75ec415ec0a5ebd45eb9e5eb685eb325eafc5eac75ea915ea5c5ea265e9f15e9,
        0xbc5e9875e9525e91e5e8e95e8b45e8805e84c5e8175e7e35e7af5e77b5e7485e,
        0x7145e6e15e6ad5e67a5e6475e6135e5e05e5ae5e57b5e5485e5165e4e35e4b15,
        0xe47f5e44c5e41a5e3e85e3b75e3855e3535e3225e2f05e2bf5e28e5e25d5e22c,
        0x5e1fb5e1ca5e19a5e1695e1395e1085e0d85e0a85e0785e0485e0185dfe85dfb,
        0x95df895df5a5df2a5defb5decc5de9d5de6e5de3f5de115dde25ddb45dd855dd,
        0x575dd295dcfa5dccc5dc9f5dc715dc435dc155dbe85dbbb5db8d5db605db335d,
        0xb065dad95daac5da7f5da535da265d9fa5d9cd5d9a15d9755d9495d91d5d8f15,
        0xd8c55d89a5d86e5d8435d8175d7ec5d7c15d7965d76b5d7405d7155d6eb5d6c0,
        0x5d6955d66b5d6415d6165d5ec5d5c25d5985d56e5d5455d51b5d4f15d4c85d49,
        0xf5d4755d44c5d4235d3fa5d3d15d3a85d37f5d3575d32e5d3065d2dd5d2b55d2,
        0x8d5d2655d23d5d2155d1ed5d1c55d19d5d1765d14e5d1275d1005d0d95d0b15d,
        0x08a5d0635d03d5d0165cfef5cfc95cfa25cf7c5cf555cf2f5cf095cee35cebd5,
        0xce975ce715ce4c5ce265ce015cddb5cdb65cd915cd6b5cd465cd215ccfc5ccd8,
        0x5ccb35cc8e5cc6a5cc455cc215cbfc5cbd85cbb45cb905cb6c5cb485cb245cb0,
        0x15cadd5caba5ca965ca735ca4f5ca2c5ca095c9e65c9c35c9a05c97e5c95b5c9,
        0x385c9165c8f35c8d15c8af5c88c5c86a5c8485c8265c8055c7e35c7c15c7a05c,
        0x77e5c75d5c73b5c71a5c6f95c6d85c6b75c6965c6755c6545c6335c6135c5f25,
        0xc5d25c5b15c5915c5715c5515c5315c5115c4f15c4d15c4b25c4925c4725c453,
        0x5c4345c4145c3f55c3d65c3b75c3985c3795c35a5c33b5c31d5c2fe5c2e05c2c,
        0x15c2a35c2855c2675c2495c22b5c20d5c1ef5c1d15c1b35c1965c1785c15b5c1,
        0x3d5c1205c1035c0e65c0c95c0ac5c08f5c0725c0555c0395c01c5c0005bfe35b,
        0xfc75bfab5bf8e5bf725bf565bf3a5bf1e5bf035bee75becb5beb05be945be795,
        0xbe5e5be425be275be0c5bdf15bdd65bdbb5bda15bd865bd6b5bd515bd365bd1c,
        0x5bd025bce85bccd5bcb35bc995bc805bc665bc4c5bc325bc195bbff5bbe65bbc,
        0xc5bbb35bb9a5bb815bb685bb4f5bb365bb1d5bb045baec5bad35babb5baa25ba,
        0x8a5ba725ba595ba415ba295ba115b9f95b9e25b9ca5b9b25b99b5b9835b96c5b,
        0x9545b93d5b9265b90f5b8f85b8e15b8ca5b8b35b89c5b8865b86f5b8595b8425,
        0xb82c5b8165b7ff5b7e95b7d35b7bd5b7a85b7925b77c5b7665b7515b73b5b726,
        0x5b7115b6fb5b6e65b6d15b6bc5b6a75b6925b67d5b6695b6545b63f5b62b5b61,
        0x65b6025b5ee5b5da5b5c65b5b25b59e5b58a5b5765b5625b54f5b53b5b5285b5,
        0x145b5015b4ee5b4da5b4c75b4b45b4a15b48e5b47c5b4695b4565b4445b4315b,
        0x41f5b40c5b3fa5b3e85b3d65b3c45b3b25b3a05b38e5b37d5b36b5b3595b3485,
        0xb3375b3255b3145b3035b2f25b2e15b2d05b2bf5b2ae5b29d5b28d5b27c5b26c,
        0x5b25b5b24b5b23b5b22b5b21b5b20b5b1fb5b1eb5b1db5b1cb5b1bc5b1ac5b19,
        0xd5b18d5b17e5b16f5b1605b1515b1425b1335b1245b1155b1075b0f85b0ea5b0,
        0xdb5b0cd5b0be5b0b05b0a25b0945b0865b0785b06a5b05d5b04f5b0425b0345b,
        0x0275b0195b00c5afff5aff25afe55afd85afcb5afbe5afb25afa55af995af8c5,
        0xaf805af745af675af5b5af4f5af435af375af2c5af205af145af095aefd5aef2,
        0x5aee75aedb5aed05aec55aeba5aeaf5aea45ae9a5ae8f5ae845ae7a5ae705ae6,
        0x55ae5b5ae515ae475ae3d5ae335ae295ae1f5ae165ae0c5ae025adf95adf05ad,
        0xe65addd5add45adcb5adc25adb95adb15ada85ad9f5ad975ad8f5ad865ad7e5a,
        0xd765ad6e5ad665ad5e5ad565ad4e5ad475ad3f5ad385ad305ad295ad225ad1b5,
        0xad135ad0d5ad065acff5acf85acf15aceb5ace55acde5acd85acd25accc5acc6,
        0x5acc05acba5acb45acae5aca95aca35ac9e5ac995ac935ac8e5ac895ac845ac7,
        0xf5ac7b5ac765ac715ac6d5ac685ac645ac605ac5c5ac585ac545ac505ac4c5ac,
        0x485ac455ac415ac3e5ac3a5ac375ac345ac315ac2e5ac2b5ac285ac255ac235a,
        0xc205ac1e5ac1c5ac195ac175ac155ac135ac115ac105ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6500064fff64ffc64ff964ff464fef64fe864fe064fd864fce64fc264fb664fa,
        0x964f9b64f8b64f7b64f6964f5764f4364f2f64f1964f0264eea64ed264eb864e,
        0x9d64e8164e6564e4764e2864e0964de864dc764da464d8164d5d64d3864d1264,
        0xceb64cc364c9a64c7164c4664c1b64bef64bc264b9564b6664b3764b0764ad66,
        0x4aa564a7264a3f64a0c649d7649a26496c64936648ff648c76488e648556481b,
        0x647e1647a66476b6472e646f2646b46467664638645f9645ba6457a64539644f,
        0x8644b76447564432643ef643ac6436864324642df6429a642546420f641c8641,
        0x826413b640f3640ab640636401b63fd263f8963f4063ef663eac63e6263e1763,
        0xdcc63d8163d3663cea63c9e63c5263c0663bb963b6c63b1f63ad263a8563a376,
        0x39e96399b6394d638ff638b16386263813637c46377563726636d76368763638,
        0x635e86359863548634f8634a86345863408633b86336763317632c6632766322,
        0x5631d46318463133630e2630916304062fef62f9f62f4e62efd62eac62e5b62e,
        0x0a62db962d6862d1762cc662c7562c2462bd362b8262b3162ae062a8f62a3e62,
        0x9ed6299c6294c628fb628aa6285a62809627b96276862718626c762677626276,
        0x25d66258662536624e66249662446623f6623a76235762307622b86226962219,
        0x621ca6217b6212c620dd6208e6203f61ff061fa161f5361f0461eb661e6861e1,
        0xa61dcc61d7e61d3061ce261c9461c4761bf961bac61b5f61b1261ac461a7861a,
        0x2b619de6199161945618f9618ac6186061814617c86177d61731616e56169a61,
        0x64f61603615b86156d61522614d86148d61443613f8613ae613646131a612d06,
        0x12876123d611f3611aa6116161118610cf610866103d60ff560fac60f6460f1c,
        0x60ed460e8c60e4460dfc60db560d6d60d2660cdf60c9860c5160c0a60bc360b7,
        0xd60b3660af060aaa60a6460a1e609d8609936094d60908608c36087e60839607,
        0xf4607af6076b60726606e26069e6065a60616605d26058e6054b60508604c460,
        0x4816043e603fb603b96037660334602f1602af6026d6022b601e9601a8601666,
        0x0125600e3600a260061600205ffdf5ff9f5ff5e5ff1e5fede5fe9d5fe5d5fe1e,
        0x5fdde5fd9e5fd5f5fd1f5fce05fca15fc625fc235fbe45fba65fb675fb295fae,
        0xb5faad5fa6f5fa315f9f35f9b65f9785f93b5f8fe5f8c15f8845f8475f80a5f7,
        0xcd5f7915f7555f7185f6dc5f6a05f6645f6295f5ed5f5b25f5765f53b5f5005f,
        0x4c55f48a5f44f5f4155f3da5f3a05f3665f32b5f2f15f2b85f27e5f2445f20b5,
        0xf1d15f1985f15f5f1265f0ed5f0b45f07b5f0435f00a5efd25ef995ef615ef29,
        0x5eef15eeba5ee825ee4a5ee135eddc5eda55ed6d5ed375ed005ecc95ec925ec5,
        0xc5ec255ebef5ebb95eb835eb4d5eb175eae15eaac5ea765ea415ea0c5e9d75e9,
        0xa25e96d5e9385e9035e8cf5e89a5e8665e8325e7fd5e7c95e7955e7625e72e5e,
        0x6fa5e6c75e6935e6605e62d5e5fa5e5c75e5945e5615e52f5e4fc5e4ca5e4985,
        0xe4655e4335e4015e3cf5e39e5e36c5e33b5e3095e2d85e2a65e2755e2445e213,
        0x5e1e35e1b25e1815e1515e1205e0f05e0c05e0905e0605e0305e0005dfd05dfa,
        0x15df715df425df135dee45deb55de865de575de285ddf95ddcb5dd9c5dd6e5dd,
        0x405dd125dce35dcb65dc885dc5a5dc2c5dbff5dbd15dba45db775db495db1c5d,
        0xaef5dac35da965da695da3c5da105d9e45d9b75d98b5d95f5d9335d9075d8db5,
        0xd8b05d8845d8595d82d5d8025d7d75d7ab5d7805d7555d72b5d7005d6d55d6ab,
        0x5d6805d6565d62c5d6015d5d75d5ad5d5835d55a5d5305d5065d4dd5d4b35d48,
        0xa5d4615d4375d40e5d3e55d3bd5d3945d36b5d3425d31a5d2f15d2c95d2a15d2,
        0x795d2515d2295d2015d1d95d1b15d18a5d1625d13b5d1135d0ec5d0c55d09e5d,
        0x0775d0505d0295d0035cfdc5cfb55cf8f5cf695cf425cf1c5cef65ced05ceaa5,
        0xce845ce5f5ce395ce135cdee5cdc85cda35cd7e5cd595cd345cd0f5ccea5ccc5,
        0x5cca05cc7c5cc575cc335cc0f5cbea5cbc65cba25cb7e5cb5a5cb365cb135cae,
        0xf5cacb5caa85ca845ca615ca3e5ca1b5c9f85c9d55c9b25c98f5c96c5c94a5c9,
        0x275c9045c8e25c8c05c89e5c87b5c8595c8375c8155c7f45c7d25c7b05c78f5c,
        0x76d5c74c5c72b5c7095c6e85c6c75c6a65c6855c6645c6445c6235c6035c5e25,
        0xc5c25c5a15c5815c5615c5415c5215c5015c4e15c4c15c4a25c4825c4635c443,
        0x5c4245c4055c3e55c3c65c3a75c3885c36a5c34b5c32c5c30e5c2ef5c2d15c2b,
        0x25c2945c2765c2585c23a5c21c5c1fe5c1e05c1c25c1a45c1875c1695c14c5c1,
        0x2f5c1115c0f45c0d75c0ba5c09d5c0805c0645c0475c02a5c00e5bff15bfd55b,
        0xfb95bf9c5bf805bf645bf485bf2c5bf115bef55bed95bebe5bea25be875be6b5,
        0xbe505be355be1a5bdff5bde45bdc95bdae5bd935bd795bd5e5bd445bd295bd0f,
        0x5bcf55bcdb5bcc05bca65bc8c5bc735bc595bc3f5bc255bc0c5bbf25bbd95bbc,
        0x05bba75bb8d5bb745bb5b5bb425bb295bb115baf85badf5bac75baae5ba965ba,
        0x7e5ba655ba4d5ba355ba1d5ba055b9ed5b9d65b9be5b9a65b98f5b9775b9605b,
        0x9495b9315b91a5b9035b8ec5b8d55b8bf5b8a85b8915b87a5b8645b84d5b8375,
        0xb8215b80b5b7f45b7de5b7c85b7b25b79d5b7875b7715b75c5b7465b7315b71b,
        0x5b7065b6f15b6dc5b6c65b6b15b69d5b6885b6735b65e5b64a5b6355b6215b60,
        0xc5b5f85b5e45b5d05b5bc5b5a85b5945b5805b56c5b5585b5455b5315b51e5b5,
        0x0a5b4f75b4e45b4d15b4be5b4ab5b4985b4855b4725b4605b44d5b43a5b4285b,
        0x4165b4035b3f15b3df5b3cd5b3bb5b3a95b3975b3855b3745b3625b3515b33f5,
        0xb32e5b31d5b30b5b2fa5b2e95b2d85b2c75b2b65b2a65b2955b2855b2745b264,
        0x5b2535b2435b2335b2235b2135b2035b1f35b1e35b1d35b1c45b1b45b1a55b19,
        0x55b1865b1775b1675b1585b1495b13a5b12b5b11d5b10e5b0ff5b0f15b0e25b0,
        0xd45b0c65b0b75b0a95b09b5b08d5b07f5b0715b0645b0565b0485b03b5b02d5b,
        0x0205b0135b0065aff85afeb5afde5afd25afc55afb85afab5af9f5af925af865,
        0xaf7a5af6d5af615af555af495af3d5af315af265af1a5af0e5af035aef85aeec,
        0x5aee15aed65aecb5aec05aeb55aeaa5ae9f5ae945ae8a5ae7f5ae755ae6a5ae6,
        0x05ae565ae4c5ae425ae385ae2e5ae245ae1a5ae115ae075adfe5adf45adeb5ad,
        0xe25add95add05adc75adbe5adb55adac5ada45ad9b5ad935ad8a5ad825ad7a5a,
        0xd725ad6a5ad625ad5a5ad525ad4a5ad435ad3b5ad345ad2d5ad255ad1e5ad175,
        0xad105ad095ad025acfb5acf55acee5ace85ace15acdb5acd55accf5acc95acc3,
        0x5acbd5acb75acb15acac5aca65aca15ac9b5ac965ac915ac8c5ac875ac825ac7,
        0xd5ac785ac745ac6f5ac6b5ac665ac625ac5e5ac5a5ac565ac525ac4e5ac4a5ac,
        0x465ac435ac3f5ac3c5ac395ac355ac325ac2f5ac2c5ac2a5ac275ac245ac225a,
        0xc1f5ac1d5ac1a5ac185ac165ac145ac125ac105ac0f5ac0d5ac0c5ac0a5ac095,
        0xac085ac065ac055ac045ac045ac035ac025ac015ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 116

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
        checkHeight grid (reachTick 75 116) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 116 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 116 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 116 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P116
