import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P206

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b7d57b7567b6857b56b7b40e7b27d7b0b57aeca7acbf7aa9c7a8677a62,
        0xa7a3e57a19c79f5379d0f79acf79897796667943c7921d7900978dfd78bfb78a,
        0x0378817786337845978288780c177f0477d5077ba477a0277866776d37754877,
        0x3c477248770d376f6476dfc76c9b76b40769ea7689b767527660d764cf763947,
        0x6260761307600575edf75dbd75c9f75b8675a707595f75852757487564275540,
        0x75441753457524d751587506674f7774e8b74da274cbc74bd974af974a1b7493,
        0xf7486674790746bc745eb7451c7444f74384742bc741f5741317406f73fae73e,
        0xf073e3473d7973cc173c0a73b5573aa1739f07394073891737e57373a7369073,
        0x5e8735427349d733f973357732b67321773179730dc7304172fa772f0e72e767,
        0x2de072d4b72cb772c2472b9372b0272a73729e472957728cb72840727b67272d,
        0x726a57261e72598725137248f7240c7238a7230872288722087218a7210c7208,
        0xf7201371f9871f1d71ea471e2b71db371d3c71cc571c4f71bda71b6671af371a,
        0x8071a0e7199c7192c718bc7184d717de7177071703716967162a715bf7155471,
        0x4ea7148071418713af71348712e07127a71214711af7114a710e6710827101f7,
        0x0fbc70f5a70ef870e9770e3770dd770d7770d1870cba70c5c70bff70ba170b45,
        0x70ae970a8d70a32709d77097d70924708ca7087170819707c17076970712706b,
        0xb706657060f705ba7056570510704bc7046870415703c27036f7031d702cb702,
        0x7970228701d77018770137700e770098700496fffa6ffac6ff5e6ff106fec36f,
        0xe766fe2a6fddd6fd916fd466fcfb6fcb06fc656fc1b6fbd16fb876fb3e6faf56,
        0xfaac6fa646fa1c6f9d46f98c6f9456f8fe6f8b76f8716f82b6f7e56f7a06f75b,
        0x6f7166f6d16f68d6f6486f6056f5c16f57e6f53b6f4f86f4b56f4736f4316f3e,
        0xf6f3ae6f36d6f32c6f2eb6f2aa6f26a6f22a6f1eb6f1ab6f16c6f12d6f0ee6f0,
        0xaf6f0716f0336eff56efb76ef7a6ef3d6ef006eec36ee876ee4a6ee0e6edd26e,
        0xd976ed5b6ed206ece56ecaa6ec706ec356ebfb6ebc16eb886eb4e6eb156eadb6,
        0xeaa36ea6a6ea316e9f96e9c16e9896e9516e9196e8e26e8ab6e8746e83d6e806,
        0x6e7d06e79a6e7646e72e6e6f86e6c36e68d6e6586e6236e5ee6e5ba6e5856e55,
        0x16e51d6e4e96e4b56e4816e44e6e41b6e3e86e3b56e3826e34f6e31d6e2eb6e2,
        0xb96e2876e2556e2236e1f26e1c06e18f6e15e6e12e6e0fd6e0cc6e09c6e06c6e,
        0x03c6e00c6dfdc6dfac6df7d6df4e6df1e6deef6dec16de926de636de356de076,
        0xddd86ddaa6dd7d6dd4f6dd216dcf46dcc76dc996dc6c6dc3f6dc136dbe66dbba,
        0x6db8d6db616db356db096dadd6dab26da866da5b6da2f6da046d9d96d9ae6d98,
        0x36d9596d92e6d9046d8da6d8b06d8866d85c6d8326d8086d7df6d7b56d78c6d7,
        0x636d73a6d7116d6e86d6c06d6976d66f6d6466d61e6d5f66d5ce6d5a66d57e6d,
        0x5576d52f6d5086d4e16d4b96d4926d46b6d4456d41e6d3f76d3d16d3aa6d3846,
        0xd35e6d3386d3126d2ec6d2c66d2a16d27b6d2566d2316d20b6d1e66d1c16d19c,
        0x6d1786d1536d12e6d10a6d0e66d0c16d09d6d0796d0556d0316d00e6cfea6cfc,
        0x66cfa36cf806cf5c6cf396cf166cef36ced06ceae6ce8b6ce686ce466ce236ce,
        0x016cddf6cdbd6cd9b6cd796cd576cd356cd146ccf26ccd16ccaf6cc8e6cc6d6c,
        0xc4c6cc2b6cc0a6cbe96cbc96cba86cb876cb676cb476cb266cb066cae66cac66,
        0xcaa66ca866ca676ca476ca286ca086c9e96c9c96c9aa6c98b6c96c6c94d6c92e,
        0x6c90f6c8f16c8d26c8b46c8956c8776c8586c83a6c81c6c7fe6c7e06c7c26c7a,
        0x46c7876c7696c74c6c72e6c7116c6f36c6d66c6b96c69c6c67f6c6626c6456c6,
        0x296c60c6c5ef6c5d36c5b66c59a6c57e6c5626c5456c5296c50d6c4f26c4d66c,
        0x4ba6c49e6c4836c4676c44c6c4306c4156c3fa6c3df6c3c46c3a96c38e6c3736,
        0xc3586c33e6c3236c3086c2ee6c2d36c2b96c29f6c2856c26b6c2516c2376c21d,
        0x6c2036c1e96c1cf6c1b66c19c6c1836c1696c1506c1376c11e6c1056c0ec6c0d,
        0x36c0ba6c0a16c0886c06f6c0576c03e6c0266c00d6bff56bfdd6bfc46bfac6bf,
        0x946bf7c6bf646bf4c6bf356bf1d6bf056beee6bed66bebf6bea76be906be786b,
        0xe616be4a6be336be1c6be056bdee6bdd76bdc16bdaa6bd936bd7d6bd666bd506,
        0xbd396bd236bd0d6bcf76bce16bccb6bcb56bc9f6bc896bc736bc5d6bc486bc32,
        0x6bc1c6bc076bbf26bbdc6bbc76bbb26bb9d6bb876bb726bb5d6bb496bb346bb1,
        0xf6bb0a6baf56bae16bacc6bab86baa36ba8f6ba7b6ba666ba526ba3e6ba2a6ba,
        0x166ba026b9ee6b9da6b9c76b9b36b99f6b98c6b9786b9656b9516b93e6b92b6b,
        0x9186b9046b8f16b8de6b8cb6b8b86b8a56b8936b8806b86d6b85b6b8486b8356,
        0xb8236b8116b7fe6b7ec6b7da6b7c86b7b56b7a36b7916b77f6b76e6b75c6b74a,
        0x6b7386b7276b7156b7036b6f26b6e16b6cf6b6be6b6ad6b69b6b68a6b6796b66,
        0x86b6576b6466b6356b6256b6146b6036b5f36b5e26b5d16b5c16b5b16b5a06b5,
        0x906b5806b56f6b55f6b54f6b53f6b52f6b51f6b50f6b5006b4f06b4e06b4d16b,
        0x4c16b4b26b4a26b4936b4836b4746b4656b4566b4466b4376b4286b4196b40a6,
        0xb3fb6b3ed6b3de6b3cf6b3c16b3b26b3a36b3956b3866b3786b36a6b35c6b34d,
        0x6b33f6b3316b3236b3156b3076b2f96b2eb6b2dd6b2d06b2c26b2b46b2a76b29,
        0x96b28c6b27e6b2716b2646b2576b2496b23c6b22f6b2226b2156b2086b1fb6b1,
        0xef6b1e26b1d56b1c86b1bc6b1af6b1a36b1966b18a6b17e6b1716b1656b1596b,
        0x14d6b1416b1356b1296b11d6b1116b1056b0f96b0ee6b0e26b0d66b0cb6b0bf6,
        0xb0b46b0a86b09d6b0926b0876b07b6b0706b0656b05a6b04f6b0446b0396b02f,
        0x6b0246b0196b00e6b0046aff96afef6afe46afda6afd06afc56afbb6afb16afa,
        0x76af9d6af936af896af7f6af756af6b6af626af586af4e6af456af3b6af326af,
        0x286af1f6af156af0c6af036aefa6aef16aee86aedf6aed66aecd6aec46aebb6a,
        0xeb26aeaa6aea16ae986ae906ae876ae7f6ae776ae6e6ae666ae5e6ae566ae4d6,
        0xae456ae3d6ae356ae2e6ae266ae1e6ae166ae0f6ae076adff6adf86adf06ade9,
        0x6ade26adda6add36adcc6adc56adbe6adb76adb06ada96ada26ad9b6ad946ad8,
        0xd6ad876ad806ad7a6ad736ad6d6ad666ad606ad5a6ad546ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad296ad246ad1e6ad186ad136ad0d6ad086ad026acfd6acf76a,
        0xcf26aced6ace86ace36acdd6acd86acd36accf6acca6acc56acc06acbb6acb76,
        0xacb26acae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac566ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac346ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b7ea7b7957b6ed7b5f77b4ba7b3437b1967afbc7adc17aba97a97d7a7437a50,
        0x27a2bb7a07279e2c79bea799ae7977a7954d793287910f78eff78cf878afb789,
        0x0978721785437836e781a277fe077e2777c7777ad0779317779a7760b7748477,
        0x3047718b7701976eae76d4a76bec76a9376941767f5766ae7656c76430762f97,
        0x61c77609a75f7175e4d75d2d75c1175afa759e7758d7757cc756c4755c0754bf,
        0x753c2752c8751d1750de74fee74f0074e1674d2f74c4a74b6874a89749ac748d,
        0x2747fb747267465374583744b5743e97431f7425874193740cf7400e73f4f73e,
        0x9173dd673d1c73c6573baf73afa73a4873997738e87383b7378f736e47363c73,
        0x594734ef7344a733a87330673266731c77312a7308e72ff372f5a72ec272e2b7,
        0x2d9572d0072c6d72bdb72b4a72aba72a2b7299e7291172885727fb72771726e9,
        0x72661725db72555724d17244d723cb72349722c872248721c97214b720cd7205,
        0x171fd571f5a71ee071e6771def71d7771d0071c8a71c1571ba071b2c71ab971a,
        0x47719d571964718f47188471815717a771739716cc71660715f4715897151f71,
        0x4b57144c713e37137b71314712ad71247711e17117c71118710b47105070fed7,
        0x0f8b70f2970ec870e6770e0770da770d4870ce970c8b70c2d70bd070b7370b17,
        0x70abb70a6070a05709aa70950708f77089e70845707ed707957073e706e77069,
        0x07063a705e47058f7053a704e6704927043e703eb7039870346702f4702a2702,
        0x50701ff701af7015f7010f700bf70070700216ffd36ff856ff376feea6fe9d6f,
        0xe506fe036fdb76fd6c6fd206fcd56fc8a6fc406fbf66fbac6fb636fb196fad06,
        0xfa886fa406f9f86f9b06f9696f9226f8db6f8946f84e6f8086f7c26f77d6f738,
        0x6f6f36f6af6f66a6f6276f5e36f59f6f55c6f5196f4d76f4946f4526f4106f3c,
        0xf6f38d6f34c6f30b6f2cb6f28a6f24a6f20a6f1cb6f18b6f14c6f10d6f0cf6f0,
        0x906f0526f0146efd66ef996ef5b6ef1e6eee16eea56ee686ee2c6edf06edb56e,
        0xd796ed3e6ed036ecc86ec8d6ec536ec186ebde6eba46eb6b6eb316eaf86eabf6,
        0xea866ea4d6ea156e9dd6e9a56e96d6e9356e8fe6e8c66e88f6e8586e8226e7eb,
        0x6e7b56e77f6e7496e7136e6dd6e6a86e6736e63e6e6096e5d46e59f6e56b6e53,
        0x76e5036e4cf6e49b6e4686e4346e4016e3ce6e39b6e3696e3366e3046e2d26e2,
        0xa06e26e6e23c6e20a6e1d96e1a86e1776e1466e1156e0e56e0b46e0846e0546e,
        0x0246dff46dfc46df956df656df366df076ded86dea96de7b6de4c6de1e6ddef6,
        0xddc16dd936dd666dd386dd0b6dcdd6dcb06dc836dc566dc296dbfc6dbd06dba3,
        0x6db776db4b6db1f6daf36dac76da9c6da706da456da1a6d9ef6d9c46d9996d96,
        0xe6d9446d9196d8ef6d8c56d89b6d8716d8476d81d6d7f36d7ca6d7a16d7776d7,
        0x4e6d7256d6fd6d6d46d6ab6d6836d65a6d6326d60a6d5e26d5ba6d5926d56b6d,
        0x5436d51c6d4f46d4cd6d4a66d47f6d4586d4316d40b6d3e46d3be6d3976d3716,
        0xd34b6d3256d2ff6d2d96d2b46d28e6d2696d2436d21e6d1f96d1d46d1af6d18a,
        0x6d1656d1416d11c6d0f86d0d36d0af6d08b6d0676d0436d01f6cffc6cfd86cfb,
        0x56cf916cf6e6cf4b6cf286cf056cee26cebf6ce9c6ce7a6ce576ce356ce126cd,
        0xf06cdce6cdac6cd8a6cd686cd466cd256cd036cce26ccc06cc9f6cc7e6cc5c6c,
        0xc3b6cc1b6cbfa6cbd96cbb86cb986cb776cb576cb376cb166caf66cad66cab66,
        0xca966ca776ca576ca376ca186c9f86c9d96c9ba6c99b6c97c6c95d6c93e6c91f,
        0x6c9006c8e16c8c36c8a46c8866c8686c8496c82b6c80d6c7ef6c7d16c7b36c79,
        0x66c7786c75a6c73d6c71f6c7026c6e56c6c86c6ab6c68e6c6716c6546c6376c6,
        0x1a6c5fe6c5e16c5c56c5a86c58c6c5706c5536c5376c51b6c4ff6c4e46c4c86c,
        0x4ac6c4916c4756c4596c43e6c4236c4086c3ec6c3d16c3b66c39b6c3806c3666,
        0xc34b6c3306c3166c2fb6c2e16c2c66c2ac6c2926c2786c25e6c2446c22a6c210,
        0x6c1f66c1dc6c1c36c1a96c1906c1766c15d6c1446c12a6c1116c0f86c0df6c0c,
        0x66c0ad6c0946c07c6c0636c04a6c0326c01a6c0016bfe96bfd16bfb86bfa06bf,
        0x886bf706bf586bf406bf296bf116bef96bee26beca6beb36be9b6be846be6d6b,
        0xe566be3f6be286be116bdfa6bde36bdcc6bdb56bd9f6bd886bd716bd5b6bd456,
        0xbd2e6bd186bd026bcec6bcd66bcc06bcaa6bc946bc7e6bc686bc526bc3d6bc27,
        0x6bc126bbfc6bbe76bbd26bbbc6bba76bb926bb7d6bb686bb536bb3e6bb296bb1,
        0x46bb006baeb6bad76bac26baae6ba996ba856ba716ba5c6ba486ba346ba206ba,
        0x0c6b9f86b9e46b9d16b9bd6b9a96b9966b9826b96f6b95b6b9486b9346b9216b,
        0x90e6b8fb6b8e86b8d56b8c26b8af6b89c6b8896b8776b8646b8516b83f6b82c6,
        0xb81a6b8076b7f56b7e36b7d16b7be6b7ac6b79a6b7886b7766b7656b7536b741,
        0x6b72f6b71e6b70c6b6fb6b6e96b6d86b6c76b6b56b6a46b6936b6826b6716b66,
        0x06b64f6b63e6b62d6b61c6b60b6b5fb6b5ea6b5da6b5c96b5b96b5a86b5986b5,
        0x886b5786b5676b5576b5476b5376b5276b5176b5086b4f86b4e86b4d86b4c96b,
        0x4b96b4aa6b49a6b48b6b47c6b46c6b45d6b44e6b43f6b4306b4216b4126b4036,
        0xb3f46b3e56b3d76b3c86b3b96b3ab6b39c6b38e6b37f6b3716b3636b3546b346,
        0x6b3386b32a6b31c6b30e6b3006b2f26b2e46b2d76b2c96b2bb6b2ae6b2a06b29,
        0x36b2856b2786b26a6b25d6b2506b2436b2366b2296b21c6b20f6b2026b1f56b1,
        0xe86b1db6b1cf6b1c26b1b56b1a96b19c6b1906b1846b1776b16b6b15f6b1536b,
        0x1476b13b6b12f6b1236b1176b10b6b0ff6b0f36b0e86b0dc6b0d06b0c56b0ba6,
        0xb0ae6b0a36b0976b08c6b0816b0766b06b6b0606b0556b04a6b03f6b0346b029,
        0x6b01e6b0146b0096afff6aff46afea6afdf6afd56afcb6afc06afb66afac6afa,
        0x26af986af8e6af846af7a6af706af666af5d6af536af496af406af366af2d6af,
        0x236af1a6af116af086aefe6aef56aeec6aee36aeda6aed16aec86aebf6aeb76a,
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

private def grid := tile 139 206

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
        checkHeight grid (reachTick 139 206) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 206 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 206 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 206 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 206 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 206 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 206 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 206 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 206 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 206 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 206 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 206 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 206 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 206 :=
    (Slice.join 142783
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P206
