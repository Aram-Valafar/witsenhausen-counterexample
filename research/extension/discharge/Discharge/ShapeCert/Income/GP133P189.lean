import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773f7773dc773ae7736f7731f772bf7724d771ce7713f770a276ff776f4,
        0x176e8076db376cdd76bfe76b1676a28769337683876738766357652c76420763,
        0x1276202760ef75fdb75ec675db075c9b75b8575a6f7595a75845757327561f75,
        0x50d753fe752ef751e1750d674fcd74ec574dbe74cba74bb874ab8749ba748be7,
        0x47c4746cc745d7744e3743f174302742157412a7404173f5a73e7573d9273cb1,
        0x73bd373af673a1b739437386c73797736c4735f373524734577338b732c1731f,
        0xa731337306f72fac72eeb72e2c72d6e72cb372bf872b3f72a88729d27291e728,
        0x6b727ba7270a7265c725af7250372459723b17230972263721be7211b7207971,
        0xfd771f3871e9971dfc71d6071cc571c2b71b9271afb71a64719cf7193b718a87,
        0x181671785716f571666715d87154a714be71433713a97132071298712107118a,
        0x711047108070ffc70f7970ef770e7670df570d7670cf770c7970bfc70b8070b0,
        0x470a8970a0f709967091d708a57082e707b870742706cd70659705e570572705,
        0x007048e7041d703ad7033e702ce70260701f27018570119700ad700416ffd76f,
        0xf6c6ff036fe9a6fe316fdca6fd626fcfb6fc956fc306fbca6fb666fb026fa9e6,
        0xfa3b6f9d86f9766f9156f8b46f8536f7f36f7946f7346f6d66f6786f61a6f5bd,
        0x6f5606f5046f4a86f44c6f3f16f3976f33d6f2e36f2896f2316f1d86f1806f12,
        0x96f0d16f07b6f0246efce6ef786ef236eece6ee7a6ee266edd26ed7f6ed2c6ec,
        0xd96ec876ec356ebe46eb936eb426eaf16eaa16ea516ea026e9b36e9646e9166e,
        0x8c86e87a6e82d6e7e06e7936e7476e6fa6e6af6e6636e6186e5cd6e5836e5386,
        0xe4ee6e4a56e45b6e4126e3ca6e3816e3396e2f16e2a96e2626e21b6e1d46e18e,
        0x6e1486e1026e0bc6e0776e0326dfed6dfa86df646df206dedc6de986de556de1,
        0x26ddcf6dd8d6dd4a6dd086dcc76dc856dc446dc036dbc26db816db416db016da,
        0xc16da816da426da036d9c46d9856d9476d9086d8ca6d88d6d84f6d8126d7d46d,
        0x7976d75b6d71e6d6e26d6a66d66a6d62e6d5f36d5b76d57c6d5416d5076d4cc6,
        0xd4926d4586d41e6d3e56d3ab6d3726d3396d3006d2c76d28f6d2566d21e6d1e6,
        0x6d1af6d1776d1406d1086d0d16d09b6d0646d02e6cff76cfc16cf8b6cf556cf2,
        0x06ceea6ceb56ce806ce4b6ce176cde26cdae6cd796cd456cd126ccde6ccaa6cc,
        0x776cc446cc116cbde6cbab6cb786cb466cb146cae26cab06ca7e6ca4c6ca1b6c,
        0x9e96c9b86c9876c9566c9266c8f56c8c56c8956c8646c8346c8056c7d56c7a56,
        0xc7766c7476c7186c6e96c6ba6c68b6c65d6c62e6c6006c5d26c5a46c5766c548,
        0x6c51b6c4ed6c4c06c4936c4666c4396c40c6c3e06c3b36c3876c35b6c32f6c30,
        0x36c2d76c2ab6c2806c2546c2296c1fe6c1d26c1a86c17d6c1526c1276c0fd6c0,
        0xd36c0a86c07e6c0546c02b6c0016bfd76bfae6bf846bf5b6bf326bf096bee06b,
        0xeb76be8f6be666be3e6be166bded6bdc56bd9d6bd756bd4e6bd266bcff6bcd76,
        0xbcb06bc896bc626bc3b6bc146bbed6bbc76bba06bb7a6bb536bb2d6bb076bae1,
        0x6babb6ba956ba706ba4a6ba256b9ff6b9da6b9b56b9906b96b6b9466b9216b8f,
        0xd6b8d86b8b46b88f6b86b6b8476b8236b7ff6b7db6b7b86b7946b7706b74d6b7,
        0x2a6b7066b6e36b6c06b69d6b67a6b6586b6356b6126b5f06b5ce6b5ab6b5896b,
        0x5676b5456b5236b5016b4e06b4be6b49c6b47b6b45a6b4386b4176b3f66b3d56,
        0xb3b46b3936b3736b3526b3316b3116b2f16b2d06b2b06b2906b2706b2506b230,
        0x6b2106b1f16b1d16b1b26b1926b1736b1546b1346b1156b0f66b0d76b0b96b09,
        0xa6b07b6b05d6b03e6b0206b0016afe36afc56afa76af896af6b6af4d6af2f6af,
        0x126aef46aed76aeb96ae9c6ae7f6ae616ae446ae276ae0a6aded6add16adb46a,
        0xd976ad7b6ad5e6ad426ad256ad096aced6acd16acb56ac996ac7d6ac616ac466,
        0xac2a6ac0e6abf36abd76abbc6aba16ab866ab6a6ab4f6ab346ab1a6aaff6aae4,
        0x6aac96aaaf6aa946aa7a6aa5f6aa456aa2b6aa116a9f76a9dd6a9c36a9a96a98,
        0xf6a9756a95b6a9426a9286a90f6a8f66a8dc6a8c36a8aa6a8916a8786a85f6a8,
        0x466a82d6a8146a7fc6a7e36a7ca6a7b26a79a6a7816a7696a7516a7396a7206a,
        0x7086a6f16a6d96a6c16a6a96a6926a67a6a6626a64b6a6346a61c6a6056a5ee6,
        0xa5d76a5c06a5a96a5926a57b6a5646a54d6a5376a5206a5096a4f36a4dd6a4c6,
        0x6a4b06a49a6a4846a46d6a4576a4416a42c6a4166a4006a3ea6a3d56a3bf6a3a,
        0xa6a3946a37f6a3696a3546a33f6a32a6a3156a3006a2eb6a2d66a2c16a2ac6a2,
        0x986a2836a26e6a25a6a2466a2316a21d6a2096a1f46a1e06a1cc6a1b86a1a46a,
        0x1906a17c6a1696a1556a1416a12e6a11a6a1076a0f36a0e06a0cd6a0b96a0a66,
        0xa0936a0806a06d6a05a6a0476a0356a0226a00f69ffc69fea69fd769fc569fb3,
        0x69fa069f8e69f7c69f6a69f5769f4569f3369f2169f1069efe69eec69eda69ec,
        0x969eb769ea669e9469e8369e7169e6069e4f69e3e69e2d69e1c69e0b69dfa69d,
        0xe969dd869dc769db769da669d9569d8569d7469d6469d5369d4369d3369d2369,
        0xd1369d0369cf369ce369cd369cc369cb369ca369c9469c8469c7469c6569c556,
        0x9c4669c3769c2769c1869c0969bfa69beb69bdc69bcd69bbe69baf69ba069b92,
        0x69b8369b7469b6669b5769b4969b3a69b2c69b1e69b1069b0169af369ae569ad,
        0x769ac969abb69aae69aa069a9269a8469a7769a6969a5c69a4e69a4169a3369a,
        0x2669a1969a0c699ff699f2699e5699d8699cb699be699b1699a4699986998b69,
        0x97e6997269965699596994d6994069934699286991c6991069904698f8698ec6,
        0x98e0698d4698c8698bd698b1698a66989a6988f69883698786986c6986169856,
        0x6984b69840698356982a6981f6981469809697fe697f4697e9697de697d4697c,
        0x9697bf697b5697aa697a0697966978c69781697776976d697636975a69750697,
        0x466973c69733697296971f697166970c69703696fa696f0696e7696de696d569,
        0x6cc696c3696ba696b1696a86969f696976968e696856967d696746966c696636,
        0x965b696536964a696426963a696326962a696226961a696126960a69603695fb,
        0x695f3695ec695e4695dd695d5695ce695c7695c0695b8695b1695aa695a36959,
        0xc695956958e69588695816957a695746956d69567695606955a695536954d695,
        0x47695416953b695346952e69529695236951d69517695116950c695066950169,
        0x4fb694f6694f0694eb694e6694e0694db694d6694d1694cc694c7694c2694be6,
        0x94b9694b4694b0694ab694a7694a26949e6949969495694916948d6948969485,
        0x694816947d6947969475694716946e6946a69466694636945f6945c694596945,
        0x5694526944f6944c694496944669443694406943d6943b694386943569433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941269411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fb773e9773c57738f77347772ef772867720d77186770f07704c76f9c76ee,
        0x076e1976d4776c6c76b8976a9f769ad768b5767b7766b5765af764a576398762,
        0x89761777606475f5075e3a75d2475c0f75af9759e4758cf757ba756a77559575,
        0x48475375752677515b7505074f4874e4174d3b74c3874b3774a387493b748407,
        0x4747746517455c74469743797428b7419e740b473fcc73ee773e0373d2173c41,
        0x73b6473a88739ae738d6738017372d7365b7358b734bd733f0733267325d7319,
        0x6730d17300d72f4b72e8b72dcd72d1072c5572b9b72ae372a2d72978728c4728,
        0x1272762726b37260572559724ae724057235c722b6722107216c720c97202871,
        0xf8771ee871e4a71dae71d1271c7871bde71b4671aaf71a1a71985718f17185e7,
        0x17cd7173c716ad7161e715917150471479713ee71364712dc71254711cd71147,
        0x710c27103e70fba70f3870eb670e3570db570d3670cb870c3a70bbe70b4270ac,
        0x670a4c709d270959708e17086a707f37077d70707706937061f705ac70539704,
        0xc770456703e570375703067029770229701bc7014f700e3700777000c6ffa16f,
        0xf386fece6fe666fdfd6fd966fd2f6fcc86fc626fbfd6fb986fb346fad06fa6c6,
        0xfa0a6f9a76f9466f8e46f8836f8236f7c36f7646f7056f6a76f6496f5eb6f58e,
        0x6f5326f4d66f47a6f41f6f3c46f3696f3106f2b66f25d6f2046f1ac6f1546f0f,
        0xd6f0a66f04f6eff96efa36ef4e6eef96eea46ee506edfc6eda86ed556ed026ec,
        0xb06ec5e6ec0c6ebbb6eb6a6eb196eac96ea796ea2a6e9da6e98c6e93d6e8ef6e,
        0x8a16e8536e8066e7b96e76d6e7206e6d46e6896e63d6e5f26e5a86e55d6e5136,
        0xe4c96e4806e4376e3ee6e3a56e35d6e3156e2cd6e2866e23f6e1f86e1b16e16b,
        0x6e1256e0df6e0996e0546e00f6dfca6df866df426defe6deba6de776de346ddf,
        0x16ddae6dd6c6dd296dce86dca66dc646dc236dbe26dba26db616db216dae16da,
        0xa16da626da226d9e36d9a46d9666d9276d8e96d8ab6d86e6d8306d7f36d7b66d,
        0x7796d73c6d7006d6c46d6886d64c6d6106d5d56d59a6d55f6d5246d4ea6d4af6,
        0xd4756d43b6d4016d3c86d38e6d3556d31c6d2e46d2ab6d2736d23a6d2026d1ca,
        0x6d1936d15b6d1246d0ed6d0b66d07f6d0496d0126cfdc6cfa66cf706cf3b6cf0,
        0x56ced06ce9b6ce666ce316cdfc6cdc86cd946cd5f6cd2b6ccf86ccc46cc916cc,
        0x5d6cc2a6cbf76cbc46cb926cb5f6cb2d6cafb6cac96ca976ca656ca346ca026c,
        0x9d16c9a06c96f6c93e6c90d6c8dd6c8ad6c87c6c84c6c81c6c7ed6c7bd6c78e6,
        0xc75e6c72f6c7006c6d16c6a36c6746c6456c6176c5e96c5bb6c58d6c55f6c532,
        0x6c5046c4d76c4aa6c47d6c4506c4236c3f66c3c96c39d6c3716c3456c3196c2e,
        0xd6c2c16c2956c26a6c23e6c2136c1e86c1bd6c1926c1676c13d6c1126c0e86c0,
        0xbe6c0936c0696c0406c0166bfec6bfc36bf996bf706bf476bf1e6bef56becc6b,
        0xea36be7b6be526be2a6be016bdd96bdb16bd896bd626bd3a6bd126bceb6bcc46,
        0xbc9c6bc756bc4e6bc276bc006bbda6bbb36bb8d6bb666bb406bb1a6baf46bace,
        0x6baa86ba836ba5d6ba376ba126b9ed6b9c76b9a26b97d6b9596b9346b90f6b8e,
        0xa6b8c66b8a26b87d6b8596b8356b8116b7ed6b7c96b7a66b7826b75f6b73b6b7,
        0x186b6f56b6d26b6af6b68c6b6696b6466b6246b6016b5df6b5bc6b59a6b5786b,
        0x5566b5346b5126b4f06b4cf6b4ad6b48c6b46a6b4496b4286b4076b3e66b3c56,
        0xb3a46b3836b3626b3426b3216b3016b2e06b2c06b2a06b2806b2606b2406b220,
        0x6b2016b1e16b1c16b1a26b1836b1636b1446b1256b1066b0e76b0c86b0a96b08,
        0xb6b06c6b04d6b02f6b0116aff26afd46afb66af986af7a6af5c6af3e6af216af,
        0x036aee56aec86aeab6ae8d6ae706ae536ae366ae196adfc6addf6adc26ada66a,
        0xd896ad6c6ad506ad346ad176acfb6acdf6acc36aca76ac8b6ac6f6ac536ac386,
        0xac1c6ac016abe56abca6abae6ab936ab786ab5d6ab426ab276ab0c6aaf16aad7,
        0x6aabc6aaa16aa876aa6d6aa526aa386aa1e6aa046a9ea6a9d06a9b66a99c6a98,
        0x26a9686a94f6a9356a91c6a9026a8e96a8d06a8b66a89d6a8846a86b6a8526a8,
        0x396a8216a8086a7ef6a7d76a7be6a7a66a78d6a7756a75d6a7456a72d6a7146a,
        0x6fd6a6e56a6cd6a6b56a69d6a6866a66e6a6576a63f6a6286a6116a5f96a5e26,
        0xa5cb6a5b46a59d6a5866a56f6a5596a5426a52b6a5156a4fe6a4e86a4d16a4bb,
        0x6a4a56a48f6a4796a4626a44c6a4376a4216a40b6a3f56a3df6a3ca6a3b46a39,
        0xf6a3896a3746a35f6a34a6a3346a31f6a30a6a2f56a2e06a2cc6a2b76a2a26a2,
        0x8d6a2796a2646a2506a23b6a2276a2136a1fe6a1ea6a1d66a1c26a1ae6a19a6a,
        0x1866a1736a15f6a14b6a1376a1246a1106a0fd6a0ea6a0d66a0c36a0b06a09d6,
        0xa08a6a0776a0646a0516a03e6a02b6a0186a00669ff369fe169fce69fbc69fa9,
        0x69f9769f8569f7369f6069f4e69f3c69f2a69f1969f0769ef569ee369ed269ec,
        0x069eae69e9d69e8b69e7a69e6969e5869e4669e3569e2469e1369e0269df169d,
        0xe069dd069dbf69dae69d9e69d8d69d7d69d6c69d5c69d4b69d3b69d2b69d1b69,
        0xd0b69cfb69ceb69cdb69ccb69cbb69cab69c9b69c8c69c7c69c6d69c5d69c4e6,
        0x9c3e69c2f69c2069c1169c0169bf269be369bd469bc569bb769ba869b9969b8a,
        0x69b7c69b6d69b5e69b5069b4269b3369b2569b1769b0869afa69aec69ade69ad,
        0x069ac269ab469aa769a9969a8b69a7e69a7069a6269a5569a4769a3a69a2d69a,
        0x2069a1269a05699f8699eb699de699d1699c4699b7699ab6999e699916998569,
        0x9786996c6995f69953699476993a6992e69922699166990a698fe698f2698e66,
        0x98da698ce698c3698b7698ab698a069894698896987d69872698676985c69850,
        0x698456983a6982f69824698196980f69804697f9697ee697e4697d9697cf697c,
        0x4697ba697af697a56979b69791697866977c69772697686975e697556974b697,
        0x41697376972e697246971b6971169708696fe696f5696ec696e3696d9696d069,
        0x6c7696be696b5696ac696a46969b696926968a696816967869670696676965f6,
        0x96576964f696466963e696366962e696266961e696166960e69607695ff695f7,
        0x695f0695e8695e1695d9695d2695ca695c3695bc695b5695ae695a7695a06959,
        0x9695926958b695846957e69577695706956a695636955d69557695506954a695,
        0x446953e69538695316952c69526695206951a695146950f6950969503694fe69,
        0x4f8694f3694ee694e8694e3694de694d9694d4694cf694ca694c5694c0694bb6,
        0x94b7694b2694ad694a9694a4694a06949c69497694936948f6948b6948769483,
        0x6947f6947b69477694736946f6946c6946869465694616945e6945a694576945,
        0x4694516944e6944a6944769445694426943f6943c69439694376943469432694,
        0x2f6942d6942a69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 189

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
        checkHeight grid (reachTick 133 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 189 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 189 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 189 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 189 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 189 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 189 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P189
