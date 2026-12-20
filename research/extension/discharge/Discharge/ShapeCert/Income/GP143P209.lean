import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3d57c3547c2817c1647c0047be707bca47bab77b8aa7b6857b44f7b21,
        0x27afcd7ad857ab3d7a8fb7a6bd7a4887a25a7a03379e1879c0779a0079801796,
        0x0e79426792467907178ea578ce378b2a7897b787d3786367849e783107818a78,
        0x00b77e9377d2277bb877a55778f8777a27765177506773c17728177146770117,
        0x6ee076db576c8e76b6c76a4e769347681f7670d76600764f7763f1762ee761f0,
        0x760f575ffd75f0875e1775d2975c3d75b5575a707598d758ae757d1756f67561,
        0xe7554975476753a5752d77520b751427507a74fb574ef174e3074d7174cb474b,
        0xf974b3f74a88749d27491e7486c747bc7470d74660745b57450b74463743bc74,
        0x31774273741d1741307409073ff273f5673eba73e2073d8873cf073c5a73bc57,
        0x3b3173a9f73a0d7397d738ee73860737d373747736bc73633735aa735237349c,
        0x73416733927330e7328b7320a73189731097308a7300c72f8e72f1272e9672e1,
        0xc72da272d2972cb172c3972bc272b4d72ad772a63729ef7297d7290a72899728,
        0x28727b872749726da7266d725ff7259372527724bb72451723e77237d7231572,
        0x2ac72245721de7217872112720ad7204871fe471f8071f1d71ebb71e5971df87,
        0x1d9771d3771cd771c7871c1971bbb71b5d71b0071aa471a47719ec7199071935,
        0x718db7188171828717cf717767171e716c77167071619715c37156d71517714c,
        0x27146d71419713c5713727131f712cc7127a71228711d77118671135710e5710,
        0x957104570ff670fa770f5970f0a70ebd70e6f70e2270dd570d8970d3d70cf170,
        0xca670c5b70c1070bc570b7b70b3270ae870a9f70a5670a0e709c67097e709367,
        0x08ef708a8708617081b707d57078f7074970704706bf7067a70636705f2705ae,
        0x7056b70527704e4704a17045f7041d703db703997035870317702d6702957025,
        0x570214701d4701957015570116700d7700987005a7001c6ffde6ffa06ff636ff,
        0x256fee86feab6fe6f6fe326fdf66fdba6fd7f6fd436fd086fccd6fc926fc576f,
        0xc1d6fbe36fba96fb6f6fb356fafc6fac36fa8a6fa516fa186f9e06f9a86f9706,
        0xf9386f9016f8c96f8926f85b6f8246f7ee6f7b76f7816f74b6f7156f6df6f6aa,
        0x6f6756f6406f60b6f5d66f5a16f56d6f5396f5056f4d16f49d6f4696f4366f40,
        0x36f3d06f39d6f36a6f3386f3056f2d36f2a16f26f6f23e6f20c6f1db6f1aa6f1,
        0x796f1486f1176f0e66f0b66f0866f0566f0266eff66efc66ef976ef676ef386e,
        0xf096eeda6eeac6ee7d6ee4e6ee206edf26edc46ed966ed686ed3b6ed0d6ece06,
        0xecb36ec866ec596ec2c6ec006ebd36eba76eb7b6eb4f6eb236eaf76eacb6eaa0,
        0x6ea746ea496ea1e6e9f36e9c86e99d6e9736e9486e91e6e8f46e8ca6e8a06e87,
        0x66e84c6e8236e7f96e7d06e7a76e77e6e7556e72c6e7036e6da6e6b26e6896e6,
        0x616e6396e6116e5e96e5c16e59a6e5726e54b6e5236e4fc6e4d56e4ae6e4876e,
        0x4616e43a6e4136e3ed6e3c76e3a06e37a6e3546e32f6e3096e2e36e2be6e2986,
        0xe2736e24e6e2296e2046e1df6e1ba6e1956e1716e14c6e1286e1036e0df6e0bb,
        0x6e0976e0736e0506e02c6e0086dfe56dfc26df9e6df7b6df586df356df126def,
        0x06decd6deaa6de886de666de436de216ddff6dddd6ddbb6dd996dd786dd566dd,
        0x346dd136dcf26dcd06dcaf6dc8e6dc6d6dc4c6dc2c6dc0b6dbea6dbca6dba96d,
        0xb896db696db496db296db096dae96dac96daa96da8a6da6a6da4b6da2b6da0c6,
        0xd9ed6d9ce6d9af6d9906d9716d9526d9346d9156d8f76d8d86d8ba6d89c6d87d,
        0x6d85f6d8416d8236d8066d7e86d7ca6d7ad6d78f6d7726d7546d7376d71a6d6f,
        0xd6d6e06d6c36d6a66d6896d66c6d6506d6336d6176d5fa6d5de6d5c26d5a66d5,
        0x896d56d6d5516d5366d51a6d4fe6d4e26d4c76d4ab6d4906d4756d4596d43e6d,
        0x4236d4086d3ed6d3d26d3b86d39d6d3826d3686d34d6d3336d3186d2fe6d2e46,
        0xd2ca6d2b06d2966d27c6d2626d2486d22e6d2156d1fb6d1e26d1c86d1af6d195,
        0x6d17c6d1636d14a6d1316d1186d0ff6d0e66d0ce6d0b56d09c6d0846d06b6d05,
        0x36d03b6d0226d00a6cff26cfda6cfc26cfaa6cf926cf7a6cf636cf4b6cf336cf,
        0x1c6cf056ceed6ced66cebf6cea76ce906ce796ce626ce4b6ce346ce1e6ce076c,
        0xdf06cdda6cdc36cdad6cd966cd806cd6a6cd536cd3d6cd276cd116ccfb6cce56,
        0xcccf6ccba6cca46cc8e6cc796cc636cc4e6cc386cc236cc0e6cbf86cbe36cbce,
        0x6cbb96cba46cb8f6cb7a6cb666cb516cb3c6cb286cb136cafe6caea6cad66cac,
        0x16caad6ca996ca856ca716ca5d6ca496ca356ca216ca0d6c9fa6c9e66c9d26c9,
        0xbf6c9ab6c9986c9856c9716c95e6c94b6c9386c9256c9126c8ff6c8ec6c8d96c,
        0x8c66c8b46c8a16c88e6c87c6c8696c8576c8456c8326c8206c80e6c7fc6c7ea6,
        0xc7d86c7c66c7b46c7a26c7906c77e6c76d6c75b6c74a6c7386c7276c7156c704,
        0x6c6f36c6e16c6d06c6bf6c6ae6c69d6c68c6c67b6c66a6c6596c6496c6386c62,
        0x76c6176c6066c5f66c5e56c5d56c5c56c5b56c5a46c5946c5846c5746c5646c5,
        0x546c5446c5356c5256c5156c5066c4f66c4e66c4d76c4c86c4b86c4a96c49a6c,
        0x48a6c47b6c46c6c45d6c44e6c43f6c4306c4216c4136c4046c3f56c3e76c3d86,
        0xc3ca6c3bb6c3ad6c39e6c3906c3826c3746c3666c3576c3496c33b6c32e6c320,
        0x6c3126c3046c2f66c2e96c2db6c2ce6c2c06c2b36c2a56c2986c28b6c27d6c27,
        0x06c2636c2566c2496c23c6c22f6c2226c2156c2086c1fc6c1ef6c1e26c1d66c1,
        0xc96c1bd6c1b06c1a46c1986c18c6c17f6c1736c1676c15b6c14f6c1436c1376c,
        0x12b6c1206c1146c1086c0fd6c0f16c0e66c0da6c0cf6c0c36c0b86c0ad6c0a16,
        0xc0966c08b6c0806c0756c06a6c05f6c0546c04a6c03f6c0346c0296c01f6c014,
        0x6c00a6bfff6bff56bfeb6bfe06bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf9,
        0x06bf866bf7c6bf736bf696bf5f6bf566bf4c6bf436bf396bf306bf276bf1d6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becd6bec46bebb6beb26beaa6b,
        0xea16be996be906be886be806be776be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be286be206be186be116be096be026bdfa6bdf36bdeb6bde46bddd,
        0x6bdd66bdcf6bdc86bdc16bdba6bdb36bdac6bda56bd9e6bd986bd916bd8a6bd8,
        0x46bd7d6bd776bd706bd6a6bd646bd5e6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2e6bd286bd226bd1c6bd176bd116bd0c6bd066bd016bcfc6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc726bc6e6bc6b6bc676bc646bc606bc5d6bc5a6bc576bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2e6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3ea7c3947c2ea7c1f17c0b27bf377bd877bbaa7b9ac7b7937b5657b32b7b0e,
        0xa7aea37ac5b7aa177a7d77a59d7a36c7a14279f2179d0b79aff798fd79704795,
        0x16793327915878f8878dc178c0378a50788a47870278568783d57824b780c877,
        0xf4d77dd977c6b77b05779a57784b776f7775aa774627731f771e2770aa76f777,
        0x6e4976d2076bfc76adb769c0768a876795766867657a764737636f7626e76171,
        0x7607875f8275e8f75d9f75cb275bc975ae2759fe7591d7583e757637568a755b,
        0x3754df7540d7533e75271751a6750dd7501774f5374e9074dd074d1274c5674b,
        0x9c74ae374a2d74978748c57481474764746b67460a7455f744b67440f7436974,
        0x2c47422174180740e07404173fa473f0873e6d73dd473d3c73ca573c0f73b7b7,
        0x3ae873a56739c573935738a7738197378d7370273677735ee73566734df73459,
        0x733d473350732cc7324a731c973149730c97304a72fcd72f5072ed472e5972dd,
        0xf72d6572cec72c7572bfe72b8772b1272a9d72a29729b672943728d272861727,
        0xf07278172712726a372636725c97255d724f1724867241c723b272349722e072,
        0x27972211721ab72145720df7207a7201671fb271f4f71eec71e8a71e2871dc77,
        0x1d6771d0771ca771c4971bea71b8c71b2f71ad271a7571a19719be7196371908,
        0x718ae71854717fb717a37174a716f27169b71644715ee7159771542714ed7149,
        0x871443713ef7139c71348712f6712a371251711ff711ae7115d7110d710bd710,
        0x6d7101d70fce70f8070f3170ee370e9670e4970dfc70daf70d6370d1770ccb70,
        0xc8070c3570beb70ba070b5670b0d70ac470a7b70a32709ea709a27095a709127,
        0x08cb708847083e707f8707b27076c70727706e27069d7065870614705d07058c,
        0x7054970506704c3704807043e703fc703ba7037870337702f6702b5702757023,
        0x4701f4701b57017570136700f7700b8700797003b6fffd6ffbf6ff816ff446ff,
        0x076feca6fe8d6fe516fe146fdd86fd9c6fd616fd256fcea6fcaf6fc756fc3a6f,
        0xc006fbc66fb8c6fb526fb196fadf6faa66fa6d6fa356f9fc6f9c46f98c6f9546,
        0xf91c6f8e56f8ae6f8776f8406f8096f7d26f79c6f7666f7306f6fa6f6c56f68f,
        0x6f65a6f6256f5f06f5bc6f5876f5536f51f6f4eb6f4b76f4836f4506f41c6f3e,
        0x96f3b66f3846f3516f31f6f2ec6f2ba6f2886f2576f2256f1f36f1c26f1916f1,
        0x606f12f6f0ff6f0ce6f09e6f06e6f03e6f00e6efde6efae6ef7f6ef506ef216e,
        0xef26eec36ee946ee666ee376ee096eddb6edad6ed7f6ed526ed246ecf76ecca6,
        0xec9c6ec6f6ec436ec166ebe96ebbd6eb916eb656eb396eb0d6eae16eab66ea8a,
        0x6ea5f6ea346ea096e9de6e9b36e9886e95e6e9336e9096e8df6e8b56e88b6e86,
        0x16e8376e80e6e7e46e7bb6e7926e7696e7406e7176e6ef6e6c66e69e6e6756e6,
        0x4d6e6256e5fd6e5d56e5ae6e5866e55e6e5376e5106e4e96e4c26e49b6e4746e,
        0x44d6e4276e4006e3da6e3b46e38d6e3676e3416e31c6e2f66e2d06e2ab6e2866,
        0xe2606e23b6e2166e1f16e1cc6e1a86e1836e15e6e13a6e1166e0f16e0cd6e0a9,
        0x6e0856e0626e03e6e01a6dff76dfd36dfb06df8d6df6a6df476df246df016ded,
        0xe6debc6de996de776de546de326de106ddee6ddcc6ddaa6dd886dd676dd456dd,
        0x246dd026dce16dcc06dc9f6dc7e6dc5d6dc3c6dc1b6dbfb6dbda6dbba6db996d,
        0xb796db596db396db196daf96dad96dab96da9a6da7a6da5a6da3b6da1c6d9fd6,
        0xd9dd6d9be6d99f6d9806d9626d9436d9246d9066d8e76d8c96d8ab6d88c6d86e,
        0x6d8506d8326d8146d7f76d7d96d7bb6d79e6d7806d7636d7466d7286d70b6d6e,
        0xe6d6d16d6b46d6976d67b6d65e6d6416d6256d6086d5ec6d5d06d5b46d5976d5,
        0x7b6d55f6d5446d5286d50c6d4f06d4d56d4b96d49e6d4826d4676d44c6d4316d,
        0x4166d3fb6d3e06d3c56d3aa6d38f6d3756d35a6d3406d3256d30b6d2f16d2d76,
        0xd2bd6d2a36d2896d26f6d2556d23b6d2216d2086d1ee6d1d56d1bb6d1a26d189,
        0x6d1706d1566d13d6d1246d10c6d0f36d0da6d0c16d0a96d0906d0786d05f6d04,
        0x76d02e6d0166cffe6cfe66cfce6cfb66cf9e6cf866cf6f6cf576cf3f6cf286cf,
        0x106cef96cee16ceca6ceb36ce9c6ce856ce6e6ce576ce406ce296ce126cdfc6c,
        0xde56cdce6cdb86cda16cd8b6cd756cd5e6cd486cd326cd1c6cd066ccf06ccda6,
        0xccc46ccaf6cc996cc836cc6e6cc586cc436cc2d6cc186cc036cbee6cbd96cbc4,
        0x6cbaf6cb9a6cb856cb706cb5b6cb466cb326cb1d6cb096caf46cae06cacc6cab,
        0x76caa36ca8f6ca7b6ca676ca536ca3f6ca2b6ca176ca046c9f06c9dc6c9c96c9,
        0xb56c9a26c98e6c97b6c9686c9556c9416c92e6c91b6c9086c8f56c8e36c8d06c,
        0x8bd6c8aa6c8986c8856c8736c8606c84e6c83b6c8296c8176c8056c7f36c7e16,
        0xc7cf6c7bd6c7ab6c7996c7876c7766c7646c7526c7416c72f6c71e6c70c6c6fb,
        0x6c6ea6c6d96c6c86c6b66c6a56c6946c6836c6736c6626c6516c6406c6306c61,
        0xf6c60f6c5fe6c5ee6c5dd6c5cd6c5bd6c5ac6c59c6c58c6c57c6c56c6c55c6c5,
        0x4c6c53d6c52d6c51d6c50d6c4fe6c4ee6c4df6c4cf6c4c06c4b16c4a16c4926c,
        0x4836c4746c4656c4566c4476c4386c4296c41a6c40b6c3fd6c3ee6c3df6c3d16,
        0xc3c26c3b46c3a66c3976c3896c37b6c36d6c35f6c3506c3426c3346c3276c319,
        0x6c30b6c2fd6c2f06c2e26c2d46c2c76c2b96c2ac6c29e6c2916c2846c2776c26,
        0xa6c25c6c24f6c2426c2356c2286c21c6c20f6c2026c1f56c1e96c1dc6c1d06c1,
        0xc36c1b76c1aa6c19e6c1926c1856c1796c16d6c1616c1556c1496c13d6c1316c,
        0x1266c11a6c10e6c1026c0f76c0eb6c0e06c0d46c0c96c0be6c0b26c0a76c09c6,
        0xc0916c0866c07b6c0706c0656c05a6c04f6c0446c0396c02f6c0246c01a6c00f,
        0x6c0056bffa6bff06bfe66bfdb6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8,
        0xb6bf816bf776bf6e6bf646bf5b6bf516bf486bf3e6bf356bf2b6bf226bf196bf,
        0x106bf076befe6bef46beec6bee36beda6bed16bec86bebf6beb76beae6bea66b,
        0xe9d6be956be8c6be846be7c6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2b6be246be1c6be146be0d6be056bdfe6bdf66bdef6bde86bde16bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda26bd9b6bd946bd8e6bd876bd8,
        0x06bd7a6bd746bd6d6bd676bd616bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2b6bd256bd1f6bd1a6bd146bd0f6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xcea6bce46bcdf6bcda6bcd66bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca76bca36bc9f6bc9b6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 209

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
        checkHeight grid (reachTick 143 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 209 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 209 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 209 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 209 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 209 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 209 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 209 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 209 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 209 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 209 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P209
