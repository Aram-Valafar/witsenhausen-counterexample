import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863fa863e9863cc863a48637186334862eb8629a8623e861d98616b860f,
        0x68607885ff385f6785ed585e3d85da085cfe85c5785bac85aff85a4d85999858,
        0xe38582a85770856b4855f7855398547a853bb852fb8523c8517c850bc84ffe84,
        0xf3f84e8184dc384d0784c4b84b9084ad684a1e84966848b0847fa84746846938,
        0x45e28453284483843d5843298427f841d58412d8408783fe283f3e83e9c83dfb,
        0x83d5b83cbd83c2083b8483aea83a51839ba839248388f837fb83769836d88364,
        0x8835b98352c834a0834158338b833038327c831f583170830ec8306982fe782f,
        0x6782ee782e6882deb82d6e82cf282c7882bfe82b8682b0e82a9782a22829ad82,
        0x939828c682854827e282772827038269482626825b98254d824e1824778240d8,
        0x23a48233b822d48226d82207821a28213d820d9820768201381fb181f5081ef0,
        0x81e9081e3181dd281d7481d1781cba81c5e81c0381ba881b4d81af481a9b81a4,
        0x2819ea819938193c818e6818908183b817e6817928173e816eb8169881646815,
        0xf4815a38155381502814b38146381415813c6813788132b812de812918124581,
        0x1fa811ae8116481119810cf810868103c80ff480fab80f6380f1c80ed580e8e8,
        0x0e4780e0180dbc80d7680d3180ced80ca880c6580c2180bde80b9b80b5980b16,
        0x80ad580a9380a5280a11809d1809908095180911808d2808938085480816807d,
        0x88079a8075d80720806e3806a68066a8062e805f3805b78057c8054180507804,
        0xcc80492804598041f803e6803ad803748033c80303802cc802948025c8022580,
        0x1ee801b8801818014b80115800df800a9800748003f8000a7ffd67ffa17ff6d7,
        0xff397ff057fed27fe9f7fe6c7fe397fe067fdd47fda17fd6f7fd3e7fd0c7fcdb,
        0x7fca97fc787fc487fc177fbe77fbb67fb867fb567fb277faf77fac87fa997fa6,
        0xa7fa3b7fa0d7f9df7f9b07f9827f9557f9277f8fa7f8cc7f89f7f8727f8467f8,
        0x197f7ed7f7c07f7947f7687f73d7f7117f6e67f6ba7f68f7f6647f63a7f60f7f,
        0x5e57f5ba7f5907f5667f53c7f5137f4e97f4c07f4977f46e7f4457f41c7f3f37,
        0xf3cb7f3a27f37a7f3527f32a7f3027f2db7f2b37f28c7f2657f23e7f2177f1f0,
        0x7f1c97f1a37f17c7f1567f1307f10a7f0e47f0be7f0997f0737f04e7f0297f00,
        0x47efdf7efba7ef957ef707ef4c7ef287ef037eedf7eebb7ee977ee747ee507ee,
        0x2d7ee097ede67edc37eda07ed7d7ed5a7ed377ed157ecf27ecd07ecae7ec8c7e,
        0xc6a7ec487ec267ec047ebe37ebc17eba07eb7e7eb5d7eb3c7eb1b7eafa7eada7,
        0xeab97ea997ea787ea587ea387ea187e9f87e9d87e9b87e9987e9787e9597e93a,
        0x7e91a7e8fb7e8dc7e8bd7e89e7e87f7e8607e8427e8237e8057e7e67e7c87e7a,
        0xa7e78c7e76e7e7507e7327e7157e6f77e6d97e6bc7e69f7e6817e6647e6477e6,
        0x2a7e60d7e5f07e5d47e5b77e59a7e57e7e5617e5457e5297e50d7e4f17e4d57e,
        0x4b97e49d7e4817e4667e44a7e42f7e4137e3f87e3dd7e3c27e3a77e38c7e3717,
        0xe3567e33b7e3207e3067e2eb7e2d17e2b67e29c7e2827e2687e24e7e2347e21a,
        0x7e2007e1e67e1cd7e1b37e1997e1807e1677e14d7e1347e11b7e1027e0e97e0d,
        0x07e0b77e09e7e0857e06d7e0547e03c7e0237e00b7dff37dfda7dfc27dfaa7df,
        0x927df7a7df627df4a7df337df1b7df037deec7ded47debd7dea57de8e7de777d,
        0xe607de497de327de1b7de047dded7ddd67ddc07dda97dd927dd7c7dd657dd4f7,
        0xdd397dd227dd0c7dcf67dce07dcca7dcb47dc9e7dc887dc737dc5d7dc477dc32,
        0x7dc1c7dc077dbf17dbdc7dbc77dbb27db9c7db877db727db5d7db487db347db1,
        0xf7db0a7daf57dae17dacc7dab87daa37da8f7da7a7da667da527da3e7da2a7da,
        0x167da027d9ee7d9da7d9c67d9b27d99e7d98b7d9777d9647d9507d93d7d9297d,
        0x9167d9037d8f07d8dc7d8c97d8b67d8a37d8907d87d7d86a7d8587d8457d8327,
        0xd8207d80d7d7fb7d7e87d7d67d7c37d7b17d79f7d78c7d77a7d7687d7567d744,
        0x7d7327d7207d70e7d6fd7d6eb7d6d97d6c77d6b67d6a47d6937d6817d6707d65,
        0xe7d64d7d63c7d62b7d61a7d6087d5f77d5e67d5d57d5c47d5b47d5a37d5927d5,
        0x817d5717d5607d54f7d53f7d52e7d51e7d50e7d4fd7d4ed7d4dd7d4cc7d4bc7d,
        0x4ac7d49c7d48c7d47c7d46c7d45c7d44c7d43d7d42d7d41d7d40e7d3fe7d3ee7,
        0xd3df7d3cf7d3c07d3b17d3a17d3927d3837d3747d3657d3557d3467d3377d328,
        0x7d3197d30b7d2fc7d2ed7d2de7d2cf7d2c17d2b27d2a47d2957d2877d2787d26,
        0xa7d25b7d24d7d23f7d2317d2227d2147d2067d1f87d1ea7d1dc7d1ce7d1c07d1,
        0xb37d1a57d1977d1897d17c7d16e7d1607d1537d1457d1387d12a7d11d7d1107d,
        0x1027d0f57d0e87d0db7d0ce7d0c17d0b47d0a77d09a7d08d7d0807d0737d0667,
        0xd0597d04d7d0407d0337d0277d01a7d00e7d0017cff57cfe87cfdc7cfd07cfc4,
        0x7cfb77cfab7cf9f7cf937cf877cf7b7cf6f7cf637cf577cf4b7cf3f7cf337cf2,
        0x87cf1c7cf107cf057cef97ceed7cee27ced67cecb7cec07ceb47cea97ce9e7ce,
        0x927ce877ce7c7ce717ce667ce5b7ce507ce457ce3a7ce2f7ce247ce197ce0f7c,
        0xe047cdf97cdee7cde47cdd97cdcf7cdc47cdba7cdaf7cda57cd9b7cd907cd867,
        0xcd7c7cd717cd677cd5d7cd537cd497cd3f7cd357cd2b7cd217cd177cd0d7cd04,
        0x7ccfa7ccf07cce77ccdd7ccd37ccca7ccc07ccb77ccad7cca47cc9a7cc917cc8,
        0x87cc7f7cc757cc6c7cc637cc5a7cc517cc487cc3f7cc367cc2d7cc247cc1b7cc,
        0x127cc0a7cc017cbf87cbef7cbe77cbde7cbd67cbcd7cbc57cbbc7cbb47cbab7c,
        0xba37cb9b7cb927cb8a7cb827cb7a7cb727cb6a7cb627cb5a7cb527cb4a7cb427,
        0xcb3a7cb327cb2a7cb237cb1b7cb137cb0b7cb047cafc7caf57caed7cae67cade,
        0x7cad77cad07cac87cac17caba7cab37caab7caa47ca9d7ca967ca8f7ca887ca8,
        0x17ca7a7ca737ca6d7ca667ca5f7ca587ca527ca4b7ca447ca3e7ca377ca317ca,
        0x2a7ca247ca1d7ca177ca117ca0a7ca047c9fe7c9f87c9f17c9eb7c9e57c9df7c,
        0x9d97c9d37c9cd7c9c77c9c27c9bc7c9b67c9b07c9ab7c9a57c99f7c99a7c9947,
        0xc98f7c9897c9847c97e7c9797c9737c96e7c9697c9647c95e7c9597c9547c94f,
        0x7c94a7c9457c9407c93b7c9367c9317c92d7c9287c9237c91e7c91a7c9157c91,
        0x07c90c7c9077c9037c8fe7c8fa7c8f67c8f17c8ed7c8e97c8e47c8e07c8dc7c8,
        0xd87c8d47c8d07c8cc7c8c87c8c47c8c07c8bc7c8b87c8b57c8b17c8ad7c8a97c,
        0x8a67c8a27c89f7c89b7c8987c8947c8917c88e7c88a7c8877c8847c8807c87d7,
        0xc87a7c8777c8747c8717c86e7c86b7c8687c8657c8627c8607c85d7c85a7c858,
        0x7c8557c8527c8507c84d7c84b7c8487c8467c8447c8417c83f7c83d7c83b7c83,
        0x87c8367c8347c8327c8307c82e7c82c7c82a7c8297c8277c8257c8237c8227c8,
        0x207c81e7c81d7c81b7c81a7c8187c8177c8167c8147c8137c8127c8117c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8097c8087c8077c8067c8057c8057c8047,
        0xc8047c8037c8037c8027c8027c8017c8017c8017c8017c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x863fd863f2863db863b88638a8635286310862c28626c8620b861a286130860b,
        0x78603585fac85f1d85e8885dee85d4e85caa85c0185b5585aa5859f38593d858,
        0x86857cc857118565585597854d98541a8535a8529b851db8511b8505c84f9d84,
        0xedf84e2184d6484ca884bed84b3384a79849c18490a84854847a0846ec8463a8,
        0x4589844da8442c8437f842d38422984181840da8403483f8f83eec83e4b83daa,
        0x83d0c83c6e83bd283b3783a9d83a058396e838d983845837b283720836908360,
        0x083573834e68345a833d083347832bf83238831b28312e830aa8302882fa782f,
        0x2682ea782e2982dac82d3082cb582c3b82bc282b4a82ad382a5c829e78297382,
        0x8ff8288d8281b827aa8273a826cb8265d825ef8258382517824ac82442823d88,
        0x236f82307822a08223a821d48216f8210b820a78204481fe281f8181f2081ec0,
        0x81e6081e0181da381d4581ce881c8c81c3081bd581b7a81b2081ac781a6e81a1,
        0x6819be8196781911818bb8186581810817bc8176881714816c18166f8161d815,
        0xcc8157b8152a814da8148b8143c813ed8139f8135281304812b88126b8121f81,
        0x1d4811898113e810f4810aa810618101880fcf80f8780f3f80ef880eb180e6a8,
        0x0e2480dde80d9980d5480d0f80cca80c8680c4380bff80bbc80b7a80b3780af5,
        0x80ab480a7280a31809f1809b08097080931808f1808b28087480835807f7807b,
        0x98077c8073e80701806c5806888064c80610805d58059a8055f80524804e9804,
        0xaf804758043c80402803c9803908035880320802e7802b080278802418020a80,
        0x1d38019c8016680130800fa800c48008f8005a800257fff07ffbb7ff877ff537,
        0xff1f7feec7feb87fe857fe527fe1f7fded7fdba7fd887fd567fd257fcf37fcc2,
        0x7fc917fc607fc2f7fbff7fbce7fb9e7fb6e7fb3f7fb0f7fae07fab17fa827fa5,
        0x37fa247f9f67f9c77f9997f96c7f93e7f9107f8e37f8b67f8897f85c7f82f7f8,
        0x037f7d67f7aa7f77e7f7537f7277f6fb7f6d07f6a57f67a7f64f7f6247f5fa7f,
        0x5cf7f5a57f57b7f5517f5287f4fe7f4d47f4ab7f4827f4597f4307f4077f3df7,
        0xf3b67f38e7f3667f33e7f3167f2ef7f2c77f2a07f2787f2517f22a7f2037f1dd,
        0x7f1b67f1907f1697f1437f11d7f0f77f0d17f0ac7f0867f0617f03b7f0167eff,
        0x17efcc7efa77ef837ef5e7ef3a7ef167eef17eecd7eea97ee867ee627ee3e7ee,
        0x1b7edf87edd47edb17ed8e7ed6b7ed497ed267ed047ece17ecbf7ec9d7ec7b7e,
        0xc597ec377ec157ebf37ebd27ebb07eb8f7eb6e7eb4d7eb2c7eb0b7eaea7eac97,
        0xeaa97ea887ea687ea487ea287ea087e9e87e9c87e9a87e9887e9697e9497e92a,
        0x7e90b7e8eb7e8cc7e8ad7e88f7e8707e8517e8327e8147e7f67e7d77e7b97e79,
        0xb7e77d7e75f7e7417e7237e7067e6e87e6cb7e6ad7e6907e6737e6567e6397e6,
        0x1c7e5ff7e5e27e5c57e5a97e58c7e5707e5537e5377e51b7e4ff7e4e37e4c77e,
        0x4ab7e48f7e4747e4587e43c7e4217e4067e3ea7e3cf7e3b47e3997e37e7e3637,
        0xe3487e32e7e3137e2f97e2de7e2c47e2a97e28f7e2757e25b7e2417e2277e20d,
        0x7e1f37e1d97e1c07e1a67e18d7e1737e15a7e1417e1287e10e7e0f57e0dc7e0c,
        0x37e0ab7e0927e0797e0617e0487e02f7e0177dfff7dfe67dfce7dfb67df9e7df,
        0x867df6e7df567df3e7df277df0f7def87dee07dec97deb17de9a7de837de6b7d,
        0xe547de3d7de267de0f7ddf87dde27ddcb7ddb47dd9e7dd877dd717dd5a7dd447,
        0xdd2e7dd177dd017dceb7dcd57dcbf7dca97dc937dc7e7dc687dc527dc3d7dc27,
        0x7dc117dbfc7dbe77dbd17dbbc7dba77db927db7d7db687db537db3e7db297db1,
        0x47db007daeb7dad67dac27daad7da997da857da707da5c7da487da347da207da,
        0x0c7d9f87d9e47d9d07d9bc7d9a87d9957d9817d96d7d95a7d9467d9337d9207d,
        0x90c7d8f97d8e67d8d37d8c07d8ad7d89a7d8877d8747d8617d84e7d83c7d8297,
        0xd8167d8047d7f17d7df7d7cc7d7ba7d7a87d7967d7837d7717d75f7d74d7d73b,
        0x7d7297d7177d7057d6f47d6e27d6d07d6bf7d6ad7d69b7d68a7d6797d6677d65,
        0x67d6457d6337d6227d6117d6007d5ef7d5de7d5cd7d5bc7d5ab7d59a7d58a7d5,
        0x797d5687d5587d5477d5377d5267d5167d5057d4f57d4e57d4d57d4c47d4b47d,
        0x4a47d4947d4847d4747d4647d4547d4457d4357d4257d4157d4067d3f67d3e77,
        0xd3d77d3c87d3b87d3a97d39a7d38a7d37b7d36c7d35d7d34e7d33f7d3307d321,
        0x7d3127d3037d2f47d2e67d2d77d2c87d2ba7d2ab7d29c7d28e7d27f7d2717d26,
        0x37d2547d2467d2387d22a7d21b7d20d7d1ff7d1f17d1e37d1d57d1c77d1b97d1,
        0xac7d19e7d1907d1827d1757d1677d15a7d14c7d13f7d1317d1247d1167d1097d,
        0x0fc7d0ef7d0e17d0d47d0c77d0ba7d0ad7d0a07d0937d0867d0797d06d7d0607,
        0xd0537d0467d03a7d02d7d0217d0147d0087cffb7cfef7cfe27cfd67cfca7cfbd,
        0x7cfb17cfa57cf997cf8d7cf817cf757cf697cf5d7cf517cf457cf397cf2e7cf2,
        0x27cf167cf0a7ceff7cef37cee87cedc7ced17cec57ceba7ceaf7cea37ce987ce,
        0x8d7ce827ce767ce6b7ce607ce557ce4a7ce3f7ce347ce2a7ce1f7ce147ce097c,
        0xdfe7cdf47cde97cddf7cdd47cdc97cdbf7cdb47cdaa7cda07cd957cd8b7cd817,
        0xcd777cd6c7cd627cd587cd4e7cd447cd3a7cd307cd267cd1c7cd127cd097ccff,
        0x7ccf57cceb7cce27ccd87cccf7ccc57ccbb7ccb27cca97cc9f7cc967cc8c7cc8,
        0x37cc7a7cc717cc687cc5e7cc557cc4c7cc437cc3a7cc317cc287cc207cc177cc,
        0x0e7cc057cbfc7cbf47cbeb7cbe27cbda7cbd17cbc97cbc07cbb87cbb07cba77c,
        0xb9f7cb977cb8e7cb867cb7e7cb767cb6e7cb667cb5e7cb567cb4e7cb467cb3e7,
        0xcb367cb2e7cb267cb1f7cb177cb0f7cb087cb007caf97caf17caea7cae27cadb,
        0x7cad37cacc7cac57cabd7cab67caaf7caa87caa17ca9a7ca937ca8c7ca857ca7,
        0xe7ca777ca707ca697ca627ca5c7ca557ca4e7ca487ca417ca3a7ca347ca2d7ca,
        0x277ca207ca1a7ca147ca0d7ca077ca017c9fb7c9f57c9ee7c9e87c9e27c9dc7c,
        0x9d67c9d07c9ca7c9c57c9bf7c9b97c9b37c9ad7c9a87c9a27c99c7c9977c9917,
        0xc98c7c9867c9817c97c7c9767c9717c96c7c9667c9617c95c7c9577c9527c94d,
        0x7c9487c9437c93e7c9397c9347c92f7c92a7c9257c9217c91c7c9177c9137c90,
        0xe7c90a7c9057c9017c8fc7c8f87c8f37c8ef7c8eb7c8e77c8e27c8de7c8da7c8,
        0xd67c8d27c8ce7c8ca7c8c67c8c27c8be7c8ba7c8b67c8b37c8af7c8ab7c8a87c,
        0x8a47c8a07c89d7c8997c8967c8937c88f7c88c7c8897c8857c8827c87f7c87c7,
        0xc8797c8767c8727c86f7c86d7c86a7c8677c8647c8617c85e7c85c7c8597c856,
        0x7c8547c8517c84f7c84c7c84a7c8477c8457c8427c8407c83e7c83c7c8397c83,
        0x77c8357c8337c8317c82f7c82d7c82b7c8297c8287c8267c8247c8227c8217c8,
        0x1f7c81e7c81c7c81b7c8197c8187c8167c8157c8147c8127c8117c8107c80f7c,
        0x80e7c80d7c80c7c80b7c80a7c8097c8087c8077c8077c8067c8057c8047c8047,
        0xc8037c8037c8027c8027c8027c8017c8017c8017c8007c8007c8007c8007c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 210 249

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
        checkHeight grid (reachTick 210 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 210 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 210 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP210P249
