import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P207

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bbcf7bb3e7ba537b9147b78c7b5cd7b3d47b1b77af7b7ad287aac57a85,
        0xd7a5f07a3827a11679eb379c5579a03797ba7957a793467911f78f0278cf078a,
        0xea788f0787007851b783407816f77fa977ded77c3977a8f778ed77754775c377,
        0x439772b87713e76fcb76e5f76cfa76b9b76a42768ef767a37665b7651a763dd7,
        0x62a6761747604775f1e75dfa75cdb75bbf75aa875995758867577b7567375570,
        0x7546f7537275279751837509074fa074eb374dc974ce274bfe74b1c74a3e7496,
        0x174888747b1746dc7460a7453a7446c743a1742d8742117414c7408973fc873f,
        0x0a73e4d73d9273cd973c2173b6c73ab873a0673955738a7737fa7374e736a473,
        0x5fc73555734b07340c73369732c8732297318a730ed7305272fb772f1e72e867,
        0x2df072d5a72cc672c3372ba172b1172a81729f372965728d97284e727c37273a,
        0x726b27262b725a57251f7249b724187239572314722937221472195721177209,
        0xa7201e71fa271f2871eae71e3571dbd71d4571ccf71c5971be471b7071afc71a,
        0x8971a17719a571935718c571855717e7717787170b7169e71632715c77155c71,
        0x4f2714887141f713b77134f712e8712817121b711b671151710ed71089710267,
        0x0fc370f6170eff70e9e70e3d70ddd70d7e70d1f70cc070c6270c0570ba870b4b,
        0x70aef70a9370a38709dd7098370929708d0708777081e707c67076f70718706c,
        0x17066a70615705bf7056a70515704c17046d70419703c67037470321702cf702,
        0x7e7022d701dc7018b7013b700eb7009c7004d6fffe6ffb06ff626ff156fec76f,
        0xe7a6fe2e6fde16fd966fd4a6fcff6fcb46fc696fc1f6fbd56fb8b6fb426faf96,
        0xfab06fa676fa1f6f9d76f9906f9496f9026f8bb6f8756f82f6f7e96f7a36f75e,
        0x6f7196f6d46f6906f64c6f6086f5c46f5816f53e6f4fb6f4b96f4766f4346f3f,
        0x36f3b16f3706f32f6f2ee6f2ad6f26d6f22d6f1ed6f1ae6f16f6f1306f0f16f0,
        0xb26f0746f0366eff86efba6ef7d6ef3f6ef026eec66ee896ee4d6ee116edd56e,
        0xd996ed5e6ed236ece86ecad6ec726ec386ebfe6ebc46eb8a6eb506eb176eade6,
        0xeaa56ea6c6ea346e9fb6e9c36e98b6e9536e91c6e8e46e8ad6e8766e83f6e809,
        0x6e7d26e79c6e7666e7306e6fa6e6c56e68f6e65a6e6256e5f06e5bc6e5876e55,
        0x36e51f6e4eb6e4b76e4836e4506e41d6e3ea6e3b76e3846e3516e31f6e2ec6e2,
        0xba6e2886e2576e2256e1f46e1c26e1916e1606e12f6e0ff6e0ce6e09e6e06d6e,
        0x03d6e00d6dfde6dfae6df7f6df4f6df206def16dec26de936de656de366de086,
        0xddda6ddac6dd7e6dd506dd236dcf56dcc86dc9b6dc6e6dc416dc146dbe86dbbb,
        0x6db8f6db626db366db0a6dadf6dab36da876da5c6da316da056d9da6d9b06d98,
        0x56d95a6d9306d9056d8db6d8b16d8876d85d6d8336d8096d7e06d7b76d78d6d7,
        0x646d73b6d7126d6e96d6c16d6986d6706d6476d61f6d5f76d5cf6d5a76d5806d,
        0x5586d5306d5096d4e26d4bb6d4936d46d6d4466d41f6d3f86d3d26d3ac6d3856,
        0xd35f6d3396d3136d2ed6d2c76d2a26d27c6d2576d2326d20c6d1e76d1c26d19d,
        0x6d1796d1546d12f6d10b6d0e76d0c26d09e6d07a6d0566d0326d00e6cfeb6cfc,
        0x76cfa46cf806cf5d6cf3a6cf176cef46ced16ceae6ce8c6ce696ce476ce246ce,
        0x026cde06cdbe6cd9c6cd7a6cd586cd366cd156ccf36ccd26ccb06cc8f6cc6e6c,
        0xc4d6cc2c6cc0b6cbea6cbc96cba96cb886cb686cb476cb276cb076cae76cac76,
        0xcaa76ca876ca676ca486ca286ca096c9e96c9ca6c9ab6c98c6c96d6c94e6c92f,
        0x6c9106c8f16c8d36c8b46c8966c8776c8596c83b6c81d6c7ff6c7e16c7c36c7a,
        0x56c7876c76a6c74c6c72f6c7116c6f46c6d76c6ba6c69d6c6806c6636c6466c6,
        0x296c60c6c5f06c5d36c5b76c59b6c57e6c5626c5466c52a6c50e6c4f26c4d66c,
        0x4bb6c49f6c4836c4686c44c6c4316c4166c3fa6c3df6c3c46c3a96c38e6c3736,
        0xc3596c33e6c3236c3096c2ee6c2d46c2ba6c29f6c2856c26b6c2516c2376c21d,
        0x6c2036c1ea6c1d06c1b66c19d6c1836c16a6c1516c1376c11e6c1056c0ec6c0d,
        0x36c0ba6c0a16c0896c0706c0576c03f6c0266c00e6bff56bfdd6bfc56bfad6bf,
        0x956bf7d6bf656bf4d6bf356bf1d6bf066beee6bed66bebf6bea76be906be796b,
        0xe626be4a6be336be1c6be056bdef6bdd86bdc16bdaa6bd946bd7d6bd676bd506,
        0xbd3a6bd236bd0d6bcf76bce16bccb6bcb56bc9f6bc896bc736bc5e6bc486bc32,
        0x6bc1d6bc076bbf26bbdd6bbc76bbb26bb9d6bb886bb736bb5e6bb496bb346bb1,
        0xf6bb0a6baf66bae16bacd6bab86baa46ba8f6ba7b6ba676ba536ba3e6ba2a6ba,
        0x166ba026b9ef6b9db6b9c76b9b36b9a06b98c6b9796b9656b9526b93e6b92b6b,
        0x9186b9056b8f26b8de6b8cb6b8b96b8a66b8936b8806b86d6b85b6b8486b8366,
        0xb8236b8116b7fe6b7ec6b7da6b7c86b7b66b7a46b7926b7806b76e6b75c6b74a,
        0x6b7386b7276b7156b7046b6f26b6e16b6cf6b6be6b6ad6b69c6b68a6b6796b66,
        0x86b6576b6466b6366b6256b6146b6036b5f36b5e26b5d26b5c16b5b16b5a06b5,
        0x906b5806b5706b55f6b54f6b53f6b52f6b5206b5106b5006b4f06b4e06b4d16b,
        0x4c16b4b26b4a26b4936b4836b4746b4656b4566b4476b4376b4286b4196b40a6,
        0xb3fc6b3ed6b3de6b3cf6b3c16b3b26b3a46b3956b3876b3786b36a6b35c6b34d,
        0x6b33f6b3316b3236b3156b3076b2f96b2eb6b2de6b2d06b2c26b2b56b2a76b29,
        0x96b28c6b27f6b2716b2646b2576b24a6b23c6b22f6b2226b2156b2086b1fb6b1,
        0xef6b1e26b1d56b1c86b1bc6b1af6b1a36b1966b18a6b17e6b1716b1656b1596b,
        0x14d6b1416b1356b1296b11d6b1116b1056b0f96b0ee6b0e26b0d66b0cb6b0bf6,
        0xb0b46b0a86b09d6b0926b0876b07b6b0706b0656b05a6b04f6b0446b0396b02f,
        0x6b0246b0196b00f6b0046aff96afef6afe46afda6afd06afc56afbb6afb16afa,
        0x76af9d6af936af896af7f6af756af6b6af626af586af4e6af456af3b6af326af,
        0x286af1f6af156af0c6af036aefa6aef16aee86aedf6aed66aecd6aec46aebb6a,
        0xeb26aeaa6aea16ae986ae906ae876ae7f6ae776ae6e6ae666ae5e6ae566ae4e6,
        0xae456ae3d6ae366ae2e6ae266ae1e6ae166ae0f6ae076adff6adf86adf06ade9,
        0x6ade26adda6add36adcc6adc56adbe6adb76adb06ada96ada26ad9b6ad946ad8,
        0xe6ad876ad806ad7a6ad736ad6d6ad666ad606ad5a6ad546ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad246ad1e6ad186ad136ad0d6ad086ad026acfd6acf76a,
        0xcf26aced6ace86ace36acdd6acd86acd36accf6acca6acc56acc06acbc6acb76,
        0xacb26acae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac566ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac346ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bbe87bb867bac87b9b27b84e7b6aa7b4cc7b2c17b0947ae4c7abf17a98b7a72,
        0x17a4b37a24679fdf79d7e79b27798d9796957945b7922e7900c78df578be9789,
        0xe9787f47860a7842a782547808977ec877d1077b61779bb7781e77689774fc77,
        0x377771f97708276f1376daa76c4976aed7699776847766fd765b97647a763407,
        0x620c760dc75fb175e8b75d6975c4c75b3375a1e7590d75800756f6755f1754ef,
        0x753f0752f5751fd751087501774f2974e3d74d5574c6f74b8c74aac749cf748f,
        0x47481c7474674672745a1744d3744067433c74274741ae740ea7402873f6873e,
        0xab73def73d3573c7c73bc673b1173a5e739ad738fe73850737a3736f97365073,
        0x5a8735027345d733ba7331873278731d97313b7309f7300472f6a72ed272e3b7,
        0x2da572d1072c7c72bea72b5972ac972a39729ac7291f72893728087277f726f6,
        0x7266e725e872562724dd72459723d672355722d472253721d472156720d87205,
        0xc71fe071f6571eeb71e7171df971d8171d0a71c9471c1e71baa71b3671ac271a,
        0x50719de7196d718fd7188d7181e717af71742716d571668715fc715917152771,
        0x4bd71454713eb713837131b712b47124e711e8711837111f710bb7105770ff47,
        0x0f9270f3070ece70e6e70e0d70dae70d4e70cef70c9170c3370bd670b7970b1d,
        0x70ac170a6570a0b709b070956708fc708a37084b707f27079a70743706ec7069,
        0x67063f705ea705947053f704eb7049770443703f07039d7034a702f8702a7702,
        0x5570204701b37016370113700c470075700266ffd76ff896ff3b6feee6fea16f,
        0xe546fe086fdbb6fd706fd246fcd96fc8e6fc446fbfa6fbb06fb666fb1d6fad46,
        0xfa8c6fa436f9fb6f9b46f96c6f9256f8de6f8986f8526f80c6f7c66f7816f73b,
        0x6f6f76f6b26f66e6f62a6f5e66f5a36f55f6f51c6f4da6f4976f4556f4136f3d,
        0x26f3906f34f6f30e6f2ce6f28d6f24d6f20d6f1ce6f18e6f14f6f1106f0d16f0,
        0x936f0556f0176efd96ef9b6ef5e6ef216eee46eea76ee6b6ee2f6edf36edb76e,
        0xd7c6ed406ed056ecca6ec8f6ec556ec1b6ebe16eba76eb6d6eb346eafa6eac16,
        0xea886ea506ea176e9df6e9a76e96f6e9376e9006e8c96e8926e85b6e8246e7ed,
        0x6e7b76e7816e74b6e7156e6df6e6aa6e6756e6406e60b6e5d66e5a16e56d6e53,
        0x96e5056e4d16e49d6e46a6e4366e4036e3d06e39d6e36a6e3386e3066e2d36e2,
        0xa16e2706e23e6e20c6e1db6e1aa6e1796e1486e1176e0e66e0b66e0856e0556e,
        0x0256dff56dfc66df966df676df386df096deda6deab6de7c6de4e6de1f6ddf16,
        0xddc36dd956dd676dd3a6dd0c6dcdf6dcb16dc846dc576dc2a6dbfe6dbd16dba5,
        0x6db796db4c6db206daf46dac96da9d6da726da466da1b6d9f06d9c56d99a6d96,
        0xf6d9456d91a6d8f06d8c66d89c6d8726d8486d81e6d7f56d7cb6d7a26d7796d7,
        0x506d7276d6fe6d6d56d6ac6d6846d65c6d6336d60b6d5e36d5bb6d5936d56c6d,
        0x5446d51d6d4f56d4ce6d4a76d4806d4596d4326d40c6d3e56d3bf6d3986d3726,
        0xd34c6d3266d3006d2da6d2b56d28f6d26a6d2446d21f6d1fa6d1d56d1b06d18b,
        0x6d1666d1426d11d6d0f96d0d46d0b06d08c6d0686d0446d0206cffd6cfd96cfb,
        0x66cf926cf6f6cf4c6cf286cf056cee36cec06ce9d6ce7a6ce586ce356ce136cd,
        0xf16cdcf6cdad6cd8b6cd696cd476cd256cd046cce26ccc16cca06cc7e6cc5d6c,
        0xc3c6cc1b6cbfa6cbda6cbb96cb986cb786cb586cb376cb176caf76cad76cab76,
        0xca976ca776ca586ca386ca186c9f96c9da6c9ba6c99b6c97c6c95d6c93e6c91f,
        0x6c9016c8e26c8c36c8a56c8876c8686c84a6c82c6c80e6c7f06c7d26c7b46c79,
        0x66c7796c75b6c73d6c7206c7036c6e56c6c86c6ab6c68e6c6716c6546c6386c6,
        0x1b6c5fe6c5e26c5c56c5a96c58c6c5706c5546c5386c51c6c5006c4e46c4c86c,
        0x4ad6c4916c4756c45a6c43f6c4236c4086c3ed6c3d26c3b76c39c6c3816c3666,
        0xc34b6c3316c3166c2fc6c2e16c2c76c2ad6c2926c2786c25e6c2446c22a6c210,
        0x6c1f76c1dd6c1c36c1aa6c1906c1776c15d6c1446c12b6c1126c0f96c0e06c0c,
        0x76c0ae6c0956c07c6c0636c04b6c0326c01a6c0026bfe96bfd16bfb96bfa16bf,
        0x896bf716bf596bf416bf296bf116befa6bee26becb6beb36be9c6be846be6d6b,
        0xe566be3f6be286be116bdfa6bde36bdcc6bdb66bd9f6bd886bd726bd5b6bd456,
        0xbd2f6bd186bd026bcec6bcd66bcc06bcaa6bc946bc7e6bc686bc536bc3d6bc28,
        0x6bc126bbfd6bbe76bbd26bbbd6bba76bb926bb7d6bb686bb536bb3e6bb2a6bb1,
        0x56bb006baeb6bad76bac26baae6ba996ba856ba716ba5d6ba486ba346ba206ba,
        0x0c6b9f86b9e56b9d16b9bd6b9a96b9966b9826b96f6b95b6b9486b9356b9216b,
        0x90e6b8fb6b8e86b8d56b8c26b8af6b89c6b8896b8776b8646b8516b83f6b82c6,
        0xb81a6b8086b7f56b7e36b7d16b7bf6b7ad6b79b6b7896b7776b7656b7536b741,
        0x6b7306b71e6b70c6b6fb6b6e96b6d86b6c76b6b56b6a46b6936b6826b6716b66,
        0x06b64f6b63e6b62d6b61c6b60c6b5fb6b5ea6b5da6b5c96b5b96b5a96b5986b5,
        0x886b5786b5686b5576b5476b5376b5276b5186b5086b4f86b4e86b4d96b4c96b,
        0x4b96b4aa6b49a6b48b6b47c6b46c6b45d6b44e6b43f6b4306b4216b4126b4036,
        0xb3f46b3e56b3d76b3c86b3b96b3ab6b39c6b38e6b37f6b3716b3636b3556b346,
        0x6b3386b32a6b31c6b30e6b3006b2f26b2e56b2d76b2c96b2bb6b2ae6b2a06b29,
        0x36b2856b2786b26b6b25d6b2506b2436b2366b2296b21c6b20f6b2026b1f56b1,
        0xe86b1db6b1cf6b1c26b1b66b1a96b19d6b1906b1846b1776b16b6b15f6b1536b,
        0x1476b13b6b12f6b1236b1176b10b6b0ff6b0f36b0e86b0dc6b0d16b0c56b0ba6,
        0xb0ae6b0a36b0976b08c6b0816b0766b06b6b0606b0556b04a6b03f6b0346b029,
        0x6b01f6b0146b0096afff6aff46afea6afdf6afd56afcb6afc06afb66afac6afa,
        0x26af986af8e6af846af7a6af706af666af5d6af536af496af406af366af2d6af,
        0x236af1a6af116af086aefe6aef56aeec6aee36aeda6aed16aec86aebf6aeb76a,
        0xeae6aea56ae9d6ae946ae8c6ae836ae7b6ae726ae6a6ae626ae5a6ae526ae4a6,
        0xae416ae3a6ae326ae2a6ae226ae1a6ae126ae0b6ae036adfc6adf46aded6ade5,
        0x6adde6add76adcf6adc86adc16adba6adb36adac6ada56ad9e6ad986ad916ad8,
        0xa6ad846ad7d6ad766ad706ad6a6ad636ad5d6ad576ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad276ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc36acbe6acb96acb56,
        0xacb06acac6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2e6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 207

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
        checkHeight grid (reachTick 139 207) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 207 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 207 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 207 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 207 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 207 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 207 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 207 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 207 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 207 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 207 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 207 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 207 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 207 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P207
