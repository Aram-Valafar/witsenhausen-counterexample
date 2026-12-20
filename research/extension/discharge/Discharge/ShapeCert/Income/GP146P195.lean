import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P195

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078bfa78bea78bce78ba878b7678b3b78af578aa678a4d789ea7897e7890,
        0xa7888e7880a7877e786eb78652785b37850e78463783b478301782497818c780,
        0xcd7800b77f4577e7d77db377ce777c1977b4a77a79779a8778d5778027772e77,
        0x65a77586774b2773de7730a77237771647709176fbf76eef76e1e76d4f76c807,
        0x6bb276ae576a1a7694f76885767bd766f6766307656b764a8763e57632476264,
        0x761a6760e97602d75f7275eb975e0175d4a75c9475be075b2e75a7c759cc7591,
        0xd7586f757c3757177566d755c57551d75477753d27532e7528c751ea7514a750,
        0xab7500d74f7074ed474e3a74da074d0874c7074bda74b4574ab174a1e7498c74,
        0x8fb7486b747dc7474e746c174635745aa74520744977440e74387743017427b7,
        0x41f674173740f07406e73fec73f6c73eed73e6e73df073d7373cf773c7b73c00,
        0x73b8673b0d73a9573a1d739a673930738bb73846737d27375e736ec7367a7360,
        0x87359873528734b97344a733dc7336f73302732967322a731bf73155730eb730,
        0x827301a72fb272f4b72ee472e7e72e1872db372d4e72ceb72c8772c2472bc272,
        0xb6072aff72a9e72a3d729de7297e72920728c17286372806727a97274d726f17,
        0x26957263a725e0725867252c724d37247a72422723ca723727231b722c57226e,
        0x72219721c37216e7211a720c6720727201e71fcb71f7971f2771ed571e8371e3,
        0x271de271d9171d4171cf271ca271c5371c0571bb771b6971b1b71ace71a8171a,
        0x35719e97199d7195171906718bb7187171827717dd717937174a71701716b871,
        0x67071628715e071599715527150b714c57147e71438713f3713ad71368713237,
        0x12df7129b7125771213711cf7118c7114971107710c4710827104070fff70fbd,
        0x70f7c70f3b70efb70eba70e7a70e3b70dfb70dbc70d7c70d3e70cff70cc170c8,
        0x270c4470c0770bc970b8c70b4f70b1270ad670a9970a5d70a21709e6709aa709,
        0x6f70934708f9708bf708847084a70810707d67079d707637072a706f1706b970,
        0x6807064870610705d8705a07056870531704fa704c37048c704567041f703e97,
        0x03b37037d7034770312702dd702a8702737023e70209701d5701a17016d70139,
        0x70105700d27009e7006b70038700056ffd26ffa06ff6e6ff3b6ff096fed86fea,
        0x66fe746fe436fe126fde16fdb06fd7f6fd4f6fd1e6fcee6fcbe6fc8e6fc5e6fc,
        0x2e6fbff6fbd06fba06fb716fb436fb146fae56fab76fa886fa5a6fa2c6f9fe6f,
        0x9d16f9a36f9766f9486f91b6f8ee6f8c16f8956f8686f83c6f80f6f7e36f7b76,
        0xf78b6f75f6f7346f7086f6dd6f6b16f6866f65b6f6306f6066f5db6f5b16f586,
        0x6f55c6f5326f5086f4de6f4b46f48b6f4616f4386f40f6f3e66f3bd6f3946f36,
        0xb6f3436f31a6f2f26f2c96f2a16f2796f2516f22a6f2026f1da6f1b36f18c6f1,
        0x646f13d6f1166f0ef6f0c96f0a26f07c6f0556f02f6f0096efe36efbd6ef976e,
        0xf716ef4b6ef266ef006eedb6eeb66ee916ee6c6ee476ee226edfd6edd96edb46,
        0xed906ed6c6ed476ed236ecff6ecdc6ecb86ec946ec716ec4d6ec2a6ec066ebe3,
        0x6ebc06eb9d6eb7a6eb586eb356eb126eaf06eace6eaab6ea896ea676ea456ea2,
        0x36ea016e9e06e9be6e99c6e97b6e95a6e9386e9176e8f66e8d56e8b46e8936e8,
        0x736e8526e8326e8116e7f16e7d16e7b06e7906e7706e7516e7316e7116e6f16e,
        0x6d26e6b26e6936e6746e6556e6356e6166e5f76e5d96e5ba6e59b6e57d6e55e6,
        0xe5406e5216e5036e4e56e4c76e4a96e48b6e46d6e44f6e4316e4146e3f66e3d9,
        0x6e3bb6e39e6e3816e3646e3476e32a6e30d6e2f06e2d36e2b76e29a6e27e6e26,
        0x16e2456e2296e20c6e1f06e1d46e1b86e19c6e1816e1656e1496e12e6e1126e0,
        0xf76e0db6e0c06e0a56e08a6e06f6e0546e0396e01e6e0036dfe86dfce6dfb36d,
        0xf996df7e6df646df4a6df306df166defb6dee26dec86deae6de946de7a6de616,
        0xde476de2e6de146ddfb6dde26ddc96ddaf6dd966dd7d6dd646dd4c6dd336dd1a,
        0x6dd026dce96dcd06dcb86dca06dc876dc6f6dc576dc3f6dc276dc0f6dbf76dbd,
        0xf6dbc76dbb06db986db806db696db516db3a6db236db0c6daf46dadd6dac66da,
        0xaf6da986da816da6b6da546da3d6da276da106d9fa6d9e36d9cd6d9b76d9a06d,
        0x98a6d9746d95e6d9486d9326d91c6d9076d8f16d8db6d8c66d8b06d89b6d8856,
        0xd8706d85b6d8456d8306d81b6d8066d7f16d7dc6d7c76d7b36d79e6d7896d775,
        0x6d7606d74b6d7376d7236d70e6d6fa6d6e66d6d26d6be6d6aa6d6966d6826d66,
        0xe6d65a6d6466d6336d61f6d60c6d5f86d5e56d5d16d5be6d5ab6d5976d5846d5,
        0x716d55e6d54b6d5386d5256d5136d5006d4ed6d4db6d4c86d4b56d4a36d4916d,
        0x47e6d46c6d45a6d4486d4356d4236d4116d3ff6d3ee6d3dc6d3ca6d3b86d3a66,
        0xd3956d3836d3726d3606d34f6d33e6d32c6d31b6d30a6d2f96d2e86d2d76d2c6,
        0x6d2b56d2a46d2936d2826d2726d2616d2516d2406d2306d21f6d20f6d1fe6d1e,
        0xe6d1de6d1ce6d1be6d1ae6d19e6d18e6d17e6d16e6d15e6d14f6d13f6d12f6d1,
        0x206d1106d1016d0f16d0e26d0d36d0c46d0b46d0a56d0966d0876d0786d0696d,
        0x05a6d04c6d03d6d02e6d01f6d0116d0026cff46cfe56cfd76cfc96cfba6cfac6,
        0xcf9e6cf906cf826cf746cf666cf586cf4a6cf3c6cf2e6cf216cf136cf056cef8,
        0x6ceea6cedd6cecf6cec26ceb56cea76ce9a6ce8d6ce806ce736ce666ce596ce4,
        0xc6ce3f6ce326ce266ce196ce0c6ce006cdf36cde76cdda6cdce6cdc16cdb56cd,
        0xa96cd9d6cd916cd856cd786cd6d6cd616cd556cd496cd3d6cd316cd266cd1a6c,
        0xd0e6cd036ccf76ccec6cce16ccd56ccca6ccbf6ccb46cca96cc9d6cc926cc886,
        0xcc7d6cc726cc676cc5c6cc516cc476cc3c6cc326cc276cc1d6cc126cc086cbfe,
        0x6cbf36cbe96cbdf6cbd56cbcb6cbc16cbb76cbad6cba36cb996cb8f6cb866cb7,
        0xc6cb726cb696cb5f6cb566cb4c6cb436cb3a6cb316cb276cb1e6cb156cb0c6cb,
        0x036cafa6caf16cae86cae06cad76cace6cac56cabd6cab46caac6caa36ca9b6c,
        0xa936ca8a6ca826ca7a6ca726ca6a6ca626ca5a6ca526ca4a6ca426ca3a6ca326,
        0xca2b6ca236ca1c6ca146ca0d6ca056c9fe6c9f66c9ef6c9e86c9e16c9da6c9d3,
        0x6c9cb6c9c56c9be6c9b76c9b06c9a96c9a26c99c6c9956c98f6c9886c9826c97,
        0xb6c9756c96f6c9686c9626c95c6c9566c9506c94a6c9446c93e6c9386c9326c9,
        0x2d6c9276c9216c91c6c9166c9116c90b6c9066c9016c8fb6c8f66c8f16c8ec6c,
        0x8e76c8e26c8dd6c8d86c8d36c8ce6c8ca6c8c56c8c06c8bc6c8b76c8b36c8ae6,
        0xc8aa6c8a66c8a26c89d6c8996c8956c8916c88d6c8896c8856c8816c87e6c87a,
        0x6c8766c8736c86f6c86c6c8686c8656c8616c85e6c85b6c8586c8556c8526c84,
        0xf6c84c6c8496c8466c8436c8406c83e6c83b6c8396c8366c8346c8316c82f6c8,
        0x2d6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c8106c80e6c80d6c80c6c80b6c80a6c8096c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78bfd78bf278bdc78bbb78b8f78b5978b1878acd78a7978a1b789b478944788c,
        0xc7884b787c3787347869e7860278560784b87840b7835a782a4781ea7812c780,
        0x6b77fa777ee177e1877d4c77c7f77bb177ae177a107793e7786b77797776c477,
        0x5f07751c7744777373772a0771cd770fa7702876f5676e8676db676ce776c187,
        0x6b4b76a7f769b4768ea768217675976692765cd765097644676384762c476205,
        0x761477608a75fcf75f1575e5c75da575cef75c3a75b8775ad475a2375974758c,
        0x5758187576d756c27561975571754ca7542475380752dc7523a75199750fa750,
        0x5b74fbe74f2274e8774dec74d5474cbc74c2574b8f74afb74a67749d57494374,
        0x8b37482374795747077467b745ef74565744db74452743ca74344742be742387,
        0x41b474131740ae7402d73fac73f2c73ead73e2f73db173d3573cb973c3e73bc3,
        0x73b4a73ad173a59739e27396b738f5738807380c7379873725736b373641735d,
        0x073560734f07348173413733a573338732cc73260731f57318a73120730b7730,
        0x4e72fe672f7e72f1772eb172e4b72de572d8172d1c72cb972c5572bf372b9172,
        0xb2f72ace72a6e72a0d729ae7294f728f07289272835727d87277b7271f726c37,
        0x26687260d725b372559724ff724a67244e723f67239e72347722f07229a72244,
        0x721ee7219972144720f07209c7204871ff571fa271f5071efe71eac71e5b71e0,
        0xa71db971d6971d1971cca71c7b71c2c71bde71b9071b4271af571aa871a5b71a,
        0x0f719c3719777192c718e1718967184c71802717b87176f71726716dd7169471,
        0x64c71604715bd715757152e714e8714a17145b71415713d07138b71346713017,
        0x12bd7127871235711f1711ae7116b71128710e5710a3710617101f70fde70f9d,
        0x70f5c70f1b70edb70e9a70e5a70e1b70ddb70d9c70d5d70d1e70ce070ca170c6,
        0x370c2670be870bab70b6d70b3170af470ab770a7b70a3f70a03709c87098d709,
        0x5170917708dc708a1708677082d707f3707b970780707477070e706d57069c70,
        0x6647062c705f4705bc705847054d70515704de704a7704717043a70404703ce7,
        0x0398703627032d702f7702c27028d7025870224701ef701bb70187701537011f,
        0x700eb700b870085700517001f6ffec6ffb96ff876ff556ff226fef16febf6fe8,
        0xd6fe5c6fe2a6fdf96fdc86fd986fd676fd366fd066fcd66fca66fc766fc466fc,
        0x176fbe76fbb86fb896fb5a6fb2b6fafc6face6faa06fa716fa436fa156f9e86f,
        0x9ba6f98c6f95f6f9326f9056f8d86f8ab6f87e6f8526f8256f7f96f7cd6f7a16,
        0xf7756f7496f71e6f6f26f6c76f69c6f6716f6466f61b6f5f06f5c66f59b6f571,
        0x6f5476f51d6f4f36f4c96f4a06f4766f44d6f4236f3fa6f3d16f3a86f3806f35,
        0x76f32e6f3066f2de6f2b56f28d6f2656f23d6f2166f1ee6f1c76f19f6f1786f1,
        0x516f12a6f1036f0dc6f0b56f08f6f0686f0426f01c6eff66efd06efaa6ef846e,
        0xf5e6ef396ef136eeee6eec86eea36ee7e6ee596ee346ee106edeb6edc66eda26,
        0xed7e6ed596ed356ed116eced6ecca6eca66ec826ec5f6ec3b6ec186ebf56ebd2,
        0x6ebaf6eb8c6eb696eb466eb246eb016eadf6eabc6ea9a6ea786ea566ea346ea1,
        0x26e9f06e9cf6e9ad6e98c6e96a6e9496e9286e9076e8e66e8c56e8a46e8836e8,
        0x626e8426e8216e8016e7e16e7c16e7a06e7806e7606e7416e7216e7016e6e26e,
        0x6c26e6a36e6836e6646e6456e6266e6076e5e86e5c96e5aa6e58c6e56d6e54f6,
        0xe5306e5126e4f46e4d66e4b86e49a6e47c6e45e6e4406e4236e4056e3e76e3ca,
        0x6e3ad6e38f6e3726e3556e3386e31b6e2fe6e2e26e2c56e2a86e28c6e26f6e25,
        0x36e2376e21a6e1fe6e1e26e1c66e1aa6e18e6e1736e1576e13b6e1206e1046e0,
        0xe96e0ce6e0b26e0976e07c6e0616e0466e02b6e0106dff66dfdb6dfc16dfa66d,
        0xf8c6df716df576df3d6df236df096deef6ded56debb6dea16de876de6e6de546,
        0xde3a6de216de086ddee6ddd56ddbc6dda36dd8a6dd716dd586dd3f6dd276dd0e,
        0x6dcf56dcdd6dcc46dcac6dc936dc7b6dc636dc4b6dc336dc1b6dc036dbeb6dbd,
        0x36dbbb6dba46db8c6db756db5d6db466db2e6db176db006dae96dad26dabb6da,
        0xa46da8d6da766da5f6da496da326da1b6da056d9ee6d9d86d9c26d9ac6d9956d,
        0x97f6d9696d9536d93d6d9276d9126d8fc6d8e66d8d06d8bb6d8a56d8906d87b6,
        0xd8656d8506d83b6d8266d8116d7fc6d7e76d7d26d7bd6d7a86d7936d77f6d76a,
        0x6d7566d7416d72d6d7186d7046d6f06d6dc6d6c86d6b46d6a06d68c6d6786d66,
        0x46d6506d63d6d6296d6156d6026d5ee6d5db6d5c86d5b46d5a16d58e6d57b6d5,
        0x686d5556d5426d52f6d51c6d5096d4f76d4e46d4d16d4bf6d4ac6d49a6d4876d,
        0x4756d4636d4516d43f6d42c6d41a6d4086d3f66d3e56d3d36d3c16d3af6d39e6,
        0xd38c6d37b6d3696d3586d3466d3356d3246d3126d3016d2f06d2df6d2ce6d2bd,
        0x6d2ac6d29c6d28b6d27a6d2696d2596d2486d2386d2276d2176d2076d1f66d1e,
        0x66d1d66d1c66d1b66d1a66d1966d1866d1766d1666d1576d1476d1376d1286d1,
        0x186d1096d0f96d0ea6d0da6d0cb6d0bc6d0ad6d09e6d08f6d0806d0716d0626d,
        0x0536d0446d0356d0276d0186d00a6cffb6cfed6cfde6cfd06cfc16cfb36cfa56,
        0xcf976cf896cf7b6cf6d6cf5f6cf516cf436cf356cf276cf1a6cf0c6cefe6cef1,
        0x6cee36ced66cec96cebb6ceae6cea16ce946ce866ce796ce6c6ce5f6ce526ce4,
        0x66ce396ce2c6ce1f6ce136ce066cdf96cded6cde06cdd46cdc86cdbb6cdaf6cd,
        0xa36cd976cd8b6cd7f6cd726cd676cd5b6cd4f6cd436cd376cd2c6cd206cd146c,
        0xd096ccfd6ccf26cce66ccdb6ccd06ccc46ccb96ccae6cca36cc986cc8d6cc826,
        0xcc776cc6c6cc626cc576cc4c6cc416cc376cc2c6cc226cc176cc0d6cc036cbf8,
        0x6cbee6cbe46cbda6cbd06cbc66cbbc6cbb26cba86cb9e6cb946cb8b6cb816cb7,
        0x76cb6e6cb646cb5b6cb516cb486cb3e6cb356cb2c6cb236cb1a6cb116cb086ca,
        0xff6caf66caed6cae46cadb6cad26caca6cac16cab96cab06caa86ca9f6ca976c,
        0xa8e6ca866ca7e6ca766ca6e6ca666ca5e6ca566ca4e6ca466ca3e6ca366ca2f6,
        0xca276ca1f6ca186ca106ca096ca016c9fa6c9f36c9ec6c9e46c9dd6c9d66c9cf,
        0x6c9c86c9c16c9ba6c9b36c9ad6c9a66c99f6c9986c9926c98b6c9856c97e6c97,
        0x86c9726c96b6c9656c95f6c9596c9536c94d6c9476c9416c93b6c9356c9306c9,
        0x2a6c9246c91f6c9196c9146c90e6c9096c9036c8fe6c8f96c8f46c8ef6c8e96c,
        0x8e46c8df6c8db6c8d66c8d16c8cc6c8c76c8c36c8be6c8ba6c8b56c8b16c8ac6,
        0xc8a86c8a46c89f6c89b6c8976c8936c88f6c88b6c8876c8836c8806c87c6c878,
        0x6c8746c8716c86d6c86a6c8666c8636c8606c85d6c8596c8566c8536c8506c84,
        0xd6c84a6c8476c8446c8426c83f6c83c6c83a6c8376c8356c8326c8306c82e6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c81a6c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 195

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
        checkHeight grid (reachTick 146 195) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 195 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 195 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 146 195 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 146 195 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 195 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 146 195 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 195 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 195 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 195 :=
    (Slice.join 149951
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 146 195 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 195 148992 149951 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 195 149952 150015 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 195 :=
    (Slice.join 149951
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P195
