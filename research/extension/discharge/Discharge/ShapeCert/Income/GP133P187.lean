import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bf976be376bbf76b8d76b4e76b0176aa776a41769ce76950768c67683,
        0x276795766ed7663d76585764c5763fe763317625e76185760a975fc775ee175d,
        0xf975d0d75c1f75b2e75a3b75947758527575c756657556e754767537e7528775,
        0x18f7509974fa374ead74db974cc574bd374ae1749f17490274815747297463e7,
        0x45547446d74387742a2741bf740de73ffe73f2073e4473d6973c9073bb973ae3,
        0x73a0f7393d7386c7379e736d0736047353a73472733ab732e67322273160730a,
        0x072fe172f2372e6772dad72cf472c3d72b8772ad272a1f7296d728bc7280e727,
        0x60726b4726097255f724b77240f7236a722c57222272180720df7203f71fa171,
        0xf0371e6771dcc71d3271c9971c0171b6b71ad571a40719ad7191a71889717f97,
        0x1769716db7164d715c171535714aa71421713987131071289712037117e710f9,
        0x7107670ff370f7170ef070e7070df070d7270cf470c7770bfb70b7f70b0470a8,
        0xa70a117099970921708aa70833707bd70748706d470660705ed7057b70509704,
        0x9870428703b870349702db7026d702007019370127700bb700516ffe66ff7c6f,
        0xf136feab6fe436fddb6fd746fd0e6fca86fc436fbde6fb7a6fb166fab36fa506,
        0xf9ee6f98c6f92b6f8ca6f8696f80a6f7aa6f74b6f6ed6f68f6f6326f5d56f578,
        0x6f51c6f4c06f4656f40a6f3b06f3566f2fc6f2a36f24b6f1f26f19b6f1436f0e,
        0xc6f0956f03f6efe96ef946ef3f6eeea6ee966ee426edee6ed9b6ed486ecf66ec,
        0xa36ec526ec006ebaf6eb5f6eb0e6eabe6ea6f6ea1f6e9d06e9826e9336e8e56e,
        0x8986e84b6e7fe6e7b16e7646e7186e6cd6e6816e6366e5eb6e5a16e5576e50d6,
        0xe4c36e47a6e4316e3e86e3a06e3586e3106e2c86e2816e23a6e1f36e1ad6e167,
        0x6e1216e0db6e0966e0516e00c6dfc76df836df3f6defb6deb86de746de316dde,
        0xf6ddac6dd6a6dd286dce66dca46dc636dc226dbe16dba16db606db206dae06da,
        0xa16da616da226d9e36d9a56d9666d9286d8ea6d8ac6d86e6d8316d7f46d7b76d,
        0x77a6d73e6d7016d6c56d6896d64e6d6126d5d76d59c6d5616d5266d4ec6d4b16,
        0xd4776d43d6d4046d3ca6d3916d3586d31f6d2e66d2ae6d2756d23d6d2056d1ce,
        0x6d1966d15f6d1276d0f06d0ba6d0836d04c6d0166cfe06cfaa6cf746cf3f6cf0,
        0x96ced46ce9f6ce6a6ce356ce016cdcc6cd986cd646cd306ccfc6ccc96cc956cc,
        0x626cc2f6cbfc6cbc96cb976cb646cb326cb006cace6ca9c6ca6a6ca396ca076c,
        0x9d66c9a56c9746c9446c9136c8e36c8b26c8826c8526c8226c7f36c7c36c7946,
        0xc7646c7356c7066c6d76c6a96c67a6c64c6c61d6c5ef6c5c16c5936c5666c538,
        0x6c50b6c4dd6c4b06c4836c4566c4296c3fd6c3d06c3a46c3776c34b6c31f6c2f,
        0x36c2c86c29c6c2716c2456c21a6c1ef6c1c46c1996c16e6c1446c1196c0ef6c0,
        0xc56c09a6c0706c0476c01d6bff36bfca6bfa06bf776bf4e6bf256befc6bed36b,
        0xeaa6be826be596be316be096bde16bdb96bd916bd696bd416bd1a6bcf26bccb6,
        0xbca46bc7d6bc566bc2f6bc086bbe16bbbb6bb946bb6e6bb486bb226bafc6bad6,
        0x6bab06ba8a6ba656ba3f6ba1a6b9f46b9cf6b9aa6b9856b9606b93b6b9176b8f,
        0x26b8ce6b8a96b8856b8616b83d6b8196b7f56b7d16b7ae6b78a6b7676b7436b7,
        0x206b6fd6b6da6b6b76b6946b6716b64e6b62c6b6096b5e76b5c46b5a26b5806b,
        0x55e6b53c6b51a6b4f86b4d76b4b56b4946b4726b4516b4306b40f6b3ee6b3cd6,
        0xb3ac6b38b6b36a6b34a6b3296b3096b2e86b2c86b2a86b2886b2686b2486b228,
        0x6b2096b1e96b1c96b1aa6b18b6b16b6b14c6b12d6b10e6b0ef6b0d06b0b16b09,
        0x36b0746b0556b0376b0196affa6afdc6afbe6afa06af826af646af466af296af,
        0x0b6aeed6aed06aeb36ae956ae786ae5b6ae3e6ae216ae046ade76adca6adae6a,
        0xd916ad746ad586ad3c6ad1f6ad036ace76accb6acaf6ac936ac776ac5b6ac406,
        0xac246ac096abed6abd26abb66ab9b6ab806ab656ab4a6ab2f6ab146aaf96aadf,
        0x6aac46aaa96aa8f6aa746aa5a6aa406aa266aa0b6a9f16a9d76a9bd6a9a46a98,
        0xa6a9706a9566a93d6a9236a90a6a8f16a8d76a8be6a8a56a88c6a8736a85a6a8,
        0x416a8286a8106a7f76a7de6a7c66a7ad6a7956a77d6a7646a74c6a7346a71c6a,
        0x7046a6ec6a6d46a6bd6a6a56a68d6a6766a65e6a6476a62f6a6186a6016a5ea6,
        0xa5d36a5bc6a5a56a58e6a5776a5606a5496a5336a51c6a5066a4ef6a4d96a4c2,
        0x6a4ac6a4966a4806a46a6a4546a43e6a4286a4126a3fc6a3e76a3d16a3bc6a3a,
        0x66a3916a37b6a3666a3516a33c6a3276a3116a2fc6a2e86a2d36a2be6a2a96a2,
        0x956a2806a26b6a2576a2426a22e6a21a6a2066a1f16a1dd6a1c96a1b56a1a16a,
        0x18d6a17a6a1666a1526a13e6a12b6a1176a1046a0f16a0dd6a0ca6a0b76a0a46,
        0xa0906a07d6a06a6a0586a0456a0326a01f6a00d69ffa69fe769fd569fc269fb0,
        0x69f9e69f8b69f7969f6769f5569f4369f3169f1f69f0d69efc69eea69ed869ec,
        0x769eb569ea369e9269e8169e6f69e5e69e4d69e3c69e2b69e1a69e0969df869d,
        0xe769dd669dc569db569da469d9369d8369d7269d6269d5269d4169d3169d2169,
        0xd1169d0169cf169ce169cd169cc169cb169ca169c9269c8269c7369c6369c546,
        0x9c4469c3569c2669c1769c0769bf869be969bda69bcb69bbc69bae69b9f69b90,
        0x69b8169b7369b6469b5669b4769b3969b2b69b1c69b0e69b0069af269ae469ad,
        0x669ac869aba69aac69a9e69a9169a8369a7569a6869a5a69a4d69a4069a3269a,
        0x2569a1869a0b699fd699f0699e3699d6699ca699bd699b0699a3699976998a69,
        0x97d6997169964699586994c6993f69933699276991b6990f69903698f7698eb6,
        0x98df698d3698c8698bc698b0698a5698996988e69882698776986c6986069855,
        0x6984a6983f69834698296981e6981369808697fe697f3697e8697de697d3697c,
        0x9697be697b4697a96979f697956978b69781697776976d69763697596974f697,
        0x456973c69732697286971f697156970c69702696f9696f0696e7696dd696d469,
        0x6cb696c2696b9696b0696a86969f696966968d696856967c696746966b696636,
        0x965a696526964a696426963a696326962a696226961a696126960a69602695fb,
        0x695f3695eb695e4695dd695d5695ce695c6695bf695b8695b1695aa695a36959,
        0xc695956958e69587695816957a695736956d695666956069559695536954d695,
        0x47695406953a695346952e69528695226951d69517695116950b695066950069,
        0x4fb694f5694f0694eb694e5694e0694db694d6694d1694cc694c7694c2694be6,
        0x94b9694b4694af694ab694a6694a26949e6949969495694916948d6948969484,
        0x694806947d6947969475694716946d6946a69466694636945f6945c694596945,
        0x5694526944f6944c694496944669443694406943d6943b694386943569433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941269411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfc76bee76bd176ba676b6d76b2776ad476a7476a077698f7690a7687c767e,
        0x37674076694765e0765247646176397762c7761f1761167603775f5475e6c75d,
        0x8275c9575ba675ab4759c1758cc757d6756e0755e9754f1753f9753027520a75,
        0x1137501d74f2774e3274d3e74c4b74b5974a68749797488b7479e746b2745c87,
        0x44e0743f974314742307414e7406d73f8f73eb173dd673cfc73c2473b4e73a79,
        0x739a6738d473804737367366a7359f734d67340e7334873284731c1731007304,
        0x072f8272ec572e0a72d5072c9872be172b2c72a78729c57291472865727b6727,
        0x097265e725b37250a72463723bc7231772273721d07212f7208f71fef71f5171,
        0xeb571e1971d7f71ce571c4d71bb671b2071a8a719f671963718d171840717b17,
        0x172271694716077157b714ef71465713dc71354712cc71246711c07113b710b7,
        0x7103470fb270f3070eb070e3070db170d3370cb570c3970bbd70b4270ac770a4,
        0xe709d57095c708e57086e707f8707837070e7069a70627705b470542704d1704,
        0x60703f07038170312702a470236701c97015d700f1700867001b6ffb16ff486f,
        0xedf6fe776fe0f6fda86fd416fcdb6fc756fc106fbac6fb486fae46fa816fa1f6,
        0xf9bd6f95b6f8fa6f89a6f8396f7da6f77b6f71c6f6be6f6606f6036f5a66f54a,
        0x6f4ee6f4936f4386f3dd6f3836f3296f2d06f2776f21e6f1c66f16f6f1176f0c,
        0x16f06a6f0146efbe6ef696ef146eec06ee6c6ee186edc46ed716ed1f6eccc6ec,
        0x7b6ec296ebd86eb876eb366eae66ea966ea476e9f86e9a96e95b6e90c6e8bf6e,
        0x8716e8246e7d76e78b6e73e6e6f36e6a76e65c6e6116e5c66e57c6e5326e4e86,
        0xe49f6e4556e40d6e3c46e37c6e3346e2ec6e2a56e25d6e2176e1d06e18a6e144,
        0x6e0fe6e0b86e0736e02e6dfea6dfa56df616df1d6ded96de966de536de106ddc,
        0xd6dd8b6dd496dd076dcc56dc846dc436dc026dbc16db816db406db006dac16da,
        0x816da426da036d9c46d9856d9476d9096d8cb6d88d6d8506d8126d7d56d7986d,
        0x75c6d71f6d6e36d6a76d66b6d6306d5f46d5b96d57e6d5436d5096d4ce6d4946,
        0xd45a6d4216d3e76d3ae6d3746d33b6d3036d2ca6d2926d2596d2216d1e96d1b2,
        0x6d17a6d1436d10c6d0d56d09e6d0686d0316cffb6cfc56cf8f6cf596cf246cee,
        0xf6ceb96ce846ce506ce1b6cde66cdb26cd7e6cd4a6cd166cce26ccaf6cc7c6cc,
        0x486cc156cbe36cbb06cb7d6cb4b6cb196cae76cab56ca836ca526ca206c9ef6c,
        0x9be6c98d6c95c6c92b6c8fb6c8ca6c89a6c86a6c83a6c80a6c7db6c7ab6c77c6,
        0xc74d6c71e6c6ef6c6c06c6916c6636c6346c6066c5d86c5aa6c57c6c54f6c521,
        0x6c4f46c4c76c4996c46c6c4406c4136c3e66c3ba6c38e6c3616c3356c3096c2d,
        0xe6c2b26c2866c25b6c2306c2046c1d96c1ae6c1846c1596c12e6c1046c0da6c0,
        0xaf6c0856c05b6c0326c0086bfde6bfb56bf8c6bf626bf396bf106bee76bebf6b,
        0xe966be6e6be456be1d6bdf56bdcd6bda56bd7d6bd556bd2e6bd066bcdf6bcb76,
        0xbc906bc696bc426bc1b6bbf56bbce6bba86bb816bb5b6bb356bb0f6bae96bac3,
        0x6ba9d6ba776ba526ba2c6ba076b9e26b9bd6b9986b9736b94e6b9296b9056b8e,
        0x06b8bc6b8976b8736b84f6b82b6b8076b7e36b7bf6b79c6b7786b7556b7326b7,
        0x0e6b6eb6b6c86b6a56b6826b6606b63d6b61a6b5f86b5d66b5b36b5916b56f6b,
        0x54d6b52b6b5096b4e86b4c66b4a46b4836b4626b4406b41f6b3fe6b3dd6b3bc6,
        0xb39b6b37b6b35a6b3396b3196b2f96b2d86b2b86b2986b2786b2586b2386b218,
        0x6b1f96b1d96b1ba6b19a6b17b6b15c6b13c6b11d6b0fe6b0e06b0c16b0a26b08,
        0x36b0656b0466b0286b0096afeb6afcd6afaf6af916af736af556af376af1a6ae,
        0xfc6aedf6aec16aea46ae876ae696ae4c6ae2f6ae126adf56add96adbc6ad9f6a,
        0xd836ad666ad4a6ad2d6ad116acf56acd96acbd6aca16ac856ac696ac4d6ac326,
        0xac166abfb6abdf6abc46aba96ab8e6ab726ab576ab3c6ab216ab076aaec6aad1,
        0x6aab76aa9c6aa826aa676aa4d6aa336aa186a9fe6a9e46a9ca6a9b16a9976a97,
        0xd6a9636a94a6a9306a9176a8fd6a8e46a8cb6a8b26a8986a87f6a8666a84e6a8,
        0x356a81c6a8036a7eb6a7d26a7ba6a7a16a7896a7716a7586a7406a7286a7106a,
        0x6f86a6e06a6c96a6b16a6996a6826a66a6a6526a63b6a6246a60c6a5f56a5de6,
        0xa5c76a5b06a5996a5826a56b6a5556a53e6a5276a5116a4fa6a4e46a4ce6a4b7,
        0x6a4a16a48b6a4756a45f6a4496a4336a41d6a4076a3f26a3dc6a3c66a3b16a39,
        0xb6a3866a3716a35b6a3466a3316a31c6a3076a2f26a2dd6a2c86a2b46a29f6a2,
        0x8a6a2766a2616a24d6a2386a2246a2106a1fb6a1e76a1d36a1bf6a1ab6a1976a,
        0x1836a1706a15c6a1486a1356a1216a10e6a0fa6a0e76a0d46a0c06a0ad6a09a6,
        0xa0876a0746a0616a04e6a03b6a0296a0166a00369ff169fde69fcc69fb969fa7,
        0x69f9569f8269f7069f5e69f4c69f3a69f2869f1669f0469ef369ee169ecf69eb,
        0xe69eac69e9b69e8969e7869e6769e5569e4469e3369e2269e1169e0069def69d,
        0xde69dce69dbd69dac69d9c69d8b69d7b69d6a69d5a69d4969d3969d2969d1969,
        0xd0969cf969ce969cd969cc969cb969ca969c9a69c8a69c7a69c6b69c5b69c4c6,
        0x9c3d69c2d69c1e69c0f69c0069bf169be269bd369bc469bb569ba669b9769b89,
        0x69b7a69b6c69b5d69b4f69b4069b3269b2369b1569b0769af969aeb69add69ac,
        0xf69ac169ab369aa569a9869a8a69a7c69a6f69a6169a5469a4669a3969a2c69a,
        0x1e69a1169a04699f7699ea699dd699d0699c3699b6699aa6999d699906998469,
        0x9776996b6995e6995269946699396992d699216991569909698fd698f1698e56,
        0x98d9698cd698c2698b6698aa6989f69893698886987d69871698666985b69850,
        0x69844698396982e69823698196980e69803697f8697ee697e3697d8697ce697c,
        0x3697b9697af697a46979a69790697866977c69772697686975e697546974a697,
        0x40697376972d697246971a6971169707696fe696f4696eb696e2696d9696d069,
        0x6c7696be696b5696ac696a36969a696926968969680696786966f696676965f6,
        0x96566964e696466963e696366962e696266961e696166960e69606695ff695f7,
        0x695ef695e8695e0695d9695d1695ca695c3695bc695b4695ad695a66959f6959,
        0x8695926958b695846957d69577695706956a695636955d69556695506954a695,
        0x446953d69537695316952b69525695206951a695146950e6950969503694fe69,
        0x4f8694f3694ed694e8694e3694de694d9694d4694cf694ca694c5694c0694bb6,
        0x94b6694b2694ad694a9694a4694a06949b69497694936948f6948b6948669482,
        0x6947f6947b69477694736946f6946c6946869465694616945e6945a694576945,
        0x4694516944d6944a6944769444694426943f6943c69439694376943469432694,
        0x2f6942d6942a69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 187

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
        checkHeight grid (reachTick 133 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 187 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 187 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 187 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 187 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 187 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 187 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P187
