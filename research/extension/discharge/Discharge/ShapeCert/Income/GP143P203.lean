import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P203

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007abec7abb07ab4d7aac47aa187a94d7a8617a75b7a63c7a5067a3bd7a26,
        0x57a0fe79f8b79e0f79c8c79b0379978797e979657794c779338791a97901c78e,
        0x9278d0c78b8878a097888d78715785a278434782ca781667800577ea977d5377,
        0xc0077ab37796977825776e5775aa774737734077211770e776fc076e9e76d7f7,
        0x6c6576b4e76a3b7692c7682076718766127651176412763177621f7612a76038,
        0x75f4975e5d75d7475c8d75ba975ac8759e97590d758337575c75687755b4754e,
        0x4754167534a75280751b9750f37503074f6e74eaf74df174d3574c7b74bc374b,
        0x0d74a58749a6748f47484574797746eb7464074597744ef74449743a47430174,
        0x25f741bf741207408273fe573f4a73eb173e1873d8173ceb73c5673bc273b2f7,
        0x3a9e73a0e7397f738f173864737d87374d736c37363b735b37352c734a773422,
        0x7339e7331b732997321873198731197309a7301d72fa072f2472ea972e2f72db,
        0x672d3d72cc672c4f72bd972b6372aef72a7b72a077299572923728b272842727,
        0xd272763726f5726887261b725ae72543724d87246d724047239a72332722ca72,
        0x263721fc7219672130720cb720677200371fa071f3d71edb71e7971e1871db87,
        0x1d5771cf871c9971c3a71bdc71b7f71b2271ac571a6971a0d719b271957718fd,
        0x718a37184a717f17179971741716e9716927163c715e5715907153a714e57149,
        0x17143c713e97139571342712f07129e7124c711fa711a97115971108710b8710,
        0x697101a70fcb70f7c70f2e70ee070e9370e4670df970dad70d6170d1570cca70,
        0xc7f70c3470bea70b9f70b5670b0c70ac370a7a70a32709ea709a27095a709137,
        0x08cc708857083f707f9707b37076d70728706e37069e7065a70616705d27058e,
        0x7054b70508704c57048370440703fe703bd7037b7033a702f9702b8702787023,
        0x8701f8701b87017970139700fb700bc7007d7003f700016ffc36ff866ff486ff,
        0x0b6fece6fe926fe556fe196fddd6fda16fd666fd2a6fcef6fcb56fc7a6fc3f6f,
        0xc056fbcb6fb916fb586fb1e6fae56faac6fa736fa3b6fa026f9ca6f9926f95a6,
        0xf9236f8eb6f8b46f87d6f8466f80f6f7d96f7a36f76d6f7376f7016f6cb6f696,
        0x6f6616f62c6f5f76f5c26f58e6f55a6f5266f4f26f4be6f48a6f4576f4246f3f,
        0x16f3be6f38b6f3586f3266f2f46f2c26f2906f25e6f22d6f1fb6f1ca6f1996f1,
        0x686f1376f1066f0d66f0a66f0756f0456f0166efe66efb66ef876ef586ef296e,
        0xefa6eecb6ee9c6ee6e6ee3f6ee116ede36edb56ed876ed5a6ed2c6ecff6ecd26,
        0xeca56ec786ec4b6ec1e6ebf26ebc56eb996eb6d6eb416eb156eaea6eabe6ea93,
        0x6ea676ea3c6ea116e9e66e9bb6e9916e9666e93c6e9126e8e76e8bd6e8936e86,
        0xa6e8406e8176e7ed6e7c46e79b6e7726e7496e7206e6f76e6cf6e6a66e67e6e6,
        0x566e62e6e6066e5de6e5b66e58f6e5676e5406e5196e4f26e4ca6e4a46e47d6e,
        0x4566e42f6e4096e3e36e3bc6e3966e3706e34a6e3256e2ff6e2d96e2b46e28e6,
        0xe2696e2446e21f6e1fa6e1d56e1b06e18c6e1676e1436e11f6e0fa6e0d66e0b2,
        0x6e08e6e06a6e0476e0236e0006dfdc6dfb96df966df736df506df2d6df0a6dee,
        0x76dec56dea26de806de5d6de3b6de196ddf76ddd56ddb36dd916dd706dd4e6dd,
        0x2d6dd0b6dcea6dcc96dca86dc876dc666dc456dc246dc046dbe36dbc36dba26d,
        0xb826db626db426db226db026dae26dac26daa26da836da636da446da256da056,
        0xd9e66d9c76d9a86d9896d96b6d94c6d92d6d90f6d8f06d8d26d8b36d8956d877,
        0x6d8596d83b6d81d6d7ff6d7e26d7c46d7a66d7896d76c6d74e6d7316d7146d6f,
        0x76d6da6d6bd6d6a06d6836d6676d64a6d62d6d6116d5f56d5d86d5bc6d5a06d5,
        0x846d5686d54c6d5306d5156d4f96d4dd6d4c26d4a66d48b6d4706d4546d4396d,
        0x41e6d4036d3e86d3cd6d3b36d3986d37d6d3636d3486d32e6d3146d2f96d2df6,
        0xd2c56d2ab6d2916d2776d25d6d2436d22a6d2106d1f76d1dd6d1c46d1aa6d191,
        0x6d1786d15f6d1466d12d6d1146d0fb6d0e26d0c96d0b16d0986d0806d0676d04,
        0xf6d0376d01e6d0066cfee6cfd66cfbe6cfa66cf8e6cf776cf5f6cf476cf306cf,
        0x186cf016cee96ced26cebb6cea46ce8d6ce766ce5f6ce486ce316ce1a6ce036c,
        0xded6cdd66cdc06cda96cd936cd7c6cd666cd506cd3a6cd246cd0e6ccf86cce26,
        0xcccc6ccb66cca16cc8b6cc756cc606cc4a6cc356cc206cc0b6cbf56cbe06cbcb,
        0x6cbb66cba16cb8c6cb776cb636cb4e6cb396cb256cb106cafc6cae76cad36cab,
        0xf6caaa6ca966ca826ca6e6ca5a6ca466ca326ca1f6ca0b6c9f76c9e36c9d06c9,
        0xbc6c9a96c9966c9826c96f6c95c6c9496c9356c9226c90f6c8fd6c8ea6c8d76c,
        0x8c46c8b16c89f6c88c6c87a6c8676c8556c8426c8306c81e6c80c6c7fa6c7e86,
        0xc7d66c7c46c7b26c7a06c78e6c77c6c76b6c7596c7486c7366c7256c7136c702,
        0x6c6f16c6df6c6ce6c6bd6c6ac6c69b6c68a6c6796c6686c6586c6476c6366c62,
        0x66c6156c6056c5f46c5e46c5d36c5c36c5b36c5a36c5936c5836c5736c5636c5,
        0x536c5436c5336c5236c5146c5046c4f46c4e56c4d56c4c66c4b76c4a76c4986c,
        0x4896c47a6c46b6c45c6c44d6c43e6c42f6c4206c4116c4036c3f46c3e56c3d76,
        0xc3c86c3ba6c3ab6c39d6c38f6c3816c3726c3646c3566c3486c33a6c32c6c31e,
        0x6c3116c3036c2f56c2e86c2da6c2cc6c2bf6c2b16c2a46c2976c2896c27c6c26,
        0xf6c2626c2556c2486c23b6c22e6c2216c2146c2076c1fb6c1ee6c1e16c1d56c1,
        0xc86c1bc6c1b06c1a36c1976c18b6c17e6c1726c1666c15a6c14e6c1426c1366c,
        0x12b6c11f6c1136c1076c0fc6c0f06c0e56c0d96c0ce6c0c26c0b76c0ac6c0a16,
        0xc0966c08a6c07f6c0746c0696c05f6c0546c0496c03e6c0336c0296c01e6c014,
        0x6c0096bfff6bff46bfea6bfe06bfd66bfcb6bfc16bfb76bfad6bfa36bf996bf8,
        0xf6bf866bf7c6bf726bf686bf5f6bf556bf4c6bf426bf396bf306bf266bf1d6bf,
        0x146bf0b6bf026bef86bef06bee76bede6bed56becc6bec36bebb6beb26bea96b,
        0xea16be986be906be886be7f6be776be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be276be206be186be106be096be016bdfa6bdf26bdeb6bde46bddd,
        0x6bdd56bdce6bdc76bdc06bdb96bdb26bdac6bda56bd9e6bd976bd916bd8a6bd8,
        0x36bd7d6bd776bd706bd6a6bd646bd5d6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2d6bd286bd226bd1c6bd176bd116bd0c6bd066bd016bcfc6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc726bc6e6bc6a6bc676bc646bc606bc5d6bc5a6bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7abf67abce7ab7e7ab087aa6e7a9b27a8d67a7dd7a6ca7a59f7a4607a30f7a1a,
        0xf7a04379ecb79d4b79bc579a3b798ae7971e7958d793fd7926e790e178f5578d,
        0xcd78c4878ac678949787cf7865a784e97837d78216780b477f5577dfc77ca877,
        0xb5877a0d778c677783776467750d773d8772a77717b7705276f2e76e0e76cf17,
        0x6bd876ac4769b3768a57679b766947659176491763947629b761a4760b175fc0,
        0x75ed275de875d0075c1a75b3875a587597a7589f757c7756f17561d7554b7547,
        0xc753af752e57521c751557509174fce74f0e74e4f74d9374cd874c1f74b6874a,
        0xb2749ff7494c7489c747ed7474074695745eb745437449c743f674352742b074,
        0x20e7416f740d07403373f9773efd73e6473dcc73d3573ca073c0c73b7873ae77,
        0x3a56739c673938738aa7381e73792737087367f735f77356f734e973464733e0,
        0x7335c732da73258731d873158730d97305b72fde72f6272ee772e6c72df272d7,
        0xa72d0172c8a72c1472b9e72b2972ab472a41729ce7295c728eb7287a7280a727,
        0x9b7272c726be72651725e4725787250d724a272438723cf72366722fe7229672,
        0x22f721c972163720fe720997203571fd171f6e71f0c71eaa71e4971de871d877,
        0x1d2871cc871c6971c0b71bad71b5071af371a9771a3b719e0719857192a718d0,
        0x718777181e717c57176d71715716be7166771610715ba7156571510714bb7146,
        0x671412713bf7136c71319712c77127571223711d27118171130710e071091710,
        0x4170ff270fa470f5570f0770eba70e6c70e2070dd370d8770d3b70cef70ca470,
        0xc5970c0f70bc470b7a70b3170ae870a9f70a5670a0e709c67097e70936708ef7,
        0x08a8708627081c707d6707907074b70705706c17067c70638705f4705b07056d,
        0x70529704e7704a4704627041f703de7039c7035b7031a702d970298702587021,
        0x8701d870198701597011a700db7009c7005e700206ffe26ffa46ff676ff2a6fe,
        0xed6feb06fe736fe376fdfb6fdbf6fd846fd486fd0d6fcd26fc976fc5d6fc226f,
        0xbe86fbae6fb746fb3b6fb026fac86fa906fa576fa1e6f9e66f9ae6f9766f93e6,
        0xf9076f8d06f8986f8616f82b6f7f46f7be6f7886f7526f71c6f6e66f6b16f67b,
        0x6f6466f6116f5dd6f5a86f5746f5406f50c6f4d86f4a46f4716f43d6f40a6f3d,
        0x76f3a46f3726f33f6f30d6f2db6f2a96f2776f2456f2146f1e26f1b16f1806f1,
        0x4f6f11f6f0ee6f0be6f08e6f05d6f02e6effe6efce6ef9f6ef6f6ef406ef116e,
        0xee26eeb46ee856ee576ee286edfa6edcc6ed9e6ed716ed436ed166ece86ecbb6,
        0xec8e6ec616ec356ec086ebdc6ebaf6eb836eb576eb2b6eaff6ead46eaa86ea7d,
        0x6ea526ea276e9fc6e9d16e9a66e97b6e9516e9276e8fc6e8d26e8a86e87f6e85,
        0x56e82b6e8026e7d96e7af6e7866e75d6e7346e70c6e6e36e6bb6e6926e66a6e6,
        0x426e61a6e5f26e5ca6e5a36e57b6e5546e52c6e5056e4de6e4b76e4906e4696e,
        0x4436e41c6e3f66e3d06e3a96e3836e35d6e3376e3126e2ec6e2c76e2a16e27c6,
        0xe2576e2316e20c6e1e86e1c36e19e6e17a6e1556e1316e10c6e0e86e0c46e0a0,
        0x6e07c6e0596e0356e0116dfee6dfcb6dfa76df846df616df3e6df1b6def96ded,
        0x66deb36de916de6e6de4c6de2a6de086dde66ddc46dda26dd816dd5f6dd3d6dd,
        0x1c6dcfb6dcd96dcb86dc976dc766dc556dc356dc146dbf36dbd36dbb26db926d,
        0xb726db526db326db126daf26dad26dab26da936da736da546da346da156d9f66,
        0xd9d76d9b86d9996d97a6d95b6d93c6d91e6d8ff6d8e16d8c36d8a46d8866d868,
        0x6d84a6d82c6d80e6d7f16d7d36d7b56d7986d77a6d75d6d7406d7226d7056d6e,
        0x86d6cb6d6ae6d6926d6756d6586d63c6d61f6d6036d5e76d5ca6d5ae6d5926d5,
        0x766d55a6d53e6d5226d5076d4eb6d4cf6d4b46d4996d47d6d4626d4476d42c6d,
        0x4116d3f66d3db6d3c06d3a56d38b6d3706d3556d33b6d3216d3066d2ec6d2d26,
        0xd2b86d29e6d2846d26a6d2506d2376d21d6d2036d1ea6d1d06d1b76d19e6d184,
        0x6d16b6d1526d1396d1206d1076d0ef6d0d66d0bd6d0a56d08c6d0736d05b6d04,
        0x36d02a6d0126cffa6cfe26cfca6cfb26cf9a6cf826cf6b6cf536cf3b6cf246cf,
        0x0d6cef56cede6cec76ceaf6ce986ce816ce6a6ce536ce3c6ce256ce0f6cdf86c,
        0xde16cdcb6cdb46cd9e6cd886cd716cd5b6cd456cd2f6cd196cd036cced6ccd76,
        0xccc16ccab6cc966cc806cc6b6cc556cc406cc2a6cc156cc006cbeb6cbd66cbc1,
        0x6cbac6cb976cb826cb6d6cb586cb446cb2f6cb1a6cb066caf16cadd6cac96cab,
        0x56caa06ca8c6ca786ca646ca506ca3c6ca286ca156ca016c9ed6c9da6c9c66c9,
        0xb36c99f6c98c6c9796c9656c9526c93f6c92c6c9196c9066c8f36c8e06c8cd6c,
        0x8bb6c8a86c8956c8836c8706c85e6c84c6c8396c8276c8156c8036c7f16c7df6,
        0xc7cd6c7bb6c7a96c7976c7856c7746c7626c7506c73f6c72d6c71c6c70b6c6f9,
        0x6c6e86c6d76c6c66c6b56c6a46c6936c6826c6716c6606c64f6c63f6c62e6c61,
        0xd6c60d6c5fc6c5ec6c5dc6c5cb6c5bb6c5ab6c59b6c58b6c57b6c56b6c55b6c5,
        0x4b6c53b6c52b6c51b6c50c6c4fc6c4ed6c4dd6c4ce6c4be6c4af6c4a06c4916c,
        0x4816c4726c4636c4546c4456c4366c4286c4196c40a6c3fb6c3ed6c3de6c3d06,
        0xc3c16c3b36c3a46c3966c3886c37a6c36b6c35d6c34f6c3416c3336c3256c318,
        0x6c30a6c2fc6c2ee6c2e16c2d36c2c66c2b86c2ab6c29d6c2906c2836c2766c26,
        0x86c25b6c24e6c2416c2346c2276c21b6c20e6c2016c1f46c1e86c1db6c1cf6c1,
        0xc26c1b66c1a96c19d6c1916c1856c1786c16c6c1606c1546c1486c13c6c1316c,
        0x1256c1196c10d6c1026c0f66c0ea6c0df6c0d46c0c86c0bd6c0b26c0a66c09b6,
        0xc0906c0856c07a6c06f6c0646c0596c04e6c0446c0396c02e6c0246c0196c00e,
        0x6c0046bffa6bfef6bfe56bfdb6bfd06bfc66bfbc6bfb26bfa86bf9e6bf946bf8,
        0xa6bf816bf776bf6d6bf646bf5a6bf506bf476bf3e6bf346bf2b6bf226bf186bf,
        0x0f6bf066befd6bef46beeb6bee26bed96bed06bec86bebf6beb66beae6bea56b,
        0xe9d6be946be8c6be836be7b6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2b6be236be1c6be146be0d6be056bdfe6bdf66bdef6bde76bde06bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda16bd9b6bd946bd8d6bd876bd8,
        0x06bd7a6bd736bd6d6bd676bd606bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2b6bd256bd1f6bd1a6bd146bd0e6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xce96bce46bcdf6bcda6bcd56bcd16bccc6bcc76bcc26bcbe6bcb96bcb46bcb06,
        0xbcac6bca76bca36bc9f6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 203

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
        checkHeight grid (reachTick 143 203) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 203 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 203 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 203 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 203 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 203 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 203 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 203 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 203 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 203 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 203 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 203 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 203 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 203 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P203
