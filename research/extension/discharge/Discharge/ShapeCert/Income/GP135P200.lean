import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P200

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079fe379f8d79efe79e3c79d4879c2b79ae37997b797f579655794a0792d,
        0xe7910e78f3378d5278b6e78987787a2785bd783da781fc7802377e4e77c7e77a,
        0xb5778f2777357757f773cf772277708576eeb76d5676bca76a42768c17674876,
        0x5d376466762fd7619b7603e75ee875d9675c4a75b03759c1758837574b756177,
        0x54e8753bd75297751757505674f3c74e2674d1474c0574afa749f2748ee747ed,
        0x746f0745f6744fe7440a743197422b741407405773f7173e8e73dae73cd073bf,
        0x473b1b73a45739717389f737cf73701736367356d734a5733e07331d7325c731,
        0x9d730df7302472f6a72eb272dfb72d4772c9472be372b3372a85729d97292e72,
        0x884727dd7273672691725ed7254b724aa7240b7236d722d0722347219a721017,
        0x206971fd271f3c71ea871e1571d8371cf271c6271bd371b4571ab971a2d719a2,
        0x71919718907180871782716fc71677715f371570714ee7146d713ed7136d712e,
        0xe71271711f471178710fc710827100870f8f70f1770ea070e2970db370d3e70c,
        0xca70c5670be370b7070aff70a8e70a1e709ae7093f708d170863707f67078a70,
        0x71e706b370648705de705757050c704a47043d703d67036f70309702a47023f7,
        0x01db7017870114700b2700506ffee6ff8d6ff2d6fecc6fe6d6fe0e6fdaf6fd51,
        0x6fcf46fc966fc3a6fbde6fb826fb276facc6fa716fa176f9be6f9656f90c6f8b,
        0x46f85c6f8056f7ae6f7576f7016f6ab6f6566f6016f5ad6f5586f5056f4b16f4,
        0x5e6f40c6f3b96f3686f3166f2c56f2746f2246f1d46f1846f1356f0e66f0976f,
        0x0496effb6efad6ef606ef136eec66ee7a6ee2e6ede26ed976ed4c6ed016ecb76,
        0xec6d6ec236ebda6eb906eb486eaff6eab76ea6f6ea276e9e06e9996e9526e90b,
        0x6e8c56e87f6e8396e7f46e7af6e76a6e7256e6e16e69d6e6596e6156e5d26e58,
        0xf6e54c6e50a6e4c86e4866e4446e4026e3c16e3806e33f6e2ff6e2bf6e27f6e2,
        0x3f6e1ff6e1c06e1816e1426e1036e0c56e0876e0496e00b6dfce6df906df536d,
        0xf166deda6de9d6de616de256ddea6ddae6dd736dd386dcfd6dcc26dc876dc4d6,
        0xdc136dbd96db9f6db666db2d6daf46dabb6da826da496da116d9d96d9a16d969,
        0x6d9326d8fa6d8c36d88c6d8556d81f6d7e86d7b26d77c6d7466d7106d6db6d6a,
        0x56d6706d63b6d6066d5d26d59d6d5696d5356d5016d4cd6d4996d4666d4326d3,
        0xff6d3cc6d3996d3676d3346d3026d2d06d29e6d26c6d23a6d2096d1d76d1a66d,
        0x1756d1446d1136d0e36d0b26d0826d0526d0226cff26cfc26cf926cf636cf346,
        0xcf056ced66cea76ce786ce4a6ce1b6cded6cdbf6cd916cd636cd356cd086ccda,
        0x6ccad6cc806cc536cc266cbf96cbcc6cba06cb746cb476cb1b6caef6cac36ca9,
        0x86ca6c6ca416ca156c9ea6c9bf6c9946c9696c93f6c9146c8ea6c8bf6c8956c8,
        0x6b6c8416c8176c7ee6c7c46c79b6c7716c7486c71f6c6f66c6cd6c6a56c67c6c,
        0x6546c62b6c6036c5db6c5b36c58b6c5636c53b6c5146c4ec6c4c56c49e6c4776,
        0xc4506c4296c4026c3db6c3b56c38e6c3686c3426c31b6c2f56c2cf6c2aa6c284,
        0x6c25e6c2396c2136c1ee6c1c96c1a46c17f6c15a6c1356c1116c0ec6c0c86c0a,
        0x36c07f6c05b6c0376c0136bfef6bfcb6bfa86bf846bf616bf3d6bf1a6bef76be,
        0xd46beb16be8e6be6b6be486be266be036bde16bdbf6bd9c6bd7a6bd586bd366b,
        0xd156bcf36bcd16bcb06bc8e6bc6d6bc4c6bc2a6bc096bbe86bbc76bba76bb866,
        0xbb656bb456bb246bb046bae36bac36baa36ba836ba636ba436ba246ba046b9e4,
        0x6b9c56b9a56b9866b9676b9486b9296b90a6b8eb6b8cc6b8ad6b88f6b8706b85,
        0x26b8336b8156b7f76b7d86b7ba6b79c6b77e6b7616b7436b7256b7086b6ea6b6,
        0xcd6b6af6b6926b6756b6586b63b6b61e6b6016b5e46b5c86b5ab6b58e6b5726b,
        0x5566b5396b51d6b5016b4e56b4c96b4ad6b4916b4756b4596b43e6b4226b4076,
        0xb3eb6b3d06b3b56b39a6b37f6b3646b3496b32e6b3136b2f86b2de6b2c36b2a8,
        0x6b28e6b2746b2596b23f6b2256b20b6b1f16b1d76b1bd6b1a36b18a6b1706b15,
        0x66b13d6b1246b10a6b0f16b0d86b0bf6b0a56b08c6b0746b05b6b0426b0296b0,
        0x106aff86afdf6afc76afaf6af966af7e6af666af4e6af366af1e6af066aeee6a,
        0xed66aebe6aea76ae8f6ae786ae606ae496ae326ae1a6ae036adec6add56adbe6,
        0xada76ad906ad7a6ad636ad4c6ad366ad1f6ad096acf26acdc6acc66acb06ac99,
        0x6ac836ac6d6ac576ac426ac2c6ac166ac006abeb6abd56abc06abaa6ab956ab8,
        0x06ab6a6ab556ab406ab2b6ab166ab016aaec6aad76aac36aaae6aa996aa856aa,
        0x706aa5c6aa486aa336aa1f6aa0b6a9f76a9e36a9cf6a9bb6a9a76a9936a97f6a,
        0x96c6a9586a9446a9316a91d6a90a6a8f76a8e36a8d06a8bd6a8aa6a8976a8846,
        0xa8716a85e6a84b6a8396a8266a8136a8016a7ee6a7dc6a7c96a7b76a7a56a793,
        0x6a7806a76e6a75c6a74a6a7386a7276a7156a7036a6f16a6e06a6ce6a6bd6a6a,
        0xb6a69a6a6896a6776a6666a6556a6446a6336a6226a6116a6006a5ef6a5de6a5,
        0xce6a5bd6a5ac6a59c6a58b6a57b6a56b6a55a6a54a6a53a6a52a6a51a6a50a6a,
        0x4fa6a4ea6a4da6a4ca6a4ba6a4ab6a49b6a48b6a47c6a46c6a45d6a44e6a43e6,
        0xa42f6a4206a4116a4026a3f36a3e46a3d56a3c66a3b76a3a86a39a6a38b6a37d,
        0x6a36e6a3606a3516a3436a3356a3266a3186a30a6a2fc6a2ee6a2e06a2d26a2c,
        0x46a2b66a2a96a29b6a28d6a2806a2726a2656a2576a24a6a23d6a22f6a2226a2,
        0x156a2086a1fb6a1ee6a1e16a1d46a1c76a1bb6a1ae6a1a16a1956a1886a17c6a,
        0x16f6a1636a1566a14a6a13e6a1326a1266a11a6a10e6a1026a0f66a0ea6a0de6,
        0xa0d26a0c76a0bb6a0b06a0a46a0996a08d6a0826a0766a06b6a0606a0556a04a,
        0x6a03f6a0346a0296a01e6a0136a00869ffe69ff369fe969fde69fd469fc969fb,
        0xf69fb469faa69fa069f9669f8c69f8269f7869f6e69f6469f5a69f5069f4669f,
        0x3d69f3369f2a69f2069f1769f0d69f0469efb69ef169ee869edf69ed669ecd69,
        0xec469ebb69eb269ea969ea169e9869e8f69e8769e7e69e7669e6d69e6569e5d6,
        0x9e5469e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0c69e0569dfd69df5,
        0x69dee69de669ddf69dd869dd069dc969dc269dbb69db469dac69da569d9f69d9,
        0x869d9169d8a69d8369d7d69d7669d7069d6969d6369d5c69d5669d5069d4969d,
        0x4369d3d69d3769d3169d2b69d2569d1f69d1a69d1469d0e69d0969d0369cfe69,
        0xcf869cf369cee69ce869ce369cde69cd969cd469ccf69cca69cc569cc069cbc6,
        0x9cb769cb269cae69ca969ca569ca069c9c69c9869c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7469c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x469c5169c4e69c4b69c4869c4569c4269c4069c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79ff179fb879f4579e9c79dc179cb879b8579a2d798b67972279578793bc791f,
        0x27901d78e3f78c5c78a7778891786ac784c8782e87810c77f3577d6377b96779,
        0xd07781177657774a5772f97715476fb676e1e76c8e76b0476980768027668b76,
        0x51a763b07624a760eb75f9275e3e75cef75ba575a6075921757e6756b07557e7,
        0x54517532975205750e474fc874eb074d9c74c8b74b7e74a757496f7486d7476e,
        0x74672745797448474391742a1741b5740cb73fe473eff73e1d73d3e73c6273b8,
        0x773aaf739da7390773836737687369b735d173509734427337e732bc731fc731,
        0x3d7308172fc672f0d72e5672da172ced72c3b72b8b72adc72a2f72983728d972,
        0x83072789726e37263f7259c724fb7245a723bb7231e72282721e77214d720b47,
        0x201d71f8771ef271e5e71dcc71d3a71caa71c1a71b8c71aff71a72719e77195d,
        0x718d47184c717c57173f716b971635715b17152f714ad7142c713ad7132e712a,
        0xf71232711b67113a710bf7104570fcb70f5370edb70e6470dee70d7870d0470c,
        0x8f70c1c70ba970b3770ac670a56709e670976709087089a7082c707c07075470,
        0x6e87067d70613705aa70541704d87047070409703a27033c702d7702727020d7,
        0x01a970146700e3700817001f6ffbe6ff5d6fefc6fe9d6fe3d6fdde6fd806fd22,
        0x6fcc56fc686fc0c6fbb06fb546faf96fa9e6fa446f9ea6f9916f9386f8e06f88,
        0x86f8306f7d96f7826f72c6f6d66f6816f62b6f5d76f5826f52e6f4db6f4886f4,
        0x356f3e26f3906f33f6f2ed6f29c6f24c6f1fc6f1ac6f15c6f10d6f0be6f0706f,
        0x0226efd46ef866ef396eeed6eea06ee546ee086edbd6ed716ed276ecdc6ec926,
        0xec486ebfe6ebb56eb6c6eb236eadb6ea936ea4b6ea036e9bc6e9756e92e6e8e8,
        0x6e8a26e85c6e8166e7d16e78c6e7476e7036e6bf6e67b6e6376e5f46e5b16e56,
        0xe6e52b6e4e96e4a76e4656e4236e3e26e3a16e3606e31f6e2df6e29f6e25f6e2,
        0x1f6e1e06e1a06e1616e1236e0e46e0a66e0686e02a6dfec6dfaf6df726df356d,
        0xef86debc6de7f6de436de076ddcc6dd906dd556dd1a6dcdf6dca56dc6a6dc306,
        0xdbf66dbbc6db836db496db106dad76da9e6da666da2d6d9f56d9bd6d9856d94d,
        0x6d9166d8df6d8a86d8716d83a6d8036d7cd6d7976d7616d72b6d6f66d6c06d68,
        0xb6d6566d6216d5ec6d5b76d5836d54f6d51b6d4e76d4b36d47f6d44c6d4196d3,
        0xe66d3b36d3806d34d6d31b6d2e96d2b76d2856d2536d2216d1f06d1bf6d18d6d,
        0x15c6d12c6d0fb6d0ca6d09a6d06a6d03a6d00a6cfda6cfaa6cf7b6cf4b6cf1c6,
        0xceed6cebe6ce8f6ce616ce326ce046cdd66cda86cd7a6cd4c6cd1e6ccf16ccc3,
        0x6cc966cc696cc3c6cc0f6cbe36cbb66cb8a6cb5d6cb316cb056cad96caae6ca8,
        0x26ca566ca2b6ca006c9d56c9aa6c97f6c9546c9296c8ff6c8d56c8aa6c8806c8,
        0x566c82c6c8036c7d96c7af6c7866c75d6c7346c70b6c6e26c6b96c6906c6686c,
        0x63f6c6176c5ef6c5c76c59f6c5776c54f6c5276c5006c4d96c4b16c48a6c4636,
        0xc43c6c4156c3ee6c3c86c3a16c37b6c3556c32e6c3086c2e26c2bd6c2976c271,
        0x6c24c6c2266c2016c1dc6c1b66c1916c16c6c1486c1236c0fe6c0da6c0b56c09,
        0x16c06d6c0496c0256c0016bfdd6bfb96bf966bf726bf4f6bf2c6bf086bee56be,
        0xc26be9f6be7c6be5a6be376be156bdf26bdd06bdae6bd8b6bd696bd476bd256b,
        0xd046bce26bcc06bc9f6bc7d6bc5c6bc3b6bc1a6bbf96bbd86bbb76bb966bb756,
        0xbb556bb346bb146baf46bad36bab36ba936ba736ba536ba346ba146b9f46b9d5,
        0x6b9b56b9966b9776b9576b9386b9196b8fa6b8db6b8bd6b89e6b87f6b8616b84,
        0x26b8246b8066b7e86b7c96b7ab6b78d6b7706b7526b7346b7166b6f96b6db6b6,
        0xbe6b6a16b6846b6666b6496b62c6b60f6b5f36b5d66b5b96b59d6b5806b5646b,
        0x5476b52b6b50f6b4f36b4d76b4bb6b49f6b4836b4676b44c6b4306b4156b3f96,
        0xb3de6b3c26b3a76b38c6b3716b3566b33b6b3206b3066b2eb6b2d06b2b66b29b,
        0x6b2816b2676b24c6b2326b2186b1fe6b1e46b1ca6b1b06b1976b17d6b1636b14,
        0xa6b1306b1176b0fe6b0e46b0cb6b0b26b0996b0806b0676b04e6b0366b01d6b0,
        0x046afec6afd36afbb6afa26af8a6af726af5a6af426af2a6af126aefa6aee26a,
        0xeca6aeb36ae9b6ae836ae6c6ae556ae3d6ae266ae0f6adf86ade16adca6adb36,
        0xad9c6ad856ad6e6ad586ad416ad2a6ad146acfd6ace76acd16acbb6aca46ac8e,
        0x6ac786ac626ac4c6ac376ac216ac0b6abf56abe06abca6abb56aba06ab8a6ab7,
        0x56ab606ab4b6ab366ab206ab0c6aaf76aae26aacd6aab86aaa46aa8f6aa7b6aa,
        0x666aa526aa3d6aa296aa156aa016a9ed6a9d96a9c56a9b16a99d6a9896a9756a,
        0x9626a94e6a93b6a9276a9146a9006a8ed6a8da6a8c76a8b36a8a06a88d6a87a6,
        0xa8686a8556a8426a82f6a81d6a80a6a7f76a7e56a7d36a7c06a7ae6a79c6a78a,
        0x6a7776a7656a7536a7416a7306a71e6a70c6a6fa6a6e96a6d76a6c56a6b46a6a,
        0x36a6916a6806a66f6a65d6a64c6a63b6a62a6a6196a6086a5f76a5e76a5d66a5,
        0xc56a5b56a5a46a5946a5836a5736a5626a5526a5426a5326a5226a5126a5026a,
        0x4f26a4e26a4d26a4c26a4b26a4a36a4936a4846a4746a4656a4556a4466a4376,
        0xa4286a4186a4096a3fa6a3eb6a3dc6a3cd6a3bf6a3b06a3a16a3926a3846a375,
        0x6a3676a3586a34a6a33c6a32d6a31f6a3116a3036a2f56a2e76a2d96a2cb6a2b,
        0xd6a2b06a2a26a2946a2876a2796a26b6a25e6a2516a2436a2366a2296a21c6a2,
        0x0e6a2016a1f46a1e76a1db6a1ce6a1c16a1b46a1a86a19b6a18e6a1826a1756a,
        0x1696a15d6a1506a1446a1386a12c6a1206a1146a1086a0fc6a0f06a0e46a0d86,
        0xa0cd6a0c16a0b56a0aa6a09e6a0936a0876a07c6a0716a0666a05a6a04f6a044,
        0x6a0396a02e6a0236a0196a00e6a00369ff869fee69fe369fd969fce69fc469fb,
        0xa69faf69fa569f9b69f9169f8769f7d69f7369f6969f5f69f5569f4b69f4269f,
        0x3869f2e69f2569f1b69f1269f0869eff69ef669eed69ee469eda69ed169ec869,
        0xebf69eb769eae69ea569e9c69e9469e8b69e8269e7a69e7169e6969e6169e586,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1069e0969e0169df969df2,
        0x69dea69de369ddb69dd469dcd69dc569dbe69db769db069da969da269d9b69d9,
        0x469d8d69d8769d8069d7969d7369d6c69d6669d5f69d5969d5369d4c69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1d69d1769d1169d0c69d0669d0069cfb69,
        0xcf669cf069ceb69ce669ce169cdb69cd669cd169ccc69cc869cc369cbe69cb96,
        0x9cb569cb069cab69ca769ca269c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6469c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 200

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
        checkHeight grid (reachTick 135 200) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 200 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 200 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 200 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 200 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 200 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 200 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 200 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 200 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 200 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 200 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 200 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 200 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 200 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P200
