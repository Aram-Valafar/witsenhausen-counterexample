import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P213

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d3b67d2de7d1827cfb47cd887cb1c7c86f7c5a57c2c37bfd37bce07b9f,
        0x57b7107b4367b1697aeaf7ac047a96d7a6e57a46e7a20879fb579d7079b3a799,
        0x14796fd794f3792f77910778f2478d4c78b81789bf788097865b784b87831e78,
        0x18d7800477e8377d0a77b9977a2f778cc7776f77619774ca773807723c770fe7,
        0x6fc576e9276d6476c3a76b16769f5768da767c3766b0765a1764967638f7628c,
        0x7618c7609075f9775ea275db075cc175bd675aed75a077592575845757677568,
        0xd755b4754df7540c7533b7526d751a1750d87501074f4b74e8874dc774d0874c,
        0x4b74b9074ad774a207496a748b77480574755746a6745fa7454e744a5743fd74,
        0x356742b27420e7416c740cc7402d73f8f73ef373e5873dbe73d2673c8f73bf97,
        0x3b6473ad173a3e739ad7391e7388f7380173775736e97365f735d67354d734c6,
        0x73440733bb73336732b373231731af7312f730af7303172fb372f3672eba72e3,
        0xf72dc472d4b72cd272c5a72be372b6d72af772a8372a0f7299b72929728b7728,
        0x46727d672766726f7726897261b725ae72542724d67246b72401723977232e72,
        0x2c67225e721f7721907212a720c57206071ffb71f9871f3471ed271e7071e0e7,
        0x1dad71d4d71ced71c8d71c2e71bd071b7271b1571ab871a5b719ff719a471949,
        0x718ee718947183b717e27178971731716d9716817162b715d47157e71528714d,
        0x37147e7142a713d6713827132f712dc7128a71238711e67119571144710f4710,
        0xa4710547100570fb670f6770f1970ecb70e7d70e3070de370d9770d4b70cff70,
        0xcb370c6870c1d70bd370b8870b3f70af570aac70a6370a1a709d27098a709427,
        0x08fb708b47086d70826707e07079a707557070f706ca7068670641705fd705b9,
        0x7057570532704ef704ac7046970427703e5703a37036270321702e07029f7025,
        0xe7021e701de7019e7015f70120700e1700a270063700256ffe76ffa96ff6c6ff,
        0x2e6fef16feb46fe776fe3b6fdff6fdc36fd876fd4b6fd106fcd56fc9a6fc5f6f,
        0xc256fbeb6fbb16fb776fb3d6fb046facb6fa926fa596fa206f9e86f9af6f9776,
        0xf9406f9086f8d16f8996f8626f82b6f7f56f7be6f7886f7526f71c6f6e66f6b1,
        0x6f67b6f6466f6116f5dc6f5a86f5736f53f6f50b6f4d76f4a36f4706f43c6f40,
        0x96f3d66f3a36f3706f33e6f30c6f2d96f2a76f2756f2446f2126f1e16f1af6f1,
        0x7e6f14d6f11d6f0ec6f0bc6f08b6f05b6f02b6effb6efcc6ef9c6ef6d6ef3e6e,
        0xf0e6eee06eeb16ee826ee546ee256edf76edc96ed9b6ed6d6ed406ed126ece56,
        0xecb86ec8b6ec5e6ec316ec056ebd86ebac6eb7f6eb536eb276eafc6ead06eaa4,
        0x6ea796ea4e6ea236e9f86e9cd6e9a26e9776e94d6e9226e8f86e8ce6e8a46e87,
        0xa6e8506e8276e7fd6e7d46e7ab6e7826e7596e7306e7076e6de6e6b66e68d6e6,
        0x656e63d6e6156e5ed6e5c56e59d6e5766e54e6e5276e5006e4d96e4b26e48b6e,
        0x4646e43d6e4176e3f06e3ca6e3a46e37e6e3586e3326e30c6e2e76e2c16e29c6,
        0xe2766e2516e22c6e2076e1e26e1bd6e1986e1746e14f6e12b6e1076e0e26e0be,
        0x6e09a6e0776e0536e02f6e00b6dfe86dfc56dfa16df7e6df5b6df386df156def,
        0x36ded06dead6de8b6de686de466de246de026dde06ddbe6dd9c6dd7a6dd596dd,
        0x376dd166dcf46dcd36dcb26dc916dc706dc4f6dc2e6dc0e6dbed6dbcc6dbac6d,
        0xb8c6db6b6db4b6db2b6db0b6daeb6dacb6daac6da8c6da6d6da4d6da2e6da0e6,
        0xd9ef6d9d06d9b16d9926d9736d9556d9366d9176d8f96d8da6d8bc6d89e6d880,
        0x6d8616d8436d8256d8086d7ea6d7cc6d7af6d7916d7746d7566d7396d71c6d6f,
        0xf6d6e26d6c56d6a86d68b6d66e6d6526d6356d6196d5fc6d5e06d5c46d5a76d5,
        0x8b6d56f6d5536d5376d51c6d5006d4e46d4c96d4ad6d4926d4766d45b6d4406d,
        0x4256d40a6d3ef6d3d46d3b96d39f6d3846d3696d34f6d3346d31a6d3006d2e56,
        0xd2cb6d2b16d2976d27d6d2636d24a6d2306d2166d1fd6d1e36d1ca6d1b06d197,
        0x6d17e6d1656d14b6d1326d1196d1016d0e86d0cf6d0b66d09e6d0856d06d6d05,
        0x46d03c6d0246d00c6cff36cfdb6cfc36cfab6cf946cf7c6cf646cf4c6cf356cf,
        0x1d6cf066ceee6ced76cec06cea96ce916ce7a6ce636ce4c6ce366ce1f6ce086c,
        0xdf16cddb6cdc46cdae6cd976cd816cd6b6cd546cd3e6cd286cd126ccfc6cce66,
        0xccd06ccbb6cca56cc8f6cc7a6cc646cc4f6cc396cc246cc0f6cbf96cbe46cbcf,
        0x6cbba6cba56cb906cb7b6cb666cb526cb3d6cb286cb146caff6caeb6cad76cac,
        0x26caae6ca9a6ca866ca726ca5e6ca4a6ca366ca226ca0e6c9fb6c9e76c9d36c9,
        0xc06c9ac6c9996c9866c9726c95f6c94c6c9396c9266c9136c9006c8ed6c8da6c,
        0x8c76c8b46c8a26c88f6c87d6c86a6c8586c8456c8336c8216c80f6c7fc6c7ea6,
        0xc7d86c7c66c7b46c7a36c7916c77f6c76d6c75c6c74a6c7396c7276c7166c704,
        0x6c6f36c6e26c6d16c6c06c6af6c69e6c68d6c67c6c66b6c65a6c6496c6396c62,
        0x86c6176c6076c5f66c5e66c5d66c5c56c5b56c5a56c5956c5856c5756c5656c5,
        0x556c5456c5356c5256c5166c5066c4f76c4e76c4d86c4c86c4b96c4a96c49a6c,
        0x48b6c47c6c46d6c45e6c44f6c4406c4316c4226c4136c4046c3f66c3e76c3d96,
        0xc3ca6c3bc6c3ad6c39f6c3916c3826c3746c3666c3586c34a6c33c6c32e6c320,
        0x6c3126c3046c2f76c2e96c2db6c2ce6c2c06c2b36c2a66c2986c28b6c27e6c27,
        0x06c2636c2566c2496c23c6c22f6c2226c2166c2096c1fc6c1ef6c1e36c1d66c1,
        0xca6c1bd6c1b16c1a46c1986c18c6c1806c1746c1676c15b6c14f6c1436c1386c,
        0x12c6c1206c1146c1096c0fd6c0f16c0e66c0da6c0cf6c0c46c0b86c0ad6c0a26,
        0xc0976c08b6c0806c0756c06a6c05f6c0556c04a6c03f6c0346c02a6c01f6c015,
        0x6c00a6c0006bff56bfeb6bfe16bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf9,
        0x06bf866bf7d6bf736bf696bf606bf566bf4c6bf436bf3a6bf306bf276bf1e6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becd6bec46bebb6beb36beaa6b,
        0xea16be996be916be886be806be786be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be286be206be186be116be096be026bdfa6bdf36bdec6bde46bddd,
        0x6bdd66bdcf6bdc86bdc16bdba6bdb36bdac6bda56bd9e6bd986bd916bd8a6bd8,
        0x46bd7d6bd776bd706bd6a6bd646bd5e6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2e6bd286bd226bd1d6bd176bd116bd0c6bd076bd016bcfc6bcf76bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcca6bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bcaa6bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc726bc6e6bc6b6bc676bc646bc606bc5d6bc5a6bc576bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2e6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d3db7d3497d22e7d0987ce997cc4c7c9be7c7027c42b7c1427be517bb627b87,
        0xa7b59b7b2c87b0057ad537aab27a8227a5a37a3357a0d979e8e79c5079a23798,
        0x04795f4793f1791fb7901278e3578c6378a9d788e17872f78587783e97825378,
        0x0c677f4277dc577c4f77ae27797c7781c776c37757077423772dd7719c770607,
        0x6f2a76df976cce76ba776a84769667684d76738766277651b764127630d7620b,
        0x7610d7601375f1c75e2875d3875c4b75b6175a7a75995758b4757d5756f97562,
        0x07554975475753a3752d4752077513c7507474fad74ee974e2774d6774ca974b,
        0xed74b3374a7b749c5749107485d747ac746fd74650745a4744f974451743a974,
        0x30474260741bd7411c7407c73fde73f4173ea573e0b73d7273cda73c4373bae7,
        0x3b1a73a87739f673965738d673848737bb7372f736a47361a735917350a73483,
        0x733fd73378732f573272731f07316f730ef7307072ff272f7472ef872e7c72e0,
        0x172d8872d0e72c9672c1f72ba872b3272abd72a49729d572962728f07287e728,
        0x0e7279e7272e726c072652725e5725787250c724a172436723cc72363722fa72,
        0x2927222a721c37215d720f7720927202d71fc971f6671f0371ea171e3f71dde7,
        0x1d7d71d1d71cbd71c5e71bff71ba171b4371ae671a8971a2d719d1719767191b,
        0x718c1718677180e717b57175d71705716ad71656715ff715a971553714fe714a,
        0x97145471400713ac7135971306712b3712617120f711be7116d7111c710cc710,
        0x7c7102c70fdd70f8e70f4070ef270ea470e5770e0a70dbd70d7170d2570cd970,
        0xc8d70c4270bf870bad70b6370b1a70ad070a8770a3e709f6709ae709667091e7,
        0x08d7708907084a70803707bd7077870732706ed706a8706637061f705db70597,
        0x7055470510704cd7048b7044870406703c4703837034170300702bf7027f7023,
        0xe701fe701be7017f7013f70100700c17008370044700066ffc86ff8a6ff4d6ff,
        0x106fed36fe966fe596fe1d6fde16fda56fd696fd2e6fcf36fcb86fc7d6fc426f,
        0xc086fbce6fb946fb5a6fb206fae76faae6fa756fa3c6fa046f9cc6f9936f95b6,
        0xf9246f8ec6f8b56f87e6f8476f8106f7da6f7a36f76d6f7376f7016f6cc6f696,
        0x6f6616f62c6f5f76f5c26f58e6f5596f5256f4f16f4bd6f48a6f4566f4236f3f,
        0x06f3bd6f38a6f3576f3256f2f26f2c06f28e6f25c6f22b6f1f96f1c86f1976f1,
        0x666f1356f1046f0d46f0a36f0736f0436f0136efe36efb46ef846ef556ef266e,
        0xef76eec86ee996ee6b6ee3c6ee0e6ede06edb26ed846ed576ed296ecfc6ecce6,
        0xeca16ec746ec476ec1b6ebee6ebc26eb966eb696eb3d6eb116eae66eaba6ea8f,
        0x6ea636ea386ea0d6e9e26e9b76e98d6e9626e9386e90d6e8e36e8b96e88f6e86,
        0x56e83c6e8126e7e96e7bf6e7966e76d6e7446e71b6e6f36e6ca6e6a26e6796e6,
        0x516e6296e6016e5d96e5b16e58a6e5626e53b6e5136e4ec6e4c56e49e6e4776e,
        0x4516e42a6e4046e3dd6e3b76e3916e36b6e3456e31f6e2f96e2d46e2ae6e2896,
        0xe2646e23e6e2196e1f46e1cf6e1ab6e1866e1626e13d6e1196e0f56e0d06e0ac,
        0x6e0886e0656e0416e01d6dffa6dfd66dfb36df906df6d6df4a6df276df046dee,
        0x16debf6de9c6de7a6de576de356de136ddf16ddcf6ddad6dd8b6dd696dd486dd,
        0x266dd056dce46dcc36dca16dc806dc5f6dc3f6dc1e6dbfd6dbdd6dbbc6db9c6d,
        0xb7b6db5b6db3b6db1b6dafb6dadb6dabc6da9c6da7c6da5d6da3d6da1e6d9ff6,
        0xd9e06d9c16d9a26d9836d9646d9456d9276d9086d8ea6d8cb6d8ad6d88f6d870,
        0x6d8526d8346d8176d7f96d7db6d7bd6d7a06d7826d7656d7486d72a6d70d6d6f,
        0x06d6d36d6b66d6996d67d6d6606d6436d6276d60a6d5ee6d5d26d5b56d5996d5,
        0x7d6d5616d5456d52a6d50e6d4f26d4d76d4bb6d4a06d4846d4696d44e6d4326d,
        0x4176d3fc6d3e16d3c76d3ac6d3916d3776d35c6d3416d3276d30d6d2f26d2d86,
        0xd2be6d2a46d28a6d2706d2566d23d6d2236d2096d1f06d1d66d1bd6d1a46d18a,
        0x6d1716d1586d13f6d1266d10d6d0f46d0db6d0c36d0aa6d0916d0796d0616d04,
        0x86d0306d0186cfff6cfe76cfcf6cfb76cf9f6cf886cf706cf586cf416cf296cf,
        0x126cefa6cee36cecb6ceb46ce9d6ce866ce6f6ce586ce416ce2a6ce136cdfd6c,
        0xde66cdcf6cdb96cda36cd8c6cd766cd606cd496cd336cd1d6cd076ccf16ccdb6,
        0xccc56ccb06cc9a6cc846cc6f6cc596cc446cc2f6cc196cc046cbef6cbda6cbc5,
        0x6cbb06cb9b6cb866cb716cb5c6cb476cb336cb1e6cb0a6caf56cae16cacc6cab,
        0x86caa46ca906ca7c6ca686ca546ca406ca2c6ca186ca046c9f16c9dd6c9ca6c9,
        0xb66c9a36c98f6c97c6c9696c9556c9426c92f6c91c6c9096c8f66c8e36c8d16c,
        0x8be6c8ab6c8996c8866c8736c8616c84f6c83c6c82a6c8186c8066c7f36c7e16,
        0xc7cf6c7bd6c7ac6c79a6c7886c7766c7656c7536c7416c7306c71f6c70d6c6fc,
        0x6c6eb6c6d96c6c86c6b76c6a66c6956c6846c6736c6626c6526c6416c6306c62,
        0x06c60f6c5ff6c5ee6c5de6c5ce6c5bd6c5ad6c59d6c58d6c57d6c56d6c55d6c5,
        0x4d6c53d6c52d6c51e6c50e6c4fe6c4ef6c4df6c4d06c4c06c4b16c4a26c4936c,
        0x4836c4746c4656c4566c4476c4386c4296c41b6c40c6c3fd6c3ee6c3e06c3d16,
        0xc3c36c3b46c3a66c3986c3896c37b6c36d6c35f6c3516c3436c3356c3276c319,
        0x6c30b6c2fe6c2f06c2e26c2d56c2c76c2ba6c2ac6c29f6c2926c2846c2776c26,
        0xa6c25d6c2506c2436c2366c2296c21c6c20f6c2026c1f66c1e96c1dc6c1d06c1,
        0xc36c1b76c1ab6c19e6c1926c1866c17a6c16d6c1616c1556c1496c13e6c1326c,
        0x1266c11a6c10e6c1036c0f76c0ec6c0e06c0d56c0c96c0be6c0b36c0a76c09c6,
        0xc0916c0866c07b6c0706c0656c05a6c04f6c0446c03a6c02f6c0246c01a6c00f,
        0x6c0056bffa6bff06bfe66bfdb6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8,
        0xb6bf816bf786bf6e6bf646bf5b6bf516bf486bf3e6bf356bf2c6bf226bf196bf,
        0x106bf076befe6bef56beec6bee36beda6bed16bec86bec06beb76beae6bea66b,
        0xe9d6be956be8c6be846be7c6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2c6be246be1c6be156be0d6be056bdfe6bdf76bdef6bde86bde16bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda26bd9b6bd946bd8e6bd876bd8,
        0x16bd7a6bd746bd6d6bd676bd616bd5b6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x316bd2b6bd256bd1f6bd1a6bd146bd0f6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xcea6bce56bcdf6bcdb6bcd66bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca76bca36bc9f6bc9b6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc396bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 213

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
        checkHeight grid (reachTick 143 213) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 213 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 213 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 213 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 213 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 213 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 213 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 213 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P213
