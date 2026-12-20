import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P241

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000843fd843f6843e9843d8843c1843a684385843608433784309842d68429,
        0xf8426484225841e18419a8414f84101840af8405a8400283fa783f4983ee883e,
        0x8483e1f83db683d4c83cdf83c7183c0183b8f83b1c83aa783a31839ba8394283,
        0x8c88384e837d383757836da8365d835df83561834e283464833e583366832e68,
        0x3267831e783168830e88306982fea82f6b82eed82e6e82df082d7282cf582c78,
        0x82bfb82b7f82b0382a8782a0c82992829188289e82825827ad82735826bd8264,
        0x7825d08255b824e682471823fd8238a82317822a582234821c382152820e3820,
        0x748200581f9781f2a81ebe81e5281de681d7b81d1181ca881c3f81bd681b6f81,
        0xb0781aa181a3b819d5819718190c818a981846817e38178181720816bf8165f8,
        0x15ff815a081541814e38148681429813cc8137081315812ba8126081206811ac,
        0x81154810fb810a38104c80ff580f9f80f4980ef480e9f80e4a80df680da380d5,
        0x080cfd80cab80c5980c0880bb780b6680b1680ac780a7880a29809db8098d809,
        0x3f808f2808a6808598080e807c2807778072c806e2806988064f80606805bd80,
        0x5748052c804e58049d8045680410803c9803848033e802f9802b48026f8022b8,
        0x01e7801a4801618011e800db8009980057800157ffd47ff937ff527ff127fed2,
        0x7fe927fe537fe137fdd57fd967fd587fd1a7fcdc7fc9e7fc617fc247fbe87fba,
        0xb7fb6f7fb337faf87fabd7fa827fa477fa0c7f9d27f9987f95e7f9257f8ec7f8,
        0xb37f87a7f8427f8097f7d17f79a7f7627f72b7f6f47f6bd7f6867f6507f61a7f,
        0x5e47f5ae7f5797f5447f50f7f4da7f4a57f4717f43d7f4097f3d57f3a27f36e7,
        0xf33b7f3087f2d67f2a37f2717f23f7f20d7f1db7f1aa7f1787f1477f1167f0e6,
        0x7f0b57f0857f0557f0257eff57efc57ef967ef677ef387ef097eeda7eeac7ee7,
        0xd7ee4f7ee217edf37edc67ed987ed6b7ed3e7ed117ece47ecb87ec8b7ec5f7ec,
        0x337ec077ebdb7ebaf7eb847eb587eb2d7eb027ead77eaad7ea827ea587ea2d7e,
        0xa037e9d97e9b07e9867e95c7e9337e90a7e8e17e8b87e88f7e8667e83e7e8167,
        0xe7ed7e7c57e79d7e7767e74e7e7267e6ff7e6d87e6b17e68a7e6637e63c7e615,
        0x7e5ef7e5c97e5a37e57c7e5577e5317e50b7e4e57e4c07e49b7e4767e4507e42,
        0xc7e4077e3e27e3bd7e3997e3757e3507e32c7e3087e2e57e2c17e29d7e27a7e2,
        0x567e2337e2107e1ed7e1ca7e1a77e1847e1627e13f7e11d7e0fb7e0d87e0b67e,
        0x0947e0737e0517e02f7e00e7dfec7dfcb7dfaa7df897df687df477df267df057,
        0xdee57dec47dea47de847de637de437de237de047dde47ddc47dda47dd857dd66,
        0x7dd467dd277dd087dce97dcca7dcab7dc8c7dc6e7dc4f7dc317dc137dbf47dbd,
        0x67dbb87db9a7db7c7db5e7db417db237db057dae87dacb7daad7da907da737da,
        0x567da397da1c7d9ff7d9e37d9c67d9aa7d98d7d9717d9557d9387d91c7d9007d,
        0x8e47d8c97d8ad7d8917d8757d85a7d83f7d8237d8087d7ed7d7d27d7b77d79c7,
        0xd7817d7667d74b7d7317d7167d6fb7d6e17d6c77d6ac7d6927d6787d65e7d644,
        0x7d62a7d6107d5f77d5dd7d5c37d5aa7d5907d5777d55e7d5447d52b7d5127d4f,
        0x97d4e07d4c77d4af7d4967d47d7d4657d44c7d4347d41b7d4037d3eb7d3d27d3,
        0xba7d3a27d38a7d3727d35b7d3437d32b7d3137d2fc7d2e47d2cd7d2b67d29e7d,
        0x2877d2707d2597d2427d22b7d2147d1fd7d1e67d1cf7d1b97d1a27d18c7d1757,
        0xd15f7d1487d1327d11c7d1067d0f07d0da7d0c47d0ae7d0987d0827d06c7d057,
        0x7d0417d02b7d0167d0007cfeb7cfd67cfc17cfab7cf967cf817cf6c7cf577cf4,
        0x27cf2d7cf197cf047ceef7cedb7cec67ceb27ce9d7ce897ce747ce607ce4c7ce,
        0x387ce247ce107cdfc7cde87cdd47cdc07cdac7cd997cd857cd717cd5e7cd4a7c,
        0xd377cd247cd107ccfd7ccea7ccd77ccc37ccb07cc9d7cc8a7cc777cc657cc527,
        0xcc3f7cc2c7cc1a7cc077cbf57cbe27cbd07cbbd7cbab7cb997cb877cb747cb62,
        0x7cb507cb3e7cb2c7cb1a7cb087caf77cae57cad37cac17cab07ca9e7ca8d7ca7,
        0xb7ca6a7ca597ca477ca367ca257ca147ca027c9f17c9e07c9cf7c9be7c9ae7c9,
        0x9d7c98c7c97b7c96a7c95a7c9497c9397c9287c9187c9077c8f77c8e77c8d67c,
        0x8c67c8b67c8a67c8967c8867c8767c8667c8567c8467c8367c8277c8177c8077,
        0xc7f87c7e87c7d97c7c97c7ba7c7aa7c79b7c78c7c77c7c76d7c75e7c74f7c740,
        0x7c7317c7227c7137c7047c6f57c6e67c6d77c6c97c6ba7c6ab7c69d7c68e7c68,
        0x07c6717c6637c6557c6467c6387c62a7c61c7c60d7c5ff7c5f17c5e37c5d57c5,
        0xc77c5b97c5ab7c59e7c5907c5827c5747c5677c5597c54c7c53e7c5317c5237c,
        0x5167c5097c4fb7c4ee7c4e17c4d47c4c67c4b97c4ac7c49f7c4927c4857c4787,
        0xc46c7c45f7c4527c4457c4397c42c7c41f7c4137c4067c3fa7c3ed7c3e17c3d4,
        0x7c3c87c3bc7c3b07c3a37c3977c38b7c37f7c3737c3677c35b7c34f7c3437c33,
        0x77c32c7c3207c3147c3087c2fd7c2f17c2e67c2da7c2cf7c2c37c2b87c2ac7c2,
        0xa17c2967c28a7c27f7c2747c2697c25e7c2537c2487c23d7c2327c2277c21c7c,
        0x2117c2067c1fc7c1f17c1e67c1dc7c1d17c1c67c1bc7c1b27c1a77c19d7c1927,
        0xc1887c17e7c1737c1697c15f7c1557c14b7c1417c1377c12d7c1237c1197c10f,
        0x7c1057c0fb7c0f27c0e87c0de7c0d57c0cb7c0c17c0b87c0ae7c0a57c09b7c09,
        0x27c0897c07f7c0767c06d7c0647c05b7c0517c0487c03f7c0367c02d7c0247c0,
        0x1c7c0137c00a7c0017bff87bff07bfe77bfde7bfd67bfcd7bfc57bfbc7bfb47b,
        0xfab7bfa37bf9b7bf927bf8a7bf827bf7a7bf717bf697bf617bf597bf517bf497,
        0xbf417bf397bf327bf2a7bf227bf1a7bf127bf0b7bf037befc7bef47beec7bee5,
        0x7bede7bed67becf7bec77bec07beb97beb27beaa7bea37be9c7be957be8e7be8,
        0x77be807be797be727be6b7be647be5e7be577be507be497be437be3c7be367be,
        0x2f7be297be227be1c7be157be0f7be097be027bdfc7bdf67bdf07bdea7bde47b,
        0xdde7bdd87bdd27bdcc7bdc67bdc07bdba7bdb47bdae7bda97bda37bd9d7bd987,
        0xbd927bd8d7bd877bd827bd7c7bd777bd727bd6c7bd677bd627bd5c7bd577bd52,
        0x7bd4d7bd487bd437bd3e7bd397bd347bd2f7bd2a7bd267bd217bd1c7bd187bd1,
        0x37bd0e7bd0a7bd057bd017bcfc7bcf87bcf37bcef7bceb7bce77bce27bcde7bc,
        0xda7bcd67bcd27bcce7bcca7bcc67bcc27bcbe7bcba7bcb67bcb27bcaf7bcab7b,
        0xca77bca47bca07bc9d7bc997bc967bc927bc8f7bc8b7bc887bc857bc827bc7e7,
        0xbc7b7bc787bc757bc727bc6f7bc6c7bc697bc667bc637bc617bc5e7bc5b7bc58,
        0x7bc567bc537bc517bc4e7bc4b7bc497bc477bc447bc427bc407bc3d7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc257bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc147bc137bc127bc117bc107b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x843ff843fa843f0843e0843cc843b384396843738434c84320842ef842bb8428,
        0x28424484203841be8417584128840d8840858402e83fd483f7883f1883eb683e,
        0x5183dea83d8183d1583ca883c3983bc883b5583ae183a6c839f58397d8390483,
        0x88b8381083794837188369b8361e835a083521834a383424833a583325832a68,
        0x3227831a783128830a98302982faa82f2c82ead82e2f82db182d3382cb682c39,
        0x82bbc82b4082ac582a49829cf82954828db82861827e982770826f9826828260,
        0xb8259582520824ab82437823c382350822de8226c821fb8218a8211a820ab820,
        0x3c81fce81f6181ef481e8781e1c81db181d4681cdc81c7381c0a81ba281b3b81,
        0xad481a6e81a08819a38193e818da8187781814817b281750816ef8168f8162f8,
        0x15cf8157081512814b481457813fa8139e81343812e78128d81233811d981180,
        0x81127810cf810788102180fca80f7480f1e80ec980e7480e2080dcc80d7980d2,
        0x680cd480c8280c3080bdf80b8f80b3e80aef80a9f80a5080a02809b480966809,
        0x19808cc8087f80833807e88079d8075280707806bd806738062a805e18059880,
        0x55080508804c18047a80433803ed803a6803618031b802d6802928024d802098,
        0x01c5801828013f800fc800ba80078800367fff57ffb37ff737ff327fef27feb2,
        0x7fe727fe337fdf47fdb57fd777fd397fcfb7fcbd7fc807fc437fc067fbc97fb8,
        0xd7fb517fb167fada7fa9f7fa647fa2a7f9ef7f9b57f97b7f9427f9087f8cf7f8,
        0x967f85e7f8257f7ed7f7b57f77e7f7467f70f7f6d87f6a27f66b7f6357f5ff7f,
        0x5c97f5937f55e7f5297f4f47f4bf7f48b7f4577f4237f3ef7f3bb7f3887f3557,
        0xf3227f2ef7f2bc7f28a7f2587f2267f1f47f1c27f1917f1607f12f7f0fe7f0cd,
        0x7f09d7f06d7f03d7f00d7efdd7efae7ef7e7ef4f7ef207eef17eec37ee947ee6,
        0x67ee387ee0a7eddd7edaf7ed827ed547ed277ecfa7ecce7eca17ec757ec497ec,
        0x1d7ebf17ebc57eb997eb6e7eb437eb187eaed7eac27ea977ea6d7ea427ea187e,
        0x9ee7e9c47e99b7e9717e9487e91e7e8f57e8cc7e8a37e87b7e8527e82a7e8017,
        0xe7d97e7b17e7897e7627e73a7e7137e6eb7e6c47e69d7e6767e64f7e6297e602,
        0x7e5dc7e5b67e58f7e5697e5447e51e7e4f87e4d37e4ad7e4887e4637e43e7e41,
        0x97e3f47e3d07e3ab7e3877e3637e33e7e31a7e2f67e2d37e2af7e28b7e2687e2,
        0x457e2217e1fe7e1db7e1b87e1967e1737e1507e12e7e10c7e0e97e0c77e0a57e,
        0x0837e0627e0407e01e7dffd7dfdc7dfba7df997df787df577df367df167def57,
        0xded57deb47de947de747de537de337de137ddf47ddd47ddb47dd957dd757dd56,
        0x7dd377dd187dcf87dcd97dcbb7dc9c7dc7d7dc5f7dc407dc227dc037dbe57dbc,
        0x77dba97db8b7db6d7db4f7db327db147daf77dad97dabc7da9f7da817da647da,
        0x477da2b7da0e7d9f17d9d47d9b87d99b7d97f7d9637d9467d92a7d90e7d8f27d,
        0x8d67d8bb7d89f7d8837d8687d84c7d8317d8167d7fa7d7df7d7c47d7a97d78e7,
        0xd7737d7597d73e7d7237d7097d6ee7d6d47d6ba7d69f7d6857d66b7d6517d637,
        0x7d61d7d6037d5ea7d5d07d5b77d59d7d5847d56a7d5517d5387d51f7d5067d4e,
        0xd7d4d47d4bb7d4a27d4897d4717d4587d4407d4277d40f7d3f77d3de7d3c67d3,
        0xae7d3967d37e7d3667d34f7d3377d31f7d3087d2f07d2d97d2c17d2aa7d2937d,
        0x27b7d2647d24d7d2367d21f7d2087d1f17d1db7d1c47d1ad7d1977d1807d16a7,
        0xd1537d13d7d1277d1117d0fb7d0e57d0cf7d0b97d0a37d08d7d0777d0617d04c,
        0x7d0367d0217d00b7cff67cfe07cfcb7cfb67cfa17cf8c7cf777cf627cf4d7cf3,
        0x87cf237cf0e7cefa7cee57ced07cebc7cea77ce937ce7f7ce6a7ce567ce427ce,
        0x2e7ce1a7ce067cdf27cdde7cdca7cdb67cda27cd8f7cd7b7cd687cd547cd417c,
        0xd2d7cd1a7cd077ccf37cce07cccd7ccba7cca77cc947cc817cc6e7cc5b7cc487,
        0xcc367cc237cc107cbfe7cbeb7cbd97cbc77cbb47cba27cb907cb7d7cb6b7cb59,
        0x7cb477cb357cb237cb117cb007caee7cadc7caca7cab97caa77ca967ca847ca7,
        0x37ca617ca507ca3f7ca2d7ca1c7ca0b7c9fa7c9e97c9d87c9c77c9b67c9a57c9,
        0x947c9847c9737c9627c9527c9417c9307c9207c9107c8ff7c8ef7c8df7c8ce7c,
        0x8be7c8ae7c89e7c88e7c87e7c86e7c85e7c84e7c83e7c82e7c81f7c80f7c7ff7,
        0xc7f07c7e07c7d17c7c17c7b27c7a37c7937c7847c7757c7667c7567c7477c738,
        0x7c7297c71a7c70b7c6fc7c6ee7c6df7c6d07c6c17c6b37c6a47c6967c6877c67,
        0x97c66a7c65c7c64d7c63f7c6317c6237c6147c6067c5f87c5ea7c5dc7c5ce7c5,
        0xc07c5b27c5a57c5977c5897c57b7c56e7c5607c5527c5457c5377c52a7c51d7c,
        0x50f7c5027c4f57c4e77c4da7c4cd7c4c07c4b37c4a67c4997c48c7c47f7c4727,
        0xc4657c4587c44c7c43f7c4327c4267c4197c40c7c4007c3f37c3e77c3db7c3ce,
        0x7c3c27c3b67c3aa7c39d7c3917c3857c3797c36d7c3617c3557c3497c33d7c33,
        0x17c3267c31a7c30e7c3037c2f77c2eb7c2e07c2d47c2c97c2bd7c2b27c2a77c2,
        0x9b7c2907c2857c27a7c26e7c2637c2587c24d7c2427c2377c22c7c2217c2177c,
        0x20c7c2017c1f67c1ec7c1e17c1d67c1cc7c1c17c1b77c1ac7c1a27c1977c18d7,
        0xc1837c1797c16e7c1647c15a7c1507c1467c13c7c1327c1287c11e7c1147c10a,
        0x7c1007c0f67c0ed7c0e37c0d97c0d07c0c67c0bd7c0b37c0aa7c0a07c0977c08,
        0xd7c0847c07b7c0727c0687c05f7c0567c04d7c0447c03b7c0327c0297c0207c0,
        0x177c00e7c0057bffd7bff47bfeb7bfe37bfda7bfd17bfc97bfc07bfb87bfaf7b,
        0xfa77bf9f7bf967bf8e7bf867bf7e7bf767bf6d7bf657bf5d7bf557bf4d7bf457,
        0xbf3d7bf357bf2e7bf267bf1e7bf167bf0f7bf077beff7bef87bef07bee97bee1,
        0x7beda7bed27becb7bec47bebc7beb57beae7bea77bea07be997be917be8a7be8,
        0x37be7d7be767be6f7be687be617be5a7be547be4d7be467be407be397be327be,
        0x2c7be257be1f7be197be127be0c7be067bdff7bdf97bdf37bded7bde77bde17b,
        0xddb7bdd57bdcf7bdc97bdc37bdbd7bdb77bdb17bdac7bda67bda07bd9b7bd957,
        0xbd8f7bd8a7bd847bd7f7bd7a7bd747bd6f7bd6a7bd647bd5f7bd5a7bd557bd50,
        0x7bd4b7bd467bd417bd3c7bd377bd327bd2d7bd287bd237bd1f7bd1a7bd157bd1,
        0x17bd0c7bd077bd037bcfe7bcfa7bcf67bcf17bced7bce97bce47bce07bcdc7bc,
        0xd87bcd47bcd07bccc7bcc87bcc47bcc07bcbc7bcb87bcb47bcb17bcad7bca97b,
        0xca67bca27bc9e7bc9b7bc977bc947bc917bc8d7bc8a7bc877bc837bc807bc7d7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc627bc5f7bc5c7bc5a7bc57,
        0x7bc547bc527bc4f7bc4d7bc4a7bc487bc457bc437bc417bc3e7bc3c7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc247bc237bc217bc,
        0x1f7bc1e7bc1c7bc1b7bc197bc187bc167bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 241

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
        checkHeight grid (reachTick 207 241) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 241 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 241 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P241
