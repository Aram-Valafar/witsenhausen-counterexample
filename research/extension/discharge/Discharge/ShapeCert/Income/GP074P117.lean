import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P117

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000653ff653fd653fa653f6653f0653e9653e1653d7653cc653c0653b3653a,
        0x46539465383653716535e65349653336531c65304652ea652d0652b465297652,
        0x796525a6523a65219651f6651d3651ae65188651626513a65111650e7650bc65,
        0x09165064650366500764fd864fa764f7664f4364f1064edc64ea764e7164e3a6,
        0x4e0264dca64d9164d5764d1c64ce064ca464c6764c2964beb64bab64b6b64b2b,
        0x64ae964aa864a6564a22649de6499a649556490f648c9648826483b647f3647a,
        0xb6476264718646cf6468464639645ee645a3645566450a644bd6447064422643,
        0xd46438564336642e76429764248641f7641a76415664105640b3640626401063,
        0xfbd63f6b63f1863ec563e7263e1e63dcb63d7763d2363ccf63c7a63c2563bd16,
        0x3b7c63b2763ad163a7c63a26639d16397b63925638cf6387963823637cc63776,
        0x6371f636c9636726361b635c56356e63517634c06346963412633bb633646330,
        0xd632b66325f63207631b06315963102630ab6305462ffc62fa562f4e62ef762e,
        0xa062e4962df262d9b62d4462ced62c9662c4062be962b9262b3c62ae562a8f62,
        0xa38629e26298b62935628df6288962833627dd6278762731626dc62686626316,
        0x25db6258662531624db6248662431623dd6238862333622df6228a62236621e2,
        0x6218e6213a620e6620926203f61feb61f9861f4461ef161e9e61e4b61df961da,
        0x661d5361d0161caf61c5d61c0b61bb961b6761b1561ac461a7361a21619d0619,
        0x7f6192f618de6188d6183d617ed6179d6174d616fd616ad6165e6160e615bf61,
        0x57061521614d26148361435613e6613986134a612fc612ae6126061213611c66,
        0x11786112b610de610916104560ff860fac60f6060f1460ec860e7c60e3060de5,
        0x60d9960d4e60d0360cb860c6d60c2360bd860b8e60b4460afa60ab060a6660a1,
        0xd609d36098a60941608f8608af608676081e607d66078d60745606fd606b6606,
        0x6e60626605df60598605516050a604c36047c60436603f0603a9603636031e60,
        0x2d8602926024d60207601c26017d60138600f4600af6006b600265ffe25ff9e5,
        0xff5a5ff165fed35fe8f5fe4c5fe095fdc65fd835fd405fcfe5fcbb5fc795fc37,
        0x5fbf55fbb35fb715fb2f5faee5faad5fa6b5fa2a5f9e95f9a95f9685f9275f8e,
        0x75f8a75f8675f8275f7e75f7a75f7685f7285f6e95f6aa5f66b5f62c5f5ed5f5,
        0xae5f5705f5325f4f35f4b55f4775f43a5f3fc5f3be5f3815f3445f3075f2c95f,
        0x28d5f2505f2135f1d75f19a5f15e5f1225f0e65f0aa5f06e5f0335eff75efbc5,
        0xef815ef465ef0b5eed05ee955ee5b5ee205ede65edac5ed725ed385ecfe5ecc4,
        0x5ec8a5ec515ec185ebde5eba55eb6c5eb345eafb5eac25ea8a5ea515ea195e9e,
        0x15e9a95e9715e93a5e9025e8ca5e8935e85c5e8255e7ee5e7b75e7805e7495e7,
        0x135e6dc5e6a65e6705e63a5e6045e5ce5e5985e5635e52d5e4f85e4c25e48d5e,
        0x4585e4235e3ef5e3ba5e3855e3515e31c5e2e85e2b45e2805e24c5e2185e1e55,
        0xe1b15e17e5e14a5e1175e0e45e0b15e07e5e04b5e0195dfe65dfb45df815df4f,
        0x5df1d5deeb5deb95de875de565de245ddf35ddc15dd905dd5f5dd2e5dcfd5dcc,
        0xc5dc9c5dc6b5dc3a5dc0a5dbda5dbaa5db7a5db4a5db1a5daea5daba5da8b5da,
        0x5b5da2c5d9fd5d9ce5d99f5d9705d9415d9125d8e45d8b55d8875d8585d82a5d,
        0x7fc5d7ce5d7a05d7725d7455d7175d6ea5d6bc5d68f5d6625d6355d6085d5db5,
        0xd5ae5d5815d5555d5285d4fc5d4d05d4a45d4775d44b5d4205d3f45d3c85d39c,
        0x5d3715d3465d31a5d2ef5d2c45d2995d26e5d2435d2195d1ee5d1c35d1995d16,
        0xf5d1445d11a5d0f05d0c65d09c5d0735d0495d01f5cff65cfcd5cfa35cf7a5cf,
        0x515cf285ceff5ced65ceae5ce855ce5c5ce345ce0c5cde35cdbb5cd935cd6b5c,
        0xd435cd1b5ccf45cccc5cca55cc7d5cc565cc2f5cc085cbe05cbb95cb935cb6c5,
        0xcb455cb1f5caf85cad25caab5ca855ca5f5ca395ca135c9ed5c9c75c9a15c97c,
        0x5c9565c9315c90c5c8e65c8c15c89c5c8775c8525c82d5c8095c7e45c7bf5c79,
        0xb5c7775c7525c72e5c70a5c6e65c6c25c69e5c67a5c6575c6335c6105c5ec5c5,
        0xc95c5a65c5835c55f5c53d5c51a5c4f75c4d45c4b15c48f5c46c5c44a5c4285c,
        0x4065c3e35c3c15c39f5c37e5c35c5c33a5c3185c2f75c2d65c2b45c2935c2725,
        0xc2515c2305c20f5c1ee5c1cd5c1ac5c18c5c16b5c14b5c12a5c10a5c0ea5c0ca,
        0x5c0aa5c08a5c06a5c04a5c02b5c00b5bfec5bfcc5bfad5bf8e5bf6e5bf4f5bf3,
        0x05bf115bef25bed45beb55be965be785be595be3b5be1d5bdff5bde05bdc25bd,
        0xa45bd875bd695bd4b5bd2d5bd105bcf25bcd55bcb85bc9b5bc7d5bc605bc435b,
        0xc265bc0a5bbed5bbd05bbb45bb975bb7b5bb5f5bb425bb265bb0a5baee5bad25,
        0xbab65ba9a5ba7f5ba635ba485ba2c5ba115b9f65b9da5b9bf5b9a45b9895b96e,
        0x5b9545b9395b91e5b9045b8e95b8cf5b8b45b89a5b8805b8665b84c5b8325b81,
        0x85b7fe5b7e55b7cb5b7b25b7985b77f5b7655b74c5b7335b71a5b7015b6e85b6,
        0xcf5b6b75b69e5b6855b66d5b6545b63c5b6245b60c5b5f45b5dc5b5c45b5ac5b,
        0x5945b57c5b5655b54d5b5365b51e5b5075b4f05b4d85b4c15b4aa5b4935b47d5,
        0xb4665b44f5b4395b4225b40c5b3f55b3df5b3c95b3b35b39d5b3875b3715b35b,
        0x5b3455b32f5b31a5b3045b2ef5b2da5b2c45b2af5b29a5b2855b2705b25b5b24,
        0x65b2325b21d5b2085b1f45b1df5b1cb5b1b75b1a35b18f5b17b5b1675b1535b1,
        0x3f5b12b5b1185b1045b0f15b0dd5b0ca5b0b75b0a45b0915b07e5b06b5b0585b,
        0x0455b0325b0205b00d5affb5afe95afd65afc45afb25afa05af8e5af7c5af6a5,
        0xaf595af475af355af245af125af015aef05aedf5aece5aebd5aeac5ae9b5ae8a,
        0x5ae795ae695ae585ae485ae375ae275ae175ae075adf75ade75add75adc75adb,
        0x75ada85ad985ad885ad795ad6a5ad5a5ad4b5ad3c5ad2d5ad1e5ad0f5ad015ac,
        0xf25ace35acd55acc65acb85acaa5ac9b5ac8d5ac7f5ac715ac635ac565ac485a,
        0xc3a5ac2d5ac1f5ac125ac045abf75abea5abdd5abd05abc35abb65aba95ab9d5,
        0xab905ab845ab775ab6b5ab5f5ab535ab465ab3a5ab2e5ab235ab175ab0b5ab00,
        0x5aaf45aae95aadd5aad25aac75aabc5aab15aaa65aa9b5aa905aa865aa7b5aa7,
        0x05aa665aa5c5aa515aa475aa3d5aa335aa295aa1f5aa165aa0c5aa025a9f95a9,
        0xef5a9e65a9dd5a9d45a9cb5a9c25a9b95a9b05a9a75a99e5a9965a98d5a9855a,
        0x97d5a9745a96c5a9645a95c5a9545a94d5a9455a93d5a9365a92e5a9275a9205,
        0xa9185a9115a90a5a9035a8fd5a8f65a8ef5a8e95a8e25a8dc5a8d55a8cf5a8c9,
        0x5a8c35a8bd5a8b75a8b25a8ac5a8a65a8a15a89b5a8965a8915a88c5a8875a88,
        0x25a87d5a8785a8735a86f5a86a5a8665a8615a85d5a8595a8555a8515a84d5a8,
        0x495a8465a8425a83f5a83b5a8385a8355a8325a82f5a82c5a8295a8265a8235a,
        0x8215a81e5a81c5a81a5a8185a8165a8145a8125a8105a80e5a80d5a80b5a80a5,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x65400653fe653fc653f8653f3653ec653e5653dc653d2653c6653b9653ac6539,
        0xc6538c6537a65367653536533e6532865310652f7652dd652c2652a665288652,
        0x6a6524a6522965207651e4651c06519b651756514e65125650fc650d2650a665,
        0x07a6504d6501f64fef64fbf64f8e64f5c64f2964ef664ec164e8c64e5564e1e6,
        0x4de664dad64d7464d3964cfe64cc264c8564c4864c0a64bcb64b8b64b4b64b0a,
        0x64ac864a8664a4364a00649bc6497764932648ec648a56485e64817647cf6478,
        0x66473d646f3646a96465f64614645c86457c64530644e36449664449643fb643,
        0xac6435e6430f642bf6426f6421f641cf6417e6412d640dc6408a6403963fe663,
        0xf9463f4163eef63e9b63e4863df563da163d4d63cf963ca463c5063bfb63ba66,
        0x3b5163afc63aa763a51639fc639a663950638fa638a46384e637f7637a16374b,
        0x636f46369d63647635f06359963542634eb634946343d633e66338f63338632e,
        0x16328a63233631dc631856312d630d66307f6302862fd162f7a62f2362ecc62e,
        0x7562e1d62dc762d7062d1962cc262c6b62c1462bbe62b6762b1062aba62a6362,
        0xa0d629b6629606290a628b46285e62808627b26275c62706626b16265b626066,
        0x25b06255b62506624b16245c62407623b26235e62309622b4622606220c621b8,
        0x6216462110620bc620686201561fc161f6e61f1b61ec861e7561e2261dcf61d7,
        0xd61d2a61cd861c8661c3461be261b9061b3e61aed61a9b61a4a619f9619a8619,
        0x5761906618b66186561815617c56177561725616d56168561636615e76159761,
        0x548614f9614ab6145c6140d613bf6137161323612d5612876123a611ec6119f6,
        0x115261105610b86106b6101e60fd260f8660f3a60eee60ea260e5660e0a60dbf,
        0x60d7460d2960cde60c9360c4860bfe60bb360b6960b1f60ad560a8b60a42609f,
        0x8609af609666091c608d46088b60842607fa607b16076960721606d960692606,
        0x4a60603605bb605746052d604e6604a06045960413603cd6038660340602fb60,
        0x2b56026f6022a601e5601a06015b60116600d16008d60048600045ffc05ff7c5,
        0xff385fef55feb15fe6e5fe2a5fde75fda45fd625fd1f5fcdc5fc9a5fc585fc16,
        0x5fbd45fb925fb505fb0f5facd5fa8c5fa4b5fa0a5f9c95f9885f9485f9075f8c,
        0x75f8875f8475f8075f7c75f7875f7485f7095f6c95f68a5f64b5f60c5f5ce5f5,
        0x8f5f5515f5135f4d45f4965f4585f41b5f3dd5f3a05f3625f3255f2e85f2ab5f,
        0x26e5f2315f1f55f1b85f17c5f1405f1045f0c85f08c5f0515f0155efda5ef9e5,
        0xef635ef285eeed5eeb35ee785ee3d5ee035edc95ed8f5ed555ed1b5ece15eca7,
        0x5ec6e5ec345ebfb5ebc25eb895eb505eb175eadf5eaa65ea6e5ea355e9fd5e9c,
        0x55e98d5e9555e91e5e8e65e8af5e8775e8405e8095e7d25e79b5e7655e72e5e6,
        0xf75e6c15e68b5e6555e61f5e5e95e5b35e57d5e5485e5125e4dd5e4a85e4735e,
        0x43e5e4095e3d45e3a05e36b5e3375e3025e2ce5e29a5e2665e2325e1ff5e1cb5,
        0xe1975e1645e1315e0fe5e0cb5e0985e0655e0325dfff5dfcd5df9b5df685df36,
        0x5df045ded25dea05de6f5de3d5de0b5ddda5dda95dd785dd465dd155dce55dcb,
        0x45dc835dc535dc225dbf25dbc25db925db625db325db025dad25daa35da735da,
        0x445da145d9e55d9b65d9875d9585d92a5d8fb5d8cc5d89e5d86f5d8415d8135d,
        0x7e55d7b75d7895d75c5d72e5d7005d6d35d6a65d6785d64b5d61e5d5f15d5c45,
        0xd5985d56b5d53f5d5125d4e65d4ba5d48d5d4615d4355d40a5d3de5d3b25d387,
        0x5d35b5d3305d3055d2da5d2ae5d2845d2595d22e5d2035d1d95d1ae5d1845d15,
        0xa5d12f5d1055d0db5d0b15d0885d05e5d0345d00b5cfe15cfb85cf8f5cf665cf,
        0x3c5cf145ceeb5cec25ce995ce715ce485ce205cdf75cdcf5cda75cd7f5cd575c,
        0xd2f5cd085cce05ccb85cc915cc6a5cc425cc1b5cbf45cbcd5cba65cb7f5cb585,
        0xcb325cb0b5cae55cabe5ca985ca725ca4c5ca265ca005c9da5c9b45c98f5c969,
        0x5c9445c91e5c8f95c8d45c8af5c88a5c8655c8405c81b5c7f65c7d25c7ad5c78,
        0x95c7645c7405c71c5c6f85c6d45c6b05c68c5c6695c6455c6215c5fe5c5db5c5,
        0xb75c5945c5715c54e5c52b5c5085c4e55c4c35c4a05c47e5c45b5c4395c4175c,
        0x3f45c3d25c3b05c38f5c36d5c34b5c3295c3085c2e65c2c55c2a45c2825c2615,
        0xc2405c21f5c1fe5c1dd5c1bd5c19c5c17b5c15b5c13b5c11a5c0fa5c0da5c0ba,
        0x5c09a5c07a5c05a5c03b5c01b5bffb5bfdc5bfbc5bf9d5bf7e5bf5f5bf405bf2,
        0x15bf025bee35bec45bea65be875be695be4a5be2c5be0e5bdef5bdd15bdb35bd,
        0x965bd785bd5a5bd3c5bd1f5bd015bce45bcc65bca95bc8c5bc6f5bc525bc355b,
        0xc185bbfb5bbdf5bbc25bba55bb895bb6d5bb505bb345bb185bafc5bae05bac45,
        0xbaa85ba8d5ba715ba555ba3a5ba1f5ba035b9e85b9cd5b9b25b9975b97c5b961,
        0x5b9465b92c5b9115b8f65b8dc5b8c25b8a75b88d5b8735b8595b83f5b8255b80,
        0xb5b7f25b7d85b7be5b7a55b78b5b7725b7595b7405b7275b70e5b6f55b6dc5b6,
        0xc35b6aa5b6925b6795b6615b6485b6305b6185b6005b5e85b5d05b5b85b5a05b,
        0x5885b5705b5595b5415b52a5b5135b4fb5b4e45b4cd5b4b65b49f5b4885b4715,
        0xb45b5b4445b42d5b4175b4005b3ea5b3d45b3be5b3a85b3925b37c5b3665b350,
        0x5b33a5b3255b30f5b2fa5b2e45b2cf5b2ba5b2a55b28f5b27a5b2665b2515b23,
        0xc5b2275b2135b1fe5b1ea5b1d55b1c15b1ad5b1995b1855b1715b15d5b1495b1,
        0x355b1225b10e5b0fa5b0e75b0d45b0c05b0ad5b09a5b0875b0745b0615b04f5b,
        0x03c5b0295b0175b0045aff25afdf5afcd5afbb5afa95af975af855af735af615,
        0xaf505af3e5af2d5af1b5af0a5aef85aee75aed65aec55aeb45aea35ae925ae82,
        0x5ae715ae605ae505ae405ae2f5ae1f5ae0f5adff5adef5addf5adcf5adbf5ada,
        0xf5ada05ad905ad815ad715ad625ad535ad445ad355ad265ad175ad085acf95ac,
        0xeb5acdc5acce5acbf5acb15aca35ac945ac865ac785ac6a5ac5c5ac4f5ac415a,
        0xc335ac265ac185ac0b5abfe5abf15abe35abd65abc95abbd5abb05aba35ab975,
        0xab8a5ab7d5ab715ab655ab595ab4c5ab405ab345ab295ab1d5ab115ab055aafa,
        0x5aaee5aae35aad85aacc5aac15aab65aaab5aaa05aa965aa8b5aa805aa765aa6,
        0xb5aa615aa565aa4c5aa425aa385aa2e5aa245aa1a5aa115aa075a9fe5a9f45a9,
        0xeb5a9e15a9d85a9cf5a9c65a9bd5a9b45a9ab5a9a35a99a5a9925a9895a9815a,
        0x9795a9705a9685a9605a9585a9505a9495a9415a93a5a9325a92b5a9235a91c5,
        0xa9155a90e5a9075a9005a8f95a8f35a8ec5a8e55a8df5a8d95a8d25a8cc5a8c6,
        0x5a8c05a8ba5a8b45a8af5a8a95a8a45a89e5a8995a8935a88e5a8895a8845a87,
        0xf5a87a5a8765a8715a86c5a8685a8645a85f5a85b5a8575a8535a84f5a84b5a8,
        0x485a8445a8405a83d5a83a5a8365a8335a8305a82d5a82a5a8275a8255a8225a,
        0x8205a81d5a81b5a8195a8175a8155a8135a8115a80f5a80d5a80c5a80a5a8095,
        0xa8085a8075a8055a8045a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 117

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
        checkHeight grid (reachTick 74 117) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 117 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 117 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 117 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P117
