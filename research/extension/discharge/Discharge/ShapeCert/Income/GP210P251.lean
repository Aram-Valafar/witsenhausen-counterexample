import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P251

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086bf886be086bb986b8386b3d86aea86a8986a1b869a08691a86888867e,
        0xd867498669c865e78652b86469863a2862d686205861318605b85f8185ea585d,
        0xc885cea85c0a85b2b85a4a8596a8588b857ac856cd855f085513854388535e85,
        0x285851ae850d88500484f3284e6284d9384cc684bfb84b3284a6b849a5848e28,
        0x482084761846a3845e78452d84475843be8430a84258841a7840f88404b83f9f,
        0x83ef583e4d83da783d0283c5f83bbe83b1e83a80839e383948838ae838168378,
        0x0836ea83657835c483533834a48341583388832fd83272831e983161830db830,
        0x5582fd182f4e82ecc82e4c82dcc82d4d82cd082c5482bd882b5e82ae582a6d82,
        0x9f58297f8290a8289582822827b08273e826cd8265e825ef8258182514824a78,
        0x243c823d182367822fe822968222e821c882162820fc820988203481fd181f6f,
        0x81f0d81eac81e4c81dec81d8d81d2f81cd181c7481c1881bbc81b6181b0681aa,
        0xc81a53819fa819a28194a818f38189d81847817f18179d81748816f4816a1816,
        0x4e815fc815aa8155981508814b88146881419813ca8137c8132e812e08129381,
        0x247811fb811af8116481119810ce810848103b80ff280fa980f6180f1980ed18,
        0x0e8a80e4380dfd80db780d7180d2c80ce780ca380c5e80c1b80bd780b9480b51,
        0x80b0f80acd80a8b80a4a80a09809c8809888094780908808c8808898084a8080,
        0xc807ce807908075280715806d88069b8065f80623805e7805ab8057080535804,
        0xfa804c0804868044c80412803d9803a0803678032e802f6802be802868024e80,
        0x217801e0801a9801738013c80106800d08009b80065800307fffb7ffc67ff927,
        0xff5e7ff2a7fef67fec27fe8f7fe5c7fe297fdf67fdc47fd917fd5f7fd2d7fcfc,
        0x7fcca7fc997fc687fc377fc067fbd67fba67fb767fb467fb167fae77fab77fa8,
        0x87fa597fa2a7f9fc7f9cd7f99f7f9717f9437f9167f8e87f8bb7f88e7f8617f8,
        0x347f8087f7db7f7af7f7837f7577f72b7f6ff7f6d47f6a97f67e7f6537f6287f,
        0x5fd7f5d37f5a87f57e7f5547f52a7f5017f4d77f4ae7f4857f45c7f4337f40a7,
        0xf3e17f3b97f3907f3687f3407f3187f2f07f2c97f2a17f27a7f2537f22c7f205,
        0x7f1de7f1b77f1917f16a7f1447f11e7f0f87f0d27f0ac7f0877f0617f03c7f01,
        0x77eff17efcc7efa87ef837ef5e7ef3a7ef167eef17eecd7eea97ee857ee627ee,
        0x3e7ee1a7edf77edd47edb17ed8e7ed6b7ed487ed257ed037ece07ecbe7ec9c7e,
        0xc797ec577ec367ec147ebf27ebd17ebaf7eb8e7eb6c7eb4b7eb2a7eb097eae97,
        0xeac87eaa77ea877ea667ea467ea267ea067e9e67e9c67e9a67e9867e9677e947,
        0x7e9287e9097e8e97e8ca7e8ab7e88c7e86d7e84f7e8307e8127e7f37e7d57e7b,
        0x77e7987e77a7e75c7e73f7e7217e7037e6e57e6c87e6aa7e68d7e6707e6537e6,
        0x367e6197e5fc7e5df7e5c27e5a67e5897e56d7e5507e5347e5187e4fc7e4e07e,
        0x4c47e4a87e48c7e4707e4557e4397e41e7e4027e3e77e3cc7e3b17e3967e37b7,
        0xe3607e3457e32a7e3107e2f57e2db7e2c07e2a67e28b7e2717e2577e23d7e223,
        0x7e2097e1ef7e1d67e1bc7e1a37e1897e1707e1567e13d7e1247e10b7e0f27e0d,
        0x97e0c07e0a77e08e7e0757e05d7e0447e02c7e0137dffb7dfe27dfca7dfb27df,
        0x9a7df827df6a7df527df3a7df237df0b7def37dedc7dec47dead7de967de7e7d,
        0xe677de507de397de227de0b7ddf47dddd7ddc77ddb07dd997dd837dd6c7dd567,
        0xdd407dd297dd137dcfd7dce77dcd17dcbb7dca57dc8f7dc797dc637dc4e7dc38,
        0x7dc237dc0d7dbf87dbe27dbcd7dbb87dba37db8d7db787db637db4e7db3a7db2,
        0x57db107dafb7dae77dad27dabd7daa97da957da807da6c7da587da437da2f7da,
        0x1b7da077d9f37d9df7d9cb7d9b87d9a47d9907d97d7d9697d9557d9427d92f7d,
        0x91b7d9087d8f57d8e17d8ce7d8bb7d8a87d8957d8827d86f7d85d7d84a7d8377,
        0xd8247d8127d7ff7d7ed7d7da7d7c87d7b57d7a37d7917d77f7d76d7d75b7d748,
        0x7d7367d7257d7137d7017d6ef7d6dd7d6cc7d6ba7d6a87d6977d6857d6747d66,
        0x37d6517d6407d62f7d61e7d60c7d5fb7d5ea7d5d97d5c87d5b77d5a77d5967d5,
        0x857d5747d5647d5537d5437d5327d5227d5117d5017d4f07d4e07d4d07d4c07d,
        0x4b07d4a07d4907d4807d4707d4607d4507d4407d4307d4217d4117d4017d3f27,
        0xd3e27d3d37d3c37d3b47d3a57d3957d3867d3777d3687d3587d3497d33a7d32b,
        0x7d31c7d30e7d2ff7d2f07d2e17d2d27d2c47d2b57d2a67d2987d2897d27b7d26,
        0xd7d25e7d2507d2427d2337d2257d2177d2097d1fb7d1ed7d1df7d1d17d1c37d1,
        0xb57d1a77d1997d18c7d17e7d1707d1637d1557d1487d13a7d12d7d11f7d1127d,
        0x1057d0f87d0ea7d0dd7d0d07d0c37d0b67d0a97d09c7d08f7d0827d0757d0687,
        0xd05c7d04f7d0427d0357d0297d01c7d0107d0037cff77cfea7cfde7cfd27cfc5,
        0x7cfb97cfad7cfa17cf957cf897cf7d7cf717cf657cf597cf4d7cf417cf357cf2,
        0x97cf1e7cf127cf067cefb7ceef7cee47ced87cecd7cec17ceb67ceab7ce9f7ce,
        0x947ce897ce7e7ce737ce677ce5c7ce517ce467ce3b7ce317ce267ce1b7ce107c,
        0xe057cdfb7cdf07cde57cddb7cdd07cdc67cdbb7cdb17cda67cd9c7cd927cd877,
        0xcd7d7cd737cd697cd5e7cd547cd4a7cd407cd367cd2c7cd227cd197cd0f7cd05,
        0x7ccfb7ccf17cce87ccde7ccd47cccb7ccc17ccb87ccae7cca57cc9c7cc927cc8,
        0x97cc807cc767cc6d7cc647cc5b7cc527cc497cc407cc377cc2e7cc257cc1c7cc,
        0x137cc0a7cc027cbf97cbf07cbe87cbdf7cbd67cbce7cbc57cbbd7cbb57cbac7c,
        0xba47cb9c7cb937cb8b7cb837cb7b7cb737cb6a7cb627cb5a7cb527cb4a7cb437,
        0xcb3b7cb337cb2b7cb237cb1c7cb147cb0c7cb057cafd7caf57caee7cae67cadf,
        0x7cad87cad07cac97cac27caba7cab37caac7caa57ca9e7ca977ca907ca897ca8,
        0x27ca7b7ca747ca6d7ca667ca607ca597ca527ca4b7ca457ca3e7ca387ca317ca,
        0x2b7ca247ca1e7ca177ca117ca0b7ca047c9fe7c9f87c9f27c9ec7c9e67c9e07c,
        0x9da7c9d47c9ce7c9c87c9c27c9bc7c9b67c9b17c9ab7c9a57c9a07c99a7c9947,
        0xc98f7c9897c9847c97f7c9797c9747c96e7c9697c9647c95f7c95a7c9557c94f,
        0x7c94a7c9457c9407c93b7c9377c9327c92d7c9287c9237c91f7c91a7c9157c91,
        0x17c90c7c9087c9037c8ff7c8fa7c8f67c8f17c8ed7c8e97c8e57c8e07c8dc7c8,
        0xd87c8d47c8d07c8cc7c8c87c8c47c8c07c8bc7c8b97c8b57c8b17c8ad7c8aa7c,
        0x8a67c8a27c89f7c89b7c8987c8947c8917c88e7c88a7c8877c8847c8817c87d7,
        0xc87a7c8777c8747c8717c86e7c86b7c8687c8657c8637c8607c85d7c85a7c858,
        0x7c8557c8527c8507c84d7c84b7c8487c8467c8447c8417c83f7c83d7c83b7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8297c8277c8257c8237c8227c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8167c8147c8137c8127c8117c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8097c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86bfc86bec86bcd86b9e86b6086b1486ab986a51869dd8695d868d18683a8679,
        0xb866f28664186588864c9864058633b8626d8619a860c585fed85f1285e3685d,
        0x5885c7985b9a85aba859d9858f98581a8573b8565e85580854a4853ca852f085,
        0x219851428506d84f9a84ec984dfa84d2c84c6084b9684ace84a0784943848808,
        0x47c0847018464484589844d08441984364842b0841ff8414f840a183ff483f4a,
        0x83ea183dfa83d5483cb083c0e83b6d83ace83a3183995838fb83862837cb8373,
        0x5836a08360d8357b834eb8345c833cf83342832b78322e831a58311e83098830,
        0x1382f8f82f0d82e8c82e0b82d8c82d0e82c9182c1682b9b82b2182aa882a3182,
        0x9ba82944828cf8285c827e982777827068269582626825b88254a824dd824718,
        0x24068239c82333822ca82262821fb821958212f820ca820668200281fa081f3e,
        0x81edc81e7c81e1c81dbd81d5e81d0081ca381c4681bea81b8e81b3381ad981a7,
        0xf81a26819ce819768191f818c8818728181c817c7817728171e816cb81678816,
        0x25815d38158281531814e08149081440813f1813a38135581307812ba8126d81,
        0x221811d5811898113e810f4810a9810608101680fcd80f8580f3d80ef580eae8,
        0x0e6780e2080dda80d9480d4f80d0980cc580c8080c3c80bf980bb580b7380b30,
        0x80aee80aac80a6a80a29809e8809a88096780927808e8808a98086a8082b807e,
        0xd807af8077180733806f6806b98067d8064180605805c98058e8055280518804,
        0xdd804a3804698042f803f5803bc803838034a80312802da802a28026a8023380,
        0x1fb801c58018e8015780121800eb800b5800808004b800167ffe17ffac7ff787,
        0xff447ff107fedc7fea97fe757fe427fe0f7fddd7fdaa7fd787fd467fd157fce3,
        0x7fcb27fc807fc4f7fc1f7fbee7fbbe7fb8e7fb5e7fb2e7fafe7facf7faa07fa7,
        0x17fa427fa137f9e57f9b67f9887f95a7f92d7f8ff7f8d27f8a47f8777f84a7f8,
        0x1e7f7f17f7c57f7997f76d7f7417f7157f6ea7f6be7f6937f6687f63d7f6137f,
        0x5e87f5be7f5937f5697f53f7f5167f4ec7f4c37f4997f4707f4477f41e7f3f57,
        0xf3cd7f3a47f37c7f3547f32c7f3047f2dc7f2b57f28d7f2667f23f7f2187f1f1,
        0x7f1ca7f1a47f17d7f1577f1317f10b7f0e57f0bf7f0997f0747f04e7f0297f00,
        0x47efdf7efba7ef957ef717ef4c7ef287ef037eedf7eebb7ee977ee737ee507ee,
        0x2c7ee097ede57edc27ed9f7ed7c7ed597ed377ed147ecf17eccf7ecad7ec8b7e,
        0xc687ec477ec257ec037ebe17ebc07eb9e7eb7d7eb5c7eb3b7eb1a7eaf97ead87,
        0xeab87ea977ea767ea567ea367ea167e9f67e9d67e9b67e9967e9767e9577e937,
        0x7e9187e8f97e8da7e8bb7e89c7e87d7e85e7e83f7e8217e8027e7e47e7c67e7a,
        0x77e7897e76b7e74d7e7307e7127e6f47e6d77e6b97e69c7e67f7e6617e6447e6,
        0x277e60a7e5ed7e5d17e5b47e5977e57b7e55e7e5427e5267e50a7e4ee7e4d27e,
        0x4b67e49a7e47e7e4637e4477e42b7e4107e3f57e3d97e3be7e3a37e3887e36d7,
        0xe3527e3387e31d7e3027e2e87e2cd7e2b37e2997e27e7e2647e24a7e2307e216,
        0x7e1fc7e1e37e1c97e1af7e1967e17c7e1637e14a7e1307e1177e0fe7e0e57e0c,
        0xc7e0b37e09a7e0827e0697e0507e0387e01f7e0077dfef7dfd67dfbe7dfa67df,
        0x8e7df767df5e7df467df2f7df177deff7dee87ded07deb97dea17de8a7de737d,
        0xe5c7de457de2e7de177de007dde97ddd27ddbb7dda57dd8e7dd787dd617dd4b7,
        0xdd347dd1e7dd087dcf27dcdc7dcc67dcb07dc9a7dc847dc6e7dc597dc437dc2d,
        0x7dc187dc027dbed7dbd87dbc27dbad7db987db837db6e7db597db447db2f7db1,
        0xa7db067daf17dadc7dac87dab37da9f7da8a7da767da627da4d7da397da257da,
        0x117d9fd7d9e97d9d57d9c17d9ae7d99a7d9867d9737d95f7d94c7d9387d9257d,
        0x9117d8fe7d8eb7d8d87d8c57d8b27d89f7d88c7d8797d8667d8537d8407d82e7,
        0xd81b7d8087d7f67d7e37d7d17d7bf7d7ac7d79a7d7887d7767d7647d7527d73f,
        0x7d72e7d71c7d70a7d6f87d6e67d6d47d6c37d6b17d6a07d68e7d67d7d66b7d65,
        0xa7d6497d6377d6267d6157d6047d5f37d5e27d5d17d5c07d5af7d59e7d58d7d5,
        0x7d7d56c7d55b7d54b7d53a7d52a7d5197d5097d4f97d4e87d4d87d4c87d4b87d,
        0x4a87d4987d4887d4787d4687d4587d4487d4387d4287d4197d4097d3fa7d3ea7,
        0xd3da7d3cb7d3bc7d3ac7d39d7d38e7d37e7d36f7d3607d3517d3427d3337d324,
        0x7d3157d3067d2f77d2e87d2da7d2cb7d2bc7d2ae7d29f7d2917d2827d2747d26,
        0x57d2577d2497d23a7d22c7d21e7d2107d2027d1f47d1e67d1d87d1ca7d1bc7d1,
        0xae7d1a07d1937d1857d1777d16a7d15c7d14f7d1417d1347d1267d1197d10b7d,
        0x0fe7d0f17d0e47d0d77d0c97d0bc7d0af7d0a27d0957d0887d07c7d06f7d0627,
        0xd0557d0487d03c7d02f7d0237d0167d00a7cffd7cff17cfe47cfd87cfcc7cfbf,
        0x7cfb37cfa77cf9b7cf8f7cf837cf777cf6b7cf5f7cf537cf477cf3b7cf2f7cf2,
        0x47cf187cf0c7cf017cef57cee97cede7ced27cec77cebc7ceb07cea57ce9a7ce,
        0x8e7ce837ce787ce6d7ce627ce577ce4c7ce417ce367ce2b7ce207ce157ce0b7c,
        0xe007cdf57cdeb7cde07cdd57cdcb7cdc07cdb67cdab7cda17cd977cd8c7cd827,
        0xcd787cd6e7cd647cd597cd4f7cd457cd3b7cd317cd277cd1d7cd147cd0a7cd00,
        0x7ccf67cced7cce37ccd97ccd07ccc67ccbd7ccb37ccaa7cca07cc977cc8e7cc8,
        0x47cc7b7cc727cc697cc5f7cc567cc4d7cc447cc3b7cc327cc297cc217cc187cc,
        0x0f7cc067cbfd7cbf57cbec7cbe37cbdb7cbd27cbca7cbc17cbb97cbb07cba87c,
        0xba07cb977cb8f7cb877cb7f7cb777cb6e7cb667cb5e7cb567cb4e7cb467cb3f7,
        0xcb377cb2f7cb277cb1f7cb187cb107cb087cb017caf97caf27caea7cae37cadb,
        0x7cad47cacd7cac57cabe7cab77cab07caa87caa17ca9a7ca937ca8c7ca857ca7,
        0xe7ca777ca717ca6a7ca637ca5c7ca557ca4f7ca487ca417ca3b7ca347ca2e7ca,
        0x277ca217ca1b7ca147ca0e7ca087ca017c9fb7c9f57c9ef7c9e97c9e37c9dd7c,
        0x9d77c9d17c9cb7c9c57c9bf7c9b97c9b47c9ae7c9a87c9a27c99d7c9977c9927,
        0xc98c7c9877c9817c97c7c9767c9717c96c7c9677c9617c95c7c9577c9527c94d,
        0x7c9487c9437c93e7c9397c9347c92f7c92a7c9267c9217c91c7c9187c9137c90,
        0xe7c90a7c9057c9017c8fc7c8f87c8f47c8ef7c8eb7c8e77c8e37c8de7c8da7c8,
        0xd67c8d27c8ce7c8ca7c8c67c8c27c8be7c8ba7c8b77c8b37c8af7c8ab7c8a87c,
        0x8a47c8a17c89d7c89a7c8967c8937c88f7c88c7c8897c8857c8827c87f7c87c7,
        0xc8797c8767c8737c8707c86d7c86a7c8677c8647c8617c85e7c85c7c8597c856,
        0x7c8547c8517c84f7c84c7c84a7c8477c8457c8437c8407c83e7c83c7c83a7c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c82a7c8287c8267c8247c8227c8217c8,
        0x1f7c81e7c81c7c81b7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8077c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 251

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
        checkHeight grid (reachTick 210 251) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 251 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 251 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P251
