import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P209

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c3c17c3067c1d87c0437be587bc2f7b9c77b73d7b4977b1df7af1d7ac5,
        0xe7a9a17a6e97a43a7a19a79f0579c8179a0a797a179548792ff790c378e9578c,
        0x7578a637885d786657847778296780c077ef577d3477b7e779d07782c7769177,
        0x4fe77375771f27707876f0476d9976c3376ad47697c7682a766de76598764577,
        0x631b761e5760b475f8875e6075d3d75c1f75b05759ef758dd757d0756c6755bf,
        0x754bd753be752c2751ca750d574fe374ef574e0974d2074c3b74b5874a777499,
        0xa748bf747e7747117463d7456c7449e743d1743077423f74179740b573ff373f,
        0x3473e7673dba73d0073c4873b9273add73a2a73979738ca7381c73770736c673,
        0x61c73575734cf7342b73388732e673246731a77310a7306d72fd372f3972ea17,
        0x2e0a72d7472cdf72c4c72bba72b2972a9972a0a7297c728f072864727d972750,
        0x726c772640725b972534724af7242c723a972327722a672226721a772129720a,
        0xc7202f71fb471f3971ebf71e4671dce71d5671cdf71c6971bf471b7f71b0b71a,
        0x9871a26719b471943718d371864717f57178671719716ac71640715d47156971,
        0x4ff714957142c713c37135c712f47128d71227711c27115d710f871094710317,
        0x0fce70f6c70f0a70ea970e4870de870d8870d2970ccb70c6c70c0f70bb270b55,
        0x70af970a9d70a42709e77098c70933708d97088070827707cf7077870720706c,
        0xa706737061d705c7705727051e704c97047570422703ce7037c70329702d7702,
        0x8670234701e37019370143700f3700a370054700066ffb76ff696ff1c6fece6f,
        0xe816fe356fde86fd9c6fd516fd056fcba6fc706fc256fbdb6fb916fb486faff6,
        0xfab66fa6e6fa256f9dd6f9966f94f6f9086f8c16f87a6f8346f7ee6f7a96f764,
        0x6f71f6f6da6f6956f6516f60d6f5ca6f5866f5436f5006f4be6f47b6f4396f3f,
        0x86f3b66f3756f3346f2f36f2b26f2726f2326f1f26f1b36f1736f1346f0f56f0,
        0xb76f0786f03a6effc6efbf6ef816ef446ef076eeca6ee8e6ee516ee156edd96e,
        0xd9d6ed626ed276ecec6ecb16ec766ec3c6ec026ebc86eb8e6eb546eb1b6eae26,
        0xeaa96ea706ea376e9ff6e9c76e98f6e9576e91f6e8e86e8b16e87a6e8436e80c,
        0x6e7d66e79f6e7696e7336e6fe6e6c86e6936e65d6e6286e5f46e5bf6e58a6e55,
        0x66e5226e4ee6e4ba6e4866e4536e4206e3ed6e3ba6e3876e3546e3226e2ef6e2,
        0xbd6e28b6e25a6e2286e1f66e1c56e1946e1636e1326e1016e0d16e0a06e0706e,
        0x0406e0106dfe06dfb16df816df526df236def46dec56de966de676de396de0b6,
        0xdddc6ddae6dd816dd536dd256dcf86dcca6dc9d6dc706dc436dc166dbea6dbbd,
        0x6db916db656db396db0d6dae16dab56da8a6da5e6da336da086d9dd6d9b26d98,
        0x76d95c6d9326d9076d8dd6d8b36d8896d85f6d8356d80c6d7e26d7b96d78f6d7,
        0x666d73d6d7146d6eb6d6c36d69a6d6726d6496d6216d5f96d5d16d5a96d5816d,
        0x55a6d5326d50b6d4e46d4bc6d4956d46e6d4476d4216d3fa6d3d46d3ad6d3876,
        0xd3616d33b6d3156d2ef6d2c96d2a46d27e6d2596d2336d20e6d1e96d1c46d19f,
        0x6d17a6d1566d1316d10c6d0e86d0c46d0a06d07c6d0586d0346d0106cfec6cfc,
        0x96cfa56cf826cf5f6cf3b6cf186cef56ced36ceb06ce8d6ce6b6ce486ce266ce,
        0x036cde16cdbf6cd9d6cd7b6cd596cd386cd166ccf46ccd36ccb26cc906cc6f6c,
        0xc4e6cc2d6cc0c6cbeb6cbcb6cbaa6cb896cb696cb496cb286cb086cae86cac86,
        0xcaa86ca886ca696ca496ca296ca0a6c9eb6c9cb6c9ac6c98d6c96e6c94f6c930,
        0x6c9116c8f26c8d46c8b56c8976c8786c85a6c83c6c81e6c8006c7e26c7c46c7a,
        0x66c7886c76b6c74d6c7306c7126c6f56c6d86c6bb6c69e6c6816c6646c6476c6,
        0x2a6c60d6c5f16c5d46c5b86c59c6c57f6c5636c5476c52b6c50f6c4f36c4d76c,
        0x4bb6c4a06c4846c4696c44d6c4326c4176c3fb6c3e06c3c56c3aa6c38f6c3746,
        0xc35a6c33f6c3246c30a6c2ef6c2d56c2ba6c2a06c2866c26c6c2526c2386c21e,
        0x6c2046c1ea6c1d16c1b76c19e6c1846c16b6c1516c1386c11f6c1066c0ed6c0d,
        0x46c0bb6c0a26c0896c0716c0586c03f6c0276c00e6bff66bfde6bfc66bfad6bf,
        0x956bf7d6bf656bf4d6bf366bf1e6bf066beef6bed76bec06bea86be916be796b,
        0xe626be4b6be346be1d6be066bdef6bdd86bdc26bdab6bd946bd7e6bd676bd516,
        0xbd3a6bd246bd0e6bcf86bce16bccb6bcb56bca06bc8a6bc746bc5e6bc486bc33,
        0x6bc1d6bc086bbf26bbdd6bbc86bbb36bb9d6bb886bb736bb5e6bb496bb346bb2,
        0x06bb0b6baf66bae26bacd6bab96baa46ba906ba7b6ba676ba536ba3f6ba2b6ba,
        0x176ba036b9ef6b9db6b9c76b9b46b9a06b98c6b9796b9656b9526b93f6b92b6b,
        0x9186b9056b8f26b8df6b8cc6b8b96b8a66b8936b8806b86e6b85b6b8496b8366,
        0xb8246b8116b7ff6b7ed6b7da6b7c86b7b66b7a46b7926b7806b76e6b75c6b74b,
        0x6b7396b7276b7166b7046b6f36b6e16b6d06b6be6b6ad6b69c6b68b6b67a6b66,
        0x96b6586b6476b6366b6256b6146b6046b5f36b5e26b5d26b5c16b5b16b5a16b5,
        0x906b5806b5706b5606b5506b5406b5306b5206b5106b5006b4f06b4e16b4d16b,
        0x4c16b4b26b4a26b4936b4846b4746b4656b4566b4476b4386b4296b41a6b40b6,
        0xb3fc6b3ed6b3de6b3d06b3c16b3b26b3a46b3956b3876b3786b36a6b35c6b34e,
        0x6b33f6b3316b3236b3156b3076b2f96b2ec6b2de6b2d06b2c26b2b56b2a76b29,
        0xa6b28c6b27f6b2716b2646b2576b24a6b23d6b22f6b2226b2156b2086b1fc6b1,
        0xef6b1e26b1d56b1c96b1bc6b1af6b1a36b1976b18a6b17e6b1716b1656b1596b,
        0x14d6b1416b1356b1296b11d6b1116b1056b0f96b0ee6b0e26b0d66b0cb6b0bf6,
        0xb0b46b0a96b09d6b0926b0876b07c6b0706b0656b05a6b04f6b0446b03a6b02f,
        0x6b0246b0196b00f6b0046affa6afef6afe56afda6afd06afc66afbb6afb16afa,
        0x76af9d6af936af896af7f6af756af6b6af626af586af4e6af456af3b6af326af,
        0x286af1f6af166af0c6af036aefa6aef16aee86aedf6aed66aecd6aec46aebb6a,
        0xeb26aeaa6aea16ae986ae906ae876ae7f6ae776ae6e6ae666ae5e6ae566ae4e6,
        0xae466ae3e6ae366ae2e6ae266ae1e6ae166ae0f6ae076adff6adf86adf06ade9,
        0x6ade26adda6add36adcc6adc56adbe6adb76adb06ada96ada26ad9b6ad946ad8,
        0xe6ad876ad806ad7a6ad736ad6d6ad666ad606ad5a6ad546ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad2a6ad246ad1e6ad186ad136ad0d6ad086ad026acfd6acf76a,
        0xcf26aced6ace86ace36acdd6acd86acd36accf6acca6acc56acc06acbc6acb76,
        0xacb26acae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac566ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac346ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c3e07c3637c26d7c10b7bf4a7bd3f7baf57b87b7b5e37b3337b0767adb67aaf,
        0x87a83d7a58a7a2e37a04979dbd79b40798d07966f7941e791dc78fa778d8078b,
        0x687895c7875d7856a78383781a777fd777e1177c5677aa4778fb7775c775c677,
        0x437772b17713376fbc76e4c76ce476b8276a26768d17678276639764f6763b77,
        0x627f7614b7601d75ef375dce75cad75b9175a7975965758567574a756427553d,
        0x7543c7533f752457514f7505b74f6b74e7e74d9474cad74bc874ae774a087492,
        0xc748527477b746a6745d474504744377436b742a2741db741177405473f9373e,
        0xd473e1873d5d73ca473bec73b3773a83739d17392173873737c67371a7367173,
        0x5c8735227347d733d97333673296731f673158730bb7302072f8672eed72e557,
        0x2dbf72d2972c9572c0372b7172ae072a51729c372936728a97281e727947270b,
        0x72683725fc72576724f17246d723ea72368722e772266721e772168720ea7206,
        0xe71ff171f7671efc71e8271e0a71d9271d1a71ca471c2e71bb971b4571ad271a,
        0x5f719ed7197c7190b7189b7182c717bd71750716e2716767160a7159e7153471,
        0x4ca71460713f87138f71328712c17125a711f47118f7112a710c67106370fff7,
        0x0f9d70f3b70ed970e7970e1870db870d5970cfa70c9b70c3e70be070b8370b27,
        0x70acb70a6f70a14709ba7095f70906708ac70854707fb707a37074c706f57069,
        0xe70648705f27059d70548704f37049f7044b703f8703a57035270300702ae702,
        0x5d7020c701bb7016b7011b700cb7007c7002d6ffde6ff906ff426fef56fea86f,
        0xe5b6fe0e6fdc26fd766fd2b6fce06fc956fc4a6fc006fbb66fb6d6fb236fada6,
        0xfa926fa496fa016f9ba6f9726f92b6f8e46f89e6f8576f8116f7cc6f7866f741,
        0x6f6fc6f6b86f6736f62f6f5eb6f5a86f5656f5226f4df6f49d6f45a6f4186f3d,
        0x76f3956f3546f3136f2d36f2926f2526f2126f1d26f1936f1546f1156f0d66f0,
        0x976f0596f01b6efdd6efa06ef626ef256eee86eeac6ee6f6ee336edf76edbb6e,
        0xd806ed446ed096ecce6ec936ec596ec1f6ebe56ebab6eb716eb376eafe6eac56,
        0xea8c6ea546ea1b6e9e36e9ab6e9736e93b6e9046e8cc6e8956e85e6e8276e7f1,
        0x6e7ba6e7846e74e6e7186e6e36e6ad6e6786e6436e60e6e5d96e5a56e5706e53,
        0xc6e5086e4d46e4a06e46d6e4396e4066e3d36e3a06e36e6e33b6e3096e2d66e2,
        0xa46e2726e2416e20f6e1de6e1ac6e17b6e14a6e11a6e0e96e0b96e0886e0586e,
        0x0286dff86dfc86df996df696df3a6df0b6dedc6dead6de7f6de506de226ddf46,
        0xddc56dd976dd6a6dd3c6dd0e6dce16dcb46dc876dc5a6dc2d6dc006dbd46dba7,
        0x6db7b6db4f6db236daf76dacb6da9f6da746da496da1d6d9f26d9c76d99c6d97,
        0x26d9476d91d6d8f26d8c86d89e6d8746d84a6d8206d7f76d7cd6d7a46d77b6d7,
        0x526d7296d7006d6d76d6ae6d6866d65d6d6356d60d6d5e56d5bd6d5956d56e6d,
        0x5466d51f6d4f76d4d06d4a96d4826d45b6d4346d40d6d3e76d3c06d39a6d3746,
        0xd34e6d3286d3026d2dc6d2b66d2916d26b6d2466d2216d1fb6d1d66d1b16d18d,
        0x6d1686d1436d11f6d0fa6d0d66d0b26d08e6d06a6d0466d0226cffe6cfdb6cfb,
        0x76cf946cf706cf4d6cf2a6cf076cee46cec16ce9e6ce7c6ce596ce376ce146cd,
        0xf26cdd06cdae6cd8c6cd6a6cd486cd276cd056cce46ccc26cca16cc806cc5f6c,
        0xc3e6cc1d6cbfc6cbdb6cbba6cb9a6cb796cb596cb386cb186caf86cad86cab86,
        0xca986ca786ca596ca396ca1a6c9fa6c9db6c9bc6c99c6c97d6c95e6c93f6c921,
        0x6c9026c8e36c8c56c8a66c8886c8696c84b6c82d6c80f6c7f16c7d36c7b56c79,
        0x76c77a6c75c6c73e6c7216c7046c6e66c6c96c6ac6c68f6c6726c6556c6386c6,
        0x1c6c5ff6c5e36c5c66c5aa6c58d6c5716c5556c5396c51d6c5016c4e56c4c96c,
        0x4ae6c4926c4766c45b6c43f6c4246c4096c3ee6c3d36c3b86c39d6c3826c3676,
        0xc34c6c3326c3176c2fc6c2e26c2c86c2ad6c2936c2796c25f6c2456c22b6c211,
        0x6c1f76c1de6c1c46c1aa6c1916c1776c15e6c1456c12b6c1126c0f96c0e06c0c,
        0x76c0ae6c0966c07d6c0646c04c6c0336c01b6c0026bfea6bfd26bfb96bfa16bf,
        0x896bf716bf596bf416bf2a6bf126befa6bee36becb6beb46be9c6be856be6e6b,
        0xe576be406be286be116bdfb6bde46bdcd6bdb66bda06bd896bd726bd5c6bd466,
        0xbd2f6bd196bd036bced6bcd66bcc06bcaa6bc956bc7f6bc696bc536bc3e6bc28,
        0x6bc136bbfd6bbe86bbd26bbbd6bba86bb936bb7e6bb696bb546bb3f6bb2a6bb1,
        0x56bb016baec6bad76bac36baae6ba9a6ba866ba716ba5d6ba496ba356ba216ba,
        0x0d6b9f96b9e56b9d16b9be6b9aa6b9966b9836b96f6b95c6b9486b9356b9226b,
        0x90f6b8fb6b8e86b8d56b8c26b8b06b89d6b88a6b8776b8646b8526b83f6b82d6,
        0xb81a6b8086b7f66b7e36b7d16b7bf6b7ad6b79b6b7896b7776b7656b7536b742,
        0x6b7306b71e6b70d6b6fb6b6ea6b6d86b6c76b6b66b6a56b6936b6826b6716b66,
        0x06b64f6b63e6b62d6b61d6b60c6b5fb6b5eb6b5da6b5ca6b5b96b5a96b5986b5,
        0x886b5786b5686b5586b5486b5386b5286b5186b5086b4f86b4e96b4d96b4c96b,
        0x4ba6b4aa6b49b6b48b6b47c6b46d6b45d6b44e6b43f6b4306b4216b4126b4036,
        0xb3f46b3e66b3d76b3c86b3ba6b3ab6b39d6b38e6b3806b3716b3636b3556b347,
        0x6b3386b32a6b31c6b30e6b3006b2f36b2e56b2d76b2c96b2bc6b2ae6b2a06b29,
        0x36b2866b2786b26b6b25e6b2506b2436b2366b2296b21c6b20f6b2026b1f56b1,
        0xe86b1dc6b1cf6b1c26b1b66b1a96b19d6b1906b1846b1786b16b6b15f6b1536b,
        0x1476b13b6b12f6b1236b1176b10b6b0ff6b0f46b0e86b0dc6b0d16b0c56b0ba6,
        0xb0ae6b0a36b0986b08c6b0816b0766b06b6b0606b0556b04a6b03f6b0346b029,
        0x6b01f6b0146b0096afff6aff46afea6afdf6afd56afcb6afc06afb66afac6afa,
        0x26af986af8e6af846af7a6af706af676af5d6af536af4a6af406af366af2d6af,
        0x246af1a6af116af086aefe6aef56aeec6aee36aeda6aed16aec86aec06aeb76a,
        0xeae6aea56ae9d6ae946ae8c6ae836ae7b6ae736ae6a6ae626ae5a6ae526ae4a6,
        0xae426ae3a6ae326ae2a6ae226ae1a6ae126ae0b6ae036adfc6adf46aded6ade5,
        0x6adde6add76add06adc86adc16adba6adb36adac6ada56ad9e6ad986ad916ad8,
        0xa6ad846ad7d6ad766ad706ad6a6ad636ad5d6ad576ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad276ad216ad1b6ad166ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc36acbe6acb96acb56,
        0xacb06acac6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2e6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 209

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
        checkHeight grid (reachTick 139 209) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 209 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 209 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 209 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 209 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 209 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 209 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 209 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P209
