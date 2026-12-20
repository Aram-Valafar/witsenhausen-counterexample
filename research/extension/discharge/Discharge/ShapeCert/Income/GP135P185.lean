import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P185

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000763fb763ed763d5763b47638a763577631a762d67628976233761d57617,
        0x176104760907601675f9575f0e75e8175dee75d5675cba75c1975b7475aca75a,
        0x1d7596d758b975802757497568d755cf755107544e7538c752c7752027513c75,
        0x07474fad74ee474e1b74d5274c8974bc074af774a2e749657489c747d47470c7,
        0x46457457f744b9743f47432f7426c741a9740e77402673f6673ea673de873d2b,
        0x73c6f73bb373af973a4073988738d17381b73766736b3736007354f7349e733e,
        0xf7334173294731e87313d7309372feb72f4372e9d72df772d5372cb072c0e72b,
        0x6d72acd72a2e72990728f372857727bc7272272689725f17255b724c57243072,
        0x39c7230972277721e672156720c67203871fab71f1e71e9271e0871d7e71cf57,
        0x1c6d71be571b5f71ad971a54719d07194d718cb71849717c871748716c97164b,
        0x715cd71550714d471458713dd71363712ea71271711f9711827110b710957102,
        0x070fac70f3870ec470e5270de070d6e70cfe70c8e70c1e70baf70b4170ad370a,
        0x66709fa7098e70923708b87084e707e47077b70713706ab70643705dc7057670,
        0x510704ab70446703e27037e7031b702b870256701f47019370132700d1700727,
        0x00126ffb36ff556fef76fe996fe3c6fddf6fd836fd276fccc6fc716fc176fbbd,
        0x6fb636fb0a6fab16fa596fa016f9a96f9526f8fb6f8a56f84f6f7f96f7a46f74,
        0xf6f6fa6f6a66f6536f5ff6f5ac6f55a6f5076f4b66f4646f4136f3c26f3716f3,
        0x216f2d26f2826f2336f1e46f1966f1486f0fa6f0ac6f05f6f0126efc66ef7a6e,
        0xf2e6eee26ee976ee4c6ee016edb76ed6d6ed236ecda6ec906ec486ebff6ebb76,
        0xeb6f6eb276eadf6ea986ea516ea0b6e9c56e97e6e9396e8f36e8ae6e8696e824,
        0x6e7e06e79c6e7586e7146e6d16e68d6e64a6e6086e5c56e5836e5416e5006e4b,
        0xe6e47d6e43c6e3fb6e3bb6e37b6e33b6e2fb6e2bb6e27c6e23d6e1fe6e1bf6e1,
        0x816e1436e1056e0c76e08a6e04c6e00f6dfd26df966df596df1d6dee16dea56d,
        0xe6a6de2e6ddf36ddb86dd7d6dd436dd086dcce6dc946dc5a6dc216dbe76dbae6,
        0xdb756db3c6db046dacb6da936da5b6da236d9eb6d9b46d97d6d9456d90f6d8d8,
        0x6d8a16d86b6d8356d7fe6d7c96d7936d75d6d7286d6f36d6be6d6896d6546d62,
        0x06d5eb6d5b76d5836d5506d51c6d4e86d4b56d4826d44f6d41c6d3e96d3b76d3,
        0x846d3526d3206d2ee6d2bd6d28b6d2596d2286d1f76d1c66d1956d1656d1346d,
        0x1046d0d46d0a36d0746d0446d0146cfe56cfb56cf866cf576cf286cef96cecb6,
        0xce9c6ce6e6ce406ce126cde46cdb66cd886cd5b6cd2d6cd006ccd36cca66cc79,
        0x6cc4c6cc206cbf36cbc76cb9b6cb6f6cb436cb176caeb6cac06ca946ca696ca3,
        0xe6ca136c9e86c9bd6c9936c9686c93e6c9136c8e96c8bf6c8956c86b6c8426c8,
        0x186c7ef6c7c56c79c6c7736c74a6c7216c6f96c6d06c6a76c67f6c6576c62f6c,
        0x6076c5df6c5b76c58f6c5676c5406c5196c4f16c4ca6c4a36c47c6c4556c42f6,
        0xc4086c3e26c3bb6c3956c36f6c3496c3236c2fd6c2d76c2b26c28c6c2676c241,
        0x6c21c6c1f76c1d26c1ad6c1886c1636c13f6c11a6c0f66c0d26c0ad6c0896c06,
        0x56c0416c01e6bffa6bfd66bfb36bf8f6bf6c6bf496bf266bf036bee06bebd6be,
        0x9a6be786be556be336be106bdee6bdcc6bdaa6bd886bd666bd446bd226bd016b,
        0xcdf6bcbe6bc9c6bc7b6bc5a6bc396bc186bbf76bbd66bbb66bb956bb746bb546,
        0xbb346bb136baf36bad36bab36ba936ba736ba536ba346ba146b9f56b9d56b9b6,
        0x6b9976b9786b9596b93a6b91b6b8fc6b8dd6b8be6b8a06b8816b8636b8456b82,
        0x66b8086b7ea6b7cc6b7ae6b7916b7736b7556b7386b71a6b6fd6b6df6b6c26b6,
        0xa56b6886b66b6b64e6b6316b6146b5f76b5db6b5be6b5a26b5856b5696b54d6b,
        0x5306b5146b4f86b4dc6b4c06b4a56b4896b46d6b4526b4366b41b6b3ff6b3e46,
        0xb3c96b3ae6b3936b3786b35d6b3426b3276b30d6b2f26b2d86b2bd6b2a36b288,
        0x6b26e6b2546b23a6b2206b2066b1ec6b1d26b1b86b19f6b1856b16c6b1526b13,
        0x96b11f6b1066b0ed6b0d46b0bb6b0a26b0896b0706b0576b03f6b0266b00d6af,
        0xf56afdc6afc46afac6af946af7b6af636af4b6af336af1b6af046aeec6aed46a,
        0xebd6aea56ae8e6ae766ae5f6ae476ae306ae196ae026adeb6add46adbd6ada66,
        0xad906ad796ad626ad4c6ad356ad1f6ad086acf26acdc6acc66acaf6ac996ac83,
        0x6ac6e6ac586ac426ac2c6ac166ac016abeb6abd66abc06abab6ab966ab816ab6,
        0xb6ab566ab416ab2c6ab176ab026aaee6aad96aac46aab06aa9b6aa876aa726aa,
        0x5e6aa496aa356aa216aa0d6a9f96a9e56a9d16a9bd6a9a96a9956a9826a96e6a,
        0x95a6a9476a9336a9206a90d6a8f96a8e66a8d36a8c06a8ad6a89a6a8876a8746,
        0xa8616a84f6a83c6a8296a8176a8046a7f26a7df6a7cd6a7bb6a7a86a7966a784,
        0x6a7726a7606a74e6a73c6a72b6a7196a7076a6f56a6e46a6d26a6c16a6af6a69,
        0xe6a68d6a67c6a66a6a6596a6486a6376a6266a6156a6046a5f46a5e36a5d26a5,
        0xc26a5b16a5a16a5906a5806a56f6a55f6a54f6a53f6a52f6a51f6a50f6a4ff6a,
        0x4ef6a4df6a4cf6a4bf6a4b06a4a06a4916a4816a4726a4626a4536a4446a4346,
        0xa4256a4166a4076a3f86a3e96a3da6a3cc6a3bd6a3ae6a39f6a3916a3826a374,
        0x6a3656a3576a3496a33a6a32c6a31e6a3106a3026a2f46a2e66a2d86a2ca6a2b,
        0xc6a2ae6a2a16a2936a2866a2786a26b6a25d6a2506a2436a2356a2286a21b6a2,
        0x0e6a2016a1f46a1e76a1da6a1cd6a1c16a1b46a1a76a19b6a18e6a1826a1756a,
        0x1696a15c6a1506a1446a1386a12c6a1206a1146a1086a0fc6a0f06a0e46a0d86,
        0xa0cd6a0c16a0b66a0aa6a09f6a0936a0886a07d6a0716a0666a05b6a0506a045,
        0x6a03a6a02f6a0246a0196a00f6a00469ff969fef69fe469fda69fcf69fc569fb,
        0xa69fb069fa669f9c69f9269f8869f7e69f7469f6a69f6069f5669f4c69f4369f,
        0x3969f2f69f2669f1c69f1369f0a69f0069ef769eee69ee569edc69ed369eca69,
        0xec169eb869eaf69ea669e9e69e9569e8c69e8469e7b69e7369e6a69e6269e5a6,
        0x9e5269e4969e4169e3969e3169e2969e2169e1a69e1269e0a69e0269dfb69df3,
        0x69dec69de469ddd69dd669dce69dc769dc069db969db269dab69da469d9d69d9,
        0x669d8f69d8869d8269d7b69d7469d6e69d6769d6169d5b69d5469d4e69d4869d,
        0x4269d3c69d3669d3069d2a69d2469d1e69d1869d1369d0d69d0869d0269cfd69,
        0xcf769cf269ced69ce769ce269cdd69cd869cd369cce69cc969cc469cbf69cbb6,
        0x9cb669cb169cad69ca869ca469ca069c9b69c9769c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7369c7069c6c69c6869c6569c6169c5e69c5b69c5769c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3c69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2669c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x763fe763f4763e1763c57639f7637076339762f8762af7625e76204761a37613,
        0xa760ca7605375fd575f5175ec775e3775da275d0875c6975bc675b1e75a73759,
        0xc4759127585d757a5756ea7562e7556f754af753ed75329752647519e750d775,
        0x01074f4874e7f74db674ced74c2474b5b74a92749c9749007483874770746a87,
        0x45e17451b7445674391742cd7420a741477408673fc573f0673e4773d8973ccc,
        0x73c1173b5673a9c739e47392c73876737c07370c73659735a7734f6734467339,
        0x8732ea7323e73192730e87303f72f9772ef072e4a72da572d0172c5e72bbd72b,
        0x1c72a7d729de72941728a4728097276f726d57263d725a67250f7247a723e672,
        0x352722c07222e7219d7210e7207f71ff171f6471ed871e4d71dc271d3971cb07,
        0x1c2971ba271b1c71a9771a127198f7190c7188a7180971788717087168a7160b,
        0x7158e71512714967141a713a071326712ad71235711bd71146710d07105b70fe,
        0x670f7170efe70e8b70e1970da770d3670cc670c5670be770b7870b0a70a9d70a,
        0x30709c470958708ed7088370819707af70747706de7067770610705a97054370,
        0x4dd7047870414703b07034c702e97028770225701c37016270101700a1700426,
        0xffe36ff846ff266fec86fe6b6fe0e6fdb16fd556fcfa6fc9f6fc446fbea6fb90,
        0x6fb366fadd6fa856fa2c6f9d56f97d6f9266f8d06f87a6f8246f7ce6f7796f72,
        0x56f6d06f67c6f6296f5d66f5836f5306f4de6f48d6f43b6f3ea6f39a6f3496f2,
        0xf96f2aa6f25a6f20b6f1bd6f16e6f1216f0d36f0866f0396efec6efa06ef536e,
        0xf086eebc6ee716ee266eddc6ed926ed486ecfe6ecb56ec6c6ec236ebdb6eb936,
        0xeb4b6eb036eabc6ea756ea2e6e9e86e9a16e95c6e9166e8d16e88b6e8476e802,
        0x6e7be6e77a6e7366e6f26e6af6e66c6e6296e5e76e5a46e5626e5206e4df6e49,
        0xe6e45d6e41c6e3db6e39b6e35b6e31b6e2db6e29c6e25c6e21d6e1df6e1a06e1,
        0x626e1246e0e66e0a86e06b6e02e6dff16dfb46df776df3b6deff6dec36de876d,
        0xe4c6de116ddd56dd9b6dd606dd256dceb6dcb16dc776dc3d6dc046dbcb6db926,
        0xdb596db206dae76daaf6da776da3f6da076d9d06d9986d9616d92a6d8f36d8bc,
        0x6d8866d8506d8196d7e36d7ae6d7786d7436d70d6d6d86d6a36d66f6d63a6d60,
        0x66d5d16d59d6d5696d5366d5026d4cf6d49b6d4686d4356d4036d3d06d39e6d3,
        0x6b6d3396d3076d2d56d2a46d2726d2416d2106d1df6d1ae6d17d6d14c6d11c6d,
        0x0ec6d0bb6d08b6d05c6d02c6cffc6cfcd6cf9e6cf6f6cf406cf116cee26ceb36,
        0xce856ce576ce296cdfb6cdcd6cd9f6cd716cd446cd176cce96ccbc6cc8f6cc63,
        0x6cc366cc0a6cbdd6cbb16cb856cb596cb2d6cb016cad66caaa6ca7f6ca546ca2,
        0x86c9fd6c9d36c9a86c97d6c9536c9286c8fe6c8d46c8aa6c8806c8576c82d6c8,
        0x036c7da6c7b16c7886c75f6c7366c70d6c6e46c6bc6c6936c66b6c6436c61b6c,
        0x5f36c5cb6c5a36c57b6c5546c52c6c5056c4de6c4b76c4906c4696c4426c41b6,
        0xc3f56c3ce6c3a86c3826c35c6c3366c3106c2ea6c2c46c29f6c2796c2546c22f,
        0x6c2096c1e46c1bf6c19b6c1766c1516c12d6c1086c0e46c0c06c09b6c0776c05,
        0x36c0306c00c6bfe86bfc56bfa16bf7e6bf5a6bf376bf146bef16bece6beac6be,
        0x896be666be446be216bdff6bddd6bdbb6bd996bd776bd556bd336bd116bcf06b,
        0xcce6bcad6bc8c6bc6b6bc496bc286bc076bbe76bbc66bba56bb856bb646bb446,
        0xbb236bb036bae36bac36baa36ba836ba636ba446ba246ba056b9e56b9c66b9a6,
        0x6b9876b9686b9496b92a6b90b6b8ec6b8ce6b8af6b8916b8726b8546b8366b81,
        0x76b7f96b7db6b7bd6b79f6b7826b7646b7466b7296b70b6b6ee6b6d16b6b36b6,
        0x966b6796b65c6b63f6b6226b6066b5e96b5cc6b5b06b5936b5776b55b6b53e6b,
        0x5226b5066b4ea6b4ce6b4b36b4976b47b6b45f6b4446b4286b40d6b3f26b3d76,
        0xb3bb6b3a06b3856b36a6b34f6b3356b31a6b2ff6b2e56b2ca6b2b06b2956b27b,
        0x6b2616b2476b22d6b2136b1f96b1df6b1c56b1ab6b1926b1786b15f6b1456b12,
        0xc6b1136b0f96b0e06b0c76b0ae6b0956b07c6b0646b04b6b0326b01a6b0016af,
        0xe96afd06afb86afa06af876af6f6af576af3f6af276af106aef86aee06aec86a,
        0xeb16ae996ae826ae6a6ae536ae3c6ae256ae0e6adf76ade06adc96adb26ad9b6,
        0xad846ad6e6ad576ad406ad2a6ad146acfd6ace76acd16acbb6aca46ac8e6ac78,
        0x6ac636ac4d6ac376ac216ac0c6abf66abe16abcb6abb66aba06ab8b6ab766ab6,
        0x16ab4c6ab376ab226ab0d6aaf86aae36aacf6aaba6aaa56aa916aa7c6aa686aa,
        0x546aa3f6aa2b6aa176aa036a9ef6a9db6a9c76a9b36a99f6a98c6a9786a9646a,
        0x9516a93d6a92a6a9166a9036a8f06a8dd6a8c96a8b66a8a36a8906a87e6a86b6,
        0xa8586a8456a8336a8206a80d6a7fb6a7e86a7d66a7c46a7b26a79f6a78d6a77b,
        0x6a7696a7576a7456a7336a7226a7106a6fe6a6ed6a6db6a6ca6a6b86a6a76a69,
        0x56a6846a6736a6626a6516a6406a62f6a61e6a60d6a5fc6a5eb6a5db6a5ca6a5,
        0xb96a5a96a5986a5886a5786a5676a5576a5476a5376a5276a5176a5076a4f76a,
        0x4e76a4d76a4c76a4b86a4a86a4986a4896a4796a46a6a45b6a44b6a43c6a42d6,
        0xa41e6a40f6a4006a3f16a3e26a3d36a3c46a3b56a3a76a3986a3896a37b6a36c,
        0x6a35e6a3506a3416a3336a3256a3176a3096a2fb6a2ed6a2df6a2d16a2c36a2b,
        0x56a2a86a29a6a28c6a27f6a2716a2646a2576a2496a23c6a22f6a2226a2146a2,
        0x076a1fa6a1ed6a1e16a1d46a1c76a1ba6a1ae6a1a16a1946a1886a17b6a16f6a,
        0x1636a1566a14a6a13e6a1326a1266a11a6a10e6a1026a0f66a0ea6a0de6a0d36,
        0xa0c76a0bb6a0b06a0a46a0996a08e6a0826a0776a06c6a0616a0556a04a6a03f,
        0x6a0346a02a6a01f6a0146a00969fff69ff469fe969fdf69fd469fca69fc069fb,
        0x569fab69fa169f9769f8d69f8369f7969f6f69f6569f5b69f5169f4869f3e69f,
        0x3469f2b69f2169f1869f0e69f0569efc69ef369ee969ee069ed769ece69ec569,
        0xebc69eb369eab69ea269e9969e9169e8869e8069e7769e6f69e6669e5e69e566,
        0x9e4e69e4569e3d69e3569e2d69e2569e1e69e1669e0e69e0669dff69df769def,
        0x69de869de169dd969dd269dcb69dc369dbc69db569dae69da769da069d9969d9,
        0x269d8c69d8569d7e69d7869d7169d6b69d6469d5e69d5869d5169d4b69d4569d,
        0x3f69d3969d3369d2d69d2769d2169d1b69d1669d1069d0a69d0569cff69cfa69,
        0xcf469cef69cea69ce569ce069cda69cd569cd069ccc69cc769cc269cbd69cb86,
        0x9cb469caf69cab69ca669ca269c9d69c9969c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7569c7169c6e69c6a69c6769c6369c6069c5c69c5969c5669c5,
        0x369c4f69c4c69c4969c4669c4369c4169c3e69c3b69c3869c3669c3369c3169c,
        0x2e69c2c69c2a69c2869c2569c2369c2169c1f69c1d69c1b69c1a69c1869c1669,
        0xc1569c1369c1169c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 185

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
        checkHeight grid (reachTick 135 185) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 185 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 185 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 185 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 185 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 185 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 185 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 185 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 185 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 185 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 185 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 185 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 185 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 185 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P185
