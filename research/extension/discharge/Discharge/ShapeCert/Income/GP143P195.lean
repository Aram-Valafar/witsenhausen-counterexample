import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bf978be278bbd78b8a78b4878afa78a9d78a34789bf7893d788b07881,
        0x978778786ce7861a7855f7849c783d2783027822c781527807377f9077ea877d,
        0xbe77cd277be377af2779ff7790b77816777217762b775357743f773497725377,
        0x15e7706a76f7776e8476d9276ca276bb376ac5769d9768ee768047671d766367,
        0x65517646e7638d762ad761cf760f37601875f3f75e6875d9375cbf75bed75b1d,
        0x75a4e75981758b6757ed757257565f7559b754d875417753577529a751dd7512,
        0x37506974fb274efc74e4774d9474ce274c3274b8374ad674a2a7497f748d6748,
        0x2e74788746e37463f7459c744fb7445b743bc7431f74282741e77414d740b474,
        0x01c73f8673ef073e5c73dc973d3773ca673c1673b8773af973a6c739e0739557,
        0x38cb73842737ba73733736ad73627735a3735207349d7341b7339a7331a7329b,
        0x7321d731a073123730a77302c72fb272f3872ec072e4872dd072d5a72ce472c6,
        0xf72bfb72b8772b1572aa272a31729c072950728e172872728047279672729726,
        0xbd72652725e77257c72512724a972441723d9723717230a722a47223e721d972,
        0x17572111720ad7204a71fe871f8671f2571ec471e6371e0371da471d4571ce77,
        0x1c8971c2c71bcf71b7271b1671abb71a6071a05719ab71951718f87189f71847,
        0x717ef7179771740716ea716937163d715e8715937153e714ea7149671443713f,
        0x07139d7134b712f9712a77125671206711b57116571115710c6710777102870f,
        0xda70f8c70f3f70ef270ea570e5870e0c70dc070d7470d2970cde70c9470c4970,
        0xbff70bb670b6c70b2370adb70a9270a4a70a02709bb709747092d708e6708a07,
        0x085a70814707ce707897074470700706bb7067770633705f0705ad7056a70527,
        0x704e4704a2704607041e703dd7039c7035b7031a702da70299702597021a701d,
        0xa7019b7015c7011d700df700a070062700246ffe76ffa96ff6c6ff2f6fef36fe,
        0xb66fe7a6fe3e6fe026fdc76fd8b6fd506fd156fcda6fca06fc656fc2b6fbf16f,
        0xbb86fb7e6fb456fb0c6fad36fa9a6fa626fa2a6f9f16f9ba6f9826f94a6f9136,
        0xf8dc6f8a56f86e6f8386f8016f7cb6f7956f75f6f72a6f6f46f6bf6f68a6f655,
        0x6f6206f5ec6f5b76f5836f54f6f51b6f4e86f4b46f4816f44d6f41a6f3e86f3b,
        0x56f3826f3506f31e6f2ec6f2ba6f2886f2576f2256f1f46f1c36f1926f1626f1,
        0x316f1016f0d06f0a06f0706f0406f0116efe16efb26ef836ef546ef256eef66e,
        0xec76ee996ee6a6ee3c6ee0e6ede06edb36ed856ed576ed2a6ecfd6ecd06eca36,
        0xec766ec4a6ec1d6ebf16ebc46eb986eb6c6eb416eb156eae96eabe6ea936ea67,
        0x6ea3c6ea116e9e76e9bc6e9916e9676e93d6e9136e8e96e8bf6e8956e86b6e84,
        0x26e8186e7ef6e7c66e79d6e7746e74b6e7226e6fa6e6d16e6a96e6816e6596e6,
        0x316e6096e5e16e5ba6e5926e56b6e5446e51c6e4f56e4ce6e4a86e4816e45a6e,
        0x4346e40d6e3e76e3c16e39b6e3756e34f6e3296e3046e2de6e2b96e2946e26e6,
        0xe2496e2246e2006e1db6e1b66e1926e16d6e1496e1246e1006e0dc6e0b86e095,
        0x6e0716e04d6e02a6e0066dfe36dfc06df9c6df796df566df346df116deee6dec,
        0xc6dea96de876de656de426de206ddfe6dddc6ddbb6dd996dd776dd566dd346dd,
        0x136dcf26dcd16dcb06dc8f6dc6e6dc4d6dc2c6dc0c6dbeb6dbcb6dbab6db8a6d,
        0xb6a6db4a6db2a6db0a6daea6dacb6daab6da8c6da6c6da4d6da2d6da0e6d9ef6,
        0xd9d06d9b16d9926d9746d9556d9366d9186d8f96d8db6d8bd6d89f6d8816d862,
        0x6d8456d8276d8096d7eb6d7ce6d7b06d7936d7756d7586d73b6d71e6d7016d6e,
        0x46d6c76d6aa6d68d6d6716d6546d6386d61b6d5ff6d5e26d5c66d5aa6d58e6d5,
        0x726d5566d53b6d51f6d5036d4e86d4cc6d4b16d4956d47a6d45f6d4446d4296d,
        0x40e6d3f36d3d86d3bd6d3a36d3886d36d6d3536d3386d31e6d3046d2ea6d2d06,
        0xd2b66d29c6d2826d2686d24e6d2356d21b6d2016d1e86d1cf6d1b56d19c6d183,
        0x6d16a6d1516d1386d11f6d1066d0ed6d0d46d0bc6d0a36d08b6d0726d05a6d04,
        0x26d0296d0116cff96cfe16cfc96cfb16cf9a6cf826cf6a6cf526cf3b6cf236cf,
        0x0c6cef56cedd6cec66ceaf6ce986ce816ce6a6ce536ce3c6ce256ce0f6cdf86c,
        0xde16cdcb6cdb46cd9e6cd886cd716cd5b6cd456cd2f6cd196cd036cced6ccd76,
        0xccc26ccac6cc966cc816cc6b6cc566cc406cc2b6cc166cc016cbeb6cbd66cbc1,
        0x6cbac6cb986cb836cb6e6cb596cb456cb306cb1b6cb076caf36cade6caca6cab,
        0x66caa26ca8d6ca796ca656ca516ca3e6ca2a6ca166ca026c9ef6c9db6c9c86c9,
        0xb46c9a16c98d6c97a6c9676c9546c9416c92e6c91b6c9086c8f56c8e26c8cf6c,
        0x8bc6c8aa6c8976c8856c8726c8606c84d6c83b6c8296c8176c8056c7f36c7e16,
        0xc7cf6c7bd6c7ab6c7996c7876c7766c7646c7526c7416c72f6c71e6c70d6c6fb,
        0x6c6ea6c6d96c6c86c6b76c6a66c6956c6846c6736c6626c6526c6416c6306c62,
        0x06c60f6c5ff6c5ee6c5de6c5ce6c5be6c5ad6c59d6c58d6c57d6c56d6c55d6c5,
        0x4d6c53e6c52e6c51e6c50e6c4ff6c4ef6c4e06c4d06c4c16c4b26c4a26c4936c,
        0x4846c4756c4666c4576c4486c4396c42a6c41c6c40d6c3fe6c3ef6c3e16c3d26,
        0xc3c46c3b66c3a76c3996c38b6c37c6c36e6c3606c3526c3446c3366c3286c31a,
        0x6c30d6c2ff6c2f16c2e46c2d66c2c96c2bb6c2ae6c2a06c2936c2866c2796c26,
        0xb6c25e6c2516c2446c2376c22a6c21e6c2116c2046c1f76c1eb6c1de6c1d26c1,
        0xc56c1b96c1ac6c1a06c1946c1886c17b6c16f6c1636c1576c14b6c13f6c1346c,
        0x1286c11c6c1106c1056c0f96c0ee6c0e26c0d76c0cb6c0c06c0b56c0a96c09e6,
        0xc0936c0886c07d6c0726c0676c05c6c0516c0476c03c6c0316c0276c01c6c011,
        0x6c0076bffd6bff26bfe86bfde6bfd36bfc96bfbf6bfb56bfab6bfa16bf976bf8,
        0xd6bf846bf7a6bf706bf676bf5d6bf536bf4a6bf416bf376bf2e6bf256bf1b6bf,
        0x126bf096bf006bef76beee6bee56bedc6bed36becb6bec26beb96beb16bea86b,
        0xea06be976be8f6be866be7e6be766be6e6be656be5d6be556be4d6be456be3d6,
        0xbe366be2e6be266be1e6be176be0f6be086be006bdf96bdf16bdea6bde36bddc,
        0x6bdd46bdcd6bdc66bdbf6bdb86bdb16bdab6bda46bd9d6bd966bd906bd896bd8,
        0x36bd7c6bd766bd6f6bd696bd636bd5d6bd566bd506bd4a6bd446bd3e6bd386bd,
        0x336bd2d6bd276bd216bd1c6bd166bd116bd0b6bd066bd006bcfb6bcf66bcf16b,
        0xceb6bce66bce16bcdc6bcd76bcd36bcce6bcc96bcc46bcc06bcbb6bcb66bcb26,
        0xbcad6bca96bca56bca06bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7c,
        0x6bc796bc756bc716bc6e6bc6a6bc676bc636bc606bc5d6bc596bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfc78bed78bd078ba478b6978b2178acb78a68789f97897e788f678864787c,
        0x87872378673785bc784fc784367836a78297781be780e27800177f1b77e3377d,
        0x4777c5a77b6977a7877984778907779b776a5775af774b9773c3772cd771d877,
        0x0e376ff076efc76e0a76d1a76c2a76b3b76a4e769637687876790766a9765c37,
        0x64df763fd7631c7623d761607608575fab75ed375dfd75d2875c5575b8475ab5,
        0x759e77591b7585175788756c1755fc7553975477753b7752f87523b7517f750c,
        0x57500d74f5674ea174ded74d3b74c8a74bda74b2c74a80749d47492a74882747,
        0xdb7473574690745ed7454b744ab7440b7436d742d0742347419a741007406873,
        0xfd173f3b73ea673e1273d8073cee73c5d73bce73b3f73ab273a267399a739107,
        0x3886737fe73776736ef7366a735e573561734de7345c733db7335a732db7325c,
        0x731de73161730e57306972fef72f7572efc72e8372e0c72d9572d1f72caa72c3,
        0x572bc172b4e72adb72a6a729f87298872918728a97283b727cd72760726f3726,
        0x877261c725b172547724de724757240d723a57233e722d7722717220c721a772,
        0x143720df7207c7201971fb771f5571ef471e9371e3371dd471d7571d1671cb87,
        0x1c5a71bfd71ba071b4471ae871a8d71a32719d87197e71924718cb718737181b,
        0x717c37176c71715716be7166871613715bd7156971514714c07146c71419713c,
        0x67137471322712d07127f7122e711dd7118d7113d710ee7109f710507100170f,
        0xb370f6570f1870ecb70e7e70e3270de670d9a70d4f70d0470cb970c6e70c2470,
        0xbdb70b9170b4870aff70ab670a6e70a26709df709977095070909708c37087d7,
        0x0837707f1707ac7076770722706dd706997065570612705ce7058b7054870505,
        0x704c3704817043f703fe703bc7037b7033a702fa702b97027970239701fa701b,
        0xa7017b7013c700fe700bf7008170043700066ffc86ff8b6ff4e6ff116fed46fe,
        0x986fe5c6fe206fde46fda96fd6e6fd326fcf86fcbd6fc836fc486fc0e6fbd56f,
        0xb9b6fb626fb286faef6fab76fa7e6fa466fa0d6f9d56f99e6f9666f92f6f8f76,
        0xf8c06f88a6f8536f81c6f7e66f7b06f77a6f7446f70f6f6da6f6a46f66f6f63b,
        0x6f6066f5d16f59d6f5696f5356f5016f4ce6f49a6f4676f4346f4016f3ce6f39,
        0xc6f3696f3376f3056f2d36f2a16f2706f23e6f20d6f1dc6f1ab6f17a6f1496f1,
        0x196f0e86f0b86f0886f0586f0286eff96efc96ef9a6ef6b6ef3c6ef0d6eedf6e,
        0xeb06ee826ee536ee256edf76edc96ed9c6ed6e6ed416ed136ece66ecb96ec8d6,
        0xec606ec336ec076ebdb6ebae6eb826eb566eb2b6eaff6ead36eaa86ea7d6ea52,
        0x6ea276e9fc6e9d16e9a76e97c6e9526e9286e8fe6e8d46e8aa6e8806e8566e82,
        0xd6e8046e7da6e7b16e7886e75f6e7376e70e6e6e66e6bd6e6956e66d6e6456e6,
        0x1d6e5f56e5cd6e5a66e57e6e5576e5306e5096e4e26e4bb6e4946e46e6e4476e,
        0x4216e3fa6e3d46e3ae6e3886e3626e33c6e3176e2f16e2cc6e2a66e2816e25c6,
        0xe2376e2126e1ed6e1c86e1a46e17f6e15b6e1376e1126e0ee6e0ca6e0a66e083,
        0x6e05f6e03b6e0186dff46dfd16dfae6df8b6df686df456df226df006dedd6deb,
        0xa6de986de766de536de316de0f6dded6ddcc6ddaa6dd886dd676dd456dd246dd,
        0x026dce16dcc06dc9f6dc7e6dc5d6dc3d6dc1c6dbfc6dbdb6dbbb6db9a6db7a6d,
        0xb5a6db3a6db1a6dafa6dadb6dabb6da9b6da7c6da5c6da3d6da1e6d9ff6d9e06,
        0xd9c16d9a26d9836d9646d9466d9276d9096d8ea6d8cc6d8ae6d8906d8716d854,
        0x6d8366d8186d7fa6d7dc6d7bf6d7a16d7846d7676d7496d72c6d70f6d6f26d6d,
        0x56d6b86d69c6d67f6d6626d6466d6296d60d6d5f16d5d46d5b86d59c6d5806d5,
        0x646d5486d52d6d5116d4f56d4da6d4be6d4a36d4886d46c6d4516d4366d41b6d,
        0x4006d3e56d3cb6d3b06d3956d37b6d3606d3466d32b6d3116d2f76d2dd6d2c36,
        0xd2a96d28f6d2756d25b6d2416d2286d20e6d1f56d1db6d1c26d1a96d18f6d176,
        0x6d15d6d1446d12b6d1126d0fa6d0e16d0c86d0b06d0976d07f6d0666d04e6d03,
        0x66d01d6d0056cfed6cfd56cfbd6cfa56cf8e6cf766cf5e6cf476cf2f6cf186cf,
        0x006cee96ced26ceba6cea36ce8c6ce756ce5e6ce476ce316ce1a6ce036cded6c,
        0xdd66cdc06cda96cd936cd7d6cd666cd506cd3a6cd246cd0e6ccf86cce26cccc6,
        0xccb76cca16cc8b6cc766cc606cc4b6cc366cc206cc0b6cbf66cbe16cbcc6cbb7,
        0x6cba26cb8d6cb786cb646cb4f6cb3a6cb266cb116cafd6cae86cad46cac06caa,
        0xc6ca976ca836ca6f6ca5b6ca486ca346ca206ca0c6c9f86c9e56c9d16c9be6c9,
        0xaa6c9976c9846c9706c95d6c94a6c9376c9246c9116c8fe6c8eb6c8d96c8c66c,
        0x8b36c8a16c88e6c87b6c8696c8576c8446c8326c8206c80e6c7fc6c7ea6c7d86,
        0xc7c66c7b46c7a26c7906c77e6c76d6c75b6c74a6c7386c7276c7156c7046c6f3,
        0x6c6e26c6d06c6bf6c6ae6c69d6c68c6c67c6c66b6c65a6c6496c6396c6286c61,
        0x86c6076c5f76c5e66c5d66c5c66c5b56c5a56c5956c5856c5756c5656c5556c5,
        0x456c5366c5266c5166c5076c4f76c4e86c4d86c4c96c4b96c4aa6c49b6c48c6c,
        0x47d6c46d6c45e6c4506c4416c4326c4236c4146c4056c3f76c3e86c3da6c3cb6,
        0xc3bd6c3ae6c3a06c3926c3846c3756c3676c3596c34b6c33d6c32f6c3216c314,
        0x6c3066c2f86c2ea6c2dd6c2cf6c2c26c2b46c2a76c29a6c28c6c27f6c2726c26,
        0x56c2586c24b6c23e6c2316c2246c2176c20a6c1fe6c1f16c1e56c1d86c1cb6c1,
        0xbf6c1b36c1a66c19a6c18e6c1826c1756c1696c15d6c1516c1456c13a6c12e6c,
        0x1226c1166c10b6c0ff6c0f36c0e86c0dc6c0d16c0c66c0ba6c0af6c0a46c0996,
        0xc08e6c0826c0776c06d6c0626c0576c04c6c0416c0376c02c6c0216c0176c00c,
        0x6c0026bff76bfed6bfe36bfd96bfce6bfc46bfba6bfb06bfa66bf9c6bf926bf8,
        0x96bf7f6bf756bf6b6bf626bf586bf4f6bf456bf3c6bf336bf296bf206bf176bf,
        0x0e6bf046befb6bef26bee96bee16bed86becf6bec66bebe6beb56beac6bea46b,
        0xe9b6be936be8a6be826be7a6be726be696be616be596be516be496be416be3a6,
        0xbe326be2a6be226be1b6be136be0b6be046bdfd6bdf56bdee6bde66bddf6bdd8,
        0x6bdd16bdca6bdc36bdbc6bdb56bdae6bda76bda06bd9a6bd936bd8c6bd866bd7,
        0xf6bd796bd736bd6c6bd666bd606bd5a6bd536bd4d6bd476bd416bd3b6bd366bd,
        0x306bd2a6bd246bd1f6bd196bd136bd0e6bd086bd036bcfe6bcf86bcf36bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccb6bcc76bcc26bcbd6bcb96bcb46bcb06,
        0xbcab6bca76bca36bc9e6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7a,
        0x6bc776bc736bc706bc6c6bc686bc656bc626bc5e6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 195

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
        checkHeight grid (reachTick 143 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 195 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 195 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 195 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 195 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 195 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 195 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P195
