import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ff877fdf77fb677f7d77f3477edd77e7577e0177d7f77cf077c5477ba,
        0xe77afc77a417797b778ae777d9776fd7761b7753277444773537725d77163770,
        0x6676f6876e6676d6476c5f76b5a76a557694f76848767437663d765387643376,
        0x3307622d7612c7602c75f2d75e3075d3475c3a75b4175a4a7595575862757707,
        0x568175593754a7753bd752d5751ef7510b7502974f4874e6a74d8e74cb374bdb,
        0x74b0474a2f7495c7488b747bb746ee746227455874490743c974304742417418,
        0x0740c07400273f4573e8b73dd173d1a73c6373baf73afc73a4a7399a738eb738,
        0x3e73792736e77363e73596734f07344b733a77330473263731c3731247308772,
        0xfea72f4f72eb572e1c72d8472cee72c5872bc472b3172a9f72a0d7297d728ee7,
        0x2860727d372747726bc72632725a97252172499724137238e723097228572202,
        0x72181721007207f7200071f8171f0471e8771e0b71d8f71d1571c9b71c2271ba,
        0xa71b3271abb71a45719d07195b718e77187471801717907171e716ae7163e715,
        0xcf71560714f27148571418713ac71341712d67126b712027119971130710c871,
        0x06170ffa70f9470f2e70ec970e6570e0070d9d70d3a70cd770c7570c1470bb37,
        0x0b5370af370a9370a34709d6709787091a708bd7086170804707a97074d706f3,
        0x706987063e705e57058c70533704db704837042c703d57037f70328702d37027,
        0xd70229701d4701807012c700d970086700336ffe16ff8f6ff3e6feed6fe9c6fe,
        0x4b6fdfb6fdac6fd5c6fd0d6fcbf6fc706fc226fbd56fb886fb3b6faee6faa26f,
        0xa566fa0a6f9bf6f9746f9296f8df6f8956f84b6f8016f7b86f76f6f7276f6de6,
        0xf6966f64f6f6076f5c06f5796f5336f4ed6f4a76f4616f41c6f3d76f3926f34d,
        0x6f3096f2c56f2816f23d6f1fa6f1b76f1746f1326f0f06f0ae6f06c6f02a6efe,
        0x96efa86ef686ef276eee76eea76ee676ee286ede86eda96ed6a6ed2c6eced6ec,
        0xaf6ec716ec346ebf66ebb96eb7c6eb3f6eb026eac66ea8a6ea4e6ea126e9d76e,
        0x99c6e9606e9266e8eb6e8b06e8766e83c6e8026e7c96e78f6e7566e71d6e6e46,
        0xe6ab6e6736e63b6e6036e5cb6e5936e55b6e5246e4ed6e4b66e47f6e4496e412,
        0x6e3dc6e3a66e3706e33b6e3056e2d06e29b6e2666e2316e1fc6e1c86e1946e15,
        0xf6e12c6e0f86e0c46e0916e05e6e02a6dff86dfc56df926df606df2d6defb6de,
        0xc96de986de666de346de036ddd26dda16dd706dd3f6dd0f6dcde6dcae6dc7e6d,
        0xc4e6dc1e6dbef6dbbf6db906db616db326db036dad46daa56da776da496da1a6,
        0xd9ec6d9be6d9916d9636d9356d9086d8db6d8ae6d8816d8546d8276d7fb6d7ce,
        0x6d7a26d7766d74a6d71e6d6f26d6c76d69b6d6706d6456d61a6d5ef6d5c46d59,
        0x96d56e6d5446d51a6d4ef6d4c56d49b6d4726d4486d41e6d3f56d3cb6d3a26d3,
        0x796d3506d3276d2fe6d2d66d2ad6d2856d25c6d2346d20c6d1e46d1bc6d1956d,
        0x16d6d1466d11e6d0f76d0d06d0a96d0826d05b6d0346d00e6cfe76cfc16cf9b6,
        0xcf756cf4e6cf296cf036cedd6ceb76ce926ce6c6ce476ce226cdfd6cdd86cdb3,
        0x6cd8e6cd696cd456cd206ccfc6ccd86ccb46cc906cc6c6cc486cc246cc006cbd,
        0xd6cbb96cb966cb736cb4f6cb2c6cb096cae76cac46caa16ca7e6ca5c6ca3a6ca,
        0x176c9f56c9d36c9b16c98f6c96d6c94b6c92a6c9086c8e76c8c56c8a46c8836c,
        0x8626c8416c8206c7ff6c7de6c7be6c79d6c77d6c75c6c73c6c71c6c6fc6c6dc6,
        0xc6bc6c69c6c67c6c65c6c63d6c61d6c5fe6c5de6c5bf6c5a06c5816c5626c543,
        0x6c5246c5056c4e76c4c86c4aa6c48b6c46d6c44f6c4316c4136c3f56c3d76c3b,
        0x96c39b6c37d6c3606c3426c3256c3086c2ea6c2cd6c2b06c2936c2766c2596c2,
        0x3c6c2206c2036c1e66c1ca6c1ad6c1916c1756c1596c13d6c1216c1056c0e96c,
        0x0cd6c0b16c0966c07a6c05f6c0436c0286c00d6bff16bfd66bfbb6bfa06bf856,
        0xbf6b6bf506bf356bf1b6bf006bee66becb6beb16be976be7d6be626be486be2e,
        0x6be156bdfb6bde16bdc76bdae6bd946bd7b6bd616bd486bd2f6bd166bcfd6bce,
        0x46bccb6bcb26bc996bc806bc686bc4f6bc366bc1e6bc056bbed6bbd56bbbd6bb,
        0xa56bb8c6bb746bb5c6bb456bb2d6bb156bafd6bae66bace6bab76ba9f6ba886b,
        0xa716ba5a6ba426ba2b6ba146b9fd6b9e76b9d06b9b96b9a26b98c6b9756b95f6,
        0xb9486b9326b91c6b9056b8ef6b8d96b8c36b8ad6b8976b8816b86b6b8566b840,
        0x6b82b6b8156b7ff6b7ea6b7d56b7bf6b7aa6b7956b7806b76b6b7566b7416b72,
        0xc6b7176b7036b6ee6b6d96b6c56b6b06b69c6b6886b6736b65f6b64b6b6376b6,
        0x236b60f6b5fb6b5e76b5d36b5bf6b5ac6b5986b5846b5716b55d6b54a6b5376b,
        0x5236b5106b4fd6b4ea6b4d76b4c46b4b16b49e6b48b6b4786b4666b4536b4416,
        0xb42e6b41c6b4096b3f76b3e56b3d26b3c06b3ae6b39c6b38a6b3786b3666b354,
        0x6b3436b3316b31f6b30e6b2fc6b2eb6b2d96b2c86b2b76b2a56b2946b2836b27,
        0x26b2616b2506b23f6b22e6b21d6b20d6b1fc6b1eb6b1db6b1ca6b1ba6b1a96b1,
        0x996b1896b1786b1686b1586b1486b1386b1286b1186b1086b0f86b0e96b0d96b,
        0x0c96b0ba6b0aa6b09b6b08b6b07c6b06d6b05d6b04e6b03f6b0306b0216b0126,
        0xb0036aff46afe56afd76afc86afb96afab6af9c6af8e6af7f6af716af636af54,
        0x6af466af386af2a6af1c6af0e6af006aef26aee46aed66aec96aebb6aead6aea,
        0x06ae926ae856ae776ae6a6ae5d6ae506ae426ae356ae286ae1b6ae0e6ae016ad,
        0xf46ade76addb6adce6adc16adb56ada86ad9c6ad8f6ad836ad776ad6a6ad5e6a,
        0xd526ad466ad3a6ad2e6ad226ad166ad0a6acfe6acf26ace76acdb6accf6acc46,
        0xacb86acad6aca26ac966ac8b6ac806ac756ac6a6ac5e6ac536ac486ac3e6ac33,
        0x6ac286ac1d6ac136ac086abfd6abf36abe86abde6abd36abc96abbf6abb56aba,
        0xb6aba06ab966ab8c6ab826ab796ab6f6ab656ab5b6ab516ab486ab3e6ab356ab,
        0x2b6ab226ab196ab0f6ab066aafd6aaf46aaea6aae16aad86aad06aac76aabe6a,
        0xab56aaac6aaa46aa9b6aa926aa8a6aa816aa796aa716aa686aa606aa586aa506,
        0xaa486aa406aa386aa306aa286aa206aa186aa116aa096aa016a9fa6a9f26a9eb,
        0x6a9e46a9dc6a9d56a9ce6a9c66a9bf6a9b86a9b16a9aa6a9a36a99d6a9966a98,
        0xf6a9886a9826a97b6a9756a96e6a9686a9616a95b6a9556a94f6a9496a9426a9,
        0x3c6a9366a9316a92b6a9256a91f6a9196a9146a90e6a9096a9036a8fe6a8f86a,
        0x8f36a8ee6a8e96a8e36a8de6a8d96a8d46a8cf6a8cb6a8c66a8c16a8bc6a8b86,
        0xa8b36a8ae6a8aa6a8a66a8a16a89d6a8996a8946a8906a88c6a8886a8846a880,
        0x6a87c6a8796a8756a8716a86e6a86a6a8676a8636a8606a85c6a8596a8566a85,
        0x36a8506a84d6a84a6a8476a8446a8416a83e6a83b6a8396a8366a8346a8316a8,
        0x2f6a82d6a82a6a8286a8266a8246a8226a8206a81e6a81c6a81a6a8186a8176a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffc77feb77fca77f9977f5877f0877ea977e3b77dc077d3777ca277c0077b5,
        0x577a9e779dd77914778437776a7768b775a5774ba773cb772d7771df770e476f,
        0xe676ee676de476ce176bdc76ad6769d1768cb767c5766bf765b9764b5763b176,
        0x2ae761ac760ab75fab75ead75db175cb675bbc75ac5759cf758db757e8756f87,
        0x56097551c7543175348752617517c7509974fb874ed974dfb74d2074c4674b6e,
        0x74a99749c5748f3748227475474687745bc744f37442c74366742a2741e07411,
        0xf7406073fa373ee873e2d73d7573cbe73c0973b5573aa2739f17394273894737,
        0xe77373c73692735ea735437349d733f873355732b37321373173730d57303872,
        0xf9c72f0272e6872dd072d3972ca372c0e72b7a72ae772a56729c572936728a77,
        0x28197278d7270172677725ed72564724dd72456723d07234b722c772244721c1,
        0x72140720bf7203f71fc071f4271ec571e4871dcd71d5271cd871c5e71be671b6,
        0xe71af671a8071a0a7199571921718ad7183a717c871757716e67167671606715,
        0x9771529714bb7144e713e2713767130b712a071237711cd71164710fc7109471,
        0x02d70fc770f6170efc70e9770e3270dcf70d6b70d0970ca670c4570be370b837,
        0x0b2370ac370a6470a05709a770949708ec7088f70832707d67077b70720706c5,
        0x7066b70612705b87056070507704af7045870400703aa70353702fe702a87025,
        0x3701fe701aa7015670102700af7005c7000a6ffb86ff666ff156fec46fe746fe,
        0x236fdd36fd846fd356fce66fc976fc496fbfc6fbae6fb616fb146fac86fa7c6f,
        0xa306f9e46f9996f94e6f9046f8b96f8706f8266f7dd6f7946f74b6f7026f6ba6,
        0xf6736f62b6f5e46f59d6f5566f5106f4ca6f4846f43e6f3f96f3b46f36f6f32b,
        0x6f2e76f2a36f25f6f21c6f1d96f1966f1536f1116f0cf6f08d6f04b6f00a6efc,
        0x96ef886ef476ef076eec76ee876ee476ee086edc96ed8a6ed4b6ed0c6ecce6ec,
        0x906ec526ec156ebd76eb9a6eb5d6eb216eae46eaa86ea6c6ea306e9f56e9b96e,
        0x97e6e9436e9086e8ce6e8936e8596e81f6e7e56e7ac6e7736e7396e7006e6c86,
        0xe68f6e6576e61f6e5e76e5af6e5776e5406e5096e4d26e49b6e4646e42e6e3f7,
        0x6e3c16e38b6e3556e3206e2ea6e2b56e2806e24b6e2176e1e26e1ae6e17a6e14,
        0x56e1126e0de6e0aa6e0776e0446e0116dfde6dfab6df796df476df146dee26de,
        0xb06de7f6de4d6de1c6ddeb6ddb96dd896dd586dd276dcf76dcc66dc966dc666d,
        0xc366dc076dbd76dba86db786db496db1a6daeb6dabd6da8e6da606da316da036,
        0xd9d56d9a76d97a6d94c6d91f6d8f16d8c46d8976d86a6d83e6d8116d7e56d7b8,
        0x6d78c6d7606d7346d7086d6dd6d6b16d6866d65a6d62f6d6046d5d96d5ae6d58,
        0x46d5596d52f6d5056d4da6d4b06d4866d45d6d4336d4096d3e06d3b76d38e6d3,
        0x646d33c6d3136d2ea6d2c16d2996d2716d2486d2206d1f86d1d06d1a96d1816d,
        0x1596d1326d10b6d0e36d0bc6d0956d06e6d0486d0216cffb6cfd46cfae6cf886,
        0xcf616cf3b6cf166cef06ceca6cea56ce7f6ce5a6ce356ce0f6cdea6cdc56cda1,
        0x6cd7c6cd576cd336cd0e6ccea6ccc66cca26cc7e6cc5a6cc366cc126cbee6cbc,
        0xb6cba86cb846cb616cb3e6cb1b6caf86cad56cab26ca906ca6d6ca4b6ca286ca,
        0x066c9e46c9c26c9a06c97e6c95c6c93b6c9196c8f76c8d66c8b56c8936c8726c,
        0x8516c8306c80f6c7ef6c7ce6c7ad6c78d6c76c6c74c6c72c6c70c6c6ec6c6cc6,
        0xc6ac6c68c6c66c6c64c6c62d6c60d6c5ee6c5cf6c5b06c5906c5716c5526c534,
        0x6c5156c4f66c4d86c4b96c49b6c47c6c45e6c4406c4226c4046c3e66c3c86c3a,
        0xa6c38c6c36f6c3516c3346c3166c2f96c2dc6c2be6c2a16c2846c2686c24b6c2,
        0x2e6c2116c1f56c1d86c1bc6c19f6c1836c1676c14b6c12f6c1136c0f76c0db6c,
        0x0bf6c0a46c0886c06c6c0516c0366c01a6bfff6bfe46bfc96bfae6bf936bf786,
        0xbf5d6bf436bf286bf0d6bef36bed86bebe6bea46be8a6be706be556be3b6be22,
        0x6be086bdee6bdd46bdbb6bda16bd886bd6e6bd556bd3c6bd226bd096bcf06bcd,
        0x76bcbe6bca56bc8d6bc746bc5b6bc436bc2a6bc126bbf96bbe16bbc96bbb16bb,
        0x986bb806bb686bb516bb396bb216bb096baf26bada6bac36baab6ba946ba7c6b,
        0xa656ba4e6ba376ba206ba096b9f26b9db6b9c46b9ae6b9976b9806b96a6b9536,
        0xb93d6b9276b9106b8fa6b8e46b8ce6b8b86b8a26b88c6b8766b8616b84b6b835,
        0x6b8206b80a6b7f56b7df6b7ca6b7b56b7a06b78b6b7756b7606b74b6b7376b72,
        0x26b70d6b6f86b6e46b6cf6b6bb6b6a66b6926b67d6b6696b6556b6416b62d6b6,
        0x196b6056b5f16b5dd6b5c96b5b56b5a26b58e6b57b6b5676b5546b5406b52d6b,
        0x51a6b5076b4f36b4e06b4cd6b4ba6b4a76b4956b4826b46f6b45c6b44a6b4376,
        0xb4256b4126b4006b3ee6b3db6b3c96b3b76b3a56b3936b3816b36f6b35d6b34b,
        0x6b33a6b3286b3166b3056b2f36b2e26b2d16b2bf6b2ae6b29d6b28b6b27a6b26,
        0x96b2586b2476b2366b2266b2156b2046b1f46b1e36b1d26b1c26b1b16b1a16b1,
        0x916b1806b1706b1606b1506b1406b1306b1206b1106b1006b0f16b0e16b0d16b,
        0x0c26b0b26b0a26b0936b0846b0746b0656b0566b0476b0386b0296b01a6b00b6,
        0xaffc6afed6afde6afcf6afc16afb26afa36af956af866af786af6a6af5b6af4d,
        0x6af3f6af316af236af156af076aef96aeeb6aedd6aecf6aec26aeb46aea76ae9,
        0x96ae8c6ae7e6ae716ae636ae566ae496ae3c6ae2f6ae226ae156ae086adfb6ad,
        0xee6ade16add46adc86adbb6adae6ada26ad956ad896ad7d6ad706ad646ad586a,
        0xd4c6ad406ad346ad286ad1c6ad106ad046acf86aced6ace16acd56acca6acbe6,
        0xacb36aca76ac9c6ac916ac856ac7a6ac6f6ac646ac596ac4e6ac436ac386ac2d,
        0x6ac236ac186ac0d6ac036abf86abee6abe36abd96abce6abc46abba6abb06aba,
        0x56ab9b6ab916ab876ab7d6ab746ab6a6ab606ab566ab4d6ab436ab3a6ab306ab,
        0x276ab1d6ab146ab0b6ab016aaf86aaef6aae66aadd6aad46aacb6aac26aab96a,
        0xab16aaa86aa9f6aa976aa8e6aa866aa7d6aa756aa6d6aa646aa5c6aa546aa4c6,
        0xaa446aa3c6aa346aa2c6aa246aa1c6aa146aa0d6aa056a9fe6a9f66a9ef6a9e7,
        0x6a9e06a9d96a9d16a9ca6a9c36a9bc6a9b56a9ae6a9a76a9a06a9996a9926a98,
        0xc6a9856a97e6a9786a9716a96b6a9656a95e6a9586a9526a94c6a9456a93f6a9,
        0x396a9336a92e6a9286a9226a91c6a9176a9116a90b6a9066a9006a8fb6a8f66a,
        0x8f06a8eb6a8e66a8e16a8dc6a8d76a8d26a8cd6a8c86a8c36a8bf6a8ba6a8b56,
        0xa8b16a8ac6a8a86a8a36a89f6a89b6a8976a8926a88e6a88a6a8866a8826a87e,
        0x6a87b6a8776a8736a86f6a86c6a8686a8656a8616a85e6a85b6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a8406a83d6a83a6a8386a8356a8326a8306a8,
        0x2e6a82b6a8296a8276a8256a8236a8216a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 192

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
        checkHeight grid (reachTick 138 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 138 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 138 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 192 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 192 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 138 192 :=
    (Slice.join 141759
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 192 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 192 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 192 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P192
