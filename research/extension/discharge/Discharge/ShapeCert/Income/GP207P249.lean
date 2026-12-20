import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863f7863dd863b2863778632b862d086265861ee86168860d68603885f9,
        0x085edf85e2485d6085c9785bc685af185a178593885856857728568b855a2854,
        0xb8853cd852e1851f68510a8501e84f3484e4a84d6184c7a84b9384aaf849cc84,
        0x8ea8480b8472d84651845778449f843c9842f584223841548408683fba83ef18,
        0x3e2983d6483ca183bdf83b2083a63839a7838ee8383783782836ce8361c8356d,
        0x834bf8341383368832c08321983174830d08302f82f8e82ef082e5382db882d1,
        0xe82c8582bef82b5982ac582a33829a28291282884827f78276b826e082657825,
        0xcf82549824c38243f823bc8233a822b982239821bb8213d820c18204581fcb81,
        0xf5281eda81e6281dec81d7781d0281c8f81c1c81bab81b3a81aca81a5b819ed8,
        0x198081914818a88183d817d38176a817028169a81633815cd8156881503814a0,
        0x8143c813da8137881317812b781257811f8811998113c810de810828102680fc,
        0xb80f7080f1680ebc80e6480e0b80db380d5c80d0680caf80c5a80c0580bb080b,
        0x5c80b0980ab680a6480a12809c08096f8091f808cf8087f80830807e28079480,
        0x746806f9806ac8066080614805c88057d80533804e98049f804568040d803c48,
        0x037c80334802ed802a68025f80219801d38018e8014980104800c08007b80038,
        0x7fff57ffb27ff6f7ff2d7feeb7fea97fe687fe277fde67fda67fd667fd267fce,
        0x77fca87fc697fc2b7fbed7fbaf7fb717fb347faf77faba7fa7e7fa427fa067f9,
        0xcb7f98f7f9557f91a7f8df7f8a57f86b7f8327f7f87f7bf7f7877f74e7f7167f,
        0x6de7f6a67f66e7f6377f6007f5c97f5927f55c7f5267f4f07f4bb7f4857f4507,
        0xf41b7f3e67f3b27f37e7f3497f3167f2e27f2af7f27b7f2487f2167f1e37f1b1,
        0x7f17f7f14d7f11b7f0ea7f0b87f0877f0567f0267eff57efc57ef957ef657ef3,
        0x57ef057eed67eea77ee787ee497ee1a7edec7edbe7ed907ed627ed347ed067ec,
        0xd97ecac7ec7f7ec527ec257ebf97ebcc7eba07eb747eb487eb1d7eaf17eac67e,
        0xa9b7ea707ea457ea1a7e9f07e9c57e99b7e9717e9477e91d7e8f37e8ca7e8a17,
        0xe8777e84e7e8267e7fd7e7d47e7ac7e7837e75b7e7337e70b7e6e47e6bc7e695,
        0x7e66d7e6467e61f7e5f87e5d17e5ab7e5847e55e7e5387e5127e4ec7e4c67e4a,
        0x07e47a7e4557e4307e40a7e3e57e3c07e39c7e3777e3527e32e7e30a7e2e57e2,
        0xc17e29d7e2797e2567e2327e20f7e1eb7e1c87e1a57e1827e15f7e13c7e1197e,
        0x0f77e0d47e0b27e0907e06e7e04c7e02a7e0087dfe67dfc57dfa37df827df617,
        0xdf3f7df1e7defd7dedd7debc7de9b7de7b7de5a7de3a7de1a7ddfa7ddda7ddba,
        0x7dd9a7dd7a7dd5b7dd3b7dd1c7dcfc7dcdd7dcbe7dc9f7dc807dc617dc427dc2,
        0x47dc057dbe77dbc87dbaa7db8c7db6e7db507db327db147daf67dad97dabb7da,
        0x9e7da807da637da467da297da0c7d9ef7d9d27d9b57d9997d97c7d9607d9437d,
        0x9277d90b7d8ef7d8d27d8b67d89b7d87f7d8637d8477d82c7d8107d7f57d7da7,
        0xd7be7d7a37d7887d76d7d7527d7377d71c7d7027d6e77d6cd7d6b27d6987d67d,
        0x7d6637d6497d62f7d6157d5fb7d5e17d5c77d5ae7d5947d57b7d5617d5487d52,
        0xe7d5157d4fc7d4e37d4ca7d4b17d4987d47f7d4667d44e7d4357d41d7d4047d3,
        0xec7d3d37d3bb7d3a37d38b7d3737d35b7d3437d32b7d3137d2fc7d2e47d2cc7d,
        0x2b57d29d7d2867d26f7d2577d2407d2297d2127d1fb7d1e47d1cd7d1b77d1a07,
        0xd1897d1737d15c7d1467d12f7d1197d1037d0ec7d0d67d0c07d0aa7d0947d07e,
        0x7d0687d0537d03d7d0277d0127cffc7cfe77cfd17cfbc7cfa77cf917cf7c7cf6,
        0x77cf527cf3d7cf287cf137cefe7ceea7ced57cec07ceac7ce977ce837ce6e7ce,
        0x5a7ce467ce327ce1d7ce097cdf57cde17cdcd7cdb97cda57cd927cd7e7cd6a7c,
        0xd577cd437cd307cd1c7cd097ccf57cce27cccf7ccbc7cca87cc957cc827cc6f7,
        0xcc5d7cc4a7cc377cc247cc117cbff7cbec7cbda7cbc77cbb57cba27cb907cb7e,
        0x7cb6b7cb597cb477cb357cb237cb117caff7caed7cadb7caca7cab87caa67ca9,
        0x57ca837ca727ca607ca4f7ca3d7ca2c7ca1b7ca0a7c9f87c9e77c9d67c9c57c9,
        0xb47c9a37c9927c9827c9717c9607c94f7c93f7c92e7c91e7c90d7c8fd7c8ec7c,
        0x8dc7c8cc7c8bb7c8ab7c89b7c88b7c87b7c86b7c85b7c84b7c83b7c82b7c81b7,
        0xc80c7c7fc7c7ec7c7dd7c7cd7c7be7c7ae7c79f7c78f7c7807c7717c7627c752,
        0x7c7437c7347c7257c7167c7077c6f87c6e97c6da7c6cc7c6bd7c6ae7c6a07c69,
        0x17c6827c6747c6657c6577c6497c63a7c62c7c61e7c60f7c6017c5f37c5e57c5,
        0xd77c5c97c5bb7c5ad7c59f7c5917c5847c5767c5687c55b7c54d7c53f7c5327c,
        0x5247c5177c5097c4fc7c4ef7c4e27c4d47c4c77c4ba7c4ad7c4a07c4937c4867,
        0xc4797c46c7c45f7c4527c4457c4397c42c7c41f7c4137c4067c3fa7c3ed7c3e1,
        0x7c3d47c3c87c3bc7c3af7c3a37c3977c38b7c37f7c3727c3667c35a7c34e7c34,
        0x37c3377c32b7c31f7c3137c3077c2fc7c2f07c2e57c2d97c2cd7c2c27c2b77c2,
        0xab7c2a07c2947c2897c27e7c2737c2687c25c7c2517c2467c23b7c2307c2257c,
        0x21a7c2107c2057c1fa7c1ef7c1e47c1da7c1cf7c1c57c1ba7c1b07c1a57c19b7,
        0xc1907c1867c17c7c1717c1677c15d7c1537c1497c13e7c1347c12a7c1207c117,
        0x7c10d7c1037c0f97c0ef7c0e57c0dc7c0d27c0c87c0bf7c0b57c0ac7c0a27c09,
        0x97c08f7c0867c07d7c0737c06a7c0617c0587c04f7c0467c03d7c0347c02b7c0,
        0x227c0197c0107c0077bffe7bff57bfed7bfe47bfdb7bfd37bfca7bfc27bfb97b,
        0xfb17bfa87bfa07bf977bf8f7bf877bf7f7bf767bf6e7bf667bf5e7bf567bf4e7,
        0xbf467bf3e7bf367bf2e7bf267bf1f7bf177bf0f7bf077bf007bef87bef17bee9,
        0x7bee27beda7bed37becb7bec47bebd7beb57beae7bea77bea07be997be927be8,
        0xb7be847be7d7be767be6f7be687be617be5a7be537be4d7be467be3f7be397be,
        0x327be2c7be257be1f7be187be127be0c7be057bdff7bdf97bdf37bdec7bde67b,
        0xde07bdda7bdd47bdce7bdc87bdc27bdbc7bdb77bdb17bdab7bda57bda07bd9a7,
        0xbd947bd8f7bd897bd847bd7e7bd797bd747bd6e7bd697bd647bd5e7bd597bd54,
        0x7bd4f7bd4a7bd457bd407bd3b7bd367bd317bd2c7bd277bd237bd1e7bd197bd1,
        0x47bd107bd0b7bd077bd027bcfe7bcf97bcf57bcf07bcec7bce87bce47bcdf7bc,
        0xdb7bcd77bcd37bccf7bccb7bcc77bcc37bcbf7bcbb7bcb77bcb37bcb07bcac7b,
        0xca87bca57bca17bc9d7bc9a7bc967bc937bc907bc8c7bc897bc867bc827bc7f7,
        0xbc7c7bc797bc767bc737bc707bc6d7bc6a7bc677bc647bc617bc5e7bc5c7bc59,
        0x7bc567bc547bc517bc4e7bc4c7bc497bc477bc457bc427bc407bc3e7bc3b7bc3,
        0x97bc377bc357bc337bc317bc2f7bc2d7bc2b7bc297bc277bc267bc247bc227bc,
        0x207bc1f7bc1d7bc1c7bc1a7bc197bc177bc167bc157bc137bc127bc117bc107b,
        0xc0f7bc0d7bc0c7bc0b7bc0a7bc0a7bc097bc087bc077bc067bc067bc057bc047,
        0xbc047bc037bc037bc027bc027bc017bc017bc017bc017bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x863fc863ea863c88639486350862fd8629b86229861aa8611f8608785fe485f3,
        0x785e8085dc185cfb85c2e85b5b85a83859a7858c6857e3856fe856168552c854,
        0x41853568526b8517f8509384fa884ebe84dd584ced84c0684b2084a3c8495a84,
        0x87a8479b846be845e38450a844338435e8428b841bb840ec8401f83f5583e8c8,
        0x3dc683d0183c3f83b7f83ac183a048394a83892837dc8372783675835c483515,
        0x83468833bd833148326c831c6831228307f82fde82f3f82ea182e0582d6a82cd,
        0x182c3a82ba482b0f82a7c829ea8295a828ca8283d827b0827258269b82613825,
        0x8c8250682481823fd8237a822f982279821fa8217c820ff820838200881f8e81,
        0xf1581e9e81e2781db181d3c81cc881c5581be381b7281b0281a9381a24819b68,
        0x194a818de81873818088179f81736816ce81667816008159b81536814d18146e,
        0x8140b813a981347812e78128781227811c88116a8110d810b08105480ff880f9,
        0xd80f4380ee980e9080e3780ddf80d8880d3180cda80c8580c2f80bdb80b8680b,
        0x3380adf80a8d80a3b809e98099880947808f7808a78085880809807bb8076d80,
        0x71f806d2806868063a805ee805a3805588050e804c48047a80431803e8803a08,
        0x035880310802c9802828023c801f6801b08016b80126800e28009d8005a80016,
        0x7ffd37ff907ff4e7ff0c7feca7fe887fe477fe067fdc67fd867fd467fd077fcc,
        0x77fc887fc4a7fc0c7fbce7fb907fb537fb157fad97fa9c7fa607fa247f9e87f9,
        0xad7f9727f9377f8fd7f8c27f8887f84f7f8157f7dc7f7a37f76a7f7327f6fa7f,
        0x6c27f68a7f6537f61b7f5e47f5ae7f5777f5417f50b7f4d57f4a07f46a7f4357,
        0xf4017f3cc7f3987f3637f32f7f2fc7f2c87f2957f2627f22f7f1fc7f1ca7f198,
        0x7f1667f1347f1027f0d17f0a07f06f7f03e7f00d7efdd7efad7ef7d7ef4d7ef1,
        0xd7eeee7eebe7ee8f7ee607ee327ee037edd57eda77ed797ed4b7ed1d7ecf07ec,
        0xc27ec957ec687ec3c7ec0f7ebe37ebb67eb8a7eb5e7eb337eb077eadc7eab07e,
        0xa857ea5a7ea2f7ea057e9da7e9b07e9867e95c7e9327e9087e8df7e8b57e88c7,
        0xe8637e83a7e8117e7e87e7c07e7987e76f7e7477e71f7e6f87e6d07e6a87e681,
        0x7e65a7e6337e60c7e5e57e5be7e5987e5717e54b7e5257e4ff7e4d97e4b37e48,
        0xd7e4687e4427e41d7e3f87e3d37e3ae7e3897e3657e3407e31c7e2f77e2d37e2,
        0xaf7e28b7e2687e2447e2207e1fd7e1da7e1b67e1937e1707e14d7e12b7e1087e,
        0x0e67e0c37e0a17e07f7e05d7e03b7e0197dff77dfd57dfb47df927df717df507,
        0xdf2f7df0e7deed7decc7deac7de8b7de6a7de4a7de2a7de0a7ddea7ddca7ddaa,
        0x7dd8a7dd6a7dd4b7dd2b7dd0c7dced7dcce7dcae7dc8f7dc717dc527dc337dc1,
        0x47dbf67dbd87dbb97db9b7db7d7db5f7db417db237db057dae87daca7daad7da,
        0x8f7da727da557da377da1a7d9fd7d9e17d9c47d9a77d98a7d96e7d9517d9357d,
        0x9197d8fd7d8e07d8c47d8a87d88d7d8717d8557d83a7d81e7d8037d7e77d7cc7,
        0xd7b17d7967d77b7d7607d7457d72a7d70f7d6f47d6da7d6bf7d6a57d68b7d670,
        0x7d6567d63c7d6227d6087d5ee7d5d47d5bb7d5a17d5877d56e7d5547d53b7d52,
        0x27d5097d4ef7d4d67d4bd7d4a47d48c7d4737d45a7d4417d4297d4107d3f87d3,
        0xe07d3c77d3af7d3977d37f7d3677d34f7d3377d31f7d3077d2f07d2d87d2c17d,
        0x2a97d2927d27a7d2637d24c7d2357d21e7d2077d1f07d1d97d1c27d1ab7d1957,
        0xd17e7d1677d1517d13a7d1247d10e7d0f77d0e17d0cb7d0b57d09f7d0897d073,
        0x7d05e7d0487d0327d01c7d0077cff17cfdc7cfc77cfb17cf9c7cf877cf727cf5,
        0xd7cf487cf337cf1e7cf097cef47cedf7cecb7ceb67cea27ce8d7ce797ce647ce,
        0x507ce3c7ce277ce137cdff7cdeb7cdd77cdc37cdaf7cd9c7cd887cd747cd607c,
        0xd4d7cd397cd267cd127ccff7ccec7ccd87ccc57ccb27cc9f7cc8c7cc797cc667,
        0xcc537cc407cc2d7cc1b7cc087cbf57cbe37cbd07cbbe7cbab7cb997cb877cb75,
        0x7cb627cb507cb3e7cb2c7cb1a7cb087caf67cae47cad37cac17caaf7ca9d7ca8,
        0xc7ca7a7ca697ca577ca467ca357ca237ca127ca017c9f07c9df7c9ce7c9bd7c9,
        0xac7c99b7c98a7c9797c9687c9587c9477c9367c9267c9157c9057c8f47c8e47c,
        0x8d47c8c37c8b37c8a37c8937c8837c8737c8637c8537c8437c8337c8237c8147,
        0xc8047c7f47c7e57c7d57c7c57c7b67c7a67c7977c7887c7787c7697c75a7c74b,
        0x7c73c7c72d7c71e7c70f7c7007c6f17c6e27c6d37c6c47c6b67c6a77c6987c68,
        0xa7c67b7c66d7c65e7c6507c6417c6337c6257c6177c6087c5fa7c5ec7c5de7c5,
        0xd07c5c27c5b47c5a67c5987c58b7c57d7c56f7c5617c5547c5467c5397c52b7c,
        0x51e7c5107c5037c4f57c4e87c4db7c4ce7c4c17c4b37c4a67c4997c48c7c47f7,
        0xc4727c4657c4597c44c7c43f7c4327c4267c4197c40c7c4007c3f37c3e77c3da,
        0x7c3ce7c3c27c3b57c3a97c39d7c3917c3857c3797c36c7c3607c3547c3487c33,
        0xd7c3317c3257c3197c30d7c3027c2f67c2ea7c2df7c2d37c2c87c2bc7c2b17c2,
        0xa57c29a7c28f7c2847c2787c26d7c2627c2577c24c7c2417c2367c22b7c2207c,
        0x2157c20a7c1ff7c1f57c1ea7c1df7c1d57c1ca7c1bf7c1b57c1aa7c1a07c1957,
        0xc18b7c1817c1767c16c7c1627c1587c14e7c1447c1397c12f7c1257c11b7c112,
        0x7c1087c0fe7c0f47c0ea7c0e17c0d77c0cd7c0c47c0ba7c0b17c0a77c09e7c09,
        0x47c08b7c0817c0787c06f7c0667c05c7c0537c04a7c0417c0387c02f7c0267c0,
        0x1d7c0147c00b7c0037bffa7bff17bfe87bfe07bfd77bfce7bfc67bfbd7bfb57b,
        0xfac7bfa47bf9c7bf937bf8b7bf837bf7b7bf727bf6a7bf627bf5a7bf527bf4a7,
        0xbf427bf3a7bf327bf2a7bf237bf1b7bf137bf0b7bf047befc7bef47beed7bee5,
        0x7bede7bed67becf7bec87bec07beb97beb27beab7bea37be9c7be957be8e7be8,
        0x77be807be797be727be6b7be647be5e7be577be507be497be437be3c7be367be,
        0x2f7be287be227be1c7be157be0f7be087be027bdfc7bdf67bdef7bde97bde37b,
        0xddd7bdd77bdd17bdcb7bdc57bdbf7bdba7bdb47bdae7bda87bda27bd9d7bd977,
        0xbd927bd8c7bd877bd817bd7c7bd767bd717bd6c7bd667bd617bd5c7bd577bd51,
        0x7bd4c7bd477bd427bd3d7bd387bd337bd2f7bd2a7bd257bd207bd1b7bd177bd1,
        0x27bd0d7bd097bd047bd007bcfb7bcf77bcf37bcee7bcea7bce67bce17bcdd7bc,
        0xd97bcd57bcd17bccd7bcc97bcc57bcc17bcbd7bcb97bcb57bcb27bcae7bcaa7b,
        0xca67bca37bc9f7bc9c7bc987bc957bc917bc8e7bc8b7bc877bc847bc817bc7e7,
        0xbc7a7bc777bc747bc717bc6e7bc6b7bc687bc657bc627bc607bc5d7bc5a7bc58,
        0x7bc557bc527bc507bc4d7bc4b7bc487bc467bc437bc417bc3f7bc3d7bc3a7bc3,
        0x87bc367bc347bc327bc307bc2e7bc2c7bc2a7bc287bc267bc257bc237bc217bc,
        0x207bc1e7bc1c7bc1b7bc197bc187bc177bc157bc147bc137bc117bc107bc0f7b,
        0xc0e7bc0d7bc0c7bc0b7bc0a7bc097bc087bc077bc077bc067bc057bc057bc047,
        0xbc037bc037bc027bc027bc027bc017bc017bc017bc007bc007bc007bc007bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 207 249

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
        checkHeight grid (reachTick 207 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 207 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 207 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP207P249
