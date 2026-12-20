import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P211

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cbc87cb217ca127c8a67c6ea7c4f37c2c07c06a7bdf77bb707b8dc7b64,
        0x87b3b37b1207ae947ac147a99d7a7357a4d77a2867a04379e0f79be6799ca797,
        0xbb795b9793c3791d878ff878e2478c5b78a9c788e67873b78597783fd7826c78,
        0x0e377f6277de877c7677b0a779a777849776f2775a07745677310771d1770967,
        0x6f6176e3176d0676be076abe769a1768887677376663765577644e7634976248,
        0x7614a7605075f5975e6675d7575c8875b9e75ab6759d2758f175812757367565,
        0xd75585754b1753df753107524375178750af74fe874f2474e6274da274ce374c,
        0x2774b6d74ab5749fe7494974896747e57473674688745dc7453174488743e174,
        0x33b74296741f374152740b27401373f7673eda73e4073da673d0e73c7873be27,
        0x3b4e73abb73a2973998739097387a737ed73761736d67364c735c37353b734b4,
        0x7342e733a973325732a2732207319f7311e7309f7302172fa372f2672eab72e3,
        0x072db572d3c72cc472c4c72bd572b5f72ae972a7572a017298e7291c728aa728,
        0x39727c972759726eb7267c7260f725a272536724cb72460723f67238c7232372,
        0x2bb72253721ec721857211f720ba7205571ff171f8e71f2a71ec871e6671e057,
        0x1da471d4371ce371c8471c2571bc771b6971b0c71aaf71a53719f77199b71940,
        0x718e67188c71833717d97178171729716d17167a71623715cc7157671521714c,
        0xc7147771423713cf7137b71328712d57128371231711e07118e7113e710ed710,
        0x9d7104e70ffe70faf70f6170f1370ec570e7770e2a70ddd70d9170d4570cf970,
        0xcad70c6270c1770bcd70b8370b3970aef70aa670a5d70a15709cd709857093d7,
        0x08f6708af7086870821707db70795707507070a706c6706817063c705f8705b4,
        0x705717052d704ea704a77046570423703e17039f7035d7031c702db7029b7025,
        0xa7021a701da7019a7015b7011b700dd7009e7005f700216ffe36ffa56ff686ff,
        0x2a6feed6feb06fe746fe376fdfb6fdbf6fd836fd486fd0d6fcd16fc976fc5c6f,
        0xc216fbe76fbad6fb736fb3a6fb006fac76fa8e6fa556fa1d6f9e46f9ac6f9746,
        0xf93c6f9056f8cd6f8966f85f6f8286f7f26f7bb6f7856f74f6f7196f6e36f6ae,
        0x6f6796f6436f60e6f5da6f5a56f5716f53c6f5086f4d46f4a16f46d6f43a6f40,
        0x66f3d36f3a16f36e6f33b6f3096f2d76f2a56f2736f2416f2106f1de6f1ad6f1,
        0x7c6f14b6f11a6f0ea6f0b96f0896f0596f0296eff96efc96ef9a6ef6a6ef3b6e,
        0xf0c6eedd6eeaf6ee806ee516ee236edf56edc76ed996ed6b6ed3e6ed106ece36,
        0xecb66ec896ec5c6ec2f6ec026ebd66ebaa6eb7d6eb516eb256eafa6eace6eaa2,
        0x6ea776ea4c6ea216e9f66e9cb6e9a06e9756e94b6e9206e8f66e8cc6e8a26e87,
        0x86e84f6e8256e7fb6e7d26e7a96e7806e7576e72e6e7056e6dd6e6b46e68c6e6,
        0x636e63b6e6136e5eb6e5c46e59c6e5746e54d6e5266e4fe6e4d76e4b06e4896e,
        0x4636e43c6e4156e3ef6e3c96e3a26e37c6e3566e3306e30b6e2e56e2c06e29a6,
        0xe2756e2506e22a6e2056e1e06e1bc6e1976e1726e14e6e12a6e1056e0e16e0bd,
        0x6e0996e0756e0516e02e6e00a6dfe76dfc36dfa06df7d6df5a6df376df146def,
        0x16decf6deac6de8a6de676de456de236de016dddf6ddbd6dd9b6dd796dd586dd,
        0x366dd156dcf36dcd26dcb16dc906dc6f6dc4e6dc2d6dc0c6dbec6dbcb6dbab6d,
        0xb8b6db6a6db4a6db2a6db0a6daea6daca6daab6da8b6da6c6da4c6da2d6da0d6,
        0xd9ee6d9cf6d9b06d9916d9726d9546d9356d9166d8f86d8d96d8bb6d89d6d87f,
        0x6d8616d8426d8256d8076d7e96d7cb6d7ae6d7906d7736d7556d7386d71b6d6f,
        0xe6d6e16d6c46d6a76d68a6d66d6d6516d6346d6186d5fb6d5df6d5c36d5a76d5,
        0x8a6d56e6d5536d5376d51b6d4ff6d4e46d4c86d4ac6d4916d4766d45a6d43f6d,
        0x4246d4096d3ee6d3d36d3b96d39e6d3836d3696d34e6d3346d3196d2ff6d2e56,
        0xd2cb6d2b06d2966d27c6d2636d2496d22f6d2156d1fc6d1e26d1c96d1b06d196,
        0x6d17d6d1646d14b6d1326d1196d1006d0e76d0ce6d0b66d09d6d0856d06c6d05,
        0x46d03b6d0236d00b6cff36cfdb6cfc36cfab6cf936cf7b6cf636cf4c6cf346cf,
        0x1d6cf056ceee6ced76cebf6cea86ce916ce7a6ce636ce4c6ce356ce1e6ce086c,
        0xdf16cdda6cdc46cdad6cd976cd806cd6a6cd546cd3e6cd286cd126ccfc6cce66,
        0xccd06ccba6cca46cc8f6cc796cc646cc4e6cc396cc236cc0e6cbf96cbe46cbcf,
        0x6cbba6cba56cb906cb7b6cb666cb516cb3d6cb286cb146caff6caeb6cad66cac,
        0x26caae6ca9a6ca856ca716ca5d6ca496ca356ca226ca0e6c9fa6c9e76c9d36c9,
        0xbf6c9ac6c9996c9856c9726c95f6c94b6c9386c9256c9126c8ff6c8ec6c8da6c,
        0x8c76c8b46c8a16c88f6c87c6c86a6c8576c8456c8336c8206c80e6c7fc6c7ea6,
        0xc7d86c7c66c7b46c7a26c7916c77f6c76d6c75b6c74a6c7386c7276c7166c704,
        0x6c6f36c6e26c6d06c6bf6c6ae6c69d6c68c6c67b6c66b6c65a6c6496c6386c62,
        0x86c6176c6076c5f66c5e66c5d56c5c56c5b56c5a56c5956c5856c5746c5656c5,
        0x556c5456c5356c5256c5166c5066c4f66c4e76c4d76c4c86c4b86c4a96c49a6c,
        0x48b6c47c6c46c6c45d6c44e6c43f6c4316c4226c4136c4046c3f66c3e76c3d86,
        0xc3ca6c3bb6c3ad6c39f6c3906c3826c3746c3666c3586c34a6c33c6c32e6c320,
        0x6c3126c3046c2f76c2e96c2db6c2ce6c2c06c2b36c2a56c2986c28b6c27d6c27,
        0x06c2636c2566c2496c23c6c22f6c2226c2156c2096c1fc6c1ef6c1e36c1d66c1,
        0xca6c1bd6c1b16c1a46c1986c18c6c1806c1736c1676c15b6c14f6c1436c1376c,
        0x12c6c1206c1146c1086c0fd6c0f16c0e66c0da6c0cf6c0c36c0b86c0ad6c0a26,
        0xc0966c08b6c0806c0756c06a6c05f6c0556c04a6c03f6c0346c02a6c01f6c014,
        0x6c00a6c0006bff56bfeb6bfe16bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf9,
        0x06bf866bf7c6bf736bf696bf5f6bf566bf4c6bf436bf3a6bf306bf276bf1e6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becd6bec46bebb6beb36beaa6b,
        0xea16be996be916be886be806be786be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be286be206be186be116be096be026bdfa6bdf36bdeb6bde46bddd,
        0x6bdd66bdcf6bdc86bdc16bdba6bdb36bdac6bda56bd9e6bd986bd916bd8a6bd8,
        0x46bd7d6bd776bd706bd6a6bd646bd5e6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2e6bd286bd226bd1d6bd176bd116bd0c6bd066bd016bcfc6bcf76bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bcaa6bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc726bc6e6bc6b6bc676bc646bc606bc5d6bc5a6bc576bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2e6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7cbe47cb747ca987c95a7c7c57c5eb7c3d47c18f7bf2a7bcad7ba1f7b78b7b4f,
        0x77b2637afd47ad4e7aad37a8637a6007a3a97a15f79f2479cf679ad4798be796,
        0xb6794ba792ca790e578f0b78d3c78b78789be7880e78666784c878332781a578,
        0x02077ea377d2d77bbe77a57778f67779c77647774f9773b17726f7713276ffa7,
        0x6ec876d9a76c7276b4e76a2e76913767fd766ea765dc764d1763ca762c7761c8,
        0x760cc75fd475ede75dec75cfe75c1275b2975a447596175881757a3756c9755f,
        0x07551b7544875377752a9751dd751137504b74f8674ec374e0174d4274c8574b,
        0xca74b1074a59749a3748ef7483d7478d746de7463174586744dc744347438d74,
        0x2e874245741a2741027406273fc473f2873e8d73df373d5a73cc373c2d73b987,
        0x3b0473a72739e073950738c173834737a77371b73691736077357e734f773471,
        0x733eb73367732e373261731df7315e730df7306072fe272f6472ee872e6d72df,
        0x272d7972d0072c8872c1072b9a72b2472aaf72a3b729c772955728e372871728,
        0x017279172722726b372646725d87256c72500724957242b723c172357722ef72,
        0x2877221f721b972152720ed720887202371fbf71f5c71ef971e9771e3571dd47,
        0x1d7371d1371cb471c5471bf671b9871b3a71add71a8171a25719c97196e71913,
        0x718b97185f71806717ad71755716fd716a57164e715f8715a17154c714f6714a,
        0x17144d713f9713a571352712ff712ac7125a71208711b77116671115710c5710,
        0x757102670fd770f8870f3a70eec70e9e70e5170e0470db770d6b70d1f70cd370,
        0xc8870c3d70bf270ba870b5e70b1470acb70a8270a39709f1709a970961709197,
        0x08d27088b70845707fe707b8707737072d706e8706a37065e7061a705d670592,
        0x7054f7050c704c9704867044470402703c07037e7033d702fc702bb7027a7023,
        0xa701fa701ba7017a7013b700fc700bd7007e70040700026ffc46ff866ff496ff,
        0x0c6fecf6fe926fe556fe196fddd6fda16fd666fd2a6fcef6fcb46fc796fc3f6f,
        0xc046fbca6fb906fb566fb1d6fae46faab6fa726fa396fa016f9c86f9906f9586,
        0xf9216f8e96f8b26f87b6f8446f80d6f7d66f7a06f76a6f7346f6fe6f6c96f693,
        0x6f65e6f6296f5f46f5bf6f58b6f5566f5226f4ee6f4ba6f4876f4536f4206f3e,
        0xd6f3ba6f3876f3556f3226f2f06f2be6f28c6f25a6f2286f1f76f1c56f1946f1,
        0x636f1336f1026f0d16f0a16f0716f0416f0116efe16efb26ef826ef536ef246e,
        0xef56eec66ee976ee696ee3a6ee0c6edde6edb06ed826ed546ed276ecfa6eccc6,
        0xec9f6ec726ec456ec196ebec6ebc06eb936eb676eb3b6eb0f6eae46eab86ea8d,
        0x6ea616ea366ea0b6e9e06e9b56e98b6e9606e9366e90b6e8e16e8b76e88d6e86,
        0x36e83a6e8106e7e76e7be6e7946e76b6e7426e71a6e6f16e6c86e6a06e6786e6,
        0x4f6e6276e5ff6e5d76e5b06e5886e5616e5396e5126e4eb6e4c46e49d6e4766e,
        0x44f6e4296e4026e3dc6e3b66e38f6e3696e3436e31e6e2f86e2d26e2ad6e2876,
        0xe2626e23d6e2186e1f36e1ce6e1a96e1856e1606e13c6e1176e0f36e0cf6e0ab,
        0x6e0876e0636e0406e01c6dff86dfd56dfb26df8e6df6b6df486df256df036dee,
        0x06debd6de9b6de786de566de346de126ddf06ddce6ddac6dd8a6dd686dd476dd,
        0x256dd046dce36dcc16dca06dc7f6dc5e6dc3e6dc1d6dbfc6dbdc6dbbb6db9b6d,
        0xb7a6db5a6db3a6db1a6dafa6dada6dabb6da9b6da7b6da5c6da3c6da1d6d9fe6,
        0xd9df6d9c06d9a16d9826d9636d9446d9266d9076d8e96d8ca6d8ac6d88e6d870,
        0x6d8516d8346d8166d7f86d7da6d7bc6d79f6d7816d7646d7476d7296d70c6d6e,
        0xf6d6d26d6b56d6986d67c6d65f6d6426d6266d6096d5ed6d5d16d5b56d5996d5,
        0x7c6d5606d5456d5296d50d6d4f16d4d66d4ba6d49f6d4836d4686d44d6d4326d,
        0x4176d3fc6d3e16d3c66d3ab6d3906d3766d35b6d3416d3266d30c6d2f26d2d86,
        0xd2bd6d2a36d2896d2706d2566d23c6d2226d2096d1ef6d1d66d1bc6d1a36d18a,
        0x6d1706d1576d13e6d1256d10c6d0f46d0db6d0c26d0a96d0916d0786d0606d04,
        0x86d02f6d0176cfff6cfe76cfcf6cfb76cf9f6cf876cf6f6cf586cf406cf286cf,
        0x116cefa6cee26cecb6ceb46ce9c6ce856ce6e6ce576ce406ce2a6ce136cdfc6c,
        0xde66cdcf6cdb86cda26cd8c6cd756cd5f6cd496cd336cd1d6cd076ccf16ccdb6,
        0xccc56ccaf6cc9a6cc846cc6e6cc596cc436cc2e6cc196cc046cbee6cbd96cbc4,
        0x6cbaf6cb9a6cb856cb706cb5c6cb476cb326cb1e6cb096caf56cae06cacc6cab,
        0x86caa46ca8f6ca7b6ca676ca536ca3f6ca2c6ca186ca046c9f06c9dd6c9c96c9,
        0xb66c9a26c98f6c97c6c9686c9556c9426c92f6c91c6c9096c8f66c8e36c8d06c,
        0x8bd6c8ab6c8986c8866c8736c8616c84e6c83c6c82a6c8176c8056c7f36c7e16,
        0xc7cf6c7bd6c7ab6c7996c7886c7766c7646c7536c7416c7306c71e6c70d6c6fc,
        0x6c6ea6c6d96c6c86c6b76c6a66c6956c6846c6736c6626c6516c6416c6306c61,
        0xf6c60f6c5fe6c5ee6c5de6c5cd6c5bd6c5ad6c59d6c58d6c57d6c56d6c55d6c5,
        0x4d6c53d6c52d6c51d6c50e6c4fe6c4ef6c4df6c4d06c4c06c4b16c4a26c4926c,
        0x4836c4746c4656c4566c4476c4386c4296c41a6c40c6c3fd6c3ee6c3e06c3d16,
        0xc3c36c3b46c3a66c3986c3896c37b6c36d6c35f6c3516c3436c3356c3276c319,
        0x6c30b6c2fd6c2f06c2e26c2d56c2c76c2b96c2ac6c29f6c2916c2846c2776c26,
        0xa6c25d6c2506c2436c2366c2296c21c6c20f6c2026c1f66c1e96c1dc6c1d06c1,
        0xc36c1b76c1ab6c19e6c1926c1866c1796c16d6c1616c1556c1496c13d6c1326c,
        0x1266c11a6c10e6c1036c0f76c0eb6c0e06c0d46c0c96c0be6c0b26c0a76c09c6,
        0xc0916c0866c07b6c0706c0656c05a6c04f6c0446c03a6c02f6c0246c01a6c00f,
        0x6c0056bffa6bff06bfe66bfdb6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8,
        0xb6bf816bf786bf6e6bf646bf5b6bf516bf486bf3e6bf356bf2b6bf226bf196bf,
        0x106bf076befe6bef56beec6bee36beda6bed16bec86bec06beb76beae6bea66b,
        0xe9d6be956be8c6be846be7c6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2c6be246be1c6be156be0d6be056bdfe6bdf76bdef6bde86bde16bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda26bd9b6bd946bd8e6bd876bd8,
        0x16bd7a6bd746bd6d6bd676bd616bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x316bd2b6bd256bd1f6bd1a6bd146bd0f6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xcea6bce46bcdf6bcda6bcd66bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca76bca36bc9f6bc9b6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 211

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
        checkHeight grid (reachTick 143 211) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 211 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 211 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 211 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 211 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 211 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 211 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 211 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 211 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 211 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 211 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 211 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 211 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 211 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P211
