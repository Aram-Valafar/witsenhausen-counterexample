import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abd67ab587aa8b7a9747a81b7a68f7a4cb7a2e57a0de79ebe79c8b79a5,
        0x07980c795c37937a7913578ef478cba78a877885b7863978421782127800c77e,
        0x1177c2077a387785a77685774ba772f87714076f8f76de976c4876ab17692176,
        0x799766187649e7632b761bf7605975efa75da075c4c75afe759b675873757347,
        0x55fc754c8753997526e751487502674f0974def74cda74bc974abb749b1748ab,
        0x747a8746a9745ad744b4743bf742cc741dd740f07400773f2073e3c73d5b73c7,
        0xc73ba073ac6739ef7391a7384773777736a9735dd735147344c73387732c4732,
        0x02731437308572fc972f0f72e5772da172cec72c3a72b8872ad972a2b7297e72,
        0x8d37282a72782726dc7263772593724f172451723b17231372276721db721417,
        0x20a87201071f7a71ee471e5071dbd71d2b71c9a71c0b71b7c71aef71a62719d7,
        0x7194c718c37183b717b37172d716a7716237159f7151c7149a71419713997131,
        0xa7129c7121e711a271126710ab7103170fb770f3e70ec770e4f70dd970d6370c,
        0xee70c7a70c0770b9470b2270ab170a40709d070961708f27088470817707aa70,
        0x73e706d270667705fd705937052a704c27045a703f37038c70326702c07025b7,
        0x01f7701937012f700cc7006a700086ffa76ff466fee66fe866fe276fdc86fd69,
        0x6fd0c6fcae6fc516fbf56fb996fb3d6fae26fa886fa2d6f9d46f97a6f9226f8c,
        0x96f8716f81a6f7c26f76c6f7156f6bf6f66a6f6156f5c06f56c6f5186f4c46f4,
        0x716f41e6f3cc6f37a6f3286f2d76f2866f2366f1e56f1956f1466f0f76f0a86f,
        0x05a6f00b6efbe6ef706ef236eed66ee8a6ee3e6edf26eda76ed5b6ed116ecc66,
        0xec7c6ec326ebe86eb9f6eb566eb0d6eac56ea7d6ea356e9ee6e9a66e95f6e919,
        0x6e8d26e88c6e8476e8016e7bc6e7776e7326e6ee6e6aa6e6666e6226e5df6e59,
        0xc6e5596e5166e4d46e4926e4506e40e6e3cd6e38c6e34b6e30a6e2ca6e28a6e2,
        0x4a6e20a6e1cb6e18c6e14d6e10e6e0d06e0916e0536e0166dfd86df9b6df5e6d,
        0xf216dee46dea86de6b6de2f6ddf36ddb86dd7c6dd416dd066dccb6dc916dc566,
        0xdc1c6dbe26dba96db6f6db366dafd6dac46da8b6da526da1a6d9e26d9aa6d972,
        0x6d93a6d9036d8cc6d8956d85e6d8276d7f16d7ba6d7846d74e6d7186d6e36d6a,
        0xd6d6786d6436d60e6d5d96d5a56d5706d53c6d5086d4d46d4a16d46d6d43a6d4,
        0x066d3d36d3a16d36e6d33b6d3096d2d76d2a56d2736d2416d20f6d1de6d1ad6d,
        0x17c6d14b6d11a6d0e96d0b96d0886d0586d0286cff86cfc86cf996cf696cf3a6,
        0xcf0b6cedc6cead6ce7e6ce4f6ce216cdf36cdc56cd976cd696cd3b6cd0d6cce0,
        0x6ccb26cc856cc586cc2b6cbff6cbd26cba56cb796cb4d6cb216caf56cac96ca9,
        0xd6ca716ca466ca1b6c9ef6c9c46c9996c96e6c9446c9196c8ef6c8c46c89a6c8,
        0x706c8466c81c6c7f36c7c96c7a06c7766c74d6c7246c6fb6c6d26c6a96c6816c,
        0x6586c6306c6076c5df6c5b76c58f6c5676c5406c5186c4f16c4c96c4a26c47b6,
        0xc4546c42d6c4066c3df6c3b96c3926c36c6c3466c31f6c2f96c2d36c2ae6c288,
        0x6c2626c23d6c2176c1f26c1cd6c1a86c1836c15e6c1396c1146c0f06c0cb6c0a,
        0x76c0836c05e6c03a6c0166bff26bfcf6bfab6bf876bf646bf416bf1d6befa6be,
        0xd76beb46be916be6e6be4c6be296be076bde46bdc26bda06bd7e6bd5b6bd3a6b,
        0xd186bcf66bcd46bcb36bc916bc706bc4f6bc2d6bc0c6bbeb6bbca6bba96bb896,
        0xbb686bb486bb276bb076bae66bac66baa66ba866ba666ba466ba266ba076b9e7,
        0x6b9c86b9a86b9896b96a6b94a6b92b6b90c6b8ed6b8cf6b8b06b8916b8736b85,
        0x46b8366b8176b7f96b7db6b7bd6b79f6b7816b7636b7456b7286b70a6b6ed6b6,
        0xcf6b6b26b6946b6776b65a6b63d6b6206b6036b5e76b5ca6b5ad6b5916b5746b,
        0x5586b53b6b51f6b5036b4e76b4cb6b4af6b4936b4776b45c6b4406b4246b4096,
        0xb3ed6b3d26b3b76b39c6b3816b3666b34b6b3306b3156b2fa6b2df6b2c56b2aa,
        0x6b2906b2766b25b6b2416b2276b20d6b1f36b1d96b1bf6b1a56b18b6b1726b15,
        0x86b13f6b1256b10c6b0f36b0d96b0c06b0a76b08e6b0756b05c6b0446b02b6b0,
        0x126affa6afe16afc96afb06af986af806af676af4f6af376af1f6af076aeef6a,
        0xed86aec06aea86ae916ae796ae626ae4a6ae336ae1c6ae056adee6add66adbf6,
        0xada96ad926ad7b6ad646ad4e6ad376ad206ad0a6acf46acdd6acc76acb16ac9b,
        0x6ac856ac6f6ac596ac436ac2d6ac176ac026abec6abd66abc16abab6ab966ab8,
        0x16ab6c6ab566ab416ab2c6ab176ab026aaed6aad96aac46aaaf6aa9b6aa866aa,
        0x716aa5d6aa496aa346aa206aa0c6a9f86a9e46a9d06a9bc6a9a86a9946a9806a,
        0x96d6a9596a9456a9326a91e6a90b6a8f86a8e46a8d16a8be6a8ab6a8986a8856,
        0xa8726a85f6a84c6a83a6a8276a8146a8026a7ef6a7dd6a7ca6a7b86a7a66a793,
        0x6a7816a76f6a75d6a74b6a7396a7276a7166a7046a6f26a6e16a6cf6a6bd6a6a,
        0xc6a69b6a6896a6786a6676a6566a6446a6336a6226a6116a6016a5f06a5df6a5,
        0xce6a5be6a5ad6a59d6a58c6a57c6a56b6a55b6a54b6a53a6a52a6a51a6a50a6a,
        0x4fa6a4ea6a4da6a4cb6a4bb6a4ab6a49c6a48c6a47c6a46d6a45e6a44e6a43f6,
        0xa4306a4216a4116a4026a3f36a3e46a3d56a3c76a3b86a3a96a39a6a38c6a37d,
        0x6a36f6a3606a3526a3436a3356a3276a3196a30b6a2fc6a2ee6a2e06a2d36a2c,
        0x56a2b76a2a96a29b6a28e6a2806a2736a2656a2586a24a6a23d6a2306a2236a2,
        0x156a2086a1fb6a1ee6a1e16a1d56a1c86a1bb6a1ae6a1a26a1956a1886a17c6a,
        0x16f6a1636a1576a14b6a13e6a1326a1266a11a6a10e6a1026a0f66a0ea6a0de6,
        0xa0d36a0c76a0bb6a0b06a0a46a0996a08d6a0826a0776a06c6a0606a0556a04a,
        0x6a03f6a0346a0296a01e6a0146a00969ffe69ff369fe969fde69fd469fc969fb,
        0xf69fb569faa69fa069f9669f8c69f8269f7869f6e69f6469f5a69f5069f4769f,
        0x3d69f3369f2a69f2069f1769f0d69f0469efb69ef169ee869edf69ed669ecd69,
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
        0x7abeb7ab977aaf17a9fe7a8c67a7537a5aa7a3d47a1dd79fc979da079b687992,
        0x9796e279499792527900f78dd278b9c7896c7874578529783167810b77f0b77d,
        0x1577b29779467776d7759d773d6772197706576eb976d1676b7a769e77685b76,
        0x6d676559763e3762737610a75fa875e4b75cf475ba475a5875913757d2756977,
        0x55607542f75302751da750b674f9674e7b74d6474c5074b4174a357492d74829,
        0x747287462a74530744397434574254741667407b73f9373ead73dcb73ceb73c0,
        0xd73b3273a5a73984738b0737df737107364373578734b0733e97332573262731,
        0xa2730e37302772f6c72eb372dfc72d4672c9372be172b3072a81729d47292972,
        0x87e727d67272f72689725e572542724a17240172362722c5722287218e720f47,
        0x205c71fc571f2f71e9a71e0671d7471ce371c5271bc371b3571aa871a1c71991,
        0x719077187f717f771770716ea71665715e17155d714db7145a713d97135a712d,
        0xb7125d711e071164710e87106d70ff470f7b70f0270e8b70e1470d9e70d2970c,
        0xb470c4070bcd70b5b70ae970a7870a087099870929708bb7084d707e07077470,
        0x7087069d70632705c87055f704f67048e70426703bf70359702f37028e702297,
        0x01c570161700fe7009b700396ffd76ff766ff166feb66fe566fdf76fd986fd3a,
        0x6fcdd6fc806fc236fbc76fb6b6fb106fab56fa5a6fa006f9a76f94e6f8f56f89,
        0xd6f8456f7ee6f7976f7406f6ea6f6956f63f6f5ea6f5966f5426f4ee6f49b6f4,
        0x486f3f56f3a36f3516f3006f2ae6f25e6f20d6f1bd6f16e6f11e6f0cf6f0816f,
        0x0326efe56ef976ef4a6eefd6eeb06ee646ee186edcc6ed816ed366eceb6eca16,
        0xec576ec0d6ebc46eb7b6eb326eae96eaa16ea596ea116e9ca6e9836e93c6e8f6,
        0x6e8af6e8696e8246e7de6e7996e7546e7106e6cc6e6886e6446e6006e5bd6e57,
        0xa6e5376e4f56e4b36e4716e42f6e3ee6e3ac6e36b6e32b6e2ea6e2aa6e26a6e2,
        0x2a6e1eb6e1ab6e16c6e12d6e0ef6e0b16e0726e0346dff76dfb96df7c6df3f6d,
        0xf026dec66de896de4d6de116ddd66dd9a6dd5f6dd246dce96dcae6dc746dc396,
        0xdbff6dbc56db8c6db526db196dae06daa76da6e6da366d9fe6d9c66d98e6d956,
        0x6d91f6d8e76d8b06d8796d8426d80c6d7d56d79f6d7696d7336d6fd6d6c86d69,
        0x36d65d6d6286d5f46d5bf6d58b6d5566d5226d4ee6d4ba6d4876d4536d4206d3,
        0xed6d3ba6d3876d3556d3226d2f06d2be6d28c6d25a6d2286d1f76d1c56d1946d,
        0x1636d1326d1016d0d16d0a06d0706d0406d0106cfe06cfb06cf816cf526cf226,
        0xcef36cec46ce956ce676ce386ce0a6cddc6cdae6cd806cd526cd246ccf76ccc9,
        0x6cc9c6cc6f6cc426cc156cbe86cbbc6cb8f6cb636cb376cb0b6cadf6cab36ca8,
        0x76ca5c6ca306ca056c9da6c9af6c9846c9596c92e6c9046c8da6c8af6c8856c8,
        0x5b6c8316c8076c7de6c7b46c78b6c7626c7386c70f6c6e66c6be6c6956c66c6c,
        0x6446c61b6c5f36c5cb6c5a36c57b6c5536c52c6c5046c4dd6c4b66c48e6c4676,
        0xc4406c4196c3f36c3cc6c3a56c37f6c3596c3326c30c6c2e66c2c06c29b6c275,
        0x6c24f6c22a6c2056c1df6c1ba6c1956c1706c14b6c1276c1026c0dd6c0b96c09,
        0x56c0706c04c6c0286c0046bfe16bfbd6bf996bf766bf526bf2f6bf0c6bee96be,
        0xc66bea36be806be5d6be3a6be186bdf56bdd36bdb16bd8f6bd6c6bd4a6bd296b,
        0xd076bce56bcc36bca26bc816bc5f6bc3e6bc1d6bbfc6bbdb6bbba6bb996bb786,
        0xbb586bb376bb176baf66bad66bab66ba966ba766ba566ba366ba176b9f76b9d7,
        0x6b9b86b9986b9796b95a6b93b6b91c6b8fd6b8de6b8bf6b8a06b8826b8636b84,
        0x56b8266b8086b7ea6b7cc6b7ae6b7906b7726b7546b7366b7196b6fb6b6de6b6,
        0xc06b6a36b6866b6696b64c6b62f6b6126b5f56b5d86b5bb6b59f6b5826b5666b,
        0x54a6b52d6b5116b4f56b4d96b4bd6b4a16b4856b4696b44e6b4326b4176b3fb6,
        0xb3e06b3c56b3a96b38e6b3736b3586b33d6b3226b3086b2ed6b2d26b2b86b29d,
        0x6b2836b2686b24e6b2346b21a6b2006b1e66b1cc6b1b26b1986b17f6b1656b14,
        0xb6b1326b1196b0ff6b0e66b0cd6b0b46b09b6b0826b0696b0506b0376b01e6b0,
        0x066afed6afd56afbc6afa46af8c6af736af5b6af436af2b6af136aefb6aee46a,
        0xecc6aeb46ae9c6ae856ae6d6ae566ae3f6ae276ae106adf96ade26adcb6adb46,
        0xad9d6ad866ad706ad596ad426ad2c6ad156acff6ace86acd26acbc6aca66ac90,
        0x6ac7a6ac646ac4e6ac386ac226ac0c6abf76abe16abcc6abb66aba16ab8b6ab7,
        0x66ab616ab4c6ab376ab226ab0d6aaf86aae36aace6aab96aaa56aa906aa7c6aa,
        0x676aa536aa3e6aa2a6aa166aa026a9ee6a9da6a9c66a9b26a99e6a98a6a9766a,
        0x9636a94f6a93c6a9286a9156a9016a8ee6a8db6a8c86a8b46a8a16a88e6a87b6,
        0xa8686a8566a8436a8306a81e6a80b6a7f86a7e66a7d36a7c16a7af6a79d6a78a,
        0x6a7786a7666a7546a7426a7306a71f6a70d6a6fb6a6e96a6d86a6c66a6b56a6a,
        0x36a6926a6816a66f6a65e6a64d6a63c6a62b6a61a6a6096a5f86a5e76a5d76a5,
        0xc66a5b56a5a56a5946a5846a5736a5636a5536a5436a5326a5226a5126a5026a,
        0x4f26a4e26a4d36a4c36a4b36a4a36a4946a4846a4756a4656a4566a4476a4376,
        0xa4286a4196a40a6a3fb6a3ec6a3dd6a3ce6a3bf6a3b06a3a26a3936a3846a376,
        0x6a3676a3596a34b6a33c6a32e6a3206a3126a3036a2f56a2e76a2d96a2cc6a2b,
        0xe6a2b06a2a26a2956a2876a2796a26c6a25e6a2516a2446a2366a2296a21c6a2,
        0x0f6a2026a1f56a1e86a1db6a1ce6a1c16a1b56a1a86a19b6a18f6a1826a1766a,
        0x1696a15d6a1516a1446a1386a12c6a1206a1146a1086a0fc6a0f06a0e46a0d96,
        0xa0cd6a0c16a0b66a0aa6a09f6a0936a0886a07c6a0716a0666a05b6a0506a045,
        0x6a03a6a02f6a0246a0196a00e6a00369ff969fee69fe469fd969fcf69fc469fb,
        0xa69fb069fa569f9b69f9169f8769f7d69f7369f6969f5f69f5569f4b69f4269f,
        0x3869f2f69f2569f1c69f1269f0969eff69ef669eed69ee469edb69ed269ec969,
        0xec069eb769eae69ea569e9c69e9469e8b69e8369e7a69e7269e6969e6169e596,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1069e0969e0169df969df2,
        0x69dea69de369ddb69dd469dcd69dc669dbe69db769db069da969da269d9b69d9,
        0x469d8e69d8769d8069d7969d7369d6c69d6669d5f69d5969d5369d4d69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1d69d1769d1169d0c69d0669d0069cfb69,
        0xcf669cf069ceb69ce669ce169cdb69cd669cd169ccc69cc869cc369cbe69cb96,
        0x9cb569cb069cab69ca769ca369c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6469c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 203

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
        checkHeight grid (reachTick 135 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 203 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 203 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 203 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 203 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 203 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 203 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P203
