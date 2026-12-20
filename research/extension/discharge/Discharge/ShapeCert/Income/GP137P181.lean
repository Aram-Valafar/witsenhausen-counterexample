import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P181

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000753fe753f6753ea753d8753c2753a77538775362753397530b752d9752a,
        0x27526775227751e47519c7515175102750ae7505874ffe74fa074f4074edc74e,
        0x7574e0b74d9f74d3074cbe74c4a74bd474b5c74ae174a65749e674966748e574,
        0x861747dd74757746d074647745be74533744a87441b7438e7430074272741e37,
        0x4153740c37403373fa273f1173e8073def73d5d73ccc73c3a73ba873b1773a85,
        0x739f473962738d173840737af7371f7368f735ff7356f734e073451733c27333,
        0x4732a6732197318c730ff7307372fe872f5d72ed272e4872dbf72d3672cad72c,
        0x2572b9e72b1772a9172a0b72986729017287d727fa72777726f472673725f172,
        0x571724f172471723f372374722f77227a721fd72181721067208b7201171f977,
        0x1f1e71ea671e2e71db771d4071cca71c5471bdf71b6b71af771a8371a117199e,
        0x7192d718bc7184b717db7176b716fc7168e71620715b371546714d97146e7140,
        0x2713977132d712c37125a711f17118971121710ba7105370fec70f8770f2170e,
        0xbc70e5870df470d9070d2d70ccb70c6870c0770ba570b4570ae470a8470a2570,
        0x9c67096770909708ab7084e707f17079470738706dd7068170626705cc705727,
        0x0518704bf704667040e703b57035e70306702af7025970203701ad7015770102,
        0x700ad70059700056ffb16ff5e6ff0b6feb86fe666fe146fdc26fd716fd206fcd,
        0x06fc7f6fc306fbe06fb916fb426faf36faa56fa576fa096f9bc6f96f6f9226f8,
        0xd56f8896f83e6f7f26f7a76f75c6f7116f6c76f67d6f6336f5ea6f5a06f5576f,
        0x50f6f4c76f47e6f4376f3ef6f3a86f3616f31a6f2d46f28e6f2486f2026f1bd6,
        0xf1786f1336f0ee6f0aa6f0666f0226efde6ef9b6ef586ef156eed26ee906ee4e,
        0x6ee0c6edcb6ed896ed486ed076ecc66ec866ec466ec066ebc66eb866eb476eb0,
        0x86eac96ea8a6ea4c6ea0e6e9d06e9926e9556e9176e8da6e89d6e8606e8246e7,
        0xe86e7ac6e7706e7346e6f96e6bd6e6826e6476e60d6e5d26e5986e55e6e5246e,
        0x4ea6e4b16e4786e43e6e4066e3cd6e3946e35c6e3246e2ec6e2b46e27c6e2456,
        0xe20e6e1d76e1a06e1696e1336e0fc6e0c66e0906e05a6e0256dfef6dfba6df85,
        0x6df506df1b6dee66deb26de7d6de496de156dde16ddae6dd7a6dd476dd146dce,
        0x16dcae6dc7b6dc496dc176dbe46dbb26db806db4f6db1d6daec6daba6da896da,
        0x586da276d9f76d9c66d9966d9666d9356d9066d8d66d8a66d8776d8476d8186d,
        0x7e96d7ba6d78b6d75c6d72e6d7006d6d16d6a36d6756d6476d61a6d5ec6d5bf6,
        0xd5916d5646d5376d50a6d4de6d4b16d4856d4586d42c6d4006d3d46d3a86d37c,
        0x6d3516d3256d2fa6d2cf6d2a46d2796d24e6d2236d1f96d1ce6d1a46d1796d14,
        0xf6d1256d0fc6d0d26d0a86d07f6d0556d02c6d0036cfda6cfb16cf886cf5f6cf,
        0x376cf0e6cee66cebe6ce966ce6e6ce466ce1e6cdf66cdcf6cda76cd806cd596c,
        0xd326cd0b6cce46ccbd6cc966cc706cc496cc236cbfd6cbd76cbb16cb8b6cb656,
        0xcb3f6cb1a6caf46cacf6caa96ca846ca5f6ca3a6ca156c9f06c9cc6c9a76c983,
        0x6c95e6c93a6c9166c8f26c8ce6c8aa6c8866c8626c83f6c81b6c7f86c7d56c7b,
        0x16c78e6c76b6c7486c7256c7036c6e06c6be6c69b6c6796c6566c6346c6126c5,
        0xf06c5ce6c5ad6c58b6c5696c5486c5266c5056c4e46c4c26c4a16c4806c4606c,
        0x43f6c41e6c3fd6c3dd6c3bc6c39c6c37c6c35c6c33b6c31b6c2fb6c2dc6c2bc6,
        0xc29c6c27d6c25d6c23e6c21e6c1ff6c1e06c1c16c1a26c1836c1646c1456c127,
        0x6c1086c0ea6c0cb6c0ad6c08e6c0706c0526c0346c0166bff86bfdb6bfbd6bf9,
        0xf6bf826bf646bf476bf2a6bf0c6beef6bed26beb56be986be7b6be5f6be426be,
        0x256be096bdec6bdd06bdb46bd986bd7b6bd5f6bd436bd286bd0c6bcf06bcd46b,
        0xcb96bc9d6bc826bc666bc4b6bc306bc146bbf96bbde6bbc36bba96bb8e6bb736,
        0xbb586bb3e6bb236bb096baee6bad46baba6baa06ba866ba6c6ba526ba386ba1e,
        0x6ba046b9eb6b9d16b9b86b99e6b9856b96b6b9526b9396b9206b9076b8ee6b8d,
        0x56b8bc6b8a36b88b6b8726b8596b8416b8296b8106b7f86b7e06b7c86b7af6b7,
        0x976b77f6b7686b7506b7386b7206b7096b6f16b6da6b6c26b6ab6b6946b67c6b,
        0x6656b64e6b6376b6206b6096b5f26b5dc6b5c56b5ae6b5986b5816b56b6b5546,
        0xb53e6b5286b5116b4fb6b4e56b4cf6b4b96b4a36b48e6b4786b4626b44c6b437,
        0x6b4216b40c6b3f66b3e16b3cc6b3b76b3a26b38c6b3776b3626b34e6b3396b32,
        0x46b30f6b2fb6b2e66b2d26b2bd6b2a96b2946b2806b26c6b2586b2436b22f6b2,
        0x1b6b2086b1f46b1e06b1cc6b1b86b1a56b1916b17e6b16a6b1576b1436b1306b,
        0x11d6b10a6b0f76b0e46b0d16b0be6b0ab6b0986b0856b0736b0606b04d6b03b6,
        0xb0286b0166b0046aff16afdf6afcd6afbb6afa96af976af856af736af616af4f,
        0x6af3e6af2c6af1a6af096aef76aee66aed56aec36aeb26aea16ae906ae7f6ae6,
        0xd6ae5d6ae4c6ae3b6ae2a6ae196ae086adf86ade76add76adc66adb66ada56ad,
        0x956ad856ad756ad646ad546ad446ad346ad246ad156ad056acf56ace56acd66a,
        0xcc66acb66aca76ac986ac886ac796ac6a6ac5a6ac4b6ac3c6ac2d6ac1e6ac0f6,
        0xac006abf16abe36abd46abc56abb76aba86ab9a6ab8b6ab7d6ab6e6ab606ab52,
        0x6ab446ab366ab276ab196ab0b6aafe6aaf06aae26aad46aac66aab96aaab6aa9,
        0xe6aa906aa836aa756aa686aa5b6aa4e6aa406aa336aa266aa196aa0c6a9ff6a9,
        0xf26a9e66a9d96a9cc6a9c06a9b36a9a76a99a6a98e6a9816a9756a9696a95c6a,
        0x9506a9446a9386a92c6a9206a9146a9096a8fd6a8f16a8e56a8da6a8ce6a8c36,
        0xa8b76a8ac6a8a06a8956a88a6a87f6a8736a8686a85d6a8526a8476a83c6a832,
        0x6a8276a81c6a8116a8076a7fc6a7f26a7e76a7dd6a7d36a7c86a7be6a7b46a7a,
        0xa6a7a06a7956a78b6a7826a7786a76e6a7646a75a6a7516a7476a73d6a7346a7,
        0x2b6a7216a7186a70e6a7056a6fc6a6f36a6ea6a6e16a6d86a6cf6a6c66a6bd6a,
        0x6b46a6ac6a6a36a69a6a6926a6896a6816a6786a6706a6686a6606a6576a64f6,
        0xa6476a63f6a6376a62f6a6276a6206a6186a6106a6096a6016a5f96a5f26a5ea,
        0x6a5e36a5dc6a5d56a5cd6a5c66a5bf6a5b86a5b16a5aa6a5a36a59c6a5956a58,
        0xf6a5886a5816a57b6a5746a56e6a5676a5616a55b6a5556a54e6a5486a5426a5,
        0x3c6a5366a5306a52a6a5256a51f6a5196a5146a50e6a5086a5036a4fe6a4f86a,
        0x4f36a4ee6a4e86a4e36a4de6a4d96a4d46a4cf6a4ca6a4c66a4c16a4bc6a4b76,
        0xa4b36a4ae6a4aa6a4a56a4a16a49d6a4996a4946a4906a48c6a4886a4846a480,
        0x6a47c6a4796a4756a4716a46e6a46a6a4666a4636a4606a45c6a4596a4566a45,
        0x36a4506a44c6a44a6a4476a4446a4416a43e6a43b6a4396a4366a4346a4316a4,
        0x2f6a42c6a42a6a4286a4266a4246a4226a4206a41e6a41c6a41a6a4186a4176a,
        0x4156a4136a4126a4106a40f6a40e6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x753ff753fa753f0753e1753cd753b475397753757534e75322752f2752bd7528,
        0x47524775206751c07517675129750d8750837502b74fcf74f7074f0e74ea874e,
        0x4074dd574d6774cf774c8474c0f74b9874b1e74aa374a25749a674925748a374,
        0x81f7479a747137468b7460274578744ed74461743d474347742b97422a7419b7,
        0x410b7407b73fea73f5a73ec873e3773da673d1473c8373bf173b5f73ace73a3c,
        0x739ab7391973888737f773767736d673646735b67352773498734097337b732e,
        0xd7325f731d273145730b97302d72fa272f1772e8d72e0372d7a72cf172c6972b,
        0xe172b5a72ad472a4e729c872943728bf7283b727b872735726b372632725b172,
        0x531724b172432723b372335722b87223b721bf72143720c87204e71fd471f5b7,
        0x1ee271e6a71df271d7b71d0571c8f71c1a71ba571b3171abd71a4a719d771965,
        0x718f47188371813717a371734716c571657715e97157c7150f714a371438713c,
        0xd71362712f87128e71225711bd71155710ed710867102070fb970f5470eef70e,
        0x8a70e2670dc270d5f70cfc70c9970c3770bd670b7570b1470ab470a54709f570,
        0x99670938708da7087c7081f707c3707667070a706af70654705f97059f705457,
        0x04ec704927043a703e17038a70332702db702847022e701d8701827012d700d8,
        0x700837002f6ffdb6ff876ff346fee26fe8f6fe3d6fdeb6fd9a6fd496fcf86fca,
        0x86fc576fc086fbb86fb696fb1a6facc6fa7e6fa306f9e26f9956f9486f8fc6f8,
        0xaf6f8636f8186f7cc6f7816f7366f6ec6f6a26f6586f60e6f5c56f57c6f5336f,
        0x4eb6f4a26f45a6f4136f3cb6f3846f33e6f2f76f2b16f26b6f2256f1df6f19a6,
        0xf1556f1106f0cc6f0886f0446f0006efbd6ef796ef366eef46eeb16ee6f6ee2d,
        0x6edeb6edaa6ed696ed276ece76eca66ec666ec266ebe66eba66eb676eb276eae,
        0x96eaaa6ea6b6ea2d6e9ef6e9b16e9736e9366e8f96e8bc6e87f6e8426e8066e7,
        0xca6e78e6e7526e7166e6db6e6a06e6656e62a6e5ef6e5b56e57b6e5416e5076e,
        0x4ce6e4946e45b6e4226e3e96e3b16e3786e3406e3086e2d06e2986e2616e2296,
        0xe1f26e1bb6e1846e14e6e1176e0e16e0ab6e0756e03f6e00a6dfd46df9f6df6a,
        0x6df356df006decc6de986de636de2f6ddfb6ddc86dd946dd616dd2d6dcfa6dcc,
        0x76dc956dc626dc306dbfd6dbcb6db996db676db366db046dad36daa26da716da,
        0x406da0f6d9de6d9ae6d97e6d94d6d91d6d8ee6d8be6d88e6d85f6d8306d8006d,
        0x7d16d7a36d7746d7456d7176d6e86d6ba6d68c6d65e6d6316d6036d5d56d5a86,
        0xd57b6d54e6d5216d4f46d4c76d49b6d46e6d4426d4166d3ea6d3be6d3926d366,
        0x6d33b6d3106d2e46d2b96d28e6d2636d2386d20e6d1e36d1b96d18f6d1646d13,
        0xa6d1106d0e76d0bd6d0936d06a6d0416d0176cfee6cfc56cf9c6cf746cf4b6cf,
        0x236cefa6ced26ceaa6ce826ce5a6ce326ce0a6cde36cdbb6cd946cd6c6cd456c,
        0xd1e6ccf76ccd06ccaa6cc836cc5d6cc366cc106cbea6cbc46cb9e6cb786cb526,
        0xcb2c6cb076cae16cabc6ca976ca726ca4d6ca286ca036c9de6c9b96c9956c970,
        0x6c94c6c9286c9046c8e06c8bc6c8986c8746c8516c82d6c80a6c7e66c7c36c7a,
        0x06c77d6c75a6c7376c7146c6f16c6cf6c6ac6c68a6c6686c6456c6236c6016c5,
        0xdf6c5bd6c59c6c57a6c5586c5376c5166c4f46c4d36c4b26c4916c4706c44f6c,
        0x42e6c40e6c3ed6c3cd6c3ac6c38c6c36c6c34b6c32b6c30b6c2ec6c2cc6c2ac6,
        0xc28c6c26d6c24d6c22e6c20f6c1ef6c1d06c1b16c1926c1736c1556c1366c117,
        0x6c0f96c0da6c0bc6c09e6c07f6c0616c0436c0256c0076bfea6bfcc6bfae6bf9,
        0x16bf736bf566bf386bf1b6befe6bee16bec46bea76be8a6be6d6be506be346be,
        0x176bdfb6bdde6bdc26bda66bd8a6bd6d6bd516bd356bd1a6bcfe6bce26bcc66b,
        0xcab6bc8f6bc746bc596bc3d6bc226bc076bbec6bbd16bbb66bb9b6bb806bb666,
        0xbb4b6bb306bb166bafc6bae16bac76baad6ba936ba796ba5f6ba456ba2b6ba11,
        0x6b9f76b9de6b9c46b9ab6b9916b9786b95f6b9466b92c6b9136b8fa6b8e16b8c,
        0x96b8b06b8976b87e6b8666b84d6b8356b81c6b8046b7ec6b7d46b7bb6b7a36b7,
        0x8b6b7746b75c6b7446b72c6b7146b6fd6b6e56b6ce6b6b76b69f6b6886b6716b,
        0x65a6b6436b62c6b6156b5fe6b5e76b5d06b5b96b5a36b58c6b5766b55f6b5496,
        0xb5336b51c6b5066b4f06b4da6b4c46b4ae6b4986b4836b46d6b4576b4426b42c,
        0x6b4176b4016b3ec6b3d76b3c16b3ac6b3976b3826b36d6b3586b3436b32e6b31,
        0xa6b3056b2f06b2dc6b2c76b2b36b29e6b28a6b2766b2626b24e6b2396b2256b2,
        0x116b1fe6b1ea6b1d66b1c26b1af6b19b6b1876b1746b1616b14d6b13a6b1276b,
        0x1136b1006b0ed6b0da6b0c76b0b46b0a16b08f6b07c6b0696b0576b0446b0326,
        0xb01f6b00d6affb6afe86afd66afc46afb26afa06af8e6af7c6af6a6af586af47,
        0x6af356af236af126af006aeef6aedd6aecc6aebb6aea96ae986ae876ae766ae6,
        0x56ae546ae436ae326ae226ae116ae006adef6addf6adce6adbe6adae6ad9d6ad,
        0x8d6ad7d6ad6d6ad5c6ad4c6ad3c6ad2c6ad1c6ad0d6acfd6aced6acdd6acce6a,
        0xcbe6acaf6ac9f6ac906ac816ac716ac626ac536ac446ac356ac266ac176ac086,
        0xabf96abea6abdb6abcd6abbe6abaf6aba16ab926ab846ab766ab676ab596ab4b,
        0x6ab3d6ab2e6ab206ab126ab046aaf76aae96aadb6aacd6aac06aab26aaa46aa9,
        0x76aa896aa7c6aa6f6aa616aa546aa476aa3a6aa2d6aa206aa136aa066a9f96a9,
        0xec6a9df6a9d36a9c66a9b96a9ad6a9a06a9946a9876a97b6a96f6a9636a9566a,
        0x94a6a93e6a9326a9266a91a6a90e6a9036a8f76a8eb6a8df6a8d46a8c86a8bd6,
        0xa8b16a8a66a89b6a88f6a8846a8796a86e6a8636a8586a84d6a8426a8376a82c,
        0x6a8216a8176a80c6a8026a7f76a7ed6a7e26a7d86a7cd6a7c36a7b96a7af6a7a,
        0x56a79a6a7906a7876a77d6a7736a7696a75f6a7566a74c6a7426a7396a72f6a7,
        0x266a71c6a7136a70a6a7016a6f76a6ee6a6e56a6dc6a6d36a6ca6a6c26a6b96a,
        0x6b06a6a76a69f6a6966a68e6a6856a67d6a6746a66c6a6646a65c6a6536a64b6,
        0xa6436a63b6a6336a62b6a6246a61c6a6146a60c6a6056a5fd6a5f66a5ee6a5e7,
        0x6a5df6a5d86a5d16a5ca6a5c36a5bb6a5b46a5ad6a5a76a5a06a5996a5926a58,
        0xb6a5856a57e6a5786a5716a56b6a5646a55e6a5586a5526a54b6a5456a53f6a5,
        0x396a5336a52d6a5286a5226a51c6a5166a5116a50b6a5066a5006a4fb6a4f56a,
        0x4f06a4eb6a4e66a4e16a4dc6a4d76a4d26a4cd6a4c86a4c36a4be6a4ba6a4b56,
        0xa4b16a4ac6a4a86a4a36a49f6a49b6a4966a4926a48e6a48a6a4866a4826a47e,
        0x6a47a6a4776a4736a46f6a46c6a4686a4656a4616a45e6a45b6a4576a4546a45,
        0x16a44e6a44b6a4486a4456a4426a4406a43d6a43a6a4386a4356a4326a4306a4,
        0x2e6a42b6a4296a4276a4256a4236a4216a41f6a41d6a41b6a4196a4176a4166a,
        0x4146a4136a4116a4106a40e6a40d6a40c6a40b6a40a6a4096a4086a4076a4066,
        0xa4056a4046a4036a4036a4026a4026a4016a4016a4016a4006a4006a4006a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 137 181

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
        checkHeight grid (reachTick 137 181) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 137 181 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 137 181 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 137 181 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 137 181 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 137 181 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 137 181 :=
    scanned valid (by decide +kernel)

private theorem range330_0 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 181 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range330_1 : Slice (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 181 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid330 : Done (Earns Charts.extra .double₂ .third false)
        .double₂ .third false 137 181 :=
    (Slice.join 140735
        range330_0
        range330_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 137 181 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 181 139776 140735 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 181 140736 140799 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 137 181 :=
    (Slice.join 140735
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP137P181
