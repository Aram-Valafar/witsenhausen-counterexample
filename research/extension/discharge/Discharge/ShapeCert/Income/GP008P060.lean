import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP008P060

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000005700056fff56ffd56ffb56ff856ff556ff056fec56fe656fe056fda56fd,
        0x256fca56fc256fb956faf56fa556f9a56f8e56f8256f7556f6856f5a56f4b56f,
        0x3c56f2c56f1c56f0b56ef956ee756ed456ec156ead56e9856e8356e6e56e5756,
        0xe4156e2956e1156df956de056dc656dac56d9256d7656d5b56d3e56d2256d045,
        0x6ce656cc856ca956c8956c6a56c4956c2856c0656be456bc256b9f56b7b56b57,
        0x56b3356b0e56ae856ac256a9c56a7556a4e56a26569fd569d5569ab569825695,
        0x85692d56902568d6568ab5687e5685156824567f7567c85679a5676b5673c567,
        0x0c566dc566ab5667a5664956617565e5565b3565805654d56519564e5564b156,
        0x47c5644756411563db563a55636f5633856300562c9562915625956220561e75,
        0x61ae561745613b56100560c65608b560505601455fd955f9d55f6055f2455ee7,
        0x55eaa55e6c55e2e55df055db255d7455d3555cf655cb655c7755c3755bf755bb,
        0x655b7655b3555af455ab255a7155a2f559ed559aa5596855925558e25589f558,
        0x5c55818557d4557905574c55707556c35567e55639555f4555ae555685552355,
        0x4dd55497554505540a553c35537c55335552ee552a75525f55217551cf551875,
        0x513f550f7550af550665501d54fd454f8b54f4254ef954eaf54e6654e1c54dd2,
        0x54d8854d3e54cf454caa54c5f54c1554bca54b7f54b3454ae954a9e54a5354a0,
        0x8549bc5497154925548d95488d54842547f5547a95475d54711546c554678546,
        0x2c545df5459254546544f9544ac5445f54412543c5543775432a542dd5428f54,
        0x242541f4541a7541595410b540be540705402253fd453f8653f3853eea53e9c5,
        0x3e4e53e0053db153d6353d1553cc653c7853c2a53bdb53b8d53b3e53aef53aa1,
        0x53a5253a04539b55396653917538c95387a5382b537dc5378d5373e536f0536a,
        0x15365253603535b45356553516534c75347853429533da5338b5333c532ed532,
        0x9e5324f53200531b05316153112530c3530745302552fd652f8752f3852ee952,
        0xe9a52e4b52dfc52dad52d5e52d0f52cc052c7152c2252bd352b8452b3552ae65,
        0x2a9752a48529f9529aa5295b5290d528be5286f52820527d25278352734526e5,
        0x5269752648525f9525ab5255c5250e524bf5247152422523d45238552337522e,
        0x95229a5224c521fe521b05216152113520c5520775202951fdb51f8d51f3f51e,
        0xf151ea351e5551e0751dba51d6c51d1e51cd051c8351c3551be851b9a51b4d51,
        0xaff51ab251a6551a17519ca5197d51930518e35189551848517fb517ae517625,
        0x1715516c85167b5162e515e25159551549514fc514b05146351417513cb5137e,
        0x51332512e65129a5124e51202511b65116a5111e510d2510865103b50fef50fa,
        0x350f5850f0c50ec150e7650e2a50ddf50d9450d4950cfe50cb350c6850c1d50b,
        0xd250b8750b3c50af250aa750a5d50a12509c85097d50933508e95089e5085450,
        0x80a507c0507765072c506e3506995064f50605505bc5057250529504df504965,
        0x044d50404503bb5037150328502e0502975024e50205501bc501745012b500e3,
        0x5009a500525000a4ffc24ff794ff314fee94fea14fe594fe124fdca4fd824fd3,
        0xb4fcf34fcac4fc644fc1d4fbd64fb8f4fb474fb004fab94fa734fa2c4f9e54f9,
        0x9e4f9584f9114f8cb4f8844f83e4f7f84f7b24f76b4f7254f6df4f69a4f6544f,
        0x60e4f5c84f5834f53d4f4f84f4b24f46d4f4284f3e34f39e4f3594f3144f2cf4,
        0xf28a4f2454f2014f1bc4f1784f1334f0ef4f0ab4f0674f0234efdf4ef9b4ef57,
        0x4ef134eecf4ee8c4ee484ee054edc14ed7e4ed3b4ecf84ecb54ec724ec2f4ebe,
        0xc4eba94eb664eb244eae14ea9f4ea5d4ea1a4e9d84e9964e9544e9124e8d04e8,
        0x8e4e84d4e80b4e7ca4e7884e7474e7054e6c44e6834e6424e6014e5c04e57f4e,
        0x53f4e4fe4e4bd4e47d4e43d4e3fc4e3bc4e37c4e33c4e2fc4e2bc4e27c4e23d4,
        0xe1fd4e1bd4e17e4e13f4e0ff4e0c04e0814e0424e0034dfc44df864df474df08,
        0x4deca4de8b4de4d4de0f4ddd14dd934dd554dd174dcd94dc9b4dc5e4dc204dbe,
        0x34dba54db684db2b4daee4dab14da744da374d9fb4d9be4d9814d9454d9094d8,
        0xcc4d8904d8544d8184d7dc4d7a04d7654d7294d6ed4d6b24d6774d63b4d6004d,
        0x5c54d58a4d54f4d5154d4da4d49f4d4654d42a4d3f04d3b64d37c4d3424d3084,
        0xd2ce4d2944d25b4d2214d1e84d1ae4d1754d13c4d1034d0ca4d0914d0584d01f,
        0x4cfe74cfae4cf764cf3e4cf064cecd4ce954ce5e4ce264cdee4cdb64cd7f4cd4,
        0x84cd104ccd94cca24cc6b4cc344cbfd4cbc74cb904cb5a4cb234caed4cab74ca,
        0x814ca4b4ca154c9df4c9a94c9744c93e4c9094c8d44c89f4c86a4c8354c8004c,
        0x7cb4c7964c7624c72d4c6f94c6c54c6914c65d4c6294c5f54c5c14c58e4c55a4,
        0xc5274c4f44c4c14c48e4c45b4c4284c3f54c3c34c3904c35e4c32c4c2f94c2c7,
        0x4c2954c2644c2324c2004c1cf4c19d4c16c4c13b4c10a4c0d94c0a84c0774c04,
        0x74c0164bfe64bfb64bf864bf554bf264bef64bec64be964be674be384be084bd,
        0xd94bdaa4bd7b4bd4d4bd1e4bcf04bcc14bc934bc654bc374bc094bbdb4bbad4b,
        0xb7f4bb524bb254baf74baca4ba9d4ba704ba444ba174b9eb4b9be4b9924b9664,
        0xb93a4b90e4b8e24b8b64b88b4b85f4b8344b8094b7de4b7b34b7884b75e4b733,
        0x4b7094b6de4b6b44b68a4b6604b6364b60d4b5e34b5ba4b5914b5674b53e4b51,
        0x54b4ed4b4c44b49c4b4734b44b4b4234b3fb4b3d34b3ab4b3844b35c4b3354b3,
        0x0e4b2e64b2c04b2994b2724b24c4b2254b1ff4b1d94b1b34b18d4b1674b1414b,
        0x11c4b0f74b0d14b0ac4b0874b0634b03e4b01a4aff54afd14afad4af894af654,
        0xaf414af1e4aefa4aed74aeb44ae914ae6e4ae4c4ae294ae074ade44adc24ada0,
        0x4ad7e4ad5d4ad3b4ad1a4acf84acd74acb64ac954ac754ac544ac344ac134abf,
        0x34abd34abb44ab944ab744ab554ab364ab174aaf84aad94aaba4aa9c4aa7e4aa,
        0x5f4aa414aa244aa064a9e84a9cb4a9ae4a9904a9744a9574a93a4a91e4a9014a,
        0x8e54a8c94a8ad4a8914a8764a85a4a83f4a8244a8094a7ee4a7d44a7b94a79f4,
        0xa7854a76b4a7514a7374a71e4a7054a6eb4a6d24a6b94a6a14a6884a6704a658,
        0x4a6404a6284a6104a5f84a5e14a5ca4a5b34a59c4a5854a56f4a5584a5424a52,
        0xc4a5164a5004a4eb4a4d54a4c04a4ab4a4964a4824a46d4a4594a4444a4304a4,
        0x1d4a4094a3f54a3e24a3cf4a3bc4a3a94a3974a3844a3724a3604a34e4a33c4a,
        0x32a4a3194a3084a2f74a2e64a2d54a2c54a2b44a2a44a2944a2854a2754a2654,
        0xa2564a2474a2384a22a4a21b4a20d4a1ff4a1f14a1e34a1d54a1c84a1bb4a1ae,
        0x4a1a14a1944a1884a17b4a16f4a1634a1584a14c4a1414a1364a12b4a1204a11,
        0x54a10b4a1014a0f74a0ed4a0e34a0da4a0d14a0c84a0bf4a0b64a0ae4a0a54a0,
        0x9d4a0954a08e4a0864a07f4a0784a0714a06a4a0644a05e4a0584a0524a04c4a,
        0x0464a0414a03c4a0374a0334a02e4a02a4a0264a0224a01e4a01b4a0184a0154,
        0xa0124a00f4a00d4a00b4a0094a0074a0054a0044a0034a0024a0014a0004a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x5700056fff56ffe56ffc56ff956ff656ff256fee56fe956fe356fdd56fd656fc,
        0xe56fc656fbd56fb456faa56f9f56f9456f8856f7b56f6e56f6156f5256f4356f,
        0x3456f2456f1356f0256ef056edd56eca56eb756ea356e8e56e7856e6356e4c56,
        0xe3556e1d56e0556dec56dd356db956d9f56d8456d6956d4d56d3056d1356cf55,
        0x6cd756cb856c9956c7956c5956c3856c1756bf556bd356bb056b8d56b6956b45,
        0x56b2056afb56ad556aaf56a8856a6156a3a56a12569e9569c0569975696d5694,
        0x256917568ec568c156894568685683b5680d567df567b1567835675356724566,
        0xf4566c4566935666256630565fe565cc565995656656533564ff564cb5649656,
        0x4615642c563f6563c05638a563535631c562e5562ad562755623c56204561cb5,
        0x6191561575611d560e3560a85606d5603255ff755fbb55f7f55f4255f0555ec8,
        0x55e8b55e4d55e0f55dd155d9355d5455d1555cd655c9655c5755c1755bd655b9,
        0x655b5555b1455ad355a9155a5055a0e559cb559895594655904558c05587d558,
        0x3a557f6557b25576e5572a556e5556a05565b55616555d15558b555465550055,
        0x4ba554735542d553e6553a05535955311552ca552835523b551f3551ab551635,
        0x511b550d35508a5504254ff954fb054f6754f1d54ed454e8b54e4154df754dad,
        0x54d6354d1954ccf54c8454c3a54bef54ba554b5a54b0f54ac454a7954a2d549e,
        0x2549965494b548ff548b3548675481b547cf5478354737546eb5469e54652546,
        0x05545b95456c5451f544d25448554438543eb5439e5435154303542b65426954,
        0x21b541ce5418054132540e5540975404953ffb53fad53f5f53f1153ec353e755,
        0x3e2753dd853d8a53d3c53cee53c9f53c5153c0253bb453b6553b1753ac853a7a,
        0x53a2b539dc5398d5393f538f0538a15385253804537b55376653717536c85367,
        0x95362a535db5358c5353d534ee5349f5345053401533b25336353314532c5532,
        0x7653227531d8531895313a530eb5309c5304d52ffe52faf52f5f52f1052ec152,
        0xe7252e2352dd452d8552d3652ce752c9852c4952bfa52bab52b5c52b0d52abe5,
        0x2a7052a21529d25298352934528e55289652848527f9527aa5275b5270d526be,
        0x5266f52621525d25258452535524e65249852449523fb523ad5235e52310522c,
        0x15227352225521d7521885213a520ec5209e520505200251fb451f6651f1851e,
        0xca51e7c51e2e51de051d9351d4551cf751caa51c5c51c0e51bc151b7351b2651,
        0xad951a8b51a3e519f1519a35195651909518bc5186f51822517d5517885173b5,
        0x16ee516a25165551608515bb5156f51522514d6514895143d513f1513a451358,
        0x5130c512c05127451228511dc5119051144510f8510ac510615101550fc950f7,
        0xe50f3250ee750e9b50e5050e0550dba50d6e50d2350cd850c8d50c4250bf750b,
        0xad50b6250b1750acc50a8250a37509ed509a2509585090e508c4508795082f50,
        0x7e55079b5075150707506be506745062a505e1505975054e50504504bb504715,
        0x0428503df503965034d50304502bb5027250229501e1501985015050107500bf,
        0x500765002e4ffe64ff9d4ff554ff0d4fec54fe7d4fe364fdee4fda64fd5e4fd1,
        0x74fccf4fc884fc414fbf94fbb24fb6b4fb244fadd4fa964fa4f4fa084f9c24f9,
        0x7b4f9344f8ee4f8a74f8614f81b4f7d54f78e4f7484f7024f6bc4f6774f6314f,
        0x5eb4f5a64f5604f51a4f4d54f4904f44a4f4054f3c04f37b4f3364f2f14f2ac4,
        0xf2684f2234f1df4f19a4f1564f1114f0cd4f0894f0454f0014efbd4ef794ef35,
        0x4eef14eeae4ee6a4ee264ede34eda04ed5c4ed194ecd64ec934ec504ec0d4ebc,
        0xa4eb884eb454eb034eac04ea7e4ea3b4e9f94e9b74e9754e9334e8f14e8af4e8,
        0x6e4e82c4e7ea4e7a94e7674e7264e6e54e6a44e6634e6214e5e14e5a04e55f4e,
        0x51e4e4de4e49d4e45d4e41c4e3dc4e39c4e35c4e31c4e2dc4e29c4e25c4e21d4,
        0xe1dd4e19e4e15e4e11f4e0e04e0a14e0624e0234dfe44dfa54df664df284dee9,
        0x4deab4de6c4de2e4ddf04ddb24dd744dd364dcf84dcba4dc7d4dc3f4dc014dbc,
        0x44db874db4a4db0c4dacf4da924da564da194d9dc4d9a04d9634d9274d8ea4d8,
        0xae4d8724d8364d7fa4d7be4d7824d7474d70b4d6d04d6944d6594d61e4d5e34d,
        0x5a84d56d4d5324d4f74d4bd4d4824d4484d40d4d3d34d3994d35f4d3254d2eb4,
        0xd2b14d2774d23e4d2044d1cb4d1924d1584d11f4d0e64d0ad4d0744d03c4d003,
        0x4cfcb4cf924cf5a4cf224cee94ceb14ce794ce424ce0a4cdd24cd9b4cd634cd2,
        0xc4ccf54ccbe4cc874cc504cc194cbe24cbab4cb754cb3e4cb084cad24ca9c4ca,
        0x664ca304c9fa4c9c44c98f4c9594c9244c8ee4c8b94c8844c84f4c81a4c7e54c,
        0x7b14c77c4c7484c7134c6df4c6ab4c6774c6434c60f4c5db4c5a84c5744c5414,
        0xc50d4c4da4c4a74c4744c4414c40f4c3dc4c3a94c3774c3454c3124c2e04c2ae,
        0x4c27c4c24b4c2194c1e74c1b64c1854c1534c1224c0f14c0c14c0904c05f4c02,
        0xf4bffe4bfce4bf9e4bf6d4bf3e4bf0e4bede4beae4be7f4be4f4be204bdf14bd,
        0xc24bd934bd644bd354bd074bcd84bcaa4bc7c4bc4e4bc204bbf24bbc44bb964b,
        0xb694bb3b4bb0e4bae14bab44ba874ba5a4ba2d4ba014b9d44b9a84b97c4b9504,
        0xb9244b8f84b8cc4b8a14b8754b84a4b81f4b7f34b7c84b79e4b7734b7484b71e,
        0x4b6f34b6c94b69f4b6754b64b4b6224b5f84b5ce4b5a54b57c4b5534b52a4b50,
        0x14b4d84b4b04b4874b45f4b4374b40f4b3e74b3bf4b3974b3704b3484b3214b2,
        0xfa4b2d34b2ac4b2854b25f4b2384b2124b1ec4b1c64b1a04b17a4b1544b12f4b,
        0x1094b0e44b0bf4b09a4b0754b0504b02c4b0074afe34afbf4af9b4af774af534,
        0xaf304af0c4aee94aec64aea34ae804ae5d4ae3a4ae184adf54add34adb14ad8f,
        0x4ad6d4ad4c4ad2a4ad094ace84acc74aca64ac854ac644ac444ac244ac034abe,
        0x34abc44aba44ab844ab654ab454ab264ab074aae84aaca4aaab4aa8d4aa6f4aa,
        0x504aa334aa154a9f74a9da4a9bc4a99f4a9824a9654a9484a92c4a90f4a8f34a,
        0x8d74a8bb4a89f4a8844a8684a84d4a8324a8174a7fc4a7e14a7c74a7ac4a7924,
        0xa7784a75e4a7444a72b4a7114a6f84a6df4a6c64a6ad4a6954a67c4a6644a64c,
        0x4a6344a61c4a6044a5ed4a5d54a5be4a5a74a5914a57a4a5634a54d4a5374a52,
        0x14a50b4a4f64a4e04a4cb4a4b64a4a14a48c4a4774a4634a44f4a43a4a4274a4,
        0x134a3ff4a3ec4a3d94a3c54a3b34a3a04a38d4a37b4a3694a3574a3454a3334a,
        0x3224a3104a2ff4a2ee4a2de4a2cd4a2bd4a2ac4a29c4a28c4a27d4a26d4a25e4,
        0xa24f4a2404a2314a2224a2144a2064a1f84a1ea4a1dc4a1cf4a1c14a1b44a1a7,
        0x4a19a4a18e4a1814a1754a1694a15d4a1524a1464a13b4a1304a1254a11b4a11,
        0x04a1064a0fc4a0f24a0e84a0df4a0d54a0cc4a0c34a0ba4a0b24a0a94a0a14a0,
        0x994a0924a08a4a0834a07b4a0744a06e4a0674a0614a05b4a0554a04f4a0494a,
        0x0444a03f4a03a4a0354a0304a02c4a0284a0244a0204a01d4a0194a0164a0134,
        0xa0104a00e4a00c4a00a4a0084a0064a0044a0034a0024a0014a0014a0004a000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 8 60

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
        checkHeight grid (reachTick 8 60) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 8 60 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid010 : Done (Earns Charts.extra .split₁ .first false)
        .split₁ .first false 8 60 :=
    scanned valid (by decide +kernel)

private theorem range110_0 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 60 7680 7751 :=
    scanned valid (by decide +kernel)

private theorem range110_1 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 60 7752 7839 :=
    scanned valid (by decide +kernel)

private theorem range110_2 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 60 7840 7971 :=
    scanned valid (by decide +kernel)

private theorem range110_3 : Slice (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 60 7972 8703 :=
    scanned valid (by decide +kernel)

theorem paid110 : Done (Earns Charts.extra .split₂ .first false)
        .split₂ .first false 8 60 :=
    (Slice.join 7839
        (Slice.join 7751
        range110_0
        range110_1)
        (Slice.join 7971
        range110_2
        range110_3))

theorem paid210 : Done (Earns Charts.extra .double₁ .first false)
        .double₁ .first false 8 60 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP008P060
