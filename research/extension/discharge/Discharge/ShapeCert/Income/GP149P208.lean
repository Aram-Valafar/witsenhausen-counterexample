import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfeb7bfab7bf427beb27bdfc7bd277bc2e7bb1b7b9ef7b8ab7b7547b5e,
        0xf7b47c7b2fd7b1757afe87ae557acc17ab2a7a9917a7fb7a6667a4d27a3417a1,
        0xb47a02a79ea479d2379ba679a2e798bb7974d795e3794807931f791c57907078,
        0xf2078dd478c8e78b4b78a0e788d6787a278672785467841f782fc781de780c27,
        0x7fac77e9977d8a77c7e77b7677a71779707787277778776817758d7749c773ae,
        0x772c3771da770f57701276f3276e5576d7b76ca276bcd76afa76a297695a7688,
        0xe767c4766fc7663676572764b1763f17633476278761be761077605075f9c75e,
        0xea75e3975d8a75cdd75c3175b8775ade75a3775992758ee7584b757aa7570b75,
        0x66c755d0755347549a754017536a752d37523e751aa751187508774ff674f677,
        0x4ed974e4c74dc174d3674cad74c2474b9c74b1674a9174a0c749897490674885,
        0x748047478474705746887460b7458f74513744997441f743a77432f742b87424,
        0x1741cc74157740e37407073ffe73f8c73f1b73eab73e3b73dcc73d5e73cf173c,
        0x8473c1873bac73b4273ad773a6e73a057399d73935738ce73868738027379d73,
        0x738736d4736717360e735ac7354a734e97348873428733c8733697330b732ad7,
        0x324f731f2731967313a730de730837302972fce72f7572f1c72ec372e6b72e13,
        0x72dbc72d6572d0e72cb872c6372c0e72bb972b6572b1172abd72a6a72a18729c,
        0x57297472922728d17288072830727e07279172741726f3726a47265672608725,
        0xbb7256e72521724d5724897243e723f2723a87235d72313722c97227f7223672,
        0x1ed721a47215c72114720cc720857203e71ff771fb171f6b71f2571edf71e9a7,
        0x1e5571e1071dcc71d8871d4471d0171cbd71c7a71c3871bf571bb371b7171b2f,
        0x71aee71aad71a6c71a2c719eb719ab7196b7192c718ed718ad7186f71830717f,
        0x2717b47177671738716fb716be716817164471608715cc715907155471518714,
        0xdd714a2714677142c713f2713b87137e713447130a712d1712987125f7122671,
        0x1ee711b67117d711467110e710d67109f710687103170ffa70fc470f8d70f577,
        0x0f2170eec70eb670e8170e4b70e1670de270dad70d7970d4470d1070cdc70ca8,
        0x70c7570c4270c0e70bdb70ba870b7670b4370b1170adf70aad70a7b70a4970a1,
        0x8709e6709b5709847095370922708f2708c270891708617083170802707d2707,
        0xa3707737074470715706e6706b8706897065b7062d705ff705d1705a37057570,
        0x5487051a704ed704c070493704667043a7040d703e1703b5703897035d703317,
        0x0305702da702ae70283702587022d70202701d7701ad70182701587012e70104,
        0x700da700b0700867005d700337000a6ffe16ffb86ff8f6ff666ff3d6ff156fee,
        0xc6fec46fe9c6fe736fe4b6fe246fdfc6fdd46fdad6fd856fd5e6fd376fd106fc,
        0xe96fcc26fc9c6fc756fc4f6fc286fc026fbdc6fbb66fb906fb6a6fb446fb1f6f,
        0xaf96fad46faaf6fa8a6fa656fa406fa1b6f9f66f9d26f9ad6f9896f9656f9406,
        0xf91c6f8f86f8d46f8b16f88d6f86a6f8466f8236f7ff6f7dc6f7b96f7966f773,
        0x6f7516f72e6f70b6f6e96f6c76f6a46f6826f6606f63e6f61c6f5fb6f5d96f5b,
        0x76f5966f5746f5536f5326f5116f4f06f4cf6f4ae6f48d6f46d6f44c6f42b6f4,
        0x0b6f3eb6f3cb6f3ab6f38a6f36b6f34b6f32b6f30b6f2ec6f2cc6f2ad6f28d6f,
        0x26e6f24f6f2306f2116f1f26f1d36f1b56f1966f1786f1596f13b6f11c6f0fe6,
        0xf0e06f0c26f0a46f0866f0686f04b6f02d6f00f6eff26efd56efb76ef9a6ef7d,
        0x6ef606ef436ef266ef096eeec6eed06eeb36ee976ee7a6ee5e6ee426ee266ee0,
        0x96eded6edd16edb66ed9a6ed7e6ed626ed476ed2b6ed106ecf46ecd96ecbe6ec,
        0xa36ec886ec6d6ec526ec376ec1c6ec026ebe76ebcd6ebb26eb986eb7d6eb636e,
        0xb496eb2f6eb156eafb6eae16eac76eaad6ea946ea7a6ea616ea476ea2e6ea156,
        0xe9fb6e9e26e9c96e9b06e9976e97e6e9656e94d6e9346e91b6e9036e8ea6e8d2,
        0x6e8b96e8a16e8896e8716e8596e8416e8296e8116e7f96e7e16e7ca6e7b26e79,
        0xa6e7836e76c6e7546e73d6e7266e70f6e6f76e6e06e6c96e6b36e69c6e6856e6,
        0x6e6e6586e6416e62b6e6146e5fe6e5e76e5d16e5bb6e5a56e58f6e5796e5636e,
        0x54d6e5376e5216e50c6e4f66e4e06e4cb6e4b56e4a06e48b6e4756e4606e44b6,
        0xe4366e4216e40c6e3f76e3e26e3ce6e3b96e3a46e3906e37b6e3676e3526e33e,
        0x6e32a6e3156e3016e2ed6e2d96e2c56e2b16e29d6e2896e2766e2626e24e6e23,
        0xb6e2276e2146e2006e1ed6e1da6e1c66e1b36e1a06e18d6e17a6e1676e1546e1,
        0x416e12e6e11c6e1096e0f66e0e46e0d16e0bf6e0ac6e09a6e0886e0766e0646e,
        0x0516e03f6e02d6e01b6e00a6dff86dfe66dfd46dfc36dfb16df9f6df8e6df7c6,
        0xdf6b6df5a6df486df376df266df156df046def36dee26ded16dec06deaf6de9f,
        0x6de8e6de7d6de6d6de5c6de4c6de3b6de2b6de1b6de0b6ddfa6ddea6ddda6ddc,
        0xa6ddba6ddaa6dd9a6dd8b6dd7b6dd6b6dd5b6dd4c6dd3c6dd2d6dd1d6dd0e6dc,
        0xff6dcef6dce06dcd16dcc26dcb36dca46dc956dc866dc776dc686dc596dc4a6d,
        0xc3c6dc2d6dc1f6dc106dc026dbf36dbe56dbd76dbc86dbba6dbac6db9e6db906,
        0xdb826db746db666db586db4a6db3d6db2f6db216db146db066daf96daeb6dade,
        0x6dad16dac36dab66daa96da9c6da8f6da826da756da686da5b6da4e6da416da3,
        0x56da286da1b6da0f6da026d9f66d9e96d9dd6d9d16d9c46d9b86d9ac6d9a06d9,
        0x946d9886d97c6d9706d9646d9586d94d6d9416d9356d92a6d91e6d9136d9076d,
        0x8fc6d8f06d8e56d8da6d8cf6d8c36d8b86d8ad6d8a26d8976d88c6d8816d8776,
        0xd86c6d8616d8566d84c6d8416d8376d82c6d8226d8186d80d6d8036d7f96d7ef,
        0x6d7e46d7da6d7d06d7c66d7bd6d7b36d7a96d79f6d7956d78c6d7826d7786d76,
        0xf6d7666d75c6d7536d7496d7406d7376d72e6d7256d71c6d7136d70a6d7016d6,
        0xf86d6ef6d6e66d6dd6d6d56d6cc6d6c46d6bb6d6b36d6aa6d6a26d6996d6916d,
        0x6896d6816d6796d6716d6696d6616d6596d6516d6496d6416d6396d6326d62a6,
        0xd6236d61b6d6146d60c6d6056d5fd6d5f66d5ef6d5e86d5e16d5da6d5d36d5cc,
        0x6d5c56d5be6d5b76d5b06d5aa6d5a36d59c6d5966d58f6d5896d5826d57c6d57,
        0x66d56f6d5696d5636d55d6d5576d5516d54b6d5456d53f6d5396d5346d52e6d5,
        0x286d5236d51d6d5186d5126d50d6d5076d5026d4fd6d4f86d4f36d4ee6d4e96d,
        0x4e46d4df6d4da6d4d56d4d06d4cb6d4c76d4c26d4be6d4b96d4b56d4b06d4ac6,
        0xd4a86d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d4806d47c6d478,
        0x6d4756d4716d46d6d46a6d4676d4636d4606d45d6d45a6d4566d4536d4506d44,
        0xd6d44b6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4286d4256d4236d4216d4206d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bff57bfcb7bf777befa7be577bd917bca97bba37ba837b94b7b7fe7b6a07b53,
        0x47b3ba7b2377b0ac7af1c7ad897abf37aa5b7a8c37a72e7a59a7a4077a2787a0,
        0xed79f6579de279c6279ae87997279802796967952f793ce792717911978fc678,
        0xe7878d2f78beb78aab789717883a78708785db784b27838d7826c7814f780367,
        0x7f2177e1077d0377bf977af2779f0778f0777f4776fb77606775137742477337,
        0x7724e771677708376fa276ec376de776d0e76c3776b6376a90769c1768f37682,
        0x87675f76698765d4765117645176392762d57621b76162760ab75ff675f4375e,
        0x9175de175d3375c8675bdb75b3275a8a759e47593f7589c757fa7575a756bb75,
        0x61e75582754e77544d753b57531e75289751f475161750cf7503e74fae74f207,
        0x4e9374e0674d7b74cf174c6874be074b5974ad374a4e749ca74947748c574844,
        0x747c474745746c674649745cc74551744d67445c743e37436a742f37427c7420,
        0x6741917411d740a97403773fc473f5373ee373e7373e0373d9573d2773cba73c,
        0x4e73be273b7773b0c73aa373a39739d173969739027389b73835737cf7376b73,
        0x706736a37363f735dd7357b73519734b873458733f8733997333a732dc7327e7,
        0x3221731c4731687310c730b17305672ffb72fa272f4872eef72e9772e3f72de7,
        0x72d9072d3a72ce372c8d72c3872be372b8f72b3b72ae772a9472a41729ee7299,
        0xc7294b728f9728a97285872808727b8727697271a726cb7267d7262f725e2725,
        0x9572548724fb724af7246372418723cd7238272338722ee722a47225b7221172,
        0x1c97218072138720f0720a9720627201b71fd471f8e71f4871f0271ebd71e787,
        0x1e3371dee71daa71d6671d2271cdf71c9c71c5971c1671bd471b9271b5071b0f,
        0x71ace71a8d71a4c71a0b719cb7198b7194c7190c718cd7188e7184f71811717d,
        0x371795717577171a716dc7169f7166271626715ea715ae7157271536714fb714,
        0xbf714847144a7140f713d57139b7136171327712ee712b57127c712437120a71,
        0x1d271199711617112a710f2710bb710837104c7101670fdf70fa970f7270f3c7,
        0x0f0670ed170e9b70e6670e3170dfc70dc770d9370d5e70d2a70cf670cc270c8f,
        0x70c5b70c2870bf570bc270b8f70b5c70b2a70af870ac670a9470a6270a30709f,
        0xf709ce7099d7096c7093b7090a708da708a9708797084970819707ea707ba707,
        0x8b7075c7072d706fe706cf706a0706727064470616705e8705ba7058c7055e70,
        0x53170504704d7704aa7047d7045070423703f7703cb7039f70373703477031b7,
        0x02ef702c4702997026d7024270217701ed701c2701977016d7014370119700ef,
        0x700c57009b70071700487001e6fff56ffcc6ffa36ff7a6ff516ff296ff006fed,
        0x86feb06fe876fe5f6fe386fe106fde86fdc16fd996fd726fd4b6fd236fcfd6fc,
        0xd66fcaf6fc886fc626fc3b6fc156fbef6fbc96fba36fb7d6fb576fb326fb0c6f,
        0xae76fac16fa9c6fa776fa526fa2d6fa096f9e46f9bf6f99b6f9776f9526f92e6,
        0xf90a6f8e66f8c36f89f6f87b6f8586f8346f8116f7ee6f7cb6f7a86f7856f762,
        0x6f73f6f71d6f6fa6f6d86f6b66f6936f6716f64f6f62d6f60b6f5ea6f5c86f5a,
        0x76f5856f5646f5426f5216f5006f4df6f4be6f49e6f47d6f45c6f43c6f41b6f3,
        0xfb6f3db6f3bb6f39a6f37a6f35b6f33b6f31b6f2fb6f2dc6f2bc6f29d6f27e6f,
        0x25f6f2406f2216f2026f1e36f1c46f1a56f1876f1686f14a6f12c6f10d6f0ef6,
        0xf0d16f0b36f0956f0776f05a6f03c6f01e6f0016efe36efc66efa96ef8c6ef6e,
        0x6ef516ef346ef186eefb6eede6eec26eea56ee896ee6c6ee506ee346ee176edf,
        0xb6eddf6edc36eda86ed8c6ed706ed556ed396ed1e6ed026ece76eccc6ecb06ec,
        0x956ec7a6ec5f6ec456ec2a6ec0f6ebf46ebda6ebbf6eba56eb8b6eb706eb566e,
        0xb3c6eb226eb086eaee6ead46eaba6eaa16ea876ea6d6ea546ea3b6ea216ea086,
        0xe9ef6e9d66e9bc6e9a36e98b6e9726e9596e9406e9276e90f6e8f66e8de6e8c6,
        0x6e8ad6e8956e87d6e8656e84d6e8356e81d6e8056e7ed6e7d56e7be6e7a66e78,
        0xf6e7776e7606e7496e7316e71a6e7036e6ec6e6d56e6be6e6a76e6906e67a6e6,
        0x636e64c6e6366e61f6e6096e5f36e5dc6e5c66e5b06e59a6e5846e56e6e5586e,
        0x5426e52c6e5166e5016e4eb6e4d66e4c06e4ab6e4956e4806e46b6e4566e4416,
        0xe42c6e4176e4026e3ed6e3d86e3c36e3af6e39a6e3856e3716e35c6e3486e334,
        0x6e31f6e30b6e2f76e2e36e2cf6e2bb6e2a76e2936e27f6e26c6e2586e2446e23,
        0x16e21d6e20a6e1f66e1e36e1d06e1bd6e1aa6e1966e1836e1706e15d6e14b6e1,
        0x386e1256e1126e1006e0ed6e0db6e0c86e0b66e0a36e0916e07f6e06d6e05a6e,
        0x0486e0366e0246e0126e0016dfef6dfdd6dfcb6dfba6dfa86df976df856df746,
        0xdf626df516df406df2f6df1e6df0c6defb6deea6deda6dec96deb86dea76de96,
        0x6de866de756de656de546de446de336de236de136de026ddf26dde26ddd26ddc,
        0x26ddb26dda26dd926dd836dd736dd636dd546dd446dd346dd256dd166dd066dc,
        0xf76dce86dcd86dcc96dcba6dcab6dc9c6dc8d6dc7e6dc6f6dc616dc526dc436d,
        0xc356dc266dc176dc096dbfa6dbec6dbde6dbcf6dbc16dbb36dba56db976db896,
        0xdb7b6db6d6db5f6db516db446db366db286db1b6db0d6db006daf26dae56dad7,
        0x6daca6dabd6dab06daa26da956da886da7b6da6e6da616da556da486da3b6da2,
        0xe6da226da156da096d9fc6d9f06d9e36d9d76d9cb6d9be6d9b26d9a66d99a6d9,
        0x8e6d9826d9766d96a6d95e6d9526d9476d93b6d92f6d9246d9186d90d6d9016d,
        0x8f66d8eb6d8df6d8d46d8c96d8be6d8b36d8a86d89d6d8926d8876d87c6d8716,
        0xd8676d85c6d8516d8476d83c6d8326d8276d81d6d8126d8086d7fe6d7f46d7ea,
        0x6d7df6d7d56d7cb6d7c16d7b86d7ae6d7a46d79a6d7916d7876d77d6d7746d76,
        0xa6d7616d7576d74e6d7456d73c6d7326d7296d7206d7176d70e6d7056d6fc6d6,
        0xf36d6eb6d6e26d6d96d6d06d6c86d6bf6d6b76d6ae6d6a66d69e6d6956d68d6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6456d63d6d6366d62e6d6266,
        0xd61f6d6176d6106d6086d6016d5fa6d5f36d5eb6d5e46d5dd6d5d66d5cf6d5c8,
        0x6d5c16d5ba6d5b46d5ad6d5a66d5a06d5996d5926d58c6d5866d57f6d5796d57,
        0x36d56c6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5366d5316d52b6d5,
        0x256d5206d51a6d5156d50f6d50a6d5056d5006d4fa6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d36d4ce6d4c96d4c46d4c06d4bb6d4b76d4b26d4ae6d4aa6,
        0xd4a56d4a16d49d6d4996d4956d4916d48d6d4896d4856d4816d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4436d4416d43e6d43b6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4266d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 208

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
        checkHeight grid (reachTick 149 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 208 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 208 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 208 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 208 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 208 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P208
