import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P173

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000733fe733f9733f0733e4733d4733c1733aa7339073373733527332e7330,
        0x7732dd732b07327f7324b73215731dc7319f731607311e730da730937304972f,
        0xfd72faf72f5e72f0b72eb672e5f72e0572daa72d4d72cee72c8d72c2b72bc772,
        0xb6172afa72a9272a28729bc72950728e272873728047279372721726ae7263a7,
        0x25c672551724db72464723ed72375722fd722847220b72191721177209d72022,
        0x71fa771f2c71eb171e3571db971d3d71cc171c4571bc971b4d71ad171a55719d,
        0x97195d718e171865717e97176e716f271677715fc71581715077148c71412713,
        0x987131e712a57122b711b37113a710c27104a70fd270f5b70ee470e6d70df770,
        0xd8170d0b70c9670c2170bac70b3870ac570a51709de7096c708f970888708167,
        0x07a570734706c470654705e57057670507704997042c703be70351702e570279,
        0x7020d701a270137700cc700626fff86ff8f6ff266febe6fe566fdee6fd876fd2,
        0x06fcba6fc546fbee6fb896fb256fac06fa5c6f9f96f9956f9336f8d06f86e6f8,
        0x0d6f7ab6f74b6f6ea6f68a6f62b6f5cb6f56c6f50e6f4b06f4526f3f56f3986f,
        0x33b6f2df6f2836f2276f1cc6f1716f1176f0bd6f0636f0096efb06ef586eeff6,
        0xeea76ee506edf86eda26ed4b6ecf56ec9f6ec496ebf46eb9f6eb4a6eaf66eaa2,
        0x6ea4e6e9fb6e9a86e9556e9036e8b16e85f6e80e6e7bd6e76c6e71c6e6cb6e67,
        0xc6e62c6e5dd6e58e6e53f6e4f16e4a36e4556e4076e3ba6e36d6e3216e2d46e2,
        0x886e23c6e1f16e1a66e15b6e1106e0c66e07c6e0326dfe86df9f6df566df0d6d,
        0xec46de7c6de346ddec6dda56dd5e6dd176dcd06dc896dc436dbfd6dbb86db726,
        0xdb2d6dae86daa36da5f6da1a6d9d66d9926d94f6d90c6d8c86d8866d8436d801,
        0x6d7be6d77c6d73b6d6f96d6b86d6776d6366d5f66d5b56d5756d5356d4f56d4b,
        0x66d4776d4376d3f96d3ba6d37b6d33d6d2ff6d2c16d2846d2466d2096d1cc6d1,
        0x8f6d1526d1166d0da6d09e6d0626d0266cfeb6cfb06cf756cf3a6ceff6cec46c,
        0xe8a6ce506ce166cddc6cda36cd696cd306ccf76ccbe6cc866cc4d6cc156cbdd6,
        0xcba56cb6d6cb356cafe6cac76ca906ca596ca226c9eb6c9b56c97f6c9496c913,
        0x6c8dd6c8a86c8726c83d6c8086c7d36c79e6c76a6c7356c7016c6cd6c6996c66,
        0x56c6326c5fe6c5cb6c5986c5656c5326c4ff6c4cc6c49a6c4686c4366c4046c3,
        0xd26c3a06c36f6c33d6c30c6c2db6c2aa6c2796c2496c2186c1e86c1b86c1886c,
        0x1586c1286c0f86c0c96c0996c06a6c03b6c00c6bfdd6bfae6bf806bf526bf236,
        0xbef56bec76be996be6b6be3e6be106bde36bdb66bd896bd5c6bd2f6bd026bcd5,
        0x6bca96bc7d6bc506bc246bbf86bbcc6bba16bb756bb4a6bb1e6baf36bac86ba9,
        0xd6ba726ba476ba1d6b9f26b9c86b99e6b9736b9496b91f6b8f66b8cc6b8a26b8,
        0x796b8506b8266b7fd6b7d46b7ab6b7836b75a6b7316b7096b6e16b6b86b6906b,
        0x6686b6406b6196b5f16b5c96b5a26b57a6b5536b52c6b5056b4de6b4b76b4916,
        0xb46a6b4446b41d6b3f76b3d16b3ab6b3856b35f6b3396b3136b2ee6b2c86b2a3,
        0x6b27e6b2586b2336b20e6b1ea6b1c56b1a06b17c6b1576b1336b10e6b0ea6b0c,
        0x66b0a26b07e6b05a6b0376b0136aff06afcc6afa96af866af636af406af1d6ae,
        0xfa6aed76aeb46ae926ae6f6ae4d6ae2b6ae086ade66adc46ada26ad806ad5f6a,
        0xd3d6ad1b6acfa6acd96acb76ac966ac756ac546ac336ac126abf16abd16abb06,
        0xab8f6ab6f6ab4f6ab2e6ab0e6aaee6aace6aaae6aa8e6aa6f6aa4f6aa2f6aa10,
        0x6a9f06a9d16a9b26a9936a9746a9556a9366a9176a8f86a8d96a8bb6a89c6a87,
        0xe6a8606a8416a8236a8056a7e76a7c96a7ab6a78d6a7706a7526a7346a7176a6,
        0xfa6a6dc6a6bf6a6a26a6856a6686a64b6a62e6a6116a5f46a5d86a5bb6a59f6a,
        0x5826a5666a54a6a52e6a5116a4f56a4da6a4be6a4a26a4866a46a6a44f6a4336,
        0xa4186a3fd6a3e16a3c66a3ab6a3906a3756a35a6a33f6a3246a30a6a2ef6a2d5,
        0x6a2ba6a2a06a2856a26b6a2516a2376a21d6a2036a1e96a1cf6a1b56a19b6a18,
        0x26a1686a14f6a1356a11c6a1036a0e96a0d06a0b76a09e6a0856a06c6a0536a0,
        0x3b6a0226a00969ff169fd869fc069fa869f8f69f7769f5f69f4769f2f69f1769,
        0xeff69ee769ed069eb869ea069e8969e7169e5a69e4369e2b69e1469dfd69de66,
        0x9dcf69db869da169d8a69d7469d5d69d4669d3069d1969d0369cec69cd669cc0,
        0x69caa69c9469c7d69c6769c5269c3c69c2669c1069bfb69be569bcf69bba69ba,
        0x469b8f69b7a69b6569b4f69b3a69b2569b1069afb69ae669ad269abd69aa869a,
        0x9469a7f69a6b69a5669a4269a2d69a1969a05699f1699dd699c9699b5699a169,
        0x98d6997969966699526993e6992b6991769904698f1698dd698ca698b7698a46,
        0x98916987e6986b698586984569832698206980d697fa697e8697d5697c3697b1,
        0x6979e6978c6977a69768697566974469732697206970e696fc696eb696d9696c,
        0x8696b6696a56969369682696706965f6964e6963d6962c6961b6960a695f9695,
        0xe8695d7695c7695b6695a5695956958469574695636955369543695336952269,
        0x51269502694f2694e2694d2694c3694b3694a369493694846947469465694556,
        0x944669437694276941869409693fa693eb693dc693cd693be693af693a069392,
        0x69383693746936669357693496933b6932c6931e6931069302692f4692e6692d,
        0x8692ca692bc692ae692a06929269285692776926a6925c6924f6924169234692,
        0x27692196920c691ff691f2691e5691d8691cb691be691b2691a5691986918c69,
        0x17f69173691666915a6914d6914169135691296911c6911069104690f8690ed6,
        0x90e1690d5690c9690bd690b2690a66909b6908f69084690786906d6906269057,
        0x6904c69040690356902a6901f690156900a68fff68ff468fea68fdf68fd468fc,
        0xa68fc068fb568fab68fa168f9668f8c68f8268f7868f6e68f6468f5a68f5068f,
        0x4768f3d68f3368f2a68f2068f1668f0d68f0468efa68ef168ee868edf68ed568,
        0xecc68ec368eba68eb168ea968ea068e9768e8e68e8668e7d68e7568e6c68e646,
        0x8e5b68e5368e4b68e4368e3b68e3368e2b68e2368e1b68e1368e0b68e0368dfc,
        0x68df468dec68de568ddd68dd668dcf68dc768dc068db968db268dab68da468d9,
        0xd68d9668d8f68d8868d8168d7b68d7468d6d68d6768d6068d5a68d5468d4d68d,
        0x4768d4168d3b68d3568d2f68d2968d2368d1d68d1768d1268d0c68d0668d0168,
        0xcfb68cf668cf068ceb68ce668ce168cdc68cd668cd168ccc68cc868cc368cbe6,
        0x8cb968cb468cb068cab68ca768ca268c9e68c9a68c9568c9168c8d68c8968c85,
        0x68c8168c7d68c7968c7568c7168c6e68c6a68c6668c6368c6068c5c68c5968c5,
        0x668c5268c4f68c4c68c4968c4668c4368c4068c3e68c3b68c3868c3568c3368c,
        0x3068c2e68c2c68c2968c2768c2568c2368c2168c1f68c1d68c1b68c1968c1768,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0a68c0968c0868c0768c066,
        0x8c0568c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x733ff733fc733f5733ea733dc733cb733b67339d7338273363733407331b732f,
        0x2732c6732977326573230731f8731bd731807313f730fc730b67306e7302372f,
        0xd672f8672f3572ee172e8a72e3272dd872d7c72d1e72cbe72c5c72bf972b9472,
        0xb2e72ac672a5c729f27298672919728ab7283b727cb7275a726e772674726007,
        0x258b725167249f72429723b172339722c072247721ce72154720da7205f71fe5,
        0x71f6971eee71e7371df771d7b71cff71c8371c0771b8b71b0f71a9371a177199,
        0xb7191f718a371827717ab71730716b571639715be71544714c97144f713d5713,
        0x5b712e171268711ef71176710fe710867100e70f9670f1f70ea870e3270dbc70,
        0xd4670cd070c5b70be770b7270afe70a8b70a18709a570932708c07084f707dd7,
        0x076d706fc7068c7061d705ad7053f704d070462703f5703887031b702ae70243,
        0x701d77016c70101700977002d6ffc46ff5b6fef26fe8a6fe226fdbb6fd546fce,
        0xd6fc876fc216fbbc6fb576faf26fa8e6fa2a6f9c76f9646f9016f89f6f83d6f7,
        0xdc6f77b6f71a6f6ba6f65a6f5fb6f59c6f53d6f4df6f4816f4236f3c66f3696f,
        0x30d6f2b16f2556f1f96f19e6f1446f0ea6f0906f0366efdd6ef846ef2b6eed36,
        0xee7c6ee246edcd6ed766ed206ecca6ec746ec1e6ebc96eb756eb206eacc6ea78,
        0x6ea256e9d26e97f6e92c6e8da6e8886e8376e7e56e7946e7446e6f36e6a36e65,
        0x46e6046e5b56e5666e5186e4ca6e47c6e42e6e3e16e3946e3476e2fa6e2ae6e2,
        0x626e2176e1cb6e1806e1356e0eb6e0a16e0576e00d6dfc36df7a6df316dee96d,
        0xea06de586de106ddc96dd816dd3a6dcf36dcad6dc666dc206dbda6db956db4f6,
        0xdb0a6dac56da816da3c6d9f86d9b46d9716d92d6d8ea6d8a76d8646d8226d7df,
        0x6d79d6d75c6d71a6d6d96d6976d6576d6166d5d56d5956d5556d5156d4d66d49,
        0x66d4576d4186d3d96d39b6d35c6d31e6d2e06d2a26d2656d2286d1ea6d1ad6d1,
        0x716d1346d0f86d0bc6d0806d0446d0096cfcd6cf926cf576cf1c6cee26cea76c,
        0xe6d6ce336cdf96cdbf6cd866cd4d6cd146ccdb6cca26cc696cc316cbf96cbc16,
        0xcb896cb516cb1a6cae26caab6ca746ca3d6ca076c9d06c99a6c9646c92e6c8f8,
        0x6c8c26c88d6c8586c8226c7ed6c7b96c7846c74f6c71b6c6e76c6b36c67f6c64,
        0xb6c6186c5e46c5b16c57e6c54b6c5186c4e66c4b36c4816c44f6c41d6c3eb6c3,
        0xb96c3876c3566c3256c2f46c2c36c2926c2616c2306c2006c1d06c1a06c1706c,
        0x1406c1106c0e06c0b16c0826c0536c0236bff56bfc66bf976bf696bf3a6bf0c6,
        0xbede6beb06be826be556be276bdfa6bdcc6bd9f6bd726bd456bd186bcec6bcbf,
        0x6bc936bc666bc3a6bc0e6bbe26bbb76bb8b6bb5f6bb346bb096badd6bab26ba8,
        0x76ba5d6ba326ba076b9dd6b9b36b9886b95e6b9346b90a6b8e16b8b76b88e6b8,
        0x646b83b6b8126b7e96b7c06b7976b76e6b7466b71d6b6f56b6cc6b6a46b67c6b,
        0x6546b62c6b6056b5dd6b5b66b58e6b5676b5406b5196b4f26b4cb6b4a46b47d6,
        0xb4576b4306b40a6b3e46b3be6b3986b3726b34c6b3266b3006b2db6b2b66b290,
        0x6b26b6b2466b2216b1fc6b1d76b1b26b18e6b1696b1456b1216b0fc6b0d86b0b,
        0x46b0906b06c6b0496b0256b0016afde6afbb6af976af746af516af2e6af0b6ae,
        0xe86aec66aea36ae816ae5e6ae3c6ae196adf76add56adb36ad916ad706ad4e6a,
        0xd2c6ad0b6ace96acc86aca76ac856ac646ac436ac226ac026abe16abc06aba06,
        0xab7f6ab5f6ab3f6ab1e6aafe6aade6aabe6aa9e6aa7f6aa5f6aa3f6aa206aa00,
        0x6a9e16a9c16a9a26a9836a9646a9456a9266a9076a8e96a8ca6a8ac6a88d6a86,
        0xf6a8506a8326a8146a7f66a7d86a7ba6a79c6a77e6a7616a7436a7266a7086a6,
        0xeb6a6ce6a6b06a6936a6766a6596a63c6a61f6a6036a5e66a5c96a5ad6a5916a,
        0x5746a5586a53c6a5206a5036a4e76a4cc6a4b06a4946a4786a45d6a4416a4266,
        0xa40a6a3ef6a3d46a3b96a39d6a3826a3676a34d6a3326a3176a2fc6a2e26a2c7,
        0x6a2ad6a2926a2786a25e6a2446a22a6a2106a1f66a1dc6a1c26a1a86a18f6a17,
        0x56a15b6a1426a1296a10f6a0f66a0dd6a0c46a0ab6a0926a0796a0606a0476a0,
        0x2e6a01669ffd69fe569fcc69fb469f9c69f8369f6b69f5369f3b69f2369f0b69,
        0xef369edc69ec469eac69e9569e7d69e6669e4e69e3769e2069e0969df269dda6,
        0x9dc369dad69d9669d7f69d6869d5269d3b69d2469d0e69cf869ce169ccb69cb5,
        0x69c9f69c8969c7269c5d69c4769c3169c1b69c0569bf069bda69bc569baf69b9,
        0xa69b8469b6f69b5a69b4569b3069b1b69b0669af169adc69ac769ab369a9e69a,
        0x8969a7569a6069a4c69a3869a2369a0f699fb699e7699d3699bf699ab6999769,
        0x9836996f6995c6994869935699216990e698fa698e7698d4698c1698ad6989a6,
        0x988769874698616984f6983c698296981669804697f1697df697cc697ba697a8,
        0x6979569783697716975f6974d6973b697296971769705696f4696e2696d0696b,
        0xf696ad6969c6968a6967969668696576964569634696236961269601695f0695,
        0xe0695cf695be695ae6959d6958c6957c6956c6955b6954b6953b6952a6951a69,
        0x50a694fa694ea694da694ca694bb694ab6949b6948c6947c6946c6945d6944e6,
        0x943e6942f694206941169401693f2693e3693d4693c5693b7693a8693996938a,
        0x6937c6936d6935f693506934269333693256931769309692fb692ed692df692d,
        0x1692c3692b5692a7692996928c6927e692706926369255692486923b6922d692,
        0x206921369206691f9691ec691df691d2691c5691b8691ab6919f691926918569,
        0x1796916c6916069153691476913b6912f69123691166910a690fe690f2690e76,
        0x90db690cf690c3690b8690ac690a069095690896907e69073690676905c69051,
        0x690466903b69030690256901a6900f6900468ffa68fef68fe468fda68fcf68fc,
        0x568fba68fb068fa668f9b68f9168f8768f7d68f7368f6968f5f68f5568f4b68f,
        0x4268f3868f2e68f2568f1b68f1268f0868eff68ef668eec68ee368eda68ed168,
        0xec868ebf68eb668ead68ea468e9b68e9368e8a68e8268e7968e7068e6868e606,
        0x8e5768e4f68e4768e3f68e3768e2f68e2768e1f68e1768e0f68e0768dff68df8,
        0x68df068de968de168dda68dd268dcb68dc468dbc68db568dae68da768da068d9,
        0x968d9268d8b68d8568d7e68d7768d7168d6a68d6468d5d68d5768d5168d4a68d,
        0x4468d3e68d3868d3268d2c68d2668d2068d1a68d1468d0f68d0968d0468cfe68,
        0xcf968cf368cee68ce968ce368cde68cd968cd468ccf68cca68cc568cc068cbb6,
        0x8cb768cb268cae68ca968ca468ca068c9c68c9768c9368c8f68c8b68c8768c83,
        0x68c7f68c7b68c7768c7368c7068c6c68c6868c6568c6168c5e68c5a68c5768c5,
        0x468c5168c4e68c4b68c4868c4568c4268c3f68c3c68c3968c3768c3468c3268c,
        0x2f68c2d68c2b68c2868c2668c2468c2268c2068c1e68c1c68c1a68c1868c1768,
        0xc1568c1368c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 173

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
        checkHeight grid (reachTick 131 173) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 173 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 131 173 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 173 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 173 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 131 173 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 173 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 173 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 173 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 173 :=
    (Slice.join 134591
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 173 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P173
