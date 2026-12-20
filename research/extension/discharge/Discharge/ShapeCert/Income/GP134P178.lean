import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P178

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000747fe747f7747eb747db747c6747ac7478e7476c747457471a746eb746b,
        0x7746807464474604745c1745797452f744e07448e74439743e17438574327742,
        0xc574261741fa7419174124740b67404573fd373f5e73ee773e6e73df373d7773,
        0xcfa73c7b73bfa73b7873af573a70739eb73965738dd73855737cc73743736b87,
        0x362d735a27351673489733fd73370732e273255731c773139730ab7301d72f8f,
        0x72f0172e7372de572d5772cc972c3c72baf72b2272a9572a087297c728f07286,
        0x4727d87274d726c372638725ae725257249c724137238b723037227c721f5721,
        0x6f720e97206371fde71f5a71ed671e5371dd071d4e71ccc71c4a71bca71b4a71,
        0xaca71a4b719cc7194e718d171854717d77175c716e071665715eb71572714f87,
        0x1480714087139071319712a37122d711b871143710cf7105b70fe870f7570f03,
        0x70e9270e2170db070d4070cd070c6170bf370b8570b1770aaa70a3e709d27096,
        0x7708fc7089170827707be70755706ec706847061c705b57054f704e970483704,
        0x1e703b970354702f17028d7022a701c87016670104700a3700426ffe26ff826f,
        0xf226fec36fe646fe066fda86fd4b6fcee6fc916fc356fbd96fb7e6fb236fac86,
        0xfa6e6fa146f9bb6f9626f9096f8b16f8596f8016f7aa6f7536f6fd6f6a76f651,
        0x6f5fc6f5a76f5526f4fe6f4aa6f4566f4036f3b06f35d6f30b6f2b96f2686f21,
        0x66f1c56f1756f1256f0d56f0856f0366efe76ef986ef4a6eefc6eeae6ee616ee,
        0x136edc76ed7a6ed2e6ece26ec966ec4b6ec006ebb56eb6b6eb216ead76ea8d6e,
        0xa446e9fb6e9b26e9696e9216e8d96e8926e84a6e8036e7bc6e7766e72f6e6e96,
        0xe6a36e65e6e6186e5d36e58f6e54a6e5066e4c26e47e6e43a6e3f76e3b46e371,
        0x6e32f6e2ec6e2aa6e2686e2276e1e56e1a46e1636e1226e0e26e0a26e0626e02,
        0x26dfe26dfa36df646df256dee66dea86de696de2b6dded6ddb06dd726dd356dc,
        0xf86dcbb6dc7f6dc426dc066dbca6db8e6db536db176dadc6daa16da666da2c6d,
        0x9f16d9b76d97d6d9436d90a6d8d06d8976d85e6d8256d7ed6d7b46d77c6d7446,
        0xd70c6d6d46d69c6d6656d62e6d5f76d5c06d5896d5536d51c6d4e66d4b06d47a,
        0x6d4446d40f6d3da6d3a56d3706d33b6d3066d2d26d29d6d2696d2356d2016d1c,
        0xe6d19a6d1676d1336d1006d0ce6d09b6d0686d0366d0046cfd16cfa06cf6e6cf,
        0x3c6cf0b6ced96cea86ce776ce466ce156cde56cdb46cd846cd546cd246ccf46c,
        0xcc46cc956cc656cc366cc076cbd86cba96cb7a6cb4b6cb1d6caee6cac06ca926,
        0xca646ca366ca096c9db6c9ae6c9816c9536c9266c8fa6c8cd6c8a06c8746c847,
        0x6c81b6c7ef6c7c36c7976c76c6c7406c7156c6e96c6be6c6936c6686c63d6c61,
        0x26c5e86c5bd6c5936c5696c53f6c5156c4eb6c4c16c4976c46e6c4446c41b6c3,
        0xf26c3c96c3a06c3776c34e6c3266c2fd6c2d56c2ad6c2856c25c6c2356c20d6c,
        0x1e56c1bd6c1966c16f6c1476c1206c0f96c0d26c0ab6c0856c05e6c0386c0116,
        0xbfeb6bfc56bf9f6bf796bf536bf2d6bf076bee26bebc6be976be726be4c6be27,
        0x6be026bdde6bdb96bd946bd706bd4b6bd276bd036bcde6bcba6bc966bc736bc4,
        0xf6bc2b6bc086bbe46bbc16bb9e6bb7a6bb576bb346bb116baef6bacc6baa96ba,
        0x876ba646ba426ba206b9fe6b9db6b9ba6b9986b9766b9546b9336b9116b8f06b,
        0x8ce6b8ad6b88c6b86b6b84a6b8296b8086b7e76b7c76b7a66b7866b7656b7456,
        0xb7256b7056b6e56b6c56b6a56b6856b6666b6466b6276b6076b5e86b5c96b5a9,
        0x6b58a6b56b6b54c6b52e6b50f6b4f06b4d26b4b36b4956b4766b4586b43a6b41,
        0xc6b3fe6b3e06b3c26b3a46b3866b3696b34b6b32e6b3106b2f36b2d66b2b96b2,
        0x9c6b27f6b2626b2456b2286b20b6b1ef6b1d26b1b66b1996b17d6b1616b1456b,
        0x1296b10d6b0f16b0d56b0b96b09d6b0826b0666b04b6b02f6b0146aff96afde6,
        0xafc36afa76af8d6af726af576af3c6af216af076aeec6aed26aeb76ae9d6ae83,
        0x6ae696ae4f6ae356ae1b6ae016ade76adcd6adb46ad9a6ad806ad676ad4e6ad3,
        0x46ad1b6ad026ace96acd06acb76ac9e6ac856ac6c6ac536ac3b6ac226ac0a6ab,
        0xf16abd96abc16aba86ab906ab786ab606ab486ab306ab186ab016aae96aad16a,
        0xaba6aaa26aa8b6aa736aa5c6aa456aa2e6aa176aa006a9e96a9d26a9bb6a9a46,
        0xa98d6a9776a9606a94a6a9336a91d6a9066a8f06a8da6a8c46a8ae6a8986a882,
        0x6a86c6a8566a8406a82b6a8156a7ff6a7ea6a7d46a7bf6a7aa6a7956a77f6a76,
        0xa6a7556a7406a72b6a7166a7016a6ed6a6d86a6c36a6af6a69a6a6866a6716a6,
        0x5d6a6496a6346a6206a60c6a5f86a5e46a5d06a5bc6a5a96a5956a5816a56e6a,
        0x55a6a5476a5336a5206a50c6a4f96a4e66a4d36a4c06a4ad6a49a6a4876a4746,
        0xa4616a44e6a43c6a4296a4176a4046a3f26a3df6a3cd6a3bb6a3a96a3966a384,
        0x6a3726a3606a34e6a33c6a32b6a3196a3076a2f66a2e46a2d36a2c16a2b06a29,
        0xe6a28d6a27c6a26b6a25a6a2486a2376a2276a2166a2056a1f46a1e36a1d36a1,
        0xc26a1b16a1a16a1916a1806a1706a1606a14f6a13f6a12f6a11f6a10f6a0ff6a,
        0x0ef6a0df6a0d06a0c06a0b06a0a16a0916a0826a0726a0636a0546a0446a0356,
        0xa0266a0176a00869ff969fea69fdb69fcc69fbd69faf69fa069f9169f8369f74,
        0x69f6669f5869f4969f3b69f2d69f1f69f1069f0269ef469ee669ed969ecb69eb,
        0xd69eaf69ea169e9469e8669e7969e6b69e5e69e5169e4369e3669e2969e1c69e,
        0x0f69e0269df569de869ddb69dce69dc169db569da869d9b69d8f69d8269d7669,
        0xd6969d5d69d5169d4569d3969d2c69d2069d1469d0869cfd69cf169ce569cd96,
        0x9ccd69cc269cb669cab69c9f69c9469c8969c7d69c7269c6769c5c69c5169c46,
        0x69c3b69c3069c2569c1a69c0f69c0469bfa69bef69be569bda69bd069bc569bb,
        0xb69bb169ba769b9c69b9269b8869b7e69b7469b6a69b6069b5769b4d69b4369b,
        0x3a69b3069b2669b1d69b1469b0a69b0169af869aee69ae569adc69ad369aca69,
        0xac169ab869ab069aa769a9e69a9569a8d69a8469a7c69a7369a6b69a6369a5a6,
        0x9a5269a4a69a4269a3a69a3269a2a69a2269a1a69a1269a0b69a03699fb699f4,
        0x699ec699e5699dd699d6699cf699c7699c0699b9699b2699ab699a46999d6999,
        0x66998f69989699826997b699756996e69968699616995b699556994e69948699,
        0x426993c69936699306992a699246991e69919699136990d6990869902698fd69,
        0x8f7698f2698ed698e7698e2698dd698d8698d3698ce698c9698c4698c0698bb6,
        0x98b6698b2698ad698a9698a4698a06989b69897698936988f6988b6988769883,
        0x6987f6987b6987769873698706986c6986869865698616985e6985b698576985,
        0x4698516984e6984b6984869845698426983f6983d6983a698376983569832698,
        0x306982d6982b69829698276982469822698206981e6981c6981b698196981769,
        0x8156981469812698116980f6980e6980d6980b6980a698096980869807698066,
        0x9805698056980469803698036980269802698016980169801698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x747ff747fa747f1747e3747d0747b97479d7477d747597473074702746d17469,
        0xb7466274624745e27459d7455474507744b7744647440d743b374356742f6742,
        0x937422d741c57415a740ed7407d7400c73f9873f2273eaa73e3173db573d3873,
        0xcba73c3a73bb973b3673ab273a2e739a873921738997381073787736fd736727,
        0x35e77355b734cf73443733b6733297329b7320e73180730f27306472fd672f48,
        0x72eba72e2c72d9e72d1072c8272bf572b6872adb72a4e729c272935728a97281,
        0xe72793727087267d725f372569724e072457723cf72347722bf72238721b1721,
        0x2b720a67202171f9c71f1871e9471e1171d8e71d0c71c8b71c0a71b8971b0a71,
        0xa8a71a0b7198d7190f7189271815717997171e716a371628715ae71535714bc7,
        0x1444713cc71355712de71268711f27117d71109710957102170fae70f3c70eca,
        0x70e5970de870d7870d0870c9970c2a70bbc70b4e70ae170a7470a087099c7093,
        0x1708c67085c707f27078970720706b870650705e9705827051c704b670450703,
        0xeb7038770322702bf7025c701f97019670135700d370072700126ffb16ff526f,
        0xef26fe946fe356fdd76fd796fd1c6fcbf6fc636fc076fbab6fb506faf56fa9b6,
        0xfa416f9e76f98e6f9356f8dd6f8856f82d6f7d66f77f6f7286f6d26f67c6f626,
        0x6f5d16f57c6f5286f4d46f4806f42c6f3d96f3876f3346f2e26f2906f23f6f1e,
        0xe6f19d6f14d6f0fd6f0ad6f05d6f00e6efbf6ef716ef236eed56ee876ee3a6ed,
        0xed6eda06ed546ed086ecbc6ec716ec256ebdb6eb906eb466eafc6eab26ea686e,
        0xa1f6e9d66e98e6e9456e8fd6e8b56e86e6e8276e7e06e7996e7526e70c6e6c66,
        0xe6806e63b6e5f66e5b16e56c6e5286e4e46e4a06e45c6e4196e3d56e3926e350,
        0x6e30d6e2cb6e2896e2476e2066e1c56e1836e1436e1026e0c26e0816e0426e00,
        0x26dfc26df836df446df056dec76de886de4a6de0c6ddce6dd916dd546dd176dc,
        0xda6dc9d6dc606dc246dbe86dbac6db716db356dafa6dabf6da846da496da0f6d,
        0x9d46d99a6d9606d9276d8ed6d8b46d87b6d8426d8096d7d06d7986d7606d7286,
        0xd6f06d6b86d6816d6496d6126d5db6d5a46d56e6d5376d5016d4cb6d4956d45f,
        0x6d42a6d3f46d3bf6d38a6d3556d3206d2ec6d2b76d2836d24f6d21b6d1e76d1b,
        0x46d1806d14d6d11a6d0e76d0b46d0826d04f6d01d6cfea6cfb86cf876cf556cf,
        0x236cef26cec16ce8f6ce5e6ce2e6cdfd6cdcc6cd9c6cd6c6cd3c6cd0c6ccdc6c,
        0xcac6cc7d6cc4d6cc1e6cbef6cbc06cb916cb636cb346cb066cad76caa96ca7b6,
        0xca4d6ca206c9f26c9c56c9976c96a6c93d6c9106c8e36c8b76c88a6c85e6c831,
        0x6c8056c7d96c7ad6c7816c7566c72a6c6ff6c6d46c6a86c67d6c6526c6286c5f,
        0xd6c5d36c5a86c57e6c5546c52a6c5006c4d66c4ac6c4836c4596c4306c4066c3,
        0xdd6c3b46c38b6c3636c33a6c3116c2e96c2c16c2996c2706c2486c2216c1f96c,
        0x1d16c1aa6c1826c15b6c1346c10d6c0e66c0bf6c0986c0716c04b6c0246bffe6,
        0xbfd86bfb26bf8c6bf666bf406bf1a6bef46becf6beaa6be846be5f6be3a6be15,
        0x6bdf06bdcb6bda76bd826bd5d6bd396bd156bcf16bccc6bca86bc856bc616bc3,
        0xd6bc196bbf66bbd26bbaf6bb8c6bb696bb466bb236bb006badd6babb6ba986ba,
        0x756ba536ba316ba0f6b9ed6b9ca6b9a96b9876b9656b9436b9226b9006b8df6b,
        0x8be6b89c6b87b6b85a6b8396b8196b7f86b7d76b7b76b7966b7766b7556b7356,
        0xb7156b6f56b6d56b6b56b6956b6766b6566b6366b6176b5f76b5d86b5b96b59a,
        0x6b57b6b55c6b53d6b51e6b4ff6b4e16b4c26b4a46b4856b4676b4496b42b6b40,
        0xd6b3ef6b3d16b3b36b3956b3786b35a6b33c6b31f6b3026b2e46b2c76b2aa6b2,
        0x8d6b2706b2536b2366b21a6b1fd6b1e16b1c46b1a86b18b6b16f6b1536b1376b,
        0x11b6b0ff6b0e36b0c76b0ab6b0906b0746b0596b03d6b0226b0066afeb6afd06,
        0xafb56af9a6af7f6af646af496af2f6af146aefa6aedf6aec56aeaa6ae906ae76,
        0x6ae5c6ae426ae286ae0e6adf46adda6adc06ada76ad8d6ad746ad5a6ad416ad2,
        0x86ad0e6acf56acdc6acc36acaa6ac916ac796ac606ac476ac2f6ac166abfe6ab,
        0xe56abcd6abb56ab9c6ab846ab6c6ab546ab3c6ab246ab0d6aaf56aadd6aac66a,
        0xaae6aa976aa7f6aa686aa516aa396aa226aa0b6a9f46a9dd6a9c66a9b06a9996,
        0xa9826a96b6a9556a93e6a9286a9126a8fb6a8e56a8cf6a8b96a8a36a88d6a877,
        0x6a8616a84b6a8356a8206a80a6a7f56a7df6a7ca6a7b46a79f6a78a6a7756a76,
        0x06a74b6a7366a7216a70c6a6f76a6e26a6ce6a6b96a6a46a6906a67c6a6676a6,
        0x536a63f6a62a6a6166a6026a5ee6a5da6a5c66a5b36a59f6a58b6a5776a5646a,
        0x5506a53d6a5296a5166a5036a4f06a4dc6a4c96a4b66a4a36a4906a47d6a46b6,
        0xa4586a4456a4326a4206a40d6a3fb6a3e86a3d66a3c46a3b26a39f6a38d6a37b,
        0x6a3696a3576a3456a3346a3226a3106a2fe6a2ed6a2db6a2ca6a2b86a2a76a29,
        0x66a2846a2736a2626a2516a2406a22f6a21e6a20d6a1fc6a1ec6a1db6a1ca6a1,
        0xba6a1a96a1996a1886a1786a1686a1576a1476a1376a1276a1176a1076a0f76a,
        0x0e76a0d86a0c86a0b86a0a96a0996a0896a07a6a06b6a05b6a04c6a03d6a02d6,
        0xa01e6a00f6a00069ff169fe269fd469fc569fb669fa769f9969f8a69f7c69f6d,
        0x69f5f69f5069f4269f3469f2669f1769f0969efb69eed69edf69ed269ec469eb,
        0x669ea869e9b69e8d69e8069e7269e6569e5769e4a69e3d69e2f69e2269e1569e,
        0x0869dfb69dee69de169dd469dc869dbb69dae69da269d9569d8969d7c69d7069,
        0xd6369d5769d4b69d3f69d3269d2669d1a69d0e69d0269cf769ceb69cdf69cd36,
        0x9cc869cbc69cb169ca569c9a69c8e69c8369c7869c6c69c6169c5669c4b69c40,
        0x69c3569c2a69c1f69c1569c0a69bff69bf569bea69bdf69bd569bcb69bc069bb,
        0x669bac69ba169b9769b8d69b8369b7969b6f69b6569b5c69b5269b4869b3e69b,
        0x3569b2b69b2269b1869b0f69b0669afc69af369aea69ae169ad869acf69ac669,
        0xabd69ab469aab69aa269a9a69a9169a8969a8069a7869a6f69a6769a5e69a566,
        0x9a4e69a4669a3e69a3669a2e69a2669a1e69a1669a0e69a07699ff699f7699f0,
        0x699e8699e1699da699d2699cb699c4699bd699b5699ae699a7699a16999a6999,
        0x36998c699856997f69978699716996b699656995e69958699526994b69945699,
        0x3f69939699336992d69927699216991c69916699106990b6990569900698fa69,
        0x8f5698ef698ea698e5698e0698db698d6698d1698cc698c7698c2698bd698b96,
        0x98b4698af698ab698a6698a26989e6989969895698916988d698896988569881,
        0x6987d6987969875698716986e6986a6986769863698606985c69859698566985,
        0x36984f6984c698496984669844698416983e6983b69839698366983369831698,
        0x2f6982c6982a698286982569823698216981f6981d6981b6981a698186981669,
        0x8156981369811698106980f6980d6980c6980b6980a698096980869807698066,
        0x9805698046980469803698026980269801698016980169800698006980069800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 134 178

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
        checkHeight grid (reachTick 134 178) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 134 178 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 134 178 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 134 178 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 134 178 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 134 178 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 134 178 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 178 136704 137663 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 178 137664 137727 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 134 178 :=
    (Slice.join 137663
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 134 178 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP134P178
