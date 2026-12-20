import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P124

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000066fff66ffd66ffa66ff666ff066fe966fe066fd766fcc66fc066fb366fa,
        0x466f9466f8366f7166f5d66f4866f3366f1b66f0366eea66ecf66eb366e9666e,
        0x7866e5966e3966e1766df566dd166dad66d8766d6066d3966d1066ce666cbb66,
        0xc8f66c6366c3566c0666bd766ba666b7566b4266b0f66adb66aa666a7066a3a6,
        0x6a02669ca66991669576691d668e1668a5668686682b667ed667ae6676e6672e,
        0x666ed666ac6666966627665e36659f6655b66516664d06648a66444663fc663b,
        0x56636d66324662db6629166247661fd661b2661676611b660cf660836603665f,
        0xe965f9b65f4d65eff65eb165e6265e1365dc365d7465d2465cd365c8365c3265,
        0xbe165b9065b3f65aed65a9b65a49659f7659a565952658ff658ac65859658066,
        0x57b36575f6570c656b86566465610655bc6556865514654c06546b65417653c2,
        0x6536e65319652c4652706521b651c6651716511c650c8650736501e64fc964f7,
        0x464f1f64eca64e7564e2064dcb64d7664d2264ccd64c7864c2364bce64b7a64b,
        0x2564ad164a7c64a27649d36497f6492a648d6648826482e647da647866473264,
        0x6de6468a64636645e36458f6453c644e96449564442643ef6439c64349642f76,
        0x42a464252641ff641ad6415b64109640b7640656401363fc163f7063f1e63ecd,
        0x63e7c63e2b63dda63d8963d3963ce863c9863c4863bf763ba763b5863b0863ab,
        0x863a6963a19639ca6397b6392c638dd6388f63840637f2637a46375663708636,
        0xba6366c6361f635d16358463537634ea6349d6345163404633b86336b6331f63,
        0x2d3632886323c631f1631a56315a6310f630c4630796302f62fe462f9a62f506,
        0x2f0662ebc62e7362e2962de062d9662d4d62d0462cbc62c7362c2a62be262b9a,
        0x62b5262b0a62ac262a7b62a33629ec629a56295e62917628d06288a62843627f,
        0xd627b7627716272b626e6626a06265b62616625d16258c6254762502624be624,
        0x7a62436623f2623ae6236a62326622e3622a06225d6221a621d7621946215262,
        0x10f620cd6208b620496200761fc561f8461f4261f0161ec061e7f61e3e61dfe6,
        0x1dbd61d7d61d3d61cfc61cbc61c7d61c3d61bfd61bbe61b7f61b4061b0161ac2,
        0x61a8361a4561a06619c86198a6194c6190e618d0618936185561818617db6179,
        0xe6176161724616e7616ab6166e61632615f6615ba6157e6154361507614cc614,
        0x90614556141a613df613a46136a6132f612f5612bb61280612466120d611d361,
        0x1996116061126610ed610b46107b610426100a60fd160f9860f6060f2860ef06,
        0x0eb860e8060e4860e1160dd960da260d6b60d3460cfd60cc660c8f60c5960c22,
        0x60bec60bb660b7f60b4960b1460ade60aa860a7360a3d60a08609d36099e6096,
        0x960934608ff608cb60896608626082e607fa607c6607926075e6072b606f7606,
        0xc4606906065d6062a605f7605c4605926055f6052d604fa604c8604966046460,
        0x43260400603cf6039d6036b6033a60309602d8602a7602766024560214601e46,
        0x01b3601836015360122600f2600c2600936006360033600045ffd45ffa55ff76,
        0x5ff475ff185fee95feba5fe8c5fe5d5fe2f5fe005fdd25fda45fd765fd485fd1,
        0xa5fcec5fcbf5fc915fc645fc365fc095fbdc5fbaf5fb825fb555fb295fafc5fa,
        0xd05faa35fa775fa4b5fa1f5f9f35f9c75f99b5f96f5f9445f9185f8ed5f8c25f,
        0x8965f86b5f8405f8155f7eb5f7c05f7955f76b5f7405f7165f6ec5f6c25f6985,
        0xf66e5f6445f61a5f5f15f5c75f59e5f5745f54b5f5225f4f95f4d05f4a75f47e,
        0x5f4555f42d5f4045f3dc5f3b35f38b5f3635f33b5f3135f2eb5f2c35f29c5f27,
        0x45f24d5f2255f1fe5f1d75f1b05f1895f1625f13b5f1145f0ed5f0c75f0a05f0,
        0x7a5f0545f02d5f0075efe15efbb5ef955ef705ef4a5ef245eeff5eeda5eeb45e,
        0xe8f5ee6a5ee455ee205edfb5edd65edb15ed8d5ed685ed445ed1f5ecfb5ecd75,
        0xecb35ec8f5ec6b5ec475ec235ec005ebdc5ebb95eb955eb725eb4f5eb2b5eb08,
        0x5eae55eac35eaa05ea7d5ea5a5ea385ea155e9f35e9d15e9ae5e98c5e96a5e94,
        0x85e9265e9045e8e35e8c15e8a05e87e5e85d5e83b5e81a5e7f95e7d85e7b75e7,
        0x965e7755e7555e7345e7135e6f35e6d25e6b25e6925e6725e6525e6325e6125e,
        0x5f25e5d25e5b25e5935e5735e5545e5355e5155e4f65e4d75e4b85e4995e47a5,
        0xe45b5e43d5e41e5e3ff5e3e15e3c35e3a45e3865e3685e34a5e32c5e30e5e2f0,
        0x5e2d25e2b55e2975e27a5e25c5e23f5e2215e2045e1e75e1ca5e1ad5e1905e17,
        0x35e1575e13a5e11d5e1015e0e45e0c85e0ac5e0905e0745e0585e03c5e0205e0,
        0x045dfe85dfcc5dfb15df955df7a5df5f5df435df285df0d5def25ded75debc5d,
        0xea15de875de6c5de515de375de1c5de025dde85ddce5ddb35dd995dd7f5dd655,
        0xdd4c5dd325dd185dcff5dce55dccc5dcb25dc995dc805dc675dc4e5dc355dc1c,
        0x5dc035dbea5dbd15dbb95dba05db885db6f5db575db3f5db275db0e5daf65dad,
        0xe5dac75daaf5da975da7f5da685da505da395da225da0a5d9f35d9dc5d9c55d9,
        0xae5d9975d9805d9695d9535d93c5d9265d90f5d8f95d8e25d8cc5d8b65d8a05d,
        0x88a5d8745d85e5d8485d8325d81d5d8075d7f25d7dc5d7c75d7b25d79c5d7875,
        0xd7725d75d5d7485d7335d71f5d70a5d6f55d6e15d6cc5d6b85d6a45d68f5d67b,
        0x5d6675d6535d63f5d62b5d6175d6045d5f05d5dc5d5c95d5b55d5a25d58f5d57,
        0xb5d5685d5555d5425d52f5d51c5d50a5d4f75d4e45d4d25d4bf5d4ad5d49a5d4,
        0x885d4765d4645d4525d4405d42e5d41c5d40a5d3f85d3e75d3d55d3c45d3b25d,
        0x3a15d3905d37f5d36e5d35d5d34c5d33b5d32a5d3195d3085d2f85d2e75d2d75,
        0xd2c75d2b65d2a65d2965d2865d2765d2665d2565d2465d2365d2275d2175d208,
        0x5d1f85d1e95d1da5d1cb5d1bb5d1ac5d19d5d18f5d1805d1715d1625d1545d14,
        0x55d1375d1285d11a5d10c5d0fe5d0f05d0e25d0d45d0c65d0b85d0aa5d09d5d0,
        0x8f5d0825d0745d0675d05a5d04c5d03f5d0325d0255d0185d00c5cfff5cff25c,
        0xfe65cfd95cfcd5cfc05cfb45cfa85cf9c5cf905cf845cf785cf6c5cf605cf545,
        0xcf495cf3d5cf325cf265cf1b5cf105cf055cefa5ceef5cee45ced95cece5cec3,
        0x5ceb95ceae5cea45ce995ce8f5ce855ce7b5ce715ce675ce5d5ce535ce495ce3,
        0xf5ce365ce2c5ce235ce195ce105ce075cdfe5cdf55cdec5cde35cdda5cdd15cd,
        0xc85cdc05cdb75cdaf5cda65cd9e5cd965cd8e5cd865cd7e5cd765cd6e5cd665c,
        0xd5f5cd575cd505cd485cd415cd3a5cd325cd2b5cd245cd1d5cd175cd105cd095,
        0xcd025ccfc5ccf55ccef5cce95cce35ccdc5ccd65ccd05ccca5ccc55ccbf5ccb9,
        0x5ccb45ccae5cca95cca45cc9e5cc995cc945cc8f5cc8a5cc855cc815cc7c5cc7,
        0x75cc735cc6f5cc6a5cc665cc625cc5e5cc5a5cc565cc525cc4e5cc4b5cc475cc,
        0x445cc405cc3d5cc3a5cc375cc345cc315cc2e5cc2b5cc285cc265cc235cc215c,
        0xc1e5cc1c5cc1a5cc185cc165cc145cc125cc105cc0f5cc0d5cc0c5cc0a5cc095,
        0xcc085cc075cc055cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6700066ffe66ffc66ff866ff366fec66fe566fdc66fd166fc666fb966fab66f9,
        0xc66f8c66f7a66f6766f5366f3e66f2766f0f66ef666edc66ec166ea566e8766e,
        0x6966e4966e2866e0666de366dbf66d9a66d7466d4c66d2466cfb66cd066ca566,
        0xc7966c4c66c1d66bee66bbe66b8d66b5b66b2966af566ac066a8b66a5566a1e6,
        0x69e6669ad669746693a668ff668c3668876684a6680c667cd6678e6674e6670d,
        0x666cc6668a6664866605665c16657d66538664f3664ad6646766420663d86639,
        0x166348662ff662b66626c66222661d76618c66141660f5660a96605c6600f65f,
        0xc265f7465f2665ed865e8965e3a65deb65d9b65d4c65cfb65cab65c5b65c0a65,
        0xbb965b6765b1665ac465a7265a20659ce6597b65929658d66588365830657dc6,
        0x578965736656e26568e6563a655e6655926553e654ea6549565441653ed65398,
        0x65343652ef6529a65245651f06519c65147650f26509d6504864ff364f9e64f4,
        0x964ef464e9f64e4b64df664da164d4c64cf764ca264c4d64bf964ba464b4f64a,
        0xfb64aa664a52649fd649a96495464900648ac6485864804647b06475c6470864,
        0x6b4646606460d645b96456664512644bf6446c64419643c66437364320642cd6,
        0x427b64228641d66418464132640e06408e6403c63fea63f9963f4763ef663ea5,
        0x63e5363e0363db263d6163d1063cc063c7063c1f63bcf63b7f63b3063ae063a9,
        0x063a41639f2639a36395463905638b66386763819637cb6377d6372f636e1636,
        0x9363645635f8635ab6355d63510634c4634776342a633de6339263345632f963,
        0x2ae6326263216631cb6318063135630ea6309f630546300a62fbf62f7562f2b6,
        0x2ee162e9762e4e62e0462dbb62d7262d2962ce062c9762c4f62c0662bbe62b76,
        0x62b2e62ae662a9e62a5762a10629c8629816293a628f4628ad6286762820627d,
        0xa627946274e62709626c36267e62638625f3625ae6256962525624e06249c624,
        0x5862413623d06238c6234862305622c16227e6223b621f8621b5621736213062,
        0x0ee620ac6206a6202861fe661fa561f6361f2261ee161ea061e5f61e1e61ddd6,
        0x1d9d61d5d61d1c61cdc61c9d61c5d61c1d61bde61b9e61b5f61b2061ae161aa2,
        0x61a6461a25619e7619a96196b6192d618ef618b16187461836617f9617bc6177,
        0xf6174261706616c96168d6165061614615d86159c6156061525614e9614ae614,
        0x7361438613fd613c2613876134c61312612d86129d6126361229611f0611b661,
        0x17c611436110a610d1610986105f6102660fed60fb560f7c60f4460f0c60ed46,
        0x0e9c60e6460e2d60df560dbe60d8660d4f60d1860ce160cab60c7460c3d60c07,
        0x60bd160b9a60b6460b2e60af960ac360a8d60a5860a23609ed609b8609836094,
        0xf6091a608e5608b16087c6084860814607e0607ac607786074460711606dd606,
        0xaa606776064460611605de605ab605786054660514604e1604af6047d6044b60,
        0x419603e7603b6603846035360321602f0602bf6028e6025d6022d601fc601cb6,
        0x019b6016b6013a6010a600da600ab6007b6004b6001c5ffec5ffbd5ff8d5ff5e,
        0x5ff2f5ff005fed25fea35fe745fe465fe175fde95fdbb5fd8d5fd5f5fd315fd0,
        0x35fcd65fca85fc7a5fc4d5fc205fbf35fbc65fb995fb6c5fb3f5fb125fae65fa,
        0xba5fa8d5fa615fa355fa095f9dd5f9b15f9855f95a5f92e5f9035f8d75f8ac5f,
        0x8815f8565f82b5f8005f7d55f7ab5f7805f7565f72b5f7015f6d75f6ad5f6835,
        0xf6595f62f5f6055f5dc5f5b25f5895f5605f5365f50d5f4e45f4bb5f4925f46a,
        0x5f4415f4185f3f05f3c85f39f5f3775f34f5f3275f2ff5f2d75f2b05f2885f26,
        0x05f2395f2125f1ea5f1c35f19c5f1755f14e5f1275f1015f0da5f0b45f08d5f0,
        0x675f0415f01a5eff45efce5efa85ef835ef5d5ef375ef125eeec5eec75eea25e,
        0xe7c5ee575ee325ee0d5ede95edc45ed9f5ed7b5ed565ed325ed0d5ece95ecc55,
        0xeca15ec7d5ec595ec355ec115ebee5ebca5eba75eb845eb605eb3d5eb1a5eaf7,
        0x5ead45eab15ea8e5ea6c5ea495ea265ea045e9e25e9bf5e99d5e97b5e9595e93,
        0x75e9155e8f45e8d25e8b05e88f5e86d5e84c5e82b5e80a5e7e85e7c75e7a75e7,
        0x865e7655e7445e7245e7035e6e35e6c25e6a25e6825e6625e6425e6225e6025e,
        0x5e25e5c25e5a35e5835e5645e5445e5255e5065e4e75e4c75e4a95e48a5e46b5,
        0xe44c5e42d5e40f5e3f05e3d25e3b35e3955e3775e3595e33b5e31d5e2ff5e2e1,
        0x5e2c45e2a65e2885e26b5e24d5e2305e2135e1f65e1d95e1bc5e19f5e1825e16,
        0x55e1485e12c5e10f5e0f35e0d65e0ba5e09e5e0825e0665e04a5e02e5e0125df,
        0xf65dfda5dfbf5dfa35df885df6c5df515df365df1b5deff5dee45deca5deaf5d,
        0xe945de795de5f5de445de2a5de0f5ddf55dddb5ddc05dda65dd8c5dd725dd595,
        0xdd3f5dd255dd0b5dcf25dcd85dcbf5dca65dc8c5dc735dc5a5dc415dc285dc0f,
        0x5dbf65dbde5dbc55dbac5db945db7b5db635db4b5db335db1a5db025daea5dad,
        0x35dabb5daa35da8b5da745da5c5da455da2d5da165d9ff5d9e75d9d05d9b95d9,
        0xa25d98c5d9755d95e5d9475d9315d91a5d9045d8ee5d8d75d8c15d8ab5d8955d,
        0x87f5d8695d8535d83d5d8285d8125d7fc5d7e75d7d25d7bc5d7a75d7925d77d5,
        0xd7685d7535d73e5d7295d7145d7005d6eb5d6d75d6c25d6ae5d6995d6855d671,
        0x5d65d5d6495d6355d6215d60d5d5fa5d5e65d5d35d5bf5d5ac5d5985d5855d57,
        0x25d55f5d54c5d5395d5265d5135d5005d4ee5d4db5d4c85d4b65d4a45d4915d4,
        0x7f5d46d5d45b5d4495d4375d4255d4135d4015d3f05d3de5d3cd5d3bb5d3aa5d,
        0x3985d3875d3765d3655d3545d3435d3325d3215d3115d3005d2f05d2df5d2cf5,
        0xd2be5d2ae5d29e5d28e5d27e5d26e5d25e5d24e5d23e5d22f5d21f5d2105d200,
        0x5d1f15d1e15d1d25d1c35d1b45d1a55d1965d1875d1785d16a5d15b5d14c5d13,
        0xe5d1305d1215d1135d1055d0f75d0e95d0db5d0cd5d0bf5d0b15d0a35d0965d0,
        0x885d07b5d06d5d0605d0535d0465d0395d02c5d01f5d0125d0055cff85cfec5c,
        0xfdf5cfd35cfc65cfba5cfae5cfa25cf965cf8a5cf7e5cf725cf665cf5a5cf4f5,
        0xcf435cf385cf2c5cf215cf155cf0a5ceff5cef45cee95cede5ced45cec95cebe,
        0x5ceb45cea95ce9f5ce945ce8a5ce805ce765ce6c5ce625ce585ce4e5ce445ce3,
        0xb5ce315ce275ce1e5ce155ce0b5ce025cdf95cdf05cde75cdde5cdd55cdcd5cd,
        0xc45cdbc5cdb35cdab5cda25cd9a5cd925cd8a5cd825cd7a5cd725cd6a5cd635c,
        0xd5b5cd535cd4c5cd455cd3d5cd365cd2f5cd285cd215cd1a5cd135cd0c5cd065,
        0xccff5ccf95ccf25ccec5cce65ccdf5ccd95ccd35cccd5ccc85ccc25ccbc5ccb7,
        0x5ccb15ccac5cca65cca15cc9c5cc975cc925cc8d5cc885cc835cc7e5cc7a5cc7,
        0x55cc715cc6c5cc685cc645cc605cc5c5cc585cc545cc505cc4d5cc495cc455cc,
        0x425cc3f5cc3b5cc385cc355cc325cc2f5cc2c5cc2a5cc275cc245cc225cc1f5c,
        0xc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc0a5cc085,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 124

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
        checkHeight grid (reachTick 83 124) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 124 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 124 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 124 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 124 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 124 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P124
