import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fc773f0773dc773c17739d773737734177307772c77727f77230771d,
        0xc771807711f770b77704a76fd776f6076ee376e6176ddb76d5276cc376c3176b,
        0x9c76b0376a68769c97692776884767de767367668c765e17653376485763d576,
        0x32476273761c07610d7605975fa575ef175e3c75d8775cd275c1c75b6775ab27,
        0x59fe7594975895757e27572e7567c755c97551875467753b67530775258751a9,
        0x750fc7504f74fa374ef874e4d74da474cfb74c5374bac74b0774a61749bd7491,
        0xa74877747d67473574696745f774559744bd7442174386742ec74252741ba741,
        0x237408d73ff773f6273ecf73e3c73daa73d1973c8973bfa73b6b73ade73a5173,
        0x9c67393b738b1738277379f73717736917360b73586735017347e733fb733797,
        0x32f873278731f873179730fb7307e7300172f8572f0a72e9072e1672d9d72d24,
        0x72cad72c3672bc072b4a72ad572a61729ed7297a729087289672825727b57274,
        0x5726d672667725f97258c7251f724b372447723dc72372723087229f72236721,
        0xce72166720ff720997203371fcd71f6871f0471ea071e3d71dda71d7771d1671,
        0xcb471c5371bf371b9371b3471ad571a7671a18719ba7195d71901718a4718497,
        0x17ed7179371738716de716847162b715d37157a71522714cb714747141d713c7,
        0x713717131c712c6712727121d711ca7117671123710d07107e7102b70fda70f8,
        0x870f3870ee770e9770e4770df770da870d5970d0b70cbc70c6f70c2170bd470b,
        0x8770b3a70aee70aa270a5770a0c709c1709767092c708e2708987084f7080570,
        0x7bd707747072c706e47069c706557060e705c7705817053b704f5704af7046a7,
        0x0425703e07039b7035770313702cf7028c7024970206701c3701807013e700fc,
        0x700bb70079700386fff76ffb66ff766ff366fef66feb66fe766fe376fdf86fdb,
        0x96fd7b6fd3c6fcfe6fcc06fc836fc456fc086fbcb6fb8e6fb526fb166fad96fa,
        0x9e6fa626fa266f9eb6f9b06f9756f93b6f9006f8c66f88c6f8526f8196f7df6f,
        0x7a66f76d6f7346f6fb6f6c36f68b6f6536f61b6f5e36f5ac6f5756f53d6f5076,
        0xf4d06f4996f4636f42d6f3f76f3c16f38b6f3566f3216f2ec6f2b76f2826f24d,
        0x6f2196f1e56f1b16f17d6f1496f1166f0e26f0af6f07c6f0496f0166efe46efb,
        0x16ef7f6ef4d6ef1b6eee96eeb86ee866ee556ee246edf36edc26ed926ed616ed,
        0x316ed016ecd16eca16ec716ec416ec126ebe36ebb46eb856eb566eb276eaf86e,
        0xaca6ea9c6ea6e6ea406ea126e9e46e9b66e9896e95c6e92f6e9026e8d56e8a86,
        0xe87b6e84f6e8236e7f66e7ca6e79e6e7726e7476e71b6e6f06e6c56e6996e66e,
        0x6e6436e6196e5ee6e5c46e5996e56f6e5456e51b6e4f16e4c76e49d6e4746e44,
        0xa6e4216e3f86e3cf6e3a66e37d6e3546e32c6e3036e2db6e2b36e28b6e2636e2,
        0x3b6e2136e1ec6e1c46e19d6e1756e14e6e1276e1006e0d96e0b26e08c6e0656e,
        0x03f6e0196dff26dfcc6dfa66df806df5b6df356df0f6deea6dec56de9f6de7a6,
        0xde556de306de0c6dde76ddc26dd9e6dd796dd556dd316dd0d6dce96dcc56dca1,
        0x6dc7d6dc5a6dc366dc136dbf06dbcc6dba96db866db636db416db1e6dafb6dad,
        0x96dab66da946da726da506da2e6da0c6d9ea6d9c86d9a66d9856d9636d9426d9,
        0x216d8ff6d8de6d8bd6d89c6d87b6d85b6d83a6d8196d7f96d7d86d7b86d7986d,
        0x7786d7586d7386d7186d6f86d6d86d6b96d6996d67a6d65a6d63b6d61c6d5fd6,
        0xd5de6d5bf6d5a06d5816d5636d5446d5266d5076d4e96d4cb6d4ac6d48e6d470,
        0x6d4526d4346d4176d3f96d3db6d3be6d3a06d3836d3666d3486d32b6d30e6d2f,
        0x16d2d46d2b86d29b6d27e6d2626d2456d2296d20c6d1f06d1d46d1b86d19c6d1,
        0x806d1646d1486d12c6d1116d0f56d0d96d0be6d0a36d0876d06c6d0516d0366d,
        0x01b6d0006cfe56cfca6cfb06cf956cf7a6cf606cf466cf2b6cf116cef76cedd6,
        0xcec36cea96ce8f6ce756ce5b6ce416ce286ce0e6cdf56cddb6cdc26cda96cd8f,
        0x6cd766cd5d6cd446cd2b6cd126ccfa6cce16ccc86ccb06cc976cc7f6cc666cc4,
        0xe6cc366cc1d6cc056cbed6cbd56cbbd6cba66cb8e6cb766cb5e6cb476cb2f6cb,
        0x186cb006cae96cad26cabb6caa36ca8c6ca756ca5e6ca486ca316ca1a6ca036c,
        0x9ed6c9d66c9c06c9a96c9936c97d6c9666c9506c93a6c9246c90e6c8f86c8e26,
        0xc8cd6c8b76c8a16c88c6c8766c8606c84b6c8366c8206c80b6c7f66c7e16c7cc,
        0x6c7b76c7a26c78d6c7786c7636c74f6c73a6c7266c7116c6fd6c6e86c6d46c6c,
        0x06c6ab6c6976c6836c66f6c65b6c6476c6336c6206c60c6c5f86c5e56c5d16c5,
        0xbe6c5aa6c5976c5836c5706c55d6c54a6c5376c5246c5116c4fe6c4eb6c4d86c,
        0x4c56c4b36c4a06c48e6c47b6c4696c4566c4446c4326c41f6c40d6c3fb6c3e96,
        0xc3d76c3c56c3b36c3a16c3906c37e6c36c6c35b6c3496c3386c3266c3156c303,
        0x6c2f26c2e16c2d06c2bf6c2ae6c29d6c28c6c27b6c26a6c2596c2486c2386c22,
        0x76c2176c2066c1f66c1e56c1d56c1c56c1b56c1a46c1946c1846c1746c1646c1,
        0x546c1446c1356c1256c1156c1066c0f66c0e76c0d76c0c86c0b86c0a96c09a6c,
        0x08b6c07b6c06c6c05d6c04e6c03f6c0316c0226c0136c0046bff66bfe76bfd86,
        0xbfca6bfbb6bfad6bf9f6bf906bf826bf746bf666bf586bf4a6bf3c6bf2e6bf20,
        0x6bf126bf046bef76bee96bedb6bece6bec06beb36bea66be986be8b6be7e6be7,
        0x06be636be566be496be3c6be2f6be226be166be096bdfc6bdef6bde36bdd66bd,
        0xca6bdbd6bdb16bda56bd986bd8c6bd806bd746bd686bd5c6bd506bd446bd386b,
        0xd2c6bd206bd146bd096bcfd6bcf16bce66bcda6bccf6bcc46bcb86bcad6bca26,
        0xbc976bc8c6bc816bc766bc6b6bc606bc556bc4a6bc3f6bc356bc2a6bc1f6bc15,
        0x6bc0a6bc006bbf56bbeb6bbe16bbd76bbcc6bbc26bbb86bbae6bba46bb9a6bb9,
        0x06bb876bb7d6bb736bb696bb606bb566bb4d6bb436bb3a6bb306bb276bb1e6bb,
        0x156bb0c6bb026baf96baf06bae76badf6bad66bacd6bac46babb6bab36baaa6b,
        0xaa26ba996ba916ba886ba806ba786ba706ba676ba5f6ba576ba4f6ba476ba3f6,
        0xba376ba306ba286ba206ba196ba116ba096ba026b9fa6b9f36b9ec6b9e46b9dd,
        0x6b9d66b9cf6b9c86b9c16b9ba6b9b36b9ac6b9a56b99e6b9986b9916b98a6b98,
        0x46b97d6b9776b9716b96a6b9646b95e6b9586b9516b94b6b9456b93f6b9396b9,
        0x346b92e6b9286b9226b91d6b9176b9126b90c6b9076b9016b8fc6b8f76b8f16b,
        0x8ec6b8e76b8e26b8dd6b8d86b8d36b8ce6b8ca6b8c56b8c06b8bc6b8b76b8b26,
        0xb8ae6b8aa6b8a56b8a16b89d6b8996b8946b8906b88c6b8886b8846b8816b87d,
        0x6b8796b8756b8726b86e6b86b6b8676b8646b8606b85d6b85a6b8576b8536b85,
        0x06b84d6b84a6b8476b8456b8426b83f6b83c6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fe773f6773e6773cf773af773887735a77324772e7772a37725877206771a,
        0xe7714f770eb770807701076f9b76f2176ea276e1e76d9676d0a76c7a76be676b,
        0x4f76ab576a1876978768d57683076789766e1766367658a764dc7642d7637c76,
        0x2cb7621976166760b375fff75f4a75e9675de175d2c75c7775bc175b0c75a587,
        0x59a3758ef7583b75788756d57562275570754bf7540e7535e752af7520075152,
        0x750a574ff874f4d74ea274df874d4f74ca774c0074b5974ab474a0f7496b748c,
        0x87482674785746e574646745a87450b7446e743d3743387429f742067416e740,
        0xd77404173fac73f1873e8573df373d6173cd173c4173bb273b2473a9773a0b73,
        0x980738f57386c737e37375b736d47364e735c873543734bf7343c733ba733387,
        0x32b873238731b87313a730bc7303f72fc372f4772ecd72e5272dd972d6072ce8,
        0x72c7172bfa72b8572b0f72a9b72a27729b372941728cf7285d727ed7277d7270,
        0xd7269e72630725c272555724e97247d72412723a77233d722d37226a72202721,
        0x9a72133720cc720667200071f9b71f3671ed271e6e71e0b71da871d4671ce571,
        0xc8471c2371bc371b6371b0471aa571a47719e97198c7192f718d2718767181b7,
        0x17c0717657170b716b171658715ff715a67154e714f77149f71448713f27139c,
        0x71346712f17129c71247711f3711a07114c710f9710a7710547100370fb170f6,
        0x070f0f70ebf70e6f70e1f70dcf70d8070d3270ce370c9570c4870bfa70bad70b,
        0x6170b1470ac870a7c70a31709e67099b7095170907708bd708737082a707e170,
        0x7987075070708706c07067970632705eb705a47055e70518704d27048c704477,
        0x0402703be7037970335702f1702ad7026a70227701e4701a27015f7011d700db,
        0x7009a70059700176ffd76ff966ff566ff166fed66fe966fe576fe186fdd96fd9,
        0xa6fd5c6fd1d6fcdf6fca26fc646fc276fbea6fbad6fb706fb346faf76fabb6fa,
        0x806fa446fa096f9ce6f9936f9586f91d6f8e36f8a96f86f6f8356f7fc6f7c26f,
        0x7896f7506f7186f6df6f6a76f66f6f6376f5ff6f5c86f5906f5596f5226f4eb6,
        0xf4b56f47e6f4486f4126f3dc6f3a66f3716f33b6f3066f2d16f29c6f2686f233,
        0x6f1ff6f1cb6f1976f1636f12f6f0fc6f0c96f0956f0626f0306effd6efcb6ef9,
        0x86ef666ef346ef026eed16ee9f6ee6e6ee3d6ee0c6eddb6edaa6ed796ed496ed,
        0x196ece96ecb96ec896ec596ec2a6ebfa6ebcb6eb9c6eb6d6eb3e6eb106eae16e,
        0xab36ea856ea576ea296e9fb6e9cd6e9a06e9726e9456e9186e8eb6e8be6e8926,
        0xe8656e8396e80c6e7e06e7b46e7886e75d6e7316e7066e6da6e6af6e6846e659,
        0x6e62e6e6036e5d96e5ae6e5846e55a6e5306e5066e4dc6e4b26e4896e45f6e43,
        0x66e40d6e3e36e3ba6e3926e3696e3406e3186e2ef6e2c76e29f6e2776e24f6e2,
        0x276e1ff6e1d86e1b06e1896e1626e13b6e1146e0ed6e0c66e09f6e0796e0526e,
        0x02c6e0056dfdf6dfb96df936df6e6df486df226defd6ded76deb26de8d6de686,
        0xde436de1e6ddf96ddd56ddb06dd8c6dd676dd436dd1f6dcfb6dcd76dcb36dc8f,
        0x6dc6c6dc486dc256dc016dbde6dbbb6db986db756db526db2f6db0d6daea6dac,
        0x86daa56da836da616da3f6da1d6d9fb6d9d96d9b76d9966d9746d9536d9316d9,
        0x106d8ef6d8ce6d8ad6d88c6d86b6d84a6d82a6d8096d7e96d7c86d7a86d7886d,
        0x7686d7486d7286d7086d6e86d6c96d6a96d68a6d66a6d64b6d62c6d60c6d5ed6,
        0xd5ce6d5b06d5916d5726d5536d5356d5166d4f86d4da6d4bb6d49d6d47f6d461,
        0x6d4436d4266d4086d3ea6d3cd6d3af6d3926d3746d3576d33a6d31d6d3006d2e,
        0x36d2c66d2a96d28c6d2706d2536d2376d21a6d1fe6d1e26d1c66d1aa6d18e6d1,
        0x726d1566d13a6d11e6d1036d0e76d0cc6d0b06d0956d07a6d05f6d0436d0286d,
        0x00d6cff36cfd86cfbd6cfa26cf886cf6d6cf536cf386cf1e6cf046ceea6ced06,
        0xceb66ce9c6ce826ce686ce4e6ce356ce1b6ce016cde86cdcf6cdb56cd9c6cd83,
        0x6cd6a6cd516cd386cd1f6cd066cced6ccd56ccbc6cca36cc8b6cc726cc5a6cc4,
        0x26cc2a6cc116cbf96cbe16cbc96cbb16cb9a6cb826cb6a6cb536cb3b6cb246cb,
        0x0c6caf56cadd6cac66caaf6ca986ca816ca6a6ca536ca3c6ca256ca0f6c9f86c,
        0x9e16c9cb6c9b56c99e6c9886c9726c95b6c9456c92f6c9196c9036c8ed6c8d76,
        0xc8c26c8ac6c8966c8816c86b6c8566c8406c82b6c8166c8016c7eb6c7d66c7c1,
        0x6c7ac6c7976c7836c76e6c7596c7446c7306c71b6c7076c6f26c6de6c6ca6c6b,
        0x66c6a16c68d6c6796c6656c6516c63d6c62a6c6166c6026c5ee6c5db6c5c76c5,
        0xb46c5a06c58d6c57a6c5676c5536c5406c52d6c51a6c5076c4f46c4e26c4cf6c,
        0x4bc6c4a96c4976c4846c4726c45f6c44d6c43b6c4286c4166c4046c3f26c3e06,
        0xc3ce6c3bc6c3aa6c3986c3876c3756c3636c3526c3406c32f6c31d6c30c6c2fb,
        0x6c2ea6c2d86c2c76c2b66c2a56c2946c2836c2726c2626c2516c2406c2306c21,
        0xf6c20e6c1fe6c1ee6c1dd6c1cd6c1bd6c1ac6c19c6c18c6c17c6c16c6c15c6c1,
        0x4c6c13d6c12d6c11d6c10d6c0fe6c0ee6c0df6c0cf6c0c06c0b16c0a16c0926c,
        0x0836c0746c0656c0566c0476c0386c0296c01a6c00c6bffd6bfee6bfe06bfd16,
        0xbfc36bfb46bfa66bf986bf896bf7b6bf6d6bf5f6bf516bf436bf356bf276bf19,
        0x6bf0b6befe6bef06bee26bed56bec76beba6beac6be9f6be926be846be776be6,
        0xa6be5d6be506be436be366be296be1c6be0f6be026bdf66bde96bddd6bdd06bd,
        0xc46bdb76bdab6bd9e6bd926bd866bd7a6bd6e6bd626bd566bd4a6bd3e6bd326b,
        0xd266bd1a6bd0f6bd036bcf76bcec6bce06bcd56bcc96bcbe6bcb36bca76bc9c6,
        0xbc916bc866bc7b6bc706bc656bc5a6bc4f6bc456bc3a6bc2f6bc256bc1a6bc10,
        0x6bc056bbfb6bbf06bbe66bbdc6bbd16bbc76bbbd6bbb36bba96bb9f6bb956bb8,
        0xb6bb826bb786bb6e6bb656bb5b6bb516bb486bb3e6bb356bb2c6bb226bb196bb,
        0x106bb076bafe6baf56baec6bae36bada6bad16bac86bac06bab76baaf6baa66b,
        0xa9d6ba956ba8d6ba846ba7c6ba746ba6b6ba636ba5b6ba536ba4b6ba436ba3b6,
        0xba346ba2c6ba246ba1c6ba156ba0d6ba066b9fe6b9f76b9ef6b9e86b9e16b9da,
        0x6b9d26b9cb6b9c46b9bd6b9b66b9af6b9a96b9a26b99b6b9946b98e6b9876b98,
        0x16b97a6b9746b96d6b9676b9616b95b6b9546b94e6b9486b9426b93c6b9376b9,
        0x316b92b6b9256b91f6b91a6b9146b90f6b9096b9046b8ff6b8f96b8f46b8ef6b,
        0x8ea6b8e56b8e06b8db6b8d66b8d16b8cc6b8c76b8c36b8be6b8b96b8b56b8b06,
        0xb8ac6b8a76b8a36b89f6b89b6b8966b8926b88e6b88a6b8866b8826b87f6b87b,
        0x6b8776b8736b8706b86c6b8696b8656b8626b85f6b85b6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8406b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2c6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8186b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 189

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
        checkHeight grid (reachTick 142 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 189 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 189 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 189 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 189 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 189 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 189 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P189
