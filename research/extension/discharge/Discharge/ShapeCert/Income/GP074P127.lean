import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P127

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000067bff67bfa67bf367be967bdc67bcd67bbb67ba667b8e67b7367b5667b3,
        0x667b1367aee67ac667a9c67a6f67a3f67a0e679d9679a2679696792e678f0678,
        0xb06786e67829677e36779a6774f67703676b46766467611675bd675676750f67,
        0x4b56745a673fd6739f6733f672de6727b67217671b16714a670e2670786700e6,
        0x6fa266f3566ec766e5866de866d7666d0466c9166c1e66ba966b3466abd66a46,
        0x669cf66956668dd66864667ea6676f666f466678665fc6657f66502664846640,
        0x6663886630a6628b6620c6618c6610d6608d6600c65f8c65f0c65e8b65e0a65d,
        0x8a65d0965c8865c0765b8565b0465a8365a0265980658ff6587e657fd6577c65,
        0x6fb6567a655f965578654f765477653f665376652f665276651f665176650f66,
        0x507764ff864f7964efa64e7b64dfd64d7f64d0164c8364c0564b8864b0b64a8e,
        0x64a1264995649196489d64822647a66472b646b164636645bc64542644c86444,
        0xf643d66435d642e46426c641f46417d641056408e6401863fa163f2b63eb563e,
        0x4063dca63d5563ce163c6c63bf863b8563b1163a9e63a2c639b963947638d563,
        0x864637f26378263711636a163631635c163552634e36347463406633986332a6,
        0x32bd6324f631e3631766310a6309e6303262fc762f5c62ef262e8762e1d62db3,
        0x62d4a62ce162c7862c0f62ba762b3f62ad862a7062a09629a36293c628d66287,
        0x06280b627a662741626dc6267862613625b06254c624e96248662423623c1623,
        0x5f622fd6229c6223b621da6217962119620b86205961ff961f9a61f3b61edc61,
        0xe7e61e2061dc261d6461d0761ca961c4d61bf061b9461b3861adc61a8061a256,
        0x19ca6196f61915618bb6186161807617ae61754616fb616a36164a615f26159a,
        0x61542614eb614946143d613e66139061339612e36128e61238611e36118e6113,
        0x9610e4610906103c60fe860f9460f4160eee60e9b60e4860df660da360d5160c,
        0xff60cae60c5c60c0b60bba60b6a60b1960ac960a7960a29609d96098a6093b60,
        0x8ec6089d6084e60800607b26076460716606c96067b6062e605e160595605486,
        0x04fc604b06046460418603cd6038260336602ec602a1602566020c601c260178,
        0x6012e600e56009c60052600095ffc15ff785ff305fee85fea05fe585fe105fdc,
        0x95fd825fd3a5fcf45fcad5fc665fc205fbda5fb945fb4e5fb085fac35fa7e5fa,
        0x395f9f45f9af5f96a5f9265f8e25f89e5f85a5f8165f7d35f78f5f74c5f7095f,
        0x6c65f6845f6415f5ff5f5bd5f57b5f5395f4f75f4b65f4745f4335f3f25f3b15,
        0xf3715f3305f2f05f2b05f26f5f2305f1f05f1b05f1715f1325f0f25f0b45f075,
        0x5f0365eff85efb95ef7b5ef3d5eeff5eec25ee845ee475ee095edcc5ed8f5ed5,
        0x25ed165ecd95ec9d5ec615ec255ebe95ebad5eb715eb365eafa5eabf5ea845ea,
        0x495ea0f5e9d45e9995e95f5e9255e8eb5e8b15e8775e83e5e8045e7cb5e7915e,
        0x7585e71f5e6e75e6ae5e6755e63d5e6055e5cd5e5955e55d5e5255e4ed5e4b65,
        0xe47f5e4485e4105e3da5e3a35e36c5e3365e2ff5e2c95e2935e25d5e2275e1f1,
        0x5e1bc5e1865e1515e11b5e0e65e0b15e07d5e0485e0135dfdf5dfaa5df765df4,
        0x25df0e5deda5dea65de735de3f5de0c5ddd95dda65dd735dd405dd0d5dcda5dc,
        0xa85dc755dc435dc115dbdf5dbad5db7b5db4a5db185dae75dab55da845da535d,
        0xa225d9f15d9c05d9905d95f5d92f5d8ff5d8cf5d89f5d86f5d83f5d80f5d7df5,
        0xd7b05d7815d7515d7225d6f35d6c45d6965d6675d6385d60a5d5db5d5ad5d57f,
        0x5d5515d5235d4f55d4c85d49a5d46d5d43f5d4125d3e55d3b85d38b5d35e5d33,
        0x15d3055d2d85d2ac5d2805d2535d2275d1fb5d1cf5d1a45d1785d14c5d1215d0,
        0xf65d0ca5d09f5d0745d0495d01f5cff45cfc95cf9f5cf745cf4a5cf205cef65c,
        0xecc5cea25ce785ce4e5ce255cdfb5cdd25cda95cd7f5cd565cd2d5cd055ccdc5,
        0xccb35cc8a5cc625cc3a5cc115cbe95cbc15cb995cb715cb495cb225cafa5cad3,
        0x5caab5ca845ca5d5ca365ca0f5c9e85c9c15c99a5c9745c94d5c9275c9005c8d,
        0xa5c8b45c88e5c8685c8425c81c5c7f75c7d15c7ac5c7865c7615c73c5c7175c6,
        0xf25c6cd5c6a85c6835c65f5c63a5c6165c5f15c5cd5c5a95c5855c5615c53d5c,
        0x5195c4f65c4d25c4ae5c48b5c4685c4445c4215c3fe5c3db5c3b85c3965c3735,
        0xc3505c32e5c30b5c2e95c2c75c2a55c2835c2615c23f5c21d5c1fb5c1da5c1b8,
        0x5c1975c1755c1545c1335c1125c0f15c0d05c0af5c08f5c06e5c04d5c02d5c00,
        0xd5bfec5bfcc5bfac5bf8c5bf6c5bf4c5bf2d5bf0d5beed5bece5beaf5be8f5be,
        0x705be515be325be135bdf45bdd55bdb75bd985bd795bd5b5bd3d5bd1e5bd005b,
        0xce25bcc45bca65bc885bc6b5bc4d5bc2f5bc125bbf45bbd75bbba5bb9d5bb805,
        0xbb635bb465bb295bb0c5baf05bad35bab75ba9a5ba7e5ba625ba465ba2a5ba0e,
        0x5b9f25b9d65b9ba5b99f5b9835b9685b94c5b9315b9165b8fb5b8e05b8c55b8a,
        0xa5b88f5b8745b85a5b83f5b8255b80b5b7f05b7d65b7bc5b7a25b7885b76e5b7,
        0x545b73b5b7215b7085b6ee5b6d55b6bc5b6a25b6895b6705b6575b63e5b6265b,
        0x60d5b5f45b5dc5b5c35b5ab5b5935b57b5b5625b54a5b5325b51b5b5035b4eb5,
        0xb4d35b4bc5b4a55b48d5b4765b45f5b4485b4305b41a5b4035b3ec5b3d55b3bf,
        0x5b3a85b3925b37b5b3655b34f5b3395b3225b30d5b2f75b2e15b2cb5b2b55b2a,
        0x05b28a5b2755b2605b24b5b2355b2205b20b5b1f65b1e25b1cd5b1b85b1a45b1,
        0x8f5b17b5b1665b1525b13e5b12a5b1165b1025b0ee5b0db5b0c75b0b35b0a05b,
        0x08c5b0795b0665b0535b0405b02d5b01a5b0075aff45afe15afcf5afbc5afaa5,
        0xaf975af855af735af615af4f5af3d5af2b5af195af085aef65aee55aed35aec2,
        0x5aeb05ae9f5ae8e5ae7d5ae6c5ae5b5ae4b5ae3a5ae295ae195ae085adf85ade,
        0x85add75adc75adb75ada75ad975ad885ad785ad685ad595ad495ad3a5ad2b5ad,
        0x1c5ad0c5acfd5acef5ace05acd15acc25acb45aca55ac975ac885ac7a5ac6c5a,
        0xc5e5ac505ac425ac345ac265ac185ac0b5abfd5abf05abe35abd55abc85abbb5,
        0xabae5aba15ab945ab885ab7b5ab6e5ab625ab555ab495ab3d5ab315ab255ab19,
        0x5ab0d5ab015aaf55aaea5aade5aad35aac75aabc5aab15aaa65aa9a5aa905aa8,
        0x55aa7a5aa6f5aa655aa5a5aa505aa455aa3b5aa315aa275aa1d5aa135aa095a9,
        0xff5a9f65a9ec5a9e35a9d95a9d05a9c75a9be5a9b55a9ac5a9a35a99a5a9925a,
        0x9895a9805a9785a9705a9675a95f5a9575a94f5a9475a9405a9385a9305a9295,
        0xa9225a91a5a9135a90c5a9055a8fe5a8f75a8f05a8e95a8e35a8dc5a8d65a8d0,
        0x5a8c95a8c35a8bd5a8b75a8b15a8ac5a8a65a8a05a89b5a8955a8905a88b5a88,
        0x65a8815a87c5a8775a8725a86e5a8695a8655a8605a85c5a8585a8545a8505a8,
        0x4c5a8485a8445a8415a83d5a83a5a8365a8335a8305a82d5a82a5a8275a8255a,
        0x8225a81f5a81d5a81b5a8185a8165a8145a8125a8105a80f5a80d5a80b5a80a5,
        0xa8095a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x67bff67bfc67bf767bee67be367bd567bc467bb067b9a67b8067b6467b4667b2,
        0x567b0167ada67ab167a8567a5767a26679f3679be679866794c6790f678d0678,
        0x8f6784c67806677be6777567729676db6768c6763a675e7675926753b674e267,
        0x4886742c673ce6736f6730e672ac67249671e46717d67116670ad6704366fd86,
        0x6f6b66efe66e8f66e1f66daf66d3d66ccb66c5766be366b6e66af866a8266a0a,
        0x669926691a668a066827667ac66731666b66663a665bd66540664c366445663c,
        0x766349662ca6624b661cc6614c660cc6604c65fcc65f4c65ecb65e4b65dca65d,
        0x4965cc865c4765bc665b4565ac365a42659c165940658bf6583d657bc6573b65,
        0x6ba65639655b865538654b765436653b665336652b665236651b665136650b76,
        0x503764fb864f3964ebb64e3c64dbe64d4064cc264c4464bc764b4964acc64a50,
        0x649d364957648db6485f647e464769646ee64673645f96457f645056448b6441,
        0x26439964321642a864230641b864141640ca6405363fdc63f6663ef063e7a63e,
        0x0563d9063d1b63ca763c3263bbe63b4b63ad863a65639f2639806390e6389c63,
        0x82b637ba63749636d963669635f9635896351a634ab6343d633cf63361632f36,
        0x328663219631ac63140630d46306862ffd62f9262f2762ebc62e5262de862d7f,
        0x62d1562cac62c4462bdb62b7362b0b62aa462a3d629d66296f62909628a36283,
        0xd627d8627736270e626aa62645625e16257e6251a624b762455623f262390623,
        0x2e622cc6226b6220a621a962149620e8620896202961fc961f6a61f0b61ead61,
        0xe4f61df061d9361d3561cd861c7b61c1e61bc261b6661b0a61aae61a53619f86,
        0x199d61942618e86188e61834617da6178161728616cf616766161e615c66156e,
        0x61517614bf6146861411613bb613646130e612b8612636120d611b8611636110,
        0xf610ba610666101260fbe60f6b60f1760ec460e7160e1f60dcc60d7a60d2860c,
        0xd660c8560c3460be360b9260b4160af160aa160a5160a01609b1609626091360,
        0x8c46087660827607d96078b6073d606ef606a26065560608605bb6056e605226,
        0x04d66048a6043e603f2603a76035c60311602c66027c60231601e76019d60153,
        0x6010a600c0600776002e5ffe55ff9c5ff545ff0c5fec45fe7c5fe345fdec5fda,
        0x55fd5e5fd175fcd05fc8a5fc435fbfd5fbb75fb715fb2b5fae65faa05fa5b5fa,
        0x165f9d15f98d5f9485f9045f8c05f87c5f8385f7f55f7b15f76e5f72b5f6e85f,
        0x6a55f6625f6205f5de5f59c5f55a5f5185f4d65f4955f4545f4135f3d25f3915,
        0xf3505f3105f2d05f28f5f24f5f2105f1d05f1915f1515f1125f0d35f0945f055,
        0x5f0175efd85ef9a5ef5c5ef1e5eee05eea35ee655ee285edeb5edae5ed715ed3,
        0x45ecf75ecbb5ec7f5ec435ec075ebcb5eb8f5eb545eb185eadd5eaa25ea675ea,
        0x2c5e9f15e9b75e97c5e9425e9085e8ce5e8945e85a5e8215e7e75e7ae5e7755e,
        0x73c5e7035e6ca5e6925e6595e6215e5e95e5b15e5795e5415e5095e4d25e49a5,
        0xe4635e42c5e3f55e3be5e3875e3515e31a5e2e45e2ae5e2785e2425e20c5e1d6,
        0x5e1a15e16b5e1365e1015e0cc5e0975e0625e02d5dff95dfc55df905df5c5df2,
        0x85def45dec05de8d5de595de265ddf25ddbf5dd8c5dd595dd265dcf45dcc15dc,
        0x8f5dc5c5dc2a5dbf85dbc65db945db625db315daff5dace5da9d5da6c5da3b5d,
        0xa0a5d9d95d9a85d9785d9475d9175d8e75d8b75d8875d8575d8275d7f75d7c85,
        0xd7985d7695d73a5d70b5d6dc5d6ad5d67e5d6505d6215d5f35d5c45d5965d568,
        0x5d53a5d50c5d4de5d4b15d4835d4565d4295d3fb5d3ce5d3a15d3745d3485d31,
        0xb5d2ee5d2c25d2965d2695d23d5d2115d1e55d1ba5d18e5d1625d1375d10b5d0,
        0xe05d0b55d08a5d05f5d0345d0095cfdf5cfb45cf8a5cf5f5cf355cf0b5cee15c,
        0xeb75ce8d5ce635ce3a5ce105cde75cdbd5cd945cd6b5cd425cd195ccf05ccc75,
        0xcc9f5cc765cc4e5cc255cbfd5cbd55cbad5cb855cb5d5cb365cb0e5cae65cabf,
        0x5ca985ca705ca495ca225c9fb5c9d45c9ae5c9875c9605c93a5c9135c8ed5c8c,
        0x75c8a15c87b5c8555c82f5c80a5c7e45c7be5c7995c7745c74e5c7295c7045c6,
        0xdf5c6ba5c6965c6715c64c5c6285c6035c5df5c5bb5c5975c5735c54f5c52b5c,
        0x5075c4e45c4c05c49d5c4795c4565c4335c4105c3ed5c3ca5c3a75c3845c3625,
        0xc33f5c31d5c2fa5c2d85c2b65c2945c2725c2505c22e5c20c5c1eb5c1c95c1a7,
        0x5c1865c1655c1445c1235c1015c0e15c0c05c09f5c07e5c05e5c03d5c01d5bff,
        0xd5bfdc5bfbc5bf9c5bf7c5bf5c5bf3c5bf1d5befd5bede5bebe5be9f5be805be,
        0x605be415be225be035bde55bdc65bda75bd895bd6a5bd4c5bd2d5bd0f5bcf15b,
        0xcd35bcb55bc975bc795bc5c5bc3e5bc215bc035bbe65bbc95bbab5bb8e5bb715,
        0xbb545bb375bb1b5bafe5bae15bac55baa85ba8c5ba705ba545ba385ba1c5ba00,
        0x5b9e45b9c85b9ad5b9915b9755b95a5b93f5b9235b9085b8ed5b8d25b8b75b89,
        0xd5b8825b8675b84d5b8325b8185b7fd5b7e35b7c95b7af5b7955b77b5b7615b7,
        0x485b72e5b7145b6fb5b6e15b6c85b6af5b6965b67d5b6645b64b5b6325b6195b,
        0x6015b5e85b5d05b5b75b59f5b5875b56e5b5565b53e5b5275b50f5b4f75b4df5,
        0xb4c85b4b05b4995b4815b46a5b4535b43c5b4255b40e5b3f75b3e15b3ca5b3b3,
        0x5b39d5b3865b3705b35a5b3445b32d5b3175b3025b2ec5b2d65b2c05b2ab5b29,
        0x55b2805b26a5b2555b2405b22b5b2165b2015b1ec5b1d75b1c35b1ae5b1995b1,
        0x855b1715b15c5b1485b1345b1205b10c5b0f85b0e45b0d15b0bd5b0aa5b0965b,
        0x0835b06f5b05c5b0495b0365b0235b0105affd5afeb5afd85afc55afb35afa15,
        0xaf8e5af7c5af6a5af585af465af345af225af105aeff5aeed5aedc5aeca5aeb9,
        0x5aea85ae975ae865ae755ae645ae535ae425ae325ae215ae105ae005adf05ade,
        0x05adcf5adbf5adaf5ad9f5ad905ad805ad705ad615ad515ad425ad325ad235ad,
        0x145ad055acf65ace75acd85acca5acbb5acac5ac9e5ac8f5ac815ac735ac655a,
        0xc575ac495ac3b5ac2d5ac1f5ac125ac045abf75abe95abdc5abcf5abc25abb55,
        0xaba85ab9b5ab8e5ab815ab755ab685ab5c5ab4f5ab435ab375ab2b5ab1f5ab13,
        0x5ab075aafb5aaef5aae45aad85aacd5aac15aab65aaab5aaa05aa955aa8a5aa7,
        0xf5aa755aa6a5aa5f5aa555aa4a5aa405aa365aa2c5aa225aa185aa0e5aa045a9,
        0xfb5a9f15a9e75a9de5a9d55a9cb5a9c25a9b95a9b05a9a75a99f5a9965a98d5a,
        0x9855a97c5a9745a96c5a9635a95b5a9535a94b5a9445a93c5a9345a92d5a9255,
        0xa91e5a9175a90f5a9085a9015a8fa5a8f45a8ed5a8e65a8e05a8d95a8d35a8cd,
        0x5a8c65a8c05a8ba5a8b45a8af5a8a95a8a35a89e5a8985a8935a88e5a8885a88,
        0x35a87e5a8795a8755a8705a86b5a8675a8625a85e5a85a5a8565a8525a84e5a8,
        0x4a5a8465a8435a83f5a83c5a8385a8355a8325a82f5a82c5a8295a8265a8235a,
        0x8215a81e5a81c5a81a5a8175a8155a8135a8115a80f5a80e5a80c5a80b5a8095,
        0xa8085a8075a8065a8055a8045a8035a8025a8025a8015a8015a8005a8005a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 74 127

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
        checkHeight grid (reachTick 74 127) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 74 127 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 74 127 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 74 127 :=
    scanned valid (by decide +kernel)

theorem paid320 : Done (Earns Charts.extra .double₂ .second false)
        .double₂ .second false 74 127 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP074P127
