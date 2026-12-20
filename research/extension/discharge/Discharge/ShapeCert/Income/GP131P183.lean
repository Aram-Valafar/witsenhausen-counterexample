import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P183

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000075bfb75bea75bcf75baa75b7a75b4075afb75aad75a56759f57598b7591,
        0xa7589f7581d75793757037566b755ce7552a75481753d37532075269751ad750,
        0xed7502b74f6574e9c74dd174d0374c3474b6374a90749bc748e6748107473a74,
        0x6627458a744b2743da743017422a741527407a73fa373ecc73df673d2173c4c7,
        0x3b7873aa5739d373901738317376273693735c6734fa73430733667329e731d6,
        0x731107304b72f8872ec572e0472d4472c8572bc872b0c72a5172997728df7282,
        0x872772726bd7260a72558724a7723f7723497229b721ef721447209b71ff271f,
        0x4b71ea471dff71d5b71cb971c1771b7671ad771a387199b718ff71863717c971,
        0x73071698716017156b714d671442713ae7131c7128b711fb7116b710dd710507,
        0x0fc370f3770ead70e2370d9a70d1270c8a70c0470b7e70af970a75709f270970,
        0x708ee7086e707ee7076e706f070672705f570579704fd70483704097038f7031,
        0x77029f70228701b17013b700c6700516ffdd6ff6a6fef86fe866fe146fda46fd,
        0x346fcc46fc556fbe76fb796fb0c6faa06fa346f9c86f95e6f8f36f88a6f8216f,
        0x7b86f7506f6e96f6826f61b6f5b56f5506f4eb6f4876f4236f3bf6f35d6f2fa6,
        0xf2986f2376f1d66f1756f1156f0b66f0576eff86ef9a6ef3c6eedf6ee826ee26,
        0x6edca6ed6f6ed136ecb96ec5f6ec056ebab6eb526eafa6eaa16ea4a6e9f26e99,
        0xb6e9456e8ee6e8996e8436e7ee6e7996e7456e6f16e69d6e64a6e5f76e5a56e5,
        0x536e5016e4af6e45e6e40e6e3bd6e36d6e31d6e2ce6e27f6e2306e1e26e1946e,
        0x1466e0f86e0ab6e05e6e0126dfc66df7a6df2e6dee36de986de4d6de036ddb96,
        0xdd6f6dd266dcdc6dc946dc4b6dc036dbbb6db736db2b6dae46da9d6da566da10,
        0x6d9ca6d9846d93e6d8f96d8b46d86f6d82b6d7e66d7a26d75e6d71b6d6d86d69,
        0x56d6526d60f6d5cd6d58b6d5496d5086d4c66d4856d4446d4046d3c36d3836d3,
        0x436d3046d2c46d2856d2466d2076d1c86d18a6d14c6d10e6d0d06d0936d0556d,
        0x0186cfdc6cf9f6cf636cf266ceea6ceae6ce736ce376cdfc6cdc16cd876cd4c6,
        0xcd116ccd76cc9d6cc636cc2a6cbf06cbb76cb7e6cb456cb0d6cad46ca9c6ca64,
        0x6ca2c6c9f46c9bd6c9856c94e6c9176c8e06c8aa6c8736c83d6c8076c7d16c79,
        0xb6c7656c7306c6fb6c6c56c6916c65c6c6276c5f36c5bf6c58a6c5576c5236c4,
        0xef6c4bc6c4886c4556c4226c3f06c3bd6c38a6c3586c3266c2f46c2c26c2906c,
        0x25f6c22d6c1fc6c1cb6c19a6c1696c1396c1086c0d86c0a86c0786c0486c0186,
        0xbfe86bfb96bf896bf5a6bf2b6befc6becd6be9f6be706be426be146bde66bdb8,
        0x6bd8a6bd5c6bd2f6bd016bcd46bca76bc7a6bc4d6bc206bbf36bbc76bb9b6bb6,
        0xe6bb426bb166baeb6babf6ba936ba686ba3c6ba116b9e66b9bb6b9906b9666b9,
        0x3b6b9116b8e66b8bc6b8926b8686b83e6b8146b7eb6b7c16b7986b76e6b7456b,
        0x71c6b6f36b6cb6b6a26b6796b6516b6296b6006b5d86b5b06b5886b5606b5396,
        0xb5116b4ea6b4c26b49b6b4746b44d6b4266b3ff6b3d96b3b26b38c6b3656b33f,
        0x6b3196b2f36b2cd6b2a76b2816b25c6b2366b2116b1eb6b1c66b1a16b17c6b15,
        0x76b1326b10e6b0e96b0c56b0a06b07c6b0586b0346b0106afec6afc86afa46af,
        0x816af5d6af3a6af166aef36aed06aead6ae8a6ae676ae446ae226adff6addd6a,
        0xdba6ad986ad766ad546ad326ad106acee6accc6acab6ac896ac686ac466ac256,
        0xac046abe36abc26aba16ab806ab606ab3f6ab1e6aafe6aadd6aabd6aa9d6aa7d,
        0x6aa5d6aa3d6aa1d6a9fd6a9de6a9be6a99f6a97f6a9606a9406a9216a9026a8e,
        0x36a8c46a8a56a8876a8686a8496a82b6a80d6a7ee6a7d06a7b26a7946a7766a7,
        0x586a73a6a71c6a6fe6a6e16a6c36a6a66a6886a66b6a64e6a6316a6146a5f76a,
        0x5da6a5bd6a5a06a5846a5676a54b6a52e6a5126a4f56a4d96a4bd6a4a16a4856,
        0xa4696a44d6a4326a4166a3fa6a3df6a3c36a3a86a38d6a3726a3566a33b6a320,
        0x6a3056a2eb6a2d06a2b56a29a6a2806a2656a24b6a2316a2166a1fc6a1e26a1c,
        0x86a1ae6a1946a17a6a1616a1476a12d6a1146a0fa6a0e16a0c86a0ae6a0956a0,
        0x7c6a0636a04a6a0316a01869fff69fe769fce69fb569f9d69f8469f6c69f5469,
        0xf3c69f2369f0b69ef369edb69ec369eac69e9469e7c69e6569e4d69e3669e1e6,
        0x9e0769def69dd869dc169daa69d9369d7c69d6569d4e69d3869d2169d0a69cf4,
        0x69cdd69cc769cb069c9a69c8469c6e69c5869c4169c2c69c1669c0069bea69bd,
        0x469bbf69ba969b9369b7e69b6969b5369b3e69b2969b1469afe69ae969ad569a,
        0xc069aab69a9669a8169a6d69a5869a4469a2f69a1b69a06699f2699de699ca69,
        0x9b6699a26998e6997a69966699526993e6992b6991769903698f0698dd698c96,
        0x98b6698a36988f6987c698696985669843698306981e6980b697f8697e5697d3,
        0x697c0697ae6979c69789697776976569752697406972e6971c6970a696f9696e,
        0x7696d5696c3696b2696a06968f6967d6966c6965a69649696386962769616696,
        0x04695f3695e3695d2695c1695b06959f6958f6957e6956e6955d6954d6953c69,
        0x52c6951c6950c694fb694eb694db694cb694bb694ac6949c6948c6947c6946d6,
        0x945d6944e6943e6942f694206941069401693f2693e3693d4693c5693b6693a7,
        0x69398693896937b6936c6935d6934f6934069332693236931569307692f9692e,
        0xb692dc692ce692c0692b2692a569297692896927b6926e692606925269245692,
        0x386922a6921d6921069202691f5691e8691db691ce691c1691b4691a86919b69,
        0x18e6918169175691686915c6914f69143691376912a6911e6911269106690fa6,
        0x90ee690e2690d6690ca690bf690b3690a76909c6909069084690796906e69062,
        0x690576904c69041690366902b69020690156900a68fff68ff468fe968fdf68fd,
        0x468fca68fbf68fb568faa68fa068f9668f8b68f8168f7768f6d68f6368f5968f,
        0x4f68f4568f3c68f3268f2868f1f68f1568f0c68f0268ef968eef68ee668edd68,
        0xed468ecb68ec268eb968eb068ea768e9e68e9568e8c68e8468e7b68e7368e6a6,
        0x8e6268e5968e5168e4968e4068e3868e3068e2868e2068e1868e1068e0968e01,
        0x68df968df168dea68de268ddb68dd368dcc68dc568dbd68db668daf68da868da,
        0x168d9a68d9368d8c68d8568d7f68d7868d7168d6b68d6468d5e68d5768d5168d,
        0x4b68d4468d3e68d3868d3268d2c68d2668d2068d1a68d1468d0f68d0968d0368,
        0xcfe68cf868cf368cee68ce868ce368cde68cd968cd468ccf68cca68cc568cc06,
        0x8cbb68cb668cb268cad68ca868ca468c9f68c9b68c9768c9268c8e68c8a68c86,
        0x68c8268c7e68c7a68c7668c7368c6f68c6b68c6868c6468c6068c5d68c5a68c5,
        0x668c5368c5068c4d68c4a68c4768c4468c4168c3e68c3b68c3968c3668c3368c,
        0x3168c2e68c2c68c2a68c2868c2568c2368c2168c1f68c1d68c1b68c1968c1868,
        0xc1668c1468c1368c1168c1068c0e68c0d68c0c68c0b68c0968c0868c0768c066,
        0x8c0668c0568c0468c0368c0368c0268c0268c0168c0168c0168c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x75bfd75bf275bdd75bbd75b9275b5d75b1d75ad475a8275a26759c075952758d,
        0xc7585e757d87574b756b67561c7557c754d57542975379752c47520a7514d750,
        0x8c74fc774f0074e3674d6974c9b74bcb74af974a25749517487b747a4746cd74,
        0x5f67451e744457436d74295741bd740e57400e73f3773e6073d8b73cb573be17,
        0x3b0e73a3b7396973899737c9736fa7362c7356073495733ca733017323973173,
        0x730ad72fe972f2672e6472da472ce472c2672b6972aae729f47293b72883727c,
        0xc7271772663725b0724ff7244f723a0722f27224572199720ef7204671f9e71e,
        0xf771e5271dad71d0a71c6771bc671b2671a87719e97194c718b1718167177c71,
        0x6e47164c715b6715207148b713f871365712d371243711b37112471096710097,
        0x0f7d70ef270e6770dde70d5570cce70c4770bc170b3c70ab770a34709b17092f,
        0x708ae7082d707ae7072f706b170633705b77053b704c070446703cc70353702d,
        0xb70263701ec70176701007008b700176ffa46ff316febf6fe4d6fddc6fd6b6fc,
        0xfc6fc8c6fc1e6fbb06fb436fad66fa6a6f9fe6f9936f9286f8be6f8556f7ec6f,
        0x7846f71c6f6b56f64e6f5e86f5826f51d6f4b96f4556f3f16f38e6f32b6f2c96,
        0xf2676f2066f1a66f1456f0e66f0866f0276efc96ef6b6ef0e6eeb16ee546edf8,
        0x6ed9c6ed416ece66ec8c6ec326ebd86eb7f6eb266eace6ea766ea1e6e9c76e97,
        0x06e91a6e8c36e86e6e8196e7c46e76f6e71b6e6c76e6746e6216e5ce6e57c6e5,
        0x2a6e4d86e4876e4366e3e56e3956e3456e2f66e2a66e2576e2096e1bb6e16d6e,
        0x11f6e0d26e0856e0386dfec6dfa06df546df096debd6de736de286ddde6dd946,
        0xdd4a6dd016dcb86dc6f6dc276dbde6db976db4f6db086dac06da7a6da336d9ed,
        0x6d9a76d9616d91c6d8d66d8926d84d6d8086d7c46d7806d73d6d6f96d6b66d67,
        0x36d6316d5ee6d5ac6d56a6d5286d4e76d4a66d4656d4246d3e36d3a36d3636d3,
        0x236d2e46d2a46d2656d2266d1e86d1a96d16b6d12d6d0ef6d0b16d0746d0376c,
        0xffa6cfbd6cf816cf446cf086cecc6ce916ce556ce1a6cddf6cda46cd696cd2f6,
        0xccf46ccba6cc806cc476cc0d6cbd46cb9b6cb626cb296caf06cab86ca806ca48,
        0x6ca106c9d86c9a16c96a6c9326c8fc6c8c56c88e6c8586c8226c7ec6c7b66c78,
        0x06c74b6c7156c6e06c6ab6c6766c6416c60d6c5d96c5a46c5706c53d6c5096c4,
        0xd56c4a26c46f6c43c6c4096c3d66c3a46c3716c33f6c30d6c2db6c2a96c2786c,
        0x2466c2156c1e46c1b36c1826c1516c1206c0f06c0c06c0906c0606c0306c0006,
        0xbfd06bfa16bf726bf436bf146bee56beb66be876be596be2b6bdfd6bdcf6bda1,
        0x6bd736bd456bd186bceb6bcbd6bc906bc636bc366bc0a6bbdd6bbb16bb856bb5,
        0x86bb2c6bb006bad56baa96ba7d6ba526ba276b9fc6b9d16b9a66b97b6b9506b9,
        0x266b8fb6b8d16b8a76b87d6b8536b8296b7ff6b7d66b7ac6b7836b75a6b7316b,
        0x7086b6df6b6b66b68e6b6656b63d6b6146b5ec6b5c46b59c6b5746b54d6b5256,
        0xb4fd6b4d66b4af6b4886b4616b43a6b4136b3ec6b3c56b39f6b3786b3526b32c,
        0x6b3066b2e06b2ba6b2946b26f6b2496b2236b1fe6b1d96b1b46b18f6b16a6b14,
        0x56b1206b0fb6b0d76b0b26b08e6b06a6b0466b0226affe6afda6afb66af926af,
        0x6f6af4b6af286af056aee26aebe6ae9c6ae796ae566ae336ae116adee6adcc6a,
        0xda96ad876ad656ad436ad216acff6acdd6acbc6ac9a6ac796ac576ac366ac156,
        0xabf36abd26abb26ab916ab706ab4f6ab2f6ab0e6aaee6aacd6aaad6aa8d6aa6d,
        0x6aa4d6aa2d6aa0d6a9ed6a9ce6a9ae6a98f6a96f6a9506a9316a9126a8f36a8d,
        0x46a8b56a8966a8776a8596a83a6a81c6a7fd6a7df6a7c16a7a36a7856a7676a7,
        0x496a72b6a70d6a6f06a6d26a6b46a6976a67a6a65c6a63f6a6226a6056a5e86a,
        0x5cb6a5af6a5926a5756a5596a53c6a5206a5046a4e76a4cb6a4af6a4936a4776,
        0xa45b6a4406a4246a4086a3ed6a3d16a3b66a39a6a37f6a3646a3496a32e6a313,
        0x6a2f86a2dd6a2c26a2a86a28d6a2736a2586a23e6a2246a2096a1ef6a1d56a1b,
        0xb6a1a16a1876a16d6a1546a13a6a1206a1076a0ee6a0d46a0bb6a0a26a0886a0,
        0x6f6a0566a03d6a0256a00c69ff369fda69fc269fa969f9169f7869f6069f4869,
        0xf2f69f1769eff69ee769ecf69eb869ea069e8869e7069e5969e4169e2a69e126,
        0x9dfb69de469dcd69db669d9e69d8769d7169d5a69d4369d2c69d1669cff69ce8,
        0x69cd269cbc69ca569c8f69c7969c6369c4d69c3769c2169c0b69bf569bdf69bc,
        0x969bb469b9e69b8969b7369b5e69b4969b3369b1e69b0969af469adf69aca69a,
        0xb569aa069a8c69a7769a6269a4e69a3969a2569a10699fc699e8699d4699c069,
        0x9ac6999869984699706995c6994869934699216990d698fa698e6698d3698c06,
        0x98ac698996988669873698606984d6983a698276981469801697ef697dc697ca,
        0x697b7697a569792697806976e6975c6974969737697256971369701696f0696d,
        0xe696cc696ba696a96969769686696746966369652696406962f6961e6960d695,
        0xfc695eb695da695c9695b8695a86959769586695766956569555695446953469,
        0x5246951469503694f3694e3694d3694c3694b4694a4694946948469475694656,
        0x94556944669437694276941869409693f9693ea693db693cc693bd693ae6939f,
        0x693916938269373693656935669348693396932b6931c6930e69300692f2692e,
        0x3692d5692c7692b9692ac6929e69290692826927469267692596924c6923e692,
        0x31692246921669209691fc691ef691e2691d5691c8691bb691ae691a16919469,
        0x1886917b6916f6916269156691496913d6913169124691186910c69100690f46,
        0x90e8690dc690d0690c4690b9690ad690a1690966908a6907f69073690686905d,
        0x69051690466903b69030690256901a6900f6900468ffa68fef68fe468fd968fc,
        0xf68fc468fba68faf68fa568f9b68f9168f8668f7c68f7268f6868f5e68f5468f,
        0x4a68f4168f3768f2d68f2468f1a68f1068f0768efe68ef468eeb68ee268ed868,
        0xecf68ec668ebd68eb468eab68ea268e9a68e9168e8868e8068e7768e6e68e666,
        0x8e5e68e5568e4d68e4568e3c68e3468e2c68e2468e1c68e1468e0c68e0568dfd,
        0x68df568dee68de668dde68dd768dd068dc868dc168dba68db368dab68da468d9,
        0xd68d9668d9068d8968d8268d7b68d7468d6e68d6768d6168d5a68d5468d4e68d,
        0x4768d4168d3b68d3568d2f68d2968d2368d1d68d1768d1268d0c68d0668d0168,
        0xcfb68cf668cf068ceb68ce668ce068cdb68cd668cd168ccc68cc768cc268cbd6,
        0x8cb968cb468caf68cab68ca668ca268c9d68c9968c9568c9068c8c68c8868c84,
        0x68c8068c7c68c7868c7468c7168c6d68c6968c6668c6268c5f68c5b68c5868c5,
        0x568c5268c4e68c4b68c4868c4568c4268c4068c3d68c3a68c3768c3568c3268c,
        0x3068c2d68c2b68c2968c2668c2468c2268c2068c1e68c1c68c1a68c1968c1768,
        0xc1568c1368c1268c1068c0f68c0e68c0c68c0b68c0a68c0968c0868c0768c066,
        0x8c0568c0468c0468c0368c0268c0268c0168c0168c0168c0068c0068c0068c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 131 183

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
        checkHeight grid (reachTick 131 183) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 131 183 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 131 183 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 131 183 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 131 183 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 131 183 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 131 183 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 183 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 183 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 131 183 :=
    (Slice.join 134591
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 131 183 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 183 133632 134591 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 183 134592 134655 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 131 183 :=
    (Slice.join 134591
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP131P183
