import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P178

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000747ff747fa747f3747e8747db747cb747b8747a37478a7476f747517473,
        0x07470d746e7746be74692746657463474602745cc745957455b7451f744e1744,
        0xa17445e7441a743d37438b74341742f5742a77425774206741b37415f7410974,
        0x0b27405973fff73fa473f4773ee973e8a73e2a73dc973d6773d0473ca073c3b7,
        0x3bd673b6f73b0873aa173a38739cf73965738fb7389073825737b97374d736e0,
        0x7367373606735997352b734bd7344e733e073371733027329473225731b57314,
        0x6730d77306872ff872f8972f1a72eab72e3c72dcd72d5e72cef72c8072c1172b,
        0xa372b3472ac672a58729ea7297d7290f728a272835727c87275c726ef7268372,
        0x617725ac72541724d67246b72400723967232c722c372259721f1721887211f7,
        0x20b77205071fe871f8171f1b71eb471e4e71de871d8371d1e71cb971c5571bf1,
        0x71b8d71b2a71ac671a6471a017199f7193e718dc7187b7181b717bb7175b716f,
        0xb7169c7163d715df7158071522714c5714687140b713af71352712f77129b712,
        0x40711e57118b71131710d77107e7102570fcc70f7470f1c70ec470e6c70e1570,
        0xdbf70d6870d1270cbc70c6770c1270bbd70b6970b1470ac170a6d70a1a709c77,
        0x097470922708d07087e7082d707dc7078b7073b706eb7069b7064b705fc705ad,
        0x7055f70510704c27047470427703da7038d70340702f4702a87025c70210701c,
        0x57017a7012f700e57009b70051700076ffbe6ff756ff2c6fee46fe9b6fe536fe,
        0x0c6fdc46fd7d6fd366fcef6fca96fc626fc1c6fbd76fb916fb4c6fb076fac26f,
        0xa7e6fa396f9f56f9b26f96e6f92b6f8e86f8a56f8626f8206f7de6f79c6f75a6,
        0xf7196f6d76f6966f6566f6156f5d56f5956f5556f5156f4d66f4966f4576f418,
        0x6f3da6f39b6f35d6f31f6f2e16f2a46f2676f2296f1ec6f1b06f1736f1376f0f,
        0xb6f0bf6f0836f0476f00c6efd16ef966ef5b6ef216eee66eeac6ee726ee386ed,
        0xff6edc56ed8c6ed536ed1a6ece16eca96ec706ec386ec006ebc96eb916eb596e,
        0xb226eaeb6eab46ea7d6ea476ea106e9da6e9a46e96e6e9396e9036e8ce6e8986,
        0xe8636e82f6e7fa6e7c56e7916e75d6e7296e6f56e6c16e68d6e65a6e6276e5f4,
        0x6e5c16e58e6e55b6e5296e4f66e4c46e4926e4606e42e6e3fd6e3cb6e39a6e36,
        0x96e3386e3076e2d66e2a66e2766e2456e2156e1e56e1b56e1866e1566e1276e0,
        0xf76e0c86e0996e06b6e03c6e00d6dfdf6dfb16df826df546df266def96decb6d,
        0xe9e6de706de436de166dde96ddbc6dd8f6dd636dd366dd0a6dcde6dcb26dc866,
        0xdc5a6dc2e6dc036dbd76dbac6db816db566db2b6db006dad56daab6da806da56,
        0x6da2c6da026d9d86d9ae6d9846d95a6d9316d9076d8de6d8b56d88c6d8636d83,
        0xa6d8126d7e96d7c06d7986d7706d7486d7206d6f86d6d06d6a86d6816d6596d6,
        0x326d60b6d5e36d5bc6d5966d56f6d5486d5216d4fb6d4d46d4ae6d4886d4626d,
        0x43c6d4166d3f06d3cb6d3a56d3806d35a6d3356d3106d2eb6d2c66d2a16d27c6,
        0xd2586d2336d20f6d1ea6d1c66d1a26d17e6d15a6d1366d1126d0ee6d0cb6d0a7,
        0x6d0846d0616d03e6d01a6cff76cfd46cfb26cf8f6cf6c6cf4a6cf276cf056cee,
        0x36cec16ce9e6ce7c6ce5b6ce396ce176cdf56cdd46cdb26cd916cd706cd4f6cd,
        0x2e6cd0d6ccec6cccb6ccaa6cc896cc696cc486cc286cc086cbe86cbc76cba76c,
        0xb876cb686cb486cb286cb086cae96cac96caaa6ca8b6ca6c6ca4c6ca2d6ca0e6,
        0xc9f06c9d16c9b26c9936c9756c9566c9386c91a6c8fb6c8dd6c8bf6c8a16c883,
        0x6c8666c8486c82a6c80d6c7ef6c7d26c7b46c7976c77a6c75d6c7406c7236c70,
        0x66c6e96c6cc6c6b06c6936c6766c65a6c63e6c6216c6056c5e96c5cd6c5b16c5,
        0x956c5796c55e6c5426c5266c50b6c4ef6c4d46c4b86c49d6c4826c4676c44c6c,
        0x4316c4166c3fb6c3e16c3c66c3ab6c3916c3766c35c6c3426c3276c30d6c2f36,
        0xc2d96c2bf6c2a56c28b6c2726c2586c23e6c2256c20b6c1f26c1d96c1bf6c1a6,
        0x6c18d6c1746c15b6c1426c1296c1106c0f86c0df6c0c66c0ae6c0956c07d6c06,
        0x56c04c6c0346c01c6c0046bfec6bfd46bfbc6bfa46bf8d6bf756bf5d6bf466bf,
        0x2e6bf176bf006bee86bed16beba6bea36be8c6be756be5e6be476be306be1a6b,
        0xe036bdec6bdd66bdbf6bda96bd936bd7c6bd666bd506bd3a6bd246bd0e6bcf86,
        0xbce26bccc6bcb76bca16bc8b6bc766bc606bc4b6bc366bc206bc0b6bbf66bbe1,
        0x6bbcc6bbb76bba26bb8d6bb786bb646bb4f6bb3a6bb266bb116bafd6bae86bad,
        0x46bac06baac6ba986ba836ba6f6ba5b6ba486ba346ba206ba0c6b9f96b9e56b9,
        0xd16b9be6b9aa6b9976b9846b9706b95d6b94a6b9376b9246b9116b8fe6b8eb6b,
        0x8d86b8c66b8b36b8a06b88e6b87b6b8696b8566b8446b8326b81f6b80d6b7fb6,
        0xb7e96b7d76b7c56b7b36b7a16b7906b77e6b76c6b75b6b7496b7376b7266b715,
        0x6b7036b6f26b6e16b6d06b6be6b6ad6b69c6b68b6b67a6b66a6b6596b6486b63,
        0x76b6276b6166b6066b5f56b5e56b5d46b5c46b5b46b5a46b5946b5846b5746b5,
        0x646b5546b5446b5346b5246b5146b5056b4f56b4e66b4d66b4c76b4b76b4a86b,
        0x4996b48a6b47a6b46b6b45c6b44d6b43e6b42f6b4216b4126b4036b3f46b3e66,
        0xb3d76b3c96b3ba6b3ac6b39d6b38f6b3816b3736b3646b3566b3486b33a6b32c,
        0x6b31e6b3116b3036b2f56b2e76b2da6b2cc6b2bf6b2b16b2a46b2966b2896b27,
        0xc6b26f6b2616b2546b2476b23a6b22d6b2206b2146b2076b1fa6b1ed6b1e16b1,
        0xd46b1c86b1bb6b1af6b1a26b1966b18a6b17d6b1716b1656b1596b14d6b1416b,
        0x1356b1296b11e6b1126b1066b0fa6b0ef6b0e36b0d86b0cc6b0c16b0b66b0aa6,
        0xb09f6b0946b0896b07e6b0736b0686b05d6b0526b0476b03c6b0326b0276b01c,
        0x6b0126b0076affd6aff26afe86afde6afd36afc96afbf6afb56afab6afa16af9,
        0x76af8d6af836af7a6af706af666af5c6af536af496af406af366af2d6af246af,
        0x1a6af116af086aeff6aef66aeed6aee46aedb6aed26aec96aec16aeb86aeaf6a,
        0xea76ae9e6ae966ae8d6ae856ae7d6ae746ae6c6ae646ae5c6ae546ae4c6ae446,
        0xae3c6ae346ae2c6ae246ae1d6ae156ae0d6ae066adfe6adf76adef6ade86ade1,
        0x6adda6add26adcb6adc46adbd6adb66adaf6ada86ada26ad9b6ad946ad8e6ad8,
        0x76ad806ad7a6ad736ad6d6ad676ad606ad5a6ad546ad4e6ad486ad426ad3c6ad,
        0x366ad306ad2a6ad256ad1f6ad196ad146ad0e6ad096ad036acfe6acf96acf36a,
        0xcee6ace96ace46acdf6acda6acd56acd06accb6acc66acc26acbd6acb86acb46,
        0xacaf6acab6aca76aca26ac9e6ac9a6ac966ac916ac8d6ac896ac856ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac406ac3d6ac3a6ac386ac356ac336ac306ac,
        0x2e6ac2c6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0d6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac026ac026ac026ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x747ff747fc747f6747ee747e2747d3747c2747ae747967477d74760747407471,
        0xe746fa746d2746a87467b7464c7461b745e7745b1745787453d74500744c1744,
        0x7f7443c743f6743af743667431a742ce7427f7422f741dd7418974134740dd74,
        0x0857402c73fd173f7573f1873eba73e5a73dfa73d9873d3673cd273c6e73c097,
        0x3ba373b3c73ad473a6c73a037399a73930738c57385a737ef7378373716736aa,
        0x7363d735cf73562734f47348573417733a87333a732cb7325c731ed7317e7310,
        0xe7309f7303072fc172f5172ee272e7372e0472d9572d2672cb772c4872bda72b,
        0x6b72afd72a8f72a21729b372946728d87286b727fe7279272725726b97264d72,
        0x5e1725767250b724a072435723cb72361722f77228e72225721bc72153720eb7,
        0x20837201c71fb571f4e71ee771e8171e1b71db571d5071ceb71c8771c2271bbf,
        0x71b5b71af871a9571a32719d07196e7190d718ac7184b717eb7178b7172b716c,
        0xb7166c7160e715af71551714f47149671439713dd7138071324712c97126e712,
        0x13711b87115e71104710aa7105170ff870fa070f4870ef070e9870e4170dea70,
        0xd9370d3d70ce770c9270c3c70be770b9370b3e70aea70a9770a43709f07099e7,
        0x094b708f9708a77085670805707b47076370713706c37067370624705d570586,
        0x70537704e97049b7044d70400703b3703667031a702ce7028270236701eb701a,
        0x0701557010a700c0700767002c6ffe36ff996ff506ff086febf6fe776fe2f6fd,
        0xe86fda06fd596fd126fccc6fc856fc3f6fbf96fbb46fb6e6fb296fae46faa06f,
        0xa5b6fa176f9d36f9906f94c6f9096f8c66f8836f8416f7ff6f7bd6f77b6f7396,
        0xf6f86f6b76f6766f6356f5f56f5b56f5756f5356f4f56f4b66f4776f4386f3f9,
        0x6f3bb6f37c6f33e6f3006f2c36f2856f2486f20b6f1ce6f1916f1556f1196f0d,
        0xd6f0a16f0656f02a6efef6efb36ef796ef3e6ef036eec96ee8f6ee556ee1b6ed,
        0xe26eda96ed6f6ed366ecfe6ecc56ec8d6ec546ec1c6ebe46ebad6eb756eb3e6e,
        0xb076ead06ea996ea626ea2c6e9f56e9bf6e9896e9536e91e6e8e86e8b36e87e6,
        0xe8496e8146e7df6e7ab6e7776e7436e70f6e6db6e6a76e6746e6406e60d6e5da,
        0x6e5a76e5746e5426e50f6e4dd6e4ab6e4796e4476e4166e3e46e3b36e3826e35,
        0x06e3206e2ef6e2be6e28e6e25d6e22d6e1fd6e1cd6e19d6e16e6e13e6e10f6e0,
        0xe06e0b16e0826e0536e0246dff66dfc86df996df6b6df3d6df106dee26deb46d,
        0xe876de5a6de2c6ddff6ddd26dda66dd796dd4d6dd206dcf46dcc86dc9c6dc706,
        0xdc446dc196dbed6dbc26db966db6b6db406db156daeb6dac06da956da6b6da41,
        0x6da176d9ed6d9c36d9996d96f6d9466d91c6d8f36d8ca6d8a06d8786d84f6d82,
        0x66d7fd6d7d56d7ac6d7846d75c6d7346d70c6d6e46d6bc6d6946d66d6d6466d6,
        0x1e6d5f76d5d06d5a96d5826d55b6d5356d50e6d4e86d4c16d49b6d4756d44f6d,
        0x4296d4036d3dd6d3b86d3926d36d6d3486d3226d2fd6d2d86d2b36d28f6d26a6,
        0xd2456d2216d1fc6d1d86d1b46d1906d16c6d1486d1246d1006d0dd6d0b96d096,
        0x6d0726d04f6d02c6d0096cfe66cfc36cfa06cf7e6cf5b6cf396cf166cef46ced,
        0x26ceb06ce8d6ce6c6ce4a6ce286ce066cde56cdc36cda26cd806cd5f6cd3e6cd,
        0x1d6ccfc6ccdb6ccba6cc9a6cc796cc596cc386cc186cbf86cbd76cbb76cb976c,
        0xb776cb586cb386cb186caf96cad96caba6ca9a6ca7b6ca5c6ca3d6ca1e6c9ff6,
        0xc9e06c9c16c9a36c9846c9666c9476c9296c90b6c8ec6c8ce6c8b06c8926c874,
        0x6c8576c8396c81b6c7fe6c7e06c7c36c7a66c7886c76b6c74e6c7316c7146c6f,
        0x76c6db6c6be6c6a16c6856c6686c64c6c6306c6136c5f76c5db6c5bf6c5a36c5,
        0x876c56b6c5506c5346c5186c4fd6c4e16c4c66c4ab6c4906c4756c4596c43e6c,
        0x4246c4096c3ee6c3d36c3b96c39e6c3846c3696c34f6c3346c31a6c3006c2e66,
        0xc2cc6c2b26c2986c27e6c2656c24b6c2326c2186c1ff6c1e56c1cc6c1b36c199,
        0x6c1806c1676c14e6c1356c11d6c1046c0eb6c0d36c0ba6c0a26c0896c0716c05,
        0x86c0406c0286c0106bff86bfe06bfc86bfb06bf986bf816bf696bf526bf3a6bf,
        0x236bf0b6bef46bedd6bec56beae6be976be806be696be526be3c6be256be0e6b,
        0xdf86bde16bdcb6bdb46bd9e6bd876bd716bd5b6bd456bd2f6bd196bd036bced6,
        0xbcd76bcc26bcac6bc966bc816bc6b6bc566bc406bc2b6bc166bc016bbec6bbd6,
        0x6bbc16bbac6bb986bb836bb6e6bb596bb456bb306bb1c6bb076baf36bade6bac,
        0xa6bab66baa26ba8d6ba796ba656ba526ba3e6ba2a6ba166ba026b9ef6b9db6b9,
        0xc86b9b46b9a16b98d6b97a6b9676b9546b9416b92d6b91a6b9076b8f56b8e26b,
        0x8cf6b8bc6b8aa6b8976b8846b8726b85f6b84d6b83b6b8296b8166b8046b7f26,
        0xb7e06b7ce6b7bc6b7aa6b7986b7876b7756b7636b7526b7406b72f6b71d6b70c,
        0x6b6fb6b6e96b6d86b6c76b6b66b6a56b6946b6836b6726b6616b6506b6406b62,
        0xf6b61f6b60e6b5fd6b5ed6b5dd6b5cc6b5bc6b5ac6b59c6b58c6b57c6b56c6b5,
        0x5c6b54c6b53c6b52c6b51c6b50d6b4fd6b4ed6b4de6b4cf6b4bf6b4b06b4a06b,
        0x4916b4826b4736b4646b4556b4466b4376b4286b4196b40a6b3fc6b3ed6b3de6,
        0xb3d06b3c16b3b36b3a56b3966b3886b37a6b36b6b35d6b34f6b3416b3336b325,
        0x6b3176b30a6b2fc6b2ee6b2e16b2d36b2c56b2b86b2aa6b29d6b2906b2826b27,
        0x56b2686b25b6b24e6b2416b2346b2276b21a6b20d6b2006b1f46b1e76b1da6b1,
        0xce6b1c16b1b56b1a86b19c6b1906b1846b1776b16b6b15f6b1536b1476b13b6b,
        0x12f6b1236b1186b10c6b1006b0f56b0e96b0de6b0d26b0c76b0bb6b0b06b0a56,
        0xb09a6b08e6b0836b0786b06d6b0626b0576b04d6b0426b0376b02c6b0226b017,
        0x6b00d6b0026aff86afed6afe36afd96afce6afc46afba6afb06afa66af9c6af9,
        0x26af886af7e6af756af6b6af616af586af4e6af456af3b6af326af286af1f6af,
        0x166af0d6af046aefa6aef16aee86aee06aed76aece6aec56aebc6aeb46aeab6a,
        0xea26ae9a6ae916ae896ae816ae786ae706ae686ae606ae586ae506ae486ae406,
        0xae386ae306ae286ae206ae196ae116ae0a6ae026adfb6adf36adec6ade46addd,
        0x6add66adcf6adc86adc16adba6adb36adac6ada56ad9e6ad986ad916ad8a6ad8,
        0x46ad7d6ad776ad706ad6a6ad646ad5d6ad576ad516ad4b6ad456ad3f6ad396ad,
        0x336ad2d6ad276ad226ad1c6ad166ad116ad0b6ad066ad016acfb6acf66acf16a,
        0xceb6ace66ace16acdc6acd76acd26acce6acc96acc46acbf6acbb6acb66acb26,
        0xacad6aca96aca46aca06ac9c6ac986ac936ac8f6ac8b6ac876ac846ac806ac7c,
        0x6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac566ac536ac5,
        0x06ac4c6ac4a6ac476ac446ac416ac3e6ac3c6ac396ac366ac346ac316ac2f6ac,
        0x2d6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac196ac176ac156a,
        0xc146ac126ac116ac0f6ac0e6ac0d6ac0c6ac0a6ac096ac086ac076ac066ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 178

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
        checkHeight grid (reachTick 139 178) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 178 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 139 178 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 139 178 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 178 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P178
