import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P199

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000079bf679bd879ba679b6179b0979aa079a2479999798fe798537979b796d,
        0x7796077952b794467935879263791677906478f5b78e4f78d3f78c2c78b15789,
        0xfc788e3787c8786ac7858f78473783587823d781227800977ef177dda77cc677,
        0xbb277aa17799177884777787766f77568774637736177261771637706776f6e7,
        0x6e7776d8276c9076ba076ab3769c7768de767f87671376631765527647476398,
        0x762bf761e8761127603f75f6e75e9f75dd275d0775c3e75b7675ab1759ed7592,
        0xc7586c757ae756f1756377557e754c6754117535d752aa751fa7514a7509d74f,
        0xf074f4674e9c74df574d4e74ca974c0574b6374ac274a2374984748e77484c74,
        0x7b17471874680745e974553744bf7442b743997430874278741e97415b740ce7,
        0x404273fb873f2e73ea573e1d73d9773d1173c8c73c0873b8573b0373a8273a01,
        0x739827390373886738097378d73711736977361d735a57352d734b57343f733c,
        0x973354732e07326c731fa7318873116730a67303672fc672f5872eea72e7c72e,
        0x1072da472d3872cce72c6472bfa72b9172b2972ac172a5a729f47298e7292872,
        0x8c47285f727fc7279972736726d47267372612725b172551724f272493724347,
        0x23d7723797231c722c07226472208721ad72153720f97209f7204671fed71f95,
        0x71f3d71ee571e8e71e3871de271d8c71d3771ce271c8d71c3971be571b9271b3,
        0xf71aed71a9b71a49719f8719a77195671906718b67186671817717c97177a717,
        0x2c716de7169171644715f7715ab7155f71514714c87147d71433713e87139e71,
        0x3557130b712c27127971231711e9711a17115971112710cb710857103e70ff87,
        0x0fb370f6d70f2870ee370e9e70e5a70e1670dd270d8f70d4b70d0870cc670c83,
        0x70c4170bff70bbe70b7c70b3b70afa70aba70a7970a39709f9709ba7097a7093,
        0xb708fc708bd7087f7084170803707c5707887074a7070d706d17069470658706,
        0x1c705e0705a4705697052d704f2704b87047d7044370408703ce703957035b70,
        0x322702e9702b0702777023e70206701ce701967015e70127700f0700b8700817,
        0x004b700146ffde6ffa86ff726ff3c6ff066fed16fe9b6fe666fe316fdfd6fdc8,
        0x6fd946fd606fd2b6fcf86fcc46fc906fc5d6fc2a6fbf76fbc46fb926fb5f6fb2,
        0xd6fafb6fac96fa976fa656fa346fa026f9d16f9a06f96f6f93f6f90e6f8de6f8,
        0xae6f87d6f84e6f81e6f7ee6f7bf6f78f6f7606f7316f7026f6d46f6a56f6776f,
        0x6496f61a6f5ec6f5bf6f5916f5636f5366f5096f4dc6f4af6f4826f4556f4296,
        0xf3fc6f3d06f3a46f3786f34c6f3206f2f46f2c96f29e6f2726f2476f21c6f1f1,
        0x6f1c76f19c6f1726f1486f11d6f0f36f0c96f0a06f0766f04c6f0236effa6efd,
        0x06efa76ef7e6ef566ef2d6ef046eedc6eeb46ee8b6ee636ee3b6ee136edec6ed,
        0xc46ed9d6ed756ed4e6ed276ed006ecd96ecb26ec8b6ec656ec3e6ec186ebf16e,
        0xbcb6eba56eb7f6eb5a6eb346eb0e6eae96eac36ea9e6ea796ea546ea2f6ea0a6,
        0xe9e56e9c16e99c6e9786e9536e92f6e90b6e8e76e8c36e89f6e87b6e8586e834,
        0x6e8116e7ee6e7ca6e7a76e7846e7616e73f6e71c6e6f96e6d76e6b46e6926e67,
        0x06e64d6e62b6e6096e5e86e5c66e5a46e5836e5616e5406e51e6e4fd6e4dc6e4,
        0xbb6e49a6e4796e4596e4386e4176e3f76e3d76e3b66e3966e3766e3566e3366e,
        0x3166e2f66e2d76e2b76e2986e2786e2596e23a6e21b6e1fb6e1dc6e1be6e19f6,
        0xe1806e1616e1436e1246e1066e0e86e0c96e0ab6e08d6e06f6e0516e0346e016,
        0x6dff86dfdb6dfbd6dfa06df826df656df486df2b6df0e6def16ded46deb76de9,
        0xb6de7e6de626de456de296de0d6ddf06ddd46ddb86dd9c6dd806dd646dd496dd,
        0x2d6dd116dcf66dcda6dcbf6dca46dc886dc6d6dc526dc376dc1c6dc016dbe76d,
        0xbcc6dbb16db976db7c6db626db476db2d6db136daf96dadf6dac56daab6da916,
        0xda776da5e6da446da2a6da116d9f76d9de6d9c56d9ac6d9936d9796d9606d948,
        0x6d92f6d9166d8fd6d8e56d8cc6d8b36d89b6d8836d86a6d8526d83a6d8226d80,
        0xa6d7f26d7da6d7c26d7aa6d7926d77b6d7636d74c6d7346d71d6d7066d6ee6d6,
        0xd76d6c06d6a96d6926d67b6d6646d64d6d6376d6206d6096d5f36d5dc6d5c66d,
        0x5b06d5996d5836d56d6d5576d5416d52b6d5156d4ff6d4e96d4d46d4be6d4a86,
        0xd4936d47d6d4686d4536d43d6d4286d4136d3fe6d3e96d3d46d3bf6d3aa6d395,
        0x6d3816d36c6d3576d3436d32e6d31a6d3056d2f16d2dd6d2c96d2b56d2a06d28,
        0xc6d2786d2656d2516d23d6d2296d2166d2026d1ee6d1db6d1c86d1b46d1a16d1,
        0x8e6d17a6d1676d1546d1416d12e6d11b6d1086d0f66d0e36d0d06d0be6d0ab6d,
        0x0996d0866d0746d0616d04f6d03d6d02b6d0196d0076cff56cfe36cfd16cfbf6,
        0xcfad6cf9b6cf8a6cf786cf676cf556cf446cf326cf216cf106ceff6ceed6cedc,
        0x6cecb6ceba6cea96ce986ce886ce776ce666ce556ce456ce346ce246ce136ce0,
        0x36cdf36cde26cdd26cdc26cdb26cda26cd926cd826cd726cd626cd526cd436cd,
        0x336cd236cd146cd046ccf56cce56ccd66ccc76ccb76cca86cc996cc8a6cc7b6c,
        0xc6c6cc5d6cc4e6cc3f6cc306cc226cc136cc046cbf66cbe76cbd96cbca6cbbc6,
        0xcbae6cb9f6cb916cb836cb756cb676cb596cb4b6cb3d6cb2f6cb226cb146cb06,
        0x6caf96caeb6cadd6cad06cac36cab56caa86ca9b6ca8d6ca806ca736ca666ca5,
        0x96ca4c6ca3f6ca326ca266ca196ca0c6c9ff6c9f36c9e66c9da6c9cd6c9c16c9,
        0xb56c9a86c99c6c9906c9846c9786c96c6c9606c9546c9486c93c6c9306c9256c,
        0x9196c90d6c9026c8f66c8eb6c8df6c8d46c8c96c8bd6c8b26c8a76c89c6c8916,
        0xc8866c87b6c8706c8656c85a6c8506c8456c83a6c8306c8256c81b6c8106c806,
        0x6c7fb6c7f16c7e76c7dd6c7d36c7c86c7be6c7b46c7aa6c7a16c7976c78d6c78,
        0x36c77a6c7706c7666c75d6c7536c74a6c7406c7376c72e6c7256c71b6c7126c7,
        0x096c7006c6f76c6ee6c6e56c6dd6c6d46c6cb6c6c36c6ba6c6b16c6a96c6a06c,
        0x6986c6906c6876c67f6c6776c66f6c6676c65e6c6566c64f6c6476c63f6c6376,
        0xc62f6c6286c6206c6186c6116c6096c6026c5fa6c5f36c5ec6c5e56c5dd6c5d6,
        0x6c5cf6c5c86c5c16c5ba6c5b36c5ad6c5a66c59f6c5986c5926c58b6c5856c57,
        0xe6c5786c5726c56b6c5656c55f6c5596c5536c54d6c5476c5416c53b6c5356c5,
        0x2f6c5296c5246c51e6c5196c5136c50e6c5086c5036c4fd6c4f86c4f36c4ee6c,
        0x4e96c4e46c4df6c4da6c4d56c4d06c4cb6c4c76c4c26c4bd6c4b96c4b46c4b06,
        0xc4ab6c4a76c4a36c49f6c49a6c4966c4926c48e6c48a6c4866c4826c47f6c47b,
        0x6c4776c4746c4706c46c6c4696c4666c4626c45f6c45c6c4586c4556c4526c44,
        0xf6c44c6c4496c4466c4446c4416c43e6c43c6c4396c4366c4346c4326c42f6c4,
        0x2d6c42b6c4286c4266c4246c4226c4206c41e6c41c6c41b6c4196c4176c4166c,
        0x4146c4136c4116c4106c40e6c40d6c40c6c40b6c40a6c4096c4086c4076c4066,
        0xc4056c4046c4046c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x79bfb79be779bbf79b8479b3579ad479a62799de7994b798a8797f7797387966,
        0xe79598794b8793ce792dd791e4790e478fdf78ed478dc678cb478b9f78a88789,
        0x6f78854787397861c78500783e4782c9781ae7809577f7c77e6477d4f77c3b77,
        0xb2877a1877909777fd776f3775eb774e5773e1772e0771e1770e476fe976ef17,
        0x6dfc76d0876c1776b2976a3c769527686a76785766a2765c1764e2764057632b,
        0x762537617c760a875fd675f0675e3875d6c75ca275bd975b1375a4f7598c758c,
        0xb7580c7574f75693755da755227546b753b67530375252751a1750f37504674f,
        0x9b74ef174e4874da174cfb74c5774bb474b1274a72749d37493574899747fe74,
        0x764746cb746347459e7450974475743e274350742c074230741a274114740887,
        0x3ffd73f7273ee973e6173dda73d5373cce73c4a73bc673b4473ac273a41739c1,
        0x73942738c473847737ca7374f736d47365a735e173568734f17347a734047338,
        0xe7331a732a673233731c07314f730de7306d72ffe72f8f72f2172eb372e4672d,
        0xda72d6e72d0372c9972c2f72bc672b5d72af572a8e72a27729c17295b728f672,
        0x8917282d727ca7276772705726a372642725e17258172521724c272464724057,
        0x23a87234a722ee7229272236721db7218072125720cc720727201971fc171f69,
        0x71f1171eba71e6371e0d71db771d6171d0c71cb771c6371c0f71bbc71b6971b1,
        0x671ac471a7271a20719cf7197e7192e718de7188e7183f717f0717a171753717,
        0x05716b87166b7161e715d17158571539714ee714a3714587140d713c37137971,
        0x330712e77129e712557120d711c57117d71136710ef710a8710617101b70fd57,
        0x0f9070f4a70f0570ec170e7c70e3870df470db070d6d70d2a70ce770ca570c62,
        0x70c2070bde70b9d70b5c70b1b70ada70a9970a5970a19709d97099a7095b7091,
        0xc708dd7089e7086070822707e4707a6707697072c706ef706b2706767063a705,
        0xfe705c2705867054b70510704d57049a7046070425703eb703b2703787033e70,
        0x305702cc702937025b70222701ea701b27017a701437010b700d47009d700667,
        0x002f6fff96ffc36ff8c6ff576ff216feeb6feb66fe816fe4c6fe176fde26fdae,
        0x6fd7a6fd456fd126fcde6fcaa6fc776fc446fc106fbde6fbab6fb786fb466fb1,
        0x46fae26fab06fa7e6fa4c6fa1b6f9ea6f9b96f9886f9576f9266f8f66f8c66f8,
        0x956f8656f8366f8066f7d66f7a76f7786f7496f71a6f6eb6f6bc6f68e6f6606f,
        0x6316f6036f5d56f5a86f57a6f54d6f51f6f4f26f4c56f4986f46b6f43f6f4126,
        0xf3e66f3ba6f38e6f3626f3366f30a6f2df6f2b36f2886f25d6f2326f2076f1dc,
        0x6f1b26f1876f15d6f1326f1086f0de6f0b46f08b6f0616f0386f00e6efe56efb,
        0xc6ef936ef6a6ef416ef196eef06eec86ee9f6ee776ee4f6ee276ee006edd86ed,
        0xb06ed896ed626ed3a6ed136ecec6ecc56ec9f6ec786ec516ec2b6ec056ebde6e,
        0xbb86eb926eb6c6eb476eb216eafb6ead66eab16ea8b6ea666ea416ea1c6e9f86,
        0xe9d36e9ae6e98a6e9656e9416e91d6e8f96e8d56e8b16e88d6e86a6e8466e823,
        0x6e7ff6e7dc6e7b96e7966e7736e7506e72d6e70a6e6e86e6c56e6a36e6816e65,
        0xf6e63c6e61a6e5f96e5d76e5b56e5936e5726e5506e52f6e50e6e4ed6e4cc6e4,
        0xab6e48a6e4696e4486e4286e4076e3e76e3c66e3a66e3866e3666e3466e3266e,
        0x3066e2e76e2c76e2a76e2886e2696e2496e22a6e20b6e1ec6e1cd6e1ae6e18f6,
        0xe1716e1526e1346e1156e0f76e0d96e0ba6e09c6e07e6e0606e0426e0256e007,
        0x6dfe96dfcc6dfae6df916df746df576df396df1c6deff6dee36dec66dea96de8,
        0xc6de706de536de376de1b6ddfe6dde26ddc66ddaa6dd8e6dd726dd566dd3b6dd,
        0x1f6dd046dce86dccd6dcb16dc966dc7b6dc606dc456dc2a6dc0f6dbf46dbd96d,
        0xbbf6dba46db896db6f6db556db3a6db206db066daec6dad26dab86da9e6da846,
        0xda6a6da516da376da1e6da046d9eb6d9d26d9b86d99f6d9866d96d6d9546d93b,
        0x6d9226d90a6d8f16d8d86d8c06d8a76d88f6d8766d85e6d8466d82e6d8166d7f,
        0xe6d7e66d7ce6d7b66d79e6d7876d76f6d7576d7406d7296d7116d6fa6d6e36d6,
        0xcc6d6b46d69d6d6876d6706d6596d6426d62b6d6156d5fe6d5e86d5d16d5bb6d,
        0x5a46d58e6d5786d5626d54c6d5366d5206d50a6d4f46d4de6d4c96d4b36d49e6,
        0xd4886d4736d45d6d4486d4336d41e6d4086d3f36d3de6d3c96d3b46d3a06d38b,
        0x6d3766d3626d34d6d3386d3246d3106d2fb6d2e76d2d36d2bf6d2aa6d2966d28,
        0x26d26f6d25b6d2476d2336d21f6d20c6d1f86d1e56d1d16d1be6d1aa6d1976d1,
        0x846d1716d15e6d14b6d1386d1256d1126d0ff6d0ec6d0da6d0c76d0b46d0a26d,
        0x08f6d07d6d06b6d0586d0466d0346d0226d0106cffe6cfec6cfda6cfc86cfb66,
        0xcfa46cf936cf816cf6f6cf5e6cf4c6cf3b6cf2a6cf186cf076cef66cee56ced4,
        0x6cec36ceb26cea16ce906ce7f6ce6f6ce5e6ce4d6ce3d6ce2c6ce1c6ce0b6cdf,
        0xb6cdeb6cdda6cdca6cdba6cdaa6cd9a6cd8a6cd7a6cd6a6cd5a6cd4a6cd3b6cd,
        0x2b6cd1b6cd0c6ccfc6cced6ccde6ccce6ccbf6ccb06cca16cc916cc826cc736c,
        0xc646cc556cc476cc386cc296cc1a6cc0c6cbfd6cbef6cbe06cbd26cbc36cbb56,
        0xcba76cb986cb8a6cb7c6cb6e6cb606cb526cb446cb366cb286cb1b6cb0d6caff,
        0x6caf26cae46cad76cac96cabc6caaf6caa16ca946ca876ca7a6ca6d6ca606ca5,
        0x36ca466ca396ca2c6ca1f6ca126ca066c9f96c9ed6c9e06c9d46c9c76c9bb6c9,
        0xaf6c9a26c9966c98a6c97e6c9726c9666c95a6c94e6c9426c9366c92a6c91f6c,
        0x9136c9086c8fc6c8f16c8e56c8da6c8ce6c8c36c8b86c8ad6c8a16c8966c88b6,
        0xc8806c8756c86b6c8606c8556c84a6c8406c8356c82a6c8206c8156c80b6c801,
        0x6c7f66c7ec6c7e26c7d86c7cd6c7c36c7b96c7af6c7a66c79c6c7926c7886c77,
        0xe6c7756c76b6c7626c7586c74f6c7456c73c6c7336c7296c7206c7176c70e6c7,
        0x056c6fc6c6f36c6ea6c6e16c6d86c6d06c6c76c6be6c6b66c6ad6c6a56c69c6c,
        0x6946c68b6c6836c67b6c6736c66b6c6636c65a6c6526c64b6c6436c63b6c6336,
        0xc62b6c6246c61c6c6156c60d6c6066c5fe6c5f76c5ef6c5e86c5e16c5da6c5d3,
        0x6c5cc6c5c56c5be6c5b76c5b06c5a96c5a26c59c6c5956c58f6c5886c5826c57,
        0xb6c5756c56e6c5686c5626c55c6c5566c5506c54a6c5446c53e6c5386c5326c5,
        0x2c6c5276c5216c51b6c5166c5106c50b6c5056c5006c4fb6c4f66c4f06c4eb6c,
        0x4e66c4e16c4dc6c4d76c4d36c4ce6c4c96c4c46c4c06c4bb6c4b76c4b26c4ae6,
        0xc4a96c4a56c4a16c49d6c4986c4946c4906c48c6c4886c4846c4816c47d6c479,
        0x6c4756c4726c46e6c46b6c4676c4646c4616c45d6c45a6c4576c4546c4516c44,
        0xe6c44b6c4486c4456c4426c4406c43d6c43a6c4386c4356c4336c4306c42e6c4,
        0x2c6c42a6c4276c4256c4236c4216c41f6c41d6c41c6c41a6c4186c4166c4156c,
        0x4136c4126c4106c40f6c40e6c40d6c40b6c40a6c4096c4086c4076c4066c4056,
        0xc4056c4046c4036c4036c4026c4026c4016c4016c4016c4006c4006c4006c400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 145 199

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
        checkHeight grid (reachTick 145 199) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 145 199 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 145 199 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 145 199 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 145 199 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 145 199 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 145 199 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 199 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 199 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 145 199 :=
    (Slice.join 148927
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 145 199 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 199 147968 148927 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 199 148928 148991 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 145 199 :=
    (Slice.join 148927
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP145P199
