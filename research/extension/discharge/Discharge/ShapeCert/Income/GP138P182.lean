import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P182

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000757fd757f6757e9757d7757c0757a5757847575f7573575706756d27569,
        0xb7565e7561e755d97559075543754f27549d75445753e97538a75328752c2752,
        0x59751ee751807510f7509b7502574fad74f3374eb674e3874db874d3674cb274,
        0xc2d74ba774b1f74a9674a0c74981748f474867747d97474a746bb7462b7459a7,
        0x450974478743e674354742c17422f7419c741097407673fe473f5173ebe73e2b,
        0x73d9973d0673c7473be273b5073abe73a2d7399c7390c7387c737ec7375d736c,
        0xe7363f735b173523734967340a7337d732f273266731dc73152730c87303f72f,
        0xb772f2f72ea872e2172d9b72d1572c9072c0c72b8872b0572a8272a007297f72,
        0x8fe7287d727fe7277f727007268272605725887250c72491724167239b723227,
        0x22a972230721b872141720ca7205471fde71f6971ef471e8071e0d71d9a71d28,
        0x71cb671c4571bd471b6471af571a8671a17719aa7193c718cf71863717f77178,
        0xc71721716b77164d715e47157b71513714ab71444713dd7137771311712ac712,
        0x47711e37117f7111c710b97105670ff470f9370f3270ed170e7170e1170db270,
        0xd5370cf470c9670c3970bdb70b7f70b2270ac670a6b70a10709b57095b709017,
        0x08a77084e707f67079d70745706ee7069770640705ea705947053e704e970494,
        0x7043f703eb7039770344702f17029e7024b701f9701a87015670105700b47006,
        0x4700146ffc46ff756ff266fed76fe896fe3b6fded6fd9f6fd526fd066fcb96fc,
        0x6d6fc216fbd56fb8a6fb3f6faf46faaa6fa606fa166f9cc6f9836f93a6f8f26f,
        0x8a96f8616f8196f7d26f78a6f7436f6fd6f6b66f6706f62a6f5e46f59f6f55a6,
        0xf5156f4d06f48c6f4486f4046f3c16f37d6f33a6f2f76f2b56f2726f2306f1ee,
        0x6f1ad6f16b6f12a6f0e96f0a96f0686f0286efe86efa86ef696ef296eeea6eea,
        0xb6ee6d6ee2e6edf06edb26ed746ed376ecfa6ecbd6ec806ec436ec076ebca6eb,
        0x8e6eb526eb176eadb6eaa06ea656ea2a6e9f06e9b56e97b6e9416e9076e8cd6e,
        0x8946e85b6e8226e7e96e7b06e7786e73f6e7076e6cf6e6986e6606e6296e5f16,
        0xe5ba6e5846e54d6e5166e4e06e4aa6e4746e43e6e4096e3d36e39e6e3696e334,
        0x6e2ff6e2cb6e2966e2626e22e6e1fa6e1c66e1936e15f6e12c6e0f96e0c66e09,
        0x36e0616e02e6dffc6dfca6df986df666df346df036ded16dea06de6f6de3e6de,
        0x0e6dddd6ddac6dd7c6dd4c6dd1c6dcec6dcbc6dc8d6dc5d6dc2e6dbff6dbd06d,
        0xba16db726db446db156dae76dab96da8b6da5d6da2f6da026d9d46d9a76d97a6,
        0xd94c6d91f6d8f36d8c66d8996d86d6d8416d8156d7e96d7bd6d7916d7656d73a,
        0x6d70e6d6e36d6b86d68d6d6626d6376d60d6d5e26d5b86d58e6d5636d5396d51,
        0x06d4e66d4bc6d4936d4696d4406d4176d3ee6d3c56d39c6d3736d34a6d3226d2,
        0xfa6d2d16d2a96d2816d2596d2316d20a6d1e26d1bb6d1936d16c6d1456d11e6d,
        0x0f76d0d06d0aa6d0836d05d6d0366d0106cfea6cfc46cf9e6cf786cf526cf2d6,
        0xcf076cee26cebc6ce976ce726ce4d6ce286ce036cddf6cdba6cd956cd716cd4d,
        0x6cd296cd046cce06ccbc6cc996cc756cc516cc2e6cc0a6cbe76cbc46cba16cb7,
        0xe6cb5b6cb386cb156caf36cad06caae6ca8b6ca696ca476ca256ca036c9e16c9,
        0xbf6c99d6c97c6c95a6c9396c9176c8f66c8d56c8b46c8936c8726c8516c8306c,
        0x8106c7ef6c7cf6c7ae6c78e6c76e6c74e6c72e6c70e6c6ee6c6ce6c6af6c68f6,
        0xc66f6c6506c6316c6116c5f26c5d36c5b46c5956c5766c5586c5396c51a6c4fc,
        0x6c4dd6c4bf6c4a16c4836c4656c4476c4296c40b6c3ed6c3cf6c3b26c3946c37,
        0x76c3596c33c6c31f6c3026c2e56c2c86c2ab6c28e6c2716c2546c2386c21b6c1,
        0xff6c1e26c1c66c1aa6c18e6c1726c1566c13a6c11e6c1026c0e76c0cb6c0af6c,
        0x0946c0796c05d6c0426c0276c00c6bff16bfd66bfbb6bfa06bf856bf6b6bf506,
        0xbf366bf1b6bf016bee76becc6beb26be986be7e6be646be4a6be306be176bdfd,
        0x6bde36bdca6bdb06bd976bd7e6bd656bd4b6bd326bd196bd006bce76bccf6bcb,
        0x66bc9d6bc846bc6c6bc536bc3b6bc236bc0a6bbf26bbda6bbc26bbaa6bb926bb,
        0x7a6bb626bb4a6bb336bb1b6bb046baec6bad56babd6baa66ba8f6ba786ba616b,
        0xa4a6ba336ba1c6ba056b9ee6b9d76b9c16b9aa6b9946b97d6b9676b9506b93a6,
        0xb9246b90e6b8f86b8e26b8cc6b8b66b8a06b88a6b8756b85f6b8496b8346b81e,
        0x6b8096b7f46b7de6b7c96b7b46b79f6b78a6b7756b7606b74b6b7366b7226b70,
        0xd6b6f86b6e46b6cf6b6bb6b6a76b6926b67e6b66a6b6566b6426b62e6b61a6b6,
        0x066b5f26b5de6b5cb6b5b76b5a46b5906b57d6b5696b5566b5436b52f6b51c6b,
        0x5096b4f66b4e36b4d06b4bd6b4aa6b4986b4856b4726b4606b44d6b43b6b4286,
        0xb4166b4046b3f16b3df6b3cd6b3bb6b3a96b3976b3856b3736b3626b3506b33e,
        0x6b32d6b31b6b3096b2f86b2e76b2d56b2c46b2b36b2a26b2916b27f6b26e6b25,
        0xe6b24d6b23c6b22b6b21a6b20a6b1f96b1e96b1d86b1c86b1b76b1a76b1976b1,
        0x866b1766b1666b1566b1466b1366b1266b1166b1076b0f76b0e76b0d86b0c86b,
        0x0b96b0a96b09a6b08a6b07b6b06c6b05d6b04e6b03e6b02f6b0216b0126b0036,
        0xaff46afe56afd76afc86afb96afab6af9c6af8e6af806af716af636af556af47,
        0x6af386af2a6af1c6af0e6af016aef36aee56aed76aeca6aebc6aeae6aea16ae9,
        0x36ae866ae796ae6b6ae5e6ae516ae446ae376ae2a6ae1d6ae106ae036adf66ad,
        0xe96addd6add06adc36adb76adaa6ad9e6ad916ad856ad796ad6d6ad606ad546a,
        0xd486ad3c6ad306ad246ad186ad0c6ad016acf56ace96acde6acd26acc76acbb6,
        0xacb06aca46ac996ac8e6ac836ac786ac6d6ac626ac576ac4c6ac416ac366ac2b,
        0x6ac206ac166ac0b6ac016abf66abec6abe16abd76abcd6abc26abb86abae6aba,
        0x46ab9a6ab906ab866ab7c6ab726ab696ab5f6ab556ab4c6ab426ab386ab2f6ab,
        0x266ab1c6ab136ab0a6ab016aaf76aaee6aae56aadc6aad36aaca6aac26aab96a,
        0xab06aaa86aa9f6aa966aa8e6aa856aa7d6aa756aa6c6aa646aa5c6aa546aa4c6,
        0xaa446aa3c6aa346aa2c6aa246aa1c6aa156aa0d6aa056a9fe6a9f66a9ef6a9e8,
        0x6a9e06a9d96a9d26a9ca6a9c36a9bc6a9b56a9ae6a9a76a9a16a99a6a9936a98,
        0xc6a9866a97f6a9796a9726a96c6a9656a95f6a9596a9536a94c6a9466a9406a9,
        0x3a6a9346a92e6a9296a9236a91d6a9176a9126a90c6a9076a9016a8fc6a8f76a,
        0x8f16a8ec6a8e76a8e26a8dd6a8d86a8d36a8ce6a8c96a8c46a8c06a8bb6a8b66,
        0xa8b26a8ad6a8a96a8a46a8a06a89c6a8986a8936a88f6a88b6a8876a8836a87f,
        0x6a87c6a8786a8746a8706a86d6a8696a8666a8626a85f6a85c6a8586a8556a85,
        0x26a84f6a84c6a8496a8466a8436a8406a83e6a83b6a8386a8366a8336a8316a8,
        0x2f6a82c6a82a6a8286a8266a8236a8216a81f6a81e6a81c6a81a6a8186a8166a,
        0x8156a8136a8126a8106a80f6a80e6a80c6a80b6a80a6a8096a8086a8076a8066,
        0xa8056a8046a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x757ff757fa757ef757e0757cc757b375795757727574a7571d756ec756b67567,
        0xc7563e755fb755b4755697551a754c77547175417753b975359752f57528d752,
        0x23751b775147750d57506074fe974f7074ef474e7774df874d7774cf474c7074,
        0xbea74b6374ada74a50749c67493a748ad74820747917470274673745e2745517,
        0x44c07442f7439d7430a74278741e574152740c07402d73f9a73f0773e7473de2,
        0x73d4f73cbd73c2b73b9973b0773a76739e573954738c473834737a4737157368,
        0x6735f87356a734dc73450733c373337732ac73221731977310d7308372ffb72f,
        0x7372eeb72e6472dde72d5872cd272c4e72bca72b4672ac372a41729bf7293e72,
        0x8bd7283d727be7273f726c172643725c67254a724ce72453723d87235e722e57,
        0x226c721f47217c721057208f7201971fa371f2e71eba71e4671dd371d6171cef,
        0x71c7d71c0d71b9c71b2c71abd71a4f719e07197371906718997182d717c17175,
        0x6716ec7168271618715b071547714df7147871411713aa71344712df7127a712,
        0x15711b17114d710ea710877102570fc370f6270f0170ea170e4170de170d8270,
        0xd2370cc570c6770c0a70bad70b5070af470a9870a3d709e2709887092e708d47,
        0x087b70822707c9707717071a706c27066b70615705be7056970513704be70469,
        0x70415703c17036d7031a702c77027470222701d07017f7012e700dd7008c7003,
        0xc6ffec6ff9d6ff4d6fefe6feb06fe626fe146fdc66fd796fd2c6fcdf6fc936fc,
        0x476fbfb6fbb06fb646fb1a6facf6fa856fa3b6f9f16f9a86f95f6f9166f8cd6f,
        0x8856f83d6f7f56f7ae6f7676f7206f6d96f6936f64d6f6076f5c26f57c6f5376,
        0xf4f36f4ae6f46a6f4266f3e26f39f6f35c6f3196f2d66f2936f2516f20f6f1cd,
        0x6f18c6f14b6f10a6f0c96f0886f0486f0086efc86ef886ef496ef0a6eecb6ee8,
        0xc6ee4e6ee0f6edd16ed936ed566ed186ecdb6ec9e6ec616ec256ebe86ebac6eb,
        0x706eb346eaf96eabe6ea826ea486ea0d6e9d26e9986e95e6e9246e8ea6e8b16e,
        0x8776e83e6e8056e7cc6e7946e75b6e7236e6eb6e6b36e67c6e6446e60d6e5d66,
        0xe59f6e5686e5326e4fb6e4c56e48f6e4596e4236e3ee6e3b96e3836e34e6e31a,
        0x6e2e56e2b06e27c6e2486e2146e1e06e1ad6e1796e1466e1136e0e06e0ad6e07,
        0xa6e0476e0156dfe36dfb16df7f6df4d6df1c6deea6deb96de886de576de266dd,
        0xf56ddc56dd946dd646dd346dd046dcd46dca56dc756dc466dc166dbe76dbb86d,
        0xb8a6db5b6db2c6dafe6dad06daa26da746da466da186d9eb6d9bd6d9906d9636,
        0xd9366d9096d8dc6d8b06d8836d8576d82b6d7ff6d7d36d7a76d77b6d7506d724,
        0x6d6f96d6ce6d6a26d6786d64d6d6226d5f76d5cd6d5a36d5786d54e6d5246d4f,
        0xb6d4d16d4a76d47e6d4546d42b6d4026d3d96d3b06d3876d35f6d3366d30e6d2,
        0xe56d2bd6d2956d26d6d2456d21e6d1f66d1ce6d1a76d1806d1596d1316d10b6d,
        0x0e46d0bd6d0966d0706d0496d0236cffd6cfd76cfb16cf8b6cf656cf3f6cf1a6,
        0xcef46cecf6ceaa6ce846ce5f6ce3a6ce166cdf16cdcc6cda86cd836cd5f6cd3b,
        0x6cd166ccf26ccce6ccab6cc876cc636cc406cc1c6cbf96cbd66cbb26cb8f6cb6,
        0xc6cb496cb276cb046cae16cabf6ca9c6ca7a6ca586ca366ca146c9f26c9d06c9,
        0xae6c98c6c96b6c9496c9286c9076c8e56c8c46c8a36c8826c8626c8416c8206c,
        0x7ff6c7df6c7bf6c79e6c77e6c75e6c73e6c71e6c6fe6c6de6c6be6c69f6c67f6,
        0xc6606c6406c6216c6026c5e36c5c46c5a56c5866c5676c5486c52a6c50b6c4ed,
        0x6c4ce6c4b06c4926c4746c4566c4386c41a6c3fc6c3de6c3c06c3a36c3856c36,
        0x86c34b6c32d6c3106c2f36c2d66c2b96c29c6c27f6c2636c2466c22a6c20d6c1,
        0xf16c1d46c1b86c19c6c1806c1646c1486c12c6c1106c0f46c0d96c0bd6c0a26c,
        0x0866c06b6c0506c0346c0196bffe6bfe36bfc86bfae6bf936bf786bf5d6bf436,
        0xbf286bf0e6bef46bed96bebf6bea56be8b6be716be576be3d6be246be0a6bdf0,
        0x6bdd76bdbd6bda46bd8a6bd716bd586bd3f6bd266bd0d6bcf46bcdb6bcc26bca,
        0x96bc916bc786bc606bc476bc2f6bc176bbfe6bbe66bbce6bbb66bb9e6bb866bb,
        0x6e6bb566bb3f6bb276bb0f6baf86bae06bac96bab26ba9a6ba836ba6c6ba556b,
        0xa3e6ba276ba106b9f96b9e36b9cc6b9b56b99f6b9886b9726b95c6b9456b92f6,
        0xb9196b9036b8ed6b8d76b8c16b8ab6b8956b87f6b86a6b8546b83f6b8296b814,
        0x6b7fe6b7e96b7d46b7bf6b7a96b7946b77f6b76b6b7566b7416b72c6b7176b70,
        0x36b6ee6b6da6b6c56b6b16b69d6b6886b6746b6606b64c6b6386b6246b6106b5,
        0xfc6b5e86b5d56b5c16b5ad6b59a6b5866b5736b5606b54c6b5396b5266b5136b,
        0x5006b4ed6b4da6b4c76b4b46b4a16b48e6b47c6b4696b4566b4446b4316b41f6,
        0xb40d6b3fb6b3e86b3d66b3c46b3b26b3a06b38e6b37c6b36a6b3596b3476b335,
        0x6b3246b3126b3016b2ef6b2de6b2cd6b2bb6b2aa6b2996b2886b2776b2666b25,
        0x56b2446b2336b2236b2126b2016b1f16b1e06b1d06b1bf6b1af6b19f6b18f6b1,
        0x7e6b16e6b15e6b14e6b13e6b12e6b11e6b10f6b0ff6b0ef6b0df6b0d06b0c06b,
        0x0b16b0a16b0926b0836b0736b0646b0556b0466b0376b0286b0196b00a6affb6,
        0xafed6afde6afcf6afc16afb26afa46af956af876af786af6a6af5c6af4e6af40,
        0x6af316af236af156af086aefa6aeec6aede6aed06aec36aeb56aea86ae9a6ae8,
        0xd6ae7f6ae726ae656ae586ae4a6ae3d6ae306ae236ae166ae096adfc6adf06ad,
        0xe36add66adca6adbd6adb06ada46ad986ad8b6ad7f6ad736ad666ad5a6ad4e6a,
        0xd426ad366ad2a6ad1e6ad126ad076acfb6acef6ace46acd86accc6acc16acb66,
        0xacaa6ac9f6ac946ac886ac7d6ac726ac676ac5c6ac516ac466ac3b6ac316ac26,
        0x6ac1b6ac106ac066abfb6abf16abe66abdc6abd26abc76abbd6abb36aba96ab9,
        0xf6ab956ab8b6ab816ab776ab6d6ab646ab5a6ab506ab476ab3d6ab346ab2a6ab,
        0x216ab186ab0e6ab056aafc6aaf36aaea6aae16aad86aacf6aac66aabd6aab56a,
        0xaac6aaa36aa9b6aa926aa8a6aa816aa796aa716aa686aa606aa586aa506aa486,
        0xaa406aa386aa306aa286aa206aa186aa116aa096aa026a9fa6a9f36a9eb6a9e4,
        0x6a9dd6a9d56a9ce6a9c76a9c06a9b96a9b26a9ab6a9a46a99d6a9966a9906a98,
        0x96a9826a97c6a9756a96f6a9686a9626a95c6a9566a94f6a9496a9436a93d6a9,
        0x376a9316a92c6a9266a9206a91a6a9156a90f6a90a6a9046a8ff6a8f96a8f46a,
        0x8ef6a8ea6a8e46a8df6a8da6a8d56a8d06a8cc6a8c76a8c26a8bd6a8b96a8b46,
        0xa8b06a8ab6a8a76a8a26a89e6a89a6a8966a8916a88d6a8896a8856a8816a87e,
        0x6a87a6a8766a8726a86f6a86b6a8686a8646a8616a85d6a85a6a8576a8546a85,
        0x16a84e6a84b6a8486a8456a8426a83f6a83c6a83a6a8376a8356a8326a8306a8,
        0x2d6a82b6a8296a8276a8256a8226a8206a81f6a81d6a81b6a8196a8176a8166a,
        0x8146a8136a8116a8106a80e6a80d6a80c6a80b6a8096a8086a8076a8076a8066,
        0xa8056a8046a8036a8036a8026a8026a8016a8016a8016a8006a8006a8006a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 138 182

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
        checkHeight grid (reachTick 138 182) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 138 182 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 138 182 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 138 182 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 138 182 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 138 182 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 138 182 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 182 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 182 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 138 182 :=
    (Slice.join 141759
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 138 182 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 182 140800 141759 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 182 141760 141823 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 138 182 :=
    (Slice.join 141759
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP138P182
