import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P212

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007cfc07cf017cdcf7cc357ca437c8147c5a67c3187c06e7bdb37baf07b83,
        0x07b5727b2bc7b00f7ad717aadf7a85e7a5eb7a3867a13279eed79cb679a8c798,
        0x717966479464792707908878eab78cdb78b1578959787a8785ff78460782cb78,
        0x13d77fb877e3a77cc577b56779ef7788e77734775e1774937734c7720a770cd7,
        0x6f9676e6476d3876c1076aed769ce768b37679e7668c7657e764747636e7626c,
        0x7616d7607275f7a75e8675d9575ca675bbc75ad4759ef7590c7582d757507567,
        0x67559e754ca753f775327752597518e750c574ffe74f3974e7674db674cf774c,
        0x3a74b8074ac774a107495b748a7747f67474674698745ec7454174497743f074,
        0x349742a57420274160740c07402173f8373ee773e4c73db373d1b73c8473bee7,
        0x3b5a73ac773a34739a47391473885737f87376b736e073656735cd73545734be,
        0x73438733b27332e732ab73229731a873127730a87302972fac72f2f72eb372e3,
        0x872dbd72d4472ccb72c5472bdd72b6672af172a7c72a087299572923728b1728,
        0x40727d072760726f17268372615725a97253c724d172466723fc723927232972,
        0x2c172259721f27218b72125720c07205b71ff771f9371f3071ecd71e6b71e0a7,
        0x1da971d4871ce871c8971c2a71bcc71b6e71b1071ab471a57719fb719a071945,
        0x718ea7189071837717de717857172d716d57167e71627715d07157a71525714d,
        0x07147b71427713d37137f7132c712d97128771235711e37119271141710f1710,
        0xa1710517100270fb370f6470f1670ec870e7a70e2d70de070d9470d4870cfc70,
        0xcb070c6570c1a70bd070b8670b3c70af270aa970a6070a18709cf70987709407,
        0x08f8708b17086b70824707de70798707527070d706c8706837063f705fb705b7,
        0x7057370530704ed704aa7046770425703e3703a1703607031f702de7029d7025,
        0xc7021c701dc7019c7015d7011e700df700a070061700236ffe56ffa76ff6a6ff,
        0x2c6feef6feb26fe766fe396fdfd6fdc16fd856fd4a6fd0e6fcd36fc986fc5e6f,
        0xc236fbe96fbaf6fb756fb3c6fb026fac96fa906fa576fa1f6f9e66f9ae6f9766,
        0xf93e6f9066f8cf6f8986f8616f82a6f7f36f7bd6f7876f7516f71b6f6e56f6af,
        0x6f67a6f6456f6106f5db6f5a76f5726f53e6f50a6f4d66f4a26f46f6f43b6f40,
        0x86f3d56f3a26f36f6f33d6f30a6f2d86f2a66f2746f2426f2116f1df6f1ae6f1,
        0x7d6f14c6f11c6f0eb6f0ba6f08a6f05a6f02a6effa6efcb6ef9b6ef6c6ef3c6e,
        0xf0d6eede6eeb06ee816ee536ee246edf66edc86ed9a6ed6c6ed3f6ed116ece46,
        0xecb76ec8a6ec5d6ec306ec046ebd76ebab6eb7e6eb526eb266eafb6eacf6eaa3,
        0x6ea786ea4d6ea226e9f76e9cc6e9a16e9766e94c6e9216e8f76e8cd6e8a36e87,
        0x96e8506e8266e7fc6e7d36e7aa6e7816e7586e72f6e7066e6dd6e6b56e68d6e6,
        0x646e63c6e6146e5ec6e5c46e59d6e5756e54e6e5266e4ff6e4d86e4b16e48a6e,
        0x4636e43d6e4166e3f06e3c96e3a36e37d6e3576e3316e30c6e2e66e2c06e29b6,
        0xe2766e2506e22b6e2066e1e16e1bc6e1986e1736e14f6e12a6e1066e0e26e0be,
        0x6e09a6e0766e0526e02e6e00b6dfe76dfc46dfa16df7e6df5b6df386df156def,
        0x26decf6dead6de8a6de686de456de236de016dddf6ddbd6dd9b6dd7a6dd586dd,
        0x376dd156dcf46dcd36dcb16dc906dc6f6dc4f6dc2e6dc0d6dbec6dbcc6dbab6d,
        0xb8b6db6b6db4b6db2b6db0b6daeb6dacb6daab6da8c6da6c6da4d6da2d6da0e6,
        0xd9ef6d9d06d9b16d9926d9736d9546d9356d9176d8f86d8da6d8bc6d89d6d87f,
        0x6d8616d8436d8256d8076d7e96d7cc6d7ae6d7916d7736d7566d7396d71b6d6f,
        0xe6d6e16d6c46d6a76d68b6d66e6d6516d6356d6186d5fc6d5df6d5c36d5a76d5,
        0x8b6d56f6d5536d5376d51b6d5006d4e46d4c86d4ad6d4916d4766d45b6d4406d,
        0x4256d40a6d3ef6d3d46d3b96d39e6d3836d3696d34e6d3346d31a6d2ff6d2e56,
        0xd2cb6d2b16d2976d27d6d2636d2496d22f6d2166d1fc6d1e36d1c96d1b06d197,
        0x6d17d6d1646d14b6d1326d1196d1006d0e76d0cf6d0b66d09d6d0856d06c6d05,
        0x46d03c6d0236d00b6cff36cfdb6cfc36cfab6cf936cf7b6cf646cf4c6cf356cf,
        0x1d6cf066ceee6ced76cec06cea86ce916ce7a6ce636ce4c6ce356ce1f6ce086c,
        0xdf16cddb6cdc46cdad6cd976cd816cd6a6cd546cd3e6cd286cd126ccfc6cce66,
        0xccd06ccba6cca56cc8f6cc796cc646cc4e6cc396cc246cc0e6cbf96cbe46cbcf,
        0x6cbba6cba56cb906cb7b6cb666cb526cb3d6cb286cb146caff6caeb6cad66cac,
        0x26caae6ca9a6ca866ca726ca5e6ca4a6ca366ca226ca0e6c9fa6c9e76c9d36c9,
        0xc06c9ac6c9996c9856c9726c95f6c94c6c9396c9256c9126c9006c8ed6c8da6c,
        0x8c76c8b46c8a26c88f6c87d6c86a6c8586c8456c8336c8216c80e6c7fc6c7ea6,
        0xc7d86c7c66c7b46c7a26c7916c77f6c76d6c75c6c74a6c7396c7276c7166c704,
        0x6c6f36c6e26c6d16c6bf6c6ae6c69d6c68c6c67c6c66b6c65a6c6496c6386c62,
        0x86c6176c6076c5f66c5e66c5d66c5c56c5b56c5a56c5956c5856c5756c5656c5,
        0x556c5456c5356c5256c5166c5066c4f66c4e76c4d76c4c86c4b96c4a96c49a6c,
        0x48b6c47c6c46d6c45e6c44f6c4406c4316c4226c4136c4046c3f66c3e76c3d96,
        0xc3ca6c3bc6c3ad6c39f6c3906c3826c3746c3666c3586c34a6c33c6c32e6c320,
        0x6c3126c3046c2f76c2e96c2db6c2ce6c2c06c2b36c2a56c2986c28b6c27e6c27,
        0x06c2636c2566c2496c23c6c22f6c2226c2156c2096c1fc6c1ef6c1e36c1d66c1,
        0xca6c1bd6c1b16c1a46c1986c18c6c1806c1736c1676c15b6c14f6c1436c1386c,
        0x12c6c1206c1146c1086c0fd6c0f16c0e66c0da6c0cf6c0c36c0b86c0ad6c0a26,
        0xc0966c08b6c0806c0756c06a6c05f6c0556c04a6c03f6c0346c02a6c01f6c015,
        0x6c00a6c0006bff56bfeb6bfe16bfd66bfcc6bfc26bfb86bfae6bfa46bf9a6bf9,
        0x06bf866bf7d6bf736bf696bf606bf566bf4c6bf436bf3a6bf306bf276bf1e6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becd6bec46bebb6beb36beaa6b,
        0xea16be996be916be886be806be786be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be286be206be186be116be096be026bdfa6bdf36bdec6bde46bddd,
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
        0x7cfe07cf607ce677ccff7cb387c9277c6d77c4587c1bb7bf087bc497b9887b6c,
        0x97b4107b15e7aeb97ac217a9997a71f7a4b37a2567a00a79dcd79b9c7997a797,
        0x6779560793667917878f9678dc078bf578a347887e786d17852d783937820178,
        0x07877ef777d7d77c0b77aa17793d777e07768977538773ee772a97716a770307,
        0x6efc76dcd76ca376b7d76a5c76940768277671476604764f8763f0762ec761ec,
        0x760ef75ff575eff75e0c75d1d75c3075b4775a607597d7589c757be756e27560,
        0xa75533754607538e752c0751f3751297506174f9b74ed774e1574d5674c9874b,
        0xdd74b2374a6b749b5749017484e7479e746ef7464174596744ec744437439c74,
        0x2f774253741b1741107407073fd273f3573e9a73dff73d6773ccf73c3973ba47,
        0x3b1073a7d739ec7395c738cc7383e737b1737267369b7361173589735017347a,
        0x733f573370732ec7326a731e873167730e77306872fea72f6d72ef172e7572df,
        0xa72d8172d0872c8f72c1872ba172b2b72ab672a42729cf7295c728ea72878728,
        0x087279872729726ba7264c725df72572725077249b72431723c77235d722f572,
        0x28d72225721be72158720f27208d7202971fc571f6171efe71e9c71e3a71dd97,
        0x1d7871d1871cb971c5971bfb71b9d71b3f71ae271a8571a29719cd7197271918,
        0x718bd718647180a717b17175971701716a971652715fc715a571550714fa714a,
        0x571451713fc713a97135571302712b07125e7120c711bb7116a71119710c9710,
        0x797102970fda70f8b70f3d70eef70ea170e5470e0770dba70d6e70d2270cd670,
        0xc8b70c4070bf570bab70b6170b1770ace70a8570a3c709f3709ab709647091c7,
        0x08d57088e7084770801707bb7077570730706eb706a6706617061d705d970595,
        0x705517050e704cb704897044670404703c2703817033f702fe702bd7027d7023,
        0xc701fc701bc7017d7013d700fe700bf7008170042700046ffc66ff886ff4b6ff,
        0x0e6fed16fe946fe576fe1b6fddf6fda36fd686fd2c6fcf16fcb66fc7b6fc416f,
        0xc066fbcc6fb926fb586fb1f6fae66faac6fa736fa3b6fa026f9ca6f9926f95a6,
        0xf9226f8eb6f8b36f87c6f8456f80f6f7d86f7a26f76c6f7366f7006f6ca6f695,
        0x6f65f6f62a6f5f66f5c16f58c6f5586f5246f4f06f4bc6f4886f4556f4216f3e,
        0xe6f3bb6f3896f3566f3236f2f16f2bf6f28d6f25b6f22a6f1f86f1c76f1966f1,
        0x656f1346f1036f0d36f0a26f0726f0426f0126efe26efb36ef836ef546ef256e,
        0xef66eec76ee986ee6a6ee3b6ee0d6eddf6edb16ed836ed566ed286ecfb6eccd6,
        0xeca06ec736ec476ec1a6ebed6ebc16eb956eb686eb3c6eb116eae56eab96ea8e,
        0x6ea626ea376ea0c6e9e16e9b66e98c6e9616e9376e90c6e8e26e8b86e88e6e86,
        0x46e83b6e8116e7e86e7be6e7956e76c6e7436e71a6e6f26e6c96e6a16e6786e6,
        0x506e6286e6006e5d86e5b16e5896e5616e53a6e5136e4ec6e4c56e49e6e4776e,
        0x4506e4296e4036e3dd6e3b66e3906e36a6e3446e31e6e2f96e2d36e2ae6e2886,
        0xe2636e23e6e2196e1f46e1cf6e1aa6e1856e1616e13c6e1186e0f46e0d06e0ac,
        0x6e0886e0646e0406e01d6dff96dfd66dfb26df8f6df6c6df496df266df036dee,
        0x16debe6de9b6de796de576de346de126ddf06ddce6ddac6dd8b6dd696dd476dd,
        0x266dd056dce36dcc26dca16dc806dc5f6dc3e6dc1d6dbfd6dbdc6dbbc6db9b6d,
        0xb7b6db5b6db3b6db1b6dafb6dadb6dabb6da9b6da7c6da5c6da3d6da1e6d9fe6,
        0xd9df6d9c06d9a16d9826d9636d9456d9266d9086d8e96d8cb6d8ac6d88e6d870,
        0x6d8526d8346d8166d7f86d7db6d7bd6d79f6d7826d7656d7476d72a6d70d6d6f,
        0x06d6d36d6b66d6996d67c6d6606d6436d6266d60a6d5ee6d5d16d5b56d5996d5,
        0x7d6d5616d5456d5296d50d6d4f26d4d66d4bb6d49f6d4846d4696d44d6d4326d,
        0x4176d3fc6d3e16d3c66d3ac6d3916d3766d35c6d3416d3276d30c6d2f26d2d86,
        0xd2be6d2a46d28a6d2706d2566d23c6d2236d2096d1ef6d1d66d1bd6d1a36d18a,
        0x6d1716d1586d13f6d1266d10d6d0f46d0db6d0c26d0aa6d0916d0796d0606d04,
        0x86d0306d0176cfff6cfe76cfcf6cfb76cf9f6cf876cf706cf586cf406cf296cf,
        0x116cefa6cee26cecb6ceb46ce9d6ce866ce6f6ce586ce416ce2a6ce136cdfc6c,
        0xde66cdcf6cdb96cda26cd8c6cd766cd5f6cd496cd336cd1d6cd076ccf16ccdb6,
        0xccc56ccb06cc9a6cc846cc6f6cc596cc446cc2e6cc196cc046cbef6cbd96cbc4,
        0x6cbaf6cb9a6cb866cb716cb5c6cb476cb336cb1e6cb096caf56cae16cacc6cab,
        0x86caa46ca906ca7c6ca686ca546ca406ca2c6ca186ca046c9f16c9dd6c9c96c9,
        0xb66c9a26c98f6c97c6c9686c9556c9426c92f6c91c6c9096c8f66c8e36c8d06c,
        0x8be6c8ab6c8986c8866c8736c8616c84e6c83c6c82a6c8186c8056c7f36c7e16,
        0xc7cf6c7bd6c7ab6c79a6c7886c7766c7646c7536c7416c7306c71e6c70d6c6fc,
        0x6c6ea6c6d96c6c86c6b76c6a66c6956c6846c6736c6626c6526c6416c6306c62,
        0x06c60f6c5ff6c5ee6c5de6c5cd6c5bd6c5ad6c59d6c58d6c57d6c56d6c55d6c5,
        0x4d6c53d6c52d6c51d6c50e6c4fe6c4ef6c4df6c4d06c4c06c4b16c4a26c4926c,
        0x4836c4746c4656c4566c4476c4386c4296c41a6c40c6c3fd6c3ee6c3e06c3d16,
        0xc3c36c3b46c3a66c3986c3896c37b6c36d6c35f6c3516c3436c3356c3276c319,
        0x6c30b6c2fe6c2f06c2e26c2d56c2c76c2ba6c2ac6c29f6c2916c2846c2776c26,
        0xa6c25d6c2506c2436c2366c2296c21c6c20f6c2026c1f66c1e96c1dc6c1d06c1,
        0xc36c1b76c1ab6c19e6c1926c1866c17a6c16d6c1616c1556c1496c13d6c1326c,
        0x1266c11a6c10e6c1036c0f76c0eb6c0e06c0d56c0c96c0be6c0b36c0a76c09c6,
        0xc0916c0866c07b6c0706c0656c05a6c04f6c0446c03a6c02f6c0246c01a6c00f,
        0x6c0056bffa6bff06bfe66bfdb6bfd16bfc76bfbd6bfb36bfa96bf9f6bf956bf8,
        0xb6bf816bf786bf6e6bf646bf5b6bf516bf486bf3e6bf356bf2c6bf226bf196bf,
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

private def grid := tile 143 212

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
        checkHeight grid (reachTick 143 212) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 212 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 212 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 212 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 212 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 212 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 212 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 212 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 212 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 212 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 212 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 212 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P212
