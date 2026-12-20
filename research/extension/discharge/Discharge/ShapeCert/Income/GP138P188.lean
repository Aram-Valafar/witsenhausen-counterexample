import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffb76feb76fd276fae76f8176f4a76f0976ebf76e6c76e1076dac76d4,
        0x076ccc76c5076bcd76b4476ab476a1e76983768e17683b76791766e37662f765,
        0x79764bf764027634376280761bc760f67602e75f6475e9975dcd75d0075c3275,
        0xb6375a95759c5758f6758267575775688755b9754ea7541c7534e75281751b47,
        0x50e97501e74f5474e8a74dc274cfa74c3474b6e74aaa749e77492574863747a3,
        0x746e5746277456a744af743f57433c74284741cd741187406473fb073eff73e4,
        0xe73d9e73cf073c4373b9773aec73a437399b738f37384d737a87370473662735,
        0xc07352073480733e273345732a87320d73173730da7304272fab72f1672e8172,
        0xded72d5a72cc872c3772ba772b1872a8a729fd72970728e57285b727d1727487,
        0x26c17263a725b47252f724aa72427723a472322722a172221721a172123720a5,
        0x7202871fab71f3071eb571e3b71dc171d4971cd171c5971be371b6d71af871a8,
        0x371a0f7199c7192a718b871847717d671766716f7716887161a715ad71540714,
        0xd471468713fd7139371329712bf71257711ee7118771120710b97105370fee70,
        0xf8970f2470ec070e5d70dfa70d9870d3670cd570c7470c1370bb370b5470af57,
        0x0a9770a38709db7097e70921708c5708697080e707b370759706ff706a57064c,
        0x705f37059b70543704ec704957043e703e8703927033c702e7702937023e701e,
        0xa7019770144700f17009e7004c6fffb6ffa96ff586ff086feb76fe676fe186fd,
        0xc96fd7a6fd2b6fcdd6fc8f6fc426fbf46fba76fb5b6fb0f6fac36fa776fa2c6f,
        0x9e16f9966f94c6f9026f8b86f86f6f8256f7dc6f7946f74c6f7046f6bc6f6756,
        0xf62d6f5e76f5a06f55a6f5146f4ce6f4896f4446f3ff6f3ba6f3766f3326f2ee,
        0x6f2aa6f2676f2246f1e16f19e6f15c6f11a6f0d86f0976f0556f0146efd46ef9,
        0x36ef536ef136eed36ee936ee546ee146edd66ed976ed586ed1a6ecdc6ec9e6ec,
        0x616ec236ebe66eba96eb6d6eb306eaf46eab86ea7c6ea406ea056e9ca6e98f6e,
        0x9546e91a6e8df6e8a56e86b6e8316e7f86e7be6e7856e74c6e7136e6db6e6a26,
        0xe66a6e6326e5fa6e5c36e58b6e5546e51d6e4e66e4af6e4796e4426e40c6e3d6,
        0x6e3a06e36b6e3356e3006e2cb6e2966e2616e22d6e1f86e1c46e1906e15c6e12,
        0x86e0f56e0c16e08e6e05b6e0286dff56dfc36df906df5e6df2c6defa6dec86de,
        0x976de656de346de036ddd26dda16dd706dd406dd0f6dcdf6dcaf6dc7f6dc4f6d,
        0xc1f6dbf06dbc16db916db626db336db056dad66daa76da796da4b6da1d6d9ef6,
        0xd9c16d9936d9666d9396d90b6d8de6d8b16d8846d8586d82b6d7ff6d7d26d7a6,
        0x6d77a6d74e6d7236d6f76d6cb6d6a06d6756d64a6d61f6d5f46d5c96d59e6d57,
        0x46d54a6d51f6d4f56d4cb6d4a16d4786d44e6d4246d3fb6d3d26d3a96d3806d3,
        0x576d32e6d3056d2dd6d2b46d28c6d2646d23c6d2146d1ec6d1c46d19c6d1756d,
        0x14d6d1266d0ff6d0d86d0b16d08a6d0636d03d6d0166cff06cfc96cfa36cf7d6,
        0xcf576cf316cf0b6cee66cec06ce9b6ce756ce506ce2b6ce066cde16cdbc6cd97,
        0x6cd736cd4e6cd2a6cd056cce16ccbd6cc996cc756cc516cc2e6cc0a6cbe76cbc,
        0x36cba06cb7d6cb596cb366cb136caf16cace6caab6ca896ca666ca446ca226c9,
        0xff6c9dd6c9bb6c99a6c9786c9566c9346c9136c8f16c8d06c8af6c88e6c86d6c,
        0x84c6c82b6c80a6c7e96c7c96c7a86c7886c7676c7476c7276c7076c6e76c6c76,
        0xc6a76c6876c6686c6486c6296c6096c5ea6c5cb6c5ac6c58d6c56e6c54f6c530,
        0x6c5116c4f36c4d46c4b66c4976c4796c45b6c43c6c41e6c4006c3e36c3c56c3a,
        0x76c3896c36c6c34e6c3316c3146c2f66c2d96c2bc6c29f6c2826c2656c2486c2,
        0x2c6c20f6c1f36c1d66c1ba6c19d6c1816c1656c1496c12d6c1116c0f56c0d96c,
        0x0be6c0a26c0876c06b6c0506c0346c0196bffe6bfe36bfc86bfad6bf926bf776,
        0xbf5c6bf426bf276bf0d6bef26bed86bebd6bea36be896be6f6be556be3b6be21,
        0x6be076bdee6bdd46bdba6bda16bd876bd6e6bd556bd3c6bd226bd096bcf06bcd,
        0x76bcbe6bca66bc8d6bc746bc5c6bc436bc2b6bc126bbfa6bbe26bbc96bbb16bb,
        0x996bb816bb696bb516bb396bb226bb0a6baf26badb6bac36baac6ba956ba7d6b,
        0xa666ba4f6ba386ba216ba0a6b9f36b9dc6b9c66b9af6b9986b9826b96b6b9556,
        0xb93e6b9286b9126b8fc6b8e66b8d06b8ba6b8a46b88e6b8786b8626b84d6b837,
        0x6b8216b80c6b7f76b7e16b7cc6b7b76b7a26b78c6b7776b7626b74d6b7396b72,
        0x46b70f6b6fa6b6e66b6d16b6bd6b6a86b6946b6806b66b6b6576b6436b62f6b6,
        0x1b6b6076b5f36b5df6b5cc6b5b86b5a46b5916b57d6b56a6b5566b5436b5306b,
        0x51c6b5096b4f66b4e36b4d06b4bd6b4aa6b4976b4856b4726b45f6b44d6b43a6,
        0xb4286b4156b4036b3f16b3de6b3cc6b3ba6b3a86b3966b3846b3726b3606b34e,
        0x6b33d6b32b6b3196b3086b2f66b2e56b2d46b2c26b2b16b2a06b28f6b27d6b26,
        0xc6b25b6b24a6b23a6b2296b2186b2076b1f76b1e66b1d66b1c56b1b56b1a46b1,
        0x946b1846b1736b1636b1536b1436b1336b1236b1136b1046b0f46b0e46b0d46b,
        0x0c56b0b56b0a66b0966b0876b0786b0686b0596b04a6b03b6b02c6b01d6b00e6,
        0xafff6aff06afe16afd36afc46afb56afa76af986af8a6af7b6af6d6af5f6af51,
        0x6af426af346af266af186af0a6aefc6aeee6aee16aed36aec56aeb86aeaa6ae9,
        0xc6ae8f6ae826ae746ae676ae5a6ae4c6ae3f6ae326ae256ae186ae0b6adfe6ad,
        0xf16ade56add86adcb6adbf6adb26ada56ad996ad8d6ad806ad746ad686ad5b6a,
        0xd4f6ad436ad376ad2b6ad1f6ad136ad076acfc6acf06ace46acd96accd6acc26,
        0xacb66acab6ac9f6ac946ac896ac7e6ac726ac676ac5c6ac516ac466ac3c6ac31,
        0x6ac266ac1b6ac116ac066abfb6abf16abe66abdc6abd26abc76abbd6abb36aba,
        0x96ab9f6ab956ab8b6ab816ab776ab6d6ab636ab5a6ab506ab466ab3d6ab336ab,
        0x2a6ab206ab176ab0e6ab046aafb6aaf26aae96aae06aad76aace6aac56aabc6a,
        0xab46aaab6aaa26aa9a6aa916aa896aa806aa786aa706aa676aa5f6aa576aa4f6,
        0xaa476aa3f6aa376aa2f6aa276aa1f6aa176aa106aa086aa006a9f96a9f16a9ea,
        0x6a9e36a9db6a9d46a9cd6a9c66a9bf6a9b86a9b16a9aa6a9a36a99c6a9956a98,
        0xe6a9886a9816a97a6a9746a96e6a9676a9616a95a6a9546a94e6a9486a9426a9,
        0x3c6a9366a9306a92a6a9246a91f6a9196a9136a90e6a9086a9036a8fd6a8f86a,
        0x8f36a8ed6a8e86a8e36a8de6a8d96a8d46a8cf6a8ca6a8c56a8c16a8bc6a8b76,
        0xa8b36a8ae6a8aa6a8a56a8a16a89d6a8986a8946a8906a88c6a8886a8846a880,
        0x6a87c6a8786a8756a8716a86d6a86a6a8666a8636a8606a85c6a8596a8566a85,
        0x36a84f6a84c6a8496a8466a8446a8416a83e6a83b6a8396a8366a8346a8316a8,
        0x2f6a82c6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffd76ff376fdf76fc076f9776f6576f2976ee476e9676e3e76dde76d7676d0,
        0x676c8e76c0f76b8876afc76a69769d0769327688e767e67673a76689765d4765,
        0x1c76460763a2762e17621e761587609175fc875efe75e3375d6675c9875bca75,
        0xafc75a2d7595d7588e757be756ef756207555175482753b4752e77521a7514e7,
        0x508374fb874eee74e2674d5e74c9774bd174b0c74a4874985748c47480374744,
        0x74685745c87450c7445174398742df7422874172740bd7400a73f5773ea673df,
        0x673d4773c9973bed73b4173a97739ee73946738a0737fa73756736b373610735,
        0x6f734d07343173393732f67325b731c0731277308e72ff772f6072ecb72e3672,
        0xda372d1172c7f72bef72b5f72ad172a43729b67292a728a0728167278d727047,
        0x267d725f772571724ec72468723e572363722e172261721e172162720e472066,
        0x71fe971f6d71ef271e7871dfe71d8571d0c71c9571c1e71ba871b3271abd71a4,
        0x9719d671963718f17187f7180e7179e7172e716c071651715e3715767150a714,
        0x9e71432713c87135e712f47128b71222711ba71153710ec710867102070fbb70,
        0xf5670ef270e8f70e2b70dc970d6770d0570ca470c4370be370b8470b2470ac67,
        0x0a6770a0a709ac7094f708f3708977083c707e0707867072c706d27067870620,
        0x705c77056f70517704c07046970413703bd7036770312702bd7026870214701c,
        0x07016d7011a700c770075700236ffd26ff816ff306fedf6fe8f6fe406fdf06fd,
        0xa16fd526fd046fcb66fc686fc1b6fbce6fb816fb356fae96fa9d6fa516fa066f,
        0x9bb6f9716f9276f8dd6f8936f84a6f8016f7b86f7706f7286f6e06f6986f6516,
        0xf60a6f5c36f57d6f5376f4f16f4ab6f4666f4216f3dc6f3986f3546f3106f2cc,
        0x6f2886f2456f2026f1c06f17d6f13b6f0f96f0b76f0766f0356eff46efb36ef7,
        0x36ef336eef36eeb36ee736ee346edf56edb66ed786ed396ecfb6ecbd6ec806ec,
        0x426ec056ebc86eb8b6eb4e6eb126ead66ea9a6ea5e6ea236e9e76e9ac6e9716e,
        0x9376e8fc6e8c26e8886e84e6e8146e7db6e7a26e7696e7306e6f76e6be6e6866,
        0xe64e6e6166e5de6e5a76e56f6e5386e5016e4cb6e4946e45d6e4276e3f16e3bb,
        0x6e3866e3506e31b6e2e56e2b06e27c6e2476e2126e1de6e1aa6e1766e1426e10,
        0xe6e0db6e0a86e0746e0416e00f6dfdc6dfa96df776df456df136dee16deaf6de,
        0x7e6de4c6de1b6ddea6ddb96dd886dd586dd276dcf76dcc76dc976dc676dc376d,
        0xc086dbd86dba96db7a6db4b6db1c6daed6dabf6da906da626da346da066d9d86,
        0xd9aa6d97d6d94f6d9226d8f56d8c86d89b6d86e6d8416d8156d7e96d7bc6d790,
        0x6d7646d7386d70d6d6e16d6b66d68a6d65f6d6346d6096d5de6d5b46d5896d55,
        0xf6d5346d50a6d4e06d4b66d48c6d4636d4396d4106d3e66d3bd6d3946d36b6d3,
        0x426d3196d2f16d2c86d2a06d2786d2506d2276d2006d1d86d1b06d1886d1616d,
        0x13a6d1126d0eb6d0c46d09d6d0776d0506d0296d0036cfdc6cfb66cf906cf6a6,
        0xcf446cf1e6cef86ced36cead6ce886ce636ce3d6ce186cdf36cdcf6cdaa6cd85,
        0x6cd606cd3c6cd186ccf36cccf6ccab6cc876cc636cc406cc1c6cbf86cbd56cbb,
        0x16cb8e6cb6b6cb486cb256cb026cadf6cabd6ca9a6ca776ca556ca336ca116c9,
        0xee6c9cc6c9aa6c9896c9676c9456c9246c9026c8e16c8bf6c89e6c87d6c85c6c,
        0x83b6c81a6c7fa6c7d96c7b86c7986c7786c7576c7376c7176c6f76c6d76c6b76,
        0xc6976c6786c6586c6386c6196c5fa6c5da6c5bb6c59c6c57d6c55e6c53f6c521,
        0x6c5026c4e36c4c56c4a66c4886c46a6c44c6c42d6c40f6c3f16c3d46c3b66c39,
        0x86c37b6c35d6c3406c3226c3056c2e86c2cb6c2ae6c2916c2746c2576c23a6c2,
        0x1d6c2016c1e46c1c86c1ac6c18f6c1736c1576c13b6c11f6c1036c0e76c0cc6c,
        0x0b06c0946c0796c05d6c0426c0276c00b6bff06bfd56bfba6bf9f6bf846bf6a6,
        0xbf4f6bf346bf1a6beff6bee56becb6beb06be966be7c6be626be486be2e6be14,
        0x6bdfb6bde16bdc76bdae6bd946bd7b6bd616bd486bd2f6bd166bcfd6bce46bcc,
        0xb6bcb26bc996bc806bc686bc4f6bc376bc1e6bc066bbee6bbd56bbbd6bba56bb,
        0x8d6bb756bb5d6bb456bb2e6bb166bafe6bae76bacf6bab86baa06ba896ba726b,
        0xa5b6ba446ba2d6ba166b9ff6b9e86b9d16b9ba6b9a46b98d6b9766b9606b94a6,
        0xb9336b91d6b9076b8f16b8db6b8c56b8af6b8996b8836b86d6b8576b8426b82c,
        0x6b8176b8016b7ec6b7d76b7c16b7ac6b7976b7826b76d6b7586b7436b72e6b71,
        0x96b7056b6f06b6dc6b6c76b6b36b69e6b68a6b6756b6616b64d6b6396b6256b6,
        0x116b5fd6b5e96b5d56b5c26b5ae6b59a6b5876b5736b5606b54c6b5396b5266b,
        0x5136b5006b4ec6b4d96b4c66b4b46b4a16b48e6b47b6b4686b4566b4436b4316,
        0xb41e6b40c6b3fa6b3e76b3d56b3c36b3b16b39f6b38d6b37b6b3696b3576b346,
        0x6b3346b3226b3116b2ff6b2ee6b2dc6b2cb6b2ba6b2a86b2976b2866b2756b26,
        0x46b2536b2426b2316b2206b2106b1ff6b1ee6b1de6b1cd6b1bd6b1ac6b19c6b1,
        0x8c6b17c6b16b6b15b6b14b6b13b6b12b6b11b6b10b6b0fc6b0ec6b0dc6b0cd6b,
        0x0bd6b0ae6b09e6b08f6b07f6b0706b0616b0526b0426b0336b0246b0156b0066,
        0xaff86afe96afda6afcb6afbd6afae6afa06af916af836af746af666af586af4a,
        0x6af3b6af2d6af1f6af116af036aef56aee86aeda6aecc6aebe6aeb16aea36ae9,
        0x66ae886ae7b6ae6d6ae606ae536ae466ae396ae2c6ae1f6ae126ae056adf86ad,
        0xeb6adde6add16adc56adb86adac6ad9f6ad936ad866ad7a6ad6e6ad616ad556a,
        0xd496ad3d6ad316ad256ad196ad0d6ad026acf66acea6acde6acd36acc76acbc6,
        0xacb06aca56ac9a6ac8e6ac836ac786ac6d6ac626ac576ac4c6ac416ac366ac2b,
        0x6ac216ac166ac0b6ac016abf66abec6abe16abd76abcc6abc26abb86abae6aba,
        0x46ab9a6ab906ab866ab7c6ab726ab686ab5e6ab556ab4b6ab416ab386ab2e6ab,
        0x256ab1c6ab126ab096ab006aaf76aaee6aae56aadc6aad36aaca6aac16aab86a,
        0xaaf6aaa76aa9e6aa956aa8d6aa846aa7c6aa746aa6b6aa636aa5b6aa536aa4b6,
        0xaa436aa3b6aa336aa2b6aa236aa1b6aa146aa0c6aa046a9fd6a9f56a9ee6a9e6,
        0x6a9df6a9d86a9d06a9c96a9c26a9bb6a9b46a9ad6a9a66a99f6a9986a9926a98,
        0xb6a9846a97e6a9776a9716a96a6a9646a95e6a9576a9516a94b6a9456a93f6a9,
        0x396a9336a92d6a9276a9216a91c6a9166a9106a90b6a9056a9006a8fb6a8f56a,
        0x8f06a8eb6a8e66a8e06a8db6a8d66a8d16a8cd6a8c86a8c36a8be6a8ba6a8b56,
        0xa8b06a8ac6a8a76a8a36a89f6a89a6a8966a8926a88e6a88a6a8866a8826a87e,
        0x6a87a6a8776a8736a86f6a86c6a8686a8656a8616a85e6a85b6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a83f6a83d6a83a6a8376a8356a8326a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8086a8076a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 188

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
        checkHeight grid (reachTick 138 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 188 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 188 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 188 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 188 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 188 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 188 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P188
