import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fc767f1767df767c5767a47677d7674d76718766db766987664f765f,
        0xf765aa7654e764ed764867641a763aa76334762ba7623b761b976132760a8760,
        0x1a75f8975ef575e5e75dc475d2775c8975be875b4675aa2759fb75954758ab75,
        0x80075755756a9755fc7554e754a0753f17534275292751e2751327508274fd27,
        0x4f2274e7274dc274d1374c6474bb574b0674a58749ab748fe74851747a6746fa,
        0x74650745a6744fc74454743ac743057425e741b9741147407073fcd73f2a73e8,
        0x973de873d4873ca973c0b73b6d73ad173a357399b7390173868737cf73738736,
        0xa27360c73577734e473450733be7332d7329c7320d7317e730f07306372fd772,
        0xf4b72ec072e3772dae72d2572c9e72c1772b9172b0c72a8872a0472981728ff7,
        0x287e727fe7277e726ff7268072603725867250a7248e724137239972320722a7,
        0x7222f721b872141720cb7205671fe171f6d71ef971e8771e1471da371d3271cc,
        0x271c5271be371b7471b0671a9971a2c719c071954718e97187f71815717ac717,
        0x43716db716737160c715a57153f714d9714747140f713ab71348712e57128271,
        0x220711be7115d710fc7109c7103c70fdd70f7e70f2070ec270e6570e0870dab7,
        0x0d4f70cf370c9870c3d70be370b8970b3070ad770a7e70a26709ce709767091f,
        0x708c8708727081c707c7707727071d706c97067570621705ce7057b70528704d,
        0x67048470433703e27039170341702f1702a17025270203701b47016670118700,
        0xca7007d700306ffe36ff966ff4a6feff6feb36fe686fe1d6fdd36fd886fd3f6f,
        0xcf56fcac6fc636fc1a6fbd16fb896fb416fafa6fab36fa6c6fa256f9de6f9986,
        0xf9526f90d6f8c76f8826f83d6f7f96f7b56f7716f72d6f6e96f6a66f6636f620,
        0x6f5de6f59c6f55a6f5186f4d66f4956f4546f4136f3d36f3936f3526f3136f2d,
        0x36f2946f2556f2166f1d76f1996f15a6f11c6f0df6f0a16f0646f0276efea6ef,
        0xad6ef716ef346eef86eebd6ee816ee456ee0a6edcf6ed956ed5a6ed206ece56e,
        0xcab6ec726ec386ebff6ebc66eb8d6eb546eb1b6eae36eaab6ea736ea3b6ea036,
        0xe9cc6e9946e95d6e9266e8f06e8b96e8836e84d6e8176e7e16e7ab6e7766e740,
        0x6e70b6e6d66e6a16e66d6e6386e6046e5d06e59c6e5686e5356e5016e4ce6e49,
        0xb6e4686e4356e4036e3d06e39e6e36c6e33a6e3086e2d66e2a56e2746e2426e2,
        0x116e1e16e1b06e17f6e14f6e11f6e0ee6e0be6e08f6e05f6e02f6e0006dfd16d,
        0xfa26df736df446df156dee76deb86de8a6de5c6de2e6de006ddd36dda56dd786,
        0xdd4a6dd1d6dcf06dcc36dc976dc6a6dc3e6dc116dbe56dbb96db8d6db616db36,
        0x6db0a6dadf6dab36da886da5d6da326da076d9dd6d9b26d9886d95e6d9336d90,
        0x96d8df6d8b66d88c6d8626d8396d8106d7e76d7bd6d7956d76c6d7436d71a6d6,
        0xf26d6ca6d6a16d6796d6516d6296d6016d5da6d5b26d58b6d5636d53c6d5156d,
        0x4ee6d4c76d4a06d47a6d4536d42d6d4066d3e06d3ba6d3946d36e6d3486d3226,
        0xd2fd6d2d76d2b26d28d6d2686d2426d21d6d1f96d1d46d1af6d18b6d1666d142,
        0x6d11e6d0f96d0d56d0b16d08e6d06a6d0466d0236cfff6cfdc6cfb86cf956cf7,
        0x26cf4f6cf2c6cf0a6cee76cec46cea26ce7f6ce5d6ce3b6ce196cdf76cdd56cd,
        0xb36cd916cd706cd4e6cd2d6cd0b6ccea6ccc96cca86cc876cc666cc456cc246c,
        0xc036cbe36cbc26cba26cb826cb616cb416cb216cb016cae16cac26caa26ca826,
        0xca636ca436ca246ca056c9e66c9c66c9a76c9896c96a6c94b6c92c6c90e6c8ef,
        0x6c8d16c8b26c8946c8766c8586c83a6c81c6c7fe6c7e06c7c36c7a56c7876c76,
        0xa6c74d6c72f6c7126c6f56c6d86c6bb6c69e6c6816c6646c6486c62b6c60f6c5,
        0xf26c5d66c5ba6c59d6c5816c5656c5496c52d6c5116c4f66c4da6c4be6c4a36c,
        0x4876c46c6c4516c4366c41a6c3ff6c3e46c3c96c3af6c3946c3796c35e6c3446,
        0xc3296c30f6c2f56c2da6c2c06c2a66c28c6c2726c2586c23e6c2246c20b6c1f1,
        0x6c1d76c1be6c1a56c18b6c1726c1596c13f6c1266c10d6c0f46c0dc6c0c36c0a,
        0xa6c0916c0796c0606c0486c02f6c0176bfff6bfe76bfce6bfb66bf9e6bf876bf,
        0x6f6bf576bf3f6bf276bf106bef86bee16beca6beb26be9b6be846be6d6be566b,
        0xe3e6be286be116bdfa6bde36bdcc6bdb66bd9f6bd896bd726bd5c6bd466bd2f6,
        0xbd196bd036bced6bcd76bcc16bcab6bc966bc806bc6a6bc556bc3f6bc2a6bc14,
        0x6bbff6bbea6bbd46bbbf6bbaa6bb956bb806bb6b6bb566bb416bb2d6bb186bb0,
        0x36baef6bada6bac66bab16ba9d6ba896ba756ba616ba4d6ba386ba256ba116b9,
        0xfd6b9e96b9d56b9c26b9ae6b99a6b9876b9746b9606b94d6b93a6b9266b9136b,
        0x9006b8ed6b8da6b8c76b8b56b8a26b88f6b87c6b86a6b8576b8456b8326b8206,
        0xb80e6b7fb6b7e96b7d76b7c56b7b36b7a16b78f6b77d6b76b6b75a6b7486b736,
        0x6b7256b7136b7026b6f06b6df6b6ce6b6bc6b6ab6b69a6b6896b6786b6676b65,
        0x66b6456b6356b6246b6136b6036b5f26b5e16b5d16b5c16b5b06b5a06b5906b5,
        0x806b56f6b55f6b54f6b53f6b52f6b5206b5106b5006b4f06b4e16b4d16b4c26b,
        0x4b26b4a36b4936b4846b4756b4666b4576b4476b4386b4296b41b6b40c6b3fd6,
        0xb3ee6b3df6b3d16b3c26b3b46b3a56b3976b3886b37a6b36c6b35d6b34f6b341,
        0x6b3336b3256b3176b3096b2fb6b2ee6b2e06b2d26b2c56b2b76b2a96b29c6b28,
        0xe6b2816b2746b2676b2596b24c6b23f6b2326b2256b2186b20b6b1fe6b1f26b1,
        0xe56b1d86b1cb6b1bf6b1b26b1a66b19a6b18d6b1816b1756b1686b15c6b1506b,
        0x1446b1386b12c6b1206b1146b1096b0fd6b0f16b0e66b0da6b0ce6b0c36b0b86,
        0xb0ac6b0a16b0966b08a6b07f6b0746b0696b05e6b0536b0486b03d6b0336b028,
        0x6b01d6b0136b0086affd6aff36afe96afde6afd46afca6afbf6afb56afab6afa,
        0x16af976af8d6af836af796af706af666af5c6af536af496af3f6af366af2c6af,
        0x236af1a6af116af076aefe6aef56aeec6aee36aeda6aed16aec86aebf6aeb76a,
        0xeae6aea56ae9d6ae946ae8c6ae836ae7b6ae736ae6a6ae626ae5a6ae526ae4a6,
        0xae426ae3a6ae326ae2a6ae226ae1b6ae136ae0b6ae046adfc6adf56aded6ade6,
        0x6addf6add76add06adc96adc26adbb6adb46adad6ada66ad9f6ad986ad926ad8,
        0xb6ad846ad7e6ad776ad716ad6b6ad646ad5e6ad586ad516ad4b6ad456ad3f6ad,
        0x396ad336ad2d6ad286ad226ad1c6ad176ad116ad0b6ad066ad016acfb6acf66a,
        0xcf16aceb6ace66ace16acdc6acd76acd26accd6acc86acc46acbf6acba6acb66,
        0xacb16acad6aca86aca46aca06ac9b6ac976ac936ac8f6ac8b6ac876ac836ac7f,
        0x6ac7b6ac776ac746ac706ac6d6ac696ac666ac626ac5f6ac5b6ac586ac556ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac406ac3e6ac3b6ac386ac366ac336ac316ac,
        0x2e6ac2c6ac2a6ac286ac256ac236ac216ac1f6ac1d6ac1c6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767fe767f7767e8767d2767b5767907676576733766fa766ba7667376627765d,
        0x47657c7651d764b976450763e27636f762f77627a761fa76175760ed7606075f,
        0xd175f3f75ea975e1075d7575cd875c3875b9775af375a4e759a7758ff7585575,
        0x7aa756ff75652755a5754f77544875399752e97523a7518a750da7502a74f797,
        0x4eca74e1a74d6a74cbb74c0c74b5d74aaf74a0174954748a7747fb74750746a5,
        0x745fa74551744a8743ff74358742b17420b74166740c27401e73f7b73ed973e3,
        0x873d9873cf873c5a73bbc73b1f73a83739e87394d738b47381b73783736ed736,
        0x57735c17352d7349a7340773375732e473254731c573137730a97301d72f9172,
        0xf0572e7b72df272d6972ce172c5a72bd472b4e72aca72a46729c372940728bf7,
        0x283e727bd7273e726bf72641725c472548724cc72451723d67235c722e37226b,
        0x721f37217c72106720907201b71fa771f3371ec071e4d71ddc71d6a71cfa71c8,
        0xa71c1a71bab71b3d71ad071a63719f67198a7191f718b47184a717e071777717,
        0x0f716a77163f715d8715727150c714a671442713dd7137971316712b37125171,
        0x1ef7118e7112d710cc7106c7100d70fae70f4f70ef170e9370e3670dd970d7d7,
        0x0d2170cc670c6b70c1070bb670b5c70b0370aaa70a52709fa709a27094b708f4,
        0x7089d70847707f17079c70747706f37069e7064b705f7705a470551704ff704a,
        0xd7045c7040a703b97036970319702c9702797022a701db7018d7013f700f1700,
        0xa370056700096ffbd6ff706ff246fed96fe8e6fe436fdf86fdae6fd636fd1a6f,
        0xcd06fc876fc3e6fbf66fbad6fb656fb1e6fad66fa8f6fa486fa026f9bb6f9756,
        0xf92f6f8ea6f8a56f8606f81b6f7d76f7936f74f6f70b6f6c86f6856f6426f5ff,
        0x6f5bd6f57b6f5396f4f76f4b66f4756f4346f3f36f3b36f3726f3326f2f36f2b,
        0x36f2746f2356f1f66f1b86f1796f13b6f0fd6f0c06f0826f0456f0086efcb6ef,
        0x8f6ef526ef166eeda6ee9f6ee636ee286eded6edb26ed776ed3d6ed026ecc86e,
        0xc8f6ec556ec1b6ebe26eba96eb706eb376eaff6eac76ea8f6ea576ea1f6e9e76,
        0xe9b06e9796e9426e90b6e8d46e89e6e8686e8326e7fc6e7c66e7906e75b6e726,
        0x6e6f16e6bc6e6876e6536e61e6e5ea6e5b66e5826e54f6e51b6e4e86e4b56e48,
        0x26e44f6e41c6e3e96e3b76e3856e3536e3216e2ef6e2be6e28c6e25b6e22a6e1,
        0xf96e1c86e1976e1676e1376e1066e0d66e0a66e0776e0476e0186dfe86dfb96d,
        0xf8a6df5b6df2d6defe6ded06dea16de736de456de176dde96ddbc6dd8e6dd616,
        0xdd346dd076dcda6dcad6dc806dc546dc276dbfb6dbcf6dba36db776db4b6db20,
        0x6daf46dac96da9e6da736da486da1d6d9f26d9c86d99d6d9736d9486d91e6d8f,
        0x46d8cb6d8a16d8776d84e6d8246d7fb6d7d26d7a96d7806d7576d72f6d7066d6,
        0xde6d6b56d68d6d6656d63d6d6156d5ee6d5c66d59e6d5776d5506d5296d5026d,
        0x4db6d4b46d48d6d4666d4406d4196d3f36d3cd6d3a76d3816d35b6d3356d3106,
        0xd2ea6d2c56d29f6d27a6d2556d2306d20b6d1e66d1c16d19d6d1786d1546d130,
        0x6d10b6d0e76d0c36d09f6d07c6d0586d0346d0116cfed6cfca6cfa76cf846cf6,
        0x16cf3e6cf1b6cef86ced66ceb36ce916ce6e6ce4c6ce2a6ce086cde66cdc46cd,
        0xa26cd806cd5f6cd3d6cd1c6ccfa6ccd96ccb86cc976cc766cc556cc346cc146c,
        0xbf36cbd36cbb26cb926cb716cb516cb316cb116caf16cad26cab26ca926ca736,
        0xca536ca346ca146c9f56c9d66c9b76c9986c9796c95a6c93c6c91d6c8fe6c8e0,
        0x6c8c26c8a36c8856c8676c8496c82b6c80d6c7ef6c7d16c7b46c7966c7796c75,
        0xb6c73e6c7216c7036c6e66c6c96c6ac6c6906c6736c6566c6396c61d6c6006c5,
        0xe46c5c86c5ab6c58f6c5736c5576c53b6c51f6c5046c4e86c4cc6c4b16c4956c,
        0x47a6c45e6c4436c4286c40d6c3f26c3d76c3bc6c3a16c3866c36c6c3516c3376,
        0xc31c6c3026c2e76c2cd6c2b36c2996c27f6c2656c24b6c2316c2176c1fe6c1e4,
        0x6c1cb6c1b16c1986c17e6c1656c14c6c1336c11a6c1016c0e86c0cf6c0b66c09,
        0xe6c0856c06d6c0546c03c6c0236c00b6bff36bfdb6bfc26bfaa6bf926bf7b6bf,
        0x636bf4b6bf336bf1c6bf046beed6bed56bebe6bea76be8f6be786be616be4a6b,
        0xe336be1c6be056bdee6bdd86bdc16bdab6bd946bd7e6bd676bd516bd3b6bd246,
        0xbd0e6bcf86bce26bccc6bcb66bca16bc8b6bc756bc5f6bc4a6bc346bc1f6bc09,
        0x6bbf46bbdf6bbca6bbb56bb9f6bb8a6bb766bb616bb4c6bb376bb226bb0e6baf,
        0x96bae56bad06babc6baa76ba936ba7f6ba6b6ba576ba426ba2f6ba1b6ba076b9,
        0xf36b9df6b9cb6b9b86b9a46b9916b97d6b96a6b9576b9436b9306b91d6b90a6b,
        0x8f76b8e46b8d16b8be6b8ab6b8986b8866b8736b8616b84e6b83c6b8296b8176,
        0xb8056b7f26b7e06b7ce6b7bc6b7aa6b7986b7866b7746b7636b7516b73f6b72e,
        0x6b71c6b70a6b6f96b6e86b6d66b6c56b6b46b6a36b6926b6816b6706b65f6b64,
        0xe6b63d6b62c6b61c6b60b6b5fa6b5ea6b5d96b5c96b5b86b5a86b5986b5886b5,
        0x786b5676b5576b5476b5376b5286b5186b5086b4f86b4e96b4d96b4c96b4ba6b,
        0x4ab6b49b6b48c6b47d6b46d6b45e6b44f6b4406b4316b4226b4136b4046b3f56,
        0xb3e76b3d86b3c96b3bb6b3ac6b39e6b38f6b3816b3736b3656b3566b3486b33a,
        0x6b32c6b31e6b3106b3026b2f46b2e76b2d96b2cb6b2be6b2b06b2a36b2956b28,
        0x86b27a6b26d6b2606b2536b2466b2396b22c6b21f6b2126b2056b1f86b1eb6b1,
        0xde6b1d26b1c56b1b96b1ac6b1a06b1936b1876b17b6b16e6b1626b1566b14a6b,
        0x13e6b1326b1266b11a6b10e6b1036b0f76b0eb6b0e06b0d46b0c96b0bd6b0b26,
        0xb0a76b09b6b0906b0856b07a6b06f6b0646b0596b04e6b0436b0386b02d6b023,
        0x6b0186b00d6b0036aff86afee6afe36afd96afcf6afc56afba6afb06afa66af9,
        0xc6af926af886af7e6af746af6b6af616af576af4e6af446af3b6af316af286af,
        0x1e6af156af0c6af036aefa6aef16aee76aede6aed66aecd6aec46aebb6aeb26a,
        0xeaa6aea16ae996ae906ae886ae7f6ae776ae6f6ae666ae5e6ae566ae4e6ae466,
        0xae3e6ae366ae2e6ae266ae1f6ae176ae0f6ae086ae006adf86adf16adea6ade2,
        0x6addb6add46adcd6adc56adbe6adb76adb06adaa6ada36ad9c6ad956ad8e6ad8,
        0x86ad816ad7b6ad746ad6e6ad676ad616ad5b6ad556ad4e6ad486ad426ad3c6ad,
        0x366ad306ad2b6ad256ad1f6ad196ad146ad0e6ad096ad036acfe6acf96acf36a,
        0xcee6ace96ace46acdf6acda6acd56acd06accb6acc66acc16acbd6acb86acb36,
        0xacaf6acab6aca66aca26ac9d6ac996ac956ac916ac8d6ac896ac856ac816ac7d,
        0x6ac796ac766ac726ac6e6ac6b6ac676ac646ac606ac5d6ac5a6ac576ac536ac5,
        0x06ac4d6ac4a6ac476ac446ac426ac3f6ac3c6ac3a6ac376ac346ac326ac306ac,
        0x2d6ac2b6ac296ac276ac246ac226ac206ac1e6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac126ac116ac106ac0e6ac0d6ac0c6ac0b6ac096ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 186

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
        checkHeight grid (reachTick 139 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 186 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 186 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 186 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 186 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 186 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 186 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 186 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 186 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 186 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 186 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 186 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P186
