import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847fb847ec847d3847b0847838474e8470f846c7846778461e845bd8455,
        0x5844e68446f843f284370842e88425b841c8841318409783ff983f5783eb283e,
        0x0b83d6183cb583c0783b5783aa6839f4839418388d837d9837248366f835bb83,
        0x505834518339c832e88323483181830cf8301d82f6c82ebc82e0c82d5e82cb08,
        0x2c0482b5982aaf82a058295d828b6828108276c826c98262682585824e682447,
        0x823a98230d82272821d982140820a88201281f7d81eea81e5781dc581d3581ca,
        0x681c1881b8b81aff81a75819eb81963818db81855817d08174c816c881646815,
        0xc581545814c681448813cb8134f812d381259811e081167810f0810798100480,
        0xf8f80f1b80ea880e3680dc480d5380ce480c7580c0780b9980b2d80ac180a568,
        0x09ec8098280919808b18084a807e38077d80718806b380650805ec8058a80528,
        0x804c78046680406803a780348802ea8028d80230801d3801788011d800c28006,
        0x88000f7ffb67ff5d7ff067feae7fe587fe027fdac7fd577fd027fcae7fc5a7fc,
        0x077fbb57fb627fb117fabf7fa6f7fa1e7f9cf7f97f7f9307f8e27f8947f8467f,
        0x7f97f7ac7f7607f7147f6c97f67e7f6337f5e97f59f7f5557f50c7f4c47f47b7,
        0xf4347f3ec7f3a57f35e7f3187f2d27f28c7f2477f2027f1bd7f1797f1357f0f1,
        0x7f0ae7f06b7f0287efe67efa47ef637ef217eee07eea07ee5f7ee1f7ede07eda,
        0x07ed617ed227ece47eca67ec687ec2a7ebed7ebb07eb737eb377eafa7eabe7ea,
        0x837ea477ea0c7e9d17e9977e95d7e9237e8e97e8af7e8767e83d7e8047e7cc7e,
        0x7937e75b7e7237e6ec7e6b57e67e7e6477e6107e5da7e5a47e56e7e5387e5037,
        0xe4cd7e4987e4647e42f7e3fb7e3c77e3937e35f7e32c7e2f87e2c57e2927e260,
        0x7e22d7e1fb7e1c97e1977e1667e1347e1037e0d27e0a17e0707e0407e0107dfe,
        0x07dfb07df807df507df217def27dec37de947de667de377de097dddb7ddad7dd,
        0x7f7dd527dd247dcf77dcca7dc9d7dc707dc447dc177dbeb7dbbf7db937db687d,
        0xb3c7db117dae57daba7da8f7da657da3a7da0f7d9e57d9bb7d9917d9677d93d7,
        0xd9147d8ea7d8c17d8987d86f7d8467d81e7d7f57d7cd7d7a47d77c7d7547d72c,
        0x7d7057d6dd7d6b67d68e7d6677d6407d6197d5f37d5cc7d5a57d57f7d5597d53,
        0x37d50d7d4e77d4c17d49c7d4767d4517d42c7d4067d3e27d3bd7d3987d3737d3,
        0x4f7d32a7d3067d2e27d2be7d29a7d2767d2537d22f7d20c7d1e97d1c57d1a27d,
        0x17f7d15c7d13a7d1177d0f57d0d27d0b07d08e7d06c7d04a7d0287d0067cfe47,
        0xcfc37cfa17cf807cf5f7cf3e7cf1d7cefc7cedb7ceba7ce9a7ce797ce597ce39,
        0x7ce187cdf87cdd87cdb87cd997cd797cd597cd3a7cd1a7ccfb7ccdc7ccbd7cc9,
        0xe7cc7f7cc607cc417cc237cc047cbe67cbc77cba97cb8b7cb6d7cb4f7cb317cb,
        0x137caf57cad77caba7ca9c7ca7f7ca627ca457ca277ca0a7c9ee7c9d17c9b47c,
        0x9977c97b7c95e7c9427c9257c9097c8ed7c8d17c8b57c8997c87d7c8617c8457,
        0xc82a7c80e7c7f37c7d87c7bc7c7a17c7867c76b7c7507c7357c71a7c6ff7c6e5,
        0x7c6ca7c6b07c6957c67b7c6617c6477c62c7c6127c5f87c5de7c5c57c5ab7c59,
        0x17c5787c55e7c5457c52b7c5127c4f97c4e07c4c67c4ad7c4957c47c7c4637c4,
        0x4a7c4317c4197c4007c3e87c3cf7c3b77c39f7c3877c36f7c3577c33f7c3277c,
        0x30f7c2f77c2df7c2c87c2b07c2997c2817c26a7c2537c23b7c2247c20d7c1f67,
        0xc1df7c1c87c1b17c19b7c1847c16d7c1577c1407c12a7c1137c0fd7c0e77c0d0,
        0x7c0ba7c0a47c08e7c0787c0627c04c7c0377c0217c00b7bff67bfe07bfcb7bfb,
        0x57bfa07bf8b7bf757bf607bf4b7bf367bf217bf0c7bef77bee27becd7beb97be,
        0xa47be907be7b7be677be527be3e7be297be157be017bded7bdd97bdc57bdb17b,
        0xd9d7bd897bd757bd617bd4e7bd3a7bd277bd137bd007bcec7bcd97bcc67bcb27,
        0xbc9f7bc8c7bc797bc667bc537bc407bc2d7bc1a7bc077bbf57bbe27bbcf7bbbd,
        0x7bbaa7bb987bb867bb737bb617bb4f7bb3c7bb2a7bb187bb067baf47bae27bad,
        0x07babf7baad7ba9b7ba897ba787ba667ba557ba437ba327ba207ba0f7b9fe7b9,
        0xec7b9db7b9ca7b9b97b9a87b9977b9867b9757b9647b9547b9437b9327b9227b,
        0x9117b9007b8f07b8df7b8cf7b8bf7b8ae7b89e7b88e7b87e7b86e7b85d7b84d7,
        0xb83d7b82e7b81e7b80e7b7fe7b7ee7b7df7b7cf7b7bf7b7b07b7a07b7917b781,
        0x7b7727b7637b7537b7447b7357b7267b7177b7077b6f87b6ea7b6db7b6cc7b6b,
        0xd7b6ae7b69f7b6917b6827b6737b6657b6567b6487b6397b62b7b61d7b60e7b6,
        0x007b5f27b5e47b5d57b5c77b5b97b5ab7b59d7b58f7b5827b5747b5667b5587b,
        0x54a7b53d7b52f7b5227b5147b5077b4f97b4ec7b4de7b4d17b4c47b4b77b4a97,
        0xb49c7b48f7b4827b4757b4687b45b7b44e7b4417b4357b4287b41b7b40e7b402,
        0x7b3f57b3e97b3dc7b3d07b3c37b3b77b3aa7b39e7b3927b3857b3797b36d7b36,
        0x17b3557b3497b33d7b3317b3257b3197b30d7b3027b2f67b2ea7b2de7b2d37b2,
        0xc77b2bc7b2b07b2a57b2997b28e7b2827b2777b26c7b2617b2557b24a7b23f7b,
        0x2347b2297b21e7b2137b2087b1fd7b1f27b1e87b1dd7b1d27b1c87b1bd7b1b27,
        0xb1a87b19d7b1937b1887b17e7b1747b1697b15f7b1557b14a7b1407b1367b12c,
        0x7b1227b1187b10e7b1047b0fa7b0f07b0e67b0dd7b0d37b0c97b0c07b0b67b0a,
        0xc7b0a37b0997b0907b0867b07d7b0747b06a7b0617b0587b04e7b0457b03c7b0,
        0x337b02a7b0217b0187b00f7b0067affd7aff47afec7afe37afda7afd27afc97a,
        0xfc07afb87afaf7afa77af9e7af967af8d7af857af7d7af757af6c7af647af5c7,
        0xaf547af4c7af447af3c7af347af2c7af247af1c7af147af0d7af057aefd7aef6,
        0x7aeee7aee67aedf7aed77aed07aec87aec17aeba7aeb27aeab7aea47ae9d7ae9,
        0x57ae8e7ae877ae807ae797ae727ae6b7ae647ae5d7ae577ae507ae497ae427ae,
        0x3c7ae357ae2e7ae287ae217ae1b7ae147ae0e7ae087ae017adfb7adf57adee7a,
        0xde87ade27addc7add67add07adca7adc47adbe7adb87adb27adac7ada77ada17,
        0xad9b7ad957ad907ad8a7ad857ad7f7ad7a7ad747ad6f7ad6a7ad647ad5f7ad5a,
        0x7ad547ad4f7ad4a7ad457ad407ad3b7ad367ad317ad2c7ad277ad237ad1e7ad1,
        0x97ad147ad107ad0b7ad067ad027acfd7acf97acf47acf07acec7ace77ace37ac,
        0xdf7acdb7acd67acd27acce7acca7acc67acc27acbe7acba7acb67acb37acaf7a,
        0xcab7aca77aca47aca07ac9d7ac997ac957ac927ac8f7ac8b7ac887ac857ac817,
        0xac7e7ac7b7ac787ac757ac717ac6e7ac6b7ac687ac667ac637ac607ac5d7ac5a,
        0x7ac587ac557ac527ac507ac4d7ac4b7ac487ac467ac437ac417ac3f7ac3c7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847fd847f3847df847c18479a847698472e846eb8469f8464a845ed845898451,
        0xd844aa84431843b18432b842a1842118417d840e48404783fa883f0483e5e83d,
        0xb583d0a83c5d83bae83afe83a4c8399a838e7838338377e836c9836148355f83,
        0x4ab833f6833418328d831da831278307582fc482f1382e6382db582d0782c5a8,
        0x2bae82b0382a59829b18290982863827be8271a82677825d58253582496823f8,
        0x8235b822bf822258218c820f48205d81fc781f3381ea081e0e81d7d81ced81c5,
        0xf81bd181b4581aba81a2f819a78191f81898818128178d8170a8168781605815,
        0x858150581487814098138c81311812968121c811a38112b810b48103e80fc980,
        0xf5580ee180e6e80dfd80d8c80d1b80cac80c3e80bd080b6380af780a8b80a218,
        0x09b78094d808e58087d80816807b08074a806e6806818061e805bb80559804f7,
        0x8049680436803d68037780319802bb8025e80201801a58014a800ef800958003,
        0xb7ffe27ff897ff317feda7fe837fe2c7fdd77fd817fd2c7fcd87fc847fc317fb,
        0xde7fb8b7fb397fae87fa977fa467f9f67f9a77f9587f9097f8bb7f86d7f8207f,
        0x7d37f7867f73a7f6ee7f6a37f6587f60e7f5c47f57a7f5317f4e87f49f7f4577,
        0xf4107f3c87f3817f33b7f2f57f2af7f2697f2247f1df7f19b7f1577f1137f0d0,
        0x7f08c7f04a7f0077efc57ef837ef427ef017eec07ee807ee3f7ee007edc07ed8,
        0x17ed427ed037ecc57ec877ec497ec0b7ebce7eb917eb557eb187eadc7eaa17ea,
        0x657ea2a7e9ef7e9b47e97a7e93f7e9067e8cc7e8927e8597e8207e7e87e7af7e,
        0x7777e73f7e7087e6d07e6997e6627e62b7e5f57e5bf7e5897e5537e51d7e4e87,
        0xe4b37e47e7e4497e4157e3e17e3ad7e3797e3457e3127e2df7e2ac7e2797e246,
        0x7e2147e1e27e1b07e17e7e14d7e11b7e0ea7e0b97e0897e0587e0287dff87dfc,
        0x87df987df687df397df097deda7deac7de7d7de4e7de207ddf27ddc47dd967dd,
        0x687dd3b7dd0e7dce07dcb37dc877dc5a7dc2e7dc017dbd57dba97db7d7db527d,
        0xb267dafb7dad07daa57da7a7da4f7da257d9fa7d9d07d9a67d97c7d9527d9297,
        0xd8ff7d8d67d8ad7d8847d85b7d8327d8097d7e17d7b87d7907d7687d7407d718,
        0x7d6f17d6c97d6a27d67b7d6547d62d7d6067d5df7d5b97d5927d56c7d5467d52,
        0x07d4fa7d4d47d4ae7d4897d4637d43e7d4197d3f47d3cf7d3aa7d3867d3617d3,
        0x3d7d3187d2f47d2d07d2ac7d2887d2657d2417d21e7d1fa7d1d77d1b47d1917d,
        0x16e7d14b7d1287d1067d0e37d0c17d09f7d07d7d05b7d0397d0177cff57cfd47,
        0xcfb27cf917cf707cf4e7cf2d7cf0c7ceeb7cecb7ceaa7ce8a7ce697ce497ce28,
        0x7ce087cde87cdc87cda87cd897cd697cd4a7cd2a7cd0b7cceb7cccc7ccad7cc8,
        0xe7cc6f7cc517cc327cc137cbf57cbd67cbb87cb9a7cb7c7cb5e7cb407cb227cb,
        0x047cae67cac97caab7ca8e7ca707ca537ca367ca197c9fc7c9df7c9c27c9a67c,
        0x9897c96c7c9507c9337c9177c8fb7c8df7c8c37c8a77c88b7c86f7c8537c8387,
        0xc81c7c8017c7e57c7ca7c7af7c7937c7787c75d7c7427c7287c70d7c6f27c6d8,
        0x7c6bd7c6a37c6887c66e7c6547c6397c61f7c6057c5eb7c5d27c5b87c59e7c58,
        0x47c56b7c5517c5387c51f7c5057c4ec7c4d37c4ba7c4a17c4887c46f7c4567c4,
        0x3e7c4257c40d7c3f47c3dc7c3c37c3ab7c3937c37b7c3637c34b7c3337c31b7c,
        0x3037c2eb7c2d47c2bc7c2a47c28d7c2767c25e7c2477c2307c2197c2027c1eb7,
        0xc1d47c1bd7c1a67c18f7c1787c1627c14b7c1357c11e7c1087c0f27c0db7c0c5,
        0x7c0af7c0997c0837c06d7c0577c0417c02c7c0167c0007bfeb7bfd57bfc07bfa,
        0xa7bf957bf807bf6b7bf567bf407bf2b7bf167bf027beed7bed87bec37beae7be,
        0x9a7be857be717be5c7be487be347be1f7be0b7bdf77bde37bdcf7bdbb7bda77b,
        0xd937bd7f7bd6b7bd587bd447bd307bd1d7bd097bcf67bce37bccf7bcbc7bca97,
        0xbc967bc827bc6f7bc5c7bc497bc367bc247bc117bbfe7bbeb7bbd97bbc67bbb4,
        0x7bba17bb8f7bb7c7bb6a7bb587bb467bb337bb217bb0f7bafd7baeb7bad97bac,
        0x77bab67baa47ba927ba817ba6f7ba5d7ba4c7ba3a7ba297ba187ba067b9f57b9,
        0xe47b9d37b9c27b9b17b9a07b98f7b97e7b96d7b95c7b94b7b93a7b92a7b9197b,
        0x9097b8f87b8e87b8d77b8c77b8b67b8a67b8967b8867b8767b8657b8557b8457,
        0xb8357b8267b8167b8067b7f67b7e67b7d77b7c77b7b77b7a87b7987b7897b77a,
        0x7b76a7b75b7b74c7b73c7b72d7b71e7b70f7b7007b6f17b6e27b6d37b6c47b6b,
        0x57b6a77b6987b6897b67b7b66c7b65d7b64f7b6417b6327b6247b6157b6077b5,
        0xf97b5eb7b5dd7b5ce7b5c07b5b27b5a47b5967b5887b57b7b56d7b55f7b5517b,
        0x5447b5367b5287b51b7b50d7b5007b4f27b4e57b4d87b4ca7b4bd7b4b07b4a37,
        0xb4967b4897b47c7b46f7b4627b4557b4487b43b7b42e7b4217b4157b4087b3fb,
        0x7b3ef7b3e27b3d67b3c97b3bd7b3b07b3a47b3987b38c7b37f7b3737b3677b35,
        0xb7b34f7b3437b3377b32b7b31f7b3137b3077b2fc7b2f07b2e47b2d97b2cd7b2,
        0xc17b2b67b2aa7b29f7b2947b2887b27d7b2727b2667b25b7b2507b2457b23a7b,
        0x22f7b2247b2197b20e7b2037b1f87b1ed7b1e27b1d87b1cd7b1c27b1b87b1ad7,
        0xb1a27b1987b18e7b1837b1797b16e7b1647b15a7b1507b1457b13b7b1317b127,
        0x7b11d7b1137b1097b0ff7b0f57b0eb7b0e27b0d87b0ce7b0c47b0bb7b0b17b0a,
        0x87b09e7b0947b08b7b0827b0787b06f7b0667b05c7b0537b04a7b0417b0387b0,
        0x2f7b0267b01d7b0147b00b7b0027aff97aff07afe77afdf7afd67afcd7afc57a,
        0xfbc7afb37afab7afa27af9a7af927af897af817af797af707af687af607af587,
        0xaf507af487af407af387af307af287af207af187af107af097af017aef97aef2,
        0x7aeea7aee37aedb7aed47aecc7aec57aebd7aeb67aeaf7aea77aea07ae997ae9,
        0x27ae8b7ae847ae7d7ae767ae6f7ae687ae617ae5a7ae537ae4c7ae467ae3f7ae,
        0x387ae327ae2b7ae257ae1e7ae187ae117ae0b7ae047adfe7adf87adf17adeb7a,
        0xde57addf7add97add37adcd7adc77adc17adbb7adb57adaf7ada97ada47ad9e7,
        0xad987ad937ad8d7ad877ad827ad7c7ad777ad727ad6c7ad677ad627ad5c7ad57,
        0x7ad527ad4d7ad487ad437ad3e7ad397ad347ad2f7ad2a7ad257ad207ad1b7ad1,
        0x77ad127ad0d7ad097ad047ad007acfb7acf77acf27acee7ace97ace57ace17ac,
        0xdd7acd87acd47acd07accc7acc87acc47acc07acbc7acb87acb57acb17acad7a,
        0xca97aca67aca27ac9e7ac9b7ac977ac947ac907ac8d7ac897ac867ac837ac807,
        0xac7c7ac797ac767ac737ac707ac6d7ac6a7ac677ac647ac617ac5e7ac5c7ac59,
        0x7ac567ac547ac517ac4e7ac4c7ac497ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1f7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac117ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 242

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
        checkHeight grid (reachTick 203 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P242
