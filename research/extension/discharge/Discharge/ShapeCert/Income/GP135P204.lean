import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afd07af427ae5a7ad207ab9e7a9e47a7f07a5d87a3a17a15179ef179c8,
        0xb79a1f797b179545792e07908278e2e78be27899f787687853e7831d7810777e,
        0xfd77cff77b0a77921777417756c773a1771e17702876e7a76cd376b35769a076,
        0x8117668c7650d7639576224760bb75f5775dfa75ca375b5275a06758c07577f7,
        0x56447550e753dc752af751877506374f4474e2974d1274bff74af0749e4748dd,
        0x747d8746d8745db744e1743ea742f674206741187402e73f4673e6173d7f73c9,
        0xf73bc273ae873a0f7393a7386773796736c7735fb7353173468733a2732de732,
        0x1c7315c7309e72fe272f2872e6f72db872d0372c5072b9e72aee72a407299372,
        0x8e87283e72796726ef7264a725a67250472463723c37232572288721ec721517,
        0x20b87202071f8971ef471e5f71dcc71d3a71ca971c1971b8a71afd71a70719e4,
        0x7195a718d071848717c071739716b47162f715ab71528714a671425713a57132,
        0x5712a771229711ad71130710b57103b70fc170f4970ed170e5970de370d6d70c,
        0xf870c8470c1070b9d70b2b70aba70a49709d970969708fb7088c7081f707b270,
        0x746706da7066f706057059b70532704ca70462703fa703937032d702c7702627,
        0x01fe7019a70136700d3700717000f6ffad6ff4d6feec6fe8c6fe2d6fdce6fd70,
        0x6fd126fcb46fc576fbfb6fb9f6fb436fae86fa8d6fa336f9d96f9806f9276f8c,
        0xf6f8776f81f6f7c86f7716f71b6f6c56f66f6f61a6f5c56f5716f51d6f4c96f4,
        0x766f4236f3d16f37f6f32d6f2dc6f28b6f23a6f1ea6f19a6f14a6f0fb6f0ac6f,
        0x05e6f0106efc26ef746ef276eedb6ee8e6ee426edf66edab6ed5f6ed156ecca6,
        0xec806ec366ebec6eba36eb5a6eb116eac96ea816ea396e9f16e9aa6e9636e91c,
        0x6e8d66e8906e84a6e8046e7bf6e77a6e7366e6f16e6ad6e6696e6256e5e26e59,
        0xf6e55c6e5196e4d76e4956e4536e4116e3d06e38f6e34e6e30d6e2cd6e28d6e2,
        0x4d6e20d6e1ce6e18f6e1506e1116e0d26e0946e0566e0186dfdb6df9d6df606d,
        0xf236dee76deaa6de6e6de326ddf66ddba6dd7f6dd446dd096dcce6dc936dc596,
        0xdc1f6dbe56dbab6db716db386daff6dac66da8d6da556da1c6d9e46d9ac6d974,
        0x6d93c6d9056d8ce6d8976d8606d8296d7f36d7bc6d7866d7506d71a6d6e56d6a,
        0xf6d67a6d6456d6106d5db6d5a76d5726d53e6d50a6d4d66d4a26d46f6d43c6d4,
        0x086d3d56d3a26d3706d33d6d30b6d2d86d2a66d2746d2436d2116d1e06d1ae6d,
        0x17d6d14c6d11b6d0eb6d0ba6d08a6d05a6d02a6cffa6cfca6cf9a6cf6b6cf3b6,
        0xcf0c6cedd6ceae6ce806ce516ce236cdf46cdc66cd986cd6a6cd3c6cd0f6cce1,
        0x6ccb46cc876cc5a6cc2d6cc006cbd36cba76cb7a6cb4e6cb226caf66caca6ca9,
        0xe6ca736ca476ca1c6c9f16c9c66c99b6c9706c9456c91a6c8f06c8c66c89b6c8,
        0x716c8476c81e6c7f46c7ca6c7a16c7776c74e6c7256c6fc6c6d36c6aa6c6826c,
        0x6596c6316c6086c5e06c5b86c5906c5686c5416c5196c4f26c4ca6c4a36c47c6,
        0xc4556c42e6c4076c3e06c3ba6c3936c36d6c3476c3206c2fa6c2d46c2af6c289,
        0x6c2636c23e6c2186c1f36c1ce6c1a96c1846c15f6c13a6c1156c0f16c0cc6c0a,
        0x86c0846c05f6c03b6c0176bff36bfd06bfac6bf886bf656bf416bf1e6befb6be,
        0xd86beb56be926be6f6be4d6be2a6be076bde56bdc36bda06bd7e6bd5c6bd3a6b,
        0xd196bcf76bcd56bcb46bc926bc716bc4f6bc2e6bc0d6bbec6bbcb6bbaa6bb896,
        0xbb696bb486bb286bb076bae76bac76baa76ba876ba676ba476ba276ba076b9e8,
        0x6b9c86b9a96b98a6b96a6b94b6b92c6b90d6b8ee6b8cf6b8b06b8926b8736b85,
        0x56b8366b8186b7fa6b7dc6b7bd6b79f6b7826b7646b7466b7286b70b6b6ed6b6,
        0xd06b6b26b6956b6786b65b6b63e6b6216b6046b5e76b5ca6b5ae6b5916b5756b,
        0x5586b53c6b5206b5046b4e76b4cb6b4af6b4946b4786b45c6b4406b4256b4096,
        0xb3ee6b3d36b3b76b39c6b3816b3666b34b6b3306b3156b2fb6b2e06b2c56b2ab,
        0x6b2906b2766b25c6b2426b2276b20d6b1f36b1d96b1bf6b1a66b18c6b1726b15,
        0x96b13f6b1266b10c6b0f36b0da6b0c16b0a86b08f6b0766b05d6b0446b02b6b0,
        0x136affa6afe16afc96afb16af986af806af686af506af386af206af086aef06a,
        0xed86aec06aea96ae916ae7a6ae626ae4b6ae336ae1c6ae056adee6add76adc06,
        0xada96ad926ad7b6ad656ad4e6ad376ad216ad0a6acf46acde6acc76acb16ac9b,
        0x6ac856ac6f6ac596ac436ac2d6ac186ac026abec6abd76abc16abac6ab966ab8,
        0x16ab6c6ab576ab426ab2c6ab176ab036aaee6aad96aac46aaaf6aa9b6aa866aa,
        0x726aa5d6aa496aa356aa206aa0c6a9f86a9e46a9d06a9bc6a9a86a9946a9816a,
        0x96d6a9596a9466a9326a91f6a90b6a8f86a8e56a8d16a8be6a8ab6a8986a8856,
        0xa8726a85f6a84c6a83a6a8276a8146a8026a7ef6a7dd6a7cb6a7b86a7a66a794,
        0x6a7826a76f6a75d6a74b6a7396a7286a7166a7046a6f26a6e16a6cf6a6be6a6a,
        0xc6a69b6a6896a6786a6676a6566a6456a6346a6236a6126a6016a5f06a5df6a5,
        0xce6a5be6a5ad6a59d6a58c6a57c6a56b6a55b6a54b6a53b6a52b6a51a6a50a6a,
        0x4fa6a4eb6a4db6a4cb6a4bb6a4ab6a49c6a48c6a47d6a46d6a45e6a44e6a43f6,
        0xa4306a4216a4126a4026a3f36a3e46a3d66a3c76a3b86a3a96a39a6a38c6a37d,
        0x6a36f6a3606a3526a3446a3356a3276a3196a30b6a2fd6a2ef6a2e16a2d36a2c,
        0x56a2b76a2a96a29c6a28e6a2806a2736a2656a2586a24a6a23d6a2306a2236a2,
        0x166a2086a1fb6a1ee6a1e26a1d56a1c86a1bb6a1ae6a1a26a1956a1896a17c6a,
        0x1706a1636a1576a14b6a13e6a1326a1266a11a6a10e6a1026a0f66a0ea6a0df6,
        0xa0d36a0c76a0bb6a0b06a0a46a0996a08e6a0826a0776a06c6a0606a0556a04a,
        0x6a03f6a0346a0296a01e6a0146a00969ffe69ff369fe969fde69fd469fc969fb,
        0xf69fb569faa69fa069f9669f8c69f8269f7869f6e69f6469f5a69f5069f4769f,
        0x3d69f3369f2a69f2069f1769f0d69f0469efb69ef269ee869edf69ed669ecd69,
        0xec469ebb69eb269eaa69ea169e9869e8f69e8769e7e69e7669e6d69e6569e5d6,
        0x9e5469e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0d69e0569dfd69df6,
        0x69dee69de769ddf69dd869dd069dc969dc269dbb69db469dad69da669d9f69d9,
        0x869d9169d8a69d8369d7d69d7669d7069d6969d6369d5c69d5669d5069d4969d,
        0x4369d3d69d3769d3169d2b69d2569d2069d1a69d1469d0e69d0969d0369cfe69,
        0xcf869cf369cee69ce869ce369cde69cd969cd469ccf69cca69cc569cc069cbc6,
        0x9cb769cb269cae69ca969ca569ca069c9c69c9869c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7469c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x569c5169c4e69c4b69c4869c4569c4269c4069c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7afe87af887aecd7adbb7ac5c7aabe7a8e67a6e07a4b77a2737a01b79db879b4,
        0xf798e2796757940d791ac78f5278d0278abb7887f7864e784297820e77ffe77d,
        0xfa77c0177a127782e7765477484772be7710276f4e76da476c0176a68768d676,
        0x74c765ca7644f762db7616e7600775ea775d4d75bf975aaa759627581e756e07,
        0x55a775474753457521a750f474fd374eb574d9c74c8774b7674a69749607485a,
        0x74757746587455d744647436f7427d7418e740a273fb973ed373def73d0e73c3,
        0x073b5473a7b739a4738d0737fe7372e7366073595734cc73405733407327d731,
        0xbc730fd7304072f8472ecb72e1372d5d72ca972bf772b4672a97729e97293d72,
        0x893727ea727427269c725f872555724b37241372373722d6722397219e721047,
        0x206c71fd471f3e71ea971e1671d8371cf171c6171bd271b4371ab671a2a7199f,
        0x719157188c718047177c716f671671715ed71569714e771465713e571365712e,
        0x671268711eb7116e710f37107870ffe70f8570f0c70e9570e1e70da870d3270c,
        0xbe70c4a70bd770b6470af270a8170a11709a170932708c370855707e87077c70,
        0x710706a57063a705d070566704fe704957042e703c770360702fa70295702307,
        0x01cc7016870105700a2700406ffde6ff7d6ff1c6febc6fe5d6fdfd6fd9f6fd41,
        0x6fce36fc866fc296fbcd6fb716fb166fabb6fa606fa066f9ad6f9536f8fb6f8a,
        0x36f84b6f7f36f79c6f7466f6f06f69a6f6446f5ef6f59b6f5476f4f36f4a06f4,
        0x4d6f3fa6f3a86f3566f3046f2b36f2626f2126f1c26f1726f1236f0d46f0856f,
        0x0376efe96ef9b6ef4e6ef016eeb46ee686ee1c6edd06ed856ed3a6ecef6eca56,
        0xec5b6ec116ebc76eb7e6eb356eaed6eaa56ea5d6ea156e9ce6e9866e9406e8f9,
        0x6e8b36e86d6e8276e7e26e79d6e7586e7136e6cf6e68b6e6476e6046e5c06e57,
        0xd6e53b6e4f86e4b66e4746e4326e3f16e3af6e36e6e32e6e2ed6e2ad6e26d6e2,
        0x2d6e1ed6e1ae6e16f6e1306e0f26e0b36e0756e0376dff96dfbc6df7f6df426d,
        0xf056dec86de8c6de506de146ddd86dd9d6dd616dd266dceb6dcb16dc766dc3c6,
        0xdc026dbc86db8e6db556db1b6dae26daa96da716da386da006d9c86d9906d958,
        0x6d9216d8e96d8b26d87b6d8446d80e6d7d76d7a16d76b6d7356d7006d6ca6d69,
        0x56d65f6d62a6d5f66d5c16d58d6d5586d5246d4f06d4bc6d4896d4556d4226d3,
        0xef6d3bc6d3896d3566d3246d2f26d2bf6d28d6d25c6d22a6d1f86d1c76d1966d,
        0x1656d1346d1036d0d26d0a26d0726d0426d0126cfe26cfb26cf836cf536cf246,
        0xcef56cec66ce976ce686ce3a6ce0b6cddd6cdaf6cd816cd536cd266ccf86cccb,
        0x6cc9d6cc706cc436cc166cbea6cbbd6cb916cb646cb386cb0c6cae06cab46ca8,
        0x96ca5d6ca326ca066c9db6c9b06c9856c95a6c9306c9056c8db6c8b16c8866c8,
        0x5c6c8326c8096c7df6c7b56c78c6c7636c73a6c7116c6e86c6bf6c6966c66d6c,
        0x6456c61d6c5f46c5cc6c5a46c57c6c5556c52d6c5056c4de6c4b76c48f6c4686,
        0xc4416c41a6c3f46c3cd6c3a66c3806c35a6c3336c30d6c2e76c2c16c29c6c276,
        0x6c2506c22b6c2066c1e06c1bb6c1966c1716c14c6c1286c1036c0de6c0ba6c09,
        0x66c0716c04d6c0296c0056bfe16bfbe6bf9a6bf776bf536bf306bf0d6bee96be,
        0xc66bea36be816be5e6be3b6be196bdf66bdd46bdb26bd8f6bd6d6bd4b6bd296b,
        0xd086bce66bcc46bca36bc816bc606bc3f6bc1e6bbfd6bbdc6bbbb6bb9a6bb796,
        0xbb596bb386bb186baf76bad76bab76ba976ba776ba576ba376ba176b9f86b9d8,
        0x6b9b96b9996b97a6b95b6b93c6b91c6b8fe6b8df6b8c06b8a16b8836b8646b84,
        0x66b8276b8096b7eb6b7cd6b7ae6b7906b7736b7556b7376b7196b6fc6b6de6b6,
        0xc16b6a46b6866b6696b64c6b62f6b6126b5f56b5d96b5bc6b59f6b5836b5666b,
        0x54a6b52e6b5126b4f56b4d96b4bd6b4a26b4866b46a6b44e6b4336b4176b3fc6,
        0xb3e06b3c56b3aa6b38f6b3746b3596b33e6b3236b3086b2ed6b2d36b2b86b29e,
        0x6b2836b2696b24f6b2346b21a6b2006b1e66b1cc6b1b36b1996b17f6b1656b14,
        0xc6b1326b1196b1006b0e66b0cd6b0b46b09b6b0826b0696b0506b0386b01f6b0,
        0x066afee6afd56afbd6afa46af8c6af746af5c6af446af2c6af146aefc6aee46a,
        0xecc6aeb46ae9d6ae856ae6e6ae566ae3f6ae286ae116adf96ade26adcb6adb46,
        0xad9e6ad876ad706ad596ad436ad2c6ad166acff6ace96acd26acbc6aca66ac90,
        0x6ac7a6ac646ac4e6ac386ac226ac0d6abf76abe16abcc6abb66aba16ab8c6ab7,
        0x66ab616ab4c6ab376ab226ab0d6aaf86aae36aace6aaba6aaa56aa916aa7c6aa,
        0x686aa536aa3f6aa2a6aa166aa026a9ee6a9da6a9c66a9b26a99e6a98a6a9776a,
        0x9636a94f6a93c6a9286a9156a9026a8ee6a8db6a8c86a8b56a8a26a88f6a87c6,
        0xa8696a8566a8436a8306a81e6a80b6a7f96a7e66a7d46a7c16a7af6a79d6a78b,
        0x6a7786a7666a7546a7426a7316a71f6a70d6a6fb6a6ea6a6d86a6c66a6b56a6a,
        0x46a6926a6816a6706a65e6a64d6a63c6a62b6a61a6a6096a5f86a5e86a5d76a5,
        0xc66a5b66a5a56a5946a5846a5746a5636a5536a5436a5336a5226a5126a5026a,
        0x4f26a4e36a4d36a4c36a4b36a4a46a4946a4846a4756a4656a4566a4476a4376,
        0xa4286a4196a40a6a3fb6a3ec6a3dd6a3ce6a3bf6a3b16a3a26a3936a3856a376,
        0x6a3686a3596a34b6a33c6a32e6a3206a3126a3046a2f66a2e86a2da6a2cc6a2b,
        0xe6a2b06a2a26a2956a2876a27a6a26c6a25f6a2516a2446a2376a2296a21c6a2,
        0x0f6a2026a1f56a1e86a1db6a1ce6a1c16a1b56a1a86a19b6a18f6a1826a1766a,
        0x1696a15d6a1516a1446a1386a12c6a1206a1146a1086a0fc6a0f06a0e46a0d96,
        0xa0cd6a0c16a0b66a0aa6a09f6a0936a0886a07d6a0716a0666a05b6a0506a045,
        0x6a03a6a02f6a0246a0196a00e6a00369ff969fee69fe469fd969fcf69fc469fb,
        0xa69fb069fa569f9b69f9169f8769f7d69f7369f6969f5f69f5569f4c69f4269f,
        0x3869f2f69f2569f1c69f1269f0969eff69ef669eed69ee469edb69ed269ec969,
        0xec069eb769eae69ea569e9c69e9469e8b69e8369e7a69e7269e6969e6169e596,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1069e0969e0169df969df2,
        0x69dea69de369ddb69dd469dcd69dc669dbe69db769db069da969da269d9b69d9,
        0x469d8e69d8769d8069d7969d7369d6c69d6669d6069d5969d5369d4d69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1d69d1769d1169d0c69d0669d0169cfb69,
        0xcf669cf069ceb69ce669ce169cdb69cd669cd169ccc69cc869cc369cbe69cb96,
        0x9cb569cb069cab69ca769ca369c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6469c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 204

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
        checkHeight grid (reachTick 135 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 204 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 204 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 204 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 204 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 204 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P204
