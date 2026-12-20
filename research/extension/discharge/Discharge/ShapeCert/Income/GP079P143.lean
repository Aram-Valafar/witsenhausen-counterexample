import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P143

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000006bbfc6bbef6bbda6bbbd6bb986bb6b6bb356baf86bab36ba676ba136b9b,
        0x86b9566b8ed6b87d6b8086b78c6b70a6b6826b5f56b5626b4cb6b42f6b38e6b2,
        0xe96b2406b1926b0e16b02d6af756aeba6adfd6ad3d6ac7a6abb56aaee6aa256a,
        0x95a6a88e6a7bf6a6f06a61f6a54e6a47b6a3a76a2d36a1fe6a1296a05369f7d6,
        0x9ea669dcf69cf969c2269b4b69a756999e698c8697f26971c69647695726949e,
        0x693ca692f769224691526908168fb068ee068e1068d4268c7468ba768adb68a0,
        0xf689446887b687b2686ea686226855c68497683d26830e6824c6818a680c9680,
        0x0967f4a67e8c67dcf67d1267c5767b9c67ae367a2a67973678bc678066775167,
        0x69d675ea6753767486673d66732667277671ca6711d6707166fc666f1b66e726,
        0x6dc966d2266c7b66bd566b3066a8b669e866945668a36680266762666c266624,
        0x66586664e96644c663b1663166627c661e36614a660b36601b65f8565ef065e5,
        0xb65dc765d3365ca165c0f65b7d65aed65a5d659cd6593f658b16582465797657,
        0x0b65680655f56556b654e265459653d165349652c26523c651b665131650ad65,
        0x02964fa664f2364ea164e1f64d9e64d1e64c9e64c1f64ba064b2264aa464a276,
        0x49aa6492e648b364838647bd64743646ca64651645d864560644e964472643fc,
        0x64386643106429b64227641b26413f640cc6405963fe763f7563f0463e9363e2,
        0x363db363d4363cd463c6563bf763b8963b1c63aaf63a43639d76396b63900638,
        0x956382a637c063757636ed636846361c635b46354c634e56347e63417633b163,
        0x34b632e6632816321c631b863154630f06308d6302a62fc862f6562f0462ea26,
        0x2e4162de062d8062d2062cc062c6062c0162ba262b4462ae662a8862a2a629cd,
        0x6297062914628b86285c62800627a56274a626ef626956263b625e1625886252,
        0xe624d56247d62425623cd623756231d622c66226f62219621c36216d62117620,
        0xc16206c6201761fc361f6e61f1a61ec661e7361e1f61dcc61d7961d2761cd561,
        0xc8361c3161bdf61b8e61b3d61aec61a9c61a4c619fc619ac6195c6190d618be6,
        0x186f61821617d26178461736616e96169b6164e61601615b5615686151c614d0,
        0x6148461439613ed613a2613576130d612c2612786122e611e46119b611516110,
        0x8610bf610766102e60fe660f9e60f5660f0e60ec660e7f60e3860df160dab60d,
        0x6460d1e60cd860c9260c4c60c0760bc160b7c60b3760af360aae60a6a60a2660,
        0x9e26099e6095b60917608d4608916084e6080c607c9607876074560703606c16,
        0x06806063e605fd605bc6057b6053b604fa604ba6047a6043a603fa603ba6037b,
        0x6033c602fd602be6027f6024060202601c460185601486010a600cc6008f6005,
        0x1600145ffd75ff9b5ff5e5ff225fee55fea95fe6d5fe315fdf65fdba5fd7f5fd,
        0x445fd085fcce5fc935fc585fc1e5fbe45fba95fb6f5fb365fafc5fac25fa895f,
        0xa505fa175f9de5f9a55f96c5f9345f8fc5f8c35f88b5f8535f81c5f7e45f7ac5,
        0xf7755f73e5f7075f6d05f6995f6625f62c5f5f65f5bf5f5895f5535f51e5f4e8,
        0x5f4b25f47d5f4485f4135f3de5f3a95f3745f33f5f30b5f2d75f2a25f26e5f23,
        0xa5f2075f1d35f19f5f16c5f1395f1065f0d35f0a05f06d5f03a5f0085efd55ef,
        0xa35ef715ef3f5ef0d5eedb5eeaa5ee785ee475ee165ede55edb35ed835ed525e,
        0xd215ecf15ecc05ec905ec605ec305ec005ebd05eba05eb715eb415eb125eae35,
        0xeab45ea855ea565ea275e9f95e9ca5e99c5e96e5e93f5e9115e8e35e8b65e888,
        0x5e85a5e82d5e8005e7d25e7a55e7785e74b5e71f5e6f25e6c55e6995e66d5e64,
        0x05e6145e5e85e5bc5e5915e5655e5395e50e5e4e25e4b75e48c5e4615e4365e4,
        0x0b5e3e15e3b65e38c5e3615e3375e30d5e2e35e2b95e28f5e2655e23c5e2125e,
        0x1e95e1bf5e1965e16d5e1445e11b5e0f25e0ca5e0a15e0785e0505e0285e0005,
        0xdfd75dfaf5df885df605df385df115dee95dec25de9a5de735de4c5de255ddfe,
        0x5ddd85ddb15dd8a5dd645dd3d5dd175dcf15dccb5dca55dc7f5dc595dc345dc0,
        0xe5dbe85dbc35db9e5db795db535db2e5db095dae55dac05da9b5da775da525da,
        0x2e5da0a5d9e65d9c15d99e5d97a5d9565d9325d90f5d8eb5d8c85d8a45d8815d,
        0x85e5d83b5d8185d7f55d7d25d7b05d78d5d76b5d7485d7265d7045d6e25d6c05,
        0xd69e5d67c5d65a5d6395d6175d5f65d5d45d5b35d5925d5715d5505d52f5d50e,
        0x5d4ed5d4cc5d4ac5d48b5d46b5d44b5d42a5d40a5d3ea5d3ca5d3ab5d38b5d36,
        0xb5d34b5d32c5d30d5d2ed5d2ce5d2af5d2905d2715d2525d2335d2145d1f65d1,
        0xd75d1b95d19a5d17c5d15e5d1405d1225d1045d0e65d0c85d0ab5d08d5d0705d,
        0x0525d0355d0185cffa5cfdd5cfc05cfa35cf875cf6a5cf4d5cf315cf145cef85,
        0xcedc5cebf5cea35ce875ce6b5ce4f5ce335ce185cdfc5cde15cdc55cdaa5cd8e,
        0x5cd735cd585cd3d5cd225cd075ccec5ccd25ccb75cc9d5cc825cc685cc4d5cc3,
        0x35cc195cbff5cbe55cbcb5cbb15cb985cb7e5cb655cb4b5cb325cb185caff5ca,
        0xe65cacd5cab45ca9b5ca825ca6a5ca515ca395ca205ca085c9ef5c9d75c9bf5c,
        0x9a75c98f5c9775c95f5c9475c9305c9185c9015c8e95c8d25c8bb5c8a45c88d5,
        0xc8765c85f5c8485c8315c81a5c8045c7ed5c7d75c7c05c7aa5c7945c77e5c768,
        0x5c7525c73c5c7265c7115c6fb5c6e55c6d05c6bb5c6a55c6905c67b5c6665c65,
        0x15c63c5c6275c6125c5fe5c5e95c5d55c5c05c5ac5c5985c5845c56f5c55b5c5,
        0x485c5345c5205c50c5c4f95c4e55c4d25c4be5c4ab5c4985c4855c4725c45f5c,
        0x44c5c4395c4265c4145c4015c3ef5c3dc5c3ca5c3b85c3a65c3945c3825c3705,
        0xc35e5c34c5c33a5c3295c3175c3065c2f45c2e35c2d25c2c15c2b05c29f5c28e,
        0x5c27d5c26d5c25c5c24b5c23b5c22b5c21a5c20a5c1fa5c1ea5c1da5c1ca5c1b,
        0xa5c1ab5c19b5c18b5c17c5c16c5c15d5c14e5c13f5c1305c1215c1125c1035c0,
        0xf45c0e55c0d75c0c85c0ba5c0ac5c09d5c08f5c0815c0735c0655c0575c04a5c,
        0x03c5c02e5c0215c0135c0065bff95bfeb5bfde5bfd15bfc45bfb75bfab5bf9e5,
        0xbf915bf855bf785bf6c5bf605bf535bf475bf3b5bf2f5bf245bf185bf0c5bf00,
        0x5bef55bee95bede5bed35bec85bebc5beb15bea65be9c5be915be865be7b5be7,
        0x15be665be5c5be525be485be3d5be335be2a5be205be165be0c5be035bdf95bd,
        0xf05bde65bddd5bdd45bdcb5bdc25bdb95bdb05bda75bd9f5bd965bd8e5bd855b,
        0xd7d5bd755bd6c5bd645bd5c5bd555bd4d5bd455bd3d5bd365bd2e5bd275bd205,
        0xbd195bd115bd0a5bd045bcfd5bcf65bcef5bce95bce25bcdc5bcd65bccf5bcc9,
        0x5bcc35bcbd5bcb75bcb25bcac5bca65bca15bc9b5bc965bc915bc8c5bc875bc8,
        0x25bc7d5bc785bc735bc6f5bc6a5bc665bc615bc5d5bc595bc555bc515bc4d5bc,
        0x495bc465bc425bc3f5bc3b5bc385bc355bc325bc2f5bc2c5bc295bc265bc235b,
        0xc215bc1e5bc1c5bc1a5bc185bc165bc145bc125bc105bc0e5bc0d5bc0b5bc0a5,
        0xbc085bc075bc065bc055bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x6bbfe6bbf66bbe56bbcc6bbaa6bb816bb506bb166bad66ba8d6ba3d6b9e56b98,
        0x76b9216b8b56b8426b7c96b74a6b6c66b63b6b5ab6b5166b47d6b3de6b33b6b2,
        0x946b1e96b1396b0876afd16af176ae5b6ad9d6acdb6ac176ab516aa896a9bf6a,
        0x8f36a8266a7576a6876a5b66a4e46a4116a33d6a2686a1936a0bd69fe769f116,
        0x9e3a69d6469c8d69bb669adf69a09699326985c69787696b1695dc6950869434,
        0x693606928d691bb690e96901868f4768e7868da968cda68c0d68b4068a74689a,
        0x9688df688166874d68686685bf684f96843468370682ad681ea681296806967f,
        0xa967eeb67e2d67d7067cb467bf967b3f67a86679ce6791767860677ab676f667,
        0x64367590674de6742e6737d672ce6722067173670c66701b66f7066ec666e1d6,
        0x6d7566cce66c2866b8266add66a3966996668f466852667b26671266673665d5,
        0x665376649a663fe66363662c96622f66196660fe6606765fd065f3a65ea565e1,
        0x165d7d65cea65c5765bc665b3565aa465a1565986658f86586a657dd65751656,
        0xc56563a655b0655266549d654156538d653066527f651f965174650ef6506b64,
        0xfe764f6464ee264e6064ddf64d5e64cde64c5e64bdf64b6164ae364a65649e86,
        0x496c648f064875647fa64780647066468d646146459c64525644ad64437643c0,
        0x6434b642d564261641ec6417964105640926402063fae63f3c63ecb63e5b63de,
        0xb63d7b63d0c63c9d63c2e63bc063b5363ae563a7963a0c639a163935638ca638,
        0x5f637f56378b63722636b963650635e86358063518634b16344b633e46337e63,
        0x319632b36324e631ea6318663122630bf6305b62ff962f9662f3462ed362e716,
        0x2e1062db062d5062cf062c9062c3162bd262b7362b1562ab762a59629fc6299f,
        0x62942628e66288a6282e627d2627776271d626c2626686260e625b46255b6250,
        0x2624a962451623f9623a162349622f26229b62244621ee6219762142620ec620,
        0x976204261fed61f9861f4461ef061e9c61e4961df661da361d5061cfe61cac61,
        0xc5a61c0861bb761b6661b1561ac461a7461a24619d46198461935618e5618976,
        0x1848617f9617ab6175d61710616c26167561628615db6158e61542614f6614aa,
        0x6145e61413613c86137d61332612e76129d6125361209611bf611766112d610e,
        0x46109b610526100a60fc260f7a60f3260eea60ea360e5c60e1560dce60d8760d,
        0x4160cfb60cb560c6f60c2960be460b9f60b5a60b1560ad060a8c60a4860a0460,
        0x9c06097c60939608f6608b2608706082d607ea607a86076660724606e2606a06,
        0x065f6061e605dd6059c6055b6051a604da6049a6045a6041a603da6039b6035b,
        0x6031c602dd6029e6025f60221601e3601a46016660129600eb600ad600706003,
        0x35fff65ffb95ff7c5ff405ff035fec75fe8b5fe4f5fe135fdd85fd9c5fd615fd,
        0x265fceb5fcb05fc765fc3b5fc015fbc65fb8c5fb535fb195fadf5faa65fa6c5f,
        0xa335f9fa5f9c15f9895f9505f9185f8df5f8a75f86f5f8375f8005f7c85f7915,
        0xf7595f7225f6eb5f6b55f67e5f6475f6115f5db5f5a45f56e5f5385f5035f4cd,
        0x5f4985f4625f42d5f3f85f3c35f38e5f35a5f3255f2f15f2bd5f2885f2545f22,
        0x15f1ed5f1b95f1865f1525f11f5f0ec5f0b95f0865f0545f0215efef5efbc5ef,
        0x8a5ef585ef265eef45eec35ee915ee605ee2e5edfd5edcc5ed9b5ed6a5ed3a5e,
        0xd095ecd85eca85ec785ec485ec185ebe85ebb85eb895eb595eb2a5eafb5eacb5,
        0xea9c5ea6d5ea3f5ea105e9e15e9b35e9855e9565e9285e8fa5e8cd5e89f5e871,
        0x5e8445e8165e7e95e7bc5e78f5e7625e7355e7085e6dc5e6af5e6835e6565e62,
        0xa5e5fe5e5d25e5a65e57b5e54f5e5245e4f85e4cd5e4a25e4775e44c5e4215e3,
        0xf65e3cb5e3a15e3765e34c5e3225e2f85e2ce5e2a45e27a5e2505e2275e1fd5e,
        0x1d45e1ab5e1815e1585e12f5e1075e0de5e0b55e08d5e0645e03c5e0145dfec5,
        0xdfc35df9c5df745df4c5df245defd5ded55deae5de875de605de395de125ddeb,
        0x5ddc45dd9e5dd775dd515dd2a5dd045dcde5dcb85dc925dc6c5dc465dc215dbf,
        0xb5dbd65dbb05db8b5db665db415db1c5daf75dad25daae5da895da655da405da,
        0x1c5d9f85d9d45d9af5d98c5d9685d9445d9205d8fd5d8d95d8b65d8935d8705d,
        0x84c5d82a5d8075d7e45d7c15d79f5d77c5d75a5d7375d7155d6f35d6d15d6af5,
        0xd68d5d66b5d6495d6285d6065d5e55d5c45d5a25d5815d5605d53f5d51e5d4fd,
        0x5d4dd5d4bc5d49c5d47b5d45b5d43b5d41a5d3fa5d3da5d3ba5d39b5d37b5d35,
        0xb5d33c5d31c5d2fd5d2de5d2be5d29f5d2805d2615d2435d2245d2055d1e75d1,
        0xc85d1aa5d18b5d16d5d14f5d1315d1135d0f55d0d75d0b95d09c5d07e5d0615d,
        0x0435d0265d0095cfec5cfcf5cfb25cf955cf785cf5c5cf3f5cf225cf065ceea5,
        0xcecd5ceb15ce955ce795ce5d5ce415ce265ce0a5cdee5cdd35cdb75cd9c5cd81,
        0x5cd665cd4b5cd305cd155ccfa5ccdf5ccc45ccaa5cc8f5cc755cc5b5cc405cc2,
        0x65cc0c5cbf25cbd85cbbe5cba55cb8b5cb715cb585cb3e5cb255cb0c5caf35ca,
        0xda5cac15caa85ca8f5ca765ca5d5ca455ca2c5ca145c9fc5c9e35c9cb5c9b35c,
        0x99b5c9835c96b5c9535c93c5c9245c90d5c8f55c8de5c8c65c8af5c8985c8815,
        0xc86a5c8535c83c5c8265c80f5c7f85c7e25c7cc5c7b55c79f5c7895c7735c75d,
        0x5c7475c7315c71b5c7065c6f05c6db5c6c55c6b05c69b5c6855c6705c65b5c64,
        0x65c6325c61d5c6085c5f35c5df5c5cb5c5b65c5a25c58e5c57a5c5655c5525c5,
        0x3e5c52a5c5165c5025c4ef5c4db5c4c85c4b55c4a15c48e5c47b5c4685c4555c,
        0x4425c4305c41d5c40a5c3f85c3e55c3d35c3c15c3af5c39d5c38b5c3795c3675,
        0xc3555c3435c3325c3205c30f5c2fd5c2ec5c2db5c2c95c2b85c2a75c2975c286,
        0x5c2755c2645c2545c2435c2335c2225c2125c2025c1f25c1e25c1d25c1c25c1b,
        0x25c1a35c1935c1845c1745c1655c1565c1465c1375c1285c1195c10a5c0fc5c0,
        0xed5c0de5c0d05c0c15c0b35c0a45c0965c0885c07a5c06c5c05e5c0505c0435c,
        0x0355c0275c01a5c00d5bfff5bff25bfe55bfd85bfcb5bfbe5bfb15bfa45bf985,
        0xbf8b5bf7f5bf725bf665bf5a5bf4d5bf415bf355bf295bf1e5bf125bf065befb,
        0x5beef5bee45bed85becd5bec25beb75beac5bea15be965be8b5be815be765be6,
        0xc5be615be575be4d5be435be385be2e5be255be1b5be115be075bdfe5bdf45bd,
        0xeb5bde25bdd85bdcf5bdc65bdbd5bdb45bdac5bda35bd9a5bd925bd895bd815b,
        0xd795bd705bd685bd605bd585bd515bd495bd415bd3a5bd325bd2b5bd235bd1c5,
        0xbd155bd0e5bd075bd005bcf95bcf35bcec5bce55bcdf5bcd95bcd25bccc5bcc6,
        0x5bcc05bcba5bcb45bcaf5bca95bca45bc9e5bc995bc935bc8e5bc895bc845bc7,
        0xf5bc7a5bc765bc715bc6c5bc685bc645bc5f5bc5b5bc575bc535bc4f5bc4b5bc,
        0x485bc445bc405bc3d5bc3a5bc365bc335bc305bc2d5bc2a5bc275bc255bc225b,
        0xc205bc1d5bc1b5bc195bc175bc155bc135bc115bc0f5bc0d5bc0c5bc0a5bc095,
        0xbc085bc075bc055bc045bc045bc035bc025bc025bc015bc015bc005bc005bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 79 143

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
        checkHeight grid (reachTick 79 143) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 79 143 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid020 : Done (Earns Charts.extra .split₁ .second false)
        .split₁ .second false 79 143 :=
    scanned valid (by decide +kernel)

theorem paid030 : Done (Earns Charts.extra .split₁ .third false)
        .split₁ .third false 79 143 :=
    scanned valid (by decide +kernel)

theorem paid220 : Done (Earns Charts.extra .double₁ .second false)
        .double₁ .second false 79 143 :=
    scanned valid (by decide +kernel)

theorem paid230 : Done (Earns Charts.extra .double₁ .third false)
        .double₁ .third false 79 143 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP079P143
