import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P178

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000747fd747f4747e4747cf747b4747937476b7473e7470c746d4746967465,
        0x37460b745be7456c74515744b97445a743f57438d74320742b07423c741c5741,
        0x4a740cc7404b73fc773f4073eb773e2b73d9e73d0d73c7c73be773b5273abb73,
        0xa2273988738ed73850737b27371473675735d57353473492733f07334e732ab7,
        0x320873165730c27301e72f7b72ed772e3372d9072ced72c4a72ba772b0472a62,
        0x729c07291f7287d727dd7273c7269c725fd7255e724c07242272385722e87224,
        0xc721b1721167207c71fe271f4971eb171e1a71d8371cec71c5771bc271b2e71a,
        0x9b71a0871976718e571854717c471735716a7716197158c7150071474713e971,
        0x35f712d67124d711c57113e710b77103170fac70f2770ea370e2070d9e70d1c7,
        0x0c9b70c1a70b9b70b1b70a9d70a1f709a270926708aa7082f707b47073a706c1,
        0x70648705d070559704e27046c703f6703817030d7029970226701b370141700d,
        0x07005f6ffee6ff7f6ff0f6fea16fe336fdc56fd586fcec6fc806fc146fba96fb,
        0x3f6fad56fa6c6fa036f99b6f9336f8cc6f8656f7ff6f7996f7336f6cf6f66a6f,
        0x6066f5a36f5406f4dd6f47b6f41a6f3b96f3586f2f86f2986f2396f1da6f17b6,
        0xf11d6f0bf6f0626f0066efa96ef4d6eef26ee976ee3c6ede26ed886ed2e6ecd5,
        0x6ec7c6ec246ebcc6eb746eb1d6eac66ea706ea1a6e9c46e96f6e91a6e8c56e87,
        0x16e81d6e7c96e7766e7236e6d16e67e6e62d6e5db6e58a6e5396e4e96e4996e4,
        0x496e3f96e3aa6e35b6e30d6e2be6e2706e2236e1d56e1886e13c6e0ef6e0a36e,
        0x0586e00c6dfc16df766df2b6dee16de976de4d6de046ddbb6dd726dd296dce16,
        0xdc996dc516dc096dbc26db7b6db346daee6daa86da626da1c6d9d76d9926d94d,
        0x6d9086d8c46d8806d83c6d7f86d7b56d7716d72f6d6ec6d6a96d6676d6256d5e,
        0x46d5a26d5616d5206d4df6d49f6d45e6d41e6d3de6d39f6d35f6d3206d2e16d2,
        0xa26d2646d2256d1e76d1a96d16c6d12e6d0f16d0b46d0776d03a6cffe6cfc26c,
        0xf866cf4a6cf0e6ced36ce976ce5c6ce226cde76cdac6cd726cd386ccfe6ccc56,
        0xcc8b6cc526cc196cbe06cba76cb6f6cb366cafe6cac66ca8e6ca576ca1f6c9e8,
        0x6c9b16c97a6c9436c90c6c8d66c8a06c86a6c8346c7fe6c7c96c7936c75e6c72,
        0x96c6f46c6bf6c68b6c6566c6226c5ee6c5ba6c5876c5536c5206c4ec6c4b96c4,
        0x866c4546c4216c3ee6c3bc6c38a6c3586c3266c2f46c2c36c2916c2606c22f6c,
        0x1fe6c1cd6c19d6c16c6c13c6c10c6c0dc6c0ac6c07c6c04c6c01d6bfed6bfbe6,
        0xbf8f6bf606bf316bf036bed46bea66be776be496be1b6bded6bdc06bd926bd65,
        0x6bd376bd0a6bcdd6bcb06bc836bc576bc2a6bbfe6bbd16bba56bb796bb4d6bb2,
        0x26baf66baca6ba9f6ba746ba496ba1e6b9f36b9c86b99d6b9736b9486b91e6b8,
        0xf46b8ca6b8a06b8766b84c6b8236b7f96b7d06b7a76b77e6b7556b72c6b7036b,
        0x6da6b6b26b6896b6616b6396b6116b5e96b5c16b5996b5716b54a6b5236b4fb6,
        0xb4d46b4ad6b4866b45f6b4386b4126b3eb6b3c56b39e6b3786b3526b32c6b306,
        0x6b2e06b2ba6b2956b26f6b24a6b2246b1ff6b1da6b1b56b1906b16b6b1476b12,
        0x26b0fe6b0d96b0b56b0916b06d6b0496b0256b0016afdd6afba6af966af736af,
        0x4f6af2c6af096aee66aec36aea06ae7d6ae5b6ae386ae166adf36add16adaf6a,
        0xd8d6ad6b6ad496ad276ad056ace36acc26aca06ac7f6ac5e6ac3c6ac1b6abfa6,
        0xabd96abb96ab986ab776ab576ab366ab166aaf56aad56aab56aa956aa756aa55,
        0x6aa356aa166a9f66a9d66a9b76a9976a9786a9596a93a6a91b6a8fc6a8dd6a8b,
        0xe6a89f6a8816a8626a8446a8256a8076a7e96a7cb6a7ad6a78f6a7716a7536a7,
        0x356a7186a6fa6a6dd6a6bf6a6a26a6846a6676a64a6a62d6a6106a5f36a5d76a,
        0x5ba6a59d6a5816a5646a5486a52b6a50f6a4f36a4d76a4bb6a49f6a4836a4676,
        0xa44c6a4306a4146a3f96a3dd6a3c26a3a76a38c6a3706a3556a33a6a31f6a305,
        0x6a2ea6a2cf6a2b56a29a6a2806a2656a24b6a2316a2166a1fc6a1e26a1c86a1a,
        0xe6a1956a17b6a1616a1476a12e6a1146a0fb6a0e26a0c86a0af6a0966a07d6a0,
        0x646a04b6a0326a01a6a00169fe869fd069fb769f9f69f8669f6e69f5669f3e69,
        0xf2669f0e69ef669ede69ec669eae69e9669e7f69e6769e5069e3869e2169e0a6,
        0x9df269ddb69dc469dad69d9669d7f69d6869d5269d3b69d2469d0e69cf769ce1,
        0x69cca69cb469c9e69c8869c7169c5b69c4569c2f69c1a69c0469bee69bd869bc,
        0x369bad69b9869b8269b6d69b5869b4269b2d69b1869b0369aee69ad969ac469a,
        0xb069a9b69a8669a7269a5d69a4869a3469a2069a0b699f7699e3699cf699bb69,
        0x9a7699936997f6996b6995769944699306991c69909698f6698e2698cf698bc6,
        0x98a869895698826986f6985c69849698366982469811697fe697eb697d9697c6,
        0x697b4697a26978f6977d6976b6975969747697356972369711696ff696ed696d,
        0xb696ca696b8696a669695696846967269661696506963e6962d6961c6960b695,
        0xfa695e9695d8695c8695b7695a66959569585695746956469553695436953369,
        0x5236951269502694f2694e2694d2694c2694b3694a3694936948369474694646,
        0x94556944569436694276941769408693f9693ea693db693cc693bd693ae6939f,
        0x693906938269373693646935669347693396932b6931c6930e69300692f2692e,
        0x4692d6692c8692ba692ac6929e692906928269275692676925a6924c6923f692,
        0x3169224692176920a691fc691ef691e2691d5691c8691bc691af691a26919569,
        0x1896917c6916f69163691576914a6913e6913269125691196910d69101690f56,
        0x90e9690dd690d1690c6690ba690ae690a3690976908c6908069075690696905e,
        0x69053690486903d69032690276901c690116900668ffb68ff068fe668fdb68fd,
        0x068fc668fbb68fb168fa768f9c68f9268f8868f7e68f7468f6a68f6068f5668f,
        0x4c68f4268f3968f2f68f2568f1c68f1268f0968eff68ef668eed68ee368eda68,
        0xed168ec868ebf68eb668ead68ea468e9b68e9368e8a68e8168e7968e7068e686,
        0x8e5f68e5768e4f68e4768e3e68e3668e2e68e2668e1e68e1668e0e68e0768dff,
        0x68df768df068de868de068dd968dd268dca68dc368dbc68db568dad68da668d9,
        0xf68d9868d9168d8b68d8468d7d68d7668d7068d6968d6368d5c68d5668d5068d,
        0x4968d4368d3d68d3768d3168d2b68d2568d1f68d1968d1368d0e68d0868d0268,
        0xcfd68cf768cf268ced68ce768ce268cdd68cd868cd368cce68cc968cc468cbf6,
        0x8cba68cb668cb168cac68ca868ca368c9f68c9b68c9668c9268c8e68c8a68c86,
        0x68c8268c7e68c7a68c7668c7268c6e68c6b68c6768c6468c6068c5d68c5968c5,
        0x668c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3868c3668c3368c,
        0x3168c2e68c2c68c2a68c2768c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x747fe747f8747ec747da747c1747a37477f7475574725746f0746b5746757462,
        0xf745e57459574540744e77448974427743c174356742e8742767420074187741,
        0x0b7408b7400973f8373efb73e7173de473d5573cc473c3173b9c73b0673a6e73,
        0x9d57393a7389e7380173763736c47362473584734e3734417339f732fc732597,
        0x31b6731137307072fcc72f2972e8572de172d3e72c9b72bf872b5572ab372a11,
        0x7296f728ce7282d7278c726ec7264c725ad7250f72471723d3723367229a721f,
        0xe72163720c87202f71f9571efd71e6571dce71d3771ca171c0c71b7871ae471a,
        0x51719bf7192d7189c7180c7177c716ee71660715d271546714ba7142e713a471,
        0x31a712917120971181710fa7107470fee70f6970ee570e6270ddf70d5d70cdb7,
        0x0c5a70bda70b5b70adc70a5e709e070964708e87086c707f170777706fd70684,
        0x7060c705947051d704a770431703bb70347702d37025f701ec7017a701087009,
        0x7700266ffb66ff476fed86fe696fdfc6fd8e6fd226fcb56fc4a6fbdf6fb746fb,
        0x0a6faa06fa376f9cf6f9676f8ff6f8986f8326f7cc6f7666f7016f69c6f6386f,
        0x5d46f5716f50e6f4ac6f44a6f3e96f3886f3286f2c86f2686f2096f1aa6f14c6,
        0xf0ee6f0916f0346efd76ef7b6ef1f6eec46ee696ee0f6edb46ed5b6ed016eca8,
        0x6ec506ebf86eba06eb496eaf26ea9b6ea456e9ef6e9996e9446e8ef6e89b6e84,
        0x76e7f36e7a06e74d6e6fa6e6a76e6556e6046e5b26e5626e5116e4c16e4716e4,
        0x216e3d16e3826e3346e2e56e2976e24a6e1fc6e1af6e1626e1166e0c96e07d6e,
        0x0326dfe66df9b6df516df066debc6de726de286dddf6dd966dd4d6dd056dcbd6,
        0xdc756dc2d6dbe66db9f6db586db116dacb6da856da3f6d9f96d9b46d96f6d92a,
        0x6d8e66d8a26d85e6d81a6d7d66d7936d7506d70d6d6cb6d6886d6466d6046d5c,
        0x36d5816d5406d4ff6d4bf6d47e6d43e6d3fe6d3be6d37f6d3406d3006d2c26d2,
        0x836d2446d2066d1c86d18a6d14d6d10f6d0d26d0956d0596d01c6cfe06cfa46c,
        0xf686cf2c6cef06ceb56ce7a6ce3f6ce046cdca6cd8f6cd556cd1b6cce16cca86,
        0xcc6e6cc356cbfc6cbc36cb8b6cb526cb1a6cae26caaa6ca726ca3b6ca036c9cc,
        0x6c9956c95e6c9286c8f16c8bb6c8856c84f6c8196c7e36c7ae6c7796c7436c70,
        0xf6c6da6c6a56c6716c63c6c6086c5d46c5a06c56d6c5396c5066c4d36c4a06c4,
        0x6d6c43a6c4086c3d56c3a36c3716c33f6c30d6c2dc6c2aa6c2796c2486c2176c,
        0x1e66c1b56c1846c1546c1246c0f46c0c46c0946c0646c0346c0056bfd66bfa66,
        0xbf776bf496bf1a6beeb6bebd6be8e6be606be326be046bdd66bda96bd7b6bd4e,
        0x6bd216bcf46bcc76bc9a6bc6d6bc406bc146bbe86bbbb6bb8f6bb636bb376bb0,
        0xc6bae06bab56ba896ba5e6ba336ba086b9dd6b9b36b9886b95e6b9336b9096b8,
        0xdf6b8b56b88b6b8616b8386b80e6b7e56b7bb6b7926b7696b7406b7176b6ef6b,
        0x6c66b69e6b6756b64d6b6256b5fd6b5d56b5ad6b5856b55e6b5366b50f6b4e86,
        0xb4c06b4996b4726b44c6b4256b3fe6b3d86b3b16b38b6b3656b33f6b3196b2f3,
        0x6b2cd6b2a76b2826b25c6b2376b2126b1ed6b1c86b1a36b17e6b1596b1346b11,
        0x06b0eb6b0c76b0a36b07f6b05b6b0376b0136afef6afcb6afa86af846af616af,
        0x3e6af1a6aef76aed46aeb16ae8f6ae6c6ae496ae276ae046ade26adc06ad9e6a,
        0xd7c6ad5a6ad386ad166acf46acd36acb16ac906ac6e6ac4d6ac2c6ac0b6abea6,
        0xabc96aba86ab876ab676ab466ab266ab056aae56aac56aaa56aa856aa656aa45,
        0x6aa256aa066a9e66a9c76a9a76a9886a9696a9496a92a6a90b6a8ec6a8ce6a8a,
        0xf6a8906a8726a8536a8356a8166a7f86a7da6a7bc6a79e6a7806a7626a7446a7,
        0x266a7096a6eb6a6ce6a6b06a6936a6766a6596a63c6a61f6a6026a5e56a5c86a,
        0x5ac6a58f6a5726a5566a53a6a51d6a5016a4e56a4c96a4ad6a4916a4756a4596,
        0xa43e6a4226a4076a3eb6a3d06a3b46a3996a37e6a3636a3486a32d6a3126a2f7,
        0x6a2dd6a2c26a2a76a28d6a2726a2586a23e6a2236a2096a1ef6a1d56a1bb6a1a,
        0x16a1886a16e6a1546a13b6a1216a1086a0ee6a0d56a0bc6a0a36a08a6a0716a0,
        0x586a03f6a0266a00d69ff569fdc69fc369fab69f9369f7a69f6269f4a69f3269,
        0xf1a69f0269eea69ed269eba69ea269e8b69e7369e5b69e4469e2d69e1569dfe6,
        0x9de769dd069db969da269d8b69d7469d5d69d4669d3069d1969d0269cec69cd6,
        0x69cbf69ca969c9369c7d69c6669c5069c3a69c2569c0f69bf969be369bce69bb,
        0x869ba269b8d69b7869b6269b4d69b3869b2369b0e69af969ae469acf69aba69a,
        0xa569a9069a7c69a6769a5369a3e69a2a69a1669a01699ed699d9699c5699b169,
        0x99d6998969975699616994e6993a6992669913698ff698ec698d8698c5698b26,
        0x989f6988c698796986669853698406982d6981a69807697f5697e2697d0697bd,
        0x697ab69798697866977469762697506973e6972c6971a69708696f6696e4696d,
        0x3696c1696af6969e6968c6967b6966a696586964769636696256961469603695,
        0xf2695e1695d0695bf695ae6959e6958d6957d6956c6955c6954b6953b6952b69,
        0x51b6950a694fa694ea694da694ca694ba694ab6949b6948b6947c6946c6945c6,
        0x944d6943e6942e6941f6941069401693f1693e2693d3693c4693b5693a769398,
        0x693896937a6936c6935d6934f6934069332693236931569307692f9692eb692d,
        0xd692cf692c1692b3692a569297692896927c6926e69260692536924569238692,
        0x2b6921d6921069203691f6691e9691dc691cf691c2691b5691a86919c6918f69,
        0x18269176691696915d6915069144691386912b6911f6911369107690fb690ef6,
        0x90e3690d7690cb690c0690b4690a86909d69091690866907a6906f6906469058,
        0x6904d69042690376902c69021690166900b6900068ff668feb68fe068fd668fc,
        0xb68fc168fb668fac68fa268f9768f8d68f8368f7968f6f68f6568f5b68f5168f,
        0x4768f3d68f3468f2a68f2068f1768f0d68f0468efb68ef168ee868edf68ed668,
        0xecd68ec468ebb68eb268ea968ea068e9768e8e68e8668e7d68e7568e6c68e646,
        0x8e5b68e5368e4b68e4268e3a68e3268e2a68e2268e1a68e1268e0a68e0368dfb,
        0x68df368dec68de468ddd68dd568dce68dc768dbf68db868db168daa68da368d9,
        0xc68d9568d8e68d8768d8068d7a68d7368d6d68d6668d6068d5968d5368d4c68d,
        0x4668d4068d3a68d3468d2e68d2868d2268d1c68d1668d1168d0b68d0568d0068,
        0xcfa68cf568cef68cea68ce568ce068cda68cd568cd068ccb68cc668cc268cbd6,
        0x8cb868cb368caf68caa68ca668ca168c9d68c9868c9468c9068c8c68c8868c84,
        0x68c8068c7c68c7868c7468c7068c6d68c6968c6568c6268c5e68c5b68c5868c5,
        0x468c5168c4e68c4b68c4868c4568c4268c3f68c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1868c1768,
        0xc1568c1368c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 178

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
        checkHeight grid (reachTick 131 178) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 178 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 131 178 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 178 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 178 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 131 178 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 178 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 178 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 178 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 178 :=
    (Slice.join 134591
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 178 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P178
