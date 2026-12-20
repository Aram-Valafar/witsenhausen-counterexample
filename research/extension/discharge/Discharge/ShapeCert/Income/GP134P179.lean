import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P179

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074bfd74bf674be874bd674bbf74ba274b8174b5b74b2f74aff74aca74a9,
        0x174a5374a10749c97497e7492f748dc748867482b747cd7476b747067469e746,
        0x32745c474553744df74468743f074374742f774277741f674172740ed7406773,
        0xfde73f5473ec973e3d73daf73d2173c9173c0073b6f73add73a4a739b7739227,
        0x388e737f973764736ce73639735a37350d73476733e07334a732b47321e73188,
        0x730f27305c72fc672f3172e9c72e0772d7372cdf72c4b72bb872b2572a9272a0,
        0x07296f728dd7284d727bd7272d7269e7260f72581724f372466723da7234e722,
        0xc272238721ad721247209b7201271f8b71f0371e7d71df771d7171cec71c6871,
        0xbe571b6271adf71a5e719dd7195c718dc7185d717de71760716e371666715e97,
        0x156e714f371478713fe713857130c712947121d711a671130710ba7104570fd0,
        0x70f5c70ee870e7570e0370d9170d2070caf70c3f70bcf70b6070af270a8470a1,
        0x6709a97093d708d170865707fb7079070726706bd70654705ec705847051c704,
        0xb67044f703e9703847031f702ba70256701f37018f7012d700cb70069700076f,
        0xfa76ff466fee66fe876fe286fdc96fd6b6fd0d6fcaf6fc526fbf66fb9a6fb3e6,
        0xfae36fa886fa2d6f9d36f9796f9206f8c76f86e6f8166f7be6f7676f7106f6b9,
        0x6f6636f60d6f5b76f5626f50d6f4b86f4646f4116f3bd6f36a6f3176f2c56f27,
        0x36f2216f1d06f17f6f12e6f0de6f08d6f03e6efee6ef9f6ef506ef026eeb46ee,
        0x666ee196edcb6ed7e6ed326ece66ec9a6ec4e6ec036ebb76eb6d6eb226ead86e,
        0xa8e6ea446e9fb6e9b26e9696e9216e8d86e8906e8496e8016e7ba6e7736e72d6,
        0xe6e66e6a06e65a6e6156e5cf6e58a6e5466e5016e4bd6e4796e4356e3f16e3ae,
        0x6e36b6e3286e2e66e2a36e2616e21f6e1de6e19d6e15b6e11a6e0da6e0996e05,
        0x96e0196dfd96df9a6df5b6df1b6dedd6de9e6de5f6de216dde36dda56dd686dd,
        0x2b6dced6dcb06dc746dc376dbfb6dbbf6db836db476db0c6dad06da956da5a6d,
        0xa206d9e56d9ab6d9716d9376d8fd6d8c36d88a6d8516d8186d7df6d7a76d76e6,
        0xd7366d6fe6d6c66d68e6d6576d61f6d5e86d5b16d57b6d5446d50e6d4d76d4a1,
        0x6d46b6d4356d4006d3cb6d3956d3606d32b6d2f76d2c26d28e6d2596d2256d1f,
        0x16d1be6d18a6d1576d1236d0f06d0bd6d08b6d0586d0256cff36cfc16cf8f6cf,
        0x5d6cf2b6cefa6cec86ce976ce666ce356ce046cdd46cda36cd736cd436cd136c,
        0xce36ccb36cc836cc546cc246cbf56cbc66cb976cb686cb3a6cb0b6cadd6caaf6,
        0xca806ca526ca256c9f76c9c96c99c6c96f6c9416c9146c8e86c8bb6c88e6c862,
        0x6c8356c8096c7dd6c7b16c7856c7596c72e6c7026c6d76c6ac6c6806c6556c62,
        0xb6c6006c5d56c5ab6c5806c5566c52c6c5026c4d86c4ae6c4856c45b6c4326c4,
        0x086c3df6c3b66c38d6c3646c33c6c3136c2ea6c2c26c29a6c2726c24a6c2226c,
        0x1fa6c1d26c1ab6c1836c15c6c1346c10d6c0e66c0bf6c0986c0726c04b6c0256,
        0xbffe6bfd86bfb26bf8c6bf666bf406bf1a6bef46becf6bea96be846be5f6be3a,
        0x6be146bdf06bdcb6bda66bd816bd5d6bd386bd146bcf06bccc6bca76bc846bc6,
        0x06bc3c6bc186bbf56bbd16bbae6bb8b6bb676bb446bb216bafe6badc6bab96ba,
        0x966ba746ba516ba2f6ba0d6b9eb6b9c96b9a76b9856b9636b9416b9206b8fe6b,
        0x8dd6b8bb6b89a6b8796b8586b8376b8166b7f56b7d56b7b46b7946b7736b7536,
        0xb7336b7126b6f26b6d26b6b26b6926b6736b6536b6336b6146b5f56b5d56b5b6,
        0x6b5976b5786b5596b53a6b51b6b4fc6b4de6b4bf6b4a16b4826b4646b4466b42,
        0x76b4096b3eb6b3cd6b3b06b3926b3746b3566b3396b31c6b2fe6b2e16b2c46b2,
        0xa76b2896b26c6b2506b2336b2166b1f96b1dd6b1c06b1a46b1876b16b6b14f6b,
        0x1336b1176b0fb6b0df6b0c36b0a76b08c6b0706b0546b0396b01e6b0026afe76,
        0xafcc6afb16af966af7b6af606af456af2b6af106aef56aedb6aec06aea66ae8c,
        0x6ae716ae576ae3d6ae236ae096adef6add66adbc6ada26ad896ad6f6ad566ad3,
        0xc6ad236ad0a6acf16acd86acbf6aca66ac8d6ac746ac5b6ac426ac2a6ac116ab,
        0xf96abe06abc86abb06ab986ab7f6ab676ab4f6ab376ab206ab086aaf06aad86a,
        0xac16aaa96aa926aa7a6aa636aa4c6aa356aa1d6aa066a9ef6a9d86a9c16a9ab6,
        0xa9946a97d6a9676a9506a9396a9236a90d6a8f66a8e06a8ca6a8b46a89e6a888,
        0x6a8726a85c6a8466a8306a81b6a8056a7f06a7da6a7c56a7af6a79a6a7856a77,
        0x06a75b6a7466a7316a71c6a7076a6f26a6dd6a6c96a6b46a69f6a68b6a6766a6,
        0x626a64e6a63a6a6256a6116a5fd6a5e96a5d56a5c16a5ad6a59a6a5866a5726a,
        0x55f6a54b6a5386a5246a5116a4fe6a4ea6a4d76a4c46a4b16a49e6a48b6a4786,
        0xa4656a4536a4406a42d6a41b6a4086a3f66a3e36a3d16a3bf6a3ad6a39a6a388,
        0x6a3766a3646a3526a3406a32e6a31d6a30b6a2f96a2e86a2d66a2c56a2b36a2a,
        0x26a2916a27f6a26e6a25d6a24c6a23b6a22a6a2196a2086a1f76a1e76a1d66a1,
        0xc56a1b56a1a46a1946a1836a1736a1636a1526a1426a1326a1226a1126a1026a,
        0x0f26a0e26a0d36a0c36a0b36a0a46a0946a0856a0756a0666a0566a0476a0386,
        0xa0296a0196a00a69ffb69fec69fde69fcf69fc069fb169fa369f9469f8569f77,
        0x69f6869f5a69f4c69f3d69f2f69f2169f1369f0569ef769ee969edb69ecd69eb,
        0xf69eb169ea469e9669e8869e7b69e6d69e6069e5369e4569e3869e2b69e1e69e,
        0x1169e0469df769dea69ddd69dd069dc369db669daa69d9d69d9169d8469d7869,
        0xd6b69d5f69d5369d4669d3a69d2e69d2269d1669d0a69cfe69cf269ce669cdb6,
        0x9ccf69cc369cb869cac69ca169c9569c8a69c7f69c7369c6869c5d69c5269c47,
        0x69c3c69c3169c2669c1b69c1069c0669bfb69bf069be669bdb69bd169bc769bb,
        0xc69bb269ba869b9d69b9369b8969b7f69b7569b6b69b6269b5869b4e69b4469b,
        0x3b69b3169b2769b1e69b1569b0b69b0269af969aef69ae669add69ad469acb69,
        0xac269ab969ab069aa869a9f69a9669a8e69a8569a7d69a7469a6c69a6369a5b6,
        0x9a5369a4b69a4369a3a69a3269a2a69a2369a1b69a1369a0b69a03699fc699f4,
        0x699ed699e5699de699d6699cf699c8699c1699ba699b2699ab699a46999e6999,
        0x76999069989699826997c699756996f69968699626995b699556994f69949699,
        0x426993c69936699306992a699256991f69919699136990e6990869903698fd69,
        0x8f8698f2698ed698e8698e3698dd698d8698d3698ce698c9698c5698c0698bb6,
        0x98b6698b2698ad698a9698a4698a06989c69897698936988f6988b6988769883,
        0x6987f6987b6987769873698706986c6986969865698626985e6985b698586985,
        0x4698516984e6984b6984869845698426983f6983d6983a698376983569832698,
        0x306982d6982b69829698276982469822698206981e6981c6981b698196981769,
        0x8156981469812698116980f6980e6980d6980b6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74bff74bf974bef74bdf74bca74bb174b9274b6e74b4574b1774ae574aad74a7,
        0x274a32749ed749a47495774906748b174858747fc7479c74738746d274668745,
        0xfb7458b74519744a47442c743b274335742b774237741b474130740aa7402273,
        0xf9973f0f73e8373df673d6873cd973c4873bb773b2673a9373a007396c738d87,
        0x3843737ae7371973683735ed73557734c17342b73395732ff73268731d27313c,
        0x730a77301172f7b72ee672e5172dbd72d2972c9572c0172b6e72adb72a49729b,
        0x772926728957280472774726e572656725c87253a724ac724207239372308722,
        0x7d721f272168720df7205671fce71f4771ec071e3971db471d2f71caa71c2671,
        0xba371b2071a9e71a1d7199c7191c7189c7181d7179f71721716a471627715ab7,
        0x1530714b57143b713c271349712d071258711e17116b710f47107f7100a70f96,
        0x70f2270eaf70e3c70dca70d5870ce770c7770c0770b9870b2970abb70a4d709e,
        0x070973709077089b70830707c57075b706f17068870620705b870550704e9704,
        0x827041c703b670351702ec7028870224701c17015e700fc7009a700386ffd76f,
        0xf766ff166feb66fe576fdf86fd9a6fd3c6fcde6fc816fc246fbc86fb6c6fb106,
        0xfab56fa5a6fa006f9a66f94c6f8f36f89a6f8426f7ea6f7926f73b6f6e46f68e,
        0x6f6386f5e26f58c6f5376f4e36f48e6f43a6f3e76f3936f3416f2ee6f29c6f24,
        0xa6f1f86f1a76f1566f1066f0b56f0666f0166efc76ef786ef296eedb6ee8d6ee,
        0x3f6edf26eda56ed586ed0c6ecc06ec746ec286ebdd6eb926eb476eafd6eab36e,
        0xa696ea206e9d66e98d6e9456e8fc6e8b46e86c6e8256e7de6e7976e7506e7096,
        0xe6c36e67d6e6376e5f26e5ad6e5686e5236e4df6e49b6e4576e4136e3d06e38d,
        0x6e34a6e3076e2c56e2826e2406e1ff6e1bd6e17c6e13b6e0fa6e0ba6e0796e03,
        0x96dff96dfba6df7a6df3b6defc6debd6de7f6de406de026ddc46dd876dd496dd,
        0x0c6dccf6dc926dc556dc196dbdd6dba16db656db296daee6dab36da786da3d6d,
        0xa026d9c86d98e6d9546d91a6d8e06d8a76d86d6d8346d7fc6d7c36d78a6d7526,
        0xd71a6d6e26d6aa6d6726d63b6d6046d5cd6d5966d55f6d5296d4f26d4bc6d486,
        0x6d4506d41b6d3e56d3b06d37b6d3466d3116d2dc6d2a86d2736d23f6d20b6d1d,
        0x86d1a46d1706d13d6d10a6d0d76d0a46d0716d03f6d00c6cfda6cfa86cf766cf,
        0x446cf136cee16ceb06ce7f6ce4e6ce1d6cdec6cdbb6cd8b6cd5b6cd2b6ccfb6c,
        0xccb6cc9b6cc6b6cc3c6cc0d6cbde6cbaf6cb806cb516cb226caf46cac66ca976,
        0xca696ca3b6ca0e6c9e06c9b36c9856c9586c92b6c8fe6c8d16c8a46c8786c84b,
        0x6c81f6c7f36c7c76c79b6c76f6c7436c7186c6ec6c6c16c6966c66b6c6406c61,
        0x56c5eb6c5c06c5966c56b6c5416c5176c4ed6c4c36c4996c4706c4466c41d6c3,
        0xf46c3cb6c3a26c3796c3506c3276c2ff6c2d66c2ae6c2866c25e6c2366c20e6c,
        0x1e66c1be6c1976c16f6c1486c1216c0fa6c0d36c0ac6c0856c05e6c0386c0116,
        0xbfeb6bfc56bf9f6bf796bf536bf2d6bf076bee26bebc6be976be716be4c6be27,
        0x6be026bddd6bdb86bd946bd6f6bd4a6bd266bd026bcde6bcb96bc956bc726bc4,
        0xe6bc2a6bc066bbe36bbc06bb9c6bb796bb566bb336bb106baed6baca6baa86ba,
        0x856ba636ba406ba1e6b9fc6b9da6b9b86b9966b9746b9526b9316b90f6b8ed6b,
        0x8cc6b8ab6b88a6b8696b8486b8276b8066b7e56b7c46b7a46b7836b7636b7436,
        0xb7226b7026b6e26b6c26b6a26b6836b6636b6436b6246b6046b5e56b5c66b5a6,
        0x6b5876b5686b5496b52a6b50c6b4ed6b4ce6b4b06b4916b4736b4556b4376b41,
        0x86b3fa6b3dc6b3be6b3a16b3836b3656b3486b32a6b30d6b2ef6b2d26b2b56b2,
        0x986b27b6b25e6b2416b2246b2086b1eb6b1ce6b1b26b1966b1796b15d6b1416b,
        0x1256b1096b0ed6b0d16b0b56b0996b07e6b0626b0476b02b6b0106aff56afda6,
        0xafbe6afa36af886af6d6af536af386af1d6af036aee86aece6aeb36ae996ae7f,
        0x6ae646ae4a6ae306ae166adfc6ade36adc96adaf6ad956ad7c6ad626ad496ad3,
        0x06ad166acfd6ace46accb6acb26ac996ac806ac686ac4f6ac366ac1e6ac056ab,
        0xed6abd46abbc6aba46ab8c6ab736ab5b6ab436ab2c6ab146aafc6aae46aacd6a,
        0xab56aa9d6aa866aa6f6aa576aa406aa296aa126a9fb6a9e46a9cd6a9b66a99f6,
        0xa9896a9726a95b6a9456a92e6a9186a9026a8eb6a8d56a8bf6a8a96a8936a87d,
        0x6a8676a8516a83b6a8266a8106a7fa6a7e56a7cf6a7ba6a7a56a78f6a77a6a76,
        0x56a7506a73b6a7266a7116a6fc6a6e86a6d36a6be6a6aa6a6956a6816a66c6a6,
        0x586a6446a62f6a61b6a6076a5f36a5df6a5cb6a5b76a5a46a5906a57c6a5696a,
        0x5556a5416a52e6a51b6a5076a4f46a4e16a4ce6a4bb6a4a86a4956a4826a46f6,
        0xa45c6a4496a4376a4246a4126a3ff6a3ed6a3da6a3c86a3b66a3a36a3916a37f,
        0x6a36d6a35b6a3496a3376a3266a3146a3026a2f16a2df6a2cd6a2bc6a2ab6a29,
        0x96a2886a2776a2666a2546a2436a2326a2216a2116a2006a1ef6a1de6a1ce6a1,
        0xbd6a1ac6a19c6a18c6a17b6a16b6a15b6a14a6a13a6a12a6a11a6a10a6a0fa6a,
        0x0ea6a0db6a0cb6a0bb6a0ab6a09c6a08c6a07d6a06d6a05e6a04f6a03f6a0306,
        0xa0216a0126a00369ff469fe569fd669fc769fb969faa69f9b69f8d69f7e69f70,
        0x69f6169f5369f4469f3669f2869f1a69f0c69efe69ef069ee269ed469ec669eb,
        0x869eaa69e9d69e8f69e8269e7469e6769e5969e4c69e3f69e3169e2469e1769e,
        0x0a69dfd69df069de369dd669dc969dbd69db069da369d9769d8a69d7e69d7169,
        0xd6569d5969d4c69d4069d3469d2869d1c69d1069d0469cf869cec69ce169cd56,
        0x9cc969cbe69cb269ca769c9b69c9069c8469c7969c6e69c6369c5769c4c69c41,
        0x69c3669c2c69c2169c1669c0b69c0069bf669beb69be169bd669bcc69bc169bb,
        0x769bad69ba369b9869b8e69b8469b7a69b7069b6669b5d69b5369b4969b3f69b,
        0x3669b2c69b2369b1969b1069b0769afd69af469aeb69ae269ad969ad069ac769,
        0xabe69ab569aac69aa369a9b69a9269a8969a8169a7869a7069a6869a5f69a576,
        0x9a4f69a4769a3e69a3669a2e69a2669a1f69a1769a0f69a0769a00699f8699f0,
        0x699e9699e2699da699d3699cc699c4699bd699b6699af699a8699a16999a6999,
        0x36998c699866997f69978699726996b699656995f69958699526994c69946699,
        0x3f69939699336992d69928699226991c69916699106990b6990569900698fa69,
        0x8f5698f0698ea698e5698e0698db698d6698d1698cc698c7698c2698bd698b96,
        0x98b4698b0698ab698a7698a26989e6989969895698916988d698896988569881,
        0x6987d6987969875698726986e6986a6986769863698606985c69859698566985,
        0x3698506984c698496984769844698416983e6983b69839698366983369831698,
        0x2f6982c6982a698286982569823698216981f6981d6981b6981a698186981669,
        0x8156981369812698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 179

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
        checkHeight grid (reachTick 134 179) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 179 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 134 179 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 179 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 179 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 134 179 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 179 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 179 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 179 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 179 :=
    (Slice.join 137663
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 179 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P179
