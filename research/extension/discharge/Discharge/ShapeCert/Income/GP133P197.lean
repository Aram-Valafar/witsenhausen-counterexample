import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793e8793a17932b79289791bd790ce78fb878e8578d3778bcf78a53788c,
        0x87872e78588783d9782257806c77eb177cf477b377797c777c37760d77459772,
        0xaa7710176f5b76dba76c1e76a88768f87676d765e776468762ed761797600a75,
        0xea075d3c75bdd75a837592e757de756947554d7540c752d0751977506474f347,
        0x4e0974ce274bc074aa0749857486e7475a7464b7453e74435743307422d7412e,
        0x7403273f3a73e4473d5173c6173b7473a89739a2738bd737da736fa7361d7354,
        0x27346973393732bf731ed7311e7305072f8572ebc72df472d2f72c6c72bab72a,
        0xeb72a2e72972728b8727ff7274972694725e17252f7247f723d1723247227972,
        0x1cf721267207f71fda71f3571e9371df171d5171cb271c1571b7971ade71a447,
        0x19ab719147187e717e971755716c271630715a07151071482713f571368712dd,
        0x71252711c971141710b97103370fad70f2970ea570e2270da070d1f70c9f70c1,
        0xf70ba170b2370aa670a2a709af70935708bb70842707ca70752706dc70666705,
        0xf07057c705087049570423703b170340702d070260701f17018270115700a770,
        0x03b6ffcf6ff646fef96fe8f6fe256fdbd6fd546fcec6fc856fc1f6fbb96fb536,
        0xfaee6fa8a6fa266f9c26f9606f8fd6f89b6f83a6f7d96f7796f7196f6ba6f65b,
        0x6f5fd6f59f6f5416f4e46f4886f42c6f3d06f3756f31a6f2c06f2666f20d6f1b,
        0x46f15c6f1036f0ac6f0546effe6efa76ef516eefb6eea66ee516edfd6eda96ed,
        0x556ed026ecaf6ec5c6ec0a6ebb86eb676eb166eac56ea746ea246e9d56e9856e,
        0x9366e8e86e8996e84b6e7fe6e7b06e7636e7176e6ca6e67e6e6336e5e76e59c6,
        0xe5516e5076e4bd6e4736e42a6e3e06e3976e34f6e3066e2be6e2776e22f6e1e8,
        0x6e1a16e15a6e1146e0ce6e0886e0436dffd6dfb86df746df2f6deeb6dea76de6,
        0x36de206dddd6dd9a6dd576dd156dcd36dc916dc4f6dc0e6dbcd6db8c6db4b6db,
        0x0b6dacb6da8b6da4b6da0c6d9cc6d98d6d94f6d9106d8d26d8946d8566d8186d,
        0x7db6d79d6d7606d7246d6e76d6ab6d66f6d6336d5f76d5bc6d5806d5456d50a6,
        0xd4d06d4956d45b6d4216d3e76d3ad6d3746d33a6d3016d2c96d2906d2576d21f,
        0x6d1e76d1af6d1776d1406d1086d0d16d09a6d0636d02d6cff66cfc06cf8a6cf5,
        0x46cf1e6cee96ceb36ce7e6ce496ce146cddf6cdab6cd766cd426cd0e6ccda6cc,
        0xa76cc736cc406cc0d6cbda6cba76cb746cb416cb0f6cadd6caab6ca796ca476c,
        0xa156c9e46c9b36c9826c9516c9206c8ef6c8bf6c88e6c85e6c82e6c7fe6c7ce6,
        0xc79f6c76f6c7406c7116c6e26c6b36c6846c6556c6276c5f86c5ca6c59c6c56e,
        0x6c5406c5136c4e56c4b86c48b6c45e6c4316c4046c3d76c3aa6c37e6c3526c32,
        0x66c2f96c2ce6c2a26c2766c24b6c21f6c1f46c1c96c19e6c1736c1486c11d6c0,
        0xf36c0c96c09e6c0746c04a6c0206bff66bfcd6bfa36bf7a6bf516bf276befe6b,
        0xed56bead6be846be5b6be336be0a6bde26bdba6bd926bd6a6bd426bd1b6bcf36,
        0xbccc6bca46bc7d6bc566bc2f6bc086bbe16bbbb6bb946bb6e6bb476bb216bafb,
        0x6bad56baaf6ba896ba636ba3e6ba186b9f36b9ce6b9a86b9836b95e6b93a6b91,
        0x56b8f06b8cc6b8a76b8836b85e6b83a6b8166b7f26b7ce6b7ab6b7876b7636b7,
        0x406b71d6b6f96b6d66b6b36b6906b66d6b64a6b6286b6056b5e36b5c06b59e6b,
        0x57c6b55a6b5386b5166b4f46b4d26b4b06b48f6b46d6b44c6b42b6b40a6b3e86,
        0xb3c76b3a66b3866b3656b3446b3246b3036b2e36b2c36b2a26b2826b2626b242,
        0x6b2226b2036b1e36b1c36b1a46b1846b1656b1466b1276b1076b0e86b0c96b0a,
        0xb6b08c6b06d6b04f6b0306b0126aff36afd56afb76af996af7b6af5d6af3f6af,
        0x216af046aee66aec96aeab6ae8e6ae706ae536ae366ae196adfc6addf6adc26a,
        0xda66ad896ad6c6ad506ad346ad176acfb6acdf6acc36aca76ac8b6ac6f6ac536,
        0xac376ac1c6ac006abe56abc96abae6ab936ab776ab5c6ab416ab266ab0b6aaf1,
        0x6aad66aabb6aaa06aa866aa6b6aa516aa376aa1d6aa026a9e86a9ce6a9b46a99,
        0xa6a9816a9676a94d6a9346a91a6a9016a8e76a8ce6a8b56a89c6a8836a86a6a8,
        0x516a8386a81f6a8066a7ed6a7d56a7bc6a7a46a78b6a7736a75b6a7436a72a6a,
        0x7126a6fa6a6e36a6cb6a6b36a69b6a6836a66c6a6546a63d6a6266a60e6a5f76,
        0xa5e06a5c96a5b26a59b6a5846a56d6a5566a53f6a5296a5126a4fc6a4e56a4cf,
        0x6a4b86a4a26a48c6a4766a4606a44a6a4346a41e6a4086a3f26a3dd6a3c76a3b,
        0x16a39c6a3876a3716a35c6a3476a3316a31c6a3076a2f26a2dd6a2c86a2b46a2,
        0x9f6a28a6a2766a2616a24d6a2386a2246a20f6a1fb6a1e76a1d36a1bf6a1ab6a,
        0x1976a1836a16f6a15b6a1486a1346a1216a10d6a0fa6a0e66a0d36a0c06a0ac6,
        0xa0996a0866a0736a0606a04d6a03a6a0286a0156a00269ff069fdd69fcb69fb8,
        0x69fa669f9369f8169f6f69f5d69f4b69f3969f2769f1569f0369ef169ee069ec,
        0xe69ebc69eab69e9969e8869e7669e6569e5469e4369e3169e2069e0f69dfe69d,
        0xed69ddd69dcc69dbb69daa69d9a69d8969d7969d6869d5869d4869d3769d2769,
        0xd1769d0769cf769ce769cd769cc769cb769ca769c9869c8869c7869c6969c596,
        0x9c4a69c3a69c2b69c1c69c0d69bfe69bee69bdf69bd069bc169bb369ba469b95,
        0x69b8669b7869b6969b5b69b4c69b3e69b2f69b2169b1369b0569af669ae869ad,
        0xa69acc69abe69ab169aa369a9569a8769a7a69a6c69a5f69a5169a4469a3669a,
        0x2969a1c69a0e69a01699f4699e7699da699cd699c0699b4699a76999a6998e69,
        0x98169974699686995b6994f69943699376992a6991e6991269906698fa698ee6,
        0x98e2698d6698cb698bf698b3698a86989c69891698856987a6986e6986369858,
        0x6984d69842698376982c69821698166980b69800697f5697eb697e0697d6697c,
        0xb697c1697b6697ac697a2697976978d69783697796976f697656975b69751697,
        0x476973e697346972a69721697176970e69704696fb696f2696e8696df696d669,
        0x6cd696c4696bb696b2696a9696a0696986968f696866967e696756966d696646,
        0x965c696546964b696436963b696336962b696236961b696136960b69604695fc,
        0x695f4695ed695e5695de695d6695cf695c8695c0695b9695b2695ab695a46959,
        0xd695966958f69588695826957b695746956e69567695616955a695546954e695,
        0x47695416953b695356952f69529695236951d69518695126950c695076950169,
        0x4fb694f6694f1694eb694e6694e1694dc694d7694d2694cd694c8694c3694be6,
        0x94b9694b5694b0694ab694a7694a26949e6949a69495694916948d6948969485,
        0x694816947d6947969475694716946e6946a6946769463694606945c694596945,
        0x6694526944f6944c694496944669443694406943e6943b694386943669433694,
        0x306942e6942c69429694276942569423694216941f6941d6941b694196941769,
        0x416694146941369411694106940e6940d6940c6940a694096940869407694066,
        0x9405694056940469403694036940269402694016940169401694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793f4793c479365792d979222791447904278f1d78ddc78c8178b0f7898b787f,
        0x978658784ae782fc7814577f8b77dd077c1377a567789d776e5775317737f771,
        0xd37702b76e8876cea76b51769bd76830766a876526763a976231760bf75f5375,
        0xdec75c8a75b2e759d67588475737755ef754ab7536c75232750fc74fcb74e9d7,
        0x4d7474c5074b2f74a12748f9747e3746d1745c3744b9743b2742ae741ad740af,
        0x73fb573ebe73dc973cd873be973afe73a157392e7384b7376a7368b735af734d,
        0x5733fd733287325573185730b672fea72f2072e5772d9172ccd72c0b72b4a72a,
        0x8c729cf729147285b727a4726ee7263a72588724d7724287237a722ce7222372,
        0x17a720d27202c71f8771ee471e4271da171d0271c6371bc671b2b71a90719f77,
        0x195f718c9718337179f7170b71679715e871558714c97143b713ae7132271297,
        0x7120e71185710fd7107670ff070f6b70ee670e6370de170d5f70cdf70c5f70be,
        0x070b6270ae570a68709ec70972708f77087e708067078e70717706a07062b705,
        0xb670542704ce7045c703ea70378703087029870228701b97014b700de7007170,
        0x0056ff996ff2e6fec46fe5a6fdf16fd886fd206fcb96fc526fbec6fb866fb216,
        0xfabc6fa586f9f46f9916f92e6f8cc6f86b6f80a6f7a96f7496f6e96f68a6f62c,
        0x6f5ce6f5706f5136f4b66f45a6f3fe6f3a36f3486f2ed6f2936f23a6f1e06f18,
        0x86f12f6f0d76f0806f0296efd26ef7c6ef266eed16ee7c6ee276edd36ed7f6ed,
        0x2b6ecd86ec856ec336ebe16eb8f6eb3e6eaed6ea9d6ea4c6e9fc6e9ad6e95e6e,
        0x90f6e8c06e8726e8246e7d76e78a6e73d6e6f16e6a46e6586e60d6e5c26e5776,
        0xe52c6e4e26e4986e44e6e4056e3bc6e3736e32a6e2e26e29a6e2536e20b6e1c4,
        0x6e17e6e1376e0f16e0ab6e0656e0206dfdb6df966df516df0d6dec96de856de4,
        0x26ddfe6ddbb6dd796dd366dcf46dcb26dc706dc2f6dbed6dbac6db6c6db2b6da,
        0xeb6daab6da6b6da2b6d9ec6d9ad6d96e6d92f6d8f16d8b36d8756d8376d7f96d,
        0x7bc6d77f6d7426d7056d6c96d68d6d6516d6156d5d96d59e6d5636d5286d4ed6,
        0xd4b26d4786d43e6d4046d3ca6d3906d3576d31e6d2e56d2ac6d2746d23b6d203,
        0x6d1cb6d1936d15b6d1246d0ed6d0b66d07f6d0486d0116cfdb6cfa56cf6f6cf3,
        0x96cf036cece6ce996ce636ce2e6cdfa6cdc56cd916cd5c6cd286ccf46ccc06cc,
        0x8d6cc596cc266cbf36cbc06cb8d6cb5b6cb286caf66cac46ca926ca606ca2e6c,
        0x9fd6c9cb6c99a6c9696c9386c9076c8d76c8a66c8766c8466c8166c7e66c7b66,
        0xc7876c7576c7286c6f96c6ca6c69b6c66c6c63e6c6106c5e16c5b36c5856c557,
        0x6c52a6c4fc6c4cf6c4a16c4746c4476c41a6c3ed6c3c16c3946c3686c33c6c30,
        0xf6c2e36c2b86c28c6c2606c2356c20a6c1de6c1b36c1886c15d6c1336c1086c0,
        0xde6c0b36c0896c05f6c0356c00b6bfe26bfb86bf8f6bf656bf3c6bf136beea6b,
        0xec16be986be706be476be1f6bdf66bdce6bda66bd7e6bd566bd2e6bd076bcdf6,
        0xbcb86bc916bc6a6bc426bc1c6bbf56bbce6bba76bb816bb5a6bb346bb0e6bae8,
        0x6bac26ba9c6ba766ba516ba2b6ba066b9e06b9bb6b9966b9716b94c6b9276b90,
        0x26b8de6b8b96b8956b8716b84c6b8286b8046b7e06b7bd6b7996b7756b7526b7,
        0x2e6b70b6b6e86b6c56b6a26b67f6b65c6b6396b6166b5f46b5d16b5af6b58d6b,
        0x56b6b5496b5276b5056b4e36b4c16b4a06b47e6b45d6b43b6b41a6b3f96b3d86,
        0xb3b76b3966b3756b3556b3346b3136b2f36b2d36b2b26b2926b2726b2526b232,
        0x6b2126b1f36b1d36b1b36b1946b1756b1556b1366b1176b0f86b0d96b0ba6b09,
        0xb6b07d6b05e6b03f6b0216b0036afe46afc66afa86af8a6af6c6af4e6af306af,
        0x126aef56aed76aeba6ae9c6ae7f6ae626ae456ae286ae0b6adee6add16adb46a,
        0xd976ad7b6ad5e6ad426ad256ad096aced6acd16acb56ac996ac7d6ac616ac456,
        0xac296ac0e6abf26abd76abbb6aba06ab856ab6a6ab4f6ab346ab196aafe6aae3,
        0x6aac86aaae6aa936aa796aa5e6aa446aa2a6aa0f6a9f56a9db6a9c16a9a76a98,
        0xe6a9746a95a6a9406a9276a90d6a8f46a8db6a8c16a8a86a88f6a8766a85d6a8,
        0x446a82b6a8126a7fa6a7e16a7c96a7b06a7986a77f6a7676a74f6a7376a71e6a,
        0x7066a6ee6a6d76a6bf6a6a76a68f6a6786a6606a6496a6316a61a6a6036a5eb6,
        0xa5d46a5bd6a5a66a58f6a5786a5616a54b6a5346a51d6a5076a4f06a4da6a4c4,
        0x6a4ad6a4976a4816a46b6a4556a43f6a4296a4136a3fd6a3e76a3d26a3bc6a3a,
        0x76a3916a37c6a3666a3516a33c6a3276a3126a2fd6a2e86a2d36a2be6a2a96a2,
        0x956a2806a26b6a2576a2426a22e6a21a6a2056a1f16a1dd6a1c96a1b56a1a16a,
        0x18d6a1796a1656a1526a13e6a12a6a1176a1036a0f06a0dd6a0c96a0b66a0a36,
        0xa0906a07d6a06a6a0576a0446a0316a01e6a00c69ff969fe669fd469fc169faf,
        0x69f9d69f8a69f7869f6669f5469f4269f3069f1e69f0c69efa69ee869ed769ec,
        0x569eb369ea269e9069e7f69e6e69e5c69e4b69e3a69e2969e1869e0769df669d,
        0xe569dd469dc369db369da269d9169d8169d7069d6069d5069d3f69d2f69d1f69,
        0xd0f69cff69cef69cdf69ccf69cbf69caf69c9f69c9069c8069c7169c6169c526,
        0x9c4269c3369c2469c1469c0569bf669be769bd869bc969bba69bab69b9c69b8e,
        0x69b7f69b7069b6269b5369b4569b3769b2869b1a69b0c69afd69aef69ae169ad,
        0x369ac569ab769aaa69a9c69a8e69a8069a7369a6569a5869a4a69a3d69a3069a,
        0x2269a1569a08699fb699ee699e1699d4699c7699ba699ad699a1699946998769,
        0x97b6996e6996269955699496993d6993069924699186990c69900698f4698e86,
        0x98dc698d0698c5698b9698ad698a2698966988b6987f69874698696985e69852,
        0x698476983c69831698266981b6981069806697fb697f0697e5697db697d0697c,
        0x6697bb697b1697a76979c69792697886977e697746976a69760697566974c697,
        0x43697396972f697266971c697126970969700696f6696ed696e4696db696d269,
        0x6c8696bf696b7696ae696a56969c696936968b69682696796967169669696606,
        0x965869650696476963f696376962f696276961f696176960f6960769600695f8,
        0x695f0695e9695e1695da695d3695cb695c4695bd695b6695ae695a7695a06959,
        0x9695936958c695856957e69578695716956a695646955d69557695516954b695,
        0x446953e69538695326952c69526695206951a695156950f6950969504694fe69,
        0x4f9694f3694ee694e9694e3694de694d9694d4694cf694ca694c5694c0694bc6,
        0x94b7694b2694ae694a9694a5694a06949c69497694936948f6948b6948769483,
        0x6947f6947b6947769473694706946c6946869465694616945e6945b694576945,
        0x4694516944e6944b6944869445694426943f6943c69439694376943469432694,
        0x2f6942d6942b69428694266942469422694206941e6941c6941a694186941769,
        0x4156941369412694106940f6940e6940c6940b6940a694096940869407694066,
        0x9405694046940469403694026940269401694016940169400694006940069400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 133 197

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
        checkHeight grid (reachTick 133 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 133 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 133 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 133 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 133 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 133 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 133 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 197 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 197 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 133 197 :=
    (Slice.join 136639
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 133 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 197 135680 136639 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 197 136640 136703 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 133 197 :=
    (Slice.join 136639
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP133P197
