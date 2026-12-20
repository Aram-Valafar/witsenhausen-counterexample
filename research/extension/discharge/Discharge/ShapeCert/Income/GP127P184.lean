import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP127P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ff775fde75fb375f7775f2b75ed075e6475deb75d6375ccd75c2b75b7,
        0xd75ac475a00759327585c7577d75697755ab754b8753c0752c4751c3750be74f,
        0xb674eac74da074c9274b8274a71749607484e7473c7462b7451974408742f874,
        0x1e9740db73fce73ec273db873caf73ba873aa27399e7389c7379c7369e735a17,
        0x34a6733ae732b7731c2730d072fdf72ef072e0472d1972c3072b4a72a6572982,
        0x728a1727c2726e57260a725317245a72384722b1721df7210f7204171f7471ea,
        0xa71de171d1a71c5471b9071ace71a0d7194e71891717d57171b71662715aa714,
        0xf5714407138d712dc7122c7117d710d07102470f7970ed070e2870d8170cdc70,
        0xc3870b9570af370a53709b37091570878707dc70741706a87060f70578704e27,
        0x044c703b870325702937020170171700e2700546ffc76ff3a6feaf6fe246fd9b,
        0x6fd126fc8a6fc036fb7e6faf86fa746f9f16f96e6f8ec6f86b6f7eb6f76c6f6e,
        0xd6f66f6f5f26f5766f4fa6f47f6f4056f38c6f3136f29b6f2246f1ad6f1376f0,
        0xc26f04e6efda6ef676eef46ee826ee116eda06ed306ecc16ec526ebe46eb776e,
        0xb0a6ea9d6ea316e9c66e95b6e8f16e8886e81f6e7b66e74f6e6e76e6806e61a6,
        0xe5b46e54f6e4ea6e4866e4226e3bf6e35c6e2fa6e2986e2376e1d66e1766e116,
        0x6e0b76e0586dff96df9b6df3e6dee16de846de286ddcc6dd716dd166dcbb6dc6,
        0x16dc076dbae6db556dafc6daa46da4d6d9f56d99e6d9486d8f26d89c6d8476d7,
        0xf26d79d6d7496d6f56d6a16d64e6d5fb6d5a96d5576d5056d4b46d4636d4126d,
        0x3c26d3726d3226d2d26d2836d2356d1e66d1986d14a6d0fd6d0b06d0636d0176,
        0xcfca6cf7f6cf336cee86ce9d6ce526ce086cdbe6cd746cd2a6cce16cc986cc50,
        0x6cc076cbbf6cb776cb306cae96caa26ca5b6ca146c9ce6c9886c9436c8fd6c8b,
        0x86c8736c82f6c7ea6c7a66c7626c71f6c6dc6c6986c6566c6136c5d16c58e6c5,
        0x4d6c50b6c4ca6c4886c4476c4076c3c66c3866c3466c3066c2c76c2876c2486c,
        0x2096c1cb6c18c6c14e6c1106c0d26c0946c0576c01a6bfdd6bfa06bf646bf276,
        0xbeeb6beaf6be736be386bdfd6bdc16bd876bd4c6bd116bcd76bc9d6bc636bc29,
        0x6bbf06bbb66bb7d6bb446bb0b6bad36ba9a6ba626ba2a6b9f26b9ba6b9836b94,
        0xb6b9146b8dd6b8a66b8706b8396b8036b7cd6b7976b7616b72c6b6f66b6c16b6,
        0x8c6b6576b6226b5ed6b5b96b5856b5516b51d6b4e96b4b56b4826b44f6b41b6b,
        0x3e86b3b66b3836b3506b31e6b2ec6b2ba6b2886b2566b2256b1f36b1c26b1916,
        0xb1606b12f6b0fe6b0ce6b09d6b06d6b03d6b00d6afdd6afad6af7e6af4e6af1f,
        0x6aef06aec16ae926ae646ae356ae076add86adaa6ad7c6ad4e6ad206acf36acc,
        0x56ac986ac6b6ac3e6ac116abe46abb76ab8b6ab5e6ab326ab066aada6aaae6aa,
        0x826aa566aa2b6a9ff6a9d46a9a96a97e6a9536a9286a8fe6a8d36a8a96a87e6a,
        0x8546a82a6a8006a7d66a7ac6a7836a7596a7306a7076a6de6a6b56a68c6a6636,
        0xa63a6a6126a5e96a5c16a5996a5716a5496a5216a4f96a4d16a4aa6a4826a45b,
        0x6a4346a40d6a3e66a3bf6a3986a3716a34b6a3246a2fe6a2d86a2b16a28b6a26,
        0x56a2406a21a6a1f46a1cf6a1a96a1846a15f6a13a6a1156a0f06a0cb6a0a66a0,
        0x826a05d6a0396a01469ff069fcc69fa869f8469f6069f3d69f1969ef569ed269,
        0xeaf69e8b69e6869e4569e2269e0069ddd69dba69d9869d7569d5369d3069d0e6,
        0x9cec69cca69ca869c8669c6569c4369c2169c0069bdf69bbd69b9c69b7b69b5a,
        0x69b3969b1869af769ad769ab669a9669a7569a5569a3569a15699f5699d5699b,
        0x56999569975699566993669917698f7698d8698b96989a6987b6985c6983d698,
        0x1e697ff697e1697c2697a46978669767697496972b6970d696ef696d1696b369,
        0x696696786965a6963d6962069602695e5695c8695ab6958e6957169554695376,
        0x951b694fe694e2694c5694a96948c6947069454694386941c69400693e4693c9,
        0x693ad69391693766935a6933f6932469308692ed692d2692b76929c692816926,
        0x76924c6923169217691fc691e2691c7691ad69193691796915f691456912b691,
        0x11690f7690de690c4690ab69091690786905e690456902c6901368ffa68fe168,
        0xfc868faf68f9668f7d68f6568f4c68f3468f1b68f0368eeb68ed368eba68ea26,
        0x8e8a68e7268e5a68e4368e2b68e1368dfc68de468dcd68db568d9e68d8768d6f,
        0x68d5868d4168d2a68d1368cfc68ce668ccf68cb868ca268c8b68c7568c5e68c4,
        0x868c3268c1b68c0568bef68bd968bc368bad68b9868b8268b6c68b5668b4168b,
        0x2b68b1668b0168aeb68ad668ac168aac68a9768a8268a6d68a5868a4368a2f68,
        0xa1a68a05689f1689dc689c8689b36899f6898b68977689636894f6893b689276,
        0x8913688ff688eb688d8688c4688b16889d6888a6887668863688506883d6882a,
        0x6881668804687f1687de687cb687b8687a568793687806876e6875b687496873,
        0x7687246871268700686ee686dc686ca686b8686a66869468683686716865f686,
        0x4e6863c6862b6861a68608685f7685e6685d5685c4685b3685a2685916858068,
        0x56f6855f6854e6853d6852d6851c6850c684fc684eb684db684cb684bb684ab6,
        0x849b6848b6847b6846b6845b6844c6843c6842c6841d6840d683fe683ee683df,
        0x683d0683c1683b2683a26839368384683766836768358683496833b6832c6831,
        0xd6830f68300682f2682e4682d5682c7682b9682ab6829d6828f6828168273682,
        0x65682586824a6823c6822f682216821468206681f9681ec681de681d1681c468,
        0x1b7681aa6819d6819068183681766816a6815d6815068144681376812b6811f6,
        0x811268106680fa680ee680e1680d5680c9680bd680b2680a66809a6808e68083,
        0x680776806c6806068055680496803e68033680286801c680116800667ffb67ff,
        0x067fe667fdb67fd067fc567fbb67fb067fa667f9b67f9167f8667f7c67f7267f,
        0x6867f5e67f5467f4a67f4067f3667f2c67f2267f1867f0f67f0567efc67ef267,
        0xee967edf67ed667ecd67ec467eba67eb167ea867e9f67e9667e8e67e8567e7c6,
        0x7e7367e6b67e6267e5a67e5167e4967e4067e3867e3067e2867e2067e1867e10,
        0x67e0867e0067df867df067de867de167dd967dd267dca67dc367dbb67db467da,
        0xd67da667d9f67d9867d9067d8a67d8367d7c67d7567d6e67d6867d6167d5b67d,
        0x5467d4e67d4767d4167d3b67d3567d2e67d2867d2267d1c67d1767d1167d0b67,
        0xd0567d0067cfa67cf467cef67cea67ce467cdf67cda67cd467ccf67cca67cc56,
        0x7cc067cbc67cb767cb267cad67ca967ca467ca067c9b67c9767c9267c8e67c8a,
        0x67c8667c8267c7e67c7a67c7667c7267c6e67c6b67c6767c6367c6067c5c67c5,
        0x967c5667c5267c4f67c4c67c4967c4667c4367c4067c3d67c3a67c3867c3567c,
        0x3267c3067c2d67c2b67c2967c2667c2467c2267c2067c1e67c1c67c1a67c1867,
        0xc1767c1567c1367c1267c1067c0f67c0d67c0c67c0b67c0a67c0967c0867c076,
        0x7c0667c0567c0467c0367c0367c0267c0267c0167c0167c0167c0067c0067c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75ffc75fea75fc875f9575f5175efd75e9a75e2775da675d1875c7c75bd375b2,
        0x075a6175998758c6757ec7570975620755307543b75341752427513f7503974f,
        0x3074e2574d1874c0974af8749e7748d6747c4746b2745a17448f7437f7427074,
        0x1617405373f4773e3c73d3273c2b73b2473a1f7391c7381b7371c7361e735237,
        0x3429733327323c731487305772f6772e7972d8e72ca472bbc72ad7729f372911,
        0x7283172753726777259d724c5723ee7231a7224772176720a771fda71f0f71e4,
        0x571d7d71cb671bf171b2e71a6d719ad718ef7183271777716be716067154f714,
        0x9a713e67133471283711d4711267107970fce70f2470e7c70dd470d2e70c8970,
        0xbe670b4470aa270a0370964708c67082a7078f706f47065b705c37052c704977,
        0x04027036e702db7024a701b9701297009b7000d6ff806fef46fe696fddf6fd56,
        0x6fcce6fc476fbc06fb3b6fab66fa326f9af6f92d6f8ab6f82b6f7ab6f72c6f6a,
        0xe6f6306f5b46f5386f4bc6f4426f3c86f34f6f2d76f25f6f1e86f1726f0fd6f0,
        0x886f0146efa06ef2d6eebb6ee4a6edd96ed686ecf96ec8a6ec1b6ebad6eb406e,
        0xad36ea676e9fc6e9916e9266e8bd6e8536e7eb6e7826e71b6e6b46e64d6e5e76,
        0xe5826e51d6e4b86e4546e3f16e38e6e32b6e2c96e2686e2076e1a66e1466e0e6,
        0x6e0876e0296dfca6df6c6df0f6deb26de566ddfa6dd9e6dd436dce86dc8e6dc3,
        0x46dbda6db816db296dad06da786da216d9ca6d9736d91d6d8c76d8716d81c6d7,
        0xc76d7736d71f6d6cb6d6786d6256d5d26d5806d52e6d4dc6d48b6d43a6d3ea6d,
        0x3996d34a6d2fa6d2ab6d25c6d20d6d1bf6d1716d1246d0d66d0896d03d6cff16,
        0xcfa46cf596cf0d6cec26ce776ce2d6cde36cd996cd4f6cd066ccbd6cc746cc2b,
        0x6cbe36cb9b6cb546cb0c6cac56ca7e6ca386c9f16c9ab6c9666c9206c8db6c89,
        0x66c8516c80d6c7c86c7846c7416c6fd6c6ba6c6776c6346c5f26c5b06c56d6c5,
        0x2c6c4ea6c4a96c4686c4276c3e66c3a66c3666c3266c2e66c2a76c2686c2296c,
        0x1ea6c1ab6c16d6c12f6c0f16c0b36c0766c0386bffb6bfbe6bf826bf456bf096,
        0xbecd6be916be566be1a6bddf6bda46bd696bd2f6bcf46bcba6bc806bc466bc0c,
        0x6bbd36bb9a6bb606bb286baef6bab66ba7e6ba466ba0e6b9d66b99e6b9676b93,
        0x06b8f96b8c26b88b6b8546b81e6b7e86b7b26b77c6b7466b7116b6db6b6a66b6,
        0x716b63c6b6086b5d36b59f6b56b6b5376b5036b4cf6b49c6b4686b4356b4026b,
        0x3cf6b39c6b36a6b3376b3056b2d36b2a16b26f6b23d6b20c6b1db6b1a96b1786,
        0xb1476b1176b0e66b0b56b0856b0556b0256aff56afc56af966af666af376af08,
        0x6aed96aeaa6ae7b6ae4c6ae1e6adef6adc16ad936ad656ad376ad0a6acdc6aca,
        0xf6ac816ac546ac276abfa6abce6aba16ab746ab486ab1c6aaf06aac46aa986aa,
        0x6c6aa416aa156a9ea6a9bf6a9936a9686a93e6a9136a8e86a8be6a8936a8696a,
        0x83f6a8156a7eb6a7c16a7986a76e6a7456a71b6a6f26a6c96a6a06a6776a64f6,
        0xa6266a5fd6a5d56a5ad6a5856a55d6a5356a50d6a4e56a4bd6a4966a46f6a447,
        0x6a4206a3f96a3d26a3ab6a3856a35e6a3376a3116a2eb6a2c46a29e6a2786a25,
        0x36a22d6a2076a1e16a1bc6a1976a1716a14c6a1276a1026a0dd6a0b96a0946a0,
        0x6f6a04b6a0276a00269fde69fba69f9669f7269f4e69f2b69f0769ee469ec069,
        0xe9d69e7a69e5769e3469e1169dee69dcb69da969d8669d6469d4169d1f69cfd6,
        0x9cdb69cb969c9769c7569c5469c3269c1169bef69bce69bad69b8b69b6a69b49,
        0x69b2969b0869ae769ac669aa669a8669a6569a4569a2569a05699e5699c5699a,
        0x56998569965699466992669907698e8698c8698a96988a6986b6984c6982e698,
        0x0f697f0697d2697b36979569776697586973a6971c696fe696e0696c2696a469,
        0x687696696964c6962e69611695f4695d6695b96959c6957f6956369546695296,
        0x950c694f0694d3694b76949b6947e69462694466942a6940e693f2693d6693bb,
        0x6939f69384693686934d6933169316692fb692e0692c5692aa6928f692746925,
        0x96923f6922469209691ef691d5691ba691a0691866916c69152691386911e691,
        0x04690eb690d1690b76909e690846906b69052690386901f6900668fed68fd468,
        0xfbb68fa368f8a68f7168f5968f4068f2868f0f68ef768edf68ec668eae68e966,
        0x8e7e68e6668e4f68e3768e1f68e0768df068dd868dc168daa68d9268d7b68d64,
        0x68d4d68d3668d1f68d0868cf168cda68cc468cad68c9668c8068c6968c5368c3,
        0xd68c2768c1068bfa68be468bce68bb868ba268b8d68b7768b6168b4c68b3668b,
        0x2168b0b68af668ae168acc68ab668aa168a8c68a7768a6268a4e68a3968a2468,
        0xa10689fb689e6689d2689be689a968995689816896d6895968945689316891d6,
        0x8909688f5688e2688ce688ba688a768893688806886d68859688466883368820,
        0x6880d687fa687e7687d4687c2687af6879c6878a687776876568752687406872,
        0xe6871b68709686f7686e5686d3686c1686af6869d6868c6867a6866868657686,
        0x4568634686226861168600685ef685dd685cc685bb685aa68599685896857868,
        0x567685566854668535685256851468504684f3684e3684d3684c3684b3684a36,
        0x8493684836847368463684536844468434684246841568406683f6683e7683d8,
        0x683c8683b9683aa6839b6838c6837d6836e6835f683516834268333683256831,
        0x668308682f9682eb682dd682ce682c0682b2682a468296682886827a6826c682,
        0x5e682516824368235682286821a6820d68200681f2681e5681d8681cb681bd68,
        0x1b0681a3681976818a6817d6817068163681576814a6813e6813168125681186,
        0x810c68100680f4680e8680db680cf680c3680b8680ac680a068094680886807d,
        0x68071680666805a6804f68044680386802d68022680176800c6800167ff667fe,
        0xb67fe067fd567fcb67fc067fb567fab67fa067f9667f8c67f8167f7767f6d67f,
        0x6367f5967f4f67f4567f3b67f3167f2767f1d67f1467f0a67f0067ef767eed67,
        0xee467edb67ed167ec867ebf67eb667ead67ea467e9b67e9267e8967e8067e786,
        0x7e6f67e6667e5e67e5567e4d67e4567e3c67e3467e2c67e2467e1c67e1467e0c,
        0x67e0467dfc67df467dec67de567ddd67dd567dce67dc667dbf67db867db067da,
        0x967da267d9b67d9467d8d67d8667d7f67d7867d7267d6b67d6467d5e67d5767d,
        0x5167d4a67d4467d3e67d3867d3167d2b67d2567d1f67d1967d1467d0e67d0867,
        0xd0267cfd67cf767cf267cec67ce767ce267cdc67cd767cd267ccd67cc867cc36,
        0x7cbe67cb967cb467cb067cab67ca667ca267c9d67c9967c9567c9067c8c67c88,
        0x67c8467c8067c7c67c7867c7467c7067c6c67c6967c6567c6267c5e67c5b67c5,
        0x767c5467c5167c4d67c4a67c4767c4467c4167c3f67c3c67c3967c3667c3467c,
        0x3167c2f67c2c67c2a67c2867c2567c2367c2167c1f67c1d67c1b67c1967c1767,
        0xc1667c1467c1267c1167c0f67c0e67c0d67c0b67c0a67c0967c0867c0767c066,
        0x7c0567c0467c0467c0367c0267c0267c0167c0167c0167c0067c0067c0067c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 127 184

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
        checkHeight grid (reachTick 127 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 127 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 127 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 127 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 127 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 127 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 127 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 127 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 127 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 127 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 127 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 127 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 127 184 129536 130495 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 127 184 130496 130559 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 127 184 :=
    (Slice.join 130495
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP127P184
