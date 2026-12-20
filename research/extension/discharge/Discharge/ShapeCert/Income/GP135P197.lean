import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793ec793b07934e792c67921a791507906378f5e78e3e78d0878bbd78a6,
        0x4788fc787877860778481782f57816577fd277e3c77ca677b117797d777ea776,
        0x59774cc77342771bb7703876eb976d3f76bc976a58768ec767837661f764c176,
        0x36676211760c075f7375e2b75ce975baa75a6f7593875806756d8755ae754887,
        0x5365752477512d7501574f0274df274ce674bdd74ad7749d5748d5747d9746e0,
        0x745ea744f774406743187422e741457406073f7d73e9c73dbf73ce373c0a73b3,
        0x373a5e7398c738bc737ee737227365873591734cb734077334573285731c7731,
        0x0b7305072f9872ee172e2b72d7872cc672c1572b6672ab972a0d72963728ba72,
        0x8137276d726c87262572584724e372444723a67230a7226e721d47213c720a47,
        0x200e71f7871ee471e5171dbf71d2e71c9f71c1071b8371af671a6a719e071956,
        0x718ce71846717c07173a716b571631715ae7152c714ab7142b713ac7132d712a,
        0xf71232711b67113b710c07104770fce70f5570ede70e6770df170d7c70d0870c,
        0x9470c2170bae70b3d70acc70a5b709ec7097d7090e708a170834707c77075b70,
        0x6f0706867061c705b270549704e17047970412703ac70346702e07027c702177,
        0x01b370150700ee7008b7002a6ffc86ff686ff086fea86fe496fdea6fd8c6fd2e,
        0x6fcd16fc746fc186fbbc6fb606fb056faab6fa516f9f76f99e6f9456f8ed6f89,
        0x56f83d6f7e66f7906f7396f6e46f68e6f6396f5e46f5906f53c6f4e96f4966f4,
        0x436f3f16f39f6f34d6f2fc6f2ab6f25a6f20a6f1ba6f16b6f11c6f0cd6f07e6f,
        0x0306efe36ef956ef486eefb6eeaf6ee636ee176edcc6ed806ed366eceb6eca16,
        0xec576ec0d6ebc46eb7b6eb326eaea6eaa26ea5a6ea136e9cb6e9846e93e6e8f7,
        0x6e8b16e86b6e8266e7e16e79c6e7576e7126e6ce6e68a6e6476e6036e5c06e57,
        0xd6e53b6e4f86e4b66e4746e4336e3f16e3b06e36f6e32f6e2ee6e2ae6e26e6e2,
        0x2f6e1ef6e1b06e1716e1326e0f46e0b56e0776e0396dffc6dfbe6df816df446d,
        0xf086decb6de8f6de536de176dddb6dda06dd656dd2a6dcef6dcb46dc7a6dc3f6,
        0xdc056dbcc6db926db596db1f6dae66daae6da756da3d6da046d9cc6d9946d95d,
        0x6d9256d8ee6d8b76d8806d8496d8136d7dc6d7a66d7706d73a6d7056d6cf6d69,
        0xa6d6656d6306d5fb6d5c76d5926d55e6d52a6d4f66d4c26d48e6d45b6d4286d3,
        0xf56d3c26d38f6d35c6d32a6d2f86d2c66d2946d2626d2306d1ff6d1cd6d19c6d,
        0x16b6d13a6d10a6d0d96d0a96d0786d0486d0186cfe96cfb96cf896cf5a6cf2b6,
        0xcefc6cecd6ce9e6ce6f6ce416ce126cde46cdb66cd886cd5a6cd2d6ccff6ccd2,
        0x6cca56cc776cc4a6cc1e6cbf16cbc46cb986cb6c6cb3f6cb136cae76cabc6ca9,
        0x06ca656ca396ca0e6c9e36c9b86c98d6c9626c9376c90d6c8e36c8b86c88e6c8,
        0x646c83a6c8106c7e76c7bd6c7946c76b6c7416c7186c6ef6c6c76c69e6c6756c,
        0x64d6c6256c5fc6c5d46c5ac6c5846c55d6c5356c50d6c4e66c4bf6c4976c4706,
        0xc4496c4236c3fc6c3d56c3af6c3886c3626c33c6c3166c2f06c2ca6c2a46c27e,
        0x6c2596c2336c20e6c1e96c1c36c19e6c1796c1556c1306c10b6c0e76c0c26c09,
        0xe6c07a6c0566c0326c00e6bfea6bfc66bfa26bf7f6bf5c6bf386bf156bef26be,
        0xcf6beac6be896be666be446be216bdff6bddc6bdba6bd986bd766bd546bd326b,
        0xd106bcee6bccd6bcab6bc8a6bc686bc476bc266bc056bbe46bbc36bba26bb826,
        0xbb616bb406bb206bb006badf6babf6ba9f6ba7f6ba5f6ba3f6ba206ba006b9e0,
        0x6b9c16b9a26b9826b9636b9446b9256b9066b8e76b8c86b8aa6b88b6b86c6b84,
        0xe6b82f6b8116b7f36b7d56b7b76b7996b77b6b75d6b73f6b7226b7046b6e76b6,
        0xc96b6ac6b68f6b6726b6556b6386b61b6b5fe6b5e16b5c46b5a86b58b6b56f6b,
        0x5526b5366b51a6b4fe6b4e26b4c66b4aa6b48e6b4726b4566b43b6b41f6b4046,
        0xb3e96b3cd6b3b26b3976b37c6b3616b3466b32b6b3106b2f56b2db6b2c06b2a6,
        0x6b28b6b2716b2576b23d6b2226b2086b1ee6b1d46b1bb6b1a16b1876b16e6b15,
        0x46b13a6b1216b1086b0ee6b0d56b0bc6b0a36b08a6b0716b0586b03f6b0276b0,
        0x0e6aff66afdd6afc56afac6af946af7c6af646af4b6af336af1b6af046aeec6a,
        0xed46aebc6aea56ae8d6ae766ae5e6ae476ae306ae186ae016adea6add36adbc6,
        0xada56ad8e6ad786ad616ad4a6ad346ad1d6ad076acf06acda6acc46acae6ac98,
        0x6ac816ac6b6ac566ac406ac2a6ac146abff6abe96abd36abbe6aba86ab936ab7,
        0xe6ab696ab536ab3e6ab296ab146aaff6aaeb6aad66aac16aaac6aa986aa836aa,
        0x6f6aa5a6aa466aa326aa1d6aa096a9f56a9e16a9cd6a9b96a9a56a9926a97e6a,
        0x96a6a9566a9436a92f6a91c6a9096a8f56a8e26a8cf6a8bc6a8a96a8966a8836,
        0xa8706a85d6a84a6a8376a8256a8126a7ff6a7ed6a7db6a7c86a7b66a7a46a791,
        0x6a77f6a76d6a75b6a7496a7376a7256a7146a7026a6f06a6df6a6cd6a6bc6a6a,
        0xa6a6996a6876a6766a6656a6546a6436a6326a6216a6106a5ff6a5ee6a5dd6a5,
        0xcd6a5bc6a5ab6a59b6a58a6a57a6a56a6a5596a5496a5396a5296a5196a5096a,
        0x4f96a4e96a4d96a4c96a4b96a4aa6a49a6a48b6a47b6a46c6a45c6a44d6a43e6,
        0xa42e6a41f6a4106a4016a3f26a3e36a3d46a3c56a3b66a3a86a3996a38a6a37c,
        0x6a36d6a35f6a3506a3426a3346a3266a3176a3096a2fb6a2ed6a2df6a2d16a2c,
        0x46a2b66a2a86a29a6a28d6a27f6a2726a2646a2576a2496a23c6a22f6a2226a2,
        0x146a2076a1fa6a1ed6a1e06a1d46a1c76a1ba6a1ad6a1a16a1946a1886a17b6a,
        0x16f6a1626a1566a14a6a13d6a1316a1256a1196a10d6a1016a0f56a0e96a0de6,
        0xa0d26a0c66a0bb6a0af6a0a46a0986a08d6a0816a0766a06b6a0606a0546a049,
        0x6a03e6a0336a0296a01e6a0136a00869ffd69ff369fe869fde69fd369fc969fb,
        0xe69fb469faa69fa069f9569f8b69f8169f7769f6d69f6369f5a69f5069f4669f,
        0x3c69f3369f2969f2069f1669f0d69f0469efa69ef169ee869edf69ed669ecd69,
        0xec469ebb69eb269ea969ea069e9869e8f69e8669e7e69e7569e6d69e6569e5c6,
        0x9e5469e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0c69e0569dfd69df5,
        0x69dee69de669ddf69dd769dd069dc969dc269dba69db369dac69da569d9e69d9,
        0x869d9169d8a69d8369d7d69d7669d6f69d6969d6269d5c69d5669d4f69d4969d,
        0x4369d3d69d3769d3169d2b69d2569d1f69d1a69d1469d0e69d0969d0369cfe69,
        0xcf869cf369ced69ce869ce369cde69cd969cd469ccf69cca69cc569cc069cbb6,
        0x9cb769cb269cae69ca969ca569ca069c9c69c9869c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7469c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x469c5169c4e69c4b69c4869c4569c4269c3f69c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793f6793ce7937f793097926f791b4790d978fdf78ecd78da178c6178b0f789a,
        0xe7883f786c578542783b97822b7809977f0477d6e77bd977a45778b17771f775,
        0x90774057727c770f776f7676dfa76c8276b0f769a076835766cf7656e7641276,
        0x2ba761677601875ece75d8975c4875b0b759d27589e7576e756427551a753f57,
        0x52d5751b9750a074f8b74e7974d6b74c6074b5974a5574954748567475c74664,
        0x7456f7447e7438f742a2741b9740d273fee73f0c73e2d73d5073c7673b9e73ac,
        0x8739f5739237385473788736bd735f47352d73469733a6732e57322673169730,
        0xad72ff472f3c72e8672dd172d1e72c6d72bbd72b0f72a63729b87290e7286672,
        0x7c07271a72677725d47253372493723f572358722bc7222172188720ef720587,
        0x1fc371f2e71e9a71e0871d7771ce671c5771bc971b3c71ab071a257199b71912,
        0x7188a718037177d716f771673715f07156d714ec7146b713eb7136c712ee7127,
        0x1711f471178710fd710837100a70f9170f1a70ea370e2c70db770d4270cce70c,
        0x5a70be870b7570b0470a9370a23709b470945708d77086a707fd707917072670,
        0x6bb70650705e77057e70515704ad70446703df7037970313702ae70249701e57,
        0x01827011f700bc7005a6fff96ff986ff386fed86fe786fe196fdbb6fd5d6fcff,
        0x6fca26fc466fbea6fb8e6fb336fad86fa7e6fa246f9cb6f9726f9196f8c16f86,
        0x96f8126f7bb6f7646f70e6f6b96f6646f60f6f5ba6f5666f5126f4bf6f46c6f4,
        0x1a6f3c76f3766f3246f2d36f2826f2326f1e26f1926f1436f0f46f0a66f0576f,
        0x0096efbc6ef6f6ef226eed56ee896ee3d6edf16eda66ed5b6ed106ecc66ec7c6,
        0xec326ebe96eb9f6eb576eb0e6eac66ea7e6ea366e9ef6e9a86e9616e91a6e8d4,
        0x6e88e6e8496e8036e7be6e7796e7356e6f06e6ac6e6686e6256e5e26e59f6e55,
        0xc6e5196e4d76e4956e4536e4126e3d16e3906e34f6e30e6e2ce6e28e6e24e6e2,
        0x0f6e1cf6e1906e1516e1136e0d46e0966e0586e01b6dfdd6dfa06df636df266d,
        0xee96dead6de716de356ddf96ddbd6dd826dd476dd0c6dcd16dc976dc5d6dc226,
        0xdbe96dbaf6db756db3c6db036daca6da916da596da206d9e86d9b06d9796d941,
        0x6d90a6d8d26d89b6d8656d82e6d7f86d7c16d78b6d7556d7206d6ea6d6b56d67,
        0xf6d64a6d6156d5e16d5ac6d5786d5446d5106d4dc6d4a86d4756d4416d40e6d3,
        0xdb6d3a86d3766d3436d3116d2df6d2ad6d27b6d2496d2176d1e66d1b56d1846d,
        0x1536d1226d0f16d0c16d0906d0606d0306d0006cfd16cfa16cf726cf426cf136,
        0xcee46ceb56ce876ce586ce2a6cdfb6cdcd6cd9f6cd716cd446cd166cce86ccbb,
        0x6cc8e6cc616cc346cc076cbdb6cbae6cb826cb556cb296cafd6cad26caa66ca7,
        0xa6ca4f6ca236c9f86c9cd6c9a26c9776c94d6c9226c8f86c8cd6c8a36c8796c8,
        0x4f6c8256c7fc6c7d26c7a96c77f6c7566c72d6c7046c6db6c6b26c68a6c6616c,
        0x6396c6106c5e86c5c06c5986c5706c5496c5216c4fa6c4d26c4ab6c4846c45d6,
        0xc4366c40f6c3e86c3c26c39b6c3756c34f6c3296c3036c2dd6c2b76c2916c26b,
        0x6c2466c2206c1fb6c1d66c1b16c18c6c1676c1426c11e6c0f96c0d46c0b06c08,
        0xc6c0686c0446c0206bffc6bfd86bfb46bf916bf6d6bf4a6bf276bf036bee06be,
        0xbd6be9a6be786be556be326be106bded6bdcb6bda96bd876bd656bd436bd216b,
        0xcff6bcdd6bcbc6bc9a6bc796bc586bc376bc156bbf46bbd36bbb36bb926bb716,
        0xbb516bb306bb106baef6bacf6baaf6ba8f6ba6f6ba4f6ba2f6ba106b9f06b9d1,
        0x6b9b16b9926b9736b9536b9346b9156b8f66b8d86b8b96b89a6b87c6b85d6b83,
        0xf6b8206b8026b7e46b7c66b7a86b78a6b76c6b74e6b7316b7136b6f56b6d86b6,
        0xbb6b69d6b6806b6636b6466b6296b60c6b5ef6b5d36b5b66b5996b57d6b5616b,
        0x5446b5286b50c6b4f06b4d46b4b86b49c6b4806b4646b4496b42d6b4126b3f66,
        0xb3db6b3c06b3a46b3896b36e6b3536b3386b31e6b3036b2e86b2ce6b2b36b299,
        0x6b27e6b2646b24a6b22f6b2156b1fb6b1e16b1c86b1ae6b1946b17a6b1616b14,
        0x76b12e6b1146b0fb6b0e26b0c96b0b06b0976b07e6b0656b04c6b0336b01a6b0,
        0x026afe96afd16afb86afa06af886af706af576af3f6af276af0f6aef86aee06a,
        0xec86aeb06ae996ae816ae6a6ae536ae3b6ae246ae0d6adf66addf6adc86adb16,
        0xad9a6ad836ad6c6ad566ad3f6ad286ad126acfc6ace56accf6acb96aca36ac8c,
        0x6ac766ac616ac4b6ac356ac1f6ac096abf46abde6abc96abb36ab9e6ab886ab7,
        0x36ab5e6ab496ab346ab1f6ab0a6aaf56aae06aacb6aab76aaa26aa8e6aa796aa,
        0x656aa506aa3c6aa286aa136a9ff6a9eb6a9d76a9c36a9af6a99b6a9886a9746a,
        0x9606a94d6a9396a9266a9126a8ff6a8ec6a8d86a8c56a8b26a89f6a88c6a8796,
        0xa8666a8536a8416a82e6a81b6a8096a7f66a7e46a7d16a7bf6a7ad6a79a6a788,
        0x6a7766a7646a7526a7406a72e6a71d6a70b6a6f96a6e76a6d66a6c46a6b36a6a,
        0x16a6906a67f6a66e6a65c6a64b6a63a6a6296a6186a6076a5f66a5e66a5d56a5,
        0xc46a5b46a5a36a5936a5826a5726a5616a5516a5416a5316a5216a5116a5016a,
        0x4f16a4e16a4d16a4c16a4b26a4a26a4926a4836a4736a4646a4546a4456a4366,
        0xa4276a4186a4086a3f96a3ea6a3dc6a3cd6a3be6a3af6a3a06a3926a3836a375,
        0x6a3666a3586a3496a33b6a32d6a31f6a3106a3026a2f46a2e66a2d86a2ca6a2b,
        0xd6a2af6a2a16a2936a2866a2786a26b6a25d6a2506a2436a2356a2286a21b6a2,
        0x0e6a2016a1f46a1e76a1da6a1cd6a1c06a1b46a1a76a19a6a18e6a1816a1756a,
        0x1686a15c6a1506a1446a1376a12b6a11f6a1136a1076a0fb6a0ef6a0e46a0d86,
        0xa0cc6a0c06a0b56a0a96a09e6a0926a0876a07c6a0706a0656a05a6a04f6a044,
        0x6a0396a02e6a0236a0186a00d6a00369ff869fed69fe369fd869fce69fc469fb,
        0x969faf69fa569f9a69f9069f8669f7c69f7269f6869f5f69f5569f4b69f4169f,
        0x3869f2e69f2469f1b69f1269f0869eff69ef669eec69ee369eda69ed169ec869,
        0xebf69eb669ead69ea569e9c69e9369e8b69e8269e7a69e7169e6969e6069e586,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1069e0869e0169df969df1,
        0x69dea69de369ddb69dd469dcc69dc569dbe69db769db069da969da269d9b69d9,
        0x469d8d69d8769d8069d7969d7369d6c69d6669d5f69d5969d5369d4c69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1c69d1769d1169d0b69d0669d0069cfb69,
        0xcf569cf069ceb69ce669ce069cdb69cd669cd169ccc69cc769cc369cbe69cb96,
        0x9cb469cb069cab69ca769ca269c9e69c9a69c9569c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6369c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 197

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
        checkHeight grid (reachTick 135 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 197 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 197 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 197 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 197 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 197 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 197 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P197
