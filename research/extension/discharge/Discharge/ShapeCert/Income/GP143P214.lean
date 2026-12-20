import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P214

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007d7ac7d6b67d52c7d3247d0b77ce097cb1a7c8127c4f67c1d17beae7bb9,
        0x87b88d7b5917b2a67afd17ad0e7aa617a7c67a53e7a2c97a06879e1779bd6799,
        0xa679786795737936f7917878f8e78db178be078a197885f786ad785067836878,
        0x1d37804777ec377d4877bd377a6877902777a37764b774fa773ae77269771297,
        0x6fef76eba76d8a76c5f76b3976a18768fb767e3766cf765c0764b4763ac762a8,
        0x761a7760ab75fb175ebb75dc875cd975bed75b0475a1d7593a758597577b756a,
        0x0755c8754f27541e7534d7527f751b3750e97502174f5b74e9874dd674d1774c,
        0x5a74b9f74ae574a2e74978748c47481274761746b3746067455a744b17440974,
        0x362742bd7421974177740d67403773f9973efd73e6273dc873d2f73c9873c027,
        0x3b6d73ada73a47739b673926738977380a7377d736f173667735dd73555734ce,
        0x73447733c27333e732ba73238731b673136730b67303772fb972f3d72ec072e4,
        0x572dcb72d5172cd872c6072be972b7372afd72a8872a14729a17292e728bc728,
        0x4b727db7276b726fc7268e72620725b372547724db72470724067239c7233372,
        0x2ca72262721fb721947212e720c9720647200071f9c71f3971ed671e7471e127,
        0x1db171d5171cf171c9171c3271bd471b7671b1871abb71a5f71a03719a77194c,
        0x718f2718987183e717e57178c71734716dc716857162e715d7715817152b714d,
        0x6714817142d713d97138571332712df7128d7123b711e97119871147710f7710,
        0xa6710577100770fb870f6a70f1b70ecd70e8070e3370de670d9970d4d70d0170,
        0xcb670c6a70c1f70bd570b8b70b4170af770aae70a6570a1c709d47098c709447,
        0x08fd708b67086f70829707e27079c7075770711706cc7068870643705ff705bb,
        0x7057770534704f1704ae7046b70429703e7703a57036470322702e1702a17026,
        0x070220701e0701a07016170121700e2700a470065700276ffe96ffab6ff6d6ff,
        0x306fef36feb66fe796fe3d6fe006fdc46fd896fd4d6fd126fcd76fc9c6fc616f,
        0xc266fbec6fbb26fb786fb3f6fb056facc6fa936fa5a6fa216f9e96f9b16f9796,
        0xf9416f9096f8d26f89b6f8646f82d6f7f66f7c06f7896f7536f71d6f6e86f6b2,
        0x6f67d6f6476f6126f5de6f5a96f5756f5406f50c6f4d86f4a56f4716f43e6f40,
        0xa6f3d76f3a46f3726f33f6f30d6f2da6f2a86f2766f2456f2136f1e26f1b06f1,
        0x7f6f14e6f11e6f0ed6f0bd6f08c6f05c6f02c6effc6efcd6ef9d6ef6e6ef3f6e,
        0xf0f6eee06eeb26ee836ee556ee266edf86edca6ed9c6ed6e6ed416ed136ece66,
        0xecb96ec8c6ec5f6ec326ec056ebd96ebac6eb806eb546eb286eafc6ead16eaa5,
        0x6ea7a6ea4e6ea236e9f86e9cd6e9a36e9786e94d6e9236e8f96e8cf6e8a56e87,
        0xb6e8516e8286e7fe6e7d56e7ab6e7826e7596e7306e7086e6df6e6b66e68e6e6,
        0x666e63e6e6166e5ee6e5c66e59e6e5776e54f6e5286e5016e4d96e4b26e48c6e,
        0x4656e43e6e4186e3f16e3cb6e3a56e37e6e3586e3336e30d6e2e76e2c26e29c6,
        0xe2776e2526e22c6e2076e1e26e1be6e1996e1746e1506e12b6e1076e0e36e0bf,
        0x6e09b6e0776e0536e0306e00c6dfe96dfc56dfa26df7f6df5c6df396df166def,
        0x36ded06deae6de8b6de696de476de246de026dde06ddbe6dd9d6dd7b6dd596dd,
        0x386dd166dcf56dcd46dcb26dc916dc706dc4f6dc2f6dc0e6dbed6dbcd6dbac6d,
        0xb8c6db6c6db4c6db2c6db0c6daec6dacc6daac6da8d6da6d6da4e6da2e6da0f6,
        0xd9f06d9d16d9b26d9936d9746d9556d9366d9186d8f96d8db6d8bc6d89e6d880,
        0x6d8626d8446d8266d8086d7ea6d7cd6d7af6d7916d7746d7576d7396d71c6d6f,
        0xf6d6e26d6c56d6a86d68b6d66f6d6526d6356d6196d5fc6d5e06d5c46d5a86d5,
        0x8c6d5706d5546d5386d51c6d5006d4e56d4c96d4ae6d4926d4776d45c6d4406d,
        0x4256d40a6d3ef6d3d46d3ba6d39f6d3846d36a6d34f6d3356d31a6d3006d2e66,
        0xd2cb6d2b16d2976d27d6d2646d24a6d2306d2166d1fd6d1e36d1ca6d1b06d197,
        0x6d17e6d1656d14c6d1336d11a6d1016d0e86d0cf6d0b76d09e6d0856d06d6d05,
        0x56d03c6d0246d00c6cff46cfdc6cfc46cfac6cf946cf7c6cf646cf4d6cf356cf,
        0x1d6cf066ceef6ced76cec06cea96ce926ce7b6ce646ce4d6ce366ce1f6ce086c,
        0xdf26cddb6cdc46cdae6cd986cd816cd6b6cd556cd3e6cd286cd126ccfc6cce66,
        0xccd16ccbb6cca56cc8f6cc7a6cc646cc4f6cc396cc246cc0f6cbfa6cbe46cbcf,
        0x6cbba6cba56cb906cb7b6cb676cb526cb3d6cb296cb146cb006caeb6cad76cac,
        0x36caae6ca9a6ca866ca726ca5e6ca4a6ca366ca226ca0e6c9fb6c9e76c9d36c9,
        0xc06c9ac6c9996c9866c9726c95f6c94c6c9396c9266c9136c9006c8ed6c8da6c,
        0x8c76c8b56c8a26c88f6c87d6c86a6c8586c8466c8336c8216c80f6c7fd6c7eb6,
        0xc7d96c7c76c7b56c7a36c7916c77f6c76e6c75c6c74a6c7396c7276c7166c705,
        0x6c6f36c6e26c6d16c6c06c6af6c69e6c68d6c67c6c66b6c65a6c6496c6396c62,
        0x86c6186c6076c5f76c5e66c5d66c5c66c5b56c5a56c5956c5856c5756c5656c5,
        0x556c5456c5356c5266c5166c5066c4f76c4e76c4d86c4c86c4b96c4a96c49a6c,
        0x48b6c47c6c46d6c45e6c44f6c4406c4316c4226c4136c4056c3f66c3e76c3d96,
        0xc3ca6c3bc6c3ad6c39f6c3916c3826c3746c3666c3586c34a6c33c6c32e6c320,
        0x6c3126c3056c2f76c2e96c2dc6c2ce6c2c06c2b36c2a66c2986c28b6c27e6c27,
        0x16c2636c2566c2496c23c6c22f6c2226c2166c2096c1fc6c1ef6c1e36c1d66c1,
        0xca6c1bd6c1b16c1a56c1986c18c6c1806c1746c1686c15b6c14f6c1446c1386c,
        0x12c6c1206c1146c1096c0fd6c0f16c0e66c0da6c0cf6c0c46c0b86c0ad6c0a26,
        0xc0976c08b6c0806c0756c06a6c0606c0556c04a6c03f6c0346c02a6c01f6c015,
        0x6c00a6c0006bff56bfeb6bfe16bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf9,
        0x06bf866bf7d6bf736bf696bf606bf566bf4c6bf436bf3a6bf306bf276bf1e6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becd6bec46bebb6beb36beaa6b,
        0xea26be996be916be886be806be786be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be286be206be186be116be096be026bdfa6bdf36bdec6bde46bddd,
        0x6bdd66bdcf6bdc86bdc16bdba6bdb36bdac6bda56bd9e6bd986bd916bd8a6bd8,
        0x46bd7d6bd776bd706bd6a6bd646bd5e6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2e6bd286bd226bd1d6bd176bd116bd0c6bd076bd016bcfc6bcf76bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcca6bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bcaa6bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc816bc7d,
        0x6bc796bc756bc726bc6e6bc6b6bc676bc646bc606bc5d6bc5a6bc576bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2e6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7d7d67d7307d5ee7d4237d1e77cf597cc897c98d7c67a7c3597c0357bd197ba0,
        0x97b7067b4137b1337ae687abb07a90d7a67b7a3fd7a19379f3a79cf179ab9798,
        0x91796787946d792707908078e9c78cc578afa7893978783785d7784347829b78,
        0x10b77f8377e0377c8c77b1c779b377851776f5775a1774527730a771c77708a7,
        0x6f5376e2176cf376bcb76aa8769897686e7675876646765397642f7632976227,
        0x761287602d75f3575e4175d5075c6275b7775a90759ab758c9757ea7570d7563,
        0x37555c75488753b5752e6752187514d7508474fbd74ef974e3774d7674cb874b,
        0xfc74b4174a89749d27491d7486a747b97470a7465c745b0745057445c743b574,
        0x30f7426b741c8741267408673fe873f4b73eaf73e1473d7b73ce373c4d73bb77,
        0x3b2373a90739fe7396e738de73850737c373737736ac7362273599735117348a,
        0x7340573380732fc73279731f773176730f67307772ff872f7b72efe72e8372e0,
        0x872d8e72d1572c9c72c2572bae72b3872ac372a4e729da72967728f572884728,
        0x13727a372733726c572657725e97257d72511724a67243b723d172367722fe72,
        0x2967222f721c872161720fb720967203271fce71f6a71f0771ea571e4371de17,
        0x1d8171d2071cc171c6171c0371ba571b4771aea71a8d71a31719d57197a7191f,
        0x718c57186b71811717b87176071708716b07165971602715ac7155671501714a,
        0xc7145771403713af7135c71309712b67126471212711c07116f7111f710ce710,
        0x7f7102f70fe070f9170f4270ef470ea770e5970e0c70dbf70d7370d2770cdb70,
        0xc9070c4570bfa70bb070b6670b1c70ad370a8970a41709f8709b070968709217,
        0x08d9708927084c70805707bf7077a70734706ef706aa7066570621705dd70599,
        0x7055670512704cf7048d7044a70408703c6703847034370302702c1702807024,
        0x070200701c0701807014170102700c37008470046700086ffca6ff8c6ff4e6ff,
        0x116fed46fe976fe5b6fe1e6fde26fda66fd6b6fd2f6fcf46fcb96fc7e6fc446f,
        0xc096fbcf6fb956fb5b6fb226fae86faaf6fa766fa3e6fa056f9cd6f9956f95d6,
        0xf9256f8ee6f8b66f87f6f8486f8116f7db6f7a46f76e6f7386f7026f6cd6f697,
        0x6f6626f62d6f5f86f5c36f58f6f55a6f5266f4f26f4be6f48b6f4576f4246f3f,
        0x16f3be6f38b6f3586f3266f2f36f2c16f28f6f25e6f22c6f1fa6f1c96f1986f1,
        0x676f1366f1056f0d56f0a46f0746f0446f0146efe46efb56ef856ef566ef276e,
        0xef86eec96ee9a6ee6c6ee3d6ee0f6ede16edb36ed856ed586ed2a6ecfd6eccf6,
        0xeca26ec756ec486ec1c6ebef6ebc36eb966eb6a6eb3e6eb126eae76eabb6ea8f,
        0x6ea646ea396ea0e6e9e36e9b86e98d6e9636e9386e90e6e8e46e8ba6e8906e86,
        0x66e83c6e8136e7e96e7c06e7976e76e6e7456e71c6e6f36e6cb6e6a26e67a6e6,
        0x526e62a6e6026e5da6e5b26e58a6e5636e53b6e5146e4ed6e4c66e49f6e4786e,
        0x4516e42b6e4046e3de6e3b86e3926e36b6e3466e3206e2fa6e2d46e2af6e2896,
        0xe2646e23f6e21a6e1f56e1d06e1ab6e1876e1626e13e6e1196e0f56e0d16e0ad,
        0x6e0896e0656e0416e01e6dffa6dfd76dfb46df906df6d6df4a6df276df046dee,
        0x26debf6de9c6de7a6de586de356de136ddf16ddcf6ddad6dd8c6dd6a6dd486dd,
        0x276dd066dce46dcc36dca26dc816dc606dc3f6dc1e6dbfe6dbdd6dbbd6db9c6d,
        0xb7c6db5c6db3c6db1c6dafc6dadc6dabc6da9c6da7d6da5d6da3e6da1f6d9ff6,
        0xd9e06d9c16d9a26d9836d9646d9466d9276d9086d8ea6d8cc6d8ad6d88f6d871,
        0x6d8536d8356d8176d7f96d7db6d7be6d7a06d7836d7656d7486d72b6d70e6d6f,
        0x06d6d36d6b76d69a6d67d6d6606d6446d6276d60b6d5ee6d5d26d5b66d59a6d5,
        0x7e6d5626d5466d52a6d50e6d4f26d4d76d4bb6d4a06d4846d4696d44e6d4336d,
        0x4186d3fd6d3e26d3c76d3ac6d3916d3776d35c6d3426d3276d30d6d2f36d2d96,
        0xd2be6d2a46d28a6d2716d2576d23d6d2236d20a6d1f06d1d76d1bd6d1a46d18b,
        0x6d1716d1586d13f6d1266d10d6d0f46d0dc6d0c36d0aa6d0926d0796d0616d04,
        0x86d0306d0186d0006cfe86cfd06cfb86cfa06cf886cf706cf586cf416cf296cf,
        0x126cefa6cee36cecc6ceb46ce9d6ce866ce6f6ce586ce416ce2a6ce146cdfd6c,
        0xde66cdd06cdb96cda36cd8c6cd766cd606cd4a6cd336cd1d6cd076ccf16ccdb6,
        0xccc66ccb06cc9a6cc856cc6f6cc5a6cc446cc2f6cc196cc046cbef6cbda6cbc5,
        0x6cbb06cb9b6cb866cb716cb5c6cb486cb336cb1e6cb0a6caf56cae16cacd6cab,
        0x86caa46ca906ca7c6ca686ca546ca406ca2c6ca186ca056c9f16c9dd6c9ca6c9,
        0xb66c9a36c98f6c97c6c9696c9566c9426c92f6c91c6c9096c8f66c8e46c8d16c,
        0x8be6c8ab6c8996c8866c8746c8616c84f6c83c6c82a6c8186c8066c7f46c7e26,
        0xc7d06c7be6c7ac6c79a6c7886c7766c7656c7536c7426c7306c71f6c70d6c6fc,
        0x6c6eb6c6d96c6c86c6b76c6a66c6956c6846c6736c6636c6526c6416c6306c62,
        0x06c60f6c5ff6c5ee6c5de6c5ce6c5bd6c5ad6c59d6c58d6c57d6c56d6c55d6c5,
        0x4d6c53d6c52d6c51e6c50e6c4fe6c4ef6c4df6c4d06c4c06c4b16c4a26c4936c,
        0x4836c4746c4656c4566c4476c4386c4296c41b6c40c6c3fd6c3ef6c3e06c3d16,
        0xc3c36c3b46c3a66c3986c38a6c37b6c36d6c35f6c3516c3436c3356c3276c319,
        0x6c30b6c2fe6c2f06c2e26c2d56c2c76c2ba6c2ac6c29f6c2926c2846c2776c26,
        0xa6c25d6c2506c2436c2366c2296c21c6c20f6c2026c1f66c1e96c1dd6c1d06c1,
        0xc46c1b76c1ab6c19e6c1926c1866c17a6c16e6c1616c1556c1496c13e6c1326c,
        0x1266c11a6c10e6c1036c0f76c0ec6c0e06c0d56c0c96c0be6c0b36c0a76c09c6,
        0xc0916c0866c07b6c0706c0656c05a6c04f6c0446c03a6c02f6c0246c01a6c00f,
        0x6c0056bffa6bff06bfe66bfdc6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8,
        0xb6bf816bf786bf6e6bf646bf5b6bf516bf486bf3e6bf356bf2c6bf226bf196bf,
        0x106bf076befe6bef56beec6bee36beda6bed16bec86bec06beb76beae6bea66b,
        0xe9d6be956be8c6be846be7c6be746be6b6be636be5b6be536be4b6be436be3b6,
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

private def grid := tile 143 214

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
        checkHeight grid (reachTick 143 214) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 214 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 214 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 214 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 214 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P214
