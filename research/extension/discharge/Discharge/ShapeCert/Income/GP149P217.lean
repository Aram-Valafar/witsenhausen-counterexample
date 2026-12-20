import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P217

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e3ba7e2eb7e19f7dfe47ddcf7db7b7d8e97d6397d3707d09a7cdbf7cae,
        0xb7c81c7c5587c2a07bff97bd617badb7b8647b5fd7b3a87b1637af2d7ad057aa,
        0xed7a8e37a6e67a4f67a3127a13a79f6e79dad79bf679a4b798a77970e7957e79,
        0x3f679277790ff78f8f78e2678cc578b6a78a16788c8787807863e78502783cb7,
        0x829a7816e7804777f2477e0777cee77bd977ac8779bc778b4777af776af775b2,
        0x774b8773c2772d0771e0770f47700b76f2576e4276d6276c8576baa76ad2769f,
        0xd7692a7685a7678c766c1765f8765317646d763aa762ea7622c7616f760b575f,
        0xfd75f4675e9275ddf75d2e75c7f75bd275b2675a7c759d47592d75888757e475,
        0x742756a17560275564754c87542d75393752fb75264751ce7513a750a7750157,
        0x4f8474ef474e6674dd974d4d74cc274c3874baf74b2774aa074a1b7499674912,
        0x748907480e7478d7470d7468e7461074593745177449c74421743a87432f742b,
        0x774240741ca74154740e07406c73ff973f8673f1573ea473e3473dc473d5673c,
        0xe873c7a73c0e73ba273b3673acc73a62739f87399073928738c073859737f373,
        0x78e73729736c473660735fd7359b73538734d77347673415733b673356732f77,
        0x32997323b731de7318173125730c97306e7301372fb972f5f72f0572ead72e54,
        0x72dfc72da572d4d72cf772ca172c4b72bf672ba172b4c72af872aa572a51729f,
        0xf729ac7295a72909728b77286772816727c67277672727726d87268a7263c725,
        0xee725a07255372506724ba7246e72422723d77238c72341722f7722ad7226372,
        0x21a721d17218872140720f8720b0720697202271fdb71f9471f4e71f0871ec37,
        0x1e7d71e3871df471daf71d6b71d2771ce471ca071c5d71c1b71bd871b9671b54,
        0x71b1271ad171a9071a4f71a0e719ce7198e7194e7190f718cf71890718517181,
        0x3717d571796717597171b716de716a07166471627715ea715ae7157271537714,
        0xfb714c0714857144a7140f713d57139b7136171327712ed712b47127b7124271,
        0x209711d1711987116071128710f1710b9710827104b7101470fdd70fa770f707,
        0x0f3a70f0470ecf70e9970e6470e2e70df970dc570d9070d5c70d2770cf370cbf,
        0x70c8c70c5870c2570bf270bbf70b8c70b5970b2770af470ac270a9070a5e70a2,
        0xd709fb709ca70999709687093770906708d6708a5708757084570815707e5707,
        0xb6707877075770728706f9706ca7069c7066d7063f70611705e3705b57058770,
        0x5597052c704ff704d2704a4704787044b7041e703f2703c5703997036d703417,
        0x0316702ea702be70293702687023d70212701e7701bc70192701677013d70113,
        0x700e9700bf700957006b70042700186ffef6ffc66ff9d6ff746ff4b6ff236fef,
        0xa6fed26fea96fe816fe596fe316fe096fde26fdba6fd936fd6b6fd446fd1d6fc,
        0xf66fccf6fca86fc826fc5b6fc356fc0f6fbe86fbc26fb9c6fb766fb516fb2b6f,
        0xb066fae06fabb6fa966fa706fa4c6fa276fa026f9dd6f9b96f9946f9706f94c6,
        0xf9276f9036f8e06f8bc6f8986f8746f8516f82d6f80a6f7e76f7c46f7a16f77e,
        0x6f75b6f7386f7166f6f36f6d16f6ae6f68c6f66a6f6486f6266f6046f5e36f5c,
        0x16f59f6f57e6f55d6f53b6f51a6f4f96f4d86f4b76f4966f4766f4556f4356f4,
        0x146f3f46f3d36f3b36f3936f3736f3536f3346f3146f2f46f2d56f2b56f2966f,
        0x2776f2576f2386f2196f1fa6f1db6f1bd6f19e6f17f6f1616f1436f1246f1066,
        0xf0e86f0ca6f0ac6f08e6f0706f0526f0356f0176eff96efdc6efbf6efa16ef84,
        0x6ef676ef4a6ef2d6ef106eef46eed76eeba6ee9e6ee816ee656ee486ee2c6ee1,
        0x06edf46edd86edbc6eda06ed846ed696ed4d6ed326ed166ecfb6ecdf6ecc46ec,
        0xa96ec8e6ec736ec586ec3d6ec226ec086ebed6ebd26ebb86eb9e6eb836eb696e,
        0xb4f6eb356eb1b6eb016eae76eacd6eab36ea996ea806ea666ea4d6ea336ea1a6,
        0xea016e9e76e9ce6e9b56e99c6e9836e96a6e9526e9396e9206e9086e8ef6e8d7,
        0x6e8be6e8a66e88e6e8766e85e6e8456e82d6e8166e7fe6e7e66e7ce6e7b76e79,
        0xf6e7886e7706e7596e7416e72a6e7136e6fc6e6e56e6ce6e6b76e6a06e6896e6,
        0x736e65c6e6456e62f6e6186e6026e5eb6e5d56e5bf6e5a96e5936e57d6e5676e,
        0x5516e53b6e5256e5106e4fa6e4e46e4cf6e4b96e4a46e48f6e4796e4646e44f6,
        0xe43a6e4256e4106e3fb6e3e66e3d16e3bc6e3a86e3936e37f6e36a6e3566e341,
        0x6e32d6e3196e3046e2f06e2dc6e2c86e2b46e2a06e28d6e2796e2656e2516e23,
        0xe6e22a6e2176e2036e1f06e1dd6e1c96e1b66e1a36e1906e17d6e16a6e1576e1,
        0x446e1316e11f6e10c6e0f96e0e76e0d46e0c26e0af6e09d6e08b6e0786e0666e,
        0x0546e0426e0306e01e6e00c6dffa6dfe86dfd76dfc56dfb36dfa26df906df7f6,
        0xdf6e6df5c6df4b6df3a6df286df176df066def56dee46ded36dec36deb26dea1,
        0x6de906de806de6f6de5f6de4e6de3e6de2d6de1d6de0d6ddfc6ddec6dddc6ddc,
        0xc6ddbc6ddac6dd9c6dd8d6dd7d6dd6d6dd5d6dd4e6dd3e6dd2f6dd1f6dd106dd,
        0x006dcf16dce26dcd36dcc36dcb46dca56dc966dc876dc796dc6a6dc5b6dc4c6d,
        0xc3e6dc2f6dc206dc126dc036dbf56dbe76dbd86dbca6dbbc6dbae6db9f6db916,
        0xdb836db756db686db5a6db4c6db3e6db306db236db156db086dafa6daed6dadf,
        0x6dad26dac56dab86daaa6da9d6da906da836da766da696da5c6da4f6da436da3,
        0x66da296da1d6da106da046d9f76d9eb6d9de6d9d26d9c66d9b96d9ad6d9a16d9,
        0x956d9896d97d6d9716d9656d9596d94e6d9426d9366d92b6d91f6d9146d9086d,
        0x8fd6d8f16d8e66d8db6d8cf6d8c46d8b96d8ae6d8a36d8986d88d6d8826d8786,
        0xd86d6d8626d8576d84d6d8426d8386d82d6d8236d8186d80e6d8046d7fa6d7ef,
        0x6d7e56d7db6d7d16d7c76d7bd6d7b36d7aa6d7a06d7966d78c6d7836d7796d77,
        0x06d7666d75d6d7536d74a6d7416d7386d72e6d7256d71c6d7136d70a6d7016d6,
        0xf86d6ef6d6e76d6de6d6d56d6cd6d6c46d6bc6d6b36d6ab6d6a26d69a6d6926d,
        0x6896d6816d6796d6716d6696d6616d6596d6516d6496d6426d63a6d6326d62b6,
        0xd6236d61b6d6146d60d6d6056d5fe6d5f76d5ef6d5e86d5e16d5da6d5d36d5cc,
        0x6d5c56d5be6d5b76d5b16d5aa6d5a36d59d6d5966d58f6d5896d5836d57c6d57,
        0x66d5706d5696d5636d55d6d5576d5516d54b6d5456d53f6d53a6d5346d52e6d5,
        0x286d5236d51d6d5186d5126d50d6d5086d5026d4fd6d4f86d4f36d4ee6d4e96d,
        0x4e46d4df6d4da6d4d56d4d06d4cc6d4c76d4c26d4be6d4b96d4b56d4b06d4ac6,
        0xd4a86d4a36d49f6d49b6d4976d4936d48f6d48b6d4876d4836d4806d47c6d478,
        0x6d4756d4716d46e6d46a6d4676d4636d4606d45d6d45a6d4576d4536d4506d44,
        0xd6d44b6d4486d4456d4426d43f6d43d6d43a6d4386d4356d4336d4306d42e6d4,
        0x2c6d42a6d4286d4256d4236d4216d4206d41e6d41c6d41a6d4186d4176d4156d,
        0x4146d4126d4116d40f6d40e6d40d6d40c6d40b6d4096d4086d4076d4076d4066,
        0xd4056d4046d4046d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7e3dd7e3527e2437e0be7ded57dc9f7da2b7d7897d4cc7d1fc7cf247cc4c7c97,
        0xb7c6b27c3f47c1457bea67bc177b9997b72b7b4cd7b2807b0437ae157abf57a9,
        0xe47a7e07a5ea7a4007a2227a05179e8b79ccf79b1e79976797d879644794b779,
        0x334791b87904578ed878d7378c1678abe7896d78822786de7859f78465783317,
        0x8203780d977fb477e9477d7977c6277b4f77a4177937778317772e7762f77534,
        0x7743c7734877257771697707f76f9776eb376dd176cf376c1776b3e76a677699,
        0x3768c2767f3767267665c76594764ce7640b763497628a761cd761127605875f,
        0xa175eec75e3875d8675cd675c2875b7c75ad175a2875980758da758367579375,
        0x6f175651755b3755167547a753e075347752af7521975184750f07505d74fcc7,
        0x4f3c74ead74e1f74d9274d0774c7c74bf374b6b74ae474a5d749d874954748d1,
        0x7484f747cd7474d746ce7464f745d274555744d97445e743e47436b742f37427,
        0xc742057418f7411a740a67403273fbf73f4d73edc73e6c73dfc73d8d73d1e73c,
        0xb173c4473bd773b6c73b0173a9773a2d739c47395c738f47388d73826737c073,
        0x75b736f6736927362f735cc7356973508734a673446733e57338673327732c87,
        0x326a7320c731af73153730f77309b7304072fe672f8c72f3272ed972e8072e28,
        0x72dd072d7972d2272ccc72c7672c2072bcb72b7672b2272ace72a7b72a28729d,
        0x57298372931728e07288f7283e727ee7279e7274f72700726b17266372615725,
        0xc77257a7252d724e07249472448723fd723b2723677231c722d2722887223f72,
        0x1f6721ad721647211c720d47208d7204571ffe71fb871f7171f2b71ee671ea07,
        0x1e5b71e1671dd271d8d71d4971d0671cc271c7f71c3c71bf971bb771b7571b33,
        0x71af271ab071a6f71a2f719ee719ae7196e7192e718ef718b07187171832717f,
        0x4717b5717777173a716fc716bf716827164571609715cc715907155471519714,
        0xdd714a2714677142c713f2713b87137e713447130a712d1712977125e7122571,
        0x1ed711b47117c711447110c710d57109d710667102f70ff970fc270f8b70f557,
        0x0f1f70ee970eb470e7e70e4970e1470ddf70daa70d7670d4170d0d70cd970ca6,
        0x70c7270c3e70c0b70bd870ba570b7270b4070b0d70adb70aa970a7770a4570a1,
        0x4709e2709b1709807094f7091e708ee708bd7088d7085d7082d707fd707ce707,
        0x9e7076f7074070711706e2706b3706857065670628705fa705cc7059e7057070,
        0x54370515704e8704bb7048e704617043570408703dc703af70383703577032b7,
        0x0300702d4702a97027d7025270227701fc701d2701a77017c7015270128700fe,
        0x700d4700aa70080700577002d700046ffdb6ffb26ff896ff606ff376ff0e6fee,
        0x66febe6fe956fe6d6fe456fe1d6fdf66fdce6fda66fd7f6fd586fd316fd0a6fc,
        0xe36fcbc6fc956fc6f6fc486fc226fbfb6fbd56fbaf6fb896fb646fb3e6fb186f,
        0xaf36facd6faa86fa836fa5e6fa396fa146f9f06f9cb6f9a66f9826f95e6f93a6,
        0xf9156f8f16f8ce6f8aa6f8866f8636f83f6f81c6f7f86f7d56f7b26f78f6f76c,
        0x6f74a6f7276f7046f6e26f6c06f69d6f67b6f6596f6376f6156f5f36f5d26f5b,
        0x06f58f6f56d6f54c6f52b6f50a6f4e96f4c86f4a76f4866f4656f4456f4246f4,
        0x046f3e46f3c36f3a36f3836f3636f3436f3246f3046f2e46f2c56f2a66f2866f,
        0x2676f2486f2296f20a6f1eb6f1cc6f1ad6f18f6f1706f1526f1336f1156f0f76,
        0xf0d96f0bb6f09d6f07f6f0616f0436f0266f0086efeb6efcd6efb06ef936ef76,
        0x6ef596ef3c6ef1f6ef026eee56eec86eeac6ee8f6ee736ee576ee3a6ee1e6ee0,
        0x26ede66edca6edae6ed926ed776ed5b6ed3f6ed246ed086eced6ecd26ecb76ec,
        0x9c6ec806ec666ec4b6ec306ec156ebfa6ebe06ebc56ebab6eb906eb766eb5c6e,
        0xb426eb286eb0e6eaf46eada6eac06eaa66ea8d6ea736ea596ea406ea276ea0d6,
        0xe9f46e9db6e9c26e9a96e9906e9776e95e6e9456e92d6e9146e8fb6e8e36e8cb,
        0x6e8b26e89a6e8826e86a6e8516e8396e8226e80a6e7f26e7da6e7c26e7ab6e79,
        0x36e77c6e7646e74d6e7366e71f6e7076e6f06e6d96e6c26e6ab6e6956e67e6e6,
        0x676e6516e63a6e6236e60d6e5f76e5e06e5ca6e5b46e59e6e5886e5726e55c6e,
        0x5466e5306e51a6e5056e4ef6e4d96e4c46e4af6e4996e4846e46f6e4596e4446,
        0xe42f6e41a6e4056e3f06e3dc6e3c76e3b26e39d6e3896e3746e3606e34b6e337,
        0x6e3236e30f6e2fa6e2e66e2d26e2be6e2aa6e2966e2836e26f6e25b6e2486e23,
        0x46e2206e20d6e1fa6e1e66e1d36e1c06e1ad6e1996e1866e1736e1606e14d6e1,
        0x3b6e1286e1156e1036e0f06e0dd6e0cb6e0b86e0a66e0946e0816e06f6e05d6e,
        0x04b6e0396e0276e0156e0036dff16dfe06dfce6dfbc6dfab6df996df886df766,
        0xdf656df546df426df316df206df0f6defe6deed6dedc6decb6deba6dea96de99,
        0x6de886de776de676de566de466de356de256de156de056ddf46dde46ddd46ddc,
        0x46ddb46dda46dd946dd856dd756dd656dd566dd466dd366dd276dd176dd086dc,
        0xf96dce96dcda6dccb6dcbc6dcad6dc9e6dc8f6dc806dc716dc626dc546dc456d,
        0xc366dc286dc196dc0b6dbfc6dbee6dbdf6dbd16dbc36dbb56dba76db986db8a6,
        0xdb7c6db6f6db616db536db456db376db2a6db1c6db0e6db016daf36dae66dad9,
        0x6dacb6dabe6dab16daa46da976da8a6da7d6da706da636da566da496da3c6da3,
        0x06da236da166da0a6d9fd6d9f16d9e46d9d86d9cc6d9c06d9b36d9a76d99b6d9,
        0x8f6d9836d9776d96b6d95f6d9546d9486d93c6d9306d9256d9196d90e6d9026d,
        0x8f76d8ec6d8e06d8d56d8ca6d8bf6d8b46d8a96d89e6d8936d8886d87d6d8726,
        0xd8676d85d6d8526d8476d83d6d8326d8286d81e6d8136d8096d7ff6d7f46d7ea,
        0x6d7e06d7d66d7cc6d7c26d7b86d7ae6d7a56d79b6d7916d7886d77e6d7746d76,
        0xb6d7616d7586d74f6d7456d73c6d7336d72a6d7216d7186d70f6d7066d6fd6d6,
        0xf46d6eb6d6e26d6da6d6d16d6c86d6c06d6b76d6af6d6a66d69e6d6966d68e6d,
        0x6856d67d6d6756d66d6d6656d65d6d6556d64d6d6466d63e6d6366d62e6d6276,
        0xd61f6d6186d6106d6096d6026d5fa6d5f36d5ec6d5e56d5de6d5d66d5cf6d5c9,
        0x6d5c26d5bb6d5b46d5ad6d5a76d5a06d5996d5936d58c6d5866d57f6d5796d57,
        0x36d56d6d5666d5606d55a6d5546d54e6d5486d5426d53c6d5376d5316d52b6d5,
        0x266d5206d51b6d5156d5106d50a6d5056d5006d4fb6d4f56d4f06d4eb6d4e66d,
        0x4e16d4dc6d4d76d4d36d4ce6d4c96d4c56d4c06d4bb6d4b76d4b36d4ae6d4aa6,
        0xd4a66d4a16d49d6d4996d4956d4916d48d6d4896d4856d4826d47e6d47a6d476,
        0x6d4736d46f6d46c6d4686d4656d4626d45e6d45b6d4586d4556d4526d44f6d44,
        0xc6d4496d4466d4446d4416d43e6d43c6d4396d4366d4346d4326d42f6d42d6d4,
        0x2b6d4296d4276d4246d4226d4206d41f6d41d6d41b6d4196d4186d4166d4146d,
        0x4136d4116d4106d40f6d40d6d40c6d40b6d40a6d4096d4086d4076d4066d4056,
        0xd4056d4046d4036d4036d4026d4026d4016d4016d4016d4006d4006d4006d400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 149 217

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
        checkHeight grid (reachTick 149 217) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 217 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 217 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 217 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 217 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 217 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 217 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 217 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 217 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 217 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 217 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 217 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P217
