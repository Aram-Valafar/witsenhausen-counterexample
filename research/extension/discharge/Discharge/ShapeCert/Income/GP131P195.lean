import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bea78ba778b3878aa0789e178900787fa786d87859b78446782dc7816,
        0x377fdb77e4677ca777b0377958777ac775fc7744b7729c770ee76f4276d9776b,
        0xf176a4f768b07671676580763f076265760df75f5d75de275c6a75af97598d75,
        0x826756c4755677540f752bc7516e7502474edf74d9f74c6474b2c749f9748ca7,
        0x479f7467874556744377431c74204740f173fe173ed473dcb73cc573bc273ac2,
        0x739c6738cd737d6736e3735f27350473419733307324b731677308772fa872ec,
        0xc72df372d1c72c4772b7472aa4729d5729097283f72777726b1725ec7252a724,
        0x69723ab722ee722337217a720c27200c71f5871ea571df471d4571c9771bea71,
        0xb3f71a96719ee71947718a2717fe7175c716ba7161b7157c714df71443713a87,
        0x130e71276711de71148710b47102070f8d70efb70e6b70ddb70d4d70cbf70c33,
        0x70ba870b1d70a9470a0b70984708fd70878707f37076f706ec7066a705e97056,
        0x8704e97046a703ec7036f702f370277701fd701837010a700917001a6ffa36ff,
        0x2c6feb76fe426fdce6fd5b6fce86fc766fc056fb946fb246fab56fa466f9d86f,
        0x96b6f8fe6f8926f8266f7bb6f7506f6e76f67d6f6156f5ad6f5456f4de6f4786,
        0xf4126f3ad6f3486f2e36f2806f21d6f1ba6f1586f0f66f0956f0346efd46ef74,
        0x6ef156eeb66ee586edfa6ed9d6ed406ece46ec886ec2c6ebd16eb766eb1c6eac,
        0x26ea696ea106e9b76e95f6e9086e8b06e85a6e8036e7ad6e7576e7026e6ad6e6,
        0x596e6056e5b16e55d6e50a6e4b86e4666e4146e3c26e3716e3206e2d06e2806e,
        0x2306e1e06e1916e1436e0f46e0a66e0586e00b6dfbe6df716df256ded96de8d6,
        0xde416ddf66ddab6dd616dd166dccc6dc836dc396dbf06dba76db5f6db176dacf,
        0x6da876da406d9f96d9b26d96c6d9256d8df6d89a6d8546d80f6d7ca6d7866d74,
        0x16d6fd6d6ba6d6766d6336d5f06d5ad6d56a6d5286d4e66d4a46d4636d4216d3,
        0xe06d39f6d35f6d31e6d2de6d29e6d25f6d21f6d1e06d1a16d1626d1246d0e56d,
        0x0a76d06a6d02c6cfee6cfb16cf746cf386cefb6cebf6ce836ce476ce0b6cdcf6,
        0xcd946cd596cd1e6cce36cca96cc6f6cc356cbfb6cbc16cb886cb4e6cb156cadc,
        0x6caa36ca6b6ca336c9fa6c9c26c98b6c9536c91c6c8e46c8ad6c8776c8406c80,
        0x96c7d36c79d6c7676c7316c6fc6c6c66c6916c65c6c6276c5f26c5bd6c5896c5,
        0x556c5216c4ed6c4b96c4856c4526c41f6c3ec6c3b96c3866c3536c3216c2ef6c,
        0x2bc6c28a6c2596c2276c1f56c1c46c1936c1626c1316c1006c0d06c09f6c06f6,
        0xc03f6c00f6bfdf6bfaf6bf7f6bf506bf216bef26bec36be946be656be366be08,
        0x6bdda6bdab6bd7d6bd506bd226bcf46bcc76bc996bc6c6bc3f6bc126bbe56bbb,
        0x96bb8c6bb606bb336bb076badb6baaf6ba846ba586ba2d6ba016b9d66b9ab6b9,
        0x806b9556b92a6b9006b8d56b8ab6b8806b8566b82c6b8026b7d96b7af6b7856b,
        0x75c6b7336b70a6b6e16b6b86b68f6b6666b63d6b6156b5ed6b5c46b59c6b5746,
        0xb54c6b5256b4fd6b4d56b4ae6b4876b45f6b4386b4116b3ea6b3c36b39d6b376,
        0x6b3506b3296b3036b2dd6b2b76b2916b26b6b2466b2206b1fa6b1d56b1b06b18,
        0xa6b1656b1406b11c6b0f76b0d26b0ad6b0896b0656b0406b01c6aff86afd46af,
        0xb06af8c6af696af456af226aefe6aedb6aeb86ae956ae726ae4f6ae2c6ae096a,
        0xde76adc46ada26ad7f6ad5d6ad3b6ad196acf76acd56acb36ac926ac706ac4f6,
        0xac2d6ac0c6abeb6abc96aba86ab876ab676ab466ab256ab056aae46aac46aaa3,
        0x6aa836aa636aa436aa236aa036a9e36a9c36a9a46a9846a9656a9456a9266a90,
        0x76a8e86a8c96a8aa6a88b6a86c6a84d6a82f6a8106a7f26a7d36a7b56a7976a7,
        0x796a75b6a73d6a71f6a7016a6e36a6c66a6a86a68b6a66d6a6506a6336a6166a,
        0x5f96a5dc6a5bf6a5a26a5856a5686a54c6a52f6a5136a4f76a4da6a4be6a4a26,
        0xa4866a46a6a44e6a4326a4166a3fb6a3df6a3c46a3a86a38d6a3716a3566a33b,
        0x6a3206a3056a2ea6a2cf6a2b46a29a6a27f6a2646a24a6a2306a2156a1fb6a1e,
        0x16a1c76a1ad6a1936a1796a15f6a1456a12b6a1126a0f86a0df6a0c56a0ac6a0,
        0x936a07a6a0616a0476a02e6a01669ffd69fe469fcb69fb369f9a69f8269f6969,
        0xf5169f3869f2069f0869ef069ed869ec069ea869e9069e7969e6169e4969e326,
        0x9e1a69e0369dec69dd469dbd69da669d8f69d7869d6169d4a69d3369d1d69d06,
        0x69cef69cd969cc269cac69c9569c7f69c6969c5369c3d69c2769c1169bfb69be,
        0x569bcf69bba69ba469b8e69b7969b6369b4e69b3969b2369b0e69af969ae469a,
        0xcf69aba69aa569a9069a7c69a6769a5269a3e69a2969a1569a00699ec699d869,
        0x9c4699b06999c6998869974699606994c699386992469911698fd698ea698d66,
        0x98c3698b06989c698896987669863698506983d6982a6981769804697f2697df,
        0x697cc697ba697a76979569782697706975e6974c6973a697286971669704696f,
        0x2696e0696ce696bc696ab6969969688696766966569653696426963169620696,
        0x0e695fd695ec695db695ca695ba695a969598695876957769566695566954569,
        0x535695256951469504694f4694e4694d4694c4694b4694a46949469485694756,
        0x9465694566944669437694276941869409693fa693ea693db693cc693bd693ae,
        0x6939f693916938269373693646935669347693396932a6931c6930e692ff692f,
        0x1692e3692d5692c7692b9692ab6929d6928f692816927469266692596924b692,
        0x3e69230692236921569208691fb691ee691e1691d4691c7691ba691ad691a069,
        0x193691876917a6916d6916169154691486913c6912f69123691176910b690ff6,
        0x90f3690e7690db690cf690c3690b7690ab690a069094690896907d6907269066,
        0x6905b69050690456903a6902e69023690186900e6900368ff868fed68fe268fd,
        0x868fcd68fc368fb868fae68fa368f9968f8f68f8568f7a68f7068f6668f5c68f,
        0x5268f4968f3f68f3568f2b68f2268f1868f0e68f0568efc68ef268ee968ee068,
        0xed668ecd68ec468ebb68eb268ea968ea068e9868e8f68e8668e7d68e7568e6c6,
        0x8e6468e5b68e5368e4b68e4368e3a68e3268e2a68e2268e1a68e1268e0a68e03,
        0x68dfb68df368dec68de468ddc68dd568dce68dc668dbf68db868db168da968da,
        0x268d9b68d9468d8d68d8768d8068d7968d7268d6c68d6568d5f68d5868d5268d,
        0x4c68d4568d3f68d3968d3368d2d68d2768d2168d1b68d1568d1068d0a68d0468,
        0xcff68cf968cf468cee68ce968ce468cdf68cd968cd468ccf68cca68cc568cc06,
        0x8cbc68cb768cb268cae68ca968ca468ca068c9c68c9768c9368c8f68c8b68c87,
        0x68c8268c7f68c7b68c7768c7368c6f68c6c68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bf578bc878b6f78aec78a40789707887c7876878638784ef7838f7821d7809,
        0xc77f0e77d7477bd277a2b7787f776d17752177371771c27701576e6a76cc276b,
        0x1d7697d767e176649764b6763287619f7601c75e9e75d2475bb075a41758d875,
        0x77375614754b97536475213750c874f8074e3e74d0074bc674a9174960748337,
        0x470b745e6744c5743a87428f7417a7406873f5973e4e73d4773c4273b4173a43,
        0x73948738507375b736697357a7348e733a4732bd731d8730f67301772f3a72e5,
        0xf72d8772cb172bdd72b0b72a3c7296f728a3727da727137264e7258a724c9724,
        0x0a7234c72290721d67211d7206671fb171efe71e4c71d9c71ced71c4071b9471,
        0xaea71a417199a718f471850717ac7170b7166a715cb7152d71490713f57135b7,
        0x12c27122a71193710fe7106970fd670f4470eb370e2370d9470d0670c7970bed,
        0x70b6270ad870a4f709c770940708ba70835707b17072d706ab70629705a87052,
        0x8704a97042b703ad70331702b57023a701c070146700cd700556ffde6ff676fe,
        0xf26fe7c6fe086fd946fd216fcaf6fc3d6fbcc6fb5c6faec6fa7d6fa0f6f9a16f,
        0x9346f8c76f85c6f7f06f7866f71b6f6b26f6496f5e16f5796f5126f4ab6f4456,
        0xf3df6f37a6f3166f2b26f24e6f1eb6f1896f1276f0c56f0646f0046efa46ef44,
        0x6eee56ee876ee296edcb6ed6e6ed126ecb56ec5a6ebfe6eba36eb496eaef6ea9,
        0x56ea3c6e9e46e98b6e9336e8dc6e8856e82e6e7d86e7826e72d6e6d86e6836e6,
        0x2f6e5db6e5876e5346e4e16e48f6e43d6e3eb6e39a6e3496e2f86e2a86e2586e,
        0x2086e1b96e16a6e11b6e0cd6e07f6e0326dfe46df976df4b6deff6deb36de676,
        0xde1c6ddd16dd866dd3b6dcf16dca76dc5e6dc156dbcc6db836db3b6daf36daab,
        0x6da646da1c6d9d56d98f6d9486d9026d8bd6d8776d8326d7ed6d7a86d7646d71,
        0xf6d6db6d6986d6546d6116d5ce6d58b6d5496d5076d4c56d4836d4426d4016d3,
        0xc06d37f6d33e6d2fe6d2be6d27e6d23f6d2006d1c06d1826d1436d1056d0c66d,
        0x0886d04b6d00d6cfd06cf936cf566cf196cedd6cea16ce656ce296cded6cdb26,
        0xcd776cd3c6cd016ccc66cc8c6cc526cc186cbde6cba46cb6b6cb326caf96cac0,
        0x6ca876ca4f6ca176c9de6c9a76c96f6c9376c9006c8c96c8926c85b6c8256c7e,
        0xe6c7b86c7826c74c6c7166c6e16c6ab6c6766c6416c60c6c5d86c5a36c56f6c5,
        0x3b6c5076c4d36c49f6c46c6c4386c4056c3d26c39f6c36d6c33a6c3086c2d56c,
        0x2a36c2726c2406c20e6c1dd6c1ab6c17a6c1496c1186c0e86c0b76c0876c0576,
        0xc0276bff76bfc76bf976bf686bf386bf096beda6beab6be7c6be4e6be1f6bdf1,
        0x6bdc36bd946bd666bd396bd0b6bcdd6bcb06bc836bc566bc296bbfc6bbcf6bba,
        0x26bb766bb4a6bb1d6baf16bac56ba9a6ba6e6ba426ba176b9ec6b9c06b9956b9,
        0x6a6b9406b9156b8ea6b8c06b8966b86b6b8416b8176b7ee6b7c46b79a6b7716b,
        0x7476b71e6b6f56b6cc6b6a36b67a6b6526b6296b6016b5d96b5b06b5886b5606,
        0xb5386b5116b4e96b4c26b49a6b4736b44c6b4256b3fe6b3d76b3b06b38a6b363,
        0x6b33d6b3166b2f06b2ca6b2a46b27e6b2586b2336b20d6b1e86b1c26b19d6b17,
        0x86b1536b12e6b1096b0e46b0c06b09b6b0776b0526b02e6b00a6afe66afc26af,
        0x9e6af7b6af576af336af106aeed6aec96aea66ae836ae606ae3d6ae1b6adf86a,
        0xdd56adb36ad916ad6e6ad4c6ad2a6ad086ace66acc46aca26ac816ac5f6ac3e6,
        0xac1c6abfb6abda6abb96ab986ab776ab566ab356ab156aaf46aad46aab36aa93,
        0x6aa736aa536aa336aa136a9f36a9d36a9b46a9946a9746a9556a9366a9166a8f,
        0x76a8d86a8b96a89a6a87c6a85d6a83e6a8206a8016a7e36a7c46a7a66a7886a7,
        0x6a6a74c6a72e6a7106a6f26a6d56a6b76a69a6a67c6a65f6a6416a6246a6076a,
        0x5ea6a5cd6a5b06a5936a5776a55a6a53e6a5216a5056a4e86a4cc6a4b06a4946,
        0xa4786a45c6a4406a4246a4086a3ed6a3d16a3b66a39a6a37f6a3646a3496a32d,
        0x6a3126a2f76a2dd6a2c26a2a76a28c6a2726a2576a23d6a2226a2086a1ee6a1d,
        0x46a1ba6a1a06a1866a16c6a1526a1386a11f6a1056a0ec6a0d26a0b96a09f6a0,
        0x866a06d6a0546a03b6a0226a00969ff069fd869fbf69fa669f8e69f7569f5d69,
        0xf4569f2c69f1469efc69ee469ecc69eb469e9c69e8469e6d69e5569e3e69e266,
        0x9e0f69df769de069dc969db269d9a69d8369d6c69d5669d3f69d2869d1169cfb,
        0x69ce469ccd69cb769ca169c8a69c7469c5e69c4869c3269c1c69c0669bf069bd,
        0xa69bc469baf69b9969b8469b6e69b5969b4369b2e69b1969b0469aef69ada69a,
        0xc569ab069a9b69a8669a7169a5d69a4869a3469a1f69a0b699f6699e2699ce69,
        0x9ba699a6699926997e6996a69956699426992e6991b69907698f3698e0698cd6,
        0x98b9698a6698936987f6986c698596984669833698206980e697fb697e8697d6,
        0x697c3697b06979e6978c69779697676975569743697316971f6970d696fb696e,
        0x9696d7696c5696b4696a2696906967f6966d6965c6964b696396962869617696,
        0x06695f5695e4695d3695c2695b1695a1695906957f6956f6955e6954e6953d69,
        0x52d6951d6950c694fc694ec694dc694cc694bc694ac6949c6948d6947d6946d6,
        0x945e6944e6943f6942f694206941069401693f2693e3693d4693c5693b6693a7,
        0x69398693896937a6936c6935d6934f6934069332693236931569306692f8692e,
        0xa692dc692ce692c0692b2692a469296692886927b6926d6925f6925269244692,
        0x37692296921c6920f69202691f4691e7691da691cd691c0691b3691a66919a69,
        0x18d6918069174691676915b6914e6914269135691296911d6911169105690f96,
        0x90ed690e1690d5690c9690bd690b1690a66909a6908e69083690786906c69061,
        0x690566904a6903f69034690296901e690136900868ffd68ff268fe868fdd68fd,
        0x268fc868fbd68fb368fa968f9e68f9468f8a68f7f68f7568f6b68f6168f5768f,
        0x4d68f4468f3a68f3068f2668f1d68f1368f0a68f0068ef768eee68ee468edb68,
        0xed268ec968ec068eb768eae68ea568e9c68e9368e8a68e8268e7968e7168e686,
        0x8e6068e5768e4f68e4768e3e68e3668e2e68e2668e1e68e1668e0e68e0668dff,
        0x68df768def68de868de068dd968dd168dca68dc368dbb68db468dad68da668d9,
        0xf68d9868d9168d8a68d8368d7d68d7668d6f68d6968d6268d5c68d5568d4f68d,
        0x4968d4268d3c68d3668d3068d2a68d2468d1e68d1868d1368d0d68d0768d0268,
        0xcfc68cf768cf168cec68ce668ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb568cb068cab68ca768ca268c9e68c9968c9568c9168c8d68c8968c85,
        0x68c8168c7d68c7968c7568c7168c6d68c6a68c6668c6368c5f68c5c68c5868c5,
        0x568c5268c4f68c4c68c4968c4668c4368c4068c3d68c3a68c3868c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1168c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 195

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
        checkHeight grid (reachTick 131 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 195 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 195 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 195 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 195 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 195 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 195 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P195
