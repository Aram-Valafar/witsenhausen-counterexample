import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P189

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000773fb773eb773d1773ac7737d7734577303772b777262772047719e7712,
        0xf770b87703a76fb476f2876e9576dfc76d5d76cb976c1076b6276ab0769fa769,
        0x4076884767c4767017663c76574764ab763e0763147624676177760a875fd875,
        0xf0675e3575d6475c9275bc075aef75a1e7594d7587c757ad756dd7560e755407,
        0x5473753a6752db75210751477507e74fb674ef074e2a74d6674ca374be174b20,
        0x74a60749a2748e5748287476d746b4745fc745447448e743da7432674274741c,
        0x3741137406473fb773f0b73e5f73db673d0d73c6573bbf73b1a73a76739d3739,
        0x3173891737f173753736b6736197357e734e47344b733b37331c73287731f273,
        0x15e730cb7303972fa872f1872e8972dfb72d6e72ce272c5772bcd72b4372abb7,
        0x2a33729ac72926728a17281d7279a72717726967261572595725167249772419,
        0x7239d72320722a57222a721b072137720bf7204771fd071f5a71ee471e6f71df,
        0xb71d8771d1571ca271c3171bc071b5071ae071a7171a037199571928718bb718,
        0x4f717e4717797170f716a57163c715d47156c715047149e71437713d27136c71,
        0x308712a471240711dd7117a71118710b77105670ff570f9570f3670ed670e787,
        0x0e1a70dbc70d5f70d0270ca670c4a70bee70b9370b3970adf70a8570a2c709d3,
        0x7097a70922708cb708747081d707c7707717071b706c6706717061d705c97057,
        0x570522704cf7047d7042a703d97038770336702e67029570245701f6701a6701,
        0x5770109700bb7006d7001f6ffd26ff856ff386feec6fea06fe556fe096fdbe6f,
        0xd746fd296fcdf6fc956fc4c6fc036fbba6fb716fb296fae16fa996fa526fa0b6,
        0xf9c46f97e6f9376f8f16f8ac6f8666f8216f7dc6f7986f7536f70f6f6cb6f688,
        0x6f6456f6026f5bf6f57c6f53a6f4f86f4b66f4756f4336f3f26f3b26f3716f33,
        0x16f2f16f2b16f2716f2326f1f36f1b46f1756f1376f0f96f0bb6f07d6f0406f0,
        0x026efc56ef886ef4c6ef0f6eed36ee976ee5b6ee206ede56eda96ed6e6ed346e,
        0xcf96ecbf6ec856ec4b6ec116ebd86eb9e6eb656eb2c6eaf46eabb6ea836ea4b6,
        0xea136e9db6e9a36e96c6e9356e8fe6e8c76e8906e85a6e8246e7ee6e7b86e782,
        0x6e74c6e7176e6e26e6ad6e6786e6436e60f6e5da6e5a66e5726e53e6e50b6e4d,
        0x76e4a46e4716e43e6e40b6e3d86e3a66e3736e3416e30f6e2dd6e2ac6e27a6e2,
        0x496e2186e1e66e1b66e1856e1546e1246e0f36e0c36e0936e0636e0346e0046d,
        0xfd56dfa56df766df476df186deea6debb6de8d6de5f6de306de036ddd56dda76,
        0xdd796dd4c6dd1f6dcf26dcc56dc986dc6b6dc3e6dc126dbe66dbb96db8d6db61,
        0x6db366db0a6dade6dab36da886da5c6da316da076d9dc6d9b16d9876d95c6d93,
        0x26d9086d8de6d8b46d88a6d8606d8376d80d6d7e46d7bb6d7926d7696d7406d7,
        0x176d6ef6d6c66d69e6d6766d64e6d6266d5fe6d5d66d5ae6d5876d55f6d5386d,
        0x5116d4ea6d4c36d49c6d4756d44e6d4286d4016d3db6d3b56d38f6d3696d3436,
        0xd31d6d2f76d2d26d2ac6d2876d2626d23d6d2186d1f36d1ce6d1a96d1846d160,
        0x6d13b6d1176d0f36d0cf6d0ab6d0876d0636d03f6d01c6cff86cfd56cfb16cf8,
        0xe6cf6b6cf486cf256cf026cedf6cebd6ce9a6ce786ce556ce336ce116cdef6cd,
        0xcd6cdab6cd896cd686cd466cd246cd036cce26ccc06cc9f6cc7e6cc5d6cc3c6c,
        0xc1b6cbfb6cbda6cbba6cb996cb796cb596cb386cb186caf86cad86cab96ca996,
        0xca796ca5a6ca3a6ca1b6c9fb6c9dc6c9bd6c99e6c97f6c9606c9416c9236c904,
        0x6c8e66c8c76c8a96c88a6c86c6c84e6c8306c8126c7f46c7d66c7b96c79b6c77,
        0xd6c7606c7426c7256c7086c6eb6c6ce6c6b16c6946c6776c65a6c63d6c6216c6,
        0x046c5e86c5cb6c5af6c5936c5776c55b6c53f6c5236c5076c4eb6c4cf6c4b46c,
        0x4986c47d6c4616c4466c42b6c4106c3f56c3da6c3bf6c3a46c3896c36e6c3546,
        0xc3396c31e6c3046c2ea6c2cf6c2b56c29b6c2816c2676c24d6c2336c2196c200,
        0x6c1e66c1cc6c1b36c1996c1806c1676c14d6c1346c11b6c1026c0e96c0d06c0b,
        0x86c09f6c0866c06e6c0556c03c6c0246c00c6bff36bfdb6bfc36bfab6bf936bf,
        0x7b6bf636bf4b6bf346bf1c6bf046beed6bed56bebe6bea76be8f6be786be616b,
        0xe4a6be336be1c6be056bdee6bdd86bdc16bdaa6bd946bd7d6bd676bd516bd3a6,
        0xbd246bd0e6bcf86bce26bccc6bcb66bca06bc8a6bc746bc5f6bc496bc346bc1e,
        0x6bc096bbf36bbde6bbc96bbb46bb9f6bb896bb756bb606bb4b6bb366bb216bb0,
        0xd6baf86bae36bacf6baba6baa66ba926ba7d6ba696ba556ba416ba2d6ba196ba,
        0x056b9f16b9de6b9ca6b9b66b9a36b98f6b97c6b9686b9556b9426b92e6b91b6b,
        0x9086b8f56b8e26b8cf6b8bc6b8a96b8976b8846b8716b85f6b84c6b83a6b8276,
        0xb8156b8026b7f06b7de6b7cc6b7ba6b7a86b7966b7846b7726b7606b74f6b73d,
        0x6b72b6b71a6b7086b6f76b6e56b6d46b6c36b6b16b6a06b68f6b67e6b66d6b65,
        0xc6b64b6b63a6b62a6b6196b6086b5f86b5e76b5d76b5c66b5b66b5a56b5956b5,
        0x856b5756b5656b5556b5456b5356b5256b5156b5056b4f66b4e66b4d66b4c76b,
        0x4b76b4a86b4986b4896b47a6b46a6b45b6b44c6b43d6b42e6b41f6b4106b4016,
        0xb3f36b3e46b3d56b3c66b3b86b3a96b39b6b38c6b37e6b3706b3626b3536b345,
        0x6b3376b3296b31b6b30d6b2ff6b2f16b2e46b2d66b2c86b2bb6b2ad6b2a06b29,
        0x26b2856b2776b26a6b25d6b2506b2426b2356b2286b21b6b20e6b2026b1f56b1,
        0xe86b1db6b1cf6b1c26b1b66b1a96b19d6b1906b1846b1786b16b6b15f6b1536b,
        0x1476b13b6b12f6b1236b1176b10b6b1006b0f46b0e86b0dd6b0d16b0c66b0ba6,
        0xb0af6b0a36b0986b08d6b0826b0776b06b6b0606b0556b04b6b0406b0356b02a,
        0x6b01f6b0156b00a6b0006aff56afeb6afe06afd66afcc6afc16afb76afad6afa,
        0x36af996af8f6af856af7b6af716af686af5e6af546af4b6af416af386af2e6af,
        0x256af1b6af126af096af006aef76aeee6aee56aedc6aed36aeca6aec16aeb86a,
        0xeaf6aea76ae9e6ae966ae8d6ae856ae7c6ae746ae6c6ae636ae5b6ae536ae4b6,
        0xae436ae3b6ae336ae2b6ae246ae1c6ae146ae0c6ae056adfd6adf66adee6ade7,
        0x6ade06add86add16adca6adc36adbc6adb56adae6ada76ada06ad996ad936ad8,
        0xc6ad856ad7f6ad786ad726ad6b6ad656ad5f6ad586ad526ad4c6ad466ad406ad,
        0x3a6ad346ad2e6ad286ad236ad1d6ad176ad126ad0c6ad066ad016acfc6acf66a,
        0xcf16acec6ace76ace26acdd6acd86acd36acce6acc96acc46acbf6acbb6acb66,
        0xacb26acad6aca96aca46aca06ac9c6ac976ac936ac8f6ac8b6ac876ac836ac7f,
        0x6ac7b6ac786ac746ac706ac6d6ac696ac666ac626ac5f6ac5c6ac586ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac406ac3e6ac3b6ac386ac366ac336ac316ac,
        0x2e6ac2c6ac2a6ac286ac266ac236ac216ac1f6ac1e6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x773fd773f3773de773be773957736177324772dd7728d77233771d177166770f,
        0x47707976ff776f6e76ede76e4876dac76d0b76c6476bb976b0976a557699d768,
        0xe276823767627669e765d77650f7644576379762ac761de7610f7603f75f6e75,
        0xe9d75dcc75cfa75c2975b5775a86759b5758e4758147574475675755a7754d97,
        0x540c7534075275751ab750e27501a74f5374e8d74dc874d0474c4174b8074ac0,
        0x74a017494374886747ca74710746577459f744e9744347437f742cc7421b7416,
        0xa740bb7400d73f6073eb573e0a73d6173cb973c1273b6c73ac873a2473982738,
        0xe173841737a27370473667735cc7353173497733ff73368732d17323c731a773,
        0x1147308272ff072f6072ed172e4272db572d2872c9c72c1272b8872aff72a777,
        0x29f072969728e47285f727db72759726d672655725d572555724d672458723db,
        0x7235e722e372268721ed72174720fb720837200b71f9571f1f71eaa71e3571dc,
        0x171d4e71cdb71c6971bf871b8871b1871aa871a3a719cc7195e718f171885718,
        0x19717ae71744716da7167171608715a071538714d17146a714047139f7133a71,
        0x2d6712727120e711ac71149710e8710867102570fc570f6570f0670ea770e497,
        0x0deb70d8d70d3070cd470c7770c1c70bc170b6670b0c70ab270a58709ff709a7,
        0x7094e708f77089f70848707f27079c70746706f07069b70647705f37059f7054,
        0xb704f8704a67045370401703b07035f7030e702bd7026d7021d701ce7017f701,
        0x30700e270094700466fff86ffab6ff5f6ff126fec66fe7a6fe2f6fde46fd996f,
        0xd4e6fd046fcba6fc716fc276fbde6fb966fb4d6fb056fabd6fa766fa2e6f9e86,
        0xf9a16f95a6f9146f8cf6f8896f8446f7ff6f7ba6f7756f7316f6ed6f6aa6f666,
        0x6f6236f5e06f59d6f55b6f5196f4d76f4956f4546f4136f3d26f3916f3516f31,
        0x16f2d16f2916f2526f2126f1d36f1956f1566f1186f0da6f09c6f05e6f0216ef,
        0xe46efa76ef6a6ef2e6eef16eeb56ee796ee3e6ee026edc76ed8c6ed516ed166e,
        0xcdc6eca26ec686ec2e6ebf46ebbb6eb826eb496eb106ead76ea9f6ea676ea2f6,
        0xe9f76e9bf6e9886e9506e9196e8e26e8ac6e8756e83f6e8096e7d36e79d6e767,
        0x6e7326e6fc6e6c76e6926e65d6e6296e5f46e5c06e58c6e5586e5256e4f16e4b,
        0xe6e48a6e4576e4246e3f26e3bf6e38d6e35a6e3286e2f66e2c56e2936e2616e2,
        0x306e1ff6e1ce6e19d6e16c6e13c6e10c6e0db6e0ab6e07b6e04b6e01c6dfec6d,
        0xfbd6df8e6df5f6df306df016ded36dea46de766de486de196ddec6ddbe6dd906,
        0xdd636dd356dd086dcdb6dcae6dc816dc556dc286dbfc6dbcf6dba36db776db4b,
        0x6db206daf46dac96da9d6da726da476da1c6d9f16d9c66d99c6d9716d9476d91,
        0xd6d8f36d8c96d89f6d8756d84c6d8226d7f96d7cf6d7a66d77d6d7546d72c6d7,
        0x036d6db6d6b26d68a6d6626d63a6d6126d5ea6d5c26d59b6d5736d54c6d5246d,
        0x4fd6d4d66d4af6d4886d4626d43b6d4156d3ee6d3c86d3a26d37c6d3566d3306,
        0xd30a6d2e56d2bf6d29a6d2746d24f6d22a6d2056d1e06d1bb6d1976d1726d14e,
        0x6d1296d1056d0e16d0bd6d0996d0756d0516d02d6d00a6cfe66cfc36cfa06cf7,
        0xd6cf596cf366cf146cef16cece6ceac6ce896ce676ce446ce226ce006cdde6cd,
        0xbc6cd9a6cd786cd576cd356cd146ccf26ccd16ccb06cc8f6cc6e6cc4d6cc2c6c,
        0xc0b6cbea6cbca6cba96cb896cb696cb486cb286cb086cae86cac96caa96ca896,
        0xca696ca4a6ca2a6ca0b6c9ec6c9cd6c9ae6c98f6c9706c9516c9326c9136c8f5,
        0x6c8d66c8b86c89a6c87b6c85d6c83f6c8216c8036c7e56c7c76c7aa6c78c6c76,
        0xf6c7516c7346c7176c6f96c6dc6c6bf6c6a26c6856c6686c64c6c62f6c6136c5,
        0xf66c5da6c5bd6c5a16c5856c5696c54d6c5316c5156c4f96c4dd6c4c26c4a66c,
        0x48b6c46f6c4546c4386c41d6c4026c3e76c3cc6c3b16c3966c37c6c3616c3466,
        0xc32c6c3116c2f76c2dc6c2c26c2a86c28e6c2746c25a6c2406c2266c20c6c1f3,
        0x6c1d96c1c06c1a66c18d6c1736c15a6c1416c1286c10f6c0f66c0dd6c0c46c0a,
        0xb6c0926c07a6c0616c0496c0306c0186c0006bfe76bfcf6bfb76bf9f6bf876bf,
        0x6f6bf576bf406bf286bf106bef96bee16beca6beb26be9b6be846be6d6be566b,
        0xe3f6be286be116bdfa6bde36bdcc6bdb66bd9f6bd896bd726bd5c6bd456bd2f6,
        0xbd196bd036bced6bcd76bcc16bcab6bc956bc7f6bc6a6bc546bc3e6bc296bc13,
        0x6bbfe6bbe96bbd36bbbe6bba96bb946bb7f6bb6a6bb556bb406bb2c6bb176bb0,
        0x26baee6bad96bac56bab06ba9c6ba886ba736ba5f6ba4b6ba376ba236ba0f6b9,
        0xfb6b9e76b9d46b9c06b9ac6b9996b9856b9726b95f6b94b6b9386b9256b9126b,
        0x8fe6b8eb6b8d86b8c66b8b36b8a06b88d6b87a6b8686b8556b8436b8306b81e6,
        0xb80c6b7f96b7e76b7d56b7c36b7b16b79f6b78d6b77b6b7696b7576b7466b734,
        0x6b7226b7116b6ff6b6ee6b6dd6b6cb6b6ba6b6a96b6986b6876b6766b6656b65,
        0x46b6436b6326b6216b6116b6006b5ef6b5df6b5ce6b5be6b5ae6b59d6b58d6b5,
        0x7d6b56d6b55d6b54d6b53d6b52d6b51d6b50d6b4fd6b4ee6b4de6b4ce6b4bf6b,
        0x4af6b4a06b4916b4816b4726b4636b4546b4456b4366b4276b4186b4096b3fa6,
        0xb3eb6b3dc6b3ce6b3bf6b3b16b3a26b3946b3856b3776b3696b35a6b34c6b33e,
        0x6b3306b3226b3146b3066b2f86b2eb6b2dd6b2cf6b2c16b2b46b2a66b2996b28,
        0xb6b27e6b2716b2636b2566b2496b23c6b22f6b2226b2156b2086b1fb6b1ee6b1,
        0xe26b1d56b1c86b1bc6b1af6b1a36b1966b18a6b17e6b1716b1656b1596b14d6b,
        0x1416b1356b1296b11d6b1116b1056b0fa6b0ee6b0e26b0d76b0cb6b0c06b0b46,
        0xb0a96b09e6b0926b0876b07c6b0716b0666b05b6b0506b0456b03a6b02f6b025,
        0x6b01a6b00f6b0056affa6aff06afe56afdb6afd16afc76afbc6afb26afa86af9,
        0xe6af946af8a6af806af766af6d6af636af596af4f6af466af3c6af336af296af,
        0x206af176af0e6af046aefb6aef26aee96aee06aed76aece6aec56aebd6aeb46a,
        0xeab6aea36ae9a6ae916ae896ae816ae786ae706ae686ae5f6ae576ae4f6ae476,
        0xae3f6ae376ae2f6ae276ae206ae186ae106ae096ae016adfa6adf26adeb6ade3,
        0x6addc6add56adce6adc66adbf6adb86adb16adaa6ada46ad9d6ad966ad8f6ad8,
        0x96ad826ad7b6ad756ad6e6ad686ad626ad5b6ad556ad4f6ad496ad436ad3d6ad,
        0x376ad316ad2b6ad256ad206ad1a6ad146ad0f6ad096ad046acfe6acf96acf46a,
        0xcee6ace96ace46acdf6acda6acd56acd06accb6acc76acc26acbd6acb86acb46,
        0xacaf6acab6aca66aca26ac9e6ac9a6ac956ac916ac8d6ac896ac856ac816ac7d,
        0x6ac7a6ac766ac726ac6f6ac6b6ac676ac646ac616ac5d6ac5a6ac576ac546ac5,
        0x06ac4d6ac4a6ac486ac456ac426ac3f6ac3c6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac246ac226ac206ac1e6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 189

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
        checkHeight grid (reachTick 139 189) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 189 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 189 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 189 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 189 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 189 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 189 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 189 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 189 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 189 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 189 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 189 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 189 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 189 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P189
