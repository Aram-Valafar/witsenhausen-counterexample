import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P218

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007e7b07e6c47e54a7e3577e1027de6e7db9a7d8ac7d5a97d29e7cf937cc9,
        0x47c99f7c6b87c3e27c1207be6f7bbd47b94a7b6d17b46c7b21a7afd87ada47ab,
        0x817a96e7a7687a5717a3857a1a779fd579e0f79c5379aa2798fa7975d795c979,
        0x43e792bb7914078fcd78e6278cfe78ba178a4b788fb787b17866d78530783f77,
        0x82c4781977806e77f4a77e2c77d1177bfb77aea779dc778d3777ce776cc775ce,
        0x774d4773dd772ea771fa7710d7702376f3d76e5976d7876c9b76bbf76ae776a1,
        0x17693e7686d7679f766d37660a765437647e763bb762fa7623c7617f760c4760,
        0x0c75f5575ea075ded75d3c75c8d75bdf75b3375a89759e17593975894757f075,
        0x74e756ad7560d7556f754d3754387539e753057526e751d875144750b07501e7,
        0x4f8d74efe74e6f74de274d5574cca74c4074bb774b2f74aa874a237499e7491a,
        0x7489774815747947471574696746177459a7451e744a374428743ae74336742b,
        0xe74246741d07415b740e67407273fff73f8c73f1a73eaa73e3973dca73d5b73c,
        0xed73c8073c1373ba773b3b73ad173a67739fd739957392d738c57385e737f873,
        0x7927372d736c973665736027359f7353d734db7347a7341a733ba7335a732fb7,
        0x329d7323f731e27318573129730cd730717301772fbc72f6272f0972eb072e58,
        0x72e0072da872d5172cfa72ca472c4e72bf972ba472b4f72afb72aa872a5472a0,
        0x2729af7295d7290c728ba7286972819727c9727797272a726db7268c7263e725,
        0xf0725a37255672509724bd7247172425723da7238f72344722fa722b07226672,
        0x21d721d47218b72142720fa720b37206b7202471fdd71f9771f5171f0b71ec57,
        0x1e8071e3b71df671db171d6d71d2971ce671ca371c6071c1d71bda71b9871b56,
        0x71b1471ad371a9271a5171a10719d0719907195071911718d171892718537181,
        0x5717d6717987175a7171d716df716a27166571629715ec715b07157471538714,
        0xfd714c1714867144b71411713d67139c7136271328712ef712b57127c7124371,
        0x20b711d27119a711627112a710f2710bb710837104c7101570fdf70fa870f727,
        0x0f3c70f0670ed070e9a70e6570e3070dfb70dc670d9170d5d70d2970cf570cc1,
        0x70c8d70c5970c2670bf370bc070b8d70b5a70b2870af570ac370a9170a5f70a2,
        0xe709fc709cb7099a709697093870907708d7708a6708767084670816707e7707,
        0xb7707887075870729706fa706cb7069d7066e7064070612705e4705b67058870,
        0x55a7052d70500704d2704a5704797044c7041f703f3703c67039a7036e703427,
        0x0316702eb702bf70294702697023e70213701e8701bd70193701687013e70114,
        0x700ea700c0700967006c70043700196fff06ffc76ff9e6ff756ff4c6ff236fef,
        0xb6fed26feaa6fe826fe5a6fe326fe0a6fde26fdbb6fd936fd6c6fd456fd1e6fc,
        0xf76fcd06fca96fc826fc5c6fc366fc0f6fbe96fbc36fb9d6fb776fb516fb2c6f,
        0xb066fae16fabb6fa966fa716fa4c6fa276fa026f9de6f9b96f9956f9706f94c6,
        0xf9286f9046f8e06f8bc6f8996f8756f8516f82e6f80b6f7e76f7c46f7a16f77e,
        0x6f75c6f7396f7166f6f46f6d16f6af6f68d6f66b6f6496f6276f6056f5e36f5c,
        0x16f5a06f57e6f55d6f53c6f51b6f4fa6f4d96f4b86f4976f4766f4566f4356f4,
        0x156f3f46f3d46f3b46f3946f3746f3546f3346f3146f2f56f2d56f2b66f2966f,
        0x2776f2586f2396f21a6f1fb6f1dc6f1bd6f19e6f1806f1616f1436f1256f1066,
        0xf0e86f0ca6f0ac6f08e6f0706f0536f0356f0176effa6efdc6efbf6efa26ef85,
        0x6ef676ef4a6ef2e6ef116eef46eed76eebb6ee9e6ee826ee656ee496ee2d6ee1,
        0x06edf46edd86edbc6eda16ed856ed696ed4e6ed326ed176ecfb6ece06ecc56ec,
        0xa96ec8e6ec736ec586ec3e6ec236ec086ebed6ebd36ebb86eb9e6eb846eb696e,
        0xb4f6eb356eb1b6eb016eae76eacd6eab36ea9a6ea806ea666ea4d6ea346ea1a6,
        0xea016e9e86e9cf6e9b66e99d6e9846e96b6e9526e9396e9216e9086e8ef6e8d7,
        0x6e8bf6e8a66e88e6e8766e85e6e8466e82e6e8166e7fe6e7e66e7cf6e7b76e79,
        0xf6e7886e7706e7596e7426e72a6e7136e6fc6e6e56e6ce6e6b76e6a06e6896e6,
        0x736e65c6e6456e62f6e6186e6026e5ec6e5d56e5bf6e5a96e5936e57d6e5676e,
        0x5516e53b6e5256e5106e4fa6e4e46e4cf6e4b96e4a46e48f6e4796e4646e44f6,
        0xe43a6e4256e4106e3fb6e3e66e3d16e3bd6e3a86e3936e37f6e36a6e3566e341,
        0x6e32d6e3196e3056e2f16e2dc6e2c86e2b46e2a16e28d6e2796e2656e2526e23,
        0xe6e22a6e2176e2036e1f06e1dd6e1c96e1b66e1a36e1906e17d6e16a6e1576e1,
        0x446e1316e11f6e10c6e0f96e0e76e0d46e0c26e0af6e09d6e08b6e0796e0666e,
        0x0546e0426e0306e01e6e00c6dffa6dfe96dfd76dfc56dfb46dfa26df916df7f6,
        0xdf6e6df5c6df4b6df3a6df296df176df066def56dee46ded36dec36deb26dea1,
        0x6de906de806de6f6de5f6de4e6de3e6de2d6de1d6de0d6ddfd6ddec6dddc6ddc,
        0xc6ddbc6ddac6dd9c6dd8d6dd7d6dd6d6dd5d6dd4e6dd3e6dd2f6dd1f6dd106dd,
        0x006dcf16dce26dcd36dcc46dcb46dca56dc966dc886dc796dc6a6dc5b6dc4c6d,
        0xc3e6dc2f6dc206dc126dc036dbf56dbe76dbd86dbca6dbbc6dbae6dba06db926,
        0xdb846db766db686db5a6db4c6db3e6db316db236db156db086dafa6daed6dadf,
        0x6dad26dac56dab86daaa6da9d6da906da836da766da696da5c6da506da436da3,
        0x66da296da1d6da106da046d9f76d9eb6d9de6d9d26d9c66d9b96d9ad6d9a16d9,
        0x956d9896d97d6d9716d9656d9596d94e6d9426d9366d92b6d91f6d9146d9086d,
        0x8fd6d8f16d8e66d8db6d8d06d8c46d8b96d8ae6d8a36d8986d88d6d8826d8786,
        0xd86d6d8626d8576d84d6d8426d8386d82d6d8236d8186d80e6d8046d7fa6d7ef,
        0x6d7e56d7db6d7d16d7c76d7bd6d7b36d7aa6d7a06d7966d78c6d7836d7796d77,
        0x06d7666d75d6d7536d74a6d7416d7386d72e6d7256d71c6d7136d70a6d7016d6,
        0xf86d6f06d6e76d6de6d6d56d6cd6d6c46d6bc6d6b36d6ab6d6a26d69a6d6926d,
        0x6896d6816d6796d6716d6696d6616d6596d6516d6496d6426d63a6d6326d62b6,
        0xd6236d61b6d6146d60d6d6056d5fe6d5f76d5ef6d5e86d5e16d5da6d5d36d5cc,
        0x6d5c56d5be6d5b76d5b16d5aa6d5a36d59d6d5966d5906d5896d5836d57c6d57,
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
        0x7e7d87e7397e6047e44c7e2277dfb17dcfb7da1a7d7217d41a7d10f7ce0a7cb1,
        0x17c8237c5457c2797bfc07bd1a7ba887b8077b5997b33e7b0f47aeb97ac8e7aa,
        0x737a8677a6697a4777a2937a0bb79eef79d2e79b78799cc79829796917950179,
        0x37a791fc7908578f1678dae78c4e78af4789a1788547870e785cd784927835c7,
        0x822c7810177fdb77eba77d9d77c8577b7177a62779577784f7774c7764c77550,
        0x774587736377271771837709776faf76eca76de876d0976c2c76b5376a7c769a,
        0x7768d576806767397666e765a6764e07641c7635a7629a761dd761217606875f,
        0xb075efa75e4675d9475ce475c3675b8975ade75a347598d758e6758427579f75,
        0x6fd7565d755be7552175485753ea75351752b9752237518e750fa7506774fd57,
        0x4f4574eb674e2874d9b74d1074c8574bfb74b7374aec74a65749e07495c748d8,
        0x74856747d574754746d574656745d97455c744e074465743eb74372742f97428,
        0x27420b7419574120740ac7403873fc573f5373ee273e7173e0173d9273d2473c,
        0xb673c4973bdd73b7173b0673a9c73a32739c973960738f9738917382b737c573,
        0x760736fb7369773633735d07356e7350c734aa7344a733ea7338a7332b732cc7,
        0x326e73210731b373157730fb7309f7304472fe972f8f72f3672edc72e8472e2b,
        0x72dd472d7c72d2572ccf72c7972c2372bce72b7a72b2572ad172a7e72a2b729d,
        0x87298672934728e37289272841727f1727a17275272702726b47266572617725,
        0xca7257c7252f724e3724977244b723ff723b4723697231f722d57228b7224172,
        0x1f8721af721677211e720d67208f720487200171fba71f7471f2e71ee871ea27,
        0x1e5d71e1871dd471d8f71d4b71d0871cc471c8171c3e71bfb71bb971b7771b35,
        0x71af471ab271a7171a31719f0719b07197071930718f1718b27187371834717f,
        0x5717b7717797173b716fe716c171684716477160a715ce71592715567151a714,
        0xdf714a4714697142e713f3713b97137f713457130c712d271299712607122771,
        0x1ee711b67117e711467110e710d67109f710687103170ffa70fc370f8d70f577,
        0x0f2170eeb70eb570e8070e4a70e1570de070dac70d7770d4370d0f70cdb70ca7,
        0x70c7370c4070c0c70bd970ba670b7470b4170b0f70adc70aaa70a7870a4770a1,
        0x5709e4709b2709817095070920708ef708bf7088e7085e7082e707fe707cf707,
        0x9f707707074170712706e3706b4706867065770629705fb705cd7059f7057170,
        0x54470516704e9704bc7048f704627043570409703dd703b070384703587032c7,
        0x0301702d5702aa7027e7025370228701fd701d2701a87017d7015370129700ff,
        0x700d5700ab70081700577002e700056ffdb6ffb26ff896ff606ff386ff0f6fee,
        0x76febe6fe966fe6e6fe466fe1e6fdf66fdcf6fda76fd806fd586fd316fd0a6fc,
        0xe36fcbc6fc966fc6f6fc496fc226fbfc6fbd66fbb06fb8a6fb646fb3e6fb196f,
        0xaf36face6faa96fa846fa5f6fa3a6fa156f9f06f9cc6f9a76f9836f95e6f93a6,
        0xf9166f8f26f8ce6f8aa6f8876f8636f8406f81c6f7f96f7d66f7b36f7906f76d,
        0x6f74a6f7286f7056f6e36f6c06f69e6f67c6f65a6f6386f6166f5f46f5d26f5b,
        0x16f58f6f56e6f54c6f52b6f50a6f4e96f4c86f4a76f4866f4666f4456f4256f4,
        0x046f3e46f3c46f3a46f3846f3646f3446f3246f3046f2e56f2c56f2a66f2876f,
        0x2676f2486f2296f20a6f1eb6f1cd6f1ae6f18f6f1716f1526f1346f1156f0f76,
        0xf0d96f0bb6f09d6f07f6f0616f0446f0266f0096efeb6efce6efb06ef936ef76,
        0x6ef596ef3c6ef1f6ef026eee66eec96eeac6ee906ee736ee576ee3b6ee1f6ee0,
        0x26ede66edca6edaf6ed936ed776ed5b6ed406ed246ed096eced6ecd26ecb76ec,
        0x9c6ec816ec666ec4b6ec306ec156ebfb6ebe06ebc66ebab6eb916eb766eb5c6e,
        0xb426eb286eb0e6eaf46eada6eac06eaa66ea8d6ea736ea5a6ea406ea276ea0e6,
        0xe9f46e9db6e9c26e9a96e9906e9776e95e6e9466e92d6e9146e8fc6e8e36e8cb,
        0x6e8b26e89a6e8826e86a6e8526e83a6e8226e80a6e7f26e7da6e7c36e7ab6e79,
        0x46e77c6e7656e74d6e7366e71f6e7086e6f16e6da6e6c36e6ac6e6956e67e6e6,
        0x676e6516e63a6e6246e60d6e5f76e5e16e5ca6e5b46e59e6e5886e5726e55c6e,
        0x5466e5306e51b6e5056e4ef6e4da6e4c46e4af6e4996e4846e46f6e45a6e4446,
        0xe42f6e41a6e4056e3f16e3dc6e3c76e3b26e39e6e3896e3746e3606e34c6e337,
        0x6e3236e30f6e2fb6e2e66e2d26e2be6e2aa6e2976e2836e26f6e25b6e2486e23,
        0x46e2216e20d6e1fa6e1e66e1d36e1c06e1ad6e19a6e1866e1736e1616e14e6e1,
        0x3b6e1286e1156e1036e0f06e0de6e0cb6e0b96e0a66e0946e0826e06f6e05d6e,
        0x04b6e0396e0276e0156e0036dff26dfe06dfce6dfbc6dfab6df996df886df766,
        0xdf656df546df426df316df206df0f6defe6deed6dedc6decb6deba6dea96de99,
        0x6de886de776de676de566de466de366de256de156de056ddf56dde46ddd46ddc,
        0x46ddb46dda46dd956dd856dd756dd656dd566dd466dd366dd276dd186dd086dc,
        0xf96dcea6dcda6dccb6dcbc6dcad6dc9e6dc8f6dc806dc716dc626dc546dc456d,
        0xc366dc286dc196dc0b6dbfc6dbee6dbdf6dbd16dbc36dbb56dba76db996db8b6,
        0xdb7d6db6f6db616db536db456db376db2a6db1c6db0f6db016daf46dae66dad9,
        0x6dacb6dabe6dab16daa46da976da8a6da7d6da706da636da566da496da3c6da3,
        0x06da236da166da0a6d9fd6d9f16d9e46d9d86d9cc6d9c06d9b36d9a76d99b6d9,
        0x8f6d9836d9776d96b6d95f6d9546d9486d93c6d9316d9256d9196d90e6d9026d,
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

private def grid := tile 149 218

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
        checkHeight grid (reachTick 149 218) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 149 218 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 149 218 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 149 218 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 149 218 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 149 218 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 149 218 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 218 152064 153023 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 218 153024 153087 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 149 218 :=
    (Slice.join 153023
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 149 218 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 149 218 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP149P218
