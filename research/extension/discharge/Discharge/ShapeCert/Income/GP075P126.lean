import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P126

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000677ff677fb677f5677ec677e1677d4677c4677b16779d677856776c6775,
        0x06773267711676ee676c9676a2676796764d6761f675ef675bd6758967553675,
        0x1b674e1674a56746767427673e5673a16735c67315672cc6728167235671e867,
        0x19867148670f5670a16704c66ff566f9d66f4466ee966e8d66e3066dd266d726,
        0x6d1266cb066c4d66be966b8566b1f66ab866a51669e86697f66915668aa6683e,
        0x667d166764666f66668866619665a966539664c866457663e566372663006628,
        0xc66219661a566130660bb6604665fd165f5b65ee565e6f65df865d8165d0a65c,
        0x9365c1c65ba565b2d65ab565a3d659c56594d658d56585d657e46576c656f465,
        0x67b656036558a655126549a65421653a965331652b965241651c965151650d96,
        0x506164fe964f7264efa64e8364e0c64d9564d1e64ca764c3164bba64b4464ace,
        0x64a58649e26496d648f7648826480d6479964724646b06463c645c864554644e,
        0x16446d643fa6438864315642a364231641bf6414d640dc6406b63ffa63f8963f,
        0x1963ea963e3963dca63d5a63ceb63c7d63c0e63ba063b3263ac463a57639e963,
        0x97c63910638a363837637cb63760636f56368a6361f635b46354a634e0634776,
        0x340d633a46333b632d36326a632026319b63133630cc6306562ffe62f9862f32,
        0x62ecc62e6662e0162d9c62d3762cd362c6f62c0b62ba762b4462ae162a7e62a1,
        0xb629b962957628f56289362832627d16277062710626b062650625f062591625,
        0x32624d36247462416623b86235a622fc6229f62242621e5621886212c620d062,
        0x0746201861fbd61f6261f0761ead61e5261df861d9e61d4561ceb61c9261c396,
        0x1be161b8861b3061ad861a8161a29619d26197b61925618ce6187861822617cc,
        0x6177761721616cc6167761623615ce6157a61526614d26147f6142c613d96138,
        0x661333612e16128f6123d611eb6119a61148610f7610a6610566100560fb560f,
        0x6560f1560ec660e7660e2760dd860d8a60d3b60ced60c9f60c5160c0360bb660,
        0xb6860b1b60ace60a8260a35609e96099d6095160905608ba6086e60823607d86,
        0x078e60743606f9606af606656061b605d1605886053f604f6604ad604656041c,
        0x603d46038c60344602fc602b56026d60226601df60198601526010b600c56007,
        0xf600395fff45ffae5ff695ff235fede5fe9a5fe555fe115fdcc5fd885fd445fd,
        0x005fcbd5fc795fc365fbf35fbb05fb6d5fb2a5fae85faa65fa645fa225f9e05f,
        0x99e5f95d5f91b5f8da5f8995f8585f8185f7d75f7975f7575f7175f6d75f6975,
        0xf6585f6185f5d95f59a5f55b5f51c5f4dd5f49f5f4615f4225f3e45f3a75f369,
        0x5f32b5f2ee5f2b15f2745f2375f1fa5f1bd5f1815f1445f1085f0cc5f0905f05,
        0x45f0185efdd5efa25ef665ef2b5eef05eeb65ee7b5ee405ee065edcc5ed925ed,
        0x585ed1e5ece45ecab5ec715ec385ebff5ebc65eb8d5eb555eb1c5eae45eaab5e,
        0xa735ea3b5ea035e9cb5e9945e95c5e9255e8ee5e8b75e8805e8495e8125e7dc5,
        0xe7a55e76f5e7395e7035e6cd5e6975e6615e62c5e5f65e5c15e58c5e5575e522,
        0x5e4ed5e4b85e4845e44f5e41b5e3e75e3b35e37f5e34b5e3175e2e45e2b05e27,
        0xd5e24a5e2175e1e45e1b15e17e5e14c5e1195e0e75e0b55e0835e0515e01f5df,
        0xed5dfbc5df8a5df595df275def65dec55de945de635de335de025ddd25dda15d,
        0xd715dd415dd115dce15dcb15dc825dc525dc235dbf35dbc45db955db665db375,
        0xdb085dada5daab5da7d5da4e5da205d9f25d9c45d9965d9685d93b5d90d5d8e0,
        0x5d8b25d8855d8585d82b5d7fe5d7d15d7a45d7785d74b5d71f5d6f35d6c65d69,
        0xa5d66e5d6435d6175d5eb5d5c05d5945d5695d53e5d5125d4e75d4bc5d4925d4,
        0x675d43c5d4125d3e75d3bd5d3935d3695d33f5d3155d2eb5d2c15d2985d26e5d,
        0x2455d21c5d1f25d1c95d1a05d1775d14f5d1265d0fd5d0d55d0ac5d0845d05c5,
        0xd0345d00c5cfe45cfbc5cf945cf6d5cf455cf1e5cef65cecf5cea85ce815ce5a,
        0x5ce335ce0d5cde65cdbf5cd995cd725cd4c5cd265cd005ccda5ccb45cc8e5cc6,
        0x95cc435cc1d5cbf85cbd35cbad5cb885cb635cb3e5cb195caf55cad05caab5ca,
        0x875ca635ca3e5ca1a5c9f65c9d25c9ae5c98a5c9665c9435c91f5c8fc5c8d85c,
        0x8b55c8925c86f5c84c5c8295c8065c7e35c7c05c79e5c77b5c7595c7375c7155,
        0xc6f25c6d05c6ae5c68d5c66b5c6495c6285c6065c5e55c5c35c5a25c5815c560,
        0x5c53f5c51e5c4fd5c4dd5c4bc5c49b5c47b5c45b5c43a5c41a5c3fa5c3da5c3b,
        0xa5c39a5c37b5c35b5c33b5c31c5c2fc5c2dd5c2be5c29f5c2805c2615c2425c2,
        0x235c2045c1e65c1c75c1a95c18a5c16c5c14e5c1305c1125c0f45c0d65c0b85c,
        0x09b5c07d5c05f5c0425c0255c0075bfea5bfcd5bfb05bf935bf765bf5a5bf3d5,
        0xbf205bf045bee85becb5beaf5be935be775be5b5be3f5be235be075bdec5bdd0,
        0x5bdb45bd995bd7e5bd625bd475bd2c5bd115bcf65bcdc5bcc15bca65bc8c5bc7,
        0x15bc575bc3c5bc225bc085bbee5bbd45bbba5bba05bb865bb6d5bb535bb395bb,
        0x205bb075baed5bad45babb5baa25ba895ba705ba585ba3f5ba265ba0e5b9f55b,
        0x9dd5b9c55b9ad5b9945b97c5b9645b94d5b9355b91d5b9055b8ee5b8d65b8bf5,
        0xb8a85b8915b8795b8625b84b5b8345b81e5b8075b7f05b7da5b7c35b7ad5b796,
        0x5b7805b76a5b7545b73e5b7285b7125b6fd5b6e75b6d15b6bc5b6a65b6915b67,
        0xc5b6675b6515b63c5b6275b6135b5fe5b5e95b5d45b5c05b5ab5b5975b5835b5,
        0x6f5b55a5b5465b5325b51f5b50b5b4f75b4e35b4d05b4bc5b4a95b4965b4825b,
        0x46f5b45c5b4495b4365b4235b4115b3fe5b3eb5b3d95b3c65b3b45b3a25b3905,
        0xb37e5b36c5b35a5b3485b3365b3245b3135b3015b2f05b2de5b2cd5b2bc5b2ab,
        0x5b29a5b2895b2785b2675b2565b2465b2355b2255b2145b2045b1f45b1e45b1d,
        0x45b1c45b1b45b1a45b1945b1845b1755b1655b1565b1475b1375b1285b1195b1,
        0x0a5b0fb5b0ec5b0de5b0cf5b0c05b0b25b0a45b0955b0875b0795b06b5b05d5b,
        0x04f5b0415b0335b0265b0185b00a5affd5aff05afe25afd55afc85afbb5afae5,
        0xafa15af955af885af7b5af6f5af635af565af4a5af3e5af325af265af1a5af0e,
        0x5af025aef75aeeb5aee05aed45aec95aebe5aeb35aea75ae9c5ae925ae875ae7,
        0xc5ae715ae675ae5c5ae525ae485ae3e5ae335ae295ae1f5ae165ae0c5ae025ad,
        0xf95adef5ade65addc5add35adca5adc15adb85adaf5ada65ad9d5ad955ad8c5a,
        0xd845ad7b5ad735ad6b5ad635ad5b5ad535ad4b5ad435ad3b5ad345ad2c5ad255,
        0xad1e5ad165ad0f5ad085ad015acfa5acf45aced5ace65ace05acd95acd35accd,
        0x5acc75acc15acbb5acb55acaf5aca95aca45ac9e5ac995ac935ac8e5ac895ac8,
        0x45ac7f5ac7a5ac755ac715ac6c5ac685ac635ac5f5ac5b5ac575ac535ac4f5ac,
        0x4b5ac475ac435ac405ac3c5ac395ac365ac335ac305ac2d5ac2a5ac275ac245a,
        0xc225ac1f5ac1d5ac1a5ac185ac165ac145ac125ac105ac0e5ac0d5ac0b5ac0a5,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x677ff677fd677f8677f1677e7677da677cc677ba677a767791677796775e6774,
        0x16772267700676dc676b66768d676636763667607675d6675a36756e67537674,
        0xfe674c3674866744767406673c36737f67338672f0672a76725b6720e671c067,
        0x1706711e670cb670776702166fc966f7166f1766ebb66e5f66e0166da266d426,
        0x6ce166c7f66c1b66bb766b5266aeb66a8466a1c669b36694a668df6687466808,
        0x6679b6672d666bf66650665e166571665006648f6641e663ab66339662c66625,
        0x2661de6616a660f6660816600b65f9665f2065eaa65e3365dbd65d4665ccf65c,
        0x5865be065b6965af165a7965a0165989659116589965820657a865730656b765,
        0x63f655c76554e654d66545d653e56536d652f56527c652046518c651146509d6,
        0x502564fad64f3664ebf64e4764dd064d5964ce264c6c64bf564b7f64b0964a93,
        0x64a1d649a764932648bd64848647d36475e646ea64675646016458e6451a644a,
        0x764434643c16434e642dc6426a641f86418664115640a36403263fc263f5163e,
        0xe163e7163e0163d9263d2363cb463c4563bd763b6963afb63a8d63a20639b363,
        0x946638da6386d63801637966372a636bf63654635e96357f63515634ab634426,
        0x33d86336f633076329e63236631ce63167630ff630986303262fcb62f6562eff,
        0x62e9962e3462dce62d6a62d0562ca162c3d62bd962b7562b1262aaf62a4c629e,
        0xa6298862926628c46286362802627a162740626e06268062620625c062561625,
        0x02624a362445623e7623896232b622cd6227062213621b66215a620fe620a262,
        0x04661feb61f8f61f3561eda61e7f61e2561dcb61d7261d1861cbf61c6661c0d6,
        0x1bb561b5c61b0461aad61a55619fe619a761950618f9618a36184d617f7617a1,
        0x6174c616f7616a26164d615f8615a461550614fc614a96145561402613af6135,
        0xc6130a612b86126661214611c26117161120610cf6107e6102d60fdd60f8d60f,
        0x3d60eee60e9e60e4f60e0060db160d6260d1460cc660c7860c2a60bdc60b8f60,
        0xb4260af560aa860a5b60a0f609c3609776092b608df6089460849607fe607b36,
        0x07686071e606d46068a60640605f6605ad605636051a604d26048960440603f8,
        0x603b06036860320602d8602916024a60203601bc601756012f600e8600a26005,
        0xc600165ffd15ff8b5ff465ff015febc5fe775fe335fdee5fdaa5fd665fd225fc,
        0xde5fc9b5fc585fc145fbd15fb8e5fb4c5fb095fac75fa855fa425fa015f9bf5f,
        0x97d5f93c5f8fb5f8ba5f8795f8385f7f75f7b75f7775f7375f6f75f6b75f6775,
        0xf6385f5f85f5b95f57a5f53b5f4fd5f4be5f4805f4425f4035f3c55f3885f34a,
        0x5f30d5f2cf5f2925f2555f2185f1db5f19f5f1625f1265f0ea5f0ae5f0725f03,
        0x65effb5efbf5ef845ef495ef0e5eed35ee985ee5e5ee235ede95edaf5ed755ed,
        0x3b5ed015ecc85ec8e5ec555ec1c5ebe35ebaa5eb715eb385eb005eac75ea8f5e,
        0xa575ea1f5e9e75e9b05e9785e9415e9095e8d25e89b5e8645e82d5e7f75e7c05,
        0xe78a5e7545e71e5e6e85e6b25e67c5e6465e6115e5dc5e5a65e5715e53c5e507,
        0x5e4d35e49e5e46a5e4355e4015e3cd5e3995e3655e3315e2fe5e2ca5e2975e26,
        0x45e2305e1fd5e1cb5e1985e1655e1335e1005e0ce5e09c5e06a5e0385e0065df,
        0xd45dfa35df715df405df0f5dede5dead5de7c5de4b5de1a5ddea5ddb95dd895d,
        0xd595dd295dcf95dcc95dc995dc6a5dc3a5dc0b5dbdc5dbac5db7d5db4e5db205,
        0xdaf15dac25da945da655da375da095d9db5d9ad5d97f5d9515d9245d8f65d8c9,
        0x5d89c5d86e5d8415d8145d7e75d7bb5d78e5d7615d7355d7095d6dc5d6b05d68,
        0x45d6585d62d5d6015d5d55d5aa5d57e5d5535d5285d4fd5d4d25d4a75d47c5d4,
        0x525d4275d3fd5d3d25d3a85d37e5d3545d32a5d3005d2d65d2ad5d2835d25a5d,
        0x2305d2075d1de5d1b55d18c5d1635d13a5d1125d0e95d0c15d0985d0705d0485,
        0xd0205cff85cfd05cfa85cf815cf595cf315cf0a5cee35cebc5ce955ce6e5ce47,
        0x5ce205cdf95cdd35cdac5cd865cd5f5cd395cd135cced5ccc75cca15cc7b5cc5,
        0x65cc305cc0b5cbe55cbc05cb9b5cb765cb515cb2c5cb075cae25cabe5ca995ca,
        0x755ca505ca2c5ca085c9e45c9c05c99c5c9785c9555c9315c90d5c8ea5c8c75c,
        0x8a35c8805c85d5c83a5c8175c7f55c7d25c7af5c78d5c76a5c7485c7265c7035,
        0xc6e15c6bf5c69e5c67c5c65a5c6385c6175c5f55c5d45c5b35c5925c5705c54f,
        0x5c52e5c50e5c4ed5c4cc5c4ac5c48b5c46b5c44a5c42a5c40a5c3ea5c3ca5c3a,
        0xa5c38a5c36b5c34b5c32c5c30c5c2ed5c2ce5c2ae5c28f5c2705c2515c2335c2,
        0x145c1f55c1d75c1b85c19a5c17b5c15d5c13f5c1215c1035c0e55c0c75c0a95c,
        0x08c5c06e5c0515c0335c0165bff95bfdc5bfbf5bfa25bf855bf685bf4b5bf2f5,
        0xbf125bef65bed95bebd5bea15be855be695be4d5be315be155bdf95bdde5bdc2,
        0x5bda75bd8b5bd705bd555bd3a5bd1f5bd045bce95bcce5bcb35bc995bc7e5bc6,
        0x45bc495bc2f5bc155bbfb5bbe15bbc75bbad5bb935bb795bb605bb465bb2d5bb,
        0x135bafa5bae15bac85baaf5ba965ba7d5ba645ba4b5ba335ba1a5ba025b9e95b,
        0x9d15b9b95b9a05b9885b9705b9585b9415b9295b9115b8fa5b8e25b8cb5b8b35,
        0xb89c5b8855b86e5b8575b8405b8295b8125b7fc5b7e55b7ce5b7b85b7a25b78b,
        0x5b7755b75f5b7495b7335b71d5b7075b6f25b6dc5b6c65b6b15b69c5b6865b67,
        0x15b65c5b6475b6325b61d5b6085b5f35b5df5b5ca5b5b65b5a15b58d5b5795b5,
        0x655b5505b53c5b5295b5155b5015b4ed5b4da5b4c65b4b35b49f5b48c5b4795b,
        0x4665b4535b4405b42d5b41a5b4075b3f55b3e25b3d05b3bd5b3ab5b3995b3875,
        0xb3755b3635b3515b33f5b32d5b31b5b30a5b2f85b2e75b2d65b2c45b2b35b2a2,
        0x5b2915b2805b26f5b25f5b24e5b23d5b22d5b21c5b20c5b1fc5b1ec5b1dc5b1c,
        0xc5b1bc5b1ac5b19c5b18c5b17d5b16d5b15e5b14e5b13f5b1305b1215b1125b1,
        0x035b0f45b0e55b0d65b0c85b0b95b0ab5b09c5b08e5b0805b0725b0645b0565b,
        0x0485b03a5b02c5b01f5b0115b0045aff65afe95afdc5afcf5afc25afb55afa85,
        0xaf9b5af8e5af825af755af695af5c5af505af445af385af2c5af205af145af08,
        0x5aefc5aef15aee55aeda5aecf5aec35aeb85aead5aea25ae975ae8c5ae815ae7,
        0x75ae6c5ae625ae575ae4d5ae435ae395ae2e5ae245ae1b5ae115ae075adfd5ad,
        0xf45adea5ade15add85adce5adc55adbc5adb35adaa5ada25ad995ad905ad885a,
        0xd805ad775ad6f5ad675ad5f5ad575ad4f5ad475ad3f5ad385ad305ad295ad215,
        0xad1a5ad135ad0c5ad055acfe5acf75acf05acea5ace35acdd5acd65acd05acca,
        0x5acc45acbe5acb85acb25acac5aca75aca15ac9c5ac965ac915ac8c5ac875ac8,
        0x25ac7d5ac785ac735ac6e5ac6a5ac655ac615ac5d5ac595ac555ac515ac4d5ac,
        0x495ac455ac425ac3e5ac3b5ac375ac345ac315ac2e5ac2b5ac285ac255ac235a,
        0xc205ac1e5ac1b5ac195ac175ac155ac135ac115ac0f5ac0e5ac0c5ac0b5ac095,
        0xac085ac075ac065ac055ac045ac035ac025ac025ac015ac015ac005ac005ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 75 126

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
        checkHeight grid (reachTick 75 126) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 75 126 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 75 126 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 75 126 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP075P126
