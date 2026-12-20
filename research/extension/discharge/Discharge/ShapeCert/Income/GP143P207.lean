import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbde7bb7b7bad77b9f87b8e27b79f7b62d7b49a7b2e87b11d7af3e7ad5,
        0x47ab5e7a9607a75e7a55c7a35b7a15d79f6279d6b79b7b79993797b0795d4794,
        0x00792357907178eb578d0078b53789ae788127867c784ee78366781e67806d77,
        0xefa77d8e77c2877ac87796e7781b776cd775847744177303771ca7709676f667,
        0x6e3c76d1676bf476ad7769be768a9767977668a765817647b763797627a7617f,
        0x7608775f9275ea175db275cc675bde75af875a1575935758577577c756a4755c,
        0xe754fa754297535b7528e751c4750fc7503674f7274eb074df074d3374c7774b,
        0xbd74b0574a4e7499a748e77483674787746d97462d74583744da744327438c74,
        0x2e874245741a4741047406573fc873f2c73e9173df873d6073cc973c3373b9f7,
        0x3b0c73a7a739e973959738cb7383d737b1737267369c736127358a735037347d,
        0x733f873374732f07326e731ed7316c730ed7306e72ff072f7472ef872e7c72e0,
        0x272d8872d1072c9872c2172baa72b3572ac072a4c729d972966728f472883728,
        0x13727a372734726c572658725eb7257e72513724a87243d723d37236a7230272,
        0x29a72232721cc72166721007209b7203771fd371f6f71f0d71eaa71e4971de87,
        0x1d8771d2771cc771c6871c0a71bac71b4e71af171a9571a39719dd7198271927,
        0x718cd718737181a717c17176971711716ba716627160c715b6715607150b714b,
        0x6714617140d713b97136671313712c17126e7121d711cb7117a7112a710d9710,
        0x8a7103a70feb70f9c70f4e70f0070eb270e6570e1870dcb70d7f70d3370ce770,
        0xc9c70c5170c0670bbc70b7270b2870adf70a9670a4d70a05709bd709757092d7,
        0x08e67089f7085870812707cc7078670741706fc706b7706727062e705ea705a6,
        0x705637051f704dc7049a7045770415703d370392703507030f702ce7028e7024,
        0xd7020d701cd7018e7014e7010f700d07009270053700156ffd76ff996ff5c6ff,
        0x1f6fee26fea56fe686fe2c6fdf06fdb46fd786fd3d6fd026fcc76fc8c6fc516f,
        0xc176fbdd6fba36fb696fb2f6faf66fabd6fa846fa4b6fa136f9db6f9a26f96a6,
        0xf9336f8fb6f8c46f88d6f8566f81f6f7e86f7b26f77c6f7466f7106f6da6f6a5,
        0x6f6706f63b6f6066f5d16f59c6f5686f5346f5006f4cc6f4986f4656f4316f3f,
        0xe6f3cb6f3986f3666f3336f3016f2cf6f29d6f26b6f2396f2086f1d76f1a56f1,
        0x746f1446f1136f0e26f0b26f0826f0526f0226eff26efc26ef936ef636ef346e,
        0xf056eed66eea86ee796ee4b6ee1c6edee6edc06ed926ed656ed376ed0a6ecdd6,
        0xecaf6ec826ec566ec296ebfc6ebd06eba36eb776eb4b6eb1f6eaf46eac86ea9c,
        0x6ea716ea466ea1b6e9f06e9c56e99a6e9706e9456e91b6e8f16e8c76e89d6e87,
        0x36e8496e8206e7f66e7cd6e7a46e77b6e7526e7296e7006e6d76e6af6e6876e6,
        0x5e6e6366e60e6e5e66e5bf6e5976e56f6e5486e5216e4fa6e4d26e4ab6e4856e,
        0x45e6e4376e4116e3ea6e3c46e39e6e3786e3526e32c6e3066e2e16e2bb6e2966,
        0xe2706e24b6e2266e2016e1dc6e1b76e1936e16e6e14a6e1256e1016e0dd6e0b9,
        0x6e0956e0716e04d6e02a6e0066dfe36dfbf6df9c6df796df566df336df106dee,
        0xd6decb6dea86de866de636de416de1f6ddfd6dddb6ddb96dd976dd766dd546dd,
        0x336dd116dcf06dccf6dcad6dc8c6dc6b6dc4b6dc2a6dc096dbe96dbc86dba86d,
        0xb876db676db476db276db076dae76dac76daa86da886da686da496da2a6da0a6,
        0xd9eb6d9cc6d9ad6d98e6d96f6d9516d9326d9136d8f56d8d76d8b86d89a6d87c,
        0x6d85e6d8406d8226d8046d7e66d7c96d7ab6d78d6d7706d7536d7356d7186d6f,
        0xb6d6de6d6c16d6a46d6886d66b6d64e6d6326d6156d5f96d5dd6d5c06d5a46d5,
        0x886d56c6d5506d5346d5186d4fd6d4e16d4c66d4aa6d48f6d4736d4586d43d6d,
        0x4226d4076d3ec6d3d16d3b66d39c6d3816d3666d34c6d3316d3176d2fd6d2e36,
        0xd2c86d2ae6d2946d27a6d2616d2476d22d6d2136d1fa6d1e06d1c76d1ae6d194,
        0x6d17b6d1626d1496d1306d1176d0fe6d0e56d0cd6d0b46d09b6d0836d06a6d05,
        0x26d03a6d0216d0096cff16cfd96cfc16cfa96cf916cf796cf626cf4a6cf336cf,
        0x1b6cf046ceec6ced56cebe6cea66ce8f6ce786ce616ce4a6ce336ce1d6ce066c,
        0xdef6cdd96cdc26cdac6cd956cd7f6cd696cd526cd3c6cd266cd106ccfa6cce46,
        0xccce6ccb96cca36cc8d6cc786cc626cc4d6cc376cc226cc0d6cbf86cbe26cbcd,
        0x6cbb86cba36cb8e6cb7a6cb656cb506cb3b6cb276cb126cafe6cae96cad56cac,
        0x16caac6ca986ca846ca706ca5c6ca486ca346ca206ca0d6c9f96c9e56c9d26c9,
        0xbe6c9ab6c9976c9846c9716c95e6c94a6c9376c9246c9116c8fe6c8eb6c8d96c,
        0x8c66c8b36c8a06c88e6c87b6c8696c8566c8446c8326c8206c80d6c7fb6c7e96,
        0xc7d76c7c56c7b36c7a16c7906c77e6c76c6c75b6c7496c7376c7266c7156c703,
        0x6c6f26c6e16c6d06c6be6c6ad6c69c6c68b6c67b6c66a6c6596c6486c6386c62,
        0x76c6166c6066c5f56c5e56c5d56c5c46c5b46c5a46c5946c5846c5746c5646c5,
        0x546c5446c5346c5256c5156c5056c4f66c4e66c4d76c4c76c4b86c4a96c4996c,
        0x48a6c47b6c46c6c45d6c44e6c43f6c4306c4216c4126c4046c3f56c3e66c3d86,
        0xc3c96c3bb6c3ac6c39e6c3906c3826c3736c3656c3576c3496c33b6c32d6c31f,
        0x6c3126c3046c2f66c2e86c2db6c2cd6c2c06c2b26c2a56c2986c28a6c27d6c27,
        0x06c2636c2566c2496c23c6c22f6c2226c2156c2086c1fb6c1ef6c1e26c1d66c1,
        0xc96c1bd6c1b06c1a46c1986c18b6c17f6c1736c1676c15b6c14f6c1436c1376c,
        0x12b6c11f6c1146c1086c0fc6c0f16c0e56c0da6c0ce6c0c36c0b86c0ac6c0a16,
        0xc0966c08b6c0806c0756c06a6c05f6c0546c0496c03f6c0346c0296c01f6c014,
        0x6c00a6bfff6bff56bfeb6bfe06bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf9,
        0x06bf866bf7c6bf726bf696bf5f6bf566bf4c6bf436bf396bf306bf276bf1d6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becc6bec46bebb6beb26beaa6b,
        0xea16be996be906be886be806be776be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be276be206be186be116be096be026bdfa6bdf36bdeb6bde46bddd,
        0x6bdd66bdcf6bdc76bdc06bdb96bdb36bdac6bda56bd9e6bd976bd916bd8a6bd8,
        0x46bd7d6bd776bd706bd6a6bd646bd5d6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2e6bd286bd226bd1c6bd176bd116bd0c6bd066bd016bcfc6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc726bc6e6bc6a6bc676bc646bc606bc5d6bc5a6bc576bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2e6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbef7bbac7bb297ba677b96b7b83f7b6e47b5617b3be7b1ff7b02a7ae457ac5,
        0x57aa5b7a85b7a6597a4577a2587a05b79e6379c6f79a837989e796bf794e7793,
        0x177915078f9078dd778c2778a7e788dd78744785b278428782a47812777fb177,
        0xe4277cd977b7677a1a778c37777277627774e1773a0772657712e76ffd76ed07,
        0x6da776c8476b6476a49769327681f7671076605764fd763f9762f9761fc76102,
        0x7600c75f1975e2975d3b75c5175b6a75a86759a4758c5757e97570f756387556,
        0x475491753c1752f4752287515f7509874fd374f1174e5074d9174cd474c1974b,
        0x6074aa9749f4749407488e747de7472f74683745d77452e74486743df7433a74,
        0x296741f474153740b47401673f7973ede73e4473dab73d1473c7e73be973b557,
        0x3ac373a31739a17391273884737f77376b736e073657735ce73546734c07343a,
        0x733b673332732af7322d731ac7312c730ad7302f72fb272f3572eba72e3f72dc,
        0x572d4c72cd472c5c72be572b6f72afa72a8672a127299f7292d728bb7284b727,
        0xdb7276b726fc7268e72621725b472548724dd72472724087239f72336722ce72,
        0x266721ff7219972133720cd720697200571fa171f3e71edb71e7a71e1871db77,
        0x1d5771cf771c9871c3971bdb71b7d71b2071ac371a6771a0b719af71954718fa,
        0x718a071847717ee717957173d716e57168e71637715e17158b71535714e07148,
        0xb71437713e3713907133c712ea7129771245711f4711a37115271102710b1710,
        0x627101370fc470f7570f2770ed970e8b70e3e70df170da570d5970d0d70cc170,
        0xc7670c2b70be170b9770b4d70b0370aba70a7170a29709e170999709517090a7,
        0x08c27087c70835707ef707a9707647071e706d970694706507060c705c870584,
        0x70541704fe704bb7047870436703f4703b27037170330702ef702ae7026d7022,
        0xd701ed701ad7016e7012f700f0700b170072700346fff66ffb86ff7b6ff3d6ff,
        0x006fec36fe876fe4a6fe0e6fdd26fd966fd5b6fd1f6fce46fca96fc6e6fc346f,
        0xbfa6fbc06fb866fb4c6fb136fada6faa16fa686fa2f6f9f76f9be6f9866f94f6,
        0xf9176f8e06f8a86f8716f83a6f8046f7cd6f7976f7616f72b6f6f56f6c06f68a,
        0x6f6556f6206f5eb6f5b76f5826f54e6f51a6f4e66f4b26f47f6f44b6f4186f3e,
        0x56f3b26f37f6f34d6f31a6f2e86f2b66f2846f2526f2216f1ef6f1be6f18d6f1,
        0x5c6f12b6f0fb6f0ca6f09a6f06a6f03a6f00a6efda6efaa6ef7b6ef4c6ef1d6e,
        0xeee6eebf6ee906ee626ee346ee056edd76eda96ed7c6ed4e6ed206ecf36ecc66,
        0xec996ec6c6ec3f6ec136ebe66ebba6eb8d6eb616eb356eb096eade6eab26ea87,
        0x6ea5b6ea306ea056e9da6e9b06e9856e95a6e9306e9066e8dc6e8b26e8886e85,
        0xe6e8346e80b6e7e16e7b86e78f6e7666e73d6e7146e6ec6e6c36e69b6e6726e6,
        0x4a6e6226e5fa6e5d26e5ab6e5836e55c6e5346e50d6e4e66e4bf6e4986e4716e,
        0x44b6e4246e3fe6e3d76e3b16e38b6e3656e33f6e3196e2f36e2ce6e2a86e2836,
        0xe25e6e2396e2146e1ef6e1ca6e1a56e1816e15c6e1386e1136e0ef6e0cb6e0a7,
        0x6e0836e05f6e03c6e0186dff56dfd16dfae6df8b6df686df456df226deff6ded,
        0xc6deba6de976de756de526de306de0e6ddec6ddca6dda86dd866dd656dd436dd,
        0x226dd006dcdf6dcbe6dc9d6dc7c6dc5b6dc3a6dc196dbf96dbd86dbb86db976d,
        0xb776db576db376db176daf76dad76dab76da986da786da596da396da1a6d9fb6,
        0xd9dc6d9bd6d99e6d97f6d9606d9416d9236d9046d8e66d8c76d8a96d88b6d86d,
        0x6d84f6d8316d8136d7f56d7d76d7ba6d79c6d77f6d7616d7446d7276d70a6d6e,
        0xd6d6d06d6b36d6966d6796d65d6d6406d6236d6076d5eb6d5ce6d5b26d5966d5,
        0x7a6d55e6d5426d5266d50b6d4ef6d4d36d4b86d49c6d4816d4666d44b6d42f6d,
        0x4146d3f96d3df6d3c46d3a96d38e6d3746d3596d33f6d3246d30a6d2f06d2d56,
        0xd2bb6d2a16d2876d26e6d2546d23a6d2206d2076d1ed6d1d46d1ba6d1a16d188,
        0x6d16f6d1556d13c6d1236d10a6d0f26d0d96d0c06d0a86d08f6d0776d05e6d04,
        0x66d02d6d0156cffd6cfe56cfcd6cfb56cf9d6cf856cf6e6cf566cf3e6cf276cf,
        0x0f6cef86cee16cec96ceb26ce9b6ce846ce6d6ce566ce3f6ce286ce116cdfb6c,
        0xde46cdcd6cdb76cda06cd8a6cd746cd5e6cd476cd316cd1b6cd056ccef6ccd96,
        0xccc46ccae6cc986cc836cc6d6cc586cc426cc2d6cc176cc026cbed6cbd86cbc3,
        0x6cbae6cb996cb846cb6f6cb5a6cb466cb316cb1d6cb086caf46cadf6cacb6cab,
        0x76caa26ca8e6ca7a6ca666ca526ca3e6ca2a6ca176ca036c9ef6c9dc6c9c86c9,
        0xb56c9a16c98e6c97a6c9676c9546c9416c92e6c91b6c9086c8f56c8e26c8cf6c,
        0x8bc6c8aa6c8976c8856c8726c8606c84d6c83b6c8296c8166c8046c7f26c7e06,
        0xc7ce6c7bc6c7aa6c7986c7876c7756c7636c7526c7406c72f6c71d6c70c6c6fb,
        0x6c6e96c6d86c6c76c6b66c6a56c6946c6836c6726c6616c6516c6406c62f6c61,
        0xf6c60e6c5fe6c5ed6c5dd6c5cd6c5bc6c5ac6c59c6c58c6c57c6c56c6c55c6c5,
        0x4c6c53c6c52c6c51d6c50d6c4fd6c4ee6c4de6c4cf6c4c06c4b06c4a16c4926c,
        0x4826c4736c4646c4556c4466c4376c4296c41a6c40b6c3fc6c3ee6c3df6c3d16,
        0xc3c26c3b46c3a56c3976c3896c37a6c36c6c35e6c3506c3426c3346c3266c318,
        0x6c30b6c2fd6c2ef6c2e26c2d46c2c66c2b96c2ac6c29e6c2916c2846c2766c26,
        0x96c25c6c24f6c2426c2356c2286c21b6c20f6c2026c1f56c1e86c1dc6c1cf6c1,
        0xc36c1b66c1aa6c19e6c1916c1856c1796c16d6c1616c1556c1496c13d6c1316c,
        0x1256c11a6c10e6c1026c0f76c0eb6c0e06c0d46c0c96c0bd6c0b26c0a76c09c6,
        0xc0916c0856c07a6c06f6c0656c05a6c04f6c0446c0396c02f6c0246c0196c00f,
        0x6c0046bffa6bff06bfe56bfdb6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8,
        0xb6bf816bf776bf6e6bf646bf5a6bf516bf476bf3e6bf356bf2b6bf226bf196bf,
        0x106bf066befd6bef46beeb6bee26beda6bed16bec86bebf6beb76beae6bea56b,
        0xe9d6be956be8c6be846be7b6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2b6be246be1c6be146be0d6be056bdfe6bdf66bdef6bde86bde06bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda26bd9b6bd946bd8d6bd876bd8,
        0x06bd7a6bd746bd6d6bd676bd616bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2b6bd256bd1f6bd1a6bd146bd0f6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xcea6bce46bcdf6bcda6bcd66bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca76bca36bc9f6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 207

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
        checkHeight grid (reachTick 143 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 207 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 207 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 207 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 207 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 207 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 207 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 207 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P207
