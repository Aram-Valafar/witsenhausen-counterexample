import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ffd84ff584fe884fd584fbe84fa184f7f84f5884f2d84efc84ec784e8,
        0xd84e4f84e0d84dc684d7c84d2e84cdc84c8784c2e84bd284b7384b1184aac84a,
        0x44849db8496e84900848908481d847a984734846bd84644845ca8454f844d384,
        0x456843d88435a842da8425a841da84159840d88405683fd583f5383ed183e4f8,
        0x3dcd83d4b83cc983c4783bc683b4483ac383a43839c283942838c283843837c4,
        0x83746836c88364a835cd83551834d58345a833df83365832eb83272831fa8318,
        0x28310b830948301e82fa982f3482ec082e4d82dda82d6882cf682c8582c1582b,
        0xa582b3782ac882a5b829ee8298182916828aa82840827d68276d827048269c82,
        0x635825ce82568825038249e82439823d68237382310822ae8224d821ec8218c8,
        0x212c820cd8206f8201181fb381f5681efa81e9e81e4381de881d8e81d3581cdb,
        0x81c8381c2b81bd381b7c81b2581acf81a7a81a25819d08197c81928818d58188,
        0x281830817de8178c8173b816eb8169b8164b815fc815ad8155f81511814c4814,
        0x768142a813dd8139281346812fb812b0812668121c811d38118a81141810f981,
        0x0b1810698102280fdb80f9480f4e80f0880ec380e7e80e3980df580db080d6d8,
        0x0d2980ce680ca380c6180c1f80bdd80b9c80b5a80b1a80ad980a9980a5980a19,
        0x809da8099b8095c8091e808e0808a28086480827807ea807ad8077180735806f,
        0x9806bd80682806478060c805d1805978055d80523804ea804b1804788043f804,
        0x06803ce803968035e80327802ef802b8802828024b80215801df801a98017380,
        0x13e80108800d38009f8006a80036800027ffce7ff9a7ff677ff337ff007fecd7,
        0xfe9b7fe687fe367fe047fdd27fda17fd6f7fd3e7fd0d7fcdc7fcab7fc7b7fc4b,
        0x7fc1b7fbeb7fbbb7fb8c7fb5c7fb2d7fafe7facf7faa17fa727fa447fa167f9e,
        0x87f9bb7f98d7f9607f9327f9057f8d97f8ac7f87f7f8537f8277f7fb7f7cf7f7,
        0xa37f7787f74c7f7217f6f67f6cb7f6a07f6767f64b7f6217f5f77f5cd7f5a37f,
        0x5797f5507f5277f4fd7f4d47f4ab7f4827f45a7f4317f4097f3e17f3b97f3917,
        0xf3697f3417f31a7f2f27f2cb7f2a47f27d7f2567f22f7f2097f1e27f1bc7f196,
        0x7f1707f14a7f1247f0fe7f0d97f0b47f08e7f0697f0447f01f7effa7efd67efb,
        0x17ef8d7ef687ef447ef207eefc7eed87eeb57ee917ee6e7ee4a7ee277ee047ed,
        0xe17edbe7ed9b7ed797ed567ed347ed117ecef7eccd7ecab7ec897ec677ec457e,
        0xc247ec027ebe17ebc07eb9f7eb7e7eb5d7eb3c7eb1b7eafa7eada7eab97ea997,
        0xea797ea597ea397ea197e9f97e9d97e9ba7e99a7e97b7e95b7e93c7e91d7e8fe,
        0x7e8df7e8c07e8a17e8837e8647e8467e8277e8097e7eb7e7cd7e7af7e7917e77,
        0x37e7557e7387e71a7e6fd7e6df7e6c27e6a57e6877e66a7e64d7e6317e6147e5,
        0xf77e5db7e5be7e5a27e5857e5697e54d7e5317e5157e4f97e4dd7e4c17e4a57e,
        0x48a7e46e7e4537e4377e41c7e4017e3e67e3cb7e3b07e3957e37a7e35f7e3457,
        0xe32a7e3107e2f57e2db7e2c17e2a67e28c7e2727e2587e23e7e2257e20b7e1f1,
        0x7e1d87e1be7e1a57e18b7e1727e1597e1407e1277e10e7e0f57e0dc7e0c37e0a,
        0xa7e0927e0797e0607e0487e0307e0177dfff7dfe77dfcf7dfb77df9f7df877df,
        0x6f7df577df407df287df107def97dee27deca7deb37de9c7de847de6d7de567d,
        0xe3f7de287de127ddfb7dde47ddcd7ddb77dda07dd8a7dd747dd5d7dd477dd317,
        0xdd1b7dd047dcee7dcd87dcc37dcad7dc977dc817dc6c7dc567dc417dc2b7dc16,
        0x7dc007dbeb7dbd67dbc17dbab7db967db817db6c7db587db437db2e7db197db0,
        0x57daf07dadc7dac77dab37da9e7da8a7da767da627da4d7da397da257da117d9,
        0xfd7d9ea7d9d67d9c27d9ae7d99b7d9877d9747d9607d94d7d9397d9267d9137d,
        0x9007d8ec7d8d97d8c67d8b37d8a07d88d7d87b7d8687d8557d8427d8307d81d7,
        0xd80b7d7f87d7e67d7d47d7c17d7af7d79d7d78b7d7797d7667d7547d7437d731,
        0x7d71f7d70d7d6fb7d6ea7d6d87d6c67d6b57d6a37d6927d6807d66f7d65e7d64,
        0xd7d63b7d62a7d6197d6087d5f77d5e67d5d57d5c47d5b37d5a37d5927d5817d5,
        0x717d5607d5507d53f7d52f7d51e7d50e7d4fe7d4ed7d4dd7d4cd7d4bd7d4ad7d,
        0x49d7d48d7d47d7d46d7d45d7d44d7d43e7d42e7d41e7d40f7d3ff7d3f07d3e07,
        0xd3d17d3c17d3b27d3a37d3947d3847d3757d3667d3577d3487d3397d32a7d31b,
        0x7d30c7d2fe7d2ef7d2e07d2d17d2c37d2b47d2a67d2977d2897d27a7d26c7d25,
        0xe7d24f7d2417d2337d2257d2177d2097d1fb7d1ed7d1df7d1d17d1c37d1b57d1,
        0xa77d19a7d18c7d17e7d1717d1637d1567d1487d13b7d12d7d1207d1137d1057d,
        0x0f87d0eb7d0de7d0d17d0c47d0b77d0aa7d09d7d0907d0837d0767d0697d05d7,
        0xd0507d0437d0377d02a7d01e7d0117d0057cff87cfec7cfe07cfd37cfc77cfbb,
        0x7cfaf7cfa37cf967cf8a7cf7e7cf727cf677cf5b7cf4f7cf437cf377cf2b7cf2,
        0x07cf147cf087cefd7cef17cee67ceda7cecf7cec47ceb87cead7cea27ce967ce,
        0x8b7ce807ce757ce6a7ce5f7ce547ce497ce3e7ce337ce287ce1d7ce137ce087c,
        0xdfd7cdf37cde87cddd7cdd37cdc87cdbe7cdb47cda97cd9f7cd947cd8a7cd807,
        0xcd767cd6c7cd627cd577cd4d7cd437cd397cd2f7cd267cd1c7cd127cd087ccfe,
        0x7ccf57cceb7cce17ccd87ccce7ccc57ccbb7ccb27cca87cc9f7cc967cc8c7cc8,
        0x37cc7a7cc717cc687cc5e7cc557cc4c7cc437cc3a7cc317cc287cc207cc177cc,
        0x0e7cc057cbfd7cbf47cbeb7cbe37cbda7cbd27cbc97cbc17cbb87cbb07cba87c,
        0xb9f7cb977cb8f7cb877cb7e7cb767cb6e7cb667cb5e7cb567cb4e7cb467cb3e7,
        0xcb377cb2f7cb277cb1f7cb187cb107cb087cb017caf97caf27caea7cae37cadb,
        0x7cad47cacd7cac57cabe7cab77cab07caa97caa27ca9b7ca937ca8c7ca867ca7,
        0xf7ca787ca717ca6a7ca637ca5d7ca567ca4f7ca497ca427ca3b7ca357ca2e7ca,
        0x287ca227ca1b7ca157ca0e7ca087ca027c9fc7c9f67c9f07c9e97c9e37c9dd7c,
        0x9d77c9d17c9cc7c9c67c9c07c9ba7c9b47c9af7c9a97c9a37c99e7c9987c9927,
        0xc98d7c9887c9827c97d7c9777c9727c96d7c9677c9627c95d7c9587c9537c94e,
        0x7c9497c9447c93f7c93a7c9357c9307c92b7c9277c9227c91d7c9197c9147c90,
        0xf7c90b7c9067c9027c8fd7c8f97c8f57c8f07c8ec7c8e87c8e47c8df7c8db7c8,
        0xd77c8d37c8cf7c8cb7c8c77c8c37c8bf7c8bb7c8b87c8b47c8b07c8ac7c8a97c,
        0x8a57c8a27c89e7c89b7c8977c8947c8907c88d7c88a7c8867c8837c8807c87d7,
        0xc87a7c8777c8747c8717c86e7c86b7c8687c8657c8627c85f7c85d7c85a7c857,
        0x7c8557c8527c84f7c84d7c84b7c8487c8467c8437c8417c83f7c83d7c83a7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8287c8277c8257c8237c8217c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8167c8147c8137c8127c8117c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84fff84ff984fef84fdf84fca84faf84f9084f6c84f4284f1484ee184eaa84e6,
        0xe84e2e84dea84da184d5584d0584cb184c5a84bff84ba284b4284ade84a7884a,
        0x0f849a484937848c884856847e38476e846f884680846078458c845118449484,
        0x417843998431a8429a8421a8419984118840978401583f9483f1283e9083e0e8,
        0x3d8c83d0a83c8883c0683b8583b0483a8383a028398283902838828380383785,
        0x83707836898360c8358f83513834978341c833a283328832ae83236831be8314,
        0x6830cf8305982fe382f6e82efa82e8682e1382da082d2f82cbd82c4d82bdd82b,
        0x6e82aff82a9182a24829b78294b828e0828758280b827a182738826d08266982,
        0x6018259b82535824d08246b82407823a482341822df8227d8221c821bc8215c8,
        0x20fd8209e8204081fe281f8581f2881ecc81e7181e1681dbb81d6181d0881caf,
        0x81c5781bff81ba781b5181afa81aa481a4f819fa819a681952818fe818ab8185,
        0x981807817b58176481713816c38167381624815d58158681538814ea8149d814,
        0x5081404813b78136c81321812d68128b81241811f7811ae811658111d810d481,
        0x08d8104580ffe80fb780f7180f2b80ee580ea080e5b80e1780dd280d8e80d4b8,
        0x0d0880cc580c8280c4080bfe80bbc80b7b80b3a80af980ab980a7980a39809fa,
        0x809ba8097c8093d808ff808c1808838084680808807cc8078f8075380717806d,
        0xb8069f8066480629805ef805b48057a8054080507804cd804948045b80422803,
        0xea803b28037a803428030b802d48029d8026680230801fa801c48018e8015880,
        0x123800ee800b980084800508001c7ffe87ffb47ff807ff4d7ff1a7fee77feb47,
        0xfe817fe4f7fe1d7fdeb7fdb97fd887fd577fd257fcf57fcc47fc937fc637fc33,
        0x7fc037fbd37fba37fb747fb457fb167fae77fab87fa8a7fa5b7fa2d7f9ff7f9d,
        0x17f9a47f9767f9497f91c7f8ef7f8c27f8967f8697f83d7f8117f7e57f7b97f7,
        0x8d7f7627f7377f70c7f6e17f6b67f68b7f6617f6367f60c7f5e27f5b87f58e7f,
        0x5657f53b7f5127f4e97f4c07f4977f46e7f4467f41d7f3f57f3cd7f3a57f37d7,
        0xf3557f32d7f3067f2df7f2b87f2907f26a7f2437f21c7f1f67f1cf7f1a97f183,
        0x7f15d7f1377f1117f0ec7f0c67f0a17f07c7f0577f0327f00d7efe87efc37ef9,
        0xf7ef7b7ef567ef327ef0e7eeea7eec77eea37ee7f7ee5c7ee397ee157edf27ed,
        0xcf7edad7ed8a7ed677ed457ed227ed007ecde7ecbc7ec9a7ec787ec567ec357e,
        0xc137ebf27ebd07ebaf7eb8e7eb6d7eb4c7eb2b7eb0b7eaea7eaca7eaa97ea897,
        0xea697ea497ea297ea097e9e97e9ca7e9aa7e98a7e96b7e94c7e92d7e90d7e8ef,
        0x7e8d07e8b17e8927e8737e8557e8377e8187e7fa7e7dc7e7be7e7a07e7827e76,
        0x47e7467e7297e70b7e6ee7e6d07e6b37e6967e6797e65c7e63f7e6227e6057e5,
        0xe97e5cc7e5b07e5937e5777e55b7e53f7e5237e5077e4eb7e4cf7e4b37e4987e,
        0x47c7e4617e4457e42a7e40f7e3f37e3d87e3bd7e3a27e3887e36d7e3527e3377,
        0xe31d7e3027e2e87e2ce7e2b47e2997e27f7e2657e24b7e2327e2187e1fe7e1e4,
        0x7e1cb7e1b17e1987e17f7e1657e14c7e1337e11a7e1017e0e87e0cf7e0b77e09,
        0xe7e0857e06d7e0547e03c7e0237e00b7dff37dfdb7dfc37dfab7df937df7b7df,
        0x637df4b7df347df1c7df057deed7ded67debe7dea77de907de797de627de4b7d,
        0xe347de1d7de067ddef7ddd97ddc27ddac7dd957dd7f7dd687dd527dd3c7dd267,
        0xdd107dcf97dce37dcce7dcb87dca27dc8c7dc767dc617dc4b7dc367dc207dc0b,
        0x7dbf67dbe07dbcb7dbb67dba17db8c7db777db627db4d7db387db247db0f7daf,
        0xa7dae67dad17dabd7daa87da947da807da6c7da577da437da2f7da1b7da077d9,
        0xf37d9e07d9cc7d9b87d9a47d9917d97d7d96a7d9567d9437d9307d91c7d9097d,
        0x8f67d8e37d8d07d8bd7d8aa7d8977d8847d8717d85f7d84c7d8397d8277d8147,
        0xd8027d7ef7d7dd7d7ca7d7b87d7a67d7947d7827d7707d75d7d74c7d73a7d728,
        0x7d7167d7047d6f27d6e17d6cf7d6be7d6ac7d69b7d6897d6787d6667d6557d64,
        0x47d6337d6227d6117d5ff7d5ee7d5de7d5cd7d5bc7d5ab7d59a7d58a7d5797d5,
        0x687d5587d5477d5377d5267d5167d5067d4f57d4e57d4d57d4c57d4b57d4a57d,
        0x4957d4857d4757d4657d4557d4467d4367d4267d4177d4077d3f77d3e87d3d87,
        0xd3c97d3ba7d3aa7d39b7d38c7d37d7d36e7d35f7d34f7d3407d3327d3237d314,
        0x7d3057d2f67d2e77d2d97d2ca7d2bb7d2ad7d29e7d2907d2827d2737d2657d25,
        0x67d2487d23a7d22c7d21e7d2107d2027d1f47d1e67d1d87d1ca7d1bc7d1ae7d1,
        0xa17d1937d1857d1787d16a7d15c7d14f7d1417d1347d1277d1197d10c7d0ff7d,
        0x0f27d0e47d0d77d0ca7d0bd7d0b07d0a37d0967d0897d07d7d0707d0637d0567,
        0xd04a7d03d7d0307d0247d0177d00b7cfff7cff27cfe67cfd97cfcd7cfc17cfb5,
        0x7cfa97cf9d7cf907cf847cf787cf6c7cf617cf557cf497cf3d7cf317cf267cf1,
        0xa7cf0e7cf037cef77ceec7cee07ced57cec97cebe7ceb37cea77ce9c7ce917ce,
        0x867ce7b7ce6f7ce647ce597ce4e7ce437ce397ce2e7ce237ce187ce0d7ce037c,
        0xdf87cded7cde37cdd87cdce7cdc37cdb97cdae7cda47cd9a7cd8f7cd857cd7b7,
        0xcd717cd677cd5c7cd527cd487cd3e7cd347cd2b7cd217cd177cd0d7cd037ccfa,
        0x7ccf07cce67ccdd7ccd37ccc97ccc07ccb67ccad7cca47cc9a7cc917cc887cc7,
        0xe7cc757cc6c7cc637cc5a7cc517cc487cc3f7cc367cc2d7cc247cc1b7cc127cc,
        0x0a7cc017cbf87cbf07cbe77cbde7cbd67cbcd7cbc57cbbc7cbb47cbac7cba37c,
        0xb9b7cb937cb8b7cb827cb7a7cb727cb6a7cb627cb5a7cb527cb4a7cb427cb3a7,
        0xcb337cb2b7cb237cb1b7cb147cb0c7cb057cafd7caf57caee7cae77cadf7cad8,
        0x7cad07cac97cac27cabb7cab37caac7caa57ca9e7ca977ca907ca897ca827ca7,
        0xb7ca747ca6d7ca677ca607ca597ca537ca4c7ca457ca3f7ca387ca327ca2b7ca,
        0x257ca1e7ca187ca127ca0b7ca057c9ff7c9f97c9f37c9ec7c9e67c9e07c9da7c,
        0x9d47c9ce7c9c97c9c37c9bd7c9b77c9b17c9ac7c9a67c9a07c99b7c9957c9907,
        0xc98a7c9857c97f7c97a7c9757c96f7c96a7c9657c9607c95b7c9557c9507c94b,
        0x7c9467c9417c93c7c9377c9337c92e7c9297c9247c9207c91b7c9167c9127c90,
        0xd7c9097c9047c9007c8fb7c8f77c8f27c8ee7c8ea7c8e67c8e17c8dd7c8d97c8,
        0xd57c8d17c8cd7c8c97c8c57c8c17c8bd7c8ba7c8b67c8b27c8ae7c8ab7c8a77c,
        0x8a37c8a07c89c7c8997c8957c8927c88f7c88b7c8887c8857c8827c87e7c87b7,
        0xc8787c8757c8727c86f7c86c7c8697c8667c8637c8617c85e7c85b7c8597c856,
        0x7c8537c8517c84e7c84c7c8497c8477c8457c8427c8407c83e7c83b7c8397c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c8297c8287c8267c8247c8227c8217c8,
        0x1f7c81d7c81c7c81a7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8067c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 244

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
        checkHeight grid (reachTick 210 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P244
