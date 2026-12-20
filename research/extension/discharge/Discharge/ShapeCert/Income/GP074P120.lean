import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P120

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000065fff65ffd65ff965ff365fec65fe365fd865fcc65fbf65faf65f9e65f8,
        0xc65f7865f6365f4c65f3365f1965efe65ee165ec265ea265e8165e5e65e3a65e,
        0x1465ded65dc565d9b65d7065d4365d1665ce765cb665c8565c5265c1e65be965,
        0xbb265b7b65b4265b0865acd65a9165a5465a16659d6659966595565912658cf6,
        0x588b6584665800657b86577165728656de6569465649655fd655b06556265514,
        0x654c56547565425653d4653826532f652dc6528965235651e06518a65134650d,
        0xe650876503064fd864f7f64f2664ecd64e7364e1964dbf64d6464d0864cad64c,
        0x5164bf464b9764b3a64add64a7f64a21649c36496564906648a764848647e964,
        0x78964729646c96466964609645a864548644e76448664425643c464363643016,
        0x42a06423e641dc6417b64119640b76405563ff363f9163f2f63ecd63e6b63e09,
        0x63da763d4563ce363c8163c1f63bbd63b5b63af963a9763a35639d3639726391,
        0x0638ae6384c637eb6378963728636c76366563604635a363542634e163480634,
        0x1f633bf6335e632fe6329d6323d631dd6317d6311d630be6305e62ffe62f9f62,
        0xf4062ee162e8262e2362dc462d6662d0762ca962c4b62bed62b8f62b3262ad46,
        0x2a7762a1a629bc6296062903628a66284a627ee6279262736626da6267e62623,
        0x625c86256d62512624b76245d62402623a86234e622f46229a62241621e86218,
        0xe62135620dd620846202c61fd361f7b61f2361ecc61e7461e1d61dc561d6e61d,
        0x1861cc161c6b61c1461bbe61b6861b1361abd61a6861a13619be619696191461,
        0x8c06186b61817617c3617706171c616c96167661623615d06157d6152b614d96,
        0x148761435613e36139161340612ef6129e6124d611fd611ac6115c6110c610bc,
        0x6106c6101d60fcd60f7e60f2f60ee060e9260e4360df560da760d5960d0b60cb,
        0xe60c7060c2360bd660b8960b3d60af060aa460a5860a0c609c06097460929608,
        0xdd6089260847607fd607b2607686071d606d36068960640605f6605ad6056360,
        0x51a604d16048960440603f8603af603676031f602d8602906024960202601ba6,
        0x01746012d600e6600a060059600135ffcd5ff885ff425fefd5feb75fe725fe2d,
        0x5fde85fda45fd5f5fd1b5fcd75fc935fc4f5fc0b5fbc75fb845fb415fafe5fab,
        0xb5fa785fa355f9f35f9b05f96e5f92c5f8ea5f8a95f8675f8265f7e45f7a35f7,
        0x625f7215f6e15f6a05f6605f61f5f5df5f59f5f5605f5205f4e05f4a15f4625f,
        0x4235f3e45f3a55f3665f3285f2ea5f2ab5f26d5f22f5f1f15f1b45f1765f1395,
        0xf0fc5f0bf5f0825f0455f0085efcc5ef8f5ef535ef175eedb5ee9f5ee635ee28,
        0x5edec5edb15ed765ed3b5ed005ecc55ec8a5ec505ec165ebdb5eba15eb675eb2,
        0xd5eaf45eaba5ea815ea475ea0e5e9d55e99c5e9635e92b5e8f25e8ba5e8815e8,
        0x495e8115e7d95e7a15e76a5e7325e6fb5e6c35e68c5e6555e61e5e5e85e5b15e,
        0x57a5e5445e50e5e4d85e4a15e46c5e4365e4005e3ca5e3955e3605e32b5e2f55,
        0xe2c05e28c5e2575e2225e1ee5e1b95e1855e1515e11d5e0e95e0b55e0825e04e,
        0x5e01b5dfe85dfb45df815df4e5df1b5dee95deb65de845de515de1f5dded5ddb,
        0xb5dd895dd575dd255dcf45dcc25dc915dc605dc2e5dbfd5dbcc5db9c5db6b5db,
        0x3a5db0a5dada5daa95da795da495da195d9e95d9ba5d98a5d95b5d92b5d8fc5d,
        0x8cd5d89e5d86f5d8405d8115d7e25d7b45d7855d7575d7295d6fb5d6cd5d69f5,
        0xd6715d6435d6165d5e85d5bb5d58e5d5615d5335d5075d4da5d4ad5d4805d454,
        0x5d4275d3fb5d3cf5d3a35d3775d34b5d31f5d2f35d2c75d29c5d2705d2455d21,
        0xa5d1ef5d1c45d1995d16e5d1435d1195d0ee5d0c45d0995d06f5d0455d01b5cf,
        0xf15cfc75cf9d5cf745cf4a5cf215cef75cece5cea55ce7c5ce535ce2a5ce015c,
        0xdd95cdb05cd875cd5f5cd375cd0f5cce65ccbe5cc975cc6f5cc475cc1f5cbf85,
        0xcbd05cba95cb825cb5b5cb345cb0d5cae65cabf5ca985ca725ca4b5ca255c9fe,
        0x5c9d85c9b25c98c5c9665c9405c91a5c8f55c8cf5c8aa5c8845c85f5c83a5c81,
        0x45c7ef5c7cb5c7a65c7815c75c5c7385c7135c6ef5c6ca5c6a65c6825c65e5c6,
        0x3a5c6165c5f25c5cf5c5ab5c5885c5645c5415c51e5c4fa5c4d75c4b45c4915c,
        0x46f5c44c5c4295c4075c3e45c3c25c3a05c37d5c35b5c3395c3175c2f65c2d45,
        0xc2b25c2905c26f5c24e5c22c5c20b5c1ea5c1c95c1a85c1875c1665c1455c125,
        0x5c1045c0e45c0c35c0a35c0835c0635c0435c0235c0035bfe35bfc35bfa45bf8,
        0x45bf655bf455bf265bf075bee85bec95beaa5be8b5be6c5be4e5be2f5be115bd,
        0xf25bdd45bdb55bd975bd795bd5b5bd3d5bd1f5bd025bce45bcc65bca95bc8b5b,
        0xc6e5bc515bc345bc175bbfa5bbdd5bbc05bba35bb865bb6a5bb4d5bb315bb145,
        0xbaf85badc5bac05baa45ba885ba6c5ba505ba345ba195b9fd5b9e25b9c65b9ab,
        0x5b9905b9755b95a5b93f5b9245b9095b8ee5b8d45b8b95b89f5b8845b86a5b85,
        0x05b8365b81c5b8025b7e85b7ce5b7b45b79a5b7815b7675b74e5b7355b71b5b7,
        0x025b6e95b6d05b6b75b69e5b6855b66d5b6545b63c5b6235b60b5b5f35b5da5b,
        0x5c25b5aa5b5925b57a5b5625b54b5b5335b51b5b5045b4ed5b4d55b4be5b4a75,
        0xb4905b4795b4625b44b5b4345b41e5b4075b3f05b3da5b3c45b3ad5b3975b381,
        0x5b36b5b3555b33f5b3295b3135b2fe5b2e85b2d35b2bd5b2a85b2935b27e5b26,
        0x95b2545b23f5b22a5b2155b2005b1ec5b1d75b1c35b1ae5b19a5b1865b1725b1,
        0x5e5b14a5b1365b1225b10e5b0fb5b0e75b0d45b0c05b0ad5b09a5b0865b0735b,
        0x0605b04d5b03b5b0285b0155b0035aff05afde5afcb5afb95afa75af955af835,
        0xaf715af5f5af4d5af3b5af2a5af185af065aef55aee45aed35aec15aeb05ae9f,
        0x5ae8e5ae7e5ae6d5ae5c5ae4c5ae3b5ae2b5ae1a5ae0a5adfa5adea5adda5adc,
        0xa5adba5adaa5ad9a5ad8b5ad7b5ad6c5ad5c5ad4d5ad3e5ad2f5ad205ad115ad,
        0x025acf35ace45acd65acc75acb95acaa5ac9c5ac8e5ac805ac715ac635ac565a,
        0xc485ac3a5ac2c5ac1f5ac115ac045abf75abe95abdc5abcf5abc25abb55aba85,
        0xab9c5ab8f5ab825ab765ab695ab5d5ab515ab455ab395ab2d5ab215ab155ab09,
        0x5aafe5aaf25aae65aadb5aad05aac45aab95aaae5aaa35aa985aa8e5aa835aa7,
        0x85aa6e5aa635aa595aa4e5aa445aa3a5aa305aa265aa1c5aa125aa095a9ff5a9,
        0xf55a9ec5a9e35a9d95a9d05a9c75a9be5a9b55a9ac5a9a45a99b5a9925a98a5a,
        0x9815a9795a9715a9695a9615a9595a9515a9495a9415a93a5a9325a92b5a9235,
        0xa91c5a9155a90e5a9075a9005a8f95a8f25a8ec5a8e55a8df5a8d85a8d25a8cc,
        0x5a8c65a8c05a8ba5a8b45a8ae5a8a85a8a35a89d5a8985a8935a88d5a8885a88,
        0x35a87e5a8795a8755a8705a86c5a8675a8635a85e5a85a5a8565a8525a84e5a8,
        0x4a5a8475a8435a83f5a83c5a8395a8355a8325a82f5a82c5a8295a8275a8245a,
        0x8215a81f5a81c5a81a5a8185a8165a8145a8125a8105a80e5a80d5a80b5a80a5,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6600065ffe65ffb65ff665fef65fe765fde65fd265fc565fb765fa765f9565f8,
        0x265f6d65f5765f3f65f2665f0b65eef65ed165eb265e9265e6f65e4c65e2765e,
        0x0165dd965db065d8565d5a65d2c65cfe65cce65c9e65c6b65c3865c0365bce65,
        0xb9765b5e65b2565aeb65aaf65a7265a35659f6659b66597565933658f1658ad6,
        0x586865822657dc657946574c65703656b96566e65622655d6655896553b654ec,
        0x6549d6544d653fc653ab6535965306652b36525f6520a651b56515f65109650b,
        0x26505b6500464fab64f5364efa64ea064e4664dec64d9164d3664cda64c7e64c,
        0x2264bc664b6964b0c64aae64a50649f26499464935648d76487864818647b964,
        0x759646f96469964639645d86457864517644b664455643f46439364332642d06,
        0x426f6420d641ac6414a640e8640866402463fc263f6063efe63e9c63e3a63dd8,
        0x63d7663d1463cb263c5063bee63b8c63b2a63ac863a6663a04639a263941638d,
        0xf6387d6381c637ba63759636f76369663635635d36357263511634b063450633,
        0xef6338e6332e632cd6326d6320d631ad6314d630ed6308e6302e62fcf62f6f62,
        0xf1062eb162e5262df462d9562d3662cd862c7a62c1c62bbe62b6062b0362aa56,
        0x2a48629eb6298e62931628d5628786281c627c06276462708626ac62651625f5,
        0x6259a6253f624e46248a6242f623d56237b62321622c76226e62214621bb6216,
        0x262109620b06205861fff61fa761f4f61ef761ea061e4861df161d9a61d4361c,
        0xec61c9661c3f61be961b9361b3d61ae861a9261a3d619e8619936193e618ea61,
        0x89561841617ed6179961746616f26169f6164c615f9615a76155461502614b06,
        0x145e6140c613ba6136961318612c66127661225611d46118461134610e461094,
        0x6104460ff560fa660f5760f0860eb960e6b60e1c60dce60d8060d3260ce560c9,
        0x760c4a60bfd60bb060b6360b1660aca60a7e60a32609e66099a6094e60903608,
        0xb86086d60822607d76078d60742606f8606ae606646061b605d1605886053f60,
        0x4f6604ad604646041c603d46038b60343602fc602b46026c60225601de601976,
        0x015060109600c36007d600365fff05ffab5ff655ff1f5feda5fe955fe505fe0b,
        0x5fdc65fd815fd3d5fcf95fcb55fc715fc2d5fbe95fba65fb625fb1f5fadc5fa9,
        0x95fa575fa145f9d25f98f5f94d5f90b5f8c95f8885f8465f8055f7c45f7835f7,
        0x425f7015f6c05f6805f6405f5ff5f5bf5f57f5f5405f5005f4c15f4815f4425f,
        0x4035f3c45f3865f3475f3095f2ca5f28c5f24e5f2105f1d35f1955f1585f11a5,
        0xf0dd5f0a05f0635f0265efea5efad5ef715ef355eef95eebd5ee815ee455ee0a,
        0x5edcf5ed935ed585ed1d5ece25eca85ec6d5ec335ebf85ebbe5eb845eb4a5eb1,
        0x05ead75ea9d5ea645ea2b5e9f15e9b85e9805e9475e90e5e8d65e89d5e8655e8,
        0x2d5e7f55e7bd5e7865e74e5e7165e6df5e6a85e6715e63a5e6035e5cc5e5965e,
        0x55f5e5295e4f35e4bc5e4865e4515e41b5e3e55e3b05e37a5e3455e3105e2db5,
        0xe2a65e2715e23d5e2085e1d45e19f5e16b5e1375e1035e0cf5e09c5e0685e035,
        0x5e0015dfce5df9b5df685df355df025decf5de9d5de6a5de385de065ddd45dda,
        0x25dd705dd3e5dd0c5dcdb5dcaa5dc785dc475dc165dbe55dbb45db835db535db,
        0x225daf25dac15da915da615da315da015d9d15d9a25d9725d9435d9135d8e45d,
        0x8b55d8865d8575d8285d7fa5d7cb5d79d5d76e5d7405d7125d6e45d6b65d6885,
        0xd65a5d62d5d5ff5d5d25d5a45d5775d54a5d51d5d4f05d4c35d4975d46a5d43d,
        0x5d4115d3e55d3b95d38d5d3615d3355d3095d2dd5d2b25d2865d25b5d22f5d20,
        0x45d1d95d1ae5d1835d1595d12e5d1035d0d95d0ae5d0845d05a5d0305d0065cf,
        0xdc5cfb25cf885cf5f5cf355cf0c5cee35ceb95ce905ce675ce3e5ce165cded5c,
        0xdc45cd9c5cd735cd4b5cd235ccfb5ccd25ccaa5cc835cc5b5cc335cc0c5cbe45,
        0xcbbd5cb955cb6e5cb475cb205caf95cad25caac5ca855ca5e5ca385ca115c9eb,
        0x5c9c55c99f5c9795c9535c92d5c9075c8e25c8bc5c8975c8715c84c5c8275c80,
        0x25c7dd5c7b85c7935c76f5c74a5c7255c7015c6dd5c6b85c6945c6705c64c5c6,
        0x285c6045c5e05c5bd5c5995c5765c5525c52f5c50c5c4e95c4c65c4a35c4805c,
        0x45d5c43b5c4185c3f55c3d35c3b15c38f5c36c5c34a5c3285c3065c2e55c2c35,
        0xc2a15c2805c25e5c23d5c21c5c1fa5c1d95c1b85c1975c1775c1565c1355c114,
        0x5c0f45c0d45c0b35c0935c0735c0535c0335c0135bff35bfd35bfb45bf945bf7,
        0x55bf555bf365bf175bef75bed85beb95be9b5be7c5be5d5be3e5be205be015bd,
        0xe35bdc55bda65bd885bd6a5bd4c5bd2e5bd115bcf35bcd55bcb85bc9a5bc7d5b,
        0xc5f5bc425bc255bc085bbeb5bbce5bbb15bb955bb785bb5b5bb3f5bb235bb065,
        0xbaea5bace5bab25ba965ba7a5ba5e5ba425ba275ba0b5b9f05b9d45b9b95b99e,
        0x5b9825b9675b94c5b9315b9175b8fc5b8e15b8c75b8ac5b8925b8775b85d5b84,
        0x35b8295b80f5b7f55b7db5b7c15b7a75b78e5b7745b75b5b7415b7285b70f5b6,
        0xf65b6dd5b6c45b6ab5b6925b6795b6605b6485b62f5b6175b5ff5b5e65b5ce5b,
        0x5b65b59e5b5865b56e5b5575b53f5b5275b5105b4f85b4e15b4ca5b4b25b49b5,
        0xb4845b46d5b4565b4405b4295b4125b3fc5b3e55b3cf5b3b85b3a25b38c5b376,
        0x5b3605b34a5b3345b31e5b3095b2f35b2de5b2c85b2b35b29d5b2885b2735b25,
        0xe5b2495b2345b21f5b20b5b1f65b1e15b1cd5b1b95b1a45b1905b17c5b1685b1,
        0x545b1405b12c5b1185b1045b0f15b0dd5b0ca5b0b75b0a35b0905b07d5b06a5b,
        0x0575b0445b0315b01e5b00c5aff95afe75afd45afc25afb05af9e5af8c5af7a5,
        0xaf685af565af445af325af215af0f5aefe5aeec5aedb5aeca5aeb95aea85ae97,
        0x5ae865ae755ae645ae545ae435ae335ae225ae125ae025adf25ade25add25adc,
        0x25adb25ada25ad935ad835ad735ad645ad555ad455ad365ad275ad185ad095ac,
        0xfa5acec5acdd5acce5acc05acb15aca35ac955ac875ac795ac6a5ac5d5ac4f5a,
        0xc415ac335ac265ac185ac0b5abfd5abf05abe35abd65abc95abbc5abaf5aba25,
        0xab955ab895ab7c5ab705ab635ab575ab4b5ab3f5ab335ab275ab1b5ab0f5ab03,
        0x5aaf85aaec5aae15aad55aaca5aabf5aab45aaa95aa9e5aa935aa885aa7d5aa7,
        0x35aa685aa5e5aa545aa495aa3f5aa355aa2b5aa215aa175aa0d5aa045a9fa5a9,
        0xf15a9e75a9de5a9d55a9cc5a9c35a9ba5a9b15a9a85a99f5a9975a98e5a9865a,
        0x97d5a9755a96d5a9655a95d5a9555a94d5a9455a93d5a9365a92e5a9275a9205,
        0xa9185a9115a90a5a9035a8fc5a8f65a8ef5a8e85a8e25a8db5a8d55a8cf5a8c9,
        0x5a8c35a8bd5a8b75a8b15a8ab5a8a65a8a05a89b5a8955a8905a88b5a8865a88,
        0x15a87c5a8775a8725a86e5a8695a8655a8615a85c5a8585a8545a8505a84c5a8,
        0x495a8455a8415a83e5a83a5a8375a8345a8315a82e5a82b5a8285a8255a8235a,
        0x8205a81e5a81b5a8195a8175a8155a8135a8115a80f5a80e5a80c5a80a5a8095,
        0xa8085a8075a8055a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 120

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
        checkHeight grid (reachTick 74 120) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 120 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 120 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 120 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P120
