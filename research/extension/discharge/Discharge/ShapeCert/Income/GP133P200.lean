import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079fdd79f7679ecc79de579cc579b76799f67985579694794b8792c8790c,
        0xc78ec478cb478a9f7888b7867678466782587804f77e4d77c5277a5e77871776,
        0x8c774af772da7710e76f4876d8c76bd776a2b76885766e976552763c37623c76,
        0x0ba75f4175dcd75c5f75af8759987583c756e6755967544c75307751c77508b7,
        0x4f5474e2374cf674bcd74aa9749887486c74754746407452f744237431974214,
        0x741127401373f1773e1f73d2973c3773b4873a5b739727388b737a7736c5735e,
        0x67350a734307335873283731b0730df7301172f4572e7b72db372ced72c2972b,
        0x6772aa7729e87292c72871727b9727027264c72599724e77243672388722db72,
        0x22f72185720dc7203571f8f71eeb71e4871da671d0671c6771bca71b2d71a927,
        0x19f971960718c9718327179d7170971677715e571554714c571437713a97131d,
        0x71292712077117e710f67106e70fe870f6370ede70e5a70dd870d5670cd570c5,
        0x570bd670b5770ada70a5d709e170966708ec70872707f9707817070a70693706,
        0x1e705a970534704c17044e703db7036a702f97028970219701aa7013c700cf70,
        0x0626fff56ff8a6ff1f6feb46fe4a6fde16fd786fd106fca86fc416fbdb6fb756,
        0xfb106faab6fa476f9e36f9806f91d6f8bb6f8596f7f86f7986f7376f6d86f679,
        0x6f61a6f5bc6f55e6f5016f4a46f4486f3ec6f3916f3366f2db6f2816f2276f1c,
        0xe6f1756f11d6f0c56f06e6f0166efc06ef6a6ef146eebe6ee696ee146edc06ed,
        0x6c6ed196ecc56ec736ec206ebce6eb7d6eb2b6eada6ea8a6ea3a6e9ea6e99a6e,
        0x94b6e8fc6e8ae6e85f6e8126e7c46e7776e72a6e6de6e6926e6466e5fa6e5af6,
        0xe5646e5196e4cf6e4856e43b6e3f26e3a96e3606e3186e2cf6e2886e2406e1f9,
        0x6e1b26e16b6e1246e0de6e0986e0536e00d6dfc86df836df3f6defa6deb66de7,
        0x36de2f6ddec6dda96dd666dd246dce16dc9f6dc5e6dc1c6dbdb6db9a6db596db,
        0x196dad86da986da596da196d9da6d99b6d95c6d91d6d8df6d8a06d8626d8256d,
        0x7e76d7aa6d76d6d7306d6f36d6b76d67b6d63f6d6036d5c76d58c6d5516d5166,
        0xd4db6d4a06d4666d42c6d3f26d3b86d37f6d3456d30c6d2d36d29a6d2626d22a,
        0x6d1f16d1b96d1826d14a6d1126d0db6d0a46d06d6d0376d0006cfca6cf946cf5,
        0xe6cf286cef26cebd6ce876ce526ce1d6cde96cdb46cd806cd4b6cd176cce36cc,
        0xb06cc7c6cc496cc156cbe26cbaf6cb7d6cb4a6cb176cae56cab36ca816ca4f6c,
        0xa1e6c9ec6c9bb6c98a6c9596c9286c8f76c8c66c8966c8666c8366c8066c7d66,
        0xc7a66c7776c7476c7186c6e96c6ba6c68b6c65c6c62e6c6006c5d16c5a36c575,
        0x6c5476c51a6c4ec6c4bf6c4916c4646c4376c40a6c3de6c3b16c3856c3586c32,
        0xc6c3006c2d46c2a86c27c6c2516c2256c1fa6c1cf6c1a46c1796c14e6c1246c0,
        0xf96c0cf6c0a46c07a6c0506c0266bffc6bfd36bfa96bf806bf566bf2d6bf046b,
        0xedb6beb26be896be616be386be106bde86bdbf6bd976bd6f6bd486bd206bcf86,
        0xbcd16bca96bc826bc5b6bc346bc0d6bbe66bbc06bb996bb736bb4c6bb266bb00,
        0x6bada6bab46ba8e6ba686ba436ba1d6b9f86b9d26b9ad6b9886b9636b93e6b91,
        0x96b8f56b8d06b8ab6b8876b8636b83f6b81b6b7f76b7d36b7af6b78b6b7686b7,
        0x446b7216b6fd6b6da6b6b76b6946b6716b64e6b62c6b6096b5e76b5c46b5a26b,
        0x5806b55d6b53b6b5196b4f86b4d66b4b46b4936b4716b4506b42e6b40d6b3ec6,
        0xb3cb6b3aa6b3896b3686b3486b3276b3076b2e66b2c66b2a66b2866b2656b246,
        0x6b2266b2066b1e66b1c76b1a76b1886b1686b1496b12a6b10b6b0ec6b0cd6b0a,
        0xe6b08f6b0706b0526b0336b0156aff66afd86afba6af9c6af7e6af606af426af,
        0x246af076aee96aecb6aeae6ae916ae736ae566ae396ae1c6adff6ade26adc56a,
        0xda86ad8c6ad6f6ad536ad366ad1a6acfe6ace16acc56aca96ac8d6ac716ac566,
        0xac3a6ac1e6ac036abe76abcc6abb06ab956ab7a6ab5f6ab446ab296ab0e6aaf3,
        0x6aad86aabd6aaa36aa886aa6e6aa536aa396aa1f6aa056a9eb6a9d06a9b76a99,
        0xd6a9836a9696a94f6a9366a91c6a9036a8e96a8d06a8b76a89e6a8856a86c6a8,
        0x536a83a6a8216a8086a7ef6a7d76a7be6a7a66a78d6a7756a75d6a7446a72c6a,
        0x7146a6fc6a6e46a6cc6a6b56a69d6a6856a66e6a6566a63f6a6276a6106a5f96,
        0xa5e26a5ca6a5b36a59c6a5856a56f6a5586a5416a52a6a5146a4fd6a4e76a4d0,
        0x6a4ba6a4a46a48d6a4776a4616a44b6a4356a41f6a40a6a3f46a3de6a3c86a3b,
        0x36a39d6a3886a3736a35d6a3486a3336a31e6a3096a2f46a2df6a2ca6a2b56a2,
        0xa06a28c6a2776a2626a24e6a2396a2256a2116a1fc6a1e86a1d46a1c06a1ac6a,
        0x1986a1846a1706a15d6a1496a1356a1226a10e6a0fb6a0e76a0d46a0c16a0ae6,
        0xa09a6a0876a0746a0616a04e6a03b6a0296a0166a00369ff169fde69fcc69fb9,
        0x69fa769f9469f8269f7069f5e69f4c69f3a69f2869f1669f0469ef269ee069ec,
        0xf69ebd69eac69e9a69e8969e7769e6669e5569e4469e3269e2169e1069dff69d,
        0xee69ddd69dcd69dbc69dab69d9b69d8a69d7a69d6969d5969d4869d3869d2869,
        0xd1869d0869cf769ce769cd769cc869cb869ca869c9869c8969c7969c6969c5a6,
        0x9c4b69c3b69c2c69c1d69c0d69bfe69bef69be069bd169bc269bb369ba469b96,
        0x69b8769b7869b6a69b5b69b4d69b3e69b3069b2269b1369b0569af769ae969ad,
        0xb69acd69abf69ab169aa369a9669a8869a7a69a6d69a5f69a5269a4469a3769a,
        0x2969a1c69a0f69a02699f5699e8699db699ce699c1699b4699a76999b6998e69,
        0x98169975699686995c6995069943699376992b6991f6991269906698fa698ee6,
        0x98e3698d7698cb698bf698b4698a86989c69891698866987a6986f6986469858,
        0x6984d69842698376982c69821698166980b69800697f6697eb697e0697d6697c,
        0xb697c1697b6697ac697a2697986978d69783697796976f697656975b69751697,
        0x486973e697346972b69721697176970e69705696fb696f2696e9696df696d669,
        0x6cd696c4696bb696b2696a9696a1696986968f696876967e696756966d696656,
        0x965c696546964c696436963b696336962b696236961b696136960c69604695fc,
        0x695f4695ed695e5695de695d6695cf695c8695c0695b9695b2695ab695a46959,
        0xd695966958f69588695826957b695746956e69567695616955a695546954e695,
        0x47695416953b695356952f69529695236951d69518695126950c695076950169,
        0x4fc694f6694f1694eb694e6694e1694dc694d7694d2694cd694c8694c3694be6,
        0x94b9694b5694b0694ab694a7694a26949e6949a69495694916948d6948969485,
        0x694816947d6947969475694716946e6946a6946769463694606945c694596945,
        0x6694526944f6944c694496944669443694406943e6943b694386943669433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941369411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79fef79fa979f2179e5879d5379c1c79ab47992379771795a3793bc791c678fc,
        0x478db878ba5789907877c7856a7835b7815077f4a77d4c77b55779647777b775,
        0x9a773c2771f17702876e6776caf76afe76956767b57661b76488762fd7617975,
        0xffb75e8575d1475baa75a46758e8757907563d754f0753a8752657512774fee7,
        0x4eba74d8b74c6074b3a74a17748f9747df746c9745b7744a87439d7429674192,
        0x7409173f9473e9a73da373caf73bbf73ad1739e6738fe7381873735736557357,
        0x77349c733c3732ed73219731477307872faa72edf72e1672d4f72c8a72bc772b,
        0x0672a477298a728ce728157275d726a7725f27253f7248e723df723317228472,
        0x1d9721307208871fe271f3d71e9971df771d5671cb671c1871b7b71ae071a457,
        0x19ac719147187d717e871753716c07162e7159c7150c7147e713f071363712d7,
        0x7124c711c37113a710b27102b70fa570f2070e9c70e1970d9770d1570c9570c1,
        0x570b9670b1870a9b70a1f709a370929708af70835707bd70745706cf70658705,
        0xe37056e704fa7048770414703a370331702c170251701e270173701057009870,
        0x02b6ffbf6ff546fee96fe7f6fe156fdac6fd446fcdc6fc756fc0e6fba86fb426,
        0xfadd6fa796fa156f9b16f94e6f8ec6f88a6f8296f7c86f7676f7076f6a86f649,
        0x6f5eb6f58d6f52f6f4d26f4766f41a6f3be6f3636f3086f2ae6f2546f1fb6f1a,
        0x26f1496f0f16f0996f0426efeb6ef956ef3e6eee96ee946ee3f6edea6ed966ed,
        0x426ecef6ec9c6ec496ebf76eba56eb546eb036eab26ea626ea126e9c26e9726e,
        0x9236e8d56e8866e8386e7eb6e79e6e7516e7046e6b86e66c6e6206e5d46e5896,
        0xe53f6e4f46e4aa6e4606e4176e3cd6e3846e33c6e2f46e2ab6e2646e21c6e1d5,
        0x6e18e6e1486e1016e0bb6e0756e0306dfeb6dfa66df616df1d6ded86de946de5,
        0x16de0d6ddca6dd876dd456dd026dcc06dc7f6dc3d6dbfc6dbba6db7a6db396da,
        0xf96dab86da786da396d9f96d9ba6d97b6d93c6d8fe6d8c06d8816d8446d8066d,
        0x7c96d78b6d74e6d7126d6d56d6996d65d6d6216d5e56d5aa6d56e6d5336d4f86,
        0xd4be6d4836d4496d40f6d3d56d39b6d3626d3296d2f06d2b76d27e6d2466d20d,
        0x6d1d56d19d6d1666d12e6d0f76d0c06d0896d0526d01b6cfe56cfaf6cf786cf4,
        0x36cf0d6ced76cea26ce6d6ce386ce036cdce6cd9a6cd656cd316ccfd6ccc96cc,
        0x966cc626cc2f6cbfc6cbc96cb966cb636cb316cafe6cacc6ca9a6ca686ca366c,
        0xa056c9d36c9a26c9716c9406c90f6c8df6c8ae6c87e6c84e6c81e6c7ee6c7be6,
        0xc78e6c75f6c7306c7006c6d16c6a26c6746c6456c6176c5e86c5ba6c58c6c55e,
        0x6c5306c5036c4d56c4a86c47b6c44e6c4216c3f46c3c76c39b6c36e6c3426c31,
        0x66c2ea6c2be6c2926c2676c23b6c2106c1e56c1b96c18e6c1646c1396c10e6c0,
        0xe46c0b96c08f6c0656c03b6c0116bfe76bfbe6bf946bf6b6bf426bf186beef6b,
        0xec66be9e6be756be4c6be246bdfc6bdd36bdab6bd836bd5b6bd346bd0c6bce56,
        0xbcbd6bc966bc6f6bc486bc216bbfa6bbd36bbac6bb866bb5f6bb396bb136baed,
        0x6bac76baa16ba7b6ba556ba306ba0a6b9e56b9c06b99a6b9756b9506b92c6b90,
        0x76b8e26b8be6b8996b8756b8516b82d6b8096b7e56b7c16b79d6b7796b7566b7,
        0x326b70f6b6ec6b6c96b6a66b6836b6606b63d6b61a6b5f86b5d56b5b36b5916b,
        0x56f6b54c6b52a6b5096b4e76b4c56b4a36b4826b4606b43f6b41e6b3fd6b3db6,
        0xb3bb6b39a6b3796b3586b3376b3176b2f66b2d66b2b66b2966b2766b2556b236,
        0x6b2166b1f66b1d66b1b76b1976b1786b1596b1396b11a6b0fb6b0dc6b0bd6b09,
        0xe6b0806b0616b0426b0246b0066afe76afc96afab6af8d6af6f6af516af336af,
        0x156aef86aeda6aebd6ae9f6ae826ae656ae476ae2a6ae0d6adf06add46adb76a,
        0xd9a6ad7d6ad616ad446ad286ad0c6acef6acd36acb76ac9b6ac7f6ac636ac486,
        0xac2c6ac106abf56abd96abbe6aba36ab876ab6c6ab516ab366ab1b6ab006aae5,
        0x6aacb6aab06aa956aa7b6aa616aa466aa2c6aa126a9f86a9dd6a9c36a9aa6a99,
        0x06a9766a95c6a9436a9296a9106a8f66a8dd6a8c36a8aa6a8916a8786a85f6a8,
        0x466a82d6a8146a7fc6a7e36a7ca6a7b26a79a6a7816a7696a7516a7386a7206a,
        0x7086a6f06a6d86a6c16a6a96a6916a6796a6626a64a6a6336a61c6a6046a5ed6,
        0xa5d66a5bf6a5a86a5916a57a6a5636a54c6a5366a51f6a5086a4f26a4dc6a4c5,
        0x6a4af6a4996a4826a46c6a4566a4406a42a6a4146a3ff6a3e96a3d36a3be6a3a,
        0x86a3936a37d6a3686a3536a33d6a3286a3136a2fe6a2e96a2d46a2bf6a2ab6a2,
        0x966a2816a26d6a2586a2446a22f6a21b6a2076a1f26a1de6a1ca6a1b66a1a26a,
        0x18e6a17a6a1676a1536a13f6a12c6a1186a1046a0f16a0de6a0ca6a0b76a0a46,
        0xa0916a07e6a06b6a0586a0456a0326a01f6a00d69ffa69fe769fd569fc269fb0,
        0x69f9e69f8b69f7969f6769f5569f4369f3169f1f69f0d69efb69ee969ed869ec,
        0x669eb469ea369e9169e8069e6f69e5d69e4c69e3b69e2a69e1969e0869df769d,
        0xe669dd569dc469db469da369d9269d8269d7169d6169d5069d4069d3069d2069,
        0xd1069cff69cef69cdf69cd069cc069cb069ca069c9069c8169c7169c6269c526,
        0x9c4369c3369c2469c1569c0669bf769be869bd969bca69bbb69bac69b9d69b8e,
        0x69b8069b7169b6269b5469b4669b3769b2969b1a69b0c69afe69af069ae269ad,
        0x469ac669ab869aaa69a9c69a8f69a8169a7369a6669a5869a4b69a3d69a3069a,
        0x2369a1669a08699fb699ee699e1699d4699c7699bb699ae699a1699946998869,
        0x97b6996f6996269956699496993d6993169925699196990c69900698f4698e96,
        0x98dd698d1698c5698b9698ae698a2698976988b6988069874698696985e69853,
        0x698486983c69831698266981c6981169806697fb697f0697e6697db697d1697c,
        0x6697bc697b1697a76979d69792697886977e697746976a69760697566974d697,
        0x43697396972f697266971c697136970969700696f7696ed696e4696db696d269,
        0x6c9696c0696b7696ae696a56969c696946968b696826967a6967169669696606,
        0x965869650696476963f696376962f696276961f696176960f6960869600695f8,
        0x695f1695e9695e2695da695d3695cb695c4695bd695b6695af695a8695a16959,
        0xa695936958c695856957e69578695716956b695646955e69557695516954b695,
        0x446953e69538695326952c69526695206951a695156950f6950969504694fe69,
        0x4f9694f3694ee694e9694e3694de694d9694d4694cf694ca694c5694c0694bc6,
        0x94b7694b2694ae694a9694a5694a06949c69498694936948f6948b6948769483,
        0x6947f6947b6947769473694706946c6946869465694616945e6945b694576945,
        0x4694516944e6944b6944869445694426943f6943c69439694376943469432694,
        0x2f6942d6942b69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 200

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
        checkHeight grid (reachTick 133 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 200 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 200 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 200 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 200 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 200 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 200 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P200
