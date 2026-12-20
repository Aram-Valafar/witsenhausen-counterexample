import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P188

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000076ffb76fed76fd676fb676f8c76f5a76f1f76edb76e9076e3c76de076d7,
        0xd76d1276ca076c2876ba976b2576a9a76a0b76975768dc7683e7679b766f4766,
        0x4a7659d764ed7643976383762cb76210761547609675fd775f1675e5475d9175,
        0xccd75c0975b4475a7f759b9758f47582e75768756a2755dd75518754547538f7,
        0x52cc75209751467508474fc374f0374e4474d8574cc774c0b74b4f74a94749da,
        0x7492174869747b2746fc7464774593744e17442f7437f742cf7422174173740c,
        0x77401c73f7273ec973e2173d7b73cd573c3073b8d73aea73a49739a973909738,
        0x6b737ce7373273697735fd73563734cb734347339e7330973275731e27314f73,
        0x0be7302e72f9e72f1072e8272df672d6a72cdf72c5572bcc72b4472abc72a367,
        0x29b07292b728a772824727a2727207269f7261f725a072522724a472427723ab,
        0x7232f722b57223b721c172149720d17205a71fe371f6e71ef971e8471e1171d9,
        0xe71d2b71cb971c4871bd871b6871af971a8a71a1c719af71942718d67186a717,
        0xff717957172b716c271659715f17158971522714bc71456713f07138b7132771,
        0x2c37125f711fd7119a71138710d7710767101670fb670f5670ef770e9970e3b7,
        0x0ddd70d8070d2470cc870c6c70c1070bb670b5b70b0170aa870a4e709f67099d,
        0x70946708ee7089770840707ea707947073f706ea7069570641705ed705997054,
        0x6704f3704a17044f703fd703ac7035b7030a702ba7026a7021a701cb7017c701,
        0x2d700df70091700446fff76ffaa6ff5d6ff116fec56fe796fe2e6fde36fd986f,
        0xd4e6fd046fcba6fc716fc286fbdf6fb966fb4e6fb066fabe6fa776fa306f9e96,
        0xf9a26f95c6f9166f8d06f88b6f8466f8016f7bc6f7786f7346f6f06f6ad6f669,
        0x6f6266f5e36f5a16f55f6f51c6f4db6f4996f4586f4176f3d66f3956f3556f31,
        0x56f2d56f2966f2566f2176f1d86f19a6f15b6f11d6f0df6f0a16f0646f0266ef,
        0xe96efac6ef706ef336eef76eebb6ee7f6ee436ee086edcd6ed926ed576ed1d6e,
        0xce26eca86ec6e6ec346ebfb6ebc16eb886eb4f6eb176eade6eaa66ea6d6ea356,
        0xe9fe6e9c66e98f6e9576e9206e8e96e8b36e87c6e8466e8106e7da6e7a46e76e,
        0x6e7396e7046e6cf6e69a6e6656e6316e5fc6e5c86e5946e5606e52c6e4f96e4c,
        0x56e4926e45f6e42c6e3fa6e3c76e3956e3626e3306e2fe6e2cd6e29b6e26a6e2,
        0x386e2076e1d66e1a56e1756e1446e1146e0e46e0b46e0846e0546e0246dff56d,
        0xfc66df966df676df396df0a6dedb6dead6de7e6de506de226ddf46ddc76dd996,
        0xdd6c6dd3e6dd116dce46dcb76dc8a6dc5e6dc316dc056dbd86dbac6db806db54,
        0x6db296dafd6dad26daa66da7b6da506da256d9fa6d9cf6d9a56d97a6d9506d92,
        0x66d8fc6d8d26d8a86d87e6d8556d82b6d8026d7d96d7b06d7876d75e6d7356d7,
        0x0c6d6e46d6bb6d6936d66b6d6436d61b6d5f36d5cb6d5a46d57c6d5556d52e6d,
        0x5076d4df6d4b96d4926d46b6d4446d41e6d3f86d3d16d3ab6d3856d35f6d3396,
        0xd3146d2ee6d2c86d2a36d27e6d2596d2336d20e6d1ea6d1c56d1a06d17b6d157,
        0x6d1336d10e6d0ea6d0c66d0a26d07e6d05a6d0376d0136cff06cfcc6cfa96cf8,
        0x66cf636cf406cf1d6cefa6ced76ceb56ce926ce706ce4e6ce2b6ce096cde76cd,
        0xc56cda36cd826cd606cd3e6cd1d6ccfc6ccda6ccb96cc986cc776cc566cc356c,
        0xc146cbf46cbd36cbb36cb926cb726cb526cb326cb126caf26cad26cab26ca926,
        0xca736ca536ca346ca146c9f56c9d66c9b76c9986c9796c95a6c93b6c91c6c8fe,
        0x6c8df6c8c16c8a36c8846c8666c8486c82a6c80c6c7ee6c7d06c7b36c7956c77,
        0x86c75a6c73d6c7206c7026c6e56c6c86c6ab6c68e6c6716c6556c6386c61b6c5,
        0xff6c5e26c5c66c5aa6c58e6c5726c5556c53a6c51e6c5026c4e66c4ca6c4af6c,
        0x4936c4786c45c6c4416c4266c40b6c3f06c3d56c3ba6c39f6c3846c36a6c34f6,
        0xc3346c31a6c2ff6c2e56c2cb6c2b16c2966c27c6c2626c2496c22f6c2156c1fb,
        0x6c1e26c1c86c1af6c1956c17c6c1636c1496c1306c1176c0fe6c0e56c0cc6c0b,
        0x46c09b6c0826c06a6c0516c0396c0206c0086bff06bfd86bfbf6bfa76bf8f6bf,
        0x776bf606bf486bf306bf186bf016bee96bed26bebb6bea36be8c6be756be5e6b,
        0xe476be306be196be026bdeb6bdd46bdbe6bda76bd916bd7a6bd646bd4d6bd376,
        0xbd216bd0b6bcf56bcdf6bcc96bcb36bc9d6bc876bc716bc5c6bc466bc316bc1b,
        0x6bc066bbf06bbdb6bbc66bbb16bb9c6bb876bb726bb5d6bb486bb336bb1e6bb0,
        0xa6baf56bae16bacc6bab86baa36ba8f6ba7b6ba676ba536ba3f6ba2b6ba176ba,
        0x036b9ef6b9db6b9c76b9b46b9a06b98d6b9796b9666b9536b93f6b92c6b9196b,
        0x9066b8f36b8e06b8cd6b8ba6b8a76b8946b8826b86f6b85c6b84a6b8376b8256,
        0xb8136b8006b7ee6b7dc6b7ca6b7b86b7a66b7946b7826b7706b75e6b74d6b73b,
        0x6b7296b7186b7066b6f56b6e36b6d26b6c16b6b06b69e6b68d6b67c6b66b6b65,
        0xa6b64a6b6396b6286b6176b6076b5f66b5e56b5d56b5c56b5b46b5a46b5946b5,
        0x836b5736b5636b5536b5436b5336b5236b5136b5046b4f46b4e46b4d56b4c56b,
        0x4b66b4a66b4976b4886b4786b4696b45a6b44b6b43c6b42d6b41e6b40f6b4006,
        0xb3f16b3e36b3d46b3c56b3b76b3a86b39a6b38b6b37d6b36f6b3606b3526b344,
        0x6b3366b3286b31a6b30c6b2fe6b2f06b2e36b2d56b2c76b2ba6b2ac6b29e6b29,
        0x16b2846b2766b2696b25c6b24f6b2416b2346b2276b21a6b20e6b2016b1f46b1,
        0xe76b1da6b1ce6b1c16b1b56b1a86b19c6b18f6b1836b1776b16a6b15e6b1526b,
        0x1466b13a6b12e6b1226b1166b10b6b0ff6b0f36b0e76b0dc6b0d06b0c56b0b96,
        0xb0ae6b0a36b0976b08c6b0816b0766b06b6b0606b0556b04a6b03f6b0346b029,
        0x6b01f6b0146b00a6afff6aff46afea6afe06afd56afcb6afc16afb76afad6afa,
        0x26af986af8e6af856af7b6af716af676af5d6af546af4a6af416af376af2e6af,
        0x246af1b6af126af086aeff6aef66aeed6aee46aedb6aed26aec96aec06aeb86a,
        0xeaf6aea66ae9e6ae956ae8d6ae846ae7c6ae746ae6b6ae636ae5b6ae536ae4b6,
        0xae436ae3b6ae336ae2b6ae236ae1b6ae146ae0c6ae046adfd6adf56adee6ade7,
        0x6addf6add86add16adca6adc36adbc6adb56adae6ada76ada06ad996ad926ad8,
        0xc6ad856ad7e6ad786ad716ad6b6ad656ad5e6ad586ad526ad4c6ad466ad406ad,
        0x3a6ad346ad2e6ad286ad226ad1d6ad176ad116ad0c6ad066ad016acfc6acf66a,
        0xcf16acec6ace76ace16acdc6acd76acd26acce6acc96acc46acbf6acbb6acb66,
        0xacb16acad6aca96aca46aca06ac9c6ac976ac936ac8f6ac8b6ac876ac836ac7f,
        0x6ac7b6ac786ac746ac706ac6d6ac696ac666ac626ac5f6ac5c6ac586ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac406ac3e6ac3b6ac386ac366ac336ac316ac,
        0x2e6ac2c6ac2a6ac286ac266ac236ac216ac1f6ac1d6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x76ffe76ff476fe276fc676fa176f7376f3c76efd76eb576e6576e0d76dae76d4,
        0x776cd976c6476be876b6776adf76a52769c0769287688c767ec767477669f765,
        0xf37654476492763de763267626d761b2760f57603675f7675eb475df275d2f75,
        0xc6b75ba675ae175a1b7595675890757ca757057563f7557a754b5753f17532d7,
        0x526a751a7750e57502374f6374ea374de474d2674c6874bac74af174a367497d,
        0x748c47480d74757746a1745ed7453a74487743d67432674278741ca7411d7407,
        0x173fc773f1d73e7573dce73d2773c8273bde73b3b73a99739f873959738ba738,
        0x1c73780736e473649735b0735177347f733e973353732bf7322b731987310673,
        0x07672fe672f5772ec972e3c72db072d2472c9a72c1072b8872b0072a79729f37,
        0x296d728e972865727e372761726df7265f725df72561724e272465723e97236d,
        0x722f272277721fe721857210d720957201f71fa871f3371ebe71e4a71dd771d6,
        0x471cf271c8171c1071ba071b3071ac171a53719e5719787190c718a071835717,
        0xca71760716f67168d71625715bd71555714ef7148871423713bd71359712f571,
        0x2917122e711cb7116971108710a67104670fe670f8670f2770ec870e6a70e0c7,
        0x0daf70d5270cf670c9a70c3e70be370b8870b2e70ad470a7b70a22709ca70971,
        0x7091a708c27086c70815707bf7076970714706bf7066b70617705c37056f7051,
        0xc704ca7047870426703d47038370332702e27029270242701f2701a370155701,
        0x06700b87006b7001d6ffd06ff836ff376feeb6fe9f6fe546fe096fdbe6fd736f,
        0xd296fcdf6fc956fc4c6fc036fbba6fb726fb2a6fae26fa9b6fa536fa0c6f9c66,
        0xf97f6f9396f8f36f8ae6f8686f8236f7df6f79a6f7566f7126f6ce6f68b6f648,
        0x6f6056f5c26f5806f53d6f4fc6f4ba6f4786f4376f3f66f3b66f3756f3356f2f,
        0x56f2b56f2766f2376f1f86f1b96f17a6f13c6f0fe6f0c06f0826f0456f0086ef,
        0xcb6ef8e6ef516ef156eed96ee9d6ee616ee266edea6edaf6ed746ed3a6ecff6e,
        0xcc56ec8b6ec516ec186ebde6eba56eb6c6eb336eafa6eac26ea8a6ea516ea1a6,
        0xe9e26e9aa6e9736e93c6e9056e8ce6e8976e8616e82b6e7f56e7bf6e7896e754,
        0x6e71e6e6e96e6b46e67f6e64b6e6166e5e26e5ae6e57a6e5466e5136e4df6e4a,
        0xc6e4796e4466e4136e3e06e3ae6e37c6e3496e3176e2e66e2b46e2826e2516e2,
        0x206e1ef6e1be6e18d6e15d6e12c6e0fc6e0cc6e09c6e06c6e03c6e00d6dfdd6d,
        0xfae6df7f6df506df216def26dec46de966de676de396de0b6dddd6ddb06dd826,
        0xdd556dd286dcfa6dccd6dca16dc746dc476dc1b6dbee6dbc26db966db6a6db3f,
        0x6db136dae76dabc6da916da656da3a6da106d9e56d9ba6d9906d9656d93b6d91,
        0x16d8e76d8bd6d8936d8696d8406d8176d7ed6d7c46d79b6d7726d7496d7216d6,
        0xf86d6d06d6a76d67f6d6576d62f6d6076d5df6d5b86d5906d5696d5416d51a6d,
        0x4f36d4cc6d4a56d47e6d4586d4316d40b6d3e46d3be6d3986d3726d34c6d3266,
        0xd3016d2db6d2b66d2906d26b6d2466d2216d1fc6d1d76d1b26d18e6d1696d145,
        0x6d1206d0fc6d0d86d0b46d0906d06c6d0496d0256d0016cfde6cfbb6cf976cf7,
        0x46cf516cf2e6cf0c6cee96cec66cea46ce816ce5f6ce3c6ce1a6cdf86cdd66cd,
        0xb46cd936cd716cd4f6cd2e6cd0c6cceb6ccca6cca86cc876cc666cc466cc256c,
        0xc046cbe36cbc36cba26cb826cb626cb426cb226cb026cae26cac26caa26ca826,
        0xca636ca436ca246ca056c9e56c9c66c9a76c9886c9696c94b6c92c6c90d6c8ef,
        0x6c8d06c8b26c8936c8756c8576c8396c81b6c7fd6c7df6c7c26c7a46c7866c76,
        0x96c74b6c72e6c7116c6f46c6d76c6ba6c69d6c6806c6636c6466c62a6c60d6c5,
        0xf16c5d46c5b86c59c6c5806c5636c5476c52c6c5106c4f46c4d86c4bd6c4a16c,
        0x4866c46a6c44f6c4346c4186c3fd6c3e26c3c76c3ac6c3926c3776c35c6c3426,
        0xc3276c30d6c2f26c2d86c2be6c2a46c2896c26f6c2556c23c6c2226c2086c1ee,
        0x6c1d56c1bb6c1a26c1886c16f6c1566c13d6c1246c10b6c0f26c0d96c0c06c0a,
        0x76c08e6c0766c05d6c0456c02c6c0146bffc6bfe46bfcb6bfb36bf9b6bf836bf,
        0x6c6bf546bf3c6bf246bf0d6bef56bede6bec66beaf6be986be806be696be526b,
        0xe3b6be246be0d6bdf66bde06bdc96bdb26bd9c6bd856bd6f6bd586bd426bd2c6,
        0xbd166bd006bcea6bcd46bcbe6bca86bc926bc7c6bc676bc516bc3b6bc266bc10,
        0x6bbfb6bbe66bbd16bbbb6bba66bb916bb7c6bb676bb526bb3e6bb296bb146baf,
        0xf6baeb6bad66bac26baae6ba996ba856ba716ba5d6ba496ba356ba216ba0d6b9,
        0xf96b9e56b9d16b9be6b9aa6b9966b9836b9706b95c6b9496b9366b9226b90f6b,
        0x8fc6b8e96b8d66b8c36b8b06b89e6b88b6b8786b8666b8536b8416b82e6b81c6,
        0xb80a6b7f76b7e56b7d36b7c16b7af6b79d6b78b6b7796b7676b7556b7446b732,
        0x6b7216b70f6b6fe6b6ec6b6db6b6c96b6b86b6a76b6966b6856b6746b6636b65,
        0x26b6416b6306b6206b60f6b5fe6b5ee6b5dd6b5cd6b5bc6b5ac6b59c6b58b6b5,
        0x7b6b56b6b55b6b54b6b53b6b52b6b51b6b50c6b4fc6b4ec6b4dd6b4cd6b4bd6b,
        0x4ae6b49f6b48f6b4806b4716b4616b4526b4436b4346b4256b4166b4076b3f96,
        0xb3ea6b3db6b3cd6b3be6b3af6b3a16b3926b3846b3766b3676b3596b34b6b33d,
        0x6b32f6b3216b3136b3056b2f76b2e96b2dc6b2ce6b2c06b2b36b2a56b2986b28,
        0xa6b27d6b2706b2626b2556b2486b23b6b22e6b2216b2146b2076b1fa6b1ed6b1,
        0xe16b1d46b1c76b1bb6b1ae6b1a26b1956b1896b17d6b1716b1646b1586b14c6b,
        0x1406b1346b1286b11c6b1106b1056b0f96b0ed6b0e26b0d66b0cb6b0bf6b0b46,
        0xb0a86b09d6b0926b0876b07b6b0706b0656b05a6b04f6b0446b03a6b02f6b024,
        0x6b0196b00f6b0046affa6afef6afe56afda6afd06afc66afbc6afb26afa76af9,
        0xd6af936af896af806af766af6c6af626af596af4f6af456af3c6af326af296af,
        0x206af166af0d6af046aefb6aef26aee96aee06aed76aece6aec56aebc6aeb36a,
        0xeab6aea26ae9a6ae916ae896ae806ae786ae6f6ae676ae5f6ae576ae4f6ae476,
        0xae3f6ae376ae2f6ae276ae1f6ae186ae106ae086ae016adf96adf26adea6ade3,
        0x6addc6add46adcd6adc66adbf6adb86adb16adaa6ada36ad9c6ad966ad8f6ad8,
        0x86ad826ad7b6ad756ad6e6ad686ad626ad5b6ad556ad4f6ad496ad436ad3d6ad,
        0x376ad316ad2b6ad256ad1f6ad1a6ad146ad0f6ad096ad046acfe6acf96acf46a,
        0xcee6ace96ace46acdf6acda6acd56acd06accb6acc66acc26acbd6acb86acb46,
        0xacaf6acab6aca66aca26ac9e6ac996ac956ac916ac8d6ac896ac856ac816ac7d,
        0x6ac7a6ac766ac726ac6e6ac6b6ac676ac646ac616ac5d6ac5a6ac576ac546ac5,
        0x06ac4d6ac4a6ac476ac456ac426ac3f6ac3c6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac246ac226ac206ac1e6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac126ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 188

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
        checkHeight grid (reachTick 139 188) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 188 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 188 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 188 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 188 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 188 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 188 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 188 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 188 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 188 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 188 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 188 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 188 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 188 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P188
