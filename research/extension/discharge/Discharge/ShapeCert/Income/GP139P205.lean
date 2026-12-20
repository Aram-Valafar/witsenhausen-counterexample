import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3da7b36a7b2b27b1b87b0817af1a7ad7f7abc37a9e77a7f17a5e97a3d,
        0x57a1b879f9479d6e79b4a799287970c794f4792e2790d878ed878cde78aed789,
        0x05787267854f78382781bd7800077e4d77ca277afe77964777cf77643774bf77,
        0x340771ca7705a76ef076d8d76c3076ad9769887683c766f6765b57647a763427,
        0x6211760e475fbb75e9775d7875c5c75b4575a3175922758167570f7560a75509,
        0x7540c753127521b751277503774f4974e5e74d7774c9274bb074ad0749f37491,
        0x9748417476c74698745c8744f97442d743637429b741d6741127405073f9173e,
        0xd373e1773d5e73ca573bef73b3a73a88739d77392773879737cd737227367973,
        0x5d27352b73487733e473342732a27320373165730c97302d72f9472efb72e647,
        0x2dce72d3972ca572c1372b8272af172a62729d472947728bc72831727a77271e,
        0x72696726107258a7250572481723fe7237c722fb7227b721fb7217d720ff7208,
        0x37200771f8c71f1171e9871e1f71da771d3071cba71c4471bd071b5b71ae871a,
        0x7571a037199271922718b271843717d471766716f97168d71621715b67154b71,
        0x4e1714787140f713a77133f712d8712727120c711a671142710de7107a710177,
        0x0fb470f5270ef170e9070e2f70dd070d7070d1170cb370c5570bf870b9b70b3e,
        0x70ae270a8770a2c709d1709777091d708c47086b70813707bb707637070c706b,
        0x57065f70609705b47055f7050a704b6704627040f703bc7036970317702c5702,
        0x7470223701d27018270132700e270093700446fff56ffa76ff596ff0b6febe6f,
        0xe716fe256fdd96fd8d6fd416fcf66fcab6fc616fc166fbcc6fb836fb3a6faf16,
        0xfaa86fa5f6fa176f9d06f9886f9416f8fa6f8b36f86d6f8276f7e16f79c6f757,
        0x6f7126f6cd6f6896f6456f6016f5bd6f57a6f5376f4f46f4b26f4706f42e6f3e,
        0xc6f3aa6f3696f3286f2e86f2a76f2676f2276f1e76f1a86f1686f1296f0eb6f0,
        0xac6f06e6f0306eff26efb46ef776ef3a6eefd6eec06ee846ee476ee0b6edcf6e,
        0xd946ed586ed1d6ece26eca86ec6d6ec336ebf86ebbf6eb856eb4b6eb126ead96,
        0xeaa06ea676ea2f6e9f66e9be6e9866e94e6e9176e8e06e8a86e8716e83b6e804,
        0x6e7ce6e7976e7616e72b6e6f66e6c06e68b6e6566e6216e5ec6e5b76e5836e54,
        0xf6e51b6e4e76e4b36e47f6e44c6e4196e3e66e3b36e3806e34d6e31b6e2e96e2,
        0xb76e2856e2536e2216e1f06e1be6e18d6e15c6e12c6e0fb6e0ca6e09a6e06a6e,
        0x03a6e00a6dfda6dfab6df7b6df4c6df1d6deee6debf6de906de626de336de056,
        0xddd76dda96dd7b6dd4d6dd206dcf26dcc56dc986dc6b6dc3e6dc116dbe46dbb8,
        0x6db8c6db5f6db336db076dadc6dab06da846da596da2e6da036d9d86d9ad6d98,
        0x26d9576d92d6d9026d8d86d8ae6d8846d85a6d8306d8076d7dd6d7b46d78b6d7,
        0x626d7396d7106d6e76d6be6d6966d66d6d6456d61d6d5f56d5cd6d5a56d57d6d,
        0x5566d52e6d5076d4df6d4b86d4916d46a6d4436d41d6d3f66d3d06d3a96d3836,
        0xd35d6d3376d3116d2eb6d2c56d2a06d27a6d2556d22f6d20a6d1e56d1c06d19b,
        0x6d1776d1526d12d6d1096d0e56d0c06d09c6d0786d0546d0306d00d6cfe96cfc,
        0x56cfa26cf7f6cf5b6cf386cf156cef26cecf6cead6ce8a6ce676ce456ce226ce,
        0x006cdde6cdbc6cd9a6cd786cd566cd346cd136ccf16ccd06ccaf6cc8d6cc6c6c,
        0xc4b6cc2a6cc096cbe86cbc86cba76cb876cb666cb466cb266cb056cae56cac56,
        0xcaa56ca866ca666ca466ca276ca076c9e86c9c96c9a96c98a6c96b6c94c6c92d,
        0x6c90f6c8f06c8d16c8b36c8946c8766c8586c83a6c81b6c7fd6c7df6c7c26c7a,
        0x46c7866c7686c74b6c72d6c7106c6f36c6d66c6b86c69b6c67e6c6616c6456c6,
        0x286c60b6c5ef6c5d26c5b66c5996c57d6c5616c5456c5296c50d6c4f16c4d56c,
        0x4b96c49e6c4826c4676c44b6c4306c4156c3f96c3de6c3c36c3a86c38d6c3726,
        0xc3586c33d6c3226c3086c2ed6c2d36c2b96c29e6c2846c26a6c2506c2366c21c,
        0x6c2026c1e96c1cf6c1b56c19c6c1826c1696c1506c1366c11d6c1046c0eb6c0d,
        0x26c0b96c0a06c0886c06f6c0566c03e6c0256c00d6bff46bfdc6bfc46bfac6bf,
        0x946bf7c6bf646bf4c6bf346bf1c6bf056beed6bed66bebe6bea76be8f6be786b,
        0xe616be4a6be336be1c6be056bdee6bdd76bdc06bdaa6bd936bd7c6bd666bd4f6,
        0xbd396bd236bd0d6bcf66bce06bcca6bcb46bc9e6bc886bc736bc5d6bc476bc32,
        0x6bc1c6bc076bbf16bbdc6bbc76bbb16bb9c6bb876bb726bb5d6bb486bb336bb1,
        0xf6bb0a6baf56bae16bacc6bab76baa36ba8f6ba7a6ba666ba526ba3e6ba2a6ba,
        0x166ba026b9ee6b9da6b9c66b9b36b99f6b98b6b9786b9656b9516b93e6b92a6b,
        0x9176b9046b8f16b8de6b8cb6b8b86b8a56b8926b8806b86d6b85a6b8486b8356,
        0xb8236b8106b7fe6b7ec6b7d96b7c76b7b56b7a36b7916b77f6b76d6b75b6b74a,
        0x6b7386b7266b7156b7036b6f26b6e06b6cf6b6be6b6ac6b69b6b68a6b6796b66,
        0x86b6576b6466b6356b6246b6146b6036b5f26b5e26b5d16b5c16b5b06b5a06b5,
        0x906b57f6b56f6b55f6b54f6b53f6b52f6b51f6b50f6b4ff6b4f06b4e06b4d06b,
        0x4c16b4b16b4a26b4926b4836b4746b4656b4556b4466b4376b4286b4196b40a6,
        0xb3fb6b3ec6b3de6b3cf6b3c06b3b26b3a36b3956b3866b3786b36a6b35b6b34d,
        0x6b33f6b3316b3236b3156b3076b2f96b2eb6b2dd6b2d06b2c26b2b46b2a76b29,
        0x96b28c6b27e6b2716b2646b2566b2496b23c6b22f6b2226b2156b2086b1fb6b1,
        0xee6b1e26b1d56b1c86b1bc6b1af6b1a36b1966b18a6b17d6b1716b1656b1596b,
        0x14d6b1406b1346b1286b11d6b1116b1056b0f96b0ed6b0e26b0d66b0cb6b0bf6,
        0xb0b46b0a86b09d6b0926b0866b07b6b0706b0656b05a6b04f6b0446b0396b02f,
        0x6b0246b0196b00e6b0046aff96afef6afe46afda6afd06afc56afbb6afb16afa,
        0x76af9d6af936af896af7f6af756af6b6af616af586af4e6af456af3b6af326af,
        0x286af1f6af156af0c6af036aefa6aef16aee86aedf6aed66aecd6aec46aebb6a,
        0xeb26aeaa6aea16ae986ae906ae876ae7f6ae776ae6e6ae666ae5e6ae566ae4d6,
        0xae456ae3d6ae356ae2e6ae266ae1e6ae166ae0f6ae076adff6adf86adf06ade9,
        0x6ade26adda6add36adcc6adc56adbe6adb76adb06ada96ada26ad9b6ad946ad8,
        0xd6ad876ad806ad7a6ad736ad6d6ad666ad606ad5a6ad536ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad246ad1e6ad186ad136ad0d6ad086ad026acfd6acf76a,
        0xcf26aced6ace86ace26acdd6acd86acd36accf6acca6acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac566ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac346ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3ed7b3a27b30d7b2347b11b7afcb7ae4a7ac9e7aad27a8e87a6e97a4db7a2c,
        0x27a0a279e7d79c5879a3579816795fc793e7791d978fd478dd778be2789f5788,
        0x1278637784667829c780db77f2477d7577bcd77a2e77897777077757f773fd77,
        0x2837711076fa376e3d76cdd76b8376a2f768e0767987665476516763dd762a87,
        0x61797604e75f2875e0675ce975bcf75aba759a97589b757927568b755897548a,
        0x7538e75295751a0750ae74fbf74ed374dea74d0374c2074b3f74a6174985748a,
        0xc747d674701746307456074493743c8742ff7423874173740b173ff073f3273e,
        0x7573dba73d0173c4a73b9473ae173a2f7397e738d07382373777736cd7362573,
        0x57e734d97343573392732f173252731b3731167307b72fe072f4772eaf72e197,
        0x2d8372cef72c5c72bca72b3972aaa72a1b7298e7290172876727ec72762726da,
        0x72653725cd72547724c37243f723bd7233b722bb7223b721bc7213e720c17204,
        0x471fc971f4e71ed471e5b71de371d6c71cf571c7f71c0a71b9571b2271aaf71a,
        0x3c719cb7195a718ea7187a7180b7179d71730716c371657715eb715807151671,
        0x4ac71443713db713737130b712a57123f711d97117471110710ac7104870fe57,
        0x0f8370f2170ec070e6070dff70da070d4170ce270c8470c2670bc970b6c70b10,
        0x70ab470a59709fe709a47094a708f0708977083f707e77078f70738706e17068,
        0xa70634705df7058970535704e07048c70439703e57039370340702ee7029c702,
        0x4b701fa701aa701597010a700ba7006b7001c6ffce6ff806ff326fee56fe986f,
        0xe4b6fdff6fdb36fd676fd1c6fcd16fc866fc3b6fbf16fba86fb5e6fb156facc6,
        0xfa846fa3b6f9f36f9ac6f9656f91d6f8d76f8906f84a6f8046f7bf6f7796f734,
        0x6f6ef6f6ab6f6676f6236f5df6f59c6f5596f5166f4d36f4916f44f6f40d6f3c,
        0xb6f38a6f3496f3086f2c76f2876f2476f2076f1c76f1886f1496f10a6f0cb6f0,
        0x8d6f04f6f0116efd36ef966ef586ef1b6eede6eea26ee656ee296eded6edb26e,
        0xd766ed3b6ed006ecc56ec8a6ec506ec156ebdb6eba26eb686eb2f6eaf56eabc6,
        0xea836ea4b6ea126e9da6e9a26e96a6e9336e8fb6e8c46e88d6e8566e81f6e7e9,
        0x6e7b26e77c6e7466e7116e6db6e6a66e6706e63b6e6066e5d26e59d6e5696e53,
        0x56e5016e4cd6e4996e4666e4326e3ff6e3cc6e3996e3676e3346e3026e2d06e2,
        0x9e6e26c6e23a6e2086e1d76e1a66e1756e1446e1136e0e36e0b26e0826e0526e,
        0x0226dff26dfc26df936df636df346df056ded66dea76de796de4a6de1c6ddee6,
        0xddc06dd926dd646dd366dd096dcdb6dcae6dc816dc546dc276dbfb6dbce6dba2,
        0x6db766db496db1d6daf26dac66da9a6da6f6da436da186d9ed6d9c26d9976d96,
        0xd6d9426d9186d8ed6d8c36d8996d86f6d8456d81c6d7f26d7c96d79f6d7766d7,
        0x4d6d7246d6fb6d6d26d6aa6d6816d6596d6316d6096d5e16d5b96d5916d5696d,
        0x5426d51a6d4f36d4cc6d4a56d47e6d4576d4306d4096d3e36d3bc6d3966d3706,
        0xd34a6d3246d2fe6d2d86d2b26d28d6d2676d2426d21d6d1f86d1d36d1ae6d189,
        0x6d1646d1406d11b6d0f76d0d26d0ae6d08a6d0666d0426d01e6cffb6cfd76cfb,
        0x46cf906cf6d6cf4a6cf276cf046cee16cebe6ce9b6ce796ce566ce346ce116cd,
        0xef6cdcd6cdab6cd896cd676cd456cd246cd026cce16ccbf6cc9e6cc7d6cc5c6c,
        0xc3b6cc1a6cbf96cbd86cbb76cb976cb766cb566cb366cb156caf56cad56cab56,
        0xca966ca766ca566ca366ca176c9f86c9d86c9b96c99a6c97b6c95c6c93d6c91e,
        0x6c8ff6c8e16c8c26c8a46c8856c8676c8496c82a6c80c6c7ee6c7d06c7b36c79,
        0x56c7776c75a6c73c6c71f6c7016c6e46c6c76c6aa6c68d6c6706c6536c6366c6,
        0x1a6c5fd6c5e06c5c46c5a86c58b6c56f6c5536c5376c51b6c4ff6c4e36c4c76c,
        0x4ac6c4906c4746c4596c43d6c4226c4076c3ec6c3d16c3b66c39b6c3806c3656,
        0xc34a6c3306c3156c2fb6c2e06c2c66c2ab6c2916c2776c25d6c2436c2296c20f,
        0x6c1f66c1dc6c1c26c1a96c18f6c1766c15c6c1436c12a6c1116c0f86c0df6c0c,
        0x66c0ad6c0946c07b6c0636c04a6c0316c0196c0016bfe86bfd06bfb86bfa06bf,
        0x886bf706bf586bf406bf286bf116bef96bee16beca6beb26be9b6be846be6c6b,
        0xe556be3e6be276be106bdf96bde26bdcc6bdb56bd9e6bd886bd716bd5b6bd446,
        0xbd2e6bd186bd016bceb6bcd56bcbf6bca96bc936bc7e6bc686bc526bc3c6bc27,
        0x6bc116bbfc6bbe76bbd16bbbc6bba76bb926bb7d6bb686bb536bb3e6bb296bb1,
        0x46baff6baeb6bad66bac26baad6ba996ba856ba706ba5c6ba486ba346ba206ba,
        0x0c6b9f86b9e46b9d06b9bd6b9a96b9956b9826b96e6b95b6b9476b9346b9216b,
        0x90e6b8fb6b8e76b8d46b8c16b8af6b89c6b8896b8766b8646b8516b83e6b82c6,
        0xb81a6b8076b7f56b7e36b7d06b7be6b7ac6b79a6b7886b7766b7646b7536b741,
        0x6b72f6b71e6b70c6b6fa6b6e96b6d86b6c66b6b56b6a46b6936b6816b6706b65,
        0xf6b64f6b63e6b62d6b61c6b60b6b5fb6b5ea6b5d96b5c96b5b96b5a86b5986b5,
        0x886b5776b5676b5576b5476b5376b5276b5176b5076b4f86b4e86b4d86b4c96b,
        0x4b96b4aa6b49a6b48b6b47b6b46c6b45d6b44e6b43f6b4306b4216b4126b4036,
        0xb3f46b3e56b3d66b3c86b3b96b3ab6b39c6b38e6b37f6b3716b3626b3546b346,
        0x6b3386b32a6b31c6b30e6b3006b2f26b2e46b2d66b2c96b2bb6b2ae6b2a06b29,
        0x36b2856b2786b26a6b25d6b2506b2436b2366b2296b21c6b20f6b2026b1f56b1,
        0xe86b1db6b1cf6b1c26b1b56b1a96b19c6b1906b1846b1776b16b6b15f6b1536b,
        0x1476b13a6b12e6b1236b1176b10b6b0ff6b0f36b0e86b0dc6b0d06b0c56b0b96,
        0xb0ae6b0a36b0976b08c6b0816b0766b06b6b0606b0556b04a6b03f6b0346b029,
        0x6b01e6b0146b0096afff6aff46afea6afdf6afd56afca6afc06afb66afac6afa,
        0x26af986af8e6af846af7a6af706af666af5d6af536af496af406af366af2d6af,
        0x236af1a6af116af076aefe6aef56aeec6aee36aeda6aed16aec86aebf6aeb76a,
        0xeae6aea56ae9d6ae946ae8c6ae836ae7b6ae726ae6a6ae626ae5a6ae526ae496,
        0xae416ae396ae326ae2a6ae226ae1a6ae126ae0b6ae036adfc6adf46aded6ade5,
        0x6adde6add76adcf6adc86adc16adba6adb36adac6ada56ad9e6ad986ad916ad8,
        0xa6ad846ad7d6ad766ad706ad6a6ad636ad5d6ad576ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad276ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc36acbe6acb96acb56,
        0xacb06acac6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2d6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 205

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
        checkHeight grid (reachTick 139 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 205 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 205 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 205 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 205 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 205 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 205 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P205
