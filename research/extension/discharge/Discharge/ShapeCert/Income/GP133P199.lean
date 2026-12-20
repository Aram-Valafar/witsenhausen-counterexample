import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079be179b8679af079a2279921797f67969d795247938b791d97901278e3,
        0xd78c5b78a6f7887d78689784937829f780ac77ebc77cd177aec7790c77730775,
        0x5d77390771ca7700b76e5376ca276af976957767bc766287649a763137619376,
        0x01975ea675d3975bd175a6f75914757be7566d75521753db752997515d750257,
        0x4ef274dc474c9a74b7474a52749357481b74705745f3744e5743db742d4741d0,
        0x740d073fd373ed973de273cee73bfd73b1073a247393c738577377473693735b,
        0x6734da734027332b7325773185730b572fe872f1c72e5372d8c72cc772c0472b,
        0x4272a83729c57290a7285072798726e17262d7257a724c8724187236a722be72,
        0x21372169720c17201a71f7571ed171e2f71d8d71cee71c4f71bb271b1671a7b7,
        0x19e27194a718b37181d71788716f471662715d171540714b171423713967130a,
        0x7127f711f57116c710e47105d70fd770f5270ecd70e4a70dc770d4670cc570c4,
        0x570bc670b4870acb70a4e709d270957708dd70864707eb70773706fc70686706,
        0x107059c70527704b470441703cf7035e702ed7027d7020d7019f70131700c370,
        0x0566ffea6ff7f6ff146fea96fe3f6fdd66fd6e6fd066fc9e6fc376fbd16fb6b6,
        0xfb066faa16fa3d6f9d96f9766f9146f8b26f8506f7ef6f78f6f72f6f6cf6f670,
        0x6f6116f5b36f5566f4f86f49c6f4406f3e46f3896f32e6f2d36f2796f2206f1c,
        0x76f16e6f1166f0be6f0666f00f6efb96ef626ef0d6eeb76ee626ee0d6edb96ed,
        0x656ed126ecbf6ec6c6ec1a6ebc86eb766eb256ead46ea846ea336e9e46e9946e,
        0x9456e8f66e8a86e85a6e80c6e7be6e7716e7246e6d86e68c6e6406e5f56e5a96,
        0xe55f6e5146e4ca6e4806e4366e3ed6e3a46e35b6e3136e2ca6e2836e23b6e1f4,
        0x6e1ad6e1666e1206e0d96e0946e04e6e0096dfc46df7f6df3a6def66deb26de6,
        0xe6de2b6dde86dda56dd626dd1f6dcdd6dc9b6dc5a6dc186dbd76db966db556db,
        0x156dad46da946da556da156d9d66d9976d9586d9196d8db6d89d6d85f6d8216d,
        0x7e46d7a66d7696d72c6d6f06d6b36d6776d63b6d5ff6d5c46d5886d54d6d5126,
        0xd4d86d49d6d4636d4296d3ef6d3b56d37c6d3426d3096d2d06d2976d25f6d226,
        0x6d1ee6d1b66d17e6d1476d10f6d0d86d0a16d06a6d0346cffd6cfc76cf916cf5,
        0xb6cf256ceef6ceba6ce856ce506ce1b6cde66cdb16cd7d6cd496cd156cce16cc,
        0xad6cc796cc466cc136cbe06cbad6cb7a6cb476cb156cae36cab16ca7f6ca4d6c,
        0xa1b6c9ea6c9b86c9876c9566c9256c8f56c8c46c8946c8636c8336c8036c7d46,
        0xc7a46c7746c7456c7166c6e76c6b86c6896c65a6c62c6c5fd6c5cf6c5a16c573,
        0x6c5456c5186c4ea6c4bd6c48f6c4626c4356c4086c3dc6c3af6c3836c3566c32,
        0xa6c2fe6c2d26c2a66c27b6c24f6c2246c1f86c1cd6c1a26c1776c14c6c1226c0,
        0xf76c0cd6c0a26c0786c04e6c0246bffb6bfd16bfa76bf7e6bf556bf2b6bf026b,
        0xed96beb06be886be5f6be376be0e6bde66bdbe6bd966bd6e6bd466bd1e6bcf76,
        0xbccf6bca86bc816bc5a6bc336bc0c6bbe56bbbe6bb986bb716bb4b6bb246bafe,
        0x6bad86bab26ba8c6ba676ba416ba1c6b9f66b9d16b9ac6b9876b9626b93d6b91,
        0x86b8f36b8cf6b8aa6b8866b8626b83d6b8196b7f56b7d16b7ae6b78a6b7666b7,
        0x436b7206b6fc6b6d96b6b66b6936b6706b64d6b62b6b6086b5e56b5c36b5a16b,
        0x57e6b55c6b53a6b5186b4f76b4d56b4b36b4916b4706b44f6b42d6b40c6b3eb6,
        0xb3ca6b3a96b3886b3676b3476b3266b3066b2e56b2c56b2a56b2856b2656b245,
        0x6b2256b2056b1e56b1c66b1a66b1876b1676b1486b1296b10a6b0eb6b0cc6b0a,
        0xd6b08e6b06f6b0516b0326b0146aff66afd76afb96af9b6af7d6af5f6af416af,
        0x236af066aee86aecb6aead6ae906ae726ae556ae386ae1b6adfe6ade16adc46a,
        0xda86ad8b6ad6e6ad526ad356ad196acfd6ace16acc46aca86ac8c6ac716ac556,
        0xac396ac1d6ac026abe66abcb6abb06ab946ab796ab5e6ab436ab286ab0d6aaf2,
        0x6aad76aabd6aaa26aa886aa6d6aa536aa386aa1e6aa046a9ea6a9d06a9b66a99,
        0xc6a9826a9686a94f6a9356a91c6a9026a8e96a8cf6a8b66a89d6a8846a86b6a8,
        0x526a8396a8206a8076a7ef6a7d66a7be6a7a56a78d6a7746a75c6a7446a72c6a,
        0x7146a6fc6a6e46a6cc6a6b46a69c6a6856a66d6a6566a63e6a6276a60f6a5f86,
        0xa5e16a5ca6a5b36a59c6a5856a56e6a5576a5416a52a6a5136a4fd6a4e66a4d0,
        0x6a4ba6a4a36a48d6a4776a4616a44b6a4356a41f6a4096a3f36a3de6a3c86a3b,
        0x26a39d6a3886a3726a35d6a3486a3326a31d6a3086a2f36a2de6a2c96a2b56a2,
        0xa06a28b6a2776a2626a24d6a2396a2256a2106a1fc6a1e86a1d46a1c06a1ac6a,
        0x1986a1846a1706a15c6a1496a1356a1216a10e6a0fa6a0e76a0d46a0c06a0ad6,
        0xa09a6a0876a0746a0616a04e6a03b6a0286a0166a00369ff069fde69fcb69fb9,
        0x69fa669f9469f8269f7069f5e69f4b69f3969f2769f1669f0469ef269ee069ec,
        0xf69ebd69eab69e9a69e8869e7769e6669e5469e4369e3269e2169e1069dff69d,
        0xee69ddd69dcc69dbc69dab69d9a69d8a69d7969d6969d5869d4869d3869d2869,
        0xd1769d0769cf769ce769cd769cc769cb869ca869c9869c8869c7969c6969c5a6,
        0x9c4a69c3b69c2c69c1c69c0d69bfe69bef69be069bd169bc269bb369ba469b96,
        0x69b8769b7869b6a69b5b69b4d69b3e69b3069b2169b1369b0569af769ae969ad,
        0xb69acd69abf69ab169aa369a9569a8869a7a69a6c69a5f69a5169a4469a3769a,
        0x2969a1c69a0f69a02699f5699e8699db699ce699c1699b4699a76999a6998e69,
        0x98169975699686995c6994f69943699376992b6991e6991269906698fa698ee6,
        0x98e2698d7698cb698bf698b4698a86989c69891698856987a6986f6986369858,
        0x6984d69842698376982c69821698166980b69800697f6697eb697e0697d6697c,
        0xb697c1697b6697ac697a2697976978d69783697796976f697656975b69751697,
        0x486973e697346972a69721697176970e69705696fb696f2696e9696df696d669,
        0x6cd696c4696bb696b2696a9696a1696986968f696866967e696756966d696646,
        0x965c696546964c696436963b696336962b696236961b696136960b69604695fc,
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
        0x79bf179bb479b3b79a88799a17988a79748795de79455792b0790f278f2478d4,
        0x978b62789737877f7858a78396781a277fb177dc377bdb779f87781b77643774,
        0x74772aa770e876f2d76d7876bcb76a2676887766f07655f763d476251760d475,
        0xf5e75ded75c8375b1e759c07586775714755c57547d75339751fa750c074f8a7,
        0x4e5a74d2e74c0674ae2749c2748a77478f7467b7456c7445f74356742517414f,
        0x7405073f5573e5d73d6773c7573b8673a99739b0738c9737e573703736247354,
        0x77346d73396732c0731ed7311d7304e72f8272eb772def72d2972c6572ba272a,
        0xe272a2472967728ac727f37273c72687725d37252172470723c1723147226872,
        0x1bd721147206d71fc771f2371e7f71dde71d3d71c9e71c0071b6471ac871a2e7,
        0x1995718fe71867717d27173e716ab7161971588714f97146a713dc71350712c4,
        0x7123a711b071128710a07101a70f9470f0f70e8b70e0870d8670d0570c8570c0,
        0x570b8770b0970a8c70a10709957091a708a070827707af70738706c17064b705,
        0xd670561704ed7047a704087039670325702b570245701d670168700fa7008d70,
        0x0206ffb46ff496fede6fe746fe0b6fda26fd396fcd26fc6b6fc046fb9e6fb386,
        0xfad36fa6f6fa0b6f9a86f9456f8e36f8816f8206f7bf6f75e6f6ff6f69f6f641,
        0x6f5e26f5846f5276f4ca6f46e6f4126f3b66f35b6f3006f2a66f24c6f1f36f19,
        0xa6f1426f0e96f0926f03b6efe46ef8d6ef376eee26ee8d6ee386ede36ed8f6ed,
        0x3c6ece86ec956ec436ebf16eb9f6eb4d6eafc6eaac6ea5b6ea0b6e9bc6e96c6e,
        0x91d6e8cf6e8816e8336e7e56e7986e74b6e6fe6e6b26e6666e61a6e5cf6e5846,
        0xe5396e4ef6e4a56e45b6e4116e3c86e37f6e3376e2ee6e2a66e25f6e2176e1d0,
        0x6e1896e1436e0fc6e0b66e0716e02b6dfe66dfa16df5c6df186ded46de906de4,
        0xc6de096ddc66dd836dd416dcfe6dcbc6dc7a6dc396dbf76dbb66db756db356da,
        0xf56dab46da746da356d9f56d9b66d9776d9396d8fa6d8bc6d87e6d8406d8026d,
        0x7c56d7886d74b6d70e6d6d26d6956d6596d61d6d5e26d5a66d56b6d5306d4f56,
        0xd4ba6d4806d4466d40c6d3d26d3986d35f6d3266d2ed6d2b46d27b6d2436d20a,
        0x6d1d26d19a6d1636d12b6d0f46d0bd6d0866d04f6d0186cfe26cfac6cf766cf4,
        0x06cf0a6ced56ce9f6ce6a6ce356ce006cdcc6cd976cd636cd2f6ccfb6ccc76cc,
        0x936cc606cc2c6cbf96cbc66cb936cb616cb2e6cafc6caca6ca986ca666ca346c,
        0xa036c9d16c9a06c96f6c93e6c90d6c8dc6c8ac6c87c6c84b6c81b6c7eb6c7bc6,
        0xc78c6c75d6c72d6c6fe6c6cf6c6a06c6726c6436c6156c5e66c5b86c58a6c55c,
        0x6c52e6c5016c4d36c4a66c4796c44c6c41f6c3f26c3c56c3996c36c6c3406c31,
        0x46c2e86c2bc6c2906c2656c2396c20e6c1e36c1b86c18d6c1626c1376c10c6c0,
        0xe26c0b86c08d6c0636c0396c00f6bfe66bfbc6bf936bf696bf406bf176beee6b,
        0xec56be9c6be736be4b6be226bdfa6bdd26bdaa6bd826bd5a6bd326bd0b6bce36,
        0xbcbc6bc946bc6d6bc466bc1f6bbf86bbd16bbab6bb846bb5e6bb386bb116baeb,
        0x6bac56ba9f6ba7a6ba546ba2e6ba096b9e46b9be6b9996b9746b94f6b92a6b90,
        0x66b8e16b8bc6b8986b8746b84f6b82b6b8076b7e36b7c06b79c6b7786b7556b7,
        0x316b70e6b6eb6b6c86b6a46b6826b65f6b63c6b6196b5f76b5d46b5b26b5906b,
        0x56d6b54b6b5296b5076b4e66b4c46b4a26b4816b45f6b43e6b41d6b3fc6b3da6,
        0xb3b96b3996b3786b3576b3366b3166b2f56b2d56b2b56b2956b2756b2556b235,
        0x6b2156b1f56b1d56b1b66b1966b1776b1586b1386b1196b0fa6b0db6b0bc6b09,
        0xd6b07f6b0606b0426b0236b0056afe66afc86afaa6af8c6af6e6af506af326af,
        0x156aef76aed96aebc6ae9e6ae816ae646ae476ae2a6ae0d6adf06add36adb66a,
        0xd996ad7d6ad606ad446ad276ad0b6acef6acd36acb66ac9a6ac7f6ac636ac476,
        0xac2b6ac106abf46abd96abbd6aba26ab876ab6b6ab506ab356ab1a6ab006aae5,
        0x6aaca6aaaf6aa956aa7a6aa606aa466aa2b6aa116a9f76a9dd6a9c36a9a96a98,
        0xf6a9756a95c6a9426a9286a90f6a8f56a8dc6a8c36a8aa6a8906a8776a85e6a8,
        0x466a82d6a8146a7fb6a7e26a7ca6a7b16a7996a7816a7686a7506a7386a7206a,
        0x7086a6f06a6d86a6c06a6a86a6916a6796a6616a64a6a6326a61b6a6046a5ed6,
        0xa5d56a5be6a5a76a5906a5796a5636a54c6a5356a51f6a5086a4f16a4db6a4c5,
        0x6a4ae6a4986a4826a46c6a4566a4406a42a6a4146a3fe6a3e96a3d36a3bd6a3a,
        0x86a3926a37d6a3676a3526a33d6a3286a3136a2fe6a2e96a2d46a2bf6a2aa6a2,
        0x966a2816a26c6a2586a2436a22f6a21b6a2066a1f26a1de6a1ca6a1b66a1a26a,
        0x18e6a17a6a1666a1526a13f6a12b6a1186a1046a0f16a0dd6a0ca6a0b76a0a46,
        0xa0916a07d6a06a6a0576a0456a0326a01f6a00c69ffa69fe769fd569fc269fb0,
        0x69f9d69f8b69f7969f6769f5569f4269f3069f1f69f0d69efb69ee969ed769ec,
        0x669eb469ea369e9169e8069e6e69e5d69e4c69e3b69e2a69e1969e0769df769d,
        0xe669dd569dc469db369da369d9269d8269d7169d6169d5069d4069d3069d1f69,
        0xd0f69cff69cef69cdf69ccf69cbf69cb069ca069c9069c8169c7169c6269c526,
        0x9c4369c3369c2469c1569c0669bf669be769bd869bc969bbb69bac69b9d69b8e,
        0x69b7f69b7169b6269b5469b4569b3769b2969b1a69b0c69afe69af069ae269ad,
        0x469ac669ab869aaa69a9c69a8f69a8169a7369a6669a5869a4b69a3d69a3069a,
        0x2369a1569a08699fb699ee699e1699d4699c7699ba699ae699a1699946998869,
        0x97b6996e6996269956699496993d6993169925699186990c69900698f4698e86,
        0x98dd698d1698c5698b9698ae698a2698976988b6988069874698696985e69853,
        0x698476983c69831698266981b6981169806697fb697f0697e6697db697d0697c,
        0x6697bc697b1697a76979d69792697886977e697746976a69760697566974c697,
        0x43697396972f697266971c697136970969700696f6696ed696e4696db696d269,
        0x6c9696c0696b7696ae696a56969c696936968b696826967a6967169669696606,
        0x965869650696476963f696376962f696276961f696176960f6960869600695f8,
        0x695f1695e9695e2695da695d3695cb695c4695bd695b6695af695a7695a06959,
        0xa695936958c695856957e69578695716956a695646955e69557695516954b695,
        0x446953e69538695326952c69526695206951a695156950f6950969504694fe69,
        0x4f9694f3694ee694e9694e3694de694d9694d4694cf694ca694c5694c0694bc6,
        0x94b7694b2694ae694a9694a5694a06949c69498694936948f6948b6948769483,
        0x6947f6947b6947769473694706946c6946869465694616945e6945b694576945,
        0x4694516944e6944b6944869445694426943f6943c69439694376943469432694,
        0x2f6942d6942b69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 199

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
        checkHeight grid (reachTick 133 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 199 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 199 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 199 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 199 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 199 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 199 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P199
