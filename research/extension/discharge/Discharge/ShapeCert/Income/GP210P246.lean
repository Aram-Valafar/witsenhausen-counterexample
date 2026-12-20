import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P246

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000857fc857f1857df857c6857a68577f857518571d856e2856a1856598560,
        0xd855ba8556285505854a38543c853d185361852ee85277851fd8517f850fe850,
        0x7b84ff584f6c84ee284e5584dc784d3784ca684c1484b8084aeb84a56849c084,
        0x92a84893847fb84764846cc846348459c845058446d843d68433f842a8842128,
        0x417c840e78405283fbe83f2a83e9783e0583d7483ce383c5383bc483b3583aa7,
        0x83a1a8398e8390383879837ef83767836df83658835d28354d834c883445833c,
        0x283340832c083240831c183142830c58304982fcd82f5282ed882e5f82de782d,
        0x6f82cf982c8382c0e82b9a82b2682ab482a42829d182961828f1828838281582,
        0x7a78273b826cf82664825fa8259082528824bf82458823f18238b82326822c18,
        0x225d821f98219782135820d3820728201281fb281f5381ef581e9781e3a81ddd,
        0x81d8181d2681ccb81c7081c1781bbd81b6581b0d81ab581a5e81a07819b18195,
        0xc81907818b28185e8180b817b88176581713816c18167081620815cf81580815,
        0x30814e28149381445813f8813ab8135e81312812c68127b81230811e58119b81,
        0x15181108810bf810768102e80fe680f9f80f5880f1180ecb80e8580e3f80dfa8,
        0x0db580d7080d2c80ce880ca580c6280c1f80bdd80b9a80b5980b1780ad680a95,
        0x80a5580a14809d4809958095680917808d88089a8085b8081e807e0807a38076,
        0x680729806ed806b1806758063a805ff805c4805898054e80514804da804a1804,
        0x678042e803f5803bd803848034c80314802dd802a58026e8023780201801ca80,
        0x1948015e80129800f3800be80089800548001f7ffeb7ffb77ff837ff4f7ff1c7,
        0xfee97feb57fe837fe507fe1e7fdeb7fdb97fd877fd567fd247fcf37fcc27fc91,
        0x7fc617fc307fc007fbd07fba07fb717fb417fb127fae37fab47fa857fa567fa2,
        0x87f9fa7f9cc7f99e7f9707f9437f9167f8e87f8bb7f88f7f8627f8367f8097f7,
        0xdd7f7b17f7857f75a7f72e7f7037f6d87f6ad7f6827f6577f62d7f6027f5d87f,
        0x5ae7f5847f55a7f5317f5077f4de7f4b57f48c7f4637f43a7f4127f3e97f3c17,
        0xf3997f3717f3497f3217f2fa7f2d27f2ab7f2847f25d7f2367f20f7f1e97f1c2,
        0x7f19c7f1767f1507f12a7f1047f0de7f0b97f0937f06e7f0497f0237efff7efd,
        0xa7efb57ef907ef6c7ef487ef247eeff7eedb7eeb87ee947ee707ee4d7ee297ee,
        0x067ede37edc07ed9d7ed7a7ed587ed357ed137ecf07ecce7ecac7ec8a7ec687e,
        0xc467ec247ec037ebe17ebc07eb9f7eb7e7eb5d7eb3c7eb1b7eafa7eada7eab97,
        0xea997ea787ea587ea387ea187e9f87e9d87e9b87e9997e9797e95a7e93b7e91b,
        0x7e8fc7e8dd7e8be7e89f7e8817e8627e8437e8257e8077e7e87e7ca7e7ac7e78,
        0xe7e7707e7527e7357e7177e6f97e6dc7e6bf7e6a17e6847e6677e64a7e62d7e6,
        0x107e5f37e5d77e5ba7e59e7e5817e5657e5497e52d7e5117e4f57e4d97e4bd7e,
        0x4a17e4857e46a7e44e7e4337e4187e3fc7e3e17e3c67e3ab7e3907e3757e35a7,
        0xe3407e3257e30b7e2f07e2d67e2bb7e2a17e2877e26d7e2537e2397e21f7e205,
        0x7e1ec7e1d27e1b87e19f7e1857e16c7e1537e13a7e1217e1077e0ef7e0d67e0b,
        0xd7e0a47e08b7e0737e05a7e0427e0297e0117dff97dfe07dfc87dfb07df987df,
        0x807df687df517df397df217df0a7def27dedb7dec37deac7de957de7e7de667d,
        0xe4f7de387de217de0b7ddf47dddd7ddc67ddb07dd997dd837dd6c7dd567dd407,
        0xdd297dd137dcfd7dce77dcd17dcbb7dca57dc907dc7a7dc647dc4f7dc397dc23,
        0x7dc0e7dbf97dbe37dbce7dbb97dba47db8f7db7a7db657db507db3b7db267db1,
        0x27dafd7dae87dad47dabf7daab7da967da827da6e7da5a7da457da317da1d7da,
        0x097d9f57d9e27d9ce7d9ba7d9a67d9937d97f7d96c7d9587d9457d9317d91e7d,
        0x90b7d8f77d8e47d8d17d8be7d8ab7d8987d8857d8727d8607d84d7d83a7d8287,
        0xd8157d8037d7f07d7de7d7cb7d7b97d7a77d7957d7827d7707d75e7d74c7d73a,
        0x7d7287d7167d7057d6f37d6e17d6d07d6be7d6ac7d69b7d6897d6787d6677d65,
        0x57d6447d6337d6227d6117d6007d5ef7d5de7d5cd7d5bc7d5ab7d59a7d58a7d5,
        0x797d5687d5587d5477d5377d5267d5167d5057d4f57d4e57d4d57d4c57d4b47d,
        0x4a47d4947d4847d4747d4657d4557d4457d4357d4267d4167d4067d3f77d3e77,
        0xd3d87d3c87d3b97d3aa7d39a7d38b7d37c7d36d7d35e7d34f7d3407d3317d322,
        0x7d3137d3047d2f57d2e67d2d87d2c97d2ba7d2ac7d29d7d28f7d2807d2727d26,
        0x47d2557d2477d2397d22b7d21c7d20e7d2007d1f27d1e47d1d67d1c97d1bb7d1,
        0xad7d19f7d1917d1847d1767d1687d15b7d14d7d1407d1337d1257d1187d10b7d,
        0x0fd7d0f07d0e37d0d67d0c97d0bc7d0af7d0a27d0957d0887d07b7d06e7d0617,
        0xd0557d0487d03b7d02f7d0227d0167d0097cffd7cff07cfe47cfd87cfcb7cfbf,
        0x7cfb37cfa77cf9b7cf8f7cf837cf777cf6b7cf5f7cf537cf477cf3b7cf2f7cf2,
        0x47cf187cf0c7cf017cef57ceea7cede7ced37cec77cebc7ceb17cea57ce9a7ce,
        0x8f7ce847ce787ce6d7ce627ce577ce4c7ce417ce367ce2c7ce217ce167ce0b7c,
        0xe017cdf67cdeb7cde17cdd67cdcc7cdc17cdb77cdac7cda27cd977cd8d7cd837,
        0xcd797cd6f7cd647cd5a7cd507cd467cd3c7cd327cd287cd1e7cd157cd0b7cd01,
        0x7ccf77ccee7cce47ccda7ccd17ccc77ccbe7ccb47ccab7cca17cc987cc8f7cc8,
        0x57cc7c7cc737cc6a7cc617cc587cc4f7cc457cc3d7cc347cc2b7cc227cc197cc,
        0x107cc077cbff7cbf67cbed7cbe57cbdc7cbd47cbcb7cbc37cbba7cbb27cba97c,
        0xba17cb997cb917cb887cb807cb787cb707cb687cb607cb587cb507cb487cb407,
        0xcb387cb307cb297cb217cb197cb127cb0a7cb027cafb7caf37caec7cae47cadd,
        0x7cad67cace7cac77cac07cab87cab17caaa7caa37ca9c7ca957ca8e7ca877ca8,
        0x07ca797ca727ca6b7ca647ca5e7ca577ca507ca4a7ca437ca3d7ca367ca2f7ca,
        0x297ca237ca1c7ca167ca107ca097ca037c9fd7c9f77c9f07c9ea7c9e47c9de7c,
        0x9d87c9d27c9cc7c9c77c9c17c9bb7c9b57c9af7c9aa7c9a47c99e7c9997c9937,
        0xc98e7c9887c9837c97d7c9787c9737c96d7c9687c9637c95e7c9597c9547c94e,
        0x7c9497c9447c93f7c93b7c9367c9317c92c7c9277c9227c91e7c9197c9147c91,
        0x07c90b7c9077c9027c8fe7c8f97c8f57c8f17c8ec7c8e87c8e47c8e07c8dc7c8,
        0xd87c8d37c8cf7c8cb7c8c77c8c47c8c07c8bc7c8b87c8b47c8b07c8ad7c8a97c,
        0x8a67c8a27c89e7c89b7c8977c8947c8917c88d7c88a7c8877c8837c8807c87d7,
        0xc87a7c8777c8747c8717c86e7c86b7c8687c8657c8627c85f7c85d7c85a7c857,
        0x7c8557c8527c8507c84d7c84b7c8487c8467c8437c8417c83f7c83d7c83a7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8287c8277c8257c8237c8227c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8167c8147c8137c8127c8117c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x857fe857f7857e8857d3857b6857928576885737856ff856c18567d85633855e,
        0x38558e85533854d38546f854068539985327852b285239851bd8513e850bc850,
        0x3784fb084f2784e9b84e0e84d7f84cee84c5c84bc984b3584aa084a0b8497584,
        0x8de84847847af8471784680845e884550844b8844218438a842f38425d841c68,
        0x41318409c8400883f7483ee083e4e83dbc83d2b83c9a83c0b83b7c83aee83a61,
        0x839d483948838be83834837ab837228369b836148358f8350a83486834038338,
        0x1833008327f832008318183103830878300a82f8f82f1582e9b82e2382dab82d,
        0x3482cbe82c4882bd482b6082aed82a7b82a098299982929828ba8284b827de82,
        0x771827058269a8262f825c58255c824f38248c82424823be82358822f38228f8,
        0x222b821c88216582104820a28204281fe281f8381f2481ec681e6881e0b81daf,
        0x81d5381cf881c9d81c4381bea81b9181b3881ae181a8981a32819dc819868193,
        0x1818dc8188881834817e18178e8173c816ea8169981648815f7815a781558815,
        0x09814ba8146c8141e813d18138481338812ec812a0812558120a811c08117681,
        0x12c810e38109a810528100a80fc280f7b80f3480eee80ea880e6280e1c80dd78,
        0x0d9380d4e80d0a80cc780c8380c4080bfe80bbb80b7980b3880af680ab580a75,
        0x80a34809f4809b58097580936808f7808b98087a8083d807ff807c2807848074,
        0x88070b806cf80693806578061c805e1805a68056c80531804f7804be80484804,
        0x4b80412803d9803a18036880330802f9802c18028a802538021c801e6801af80,
        0x179801438010e800d8800a38006e8003a800057ffd17ff9d7ff697ff357ff027,
        0xfecf7fe9c7fe697fe377fe047fdd27fda07fd6f7fd3d7fd0c7fcdb7fcaa7fc79,
        0x7fc497fc187fbe87fbb87fb887fb597fb297fafa7facb7fa9c7fa6e7fa3f7fa1,
        0x17f9e37f9b57f9877f95a7f92c7f8ff7f8d27f8a57f8787f84c7f81f7f7f37f7,
        0xc77f79b7f7707f7447f7197f6ed7f6c27f6977f66d7f6427f6187f5ed7f5c37f,
        0x5997f56f7f5467f51c7f4f37f4ca7f4a07f4787f44f7f4267f3fe7f3d57f3ad7,
        0xf3857f35d7f3357f30e7f2e67f2bf7f2987f2707f24a7f2237f1fc7f1d57f1af,
        0x7f1897f1637f13d7f1177f0f17f0cb7f0a67f0807f05b7f0367f0117efec7efc,
        0x77efa37ef7e7ef5a7ef367ef117eeed7eeca7eea67ee827ee5f7ee3b7ee187ed,
        0xf57edd27edaf7ed8c7ed697ed467ed247ed017ecdf7ecbd7ec9b7ec797ec577e,
        0xc357ec147ebf27ebd17ebaf7eb8e7eb6d7eb4c7eb2b7eb0a7eaea7eac97eaa97,
        0xea887ea687ea487ea287ea087e9e87e9c87e9a97e9897e96a7e94a7e92b7e90c,
        0x7e8ed7e8ce7e8af7e8907e8717e8537e8347e8167e7f77e7d97e7bb7e79d7e77,
        0xf7e7617e7437e7267e7087e6eb7e6cd7e6b07e6937e6767e6587e63c7e61f7e6,
        0x027e5e57e5c87e5ac7e58f7e5737e5577e53b7e51f7e5027e4e77e4cb7e4af7e,
        0x4937e4787e45c7e4417e4257e40a7e3ef7e3d47e3b87e39d7e3837e3687e34d7,
        0xe3327e3187e2fd7e2e37e2c87e2ae7e2947e27a7e2607e2467e22c7e2127e1f8,
        0x7e1df7e1c57e1ac7e1927e1797e15f7e1467e12d7e1147e0fb7e0e27e0c97e0b,
        0x07e0987e07f7e0667e04e7e0357e01d7e0057dfed7dfd47dfbc7dfa47df8c7df,
        0x747df5d7df457df2d7df157defe7dee67decf7deb87dea07de897de727de5b7d,
        0xe447de2d7de167ddff7dde87ddd27ddbb7dda47dd8e7dd777dd617dd4b7dd357,
        0xdd1e7dd087dcf27dcdc7dcc67dcb07dc9a7dc857dc6f7dc597dc447dc2e7dc19,
        0x7dc037dbee7dbd97dbc47dbae7db997db847db6f7db5a7db457db317db1c7db0,
        0x77daf37dade7dac97dab57daa17da8c7da787da647da507da3b7da277da137d9,
        0xff7d9eb7d9d87d9c47d9b07d99c7d9897d9757d9627d94e7d93b7d9287d9147d,
        0x9017d8ee7d8db7d8c87d8b57d8a27d88f7d87c7d8697d8567d8447d8317d81e7,
        0xd80c7d7f97d7e77d7d47d7c27d7b07d79e7d78b7d7797d7677d7557d7437d731,
        0x7d71f7d70e7d6fc7d6ea7d6d87d6c77d6b57d6a47d6927d6817d66f7d65e7d64,
        0xd7d63c7d62a7d6197d6087d5f77d5e67d5d57d5c47d5b37d5a37d5927d5817d5,
        0x717d5607d54f7d53f7d52e7d51e7d50e7d4fd7d4ed7d4dd7d4cd7d4bc7d4ac7d,
        0x49c7d48c7d47c7d46d7d45d7d44d7d43d7d42d7d41e7d40e7d3ff7d3ef7d3df7,
        0xd3d07d3c17d3b17d3a27d3937d3847d3747d3657d3567d3477d3387d3297d31a,
        0x7d30b7d2fd7d2ee7d2df7d2d07d2c27d2b37d2a57d2967d2887d2797d26b7d25,
        0xc7d24e7d2407d2327d2247d2157d2077d1f97d1eb7d1dd7d1cf7d1c27d1b47d1,
        0xa67d1987d18b7d17d7d16f7d1627d1547d1477d1397d12c7d11e7d1117d1047d,
        0x0f77d0e97d0dc7d0cf7d0c27d0b57d0a87d09b7d08e7d0817d0757d0687d05b7,
        0xd04e7d0427d0357d0287d01c7d00f7d0037cff77cfea7cfde7cfd27cfc57cfb9,
        0x7cfad7cfa17cf957cf897cf7d7cf717cf657cf597cf4d7cf417cf357cf297cf1,
        0xe7cf127cf077cefb7ceef7cee47ced87cecd7cec27ceb67ceab7cea07ce947ce,
        0x897ce7e7ce737ce687ce5d7ce527ce477ce3c7ce317ce267ce1b7ce117ce067c,
        0xdfb7cdf17cde67cddb7cdd17cdc67cdbc7cdb17cda77cd9d7cd927cd887cd7e7,
        0xcd747cd697cd5f7cd557cd4b7cd417cd377cd2d7cd237cd197cd107cd067ccfc,
        0x7ccf27cce97ccdf7ccd67cccc7ccc27ccb97ccaf7cca67cc9d7cc937cc8a7cc8,
        0x17cc787cc6e7cc657cc5c7cc537cc4a7cc417cc387cc2f7cc267cc1d7cc157cc,
        0x0c7cc037cbfa7cbf27cbe97cbe07cbd87cbcf7cbc77cbbe7cbb67cbae7cba57c,
        0xb9d7cb957cb8c7cb847cb7c7cb747cb6c7cb647cb5c7cb547cb4c7cb447cb3c7,
        0xcb347cb2c7cb257cb1d7cb157cb0e7cb067caff7caf77caef7cae87cae17cad9,
        0x7cad27cacb7cac37cabc7cab57caae7caa67ca9f7ca987ca917ca8a7ca837ca7,
        0xc7ca767ca6f7ca687ca617ca5a7ca547ca4d7ca467ca407ca397ca337ca2c7ca,
        0x267ca1f7ca197ca137ca0c7ca067ca007c9fa7c9f47c9ed7c9e77c9e17c9db7c,
        0x9d57c9cf7c9c97c9c47c9be7c9b87c9b27c9ad7c9a77c9a17c99c7c9967c9917,
        0xc98b7c9867c9807c97b7c9757c9707c96b7c9667c9607c95b7c9567c9517c94c,
        0x7c9477c9427c93d7c9387c9337c92e7c92a7c9257c9207c91b7c9177c9127c90,
        0xe7c9097c9057c9007c8fc7c8f77c8f37c8ef7c8ea7c8e67c8e27c8de7c8da7c8,
        0xd57c8d17c8cd7c8c97c8c57c8c27c8be7c8ba7c8b67c8b27c8af7c8ab7c8a77c,
        0x8a47c8a07c89d7c8997c8967c8927c88f7c88c7c8887c8857c8827c87f7c87b7,
        0xc8787c8757c8727c86f7c86c7c8697c8677c8647c8617c85e7c85b7c8597c856,
        0x7c8537c8517c84e7c84c7c8497c8477c8457c8427c8407c83e7c83c7c8397c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c8297c8287c8267c8247c8227c8217c8,
        0x1f7c81e7c81c7c81a7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8077c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 246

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
        checkHeight grid (reachTick 210 246) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 246 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 246 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P246
