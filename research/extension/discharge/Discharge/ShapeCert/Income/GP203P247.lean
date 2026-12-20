import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P247

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085bf585bd585b9f85b5585af785a8785a0385970858cd8581b8575c8569,
        0x2855bd854de853f685308852138511a8501c84f1a84e1684d1084c0984b00849,
        0xf7848ee847e6846de845d7844d2843ce842cd841cd840cf83fd383eda83de383,
        0xcee83bfc83b0d83a1f839358384d8376883685835a5834c8833ed833158323e8,
        0x316b8309a82fcc82f0082e3682d6f82caa82be782b2682a68829ac828f28283a,
        0x82784826d08261e8256f824c1824148236a822c28221b82177820d48203281f9,
        0x381ef581e5881dbd81d2481c8d81bf681b6281ace81a3d819ac8191d81890818,
        0x0381778816ef81666815df81559814d481451813ce8134d812cd8124e811d081,
        0x154810d88105d80fe480f6b80ef480e7d80e0780d9380d1f80cac80c3a80bc98,
        0x0b5980aea80a7c80a0e809a280936808cb80861807f78078f80727806c080659,
        0x805f48058f8052b804c78046580403803a180341802e18028180223801c58016,
        0x78010b800ae800537fff87ff9e7ff447feeb7fe927fe3a7fde37fd8c7fd357fc,
        0xe07fc8a7fc357fbe17fb8e7fb3a7fae87fa967fa447f9f37f9a27f9527f9027f,
        0x8b37f8647f8157f7c77f77a7f72d7f6e07f6947f6487f5fd7f5b27f5687f51e7,
        0xf4d47f48b7f4427f3fa7f3b27f36a7f3237f2dc7f2957f24f7f2097f1c47f17f,
        0x7f13a7f0f67f0b27f06e7f02b7efe87efa67ef637ef217eee07ee9f7ee5e7ee1,
        0xd7eddd7ed9d7ed5d7ed1e7ecdf7eca07ec627ec237ebe67eba87eb6b7eb2e7ea,
        0xf17eab57ea797ea3d7ea017e9c67e98b7e9507e9167e8dc7e8a27e8687e82f7e,
        0x7f67e7bd7e7847e74c7e7147e6dc7e6a47e66d7e6367e5ff7e5c87e5927e55b7,
        0xe5257e4f07e4ba7e4857e4507e41b7e3e67e3b27e37e7e34a7e3167e2e37e2b0,
        0x7e27c7e24a7e2177e1e47e1b27e1807e14e7e11d7e0eb7e0ba7e0897e0587e02,
        0x87dff77dfc77df977df677df377df087ded87dea97de7a7de4c7de1d7ddef7dd,
        0xc07dd927dd657dd377dd097dcdc7dcaf7dc827dc557dc287dbfc7dbcf7dba37d,
        0xb777db4c7db207daf47dac97da9e7da737da487da1d7d9f37d9c87d99e7d9747,
        0xd94a7d9207d8f77d8cd7d8a47d87a7d8517d8297d8007d7d77d7af7d7867d75e,
        0x7d7367d70e7d6e67d6bf7d6977d6707d6497d6227d5fb7d5d47d5ad7d5877d56,
        0x07d53a7d5147d4ee7d4c87d4a27d47d7d4577d4327d40c7d3e77d3c27d39d7d3,
        0x797d3547d3307d30b7d2e77d2c37d29f7d27b7d2577d2337d2107d1ec7d1c97d,
        0x1a67d1837d1607d13d7d11a7d0f77d0d57d0b37d0907d06e7d04c7d02a7d0087,
        0xcfe67cfc57cfa37cf827cf607cf3f7cf1e7cefd7cedc7cebb7ce9b7ce7a7ce59,
        0x7ce397ce197cdf97cdd87cdb87cd997cd797cd597cd3a7cd1a7ccfb7ccdb7ccb,
        0xc7cc9d7cc7e7cc5f7cc407cc217cc037cbe47cbc67cba77cb897cb6b7cb4d7cb,
        0x2f7cb117caf37cad67cab87ca9a7ca7d7ca607ca427ca257ca087c9eb7c9ce7c,
        0x9b17c9947c9787c95b7c93f7c9227c9067c8ea7c8ce7c8b17c8957c87a7c85e7,
        0xc8427c8267c80b7c7ef7c7d47c7b87c79d7c7827c7677c74c7c7317c7167c6fb,
        0x7c6e17c6c67c6ab7c6917c6767c65c7c6427c6287c60e7c5f47c5da7c5c07c5a,
        0x67c58c7c5737c5597c5407c5267c50d7c4f47c4da7c4c17c4a87c48f7c4767c4,
        0x5d7c4457c42c7c4137c3fb7c3e27c3ca7c3b17c3997c3817c3697c3517c3397c,
        0x3217c3097c2f17c2d97c2c27c2aa7c2937c27b7c2647c24c7c2357c21e7c2077,
        0xc1f07c1d97c1c27c1ab7c1947c17d7c1677c1507c1397c1237c10c7c0f67c0e0,
        0x7c0ca7c0b37c09d7c0877c0717c05b7c0457c0307c01a7c0047bfef7bfd97bfc,
        0x47bfae7bf997bf837bf6e7bf597bf447bf2f7bf1a7bf057bef07bedb7bec67be,
        0xb17be9d7be887be747be5f7be4b7be367be227be0e7bdfa7bde57bdd17bdbd7b,
        0xda97bd957bd817bd6e7bd5a7bd467bd337bd1f7bd0b7bcf87bce57bcd17bcbe7,
        0xbcab7bc977bc847bc717bc5e7bc4b7bc387bc257bc127bc007bbed7bbda7bbc8,
        0x7bbb57bba37bb907bb7e7bb6b7bb597bb477bb357bb227bb107bafe7baec7bad,
        0xa7bac87bab77baa57ba937ba817ba707ba5e7ba4d7ba3b7ba2a7ba187ba077b9,
        0xf67b9e47b9d37b9c27b9b17b9a07b98f7b97e7b96d7b95c7b94b7b93b7b92a7b,
        0x9197b9097b8f87b8e87b8d77b8c77b8b67b8a67b8967b8867b8767b8657b8557,
        0xb8457b8357b8257b8157b8067b7f67b7e67b7d67b7c77b7b77b7a87b7987b789,
        0x7b7797b76a7b75a7b74b7b73c7b72d7b71e7b70e7b6ff7b6f07b6e17b6d27b6c,
        0x47b6b57b6a67b6977b6887b67a7b66b7b65d7b64e7b6407b6317b6237b6147b6,
        0x067b5f87b5ea7b5db7b5cd7b5bf7b5b17b5a37b5957b5877b5797b56c7b55e7b,
        0x5507b5427b5357b5277b51a7b50c7b4ff7b4f17b4e47b4d67b4c97b4bc7b4af7,
        0xb4a17b4947b4877b47a7b46d7b4607b4537b4467b4397b42d7b4207b4137b406,
        0x7b3fa7b3ed7b3e17b3d47b3c87b3bb7b3af7b3a27b3967b38a7b37e7b3717b36,
        0x57b3597b34d7b3417b3357b3297b31d7b3117b3067b2fa7b2ee7b2e27b2d77b2,
        0xcb7b2c07b2b47b2a87b29d7b2927b2867b27b7b2707b2647b2597b24e7b2437b,
        0x2387b22d7b2227b2177b20c7b2017b1f67b1eb7b1e07b1d67b1cb7b1c07b1b67,
        0xb1ab7b1a07b1967b18b7b1817b1777b16c7b1627b1587b14d7b1437b1397b12f,
        0x7b1257b11b7b1117b1077b0fd7b0f37b0e97b0df7b0d67b0cc7b0c27b0b97b0a,
        0xf7b0a57b09c7b0927b0897b07f7b0767b06d7b0637b05a7b0517b0487b03f7b0,
        0x357b02c7b0237b01a7b0117b0087b0007aff77afee7afe57afdc7afd47afcb7a,
        0xfc27afba7afb17afa97afa07af987af8f7af877af7f7af767af6e7af667af5e7,
        0xaf567af4e7af467af3e7af367af2e7af267af1e7af167af0e7af077aeff7aef7,
        0x7aeef7aee87aee07aed97aed17aeca7aec27aebb7aeb47aeac7aea57ae9e7ae9,
        0x77ae907ae897ae817ae7a7ae737ae6c7ae667ae5f7ae587ae517ae4a7ae447ae,
        0x3d7ae367ae307ae297ae227ae1c7ae157ae0f7ae097ae027adfc7adf67adef7a,
        0xde97ade37addd7add77add17adcb7adc57adbf7adb97adb37adad7ada77ada27,
        0xad9c7ad967ad917ad8b7ad867ad807ad7b7ad757ad707ad6a7ad657ad607ad5a,
        0x7ad557ad507ad4b7ad467ad417ad3c7ad377ad327ad2d7ad287ad237ad1e7ad1,
        0xa7ad157ad107ad0c7ad077ad027acfe7acf97acf57acf07acec7ace87ace37ac,
        0xdf7acdb7acd77acd37accf7accb7acc77acc37acbf7acbb7acb77acb37acaf7a,
        0xcab7aca87aca47aca07ac9d7ac997ac967ac927ac8f7ac8b7ac887ac857ac817,
        0xac7e7ac7b7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac607ac5d7ac5b,
        0x7ac587ac557ac527ac507ac4d7ac4b7ac487ac467ac437ac417ac3f7ac3d7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85bfb85be585bba85b7a85b2685abf85a45859b98591e85874857bb856f68562,
        0x68554c854698537e8528c851958509a84f9a84e9784d9284c8b84b8384a7a849,
        0x71848698476184659845538444f8434c8424b8414d8405083f5583e5d83d6783,
        0xc7483b8383a95839a9838c0837da836f683614835368345a83380832a9831d48,
        0x31028303282f6582e9a82dd282d0b82c4782b8682ac782a098294e82895827de,
        0x8272a82677825c6825178246a823bf823168226e821c9821258208381fe281f4,
        0x381ea681e0a81d7081cd881c4181bac81b1881a85819f481964818d681849817,
        0xbd81733816aa816228159c81516814928140f8138e8130d8128d8120f8119281,
        0x1158109a8102080fa780f2f80eb880e4280dcd80d5980ce580c7380c0280b918,
        0x0b2180ab380a45809d88096c80900808968082c807c38075b806f38068c80626,
        0x805c18055d804f98049680434803d28037180311802b180252801f4801968013,
        0x9800dc80081800257ffcb7ff717ff177febe7fe667fe0e7fdb77fd607fd0a7fc,
        0xb57fc607fc0b7fbb77fb647fb117fabe7fa6d7fa1b7f9ca7f97a7f92a7f8da7f,
        0x88b7f83c7f7ee7f7a17f7537f7077f6ba7f66e7f6237f5d87f58d7f5437f4f97,
        0xf4af7f4667f41e7f3d67f38e7f3467f2ff7f2b87f2727f22c7f1e77f1a17f15d,
        0x7f1187f0d47f0907f04d7f00a7efc77ef847ef427ef017eebf7ee7e7ee3d7edf,
        0xd7edbd7ed7d7ed3d7ecfe7ecbf7ec817ec427ec047ebc77eb897eb4c7eb0f7ea,
        0xd37ea977ea5b7ea1f7e9e47e9a97e96e7e9337e8f97e8bf7e8857e84b7e8127e,
        0x7d97e7a07e7687e7307e6f87e6c07e6887e6517e61a7e5e37e5ad7e5767e5407,
        0xe50b7e4d57e4a07e46a7e4357e4017e3cc7e3987e3647e3307e2fd7e2c97e296,
        0x7e2637e2307e1fe7e1cb7e1997e1677e1367e1047e0d37e0a27e0717e0407e00,
        0xf7dfdf7dfaf7df7f7df4f7df1f7def07dec17de927de637de347de067ddd87dd,
        0xa97dd7b7dd4e7dd207dcf37dcc57dc987dc6b7dc3f7dc127dbe67dbb97db8d7d,
        0xb617db367db0a7dadf7dab37da887da5d7da337da087d9dd7d9b37d9897d95f7,
        0xd9357d90b7d8e27d8b87d88f7d8667d83d7d8147d7eb7d7c37d79a7d7727d74a,
        0x7d7227d6fa7d6d37d6ab7d6847d65c7d6357d60e7d5e77d5c17d59a7d5747d54,
        0xd7d5277d5017d4db7d4b57d48f7d46a7d4447d41f7d3fa7d3d57d3b07d38b7d3,
        0x667d3427d31d7d2f97d2d57d2b17d28d7d2697d2457d2227d1fe7d1db7d1b77d,
        0x1947d1717d14e7d12b7d1097d0e67d0c47d0a17d07f7d05d7d03b7d0197cff77,
        0xcfd57cfb47cf927cf717cf507cf2f7cf0d7ceed7cecc7ceab7ce8a7ce6a7ce49,
        0x7ce297ce097cde97cdc87cda97cd897cd697cd497cd2a7cd0a7cceb7cccc7cca,
        0xd7cc8d7cc6e7cc507cc317cc127cbf47cbd57cbb77cb987cb7a7cb5c7cb3e7cb,
        0x207cb027cae47cac77caa97ca8c7ca6e7ca517ca347ca167c9f97c9dc7c9c07c,
        0x9a37c9867c9697c94d7c9307c9147c8f87c8dc7c8bf7c8a37c8877c86c7c8507,
        0xc8347c8187c7fd7c7e17c7c67c7ab7c7907c7747c7597c73e7c7237c7097c6ee,
        0x7c6d37c6b97c69e7c6847c6697c64f7c6357c61b7c6017c5e77c5cd7c5b37c59,
        0x97c57f7c5667c54c7c5337c5197c5007c4e77c4ce7c4b57c49c7c4837c46a7c4,
        0x517c4387c4207c4077c3ee7c3d67c3be7c3a57c38d7c3757c35d7c3457c32d7c,
        0x3157c2fd7c2e57c2ce7c2b67c29e7c2877c26f7c2587c2417c2297c2127c1fb7,
        0xc1e47c1cd7c1b67c19f7c1897c1727c15b7c1457c12e7c1187c1017c0eb7c0d5,
        0x7c0be7c0a87c0927c07c7c0667c0507c03b7c0257c00f7bff97bfe47bfce7bfb,
        0x97bfa37bf8e7bf797bf647bf4e7bf397bf247bf0f7befa7bee57bed17bebc7be,
        0xa77be927be7e7be697be557be417be2c7be187be047bdef7bddb7bdc77bdb37b,
        0xd9f7bd8b7bd787bd647bd507bd3c7bd297bd157bd027bcee7bcdb7bcc77bcb47,
        0xbca17bc8e7bc7b7bc687bc557bc427bc2f7bc1c7bc097bbf67bbe47bbd17bbbe,
        0x7bbac7bb997bb877bb747bb627bb507bb3e7bb2b7bb197bb077baf57bae37bad,
        0x17babf7baae7ba9c7ba8a7ba797ba677ba557ba447ba327ba217ba107b9fe7b9,
        0xed7b9dc7b9cb7b9ba7b9a87b9977b9867b9767b9657b9547b9437b9327b9227b,
        0x9117b9007b8f07b8df7b8cf7b8bf7b8ae7b89e7b88e7b87e7b86d7b85d7b84d7,
        0xb83d7b82d7b81d7b80e7b7fe7b7ee7b7de7b7cf7b7bf7b7af7b7a07b7907b781,
        0x7b7717b7627b7537b7437b7347b7257b7167b7077b6f87b6e97b6da7b6cb7b6b,
        0xc7b6ad7b69f7b6907b6817b6727b6647b6557b6477b6387b62a7b61c7b60d7b5,
        0xff7b5f17b5e37b5d47b5c67b5b87b5aa7b59c7b58e7b5807b5737b5657b5577b,
        0x5497b53c7b52e7b5207b5137b5057b4f87b4ea7b4dd7b4d07b4c27b4b57b4a87,
        0xb49b7b48e7b4817b4747b4677b45a7b44d7b4407b4337b4267b41a7b40d7b400,
        0x7b3f47b3e77b3da7b3ce7b3c17b3b57b3a97b39c7b3907b3847b3787b36b7b35,
        0xf7b3537b3477b33b7b32f7b3237b3177b30c7b3007b2f47b2e87b2dd7b2d17b2,
        0xc57b2ba7b2ae7b2a37b2977b28c7b2817b2757b26a7b25f7b2547b2487b23d7b,
        0x2327b2277b21c7b2117b2067b1fb7b1f17b1e67b1db7b1d07b1c67b1bb7b1b07,
        0xb1a67b19b7b1917b1867b17c7b1717b1677b15d7b1537b1487b13e7b1347b12a,
        0x7b1207b1167b10c7b1027b0f87b0ee7b0e47b0db7b0d17b0c77b0bd7b0b47b0a,
        0xa7b0a17b0977b08e7b0847b07b7b0717b0687b05f7b0567b04c7b0437b03a7b0,
        0x317b0287b01f7b0167b00d7b0047affb7aff27afe97afe17afd87afcf7afc77a,
        0xfbe7afb67afad7afa47af9c7af947af8b7af837af7b7af727af6a7af627af5a7,
        0xaf527af4a7af427af3a7af327af2a7af227af1a7af127af0a7af037aefb7aef3,
        0x7aeec7aee47aedd7aed57aece7aec67aebf7aeb77aeb07aea97aea27ae9a7ae9,
        0x37ae8c7ae857ae7e7ae777ae707ae697ae627ae5b7ae547ae4e7ae477ae407ae,
        0x397ae337ae2c7ae267ae1f7ae197ae127ae0c7ae057adff7adf97adf37adec7a,
        0xde67ade07adda7add47adce7adc87adc27adbc7adb67adb07adaa7ada57ad9f7,
        0xad997ad947ad8e7ad887ad837ad7d7ad787ad727ad6d7ad687ad627ad5d7ad58,
        0x7ad537ad4d7ad487ad437ad3e7ad397ad347ad2f7ad2a7ad267ad217ad1c7ad1,
        0x77ad137ad0e7ad097ad057ad007acfc7acf77acf37acee7acea7ace67ace17ac,
        0xdd7acd97acd57acd17accd7acc97acc57acc17acbd7acb97acb57acb17acad7a,
        0xcaa7aca67aca27ac9f7ac9b7ac987ac947ac917ac8d7ac8a7ac867ac837ac807,
        0xac7d7ac797ac767ac737ac707ac6d7ac6a7ac677ac647ac617ac5f7ac5c7ac59,
        0x7ac567ac547ac517ac4f7ac4c7ac4a7ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1f7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac117ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 247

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
        checkHeight grid (reachTick 203 247) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 247 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 247 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P247
