import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P184

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075ffb75fec75fd275faf75f8275f4c75f0b75ec275e7075e1575db175d4,
        0x675cd375c5875bd575b4d75abe75a297598e758ed758487579e756f07563d755,
        0x87754ce75411753517528f751ca751047503b74f7174ea674dd974d0b74c3d74,
        0xb6d74a9d749cd748fc7482b7475b7468a745ba744ea7441a7434a7427c741ad7,
        0x40e07401373f4773e7c73db173ce873c1f73b5773a91739cb739077384373781,
        0x736c0736007354173483733c67330b7325173197730df7302972f7372ebf72e0,
        0xb72d5972ca872bf972b4a72a9d729f1729467289c727f37274b726a5725ff725,
        0x5b724b87241672375722d57223672198720fc7206071fc571f2c71e9371dfc71,
        0xd6571ccf71c3b71ba771b1471a83719f271962718d371845717b87172c716a17,
        0x16167158d715047147d713f671370712ea71266711e27115f710dd7105c70fdc,
        0x70f5c70edd70e5f70de270d6570ce970c6e70bf370b7a70b0170a8870a117099,
        0xa70923708ae70839707c570751706de7066c705fa7058970519704a97043a703,
        0xcb7035d702f07028370217701ab70140700d67006c700026ff996ff316fec96f,
        0xe626fdfb6fd956fd306fccb6fc666fc026fb9e6fb3b6fad96fa776fa156f9b46,
        0xf9536f8f36f8936f8346f7d56f7776f7196f6bc6f65f6f6026f5a66f54b6f4ef,
        0x6f4956f43a6f3e06f3876f32e6f2d56f27d6f2256f1cd6f1766f11f6f0c96f07,
        0x36f01e6efc86ef746ef1f6eecb6ee786ee246edd16ed7f6ed2d6ecdb6ec896ec,
        0x386ebe76eb976eb476eaf76eaa76ea586ea0a6e9bb6e96d6e91f6e8d26e8856e,
        0x8386e7eb6e79f6e7536e7086e6bc6e6716e6276e5dc6e5926e5496e4ff6e4b66,
        0xe46d6e4246e3dc6e3946e34c6e3056e2be6e2776e2306e1ea6e1a46e15e6e118,
        0x6e0d36e08e6e0496e0056dfc06df7c6df396def56deb26de6f6de2c6ddea6dda,
        0x86dd666dd246dce26dca16dc606dc1f6dbdf6db9e6db5e6db1e6dadf6da9f6da,
        0x606da216d9e36d9a46d9666d9286d8ea6d8ac6d86f6d8326d7f56d7b86d77c6d,
        0x73f6d7036d6c76d68b6d6506d6156d5da6d59f6d5646d52a6d4ef6d4b56d47b6,
        0xd4426d4086d3cf6d3966d35d6d3246d2eb6d2b36d27b6d2436d20b6d1d36d19c,
        0x6d1656d12e6d0f76d0c06d08a6d0536d01d6cfe76cfb16cf7c6cf466cf116ced,
        0xc6cea76ce726ce3d6ce096cdd56cda06cd6c6cd396cd056ccd26cc9e6cc6b6cc,
        0x386cc056cbd36cba06cb6e6cb3c6cb0a6cad86caa66ca746ca436ca126c9e16c,
        0x9b06c97f6c94e6c91e6c8ed6c8bd6c88d6c85d6c82d6c7fe6c7ce6c79f6c7706,
        0xc7416c7126c6e36c6b46c6866c6576c6296c5fb6c5cd6c59f6c5726c5446c517,
        0x6c4ea6c4bc6c48f6c4636c4366c4096c3dd6c3b16c3846c3586c32c6c3006c2d,
        0x56c2a96c27e6c2526c2276c1fc6c1d16c1a66c17c6c1516c1276c0fc6c0d26c0,
        0xa86c07e6c0546c02b6c0016bfd86bfae6bf856bf5c6bf336bf0a6bee16beb96b,
        0xe906be686be3f6be176bdef6bdc76bd9f6bd776bd506bd286bd016bcda6bcb26,
        0xbc8b6bc646bc3e6bc176bbf06bbca6bba36bb7d6bb576bb316bb0b6bae56babf,
        0x6ba996ba746ba4e6ba296ba046b9de6b9b96b9946b9706b94b6b9266b9026b8d,
        0xd6b8b96b8956b8706b84c6b8286b8056b7e16b7bd6b79a6b7766b7536b72f6b7,
        0x0c6b6e96b6c66b6a36b6816b65e6b63b6b6196b5f66b5d46b5b26b5906b56e6b,
        0x54c6b52a6b5086b4e66b4c56b4a36b4826b4616b43f6b41e6b3fd6b3dc6b3bc6,
        0xb39b6b37a6b3596b3396b3196b2f86b2d86b2b86b2986b2786b2586b2386b218,
        0x6b1f96b1d96b1ba6b19a6b17b6b15c6b13d6b11e6b0ff6b0e06b0c16b0a26b08,
        0x46b0656b0476b0296b00a6afec6afce6afb06af926af746af566af386af1b6ae,
        0xfd6aee06aec26aea56ae886ae6b6ae4e6ae316ae146adf76adda6adbd6ada16a,
        0xd846ad686ad4b6ad2f6ad136acf76acdb6acbf6aca36ac876ac6b6ac4f6ac346,
        0xac186abfd6abe16abc66abab6ab906ab756ab5a6ab3f6ab246ab096aaee6aad4,
        0x6aab96aa9e6aa846aa6a6aa4f6aa356aa1b6aa016a9e76a9cd6a9b36a9996a98,
        0x06a9666a94c6a9336a9196a9006a8e76a8ce6a8b46a89b6a8826a8696a8506a8,
        0x386a81f6a8066a7ee6a7d56a7bd6a7a46a78c6a7746a75b6a7436a72b6a7136a,
        0x6fb6a6e46a6cc6a6b46a69c6a6856a66d6a6566a63e6a6276a6106a5f96a5e26,
        0xa5cb6a5b46a59d6a5866a56f6a5586a5426a52b6a5146a4fe6a4e86a4d16a4bb,
        0x6a4a56a48f6a4796a4636a44d6a4376a4216a40b6a3f56a3e06a3ca6a3b56a39,
        0xf6a38a6a3756a35f6a34a6a3356a3206a30b6a2f66a2e16a2cc6a2b76a2a36a2,
        0x8e6a27a6a2656a2516a23c6a2286a2146a1ff6a1eb6a1d76a1c36a1af6a19b6a,
        0x1876a1746a1606a14c6a1396a1256a1126a0fe6a0eb6a0d86a0c46a0b16a09e6,
        0xa08b6a0786a0656a0526a03f6a02d6a01a6a00769ff569fe269fd069fbd69fab,
        0x69f9969f8769f7469f6269f5069f3e69f2c69f1a69f0969ef769ee569ed469ec,
        0x269eb069e9f69e8e69e7c69e6b69e5a69e4969e3769e2669e1569e0469df469d,
        0xe369dd269dc169db169da069d8f69d7f69d6e69d5e69d4e69d3d69d2d69d1d69,
        0xd0d69cfd69ced69cdd69ccd69cbd69cae69c9e69c8e69c7f69c6f69c6069c506,
        0x9c4169c3269c2269c1369c0469bf569be669bd769bc869bb969baa69b9c69b8d,
        0x69b7e69b7069b6169b5369b4469b3669b2869b1969b0b69afd69aef69ae169ad,
        0x369ac569ab769aaa69a9c69a8e69a8069a7369a6569a5869a4a69a3d69a3069a,
        0x2369a1569a08699fb699ee699e1699d4699c7699ba699ae699a1699946998869,
        0x97b6996f69962699566994a6993d6993169925699196990d69901698f5698e96,
        0x98dd698d1698c6698ba698ae698a3698976988c69880698756986a6985f69853,
        0x698486983d69832698276981c6981269807697fc697f1697e7697dc697d2697c,
        0x7697bd697b2697a86979e69794697896977f697756976b69761697586974e697,
        0x446973a69731697276971e697146970b69701696f8696ef696e5696dc696d369,
        0x6ca696c1696b8696af696a76969e696956968c696846967b696736966a696626,
        0x965a6965169649696416963969631696296962169619696116960969602695fa,
        0x695f2695eb695e3695dc695d4695cd695c6695bf695b7695b0695a9695a26959,
        0xb695946958e695876958069579695736956c695666955f69559695536954c695,
        0x46695406953a695346952e69528695226951c69516695116950b695056950069,
        0x4fa694f5694f0694ea694e5694e0694db694d6694d1694cc694c7694c2694bd6,
        0x94b9694b4694af694ab694a6694a26949d6949969495694916948c6948869484,
        0x694806947c6947969475694716946d6946a69466694636945f6945c694596945,
        0x5694526944f6944c694496944669443694406943d6943b694386943569433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941269411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75ffd75ff375fdf75fc175f9875f6775f2b75ee675e9975e4275de375d7b75d0,
        0xc75c9575c1675b9175b0575a73759db7593d7589a757f37574775696755e2755,
        0x2a7546f753b0752ef7522c751667509f74fd674f0b74e3f74d7174ca374bd474,
        0xb0574a357496474893747c3746f2746227455174481743b2742e374214741467,
        0x407973fac73ee173e1673d4c73c8373bbb73af473a2e73969738a5737e273720,
        0x7365f735a0734e17342473368732ad731f47313b7308472fcd72f1872e6572db,
        0x272d0072c5072ba172af372a467299b728f0728477279f726f872652725ad725,
        0x0972466723c57232472285721e77214a720ad7201271f7871edf71e4771db071,
        0xd1a71c8571bf171b5e71acb71a3a719aa7191b7188c717ff71772716e67165b7,
        0x15d171548714c071439713b27132d712a871224711a17111e7109c7101c70f9c,
        0x70f1c70e9e70e2070da370d2770cab70c3070bb670b3d70ac470a4c709d57095,
        0xe708e970873707ff7078b70717706a570633705c170551704e17047170402703,
        0x9470326702b97024d701e1701757010b700a0700376ffce6ff656fefd6fe966f,
        0xe2f6fdc86fd626fcfd6fc986fc346fbd06fb6d6fb0a6faa86fa466f9e46f9836,
        0xf9236f8c36f8646f8056f7a66f7486f6ea6f68d6f6306f5d46f5786f51d6f4c2,
        0x6f4676f40d6f3b36f35a6f3016f2a96f2516f1f96f1a26f14b6f0f46f09e6f04,
        0x86eff36ef9e6ef496eef56eea16ee4e6edfb6eda86ed566ed046ecb26ec616ec,
        0x106ebbf6eb6f6eb1f6eacf6ea806ea316e9e26e9946e9466e8f86e8ab6e85e6e,
        0x8116e7c56e7796e72d6e6e26e6976e64c6e6016e5b76e56d6e5246e4da6e4916,
        0xe4496e4006e3b86e3706e3286e2e16e29a6e2536e20d6e1c76e1816e13b6e0f6,
        0x6e0b06e06b6e0276dfe26df9e6df5a6df176ded46de906de4e6de0b6ddc96dd8,
        0x76dd456dd036dcc26dc806dc406dbff6dbbe6db7e6db3e6daff6dabf6da806da,
        0x416da026d9c36d9856d9476d9096d8cb6d88e6d8506d8136d7d66d79a6d75d6d,
        0x7216d6e56d6a96d66e6d6326d5f76d5bc6d5816d5476d50c6d4d26d4986d45e6,
        0xd4256d3eb6d3b26d3796d3406d3086d2cf6d2976d25f6d2276d1ef6d1b86d180,
        0x6d1496d1126d0db6d0a56d06e6d0386d0026cfcc6cf966cf616cf2b6cef66cec,
        0x16ce8c6ce586ce236cdef6cdba6cd866cd536cd1f6cceb6ccb86cc856cc526cc,
        0x1f6cbec6cbb96cb876cb556cb236caf16cabf6ca8d6ca5c6ca2a6c9f96c9c86c,
        0x9976c9676c9366c9066c8d56c8a56c8756c8456c8166c7e66c7b76c7876c7586,
        0xc7296c6fa6c6cc6c69d6c66f6c6406c6126c5e46c5b66c5896c55b6c52e6c500,
        0x6c4d36c4a66c4796c44c6c4206c3f36c3c76c39a6c36e6c3426c3166c2eb6c2b,
        0xf6c2936c2686c23d6c2126c1e76c1bc6c1916c1666c13c6c1126c0e76c0bd6c0,
        0x936c0696c0406c0166bfec6bfc36bf9a6bf706bf476bf1e6bef66becd6bea46b,
        0xe7c6be536be2b6be036bddb6bdb36bd8b6bd646bd3c6bd156bced6bcc66bc9f6,
        0xbc786bc516bc2a6bc036bbdd6bbb66bb906bb6a6bb446bb1e6baf86bad26baac,
        0x6ba866ba616ba3b6ba166b9f16b9cc6b9a76b9826b95d6b9386b9146b8ef6b8c,
        0xb6b8a76b8826b85e6b83a6b8166b7f36b7cf6b7ab6b7886b7646b7416b71e6b6,
        0xfb6b6d86b6b56b6926b66f6b64d6b62a6b6086b5e56b5c36b5a16b57f6b55d6b,
        0x53b6b5196b4f76b4d66b4b46b4936b4716b4506b42f6b40e6b3ed6b3cc6b3ab6,
        0xb38a6b36a6b3496b3296b3086b2e86b2c86b2a86b2886b2686b2486b2286b209,
        0x6b1e96b1ca6b1aa6b18b6b16c6b14c6b12d6b10e6b0ef6b0d16b0b26b0936b07,
        0x56b0566b0386b0196affb6afdd6afbf6afa16af836af656af476af2a6af0c6ae,
        0xef6aed16aeb46ae966ae796ae5c6ae3f6ae226ae056ade86adcc6adaf6ad926a,
        0xd766ad5a6ad3d6ad216ad056ace96accd6acb16ac956ac796ac5d6ac426ac266,
        0xac0b6abef6abd46abb86ab9d6ab826ab676ab4c6ab316ab166aafc6aae16aac6,
        0x6aaac6aa916aa776aa5c6aa426aa286aa0e6a9f46a9da6a9c06a9a66a98c6a97,
        0x36a9596a9406a9266a90d6a8f36a8da6a8c16a8a86a88f6a8766a85d6a8446a8,
        0x2b6a8136a7fa6a7e16a7c96a7b06a7986a7806a7686a74f6a7376a71f6a7076a,
        0x6ef6a6d86a6c06a6a86a6916a6796a6626a64a6a6336a61b6a6046a5ed6a5d66,
        0xa5bf6a5a86a5916a57a6a5646a54d6a5366a5206a5096a4f36a4dc6a4c66a4b0,
        0x6a49a6a4846a46e6a4586a4426a42c6a4166a4006a3eb6a3d56a3bf6a3aa6a39,
        0x56a37f6a36a6a3556a33f6a32a6a3156a3006a2eb6a2d76a2c26a2ad6a2986a2,
        0x846a26f6a25b6a2466a2326a21e6a20a6a1f56a1e16a1cd6a1b96a1a56a1916a,
        0x17e6a16a6a1566a1436a12f6a11b6a1086a0f56a0e16a0ce6a0bb6a0a86a0956,
        0xa0826a06f6a05c6a0496a0366a0236a01169ffe69fec69fd969fc769fb469fa2,
        0x69f9069f7e69f6b69f5969f4769f3569f2369f1269f0069eee69edc69ecb69eb,
        0x969ea869e9669e8569e7469e6269e5169e4069e2f69e1e69e0d69dfc69deb69d,
        0xda69dca69db969da869d9869d8769d7769d6669d5669d4669d3569d2569d1569,
        0xd0569cf569ce569cd569cc569cb669ca669c9669c8769c7769c6769c5869c496,
        0x9c3969c2a69c1b69c0c69bfd69bed69bde69bd069bc169bb269ba369b9469b86,
        0x69b7769b6969b5a69b4c69b3d69b2f69b2169b1269b0469af669ae869ada69ac,
        0xc69abe69ab069aa369a9569a8769a7a69a6c69a5f69a5169a4469a3669a2969a,
        0x1c69a0f69a02699f5699e8699db699ce699c1699b4699a76999b6998e6998169,
        0x975699696995c6995069943699376992b6991f6991369907698fb698ef698e36,
        0x98d7698cc698c0698b4698a96989d69892698866987b6987069864698596984e,
        0x69843698386982d69822698176980c69801697f7697ec697e1697d7697cc697c,
        0x2697b8697ad697a3697996978f697846977a69770697666975d6975369749697,
        0x3f697366972c69722697196970f69706696fd696f3696ea696e1696d8696cf69,
        0x6c6696bd696b4696ab696a269699696916968869680696776966f696666965e6,
        0x96556964d696456963d696356962d696256961d696156960d69605695fe695f6,
        0x695ef695e7695e0695d8695d1695c9695c2695bb695b4695ad695a66959f6959,
        0x8695916958a695836957d695766957069569695636955c695566954f69549695,
        0x436953d69537695316952b695256951f69519695146950e6950869503694fd69,
        0x4f8694f2694ed694e8694e3694dd694d8694d3694ce694c9694c4694c0694bb6,
        0x94b6694b2694ad694a8694a4694a06949b69497694936948e6948a6948669482,
        0x6947e6947a69477694736946f6946c6946869464694616945e6945a694576945,
        0x4694506944d6944a6944769444694426943f6943c69439694376943469432694,
        0x2f6942d6942a69428694266942469422694206941e6941c6941a694186941669,
        0x4156941369412694106940f6940d6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 184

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
        checkHeight grid (reachTick 133 184) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 184 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 133 184 :=
    scanned valid (by decide +kernel)

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 184 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 184 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 184 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 133 184 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 184 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 184 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 133 184 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 184 :=
    scanned valid (by decide +kernel)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 184 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 184 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 184 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 184 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P184
