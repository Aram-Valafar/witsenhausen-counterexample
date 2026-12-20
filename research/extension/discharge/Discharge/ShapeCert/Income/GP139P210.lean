import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7b87c6e37c58d7c3c77c1a27bf3d7bc977b9d27b6f47b4087b1167ae2,
        0xb7ab467a86b7a59c7a2df7a03179d9679b0a7988e79625793cc7918378f4878d,
        0x1c78b00788f1786f0784fa783117813577f6477d9d77be277a2f77886776e877,
        0x551773c37723d770bf76f4976ddb76c7376b11769b67686376714765cc764897,
        0x634c76214760e175fb375e8b75d6675c4675b2b75a1475901757f3756e7755e0,
        0x754dd753dd752e0751e7750f274fff74f1074e2374d3a74c5474b7074a8f749b,
        0x1748d6747fd747267465274581744b2743e57431a742527418c740c77400573f,
        0x4573e8773dcb73d1073c5873ba173aed73a3973988738d97382a7377e736d373,
        0x62a73582734dc7343773394732f273252731b3731157307972fde72f4472eac7,
        0x2e1572d7f72cea72c5672bc472b3372aa272a1372986728f97286d727e272759,
        0x726d072649725c27253c724b872434723b17232f722ae7222e721af72131720b,
        0x37203771fbb71f4071ec671e4d71dd471d5d71ce671c7071bfa71b8671b1271a,
        0x9f71a2c719ba71949718d971869717fa7178c7171f716b271645715da7156f71,
        0x5047149a71431713c971361712f9712927122c711c771162710fd71099710367,
        0x0fd370f7070f0f70ead70e4d70ded70d8d70d2e70ccf70c7170c1370bb670b59,
        0x70afd70aa170a46709eb7099070936708dd708847082b707d37077b70724706c,
        0xd7067770621705cb7057670521704cd7047970425703d27037f7032c702da702,
        0x8970237701e67019670146700f6700a670057700096ffba6ff6c6ff1e6fed16f,
        0xe846fe376fdeb6fd9f6fd536fd086fcbd6fc726fc286fbde6fb946fb4b6fb016,
        0xfab96fa706fa286f9e06f9986f9516f90a6f8c36f87d6f8376f7f16f7ab6f766,
        0x6f7216f6dc6f6986f6536f6106f5cc6f5886f5456f5026f4c06f47e6f43b6f3f,
        0xa6f3b86f3776f3366f2f56f2b46f2746f2346f1f46f1b56f1756f1366f0f76f0,
        0xb96f07a6f03c6effe6efc06ef836ef466ef096eecc6ee8f6ee536ee176eddb6e,
        0xd9f6ed646ed286eced6ecb26ec786ec3d6ec036ebc96eb8f6eb566eb1c6eae36,
        0xeaaa6ea716ea396ea006e9c86e9906e9586e9216e8e96e8b26e87b6e8446e80e,
        0x6e7d76e7a16e76b6e7356e6ff6e6c96e6946e65f6e62a6e5f56e5c06e58c6e55,
        0x76e5236e4ef6e4bb6e4886e4546e4216e3ee6e3bb6e3886e3556e3236e2f16e2,
        0xbf6e28d6e25b6e2296e1f86e1c66e1956e1646e1336e1026e0d26e0a26e0716e,
        0x0416e0116dfe16dfb26df826df536df246def56dec66de976de686de3a6de0c6,
        0xdddd6ddaf6dd826dd546dd266dcf96dccb6dc9e6dc716dc446dc176dbeb6dbbe,
        0x6db926db666db3a6db0e6dae26dab66da8b6da5f6da346da096d9de6d9b36d98,
        0x86d95d6d9336d9086d8de6d8b46d88a6d8606d8366d80c6d7e36d7b96d7906d7,
        0x676d73e6d7156d6ec6d6c36d69b6d6726d64a6d6226d5fa6d5d26d5aa6d5826d,
        0x55b6d5336d50c6d4e46d4bd6d4966d46f6d4486d4216d3fb6d3d46d3ae6d3886,
        0xd3616d33b6d3156d2f06d2ca6d2a46d27f6d2596d2346d20f6d1ea6d1c56d1a0,
        0x6d17b6d1566d1326d10d6d0e96d0c46d0a06d07c6d0586d0346d0116cfed6cfc,
        0x96cfa66cf836cf5f6cf3c6cf196cef66ced36ceb06ce8e6ce6b6ce496ce266ce,
        0x046cde26cdc06cd9e6cd7c6cd5a6cd386cd166ccf56ccd36ccb26cc916cc706c,
        0xc4f6cc2e6cc0d6cbec6cbcb6cbab6cb8a6cb6a6cb496cb296cb096cae96cac96,
        0xcaa96ca896ca696ca496ca2a6ca0a6c9eb6c9cc6c9ac6c98d6c96e6c94f6c930,
        0x6c9126c8f36c8d46c8b66c8976c8796c85b6c83c6c81e6c8006c7e26c7c46c7a,
        0x76c7896c76b6c74e6c7306c7136c6f56c6d86c6bb6c69e6c6816c6646c6476c6,
        0x2b6c60e6c5f16c5d56c5b86c59c6c5806c5636c5476c52b6c50f6c4f36c4d86c,
        0x4bc6c4a06c4846c4696c44e6c4326c4176c3fc6c3e06c3c56c3aa6c3906c3756,
        0xc35a6c33f6c3256c30a6c2f06c2d56c2bb6c2a16c2866c26c6c2526c2386c21e,
        0x6c2046c1eb6c1d16c1b76c19e6c1846c16b6c1526c1386c11f6c1066c0ed6c0d,
        0x46c0bb6c0a26c08a6c0716c0586c0406c0276c00f6bff66bfde6bfc66bfae6bf,
        0x966bf7e6bf666bf4e6bf366bf1e6bf066beef6bed76bec06bea86be916be7a6b,
        0xe626be4b6be346be1d6be066bdef6bdd96bdc26bdab6bd946bd7e6bd676bd516,
        0xbd3b6bd246bd0e6bcf86bce26bccc6bcb66bca06bc8a6bc746bc5e6bc496bc33,
        0x6bc1e6bc086bbf36bbdd6bbc86bbb36bb9e6bb886bb736bb5e6bb496bb356bb2,
        0x06bb0b6baf66bae26bacd6bab96baa46ba906ba7c6ba676ba536ba3f6ba2b6ba,
        0x176ba036b9ef6b9db6b9c86b9b46b9a06b98d6b9796b9666b9526b93f6b92c6b,
        0x9186b9056b8f26b8df6b8cc6b8b96b8a66b8936b8816b86e6b85b6b8496b8366,
        0xb8246b8116b7ff6b7ed6b7da6b7c86b7b66b7a46b7926b7806b76e6b75c6b74b,
        0x6b7396b7276b7166b7046b6f36b6e16b6d06b6bf6b6ad6b69c6b68b6b67a6b66,
        0x96b6586b6476b6366b6256b6146b6046b5f36b5e36b5d26b5c26b5b16b5a16b5,
        0x906b5806b5706b5606b5506b5406b5306b5206b5106b5006b4f06b4e16b4d16b,
        0x4c26b4b26b4a36b4936b4846b4746b4656b4566b4476b4386b4296b41a6b40b6,
        0xb3fc6b3ed6b3de6b3d06b3c16b3b26b3a46b3956b3876b3796b36a6b35c6b34e,
        0x6b3406b3316b3236b3156b3076b2fa6b2ec6b2de6b2d06b2c26b2b56b2a76b29,
        0xa6b28c6b27f6b2726b2646b2576b24a6b23d6b2306b2226b2156b2096b1fc6b1,
        0xef6b1e26b1d56b1c96b1bc6b1b06b1a36b1976b18a6b17e6b1726b1656b1596b,
        0x14d6b1416b1356b1296b11d6b1116b1056b0fa6b0ee6b0e26b0d76b0cb6b0bf6,
        0xb0b46b0a96b09d6b0926b0876b07c6b0706b0656b05a6b04f6b0456b03a6b02f,
        0x6b0246b0196b00f6b0046affa6afef6afe56afda6afd06afc66afbb6afb16afa,
        0x76af9d6af936af896af7f6af756af6b6af626af586af4e6af456af3b6af326af,
        0x286af1f6af166af0c6af036aefa6aef16aee86aedf6aed66aecd6aec46aebb6a,
        0xeb26aeaa6aea16ae996ae906ae886ae7f6ae776ae6e6ae666ae5e6ae566ae4e6,
        0xae466ae3e6ae366ae2e6ae266ae1e6ae166ae0f6ae076adff6adf86adf06ade9,
        0x6ade26adda6add36adcc6adc56adbe6adb76adb06ada96ada26ad9b6ad946ad8,
        0xe6ad876ad806ad7a6ad736ad6d6ad666ad606ad5a6ad546ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad2a6ad246ad1e6ad186ad136ad0d6ad086ad026acfd6acf76a,
        0xcf26aced6ace86ace36acdd6acd86acd46accf6acca6acc56acc06acbc6acb76,
        0xacb26acae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac756ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac566ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac346ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7dc7c74d7c6377c4a77c2b07c06a7bde37bb2d7b85b7b5757b2867af987acb,
        0x07a9d07a6fc7a4367a18179edd79c4a799c679754794f3792a27906078e2d78c,
        0x0a789f5787ec785f178402782207804977e7d77cbd77b0677958777b57761a77,
        0x488772fe7717c7700276e9076d2576bc076a627690b767ba7666e76529763e97,
        0x62ae761797604975f1e75df775cd575bb875a9f7598a758797576c756637555e,
        0x7545c7535e752637516c7507774f8774e9974dae74cc674be174aff74a207494,
        0x37486974791746bc745e9745197444b7437f742b5741ee741297406673fa573e,
        0xe673e2873d6d73cb473bfc73b4673a93739e07393073881737d4737287367e73,
        0x5d67352f73489733e573343732a27320273164730c77302b72f9172ef872e607,
        0x2dc972d3472ca072c0d72b7b72aea72a5b729cc7293f728b3728277279d72714,
        0x7268c726057257f724fa72476723f272370722ef7226e721ee72170720f27207,
        0x571ff971f7d71f0371e8971e1071d9871d2171cab71c3571bc071b4c71ad871a,
        0x65719f37198271911718a171832717c371755716e87167b7160f715a47153971,
        0x4cf71466713fd713947132d712c67125f711f9711947112f710cb71067710047,
        0x0fa270f3f70ede70e7d70e1c70dbd70d5d70cfe70ca070c4270be470b8770b2b,
        0x70acf70a7370a18709bd709637090a708b070857707ff707a770750706f8706a,
        0x27064c705f6705a07054b704f7704a27044f703fb703a87035670303702b1702,
        0x607020f701be7016e7011e700ce7007f700306ffe16ff936ff456fef86feaa6f,
        0xe5e6fe116fdc56fd796fd2e6fce26fc986fc4d6fc036fbb96fb6f6fb266fadd6,
        0xfa946fa4c6fa046f9bc6f9756f92d6f8e76f8a06f85a6f8146f7ce6f7886f743,
        0x6f6fe6f6ba6f6756f6316f5ee6f5aa6f5676f5246f4e16f49f6f45c6f41b6f3d,
        0x96f3976f3566f3156f2d56f2946f2546f2146f1d46f1956f1566f1176f0d86f0,
        0x996f05b6f01d6efdf6efa26ef646ef276eeea6eeae6ee716ee356edf96edbd6e,
        0xd816ed466ed0b6ecd06ec956ec5b6ec206ebe66ebac6eb736eb396eb006eac76,
        0xea8e6ea556ea1d6e9e46e9ac6e9746e93d6e9056e8ce6e8976e8606e8296e7f2,
        0x6e7bc6e7866e7506e71a6e6e46e6af6e6796e6446e60f6e5db6e5a66e5726e53,
        0xd6e5096e4d56e4a26e46e6e43b6e4076e3d46e3a16e36f6e33c6e30a6e2d86e2,
        0xa66e2746e2426e2106e1df6e1ae6e17d6e14c6e11b6e0ea6e0ba6e0896e0596e,
        0x0296dff96dfca6df9a6df6b6df3b6df0c6dedd6deae6de806de516de236ddf56,
        0xddc66dd986dd6b6dd3d6dd0f6dce26dcb56dc886dc5b6dc2e6dc016dbd56dba8,
        0x6db7c6db506db246daf86dacc6daa06da756da496da1e6d9f36d9c86d99d6d97,
        0x26d9486d91d6d8f36d8c96d89f6d8756d84b6d8216d7f86d7ce6d7a56d77c6d7,
        0x526d7296d7016d6d86d6af6d6876d65e6d6366d60e6d5e66d5be6d5966d56e6d,
        0x5476d51f6d4f86d4d16d4aa6d4836d45c6d4356d40e6d3e86d3c16d39b6d3756,
        0xd34e6d3286d3026d2dd6d2b76d2916d26c6d2476d2216d1fc6d1d76d1b26d18d,
        0x6d1696d1446d11f6d0fb6d0d76d0b26d08e6d06a6d0466d0226cfff6cfdb6cfb,
        0x86cf946cf716cf4e6cf2b6cf086cee56cec26ce9f6ce7c6ce5a6ce376ce156cd,
        0xf36cdd16cdaf6cd8d6cd6b6cd496cd276cd066cce46ccc36cca16cc806cc5f6c,
        0xc3e6cc1d6cbfc6cbdb6cbbb6cb9a6cb7a6cb596cb396cb196caf96cad96cab96,
        0xca996ca796ca596ca3a6ca1a6c9fb6c9db6c9bc6c99d6c97e6c95f6c9406c921,
        0x6c9026c8e46c8c56c8a66c8886c86a6c84b6c82d6c80f6c7f16c7d36c7b56c79,
        0x86c77a6c75c6c73f6c7216c7046c6e76c6ca6c6ad6c6906c6736c6566c6396c6,
        0x1c6c6006c5e36c5c66c5aa6c58e6c5726c5556c5396c51d6c5016c4e56c4ca6c,
        0x4ae6c4926c4776c45b6c4406c4256c4096c3ee6c3d36c3b86c39d6c3826c3676,
        0xc34d6c3326c3176c2fd6c2e26c2c86c2ae6c2936c2796c25f6c2456c22b6c211,
        0x6c1f86c1de6c1c46c1ab6c1916c1786c15e6c1456c12c6c1136c0fa6c0e16c0c,
        0x86c0af6c0966c07d6c0646c04c6c0336c01b6c0026bfea6bfd26bfba6bfa26bf,
        0x8a6bf726bf5a6bf426bf2a6bf126befb6bee36becc6beb46be9d6be856be6e6b,
        0xe576be406be296be126bdfb6bde46bdcd6bdb66bda06bd896bd736bd5c6bd466,
        0xbd2f6bd196bd036bced6bcd76bcc16bcab6bc956bc7f6bc696bc546bc3e6bc28,
        0x6bc136bbfd6bbe86bbd36bbbd6bba86bb936bb7e6bb696bb546bb3f6bb2a6bb1,
        0x56bb016baec6bad86bac36baaf6ba9a6ba866ba726ba5d6ba496ba356ba216ba,
        0x0d6b9f96b9e56b9d16b9be6b9aa6b9966b9836b96f6b95c6b9496b9356b9226b,
        0x90f6b8fc6b8e96b8d66b8c36b8b06b89d6b88a6b8776b8656b8526b83f6b82d6,
        0xb81b6b8086b7f66b7e46b7d16b7bf6b7ad6b79b6b7896b7776b7656b7546b742,
        0x6b7306b71e6b70d6b6fb6b6ea6b6d96b6c76b6b66b6a56b6936b6826b6716b66,
        0x06b64f6b63e6b62e6b61d6b60c6b5fb6b5eb6b5da6b5ca6b5b96b5a96b5996b5,
        0x886b5786b5686b5586b5486b5386b5286b5186b5086b4f86b4e96b4d96b4c96b,
        0x4ba6b4aa6b49b6b48b6b47c6b46d6b45e6b44e6b43f6b4306b4216b4126b4036,
        0xb3f56b3e66b3d76b3c86b3ba6b3ab6b39d6b38e6b3806b3716b3636b3556b347,
        0x6b3386b32a6b31c6b30e6b3006b2f36b2e56b2d76b2c96b2bc6b2ae6b2a16b29,
        0x36b2866b2786b26b6b25e6b2506b2436b2366b2296b21c6b20f6b2026b1f56b1,
        0xe86b1dc6b1cf6b1c26b1b66b1a96b19d6b1906b1846b1786b16b6b15f6b1536b,
        0x1476b13b6b12f6b1236b1176b10b6b0ff6b0f46b0e86b0dc6b0d16b0c56b0ba6,
        0xb0ae6b0a36b0986b08c6b0816b0766b06b6b0606b0556b04a6b03f6b0346b029,
        0x6b01f6b0146b0096afff6aff46afea6afdf6afd56afcb6afc16afb66afac6afa,
        0x26af986af8e6af846af7a6af706af676af5d6af536af4a6af406af366af2d6af,
        0x246af1a6af116af086aeff6aef56aeec6aee36aeda6aed16aec86aec06aeb76a,
        0xeae6aea56ae9d6ae946ae8c6ae836ae7b6ae736ae6a6ae626ae5a6ae526ae4a6,
        0xae426ae3a6ae326ae2a6ae226ae1a6ae136ae0b6ae036adfc6adf46aded6ade5,
        0x6adde6add76add06adc86adc16adba6adb36adac6ada56ad9e6ad986ad916ad8,
        0xa6ad846ad7d6ad776ad706ad6a6ad636ad5d6ad576ad516ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad276ad216ad1b6ad166ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc36acbe6acb96acb56,
        0xacb06acac6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2e6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 210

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
        checkHeight grid (reachTick 139 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 210 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 210 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P210
