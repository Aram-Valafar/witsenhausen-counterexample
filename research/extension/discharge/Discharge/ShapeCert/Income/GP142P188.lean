import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffc76ff276fe076fc876fa876f8376f5676f2376ee976ea976e6376e1,
        0x776dc676d6e76d1176caf76c4876bdc76b6c76af676a7d76a007697f768fa768,
        0x72767e776759766c8766347659e765057646b763ce763307628f761ee7614b76,
        0x0a67600175f5b75eb375e0b75d6375cba75c1075b6675abb75a1175966758bb7,
        0x581075766756bb7561175566754bd754137536a752c17521975171750c975023,
        0x74f7c74ed774e3274d8e74cea74c4774ba574b0374a62749c27492374884747e,
        0x77474a746ae7461274578744de74445743ad743157427f741e974154740c0740,
        0x2d73f9b73f0973e7873de873d5973ccb73c3e73bb173b2573a9a73a107398673,
        0x8fd73876737ee73768736e37365e735da73557734d473452733d173351732d17,
        0x3253731d473157730da7305f72fe372f6972eef72e7672dfd72d8572d0e72c98,
        0x72c2272bad72b3872ac472a51729df7296d728fb7288b7281a727ab7273c726c,
        0xe72660725f3725867251a724af72444723da72370723077229e72236721cf721,
        0x68721017209b7203671fd171f6d71f0971ea571e4371de071d7e71d1d71cbc71,
        0xc5c71bfc71b9c71b3d71adf71a8071a23719c6719697190d718b171855717fa7,
        0x17a071746716ec716937163a715e27158a71532714db714847142e713d871382,
        0x7132d712d87128471230711dc7118971136710e3710917103f70fed70f9c70f4,
        0xc70efb70eab70e5b70e0c70dbd70d6e70d2070cd270c8470c3770bea70b9d70b,
        0x5170b0570ab970a6e70a22709d87098d70943708f9708af708667081d707d470,
        0x78c70744706fc706b57066d70627705e070599705537050e704c8704837043e7,
        0x03f9703b5703707032c702e9702a5702627021f701dd7019a7015870116700d5,
        0x7009370052700116ffd16ff906ff506ff106fed06fe916fe526fe136fdd46fd9,
        0x56fd576fd196fcdb6fc9e6fc606fc236fbe66fba96fb6d6fb306faf46fab86fa,
        0x7d6fa416fa066f9cb6f9906f9566f91b6f8e16f8a76f86d6f8346f7fa6f7c16f,
        0x7886f74f6f7176f6de6f6a66f66e6f6366f5fe6f5c76f5906f5596f5226f4eb6,
        0xf4b56f47e6f4486f4126f3dc6f3a76f3716f33c6f3076f2d26f29d6f2696f234,
        0x6f2006f1cc6f1986f1646f1316f0fd6f0ca6f0976f0646f0316efff6efcd6ef9,
        0xa6ef686ef366ef056eed36eea26ee706ee3f6ee0e6eddd6edad6ed7c6ed4c6ed,
        0x1c6ecec6ecbc6ec8c6ec5c6ec2d6ebfe6ebce6eb9f6eb706eb426eb136eae56e,
        0xab66ea886ea5a6ea2c6e9ff6e9d16e9a46e9766e9496e91c6e8ef6e8c26e8966,
        0xe8696e83d6e8116e7e56e7b96e78d6e7616e7356e70a6e6df6e6b46e6886e65e,
        0x6e6336e6086e5de6e5b36e5896e55f6e5356e50b6e4e16e4b76e48e6e4646e43,
        0xb6e4126e3e96e3c06e3976e36e6e3456e31d6e2f56e2cc6e2a46e27c6e2546e2,
        0x2d6e2056e1dd6e1b66e18f6e1676e1406e1196e0f26e0cc6e0a56e07e6e0586e,
        0x0326e00b6dfe56dfbf6df996df736df4e6df286df036dedd6deb86de936de6e6,
        0xde496de246ddff6dddb6ddb66dd926dd6d6dd496dd256dd016dcdd6dcb96dc96,
        0x6dc726dc4e6dc2b6dc086dbe46dbc16db9e6db7b6db586db366db136daf06dac,
        0xe6daac6da896da676da456da236da016d9df6d9be6d99c6d97b6d9596d9386d9,
        0x176d8f56d8d46d8b36d8926d8726d8516d8306d8106d7ef6d7cf6d7af6d78f6d,
        0x76f6d74f6d72f6d70f6d6ef6d6cf6d6b06d6906d6716d6526d6326d6136d5f46,
        0xd5d56d5b66d5986d5796d55a6d53c6d51d6d4ff6d4e16d4c26d4a46d4866d468,
        0x6d44a6d42c6d40f6d3f16d3d36d3b66d3996d37b6d35e6d3416d3246d3076d2e,
        0xa6d2cd6d2b06d2936d2776d25a6d23e6d2216d2056d1e96d1cd6d1b16d1956d1,
        0x796d15d6d1416d1256d10a6d0ee6d0d36d0b76d09c6d0816d0666d04a6d02f6d,
        0x0146cffa6cfdf6cfc46cfa96cf8f6cf746cf5a6cf3f6cf256cf0b6cef16ced76,
        0xcebd6cea36ce896ce6f6ce556ce3c6ce226ce086cdef6cdd66cdbc6cda36cd8a,
        0x6cd716cd586cd3f6cd266cd0d6ccf46ccdb6ccc36ccaa6cc926cc796cc616cc4,
        0x96cc306cc186cc006cbe86cbd06cbb86cba16cb896cb716cb596cb426cb2a6cb,
        0x136cafc6cae46cacd6cab66ca9f6ca886ca716ca5a6ca436ca2c6ca166c9ff6c,
        0x9e86c9d26c9bb6c9a56c98f6c9786c9626c94c6c9366c9206c90a6c8f46c8de6,
        0xc8c86c8b36c89d6c8876c8726c85d6c8476c8326c81d6c8076c7f26c7dd6c7c8,
        0x6c7b36c79e6c7896c7756c7606c74b6c7376c7226c70d6c6f96c6e56c6d06c6b,
        0xc6c6a86c6946c6806c66c6c6586c6446c6306c61c6c6096c5f56c5e16c5ce6c5,
        0xba6c5a76c5946c5806c56d6c55a6c5476c5346c5216c50e6c4fb6c4e86c4d56c,
        0x4c26c4b06c49d6c48b6c4786c4666c4536c4416c42f6c41d6c40a6c3f86c3e66,
        0xc3d46c3c26c3b06c39f6c38d6c37b6c36a6c3586c3466c3356c3246c3126c301,
        0x6c2f06c2de6c2cd6c2bc6c2ab6c29a6c2896c2786c2686c2576c2466c2366c22,
        0x56c2146c2046c1f36c1e36c1d36c1c36c1b26c1a26c1926c1826c1726c1626c1,
        0x526c1426c1336c1236c1136c1046c0f46c0e56c0d56c0c66c0b66c0a76c0986c,
        0x0896c07a6c06a6c05b6c04c6c03e6c02f6c0206c0116c0026bff46bfe56bfd76,
        0xbfc86bfba6bfab6bf9d6bf8f6bf816bf726bf646bf566bf486bf3a6bf2c6bf1e,
        0x6bf116bf036bef56bee86beda6becc6bebf6beb16bea46be976be896be7c6be6,
        0xf6be626be556be486be3b6be2e6be216be146be086bdfb6bdee6bde26bdd56bd,
        0xc96bdbc6bdb06bda36bd976bd8b6bd7f6bd726bd666bd5a6bd4e6bd426bd376b,
        0xd2b6bd1f6bd136bd086bcfc6bcf06bce56bcd96bcce6bcc36bcb76bcac6bca16,
        0xbc966bc8b6bc806bc756bc6a6bc5f6bc546bc496bc3e6bc346bc296bc1e6bc14,
        0x6bc096bbff6bbf56bbea6bbe06bbd66bbcc6bbc16bbb76bbad6bba36bb996bb9,
        0x06bb866bb7c6bb726bb696bb5f6bb556bb4c6bb436bb396bb306bb266bb1d6bb,
        0x146bb0b6bb026baf96baf06bae76bade6bad56bacc6bac46babb6bab26baaa6b,
        0xaa16ba996ba906ba886ba806ba776ba6f6ba676ba5f6ba576ba4f6ba476ba3f6,
        0xba376ba2f6ba276ba206ba186ba116ba096ba016b9fa6b9f36b9eb6b9e46b9dd,
        0x6b9d66b9cf6b9c76b9c06b9b96b9b36b9ac6b9a56b99e6b9976b9916b98a6b98,
        0x46b97d6b9776b9706b96a6b9646b95d6b9576b9516b94b6b9456b93f6b9396b9,
        0x336b92e6b9286b9226b91c6b9176b9116b90c6b9066b9016b8fc6b8f66b8f16b,
        0x8ec6b8e76b8e26b8dd6b8d86b8d36b8ce6b8c96b8c56b8c06b8bb6b8b76b8b26,
        0xb8ae6b8a96b8a56b8a16b89d6b8986b8946b8906b88c6b8886b8846b8806b87d,
        0x6b8796b8756b8726b86e6b86a6b8676b8646b8606b85d6b85a6b8576b8536b85,
        0x06b84d6b84a6b8476b8456b8426b83f6b83c6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffe76ff776fe976fd476fb876f9676f6c76f3c76f0676ec976e8676e3d76de,
        0xe76d9a76d3f76ce076c7b76c1276ba476b3176aba76a3f769c07693d768b6768,
        0x2d767a0767107667e765e876551764b77641c7637e762df7623e7619c760f876,
        0x05375fae75f0775e5f75db775d0e75c6475bba75b1075a66759bb75910758657,
        0x57bb7571075665755bb7551175467753be753157526c751c47511d7507674fcf,
        0x74f2974e8474ddf74d3b74c9874bf574b5474ab274a1274972748d3748357479,
        0x8746fb7465f745c47452a74491743f874361742ca742347419e7410a7407673f,
        0xe473f5273ec073e3073da173d1273c8473bf773b6b73adf73a54739cb7394273,
        0x8b973832737ab73725736a07361c735987351573493734127339173311732927,
        0x321373196731197309c7302172fa672f2c72eb272e3972dc172d4a72cd372c5d,
        0x72be772b7272afe72a8b72a18729a572934728c372852727e272773727057269,
        0x772629725bc72550724e4724797240f723a57233b722d27226a722027219b721,
        0x34720ce720687200371f9f71f3b71ed771e7471e1171daf71d4d71cec71c8c71,
        0xc2b71bcc71b6d71b0e71aaf71a52719f4719977193b718df7188371828717cd7,
        0x177371719716bf716667160e715b67155e71506714af7145971403713ad71357,
        0x71302712ae7125971206711b27115f7110c710ba710687101670fc570f7470f2,
        0x370ed370e8370e3470de470d9670d4770cf970cab70c5d70c1070bc370b7770b,
        0x2b70adf70a9370a48709fd709b2709687091e708d47088b70842707f9707b070,
        0x76870720706d8706917064a70603705bd7057670530704eb704a5704607041b7,
        0x03d7703927034e7030a702c77028470241701fe701bb7017970137700f5700b4,
        0x70073700326fff16ffb06ff706ff306fef06feb16fe716fe326fdf36fdb56fd7,
        0x66fd386fcfa6fcbc6fc7f6fc416fc046fbc86fb8b6fb4f6fb126fad66fa9b6fa,
        0x5f6fa246f9e96f9ae6f9736f9386f8fe6f8c46f88a6f8506f8176f7de6f7a56f,
        0x76c6f7336f6fa6f6c26f68a6f6526f61a6f5e36f5ab6f5746f53d6f5066f4d06,
        0xf4996f4636f42d6f3f76f3c16f38c6f3566f3216f2ec6f2b76f2836f24e6f21a,
        0x6f1e66f1b26f17e6f14a6f1176f0e46f0b16f07e6f04b6f0186efe66efb36ef8,
        0x16ef4f6ef1d6eeec6eeba6ee896ee586ee276edf66edc56ed946ed646ed346ed,
        0x046ecd46eca46ec746ec456ec156ebe66ebb76eb886eb596eb2a6eafc6eace6e,
        0xa9f6ea716ea436ea156e9e86e9ba6e98d6e9606e9336e9066e8d96e8ac6e87f6,
        0xe8536e8276e7fb6e7cf6e7a36e7776e74b6e7206e6f46e6c96e69e6e6736e648,
        0x6e61d6e5f36e5c86e59e6e5746e54a6e5206e4f66e4cc6e4a26e4796e44f6e42,
        0x66e3fd6e3d46e3ab6e3826e35a6e3316e3096e2e06e2b86e2906e2686e2406e2,
        0x196e1f16e1ca6e1a26e17b6e1546e12d6e1066e0df6e0b86e0926e06b6e0456e,
        0x01e6dff86dfd26dfac6df866df616df3b6df156def06decb6dea66de806de5b6,
        0xde376de126dded6ddc86dda46dd806dd5b6dd376dd136dcef6dccb6dca76dc84,
        0x6dc606dc3d6dc196dbf66dbd36dbb06db8d6db6a6db476db246db026dadf6dab,
        0xd6da9a6da786da566da346da126d9f06d9cf6d9ad6d98b6d96a6d9486d9276d9,
        0x066d8e56d8c46d8a36d8826d8616d8416d8206d8006d7df6d7bf6d79f6d77f6d,
        0x75f6d73f6d71f6d6ff6d6df6d6c06d6a06d6816d6616d6426d6236d6046d5e56,
        0xd5c66d5a76d5886d56a6d54b6d52c6d50e6d4f06d4d16d4b36d4956d4776d459,
        0x6d43b6d41e6d4006d3e26d3c56d3a76d38a6d36d6d34f6d3326d3156d2f86d2d,
        0xb6d2bf6d2a26d2856d2696d24c6d2306d2136d1f76d1db6d1bf6d1a36d1876d1,
        0x6b6d14f6d1336d1186d0fc6d0e06d0c56d0aa6d08e6d0736d0586d03d6d0226d,
        0x0076cfec6cfd16cfb76cf9c6cf816cf676cf4d6cf326cf186cefe6cee46ceca6,
        0xceb06ce966ce7c6ce626ce486ce2f6ce156cdfc6cde26cdc96cdb06cd966cd7d,
        0x6cd646cd4b6cd326cd196cd016cce86cccf6ccb76cc9e6cc866cc6d6cc556cc3,
        0xd6cc246cc0c6cbf46cbdc6cbc46cbac6cb956cb7d6cb656cb4e6cb366cb1f6cb,
        0x076caf06cad96cac26caaa6ca936ca7c6ca656ca4e6ca386ca216ca0a6c9f46c,
        0x9dd6c9c76c9b06c99a6c9836c96d6c9576c9416c92b6c9156c8ff6c8e96c8d36,
        0xc8be6c8a86c8926c87d6c8676c8526c83c6c8276c8126c7fd6c7e86c7d36c7be,
        0x6c7a96c7946c77f6c76a6c7556c7416c72c6c7186c7036c6ef6c6db6c6c66c6b,
        0x26c69e6c68a6c6766c6626c64e6c63a6c6266c6126c5ff6c5eb6c5d86c5c46c5,
        0xb16c59d6c58a6c5776c5636c5506c53d6c52a6c5176c5046c4f16c4df6c4cc6c,
        0x4b96c4a76c4946c4816c46f6c45d6c44a6c4386c4266c4136c4016c3ef6c3dd6,
        0xc3cb6c3b96c3a86c3966c3846c3726c3616c34f6c33e6c32c6c31b6c30a6c2f8,
        0x6c2e76c2d66c2c56c2b46c2a36c2926c2816c2706c25f6c24f6c23e6c22d6c21,
        0xd6c20c6c1fc6c1eb6c1db6c1cb6c1ba6c1aa6c19a6c18a6c17a6c16a6c15a6c1,
        0x4a6c13b6c12b6c11b6c10b6c0fc6c0ec6c0dd6c0cd6c0be6c0af6c09f6c0906c,
        0x0816c0726c0636c0546c0456c0366c0276c0196c00a6bffb6bfec6bfde6bfcf6,
        0xbfc16bfb36bfa46bf966bf886bf796bf6b6bf5d6bf4f6bf416bf336bf256bf18,
        0x6bf0a6befc6beee6bee16bed36bec66beb86beab6be9d6be906be836be766be6,
        0x96be5b6be4e6be416be346be286be1b6be0e6be016bdf56bde86bddb6bdcf6bd,
        0xc26bdb66bdaa6bd9d6bd916bd856bd796bd6c6bd606bd546bd486bd3d6bd316b,
        0xd256bd196bd0d6bd026bcf66bceb6bcdf6bcd46bcc86bcbd6bcb26bca66bc9b6,
        0xbc906bc856bc7a6bc6f6bc646bc596bc4e6bc446bc396bc2e6bc246bc196bc0f,
        0x6bc046bbfa6bbef6bbe56bbdb6bbd16bbc76bbbc6bbb26bba86bb9e6bb956bb8,
        0xb6bb816bb776bb6d6bb646bb5a6bb516bb476bb3e6bb346bb2b6bb226bb196bb,
        0x0f6bb066bafd6baf46baeb6bae26bad96bad16bac86babf6bab76baae6baa56b,
        0xa9d6ba946ba8c6ba846ba7b6ba736ba6b6ba636ba5b6ba536ba4b6ba436ba3b6,
        0xba336ba2b6ba246ba1c6ba146ba0d6ba056b9fe6b9f66b9ef6b9e86b9e06b9d9,
        0x6b9d26b9cb6b9c46b9bd6b9b66b9af6b9a86b9a26b99b6b9946b98d6b9876b98,
        0x06b97a6b9736b96d6b9676b9616b95a6b9546b94e6b9486b9426b93c6b9366b9,
        0x306b92b6b9256b91f6b91a6b9146b90f6b9096b9046b8fe6b8f96b8f46b8ef6b,
        0x8ea6b8e46b8df6b8da6b8d66b8d16b8cc6b8c76b8c26b8be6b8b96b8b56b8b06,
        0xb8ac6b8a76b8a36b89f6b89a6b8966b8926b88e6b88a6b8866b8826b87f6b87b,
        0x6b8776b8736b8706b86c6b8696b8656b8626b85f6b85b6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8406b83e6b83b6b8386b8366b8336b8316b82f6b8,
        0x2c6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8186b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 188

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
        checkHeight grid (reachTick 142 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 188 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 188 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 188 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 188 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 188 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 188 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P188
