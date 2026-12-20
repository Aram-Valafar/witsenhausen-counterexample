import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P192

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000077ffa77fe977fcd77fa677f7377f3777eef77e9e77e4377dde77d7077cf,
        0xa77c7b77bf477b6577acf77a3377990778e87783a77787776d07761477554774,
        0x91773ca7730177235771677709676fc476ef176e1c76d4776c7076b9976ac176,
        0x9e976911768397676176689765b2764db764047632e7625976185760b275fdf7,
        0x5f0d75e3d75d6d75c9f75bd275b0575a3a75971758a8757e17571c7565775594,
        0x754d2754117535175293751d77511b7506174fa874ef174e3b74d8674cd374c2,
        0x174b7074ac074a1274965748b97480e74765746bd7461674571744cc74429743,
        0x87742e674246741a87410a7406e73fd373f3973ea073e0873d7173cdc73c4773,
        0xbb373b2173a8f739fe7396f738e073853737c67373a736af736267359d735157,
        0x348e7340773382732fe7327a731f773175730f47307472ff572f7672ef872e7b,
        0x72dff72d8472d0972c8f72c1672b9d72b2672aaf72a39729c37294e728da7286,
        0x7727f47278272710726a072630725c072551724e372476724097239d72331722,
        0xc67225b721f1721887211f720b77205071fe971f8271f1c71eb771e5271dee71,
        0xd8a71d2771cc471c6271c0071b9f71b3f71adf71a7f71a20719c171963719057,
        0x18a87184b717ef7179371738716dd7168271628715cf715757151d714c47146c,
        0x71415713be7136771311712bb7126671211711bc7116871114710c17106d7101,
        0xb70fc870f7770f2570ed470e8370e3270de270d9370d4370cf470ca570c5770c,
        0x0970bbb70b6e70b2170ad470a8870a3c709f0709a57095a7090f708c57087b70,
        0x831707e87079e707567070d706c57067d70635705ee705a77056070519704d37,
        0x048d7044870402703bd7037870334702f0702ab7026870224701e17019e7015b,
        0x70119700d77009570053700126ffd16ff906ff4f6ff0f6fecf6fe8f6fe4f6fe1,
        0x06fdd06fd916fd536fd146fcd66fc986fc5a6fc1c6fbdf6fba26fb656fb286fa,
        0xec6fab06fa746fa386f9fc6f9c16f9866f94b6f9106f8d56f89b6f8616f8276f,
        0x7ed6f7b46f77a6f7416f7086f6d06f6976f65f6f6276f5ef6f5b76f5806f5486,
        0xf5116f4da6f4a36f46d6f4366f4006f3ca6f3946f35e6f3296f2f46f2be6f289,
        0x6f2556f2206f1ec6f1b76f1836f14f6f11c6f0e86f0b56f0816f04e6f01b6efe,
        0x96efb66ef846ef516ef1f6eeed6eebc6ee8a6ee586ee276edf66edc56ed946ed,
        0x646ed336ed036ecd36eca26ec736ec436ec136ebe46ebb56eb856eb566eb276e,
        0xaf96eaca6ea9c6ea6d6ea3f6ea116e9e46e9b66e9886e95b6e92e6e9006e8d36,
        0xe8a66e87a6e84d6e8216e7f46e7c86e79c6e7706e7446e7196e6ed6e6c26e696,
        0x6e66b6e6406e6156e5eb6e5c06e5966e56b6e5416e5176e4ed6e4c36e4996e46,
        0xf6e4466e41d6e3f36e3ca6e3a16e3786e34f6e3276e2fe6e2d66e2ae6e2856e2,
        0x5d6e2356e20d6e1e66e1be6e1976e16f6e1486e1216e0fa6e0d36e0ac6e0856e,
        0x05f6e0386e0126dfec6dfc56df9f6df796df546df2e6df086dee36debd6de986,
        0xde736de4e6de296de046dddf6ddba6dd966dd716dd4d6dd296dd056dce16dcbd,
        0x6dc996dc756dc516dc2e6dc0a6dbe76dbc46dba16db7e6db5b6db386db156daf,
        0x26dad06daad6da8b6da696da466da246da026d9e06d9bf6d99d6d97b6d95a6d9,
        0x386d9176d8f66d8d56d8b36d8926d8726d8516d8306d80f6d7ef6d7ce6d7ae6d,
        0x78e6d76e6d74e6d72e6d70e6d6ee6d6ce6d6ae6d68f6d66f6d6506d6316d6126,
        0xd5f26d5d36d5b46d5966d5776d5586d5396d51b6d4fc6d4de6d4c06d4a16d483,
        0x6d4656d4476d4296d40c6d3ee6d3d06d3b36d3956d3786d35b6d33d6d3206d30,
        0x36d2e66d2c96d2ac6d2906d2736d2566d23a6d21d6d2016d1e56d1c86d1ac6d1,
        0x906d1746d1586d13c6d1216d1056d0e96d0ce6d0b26d0976d07c6d0606d0456d,
        0x02a6d00f6cff46cfd96cfbf6cfa46cf896cf6f6cf546cf3a6cf1f6cf056ceeb6,
        0xced16ceb76ce9d6ce836ce696ce4f6ce356ce1c6ce026cde96cdcf6cdb66cd9d,
        0x6cd836cd6a6cd516cd386cd1f6cd066ccee6ccd56ccbc6cca46cc8b6cc736cc5,
        0xa6cc426cc2a6cc116cbf96cbe16cbc96cbb16cb996cb826cb6a6cb526cb3b6cb,
        0x236cb0c6caf46cadd6cac66caaf6ca976ca806ca696ca526ca3c6ca256ca0e6c,
        0x9f76c9e16c9ca6c9b46c99d6c9876c9716c95a6c9446c92e6c9186c9026c8ec6,
        0xc8d66c8c16c8ab6c8956c8806c86a6c8546c83f6c82a6c8146c7ff6c7ea6c7d5,
        0x6c7c06c7ab6c7966c7816c76c6c7586c7436c72e6c71a6c7056c6f16c6dc6c6c,
        0x86c6b46c6a06c68b6c6776c6636c64f6c63b6c6286c6146c6006c5ec6c5d96c5,
        0xc56c5b26c59e6c58b6c5786c5646c5516c53e6c52b6c5186c5056c4f26c4df6c,
        0x4cd6c4ba6c4a76c4956c4826c46f6c45d6c44b6c4386c4266c4146c4026c3f06,
        0xc3dd6c3cc6c3ba6c3a86c3966c3846c3726c3616c34f6c33e6c32c6c31b6c309,
        0x6c2f86c2e76c2d66c2c46c2b36c2a26c2916c2806c2706c25f6c24e6c23d6c22,
        0xd6c21c6c20c6c1fb6c1eb6c1da6c1ca6c1ba6c1a96c1996c1896c1796c1696c1,
        0x596c1496c13a6c12a6c11a6c10a6c0fb6c0eb6c0dc6c0cc6c0bd6c0ae6c09e6c,
        0x08f6c0806c0716c0626c0536c0446c0356c0266c0176c0086bffa6bfeb6bfdc6,
        0xbfce6bfbf6bfb16bfa36bf946bf866bf786bf6a6bf5c6bf4e6bf406bf326bf24,
        0x6bf166bf086befa6beed6bedf6bed16bec46beb66bea96be9c6be8e6be816be7,
        0x46be676be596be4c6be3f6be326be266be196be0c6bdff6bdf26bde66bdd96bd,
        0xcd6bdc06bdb46bda76bd9b6bd8f6bd836bd766bd6a6bd5e6bd526bd466bd3a6b,
        0xd2e6bd236bd176bd0b6bd006bcf46bce86bcdd6bcd16bcc66bcbb6bcaf6bca46,
        0xbc996bc8e6bc836bc786bc6d6bc626bc576bc4c6bc416bc376bc2c6bc216bc17,
        0x6bc0c6bc026bbf76bbed6bbe36bbd86bbce6bbc46bbba6bbb06bba66bb9c6bb9,
        0x26bb886bb7e6bb756bb6b6bb616bb586bb4e6bb456bb3b6bb326bb296bb1f6bb,
        0x166bb0d6bb046bafb6baf26bae96bae06bad76bace6bac56babd6bab46baac6b,
        0xaa36ba9a6ba926ba8a6ba816ba796ba716ba696ba606ba586ba506ba486ba406,
        0xba396ba316ba296ba216ba1a6ba126ba0a6ba036b9fb6b9f46b9ed6b9e56b9de,
        0x6b9d76b9d06b9c96b9c26b9bb6b9b46b9ad6b9a66b99f6b9996b9926b98b6b98,
        0x56b97e6b9786b9716b96b6b9656b95e6b9586b9526b94c6b9466b9406b93a6b9,
        0x346b92e6b9296b9236b91d6b9186b9126b90d6b9076b9026b8fc6b8f76b8f26b,
        0x8ed6b8e86b8e36b8dd6b8d96b8d46b8cf6b8ca6b8c56b8c16b8bc6b8b76b8b36,
        0xb8ae6b8aa6b8a66b8a16b89d6b8996b8956b8916b88d6b8896b8856b8816b87d,
        0x6b8796b8766b8726b86e6b86b6b8676b8646b8616b85d6b85a6b8576b8546b85,
        0x16b84e6b84b6b8486b8456b8426b83f6b83d6b83a6b8376b8356b8326b8306b8,
        0x2e6b82b6b8296b8276b8256b8236b8216b81f6b81d6b81b6b8196b8186b8166b,
        0x8146b8136b8116b8106b80f6b80d6b80c6b80b6b80a6b8096b8086b8076b8066,
        0xb8056b8046b8046b8036b8026b8026b8026b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x77ffd77ff277fdb77fb977f8c77f5577f1377ec777e7077e1077da777d3577cb,
        0xa77c3777bac77b1a77a81779e17793c77890777e07772b77671775b3774f2774,
        0x2d773657729a771cd770fe7702d76f5a76e8676db176cdb76c0476b2c76a5476,
        0x97c768a4767cc766f47661d765457646f76398762c3761ee7611b7604775f757,
        0x5ea475dd475d0575c3875b6b75a9f759d57590c758447577e756b9755f575532,
        0x75471753b1752f27523575178750be7500474f4c74e9674de074d2c74c7974bc,
        0x874b1774a68749bb7490e74863747b97471174669745c37451e7447a743d8743,
        0x3674296741f774159740bc7402073f8673eec73e5473dbc73d2673c9173bfd73,
        0xb6a73ad873a47739b673927738997380c73780736f57366a735e173558734d17,
        0x344a733c473340732bc73238731b673135730b47303472fb572f3772eba72e3d,
        0x72dc172d4672ccc72c5272bd972b6172aea72a74729fe7298872914728a07282,
        0xd727bb72749726d872668725f8725897251a724ac7243f723d372367722fb722,
        0x9072226721bd72154720eb720837201c71fb571f4f71eea71e8471e2071dbc71,
        0xd5871cf671c9371c3171bd071b6f71b0f71aaf71a4f719f07199271934718d67,
        0x18797181d717c1717657170a716af71655715fb715a271549714f07149871441,
        0x713e9713927133c712e6712907123b711e6711927113e710ea710977104470ff,
        0x270f9f70f4e70efc70eab70e5b70e0a70dba70d6b70d1c70ccd70c7e70c3070b,
        0xe270b9570b4870afb70aae70a6270a16709cb7098070935708ea708a07085670,
        0x80c707c37077a70731706e9706a17065970611705ca705837053d704f6704b07,
        0x046a70425703e07039b7035670312702cd7028a7024670203701c07017d7013a,
        0x700f8700b670074700336fff16ffb06ff6f6ff2f6feef6feaf6fe6f6fe2f6fdf,
        0x06fdb16fd726fd336fcf56fcb76fc796fc3b6fbfe6fbc06fb836fb476fb0a6fa,
        0xce6fa926fa566fa1a6f9de6f9a36f9686f92d6f8f36f8b86f87e6f8446f80a6f,
        0x7d06f7976f75e6f7256f6ec6f6b36f67b6f6436f60b6f5d36f59b6f5646f52d6,
        0xf4f56f4bf6f4886f4516f41b6f3e56f3af6f3796f3446f30e6f2d96f2a46f26f,
        0x6f23a6f2066f1d16f19d6f1696f1356f1026f0ce6f09b6f0686f0356f0026efc,
        0xf6ef9d6ef6a6ef386ef066eed46eea36ee716ee406ee0f6edde6edad6ed7c6ed,
        0x4b6ed1b6eceb6ecba6ec8b6ec5b6ec2b6ebfb6ebcc6eb9d6eb6e6eb3f6eb106e,
        0xae16eab36ea856ea566ea286e9fa6e9cd6e99f6e9716e9446e9176e8ea6e8bd6,
        0xe8906e8636e8376e80a6e7de6e7b26e7866e75a6e72e6e7036e6d76e6ac6e681,
        0x6e6566e62b6e6006e5d56e5ab6e5806e5566e52c6e5026e4d86e4ae6e4846e45,
        0xb6e4316e4086e3df6e3b66e38d6e3646e33b6e3136e2ea6e2c26e2996e2716e2,
        0x496e2216e1fa6e1d26e1aa6e1836e15c6e1346e10d6e0e66e0bf6e0996e0726e,
        0x04b6e0256dfff6dfd86dfb26df8c6df676df416df1b6def66ded06deab6de856,
        0xde606de3b6de166ddf26ddcd6dda86dd846dd5f6dd3b6dd176dcf36dccf6dcab,
        0x6dc876dc636dc406dc1c6dbf96dbd56dbb26db8f6db6c6db496db266db046dae,
        0x16dabf6da9c6da7a6da586da356da136d9f16d9d06d9ae6d98c6d96a6d9496d9,
        0x286d9066d8e56d8c46d8a36d8826d8616d8406d8206d7ff6d7df6d7be6d79e6d,
        0x77e6d75e6d73e6d71e6d6fe6d6de6d6be6d69f6d67f6d6606d6406d6216d6026,
        0xd5e36d5c46d5a56d5866d5676d5496d52a6d50c6d4ed6d4cf6d4b16d4926d474,
        0x6d4566d4386d41b6d3fd6d3df6d3c26d3a46d3876d3696d34c6d32f6d3126d2f,
        0x56d2d86d2bb6d29e6d2816d2656d2486d22c6d20f6d1f36d1d76d1ba6d19e6d1,
        0x826d1666d14a6d12f6d1136d0f76d0dc6d0c06d0a56d0896d06e6d0536d0386d,
        0x01d6d0026cfe76cfcc6cfb16cf976cf7c6cf616cf476cf2d6cf126cef86cede6,
        0xcec46ceaa6ce906ce766ce5c6ce426ce296ce0f6cdf66cddc6cdc36cda96cd90,
        0x6cd776cd5e6cd456cd2c6cd136ccfa6cce16ccc96ccb06cc976cc7f6cc666cc4,
        0xe6cc366cc1e6cc056cbed6cbd56cbbd6cba56cb8e6cb766cb5e6cb476cb2f6cb,
        0x176cb006cae96cad16caba6caa36ca8c6ca756ca5e6ca476ca306ca196ca036c,
        0x9ec6c9d56c9bf6c9a86c9926c97c6c9656c94f6c9396c9236c90d6c8f76c8e16,
        0xc8cb6c8b66c8a06c88a6c8756c85f6c84a6c8346c81f6c80a6c7f56c7df6c7ca,
        0x6c7b56c7a06c78c6c7776c7626c74d6c7396c7246c70f6c6fb6c6e76c6d26c6b,
        0xe6c6aa6c6956c6816c66d6c6596c6456c6326c61e6c60a6c5f66c5e36c5cf6c5,
        0xbc6c5a86c5956c5816c56e6c55b6c5486c5356c5226c50f6c4fc6c4e96c4d66c,
        0x4c36c4b06c49e6c48b6c4796c4666c4546c4416c42f6c41d6c40b6c3f96c3e76,
        0xc3d56c3c36c3b16c39f6c38d6c37b6c36a6c3586c3466c3356c3236c3126c301,
        0x6c2ef6c2de6c2cd6c2bc6c2ab6c29a6c2896c2786c2676c2566c2466c2356c22,
        0x46c2146c2036c1f36c1e26c1d26c1c26c1b26c1a16c1916c1816c1716c1616c1,
        0x516c1416c1326c1226c1126c1036c0f36c0e36c0d46c0c56c0b56c0a66c0976c,
        0x0876c0786c0696c05a6c04b6c03c6c02d6c01f6c0106c0016bff26bfe46bfd56,
        0xbfc76bfb86bfaa6bf9b6bf8d6bf7f6bf716bf636bf556bf476bf396bf2b6bf1d,
        0x6bf0f6bf016bef36bee66bed86becb6bebd6beb06bea26be956be886be7a6be6,
        0xd6be606be536be466be396be2c6be1f6be126be066bdf96bdec6bde06bdd36bd,
        0xc66bdba6bdae6bda16bd956bd896bd7d6bd706bd646bd586bd4c6bd406bd346b,
        0xd296bd1d6bd116bd056bcfa6bcee6bce36bcd76bccc6bcc06bcb56bcaa6bc9f6,
        0xbc936bc886bc7d6bc726bc676bc5c6bc526bc476bc3c6bc316bc276bc1c6bc12,
        0x6bc076bbfd6bbf26bbe86bbde6bbd36bbc96bbbf6bbb56bbab6bba16bb976bb8,
        0xd6bb836bb7a6bb706bb666bb5d6bb536bb4a6bb406bb376bb2d6bb246bb1b6bb,
        0x126bb086baff6baf66baed6bae46badb6bad36baca6bac16bab86bab06baa76b,
        0xa9f6ba966ba8e6ba856ba7d6ba756ba6d6ba656ba5c6ba546ba4c6ba446ba3c6,
        0xba356ba2d6ba256ba1d6ba166ba0e6ba076b9ff6b9f86b9f06b9e96b9e26b9db,
        0x6b9d36b9cc6b9c56b9be6b9b76b9b06b9a96b9a36b99c6b9956b98f6b9886b98,
        0x16b97b6b9756b96e6b9686b9626b95b6b9556b94f6b9496b9436b93d6b9376b9,
        0x316b92b6b9266b9206b91a6b9156b90f6b90a6b9046b8ff6b8fa6b8f46b8ef6b,
        0x8ea6b8e56b8e06b8db6b8d66b8d16b8cc6b8c86b8c36b8be6b8ba6b8b56b8b16,
        0xb8ac6b8a86b8a36b89f6b89b6b8976b8936b88f6b88b6b8876b8836b87f6b87b,
        0x6b8776b8746b8706b86d6b8696b8666b8626b85f6b85c6b8586b8556b8526b84,
        0xf6b84c6b8496b8466b8436b8416b83e6b83b6b8396b8366b8346b8316b82f6b8,
        0x2c6b82a6b8286b8266b8246b8226b8206b81e6b81c6b81a6b8196b8176b8156b,
        0x8146b8126b8116b80f6b80e6b80d6b80c6b80a6b8096b8086b8076b8066b8066,
        0xb8056b8046b8036b8036b8026b8026b8016b8016b8016b8006b8006b8006b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 142 192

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
        checkHeight grid (reachTick 142 192) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 142 192 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 142 192 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 142 192 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 142 192 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 142 192 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 142 192 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 192 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 192 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 142 192 :=
    (Slice.join 145855
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 142 192 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 192 144896 145855 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 192 145856 145919 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 142 192 :=
    (Slice.join 145855
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP142P192
