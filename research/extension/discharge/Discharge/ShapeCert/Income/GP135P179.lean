import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P179

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074bfe74bf674bea74bda74bc474bab74b8c74b6974b4174b1574ae574ab,
        0x074a7874a3b749fa749b57496c74920748d07487c74826747cc7476f7470e746,
        0xab74645745dc74571745037449374420743ac74335742bc74241741c57414774,
        0x0c87404773fc473f4073ebb73e3673daf73d2673c9d73c1473b8973afe73a727,
        0x39e573958738cb7383d737af73721736927360373574734e573456733c673337,
        0x732a8732197318a730fb7306c72fde72f4f72ec172e3372da672d1972c8c72bf,
        0xf72b7372ae772a5b729d072946728bc72832727a872720726977260f72588725,
        0x017247b723f57236f722eb72266721e27215f720dc7205a71fd971f5771ed771,
        0xe5771dd871d5971cda71c5d71bdf71b6371ae771a6b719f071976718fc718837,
        0x180a717927171a716a37162d715b771541714cc71458713e471371712fe7128c,
        0x7121a711a971139710c97105970fea70f7c70f0e70ea070e3370dc770d5b70cf,
        0x070c8570c1a70bb070b4770ade70a7570a0d709a67093f708d8708727080d707,
        0xa770743706de7067b70617705b570552704f07048f7042e703cd7036d7030d70,
        0x2ae7024f701f07019270134700d77007a7001e6ffc26ff666ff0b6feb06fe566,
        0xfdfc6fda26fd496fcf06fc976fc3f6fbe76fb906fb396fae26fa8c6fa366f9e1,
        0x6f98c6f9376f8e26f88e6f83b6f7e76f7946f7416f6ef6f69d6f64b6f5fa6f5a,
        0x96f5586f5086f4b86f4686f4196f3ca6f37b6f32c6f2de6f2906f2436f1f66f1,
        0xa96f15c6f1106f0c46f0786f02d6efe26ef976ef4c6ef026eeb86ee6f6ee256e,
        0xddc6ed936ed4b6ed036ecbb6ec736ec2b6ebe46eb9d6eb576eb106eaca6ea846,
        0xea3f6e9f96e9b46e9706e92b6e8e76e8a36e85f6e81b6e7d86e7956e7526e70f,
        0x6e6cd6e68b6e6496e6076e5c66e5856e5446e5036e4c36e4836e4426e4036e3c,
        0x36e3846e3456e3066e2c76e2896e24a6e20c6e1ce6e1916e1546e1166e0d96e0,
        0x9d6e0606e0246dfe86dfac6df706df346def96debe6de836de486de0e6ddd36d,
        0xd996dd5f6dd256dcec6dcb26dc796dc406dc076dbcf6db966db5e6db266daee6,
        0xdab66da7f6da476da106d9d96d9a26d96c6d9356d8ff6d8c96d8936d85d6d828,
        0x6d7f26d7bd6d7886d7536d71e6d6ea6d6b56d6816d64d6d6196d5e56d5b16d57,
        0xe6d54b6d5186d4e56d4b26d47f6d44d6d41a6d3e86d3b66d3846d3526d3216d2,
        0xef6d2be6d28d6d25c6d22b6d1fb6d1ca6d19a6d1696d1396d1096d0da6d0aa6d,
        0x07a6d04b6d01c6cfed6cfbe6cf8f6cf606cf326cf036ced56cea76ce796ce4b6,
        0xce1d6cdf06cdc26cd956cd686cd3b6cd0e6cce16ccb46cc886cc5c6cc2f6cc03,
        0x6cbd76cbab6cb7f6cb546cb286cafd6cad26caa76ca7c6ca516ca266c9fb6c9d,
        0x16c9a66c97c6c9526c9286c8fe6c8d46c8ab6c8816c8586c82e6c8056c7dc6c7,
        0xb36c78a6c7616c7396c7106c6e86c6c06c6976c66f6c6476c6206c5f86c5d06c,
        0x5a96c5816c55a6c5336c50c6c4e56c4be6c4976c4716c44a6c4246c3fd6c3d76,
        0xc3b16c38b6c3656c33f6c31a6c2f46c2cf6c2a96c2846c25f6c23a6c2156c1f0,
        0x6c1cb6c1a76c1826c15e6c1396c1156c0f16c0cd6c0a96c0856c0616c03d6c01,
        0xa6bff66bfd36bfb06bf8d6bf696bf466bf246bf016bede6bebb6be996be766be,
        0x546be326be106bdee6bdcc6bdaa6bd886bd666bd456bd236bd026bce06bcbf6b,
        0xc9e6bc7d6bc5c6bc3b6bc1a6bbfa6bbd96bbb86bb986bb786bb576bb376bb176,
        0xbaf76bad76bab76ba976ba786ba586ba396ba196b9fa6b9db6b9bb6b99c6b97d,
        0x6b95e6b9406b9216b9026b8e46b8c56b8a76b8886b86a6b84c6b82e6b8106b7f,
        0x26b7d46b7b66b7986b77b6b75d6b7406b7226b7056b6e86b6cb6b6ae6b6916b6,
        0x746b6576b63a6b61e6b6016b5e46b5c86b5ac6b58f6b5736b5576b53b6b51f6b,
        0x5036b4e76b4cb6b4b06b4946b4786b45d6b4426b4266b40b6b3f06b3d56b3ba6,
        0xb39f6b3846b3696b34e6b3346b3196b2ff6b2e46b2ca6b2af6b2956b27b6b261,
        0x6b2476b22d6b2136b1f96b1e06b1c66b1ac6b1936b1796b1606b1476b12d6b11,
        0x46b0fb6b0e26b0c96b0b06b0976b07f6b0666b04d6b0356b01c6b0046afeb6af,
        0xd36afbb6afa36af8b6af736af5b6af436af2b6af136aefb6aee46aecc6aeb56a,
        0xe9d6ae866ae6f6ae576ae406ae296ae126adfb6ade46adcd6adb76ada06ad896,
        0xad736ad5c6ad466ad2f6ad196ad036acec6acd66acc06acaa6ac946ac7e6ac69,
        0x6ac536ac3d6ac276ac126abfc6abe76abd26abbc6aba76ab926ab7d6ab686ab5,
        0x36ab3e6ab296ab146aaff6aaea6aad66aac16aaad6aa986aa846aa6f6aa5b6aa,
        0x476aa336aa1f6aa0b6a9f76a9e36a9cf6a9bb6a9a76a9946a9806a96c6a9596a,
        0x9456a9326a91f6a90c6a8f86a8e56a8d26a8bf6a8ac6a8996a8866a8736a8616,
        0xa84e6a83b6a8296a8166a8046a7f26a7df6a7cd6a7bb6a7a96a7966a7846a772,
        0x6a7616a74f6a73d6a72b6a7196a7086a6f66a6e56a6d36a6c26a6b06a69f6a68,
        0xe6a67d6a66c6a65a6a6496a6396a6286a6176a6066a5f56a5e56a5d46a5c36a5,
        0xb36a5a26a5926a5826a5716a5616a5516a5416a5316a5216a5116a5016a4f16a,
        0x4e16a4d26a4c26a4b26a4a36a4936a4846a4746a4656a4566a4476a4376a4286,
        0xa4196a40a6a3fb6a3ec6a3de6a3cf6a3c06a3b16a3a36a3946a3866a3776a369,
        0x6a35a6a34c6a33e6a3306a3216a3136a3056a2f76a2e96a2dc6a2ce6a2c06a2b,
        0x26a2a56a2976a28a6a27c6a26f6a2616a2546a2476a2396a22c6a21f6a2126a2,
        0x056a1f86a1eb6a1de6a1d26a1c56a1b86a1ac6a19f6a1936a1866a17a6a16d6a,
        0x1616a1556a1496a13c6a1306a1246a1186a10c6a1016a0f56a0e96a0dd6a0d26,
        0xa0c66a0ba6a0af6a0a36a0986a08d6a0816a0766a06b6a0606a0556a04a6a03f,
        0x6a0346a0296a01e6a0146a00969ffe69ff469fe969fdf69fd469fca69fbf69fb,
        0x569fab69fa169f9769f8d69f8369f7969f6f69f6569f5b69f5169f4869f3e69f,
        0x3569f2b69f2269f1869f0f69f0569efc69ef369eea69ee169ed869ecf69ec669,
        0xebd69eb469eab69ea369e9a69e9169e8969e8069e7869e6f69e6769e5f69e576,
        0x9e4e69e4669e3e69e3669e2e69e2669e1f69e1769e0f69e0769e0069df869df1,
        0x69de969de269dda69dd369dcc69dc569dbd69db669daf69da869da169d9a69d9,
        0x469d8d69d8669d8069d7969d7269d6c69d6669d5f69d5969d5369d4c69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1d69d1769d1169d0c69d0669d0169cfb69,
        0xcf669cf169ceb69ce669ce169cdc69cd769cd269ccd69cc869cc369cbe69cba6,
        0x9cb569cb169cac69ca869ca369c9f69c9a69c9669c9269c8e69c8a69c8669c82,
        0x69c7e69c7a69c7669c7369c6f69c6b69c6869c6469c6169c5d69c5a69c5769c5,
        0x469c5169c4d69c4a69c4769c4569c4269c3f69c3c69c3969c3769c3469c3269c,
        0x2f69c2d69c2b69c2869c2669c2469c2269c2069c1e69c1c69c1a69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74bff74bfa74bf074be274bcf74bb774b9b74b7a74b5574b2b74afd74acb74a9,
        0x474a5974a1a749d77499074946748f8748a674851747f97479d7473e746dc746,
        0x7874611745a67453a744cb74459743e674370742f87427f74203741867410774,
        0x0877400573f8273efe73e7873df273d6a73ce273c5873bce73b4373ab873a2b7,
        0x399f7391173884737f673768736d97364a735bb7352c7349d7340e7337e732ef,
        0x73260731d173142730b37302572f9672f0872e7a72dec72d5f72cd272c4572bb,
        0x972b2d72aa172a167298b7290072877727ed72764726db72653725cb72544724,
        0xbe72438723b27232d722a872224721a17211e7209b7201971f9871f1771e9771,
        0xe1771d9871d1971c9b71c1e71ba171b2571aa971a2d719b371939718bf718467,
        0x17ce71756716de71668715f17157c71507714927141e713aa71337712c571253,
        0x711e27117171101710917102170fb370f4570ed770e6a70dfd70d9170d2570cb,
        0xa70c4f70be570b7b70b1270aa970a41709d9709727090b708a57083f707da707,
        0x7570710706ac70649705e67058370521704bf7045e703fd7039d7033d702dd70,
        0x27e7021f701c17016370106700a97004c6fff06ff946ff386fedd6fe836fe296,
        0xfdcf6fd756fd1c6fcc36fc6b6fc136fbbc6fb646fb0e6fab76fa616fa0b6f9b6,
        0x6f9616f90c6f8b86f8646f8116f7be6f76b6f7186f6c66f6746f6226f5d16f58,
        0x06f5306f4e06f4906f4406f3f16f3a26f3546f3056f2b76f26a6f21c6f1cf6f1,
        0x826f1366f0ea6f09e6f0526f0076efbc6ef726ef276eedd6ee936ee4a6ee016e,
        0xdb86ed6f6ed276ecde6ec976ec4f6ec086ebc16eb7a6eb336eaed6eaa76ea616,
        0xea1c6e9d76e9926e94d6e9096e8c56e8816e83d6e7fa6e7b66e7736e7316e6ee,
        0x6e6ac6e66a6e6286e5e76e5a56e5646e5246e4e36e4a36e4626e4236e3e36e3a,
        0x36e3646e3256e2e66e2a86e2696e22b6e1ed6e1b06e1726e1356e0f86e0bb6e0,
        0x7e6e0426e0066dfc96df8e6df526df176dedb6dea06de656de2b6ddf06ddb66d,
        0xd7c6dd426dd096dccf6dc966dc5d6dc246dbeb6dbb26db7a6db426db0a6dad26,
        0xda9b6da636da2c6d9f56d9be6d9876d9516d91a6d8e46d8ae6d8786d8426d80d,
        0x6d7d86d7a26d76d6d7396d7046d6cf6d69b6d6676d6336d5ff6d5cb6d5986d56,
        0x46d5316d4fe6d4cb6d4986d4666d4336d4016d3cf6d39d6d36b6d33a6d3086d2,
        0xd76d2a66d2756d2446d2136d1e26d1b26d1826d1516d1216d0f16d0c26d0926d,
        0x0636d0336d0046cfd56cfa66cf786cf496cf1b6ceec6cebe6ce906ce626ce346,
        0xce076cdd96cdac6cd7e6cd516cd246ccf76cccb6cc9e6cc726cc456cc196cbed,
        0x6cbc16cb956cb6a6cb3e6cb136cae76cabc6ca916ca666ca3b6ca116c9e66c9b,
        0xc6c9916c9676c93d6c9136c8e96c8bf6c8966c86c6c8436c81a6c7f06c7c76c7,
        0x9f6c7766c74d6c7246c6fc6c6d46c6ab6c6836c65b6c6336c60c6c5e46c5bc6c,
        0x5956c56e6c5466c51f6c4f86c4d16c4ab6c4846c45d6c4376c4116c3ea6c3c46,
        0xc39e6c3786c3526c32d6c3076c2e16c2bc6c2976c2716c24c6c2276c2026c1de,
        0x6c1b96c1946c1706c14b6c1276c1036c0df6c0bb6c0976c0736c04f6c02c6c00,
        0x86bfe56bfc16bf9e6bf7b6bf586bf356bf126beef6becd6beaa6be886be656be,
        0x436be216bdff6bddd6bdbb6bd996bd776bd556bd346bd126bcf16bcd06bcaf6b,
        0xc8d6bc6c6bc4b6bc2b6bc0a6bbe96bbc96bba86bb886bb676bb476bb276bb076,
        0xbae76bac76baa76ba886ba686ba486ba296ba0a6b9ea6b9cb6b9ac6b98d6b96e,
        0x6b94f6b9306b9126b8f36b8d46b8b66b8976b8796b85b6b83d6b81f6b8016b7e,
        0x36b7c56b7a76b78a6b76c6b74f6b7316b7146b6f76b6d96b6bc6b69f6b6826b6,
        0x656b6496b62c6b60f6b5f36b5d66b5ba6b59d6b5816b5656b5496b52d6b5116b,
        0x4f56b4d96b4bd6b4a26b4866b46b6b44f6b4346b4196b3fd6b3e26b3c76b3ac6,
        0xb3916b3766b35c6b3416b3266b30c6b2f16b2d76b2bd6b2a26b2886b26e6b254,
        0x6b23a6b2206b2066b1ec6b1d36b1b96b1a06b1866b16d6b1536b13a6b1216b10,
        0x86b0ef6b0d66b0bd6b0a46b08b6b0726b0596b0416b0286b0106aff86afdf6af,
        0xc76afaf6af976af7f6af676af4f6af376af1f6af076aef06aed86aec06aea96a,
        0xe926ae7a6ae636ae4c6ae356ae1e6ae076adf06add96adc26adab6ad956ad7e6,
        0xad676ad516ad3a6ad246ad0e6acf86ace16accb6acb56ac9f6ac896ac736ac5e,
        0x6ac486ac326ac1d6ac076abf26abdc6abc76abb26ab9c6ab876ab726ab5d6ab4,
        0x86ab336ab1e6ab096aaf56aae06aacb6aab76aaa26aa8e6aa7a6aa656aa516aa,
        0x3d6aa296aa156aa016a9ed6a9d96a9c56a9b16a99d6a98a6a9766a9636a94f6a,
        0x93c6a9286a9156a9026a8ef6a8dc6a8c96a8b66a8a36a8906a87d6a86a6a8576,
        0xa8456a8326a8206a80d6a7fb6a7e86a7d66a7c46a7b26a7a06a78d6a77b6a769,
        0x6a7586a7466a7346a7226a7116a6ff6a6ed6a6dc6a6ca6a6b96a6a86a6966a68,
        0x56a6746a6636a6526a6416a6306a61f6a60e6a5fe6a5ed6a5dc6a5cc6a5bb6a5,
        0xab6a59a6a58a6a57a6a5696a5596a5496a5396a5296a5196a5096a4f96a4e96a,
        0x4da6a4ca6a4ba6a4ab6a49b6a48c6a47c6a46d6a45d6a44e6a43f6a4306a4216,
        0xa4126a4036a3f46a3e56a3d66a3c76a3b96a3aa6a39b6a38d6a37e6a3706a362,
        0x6a3536a3456a3376a3296a31a6a30c6a2fe6a2f06a2e36a2d56a2c76a2b96a2a,
        0xc6a29e6a2906a2836a2756a2686a25b6a24d6a2406a2336a2266a2196a20c6a1,
        0xff6a1f26a1e56a1d86a1cb6a1bf6a1b26a1a56a1996a18c6a1806a1736a1676a,
        0x15b6a14f6a1426a1366a12a6a11e6a1126a1066a0fb6a0ef6a0e36a0d76a0cc6,
        0xa0c06a0b56a0a96a09e6a0926a0876a07c6a0716a0656a05a6a04f6a0446a039,
        0x6a02e6a0246a0196a00e6a00369ff969fee69fe469fd969fcf69fc569fba69fb,
        0x069fa669f9c69f9269f8869f7e69f7469f6a69f6069f5669f4d69f4369f3969f,
        0x3069f2669f1d69f1369f0a69f0169ef869eee69ee569edc69ed369eca69ec169,
        0xeb969eb069ea769e9e69e9669e8d69e8569e7c69e7469e6b69e6369e5b69e536,
        0x9e4a69e4269e3a69e3269e2a69e2269e1b69e1369e0b69e0369dfc69df469ded,
        0x69de569dde69dd769dcf69dc869dc169dba69db369dac69da569d9e69d9769d9,
        0x069d8a69d8369d7c69d7669d6f69d6969d6269d5c69d5669d4f69d4969d4369d,
        0x3d69d3769d3169d2b69d2569d2069d1a69d1469d0e69d0969d0369cfe69cf969,
        0xcf369cee69ce969ce369cde69cd969cd469ccf69cca69cc669cc169cbc69cb76,
        0x9cb369cae69caa69ca569ca169c9d69c9869c9469c9069c8c69c8869c8469c80,
        0x69c7c69c7869c7469c7169c6d69c6a69c6669c6369c5f69c5c69c5869c5569c5,
        0x269c4f69c4c69c4969c4669c4369c4069c3e69c3b69c3869c3669c3369c3169c,
        0x2e69c2c69c2a69c2769c2569c2369c2169c1f69c1d69c1b69c1969c1869c1669,
        0xc1469c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 179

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
        checkHeight grid (reachTick 135 179) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 179 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 135 179 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 179 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 179 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 135 179 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 179 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 179 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 179 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 135 179 :=
    (Slice.join 138687
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 179 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P179
