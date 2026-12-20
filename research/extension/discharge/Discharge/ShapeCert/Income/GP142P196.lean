import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P196

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000078ff778fdb78fad78f6e78f1c78ebc78e4978dc878d3878c9a78bee78b3,
        0x778a75789a8788d0787f17870a7861c785277842c7832d7822b781247801977f,
        0x0d77dff77cef77bde77acb779b9778a777795776827757277461773527724477,
        0x1377702c76f2276e1a76d1376c0f76b0d76a0c7690d76811767177661f765287,
        0x64347634276253761657607a75f9175ea975dc475ce275c0175b2275a467596b,
        0x75893757bc756e8756167554575476753aa752df752167514f7508a74fc674f0,
        0x574e4474d8674cca74c0f74b5674a9e749e87493474881747d07472074672745,
        0xc57451a74470743c7743207427a741d6741337409173ff173f5273eb473e1773,
        0xd7c73ce273c4973bb173b1b73a85739f17395e738cb7383a737ab7371c7368e7,
        0x360173575734eb73461733d873350732c973243731be7313a730b77303572fb3,
        0x72f3372eb372e3472db672d3972cbd72c4172bc772b4d72ad472a5b729e47296,
        0xd728f7728817280d7279972726726b372641725d072560724f07248172413723,
        0xa572338722cb72260721f47218a72120720b67204e71fe571f7e71f1771eb071,
        0xe4a71de571d8071d1c71cb871c5571bf371b9171b2f71ace71a6e71a0d719ae7,
        0x194f718f07189271835717d87177b7171f716c4716687160e715b37155a71500,
        0x714a77144f713f77139f71348712f17129b71245711ef7119a71146710f17109,
        0xd7104a70ff770fa470f5170eff70eae70e5d70e0c70dbb70d6b70d1b70ccc70c,
        0x7d70c2e70be070b9270b4470af770aaa70a5d70a11709c57097a7092e708e370,
        0x8997084e70804707ba7077170728706df706977064f70607705bf70578705317,
        0x04ea704a47045e70418703d27038d7034870303702bf7027b70237701f3701b0,
        0x7016d7012a700e7700a570063700216ffe06ff9e6ff5d6ff1d6fedc6fe9c6fe5,
        0xc6fe1c6fddd6fd9d6fd5e6fd1f6fce16fca26fc646fc266fbe96fbab6fb6e6fb,
        0x316faf46fab86fa7c6fa3f6fa046f9c86f98d6f9516f9166f8db6f8a16f8676f,
        0x82c6f7f26f7b96f77f6f7466f70d6f6d46f69b6f6626f62a6f5f26f5ba6f5826,
        0xf54b6f5136f4dc6f4a56f46e6f4386f4016f3cb6f3956f35f6f3296f2f46f2bf,
        0x6f2896f2546f2206f1eb6f1b76f1826f14e6f11a6f0e76f0b36f0806f04c6f01,
        0x96efe66efb46ef816ef4f6ef1d6eeea6eeb96ee876ee556ee246edf26edc16ed,
        0x906ed606ed2f6ecff6ecce6ec9e6ec6e6ec3e6ec0e6ebdf6ebaf6eb806eb516e,
        0xb226eaf36eac56ea966ea686ea396ea0b6e9dd6e9b06e9826e9546e9276e8fa6,
        0xe8cd6e8a06e8736e8466e81a6e7ed6e7c16e7956e7696e73d6e7116e6e56e6ba,
        0x6e68e6e6636e6386e60d6e5e26e5b86e58d6e5636e5386e50e6e4e46e4ba6e49,
        0x06e4676e43d6e4136e3ea6e3c16e3986e36f6e3466e31d6e2f56e2cc6e2a46e2,
        0x7c6e2536e22b6e2046e1dc6e1b46e18c6e1656e13e6e1176e0ef6e0c86e0a26e,
        0x07b6e0546e02e6e0076dfe16dfbb6df956df6f6df496df236defd6ded86deb26,
        0xde8d6de686de436de1e6ddf96ddd46ddaf6dd8a6dd666dd426dd1d6dcf96dcd5,
        0x6dcb16dc8d6dc696dc466dc226dbff6dbdb6dbb86db956db726db4f6db2c6db0,
        0x96dae66dac46daa16da7f6da5c6da3a6da186d9f66d9d46d9b26d9906d96f6d9,
        0x4d6d92c6d90a6d8e96d8c86d8a76d8866d8656d8446d8236d8036d7e26d7c26d,
        0x7a16d7816d7616d7416d7216d7016d6e16d6c16d6a16d6826d6626d6436d6246,
        0xd6046d5e56d5c66d5a76d5886d56a6d54b6d52c6d50e6d4ef6d4d16d4b26d494,
        0x6d4766d4586d43a6d41c6d3fe6d3e16d3c36d3a56d3886d36b6d34d6d3306d31,
        0x36d2f66d2d96d2bc6d29f6d2826d2656d2496d22c6d2106d1f36d1d76d1bb6d1,
        0x9f6d1836d1676d14b6d12f6d1136d0f76d0dc6d0c06d0a56d0896d06e6d0536d,
        0x0386d01d6d0026cfe76cfcc6cfb16cf966cf7c6cf616cf476cf2c6cf126cef86,
        0xcedd6cec36cea96ce8f6ce756ce5b6ce426ce286ce0e6cdf56cddb6cdc26cda8,
        0x6cd8f6cd766cd5d6cd446cd2b6cd126ccf96cce06ccc76ccaf6cc966cc7e6cc6,
        0x56cc4d6cc346cc1c6cc046cbec6cbd46cbbc6cba46cb8c6cb746cb5c6cb456cb,
        0x2d6cb166cafe6cae76cad06cab86caa16ca8a6ca736ca5c6ca456ca2e6ca176c,
        0xa016c9ea6c9d36c9bd6c9a66c9906c97a6c9636c94d6c9376c9216c90b6c8f56,
        0xc8df6c8c96c8b36c89e6c8886c8726c85d6c8476c8326c81d6c8076c7f26c7dd,
        0x6c7c86c7b36c79e6c7896c7746c75f6c74a6c7366c7216c70d6c6f86c6e46c6c,
        0xf6c6bb6c6a76c6936c67f6c66a6c6566c6436c62f6c61b6c6076c5f36c5e06c5,
        0xcc6c5b96c5a56c5926c57e6c56b6c5586c5456c5316c51e6c50b6c4f86c4e66c,
        0x4d36c4c06c4ad6c49b6c4886c4756c4636c4516c43e6c42c6c41a6c4076c3f56,
        0xc3e36c3d16c3bf6c3ad6c39b6c38a6c3786c3666c3556c3436c3316c3206c30f,
        0x6c2fd6c2ec6c2db6c2ca6c2b86c2a76c2966c2856c2756c2646c2536c2426c23,
        0x16c2216c2106c2006c1ef6c1df6c1cf6c1be6c1ae6c19e6c18e6c17e6c16e6c1,
        0x5e6c14e6c13e6c12e6c11e6c10f6c0ff6c0ef6c0e06c0d06c0c16c0b26c0a26c,
        0x0936c0846c0756c0666c0576c0486c0396c02a6c01b6c00c6bffd6bfef6bfe06,
        0xbfd26bfc36bfb56bfa66bf986bf896bf7b6bf6d6bf5f6bf516bf436bf356bf27,
        0x6bf196bf0b6befd6bef06bee26bed46bec76beb96beac6be9f6be916be846be7,
        0x76be696be5c6be4f6be426be356be286be1b6be0f6be026bdf56bde86bddc6bd,
        0xcf6bdc36bdb66bdaa6bd9e6bd916bd856bd796bd6d6bd616bd556bd496bd3d6b,
        0xd316bd256bd196bd0d6bd026bcf66bceb6bcdf6bcd46bcc86bcbd6bcb26bca66,
        0xbc9b6bc906bc856bc7a6bc6f6bc646bc596bc4e6bc436bc396bc2e6bc236bc19,
        0x6bc0e6bc046bbf96bbef6bbe46bbda6bbd06bbc66bbbc6bbb26bba86bb9e6bb9,
        0x46bb8a6bb806bb766bb6d6bb636bb596bb506bb466bb3d6bb336bb2a6bb216bb,
        0x186bb0e6bb056bafc6baf36baea6bae16bad86bacf6bac76babe6bab56baad6b,
        0xaa46ba9c6ba936ba8b6ba826ba7a6ba726ba6a6ba616ba596ba516ba496ba416,
        0xba396ba326ba2a6ba226ba1a6ba136ba0b6ba046b9fc6b9f56b9ed6b9e66b9df,
        0x6b9d86b9d16b9c96b9c26b9bb6b9b46b9ae6b9a76b9a06b9996b9936b98c6b98,
        0x56b97f6b9786b9726b96c6b9656b95f6b9596b9536b94d6b9466b9416b93b6b9,
        0x356b92f6b9296b9236b91e6b9186b9136b90d6b9086b9026b8fd6b8f86b8f26b,
        0x8ed6b8e86b8e36b8de6b8d96b8d46b8cf6b8ca6b8c66b8c16b8bc6b8b86b8b36,
        0xb8af6b8aa6b8a66b8a26b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b8796b8766b8726b86e6b86b6b8676b8646b8616b85d6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x78ffb78fe978fc478f8d78f4578eec78e8278e0878d8078ce978c4478b9278ad,
        0x678a0e7893b788607877d78692785a0784a9783ac782ab781a67809e77f9277e,
        0x8577d7677c6577b5477a417792f7781c7770a775f9774e8773d8772ca771bc77,
        0x0b076fa676e9d76d9576c9076b8d76a8b7698c7688e767937669a765a3764ad7,
        0x63ba762ca761db760ef7600475f1c75e3675d5275c7175b9175ab3759d8758fe,
        0x75827757527567e755ad754dd7540f753447527a751b2750ec7502774f6574ea,
        0x474de574d2874c6c74bb274af974a437498e748da7482874777746c87461b745,
        0x6f744c47441b74373742cd7422874184740e27404173fa173f0373e6573dc973,
        0xd2f73c9573bfd73b6673ad073a3b739a77391473883737f273763736d4736477,
        0x35bb73530734a57341c733947330c73286732017317c730f87307672ff472f73,
        0x72ef372e7472df572d7872cfb72c7f72c0472b8a72b1072a9772a1f729a87293,
        0x2728bc72847727d37275f726ec7267a726097259872528724b97244a723dc723,
        0x6e72301722957222a721bf72155720eb720827201971fb171f4a71ee371e7d71,
        0xe1871db371d4e71cea71c8771c2471bc171b6071afe71a9e71a3d719de7197e7,
        0x1920718c17186471806717a97174d716f1716967163b715e0715867152d714d4,
        0x7147b71423713cb713737131c712c6712707121a711c5711707111b710c77107,
        0x37102070fcd70f7b70f2870ed770e8570e3470de370d9370d4370cf470ca470c,
        0x5670c0770bb970b6b70b1e70ad070a8470a37709eb7099f7095470909708be70,
        0x87370829707df707967074c70704706bb706737062b705e37059b705547050d7,
        0x04c7704817043b703f5703b07036a70326702e17029d7025970215701d17018e,
        0x7014b70109700c67008470042700006ffbf6ff7e6ff3d6fefc6febc6fe7c6fe3,
        0xc6fdfc6fdbd6fd7e6fd3f6fd006fcc26fc836fc456fc086fbca6fb8d6fb506fb,
        0x136fad66fa9a6fa5d6fa216f9e66f9aa6f96f6f9346f8f96f8be6f8846f8496f,
        0x80f6f7d66f79c6f7626f7296f6f06f6b76f67f6f6466f60e6f5d66f59e6f5666,
        0xf52f6f4f86f4c16f48a6f4536f41c6f3e66f3b06f37a6f3446f30f6f2d96f2a4,
        0x6f26f6f23a6f2056f1d16f19c6f1686f1346f1006f0cd6f0996f0666f0336f00,
        0x06efcd6ef9a6ef686ef366ef036eed16eea06ee6e6ee3c6ee0b6edda6eda96ed,
        0x786ed476ed176ece66ecb66ec866ec566ec266ebf76ebc76eb986eb696eb3a6e,
        0xb0b6eadc6eaad6ea7f6ea506ea226e9f46e9c66e9996e96b6e93e6e9106e8e36,
        0xe8b66e8896e85c6e8306e8036e7d76e7ab6e77f6e7536e7276e6fb6e6d06e6a4,
        0x6e6796e64e6e6236e5f86e5cd6e5a26e5786e54d6e5236e4f96e4cf6e4a56e47,
        0xb6e4526e4286e3ff6e3d66e3ac6e3836e35a6e3326e3096e2e06e2b86e2906e2,
        0x676e23f6e2176e1f06e1c86e1a06e1796e1516e12a6e1036e0dc6e0b56e08e6e,
        0x0676e0416e01a6dff46dfce6dfa86df826df5c6df366df106deea6dec56dea06,
        0xde7a6de556de306de0b6dde66ddc16dd9d6dd786dd546dd2f6dd0b6dce76dcc3,
        0x6dc9f6dc7b6dc576dc346dc106dbed6dbc96dba66db836db606db3d6db1a6daf,
        0x86dad56dab26da906da6d6da4b6da296da076d9e56d9c36d9a16d9806d95e6d9,
        0x3c6d91b6d8fa6d8d96d8b76d8966d8756d8546d8346d8136d7f26d7d26d7b16d,
        0x7916d7716d7516d7316d7116d6f16d6d16d6b16d6926d6726d6536d6336d6146,
        0xd5f56d5d66d5b76d5986d5796d55a6d53c6d51d6d4fe6d4e06d4c26d4a36d485,
        0x6d4676d4496d42b6d40d6d3ef6d3d26d3b46d3976d3796d35c6d33f6d3216d30,
        0x46d2e76d2ca6d2ad6d2906d2746d2576d23b6d21e6d2026d1e56d1c96d1ad6d1,
        0x916d1756d1596d13d6d1216d1056d0ea6d0ce6d0b36d0976d07c6d0616d0456d,
        0x02a6d00f6cff46cfd96cfbe6cfa46cf896cf6e6cf546cf396cf1f6cf056ceea6,
        0xced06ceb66ce9c6ce826ce686ce4e6ce356ce1b6ce016cde86cdce6cdb56cd9c,
        0x6cd826cd696cd506cd376cd1e6cd056ccec6ccd46ccbb6cca26cc8a6cc716cc5,
        0x96cc416cc286cc106cbf86cbe06cbc86cbb06cb986cb806cb686cb516cb396cb,
        0x216cb0a6caf36cadb6cac46caad6ca966ca7e6ca676ca506ca3a6ca236ca0c6c,
        0x9f56c9df6c9c86c9b26c99b6c9856c96e6c9586c9426c92c6c9166c9006c8ea6,
        0xc8d46c8be6c8a86c8936c87d6c8686c8526c83d6c8276c8126c7fd6c7e76c7d2,
        0x6c7bd6c7a86c7936c77e6c76a6c7556c7406c72c6c7176c7026c6ee6c6da6c6c,
        0x56c6b16c69d6c6896c6746c6606c64c6c6396c6256c6116c5fd6c5e96c5d66c5,
        0xc26c5af6c59b6c5886c5756c5616c54e6c53b6c5286c5156c5026c4ef6c4dc6c,
        0x4c96c4b76c4a46c4916c47f6c46c6c45a6c4476c4356c4236c4116c3fe6c3ec6,
        0xc3da6c3c86c3b66c3a46c3936c3816c36f6c35d6c34c6c33a6c3296c3176c306,
        0x6c2f56c2e36c2d26c2c16c2b06c29f6c28e6c27d6c26c6c25b6c24a6c23a6c22,
        0x96c2196c2086c1f86c1e76c1d76c1c66c1b66c1a66c1966c1866c1766c1666c1,
        0x566c1466c1366c1266c1166c1076c0f76c0e86c0d86c0c96c0b96c0aa6c09b6c,
        0x08b6c07c6c06d6c05e6c04f6c0406c0316c0226c0136c0056bff66bfe76bfd96,
        0xbfca6bfbc6bfad6bf9f6bf916bf826bf746bf666bf586bf4a6bf3c6bf2e6bf20,
        0x6bf126bf046bef76bee96bedb6bece6bec06beb36bea56be986be8b6be7d6be7,
        0x06be636be566be496be3c6be2f6be226be156be086bdfc6bdef6bde26bdd66bd,
        0xc96bdbd6bdb06bda46bd976bd8b6bd7f6bd736bd676bd5b6bd4f6bd436bd376b,
        0xd2b6bd1f6bd136bd086bcfc6bcf06bce56bcd96bcce6bcc36bcb76bcac6bca16,
        0xbc956bc8a6bc7f6bc746bc696bc5e6bc536bc496bc3e6bc336bc296bc1e6bc13,
        0x6bc096bbfe6bbf46bbea6bbdf6bbd56bbcb6bbc16bbb76bbad6bba36bb996bb8,
        0xf6bb856bb7b6bb716bb686bb5e6bb556bb4b6bb426bb386bb2f6bb256bb1c6bb,
        0x136bb0a6bb016baf86baef6bae66badd6bad46bacb6bac26baba6bab16baa86b,
        0xaa06ba976ba8f6ba876ba7e6ba766ba6e6ba666ba5d6ba556ba4d6ba456ba3d6,
        0xba366ba2e6ba266ba1e6ba176ba0f6ba076ba006b9f96b9f16b9ea6b9e36b9db,
        0x6b9d46b9cd6b9c66b9bf6b9b86b9b16b9aa6b9a36b99d6b9966b98f6b9896b98,
        0x26b97c6b9756b96f6b9686b9626b95c6b9566b9506b94a6b9436b93e6b9386b9,
        0x326b92c6b9266b9216b91b6b9156b9106b90a6b9056b8ff6b8fa6b8f56b8f06b,
        0x8eb6b8e56b8e06b8db6b8d66b8d26b8cd6b8c86b8c36b8bf6b8ba6b8b56b8b16,
        0xb8ac6b8a86b8a46b89f6b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8786b8746b8706b86d6b8696b8666b8626b85f6b85c6b8596b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2d6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 196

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
        checkHeight grid (reachTick 142 196) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 196 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 196 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 196 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 196 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 196 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 196 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 196 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 196 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 196 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 196 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 196 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 196 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 196 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P196
