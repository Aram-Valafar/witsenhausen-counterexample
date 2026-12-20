import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777f4777cf777927773e776d277653775bc77513774587738a772ad771c,
        0x2770ca76fc576eb576d9d76c7c76b5476a26768f2767bb766807654376402762,
        0xc17617f7603d75efa75db875c7675b37759f8758bb757807564675510753db75,
        0x2a97517a7504c74f2274dfa74cd674bb474a94749787485f7474874634745237,
        0x44157430a74201740fb73ff873ef873dfa73cff73c0773b1173a1e7392d7383f,
        0x737537366a735837349f733bc732dc731fe731237304972f7272e9d72dca72cf,
        0x972c2a72b5d72a92729c8729017283c72778726b6725f6725387247b723c0723,
        0x077224f72199720e47203171f8071ed071e2271d7571cc971c1f71b7671acf71,
        0xa2971984718e17183f7179e716ff71661715c4715287148d713f47135b712c47,
        0x122e71199711057107370fe170f5070ec170e3270da570d1870c8c70c0270b78,
        0x70aef70a68709e17095b708d670851707ce7074c706ca70649705c97054a704c,
        0xc7044f703d270356702db70261701e77016e700f67007f700086ff926ff1d6fe,
        0xa86fe346fdc16fd4e6fcdd6fc6b6fbfb6fb8b6fb1c6faad6fa3f6f9d26f9656f,
        0x8f96f88d6f8226f7b86f74e6f6e56f67c6f6146f5ad6f5466f4df6f4796f4146,
        0xf3af6f34b6f2e76f2846f2216f1bf6f15d6f0fc6f09b6f03b6efdb6ef7c6ef1d,
        0x6eebf6ee616ee036eda66ed4a6ecee6ec926ec376ebdc6eb826eb286eacf6ea7,
        0x66ea1d6e9c56e96d6e9156e8be6e8686e8126e7bc6e7666e7116e6bd6e6696e6,
        0x156e5c16e56e6e51b6e4c96e4776e4256e3d46e3836e3326e2e26e2926e2426e,
        0x1f36e1a46e1566e1076e0b96e06c6e01f6dfd26df856df396deed6dea16de566,
        0xde0b6ddc06dd766dd2b6dce26dc986dc4f6dc066dbbd6db756db2d6dae56da9d,
        0x6da566da0f6d9c96d9826d93c6d8f66d8b16d86b6d8266d7e16d79d6d7596d71,
        0x56d6d16d68d6d64a6d6076d5c46d5826d5406d4fe6d4bc6d47b6d4396d3f86d3,
        0xb76d3776d3376d2f76d2b76d2776d2386d1f96d1ba6d17b6d13c6d0fe6d0c06d,
        0x0826d0456d0076cfca6cf8d6cf516cf146ced86ce9c6ce606ce246cde96cdad6,
        0xcd726cd376ccfd6ccc26cc886cc4e6cc146cbda6cba16cb686cb2f6caf66cabd,
        0x6ca856ca4c6ca146c9dc6c9a46c96d6c9356c8fe6c8c76c8906c85a6c8236c7e,
        0xd6c7b76c7816c74b6c7156c6e06c6ab6c6766c6416c60c6c5d76c5a36c56f6c5,
        0x3b6c5076c4d36c49f6c46c6c4396c4056c3d36c3a06c36d6c33b6c3086c2d66c,
        0x2a46c2726c2416c20f6c1de6c1ad6c17c6c14b6c11a6c0e96c0b96c0886c0586,
        0xc0286bff86bfc96bf996bf6a6bf3a6bf0b6bedc6bead6be7f6be506be226bdf3,
        0x6bdc56bd976bd696bd3b6bd0e6bce06bcb36bc866bc596bc2c6bbff6bbd26bba,
        0x66bb796bb4d6bb216baf56bac96ba9d6ba716ba466ba1a6b9ef6b9c46b9996b9,
        0x6e6b9436b9196b8ee6b8c46b8996b86f6b8456b81b6b7f26b7c86b79e6b7756b,
        0x74c6b7226b6f96b6d06b6a86b67f6b6566b62e6b6056b5dd6b5b56b58d6b5656,
        0xb53d6b5156b4ee6b4c66b49f6b4786b4516b42a6b4036b3dc6b3b56b38e6b368,
        0x6b3426b31b6b2f56b2cf6b2a96b2836b25e6b2386b2126b1ed6b1c86b1a26b17,
        0xd6b1586b1336b10f6b0ea6b0c56b0a16b07c6b0586b0346b0106afec6afc86af,
        0xa46af806af5d6af396af166aef26aecf6aeac6ae896ae666ae436ae206adfe6a,
        0xddb6adb96ad966ad746ad526ad306ad0e6acec6acca6aca96ac876ac656ac446,
        0xac236ac016abe06abbf6ab9e6ab7d6ab5c6ab3c6ab1b6aafa6aada6aaba6aa99,
        0x6aa796aa596aa396aa196a9f96a9da6a9ba6a99a6a97b6a95b6a93c6a91d6a8f,
        0xe6a8df6a8c06a8a16a8826a8636a8456a8266a8076a7e96a7cb6a7ad6a78e6a7,
        0x706a7526a7346a7176a6f96a6db6a6be6a6a06a6836a6656a6486a62b6a60e6a,
        0x5f16a5d46a5b76a59a6a57d6a5616a5446a5286a50b6a4ef6a4d36a4b76a49a6,
        0xa47e6a4626a4476a42b6a40f6a3f36a3d86a3bc6a3a16a3866a36a6a34f6a334,
        0x6a3196a2fe6a2e36a2c86a2ae6a2936a2786a25e6a2436a2296a20f6a1f56a1d,
        0xa6a1c06a1a66a18c6a1736a1596a13f6a1256a10c6a0f26a0d96a0bf6a0a66a0,
        0x8d6a0746a05b6a0426a0296a01069ff769fde69fc669fad69f9469f7c69f6469,
        0xf4b69f3369f1b69f0369eeb69ed369ebb69ea369e8b69e7369e5c69e4469e2d6,
        0x9e1569dfe69de769dcf69db869da169d8a69d7369d5c69d4569d2f69d1869d01,
        0x69ceb69cd469cbe69ca769c9169c7b69c6469c4e69c3869c2269c0c69bf769be,
        0x169bcb69bb569ba069b8a69b7569b5f69b4a69b3569b1f69b0a69af569ae069a,
        0xcb69ab669aa169a8d69a7869a6369a4f69a3a69a2669a11699fd699e8699d469,
        0x9c0699ac6999869984699706995c6994869935699216990d698fa698e6698d36,
        0x98c0698ac698996988669873698606984d6983a698276981469801697ee697dc,
        0x697c9697b7697a4697926977f6976d6975b6974969737697256971369701696e,
        0xf696dd696cb696ba696a869696696856967369662696516963f6962e6961d696,
        0x0c695fb695ea695d9695c8695b7695a669596695856957469564695536954369,
        0x533695226951269502694f2694e2694d2694c2694b2694a26949269483694736,
        0x9463694546944469435694256941669407693f8693e8693d9693ca693bb693ac,
        0x6939e6938f693806937169363693546934569337693296931a6930c692fe692e,
        0xf692e1692d3692c5692b7692a96929b6928e6928069272692656925769249692,
        0x3c6922f692216921469207691f9691ec691df691d2691c5691b8691ac6919f69,
        0x19269185691796916c6916069153691476913a6912e691226911669109690fd6,
        0x90f1690e5690d9690ce690c2690b6690aa6909f69093690886907c6907169065,
        0x6905a6904f69044690396902d69022690176900d6900268ff768fec68fe168fd,
        0x768fcc68fc268fb768fad68fa268f9868f8e68f8468f7a68f6f68f6568f5b68f,
        0x5268f4868f3e68f3468f2a68f2168f1768f0e68f0468efb68ef168ee868edf68,
        0xed668ecd68ec468ebb68eb268ea968ea068e9768e8e68e8668e7d68e7468e6c6,
        0x8e6368e5b68e5368e4a68e4268e3a68e3268e2a68e2268e1a68e1268e0a68e02,
        0x68dfa68df368deb68de468ddc68dd568dcd68dc668dbf68db768db068da968da,
        0x268d9b68d9468d8d68d8668d8068d7968d7268d6c68d6568d5f68d5868d5268d,
        0x4b68d4568d3f68d3968d3368d2d68d2768d2168d1b68d1568d0f68d0a68d0468,
        0xcff68cf968cf468cee68ce968ce468cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbb68cb768cb268cad68ca968ca468ca068c9b68c9768c9368c8f68c8b68c86,
        0x68c8268c7e68c7a68c7768c7368c6f68c6b68c6868c6468c6168c5d68c5a68c5,
        0x768c5368c5068c4d68c4a68c4768c4468c4168c3e68c3c68c3968c3668c3468c,
        0x3168c2f68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fa777e1777b17776877708776927760777567774b5773f07731b772377714,
        0x57704776f3c76e2876d0b76be776abc7698b768557671c765e0764a176360762,
        0x1f760dd75f9a75e5875d1675bd575a96759587581c756e2755aa754747534175,
        0x210750e274fb674e8d74d6774c4474b2374a05748ea747d2746bd745ab7449b7,
        0x438e742857417d7407973f7773e7873d7c73c8273b8b73a97739a5738b6737c9,
        0x736de735f6735107342d7334c7326d73190730b672fdd72f0772e3372d6172c9,
        0x172bc372af772a2c729647289e727d9727167265572596724d97241d72363722,
        0xaa721f37213e7208a71fd871f2871e7871dcb71d1f71c7471bca71b2271a7c71,
        0x9d67193271890717ee7174e716af7161271575714da71440713a77130f712797,
        0x11e37114f710bc7102a70f9870f0870e7970deb70d5e70cd270c4770bbd70b33,
        0x70aab70a247099e7091870893708107078d7070b7068a706097058a7050b7048,
        0xd7041070394703187029e70224701aa70132700ba700436ffcd6ff576fee26fe,
        0x6e6fdfa6fd886fd156fca46fc336fbc36fb536fae46fa766fa086f99b6f92f6f,
        0x8c36f8586f7ed6f7836f7196f6b16f6486f5e06f5796f5126f4ac6f4476f3e26,
        0xf37d6f3196f2b66f2536f1f06f18e6f12d6f0cc6f06b6f00b6efab6ef4c6eeee,
        0x6ee906ee326edd56ed786ed1c6ecc06ec656ec0a6ebaf6eb556eafb6eaa26ea4,
        0x96e9f16e9996e9416e8ea6e8936e83d6e7e76e7916e73c6e6e76e6936e63e6e5,
        0xeb6e5976e5446e4f26e4a06e44e6e3fc6e3ab6e35a6e30a6e2ba6e26a6e21b6e,
        0x1cc6e17d6e12e6e0e06e0936e0456dff86dfab6df5f6df136dec76de7b6de306,
        0xdde56dd9b6dd506dd066dcbd6dc736dc2a6dbe16db996db516db096dac16da7a,
        0x6da336d9ec6d9a56d95f6d9196d8d36d88e6d8496d8046d7bf6d77b6d7376d6f,
        0x36d6af6d66c6d6296d5e66d5a36d5616d51f6d4dd6d49b6d45a6d4196d3d86d3,
        0x976d3576d3176d2d76d2976d2576d2186d1d96d19a6d15c6d11d6d0df6d0a16d,
        0x0646d0266cfe96cfac6cf6f6cf326cef66ceba6ce7e6ce426ce066cdcb6cd906,
        0xcd556cd1a6cce06cca56cc6b6cc316cbf76cbbe6cb846cb4b6cb126cad96caa1,
        0x6ca686ca306c9f86c9c06c9896c9516c91a6c8e36c8ac6c8756c83e6c8086c7d,
        0x26c79c6c7666c7306c6fb6c6c56c6906c65b6c6266c5f26c5bd6c5896c5556c5,
        0x216c4ed6c4b96c4866c4526c41f6c3ec6c3b96c3866c3546c3226c2ef6c2bd6c,
        0x28b6c25a6c2286c1f76c1c56c1946c1636c1326c1026c0d16c0a16c0706c0406,
        0xc0106bfe06bfb16bf816bf526bf236bef46bec56be966be676be396be0a6bddc,
        0x6bdae6bd806bd526bd246bcf76bcca6bc9c6bc6f6bc426bc156bbe86bbbc6bb8,
        0xf6bb636bb376bb0b6badf6bab36ba876ba5c6ba306ba056b9da6b9ae6b9836b9,
        0x596b92e6b9036b8d96b8af6b8846b85a6b8306b8066b7dd6b7b36b78a6b7606b,
        0x7376b70e6b6e56b6bc6b6936b66a6b6426b6196b5f16b5c96b5a16b5796b5516,
        0xb5296b5026b4da6b4b36b48b6b4646b43d6b4166b3ef6b3c86b3a26b37b6b355,
        0x6b32e6b3086b2e26b2bc6b2966b2706b24b6b2256b2006b1da6b1b56b1906b16,
        0xb6b1466b1216b0fc6b0d76b0b36b08e6b06a6b0466b0226affe6afda6afb66af,
        0x926af6e6af4b6af276af046aee16aebe6ae9a6ae786ae556ae326ae0f6aded6a,
        0xdca6ada86ad856ad636ad416ad1f6acfd6acdb6acb96ac986ac766ac556ac336,
        0xac126abf16abd06abaf6ab8e6ab6d6ab4c6ab2b6ab0b6aaea6aaca6aaaa6aa89,
        0x6aa696aa496aa296aa096a9e96a9ca6a9aa6a98b6a96b6a94c6a92c6a90d6a8e,
        0xe6a8cf6a8b06a8916a8736a8546a8356a8176a7f86a7da6a7bc6a79d6a77f6a7,
        0x616a7436a7256a7086a6ea6a6cc6a6af6a6916a6746a6576a6396a61c6a5ff6a,
        0x5e26a5c56a5a86a58c6a56f6a5526a5366a5196a4fd6a4e16a4c56a4a86a48c6,
        0xa4706a4556a4396a41d6a4016a3e66a3ca6a3af6a3936a3786a35d6a3426a327,
        0x6a30c6a2f16a2d66a2bb6a2a06a2866a26b6a2516a2366a21c6a2026a1e76a1c,
        0xd6a1b36a1996a17f6a1666a14c6a1326a1196a0ff6a0e66a0cc6a0b36a09a6a0,
        0x806a0676a04e6a0356a01c6a00369feb69fd269fb969fa169f8869f7069f5769,
        0xf3f69f2769f0f69ef769edf69ec769eaf69e9769e7f69e6869e5069e3869e216,
        0x9e0a69df269ddb69dc469dad69d9669d7f69d6869d5169d3a69d2369d0c69cf6,
        0x69cdf69cc969cb269c9c69c8669c7069c5969c4369c2d69c1769c0169bec69bd,
        0x669bc069baa69b9569b7f69b6a69b5569b3f69b2a69b1569b0069aeb69ad669a,
        0xc169aac69a9769a8269a6d69a5969a4469a3069a1b69a07699f3699de699ca69,
        0x9b6699a26998e6997a69966699526993f6992b6991769904698f0698dd698c96,
        0x98b6698a36988f6987c698696985669843698306981d6980b697f8697e5697d3,
        0x697c0697ad6979b69789697766976469752697406972e6971c6970a696f8696e,
        0x6696d4696c2696b16969f6968e6967c6966b6965969648696376962669614696,
        0x03695f2695e1695d0695c0695af6959e6958d6957d6956c6955c6954b6953b69,
        0x52b6951a6950a694fa694ea694da694ca694ba694aa6949a6948a6947b6946b6,
        0x945c6944c6943d6942d6941e6940e693ff693f0693e1693d2693c3693b4693a5,
        0x6939669387693796936a6935b6934d6933e69330693216931369305692f7692e,
        0x8692da692cc692be692b0692a26929569287692796926b6925e6925069243692,
        0x35692286921b6920d69200691f3691e6691d9691cc691bf691b2691a56919869,
        0x18c6917f6917269166691596914d6914069134691286911c6911069103690f76,
        0x90eb690df690d4690c8690bc690b0690a5690996908d69082690766906b69060,
        0x69054690496903e69033690286901d690126900768ffc68ff268fe768fdc68fd,
        0x268fc768fbc68fb268fa868f9d68f9368f8968f7f68f7568f6a68f6068f5768f,
        0x4d68f4368f3968f2f68f2668f1c68f1268f0968f0068ef668eed68ee468eda68,
        0xed168ec868ebf68eb668ead68ea468e9b68e9368e8a68e8168e7968e7068e686,
        0x8e5f68e5768e4e68e4668e3e68e3668e2e68e2668e1e68e1668e0e68e0668dfe,
        0x68df768def68de768de068dd868dd168dc968dc268dbb68db468dad68da568d9,
        0xe68d9768d9168d8a68d8368d7c68d7568d6f68d6868d6268d5b68d5568d4f68d,
        0x4868d4268d3c68d3668d3068d2a68d2468d1e68d1868d1268d0d68d0768d0168,
        0xcfc68cf668cf168cec68ce668ce168cdc68cd768cd268ccd68cc868cc368cbe6,
        0x8cb968cb468cb068cab68ca768ca268c9e68c9968c9568c9168c8d68c8868c84,
        0x68c8068c7c68c7968c7568c7168c6d68c6a68c6668c6268c5f68c5c68c5868c5,
        0x568c5268c4f68c4c68c4868c4568c4368c4068c3d68c3a68c3868c3568c3268c,
        0x3068c2d68c2b68c2968c2768c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1468c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 190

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
        checkHeight grid (reachTick 131 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 131 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 131 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 190 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 190 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 131 190 :=
    (Slice.join 134591
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 190 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 190 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 190 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P190
