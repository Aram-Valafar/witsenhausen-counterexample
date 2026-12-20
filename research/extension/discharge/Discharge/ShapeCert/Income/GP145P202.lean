import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7f17a7c67a77d7a7197a69b7a6047a5547a48f7a3b57a2c87a1c97a0b,
        0xd79fa379e7d79d4c79c1379ad27998c79841796f2795a07944d792f8791a2790,
        0x4c78ef878da478c5278b01789b2788677871e785d7784947835378216780dc77,
        0xfa577e7277d4277c1577aec779c7778a5777867766a775527743d7732c7721d7,
        0x71127700b76f0676e0476d0676c0a76b1176a1b76928768387674b7666076578,
        0x76492763af762cf761f1761157603c75f6575e9175dbe75cee75c2075b5575a8,
        0xb759c3758fe7583a75778756b9755fb7553f75485753cc7531675261751ad750,
        0xfc7504c74f9e74ef174e4674d9c74cf474c4d74ba874b0574a62749c17492274,
        0x883747e77474b746b17461874580744e974454743c07432d7429b7420a7417b7,
        0x40ec7405f73fd273f4773ebd73e3473dab73d2473c9e73c1973b9573b1173a8f,
        0x73a0d7398d7390d7388f7381173794737177369c73622735a87352f734b77344,
        0x0733c973353732de7326a731f77318473112730a07303072fc072f5172ee272e,
        0x7472e0772d9a72d2f72cc372c5972bef72b8572b1d72ab472a4d729e67298072,
        0x91a728b572850727ec7278872725726c372661726007259f7253f724df724807,
        0x2421723c37236572308722ab7224f721f3721987213d720e3720897203071fd7,
        0x71f7e71f2671ece71e7771e2071dca71d7471d1f71cca71c7571c2171bcd71b7,
        0x971b2671ad471a8171a30719de7198d7193c718ec7189c7184c717fd717ae717,
        0x6071712716c47167671629715dc7159071544714f8714ad7146271417713cd71,
        0x38371339712ef712a67125d71215711cd711857113d710f6710af71068710227,
        0x0fdc70f9670f5070f0b70ec670e8270e3d70df970db570d7270d2f70cec70ca9,
        0x70c6670c2470be270ba070b5f70b1e70add70a9c70a5c70a1c709dc7099c7095,
        0xd7091e708df708a07086270823707e6707a87076a7072d706f0706b370677706,
        0x3a705fe705c2705877054b70510704d57049a7046070425703eb703b17037770,
        0x33e70304702cb702927025a70221701e9701b170179701417010a700d27009b7,
        0x00647002d6fff76ffc16ff8a6ff546ff1f6fee96feb36fe7e6fe496fe146fde0,
        0x6fdab6fd776fd436fd0f6fcdb6fca76fc746fc406fc0d6fbda6fba76fb756fb4,
        0x26fb106fade6faac6fa7a6fa496fa176f9e66f9b56f9846f9536f9226f8f26f8,
        0xc16f8916f8616f8316f8016f7d26f7a26f7736f7446f7156f6e66f6b86f6896f,
        0x65b6f62c6f5fe6f5d06f5a36f5756f5486f51a6f4ed6f4c06f4936f4666f4396,
        0xf40d6f3e06f3b46f3886f35c6f3306f3056f2d96f2ae6f2826f2576f22c6f201,
        0x6f1d66f1ac6f1816f1576f12c6f1026f0d86f0ae6f0856f05b6f0326f0086efd,
        0xf6efb66ef8d6ef646ef3b6ef126eeea6eec16ee996ee716ee496ee216edf96ed,
        0xd16edaa6ed826ed5b6ed346ed0d6ece66ecbf6ec986ec716ec4b6ec246ebfe6e,
        0xbd86ebb26eb8c6eb666eb406eb1a6eaf56eacf6eaaa6ea856ea606ea3a6ea166,
        0xe9f16e9cc6e9a76e9836e95f6e93a6e9166e8f26e8ce6e8aa6e8866e8636e83f,
        0x6e81c6e7f86e7d56e7b26e78f6e76c6e7496e7266e7036e6e16e6be6e69c6e67,
        0xa6e6576e6356e6136e5f16e5d06e5ae6e58c6e56b6e5496e5286e5076e4e56e4,
        0xc46e4a36e4826e4626e4416e4206e4006e3df6e3bf6e39f6e37f6e35f6e33f6e,
        0x31f6e2ff6e2df6e2c06e2a06e2816e2616e2426e2236e2046e1e56e1c66e1a76,
        0xe1886e1696e14b6e12c6e10e6e0ef6e0d16e0b36e0956e0776e0596e03b6e01d,
        0x6e0006dfe26dfc46dfa76df8a6df6c6df4f6df326df156def86dedb6debe6dea,
        0x26de856de686de4c6de306de136ddf76dddb6ddbf6dda36dd876dd6b6dd4f6dd,
        0x336dd186dcfc6dce16dcc56dcaa6dc8f6dc736dc586dc3d6dc226dc076dbed6d,
        0xbd26dbb76db9d6db826db686db4d6db336db196daff6dae46daca6dab06da976,
        0xda7d6da636da496da306da166d9fd6d9e36d9ca6d9b16d9986d97f6d9666d94d,
        0x6d9346d91b6d9026d8ea6d8d16d8b86d8a06d8876d86f6d8576d83f6d8276d80,
        0xe6d7f66d7df6d7c76d7af6d7976d77f6d7686d7506d7396d7216d70a6d6f36d6,
        0xdc6d6c46d6ad6d6966d67f6d6686d6526d63b6d6246d60e6d5f76d5e16d5ca6d,
        0x5b46d59d6d5876d5716d55b6d5456d52f6d5196d5036d4ed6d4d76d4c26d4ac6,
        0xd4976d4816d46c6d4566d4416d42c6d4176d4016d3ec6d3d76d3c26d3ae6d399,
        0x6d3846d36f6d35b6d3466d3326d31d6d3096d2f46d2e06d2cc6d2b86d2a46d29,
        0x06d27c6d2686d2546d2406d22c6d2196d2056d1f16d1de6d1cb6d1b76d1a46d1,
        0x916d17d6d16a6d1576d1446d1316d11e6d10b6d0f86d0e66d0d36d0c06d0ae6d,
        0x09b6d0896d0766d0646d0526d0406d02d6d01b6d0096cff76cfe56cfd36cfc16,
        0xcfb06cf9e6cf8c6cf7b6cf696cf586cf466cf356cf236cf126cf016cef06cedf,
        0x6cece6cebd6ceac6ce9b6ce8a6ce796ce686ce586ce476ce366ce266ce166ce0,
        0x56cdf56cde46cdd46cdc46cdb46cda46cd946cd846cd746cd646cd546cd456cd,
        0x356cd256cd166cd066ccf76cce76ccd86ccc86ccb96ccaa6cc9b6cc8c6cc7d6c,
        0xc6e6cc5f6cc506cc416cc326cc236cc156cc066cbf76cbe96cbda6cbcc6cbbe6,
        0xcbaf6cba16cb936cb856cb776cb696cb5b6cb4d6cb3f6cb316cb236cb156cb08,
        0x6cafa6caec6cadf6cad16cac46cab76caa96ca9c6ca8f6ca826ca746ca676ca5,
        0xa6ca4d6ca406ca346ca276ca1a6ca0d6ca016c9f46c9e76c9db6c9cf6c9c26c9,
        0xb66c9aa6c99d6c9916c9856c9796c96d6c9616c9556c9496c93d6c9316c9266c,
        0x91a6c90e6c9036c8f76c8ec6c8e06c8d56c8ca6c8be6c8b36c8a86c89d6c8926,
        0xc8876c87c6c8716c8666c85b6c8506c8466c83b6c8306c8266c81b6c8116c807,
        0x6c7fc6c7f26c7e86c7dd6c7d36c7c96c7bf6c7b56c7ab6c7a16c7976c78e6c78,
        0x46c77a6c7716c7676c75d6c7546c74b6c7416c7386c72e6c7256c71c6c7136c7,
        0x0a6c7016c6f86c6ef6c6e66c6dd6c6d46c6cc6c6c36c6ba6c6b26c6a96c6a16c,
        0x6986c6906c6886c67f6c6776c66f6c6676c65f6c6576c64f6c6476c63f6c6376,
        0xc6306c6286c6206c6196c6116c60a6c6026c5fb6c5f36c5ec6c5e56c5de6c5d7,
        0x6c5d06c5c96c5c26c5bb6c5b46c5ad6c5a66c59f6c5996c5926c58c6c5856c57,
        0xf6c5786c5726c56c6c5656c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x2f6c52a6c5246c51e6c5196c5136c50e6c5086c5036c4fe6c4f86c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cc6c4c76c4c26c4be6c4b96c4b46c4b06,
        0xc4ac6c4a76c4a36c49f6c49b6c4966c4926c48e6c48a6c4866c4836c47f6c47b,
        0x6c4776c4746c4706c46d6c4696c4666c4626c45f6c45c6c4596c4556c4526c44,
        0xf6c44c6c4496c4476c4446c4416c43e6c43c6c4396c4366c4346c4326c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41d6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7f97a7dc7a7a27a74b7a6da7a64f7a5ac7a4f17a4217a33e7a2487a1427a02,
        0xf79f0f79de379cae79b7179a2e798e57979879647794f5793a17924b790f578f,
        0xa078e4c78cf978ba878a587890b787c17867978534783f2782b3781787803f77,
        0xf0a77dd977caa77b8077a587793577814776f7775dd774c7773b4772a4771977,
        0x708e76f8776e8476d8476c8776b8d76a95769a1768af767c1766d4765eb76504,
        0x764207633e7625f76182760a875fd075efa75e2775d5675c8775bba75aef75a2,
        0x7759607589b757d975718756597559c754e17542875371752bb7520775154750,
        0xa474ff474f4774e9b74df174d4874ca074bfa74b5674ab374a1174971748d274,
        0x83574798746fd74664745cb745347449e7440974376742e374252741c2741337,
        0x40a57401873f8c73f0273e7873def73d6873ce173c5b73bd773b5373ad073a4e,
        0x739cd7394d738ce7384f737d273755736da7365f735e47356b734f37347b7340,
        0x47338e73319732a473230731bd7314b730d97306872ff872f8872f1972eab72e,
        0x3d72dd172d6472cf972c8e72c2372bba72b5172ae872a8172a19729b37294d72,
        0x8e7728827281e727ba72757726f47269272630725cf7256f7250f724af724507,
        0x23f27239472337722da7227d72221721c67216b72110720b67205c7200371faa,
        0x71f5271efa71ea371e4c71df571d9f71d4971cf471c9f71c4b71bf771ba371b5,
        0x071afd71aaa71a5871a07719b57196571914718c47187471825717d671787717,
        0x39716eb7169d7165071603715b67156a7151e714d2714877143c713f2713a771,
        0x35e71314712cb7128271239711f1711a97116171119710d27108c7104570fff7,
        0x0fb970f7370f2e70ee970ea470e5f70e1b70dd770d9470d5070d0d70cca70c87,
        0x70c4570c0370bc170b8070b3e70afd70abd70a7c70a3c709fc709bc7097d7093,
        0xd708fe708bf708817084370804707c7707897074c7070f706d27069570658706,
        0x1c705e0705a4705697052d704f2704b77047d7044270408703ce703947035a70,
        0x321702e8702af702767023d70205701cd701957015d70125700ee700b7700807,
        0x0049700126ffdc6ffa56ff6f6ff396ff046fece6fe996fe646fe2f6fdfa6fdc5,
        0x6fd916fd5d6fd286fcf56fcc16fc8d6fc5a6fc276fbf46fbc16fb8e6fb5c6fb2,
        0x96faf76fac56fa936fa616fa306f9fe6f9cd6f99c6f96b6f93a6f90a6f8d96f8,
        0xa96f8796f8496f8196f7ea6f7ba6f78b6f75c6f72d6f6fe6f6cf6f6a06f6726f,
        0x6446f6156f5e76f5ba6f58c6f55e6f5316f5046f4d66f4a96f47c6f4506f4236,
        0xf3f76f3ca6f39e6f3726f3466f31a6f2ef6f2c36f2986f26d6f2426f2176f1ec,
        0x6f1c16f1966f16c6f1426f1176f0ed6f0c36f09a6f0706f0466f01d6eff36efc,
        0xa6efa16ef786ef4f6ef276eefe6eed66eead6ee856ee5d6ee356ee0d6ede56ed,
        0xbe6ed966ed6f6ed476ed206ecf96ecd26ecab6ec856ec5e6ec376ec116ebeb6e,
        0xbc56eb9f6eb796eb536eb2d6eb076eae26eabd6ea976ea726ea4d6ea286ea036,
        0xe9de6e9ba6e9956e9716e94c6e9286e9046e8e06e8bc6e8986e8746e8516e82d,
        0x6e80a6e7e76e7c36e7a06e77d6e75a6e7376e7156e6f26e6cf6e6ad6e68b6e66,
        0x86e6466e6246e6026e5e06e5bf6e59d6e57b6e55a6e5396e5176e4f66e4d56e4,
        0xb46e4936e4726e4516e4316e4106e3f06e3cf6e3af6e38f6e36f6e34f6e32f6e,
        0x30f6e2ef6e2cf6e2b06e2906e2716e2526e2326e2136e1f46e1d56e1b66e1976,
        0xe1796e15a6e13b6e11d6e0ff6e0e06e0c26e0a46e0866e0686e04a6e02c6e00e,
        0x6dff16dfd36dfb66df986df7b6df5e6df416df246df076deea6decd6deb06de9,
        0x36de776de5a6de3e6de216de056dde96ddcd6ddb16dd956dd796dd5d6dd416dd,
        0x266dd0a6dcee6dcd36dcb86dc9c6dc816dc666dc4b6dc306dc156dbfa6dbdf6d,
        0xbc56dbaa6db8f6db756db5a6db406db266db0c6daf16dad76dabd6daa46da8a6,
        0xda706da566da3d6da236da0a6d9f06d9d76d9be6d9a46d98b6d9726d9596d940,
        0x6d9276d90f6d8f66d8dd6d8c56d8ac6d8946d87b6d8636d84b6d8336d81a6d80,
        0x26d7ea6d7d36d7bb6d7a36d78b6d7746d75c6d7456d72d6d7166d6fe6d6e76d6,
        0xd06d6b96d6a26d68b6d6746d65d6d6466d6306d6196d6026d5ec6d5d56d5bf6d,
        0x5a96d5926d57c6d5666d5506d53a6d5246d50e6d4f86d4e26d4cd6d4b76d4a16,
        0xd48c6d4766d4616d44c6d4366d4216d40c6d3f76d3e26d3cd6d3b86d3a36d38e,
        0x6d37a6d3656d3506d33c6d3276d3136d2ff6d2ea6d2d66d2c26d2ae6d29a6d28,
        0x66d2726d25e6d24a6d2366d2236d20f6d1fb6d1e86d1d46d1c16d1ad6d19a6d1,
        0x876d1746d1616d14e6d13b6d1286d1156d1026d0ef6d0dc6d0ca6d0b76d0a56d,
        0x0926d0806d06d6d05b6d0496d0366d0246d0126d0006cfee6cfdc6cfca6cfb96,
        0xcfa76cf956cf836cf726cf606cf4f6cf3d6cf2c6cf1b6cf0a6cef86cee76ced6,
        0x6cec56ceb46cea36ce926ce816ce716ce606ce4f6ce3f6ce2e6ce1e6ce0d6cdf,
        0xd6cded6cddc6cdcc6cdbc6cdac6cd9c6cd8c6cd7c6cd6c6cd5c6cd4c6cd3d6cd,
        0x2d6cd1d6cd0e6ccfe6ccef6ccdf6ccd06ccc16ccb26cca26cc936cc846cc756c,
        0xc666cc576cc486cc396cc2b6cc1c6cc0d6cbff6cbf06cbe26cbd36cbc56cbb66,
        0xcba86cb9a6cb8c6cb7e6cb706cb626cb546cb466cb386cb2a6cb1c6cb0e6cb01,
        0x6caf36cae66cad86cacb6cabd6cab06caa36ca956ca886ca7b6ca6e6ca616ca5,
        0x46ca476ca3a6ca2d6ca206ca146ca076c9fa6c9ee6c9e16c9d56c9c86c9bc6c9,
        0xb06c9a36c9976c98b6c97f6c9736c9676c95b6c94f6c9436c9376c92c6c9206c,
        0x9146c9096c8fd6c8f16c8e66c8db6c8cf6c8c46c8b96c8ae6c8a26c8976c88c6,
        0xc8816c8766c86b6c8616c8566c84b6c8406c8366c82b6c8216c8166c80c6c801,
        0x6c7f76c7ed6c7e36c7d86c7ce6c7c46c7ba6c7b06c7a66c79c6c7936c7896c77,
        0xf6c7756c76c6c7626c7596c74f6c7466c73c6c7336c72a6c7216c7186c70e6c7,
        0x056c6fc6c6f36c6ea6c6e26c6d96c6d06c6c76c6bf6c6b66c6ae6c6a56c69d6c,
        0x6946c68c6c6846c67b6c6736c66b6c6636c65b6c6536c64b6c6436c63b6c6346,
        0xc62c6c6246c61c6c6156c60d6c6066c5ff6c5f76c5f06c5e96c5e16c5da6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b06c5aa6c5a36c59c6c5956c58f6c5886c5826c57,
        0xb6c5756c56f6c5686c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2c6c5276c5216c51c6c5166c5106c50b6c5066c5006c4fb6c4f66c4f16c4ec6c,
        0x4e66c4e16c4dc6c4d86c4d36c4ce6c4c96c4c46c4c06c4bb6c4b76c4b26c4ae6,
        0xc4a96c4a56c4a16c49d6c4986c4946c4906c48c6c4886c4856c4816c47d6c479,
        0x6c4766c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 202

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
        checkHeight grid (reachTick 145 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 202 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 202 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 202 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 202 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 202 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 202 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P202
