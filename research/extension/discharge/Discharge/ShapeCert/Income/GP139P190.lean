import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777fa777e8777cb777a27776d7772e776e37768f77630775c677554774d,
        0x877454773c87733377297771f57714c7709d76fe876f2f76e7176daf76ce876c,
        0x1e76b5176a80769ae768d876801767297664f7657376498763ba762dd761ff76,
        0x1217604375f6475e8675da875ccc75bef75b1375a377595d75883757ab756d37,
        0x55fc75527754537537f752ad751dd7510d7503f74f7274ea774ddc74d1474c4c,
        0x74b8674ac1749fe7493c7487b747bc746fe7464274587744cd744157435e742a,
        0x8741f4741417408f73fdf73f3073e8273dd673d2a73c8073bd873b3073a8a739,
        0xe5739417389f737fe7375d736be7362073584734e87344d733b47331b7328473,
        0x1ee73159730c57303272fa072f0f72e7f72def72d6172cd472c4872bbd72b327,
        0x2aa972a2172999729127288d7280872784727007267e725fd7257c724fc7247d,
        0x723ff7238172305722897220d7219372119720a17202871fb171f3a71ec471e4,
        0xf71dda71d6671cf371c8171c0f71b9d71b2d71abd71a4e719df7197171903718,
        0x977182b717bf71754716ea7168071616715ae71546714de7147771411713ab71,
        0x346712e17127d71219711b671153710f17108f7102e70fcd70f6d70f0d70eae7,
        0x0e4f70df170d9370d3670cd970c7d70c2170bc570b6a70b1070ab670a5c70a02,
        0x709aa70951708f9708a27084a707f47079d70747706f27069c70648705f37059,
        0xf7054c704f8704a57045370401703af7035e7030d702bc7026c7021c701cc701,
        0x7d7012e700df70091700436fff66ffa96ff5c6ff0f6fec36fe776fe2b6fde06f,
        0xd956fd4a6fd006fcb66fc6c6fc236fbda6fb916fb486fb006fab86fa716fa296,
        0xf9e26f99b6f9556f90f6f8c96f8836f83e6f7f96f7b46f76f6f72b6f6e76f6a3,
        0x6f6606f61c6f5d96f5976f5546f5126f4d06f48e6f44d6f40c6f3cb6f38a6f34,
        0xa6f3096f2c96f28a6f24a6f20b6f1cc6f18d6f14e6f1106f0d26f0946f0566f0,
        0x196efdc6ef9f6ef626ef256eee96eead6ee716ee356edfa6edbe6ed836ed486e,
        0xd0e6ecd36ec996ec5f6ec256ebeb6ebb26eb796eb406eb076eace6ea966ea5d6,
        0xea256e9ed6e9b66e97e6e9476e9106e8d96e8a26e86c6e8356e7ff6e7c96e793,
        0x6e75d6e7286e6f36e6be6e6896e6546e61f6e5eb6e5b66e5826e54e6e51b6e4e,
        0x76e4b46e4806e44d6e41a6e3e86e3b56e3836e3506e31e6e2ec6e2ba6e2896e2,
        0x576e2266e1f56e1c46e1936e1626e1326e1016e0d16e0a16e0716e0416e0126d,
        0xfe26dfb36df846df556df266def76dec86de9a6de6b6de3d6de0f6dde16ddb36,
        0xdd866dd586dd2b6dcfe6dcd16dca46dc776dc4a6dc1e6dbf16dbc56db996db6d,
        0x6db416db156daea6dabe6da936da686da3c6da116d9e76d9bc6d9916d9676d93,
        0xd6d9126d8e86d8be6d8946d86b6d8416d8186d7ee6d7c56d79c6d7736d74a6d7,
        0x216d6f96d6d06d6a86d67f6d6576d62f6d6076d5df6d5b86d5906d5696d5416d,
        0x51a6d4f36d4cc6d4a56d47e6d4576d4316d40a6d3e46d3be6d3976d3716d34b6,
        0xd3266d3006d2da6d2b56d28f6d26a6d2456d2206d1fb6d1d66d1b16d18c6d168,
        0x6d1436d11f6d0fb6d0d76d0b26d08e6d06b6d0476d0236d0006cfdc6cfb96cf9,
        0x56cf726cf4f6cf2c6cf096cee76cec46cea16ce7f6ce5c6ce3a6ce186cdf66cd,
        0xd46cdb26cd906cd6e6cd4d6cd2b6cd0a6cce86ccc76cca66cc856cc646cc436c,
        0xc226cc016cbe06cbc06cb9f6cb7f6cb5f6cb3e6cb1e6cafe6cade6cabf6ca9f6,
        0xca7f6ca606ca406ca216ca016c9e26c9c36c9a46c9856c9666c9476c9286c90a,
        0x6c8eb6c8cd6c8ae6c8906c8726c8536c8356c8176c7f96c7dc6c7be6c7a06c78,
        0x26c7656c7486c72a6c70d6c6f06c6d36c6b66c6996c67c6c65f6c6426c6266c6,
        0x096c5ed6c5d06c5b46c5986c57b6c55f6c5436c5276c50b6c4f06c4d46c4b86c,
        0x49d6c4816c4666c44a6c42f6c4146c3f96c3de6c3c36c3a86c38d6c3726c3586,
        0xc33d6c3226c3086c2ee6c2d36c2b96c29f6c2856c26b6c2516c2376c21d6c203,
        0x6c1ea6c1d06c1b76c19d6c1846c16a6c1516c1386c11f6c1066c0ed6c0d46c0b,
        0xb6c0a26c08a6c0716c0586c0406c0276c00f6bff76bfdf6bfc66bfae6bf966bf,
        0x7e6bf676bf4f6bf376bf1f6bf086bef06bed96bec16beaa6be936be7b6be646b,
        0xe4d6be366be1f6be086bdf16bddb6bdc46bdad6bd976bd806bd6a6bd536bd3d6,
        0xbd276bd116bcfa6bce46bcce6bcb86bca36bc8d6bc776bc616bc4c6bc366bc21,
        0x6bc0b6bbf66bbe16bbcb6bbb66bba16bb8c6bb776bb626bb4d6bb386bb246bb0,
        0xf6bafa6bae66bad16babd6baa86ba946ba806ba6c6ba576ba436ba2f6ba1b6ba,
        0x076b9f46b9e06b9cc6b9b86b9a56b9916b97e6b96a6b9576b9446b9306b91d6b,
        0x90a6b8f76b8e46b8d16b8be6b8ab6b8986b8866b8736b8606b84e6b83b6b8296,
        0xb8176b8046b7f26b7e06b7ce6b7bc6b7aa6b7986b7866b7746b7626b7506b73f,
        0x6b72d6b71b6b70a6b6f86b6e76b6d66b6c46b6b36b6a26b6916b6806b66f6b65,
        0xe6b64d6b63c6b62b6b61a6b60a6b5f96b5e96b5d86b5c86b5b76b5a76b5976b5,
        0x866b5766b5666b5566b5466b5366b5266b5166b5076b4f76b4e76b4d86b4c86b,
        0x4b86b4a96b49a6b48a6b47b6b46c6b45d6b44d6b43e6b42f6b4206b4116b4036,
        0xb3f46b3e56b3d66b3c86b3b96b3aa6b39c6b38e6b37f6b3716b3636b3546b346,
        0x6b3386b32a6b31c6b30e6b3006b2f26b2e56b2d76b2c96b2bc6b2ae6b2a16b29,
        0x36b2866b2786b26b6b25e6b2516b2436b2366b2296b21c6b20f6b2026b1f66b1,
        0xe96b1dc6b1cf6b1c36b1b66b1aa6b19d6b1916b1856b1786b16c6b1606b1546b,
        0x1486b13c6b1306b1246b1186b10c6b1006b0f56b0e96b0dd6b0d26b0c66b0bb6,
        0xb0af6b0a46b0996b08d6b0826b0776b06c6b0616b0566b04b6b0406b0356b02b,
        0x6b0206b0156b00b6b0006aff66afeb6afe16afd66afcc6afc26afb86afae6afa,
        0x46af996af906af866af7c6af726af686af5e6af556af4b6af426af386af2f6af,
        0x256af1c6af136af096af006aef76aeee6aee56aedc6aed36aeca6aec16aeb96a,
        0xeb06aea76ae9f6ae966ae8e6ae856ae7d6ae746ae6c6ae646ae5c6ae536ae4b6,
        0xae436ae3b6ae336ae2c6ae246ae1c6ae146ae0d6ae056adfe6adf66adef6ade7,
        0x6ade06add96add16adca6adc36adbc6adb56adae6ada76ada06ad9a6ad936ad8,
        0xc6ad856ad7f6ad786ad726ad6b6ad656ad5f6ad596ad526ad4c6ad466ad406ad,
        0x3a6ad346ad2e6ad286ad236ad1d6ad176ad126ad0c6ad076ad016acfc6acf66a,
        0xcf16acec6ace76ace26acdd6acd86acd36acce6acc96acc46acbf6acbb6acb66,
        0xacb26acad6aca96aca46aca06ac9c6ac986ac936ac8f6ac8b6ac876ac836ac7f,
        0x6ac7c6ac786ac746ac706ac6d6ac696ac666ac626ac5f6ac5c6ac586ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac406ac3e6ac3b6ac386ac366ac336ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac236ac216ac1f6ac1e6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fd777f1777da777b6777877774e77709776b97765f775fb7758d775167749,
        0x67740e7737d772e577246771a0770f47704276f8b76ed076e0f76d4b76c8276b,
        0xb676ae876a16769427686c76794766bb765e076505764287634b7626d7618f76,
        0x0b175fd375ef575e1775d3975c5d75b8075aa4759ca758f0758177573e756677,
        0x5591754bc753e8753167524475174750a574fd874f0c74e4174d7774caf74be8,
        0x74b2374a5f7499c748db7481b7475d746a0745e47452974470743b9743027424,
        0xd7419a740e77403673f8773ed873e2b73d8073cd573c2c73b8473add73a37739,
        0x93738f07384e737ad7370d7366f735d2735357349a7340073367732d07323973,
        0x1a37310e7307b72fe872f5772ec672e3772da872d1a72c8e72c0272b7772aee7,
        0x2a65729dd72955728cf7284a727c572742726bf7263d725bc7253c724bc7243e,
        0x723c072343722c67224b721d072156720dd7206471fec71f7571eff71e8971e1,
        0x471da071d2d71cba71c4771bd671b6571af571a8571a16719a87193a718cd718,
        0x60717f5717897171f716b47164b715e27157a71512714ab71444713de7137871,
        0x313712af7124b711e77118471122710c07105e70ffd70f9d70f3d70ede70e7f7,
        0x0e2070dc270d6570d0770cab70c4f70bf370b9870b3d70ae270a8970a2f709d6,
        0x7097d70925708cd708767081f707c8707727071c706c7706727061d705c97057,
        0x570522704cf7047c7042a703d87038670335702e47029470244701f4701a4701,
        0x5570107700b87006a7001c6ffcf6ff826ff356fee96fe9d6fe516fe066fdba6f,
        0xd706fd256fcdb6fc916fc486fbfe6fbb56fb6d6fb246fadc6fa946fa4d6fa066,
        0xf9bf6f9786f9326f8ec6f8a66f8606f81b6f7d66f7926f74d6f7096f6c56f681,
        0x6f63e6f5fb6f5b86f5756f5336f4f16f4af6f46e6f42c6f3eb6f3aa6f36a6f32,
        0x96f2e96f2a96f26a6f22a6f1eb6f1ac6f16e6f12f6f0f16f0b36f0756f0376ef,
        0xfa6efbd6ef806ef436ef076eecb6ee8f6ee536ee176eddc6eda16ed666ed2b6e,
        0xcf06ecb66ec7c6ec426ec086ebcf6eb956eb5c6eb236eaea6eab26ea7a6ea416,
        0xea096e9d26e99a6e9636e92b6e8f46e8bd6e8876e8506e81a6e7e46e7ae6e778,
        0x6e7436e70d6e6d86e6a36e66e6e6396e6056e5d16e59c6e5686e5356e5016e4c,
        0xd6e49a6e4676e4346e4016e3ce6e39c6e3696e3376e3056e2d36e2a26e2706e2,
        0x3f6e20d6e1dc6e1ab6e17b6e14a6e11a6e0e96e0b96e0896e0596e0296dffa6d,
        0xfca6df9b6df6c6df3d6df0e6dedf6deb16de836de546de266ddf86ddca6dd9d6,
        0xdd6f6dd426dd146dce76dcba6dc8d6dc616dc346dc076dbdb6dbaf6db836db57,
        0x6db2b6daff6dad46daa86da7d6da526da276d9fc6d9d16d9a76d97c6d9526d92,
        0x76d8fd6d8d36d8a96d8806d8566d82c6d8036d7da6d7b06d7876d75e6d7366d7,
        0x0d6d6e46d6bc6d6936d66b6d6436d61b6d5f36d5cb6d5a46d57c6d5556d52e6d,
        0x5066d4df6d4b86d4916d46b6d4446d41d6d3f76d3d16d3aa6d3846d35e6d3386,
        0xd3136d2ed6d2c76d2a26d27d6d2576d2326d20d6d1e86d1c36d19f6d17a6d156,
        0x6d1316d10d6d0e96d0c46d0a06d07d6d0596d0356d0116cfee6cfca6cfa76cf8,
        0x46cf616cf3e6cf1b6cef86ced56ceb36ce906ce6e6ce4b6ce296ce076cde56cd,
        0xc36cda16cd7f6cd5d6cd3c6cd1a6ccf96ccd86ccb66cc956cc746cc536cc326c,
        0xc116cbf16cbd06cbb06cb8f6cb6f6cb4f6cb2e6cb0e6caee6cace6caaf6ca8f6,
        0xca6f6ca506ca306ca116c9f26c9d26c9b36c9946c9756c9566c9386c9196c8fa,
        0x6c8dc6c8bd6c89f6c8816c8626c8446c8266c8086c7ea6c7cd6c7af6c7916c77,
        0x46c7566c7396c71c6c6fe6c6e16c6c46c6a76c68a6c66d6c6516c6346c6176c5,
        0xfb6c5de6c5c26c5a66c5896c56d6c5516c5356c5196c4fd6c4e26c4c66c4aa6c,
        0x48f6c4736c4586c43d6c4226c4066c3eb6c3d06c3b56c39a6c3806c3656c34a6,
        0xc3306c3156c2fb6c2e06c2c66c2ac6c2926c2786c25e6c2446c22a6c2106c1f7,
        0x6c1dd6c1c36c1aa6c1906c1776c15e6c1456c12b6c1126c0f96c0e06c0c76c0a,
        0xf6c0966c07d6c0656c04c6c0346c01b6c0036bfeb6bfd36bfba6bfa26bf8a6bf,
        0x726bf5b6bf436bf2b6bf136befc6bee46becd6beb66be9e6be876be706be596b,
        0xe426be2b6be146bdfd6bde66bdcf6bdb96bda26bd8b6bd756bd5f6bd486bd326,
        0xbd1c6bd066bcef6bcd96bcc36bcae6bc986bc826bc6c6bc576bc416bc2b6bc16,
        0x6bc016bbeb6bbd66bbc16bbac6bb976bb816bb6d6bb586bb436bb2e6bb196bb0,
        0x56baf06badb6bac76bab36ba9e6ba8a6ba766ba616ba4d6ba396ba256ba116b9,
        0xfd6b9ea6b9d66b9c26b9af6b99b6b9876b9746b9616b94d6b93a6b9276b9146b,
        0x9016b8ed6b8da6b8c86b8b56b8a26b88f6b87c6b86a6b8576b8456b8326b8206,
        0xb80d6b7fb6b7e96b7d76b7c56b7b36b7a16b78f6b77d6b76b6b7596b7476b736,
        0x6b7246b7136b7016b6f06b6de6b6cd6b6bc6b6aa6b6996b6886b6776b6666b65,
        0x56b6446b6346b6236b6126b6026b5f16b5e06b5d06b5bf6b5af6b59f6b58f6b5,
        0x7e6b56e6b55e6b54e6b53e6b52e6b51e6b50e6b4ff6b4ef6b4df6b4d06b4c06b,
        0x4b16b4a16b4926b4836b4736b4646b4556b4466b4376b4286b4196b40a6b3fb6,
        0xb3ec6b3de6b3cf6b3c06b3b26b3a36b3956b3866b3786b36a6b35c6b34d6b33f,
        0x6b3316b3236b3156b3076b2f96b2ec6b2de6b2d06b2c26b2b56b2a76b29a6b28,
        0xc6b27f6b2726b2646b2576b24a6b23d6b2306b2236b2166b2096b1fc6b1ef6b1,
        0xe36b1d66b1c96b1bd6b1b06b1a46b1976b18b6b17e6b1726b1666b15a6b14e6b,
        0x1426b1366b12a6b11e6b1126b1066b0fa6b0ef6b0e36b0d86b0cc6b0c16b0b56,
        0xb0aa6b09e6b0936b0886b07d6b0726b0676b05c6b0516b0466b03b6b0306b025,
        0x6b01b6b0106b0056affb6aff06afe66afdc6afd16afc76afbd6afb36afa96af9,
        0xf6af946af8b6af816af776af6d6af636af5a6af506af466af3d6af336af2a6af,
        0x216af176af0e6af056aefc6aef26aee96aee06aed76aecf6aec66aebd6aeb46a,
        0xeab6aea36ae9a6ae926ae896ae816ae786ae706ae686ae606ae586ae4f6ae476,
        0xae3f6ae376ae306ae286ae206ae186ae116ae096ae016adfa6adf26adeb6ade4,
        0x6addc6add56adce6adc76adc06adb96adb26adab6ada46ad9d6ad966ad8f6ad8,
        0x96ad826ad7c6ad756ad6f6ad686ad626ad5c6ad556ad4f6ad496ad436ad3d6ad,
        0x376ad316ad2b6ad266ad206ad1a6ad146ad0f6ad096ad046acff6acf96acf46a,
        0xcef6ace96ace46acdf6acda6acd56acd06accb6acc76acc26acbd6acb96acb46,
        0xacaf6acab6aca76aca26ac9e6ac9a6ac956ac916ac8d6ac896ac856ac816ac7d,
        0x6ac7a6ac766ac726ac6f6ac6b6ac686ac646ac616ac5d6ac5a6ac576ac546ac5,
        0x16ac4d6ac4a6ac486ac456ac426ac3f6ac3c6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac246ac226ac206ac1e6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 190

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
        checkHeight grid (reachTick 139 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 190 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 190 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 190 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 190 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 190 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 190 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P190
