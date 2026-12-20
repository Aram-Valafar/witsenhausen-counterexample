import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P144

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006bffc6bff26bfe06bfc66bfa66bf7f6bf516bf1d6bee16be9f6be576be0,
        0x86bdb36bd586bcf76bc916bc256bbb46bb3e6bac26ba426b9bd6b9346b8a76b8,
        0x156b7806b6e76b64a6b5aa6b5076b4616b3b96b30d6b25f6b1af6b0fc6b0486a,
        0xf916aed96ae1f6ad646aca76abea6ab2a6aa6a6a9a96a8e76a8246a7616a69d6,
        0xa5d86a5136a44e6a3896a2c36a1fd6a1376a07169fac69ee669e2069d5b69c96,
        0x69bd169b0c69a4869984698c1697fe6973c6967a695b8694f76943769377692b,
        0x8691fa6913c6907f68fc368f0768e4c68d9268cd868c1f68b6768ab0689f9689,
        0x446888f687da6872768674685c26851168461683b16830368255681a8680fc68,
        0x05067fa567efb67e5267daa67d0267c5c67bb667b1067a6c679c867926678846,
        0x77e267742676a26760367565674c76742b6738f672f367259671bf671266708e,
        0x66ff666f5f66ec966e3466d9f66d0b66c7866be566b5366ac266a31669a16691,
        0x266883667f566768666db66650665c466539664af664266639d663156628d662,
        0x0666180660fa6607565ff165f6d65ee965e6765de465d6365ce265c6165be165,
        0xb6265ae365a65659e76596a658ed65871657f56577a65700656866560c655936,
        0x551b654a36542c653b56533e652c865253651de65169650f5650816500e64f9c,
        0x64f2a64eb864e4764dd664d6564cf664c8664c1764ba864b3a64acd64a5f649f,
        0x2649866491a648ae64843647d96476e647046469b64632645c964561644f9644,
        0x916442a643c36435d642f7642916422c641c764163640fe6409b6403763fd463,
        0xf7263f0f63ead63e4c63dea63d8a63d2963cc963c6963c0963baa63b4b63aed6,
        0x3a8f63a31639d36397663919638bd6386063804637a96374e636f3636986363e,
        0x635e46358a63530634d76347e63426633ce633766331e632c76327063219631c,
        0x26316c63116630c16306b6301662fc162f6d62f1962ec562e7162e1e62dca62d,
        0x7862d2562cd362c8062c2f62bdd62b8c62b3b62aea62a9962a49629f9629a962,
        0x95a6290a628bb6286c6281e627cf6278162734626e6626996264b625ff625b26,
        0x256662519624cd6248262436623eb623a0623556230a622c0622766222c621e2,
        0x621996214f62106620be620756202d61fe461f9c61f5561f0d61ec661e7f61e3,
        0x861df161daa61d6461d1e61cd861c9261c4d61c0761bc261b7d61b3961af461a,
        0xb061a6c61a28619e4619a06195d6191a618d761894618526180f617cd6178b61,
        0x74961707616c6616846164361602615c2615816154161500614c061480614416,
        0x1401613c2613836134461305612c661288612496120b611cd6118f6115261114,
        0x610d76109a6105d6102060fe360fa760f6a60f2e60ef260eb660e7b60e3f60e0,
        0x460dc860d8d60d5260d1860cdd60ca360c6860c2e60bf460bbb60b8160b4760b,
        0x0e60ad560a9c60a6360a2a609f1609b9609816094860910608d9608a16086960,
        0x832607fa607c36078c607556071f606e8606b26067b606456060f605d9605a46,
        0x056e6053860503604ce60499604646042f603fb603c6603926035d60329602f5,
        0x602c26028e6025a60227601f3601c06018d6015a60128600f5600c2600906005,
        0xe6002b5fff95ffc85ff965ff645ff335ff015fed05fe9f5fe6e5fe3d5fe0c5fd,
        0xdb5fdab5fd7b5fd4a5fd1a5fcea5fcba5fc8a5fc5b5fc2b5fbfc5fbcc5fb9d5f,
        0xb6e5fb3f5fb105fae25fab35fa855fa565fa285f9fa5f9cc5f99e5f9705f9425,
        0xf9155f8e75f8ba5f88d5f8605f8335f8065f7d95f7ac5f7805f7545f7275f6fb,
        0x5f6cf5f6a35f6775f64b5f6205f5f45f5c95f59d5f5725f5475f51c5f4f15f4c,
        0x65f49c5f4715f4475f41c5f3f25f3c85f39e5f3745f34a5f3215f2f75f2cd5f2,
        0xa45f27b5f2525f2285f1ff5f1d75f1ae5f1855f15d5f1345f10c5f0e45f0bb5f,
        0x0935f06b5f0445f01c5eff45efcd5efa55ef7e5ef575ef2f5ef085eee15eebb5,
        0xee945ee6d5ee475ee205edfa5edd45edad5ed875ed615ed3b5ed165ecf05ecca,
        0x5eca55ec805ec5a5ec355ec105ebeb5ebc65eba15eb7d5eb585eb345eb0f5eae,
        0xb5eac75eaa25ea7e5ea5a5ea375ea135e9ef5e9cb5e9a85e9855e9615e93e5e9,
        0x1b5e8f85e8d55e8b25e88f5e86d5e84a5e8285e8055e7e35e7c15e79f5e77d5e,
        0x75b5e7395e7175e6f65e6d45e6b35e6915e6705e64f5e62e5e60d5e5ec5e5cb5,
        0xe5aa5e5895e5695e5485e5285e5075e4e75e4c75e4a75e4875e4675e4475e428,
        0x5e4085e3e95e3c95e3aa5e38a5e36b5e34c5e32d5e30e5e2ef5e2d15e2b25e29,
        0x35e2755e2565e2385e21a5e1fc5e1de5e1c05e1a25e1845e1665e1495e12b5e1,
        0x0e5e0f05e0d35e0b65e0985e07b5e05e5e0425e0255e0085dfeb5dfcf5dfb25d,
        0xf965df7a5df5d5df415df255df095deed5ded25deb65de9a5de7f5de635de485,
        0xde2d5de115ddf65dddb5ddc05dda55dd8a5dd705dd555dd3a5dd205dd065dceb,
        0x5dcd15dcb75dc9d5dc835dc695dc4f5dc355dc1b5dc025dbe85dbcf5dbb65db9,
        0xc5db835db6a5db515db385db1f5db065daee5dad55dabc5daa45da8c5da735da,
        0x5b5da435da2b5da135d9fb5d9e35d9cb5d9b45d99c5d9845d96d5d9565d93e5d,
        0x9275d9105d8f95d8e25d8cb5d8b45d89e5d8875d8705d85a5d8435d82d5d8175,
        0xd8015d7eb5d7d55d7bf5d7a95d7935d77d5d7685d7525d73d5d7275d7125d6fd,
        0x5d6e85d6d25d6bd5d6a95d6945d67f5d66a5d6565d6415d62d5d6185d6045d5f,
        0x05d5dc5d5c85d5b45d5a05d58c5d5785d5645d5515d53d5d52a5d5175d5035d4,
        0xf05d4dd5d4ca5d4b75d4a45d4915d47e5d46c5d4595d4475d4345d4225d4105d,
        0x3fd5d3eb5d3d95d3c75d3b55d3a45d3925d3805d36f5d35d5d34c5d33a5d3295,
        0xd3185d3075d2f65d2e55d2d45d2c35d2b35d2a25d2915d2815d2715d2605d250,
        0x5d2405d2305d2205d2105d2005d1f05d1e05d1d15d1c15d1b25d1a25d1935d18,
        0x45d1755d1665d1575d1485d1395d12a5d11c5d10d5d0fe5d0f05d0e25d0d35d0,
        0xc55d0b75d0a95d09b5d08d5d07f5d0715d0645d0565d0495d03b5d02e5d0215d,
        0x0145d0065cff95cfec5cfe05cfd35cfc65cfb95cfad5cfa05cf945cf885cf7c5,
        0xcf6f5cf635cf575cf4b5cf405cf345cf285cf1d5cf115cf065cefa5ceef5cee4,
        0x5ced95cece5cec35ceb85cead5cea25ce985ce8d5ce835ce785ce6e5ce645ce5,
        0xa5ce505ce465ce3c5ce325ce285ce1e5ce155ce0b5ce025cdf95cdef5cde65cd,
        0xdd5cdd45cdcb5cdc25cdba5cdb15cda85cda05cd975cd8f5cd875cd7f5cd775c,
        0xd6f5cd675cd5f5cd575cd4f5cd485cd405cd395cd325cd2a5cd235cd1c5cd155,
        0xcd0e5cd075cd005ccfa5ccf35cced5cce65cce05ccda5ccd45ccce5ccc85ccc2,
        0x5ccbc5ccb65ccb05ccab5cca55cca05cc9b5cc965cc905cc8b5cc865cc825cc7,
        0xd5cc785cc745cc6f5cc6b5cc665cc625cc5e5cc5a5cc565cc525cc4e5cc4a5cc,
        0x475cc435cc405cc3c5cc395cc365cc335cc305cc2d5cc2a5cc275cc255cc225c,
        0xc205cc1d5cc1b5cc195cc175cc155cc135cc115cc0f5cc0e5cc0c5cc0b5cc095,
        0xcc085cc075cc065cc055cc045cc035cc025cc025cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6bffe6bff76bfe96bfd36bfb66bf936bf686bf376beff6bec06be7b6be2f6bdd,
        0xe6bd866bd286bcc46bc5b6bbec6bb796bb006ba826b9ff6b9796b8ed6b85e6b7,
        0xca6b7336b6986b5fa6b5596b4b46b40d6b3636b2b66b2076b1556b0a26afec6a,
        0xf356ae7c6adc16ad056ac486ab8a6aaca6aa096a9476a8856a7c26a6fe6a63a6,
        0xa5756a4b06a3eb6a3256a2606a19a6a0d46a00e69f4869e8369dbd69cf869c33,
        0x69b6e69aaa699e6699226985f6979c696da696186955769497693d7693186925,
        0x96919b690dd6902168f6468ea968def68d3568c7b68bc368b0b68a546899e688,
        0xe96883468780686cd6861b68569684b9684096835a682ac681fe68151680a567,
        0xffa67f5067ea667dfe67d5667caf67c0867b6367abe67a1a67977678d4678336,
        0x7792676f267652675b46751667479673dc67341672a66720c67172670da67042,
        0x66fab66f1466e7e66de966d5566cc166c2e66b9c66b0a66a79669e966959668c,
        0xa6683c667af66722666956660a6657f664f46646b663e166359662d16624a661,
        0xc36613d660b86603365faf65f2b65ea865e2565da365d2265ca165c2165ba165,
        0xb2265aa465a26659a86592b658af65833657b86573d656c365649655d0655576,
        0x54df65467653f065379653036528d65218651a36512f650bb6504864fd564f62,
        0x64ef164e7f64e0e64d9d64d2d64cbe64c4e64be064b7164b0364a9664a29649b,
        0xc64950648e4648796480e647a364739646cf64666645fd645956452d644c5644,
        0x5d643f6643906432a642c46425e641f96419564130640cc640696400663fa363,
        0xf4063ede63e7c63e1b63dba63d5963cf963c9963c3963bda63b7b63b1c63abe6,
        0x3a6063a02639a563948638eb6388e63832637d76377b63720636c56366b63611,
        0x635b76355d63504634ab63452633fa633a26334a632f26329b63244631ee6319,
        0x763141630eb630966304162fec62f9762f4362eef62e9b62e4762df462da162d,
        0x4e62cfc62ca962c5762c0662bb462b6362b1262ac162a7162a21629d16298162,
        0x932628e36289462845627f7627a86275a6270d626bf6267262625625d86258c6,
        0x253f624f3624a76245c62410623c56237a62330622e56229b6225162207621bd,
        0x621746212b620e262099620516200861fc061f7861f3161ee961ea261e5b61e1,
        0x461dce61d8761d4161cfb61cb561c6f61c2a61be561ba061b5b61b1661ad261a,
        0x8e61a4a61a06619c26197f6193b618f8618b56187361830617ee617ac6176a61,
        0x728616e6616a56166461623615e2615a16156161520614e0614a061460614216,
        0x13e1613a26136361324612e5612a7612686122a611ec611ae6117061133610f5,
        0x610b86107b6103e6100160fc560f8860f4c60f1060ed460e9860e5d60e2160de,
        0x660dab60d7060d3560cfa60cc060c8660c4b60c1160bd760b9e60b6460b2b60a,
        0xf160ab860a7f60a4660a0e609d56099d609646092c608f4608bd608856084d60,
        0x816607df607a8607716073a60703606cd60697606606062a605f4605be605896,
        0x05536051e604e9604b36047e6044a60415603e0603ac60378603436030f602db,
        0x602a860274602406020d601da601a760174601416010e600dc600a9600776004,
        0x5600125ffe05ffaf5ff7d5ff4b5ff1a5fee95feb75fe865fe555fe255fdf45fd,
        0xc35fd935fd625fd325fd025fcd25fca25fc735fc435fc135fbe45fbb55fb865f,
        0xb575fb285faf95faca5fa9c5fa6d5fa3f5fa115f9e35f9b55f9875f9595f92c5,
        0xf8fe5f8d15f8a35f8765f8495f81c5f7f05f7c35f7965f76a5f73d5f7115f6e5,
        0x5f6b95f68d5f6615f6355f60a5f5de5f5b35f5885f55d5f5325f5075f4dc5f4b,
        0x15f4865f45c5f4325f4075f3dd5f3b35f3895f35f5f3355f30c5f2e25f2b95f2,
        0x8f5f2665f23d5f2145f1eb5f1c25f1995f1715f1485f1205f0f85f0cf5f0a75f,
        0x07f5f0575f0305f0085efe05efb95ef915ef6a5ef435ef1c5eef55eece5eea75,
        0xee805ee5a5ee335ee0d5ede75edc05ed9a5ed745ed4e5ed295ed035ecdd5ecb8,
        0x5ec925ec6d5ec485ec235ebfe5ebd95ebb45eb8f5eb6a5eb465eb215eafd5ead,
        0x95eab45ea905ea6c5ea485ea255ea015e9dd5e9ba5e9965e9735e9505e92d5e9,
        0x095e8e65e8c45e8a15e87e5e85b5e8395e8175e7f45e7d25e7b05e78e5e76c5e,
        0x74a5e7285e7065e6e55e6c35e6a25e6815e65f5e63e5e61d5e5fc5e5db5e5ba5,
        0xe59a5e5795e5585e5385e5185e4f75e4d75e4b75e4975e4775e4575e4385e418,
        0x5e3f85e3d95e3b95e39a5e37b5e35c5e33d5e31e5e2ff5e2e05e2c15e2a35e28,
        0x45e2665e2475e2295e20b5e1ed5e1cf5e1b15e1935e1755e1575e13a5e11c5e0,
        0xff5e0e25e0c45e0a75e08a5e06d5e0505e0335e0165dffa5dfdd5dfc15dfa45d,
        0xf885df6c5df4f5df335df175defb5dee05dec45dea85de8c5de715de565de3a5,
        0xde1f5de045dde95ddce5ddb35dd985dd7d5dd625dd485dd2d5dd135dcf85dcde,
        0x5dcc45dcaa5dc905dc765dc5c5dc425dc285dc0f5dbf55dbdc5dbc25dba95db9,
        0x05db775db5d5db445db2c5db135dafa5dae15dac95dab05da985da7f5da675da,
        0x4f5da375da1f5da075d9ef5d9d75d9bf5d9a85d9905d9795d9615d94a5d9335d,
        0x91c5d9045d8ed5d8d75d8c05d8a95d8925d87c5d8655d84f5d8385d8225d80c5,
        0xd7f65d7e05d7ca5d7b45d79e5d7885d7725d75d5d7475d7325d71d5d7075d6f2,
        0x5d6dd5d6c85d6b35d69e5d6895d6755d6605d64b5d6375d6225d60e5d5fa5d5e,
        0x65d5d25d5be5d5aa5d5965d5825d56e5d55b5d5475d5345d5205d50d5d4fa5d4,
        0xe65d4d35d4c05d4ad5d49b5d4885d4755d4625d4505d43d5d42b5d4195d4075d,
        0x3f45d3e25d3d05d3be5d3ad5d39b5d3895d3785d3665d3555d3435d3325d3215,
        0xd3105d2fe5d2ed5d2dd5d2cc5d2bb5d2aa5d29a5d2895d2795d2685d2585d248,
        0x5d2385d2285d2185d2085d1f85d1e85d1d95d1c95d1ba5d1aa5d19b5d18c5d17,
        0xc5d16d5d15e5d14f5d1405d1325d1235d1145d1065d0f75d0e95d0da5d0cc5d0,
        0xbe5d0b05d0a25d0945d0865d0785d06b5d05d5d04f5d0425d0355d0275d01a5d,
        0x00d5d0005cff35cfe65cfd95cfcc5cfc05cfb35cfa75cf9a5cf8e5cf825cf755,
        0xcf695cf5d5cf515cf455cf3a5cf2e5cf225cf175cf0b5cf005cef55cee95cede,
        0x5ced35cec85cebd5ceb25cea85ce9d5ce925ce885ce7d5ce735ce695ce5f5ce5,
        0x55ce4b5ce415ce375ce2d5ce235ce1a5ce105ce075cdfd5cdf45cdeb5cde25cd,
        0xd95cdd05cdc75cdbe5cdb55cdad5cda45cd9c5cd935cd8b5cd835cd7b5cd735c,
        0xd6b5cd635cd5b5cd535cd4c5cd445cd3d5cd355cd2e5cd275cd205cd185cd125,
        0xcd0b5cd045ccfd5ccf75ccf05ccea5cce35ccdd5ccd75ccd15cccb5ccc55ccbf,
        0x5ccb95ccb35ccae5cca85cca35cc9d5cc985cc935cc8e5cc895cc845cc7f5cc7,
        0xa5cc765cc715cc6d5cc685cc645cc605cc5c5cc585cc545cc505cc4c5cc495cc,
        0x455cc415cc3e5cc3b5cc385cc345cc315cc2e5cc2b5cc295cc265cc235cc215c,
        0xc1e5cc1c5cc1a5cc185cc165cc145cc125cc105cc0e5cc0d5cc0b5cc0a5cc095,
        0xcc075cc065cc055cc045cc035cc035cc025cc015cc015cc015cc005cc005cc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 83 144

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
        checkHeight grid (reachTick 83 144) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 83 144 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 83 144 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 83 144 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 83 144 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 83 144 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP083P144
