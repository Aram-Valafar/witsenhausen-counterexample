import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP073P112

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006400063ffe63ffc63ff963ff463fef63fe963fe263fdb63fd263fc863fb,
        0xe63fb263fa663f9963f8b63f7c63f6c63f5b63f4963f3763f2463f0f63efa63e,
        0xe563ece63eb663e9e63e8563e6b63e5063e3463e1863dfb63ddd63dbe63d9f63,
        0xd7f63d5e63d3c63d1963cf663cd263cae63c8863c6263c3c63c1463bec63bc36,
        0x3b9a63b7063b4563b1963aed63ac163a9363a6563a3763a08639d8639a863977,
        0x6394663914638e1638ae6387a6384663812637dc637a7637716373a63703636c,
        0xb636936365a63621635e8635ae6357463539634fe634c2634866344a6340d633,
        0xd0633936335563317632d8632996325a6321a631da6319a6315a63119630d863,
        0x096630546301262fd062f8d62f4b62f0862ec462e8162e3d62df962db462d706,
        0x2d2b62ce662ca162c5c62c1662bd062b8a62b4462afe62ab862a7162a2a629e3,
        0x6299c629556290e628c66287e62837627ef627a76275e62716626ce626856263,
        0xd625f4625ab625636251a624d1624876243e623f5623ac6236262319622cf622,
        0x866223c621f3621a96215f62115620cc620826203861fee61fa461f5a61f1061,
        0xec661e7c61e3261de861d9e61d5461d0a61cc061c7661c2c61be261b9861b4e6,
        0x1b0461aba61a7061a26619dd6199361949618ff618b56186c61822617d86178f,
        0x61745616fc616b2616696161f615d66158d61543614fa614b1614686141f613d,
        0x66138d61344612fb612b26126a61221611d96119061148610ff610b76106f610,
        0x2760fdf60f9760f4f60f0760ebf60e7860e3060de960da160d5a60d1360ccc60,
        0xc8560c3e60bf760bb060b6960b2260adc60a9560a4f60a09609c36097d609376,
        0x08f1608ab6086560820607da607956074f6070a606c5606806063b605f6605b1,
        0x6056d60528604e46049f6045b60417603d36038f6034b60308602c4602806023,
        0xd601fa601b76017460131600ee600ab60068600265ffe35ffa15ff5f5ff1d5fe,
        0xdb5fe995fe575fe155fdd45fd925fd515fd105fcce5fc8d5fc4c5fc0c5fbcb5f,
        0xb8a5fb4a5fb095fac95fa895fa495fa095f9c95f98a5f94a5f90a5f8cb5f88c5,
        0xf84d5f80e5f7cf5f7905f7515f7135f6d45f6965f6575f6195f5db5f59d5f560,
        0x5f5225f4e45f4a75f4695f42c5f3ef5f3b25f3755f3385f2fb5f2bf5f2825f24,
        0x65f20a5f1ce5f1925f1565f11a5f0de5f0a25f0675f02c5eff05efb55ef7a5ef,
        0x3f5ef045eeca5ee8f5ee555ee1a5ede05eda65ed6c5ed325ecf85ecbe5ec855e,
        0xc4b5ec125ebd85eb9f5eb665eb2d5eaf45eabc5ea835ea4a5ea125e9da5e9a15,
        0xe9695e9315e8fa5e8c25e88a5e8535e81b5e7e45e7ad5e7755e73e5e7075e6d1,
        0x5e69a5e6635e62d5e5f75e5c05e58a5e5545e51e5e4e85e4b25e47d5e4475e41,
        0x25e3dd5e3a75e3725e33d5e3085e2d35e29f5e26a5e2365e2015e1cd5e1995e1,
        0x655e1315e0fd5e0c95e0965e0625e02f5dffb5dfc85df955df625df2f5defc5d,
        0xec95de975de645de325ddff5ddcd5dd9b5dd695dd375dd055dcd35dca25dc705,
        0xdc3f5dc0d5dbdc5dbab5db7a5db495db185dae85dab75da865da565da265d9f5,
        0x5d9c55d9955d9655d9355d9065d8d65d8a65d8775d8485d8185d7e95d7ba5d78,
        0xb5d75c5d72d5d6ff5d6d05d6a25d6735d6455d6175d5e95d5bb5d58d5d55f5d5,
        0x315d5045d4d65d4a95d47b5d44e5d4215d3f45d3c75d39a5d36d5d3405d3145d,
        0x2e75d2bb5d28f5d2625d2365d20a5d1de5d1b25d1875d15b5d12f5d1045d0d95,
        0xd0ad5d0825d0575d02c5d0015cfd65cfab5cf815cf565cf2c5cf015ced75cead,
        0x5ce835ce595ce2f5ce055cddb5cdb25cd885cd5e5cd355cd0c5cce35ccb95cc9,
        0x05cc675cc3f5cc165cbed5cbc55cb9c5cb745cb4b5cb235cafb5cad35caab5ca,
        0x835ca5b5ca345ca0c5c9e45c9bd5c9965c96e5c9475c9205c8f95c8d25c8ab5c,
        0x8845c85e5c8375c8115c7ea5c7c45c79e5c7785c7515c72c5c7065c6e05c6ba5,
        0xc6945c66f5c6495c6245c5ff5c5da5c5b45c58f5c56a5c5465c5215c4fc5c4d7,
        0x5c4b35c48e5c46a5c4465c4225c3fd5c3d95c3b55c3925c36e5c34a5c3265c30,
        0x35c2df5c2bc5c2995c2765c2535c22f5c20d5c1ea5c1c75c1a45c1825c15f5c1,
        0x3d5c11a5c0f85c0d65c0b45c0915c0705c04e5c02c5c00a5bfe85bfc75bfa55b,
        0xf845bf635bf415bf205beff5bede5bebd5be9d5be7c5be5b5be3b5be1a5bdfa5,
        0xbdd95bdb95bd995bd795bd595bd395bd195bcf95bcd95bcba5bc9a5bc7b5bc5b,
        0x5bc3c5bc1d5bbfe5bbdf5bbc05bba15bb825bb635bb445bb265bb075bae95bac,
        0xb5baac5ba8e5ba705ba525ba345ba165b9f85b9db5b9bd5b99f5b9825b9655b9,
        0x475b92a5b90d5b8f05b8d35b8b65b8995b87c5b85f5b8435b8265b80a5b7ed5b,
        0x7d15b7b55b7995b77d5b7615b7455b7295b70d5b6f25b6d65b6ba5b69f5b6845,
        0xb6685b64d5b6325b6175b5fc5b5e15b5c65b5ab5b5915b5765b55c5b5415b527,
        0x5b50c5b4f25b4d85b4be5b4a45b48a5b4705b4575b43d5b4235b40a5b3f05b3d,
        0x75b3be5b3a55b38b5b3725b3595b3405b3285b30f5b2f65b2de5b2c55b2ad5b2,
        0x945b27c5b2645b24c5b2345b21c5b2045b1ec5b1d45b1bc5b1a55b18d5b1765b,
        0x15f5b1475b1305b1195b1025b0eb5b0d45b0bd5b0a65b0905b0795b0635b04c5,
        0xb0365b01f5b0095aff35afdd5afc75afb15af9b5af865af705af5a5af455af2f,
        0x5af1a5af055aeef5aeda5aec55aeb05ae9b5ae865ae725ae5d5ae485ae345ae1,
        0xf5ae0b5adf75ade25adce5adba5ada65ad925ad7e5ad6b5ad575ad435ad305ad,
        0x1c5ad095acf65ace35accf5acbc5aca95ac965ac845ac715ac5e5ac4b5ac395a,
        0xc265ac145ac025abf05abdd5abcb5abb95aba75ab965ab845ab725ab615ab4f5,
        0xab3e5ab2c5ab1b5ab0a5aaf95aae85aad75aac65aab55aaa45aa935aa835aa72,
        0x5aa625aa515aa415aa315aa215aa115aa015a9f15a9e15a9d15a9c25a9b25a9a,
        0x35a9935a9845a9755a9655a9565a9475a9385a9295a91b5a90c5a8fd5a8ef5a8,
        0xe05a8d25a8c45a8b55a8a75a8995a88b5a87d5a86f5a8615a8545a8465a8395a,
        0x82b5a81e5a8115a8035a7f65a7e95a7dc5a7cf5a7c35a7b65a7a95a79d5a7905,
        0xa7845a7775a76b5a75f5a7535a7475a73b5a72f5a7235a7185a70c5a7015a6f5,
        0x5a6ea5a6df5a6d35a6c85a6bd5a6b25a6a75a69d5a6925a6875a67d5a6725a66,
        0x85a65e5a6535a6495a63f5a6355a62b5a6225a6185a60e5a6055a5fb5a5f25a5,
        0xe95a5df5a5d65a5cd5a5c45a5bb5a5b35a5aa5a5a15a5995a5905a5885a5805a,
        0x5785a56f5a5675a55f5a5585a5505a5485a5415a5395a5325a52a5a5235a51c5,
        0xa5155a50e5a5075a5005a4f95a4f35a4ec5a4e65a4df5a4d95a4d35a4cd5a4c6,
        0x5a4c15a4bb5a4b55a4af5a4aa5a4a45a49f5a4995a4945a48f5a48a5a4855a48,
        0x05a47b5a4765a4725a46d5a4695a4645a4605a45c5a4585a4545a4505a44c5a4,
        0x495a4455a4415a43e5a43b5a4375a4345a4315a42e5a42b5a4285a4265a4235a,
        0x4205a41e5a41c5a4195a4175a4155a4135a4115a4105a40e5a40c5a40b5a4095,
        0xa4085a4075a4065a4055a4045a4035a4025a4025a4015a4015a4005a4005a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6400063fff63ffd63ffa63ff663ff263fec63fe663fde63fd663fcd63fc363fb,
        0x863fac63f9f63f9263f8363f7463f6363f5263f4063f2d63f1a63f0563eef63e,
        0xd963ec263eaa63e9163e7863e5d63e4263e2663e0a63dec63dce63daf63d8f63,
        0xd6e63d4d63d2b63d0863ce463cc063c9b63c7563c4f63c2863c0063bd863bae6,
        0x3b8563b5a63b2f63b0363ad763aaa63a7c63a4e63a1f639f0639c06398f6395e,
        0x6392d638fa638c763894638606382c637f7637c16378c637556371e636e7636a,
        0xf636776363e63605635cb63591635566351b634e0634a4634686342c633ef633,
        0xb16337463336632f7632b9632796323a631fa631ba6317a63139630f8630b763,
        0x0756303362ff162faf62f6c62f2962ee662ea262e5f62e1b62dd762d9262d4d6,
        0x2d0962cc462c7e62c3962bf362bad62b6762b2162adb62a9462a4e62a07629c0,
        0x6297962931628ea628a26285a62813627cb627836273a626f2626aa626616261,
        0x8625d0625876253e624f5624ac624636241a623d0623876233e622f4622ab622,
        0x6162217621ce621846213a620f0620a76205d6201361fc961f7f61f3561eeb61,
        0xea161e5761e0d61dc361d7961d2f61ce561c9b61c5161c0761bbd61b7361b296,
        0x1adf61a9561a4b61a01619b86196e61924618da6189061847617fd617b36176a,
        0x61720616d76168d61644615fa615b1615686151f614d56148c61443613fa613b,
        0x16136861320612d76128e61245611fd611b46116c61124610db610936104b610,
        0x0360fbb60f7360f2b60ee360e9c60e5460e0c60dc560d7e60d3660cef60ca860,
        0xc6160c1a60bd360b8c60b4660aff60ab960a7260a2c609e6609a06095a609146,
        0x08ce6088860842607fd607b7607726072d606e7606a26065d60618605d46058f,
        0x6054a60506604c26047d60439603f5603b16036d60329602e6602a26025f6021,
        0xb601d860195601526010f600cc6008a60047600045ffc25ff805ff3e5fefc5fe,
        0xba5fe785fe365fdf45fdb35fd715fd305fcef5fcae5fc6d5fc2c5fbeb5fbab5f,
        0xb6a5fb2a5fae95faa95fa695fa295f9e95f9a95f96a5f92a5f8eb5f8ab5f86c5,
        0xf82d5f7ee5f7af5f7715f7325f6f35f6b55f6775f6385f5fa5f5bc5f57e5f541,
        0x5f5035f4c55f4885f44b5f40d5f3d05f3935f3575f31a5f2dd5f2a15f2645f22,
        0x85f1ec5f1b05f1745f1385f0fc5f0c05f0855f0495f00e5efd35ef985ef5d5ef,
        0x225eee75eeac5ee725ee375edfd5edc35ed895ed4f5ed155ecdb5eca15ec685e,
        0xc2e5ebf55ebbc5eb835eb4a5eb115ead85ea9f5ea675ea2e5e9f65e9be5e9855,
        0xe94d5e9155e8de5e8a65e86e5e8375e7ff5e7c85e7915e75a5e7235e6ec5e6b5,
        0x5e67f5e6485e6125e5db5e5a55e56f5e5395e5035e4cd5e4985e4625e42d5e3f,
        0x75e3c25e38d5e3585e3235e2ee5e2b95e2845e2505e21c5e1e75e1b35e17f5e1,
        0x4b5e1175e0e35e0af5e07c5e0485e0155dfe25dfae5df7b5df485df155dee35d,
        0xeb05de7d5de4b5de185dde65ddb45dd825dd505dd1e5dcec5dcbb5dc895dc575,
        0xdc265dbf55dbc45db935db625db315db005dacf5da9f5da6e5da3e5da0d5d9dd,
        0x5d9ad5d97d5d94d5d91d5d8ee5d8be5d88f5d85f5d8305d8015d7d25d7a35d77,
        0x45d7455d7165d6e75d6b95d68a5d65c5d62e5d6005d5d25d5a45d5765d5485d5,
        0x1a5d4ed5d4bf5d4925d4655d4375d40a5d3dd5d3b05d3845d3575d32a5d2fe5d,
        0x2d15d2a55d2795d24c5d2205d1f45d1c85d19d5d1715d1455d11a5d0ee5d0c35,
        0xd0985d06d5d0415d0165cfec5cfc15cf965cf6c5cf415cf175ceec5cec25ce98,
        0x5ce6e5ce445ce1a5cdf05cdc65cd9d5cd735cd4a5cd205ccf75ccce5cca55cc7,
        0xc5cc535cc2a5cc015cbd95cbb05cb885cb5f5cb375cb0f5cae75cabf5ca975ca,
        0x6f5ca475ca205c9f85c9d15c9a95c9825c95b5c9345c90c5c8e55c8bf5c8985c,
        0x8715c84a5c8245c7fd5c7d75c7b15c78b5c7655c73e5c7195c6f35c6cd5c6a75,
        0xc6825c65c5c6375c6115c5ec5c5c75c5a25c57d5c5585c5335c50e5c4ea5c4c5,
        0x5c4a15c47c5c4585c4345c40f5c3eb5c3c75c3a45c3805c35c5c3385c3155c2f,
        0x15c2ce5c2aa5c2875c2645c2415c21e5c1fb5c1d85c1b65c1935c1705c14e5c1,
        0x2b5c1095c0e75c0c55c0a25c0805c05f5c03d5c01b5bff95bfd85bfb65bf955b,
        0xf735bf525bf315bf105beef5bece5bead5be8c5be6b5be4b5be2a5be0a5bde95,
        0xbdc95bda95bd895bd695bd495bd295bd095bce95bcca5bcaa5bc8a5bc6b5bc4c,
        0x5bc2c5bc0d5bbee5bbcf5bbb05bb915bb735bb545bb355bb175baf85bada5bab,
        0xb5ba9d5ba7f5ba615ba435ba255ba075b9ea5b9cc5b9ae5b9915b9735b9565b9,
        0x395b91b5b8fe5b8e15b8c45b8a75b88b5b86e5b8515b8355b8185b7fc5b7df5b,
        0x7c35b7a75b78b5b76f5b7535b7375b71b5b6ff5b6e45b6c85b6ad5b6915b6765,
        0xb65b5b63f5b6245b6095b5ee5b5d45b5b95b59e5b5835b5695b54e5b5345b51a,
        0x5b4ff5b4e55b4cb5b4b15b4975b47d5b4635b44a5b4305b4175b3fd5b3e45b3c,
        0xa5b3b15b3985b37f5b3665b34d5b3345b31b5b3035b2ea5b2d15b2b95b2a05b2,
        0x885b2705b2585b2405b2285b2105b1f85b1e05b1c85b1b15b1995b1825b16a5b,
        0x1535b13c5b1245b10d5b0f65b0df5b0c95b0b25b09b5b0845b06e5b0575b0415,
        0xb02b5b0145affe5afe85afd25afbc5afa65af905af7b5af655af4f5af3a5af25,
        0x5af0f5aefa5aee55aed05aebb5aea65ae915ae7c5ae675ae535ae3e5ae2a5ae1,
        0x55ae015aded5add85adc45adb05ad9c5ad885ad755ad615ad4d5ad3a5ad265ad,
        0x135acff5acec5acd95acc65acb35aca05ac8d5ac7a5ac675ac555ac425ac305a,
        0xc1d5ac0b5abf95abe75abd45abc25abb05ab9f5ab8d5ab7b5ab695ab585ab465,
        0xab355ab245ab125ab015aaf05aadf5aace5aabd5aaac5aa9c5aa8b5aa7a5aa6a,
        0x5aa5a5aa495aa395aa295aa195aa095a9f95a9e95a9d95a9ca5a9ba5a9aa5a99,
        0xb5a98c5a97c5a96d5a95e5a94f5a9405a9315a9225a9135a9055a8f65a8e75a8,
        0xd95a8cb5a8bc5a8ae5a8a05a8925a8845a8765a8685a85b5a84d5a83f5a8325a,
        0x8255a8175a80a5a7fd5a7f05a7e35a7d65a7c95a7bc5a7af5a7a35a7965a78a5,
        0xa77e5a7715a7655a7595a74d5a7415a7355a7295a71e5a7125a7065a6fb5a6ef,
        0x5a6e45a6d95a6ce5a6c35a6b85a6ad5a6a25a6975a68d5a6825a6785a66d5a66,
        0x35a6595a64e5a6445a63a5a6305a6275a61d5a6135a60a5a6005a5f75a5ed5a5,
        0xe45a5db5a5d25a5c95a5c05a5b75a5ae5a5a65a59d5a5955a58c5a5845a57c5a,
        0x5735a56b5a5635a55c5a5545a54c5a5445a53d5a5355a52e5a5275a51f5a5185,
        0xa5115a50a5a5035a4fd5a4f65a4ef5a4e95a4e25a4dc5a4d65a4d05a4ca5a4c4,
        0x5a4be5a4b85a4b25a4ac5a4a75a4a15a49c5a4975a4915a48c5a4875a4825a47,
        0xe5a4795a4745a4705a46b5a4675a4625a45e5a45a5a4565a4525a44e5a44a5a4,
        0x475a4435a4405a43c5a4395a4365a4335a4305a42d5a42a5a4275a4245a4225a,
        0x41f5a41d5a41b5a4185a4165a4145a4125a4115a40f5a40d5a40c5a40a5a4095,
        0xa4085a4065a4055a4045a4045a4035a4025a4015a4015a4015a4005a4005a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 73 112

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
        checkHeight grid (reachTick 73 112) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 73 112 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 73 112 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 73 112 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP073P112
