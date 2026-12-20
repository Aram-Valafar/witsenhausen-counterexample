import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085ffc85fef85fd985fbb85f9585f6785f3085ef385ead85e6085e0c85db,
        0x285d5285ceb85c7e85c0c85b9485b1985a9885a138598a858ff8586f857dd857,
        0x47856b0856168557a854dc8543d8539d852fb85258851b5851118506c84fc784,
        0xf2284e7d84dd784d3284c8d84be884b4484aa0849fc8495a848b784816847758,
        0x46d48463584597844f98445c843c0843258428b841f28415a840c38402d83f98,
        0x83f0483e7283de083d4f83cbf83c3083ba283b1683a8a839ff83976838ed8386,
        0x6837df8375a836d583652835cf8354e834cd8344d833cf83351832d483258831,
        0xde83164830eb8307282ffb82f8582f0f82e9b82e2782db482d4282cd082c6082,
        0xbf082b8282b1482aa682a3a829ce82963828f98289082827827bf82758826f18,
        0x268b82626825c28255e824fb8249982437823d68237582315822b682258821fa,
        0x8219c82140820e4820888202d81fd381f7981f2081ec781e6f81e1781dc081d6,
        0xa81d1481cbe81c6981c1581bc181b6e81b1b81ac981a7781a25819d481984819,
        0x34818e48189581847817f8817ab8175d81711816c4816788162d815e28159781,
        0x54d81503814b98147081427813df813978135081308812c28127b81235811f08,
        0x11aa8116581121810dd81099810558101280fcf80f8d80f4b80f0980ec780e86,
        0x80e4580e0580dc580d8580d4580d0680cc780c8980c4a80c0c80bce80b9180b5,
        0x480b1780ada80a9e80a6280a26809eb809b0809758093a80900808c68088c808,
        0x5380819807e0807a78076f80737806ff806c78068f8065880621805ea805b480,
        0x57d8054780512804dc804a7804718043d80408803d38039f8036b80337803048,
        0x02d08029d8026a8023880205801d3801a18016f8013d8010c800da800a980078,
        0x80048800177ffe77ffb77ff877ff577ff287fef87fec97fe9a7fe6c7fe3d7fe0,
        0xf7fde07fdb27fd847fd577fd297fcfc7fccf7fca27fc757fc487fc1c7fbef7fb,
        0xc37fb977fb6b7fb407fb147fae97fabe7fa937fa687fa3d7fa137f9e87f9be7f,
        0x9947f96a7f9417f9177f8ee7f8c47f89b7f8727f8497f8217f7f87f7d07f7a77,
        0xf77f7f7577f72f7f7087f6e07f6b97f6917f66a7f6437f61c7f5f67f5cf7f5a9,
        0x7f5827f55c7f5367f5107f4ea7f4c57f49f7f47a7f4547f42f7f40a7f3e57f3c,
        0x07f39c7f3777f3537f32e7f30a7f2e67f2c27f29f7f27b7f2577f2347f2107f1,
        0xed7f1ca7f1a77f1847f1627f13f7f11c7f0fa7f0d87f0b57f0937f0717f0507f,
        0x02e7f00c7efeb7efc97efa87ef877ef667ef457ef247ef037eee27eec27eea17,
        0xee817ee607ee407ee207ee007ede07edc17eda17ed817ed627ed437ed237ed04,
        0x7ece57ecc67eca77ec887ec6a7ec4b7ec2d7ec0e7ebf07ebd27ebb37eb957eb7,
        0x77eb5a7eb3c7eb1e7eb017eae37eac67eaa87ea8b7ea6e7ea517ea347ea177e9,
        0xfa7e9de7e9c17e9a47e9887e96c7e94f7e9337e9177e8fb7e8df7e8c37e8a77e,
        0x88c7e8707e8557e8397e81e7e8037e7e77e7cc7e7b17e7967e77b7e7617e7467,
        0xe72b7e7117e6f67e6dc7e6c17e6a77e68d7e6737e6597e63f7e6257e60b7e5f1,
        0x7e5d87e5be7e5a57e58b7e5727e5597e53f7e5267e50d7e4f47e4db7e4c27e4a,
        0xa7e4917e4787e4607e4477e42f7e4167e3fe7e3e67e3ce7e3b67e39e7e3867e3,
        0x6e7e3567e33e7e3277e30f7e2f87e2e07e2c97e2b17e29a7e2837e26c7e2557e,
        0x23e7e2277e2107e1f97e1e27e1cc7e1b57e19e7e1887e1727e15b7e1457e12f7,
        0xe1187e1027e0ec7e0d67e0c07e0ab7e0957e07f7e0697e0547e03e7e0297e013,
        0x7dffe7dfe97dfd37dfbe7dfa97df947df7f7df6a7df557df407df2b7df177df0,
        0x27deed7ded97dec47deb07de9c7de877de737de5f7de4b7de367de227de0e7dd,
        0xfb7dde77ddd37ddbf7ddab7dd987dd847dd717dd5d7dd4a7dd367dd237dd107d,
        0xcfd7dce97dcd67dcc37dcb07dc9d7dc8a7dc787dc657dc527dc3f7dc2d7dc1a7,
        0xdc087dbf57dbe37dbd07dbbe7dbac7db9a7db877db757db637db517db3f7db2d,
        0x7db1c7db0a7daf87dae67dad57dac37dab27daa07da8f7da7d7da6c7da5b7da4,
        0x97da387da277da167da057d9f47d9e37d9d27d9c17d9b07d99f7d98f7d97e7d9,
        0x6d7d95d7d94c7d93c7d92b7d91b7d90b7d8fa7d8ea7d8da7d8ca7d8ba7d8aa7d,
        0x89a7d88a7d87a7d86a7d85a7d84a7d83a7d82b7d81b7d80c7d7fc7d7ec7d7dd7,
        0xd7ce7d7be7d7af7d7a07d7907d7817d7727d7637d7547d7457d7367d7277d718,
        0x7d7097d6fa7d6ec7d6dd7d6ce7d6c07d6b17d6a37d6947d6867d6777d6697d65,
        0xb7d64c7d63e7d6307d6227d6147d6067d5f87d5ea7d5dc7d5ce7d5c07d5b27d5,
        0xa47d5977d5897d57b7d56e7d5607d5537d5457d5387d52b7d51d7d5107d5037d,
        0x4f57d4e87d4db7d4ce7d4c17d4b47d4a77d49a7d48d7d4807d4747d4677d45a7,
        0xd44d7d4417d4347d4287d41b7d40f7d4027d3f67d3e97d3dd7d3d17d3c47d3b8,
        0x7d3ac7d3a07d3947d3887d37c7d3707d3647d3587d34c7d3407d3357d3297d31,
        0xd7d3127d3067d2fa7d2ef7d2e37d2d87d2cd7d2c17d2b67d2ab7d29f7d2947d2,
        0x897d27e7d2737d2687d25d7d2527d2477d23c7d2317d2267d21b7d2117d2067d,
        0x1fb7d1f17d1e67d1db7d1d17d1c67d1bc7d1b17d1a77d19d7d1927d1887d17e7,
        0xd1747d16a7d1607d1557d14b7d1417d1377d12e7d1247d11a7d1107d1067d0fd,
        0x7d0f37d0e97d0e07d0d67d0cc7d0c37d0b97d0b07d0a77d09d7d0947d08b7d08,
        0x17d0787d06f7d0667d05d7d0547d04b7d0427d0397d0307d0277d01e7d0157d0,
        0x0c7d0047cffb7cff27cfea7cfe17cfd97cfd07cfc87cfbf7cfb77cfae7cfa67c,
        0xf9e7cf967cf8d7cf857cf7d7cf757cf6d7cf657cf5d7cf557cf4d7cf457cf3d7,
        0xcf357cf2d7cf267cf1e7cf167cf0f7cf077cf007cef87cef17cee97cee27ceda,
        0x7ced37cecc7cec47cebd7ceb67ceaf7cea87cea17ce997ce927ce8b7ce857ce7,
        0xe7ce777ce707ce697ce627ce5c7ce557ce4e7ce487ce417ce3a7ce347ce2d7ce,
        0x277ce217ce1a7ce147ce0e7ce077ce017cdfb7cdf57cdef7cde97cde37cddd7c,
        0xdd77cdd17cdcb7cdc57cdbf7cdb97cdb47cdae7cda87cda37cd9d7cd977cd927,
        0xcd8c7cd877cd817cd7c7cd777cd717cd6c7cd677cd627cd5d7cd577cd527cd4d,
        0x7cd487cd437cd3e7cd397cd357cd307cd2b7cd267cd217cd1d7cd187cd137cd0,
        0xf7cd0a7cd067cd017ccfd7ccf97ccf47ccf07ccec7cce77cce37ccdf7ccdb7cc,
        0xd77ccd37cccf7cccb7ccc77ccc37ccbf7ccbb7ccb77ccb47ccb07ccac7cca97c,
        0xca57cca17cc9e7cc9a7cc977cc937cc907cc8d7cc897cc867cc837cc807cc7d7,
        0xcc797cc767cc737cc707cc6d7cc6a7cc687cc657cc627cc5f7cc5c7cc5a7cc57,
        0x7cc547cc527cc4f7cc4d7cc4a7cc487cc467cc437cc417cc3f7cc3c7cc3a7cc3,
        0x87cc367cc347cc327cc307cc2e7cc2c7cc2a7cc287cc277cc257cc237cc217cc,
        0x207cc1e7cc1d7cc1b7cc1a7cc187cc177cc157cc147cc137cc127cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc087cc077cc067cc057cc057cc047,
        0xcc047cc037cc037cc027cc027cc017cc017cc017cc017cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ffe85ff585fe485fca85fa885f7e85f4c85f1185ed085e8785e3685ddf85d8,
        0x285d1e85cb485c4485bd085b5685ad885a55859ce85944858b78582585792856,
        0xfb85662855c88552b8548c853ec8534b852a98520685162850be8501984f7484,
        0xecf84e2a84d8484cdf84c3a84b9684af184a4e849ab8490884866847c5847248,
        0x4684845e584547844aa8440e84372842d88423e841a68410f8407883fe283f4e,
        0x83ebb83e2883d9783d0683c7783be983b5c83ad083a44839ba83931838a98382,
        0x28379c8371783693836108358e8350d8348d8340e8339083312832968321b831,
        0xa083127830ae8303682fc082f4a82ed582e6082ded82d7b82d0982c9882c2882,
        0xbb982b4a82add82a7082a04829988292e828c48285b827f38278b82724826be8,
        0x2659825f4825908252c824ca8246782406823a582345822e68228782229821cb,
        0x8216e82111820b68205a8200081fa681f4c81ef381e9b81e4381dec81d9581d3,
        0xf81ce981c9481c3f81beb81b9781b4481af281a9f81a4e819fd819ac8195c819,
        0x0c818bd8186e8181f817d18178481737816ea8169e8165281607815bc8157281,
        0x527814de814958144c81403813bb813738132c812e58129e8125881212811cd8,
        0x118881143810ff810bb810778103480ff180fae80f6c80f2a80ee880ea780e66,
        0x80e2580de580da580d6580d2680ce780ca880c6980c2b80bed80bb080b7280b3,
        0x580af980abc80a8080a4480a09809cd80992809588091d808e3808a98086f808,
        0x36807fd807c48078b807538071b806e3806ab806748063d80606805cf8059980,
        0x5628052c804f7804c18048c8045780422803ee803b980385803518031e802ea8,
        0x02b780284802518021e801ec801ba801888015680124800f3800c28009180060,
        0x8002f7ffff7ffcf7ff9f7ff6f7ff3f7ff107fee17feb27fe837fe547fe267fdf,
        0x77fdc97fd9b7fd6e7fd407fd127fce57fcb87fc8b7fc5f7fc327fc067fbd97fb,
        0xad7fb817fb567fb2a7faff7fad37faa87fa7d7fa537fa287f9fe7f9d37f9a97f,
        0x97f7f9557f92c7f9027f8d97f8b07f8877f85e7f8357f80c7f7e47f7bb7f7937,
        0xf76b7f7437f71b7f6f47f6cc7f6a57f67e7f6577f6307f6097f5e27f5bc7f595,
        0x7f56f7f5497f5237f4fd7f4d77f4b27f48c7f4677f4427f41d7f3f87f3d37f3a,
        0xe7f3897f3657f3417f31c7f2f87f2d47f2b07f28d7f2697f2467f2227f1ff7f1,
        0xdc7f1b97f1967f1737f1507f12e7f10b7f0e97f0c77f0a47f0827f0607f03f7f,
        0x01d7effb7efda7efb87ef977ef767ef557ef347ef137eef27eed27eeb17ee917,
        0xee717ee507ee307ee107edf07edd07edb17ed917ed727ed527ed337ed147ecf5,
        0x7ecd57ecb77ec987ec797ec5a7ec3c7ec1d7ebff7ebe17ebc27eba47eb867eb6,
        0x87eb4b7eb2d7eb0f7eaf27ead47eab77ea9a7ea7d7ea5f7ea427ea257ea097e9,
        0xec7e9cf7e9b37e9967e97a7e95d7e9417e9257e9097e8ed7e8d17e8b57e89a7e,
        0x87e7e8627e8477e82c7e8107e7f57e7da7e7bf7e7a47e7897e76e7e7537e7387,
        0xe71e7e7037e6e97e6cf7e6b47e69a7e6807e6667e64c7e6327e6187e5fe7e5e5,
        0x7e5cb7e5b17e5987e57f7e5657e54c7e5337e51a7e5017e4e87e4cf7e4b67e49,
        0xd7e4857e46c7e4537e43b7e4237e40a7e3f27e3da7e3c27e3aa7e3927e37a7e3,
        0x627e34a7e3337e31b7e3037e2ec7e2d47e2bd7e2a67e28e7e2777e2607e2497e,
        0x2327e21b7e2047e1ee7e1d77e1c07e1aa7e1937e17d7e1667e1507e13a7e1247,
        0xe10d7e0f77e0e17e0cb7e0b57e0a07e08a7e0747e05f7e0497e0337e01e7e009,
        0x7dff37dfde7dfc97dfb47df9e7df897df747df5f7df4b7df367df217df0c7def,
        0x87dee37decf7deba7dea67de917de7d7de697de557de417de2c7de187de047dd,
        0xf17dddd7ddc97ddb57dda27dd8e7dd7a7dd677dd537dd407dd2d7dd197dd067d,
        0xcf37dce07dccd7dcba7dca77dc947dc817dc6e7dc5b7dc497dc367dc237dc117,
        0xdbfe7dbec7dbda7dbc77dbb57dba37db917db7e7db6c7db5a7db487db367db25,
        0x7db137db017daef7dadd7dacc7daba7daa97da977da867da747da637da527da4,
        0x17da2f7da1e7da0d7d9fc7d9eb7d9da7d9c97d9b97d9a87d9977d9867d9767d9,
        0x657d9557d9447d9347d9237d9137d9027d8f27d8e27d8d27d8c27d8b27d8a27d,
        0x8927d8827d8727d8627d8527d8427d8337d8237d8137d8047d7f47d7e57d7d57,
        0xd7c67d7b77d7a77d7987d7897d77a7d76a7d75b7d74c7d73d7d72e7d7207d711,
        0x7d7027d6f37d6e47d6d67d6c77d6b87d6aa7d69b7d68d7d67e7d6707d6627d65,
        0x37d6457d6377d6297d61b7d60d7d5ff7d5f17d5e37d5d57d5c77d5b97d5ab7d5,
        0x9e7d5907d5827d5757d5677d55a7d54c7d53f7d5317d5247d5177d5097d4fc7d,
        0x4ef7d4e27d4d57d4c77d4ba7d4ad7d4a17d4947d4877d47a7d46d7d4607d4547,
        0xd4477d43a7d42e7d4217d4157d4087d3fc7d3f07d3e37d3d77d3cb7d3be7d3b2,
        0x7d3a67d39a7d38e7d3827d3767d36a7d35e7d3527d3467d33b7d32f7d3237d31,
        0x77d30c7d3007d2f57d2e97d2de7d2d27d2c77d2bc7d2b07d2a57d29a7d28f7d2,
        0x837d2787d26d7d2627d2577d24c7d2417d2367d22c7d2217d2167d20b7d2007d,
        0x1f67d1eb7d1e17d1d67d1cc7d1c17d1b77d1ac7d1a27d1987d18d7d1837d1797,
        0xd16f7d1657d15b7d1507d1467d13c7d1337d1297d11f7d1157d10b7d1017d0f8,
        0x7d0ee7d0e47d0db7d0d17d0c87d0be7d0b57d0ab7d0a27d0997d08f7d0867d07,
        0xd7d0747d06a7d0617d0587d04f7d0467d03d7d0347d02b7d0227d01a7d0117d0,
        0x087cfff7cff77cfee7cfe57cfdd7cfd47cfcc7cfc37cfbb7cfb37cfaa7cfa27c,
        0xf9a7cf917cf897cf817cf797cf717cf697cf617cf597cf517cf497cf417cf397,
        0xcf317cf2a7cf227cf1a7cf137cf0b7cf037cefc7cef47ceed7cee57cede7ced7,
        0x7cecf7cec87cec17ceba7ceb27ceab7cea47ce9d7ce967ce8f7ce887ce817ce7,
        0xa7ce737ce6c7ce667ce5f7ce587ce527ce4b7ce447ce3e7ce377ce317ce2a7ce,
        0x247ce1d7ce177ce117ce0b7ce047cdfe7cdf87cdf27cdec7cde67cde07cdda7c,
        0xdd47cdce7cdc87cdc27cdbc7cdb67cdb17cdab7cda57cda07cd9a7cd957cd8f7,
        0xcd8a7cd847cd7f7cd797cd747cd6f7cd6a7cd647cd5f7cd5a7cd557cd507cd4b,
        0x7cd467cd417cd3c7cd377cd327cd2d7cd297cd247cd1f7cd1a7cd167cd117cd0,
        0xd7cd087cd047ccff7ccfb7ccf67ccf27ccee7cce97cce57cce17ccdd7ccd97cc,
        0xd57ccd17cccd7ccc97ccc57ccc17ccbd7ccb97ccb57ccb27ccae7ccaa7cca77c,
        0xca37cca07cc9c7cc997cc957cc927cc8e7cc8b7cc887cc857cc817cc7e7cc7b7,
        0xcc787cc757cc727cc6f7cc6c7cc697cc667cc637cc617cc5e7cc5b7cc587cc56,
        0x7cc537cc517cc4e7cc4c7cc497cc477cc447cc427cc407cc3e7cc3b7cc397cc3,
        0x77cc357cc337cc317cc2f7cc2d7cc2b7cc297cc277cc267cc247cc227cc217cc,
        0x1f7cc1d7cc1c7cc1a7cc197cc187cc167cc157cc147cc127cc117cc107cc0f7c,
        0xc0e7cc0d7cc0c7cc0b7cc0a7cc097cc087cc077cc067cc067cc057cc047cc047,
        0xcc037cc037cc027cc027cc027cc017cc017cc017cc007cc007cc007cc007cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 211 248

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
        checkHeight grid (reachTick 211 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 211 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 211 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP211P248
