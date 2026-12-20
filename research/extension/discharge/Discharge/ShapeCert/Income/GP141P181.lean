import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fe753f9753f1753e5753d5753c3753ad753947537775357753347530,
        0xf752e6752b97528a7525875223751ec751b17517475134750f2750ad75065750,
        0x1c74fd074f8174f3174ede74e8a74e3374ddb74d8174d2574cc774c6874c0774,
        0xba474b4174adb74a7574a0d749a47493a748cf74863747f67478874719746a97,
        0x4638745c774556744e374470743fc74388743137429e74229741b37413d740c7,
        0x7405073fda73f6373eeb73e7473dfd73d8573d0e73c9673c1f73ba773b3073ab,
        0x873a41739ca73952738db73865737ee73777737017368b736157359f73529734,
        0xb47343f733cb73356732e27326e731fb7318773114730a27303072fbe72f4c72,
        0xedb72e6a72df972d8972d1972caa72c3b72bcc72b5e72af072a8372a15729a97,
        0x293c728d072865727fa7278f72725726bb72651725e87257f72517724af72447,
        0x723e07237a72313722ad72248721e37217e7211a720b67205271fef71f8c71f2,
        0xa71ec871e6671e0571da571d4471ce471c8571c2571bc771b6871b0a71aad71a,
        0x4f719f2719967193a718de7188371828717cd7177371719716bf716667160d71,
        0x5b57155d71505714ad7145671400713a971353712fe712a871253711ff711ab7,
        0x115771103710b07105d7100a70fb870f6670f1470ec370e7270e2170dd170d81,
        0x70d3170ce270c9370c4470bf570ba770b5970b0c70abe70a7170a25709d87098,
        0xc70941708f5708aa7085f70814707ca7078070736706ec706a37065a70611705,
        0xc97058170539704f1704aa704637041c703d67038f7034970304702be7027970,
        0x234701ef701aa7016670122700de7009b70058700156ffd26ff8f6ff4d6ff0b6,
        0xfec96fe876fe466fe056fdc46fd836fd436fd036fcc36fc836fc436fc046fbc5,
        0x6fb866fb476fb096facb6fa8d6fa4f6fa116f9d46f9976f95a6f91d6f8e06f8a,
        0x46f8686f82c6f7f06f7b56f77a6f73e6f7036f6c96f68e6f6546f61a6f5e06f5,
        0xa66f56c6f5336f4fa6f4c16f4886f4506f4176f3df6f3a76f36f6f3376f3006f,
        0x2c86f2916f25a6f2236f1ed6f1b66f1806f14a6f1146f0de6f0a96f0736f03e6,
        0xf0096efd46ef9f6ef6b6ef376ef026eece6ee9a6ee676ee336ee006edcc6ed99,
        0x6ed666ed346ed016ecce6ec9c6ec6a6ec386ec066ebd46eba36eb726eb406eb0,
        0xf6eade6eaae6ea7d6ea4c6ea1c6e9ec6e9bc6e98c6e95c6e92d6e8fd6e8ce6e8,
        0x9f6e8706e8416e8126e7e36e7b56e7876e7586e72a6e6fc6e6cf6e6a16e6736e,
        0x6466e6196e5ec6e5bf6e5926e5656e5386e50c6e4e06e4b36e4876e45b6e4306,
        0xe4046e3d86e3ad6e3826e3566e32b6e3006e2d66e2ab6e2806e2566e22c6e201,
        0x6e1d76e1ad6e1846e15a6e1306e1076e0dd6e0b46e08b6e0626e0396e0106dfe,
        0x86dfbf6df976df6e6df466df1e6def66dece6dea76de7f6de576de306de096dd,
        0xe16ddba6dd936dd6d6dd466dd1f6dcf96dcd26dcac6dc866dc5f6dc396dc146d,
        0xbee6dbc86dba26db7d6db586db326db0d6dae86dac36da9e6da796da556da306,
        0xda0c6d9e76d9c36d99f6d97b6d9576d9336d90f6d8eb6d8c86d8a46d8816d85e,
        0x6d83b6d8176d7f46d7d16d7af6d78c6d7696d7476d7246d7026d6e06d6be6d69,
        0xc6d67a6d6586d6366d6146d5f36d5d16d5b06d58e6d56d6d54c6d52b6d50a6d4,
        0xe96d4c86d4a76d4876d4666d4466d4256d4056d3e56d3c56d3a56d3856d3656d,
        0x3456d3266d3066d2e66d2c76d2a86d2886d2696d24a6d22b6d20c6d1ed6d1cf6,
        0xd1b06d1916d1736d1546d1366d1186d0fa6d0db6d0bd6d09f6d0826d0646d046,
        0x6d0286d00b6cfed6cfd06cfb36cf966cf786cf5b6cf3e6cf216cf056cee86cec,
        0xb6ceae6ce926ce756ce596ce3d6ce206ce046cde86cdcc6cdb06cd946cd796cd,
        0x5d6cd416cd266cd0a6ccef6ccd36ccb86cc9d6cc826cc676cc4c6cc316cc166c,
        0xbfb6cbe16cbc66cbab6cb916cb776cb5c6cb426cb286cb0e6caf46cada6cac06,
        0xcaa66ca8c6ca726ca596ca3f6ca266ca0c6c9f36c9da6c9c06c9a76c98e6c975,
        0x6c95c6c9436c92b6c9126c8f96c8e16c8c86c8b06c8976c87f6c8676c84e6c83,
        0x66c81e6c8066c7ee6c7d66c7be6c7a76c78f6c7776c7606c7486c7316c71a6c7,
        0x026c6eb6c6d46c6bd6c6a66c68f6c6786c6616c64a6c6346c61d6c6066c5f06c,
        0x5d96c5c36c5ad6c5966c5806c56a6c5546c53e6c5286c5126c4fc6c4e66c4d16,
        0xc4bb6c4a56c4906c47a6c4656c4506c43a6c4256c4106c3fb6c3e66c3d16c3bc,
        0x6c3a76c3926c37d6c3696c3546c3406c32b6c3176c3026c2ee6c2da6c2c56c2b,
        0x16c29d6c2896c2756c2616c24d6c23a6c2266c2126c1ff6c1eb6c1d76c1c46c1,
        0xb16c19d6c18a6c1776c1646c1516c13d6c12b6c1186c1056c0f26c0df6c0cc6c,
        0x0ba6c0a76c0956c0826c0706c05d6c04b6c0396c0276c0156c0026bff06bfde6,
        0xbfcd6bfbb6bfa96bf976bf856bf746bf626bf516bf3f6bf2e6bf1c6bf0b6befa,
        0x6bee96bed86bec76beb66bea56be946be836be726be616be516be406be2f6be1,
        0xf6be0e6bdfe6bded6bddd6bdcd6bdbd6bdad6bd9c6bd8c6bd7c6bd6c6bd5d6bd,
        0x4d6bd3d6bd2d6bd1e6bd0e6bcfe6bcef6bcdf6bcd06bcc16bcb16bca26bc936b,
        0xc846bc756bc666bc576bc486bc396bc2a6bc1b6bc0d6bbfe6bbef6bbe16bbd26,
        0xbbc46bbb66bba76bb996bb8b6bb7c6bb6e6bb606bb526bb446bb366bb286bb1b,
        0x6bb0d6baff6baf26bae46bad66bac96babb6baae6baa16ba936ba866ba796ba6,
        0xc6ba5f6ba526ba456ba386ba2b6ba1e6ba116ba056b9f86b9eb6b9df6b9d26b9,
        0xc66b9b96b9ad6b9a16b9946b9886b97c6b9706b9646b9586b94c6b9406b9346b,
        0x9286b91d6b9116b9056b8fa6b8ee6b8e36b8d76b8cc6b8c06b8b56b8aa6b89f6,
        0xb8946b8896b87e6b8736b8686b85d6b8526b8476b83c6b8326b8276b81d6b812,
        0x6b8086b7fd6b7f36b7e96b7de6b7d46b7ca6b7c06b7b66b7ac6b7a26b7986b78,
        0xe6b7846b77b6b7716b7676b75e6b7546b74b6b7416b7386b72e6b7256b71c6b7,
        0x136b70a6b7016b6f76b6ef6b6e66b6dd6b6d46b6cb6b6c26b6ba6b6b16b6a96b,
        0x6a06b6986b68f6b6876b67f6b6766b66e6b6666b65e6b6566b64e6b6466b63e6,
        0xb6366b62e6b6276b61f6b6176b6106b6086b6016b5f96b5f26b5eb6b5e36b5dc,
        0x6b5d56b5ce6b5c76b5c06b5b96b5b26b5ab6b5a46b59d6b5976b5906b58a6b58,
        0x36b57d6b5766b5706b5696b5636b55d6b5576b5516b54b6b5456b53f6b5396b5,
        0x336b52d6b5276b5226b51c6b5166b5116b50b6b5066b5016b4fb6b4f66b4f16b,
        0x4ec6b4e76b4e26b4dd6b4d86b4d36b4ce6b4c96b4c46b4c06b4bb6b4b76b4b26,
        0xb4ae6b4a96b4a56b4a16b49c6b4986b4946b4906b48c6b4886b4846b4806b47c,
        0x6b4796b4756b4716b46e6b46a6b4676b4636b4606b45d6b45a6b4566b4536b45,
        0x06b44d6b44a6b4476b4456b4426b43f6b43c6b43a6b4376b4356b4326b4306b4,
        0x2d6b42b6b4296b4276b4256b4236b4216b41f6b41d6b41b6b4196b4186b4166b,
        0x4146b4136b4116b4106b40f6b40d6b40c6b40b6b40a6b4096b4086b4076b4066,
        0xb4056b4046b4046b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753ff753fc753f5753eb753dd753cc753b8753a075385753677534675321752f,
        0xa752cf752a2752717523e75207751ce751927515475113750cf750897504074f,
        0xf674fa874f5974f0874eb474e5e74e0774dae74d5374cf674c9774c3774bd574,
        0xb7274b0e74aa874a41749d97496f74904748997482c747bf74750746e1746717,
        0x46007458e7451c744a974436743c27434e742d974264741ee74178741027408b,
        0x7401573f9e73f2773eb073e3873dc173d4973cd273c5a73be373b6b73af473a7,
        0xc73a057398e73917738a073829737b27373c736c673650735da73564734ef734,
        0x7a73405733907331c732a873234731c17314e730db7306972ff672f8572f1372,
        0xea272e3172dc172d5172ce272c7272c0472b9572b2772ab972a4c729df729727,
        0x29067289a7282f727c47275a726ef726867261c725b37254b724e37247b72414,
        0x723ad72346722e07227a72215721b07214c720e7720847202071fbd71f5b71ef,
        0x971e9771e3671dd571d7471d1471cb471c5571bf671b9771b3971adb71a7e71a,
        0x21719c4719687190c718b071855717fa717a071746716ec7169271639715e171,
        0x58971531714d9714827142b713d47137e71328712d37127e71229711d5711807,
        0x112d710d9710867103370fe170f8f70f3d70eec70e9a70e4a70df970da970d59,
        0x70d0970cba70c6b70c1d70bce70b8070b3270ae570a9870a4b709ff709b27096,
        0x67091b708cf7088470839707ef707a57075b70711706c87067f70636705ed705,
        0xa57055d70515704ce7048670440703f9703b27036c70326702e17029b7025670,
        0x211701cd701887014470100700bd70079700366fff36ffb06ff6e6ff2c6feea6,
        0xfea86fe676fe256fde46fda46fd636fd236fce36fca36fc636fc246fbe46fba5,
        0x6fb676fb286faea6faac6fa6e6fa306f9f36f9b56f9786f93b6f8ff6f8c26f88,
        0x66f84a6f80e6f7d36f7976f75c6f7216f6e66f6ab6f6716f6376f5fd6f5c36f5,
        0x896f5506f5166f4dd6f4a46f46c6f4336f3fb6f3c36f38b6f3536f31b6f2e46f,
        0x2ad6f2766f23f6f2086f1d26f19b6f1656f12f6f0f96f0c46f08e6f0596f0246,
        0xefef6efba6ef856ef516ef1c6eee86eeb46ee806ee4d6ee196ede66edb36ed80,
        0x6ed4d6ed1a6ece86ecb56ec836ec516ec1f6ebed6ebbc6eb8a6eb596eb286eaf,
        0x76eac66ea956ea656ea346ea046e9d46e9a46e9746e9446e9156e8e56e8b66e8,
        0x876e8586e8296e7fb6e7cc6e79e6e76f6e7416e7136e6e56e6b86e68a6e65d6e,
        0x62f6e6026e5d56e5a86e57b6e54f6e5226e4f66e4ca6e49d6e4716e4466e41a6,
        0xe3ee6e3c36e3976e36c6e3416e3166e2eb6e2c06e2966e26b6e2416e2176e1ec,
        0x6e1c26e1996e16f6e1456e11c6e0f26e0c96e0a06e0776e04e6e0256dffc6dfd,
        0x36dfab6df836df5a6df326df0a6dee26deba6de936de6b6de446de1c6ddf56dd,
        0xce6dda76dd806dd596dd326dd0c6dce56dcbf6dc996dc736dc4c6dc266dc016d,
        0xbdb6dbb56db906db6a6db456db206dafb6dad66dab16da8c6da676da426da1e6,
        0xd9f96d9d56d9b16d98d6d9696d9456d9216d8fd6d8da6d8b66d8936d86f6d84c,
        0x6d8296d8066d7e36d7c06d79d6d77b6d7586d7366d7136d6f16d6cf6d6ad6d68,
        0xb6d6696d6476d6256d6036d5e26d5c06d59f6d57e6d55c6d53b6d51a6d4f96d4,
        0xd86d4b86d4976d4766d4566d4366d4156d3f56d3d56d3b56d3956d3756d3556d,
        0x3356d3166d2f66d2d76d2b76d2986d2796d25a6d23b6d21c6d1fd6d1de6d1bf6,
        0xd1a16d1826d1646d1456d1276d1096d0eb6d0cc6d0ae6d0916d0736d0556d037,
        0x6d01a6cffc6cfdf6cfc16cfa46cf876cf6a6cf4d6cf306cf136cef66ced96ceb,
        0xd6cea06ce846ce676ce4b6ce2f6ce126cdf66cdda6cdbe6cda26cd876cd6b6cd,
        0x4f6cd346cd186ccfd6cce16ccc66ccab6cc8f6cc746cc596cc3e6cc246cc096c,
        0xbee6cbd36cbb96cb9e6cb846cb696cb4f6cb356cb1b6cb016cae76cacd6cab36,
        0xca996ca7f6ca666ca4c6ca336ca196ca006c9e66c9cd6c9b46c99b6c9826c969,
        0x6c9506c9376c91e6c9066c8ed6c8d46c8bc6c8a36c88b6c8736c85a6c8426c82,
        0xa6c8126c7fa6c7e26c7ca6c7b36c79b6c7836c76c6c7546c73d6c7256c70e6c6,
        0xf76c6df6c6c86c6b16c69a6c6836c66c6c6566c63f6c6286c6126c5fb6c5e56c,
        0x5ce6c5b86c5a16c58b6c5756c55f6c5496c5336c51d6c5076c4f16c4db6c4c66,
        0xc4b06c49b6c4856c4706c45a6c4456c4306c41a6c4056c3f06c3db6c3c66c3b1,
        0x6c39d6c3886c3736c35e6c34a6c3356c3216c30c6c2f86c2e46c2d06c2bb6c2a,
        0x76c2936c27f6c26b6c2576c2436c2306c21c6c2086c1f56c1e16c1ce6c1ba6c1,
        0xa76c1946c1806c16d6c15a6c1476c1346c1216c10e6c0fb6c0e86c0d66c0c36c,
        0x0b06c09e6c08b6c0796c0676c0546c0426c0306c01e6c00b6bff96bfe76bfd56,
        0xbfc46bfb26bfa06bf8e6bf7d6bf6b6bf596bf486bf376bf256bf146bf036bef1,
        0x6bee06becf6bebe6bead6be9c6be8b6be7a6be6a6be596be486be386be276be1,
        0x76be066bdf66bde56bdd56bdc56bdb56bda46bd946bd846bd746bd656bd556bd,
        0x456bd356bd256bd166bd066bcf76bce76bcd86bcc86bcb96bcaa6bc9b6bc8b6b,
        0xc7c6bc6d6bc5e6bc4f6bc406bc326bc236bc146bc056bbf76bbe86bbda6bbcb6,
        0xbbbd6bbae6bba06bb926bb846bb756bb676bb596bb4b6bb3d6bb2f6bb226bb14,
        0x6bb066baf86baeb6badd6bad06bac26bab56baa76ba9a6ba8d6ba806ba726ba6,
        0x56ba586ba4b6ba3e6ba316ba246ba186ba0b6b9fe6b9f26b9e56b9d86b9cc6b9,
        0xbf6b9b36b9a76b99a6b98e6b9826b9766b96a6b95e6b9526b9466b93a6b92e6b,
        0x9226b9176b90b6b8ff6b8f46b8e86b8dd6b8d16b8c66b8bb6b8b06b8a46b8996,
        0xb88e6b8836b8786b86d6b8626b8576b84d6b8426b8376b82c6b8226b8176b80d,
        0x6b8026b7f86b7ee6b7e36b7d96b7cf6b7c56b7bb6b7b16b7a76b79d6b7936b78,
        0x96b77f6b7766b76c6b7626b7596b74f6b7466b73c6b7336b72a6b7216b7176b7,
        0x0e6b7056b6fc6b6f36b6ea6b6e16b6d86b6d06b6c76b6be6b6b56b6ad6b6a46b,
        0x69c6b6936b68b6b6836b67a6b6726b66a6b6626b65a6b6526b64a6b6426b63a6,
        0xb6326b62a6b6236b61b6b6136b60c6b6046b5fd6b5f66b5ee6b5e76b5e06b5d9,
        0x6b5d16b5ca6b5c36b5bc6b5b56b5ae6b5a86b5a16b59a6b5936b58d6b5866b58,
        0x06b5796b5736b56d6b5666b5606b55a6b5546b54e6b5486b5426b53c6b5366b5,
        0x306b52a6b5256b51f6b5196b5146b50e6b5096b5036b4fe6b4f96b4f36b4ee6b,
        0x4e96b4e46b4df6b4da6b4d56b4d06b4cc6b4c76b4c26b4bd6b4b96b4b46b4b06,
        0xb4ab6b4a76b4a36b49e6b49a6b4966b4926b48e6b48a6b4866b4826b47e6b47b,
        0x6b4776b4736b4706b46c6b4696b4656b4626b45e6b45b6b4586b4556b4526b44,
        0xf6b44c6b4496b4466b4436b4406b43e6b43b6b4386b4366b4336b4316b42f6b4,
        0x2c6b42a6b4286b4266b4246b4226b4206b41e6b41c6b41a6b4186b4176b4156b,
        0x4146b4126b4116b40f6b40e6b40d6b40c6b40a6b4096b4086b4076b4066b4066,
        0xb4056b4046b4036b4036b4026b4026b4016b4016b4016b4006b4006b4006b400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 141 181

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
        checkHeight grid (reachTick 141 181) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 141 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 141 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 141 181 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 141 181 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 141 181 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP141P181
