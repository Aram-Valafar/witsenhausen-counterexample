import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abdd7ab747aac87a9de7a8ba7a7687a5e47a43f7a27a7a09c79ea979ca,
        0xb79aa1798907967b79467792537904478e3878c3178a3178839786477845d782,
        0x7b780a277ed177d0877b467798d777dd7763577493772fb7716876fde76e5a76,
        0xcdd76b68769f87688f7672c765d07647976327761db7609575f5475e1875ce07,
        0x5bae75a80759587583375712755f6754de753ca752b9751ad750a474f9e74e9d,
        0x74d9e74ca374bab74ab6749c4748d6747ea747017461b7453874457743797429,
        0xe741c4740ee7401a73f4873e7873dab73ce073c1773b5073a8b739c873907738,
        0x487378b736d0736177355f734a9733f67334373293731e4731367308a72fe072,
        0xf3772e9072dea72d4672ca372c0172b6172ac272a2572989728ee72854727bc7,
        0x27247268e725fa72566724d472442723b27232372295722087217c720f172067,
        0x71fdf71f5771ed071e4a71dc571d4171cbe71c3c71bba71b3a71aba71a3c719b,
        0xe71941718c57184a717cf71756716dd71665715ed71577715017148c71417713,
        0xa471331712bf7124d711dc7116c710fd7108e7102070fb270f4670ed970e6e70,
        0xe0370d9870d2f70cc670c5d70bf570b8e70b2770ac170a5b709f6709927092e7,
        0x08ca7086770805707a370742706e17068170621705c27056370505704a77044a,
        0x703ed7039070335702d97027e70224701ca7017070117700be700667000e6ffb,
        0x66ff5f6ff096feb26fe5d6fe076fdb26fd5e6fd096fcb66fc626fc0f6fbbc6fb,
        0x6a6fb186fac76fa766fa256f9d46f9846f9356f8e56f8966f8486f7f96f7ac6f,
        0x75e6f7116f6c46f6776f62b6f5df6f5936f5486f4fd6f4b26f4686f41e6f3d46,
        0xf38b6f3426f2f96f2b16f2686f2206f1d96f1926f14b6f1046f0bd6f0776f031,
        0x6efec6efa66ef616ef1d6eed86ee946ee506ee0c6edc96ed866ed436ed006ecb,
        0xe6ec7c6ec3a6ebf86ebb76eb766eb356eaf46eab46ea746ea346e9f46e9b56e9,
        0x766e9376e8f86e8b96e87b6e83d6e7ff6e7c26e7846e7476e70a6e6ce6e6916e,
        0x6556e6196e5dd6e5a26e5666e52b6e4f06e4b56e47b6e4416e4066e3cd6e3936,
        0xe3596e3206e2e76e2ae6e2756e23d6e2046e1cc6e1946e15d6e1256e0ee6e0b6,
        0x6e07f6e0496e0126dfdc6dfa56df6f6df396df046dece6de996de646de2f6ddf,
        0xa6ddc56dd916dd5c6dd286dcf46dcc06dc8d6dc596dc266dbf36dbc06db8d6db,
        0x5b6db286daf66dac46da926da606da2e6d9fd6d9cb6d99a6d9696d9386d9076d,
        0x8d76d8a66d8766d8466d8166d7e66d7b76d7876d7586d7296d6fa6d6cb6d69c6,
        0xd66d6d63f6d6106d5e26d5b46d5866d5586d52b6d4fd6d4d06d4a36d4766d449,
        0x6d41c6d3ef6d3c36d3966d36a6d33e6d3126d2e66d2ba6d28e6d2636d2386d20,
        0xc6d1e16d1b66d18b6d1616d1366d10c6d0e16d0b76d08d6d0636d0396d00f6cf,
        0xe66cfbc6cf936cf6a6cf416cf186ceef6cec66ce9d6ce756ce4c6ce246cdfc6c,
        0xdd46cdac6cd846cd5d6cd356cd0d6cce66ccbf6cc986cc716cc4a6cc236cbfc6,
        0xcbd66cbaf6cb896cb636cb3c6cb166caf06cacb6caa56ca7f6ca5a6ca346ca0f,
        0x6c9ea6c9c56c9a06c97b6c9566c9326c90d6c8e96c8c46c8a06c87c6c8586c83,
        0x46c8106c7ec6c7c86c7a56c7816c75e6c73b6c7186c6f56c6d26c6af6c68c6c6,
        0x696c6476c6246c6026c5e06c5bd6c59b6c5796c5576c5366c5146c4f26c4d16c,
        0x4af6c48e6c46d6c44c6c42a6c4096c3e96c3c86c3a76c3866c3666c3456c3256,
        0xc3056c2e56c2c56c2a56c2856c2656c2456c2256c2066c1e66c1c76c1a86c188,
        0x6c1696c14a6c12b6c10c6c0ee6c0cf6c0b06c0926c0736c0556c0376c0186bff,
        0xa6bfdc6bfbe6bfa06bf826bf656bf476bf2a6bf0c6beef6bed16beb46be976be,
        0x7a6be5d6be406be236be066bdea6bdcd6bdb16bd946bd786bd5b6bd3f6bd236b,
        0xd076bceb6bccf6bcb36bc976bc7c6bc606bc456bc296bc0e6bbf36bbd76bbbc6,
        0xbba16bb866bb6b6bb506bb366bb1b6bb006bae66bacb6bab16ba966ba7c6ba62,
        0x6ba486ba2e6ba146b9fa6b9e06b9c66b9ad6b9936b9796b9606b9466b92d6b91,
        0x46b8fb6b8e26b8c86b8af6b8976b87e6b8656b84c6b8346b81b6b8036b7ea6b7,
        0xd26b7b96b7a16b7896b7716b7596b7416b7296b7116b6f96b6e26b6ca6b6b36b,
        0x69b6b6846b66c6b6556b63e6b6276b6106b5f96b5e26b5cb6b5b46b59d6b5866,
        0xb5706b5596b5436b52c6b5166b5006b4e96b4d36b4bd6b4a76b4916b47b6b465,
        0x6b44f6b43a6b4246b40e6b3f96b3e36b3ce6b3b96b3a36b38e6b3796b3646b34,
        0xf6b33a6b3256b3106b2fb6b2e66b2d26b2bd6b2a96b2946b2806b26b6b2576b2,
        0x436b22f6b21a6b2066b1f26b1de6b1cb6b1b76b1a36b18f6b17c6b1686b1556b,
        0x1416b12e6b11a6b1076b0f46b0e16b0ce6b0bb6b0a86b0956b0826b06f6b05c6,
        0xb04a6b0376b0246b0126afff6afed6afdb6afc86afb66afa46af926af806af6e,
        0x6af5c6af4a6af386af276af156af036aef26aee06aecf6aebd6aeac6ae9b6ae8,
        0x96ae786ae676ae566ae456ae346ae236ae126ae016adf16ade06adcf6adbf6ad,
        0xae6ad9e6ad8e6ad7d6ad6d6ad5d6ad4d6ad3c6ad2c6ad1c6ad0d6acfd6aced6a,
        0xcdd6accd6acbe6acae6ac9e6ac8f6ac806ac706ac616ac526ac426ac336ac246,
        0xac156ac066abf76abe86abd96abcb6abbc6abad6ab9f6ab906ab826ab736ab65,
        0x6ab566ab486ab3a6ab2c6ab1e6ab0f6ab016aaf46aae66aad86aaca6aabc6aaa,
        0xf6aaa16aa936aa866aa786aa6b6aa5e6aa506aa436aa366aa296aa1c6aa0f6aa,
        0x026a9f56a9e86a9db6a9ce6a9c16a9b56a9a86a99c6a98f6a9836a9766a96a6a,
        0x95e6a9516a9456a9396a92d6a9216a9156a9096a8fd6a8f26a8e66a8da6a8cf6,
        0xa8c36a8b76a8ac6a8a06a8956a88a6a87f6a8736a8686a85d6a8526a8476a83c,
        0x6a8316a8266a81c6a8116a8066a7fc6a7f16a7e66a7dc6a7d26a7c76a7bd6a7b,
        0x36a7a86a79e6a7946a78a6a7806a7766a76c6a7636a7596a74f6a7456a73c6a7,
        0x326a7296a71f6a7166a70d6a7036a6fa6a6f16a6e86a6df6a6d66a6cd6a6c46a,
        0x6bb6a6b26a6a96a6a16a6986a6906a6876a67f6a6766a66e6a6656a65d6a6556,
        0xa64d6a6456a63d6a6356a62d6a6256a61d6a6156a60d6a6066a5fe6a5f76a5ef,
        0x6a5e86a5e06a5d96a5d26a5ca6a5c36a5bc6a5b56a5ae6a5a76a5a06a5996a59,
        0x36a58c6a5856a57e6a5786a5716a56b6a5646a55e6a5586a5526a54b6a5456a5,
        0x3f6a5396a5336a52d6a5276a5226a51c6a5166a5106a50b6a5056a5006a4fa6a,
        0x4f56a4f06a4eb6a4e56a4e06a4db6a4d66a4d16a4cc6a4c76a4c36a4be6a4b96,
        0xa4b56a4b06a4ab6a4a76a4a36a49e6a49a6a4966a4926a48d6a4896a4856a481,
        0x6a47e6a47a6a4766a4726a46f6a46b6a4676a4646a4616a45d6a45a6a4576a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43f6a43c6a4396a4376a4346a4326a4,
        0x2f6a42d6a42b6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4196a4176a,
        0x4156a4146a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abee7aba87ab1e7aa527a94a7a80f7a6a47a50f7a3597a18779f9f79da679ba,
        0x279995797817956d793597914778f3a78d3078b2d789317873d7854f78369781,
        0x8b77fb677de977c2477a67778b27770677561773c57722f770a176f1a76d9a76,
        0xc2176aae76942767dc7667c76523763ce762807613775ff375eb475d7b75c467,
        0x5b16759eb758c4757a17568375569754537534075232751277502074f1d74e1c,
        0x74d2074c2674b3074a3d7494c7485f747757468d745a9744c7743e77430b7423,
        0x0741587408373fb073edf73e1173d4573c7b73bb373aed73a2973967738a7737,
        0xe97372d73673735bb735047344f7339c732ea7323b7318c730e07303572f8b72,
        0xee372e3d72d9872cf472c5272bb172b1172a73729d67293b728a172807727707,
        0x26d972644725b07251d7248b723fa7236a722dc7224e721c272136720ac72023,
        0x71f9a71f1371e8d71e0771d8371cff71c7d71bfb71b7a71afa71a7b719fd7197,
        0xf71903718877180c7179271719716a071629715b27153c714c671451713dd713,
        0x6a712f87128671215711a471134710c57105770fe970f7c70f0f70ea370e3870,
        0xdcd70d6370cfa70c9170c2970bc170b5a70af470a8e70a29709c470960708fc7,
        0x089970836707d47077370711706b170651705f17059270534704d6704787041b,
        0x703bf7036270307702ac70251701f67019d70143700ea700927003a6ffe26ff8,
        0xb6ff346fedd6fe876fe326fddd6fd886fd336fcdf6fc8c6fc396fbe66fb936fb,
        0x416faef6fa9e6fa4d6f9fd6f9ac6f95d6f90d6f8be6f86f6f8216f7d26f7856f,
        0x7376f6ea6f69d6f6516f6056f5b96f56e6f5226f4d86f48d6f4436f3f96f3b06,
        0xf3666f31d6f2d56f28c6f2446f1fd6f1b56f16e6f1276f0e16f09a6f0546f00e,
        0x6efc96ef846ef3f6eefa6eeb66ee726ee2e6edea6eda76ed646ed216ecdf6ec9,
        0xd6ec5b6ec196ebd76eb966eb556eb146ead46ea946ea546ea146e9d46e9956e9,
        0x566e9176e8d96e89a6e85c6e81e6e7e16e7a36e7666e7296e6ec6e6b06e6736e,
        0x6376e5fb6e5bf6e5846e5496e50e6e4d36e4986e45e6e4236e3e96e3b06e3766,
        0xe33d6e3036e2ca6e2926e2596e2206e1e86e1b06e1786e1416e1096e0d26e09b,
        0x6e0646e02d6dff76dfc06df8a6df546df1e6dee96deb36de7e6de496de146ddd,
        0xf6ddab6dd766dd426dd0e6dcda6dca76dc736dc406dc0c6dbd96dba76db746db,
        0x416db0f6dadd6daab6da796da476da156d9e46d9b36d9826d9516d9206d8ef6d,
        0x8bf6d88e6d85e6d82e6d7fe6d7ce6d79f6d76f6d7406d7116d6e26d6b36d6846,
        0xd6566d6276d5f96d5cb6d59d6d56f6d5426d5146d4e76d4b96d48c6d45f6d432,
        0x6d4056d3d96d3ac6d3806d3546d3286d2fc6d2d06d2a46d2796d24d6d2226d1f,
        0x76d1cc6d1a16d1766d14b6d1216d0f66d0cc6d0a26d0786d04e6d0246cffb6cf,
        0xd16cfa86cf7e6cf556cf2c6cf036ceda6ceb26ce896ce616ce386ce106cde86c,
        0xdc06cd986cd706cd496cd216ccfa6ccd26ccab6cc846cc5d6cc366cc106cbe96,
        0xcbc26cb9c6cb766cb4f6cb296cb036cade6cab86ca926ca6d6ca476ca226c9fc,
        0x6c9d76c9b26c98d6c9696c9446c91f6c8fb6c8d66c8b26c88e6c86a6c8466c82,
        0x26c7fe6c7da6c7b76c7936c7706c74c6c7296c7066c6e36c6c06c69d6c67b6c6,
        0x586c6366c6136c5f16c5cf6c5ac6c58a6c5686c5476c5256c5036c4e16c4c06c,
        0x49f6c47d6c45c6c43b6c41a6c3f96c3d86c3b76c3976c3766c3566c3356c3156,
        0xc2f56c2d56c2b56c2956c2756c2556c2356c2166c1f66c1d76c1b76c1986c179,
        0x6c15a6c13b6c11c6c0fd6c0de6c0c06c0a16c0826c0646c0466c0276c0096bfe,
        0xb6bfcd6bfaf6bf916bf746bf566bf386bf1b6befd6bee06bec36bea66be886be,
        0x6b6be4e6be326be156bdf86bddb6bdbf6bda26bd866bd6a6bd4d6bd316bd156b,
        0xcf96bcdd6bcc16bca56bc8a6bc6e6bc526bc376bc1c6bc006bbe56bbca6bbaf6,
        0xbb946bb796bb5e6bb436bb286bb0d6baf36bad86babe6baa46ba896ba6f6ba55,
        0x6ba3b6ba216ba076b9ed6b9d36b9b96b9a06b9866b96d6b9536b93a6b9206b90,
        0x76b8ee6b8d56b8bc6b8a36b88a6b8716b8596b8406b8276b80f6b7f66b7de6b7,
        0xc66b7ad6b7956b77d6b7656b74d6b7356b71d6b7056b6ee6b6d66b6be6b6a76b,
        0x68f6b6786b6616b6496b6326b61b6b6046b5ed6b5d66b5bf6b5a86b5926b57b6,
        0xb5646b54e6b5376b5216b50b6b4f46b4de6b4c86b4b26b49c6b4866b4706b45a,
        0x6b4446b42f6b4196b4046b3ee6b3d96b3c36b3ae6b3996b3836b36e6b3596b34,
        0x46b32f6b31a6b3066b2f16b2dc6b2c76b2b36b29e6b28a6b2756b2616b24d6b2,
        0x396b2256b2106b1fc6b1e86b1d56b1c16b1ad6b1996b1856b1726b15e6b14b6b,
        0x1376b1246b1116b0fd6b0ea6b0d76b0c46b0b16b09e6b08b6b0786b0666b0536,
        0xb0406b02e6b01b6b0096aff66afe46afd26afbf6afad6af9b6af896af776af65,
        0x6af536af416af2f6af1e6af0c6aefa6aee96aed76aec66aeb56aea36ae926ae8,
        0x16ae706ae5e6ae4d6ae3c6ae2c6ae1b6ae0a6adf96ade86add86adc76adb76ad,
        0xa66ad966ad856ad756ad656ad556ad456ad346ad246ad146ad056acf56ace56a,
        0xcd56acc56acb66aca66ac976ac876ac786ac696ac596ac4a6ac3b6ac2c6ac1d6,
        0xac0e6abff6abf06abe16abd26abc36abb56aba66ab976ab896ab7a6ab6c6ab5e,
        0x6ab4f6ab416ab336ab256ab176ab086aafa6aaed6aadf6aad16aac36aab56aaa,
        0x86aa9a6aa8d6aa7f6aa726aa646aa576aa4a6aa3c6aa2f6aa226aa156aa086a9,
        0xfb6a9ee6a9e16a9d56a9c86a9bb6a9af6a9a26a9956a9896a97d6a9706a9646a,
        0x9586a94b6a93f6a9336a9276a91b6a90f6a9036a8f76a8ec6a8e06a8d46a8c96,
        0xa8bd6a8b26a8a66a89b6a88f6a8846a8796a86e6a8636a8586a84d6a8426a837,
        0x6a82c6a8216a8166a80b6a8016a7f66a7ec6a7e16a7d76a7cc6a7c26a7b86a7a,
        0xe6a7a36a7996a78f6a7856a77b6a7716a7686a75e6a7546a74a6a7416a7376a7,
        0x2e6a7246a71b6a7116a7086a6ff6a6f66a6ec6a6e36a6da6a6d16a6c86a6bf6a,
        0x6b76a6ae6a6a56a69c6a6946a68b6a6836a67a6a6726a66a6a6616a6596a6516,
        0xa6496a6416a6396a6316a6296a6216a6196a6116a60a6a6026a5fa6a5f36a5eb,
        0x6a5e46a5dd6a5d56a5ce6a5c76a5c06a5b96a5b26a5ab6a5a46a59d6a5966a58,
        0xf6a5886a5826a57b6a5756a56e6a5686a5616a55b6a5556a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5246a51f6a5196a5136a50e6a5086a5036a4fd6a4f86a,
        0x4f26a4ed6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c56a4c06a4bc6a4b76,
        0xa4b26a4ae6a4a96a4a56a4a06a49c6a4986a4946a4906a48b6a4876a4836a47f,
        0x6a47c6a4786a4746a4706a46d6a4696a4666a4626a45f6a45c6a4586a4556a45,
        0x26a44f6a44c6a4496a4466a4436a4406a43d6a43b6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40f6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 203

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
        checkHeight grid (reachTick 137 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 203 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 203 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 203 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 203 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 203 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 203 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P203
