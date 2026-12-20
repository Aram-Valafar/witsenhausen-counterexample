import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P240

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083ffe83ff783fec83fdd83fca83fb283f9683f7783f5383f2b83eff83ed,
        0x083e9c83e6683e2b83ded83dac83d6883d2083cd683c8883c3883be683b9083b,
        0x3983adf83a8283a24839c483961838fd8389883831837c88375e836f38368683,
        0x618835aa8353a834ca83458833e683374833008328d83218831a48312f830b98,
        0x304482fce82f5882ee282e6c82df682d8082d0a82c9482c1f82ba982b3482abe,
        0x82a49829d582960828ec8287882804827918271e826ac8263a825c882557824e,
        0x682476824068239782328822b98224b821de8217082104820988202c81fc181f,
        0x5781eed81e8381e1b81db281d4a81ce381c7c81c1681bb081b4b81ae681a8281,
        0xa1e819bb81958818f68189481833817d38177381713816b481656815f88159a8,
        0x153d814e18148581429813ce813748131a812c0812678120e811b68115f81107,
        0x810b18105a8100580faf80f5a80f0680eb280e5e80e0b80db980d6680d1580cc,
        0x380c7280c2280bd280b8280b3380ae480a9580a47809fa809ac8095f80913808,
        0xc78087b80830807e58079a8075080706806bd806748062b805e38059b8055380,
        0x50c804c58047e80438803f2803ad8036780323802de8029a8025680212801cf8,
        0x018c8014980107800c58008380042800017ffc07ff807ff407ff007fec07fe81,
        0x7fe427fe037fdc57fd877fd497fd0b7fcce7fc917fc547fc187fbdb7fb9f7fb6,
        0x47fb287faed7fab27fa787fa3d7fa037f9c97f98f7f9567f91d7f8e47f8ab7f8,
        0x737f83b7f8037f7cb7f7947f75c7f7257f6ef7f6b87f6827f64c7f6167f5e07f,
        0x5ab7f5767f5417f50c7f4d77f4a37f46f7f43b7f4077f3d47f3a17f36d7f33b7,
        0xf3087f2d57f2a37f2717f23f7f20d7f1dc7f1ab7f17a7f1497f1187f0e77f0b7,
        0x7f0877f0577f0277eff87efc87ef997ef6a7ef3b7ef0c7eede7eeaf7ee817ee5,
        0x37ee257edf87edca7ed9d7ed707ed437ed167ece97ecbd7ec907ec647ec387ec,
        0x0c7ebe17ebb57eb8a7eb5e7eb337eb097eade7eab37ea897ea5e7ea347ea0a7e,
        0x9e07e9b77e98d7e9647e93a7e9117e8e87e8c07e8977e86e7e8467e81e7e7f57,
        0xe7ce7e7a67e77e7e7567e72f7e7087e6e07e6b97e6927e66c7e6457e61f7e5f8,
        0x7e5d27e5ac7e5867e5607e53a7e5157e4ef7e4ca7e4a47e47f7e45a7e4357e41,
        0x17e3ec7e3c77e3a37e37f7e35b7e3377e3137e2ef7e2cb7e2a87e2847e2617e2,
        0x3e7e21a7e1f77e1d57e1b27e18f7e16d7e14a7e1287e1067e0e37e0c17e09f7e,
        0x07e7e05c7e03a7e0197dff87dfd67dfb57df947df737df527df317df117def07,
        0xded07deaf7de8f7de6f7de4f7de2f7de0f7ddef7ddd07ddb07dd917dd717dd52,
        0x7dd337dd147dcf57dcd67dcb77dc987dc7a7dc5b7dc3d7dc1f7dc007dbe27dbc,
        0x47dba67db887db6a7db4d7db2f7db127daf47dad77dab97da9c7da7f7da627da,
        0x457da287da0c7d9ef7d9d27d9b67d99a7d97d7d9617d9457d9297d90d7d8f17d,
        0x8d57d8b97d89e7d8827d8667d84b7d8307d8147d7f97d7de7d7c37d7a87d78d7,
        0xd7727d7587d73d7d7227d7087d6ee7d6d37d6b97d69f7d6857d66b7d6517d637,
        0x7d61d7d6037d5ea7d5d07d5b67d59d7d5847d56a7d5517d5387d51f7d5067d4e,
        0xd7d4d47d4bb7d4a27d48a7d4717d4597d4407d4287d40f7d3f77d3df7d3c77d3,
        0xaf7d3977d37f7d3677d34f7d3387d3207d3087d2f17d2d97d2c27d2ab7d2937d,
        0x27c7d2657d24e7d2377d2207d2097d1f37d1dc7d1c57d1af7d1987d1827d16b7,
        0xd1557d13e7d1287d1127d0fc7d0e67d0d07d0ba7d0a47d08e7d0797d0637d04d,
        0x7d0387d0227d00d7cff77cfe27cfcd7cfb87cfa37cf8d7cf787cf637cf4f7cf3,
        0xa7cf257cf107cefc7cee77ced27cebe7cea97ce957ce817ce6c7ce587ce447ce,
        0x307ce1c7ce087cdf47cde07cdcc7cdb87cda57cd917cd7d7cd6a7cd567cd437c,
        0xd307cd1c7cd097ccf67cce27cccf7ccbc7cca97cc967cc837cc717cc5e7cc4b7,
        0xcc387cc267cc137cc007cbee7cbdc7cbc97cbb77cba57cb927cb807cb6e7cb5c,
        0x7cb4a7cb387cb267cb147cb027caf07cadf7cacd7cabb7caaa7ca987ca877ca7,
        0x57ca647ca537ca417ca307ca1f7ca0e7c9fd7c9ec7c9db7c9ca7c9b97c9a87c9,
        0x977c9867c9767c9657c9547c9447c9337c9237c9137c9027c8f27c8e27c8d17c,
        0x8c17c8b17c8a17c8917c8817c8717c8617c8517c8417c8327c8227c8127c8037,
        0xc7f37c7e37c7d47c7c47c7b57c7a67c7967c7877c7787c7697c75a7c74a7c73b,
        0x7c72c7c71d7c70f7c7007c6f17c6e27c6d37c6c57c6b67c6a77c6997c68a7c67,
        0xc7c66d7c65f7c6517c6427c6347c6267c6187c60a7c5fb7c5ed7c5df7c5d17c5,
        0xc47c5b67c5a87c59a7c58c7c57f7c5717c5637c5567c5487c53b7c52d7c5207c,
        0x5127c5057c4f87c4eb7c4dd7c4d07c4c37c4b67c4a97c49c7c48f7c4827c4757,
        0xc4687c45c7c44f7c4427c4367c4297c41c7c4107c4037c3f77c3ea7c3de7c3d2,
        0x7c3c57c3b97c3ad7c3a17c3957c3887c37c7c3707c3647c3587c34c7c3417c33,
        0x57c3297c31d7c3127c3067c2fa7c2ef7c2e37c2d87c2cc7c2c17c2b57c2aa7c2,
        0x9f7c2937c2887c27d7c2727c2677c25c7c2517c2467c23b7c2307c2257c21a7c,
        0x20f7c2047c1fa7c1ef7c1e47c1da7c1cf7c1c47c1ba7c1b07c1a57c19b7c1907,
        0xc1867c17c7c1727c1677c15d7c1537c1497c13f7c1357c12b7c1217c1177c10d,
        0x7c1037c0fa7c0f07c0e67c0dd7c0d37c0c97c0c07c0b67c0ad7c0a37c09a7c09,
        0x17c0877c07e7c0757c06b7c0627c0597c0507c0477c03e7c0357c02c7c0237c0,
        0x1a7c0117c0087c0007bff77bfee7bfe67bfdd7bfd47bfcc7bfc37bfbb7bfb27b,
        0xfaa7bfa27bf997bf917bf897bf817bf787bf707bf687bf607bf587bf507bf487,
        0xbf407bf387bf307bf297bf217bf197bf117bf0a7bf027befb7bef37beeb7bee4,
        0x7bedd7bed57bece7bec67bebf7beb87beb17bea97bea27be9b7be947be8d7be8,
        0x67be7f7be787be717be6a7be647be5d7be567be4f7be497be427be3c7be357be,
        0x2e7be287be217be1b7be157be0e7be087be027bdfc7bdf57bdef7bde97bde37b,
        0xddd7bdd77bdd17bdcb7bdc57bdbf7bdb97bdb47bdae7bda87bda27bd9d7bd977,
        0xbd927bd8c7bd877bd817bd7c7bd767bd717bd6c7bd667bd617bd5c7bd577bd52,
        0x7bd4d7bd487bd437bd3e7bd397bd347bd2f7bd2a7bd257bd217bd1c7bd177bd1,
        0x37bd0e7bd097bd057bd007bcfc7bcf77bcf37bcef7bcea7bce67bce27bcde7bc,
        0xda7bcd67bcd17bccd7bcc97bcc57bcc27bcbe7bcba7bcb67bcb27bcaf7bcab7b,
        0xca77bca47bca07bc9c7bc997bc957bc927bc8f7bc8b7bc887bc857bc817bc7e7,
        0xbc7b7bc787bc757bc727bc6f7bc6c7bc697bc667bc637bc607bc5e7bc5b7bc58,
        0x7bc567bc537bc507bc4e7bc4b7bc497bc477bc447bc427bc407bc3d7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc257bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc147bc137bc127bc117bc107b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc097bc087bc077bc067bc057bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83fff83ffb83ff283fe583fd383fbe83fa483f8783f6583f3f83f1583ee783eb,
        0x683e8183e4883e0c83dcd83d8a83d4483cfb83caf83c6083c0f83bbb83b6483b,
        0x0c83ab083a53839f4839928392f838cb83864837fc8379383728836bc8364f83,
        0x5e18357283502834918341f833ad8333a832c683252831de83169830f48307e8,
        0x300982f9382f1d82ea782e3182dbb82d4582ccf82c5982be482b6e82af982a84,
        0x82a0f8299a82926828b28283e827cb82758826e582673826018258f8251e824a,
        0xe8243e823ce8235f822f08228282214821a78213a820ce8206281ff781f8c81f,
        0x2281eb881e4f81de681d7e81d1681caf81c4981be381b7d81b1881ab481a5081,
        0x9ec8198981927818c58186481803817a381743816e48168581626815c98156b8,
        0x150f814b281457813fb813a181346812ed812938123a811e28118a81133810dc,
        0x810858102f80fda80f8580f3080edc80e8880e3580de280d8f80d3d80cec80c9,
        0xb80c4a80bfa80baa80b5a80b0b80abc80a6e80a20809d38098680939808ed808,
        0xa1808558080a807c0807758072b806e2806988064f80607805bf805778052f80,
        0x4e8804a28045b80415803cf8038a8034580300802bc8027880234801f1801ad8,
        0x016b80128800e6800a480063800227ffe17ffa07ff607ff207fee07fea07fe61,
        0x7fe227fde47fda67fd687fd2a7fcec7fcaf7fc727fc367fbf97fbbd7fb817fb4,
        0x67fb0b7fad07fa957fa5a7fa207f9e67f9ac7f9737f9397f9007f8c87f88f7f8,
        0x577f81f7f7e77f7af7f7787f7417f70a7f6d37f69d7f6677f6317f5fb7f5c67f,
        0x5907f55b7f5267f4f27f4bd7f4897f4557f4217f3ee7f3ba7f3877f3547f3217,
        0xf2ef7f2bc7f28a7f2587f2267f1f57f1c37f1927f1617f1307f1007f0cf7f09f,
        0x7f06f7f03f7f00f7efe07efb07ef817ef527ef247eef57eec67ee987ee6a7ee3,
        0xc7ee0e7ede17edb37ed867ed597ed2c7ecff7ecd37eca67ec7a7ec4e7ec227eb,
        0xf67ebcb7eb9f7eb747eb497eb1e7eaf37eac87ea9e7ea747ea497ea1f7e9f57e,
        0x9cc7e9a27e9787e94f7e9267e8fd7e8d47e8ab7e8837e85a7e8327e80a7e7e17,
        0xe7ba7e7927e76a7e7437e71b7e6f47e6cd7e6a67e67f7e6587e6327e60b7e5e5,
        0x7e5bf7e5997e5737e54d7e5277e5027e4dc7e4b77e4927e46d7e4487e4237e3f,
        0xe7e3da7e3b57e3917e36d7e3497e3257e3017e2dd7e2b97e2967e2727e24f7e2,
        0x2c7e2097e1e67e1c37e1a07e17e7e15b7e1397e1177e0f47e0d27e0b07e08f7e,
        0x06d7e04b7e02a7e0087dfe77dfc67dfa57df847df637df427df217df007dee07,
        0xdec07de9f7de7f7de5f7de3f7de1f7ddff7dde07ddc07dda07dd817dd627dd42,
        0x7dd237dd047dce57dcc77dca87dc897dc6b7dc4c7dc2e7dc0f7dbf17dbd37dbb,
        0x57db977db797db5c7db3e7db207db037dae57dac87daab7da8e7da717da547da,
        0x377da1a7d9fd7d9e17d9c47d9a87d98b7d96f7d9537d9377d91b7d8ff7d8e37d,
        0x8c77d8ab7d8907d8747d8597d83d7d8227d8077d7ec7d7d17d7b67d79b7d7807,
        0xd7657d74a7d7307d7157d6fb7d6e07d6c67d6ac7d6927d6787d65e7d6447d62a,
        0x7d6107d5f67d5dd7d5c37d5aa7d5907d5777d55e7d5447d52b7d5127d4f97d4e,
        0x07d4c87d4af7d4967d47d7d4657d44c7d4347d41c7d4037d3eb7d3d37d3bb7d3,
        0xa37d38b7d3737d35b7d3437d32c7d3147d2fd7d2e57d2ce7d2b67d29f7d2887d,
        0x2717d25a7d2437d22c7d2157d1fe7d1e77d1d07d1ba7d1a37d18d7d1767d1607,
        0xd14a7d1337d11d7d1077d0f17d0db7d0c57d0af7d0997d0837d06e7d0587d043,
        0x7d02d7d0187d0027cfed7cfd87cfc27cfad7cf987cf837cf6e7cf597cf447cf2,
        0xf7cf1b7cf067cef17cedd7cec87ceb47ce9f7ce8b7ce777ce627ce4e7ce3a7ce,
        0x267ce127cdfe7cdea7cdd67cdc27cdaf7cd9b7cd877cd747cd607cd4d7cd397c,
        0xd267cd137ccff7ccec7ccd97ccc67ccb37cca07cc8d7cc7a7cc677cc547cc427,
        0xcc2f7cc1c7cc0a7cbf77cbe57cbd27cbc07cbae7cb9b7cb897cb777cb657cb53,
        0x7cb417cb2f7cb1d7cb0b7caf97cae87cad67cac47cab37caa17ca907ca7e7ca6,
        0xd7ca5b7ca4a7ca397ca287ca167ca057c9f47c9e37c9d27c9c17c9b07c9a07c9,
        0x8f7c97e7c96d7c95d7c94c7c93c7c92b7c91b7c90a7c8fa7c8ea7c8d97c8c97c,
        0x8b97c8a97c8997c8897c8797c8697c8597c8497c8397c82a7c81a7c80a7c7fb7,
        0xc7eb7c7dc7c7cc7c7bd7c7ad7c79e7c78f7c77f7c7707c7617c7527c7437c734,
        0x7c7257c7167c7077c6f87c6e97c6db7c6cc7c6bd7c6af7c6a07c6927c6837c67,
        0x57c6667c6587c6497c63b7c62d7c61f7c6117c6037c5f47c5e67c5d87c5cb7c5,
        0xbd7c5af7c5a17c5937c5857c5787c56a7c55d7c54f7c5417c5347c5277c5197c,
        0x50c7c4ff7c4f17c4e47c4d77c4ca7c4bd7c4b07c4a37c4967c4897c47c7c46f7,
        0xc4627c4557c4497c43c7c42f7c4237c4167c40a7c3fd7c3f17c3e47c3d87c3cb,
        0x7c3bf7c3b37c3a77c39b7c38e7c3827c3767c36a7c35e7c3527c3477c33b7c32,
        0xf7c3237c3177c30c7c3007c2f47c2e97c2dd7c2d27c2c67c2bb7c2b07c2a47c2,
        0x997c28e7c2837c2777c26c7c2617c2567c24b7c2407c2357c22a7c21f7c2147c,
        0x20a7c1ff7c1f47c1ea7c1df7c1d47c1ca7c1bf7c1b57c1aa7c1a07c1967c18b7,
        0xc1817c1777c16c7c1627c1587c14e7c1447c13a7c1307c1267c11c7c1127c108,
        0x7c0ff7c0f57c0eb7c0e17c0d87c0ce7c0c57c0bb7c0b17c0a87c09f7c0957c08,
        0xc7c0837c0797c0707c0677c05e7c0557c04b7c0427c0397c0307c0277c01f7c0,
        0x167c00d7c0047bffb7bff37bfea7bfe17bfd97bfd07bfc87bfbf7bfb77bfae7b,
        0xfa67bf9e7bf957bf8d7bf857bf7d7bf747bf6c7bf647bf5c7bf547bf4c7bf447,
        0xbf3c7bf347bf2d7bf257bf1d7bf157bf0e7bf067befe7bef77beef7bee87bee0,
        0x7bed97bed17beca7bec37bebc7beb47bead7bea67be9f7be987be917be8a7be8,
        0x37be7c7be757be6e7be677be607be597be537be4c7be457be3f7be387be327be,
        0x2b7be257be1e7be187be127be0b7be057bdff7bdf87bdf27bdec7bde67bde07b,
        0xdda7bdd47bdce7bdc87bdc27bdbc7bdb77bdb17bdab7bda57bda07bd9a7bd947,
        0xbd8f7bd897bd847bd7e7bd797bd747bd6e7bd697bd647bd5f7bd597bd547bd4f,
        0x7bd4a7bd457bd407bd3b7bd367bd317bd2d7bd287bd237bd1e7bd1a7bd157bd1,
        0x07bd0c7bd077bd037bcfe7bcfa7bcf57bcf17bced7bce87bce47bce07bcdc7bc,
        0xd87bcd47bccf7bccb7bcc77bcc47bcc07bcbc7bcb87bcb47bcb07bcad7bca97b,
        0xca57bca27bc9e7bc9b7bc977bc947bc907bc8d7bc8a7bc867bc837bc807bc7d7,
        0xbc7a7bc767bc737bc707bc6d7bc6a7bc687bc657bc627bc5f7bc5c7bc5a7bc57,
        0x7bc547bc527bc4f7bc4d7bc4a7bc487bc457bc437bc417bc3e7bc3c7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc247bc237bc217bc,
        0x1f7bc1e7bc1c7bc1b7bc197bc187bc167bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 240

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
        checkHeight grid (reachTick 207 240) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 240 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 240 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P240
