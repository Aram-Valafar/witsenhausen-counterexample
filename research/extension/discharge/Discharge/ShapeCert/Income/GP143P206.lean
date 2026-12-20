import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7e37b78b7b6fb7b6357b53e7b41e7b2d37b1687afdf7ae3e7ac887aac,
        0x57a8f57a71b7a53c7a35a7a17779f9679db679bd7799ff7982c7965d79494792,
        0xd17911678f6078db278c0a78a6a788d07873e785b27842e782ae7813677fc577,
        0xe5977cf477b9477a3a778e6777987764e7750a773cb772927715d7702d76f017,
        0x6dda76cb776b9976a7e7696876855767477663c765357643276331762357613b,
        0x7604575f5275e6275d7575c8b75ba475ac0759de75900758237574a756727559,
        0xe754cb753fb7532e7526275199750d27500d74f4a74e8974dca74d0d74c5274b,
        0x9974ae174a2c74978748c67481574767746ba7460e74564744bc744157437074,
        0x2cc7422974189740e97404b73fae73f1373e7873ddf73d4873cb173c1c73b887,
        0x3af573a64739d373944738b6738297379d7371273688735ff73577734f07346a,
        0x733e573362732df7325d731db7315b730dc7305e72fe072f6372ee872e6d72df,
        0x272d7972d0172c8972c1272b9c72b2672ab272a3e729cb72958728e772876728,
        0x057279672727726b97264b725de72572725077249c72432723c87235f722f672,
        0x28f72227721c17215b720f5720907202c71fc871f6571f0371ea071e3f71dde7,
        0x1d7d71d1d71cbe71c5f71c0171ba371b4571ae871a8c71a30719d4719797191f,
        0x718c57186b71812717b97176171709716b27165b71604715ae7155871503714a,
        0xe7145a71406713b27135f7130c712b97126771216711c47117371123710d3710,
        0x837103470fe470f9670f4770ef970eac70e5e70e1270dc570d7970d2d70ce170,
        0xc9670c4b70c0070bb670b6c70b2370ad970a9070a47709ff709b77096f709287,
        0x08e17089a708537080d707c7707817073c706f7706b27066d70629705e5705a1,
        0x7055e7051b704d8704957045370411703cf7038d7034c7030b702ca702897024,
        0x970209701c9701897014a7010b700cc7008d7004f700116ffd36ff956ff586ff,
        0x1b6fede6fea16fe646fe286fdec6fdb06fd756fd396fcfe6fcc36fc886fc4e6f,
        0xc136fbd96fb9f6fb656fb2c6faf36faba6fa816fa486fa0f6f9d76f99f6f9676,
        0xf92f6f8f86f8c16f88a6f8536f81c6f7e56f7af6f7796f7436f70d6f6d76f6a2,
        0x6f66d6f6386f6036f5ce6f5996f5656f5316f4fd6f4c96f4956f4626f42f6f3f,
        0xc6f3c96f3966f3636f3316f2fe6f2cc6f29a6f2686f2376f2056f1d46f1a36f1,
        0x726f1416f1106f0e06f0af6f07f6f04f6f01f6efef6efc06ef906ef616ef326e,
        0xf036eed46eea56ee776ee486ee1a6edec6edbe6ed906ed636ed356ed086ecda6,
        0xecad6ec806ec536ec276ebfa6ebce6eba16eb756eb496eb1d6eaf26eac66ea9a,
        0x6ea6f6ea446ea196e9ee6e9c36e9986e96e6e9436e9196e8ef6e8c56e89b6e87,
        0x16e8476e81e6e7f46e7cb6e7a26e7796e7506e7276e6fe6e6d66e6ad6e6856e6,
        0x5d6e6356e60d6e5e56e5bd6e5956e56e6e5466e51f6e4f86e4d16e4aa6e4836e,
        0x45c6e4366e40f6e3e96e3c36e39c6e3766e3506e32b6e3056e2df6e2ba6e2946,
        0xe26f6e24a6e2256e2006e1db6e1b66e1916e16d6e1486e1246e1006e0dc6e0b8,
        0x6e0946e0706e04c6e0286e0056dfe16dfbe6df9b6df786df556df326df0f6dee,
        0xc6deca6dea76de856de626de406de1e6ddfc6ddda6ddb86dd966dd746dd536dd,
        0x316dd106dcef6dccd6dcac6dc8b6dc6a6dc496dc296dc086dbe76dbc76dba76d,
        0xb866db666db466db266db066dae66dac66daa76da876da676da486da296da096,
        0xd9ea6d9cb6d9ac6d98d6d96e6d9506d9316d9126d8f46d8d66d8b76d8996d87b,
        0x6d85d6d83f6d8216d8036d7e56d7c86d7aa6d78d6d76f6d7526d7356d7176d6f,
        0xa6d6dd6d6c06d6a36d6876d66a6d64d6d6316d6146d5f86d5dc6d5bf6d5a36d5,
        0x876d56b6d54f6d5336d5186d4fc6d4e06d4c56d4a96d48e6d4736d4576d43c6d,
        0x4216d4066d3eb6d3d06d3b66d39b6d3806d3666d34b6d3316d3166d2fc6d2e26,
        0xd2c86d2ae6d2946d27a6d2606d2466d22c6d2136d1f96d1e06d1c66d1ad6d194,
        0x6d17a6d1616d1486d12f6d1166d0fd6d0e56d0cc6d0b36d09b6d0826d06a6d05,
        0x16d0396d0216d0096cff06cfd86cfc06cfa96cf916cf796cf616cf4a6cf326cf,
        0x1a6cf036ceec6ced46cebd6cea66ce8f6ce786ce616ce4a6ce336ce1c6ce056c,
        0xdef6cdd86cdc26cdab6cd956cd7e6cd686cd526cd3c6cd266cd106ccfa6cce46,
        0xccce6ccb86cca36cc8d6cc776cc626cc4c6cc376cc226cc0c6cbf76cbe26cbcd,
        0x6cbb86cba36cb8e6cb796cb646cb506cb3b6cb266cb126cafd6cae96cad56cac,
        0x06caac6ca986ca846ca706ca5c6ca486ca346ca206ca0c6c9f96c9e56c9d16c9,
        0xbe6c9aa6c9976c9846c9706c95d6c94a6c9376c9246c9116c8fe6c8eb6c8d86c,
        0x8c56c8b36c8a06c88e6c87b6c8696c8566c8446c8316c81f6c80d6c7fb6c7e96,
        0xc7d76c7c56c7b36c7a16c78f6c77e6c76c6c75a6c7496c7376c7266c7146c703,
        0x6c6f26c6e06c6cf6c6be6c6ad6c69c6c68b6c67a6c6696c6596c6486c6376c62,
        0x76c6166c6066c5f56c5e56c5d46c5c46c5b46c5a46c5946c5846c5746c5646c5,
        0x546c5446c5346c5246c5156c5056c4f56c4e66c4d66c4c76c4b86c4a86c4996c,
        0x48a6c47b6c46c6c45d6c44e6c43f6c4306c4216c4126c4036c3f56c3e66c3d86,
        0xc3c96c3bb6c3ac6c39e6c3906c3816c3736c3656c3576c3496c33b6c32d6c31f,
        0x6c3116c3046c2f66c2e86c2db6c2cd6c2c06c2b26c2a56c2976c28a6c27d6c27,
        0x06c2636c2556c2486c23b6c22e6c2226c2156c2086c1fb6c1ef6c1e26c1d56c1,
        0xc96c1bd6c1b06c1a46c1976c18b6c17f6c1736c1676c15b6c14f6c1436c1376c,
        0x12b6c11f6c1146c1086c0fc6c0f16c0e56c0da6c0ce6c0c36c0b86c0ac6c0a16,
        0xc0966c08b6c0806c0756c06a6c05f6c0546c0496c03f6c0346c0296c01f6c014,
        0x6c00a6bfff6bff56bfea6bfe06bfd66bfcc6bfc26bfb86bfad6bfa46bf9a6bf9,
        0x06bf866bf7c6bf726bf696bf5f6bf566bf4c6bf436bf396bf306bf276bf1d6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becc6bec46bebb6beb26beaa6b,
        0xea16be996be906be886be806be776be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be276be206be186be116be096be016bdfa6bdf36bdeb6bde46bddd,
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
        0x7b7f17b7b77b7427b6977b5b97b4ad7b3777b21b7b0a17af0c7ad607aba37a9d,
        0x97a8057a6287a4487a2657a08379ea279cc379ae8799127974179575793af791,
        0xf07903878e8778cdc78b377899b7880578676784ed7836c781f07807b77f0d77,
        0xda477c4277ae57798e7783d776f2775ab774697732d771f6770c376f9576e6c7,
        0x6d4776c2676b0a769f2768dd767cd766c0765b7764b2763b1762b2761b7760bf,
        0x75fcb75ed975deb75d0075c1775b3175a4f7596e75891757b6756dd756077553,
        0x47546375394752c7751fd751357506f74fab74ee974e2974d6b74caf74bf574b,
        0x3c74a86749d17491e7486d747be7471074663745b97451074468743c27431d74,
        0x27a741d9741387409a73ffc73f6073ec573e2c73d9373cfc73c6673bd273b3e7,
        0x3aac73a1b7398b738fd7386f737e273757736cc73643735bb73533734ad73428,
        0x733a3733207329d7321c7319b7311b7309d7301f72fa172f2572eaa72e2f72db,
        0x672d3d72cc572c4d72bd772b6172aec72a7872a04729917291f728ae7283d727,
        0xce7275e726f07268272615725a87253c724d172466723fd723937232a722c272,
        0x25b721f47218e72128720c37205e71ffa71f9771f3471ed171e7071e0e71dad7,
        0x1d4d71cee71c8e71c3071bd171b7471b1771aba71a5e71a02719a77194c718f2,
        0x718987183e717e57178d71735716dd716867162f715d9715837152d714d87148,
        0x47142f713dc7138871335712e3712907123e711ed7119c7114b710fb710ab710,
        0x5b7100c70fbd70f6e70f2070ed270e8570e3870deb70d9f70d5370d0770cbb70,
        0xc7070c2670bdb70b9170b4770afe70ab570a6c70a23709db709937094b709047,
        0x08bd7087670830707ea707a47075e70719706d4706907064b70607705c37057f,
        0x7053c704f9704b67047470432703f0703ae7036c7032b702ea702a9702697022,
        0x9701e9701a97016a7012a700eb700ad7006e700306fff26ffb46ff776ff396fe,
        0xfc6febf6fe836fe466fe0a6fdce6fd926fd576fd1b6fce06fca56fc6b6fc306f,
        0xbf66fbbc6fb826fb496fb0f6fad66fa9d6fa646fa2c6f9f36f9bb6f9836f94b6,
        0xf9146f8dc6f8a56f86e6f8376f8016f7ca6f7946f75e6f7286f6f26f6bd6f687,
        0x6f6526f61d6f5e86f5b46f57f6f54b6f5176f4e36f4af6f47c6f4486f4156f3e,
        0x26f3af6f37c6f34a6f3176f2e56f2b36f2816f2506f21e6f1ed6f1bb6f18a6f1,
        0x596f1296f0f86f0c86f0976f0676f0376f0076efd86efa86ef796ef496ef1a6e,
        0xeeb6eebd6ee8e6ee606ee316ee036edd56eda76ed796ed4c6ed1e6ecf16ecc46,
        0xec976ec6a6ec3d6ec106ebe46ebb86eb8b6eb5f6eb336eb076eadc6eab06ea85,
        0x6ea596ea2e6ea036e9d86e9ae6e9836e9596e92e6e9046e8da6e8b06e8866e85,
        0xc6e8336e8096e7e06e7b66e78d6e7646e73b6e7136e6ea6e6c16e6996e6716e6,
        0x496e6216e5f96e5d16e5a96e5816e55a6e5336e50b6e4e46e4bd6e4966e4706e,
        0x4496e4226e3fc6e3d66e3af6e3896e3636e33d6e3186e2f26e2cc6e2a76e2826,
        0xe25c6e2376e2126e1ed6e1c86e1a46e17f6e15b6e1366e1126e0ee6e0ca6e0a6,
        0x6e0826e05e6e03a6e0176dff36dfd06dfad6df896df666df436df206defe6ded,
        0xb6deb86de966de736de516de2f6de0d6ddeb6ddc96dda76dd856dd646dd426dd,
        0x216dcff6dcde6dcbd6dc9c6dc7b6dc5a6dc396dc186dbf86dbd76dbb76db966d,
        0xb766db566db366db166daf66dad66dab66da976da776da586da386da196d9fa6,
        0xd9db6d9bc6d99d6d97e6d95f6d9406d9226d9036d8e56d8c66d8a86d88a6d86c,
        0x6d84e6d8306d8126d7f46d7d66d7b96d79b6d77e6d7606d7436d7266d7096d6e,
        0xc6d6cf6d6b26d6956d6786d65c6d63f6d6236d6066d5ea6d5ce6d5b16d5956d5,
        0x796d55d6d5416d5266d50a6d4ee6d4d36d4b76d49c6d4806d4656d44a6d42f6d,
        0x4146d3f96d3de6d3c36d3a86d38e6d3736d3586d33e6d3246d3096d2ef6d2d56,
        0xd2bb6d2a16d2876d26d6d2536d2396d2206d2066d1ec6d1d36d1ba6d1a06d187,
        0x6d16e6d1556d13c6d1236d10a6d0f16d0d86d0c06d0a76d08e6d0766d05d6d04,
        0x56d02d6d0156cffc6cfe46cfcc6cfb46cf9d6cf856cf6d6cf556cf3e6cf266cf,
        0x0f6cef76cee06cec96ceb16ce9a6ce836ce6c6ce556ce3e6ce286ce116cdfa6c,
        0xde36cdcd6cdb66cda06cd8a6cd736cd5d6cd476cd316cd1b6cd056ccef6ccd96,
        0xccc36ccad6cc986cc826cc6d6cc576cc426cc2c6cc176cc026cbed6cbd76cbc2,
        0x6cbad6cb986cb846cb6f6cb5a6cb456cb316cb1c6cb086caf36cadf6caca6cab,
        0x66caa26ca8e6ca7a6ca666ca526ca3e6ca2a6ca166ca026c9ef6c9db6c9c86c9,
        0xb46c9a16c98d6c97a6c9676c9546c9406c92d6c91a6c9076c8f46c8e26c8cf6c,
        0x8bc6c8a96c8976c8846c8726c85f6c84d6c83b6c8286c8166c8046c7f26c7e06,
        0xc7ce6c7bc6c7aa6c7986c7866c7756c7636c7516c7406c72e6c71d6c70c6c6fa,
        0x6c6e96c6d86c6c76c6b66c6a56c6946c6836c6726c6616c6506c6406c62f6c61,
        0xe6c60e6c5fd6c5ed6c5dd6c5cc6c5bc6c5ac6c59c6c58c6c57c6c56c6c55c6c5,
        0x4c6c53c6c52c6c51c6c50d6c4fd6c4ee6c4de6c4cf6c4bf6c4b06c4a16c4916c,
        0x4826c4736c4646c4556c4466c4376c4286c41a6c40b6c3fc6c3ed6c3df6c3d06,
        0xc3c26c3b36c3a56c3976c3886c37a6c36c6c35e6c3506c3426c3346c3266c318,
        0x6c30a6c2fd6c2ef6c2e16c2d46c2c66c2b96c2ab6c29e6c2916c2836c2766c26,
        0x96c25c6c24f6c2426c2356c2286c21b6c20e6c2026c1f56c1e86c1dc6c1cf6c1,
        0xc36c1b66c1aa6c19e6c1916c1856c1796c16d6c1616c1556c1496c13d6c1316c,
        0x1256c1196c10e6c1026c0f66c0eb6c0df6c0d46c0c96c0bd6c0b26c0a76c09c6,
        0xc0906c0856c07a6c06f6c0646c05a6c04f6c0446c0396c02f6c0246c0196c00f,
        0x6c0046bffa6bff06bfe56bfdb6bfd16bfc76bfbd6bfb26bfa86bf9f6bf956bf8,
        0xb6bf816bf776bf6e6bf646bf5a6bf516bf476bf3e6bf356bf2b6bf226bf196bf,
        0x106bf066befd6bef46beeb6bee26beda6bed16bec86bebf6beb76beae6bea56b,
        0xe9d6be946be8c6be846be7b6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2b6be246be1c6be146be0d6be056bdfe6bdf66bdef6bde86bde06bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda16bd9b6bd946bd8d6bd876bd8,
        0x06bd7a6bd736bd6d6bd676bd616bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2b6bd256bd1f6bd1a6bd146bd0f6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xce96bce46bcdf6bcda6bcd56bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca76bca36bc9f6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 206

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
        checkHeight grid (reachTick 143 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 206 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 206 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 206 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 206 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 206 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 206 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P206
