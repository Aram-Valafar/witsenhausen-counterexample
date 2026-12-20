import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P187

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076bfb76bec76bd376bb076b8476b4e76b0f76ac776a7676a1c769ba7695,
        0x1768df76866767e67675f766d276640765a77650976466763c07631476264761,
        0xb1760fa7604075f8475ec475e0375d3f75c7a75bb375aeb75a21759577588c75,
        0x7bf756f375626755597548b753be752f175224751577508b74fbe74ef374e287,
        0x4d5e74c9474bcc74b0374a3c74976748b1747ed7472974667745a6744e574426,
        0x74368742ab741f0741357407b73fc373f0c73e5673da173ced73c3b73b8973ad,
        0x973a2a7397c738cf7382473779736d07362873581734db7343673393732f0732,
        0x4f731ae7310f7307172fd472f3872e9d72e0372d6a72cd272c3b72ba572b1072,
        0xa7c729e972957728c672836727a7727197268c725ff72574724e972460723d77,
        0x234f722c872242721bc72138720b47203171faf71f2e71ead71e2e71daf71d31,
        0x71cb371c3771bbb71b4071ac671a4c719d37195b718e37186c717f6717817170,
        0xc7169871625715b271540714ce7145e713ed7137e7130f712a171233711c6711,
        0x59710ed710827101770fad70f4370eda70e7270e0a70da370d3c70cd570c7070,
        0xc0a70ba670b4170ade70a7b70a18709b670954708f37089270832707d2707737,
        0x0714706b670658705fb7059e70541704e57048a7042e703d4703797031f702c6,
        0x7026d70214701bc701647010d700b670060700096ffb46ff5e6ff096feb56fe6,
        0x06fe0c6fdb96fd666fd136fcc16fc6f6fc1d6fbcc6fb7b6fb2a6fada6fa8a6fa,
        0x3b6f9eb6f99d6f94e6f9006f8b26f8656f8176f7ca6f77e6f7326f6e66f69a6f,
        0x64f6f6046f5b96f56f6f5256f4db6f4926f4486f4006f3b76f36f6f3276f2df6,
        0xf2986f2516f20a6f1c36f17d6f1376f0f16f0ac6f0666f0226efdd6ef986ef54,
        0x6ef106eecd6ee8a6ee466ee046edc16ed7f6ed3d6ecfb6ecb96ec786ec376ebf,
        0x66ebb56eb756eb356eaf56eab56ea766ea366e9f86e9b96e97a6e93c6e8fe6e8,
        0xc06e8826e8456e8086e7cb6e78e6e7526e7156e6d96e69d6e6626e6266e5eb6e,
        0x5b06e5756e53a6e5006e4c66e48c6e4526e4186e3df6e3a56e36c6e3336e2fb6,
        0xe2c26e28a6e2526e21a6e1e26e1ab6e1736e13c6e1056e0cf6e0986e0616e02b,
        0x6dff56dfbf6df8a6df546df1f6dee96deb46de806de4b6de166dde26ddae6dd7,
        0xa6dd466dd136dcdf6dcac6dc796dc466dc136dbe06dbae6db7b6db496db176da,
        0xe56dab36da826da506da1f6d9ee6d9bd6d98c6d95c6d92b6d8fb6d8cb6d89b6d,
        0x86b6d83b6d80b6d7dc6d7ad6d77e6d74f6d7206d6f16d6c26d6946d6666d6376,
        0xd6096d5dc6d5ae6d5806d5536d5256d4f86d4cb6d49e6d4716d4456d4186d3ec,
        0x6d3c06d3936d3676d33c6d3106d2e46d2b96d28d6d2626d2376d20c6d1e16d1b,
        0x76d18c6d1626d1376d10d6d0e36d0b96d08f6d0656d03c6d0126cfe96cfc06cf,
        0x976cf6d6cf456cf1c6cef36cecb6cea26ce7a6ce526ce2a6ce026cdda6cdb26c,
        0xd8a6cd636cd3c6cd146cced6ccc66cc9f6cc786cc516cc2b6cc046cbde6cbb86,
        0xcb916cb6b6cb456cb206cafa6cad46caaf6ca896ca646ca3f6ca196c9f46c9cf,
        0x6c9ab6c9866c9616c93d6c9186c8f46c8d06c8ac6c8886c8646c8406c81c6c7f,
        0x96c7d56c7b26c78e6c76b6c7486c7256c7026c6df6c6bd6c69a6c6776c6556c6,
        0x336c6106c5ee6c5cc6c5aa6c5886c5666c5456c5236c5026c4e06c4bf6c49d6c,
        0x47c6c45b6c43a6c4196c3f96c3d86c3b76c3976c3766c3566c3366c3166c2f56,
        0xc2d56c2b66c2966c2766c2566c2376c2176c1f86c1d96c1b96c19a6c17b6c15c,
        0x6c13d6c11e6c1006c0e16c0c36c0a46c0866c0676c0496c02b6c00d6bfef6bfd,
        0x16bfb36bf956bf786bf5a6bf3d6bf1f6bf026bee56bec86beaa6be8d6be716be,
        0x546be376be1a6bdfe6bde16bdc56bda86bd8c6bd706bd536bd376bd1b6bcff6b,
        0xce46bcc86bcac6bc906bc756bc596bc3e6bc236bc076bbec6bbd16bbb66bb9b6,
        0xbb806bb656bb4b6bb306bb156bafb6bae06bac66baac6ba916ba776ba5d6ba43,
        0x6ba296ba0f6b9f66b9dc6b9c26b9a96b98f6b9766b95c6b9436b92a6b9116b8f,
        0x76b8de6b8c56b8ad6b8946b87b6b8626b84a6b8316b8196b8006b7e86b7d06b7,
        0xb76b79f6b7876b76f6b7576b73f6b7276b7106b6f86b6e06b6c96b6b16b69a6b,
        0x6836b66b6b6546b63d6b6266b60f6b5f86b5e16b5ca6b5b46b59d6b5866b5706,
        0xb5596b5436b52c6b5166b5006b4ea6b4d46b4be6b4a86b4926b47c6b4666b450,
        0x6b43b6b4256b40f6b3fa6b3e56b3cf6b3ba6b3a56b38f6b37a6b3656b3506b33,
        0xb6b3276b3126b2fd6b2e86b2d46b2bf6b2ab6b2966b2826b26e6b2596b2456b2,
        0x316b21d6b2096b1f56b1e16b1cd6b1b96b1a66b1926b17f6b16b6b1586b1446b,
        0x1316b11d6b10a6b0f76b0e46b0d16b0be6b0ab6b0986b0856b0736b0606b04d6,
        0xb03b6b0286b0166b0036aff16afdf6afcc6afba6afa86af966af846af726af60,
        0x6af4e6af3d6af2b6af196af086aef66aee46aed36aec26aeb06ae9f6ae8e6ae7,
        0xd6ae6c6ae5b6ae4a6ae396ae286ae176ae066adf66ade56add46adc46adb36ad,
        0xa36ad936ad826ad726ad626ad526ad426ad326ad226ad126ad026acf26ace26a,
        0xcd36acc36acb36aca46ac946ac856ac766ac666ac576ac486ac396ac2a6ac1b6,
        0xac0c6abfd6abee6abdf6abd06abc26abb36aba46ab966ab876ab796ab6a6ab5c,
        0x6ab4e6ab406ab326ab236ab156ab076aaf96aaec6aade6aad06aac26aab56aaa,
        0x76aa996aa8c6aa7e6aa716aa646aa566aa496aa3c6aa2f6aa226aa156aa086a9,
        0xfb6a9ee6a9e16a9d46a9c86a9bb6a9ae6a9a26a9956a9896a97c6a9706a9646a,
        0x9586a94b6a93f6a9336a9276a91b6a90f6a9046a8f86a8ec6a8e06a8d56a8c96,
        0xa8be6a8b26a8a76a89b6a8906a8856a87a6a86e6a8636a8586a84d6a8426a837,
        0x6a82d6a8226a8176a80c6a8026a7f76a7ed6a7e26a7d86a7cd6a7c36a7b96a7a,
        0xf6a7a46a79a6a7906a7866a77c6a7726a7696a75f6a7556a74b6a7426a7386a7,
        0x2f6a7256a71c6a7136a7096a7006a6f76a6ee6a6e56a6dc6a6d36a6ca6a6c16a,
        0x6b86a6af6a6a76a69e6a6956a68d6a6846a67c6a6736a66b6a6636a65b6a6526,
        0xa64a6a6426a63a6a6326a62a6a6226a61b6a6136a60b6a6046a5fc6a5f56a5ed,
        0x6a5e66a5de6a5d76a5d06a5c86a5c16a5ba6a5b36a5ac6a5a56a59e6a5986a59,
        0x16a58a6a5836a57d6a5766a5706a5696a5636a55d6a5566a5506a54a6a5446a5,
        0x3e6a5386a5326a52c6a5266a5206a51b6a5156a50f6a50a6a5046a4ff6a4f96a,
        0x4f46a4ef6a4ea6a4e46a4df6a4da6a4d56a4d06a4cb6a4c76a4c26a4bd6a4b86,
        0xa4b46a4af6a4ab6a4a66a4a26a49e6a4996a4956a4916a48d6a4896a4856a481,
        0x6a47d6a4796a4756a4726a46e6a46b6a4676a4646a4606a45d6a4596a4566a45,
        0x36a4506a44d6a44a6a4476a4446a4416a43e6a43c6a4396a4366a4346a4316a4,
        0x2f6a42d6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4136a4126a4116a40f6a40e6a40d6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76bfd76bf376be076bc276b9a76b6976b2f76aeb76a9e76a49769eb769857691,
        0x8768a276826767a27671976689765f376558764b77641376369762bb7620a761,
        0x557609d75fe175f2475e6375da175cdc75c1675b4f75a86759bc758f17582575,
        0x7597568c755bf754f175424753577528a751bd750f07502474f5874e8d74dc27,
        0x4cf874c2f74b6774a9f749d9749137484e7478a746c8746067454574485743c7,
        0x743097424d74192740d87401f73f6773eb073dfb73d4773c9473be273b3173a8,
        0x1739d37392573879737ce737247367c735d47352e73488733e4733417329f731,
        0xfe7315e730c07302272f8572eea72e4f72db672d1d72c8672bf072b5a72ac672,
        0xa32729a07290e7287e727ee72760726d272645725b97252e724a47241b723937,
        0x230b72284721ff7217a720f67207271ff071f6e71eed71e6d71dee71d7071cf2,
        0x71c7571bf971b7d71b0371a8971a0f719977191f718a871831717bb71746716d,
        0x27165e715eb71579715077149671425713b571346712d87126a711fc7118f711,
        0x23710b77104c70fe270f7870f0f70ea670e3e70dd670d6f70d0870ca270c3d70,
        0xbd870b7370b0f70aac70a49709e77098570923708c27086270802707a3707447,
        0x06e57068770629705cc7056f70513704b77045c70401703a67034c702f370299,
        0x70241701e87019070139700e17008b700346ffde6ff896ff346fedf6fe8a6fe3,
        0x66fde36fd8f6fd3c6fcea6fc986fc466fbf46fba36fb536fb026fab26fa626fa,
        0x136f9c46f9756f9276f8d96f88b6f83e6f7f16f7a46f7586f70c6f6c06f6746f,
        0x6296f5df6f5946f54a6f5006f4b66f46d6f4246f3db6f3936f34b6f3036f2bb6,
        0xf2746f22d6f1e66f1a06f15a6f1146f0ce6f0896f0446efff6efbb6ef766ef32,
        0x6eeef6eeab6ee686ee256ede26eda06ed5e6ed1c6ecda6ec986ec576ec166ebd,
        0x66eb956eb556eb156ead56ea956ea566ea176e9d86e9996e95b6e91d6e8df6e8,
        0xa16e8646e8266e7e96e7ac6e7706e7336e6f76e6bb6e67f6e6446e6086e5cd6e,
        0x5926e5586e51d6e4e36e4a96e46f6e4356e3fb6e3c26e3896e3506e3176e2df6,
        0xe2a66e26e6e2366e1fe6e1c76e18f6e1586e1216e0ea6e0b36e07d6e0466e010,
        0x6dfda6dfa46df6f6df396df046decf6de9a6de656de316ddfc6ddc86dd946dd6,
        0x06dd2c6dcf96dcc56dc926dc5f6dc2c6dbf96dbc76db946db626db306dafe6da,
        0xcc6da9b6da696da386da076d9d66d9a56d9746d9436d9136d8e36d8b36d8836d,
        0x8536d8236d7f46d7c46d7956d7666d7376d7086d6da6d6ab6d67d6d64f6d6206,
        0xd5f26d5c56d5976d5696d53c6d50f6d4e26d4b56d4886d45b6d42f6d4026d3d6,
        0x6d3aa6d37d6d3526d3266d2fa6d2cf6d2a36d2786d24d6d2226d1f76d1cc6d1a,
        0x16d1776d14c6d1226d0f86d0ce6d0a46d07a6d0516d0276cffe6cfd46cfab6cf,
        0x826cf596cf306cf076cedf6ceb66ce8e6ce666ce3e6ce166cdee6cdc66cd9e6c,
        0xd776cd4f6cd286cd016ccda6ccb36cc8c6cc656cc3e6cc186cbf16cbcb6cba56,
        0xcb7e6cb586cb326cb0d6cae76cac16ca9c6ca766ca516ca2c6ca076c9e26c9bd,
        0x6c9986c9746c94f6c92b6c9066c8e26c8be6c89a6c8766c8526c82e6c80a6c7e,
        0x76c7c36c7a06c77d6c75a6c7376c7146c6f16c6ce6c6ab6c6896c6666c6446c6,
        0x216c5ff6c5dd6c5bb6c5996c5776c5556c5346c5126c4f16c4cf6c4ae6c48d6c,
        0x46c6c44b6c42a6c4096c3e86c3c86c3a76c3876c3666c3466c3266c3056c2e56,
        0xc2c56c2a66c2866c2666c2466c2276c2086c1e86c1c96c1aa6c18b6c16c6c14d,
        0x6c12e6c10f6c0f06c0d26c0b36c0956c0776c0586c03a6c01c6bffe6bfe06bfc,
        0x26bfa46bf876bf696bf4c6bf2e6bf116bef36bed66beb96be9c6be7f6be626be,
        0x456be296be0c6bdef6bdd36bdb66bd9a6bd7e6bd616bd456bd296bd0d6bcf16b,
        0xcd66bcba6bc9e6bc836bc676bc4c6bc306bc156bbfa6bbdf6bbc46bba96bb8e6,
        0xbb736bb586bb3d6bb236bb086baee6bad36bab96ba9f6ba846ba6a6ba506ba36,
        0x6ba1c6ba026b9e96b9cf6b9b56b99c6b9826b9696b9506b9366b91d6b9046b8e,
        0xb6b8d26b8b96b8a06b8876b86f6b8566b83d6b8256b80c6b7f46b7dc6b7c36b7,
        0xab6b7936b77b6b7636b74b6b7336b71c6b7046b6ec6b6d56b6bd6b6a66b68e6b,
        0x6776b6606b6496b6326b61a6b6036b5ed6b5d66b5bf6b5a86b5926b57b6b5646,
        0xb54e6b5386b5216b50b6b4f56b4df6b4c96b4b36b49d6b4876b4716b45b6b445,
        0x6b4306b41a6b4056b3ef6b3da6b3c46b3af6b39a6b3856b3706b35b6b3466b33,
        0x16b31c6b3076b2f36b2de6b2c96b2b56b2a06b28c6b2786b2636b24f6b23b6b2,
        0x276b2136b1ff6b1eb6b1d76b1c36b1b06b19c6b1886b1756b1616b14e6b13a6b,
        0x1276b1146b1016b0ee6b0da6b0c76b0b46b0a26b08f6b07c6b0696b0576b0446,
        0xb0316b01f6b00c6affa6afe86afd56afc36afb16af9f6af8d6af7b6af696af57,
        0x6af456af346af226af106aeff6aeed6aedc6aeca6aeb96aea86ae976ae856ae7,
        0x46ae636ae526ae416ae306ae1f6ae0f6adfe6aded6addd6adcc6adbc6adab6ad,
        0x9b6ad8a6ad7a6ad6a6ad5a6ad4a6ad3a6ad2a6ad1a6ad0a6acfa6acea6acda6a,
        0xccb6acbb6acac6ac9c6ac8d6ac7d6ac6e6ac5f6ac4f6ac406ac316ac226ac136,
        0xac046abf56abe66abd86abc96abba6abac6ab9d6ab8f6ab806ab726ab636ab55,
        0x6ab476ab396ab2a6ab1c6ab0e6ab006aaf26aae56aad76aac96aabb6aaae6aaa,
        0x06aa936aa856aa786aa6a6aa5d6aa506aa426aa356aa286aa1b6aa0e6aa016a9,
        0xf46a9e76a9db6a9ce6a9c16a9b56a9a86a99c6a98f6a9836a9766a96a6a95e6a,
        0x9526a9456a9396a92d6a9216a9156a90a6a8fe6a8f26a8e66a8db6a8cf6a8c36,
        0xa8b86a8ac6a8a16a8966a88a6a87f6a8746a8696a85e6a8536a8486a83d6a832,
        0x6a8276a81c6a8126a8076a7fc6a7f26a7e76a7dd6a7d36a7c86a7be6a7b46a7a,
        0xa6a79f6a7956a78b6a7816a7776a76e6a7646a75a6a7506a7476a73d6a7346a7,
        0x2a6a7216a7176a70e6a7056a6fb6a6f26a6e96a6e06a6d76a6ce6a6c56a6bc6a,
        0x6b46a6ab6a6a26a69a6a6916a6886a6806a6786a66f6a6676a65f6a6566a64e6,
        0xa6466a63e6a6366a62e6a6266a61f6a6176a60f6a6076a6006a5f86a5f16a5e9,
        0x6a5e26a5db6a5d36a5cc6a5c56a5be6a5b76a5b06a5a96a5a26a59b6a5946a58,
        0xd6a5876a5806a57a6a5736a56d6a5666a5606a5596a5536a54d6a5476a5416a5,
        0x3b6a5356a52f6a5296a5236a51d6a5186a5126a50d6a5076a5026a4fc6a4f76a,
        0x4f16a4ec6a4e76a4e26a4dd6a4d86a4d36a4ce6a4c96a4c46a4bf6a4bb6a4b66,
        0xa4b26a4ad6a4a96a4a46a4a06a49b6a4976a4936a48f6a48b6a4876a4836a47f,
        0x6a47b6a4776a4746a4706a46c6a4696a4656a4626a45e6a45b6a4586a4556a45,
        0x26a44e6a44b6a4486a4456a4436a4406a43d6a43a6a4386a4356a4336a4306a4,
        0x2e6a42c6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4186a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 187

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
        checkHeight grid (reachTick 137 187) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 187 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 137 187 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 187 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 187 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 137 187 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 187 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 187 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 187 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 137 187 :=
    (Slice.join 140735
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 187 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 187 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 187 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 187 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P187
