import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fd763f3763e2763cc763ae7638b7636176331762fb762bf7627d7623,
        0x6761ea7619776140760e4760837601d75fb375f4475ed275e5c75de275d6475c,
        0xe275c5e75bd775b4d75ac075a317599f7590b75875757de75744756a97560c75,
        0x56e754cf7542f7538e752eb75249751a5751017505c74fb774f1174e6b74dc57,
        0x4d1f74c7974bd374b2d74a87749e17493b74895747f07474c746a7746037455f,
        0x744bc7441a74377742d67423574194740f57405573fb773f1973e7c73ddf73d4,
        0x373ca873c0e73b7473adb73a43739ab739157387e737e973755736c17362e735,
        0x9c7350b7347a733ea7335b732cc7323f731b2731267309b7301072f8672efe72,
        0xe7572dee72d6772ce172c5c72bd772b5372ad072a4e729cc7294b728cb7284b7,
        0x27cd7274f726d172654725d87255d724e272468723ef72376722fe7228772210,
        0x7219a72125720b07203c71fc871f5571ee371e7171e0071d8f71d1f71cb071c4,
        0x171bd371b6671af871a8c71a20719b57194a718e0718767180d717a47173c716,
        0xd57166d71607715a17153b714d6714727140e713aa71347712e5712837122171,
        0x1c071160710ff710a07104070fe270f8370f2670ec870e6b70e0f70db270d577,
        0x0cfc70ca170c4670bec70b9370b3a70ae170a8870a31709d9709827092b708d5,
        0x7087f70829707d47077f7072b706d77068370630705dd7058a70538704e67049,
        0x470443703f2703a27035270302702b27026370214701c6701787012a700dc700,
        0x8f700426fff66ffaa6ff5e6ff126fec76fe7c6fe316fde76fd9d6fd536fd0a6f,
        0xcc06fc776fc2f6fbe76fb9f6fb576fb0f6fac86fa816fa3b6f9f46f9ae6f9696,
        0xf9236f8de6f8996f8546f8106f7cb6f7876f7446f7006f6bd6f67a6f6386f5f5,
        0x6f5b36f5716f52f6f4ee6f4ad6f46c6f42b6f3eb6f3ab6f36b6f32b6f2eb6f2a,
        0xc6f26d6f22e6f1ef6f1b16f1736f1356f0f76f0ba6f07c6f03f6f0036efc66ef,
        0x8a6ef4d6ef116eed66ee9a6ee5f6ee236ede96edae6ed736ed396ecff6ecc56e,
        0xc8b6ec526ec186ebdf6eba66eb6d6eb356eafc6eac46ea8c6ea546ea1d6e9e56,
        0xe9ae6e9776e9406e9096e8d36e89c6e8666e8306e7fa6e7c56e78f6e75a6e725,
        0x6e6f06e6bb6e6876e6526e61e6e5ea6e5b66e5826e54f6e51b6e4e86e4b56e48,
        0x26e44f6e41d6e3ea6e3b86e3866e3546e3226e2f06e2bf6e28d6e25c6e22b6e1,
        0xfa6e1ca6e1996e1696e1386e1086e0d86e0a86e0796e0496e01a6dfea6dfbb6d,
        0xf8c6df5e6df2f6df006ded26dea46de766de486de1a6ddec6ddbf6dd916dd646,
        0xdd376dd0a6dcdd6dcb06dc836dc576dc2b6dbfe6dbd26dba66db7b6db4f6db23,
        0x6daf86dacd6daa16da766da4b6da216d9f66d9cb6d9a16d9776d94c6d9226d8f,
        0x86d8cf6d8a56d87b6d8526d8296d7ff6d7d66d7ad6d7846d75c6d7336d70b6d6,
        0xe26d6ba6d6926d66a6d6426d61a6d5f26d5cb6d5a36d57c6d5556d52d6d5066d,
        0x4df6d4b96d4926d46b6d4456d41f6d3f86d3d26d3ac6d3866d3606d33b6d3156,
        0xd2ef6d2ca6d2a56d27f6d25a6d2356d2106d1ec6d1c76d1a26d17e6d1596d135,
        0x6d1116d0ed6d0c96d0a56d0816d05e6d03a6d0176cff36cfd06cfad6cf8a6cf6,
        0x76cf446cf216cefe6cedb6ceb96ce966ce746ce526ce306ce0e6cdec6cdca6cd,
        0xa86cd866cd656cd436cd226cd016ccdf6ccbe6cc9d6cc7c6cc5b6cc3b6cc1a6c,
        0xbf96cbd96cbb86cb986cb786cb586cb386cb186caf86cad86cab86ca986ca796,
        0xca596ca3a6ca1b6c9fc6c9dc6c9bd6c99e6c9806c9616c9426c9236c9056c8e6,
        0x6c8c86c8aa6c88b6c86d6c84f6c8316c8136c7f66c7d86c7ba6c79d6c77f6c76,
        0x26c7446c7276c70a6c6ed6c6d06c6b36c6966c6796c65d6c6406c6236c6076c5,
        0xeb6c5ce6c5b26c5966c57a6c55e6c5426c5266c50a6c4ef6c4d36c4b76c49c6c,
        0x4806c4656c44a6c42f6c4146c3f86c3de6c3c36c3a86c38d6c3726c3586c33d6,
        0xc3236c3086c2ee6c2d46c2ba6c2a06c2866c26c6c2526c2386c21e6c2056c1eb,
        0x6c1d16c1b86c19f6c1856c16c6c1536c13a6c1216c1086c0ef6c0d66c0bd6c0a,
        0x46c08c6c0736c05b6c0426c02a6c0126bff96bfe16bfc96bfb16bf996bf816bf,
        0x696bf526bf3a6bf226bf0b6bef36bedc6bec46bead6be966be7f6be686be516b,
        0xe3a6be236be0c6bdf56bdde6bdc86bdb16bd9b6bd846bd6e6bd576bd416bd2b6,
        0xbd156bcff6bce96bcd36bcbd6bca76bc916bc7c6bc666bc506bc3b6bc256bc10,
        0x6bbfb6bbe56bbd06bbbb6bba66bb916bb7c6bb676bb526bb3d6bb296bb146bb0,
        0x06baeb6bad76bac26baae6ba996ba856ba716ba5d6ba496ba356ba216ba0d6b9,
        0xf96b9e66b9d26b9be6b9ab6b9976b9846b9706b95d6b94a6b9366b9236b9106b,
        0x8fd6b8ea6b8d76b8c46b8b16b89f6b88c6b8796b8676b8546b8426b82f6b81d6,
        0xb80b6b7f86b7e66b7d46b7c26b7b06b79e6b78c6b77a6b7696b7576b7456b734,
        0x6b7226b7116b6ff6b6ee6b6dc6b6cb6b6ba6b6a96b6986b6876b6766b6656b65,
        0x46b6436b6326b6216b6116b6006b5f06b5df6b5cf6b5be6b5ae6b59e6b58d6b5,
        0x7d6b56d6b55d6b54d6b53d6b52d6b51d6b50e6b4fe6b4ee6b4df6b4cf6b4c06b,
        0x4b06b4a16b4916b4826b4736b4646b4556b4466b4376b4286b4196b40a6b3fb6,
        0xb3ec6b3de6b3cf6b3c06b3b26b3a36b3956b3876b3786b36a6b35c6b34e6b33f,
        0x6b3316b3236b3156b3086b2fa6b2ec6b2de6b2d16b2c36b2b56b2a86b29a6b28,
        0xd6b2806b2726b2656b2586b24b6b23e6b2316b2246b2176b20a6b1fd6b1f06b1,
        0xe36b1d76b1ca6b1be6b1b16b1a56b1986b18c6b1806b1736b1676b15b6b14f6b,
        0x1436b1376b12b6b11f6b1136b1076b0fc6b0f06b0e46b0d96b0cd6b0c26b0b66,
        0xb0ab6b0a06b0956b0896b07e6b0736b0686b05d6b0526b0476b03c6b0326b027,
        0x6b01c6b0126b0076affd6aff26afe86afdd6afd36afc96afbf6afb46afaa6afa,
        0x06af966af8c6af826af796af6f6af656af5b6af526af486af3f6af356af2c6af,
        0x226af196af106af076aefd6aef46aeeb6aee26aed96aed06aec86aebf6aeb66a,
        0xead6aea56ae9c6ae946ae8b6ae836ae7a6ae726ae6a6ae626ae5a6ae516ae496,
        0xae416ae396ae326ae2a6ae226ae1a6ae136ae0b6ae036adfc6adf46aded6ade6,
        0x6adde6add76add06adc96adc26adbb6adb46adad6ada66ad9f6ad986ad916ad8,
        0xb6ad846ad7e6ad776ad716ad6a6ad646ad5e6ad576ad516ad4b6ad456ad3f6ad,
        0x396ad336ad2d6ad276ad226ad1c6ad166ad116ad0b6ad066ad006acfb6acf66a,
        0xcf06aceb6ace66ace16acdc6acd76acd26accd6acc86acc46acbf6acba6acb66,
        0xacb16acad6aca86aca46ac9f6ac9b6ac976ac936ac8f6ac8b6ac876ac836ac7f,
        0x6ac7b6ac776ac746ac706ac6c6ac696ac656ac626ac5f6ac5b6ac586ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac406ac3d6ac3b6ac386ac366ac336ac316ac,
        0x2e6ac2c6ac2a6ac286ac256ac236ac216ac1f6ac1d6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763fe763f8763eb763d7763bd7639d763767634976316762dd7629e7625a7621,
        0x0761c07616c76112760b37605075fe875f7b75f0b75e9775e1e75da275d2375c,
        0xa075c1a75b9275b0675a78759e775955758c07582975791756f67565a755bd75,
        0x51e7547f753de7533c7529a751f675152750ae7500974f6474ebe74e1874d727,
        0x4ccc74c2574b7f74ad974a337498d748e8748427479e746f974655745b17450d,
        0x7446b743c87432674285741e474144740a57400673f6873eca73e2d73d9173cf,
        0x573c5b73bc173b2773a8f739f773960738c9738347379f7370b73677735e5735,
        0x53734c273432733a27331373285731f87316c730e07305572fcb72f4272eb972,
        0xe3172daa72d2472c9e72c1972b9572b1272a8f72a0d7298b7290b7288b7280c7,
        0x278d7271072693726167259b72520724a57242b723b27233a722c27224b721d5,
        0x7215f720ea720767200271f8e71f1c71eaa71e3871dc771d5771ce871c7971c0,
        0xa71b9c71b2f71ac271a56719ea7197f71915718ab71841717d87177071708716,
        0xa17163a715d47156e71509714a471440713dc7137971316712b471252711f171,
        0x1907112f710cf710707101170fb270f5470ef770e9970e3d70de070d8570d297,
        0x0cce70c7370c1970bbf70b6670b0d70ab570a5c70a05709ad7095670900708aa,
        0x70854707fe707a97075570701706ad7065970606705b3705617050f704bd7046,
        0xc7041b703ca7037a7032a702da7028b7023c701ed7019f7015170103700b6700,
        0x697001c6ffd06ff846ff386feec6fea16fe566fe0c6fdc26fd786fd2e6fce56f,
        0xc9c6fc536fc0b6fbc36fb7b6fb336faec6faa56fa5e6fa186f9d16f98b6f9466,
        0xf9006f8bb6f8766f8326f7ed6f7a96f7666f7226f6df6f69c6f6596f6166f5d4,
        0x6f5926f5506f50f6f4cd6f48c6f44c6f40b6f3cb6f38b6f34b6f30b6f2cc6f28,
        0xc6f24d6f20f6f1d06f1926f1546f1166f0d86f09b6f05e6f0216efe46efa86ef,
        0x6b6ef2f6eef36eeb86ee7c6ee416ee066edcb6ed906ed566ed1c6ece26eca86e,
        0xc6e6ec356ebfc6ebc26eb8a6eb516eb186eae06eaa86ea706ea386ea016e9ca6,
        0xe9926e95b6e9256e8ee6e8b86e8816e84b6e8156e7e06e7aa6e7756e73f6e70a,
        0x6e6d66e6a16e66c6e6386e6046e5d06e59c6e5686e5356e5026e4ce6e49b6e46,
        0x96e4366e4036e3d16e39f6e36d6e33b6e3096e2d76e2a66e2756e2446e2136e1,
        0xe26e1b16e1816e1506e1206e0f06e0c06e0906e0616e0316e0026dfd36dfa46d,
        0xf756df466df186dee96debb6de8d6de5f6de316de036ddd56dda86dd7a6dd4d6,
        0xdd206dcf36dcc66dc9a6dc6d6dc416dc146dbe86dbbc6db906db656db396db0e,
        0x6dae26dab76da8c6da616da366da0b6d9e16d9b66d98c6d9626d9376d90d6d8e,
        0x46d8ba6d8906d8676d83d6d8146d7eb6d7c26d7996d7706d7476d71f6d6f66d6,
        0xce6d6a66d67e6d6566d62e6d6066d5de6d5b76d5906d5686d5416d51a6d4f36d,
        0x4cc6d4a56d47f6d4586d4326d40b6d3e56d3bf6d3996d3736d34d6d3286d3026,
        0xd2dd6d2b76d2926d26d6d2486d2236d1fe6d1d96d1b56d1906d16c6d1476d123,
        0x6d0ff6d0db6d0b76d0936d06f6d04c6d0286d0056cfe16cfbe6cf9b6cf786cf5,
        0x56cf326cf0f6ceed6ceca6cea86ce856ce636ce416ce1f6cdfd6cddb6cdb96cd,
        0x976cd766cd546cd336cd116ccf06cccf6ccae6cc8d6cc6c6cc4b6cc2a6cc0a6c,
        0xbe96cbc96cba86cb886cb686cb486cb286cb086cae86cac86caa86ca896ca696,
        0xca4a6ca2a6ca0b6c9ec6c9cd6c9ae6c98f6c9706c9516c9336c9146c8f66c8d7,
        0x6c8b96c89b6c87c6c85e6c8406c8226c8056c7e76c7c96c7ab6c78e6c7706c75,
        0x36c7366c7196c6fb6c6de6c6c16c6a56c6886c66b6c64e6c6326c6156c5f96c5,
        0xdc6c5c06c5a46c5886c56c6c5506c5346c5186c4fc6c4e16c4c56c4aa6c48e6c,
        0x4736c4576c43c6c4216c4066c3eb6c3d06c3b56c39a6c3806c3656c34b6c3306,
        0xc3166c2fb6c2e16c2c76c2ad6c2936c2796c25f6c2456c22b6c2116c1f86c1de,
        0x6c1c56c1ab6c1926c1796c15f6c1466c12d6c1146c0fb6c0e26c0c96c0b16c09,
        0x86c07f6c0676c04e6c0366c01e6c0066bfed6bfd56bfbd6bfa56bf8d6bf756bf,
        0x5e6bf466bf2e6bf176beff6bee86bed06beb96bea26be8a6be736be5c6be456b,
        0xe2e6be176be016bdea6bdd36bdbc6bda66bd8f6bd796bd636bd4c6bd366bd206,
        0xbd0a6bcf46bcde6bcc86bcb26bc9c6bc866bc716bc5b6bc466bc306bc1b6bc05,
        0x6bbf06bbdb6bbc66bbb16bb9b6bb866bb726bb5d6bb486bb336bb1e6bb0a6baf,
        0x56bae16bacc6bab86baa46ba8f6ba7b6ba676ba536ba3f6ba2b6ba176ba036b9,
        0xef6b9dc6b9c86b9b46b9a16b98d6b97a6b9676b9536b9406b92d6b91a6b9076b,
        0x8f46b8e16b8ce6b8bb6b8a86b8956b8836b8706b85d6b84b6b8396b8266b8146,
        0xb8026b7ef6b7dd6b7cb6b7b96b7a76b7956b7836b7716b7606b74e6b73c6b72b,
        0x6b7196b7086b6f66b6e56b6d46b6c26b6b16b6a06b68f6b67e6b66d6b65c6b64,
        0xb6b63b6b62a6b6196b6086b5f86b5e76b5d76b5c66b5b66b5a66b5966b5856b5,
        0x756b5656b5556b5456b5356b5256b5166b5066b4f66b4e66b4d76b4c76b4b86b,
        0x4a86b4996b48a6b47b6b46b6b45c6b44d6b43e6b42f6b4206b4116b4026b3f46,
        0xb3e56b3d66b3c86b3b96b3ab6b39c6b38e6b37f6b3716b3636b3556b3476b338,
        0x6b32a6b31c6b30f6b3016b2f36b2e56b2d76b2ca6b2bc6b2af6b2a16b2946b28,
        0x66b2796b26c6b25e6b2516b2446b2376b22a6b21d6b2106b2036b1f76b1ea6b1,
        0xdd6b1d06b1c46b1b76b1ab6b19e6b1926b1866b1796b16d6b1616b1556b1496b,
        0x13d6b1316b1256b1196b10d6b1026b0f66b0ea6b0df6b0d36b0c86b0bc6b0b16,
        0xb0a56b09a6b08f6b0846b0796b06e6b0636b0586b04d6b0426b0376b02c6b022,
        0x6b0176b00c6b0026aff76afed6afe36afd86afce6afc46afb96afaf6afa56af9,
        0xb6af916af876af7e6af746af6a6af606af576af4d6af436af3a6af306af276af,
        0x1e6af146af0b6af026aef96aef06aee76aede6aed56aecc6aec36aeba6aeb26a,
        0xea96aea16ae986ae8f6ae876ae7f6ae766ae6e6ae666ae5e6ae556ae4d6ae456,
        0xae3d6ae356ae2e6ae266ae1e6ae166ae0f6ae076ae006adf86adf16ade96ade2,
        0x6addb6add36adcc6adc56adbe6adb76adb06ada96ada26ad9c6ad956ad8e6ad8,
        0x76ad816ad7a6ad746ad6d6ad676ad616ad5a6ad546ad4e6ad486ad426ad3c6ad,
        0x366ad306ad2a6ad256ad1f6ad196ad146ad0e6ad086ad036acfe6acf86acf36a,
        0xcee6ace96ace36acde6acd96acd46acd06accb6acc66acc16acbd6acb86acb36,
        0xacaf6acaa6aca66aca26ac9d6ac996ac956ac916ac8d6ac896ac856ac816ac7d,
        0x6ac796ac766ac726ac6e6ac6b6ac676ac646ac606ac5d6ac5a6ac576ac536ac5,
        0x06ac4d6ac4a6ac476ac446ac426ac3f6ac3c6ac3a6ac376ac346ac326ac306ac,
        0x2d6ac2b6ac296ac266ac246ac226ac206ac1e6ac1c6ac1b6ac196ac176ac166a,
        0xc146ac126ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 185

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
        checkHeight grid (reachTick 139 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 185 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 185 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 185 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 185 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 185 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 185 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P185
