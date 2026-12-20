import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P204

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007afe97afa57af357ae9a7add87acf47abeb7aac77a9877a8307a6c57a54,
        0xb7a3c37a2307a09379ef279d4b79ba3799f97984e796a5794ff7935b791b9790,
        0x1b78e8378cee78b5e789d27884c786cc78551783db7826b780ff77f9977e3977,
        0xcdd77b8877a36778ea777a27766177523773ea772b5771857705976f3276e0f7,
        0x6cef76bd476abd769aa7689a7678e76685765807647f76381762867618e76099,
        0x75fa775eb975dcd75ce475bfe75b1a75a397595b75880757a6756d0755fb7552,
        0x97545a7538c752c1751f8751317506c74faa74ee974e2a74d6d74cb274bf974b,
        0x4174a8c749d87492674875747c6747197466e745c37451b74474743cf7432b74,
        0x288741e774147740a97400b73f7073ed573e3c73da473d0e73c7873be473b517,
        0x3abf73a2e7399f7391073883737f67376b736e173658735d073548734c27343d,
        0x733b973336732b373232731b173132730b37303572fb872f3c72ec172e4672dc,
        0xd72d5472cdc72c6572bee72b7872b0472a8f72a1c729a972937728c672855727,
        0xe672776727087269a7262d725c072555724e97247f72415723ac72343722db72,
        0x2737220c721a672140720db720777201371faf71f4c71eea71e8871e2771dc67,
        0x1d6671d0671ca771c4871bea71b8c71b2f71ad271a7671a1a719bf719647190a,
        0x718b071856717fe717a57174d716f57169e71647715f17159b71545714f07149,
        0xc71447713f4713a07134d712fa712a87125671205711b37116371112710c2710,
        0x737102370fd470f8670f3870eea70e9c70e4f70e0270db670d6a70d1e70cd370,
        0xc8770c3d70bf270ba870b5e70b1570acb70a8370a3a709f2709aa709627091b7,
        0x08d47088d7084670800707ba707757072f706ea706a6706617061d705d970595,
        0x705527050f704cc7048a7044770405703c4703827034170300702bf7027e7023,
        0xe701fe701be7017f7014070101700c27008370045700076ffc96ff8c6ff4e6ff,
        0x116fed46fe976fe5b6fe1f6fde36fda76fd6b6fd306fcf56fcba6fc7f6fc456f,
        0xc0a6fbd06fb976fb5d6fb236faea6fab16fa786fa406fa076f9cf6f9976f95f6,
        0xf9276f8f06f8b96f8826f84b6f8146f7de6f7a76f7716f73b6f7056f6d06f69b,
        0x6f6656f6306f5fb6f5c76f5926f55e6f52a6f4f66f4c26f48f6f45b6f4286f3f,
        0x56f3c26f38f6f35c6f32a6f2f86f2c66f2946f2626f2306f1ff6f1ce6f19d6f1,
        0x6c6f13b6f10a6f0da6f0a96f0796f0496f0196efea6efba6ef8b6ef5b6ef2c6e,
        0xefd6eece6eea06ee716ee436ee156ede76edb96ed8b6ed5d6ed306ed026ecd56,
        0xeca86ec7b6ec4e6ec216ebf56ebc96eb9c6eb706eb446eb186eaed6eac16ea96,
        0x6ea6a6ea3f6ea146e9e96e9be6e9946e9696e93f6e9146e8ea6e8c06e8966e86,
        0xc6e8436e8196e7f06e7c76e79d6e7746e74b6e7236e6fa6e6d16e6a96e6816e6,
        0x586e6306e6086e5e16e5b96e5916e56a6e5426e51b6e4f46e4cd6e4a66e47f6e,
        0x4586e4326e40b6e3e56e3bf6e3996e3736e34d6e3276e3016e2db6e2b66e2916,
        0xe26b6e2466e2216e1fc6e1d76e1b36e18e6e1696e1456e1216e0fc6e0d86e0b4,
        0x6e0906e06c6e0496e0256e0026dfde6dfbb6df986df756df526df2f6df0c6dee,
        0x96dec66dea46de826de5f6de3d6de1b6ddf96ddd76ddb56dd936dd716dd506dd,
        0x2e6dd0d6dcec6dccb6dca96dc886dc676dc476dc266dc056dbe56dbc46dba46d,
        0xb846db636db436db236db036dae36dac46daa46da846da656da456da266da076,
        0xd9e86d9c96d9aa6d98b6d96c6d94d6d92f6d9106d8f26d8d36d8b56d8976d879,
        0x6d85a6d83c6d81f6d8016d7e36d7c56d7a86d78a6d76d6d7506d7326d7156d6f,
        0x86d6db6d6be6d6a16d6856d6686d64b6d62f6d6126d5f66d5da6d5bd6d5a16d5,
        0x856d5696d54d6d5316d5166d4fa6d4de6d4c36d4a76d48c6d4716d4566d43a6d,
        0x41f6d4046d3e96d3cf6d3b46d3996d37e6d3646d3496d32f6d3156d2fa6d2e06,
        0xd2c66d2ac6d2926d2786d25e6d2446d22b6d2116d1f86d1de6d1c56d1ab6d192,
        0x6d1796d1606d1476d12e6d1156d0fc6d0e36d0ca6d0b26d0996d0816d0686d05,
        0x06d0376d01f6d0076cfef6cfd76cfbf6cfa76cf8f6cf776cf606cf486cf316cf,
        0x196cf026ceea6ced36cebc6cea56ce8d6ce766ce5f6ce496ce326ce1b6ce046c,
        0xded6cdd76cdc06cdaa6cd946cd7d6cd676cd516cd3b6cd246cd0e6ccf96cce36,
        0xcccd6ccb76cca16cc8c6cc766cc616cc4b6cc366cc206cc0b6cbf66cbe16cbcc,
        0x6cbb76cba26cb8d6cb786cb636cb4f6cb3a6cb256cb116cafc6cae86cad46cab,
        0xf6caab6ca976ca836ca6f6ca5b6ca476ca336ca1f6ca0b6c9f86c9e46c9d06c9,
        0xbd6c9aa6c9966c9836c96f6c95c6c9496c9366c9236c9106c8fd6c8ea6c8d76c,
        0x8c56c8b26c89f6c88d6c87a6c8686c8556c8436c8316c81e6c80c6c7fa6c7e86,
        0xc7d66c7c46c7b26c7a06c78f6c77d6c76b6c75a6c7486c7366c7256c7146c702,
        0x6c6f16c6e06c6cf6c6be6c6ac6c69b6c68b6c67a6c6696c6586c6476c6376c62,
        0x66c6156c6056c5f56c5e46c5d46c5c36c5b36c5a36c5936c5836c5736c5636c5,
        0x536c5436c5336c5246c5146c5046c4f56c4e56c4d66c4c66c4b76c4a86c4986c,
        0x4896c47a6c46b6c45c6c44d6c43e6c42f6c4206c4126c4036c3f46c3e66c3d76,
        0xc3c96c3ba6c3ac6c39d6c38f6c3816c3736c3656c3566c3486c33b6c32d6c31f,
        0x6c3116c3036c2f56c2e86c2da6c2cd6c2bf6c2b26c2a46c2976c28a6c27c6c26,
        0xf6c2626c2556c2486c23b6c22e6c2216c2146c2086c1fb6c1ee6c1e26c1d56c1,
        0xc96c1bc6c1b06c1a36c1976c18b6c17f6c1736c1666c15a6c14e6c1426c1376c,
        0x12b6c11f6c1136c1086c0fc6c0f06c0e56c0d96c0ce6c0c36c0b76c0ac6c0a16,
        0xc0966c08b6c0806c0756c06a6c05f6c0546c0496c03e6c0346c0296c01e6c014,
        0x6c0096bfff6bff56bfea6bfe06bfd66bfcb6bfc16bfb76bfad6bfa36bf996bf9,
        0x06bf866bf7c6bf726bf696bf5f6bf556bf4c6bf426bf396bf306bf266bf1d6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becc6bec36bebb6beb26beaa6b,
        0xea16be996be906be886be7f6be776be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be276be206be186be106be096be016bdfa6bdf36bdeb6bde46bddd,
        0x6bdd66bdce6bdc76bdc06bdb96bdb26bdac6bda56bd9e6bd976bd916bd8a6bd8,
        0x46bd7d6bd776bd706bd6a6bd646bd5d6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2d6bd286bd226bd1c6bd176bd116bd0c6bd066bd016bcfc6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc726bc6e6bc6a6bc676bc646bc606bc5d6bc5a6bc576bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7aff57afc77af6d7aee77ae397ad657ac6f7ab587aa257a8da7a7797a6067a48,
        0x57a2f77a15f79fc079e1c79c7479acb7992179777795cf7942a79287790e778f,
        0x4c78db678c2378a967890d7878a7860c7849478321781b37804a77ee777d8977,
        0xc3177add7798e7784577700775c0774857734e7721c770ee76fc476e9f76d7e7,
        0x6c6176b4876a3276921768137670976602764ff763ff7630276209761137601f,
        0x75f2f75e4275d5875c7075b8b75aa9759ca758ed758127573a7566575592754c,
        0x1753f2753267525c75194750ce7500a74f4974e8974dcb74d0f74c5574b9c74a,
        0xe674a317497e748cd7481d7476f746c3746187456f744c7744217437c742d974,
        0x23774196740f77405a73fbd73f2273e8873df073d5973cc373c2e73b9a73b087,
        0x3a76739e673957738c97383c737b0737267369c736137358c735057347f733fb,
        0x73377732f473272731f173171730f27307472ff672f7a72efe72e8372e0972d9,
        0x072d1872ca072c2972bb372b3e72ac972a55729e272970728fe7288e7281d727,
        0xae7273f726d172663725f67258a7251f724b47244a723e0723777230f722a772,
        0x240721d9721737210e720a97204471fe171f7d71f1b71eb971e5771df671d967,
        0x1d3671cd671c7771c1971bbb71b5d71b0171aa471a48719ed7199171937718dd,
        0x718837182a717d17177971721716ca716737161c715c6715707151b714c67147,
        0x17141d713ca7137671324712d17127f7122d711dc7118b7113a710ea7109a710,
        0x4b70ffc70fad70f5f70f1170ec370e7670e2970ddc70d9070d4470cf870cad70,
        0xc6270c1770bcd70b8370b3970af070aa770a5e70a16709ce709867093e708f77,
        0x08b07086a70823707dd70797707527070d706c8706837063f705fb705b770574,
        0x70530704ee704ab7046870426703e4703a37036170320702df7029f7025e7021,
        0xe701de7019f7015f70120700e1700a370064700266ffe86ffaa6ff6d6ff306fe,
        0xf36feb66fe796fe3d6fe016fdc56fd896fd4e6fd126fcd76fc9d6fc626fc286f,
        0xbed6fbb36fb7a6fb406fb076face6fa956fa5c6fa236f9eb6f9b36f97b6f9436,
        0xf90c6f8d46f89d6f8666f82f6f7f96f7c26f78c6f7566f7206f6eb6f6b56f680,
        0x6f64b6f6166f5e16f5ad6f5786f5446f5106f4dc6f4a86f4756f4416f40e6f3d,
        0xb6f3a86f3766f3436f3116f2df6f2ad6f27b6f2496f2186f1e66f1b56f1846f1,
        0x536f1226f0f26f0c16f0916f0616f0316f0016efd26efa26ef736ef446ef156e,
        0xee66eeb76ee886ee5a6ee2c6edfe6edd06eda26ed746ed466ed196ecec6ecbe6,
        0xec916ec656ec386ec0b6ebdf6ebb26eb866eb5a6eb2e6eb026ead76eaab6ea80,
        0x6ea556ea2a6e9ff6e9d46e9a96e97e6e9546e9296e8ff6e8d56e8ab6e8816e85,
        0x86e82e6e8056e7db6e7b26e7896e7606e7376e70e6e6e66e6bd6e6956e66d6e6,
        0x446e61c6e5f46e5cd6e5a56e57d6e5566e52f6e5076e4e06e4b96e4936e46c6e,
        0x4456e41f6e3f86e3d26e3ac6e3866e3606e33a6e3146e2ee6e2c96e2a36e27e6,
        0xe2596e2346e20f6e1ea6e1c56e1a06e17c6e1576e1336e10e6e0ea6e0c66e0a2,
        0x6e07e6e05b6e0376e0136dff06dfcd6dfa96df866df636df406df1d6defa6ded,
        0x86deb56de936de706de4e6de2c6de0a6dde86ddc66dda46dd826dd616dd3f6dd,
        0x1e6dcfc6dcdb6dcba6dc996dc786dc576dc366dc166dbf56dbd46dbb46db946d,
        0xb736db536db336db136daf36dad46dab46da946da756da556da366da176d9f76,
        0xd9d86d9b96d99a6d97b6d95d6d93e6d91f6d9016d8e26d8c46d8a66d8886d869,
        0x6d84b6d82e6d8106d7f26d7d46d7b76d7996d77c6d75e6d7416d7246d7076d6e,
        0xa6d6cd6d6b06d6936d6766d65a6d63d6d6216d6046d5e86d5cc6d5af6d5936d5,
        0x776d55b6d53f6d5246d5086d4ec6d4d16d4b56d49a6d47e6d4636d4486d42d6d,
        0x4126d3f76d3dc6d3c16d3a66d38c6d3716d3576d33c6d3226d3076d2ed6d2d36,
        0xd2b96d29f6d2856d26b6d2516d2386d21e6d2046d1eb6d1d16d1b86d19f6d185,
        0x6d16c6d1536d13a6d1216d1086d0ef6d0d76d0be6d0a56d08d6d0746d05c6d04,
        0x46d02b6d0136cffb6cfe36cfcb6cfb36cf9b6cf836cf6c6cf546cf3c6cf256cf,
        0x0d6cef66cedf6cec76ceb06ce996ce826ce6b6ce546ce3d6ce266ce106cdf96c,
        0xde26cdcc6cdb56cd9f6cd886cd726cd5c6cd466cd306cd196cd036ccee6ccd86,
        0xccc26ccac6cc976cc816cc6b6cc566cc406cc2b6cc166cc016cbeb6cbd66cbc1,
        0x6cbac6cb976cb826cb6e6cb596cb446cb306cb1b6cb076caf26cade6cac96cab,
        0x56caa16ca8d6ca796ca656ca516ca3d6ca296ca156ca026c9ee6c9da6c9c76c9,
        0xb36c9a06c98c6c9796c9666c9536c9406c92c6c9196c9066c8f46c8e16c8ce6c,
        0x8bb6c8a96c8966c8836c8716c85e6c84c6c83a6c8276c8156c8036c7f16c7df6,
        0xc7cd6c7bb6c7a96c7976c7866c7746c7626c7516c73f6c72e6c71c6c70b6c6fa,
        0x6c6e86c6d76c6c66c6b56c6a46c6936c6826c6716c6606c6506c63f6c62e6c61,
        0xe6c60d6c5fd6c5ec6c5dc6c5cc6c5bb6c5ab6c59b6c58b6c57b6c56b6c55b6c5,
        0x4b6c53b6c52c6c51c6c50c6c4fd6c4ed6c4de6c4ce6c4bf6c4af6c4a06c4916c,
        0x4826c4736c4646c4556c4466c4376c4286c4196c40a6c3fc6c3ed6c3de6c3d06,
        0xc3c16c3b36c3a56c3966c3886c37a6c36c6c35e6c34f6c3416c3346c3266c318,
        0x6c30a6c2fc6c2ef6c2e16c2d36c2c66c2b86c2ab6c29e6c2906c2836c2766c26,
        0x96c25c6c24f6c2426c2356c2286c21b6c20e6c2016c1f56c1e86c1db6c1cf6c1,
        0xc26c1b66c1aa6c19d6c1916c1856c1796c16c6c1606c1546c1486c13d6c1316c,
        0x1256c1196c10d6c1026c0f66c0eb6c0df6c0d46c0c86c0bd6c0b26c0a66c09b6,
        0xc0906c0856c07a6c06f6c0646c0596c04e6c0446c0396c02e6c0246c0196c00f,
        0x6c0046bffa6bfef6bfe56bfdb6bfd16bfc66bfbc6bfb26bfa86bf9e6bf946bf8,
        0xb6bf816bf776bf6d6bf646bf5a6bf516bf476bf3e6bf346bf2b6bf226bf186bf,
        0x0f6bf066befd6bef46beeb6bee26bed96bed16bec86bebf6beb66beae6bea56b,
        0xe9d6be946be8c6be846be7b6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2b6be236be1c6be146be0d6be056bdfe6bdf66bdef6bde86bde06bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda16bd9b6bd946bd8d6bd876bd8,
        0x06bd7a6bd736bd6d6bd676bd606bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2b6bd256bd1f6bd1a6bd146bd0e6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xce96bce46bcdf6bcda6bcd56bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca76bca36bc9f6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 204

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
        checkHeight grid (reachTick 143 204) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 204 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 204 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 204 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 204 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 204 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 204 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 204 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 204 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 204 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 204 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 204 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 204 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 204 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P204
