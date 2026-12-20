import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853fb853ed853d6853b68538c8535b85320852dd852928523f851e58518,
        0x48511c850ad8503984fbe84f3f84eba84e3184da384d1184c7c84be484b4884a,
        0xaa84a0984966848c18481a84772846c98461e84573844c78441a8436e842c184,
        0x21384167840b98400d83f6083eb483e0983d5e83cb383c0a83b6183ab983a118,
        0x396b838c5838218377e836db8363a83599834fa8345b833be8332283287831ed,
        0x83155830bd8302782f9182efd82e6a82dd882d4782cb782c2882b9b82b0e82a8,
        0x3829f98296f828e782860827da82755826d18264e825cc8254b824cb8244c823,
        0xce82351822d58225a821df82166820ee820768200081f8a81f1581ea181e2e81,
        0xdbc81d4a81cda81c6a81bfb81b8d81b2081ab381a47819dc8197281908818a08,
        0x1838817d08176a817048169f8163a815d68157381510814af8144d813ed8138d,
        0x8132e812cf8127181214811b78115a810ff810a48104980fef80f9680f3d80ee,
        0x580e8d80e3680de080d8980d3480cdf80c8a80c3680be380b9080b3d80aeb80a,
        0x9a80a48809f8809a88095880909808ba8086c8081e807d08078380737806eb80,
        0x69f8065480609805be805748052a804e1804988045080408803c080379803328,
        0x02eb802a58025f8021a801d4801908014b80107800c3800808003d7fffa7ffb8,
        0x7ff767ff347fef37feb27fe717fe317fdf17fdb17fd717fd327fcf37fcb57fc7,
        0x67fc387fbfb7fbbd7fb807fb437fb077facb7fa8f7fa537fa187f9dd7f9a27f9,
        0x677f92d7f8f37f8b97f87f7f8467f80d7f7d47f79c7f7637f72b7f6f47f6bc7f,
        0x6857f64e7f6177f5e07f5aa7f5747f53e7f5097f4d37f49e7f4697f4347f4007,
        0xf3cb7f3977f3647f3307f2fd7f2c97f2967f2647f2317f1ff7f1cc7f19b7f169,
        0x7f1377f1067f0d57f0a47f0737f0427f0127efe27efb27ef827ef527ef237eef,
        0x47eec57ee967ee677ee397ee0a7eddc7edae7ed807ed537ed257ecf87eccb7ec,
        0x9e7ec717ec457ec187ebec7ebc07eb947eb687eb3d7eb117eae67eabb7ea907e,
        0xa657ea3a7ea107e9e67e9bb7e9917e9687e93e7e9147e8eb7e8c27e8987e86f7,
        0xe8477e81e7e7f57e7cd7e7a57e77d7e7557e72d7e7057e6de7e6b67e68f7e668,
        0x7e6417e61a7e5f37e5cc7e5a67e5807e5597e5337e50d7e4e87e4c27e49c7e47,
        0x77e4527e42c7e4077e3e27e3be7e3997e3747e3507e32c7e3077e2e37e2bf7e2,
        0x9b7e2787e2547e2317e20d7e1ea7e1c77e1a47e1817e15e7e13b7e1197e0f67e,
        0x0d47e0b27e0907e06e7e04c7e02a7e0087dfe77dfc57dfa47df837df617df407,
        0xdf1f7deff7dede7debd7de9d7de7c7de5c7de3c7de1c7ddfc7dddc7ddbc7dd9c,
        0x7dd7c7dd5d7dd3d7dd1e7dcff7dce07dcc17dca27dc837dc647dc457dc277dc0,
        0x87dbea7dbcc7dbad7db8f7db717db537db367db187dafa7dadd7dabf7daa27da,
        0x847da677da4a7da2d7da107d9f37d9d67d9ba7d99d7d9817d9647d9487d92c7d,
        0x90f7d8f37d8d77d8bb7d8a07d8847d8687d84c7d8317d8167d7fa7d7df7d7c47,
        0xd7a97d78e7d7737d7587d73d7d7227d7087d6ed7d6d27d6b87d69e7d6837d669,
        0x7d64f7d6357d61b7d6017d5e77d5ce7d5b47d59a7d5817d5687d54e7d5357d51,
        0xc7d5037d4e97d4d07d4b77d49f7d4867d46d7d4547d43c7d4237d40b7d3f37d3,
        0xda7d3c27d3aa7d3927d37a7d3627d34a7d3327d31a7d3037d2eb7d2d47d2bc7d,
        0x2a57d28d7d2767d25f7d2487d2317d21a7d2037d1ec7d1d57d1be7d1a77d1917,
        0xd17a7d1647d14d7d1377d1217d10a7d0f47d0de7d0c87d0b27d09c7d0867d070,
        0x7d05b7d0457d02f7d01a7d0047cfef7cfd97cfc47cfaf7cf997cf847cf6f7cf5,
        0xa7cf457cf307cf1b7cf077cef27cedd7cec97ceb47ce9f7ce8b7ce777ce627ce,
        0x4e7ce3a7ce267ce117cdfd7cde97cdd57cdc27cdae7cd9a7cd867cd737cd5f7c,
        0xd4b7cd387cd247cd117ccfe7ccea7ccd77ccc47ccb17cc9e7cc8b7cc787cc657,
        0xcc527cc3f7cc2d7cc1a7cc077cbf57cbe27cbd07cbbd7cbab7cb997cb867cb74,
        0x7cb627cb507cb3e7cb2c7cb1a7cb087caf67cae47cad27cac17caaf7ca9d7ca8,
        0xc7ca7a7ca697ca577ca467ca357ca237ca127ca017c9f07c9df7c9ce7c9bd7c9,
        0xac7c99b7c98a7c9797c9697c9587c9477c9377c9267c9167c9057c8f57c8e57c,
        0x8d47c8c47c8b47c8a47c8947c8837c8737c8637c8547c8447c8347c8247c8147,
        0xc8057c7f57c7e57c7d67c7c67c7b77c7a77c7987c7897c7797c76a7c75b7c74c,
        0x7c73d7c72e7c71f7c7107c7017c6f27c6e37c6d47c6c57c6b77c6a87c69a7c68,
        0xb7c67c7c66e7c65f7c6517c6437c6347c6267c6187c60a7c5fc7c5ee7c5df7c5,
        0xd17c5c47c5b67c5a87c59a7c58c7c57e7c5717c5637c5557c5487c53a7c52d7c,
        0x51f7c5127c5047c4f77c4ea7c4dd7c4cf7c4c27c4b57c4a87c49b7c48e7c4817,
        0xc4747c4677c45a7c44e7c4417c4347c4287c41b7c40e7c4027c3f57c3e97c3dc,
        0x7c3d07c3c47c3b77c3ab7c39f7c3937c3877c37a7c36e7c3627c3567c34a7c33,
        0xf7c3337c3277c31b7c30f7c3047c2f87c2ec7c2e17c2d57c2ca7c2be7c2b37c2,
        0xa87c29c7c2917c2867c27a7c26f7c2647c2597c24e7c2437c2387c22d7c2227c,
        0x2177c20c7c2027c1f77c1ec7c1e17c1d77c1cc7c1c27c1b77c1ad7c1a27c1987,
        0xc18d7c1837c1797c16e7c1647c15a7c1507c1467c13c7c1327c1287c11e7c114,
        0x7c10a7c1007c0f67c0ed7c0e37c0d97c0d07c0c67c0bc7c0b37c0a97c0a07c09,
        0x67c08d7c0847c07a7c0717c0687c05f7c0567c04c7c0437c03a7c0317c0287c0,
        0x1f7c0177c00e7c0057bffc7bff37bfeb7bfe27bfd97bfd17bfc87bfc07bfb77b,
        0xfaf7bfa67bf9e7bf967bf8d7bf857bf7d7bf757bf6d7bf647bf5c7bf547bf4c7,
        0xbf447bf3c7bf357bf2d7bf257bf1d7bf157bf0e7bf067befe7bef77beef7bee8,
        0x7bee07bed97bed17beca7bec37bebb7beb47bead7bea67be9f7be977be907be8,
        0x97be827be7b7be747be6e7be677be607be597be527be4c7be457be3e7be387be,
        0x317be2b7be247be1e7be177be117be0b7be047bdfe7bdf87bdf27bdeb7bde57b,
        0xddf7bdd97bdd37bdcd7bdc77bdc17bdbc7bdb67bdb07bdaa7bda57bd9f7bd997,
        0xbd947bd8e7bd897bd837bd7e7bd787bd737bd6d7bd687bd637bd5e7bd597bd53,
        0x7bd4e7bd497bd447bd3f7bd3a7bd357bd307bd2c7bd277bd227bd1d7bd197bd1,
        0x47bd0f7bd0b7bd067bd027bcfd7bcf97bcf47bcf07bcec7bce77bce37bcdf7bc,
        0xdb7bcd77bcd27bcce7bcca7bcc67bcc27bcbf7bcbb7bcb77bcb37bcaf7bcac7b,
        0xca87bca47bca17bc9d7bc9a7bc967bc937bc8f7bc8c7bc897bc857bc827bc7f7,
        0xbc7c7bc797bc757bc727bc6f7bc6c7bc697bc677bc647bc617bc5e7bc5b7bc59,
        0x7bc567bc537bc517bc4e7bc4c7bc497bc477bc447bc427bc407bc3e7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc257bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc157bc137bc127bc117bc107b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853fe853f4853e2853c6853a1853738533d852fe852b88526985212851b48515,
        0x0850e58507384ffb84f7e84efc84e7584de984d5a84cc684c3084b9584af884a,
        0x59849b7849138486d847c58471d84673845c88451d84470843c4843178426a84,
        0x1bc8410f8406283fb683f0a83e5e83db383d0883c5e83bb583b0c83a64839be8,
        0x391883873837cf8372c8368a835e983549834aa8340d83370832d48323a831a1,
        0x831088307182fdb82f4782eb382e2082d8f82cff82c6f82be182b5482ac882a3,
        0xd829b48292b828a38281d82797827138268f8260d8258b8250b8248b8240d823,
        0x8f82313822978221c821a38212a820b28203b81fc581f4f81edb81e6881df581,
        0xd8381d1281ca281c3281bc481b5681ae981a7d81a12819a78193d818d48186b8,
        0x18048179d81737816d18166c81608815a481542814df8147e8141d813bd8135d,
        0x812fe812a081242811e5811888112c810d1810768101c80fc380f6980f1180eb,
        0x980e6280e0b80db480d5f80d0980cb480c6080c0c80bb980b6680b1480ac280a,
        0x7180a20809d08098080930808e18089380845807f7807aa8075d80711806c580,
        0x6798062e805e3805998054f80506804bd804748042c803e48039c803558030e8,
        0x02c8802828023c801f7801b28016d80129800e5800a28005e8001c7ffd97ff97,
        0x7ff557ff137fed27fe917fe517fe117fdd17fd917fd527fd137fcd47fc957fc5,
        0x77fc1a7fbdc7fb9f7fb627fb257fae97faad7fa717fa357f9fa7f9bf7f9847f9,
        0x4a7f9107f8d67f89c7f8637f8297f7f17f7b87f7807f7477f7107f6d87f6a07f,
        0x6697f6327f5fc7f5c57f58f7f5597f5237f4ee7f4b97f4837f44f7f41a7f3e67,
        0xf3b17f37d7f34a7f3167f2e37f2b07f27d7f24a7f2187f1e67f1b37f1827f150,
        0x7f11f7f0ed7f0bc7f08b7f05b7f02a7effa7efca7ef9a7ef6a7ef3b7ef0b7eed,
        0xc7eead7ee7f7ee507ee227edf37edc57ed977ed6a7ed3c7ed0f7ece27ecb57ec,
        0x887ec5b7ec2f7ec027ebd67ebaa7eb7e7eb527eb277eafc7ead07eaa57ea7a7e,
        0xa507ea257e9fb7e9d17e9a67e97c7e9537e9297e9007e8d67e8ad7e8847e85b7,
        0xe8327e80a7e7e17e7b97e7917e7697e7417e7197e6f17e6ca7e6a27e67b7e654,
        0x7e62d7e6067e5e07e5b97e5937e56d7e5467e5207e4fa7e4d57e4af7e48a7e46,
        0x47e43f7e41a7e3f57e3d07e3ab7e3877e3627e33e7e3197e2f57e2d17e2ad7e2,
        0x8a7e2667e2427e21f7e1fc7e1d87e1b57e1927e1707e14d7e12a7e1087e0e57e,
        0x0c37e0a17e07f7e05d7e03b7e0197dff77dfd67dfb57df937df727df517df307,
        0xdf0f7deee7decd7dead7de8c7de6c7de4c7de2c7de0c7ddec7ddcc7ddac7dd8c,
        0x7dd6d7dd4d7dd2e7dd0e7dcef7dcd07dcb17dc927dc737dc557dc367dc187dbf,
        0x97dbdb7dbbd7db9e7db807db627db447db277db097daeb7dace7dab07da937da,
        0x767da597da3c7da1f7da027d9e57d9c87d9ab7d98f7d9727d9567d93a7d91e7d,
        0x9017d8e57d8c97d8ad7d8927d8767d85a7d83f7d8237d8087d7ed7d7d17d7b67,
        0xd79b7d7807d7657d74a7d7307d7157d6fa7d6e07d6c57d6ab7d6917d6767d65c,
        0x7d6427d6287d60e7d5f47d5db7d5c17d5a77d58e7d5747d55b7d5427d5287d50,
        0xf7d4f67d4dd7d4c47d4ab7d4927d4797d4617d4487d4307d4177d3ff7d3e67d3,
        0xce7d3b67d39e7d3867d36e7d3567d33e7d3267d30f7d2f77d2df7d2c87d2b07d,
        0x2997d2827d26a7d2537d23c7d2257d20e7d1f77d1e07d1c97d1b37d19c7d1857,
        0xd16f7d1587d1427d12c7d1157d0ff7d0e97d0d37d0bd7d0a77d0917d07b7d065,
        0x7d0507d03a7d0247d00f7cff97cfe47cfcf7cfb97cfa47cf8f7cf7a7cf657cf5,
        0x07cf3b7cf267cf117cefc7cee87ced37cebe7ceaa7ce957ce817ce6c7ce587ce,
        0x447ce307ce1c7ce077cdf37cddf7cdcc7cdb87cda47cd907cd7c7cd697cd557c,
        0xd427cd2e7cd1b7cd077ccf47cce17ccce7ccbb7cca77cc947cc817cc6e7cc5c7,
        0xcc497cc367cc237cc117cbfe7cbeb7cbd97cbc67cbb47cba27cb8f7cb7d7cb6b,
        0x7cb597cb477cb357cb237cb117caff7caed7cadb7cac97cab87caa67ca957ca8,
        0x37ca717ca607ca4f7ca3d7ca2c7ca1b7ca0a7c9f87c9e77c9d67c9c57c9b47c9,
        0xa37c9937c9827c9717c9607c9507c93f7c92f7c91e7c90e7c8fd7c8ed7c8dc7c,
        0x8cc7c8bc7c8ac7c89c7c88b7c87b7c86b7c85c7c84c7c83c7c82c7c81c7c80c7,
        0xc7fd7c7ed7c7de7c7ce7c7bf7c7af7c7a07c7907c7817c7727c7637c7537c744,
        0x7c7357c7267c7177c7087c6f97c6ea7c6dc7c6cd7c6be7c6af7c6a17c6927c68,
        0x47c6757c6677c6587c64a7c63c7c62d7c61f7c6117c6037c5f57c5e67c5d87c5,
        0xca7c5bd7c5af7c5a17c5937c5857c5777c56a7c55c7c54f7c5417c5337c5267c,
        0x5197c50b7c4fe7c4f07c4e37c4d67c4c97c4bc7c4af7c4a27c4957c4887c47b7,
        0xc46e7c4617c4547c4477c43b7c42e7c4217c4157c4087c3fc7c3ef7c3e37c3d6,
        0x7c3ca7c3be7c3b17c3a57c3997c38d7c3817c3747c3687c35c7c3507c3457c33,
        0x97c32d7c3217c3157c30a7c2fe7c2f27c2e77c2db7c2d07c2c47c2b97c2ad7c2,
        0xa27c2977c28b7c2807c2757c26a7c25f7c2537c2487c23d7c2327c2277c21d7c,
        0x2127c2077c1fc7c1f17c1e77c1dc7c1d17c1c77c1bc7c1b27c1a77c19d7c1937,
        0xc1887c17e7c1747c1697c15f7c1557c14b7c1417c1377c12d7c1237c1197c10f,
        0x7c1057c0fb7c0f17c0e87c0de7c0d47c0cb7c0c17c0b87c0ae7c0a57c09b7c09,
        0x27c0887c07f7c0767c06d7c0637c05a7c0517c0487c03f7c0367c02d7c0247c0,
        0x1b7c0127c0097c0007bff87bfef7bfe67bfde7bfd57bfcc7bfc47bfbb7bfb37b,
        0xfab7bfa27bf9a7bf917bf897bf817bf797bf717bf687bf607bf587bf507bf487,
        0xbf407bf387bf317bf297bf217bf197bf117bf0a7bf027befb7bef37beeb7bee4,
        0x7bedc7bed57bece7bec67bebf7beb87beb07bea97bea27be9b7be947be8d7be8,
        0x67be7f7be787be717be6a7be637be5c7be567be4f7be487be427be3b7be347be,
        0x2e7be277be217be1a7be147be0e7be077be017bdfb7bdf57bdef7bde87bde27b,
        0xddc7bdd67bdd07bdca7bdc47bdbe7bdb97bdb37bdad7bda77bda27bd9c7bd967,
        0xbd917bd8b7bd867bd807bd7b7bd767bd707bd6b7bd667bd607bd5b7bd567bd51,
        0x7bd4c7bd477bd427bd3d7bd387bd337bd2e7bd297bd247bd207bd1b7bd167bd1,
        0x27bd0d7bd087bd047bcff7bcfb7bcf67bcf27bcee7bce97bce57bce17bcdd7bc,
        0xd97bcd57bcd07bccc7bcc87bcc47bcc17bcbd7bcb97bcb57bcb17bcad7bcaa7b,
        0xca67bca37bc9f7bc9b7bc987bc947bc917bc8e7bc8a7bc877bc847bc807bc7d7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc627bc607bc5d7bc5a7bc57,
        0x7bc557bc527bc507bc4d7bc4b7bc487bc467bc437bc417bc3f7bc3c7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x207bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 245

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
        checkHeight grid (reachTick 207 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P245
