import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P122

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000667ff667fd667fa667f5667ee667e7667de667d3667c7667ba667ab6679,
        0xb6678a66777667636674e667376671f66706666ec666d0666b36669566675666,
        0x54666326660f665ea665c56659e665766654d66523664f8664cb6649d6646f66,
        0x43f6640f663dd663aa66376663426630c662d56629d662656622b661f1661b66,
        0x617a6613d660ff660c0660816604065fff65fbd65f7b65f3865ef465eaf65e69,
        0x65e2365ddc65d9565d4d65d0465cbb65c7165c2765bdc65b9065b4465af765aa,
        0xa65a5c65a0e659bf6597065921658d1658806582f657de6578c6573a656e8656,
        0x9565642655ef6559b65547654f26549e65449653f36539e65348652f26529c65,
        0x245651ee6519765140650e9650916503a64fe264f8a64f3164ed964e8164e286,
        0x4dcf64d7664d1d64cc464c6b64c1264bb864b5f64b0564aac64a52649f86499f,
        0x64945648eb6489164837647dd647836472a646d0646766461c645c2645686450,
        0xe644b46445a64400643a66434c642f3642996423f641e66418c64133640d9640,
        0x806402663fcd63f7463f1b63ec263e6963e1063db763d5e63d0663cad63c5563,
        0xbfc63ba463b4c63af463a9c63a44639ed639956393e638e66388f63838637e16,
        0x378a63733636dc6368663630635d9635836352d634d7634826342c633d763381,
        0x6332c632d7632826322d631d96318463130630dc630886303462fe062f8c62f3,
        0x962ee662e9362e4062ded62d9a62d4862cf562ca362c5162bff62bad62b5c62b,
        0x0a62ab962a6862a17629c66297562925628d46288462834627e4627956274562,
        0x6f6626a76265862609625ba6256b6251d624cf6248162433623e5623976234a6,
        0x22fd622b06226362216621c96217d62130620e4620986204d6200161fb561f6a,
        0x61f1f61ed461e8961e3e61df461da961d5f61d1561ccb61c8261c3861bef61ba,
        0x561b5c61b1361acb61a8261a3a619f1619a9619616191a618d26188a61843617,
        0xfc617b56176e61727616e16169a616546160e615c8615826153d614f7614b261,
        0x46d61428613e36139e6135a61315612d16128d6124961206611c26117e6113b6,
        0x10f8610b5610726102f60fed60faa60f6860f2660ee460ea260e6160e1f60dde,
        0x60d9c60d5b60d1a60cda60c9960c5860c1860bd860b9860b5860b1860ad860a9,
        0x960a5a60a1a609db6099c6095e6091f608e1608a26086460826607e8607aa607,
        0x6c6072f606f2606b4606776063a605fd605c160584605486050b604cf6049360,
        0x4576041c603e0603a5603696032e602f3602b86027d6024260208601cd601936,
        0x01596011f600e5600ab60072600385ffff5ffc65ff8c5ff545ff1b5fee25fea9,
        0x5fe715fe385fe005fdc85fd905fd585fd215fce95fcb25fc7a5fc435fc0c5fbd,
        0x55fb9e5fb675fb315fafa5fac45fa8e5fa585fa225f9ec5f9b65f9805f94b5f9,
        0x155f8e05f8ab5f8765f8415f80c5f7d85f7a35f76f5f73a5f7065f6d25f69e5f,
        0x66a5f6365f6035f5cf5f59c5f5695f5365f5035f4d05f49d5f46a5f4385f4055,
        0xf3d35f3a05f36e5f33c5f30a5f2d95f2a75f2755f2445f2135f1e15f1b05f17f,
        0x5f14e5f11e5f0ed5f0bc5f08c5f05b5f02b5effb5efcb5ef9b5ef6b5ef3c5ef0,
        0xc5eedd5eead5ee7e5ee4f5ee205edf15edc25ed935ed655ed365ed085ecd95ec,
        0xab5ec7d5ec4f5ec215ebf35ebc65eb985eb6b5eb3d5eb105eae35eab65ea895e,
        0xa5c5ea2f5ea025e9d65e9a95e97d5e9515e9255e8f95e8cd5e8a15e8755e8495,
        0xe81e5e7f25e7c75e79c5e7715e7455e71b5e6f05e6c55e69a5e6705e6455e61b,
        0x5e5f15e5c65e59c5e5725e5485e51f5e4f55e4cb5e4a25e4785e44f5e4265e3f,
        0xd5e3d45e3ab5e3825e3595e3315e3085e2e05e2b75e28f5e2675e23f5e2175e1,
        0xef5e1c75e1a05e1785e1505e1295e1025e0da5e0b35e08c5e0655e03e5e0185d,
        0xff15dfca5dfa45df7d5df575df315df0b5dee55debf5de995de735de4d5de285,
        0xde025dddd5ddb85dd925dd6d5dd485dd235dcfe5dcd95dcb55dc905dc6c5dc47,
        0x5dc235dbff5dbda5dbb65db925db6e5db4b5db275db035dae05dabc5da995da7,
        0x55da525da2f5da0c5d9e95d9c65d9a35d9815d95e5d93c5d9195d8f75d8d55d8,
        0xb25d8905d86e5d84c5d82a5d8095d7e75d7c55d7a45d7835d7615d7405d71f5d,
        0x6fe5d6dd5d6bc5d69b5d67a5d65a5d6395d6185d5f85d5d85d5b75d5975d5775,
        0xd5575d5375d5175d4f85d4d85d4b85d4995d47a5d45a5d43b5d41c5d3fd5d3de,
        0x5d3bf5d3a05d3815d3625d3445d3255d3075d2e85d2ca5d2ac5d28e5d2705d25,
        0x25d2345d2165d1f85d1db5d1bd5d1a05d1825d1655d1485d12b5d10e5d0f15d0,
        0xd45d0b75d09a5d07d5d0615d0445d0285d00c5cfef5cfd35cfb75cf9b5cf7f5c,
        0xf635cf475cf2c5cf105cef45ced95cebd5cea25ce875ce6c5ce515ce365ce1b5,
        0xce005cde55cdca5cdb05cd955cd7b5cd605cd465cd2c5cd125ccf85ccde5ccc4,
        0x5ccaa5cc905cc765cc5d5cc435cc2a5cc105cbf75cbde5cbc55cbac5cb935cb7,
        0xa5cb615cb485cb305cb175cafe5cae65cace5cab55ca9d5ca855ca6d5ca555ca,
        0x3d5ca255ca0d5c9f65c9de5c9c75c9af5c9985c9805c9695c9525c93b5c9245c,
        0x90d5c8f65c8e05c8c95c8b25c89c5c8855c86f5c8595c8425c82c5c8165c8005,
        0xc7ea5c7d45c7bf5c7a95c7935c77e5c7685c7535c73e5c7285c7135c6fe5c6e9,
        0x5c6d45c6bf5c6ab5c6965c6815c66d5c6585c6445c6305c61b5c6075c5f35c5d,
        0xf5c5cb5c5b75c5a45c5905c57c5c5695c5555c5425c52e5c51b5c5085c4f55c4,
        0xe25c4cf5c4bc5c4a95c4975c4845c4715c45f5c44c5c43a5c4285c4165c4045c,
        0x3f25c3e05c3ce5c3bc5c3aa5c3985c3875c3755c3645c3535c3415c3305c31f5,
        0xc30e5c2fd5c2ec5c2db5c2cb5c2ba5c2a95c2995c2885c2785c2685c2585c247,
        0x5c2375c2275c2185c2085c1f85c1e85c1d95c1c95c1ba5c1aa5c19b5c18c5c17,
        0xd5c16e5c15f5c1505c1415c1325c1245c1155c1075c0f85c0ea5c0dc5c0cd5c0,
        0xbf5c0b15c0a35c0955c0885c07a5c06c5c05f5c0515c0445c0365c0295c01c5c,
        0x00f5c0025bff55bfe85bfdb5bfce5bfc25bfb55bfa95bf9c5bf905bf845bf785,
        0xbf6c5bf605bf545bf485bf3c5bf305bf255bf195bf0e5bf025bef75beec5bee1,
        0x5bed65becb5bec05beb55beaa5bea05be955be8b5be805be765be6c5be615be5,
        0x75be4d5be435be395be305be265be1c5be135be095be005bdf75bdee5bde45bd,
        0xdb5bdd25bdca5bdc15bdb85bdaf5bda75bd9e5bd965bd8e5bd855bd7d5bd755b,
        0xd6d5bd655bd5e5bd565bd4e5bd475bd3f5bd385bd305bd295bd225bd1b5bd145,
        0xbd0d5bd065bd005bcf95bcf25bcec5bce65bcdf5bcd95bcd35bccd5bcc75bcc1,
        0x5bcbb5bcb65bcb05bcaa5bca55bca05bc9a5bc955bc905bc8b5bc865bc815bc7,
        0xc5bc785bc735bc6f5bc6a5bc665bc625bc5e5bc595bc565bc525bc4e5bc4a5bc,
        0x475bc435bc405bc3c5bc395bc365bc335bc305bc2d5bc2a5bc275bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0e5bc0c5bc0b5bc095,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x66800667fe667fb667f7667f2667eb667e2667d8667cd667c1667b3667a36679,
        0x3667816676d66759667436672b66713666f9666de666c1666a46668566664666,
        0x4366620665fd665d8665b16658a66562665386650d664e1664b4664866645766,
        0x427663f6663c3663906635c66327662f0662b966281662486620e661d3661986,
        0x615b6611e660df660a0660606602065fde65f9c65f5965f1665ed165e8c65e46,
        0x65e0065db965d7165d2965ce065c9665c4c65c0165bb665b6a65b1d65ad065a8,
        0x365a35659e76599865948658f9658a86585865807657b56576365711656bf656,
        0x6c65618655c5655716551c654c8654736541e653c8653736531d652c76527065,
        0x21a651c36516c65114650bd650656500e64fb664f5d64f0564ead64e5464dfc6,
        0x4da364d4a64cf164c9864c3e64be564b8c64b3264ad964a7f64a25649cc64972,
        0x64918648be648646480a647b064756646fc646a364649645ef645956453b644e,
        0x1644876442d643d36437964320642c66426c64212641b96415f64106640ac640,
        0x5363ffa63fa063f4763eee63e9563e3c63de363d8b63d3263cd963c8163c2963,
        0xbd063b7863b2063ac863a7063a18639c16396963912638ba638636380c637b56,
        0x375e63708636b16365b63604635ae6355863502634ac6345763401633ac63357,
        0x63301632ac6325863203631ae6315a63106630b26305e6300a62fb662f6362f0,
        0xf62ebc62e6962e1662dc362d7162d1e62ccc62c7a62c2862bd662b8462b3362a,
        0xe162a9062a3f629ee6299e6294d628fd628ac6285c6280c627bd6276d6271d62,
        0x6ce6267f62630625e16259362544624f6624a86245a6240c623be62371623236,
        0x22d6622896223c621ef621a3621576210a620be620726202761fdb61f9061f44,
        0x61ef961eae61e6461e1961dcf61d8461d3a61cf061ca661c5d61c1361bca61b8,
        0x161b3861aef61aa661a5e61a16619cd619856193d618f6618ae618676181f617,
        0xd8617916174b61704616be6167761631615eb615a5615606151a614d56148f61,
        0x44a61405613c16137c61338612f3612af6126b61227611e4611a06115d611196,
        0x10d661093610516100e60fcc60f8960f4760f0560ec360e8160e4060dfe60dbd,
        0x60d7c60d3b60cfa60cb960c7960c3860bf860bb860b7860b3860af860ab960a7,
        0x960a3a609fb609bc6097d6093e60900608c1608836084560807607c96078b607,
        0x4e60710606d360696606596061c605df605a2605666052a604ed604b16047560,
        0x439603fe603c2603876034c60310602d56029b6026060225601eb601b0601766,
        0x013c60102600c86008f600556001c5ffe25ffa95ff705ff375fefe5fec65fe8d,
        0x5fe555fe1c5fde45fdac5fd745fd3c5fd055fccd5fc965fc5f5fc275fbf05fbb,
        0x95fb835fb4c5fb165fadf5faa95fa735fa3d5fa075f9d15f99b5f9665f9305f8,
        0xfb5f8c65f8905f85c5f8275f7f25f7bd5f7895f7545f7205f6ec5f6b85f6845f,
        0x6505f61d5f5e95f5b65f5825f54f5f51c5f4e95f4b65f4835f4515f41e5f3ec5,
        0xf3ba5f3875f3555f3235f2f15f2c05f28e5f25d5f22b5f1fa5f1c95f1985f167,
        0x5f1365f1055f0d55f0a45f0745f0435f0135efe35efb35ef835ef535ef245eef,
        0x45eec55ee965ee665ee375ee085edd95edab5ed7c5ed4d5ed1f5ecf05ecc25ec,
        0x945ec665ec385ec0a5ebdc5ebaf5eb815eb545eb265eaf95eacc5ea9f5ea725e,
        0xa455ea195e9ec5e9c05e9935e9675e93b5e90f5e8e35e8b75e88b5e85f5e8345,
        0xe8085e7dd5e7b15e7865e75b5e7305e7055e6da5e6b05e6855e65a5e6305e606,
        0x5e5db5e5b15e5875e55d5e5345e50a5e4e05e4b75e48d5e4645e43b5e4115e3e,
        0x85e3bf5e3975e36e5e3455e31c5e2f45e2cc5e2a35e27b5e2535e22b5e2035e1,
        0xdb5e1b35e18c5e1645e13d5e1155e0ee5e0c75e0a05e0795e0525e02b5e0045d,
        0xfde5dfb75df915df6a5df445df1e5def85ded25deac5de865de605de3b5de155,
        0xddf05ddca5dda55dd805dd5b5dd365dd115dcec5dcc75dca25dc7e5dc595dc35,
        0x5dc115dbec5dbc85dba45db805db5c5db395db155daf15dace5daaa5da875da6,
        0x45da415da1e5d9fb5d9d85d9b55d9925d96f5d94d5d92a5d9085d8e65d8c35d8,
        0xa15d87f5d85d5d83b5d81a5d7f85d7d65d7b55d7935d7725d7515d72f5d70e5d,
        0x6ed5d6cc5d6ab5d68b5d66a5d6495d6295d6085d5e85d5c85d5a75d5875d5675,
        0xd5475d5275d5085d4e85d4c85d4a95d4895d46a5d44b5d42b5d40c5d3ed5d3ce,
        0x5d3af5d3905d3725d3535d3355d3165d2f85d2d95d2bb5d29d5d27f5d2615d24,
        0x35d2255d2075d1ea5d1cc5d1af5d1915d1745d1565d1395d11c5d0ff5d0e25d0,
        0xc55d0a95d08c5d06f5d0535d0365d01a5cffd5cfe15cfc55cfa95cf8d5cf715c,
        0xf555cf395cf1e5cf025cee75cecb5ceb05ce955ce795ce5e5ce435ce285ce0d5,
        0xcdf25cdd85cdbd5cda25cd885cd6e5cd535cd395cd1f5cd055cceb5ccd15ccb7,
        0x5cc9d5cc835cc6a5cc505cc375cc1d5cc045cbeb5cbd15cbb85cb9f5cb865cb6,
        0xd5cb555cb3c5cb235cb0b5caf25cada5cac15caa95ca915ca795ca615ca495ca,
        0x315ca195ca025c9ea5c9d25c9bb5c9a35c98c5c9755c95e5c9475c9305c9195c,
        0x9025c8eb5c8d45c8be5c8a75c8915c87a5c8645c84e5c8375c8215c80b5c7f55,
        0xc7df5c7ca5c7b45c79e5c7895c7735c75e5c7485c7335c71e5c7095c6f45c6df,
        0x5c6ca5c6b55c6a05c68c5c6775c6635c64e5c63a5c6265c6115c5fd5c5e95c5d,
        0x55c5c15c5ad5c59a5c5865c5725c55f5c54b5c5385c5255c5125c4fe5c4eb5c4,
        0xd85c4c65c4b35c4a05c48d5c47b5c4685c4565c4435c4315c41f5c40d5c3fb5c,
        0x3e95c3d75c3c55c3b35c3a15c3905c37e5c36d5c35b5c34a5c3395c3285c3175,
        0xc3065c2f55c2e45c2d35c2c25c2b25c2a15c2915c2805c2705c2605c2505c23f,
        0x5c22f5c2205c2105c2005c1f05c1e15c1d15c1c25c1b25c1a35c1945c1845c17,
        0x55c1665c1575c1495c13a5c12b5c11c5c10e5c0ff5c0f15c0e35c0d55c0c65c0,
        0xb85c0aa5c09c5c08f5c0815c0735c0655c0585c04a5c03d5c0305c0235c0155c,
        0x0085bffb5bfee5bfe25bfd55bfc85bfbc5bfaf5bfa35bf965bf8a5bf7e5bf725,
        0xbf665bf5a5bf4e5bf425bf365bf2b5bf1f5bf135bf085befd5bef15bee65bedb,
        0x5bed05bec55beba5beb05bea55be9a5be905be855be7b5be715be665be5c5be5,
        0x25be485be3e5be355be2b5be215be185be0e5be055bdfb5bdf25bde95bde05bd,
        0xd75bdce5bdc55bdbc5bdb45bdab5bda35bd9a5bd925bd8a5bd815bd795bd715b,
        0xd695bd615bd5a5bd525bd4a5bd435bd3b5bd345bd2d5bd265bd1f5bd185bd115,
        0xbd0a5bd035bcfc5bcf65bcef5bce95bce25bcdc5bcd65bcd05bcca5bcc45bcbe,
        0x5bcb85bcb35bcad5bca85bca25bc9d5bc985bc935bc8d5bc885bc845bc7f5bc7,
        0xa5bc755bc715bc6c5bc685bc645bc605bc5c5bc575bc545bc505bc4c5bc485bc,
        0x455bc415bc3e5bc3b5bc375bc345bc315bc2e5bc2b5bc295bc265bc235bc215b,
        0xc1e5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5bc095,
        0xbc075bc065bc055bc045bc035bc035bc025bc015bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 122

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
        checkHeight grid (reachTick 79 122) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 122 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 122 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 122 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 122 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 122 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P122
