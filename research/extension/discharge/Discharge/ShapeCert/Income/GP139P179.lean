import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P179

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000074bfe74bf974bf174be674bd774bc574bb074b9874b7c74b5e74b3c74b1,
        0x774af074ac574a9874a6874a34749ff749c67498b7494d7490d748cb74886748,
        0x3e747f5747a97475b7470b746b97466574610745b87455f74504744a77444974,
        0x3ea7438974326742c27425d741f77419074127740be7405373fe873f7c73f0e7,
        0x3ea073e3273dc273d5273ce273c7073bff73b8c73b1a73aa773a33739bf7394b,
        0x738d673862737ed73778737027368d73617735a27352c734b673440733ca7335,
        0x5732df73269731f47317e73109730937301e72fa972f3472ec072e4b72dd772d,
        0x6372cef72c7b72c0872b9572b2272ab072a3d729cb7295a728e8728777280772,
        0x79672726726b672647725d872569724fb7248d7241f723b272345722d87226c7,
        0x2200721957212a720bf7205571feb71f8171f1871eaf71e4771ddf71d7771d10,
        0x71ca971c4271bdc71b7771b1171aac71a48719e4719807191d718ba71857717f,
        0x57179371732716d0716707160f715b071550714f17149271434713d671378713,
        0x1b712be7126171205711a97114e710f3710987103d70fe370f8a70f3070ed870,
        0xe7f70e2770dcf70d7770d2070cc970c7370c1c70bc770b7170b1c70ac770a737,
        0x0a1f709cb7097770924708d17087f7082d707db7078970738706e77069670646,
        0x705f6705a67055770508704b97046b7041c703cf7038170334702e77029a7024,
        0xe70202701b67016a7011f700d4700897003f6fff56ffab6ff616ff186fecf6fe,
        0x866fe3e6fdf56fdad6fd666fd1e6fcd76fc906fc4a6fc036fbbd6fb776fb326f,
        0xaec6faa76fa626fa1e6f9d96f9956f9516f90e6f8ca6f8876f8446f8016f7bf6,
        0xf77d6f73b6f6f96f6b76f6766f6356f5f46f5b46f5736f5336f4f36f4b36f474,
        0x6f4356f3f66f3b76f3786f33a6f2fb6f2bd6f2806f2426f2056f1c86f18b6f14,
        0xe6f1116f0d56f0996f05d6f0216efe66efaa6ef6f6ef346eefa6eebf6ee856ee,
        0x4b6ee116edd76ed9d6ed646ed2b6ecf26ecb96ec806ec486ec0f6ebd76eb9f6e,
        0xb686eb306eaf96eac26ea8b6ea546ea1d6e9e76e9b06e97a6e9446e90e6e8d96,
        0xe8a36e86e6e8396e8046e7cf6e79a6e7666e7326e6fd6e6c96e6966e6626e62f,
        0x6e5fb6e5c86e5956e5626e52f6e4fd6e4ca6e4986e4666e4346e4026e3d16e39,
        0xf6e36e6e33d6e30c6e2db6e2aa6e27a6e2496e2196e1e96e1b96e1896e1596e1,
        0x2a6e0fa6e0cb6e09c6e06d6e03e6e00f6dfe06dfb26df846df566df276defa6d,
        0xecc6de9e6de716de436de166dde96ddbc6dd8f6dd626dd366dd096dcdd6dcb16,
        0xdc856dc596dc2d6dc016dbd66dbaa6db7f6db546db296dafe6dad36daa86da7e,
        0x6da536da296d9ff6d9d56d9ab6d9816d9576d92d6d9046d8db6d8b16d8886d85,
        0xf6d8366d80d6d7e56d7bc6d7946d76b6d7436d71b6d6f36d6cb6d6a36d67c6d6,
        0x546d62d6d6056d5de6d5b76d5906d5696d5426d51c6d4f56d4ce6d4a86d4826d,
        0x45c6d4366d4106d3ea6d3c46d39e6d3796d3536d32e6d3096d2e46d2bf6d29a6,
        0xd2756d2506d22c6d2076d1e36d1be6d19a6d1766d1526d12e6d10a6d0e76d0c3,
        0x6d09f6d07c6d0596d0356d0126cfef6cfcc6cfa96cf876cf646cf416cf1f6cef,
        0xc6ceda6ceb86ce966ce746ce526ce306ce0e6cdec6cdcb6cda96cd886cd676cd,
        0x456cd246cd036cce26ccc16cca16cc806cc5f6cc3f6cc1e6cbfe6cbde6cbbe6c,
        0xb9e6cb7e6cb5e6cb3e6cb1e6cafe6cadf6cabf6caa06ca816ca616ca426ca236,
        0xca046c9e56c9c66c9a86c9896c96a6c94c6c92e6c90f6c8f16c8d36c8b56c897,
        0x6c8796c85b6c83d6c81f6c8026c7e46c7c76c7a96c78c6c76f6c7526c7356c71,
        0x86c6fb6c6de6c6c16c6a46c6886c66b6c64f6c6336c6166c5fa6c5de6c5c26c5,
        0xa66c58a6c56e6c5526c5366c51b6c4ff6c4e46c4c86c4ad6c4926c4776c45c6c,
        0x4406c4256c40b6c3f06c3d56c3ba6c3a06c3856c36b6c3506c3366c31c6c3026,
        0xc2e76c2cd6c2b36c2996c2806c2666c24c6c2336c2196c2006c1e66c1cd6c1b3,
        0x6c19a6c1816c1686c14f6c1366c11d6c1046c0ec6c0d36c0ba6c0a26c0896c07,
        0x16c0596c0406c0286c0106bff86bfe06bfc86bfb06bf986bf816bf696bf516bf,
        0x3a6bf226bf0b6bef46bedc6bec56beae6be976be806be696be526be3b6be246b,
        0xe0e6bdf76bde06bdca6bdb36bd9d6bd876bd706bd5a6bd446bd2e6bd186bd026,
        0xbcec6bcd66bcc06bcab6bc956bc806bc6a6bc556bc3f6bc2a6bc156bbff6bbea,
        0x6bbd56bbc06bbab6bb966bb816bb6c6bb586bb436bb2e6bb1a6bb056baf16bad,
        0xd6bac86bab46baa06ba8c6ba786ba646ba506ba3c6ba286ba146ba006b9ed6b9,
        0xd96b9c66b9b26b99f6b98b6b9786b9656b9526b93e6b92b6b9186b9056b8f26b,
        0x8e06b8cd6b8ba6b8a76b8956b8826b8706b85d6b84b6b8386b8266b8146b8026,
        0xb7f06b7de6b7cc6b7ba6b7a86b7966b7846b7726b7616b74f6b73e6b72c6b71b,
        0x6b7096b6f86b6e76b6d56b6c46b6b36b6a26b6916b6806b66f6b65e6b64e6b63,
        0xd6b62c6b61c6b60b6b5fb6b5ea6b5da6b5c96b5b96b5a96b5996b5896b5796b5,
        0x696b5596b5496b5396b5296b5196b50a6b4fa6b4ea6b4db6b4cb6b4bc6b4ad6b,
        0x49d6b48e6b47f6b4706b4616b4526b4436b4346b4256b4166b4076b3f96b3ea6,
        0xb3db6b3cd6b3be6b3b06b3a16b3936b3856b3766b3686b35a6b34c6b33e6b330,
        0x6b3226b3146b3066b2f96b2eb6b2dd6b2d06b2c26b2b56b2a76b29a6b28c6b27,
        0xf6b2726b2656b2586b24a6b23d6b2306b2246b2176b20a6b1fd6b1f06b1e46b1,
        0xd76b1cb6b1be6b1b26b1a56b1996b18d6b1806b1746b1686b15c6b1506b1446b,
        0x1386b12c6b1206b1146b1096b0fd6b0f16b0e66b0da6b0cf6b0c36b0b86b0ad6,
        0xb0a16b0966b08b6b0806b0756b06a6b05f6b0546b0496b03e6b0346b0296b01e,
        0x6b0146b0096afff6aff46afea6afe06afd56afcb6afc16afb76afad6afa36af9,
        0x96af8f6af856af7b6af726af686af5e6af556af4b6af426af386af2f6af256af,
        0x1c6af136af0a6af006aef76aeee6aee56aedc6aed46aecb6aec26aeb96aeb16a,
        0xea86ae9f6ae976ae8f6ae866ae7e6ae756ae6d6ae656ae5d6ae556ae4d6ae456,
        0xae3d6ae356ae2d6ae256ae1e6ae166ae0e6ae076adff6adf86adf06ade96ade2,
        0x6adda6add36adcc6adc56adbe6adb76adb06ada96ada26ad9c6ad956ad8e6ad8,
        0x86ad816ad7b6ad746ad6e6ad676ad616ad5b6ad556ad4f6ad486ad426ad3c6ad,
        0x376ad316ad2b6ad256ad1f6ad1a6ad146ad0f6ad096ad046acfe6acf96acf46a,
        0xcef6ace96ace46acdf6acda6acd56acd06accc6acc76acc26acbd6acb96acb46,
        0xacb06acab6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6c6ac686ac656ac616ac5e6ac5b6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac406ac3d6ac3a6ac386ac356ac336ac306ac,
        0x2e6ac2c6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac1a6ac186ac166a,
        0xc156ac136ac126ac106ac0f6ac0d6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac026ac026ac026ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x74bff74bfc74bf574beb74bde74bce74bba74ba474b8a74b6d74b4d74b2a74b0,
        0x474adb74aae74a8074a4e74a1a749e2749a97496c7492d748ec748a874862748,
        0x1a747cf7478274733746e27468f7463b745e47458c74531744d6744787441974,
        0x3b974357742f4742907422a741c37415b740f2740887401d73fb273f4573ed77,
        0x3e6973dfa73d8a73d1a73ca973c3773bc573b5373ae073a6d739f97398573910,
        0x7389c73827737b27373d736c773652735dc73566734f17347b734057338f7331,
        0xa732a47322e731b973143730ce7305972fe372f6e72efa72e8572e1172d9d72d,
        0x2972cb572c4272bce72b5b72ae972a7672a047299272921728b07283f727ce72,
        0x75e726ee7267e7260f725a072532724c472456723e87237b7230e722a2722367,
        0x21ca7215f720f47208a7201f71fb671f4c71ee371e7b71e1271dab71d4371cdc,
        0x71c7671c0f71ba971b4471adf71a7a71a16719b27194e718eb7188871826717c,
        0x47176271701716a071640715df7158071520714c17146371404713a771349712,
        0xec7128f71233711d77117b71120710c57106b7101070fb770f5d70f0470eab70,
        0xe5370dfb70da370d4c70cf570c9e70c4870bf170b9c70b4770af270a9d70a497,
        0x09f5709a17094e708fb708a87085670803707b2707607070f706bf7066e7061e,
        0x705ce7057f7052f704e07049270443703f5703a87035a7030d702c0702747022,
        0x8701dc7019070144700f9700af700647001a6ffd06ff866ff3d6fef36feaa6fe,
        0x626fe1a6fdd16fd8a6fd426fcfb6fcb46fc6d6fc266fbe06fb9a6fb546fb0f6f,
        0xaca6fa856fa406f9fb6f9b76f9736f92f6f8ec6f8a86f8656f8236f7e06f79e6,
        0xf75c6f71a6f6d86f6976f6566f6156f5d46f5936f5536f5136f4d36f4946f454,
        0x6f4156f3d66f3976f3596f31b6f2dc6f29f6f2616f2236f1e66f1a96f16c6f13,
        0x06f0f36f0b76f07b6f03f6f0046efc86ef8d6ef526ef176eedc6eea26ee686ee,
        0x2e6edf46edba6ed816ed476ed0e6ecd56ec9d6ec646ec2c6ebf36ebbb6eb846e,
        0xb4c6eb146eadd6eaa66ea6f6ea386ea026e9cb6e9956e95f6e9296e8f36e8be6,
        0xe8896e8536e81e6e7e96e7b56e7806e74c6e7176e6e36e6b06e67c6e6486e615,
        0x6e5e26e5ae6e57c6e5496e5166e4e46e4b16e47f6e44d6e41b6e3ea6e3b86e38,
        0x76e3556e3246e2f36e2c36e2926e2616e2316e2016e1d16e1a16e1716e1416e1,
        0x126e0e26e0b36e0846e0556e0266dff86dfc96df9b6df6d6df3e6df116dee36d,
        0xeb56de876de5a6de2d6ddff6ddd26dda66dd796dd4c6dd206dcf36dcc76dc9b6,
        0xdc6f6dc436dc176dbec6dbc06db956db696db3e6db136dae86dabe6da936da68,
        0x6da3e6da146d9ea6d9c06d9966d96c6d9426d9196d8ef6d8c66d89d6d8746d84,
        0xb6d8226d7f96d7d06d7a86d7806d7576d72f6d7076d6df6d6b76d68f6d6686d6,
        0x406d6196d5f26d5cb6d5a36d57c6d5566d52f6d5086d4e26d4bb6d4956d46f6d,
        0x4496d4236d3fd6d3d76d3b16d38c6d3666d3416d31c6d2f66d2d16d2ac6d2876,
        0xd2636d23e6d2196d1f56d1d16d1ac6d1886d1646d1406d11c6d0f86d0d56d0b1,
        0x6d08e6d06a6d0476d0246d0016cfde6cfbb6cf986cf756cf536cf306cf0e6cee,
        0xb6cec96cea76ce856ce636ce416ce1f6cdfd6cddc6cdba6cd996cd776cd566cd,
        0x356cd146ccf36ccd26ccb16cc906cc706cc4f6cc2f6cc0e6cbee6cbce6cbae6c,
        0xb8e6cb6e6cb4e6cb2e6cb0e6caef6cacf6cab06ca906ca716ca526ca336ca146,
        0xc9f56c9d66c9b76c9986c97a6c95b6c93d6c91e6c9006c8e26c8c46c8a66c888,
        0x6c86a6c84c6c82e6c8116c7f36c7d66c7b86c79b6c77d6c7606c7436c7266c70,
        0x96c6ec6c6d06c6b36c6966c67a6c65d6c6416c6246c6086c5ec6c5d06c5b46c5,
        0x986c57c6c5606c5446c5296c50d6c4f26c4d66c4bb6c49f6c4846c4696c44e6c,
        0x4336c4186c3fd6c3e26c3c86c3ad6c3926c3786c35e6c3436c3296c30f6c2f46,
        0xc2da6c2c06c2a66c28d6c2736c2596c23f6c2266c20c6c1f36c1d96c1c06c1a7,
        0x6c18e6c1756c15c6c1436c12a6c1116c0f86c0df6c0c76c0ae6c0966c07d6c06,
        0x56c04d6c0346c01c6c0046bfec6bfd46bfbc6bfa46bf8c6bf756bf5d6bf466bf,
        0x2e6bf176beff6bee86bed16beb96bea26be8b6be746be5d6be466be306be196b,
        0xe026bdec6bdd56bdbf6bda86bd926bd7c6bd656bd4f6bd396bd236bd0d6bcf76,
        0xbce16bccb6bcb66bca06bc8a6bc756bc5f6bc4a6bc346bc1f6bc0a6bbf56bbe0,
        0x6bbcb6bbb66bba16bb8c6bb776bb626bb4d6bb396bb246bb106bafb6bae76bad,
        0x26babe6baaa6ba966ba826ba6e6ba5a6ba466ba326ba1e6ba0a6b9f76b9e36b9,
        0xcf6b9bc6b9a86b9956b9826b96e6b95b6b9486b9356b9226b90f6b8fc6b8e96b,
        0x8d66b8c36b8b16b89e6b88b6b8796b8666b8546b8426b82f6b81d6b80b6b7f96,
        0xb7e76b7d56b7c36b7b16b79f6b78d6b77b6b76a6b7586b7466b7356b7236b712,
        0x6b7016b6ef6b6de6b6cd6b6bc6b6ab6b69a6b6896b6786b6676b6566b6456b63,
        0x56b6246b6136b6036b5f26b5e26b5d26b5c16b5b16b5a16b5916b5816b5716b5,
        0x616b5516b5416b5316b5216b5116b5026b4f26b4e36b4d36b4c46b4b46b4a56b,
        0x4966b4876b4776b4686b4596b44a6b43b6b42c6b41d6b40f6b4006b3f16b3e36,
        0xb3d46b3c56b3b76b3a96b39a6b38c6b37e6b36f6b3616b3536b3456b3376b329,
        0x6b31b6b30d6b3006b2f26b2e46b2d66b2c96b2bb6b2ae6b2a06b2936b2866b27,
        0x96b26b6b25e6b2516b2446b2376b22a6b21d6b2106b2036b1f76b1ea6b1dd6b1,
        0xd16b1c46b1b86b1ab6b19f6b1936b1866b17a6b16e6b1626b1566b14a6b13e6b,
        0x1326b1266b11a6b10f6b1036b0f76b0ec6b0e06b0d56b0c96b0be6b0b26b0a76,
        0xb09c6b0916b0866b07a6b06f6b0646b05a6b04f6b0446b0396b02e6b0246b019,
        0x6b00f6b0046affa6afef6afe56afdb6afd06afc66afbc6afb26afa86af9e6af9,
        0x46af8a6af806af766af6d6af636af596af506af466af3d6af336af2a6af216af,
        0x176af0e6af056aefc6aef36aeea6aee16aed86aecf6aec66aebe6aeb56aeac6a,
        0xea46ae9b6ae936ae8a6ae826ae7a6ae716ae696ae616ae596ae516ae496ae416,
        0xae396ae316ae296ae216ae1a6ae126ae0b6ae036adfc6adf46aded6ade56adde,
        0x6add76add06adc96adc26adbb6adb46adad6ada66ad9f6ad986ad926ad8b6ad8,
        0x46ad7e6ad776ad716ad6b6ad646ad5e6ad586ad526ad4b6ad456ad3f6ad3a6ad,
        0x346ad2e6ad286ad226ad1d6ad176ad116ad0c6ad066ad016acfc6acf66acf16a,
        0xcec6ace76ace26acdd6acd86acd36acce6acc96acc46acc06acbb6acb66acb26,
        0xacad6aca96aca56aca06ac9c6ac986ac946ac906ac8c6ac886ac846ac806ac7c,
        0x6ac786ac756ac716ac6d6ac6a6ac666ac636ac606ac5c6ac596ac566ac536ac5,
        0x06ac4d6ac4a6ac476ac446ac416ac3e6ac3c6ac396ac376ac346ac326ac2f6ac,
        0x2d6ac2b6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac196ac176ac156a,
        0xc146ac126ac116ac0f6ac0e6ac0d6ac0c6ac0a6ac096ac086ac076ac066ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 179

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
        checkHeight grid (reachTick 139 179) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 179 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 139 179 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 139 179 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 139 179 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P179
