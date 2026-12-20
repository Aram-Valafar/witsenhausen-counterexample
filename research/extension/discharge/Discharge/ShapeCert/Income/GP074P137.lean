import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P137

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006a3fd6a3f36a3e26a3cb6a3ae6a38a6a3606a3306a2f96a2bd6a27a6a23,
        0x26a1e46a1906a1376a0d86a0746a00c69f9e69f2c69eb569e3969dba69d3669c,
        0xae69c2369b9369b0069a6a699d16993569896697f36974f696a8695ff6955369,
        0x4a5693f66934569292691dd691276907068fb768efd68e4268d8668cc968c0b6,
        0x8b4d68a8e689cf6890e6884e6878d686cc6860b6854968488683c66830468242,
        0x68181680bf67ffe67f3d67e7b67dbb67cfa67c3a67b7b67abb679fc6793e6788,
        0x0677c267705676496758d674d1674166735c672a2671e9671306707866fc166f,
        0x0b66e5566d9f66ceb66c3766b8466ad166a1f6696e668be6680e6675f666b066,
        0x60366556664aa663fe66353662a96620066158660b06600865f6265ebc65e176,
        0x5d7365ccf65c2d65b8a65ae965a48659a8659096586a657cc6572f65692655f6,
        0x6555b654c1654276538e652f56525d651c6651306509a6500564f7064edc64e4,
        0x964db664d2564c9364c0264b7264ae364a54649c664938648ab6481f64793647,
        0x086467d645f36456a644e164458643d164349642c36423d641b764132640ae64,
        0x02a63fa763f2463ea263e2063d9f63d1f63c9e63c1f63ba063b2163aa363a266,
        0x39a96392c638b063835637ba6373f636c56364b635d26355a634e26346a633f3,
        0x6337c63306632906321a631a563131630bd6304962fd662f6362ef162e7f62e0,
        0xe62d9d62d2c62cbc62c4c62bdd62b6e62aff62a9162a23629b662949628dc628,
        0x7062805627996272e626c462659625f0625866251d624b46244c623e46237c62,
        0x315622ae62248621e26217c62116620b16204c61fe861f8461f2061ebd61e5a6,
        0x1df761d9561d3361cd161c7061c0e61bae61b4d61aed61a8d61a2e619cf61970,
        0x61911618b361855617f86179a6173d616e16168461628615cd6157161516614b,
        0xb6146061406613ac61352612f9612a061247611ee611966113e610e66108e610,
        0x3760fe060f8960f3360edd60e8760e3160ddc60d8760d3260cdd60c8960c3560,
        0xbe160b8d60b3a60ae760a9460a41609ef6099d6094b608f9608a860857608066,
        0x07b56076560715606c56067560626605d66058760539604ea6049c6044e60400,
        0x603b26036560318602cb6027e60231601e5601996014d60101600b66006b6002,
        0x05ffd55ff8a5ff405fef65feac5fe625fe185fdcf5fd865fd3d5fcf45fcab5fc,
        0x635fc1b5fbd35fb8b5fb445fafc5fab55fa6e5fa275f9e15f99a5f9545f90e5f,
        0x8c85f8835f83d5f7f85f7b35f76e5f72a5f6e55f6a15f65d5f6195f5d55f5915,
        0xf54e5f50b5f4c85f4855f4425f3ff5f3bd5f37b5f3395f2f75f2b65f2745f233,
        0x5f1f25f1b15f1705f12f5f0ef5f0af5f06e5f02e5efef5efaf5ef705ef305eef,
        0x15eeb25ee745ee355edf65edb85ed7a5ed3c5ecfe5ecc15ec835ec465ec085eb,
        0xcb5eb8f5eb525eb155ead95ea9d5ea615ea255e9e95e9ad5e9725e9365e8fb5e,
        0x8c05e8855e84a5e8105e7d55e79b5e7615e7275e6ed5e6b35e67a5e6405e6075,
        0xe5ce5e5955e55c5e5235e4eb5e4b25e47a5e4425e40a5e3d25e39a5e3635e32b,
        0x5e2f45e2bd5e2865e24f5e2185e1e25e1ab5e1755e13f5e1095e0d35e09d5e06,
        0x75e0325dffc5dfc75df925df5d5df285def35debe5de8a5de565de215dded5dd,
        0xb95dd855dd525dd1e5dceb5dcb75dc845dc515dc1e5dbeb5dbb95db865db535d,
        0xb215daef5dabd5da8b5da595da275d9f65d9c45d9935d9625d9315d9005d8cf5,
        0xd89e5d86d5d83d5d80c5d7dc5d7ac5d77c5d74c5d71c5d6ed5d6bd5d68e5d65e,
        0x5d62f5d6005d5d15d5a25d5735d5455d5165d4e85d4b95d48b5d45d5d42f5d40,
        0x15d3d45d3a65d3795d34b5d31e5d2f15d2c45d2975d26a5d23d5d2115d1e45d1,
        0xb85d18b5d15f5d1335d1075d0db5d0b05d0845d0595d02d5d0025cfd75cfac5c,
        0xf815cf565cf2b5cf005ced65ceab5ce815ce575ce2d5ce035cdd95cdaf5cd855,
        0xcd5b5cd325cd095ccdf5ccb65cc8d5cc645cc3b5cc125cbea5cbc15cb995cb70,
        0x5cb485cb205caf85cad05caa85ca805ca595ca315ca095c9e25c9bb5c9945c96,
        0xd5c9465c91f5c8f85c8d15c8ab5c8845c85e5c8385c8125c7ec5c7c65c7a05c7,
        0x7a5c7545c72f5c7095c6e45c6be5c6995c6745c64f5c62a5c6055c5e15c5bc5c,
        0x5985c5735c54f5c52b5c5065c4e25c4be5c49b5c4775c4535c4305c40c5c3e95,
        0xc3c65c3a25c37f5c35c5c3395c3165c2f45c2d15c2af5c28c5c26a5c2485c225,
        0x5c2035c1e15c1bf5c19e5c17c5c15a5c1395c1175c0f65c0d55c0b45c0925c07,
        0x25c0515c0305c00f5bfef5bfce5bfae5bf8d5bf6d5bf4d5bf2d5bf0d5beed5be,
        0xcd5bead5be8e5be6e5be4f5be2f5be105bdf15bdd25bdb35bd945bd755bd565b,
        0xd385bd195bcfb5bcdc5bcbe5bca05bc825bc645bc465bc285bc0a5bbed5bbcf5,
        0xbbb25bb945bb775bb5a5bb3c5bb1f5bb025bae65bac95baac5ba8f5ba735ba56,
        0x5ba3a5ba1e5ba025b9e55b9c95b9ae5b9925b9765b95a5b93f5b9235b9085b8e,
        0xc5b8d15b8b65b89b5b8805b8655b84a5b8305b8155b7fa5b7e05b7c65b7ab5b7,
        0x915b7775b75d5b7435b7295b70f5b6f65b6dc5b6c25b6a95b6905b6765b65d5b,
        0x6445b62b5b6125b5f95b5e15b5c85b5af5b5975b57e5b5665b54e5b5365b51d5,
        0xb5055b4ee5b4d65b4be5b4a65b48f5b4775b4605b4485b4315b41a5b4035b3ec,
        0x5b3d55b3be5b3a85b3915b37a5b3645b34d5b3375b3215b30b5b2f55b2df5b2c,
        0x95b2b35b29d5b2885b2725b25c5b2475b2325b21d5b2075b1f25b1dd5b1c85b1,
        0xb45b19f5b18a5b1765b1615b14d5b1395b1245b1105b0fc5b0e85b0d45b0c05b,
        0x0ad5b0995b0865b0725b05f5b04b5b0385b0255b0125afff5afec5afd95afc75,
        0xafb45afa15af8f5af7d5af6a5af585af465af345af225af105aefe5aeed5aedb,
        0x5aeca5aeb85aea75ae955ae845ae735ae625ae515ae405ae2f5ae1f5ae0e5adf,
        0xe5aded5addd5adcd5adbc5adac5ad9c5ad8c5ad7d5ad6d5ad5d5ad4d5ad3e5ad,
        0x2f5ad1f5ad105ad015acf25ace35acd45acc55acb65aca85ac995ac8b5ac7c5a,
        0xc6e5ac605ac515ac435ac355ac285ac1a5ac0c5abfe5abf15abe35abd65abc95,
        0xabbc5abae5aba15ab945ab885ab7b5ab6e5ab625ab555ab495ab3c5ab305ab24,
        0x5ab185ab0c5ab005aaf45aae85aadd5aad15aac65aaba5aaaf5aaa45aa995aa8,
        0xe5aa835aa785aa6d5aa635aa585aa4e5aa435aa395aa2f5aa255aa1a5aa115aa,
        0x075a9fd5a9f35a9ea5a9e05a9d75a9cd5a9c45a9bb5a9b25a9a95a9a05a9975a,
        0x98e5a9865a97d5a9755a96d5a9645a95c5a9545a94c5a9445a93c5a9355a92d5,
        0xa9265a91e5a9175a9105a9085a9015a8fa5a8f45a8ed5a8e65a8df5a8d95a8d3,
        0x5a8cc5a8c65a8c05a8ba5a8b45a8ae5a8a85a8a35a89d5a8985a8925a88d5a88,
        0x85a8835a87e5a8795a8745a86f5a86b5a8665a8625a85d5a8595a8555a8515a8,
        0x4d5a8495a8455a8425a83e5a83b5a8375a8345a8315a82e5a82b5a8285a8255a,
        0x8225a8205a81d5a81b5a8195a8175a8145a8125a8115a80f5a80d5a80c5a80a5,
        0xa8095a8075a8065a8055a8045a8035a8035a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6a3fe6a3f86a3eb6a3d76a3bd6a39c6a3756a3486a3156a2db6a29b6a2566a20,
        0xb6a1ba6a1636a1076a0a66a04069fd569f6569ef069e7769df969d7869cf269c,
        0x6869bdb69b4a69ab569a1d69982698e569844697a1696fb69653695a9694fc69,
        0x44e6939d692eb6923769182690cb6901368f5968e9f68de468d2768c6a68bac6,
        0x8aed68a2e6896e688ae687ed6872c6866b685a9684e86842668365682a3681e1,
        0x681206805e67f9d67edc67e1b67d5a67c9a67bda67b1b67a5c6799d678df6782,
        0x167763676a7675ea6752e67473673b9672ff672456718c670d46701d66f6666e,
        0xaf66dfa66d4566c9166bdd66b2a66a78669c66691666865667b6667076665966,
        0x5ac664ff66454663a9662fe66255661ac661036605c65fb565f0f65e6a65dc56,
        0x5d2165c7e65bdb65b3965a98659f865958658b96581b6577d656e065644655a9,
        0x6550e65474653da65341652a9652126517b650e56504f64fba64f2664e9364e0,
        0x064d6d64cdc64c4b64bba64b2a64a9b64a0d6497f648f164865647d96474d646,
        0xc264638645ae645256449c644146438d6430664280641fa64175640f06406c63,
        0xfe863f6563ee363e6163de063d5f63cde63c5f63bdf63b6063ae263a64639e76,
        0x396a638ee63872637f76377c63702636886360f635966351e634a66342e633b7,
        0x63341632cb63255631e06316b630f7630836300f62f9c62f2a62eb862e4662dd,
        0x562d6462cf462c8462c1462ba562b3662ac862a5a629ec6297f62913628a6628,
        0x3a627cf62764626f96268e62624625bb62552624e96248062418623b06234962,
        0x2e26227b62215621af62149620e46207f6201a61fb661f5261eee61e8b61e286,
        0x1dc661d6461d0261ca061c3f61bde61b7d61b1d61abd61a5e619fe6199f61941,
        0x618e26188461827617c96176c6170f616b361656615fa6159f61543614e86148,
        0xe61433613d96137f61325612cc612736121a611c26116a61112610ba61063610,
        0x0b60fb560f5e60f0860eb260e5c60e0660db160d5c60d0760cb360c5f60c0b60,
        0xbb760b6360b1060abd60a6b60a18609c66097460922608d16087f6082e607de6,
        0x078d6073d606ed6069d6064d605fe605af6056060511604c36047560427603d9,
        0x6038b6033e602f1602a4602586020b601bf6017360127600dc60090600455fff,
        0xa5ffaf5ff655ff1b5fed15fe875fe3d5fdf45fdaa5fd615fd185fcd05fc875fc,
        0x3f5fbf75fbaf5fb675fb205fad95fa925fa4b5fa045f9be5f9775f9315f8eb5f,
        0x8a65f8605f81b5f7d65f7915f74c5f7075f6c35f67f5f63b5f5f75f5b35f5705,
        0xf52c5f4e95f4a65f4635f4215f3de5f39c5f35a5f3185f2d65f2955f2535f212,
        0x5f1d15f1905f1505f10f5f0cf5f08e5f04e5f00f5efcf5ef8f5ef505ef115eed,
        0x25ee935ee545ee165edd75ed995ed5b5ed1d5ecdf5eca25ec645ec275ebea5eb,
        0xad5eb705eb345eaf75eabb5ea7f5ea435ea075e9cb5e98f5e9545e9195e8de5e,
        0x8a35e8685e82d5e7f35e7b85e77e5e7445e70a5e6d05e6975e65d5e6245e5ea5,
        0xe5b15e5795e5405e5075e4cf5e4965e45e5e4265e3ee5e3b65e37f5e3475e310,
        0x5e2d85e2a15e26a5e2345e1fd5e1c65e1905e15a5e1245e0ee5e0b85e0825e04,
        0xc5e0175dfe15dfac5df775df425df0d5ded95dea45de705de3b5de075ddd35dd,
        0x9f5dd6c5dd385dd045dcd15dc9e5dc6b5dc385dc055dbd25db9f5db6d5db3a5d,
        0xb085dad65daa45da725da405da0f5d9dd5d9ac5d97a5d9495d9185d8e75d8b65,
        0xd8865d8555d8255d7f45d7c45d7945d7645d7345d7045d6d55d6a55d6765d647,
        0x5d6175d5e85d5ba5d58b5d55c5d52d5d4ff5d4d15d4a25d4745d4465d4185d3e,
        0xb5d3bd5d38f5d3625d3355d3075d2da5d2ad5d2805d2545d2275d1fa5d1ce5d1,
        0xa25d1755d1495d11d5d0f15d0c65d09a5d06e5d0435d0175cfec5cfc15cf965c,
        0xf6b5cf405cf165ceeb5cec05ce965ce6c5ce425ce185cdee5cdc45cd9a5cd705,
        0xcd475cd1d5ccf45cccb5cca25cc785cc505cc275cbfe5cbd55cbad5cb845cb5c,
        0x5cb345cb0c5cae45cabc5ca945ca6c5ca455ca1d5c9f65c9ce5c9a75c9805c95,
        0x95c9325c90b5c8e55c8be5c8985c8715c84b5c8255c7ff5c7d95c7b35c78d5c7,
        0x675c7415c71c5c6f65c6d15c6ac5c6875c6625c63d5c6185c5f35c5ce5c5aa5c,
        0x5855c5615c53d5c5195c4f45c4d05c4ad5c4895c4655c4415c41e5c3fa5c3d75,
        0xc3b45c3915c36e5c34b5c3285c3055c2e25c2c05c29d5c27b5c2595c2365c214,
        0x5c1f25c1d05c1ae5c18d5c16b5c1495c1285c1075c0e55c0c45c0a35c0825c06,
        0x15c0405c01f5bfff5bfde5bfbe5bf9d5bf7d5bf5d5bf3d5bf1d5befd5bedd5be,
        0xbd5be9e5be7e5be5f5be3f5be205be015bde15bdc25bda35bd855bd665bd475b,
        0xd295bd0a5bcec5bccd5bcaf5bc915bc735bc555bc375bc195bbfb5bbde5bbc05,
        0xbba35bb855bb685bb4b5bb2e5bb115baf45bad75baba5ba9e5ba815ba655ba48,
        0x5ba2c5ba105b9f45b9d75b9bc5b9a05b9845b9685b94c5b9315b9155b8fa5b8d,
        0xf5b8c45b8a95b88e5b8735b8585b83d5b8225b8085b7ed5b7d35b7b85b79e5b7,
        0x845b76a5b7505b7365b71c5b7025b6e95b6cf5b6b65b69c5b6835b66a5b6515b,
        0x6385b61f5b6065b5ed5b5d45b5bc5b5a35b58b5b5725b55a5b5425b5295b5115,
        0xb4f95b4e25b4ca5b4b25b49a5b4835b46b5b4545b43d5b4265b40f5b3f75b3e1,
        0x5b3ca5b3b35b39c5b3865b36f5b3595b3425b32c5b3165b3005b2ea5b2d45b2b,
        0xe5b2a85b2925b27d5b2675b2525b23c5b2275b2125b1fd5b1e85b1d35b1be5b1,
        0xa95b1955b1805b16b5b1575b1435b12e5b11a5b1065b0f25b0de5b0ca5b0b75b,
        0x0a35b08f5b07c5b0685b0555b0425b02f5b01c5b0095aff65afe35afd05afbd5,
        0xafab5af985af865af745af615af4f5af3d5af2b5af195af075aef65aee45aed2,
        0x5aec15aeaf5ae9e5ae8d5ae7c5ae6b5ae5a5ae495ae385ae275ae165ae065adf,
        0x55ade55add55adc45adb45ada45ad945ad845ad755ad655ad555ad465ad365ad,
        0x275ad185ad085acf95acea5acdb5accc5acbe5acaf5aca05ac925ac835ac755a,
        0xc675ac595ac4a5ac3c5ac2e5ac215ac135ac055abf85abea5abdd5abcf5abc25,
        0xabb55aba85ab9b5ab8e5ab815ab755ab685ab5b5ab4f5ab435ab365ab2a5ab1e,
        0x5ab125ab065aafa5aaee5aae35aad75aacc5aac05aab55aaaa5aa9e5aa935aa8,
        0x85aa7e5aa735aa685aa5d5aa535aa485aa3e5aa345aa2a5aa205aa155aa0c5aa,
        0x025a9f85a9ee5a9e55a9db5a9d25a9c95a9bf5a9b65a9ad5a9a45a99c5a9935a,
        0x98a5a9825a9795a9715a9685a9605a9585a9505a9485a9405a9395a9315a9295,
        0xa9225a91b5a9135a90c5a9055a8fe5a8f75a8f05a8e95a8e35a8dc5a8d65a8cf,
        0x5a8c95a8c35a8bd5a8b75a8b15a8ab5a8a55a8a05a89a5a8955a8905a88a5a88,
        0x55a8805a87b5a8765a8725a86d5a8685a8645a85f5a85b5a8575a8535a84f5a8,
        0x4b5a8475a8435a8405a83c5a8395a8365a8325a82f5a82c5a8295a8275a8245a,
        0x8215a81f5a81c5a81a5a8185a8155a8135a8125a8105a80e5a80c5a80b5a8095,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 137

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
        checkHeight grid (reachTick 74 137) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 137 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 137 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 137 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P137
