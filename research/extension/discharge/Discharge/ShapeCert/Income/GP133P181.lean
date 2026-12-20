import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fc753f2753e0753c7753a675380753527531d752e2752a1752597520,
        0xb751b87515e750ff7509a7503074fc274f4f74ed674e5a74dda74d5574ccd74c,
        0x4174bb374b2074a8b749f374959748bc7481d7477c746d9746347458e744e674,
        0x43d74393742e87423b7418e740e17403273f8373ed473e2473d7473cc473c147,
        0x3b6473ab473a0473954738a4737f57374573697735e87353a7348d733e073334,
        0x73288731dd731327308872fdf72f3672e8e72de772d4172c9b72bf672b5272aa,
        0xf72a0c7296a728c9728297278a726eb7264e725b1725157247a723df72346722,
        0xad722157217f720e87205371fbe71f2b71e9871e0671d7571ce571c5571bc671,
        0xb3871aab71a1f71994719097187f717f67176d716e67165f715d971554714cf7,
        0x144b713c871346712c471244711c371144710c57104770fca70f4d70ed170e56,
        0x70ddc70d6270ce870c7070bf870b8170b0a70a9470a1f709aa70936708c27085,
        0x0707dd7076c706fb7068a7061a705ab7053c704ce70461703f4703877031b702,
        0xb070245701db7017170108700a0700386ffd06ff696ff026fe9c6fe376fdd26f,
        0xd6d6fd096fca66fc426fbe06fb7e6fb1c6fabb6fa5a6f9fa6f99a6f93b6f8dc6,
        0xf87d6f81f6f7c26f7656f7086f6ac6f6506f5f46f5996f53f6f4e46f48b6f431,
        0x6f3d86f3806f3286f2d06f2786f2216f1cb6f1756f11f6f0c96f0746f01f6efc,
        0xb6ef776ef236eed06ee7d6ee2a6edd86ed866ed356ece46ec936ec426ebf26eb,
        0xa26eb536eb046eab56ea666ea186e9ca6e97c6e92f6e8e26e8966e8496e7fd6e,
        0x7b26e7666e71b6e6d06e6866e63c6e5f26e5a86e55f6e5166e4cd6e4846e43c6,
        0xe3f46e3ad6e3656e31e6e2d76e2916e24b6e2056e1bf6e1796e1346e0ef6e0aa,
        0x6e0666e0226dfde6df9a6df576df136ded16de8e6de4b6de096ddc76dd866dd4,
        0x46dd036dcc26dc816dc406dc006dbc06db806db416db016dac26da836da446da,
        0x066d9c76d9896d94c6d90e6d8d06d8936d8566d8196d7dd6d7a16d7646d7286d,
        0x6ed6d6b16d6766d63b6d6006d5c56d58a6d5506d5166d4dc6d4a26d4696d42f6,
        0xd3f66d3bd6d3846d34c6d3136d2db6d2a36d26b6d2336d1fc6d1c56d18d6d156,
        0x6d1206d0e96d0b36d07c6d0466d0106cfdb6cfa56cf706cf3a6cf056ced06ce9,
        0xc6ce676ce336cdff6cdcb6cd976cd636cd2f6ccfc6ccc96cc966cc636cc306cb,
        0xfd6cbcb6cb996cb666cb346cb036cad16ca9f6ca6e6ca3d6ca0c6c9db6c9aa6c,
        0x9796c9496c9196c8e86c8b86c8896c8596c8296c7fa6c7ca6c79b6c76c6c73d6,
        0xc70f6c6e06c6b16c6836c6556c6276c5f96c5cb6c59e6c5706c5436c5156c4e8,
        0x6c4bb6c48e6c4626c4356c4096c3dc6c3b06c3846c3586c32c6c3016c2d56c2a,
        0xa6c27e6c2536c2286c1fd6c1d26c1a86c17d6c1536c1286c0fe6c0d46c0aa6c0,
        0x806c0576c02d6c0036bfda6bfb16bf886bf5f6bf366bf0d6bee46bebc6be936b,
        0xe6b6be436be1b6bdf36bdcb6bda36bd7b6bd546bd2d6bd056bcde6bcb76bc906,
        0xbc696bc426bc1c6bbf56bbcf6bba86bb826bb5c6bb366bb106baea6bac46ba9f,
        0x6ba796ba546ba2f6ba096b9e46b9bf6b99b6b9766b9516b92c6b9086b8e46b8b,
        0xf6b89b6b8776b8536b82f6b80b6b7e86b7c46b7a16b77d6b75a6b7376b7146b6,
        0xf16b6ce6b6ab6b6886b6666b6436b6216b5fe6b5dc6b5ba6b5986b5766b5546b,
        0x5326b5106b4ef6b4cd6b4ac6b48a6b4696b4486b4276b4066b3e56b3c46b3a36,
        0xb3836b3626b3426b3216b3016b2e16b2c16b2a16b2816b2616b2416b2226b202,
        0x6b1e36b1c36b1a46b1856b1656b1466b1276b1086b0ea6b0cb6b0ac6b08e6b06,
        0xf6b0516b0326b0146aff66afd86afba6af9c6af7e6af606af436af256af076ae,
        0xea6aecd6aeaf6ae926ae756ae586ae3b6ae1e6ae016ade56adc86adab6ad8f6a,
        0xd726ad566ad3a6ad1d6ad016ace56acc96acad6ac926ac766ac5a6ac3f6ac236,
        0xac086abec6abd16abb66ab9b6ab7f6ab646ab4a6ab2f6ab146aaf96aadf6aac4,
        0x6aaaa6aa8f6aa756aa5a6aa406aa266aa0c6a9f26a9d86a9be6a9a56a98b6a97,
        0x16a9586a93e6a9256a90b6a8f26a8d96a8c06a8a76a88e6a8756a85c6a8436a8,
        0x2a6a8126a7f96a7e16a7c86a7b06a7976a77f6a7676a74f6a7376a71f6a7076a,
        0x6ef6a6d76a6c06a6a86a6906a6796a6616a64a6a6336a61b6a6046a5ed6a5d66,
        0xa5bf6a5a86a5916a57b6a5646a54d6a5376a5206a50a6a4f36a4dd6a4c76a4b0,
        0x6a49a6a4846a46e6a4586a4426a42c6a4176a4016a3eb6a3d66a3c06a3ab6a39,
        0x56a3806a36b6a3566a3416a32b6a3166a3026a2ed6a2d86a2c36a2ae6a29a6a2,
        0x856a2716a25c6a2486a2336a21f6a20b6a1f76a1e36a1cf6a1bb6a1a76a1936a,
        0x17f6a16c6a1586a1446a1316a11d6a10a6a0f66a0e36a0d06a0bd6a0aa6a0976,
        0xa0846a0716a05e6a04b6a0386a0256a0136a00069fee69fdb69fc969fb669fa4,
        0x69f9269f8069f6e69f5c69f4a69f3869f2669f1469f0269ef069edf69ecd69eb,
        0xc69eaa69e9969e8769e7669e6569e5469e4269e3169e2069e0f69dff69dee69d,
        0xdd69dcc69dbb69dab69d9a69d8a69d7969d6969d5969d4869d3869d2869d1869,
        0xd0869cf869ce869cd869cc869cb869ca969c9969c8969c7a69c6a69c5b69c4c6,
        0x9c3c69c2d69c1e69c0f69bff69bf069be169bd369bc469bb569ba669b9769b89,
        0x69b7a69b6c69b5d69b4f69b4069b3269b2469b1569b0769af969aeb69add69ac,
        0xf69ac169ab469aa669a9869a8a69a7d69a6f69a6269a5469a4769a3a69a2c69a,
        0x1f69a1269a05699f8699eb699de699d1699c4699b7699ab6999e699916998569,
        0x9786996c6995f69953699476993a6992e69922699166990a698fe698f2698e66,
        0x98da698cf698c3698b7698ac698a069895698896987e69873698676985c69851,
        0x698466983b69830698256981a6980f69805697fa697ef697e5697da697d0697c,
        0x5697bb697b0697a66979c69792697886977d697736976a69760697566974c697,
        0x42697396972f697256971c697126970969700696f6696ed696e4696db696d269,
        0x6c9696c0696b7696ae696a56969c696946968b696826967a6967169669696616,
        0x96586965069648696406963869630696286962069618696106960869601695f9,
        0x695f1695ea695e2695db695d3695cc695c5695be695b6695af695a8695a16959,
        0xa695946958d695866957f69579695726956b695656955f69558695526954c695,
        0x456953f69539695336952d69527695216951c69516695106950b69505694ff69,
        0x4fa694f5694ef694ea694e5694df694da694d5694d0694cb694c6694c2694bd6,
        0x94b8694b3694af694aa694a6694a16949d6949969494694906948c6948869484,
        0x694806947c6947869474694716946d6946969466694626945f6945c694586945,
        0x5694526944f6944c694496944669443694406943d6943a694386943569433694,
        0x306942e6942b69429694276942569423694216941f6941d6941b694196941769,
        0x4166941469412694116940f6940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753fe753f7753e9753d3753b675393753697533875300752c27527d75232751e,
        0x17518b7512e750cc7506574ff974f8874f1274e9874e1a74d9774d1174c8774b,
        0xfa74b6974ad574a3f749a67490a7486c747cc7472a74686745e17453a7449174,
        0x3e87433d74291741e4741377408973fda73f2b73e7c73dcc73d1c73c6c73bbb7,
        0x3b0b73a5b739ab738fb7384c7379c736ee7363f73591734e37343673389732dd,
        0x7323273187730dd7303372f8a72ee272e3a72d9372ced72c4872ba472b0072a5,
        0xd729bb7291972879727d97273a7269c725ff72563724c77242c72392722f9722,
        0x61721ca721337209d7200871f7471ee171e4f71dbd71d2d71c9d71c0d71b7f71,
        0xaf271a65719d97194e718c47183a717b171729716a27161c71596715117148d7,
        0x140a713877130571284712037118371104710867100870f8b70f0f70e9370e19,
        0x70d9e70d2570cac70c3470bbc70b4570acf70a59709e470970708fc708897081,
        0x6707a470733706c270652705e37057470505704977042a703bd70351702e6702,
        0x7b70210701a67013d700d47006b700046ff9c6ff366fecf6fe696fe046fd9f6f,
        0xd3b6fcd76fc746fc116fbaf6fb4d6faeb6fa8a6fa2a6f9ca6f96a6f90b6f8ac6,
        0xf84e6f7f06f7936f7366f6da6f67e6f6226f5c76f56c6f5116f4b76f45e6f405,
        0x6f3ac6f3546f2fc6f2a46f24d6f1f66f1a06f1496f0f46f09e6f04a6eff56efa,
        0x16ef4d6eef96eea66ee546ee016edaf6ed5d6ed0c6ecbb6ec6a6ec1a6ebca6eb,
        0x7a6eb2b6eadc6ea8d6ea3f6e9f16e9a36e9566e9096e8bc6e86f6e8236e7d76e,
        0x78c6e7416e6f66e6ab6e6616e6176e5cd6e5836e53a6e4f16e4a96e4606e4186,
        0xe3d06e3896e3426e2fb6e2b46e26e6e2276e1e26e19c6e1576e1126e0cd6e088,
        0x6e0446e0006dfbc6df786df356def26deaf6de6d6de2a6dde86dda66dd656dd2,
        0x36dce26dca16dc616dc206dbe06dba06db606db216dae26daa26da646da256d9,
        0xe76d9a86d96a6d92d6d8ef6d8b26d8756d8386d7fb6d7bf6d7826d7466d70b6d,
        0x6cf6d6936d6586d61d6d5e26d5a86d56d6d5336d4f96d4bf6d4856d44c6d4136,
        0xd3da6d3a16d3686d32f6d2f76d2bf6d2876d24f6d2186d1e06d1a96d1726d13b,
        0x6d1046d0ce6d0976d0616d02b6cff56cfc06cf8a6cf556cf206ceeb6ceb66ce8,
        0x16ce4d6ce196cde56cdb16cd7d6cd496cd166cce26ccaf6cc7c6cc496cc176cb,
        0xe46cbb26cb7f6cb4d6cb1b6caea6cab86ca876ca556ca246c9f36c9c26c9926c,
        0x9616c9316c9016c8d06c8a06c8716c8416c8116c7e26c7b36c7846c7556c7266,
        0xc6f76c6c96c69a6c66c6c63e6c6106c5e26c5b46c5876c5596c52c6c4ff6c4d2,
        0x6c4a56c4786c44b6c41f6c3f36c3c66c39a6c36e6c3426c3166c2eb6c2bf6c29,
        0x46c2696c23e6c2136c1e86c1bd6c1926c1686c13d6c1136c0e96c0bf6c0956c0,
        0x6b6c0426c0186bfef6bfc56bf9c6bf736bf4a6bf216bef96bed06bea86be7f6b,
        0xe576be2f6be076bddf6bdb76bd8f6bd686bd406bd196bcf26bcca6bca36bc7c6,
        0xbc566bc2f6bc086bbe26bbbb6bb956bb6f6bb496bb236bafd6bad76bab26ba8c,
        0x6ba676ba416ba1c6b9f76b9d26b9ad6b9886b9636b93f6b91a6b8f66b8d16b8a,
        0xd6b8896b8656b8416b81d6b7fa6b7d66b7b26b78f6b76c6b7486b7256b7026b6,
        0xdf6b6bc6b6996b6776b6546b6326b60f6b5ed6b5cb6b5a96b5876b5656b5436b,
        0x5216b4ff6b4de6b4bc6b49b6b47a6b4596b4376b4166b3f56b3d56b3b46b3936,
        0xb3736b3526b3326b3116b2f16b2d16b2b16b2916b2716b2516b2326b2126b1f2,
        0x6b1d36b1b46b1946b1756b1566b1376b1186b0f96b0da6b0bc6b09d6b07e6b06,
        0x06b0426b0236b0056afe76afc96afab6af8d6af6f6af516af346af166aef96ae,
        0xdb6aebe6aea16ae846ae666ae496ae2d6ae106adf36add66adba6ad9d6ad816a,
        0xd646ad486ad2c6ad0f6acf36acd76acbb6aca06ac846ac686ac4c6ac316ac156,
        0xabfa6abdf6abc36aba86ab8d6ab726ab576ab3c6ab216ab076aaec6aad16aab7,
        0x6aa9c6aa826aa686aa4d6aa336aa196a9ff6a9e56a9cb6a9b16a9986a97e6a96,
        0x46a94b6a9316a9186a8ff6a8e56a8cc6a8b36a89a6a8816a8686a84f6a8376a8,
        0x1e6a8056a7ed6a7d46a7bc6a7a46a78b6a7736a75b6a7436a72b6a7136a6fb6a,
        0x6e36a6cb6a6b46a69c6a6856a66d6a6566a63e6a6276a6106a5f96a5e26a5cb6,
        0xa5b46a59d6a5866a56f6a5586a5426a52b6a5156a4fe6a4e86a4d26a4bb6a4a5,
        0x6a48f6a4796a4636a44d6a4376a4226a40c6a3f66a3e16a3cb6a3b66a3a06a38,
        0xb6a3756a3606a34b6a3366a3216a30c6a2f76a2e26a2cd6a2b96a2a46a28f6a2,
        0x7b6a2666a2526a23e6a2296a2156a2016a1ed6a1d96a1c56a1b16a19d6a1896a,
        0x1756a1626a14e6a13a6a1276a1146a1006a0ed6a0da6a0c66a0b36a0a06a08d6,
        0xa07a6a0676a0546a0426a02f6a01c6a00969ff769fe469fd269fc069fad69f9b,
        0x69f8969f7769f6569f5369f4169f2f69f1d69f0b69ef969ee869ed669ec469eb,
        0x369ea169e9069e7f69e6d69e5c69e4b69e3a69e2969e1869e0769df669de569d,
        0xd469dc469db369da369d9269d8269d7169d6169d5069d4069d3069d2069d1069,
        0xd0069cf069ce069cd069cc069cb069ca169c9169c8269c7269c6369c5369c446,
        0x9c3569c2569c1669c0769bf869be969bda69bcb69bbc69bad69b9f69b9069b81,
        0x69b7369b6469b5669b4769b3969b2b69b1d69b0e69b0069af269ae469ad669ac,
        0x869aba69aad69a9f69a9169a8469a7669a6869a5b69a4e69a4069a3369a2669a,
        0x1869a0b699fe699f1699e4699d7699ca699be699b1699a4699986998b6997e69,
        0x97269965699596994d6994169934699286991c6991069904698f8698ec698e06,
        0x98d5698c9698bd698b2698a66989b6988f69884698786986d69862698576984c,
        0x69840698356982a69820698156980a697ff697f4697ea697df697d5697ca697c,
        0x0697b6697ab697a1697976978d69783697786976f697656975b6975169747697,
        0x3d697346972a69721697176970e69704696fb696f2696e9696df696d6696cd69,
        0x6c4696bb696b2696aa696a1696986968f696876967e696766966d696656965c6,
        0x96546964c696446963c696346962c696246961c696146960c69604695fd695f5,
        0x695ed695e6695df695d7695d0695c8695c1695ba695b3695ac695a56959e6959,
        0x76959069589695836957c695756956f69568695626955b695556954f69549695,
        0x426953c69536695306952a695246951f69519695136950d6950869502694fd69,
        0x4f7694f2694ed694e7694e2694dd694d8694d3694ce694c9694c4694bf694ba6,
        0x94b6694b1694ad694a8694a46949f6949b69497694926948e6948a6948669482,
        0x6947e6947a69476694736946f6946b6946869464694616945d6945a694576945,
        0x3694506944d6944a6944769444694416943f6943c69439694376943469431694,
        0x2f6942d6942a69428694266942469422694206941e6941c6941a694186941669,
        0x4156941369412694106940f6940d6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 181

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
        checkHeight grid (reachTick 133 181) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 133 181 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 181 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 133 181 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 181 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 133 181 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 133 181 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 133 181 :=
    (Slice.join 136639
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 181 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 181 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 181 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 181 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P181
