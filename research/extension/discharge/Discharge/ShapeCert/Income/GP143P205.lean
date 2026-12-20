import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P205

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007b3e67b3997b31a7b26b7b1907b0907af677ae217acbe7ab437a9b47a81,
        0x77a66b7a4b67a2f87a13779f7279dad79be879a2379862796a5794ec79335791,
        0x8578fdb78e3578c9678afc78968787db78654784d278358781e27807277f0977,
        0xda577c4777aee7799b7784d77705775c1774827734877213770e276fb776e8f7,
        0x6d6b76c4c76b3176a1a76907767f7766ec765e4764df763de762e1761e6760ef,
        0x75ffb75f0a75e1c75d3175c4975b6375a81759a1758c3757e9757107563b7556,
        0x775496753c7752fb7523075168750a274fde74f1c74e5c74d9e74ce274c2874b,
        0x7074ab974a0474951748a0747f07474274696745eb745427449a743f47434f74,
        0x2ac7420a7416a740cb7402d73f9173ef673e5c73dc473d2c73c9673c0273b6e7,
        0x3adc73a4b739bb7392c7389e7381173785736fb73671735e973561734db73455,
        0x733d17334d732ca73249731c873148730c97304b72fcd72f5172ed572e5b72de,
        0x172d6872cef72c7872c0172b8b72b1672aa272a2e729bb72949728d772867727,
        0xf77278772718726aa7263d725d072564724f97248e72424723bb72352722e972,
        0x2827221b721b47214e720e9720847202071fbc71f5971ef771e9571e3471dd37,
        0x1d7271d1271cb371c5471bf671b9871b3b71ade71a8271a26719ca7196f71915,
        0x718bb7186171808717b07175771700716a871652715fb715a57154f714fa714a,
        0x571451713fd713aa7135671304712b17125f7120e711bc7116c7111b710cb710,
        0x7b7102c70fdd70f8e70f4070ef270ea570e5770e0a70dbe70d7270d2670cda70,
        0xc8f70c4470bfa70baf70b6670b1c70ad370a8a70a41709f9709b170969709227,
        0x08db708947084d70807707c17077b70736706f1706ac7066870623705df7059c,
        0x7055870515704d2704907044d7040b703c9703887034770306702c5702847024,
        0x470204701c4701857014570106700c7700897004a7000c6ffce6ff916ff536ff,
        0x166fed96fe9d6fe606fe246fde86fdac6fd706fd356fcfa6fcbf6fc846fc496f,
        0xc0f6fbd56fb9b6fb616fb286faef6fab66fa7d6fa446fa0c6f9d36f99b6f9636,
        0xf92c6f8f46f8bd6f8866f84f6f8186f7e26f7ab6f7756f73f6f7096f6d46f69e,
        0x6f6696f6346f5ff6f5cb6f5966f5626f52e6f4fa6f4c66f4926f45f6f42b6f3f,
        0x86f3c56f3936f3606f32e6f2fb6f2c96f2976f2656f2346f2026f1d16f1a06f1,
        0x6f6f13e6f10d6f0dd6f0ad6f07c6f04c6f01c6efed6efbd6ef8e6ef5e6ef2f6e,
        0xf006eed16eea36ee746ee466ee186ede96edbb6ed8e6ed606ed326ed056ecd86,
        0xecab6ec7e6ec516ec246ebf86ebcb6eb9f6eb736eb476eb1b6eaef6eac46ea98,
        0x6ea6d6ea426ea176e9ec6e9c16e9966e96c6e9416e9176e8ed6e8c36e8996e86,
        0xf6e8456e81c6e7f26e7c96e7a06e7776e74e6e7256e6fc6e6d46e6ab6e6836e6,
        0x5b6e6336e60b6e5e36e5bb6e5936e56c6e5446e51d6e4f66e4cf6e4a86e4816e,
        0x45a6e4346e40d6e3e76e3c16e39b6e3756e34f6e3296e3036e2dd6e2b86e2936,
        0xe26d6e2486e2236e1fe6e1d96e1b46e1906e16b6e1476e1226e0fe6e0da6e0b6,
        0x6e0926e06e6e04b6e0276e0036dfe06dfbd6df996df766df536df306df0d6dee,
        0xb6dec86dea66de836de616de3f6de1c6ddfa6ddd86ddb66dd956dd736dd516dd,
        0x306dd0f6dced6dccc6dcab6dc8a6dc696dc486dc276dc076dbe66dbc66dba56d,
        0xb856db656db456db256db056dae56dac56daa56da866da666da476da276da086,
        0xd9e96d9ca6d9ab6d98c6d96d6d94f6d9306d9116d8f36d8d46d8b66d8986d87a,
        0x6d85c6d83e6d8206d8026d7e46d7c76d7a96d78c6d76e6d7516d7346d7166d6f,
        0x96d6dc6d6bf6d6a26d6866d6696d64c6d6306d6136d5f76d5db6d5be6d5a26d5,
        0x866d56a6d54e6d5336d5176d4fb6d4df6d4c46d4a86d48d6d4726d4576d43b6d,
        0x4206d4056d3ea6d3cf6d3b56d39a6d37f6d3656d34a6d3306d3166d2fb6d2e16,
        0xd2c76d2ad6d2936d2796d25f6d2456d22c6d2126d1f86d1df6d1c66d1ac6d193,
        0x6d17a6d1616d1476d12e6d1166d0fd6d0e46d0cb6d0b36d09a6d0816d0696d05,
        0x16d0386d0206d0086cff06cfd86cfc06cfa86cf906cf786cf616cf496cf316cf,
        0x1a6cf026ceeb6ced46cebc6cea56ce8e6ce776ce606ce496ce326ce1c6ce056c,
        0xdee6cdd86cdc16cdab6cd946cd7e6cd686cd516cd3b6cd256cd0f6ccf96cce36,
        0xcccd6ccb86cca26cc8c6cc776cc616cc4c6cc366cc216cc0c6cbf76cbe16cbcc,
        0x6cbb76cba26cb8d6cb796cb646cb4f6cb3a6cb266cb116cafd6cae86cad46cac,
        0x06caac6ca976ca836ca6f6ca5b6ca476ca336ca206ca0c6c9f86c9e56c9d16c9,
        0xbd6c9aa6c9976c9836c9706c95d6c94a6c9366c9236c9106c8fe6c8eb6c8d86c,
        0x8c56c8b26c8a06c88d6c87b6c8686c8566c8436c8316c81f6c80d6c7fb6c7e86,
        0xc7d66c7c46c7b36c7a16c78f6c77d6c76c6c75a6c7486c7376c7256c7146c703,
        0x6c6f16c6e06c6cf6c6be6c6ad6c69c6c68b6c67a6c6696c6586c6486c6376c62,
        0x66c6166c6056c5f56c5e46c5d46c5c46c5b46c5a36c5936c5836c5736c5636c5,
        0x536c5446c5346c5246c5146c5056c4f56c4e66c4d66c4c76c4b76c4a86c4996c,
        0x48a6c47a6c46b6c45c6c44d6c43e6c4306c4216c4126c4036c3f56c3e66c3d76,
        0xc3c96c3ba6c3ac6c39e6c38f6c3816c3736c3656c3576c3496c33b6c32d6c31f,
        0x6c3116c3036c2f66c2e86c2da6c2cd6c2bf6c2b26c2a56c2976c28a6c27d6c26,
        0xf6c2626c2556c2486c23b6c22e6c2216c2156c2086c1fb6c1ee6c1e26c1d56c1,
        0xc96c1bc6c1b06c1a46c1976c18b6c17f6c1736c1676c15b6c14f6c1436c1376c,
        0x12b6c11f6c1136c1086c0fc6c0f16c0e56c0da6c0ce6c0c36c0b76c0ac6c0a16,
        0xc0966c08b6c0806c0756c06a6c05f6c0546c0496c03e6c0346c0296c01e6c014,
        0x6c0096bfff6bff56bfea6bfe06bfd66bfcc6bfc16bfb76bfad6bfa36bf996bf9,
        0x06bf866bf7c6bf726bf696bf5f6bf556bf4c6bf436bf396bf306bf266bf1d6bf,
        0x146bf0b6bf026bef96bef06bee76bede6bed56becc6bec46bebb6beb26beaa6b,
        0xea16be996be906be886be7f6be776be6f6be676be5f6be576be4f6be476be3f6,
        0xbe376be2f6be276be206be186be106be096be016bdfa6bdf36bdeb6bde46bddd,
        0x6bdd66bdce6bdc76bdc06bdb96bdb26bdac6bda56bd9e6bd976bd916bd8a6bd8,
        0x46bd7d6bd776bd706bd6a6bd646bd5d6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2d6bd286bd226bd1c6bd176bd116bd0c6bd066bd016bcfc6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc56bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9d6bc986bc946bc906bc8c6bc886bc846bc806bc7d,
        0x6bc796bc756bc726bc6e6bc6a6bc676bc646bc606bc5d6bc5a6bc576bc536bc5,
        0x06bc4d6bc4a6bc476bc456bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7b3f37b3bf7b3597b2c27b1fd7b10f7affa7aec27ad6e7abff7aa797a8e37a73,
        0xe7a58e7a3d47a2147a05179e8d79cc879b037994079781795c67940e7925b790,
        0xad78f0578d6378bc678a2f7889f7871578591784137829b7812877fbc77e5577,
        0xcf477b9977a43778f2777a77766177520773e4772ac771797704b76f2176dfc7,
        0x6cda76bbe76aa57698f7687e7677176667765607645e7635f762637616a76074,
        0x75f8275e9275da675cbc75bd575af175a1075931758557577c756a5755d0754f,
        0xe7542e7536075295751cc751057504074f7d74ebc74dfd74d4074c8574bcb74b,
        0x1474a5e749aa748f87484874799746ec7464074596744ee74447743a1742fd74,
        0x25b741ba7411a7407c73fdf73f4373ea973e1073d7873ce173c4c73bb873b257,
        0x3a9373a0273973738e473857737cb73740736b67362d735a57351e7349873413,
        0x7338f7330b73289732087318773108730897300c72f8f72f1372e9872e1e72da,
        0x472d2b72cb372c3c72bc672b5072adc72a68729f472982729107289f7282e727,
        0xbf72750726e172674726077259a7252e724c372459723ef723867231d722b572,
        0x24e721e7721817211c720b77205271fee71f8b71f2871ec671e6471e0371da27,
        0x1d4271ce371c8471c2571bc771b6971b0c71ab071a54719f87199d71942718e8,
        0x7188e71835717dc717837172b716d47167d71626715d07157a71525714d07147,
        0xb71427713d3713807132d712da7128871236711e57119471143710f3710a3710,
        0x547100470fb670f6770f1970ecb70e7e70e3170de470d9870d4c70d0070cb570,
        0xc6a70c1f70bd570b8a70b4170af770aae70a6570a1d709d57098d70945708fe7,
        0x08b7708707082a707e47079e7075970713706ce7068a7064570601705be7057a,
        0x70537704f4704b17046e7042c703ea703a97036770326702e5702a4702647022,
        0x4701e4701a47016570126700e7700a87006a7002b6ffed6ffb06ff726ff356fe,
        0xf86febb6fe7e6fe426fe066fdca6fd8e6fd536fd176fcdc6fca16fc676fc2c6f,
        0xbf26fbb86fb7e6fb456fb0b6fad26fa996fa606fa286f9ef6f9b76f97f6f9476,
        0xf9106f8d96f8a16f86a6f8346f7fd6f7c66f7906f75a6f7246f6ef6f6b96f684,
        0x6f64f6f61a6f5e56f5b06f57c6f5486f5146f4e06f4ac6f4786f4456f4126f3d,
        0xf6f3ac6f3796f3476f3146f2e26f2b06f27e6f24d6f21b6f1ea6f1b86f1876f1,
        0x566f1266f0f56f0c56f0946f0646f0346f0056efd56efa56ef766ef476ef186e,
        0xee96eeba6ee8b6ee5d6ee2f6ee006edd26eda56ed776ed496ed1c6ecee6ecc16,
        0xec946ec676ec3b6ec0e6ebe16ebb56eb896eb5d6eb316eb056ead96eaae6ea82,
        0x6ea576ea2c6ea016e9d66e9ab6e9816e9566e92c6e9026e8d86e8ae6e8846e85,
        0xa6e8306e8076e7de6e7b46e78b6e7626e7396e7116e6e86e6bf6e6976e66f6e6,
        0x476e61f6e5f76e5cf6e5a76e5806e5586e5316e50a6e4e26e4bb6e4956e46e6e,
        0x4476e4216e3fa6e3d46e3ae6e3886e3626e33c6e3166e2f06e2cb6e2a56e2806,
        0xe25b6e2366e2116e1ec6e1c76e1a26e17d6e1596e1356e1106e0ec6e0c86e0a4,
        0x6e0806e05c6e0396e0156dff26dfce6dfab6df886df656df426df1f6defc6ded,
        0x96deb76de946de726de506de2d6de0b6dde96ddc76dda66dd846dd626dd416dd,
        0x1f6dcfe6dcdd6dcbb6dc9a6dc796dc596dc386dc176dbf66dbd66dbb56db956d,
        0xb756db556db356db156daf56dad56dab56da966da766da576da376da186d9f96,
        0xd9da6d9ba6d99c6d97d6d95e6d93f6d9216d9026d8e46d8c56d8a76d8896d86b,
        0x6d84d6d82f6d8116d7f36d7d56d7b86d79a6d77d6d75f6d7426d7256d7086d6e,
        0xb6d6ce6d6b16d6946d6776d65b6d63e6d6226d6056d5e96d5cd6d5b06d5946d5,
        0x786d55c6d5406d5256d5096d4ed6d4d26d4b66d49b6d47f6d4646d4496d42e6d,
        0x4136d3f86d3dd6d3c26d3a76d38d6d3726d3586d33d6d3236d3086d2ee6d2d46,
        0xd2ba6d2a06d2866d26c6d2526d2386d21f6d2056d1ec6d1d26d1b96d1a06d186,
        0x6d16d6d1546d13b6d1226d1096d0f06d0d86d0bf6d0a66d08e6d0756d05d6d04,
        0x46d02c6d0146cffc6cfe46cfcc6cfb46cf9c6cf846cf6c6cf556cf3d6cf266cf,
        0x0e6cef76cedf6cec86ceb16ce9a6ce836ce6c6ce556ce3e6ce276ce106cdfa6c,
        0xde36cdcc6cdb66cd9f6cd896cd736cd5c6cd466cd306cd1a6cd046ccee6ccd86,
        0xccc36ccad6cc976cc826cc6c6cc566cc416cc2c6cc166cc016cbec6cbd76cbc2,
        0x6cbad6cb986cb836cb6e6cb596cb456cb306cb1c6cb076caf36cade6caca6cab,
        0x66caa16ca8d6ca796ca656ca516ca3d6ca2a6ca166ca026c9ee6c9db6c9c76c9,
        0xb46c9a06c98d6c97a6c9666c9536c9406c92d6c91a6c9076c8f46c8e16c8ce6c,
        0x8bc6c8a96c8966c8846c8716c85f6c84d6c83a6c8286c8166c8046c7f16c7df6,
        0xc7cd6c7bc6c7aa6c7986c7866c7746c7636c7516c7406c72e6c71d6c70b6c6fa,
        0x6c6e96c6d86c6c66c6b56c6a46c6936c6826c6726c6616c6506c63f6c62f6c61,
        0xe6c60e6c5fd6c5ed6c5dc6c5cc6c5bc6c5ac6c59b6c58b6c57b6c56b6c55b6c5,
        0x4b6c53c6c52c6c51c6c50c6c4fd6c4ed6c4de6c4ce6c4bf6c4b06c4a06c4916c,
        0x4826c4736c4646c4556c4466c4376c4286c4196c40b6c3fc6c3ed6c3df6c3d06,
        0xc3c26c3b36c3a56c3976c3886c37a6c36c6c35e6c3506c3426c3346c3266c318,
        0x6c30a6c2fd6c2ef6c2e16c2d46c2c66c2b96c2ab6c29e6c2916c2836c2766c26,
        0x96c25c6c24f6c2426c2356c2286c21b6c20e6c2016c1f56c1e86c1dc6c1cf6c1,
        0xc36c1b66c1aa6c19d6c1916c1856c1796c16d6c1616c1556c1496c13d6c1316c,
        0x1256c1196c10e6c1026c0f66c0eb6c0df6c0d46c0c86c0bd6c0b26c0a76c09b6,
        0xc0906c0856c07a6c06f6c0646c0596c04f6c0446c0396c02e6c0246c0196c00f,
        0x6c0046bffa6bfef6bfe56bfdb6bfd16bfc76bfbc6bfb26bfa86bf9e6bf956bf8,
        0xb6bf816bf776bf6d6bf646bf5a6bf516bf476bf3e6bf346bf2b6bf226bf196bf,
        0x0f6bf066befd6bef46beeb6bee26bed96bed16bec86bebf6beb76beae6bea56b,
        0xe9d6be946be8c6be846be7b6be736be6b6be636be5b6be536be4b6be436be3b6,
        0xbe336be2b6be246be1c6be146be0d6be056bdfe6bdf66bdef6bde86bde06bdd9,
        0x6bdd26bdcb6bdc46bdbd6bdb66bdaf6bda86bda16bd9b6bd946bd8d6bd876bd8,
        0x06bd7a6bd736bd6d6bd676bd616bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2b6bd256bd1f6bd1a6bd146bd0f6bd096bd046bcfe6bcf96bcf46bcef6b,
        0xce96bce46bcdf6bcda6bcd56bcd16bccc6bcc76bcc26bcbe6bcb96bcb56bcb06,
        0xbcac6bca76bca36bc9f6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7f6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5f6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0c6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 205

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
        checkHeight grid (reachTick 143 205) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 205 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 205 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 205 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 205 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 205 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 205 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 205 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 205 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 205 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 205 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 205 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 205 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 205 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P205
