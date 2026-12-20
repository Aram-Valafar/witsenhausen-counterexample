import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P242

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000847fe847f9847f1847e5847d5847c3847ad847948477884758847358471,
        0x0846e7846bc8468d8465c84628845f1845b88457c8453e844fd844ba84475844,
        0x2e843e5843998434c842fd842ac8425a84206841b18415a84102840a88404d83,
        0xff183f9483f3683ed783e7783e1783db583d5383cf083c8d83c2983bc483b5f8,
        0x3af983a9383a2d839c783960838f9838928382a837c38375b836f48368c83624,
        0x835bd83555834ee834868341f833b883351832ea832838321d831b683150830e,
        0xb830858302082fbb82f5682ef282e8e82e2a82dc682d6382d0182c9e82c3c82b,
        0xdb82b7982b1982ab882a58829f8829998293a828db8287d8281f827c28276582,
        0x709826ac82651825f68259b82540824e68248d82433823da823828232a822d38,
        0x227b82225821ce8217982123820ce820798202581fd181f7e81f2b81ed881e86,
        0x81e3481de281d9181d4181cf081ca081c5181c0281bb381b6581b1781ac981a7,
        0xc81a2f819e2819968194b818ff818b4818698181f817d58178c81742816f9816,
        0xb18166981621815d9815928154b81505814be8147981433813ee813a98136481,
        0x320812dc812988125581212811cf8118d8114b81109810c88108781046810058,
        0x0fc580f8580f4580f0680ec780e8880e4980e0b80dcd80d8f80d5180d1480cd7,
        0x80c9b80c5e80c2280be680bab80b6f80b3480af980abf80a8480a4a80a10809d,
        0x78099d809648092b808f3808ba808828084a80813807db807a48076d80736807,
        0x00806c9806938065d80628805f2805bd80588805538051f804ea804b68048280,
        0x44f8041b803e8803b5803828034f8031c802ea802b8802868025480223801f28,
        0x01c08018f8015f8012e800fe800ce8009e8006e8003e8000f7ffdf7ffb07ff81,
        0x7ff527ff247fef57fec77fe997fe6b7fe3e7fe107fde37fdb57fd887fd5c7fd2,
        0xf7fd027fcd67fcaa7fc7e7fc527fc267fbfa7fbcf7fba47fb797fb4e7fb237fa,
        0xf87face7faa37fa797fa4f7fa257f9fb7f9d27f9a87f97f7f9567f92d7f9047f,
        0x8db7f8b37f88a7f8627f83a7f8127f7ea7f7c27f79a7f7737f74c7f7247f6fd7,
        0xf6d67f6b07f6897f6627f63c7f6167f5ef7f5c97f5a37f57e7f5587f5327f50d,
        0x7f4e87f4c37f49e7f4797f4547f42f7f40b7f3e67f3c27f39e7f37a7f3567f33,
        0x27f30e7f2ea7f2c77f2a47f2807f25d7f23a7f2177f1f47f1d27f1af7f18d7f1,
        0x6a7f1487f1267f1047f0e27f0c07f09e7f07d7f05b7f03a7f0187eff77efd67e,
        0xfb57ef947ef747ef537ef327ef127eef17eed17eeb17ee917ee717ee517ee317,
        0xee127edf27edd37edb37ed947ed757ed567ed377ed187ecf97ecda7ecbb7ec9d,
        0x7ec7e7ec607ec427ec247ec067ebe87ebca7ebac7eb8e7eb707eb537eb357eb1,
        0x87eafb7eade7eac07eaa37ea877ea6a7ea4d7ea307ea147e9f77e9db7e9be7e9,
        0xa27e9867e96a7e94e7e9327e9167e8fa7e8df7e8c37e8a77e88c7e8717e8557e,
        0x83a7e81f7e8047e7e97e7ce7e7b37e7997e77e7e7637e7497e72e7e7147e6fa7,
        0xe6e07e6c57e6ab7e6917e6777e65e7e6447e62a7e6117e5f77e5de7e5c47e5ab,
        0x7e5927e5787e55f7e5467e52d7e5147e4fc7e4e37e4ca7e4b27e4997e4817e46,
        0x87e4507e4387e41f7e4077e3ef7e3d77e3bf7e3a77e3907e3787e3607e3497e3,
        0x317e31a7e3027e2eb7e2d47e2bd7e2a57e28e7e2777e2607e24a7e2337e21c7e,
        0x2057e1ef7e1d87e1c27e1ab7e1957e17f7e1687e1527e13c7e1267e1107e0fa7,
        0xe0e47e0ce7e0b97e0a37e08d7e0787e0627e04d7e0377e0227e00d7dff87dfe2,
        0x7dfcd7dfb87dfa37df8e7df797df657df507df3b7df277df127defe7dee97ded,
        0x57dec07deac7de987de847de6f7de5b7de477de337de207de0c7ddf87dde47dd,
        0xd07ddbd7dda97dd967dd827dd6f7dd5c7dd487dd357dd227dd0f7dcfc7dce87d,
        0xcd67dcc37dcb07dc9d7dc8a7dc777dc657dc527dc407dc2d7dc1b7dc087dbf67,
        0xdbe37dbd17dbbf7dbad7db9b7db897db777db657db537db417db2f7db1d7db0c,
        0x7dafa7dae87dad77dac57dab47daa27da917da807da6f7da5d7da4c7da3b7da2,
        0xa7da197da087d9f77d9e67d9d57d9c57d9b47d9a37d9937d9827d9717d9617d9,
        0x507d9407d9307d91f7d90f7d8ff7d8ef7d8df7d8cf7d8be7d8ae7d89f7d88f7d,
        0x87f7d86f7d85f7d8507d8407d8307d8217d8117d8027d7f27d7e37d7d37d7c47,
        0xd7b57d7a67d7967d7877d7787d7697d75a7d74b7d73c7d72d7d71f7d7107d701,
        0x7d6f27d6e47d6d57d6c77d6b87d6aa7d69b7d68d7d67e7d6707d6627d6547d64,
        0x57d6377d6297d61b7d60d7d5ff7d5f17d5e37d5d67d5c87d5ba7d5ac7d59f7d5,
        0x917d5837d5767d5687d55b7d54d7d5407d5337d5257d5187d50b7d4fe7d4f17d,
        0x4e47d4d67d4c97d4bd7d4b07d4a37d4967d4897d47c7d4707d4637d4567d44a7,
        0xd43d7d4307d4247d4187d40b7d3ff7d3f27d3e67d3da7d3ce7d3c17d3b57d3a9,
        0x7d39d7d3917d3857d3797d36d7d3627d3567d34a7d33e7d3327d3277d31b7d31,
        0x07d3047d2f97d2ed7d2e27d2d67d2cb7d2c07d2b47d2a97d29e7d2937d2887d2,
        0x7c7d2717d2667d25b7d2517d2467d23b7d2307d2257d21a7d2107d2057d1fa7d,
        0x1f07d1e57d1db7d1d07d1c67d1bb7d1b17d1a77d19c7d1927d1887d17e7d1747,
        0xd16a7d1607d1557d14b7d1427d1387d12e7d1247d11a7d1107d1077d0fd7d0f3,
        0x7d0ea7d0e07d0d67d0cd7d0c47d0ba7d0b17d0a77d09e7d0957d08b7d0827d07,
        0x97d0707d0677d05e7d0557d04c7d0437d03a7d0317d0287d01f7d0167d00e7d0,
        0x057cffc7cff47cfeb7cfe37cfda7cfd27cfc97cfc17cfb87cfb07cfa87cf9f7c,
        0xf977cf8f7cf877cf7f7cf777cf6f7cf677cf5f7cf577cf4f7cf477cf3f7cf377,
        0xcf2f7cf287cf207cf187cf117cf097cf027cefa7cef37ceeb7cee47cedc7ced5,
        0x7cece7cec77cebf7ceb87ceb17ceaa7cea37ce9c7ce957ce8e7ce877ce807ce7,
        0x97ce727ce6c7ce657ce5e7ce577ce517ce4a7ce447ce3d7ce377ce307ce2a7ce,
        0x237ce1d7ce177ce107ce0a7ce047cdfe7cdf77cdf17cdeb7cde57cddf7cdd97c,
        0xdd37cdcd7cdc87cdc27cdbc7cdb67cdb17cdab7cda57cda07cd9a7cd957cd8f7,
        0xcd8a7cd847cd7f7cd797cd747cd6f7cd6a7cd647cd5f7cd5a7cd557cd507cd4b,
        0x7cd467cd417cd3c7cd377cd327cd2e7cd297cd247cd1f7cd1b7cd167cd127cd0,
        0xd7cd097cd047cd007ccfb7ccf77ccf37ccee7ccea7cce67cce27ccdd7ccd97cc,
        0xd57ccd17cccd7ccc97ccc57ccc27ccbe7ccba7ccb67ccb27ccaf7ccab7cca77c,
        0xca47cca07cc9d7cc997cc967cc927cc8f7cc8c7cc887cc857cc827cc7f7cc7c7,
        0xcc797cc767cc737cc707cc6d7cc6a7cc677cc647cc617cc5f7cc5c7cc597cc56,
        0x7cc547cc517cc4f7cc4c7cc4a7cc477cc457cc437cc407cc3e7cc3c7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc267cc257cc237cc217cc,
        0x207cc1e7cc1c7cc1b7cc197cc187cc177cc157cc147cc137cc127cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x847ff847fc847f5847eb847dd847cc847b8847a084786847688474784723846f,
        0xc846d1846a484674846428460c845d48459a8455d8451d844dc8449884451844,
        0x09843bf8437384325842d58428384230841db841858412e840d58407b8401f83,
        0xfc383f6583f0783ea783e4783de683d8483d2183cbe83c5a83bf683b9183b2c8,
        0x3ac683a60839fa839938392c838c58385e837f68378f83727836c083658835f0,
        0x8358983521834ba83452833eb833848331d832b683250831e9831838311d830b,
        0x88305282fed82f8882f2482ebf82e5c82df882d9582d3282ccf82c6d82c0b82b,
        0xaa82b4982ae882a8882a28829c8829698290a828ac8284e827f1827938273782,
        0x6da8267e82623825c88256d82513824b98246082407823ae82356822fe822a78,
        0x2250821f9821a38214e820f8820a38204f81ffb81fa781f5481f0181eaf81e5d,
        0x81e0b81dba81d6981d1881cc881c7981c2981bda81b8c81b3e81af081aa281a5,
        0x581a09819bc8197081925818da8188f81844817fa817b0817678171e816d5816,
        0x8d81645815fd815b58156e81528814e18149b8145681410813cb813868134281,
        0x2fe812ba8127781234811f1811ae8116c8112a810e8810a7810668102580fe58,
        0x0fa580f6580f2580ee680ea780e6880e2a80dec80dae80d7080d3380cf680cb9,
        0x80c7c80c4080c0480bc880b8d80b5280b1780adc80aa180a6780a2d809f4809b,
        0xa80981809488090f808d78089e808668082e807f7807c080788807528071b806,
        0xe4806ae80678806438060d805d8805a38056e8053980505804d08049c8046880,
        0x43580401803ce8039b803688033680303802d18029f8026d8023c8020a801d98,
        0x01a8801778014680116800e6800b58008680056800267fff77ffc87ff997ff6a,
        0x7ff3b7ff0d7fede7feb07fe827fe547fe277fdf97fdcc7fd9f7fd727fd457fd1,
        0x97fcec7fcc07fc947fc687fc3c7fc107fbe57fbb97fb8e7fb637fb387fb0e7fa,
        0xe37fab97fa8e7fa647fa3a7fa107f9e77f9bd7f9947f96b7f9417f9187f8f07f,
        0x8c77f89e7f8767f84e7f8267f7fe7f7d67f7ae7f7877f75f7f7387f7117f6ea7,
        0xf6c37f69c7f6767f64f7f6297f6027f5dc7f5b67f5917f56b7f5457f5207f4fa,
        0x7f4d57f4b07f48b7f4667f4417f41d7f3f87f3d47f3b07f38c7f3687f3447f32,
        0x07f2fc7f2d97f2b57f2927f26f7f24c7f2297f2067f1e37f1c07f19e7f17b7f1,
        0x597f1377f1157f0f37f0d17f0af7f08d7f06c7f04a7f0297f0087efe77efc67e,
        0xfa57ef847ef637ef437ef227ef027eee17eec17eea17ee817ee617ee417ee217,
        0xee027ede27edc37eda37ed847ed657ed467ed277ed087ece97eccb7ecac7ec8e,
        0x7ec6f7ec517ec337ec157ebf77ebd97ebbb7eb9d7eb7f7eb627eb447eb277eb0,
        0x97eaec7eacf7eab27ea957ea787ea5b7ea3f7ea227ea057e9e97e9cc7e9b07e9,
        0x947e9787e95c7e9407e9247e9087e8ec7e8d17e8b57e89a7e87e7e8637e8487e,
        0x82d7e8117e7f67e7dc7e7c17e7a67e78b7e7717e7567e73c7e7217e7077e6ed7,
        0xe6d27e6b87e69e7e6847e66b7e6517e6377e61d7e6047e5ea7e5d17e5b87e59e,
        0x7e5857e56c7e5537e53a7e5217e5087e4ef7e4d77e4be7e4a57e48d7e4747e45,
        0xc7e4447e42c7e4137e3fb7e3e37e3cb7e3b37e39c7e3847e36c7e3557e33d7e3,
        0x257e30e7e2f77e2df7e2c87e2b17e29a7e2837e26c7e2557e23e7e2277e2117e,
        0x1fa7e1e37e1cd7e1b67e1a07e18a7e1737e15d7e1477e1317e11b7e1057e0ef7,
        0xe0d97e0c37e0ae7e0987e0837e06d7e0577e0427e02d7e0177e0027dfed7dfd8,
        0x7dfc37dfae7df997df847df6f7df5a7df467df317df1c7df087def37dedf7dec,
        0xa7deb67dea27de8e7de7a7de657de517de3d7de297de167de027ddee7ddda7dd,
        0xc77ddb37dd9f7dd8c7dd797dd657dd527dd3f7dd2b7dd187dd057dcf27dcdf7d,
        0xccc7dcb97dca67dc937dc817dc6e7dc5b7dc497dc367dc247dc117dbff7dbed7,
        0xdbda7dbc87dbb67dba47db927db807db6e7db5c7db4a7db387db267db157db03,
        0x7daf17dae07dace7dabd7daab7da9a7da887da777da667da557da447da337da2,
        0x17da107da007d9ef7d9de7d9cd7d9bc7d9ac7d99b7d98a7d97a7d9697d9597d9,
        0x487d9387d9287d9177d9077d8f77d8e77d8d77d8c77d8b67d8a77d8977d8877d,
        0x8777d8677d8577d8487d8387d8287d8197d8097d7fa7d7ea7d7db7d7cc7d7bd7,
        0xd7ad7d79e7d78f7d7807d7717d7627d7537d7447d7357d7267d7177d7097d6fa,
        0x7d6eb7d6dc7d6ce7d6bf7d6b17d6a27d6947d6867d6777d6697d65b7d64d7d63,
        0xe7d6307d6227d6147d6067d5f87d5ea7d5dc7d5cf7d5c17d5b37d5a57d5987d5,
        0x8a7d57d7d56f7d5627d5547d5477d5397d52c7d51f7d5127d5047d4f77d4ea7d,
        0x4dd7d4d07d4c37d4b67d4a97d49c7d48f7d4837d4767d4697d45c7d4507d4437,
        0xd4377d42a7d41e7d4117d4057d3f97d3ec7d3e07d3d47d3c87d3bb7d3af7d3a3,
        0x7d3977d38b7d37f7d3737d3677d35c7d3507d3447d3387d32d7d3217d3157d30,
        0xa7d2fe7d2f37d2e77d2dc7d2d17d2c57d2ba7d2af7d2a37d2987d28d7d2827d2,
        0x777d26c7d2617d2567d24b7d2407d2357d22b7d2207d2157d20a7d2007d1f57d,
        0x1eb7d1e07d1d67d1cb7d1c17d1b67d1ac7d1a27d1977d18d7d1837d1797d16f7,
        0xd1657d15a7d1507d1477d13d7d1337d1297d11f7d1157d10b7d1027d0f87d0ee,
        0x7d0e57d0db7d0d27d0c87d0bf7d0b57d0ac7d0a37d0997d0907d0877d07e7d07,
        0x47d06b7d0627d0597d0507d0477d03e7d0357d02d7d0247d01b7d0127d0097d0,
        0x017cff87cfef7cfe77cfde7cfd67cfcd7cfc57cfbd7cfb47cfac7cfa47cf9b7c,
        0xf937cf8b7cf837cf7b7cf737cf6b7cf637cf5b7cf537cf4b7cf437cf3b7cf337,
        0xcf2c7cf247cf1c7cf157cf0d7cf057cefe7cef67ceef7cee87cee07ced97ced2,
        0x7ceca7cec37cebc7ceb57cead7cea67ce9f7ce987ce917ce8a7ce837ce7d7ce7,
        0x67ce6f7ce687ce617ce5b7ce547ce4d7ce477ce407ce3a7ce337ce2d7ce267ce,
        0x207ce1a7ce137ce0d7ce077ce017cdfb7cdf47cdee7cde87cde27cddc7cdd67c,
        0xdd07cdcb7cdc57cdbf7cdb97cdb37cdae7cda87cda27cd9d7cd977cd927cd8c7,
        0xcd877cd827cd7c7cd777cd727cd6c7cd677cd627cd5d7cd587cd537cd4d7cd48,
        0x7cd447cd3f7cd3a7cd357cd307cd2b7cd267cd227cd1d7cd187cd147cd0f7cd0,
        0xb7cd067cd027ccfd7ccf97ccf57ccf07ccec7cce87cce47cce07ccdb7ccd77cc,
        0xd37cccf7cccb7ccc77ccc37ccc07ccbc7ccb87ccb47ccb17ccad7cca97cca67c,
        0xca27cc9f7cc9b7cc987cc947cc917cc8d7cc8a7cc877cc847cc807cc7d7cc7a7,
        0xcc777cc747cc717cc6e7cc6b7cc687cc657cc637cc607cc5d7cc5a7cc587cc55,
        0x7cc537cc507cc4e7cc4b7cc497cc467cc447cc427cc3f7cc3d7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc277cc257cc247cc227cc207cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc177cc167cc157cc137cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 242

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
        checkHeight grid (reachTick 211 242) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 242 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 242 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P242
