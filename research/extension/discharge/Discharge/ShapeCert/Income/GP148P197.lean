import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P197

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000793fa793e9793cc793a37936f79332792e87929579237791d07915f790e,
        0x67906478fda78f4878eb078e1078d6b78cbf78c0e78b5878a9e789e07891d788,
        0x587878f786c3785f6785257845378380782ab781d5780ff7802777f4f77e7777,
        0xd9e77cc677bee77b1677a3e7796777890777ba776e5776117753d7746b773997,
        0x72c9771fa7712c7705f76f9376ec976dff76d3876c7176bac76ae876a2576964,
        0x768a4767e6767297666d765b2764f9764427638b762d77622376171760c07601,
        0x075f6275eb575e0975d5f75cb675c0e75b6875ac275a1e7597b758da75839757,
        0x9a756fc7565f755c3755297548f753f775360752ca75235751a17510e7507c74,
        0xfeb74f5b74ecd74e3f74db274d2674c9c74c1274b8974b0174a7a749f47496f7,
        0x48eb74867747e574763746e274662745e374565744e87446b743ef74374742fa,
        0x74280742087419074119740a27402d73fb873f4373ed073e5d73deb73d7973d0,
        0x973c9973c2973bba73b4c73adf73a7273a067399a7392f738c57385b737f2737,
        0x8a73722736bb73654735ee7358873523734bf7345b733f77339573332732d073,
        0x26f7320e731ae7314f730ef730917303272fd572f7772f1b72ebe72e6372e077,
        0x2dac72d5272cf872c9f72c4672bed72b9572b3d72ae672a8f72a39729e37298d,
        0x72938728e37288f7283b727e77279472741726ef7269d7264b725fa725a97255,
        0x972508724b9724697241a723cc7237d7232f722e27229472248721fb721af721,
        0x6372117720cc720817203771fec71fa271f5971f1071ec771e7e71e3571ded71,
        0xda671d5e71d1771cd071c8a71c4371bfe71bb871b7271b2d71ae971aa471a607,
        0x1a1c719d871995719517190f718cc7188a7184871806717c4717837174271701,
        0x716c0716807164071600715c1715817154271504714c571487714497140b713c,
        0xd713907135371316712d97129c7126071224711e8711ad7117171136710fb710,
        0xc1710867104c7101270fd870f9e70f6570f2c70ef370eba70e8170e4970e1070,
        0xdd870da170d6970d3270cfa70cc370c8c70c5670c1f70be970bb370b7d70b477,
        0x0b1270adc70aa770a7270a3d70a09709d4709a07096c7093870904708d17089d,
        0x7086a7083770804707d27079f7076d7073b70709706d7706a570673706427061,
        0x1705e0705af7057e7054e7051d704ed704bd7048d7045d7042d703fe703cf703,
        0x9f703707034170313702e4702b670287702597022b701fd701d0701a27017570,
        0x1477011a700ed700c070094700677003b7000e6ffe26ffb66ff8a6ff5f6ff336,
        0xff076fedc6feb16fe866fe5b6fe306fe056fddb6fdb06fd866fd5c6fd326fd08,
        0x6fcde6fcb46fc8b6fc616fc386fc0f6fbe66fbbd6fb946fb6b6fb436fb1a6faf,
        0x26faca6faa26fa7a6fa526fa2a6fa036f9db6f9b46f98c6f9656f93e6f9176f8,
        0xf06f8ca6f8a36f87d6f8566f8306f80a6f7e46f7be6f7986f7726f74d6f7276f,
        0x7026f6dd6f6b86f6936f66e6f6496f6246f5ff6f5db6f5b66f5926f56e6f54a6,
        0xf5266f5026f4de6f4ba6f4976f4736f4506f42d6f4096f3e66f3c36f3a06f37e,
        0x6f35b6f3386f3166f2f36f2d16f2af6f28d6f26b6f2496f2276f2056f1e46f1c,
        0x26f1a16f17f6f15e6f13d6f11c6f0fb6f0da6f0b96f0986f0786f0576f0376f0,
        0x166eff66efd66efb66ef966ef766ef566ef366ef176eef76eed86eeb86ee996e,
        0xe7a6ee5b6ee3c6ee1d6edfe6eddf6edc06eda26ed836ed656ed466ed286ed0a6,
        0xecec6ecce6ecb06ec926ec746ec566ec396ec1b6ebfe6ebe06ebc36eba66eb89,
        0x6eb6c6eb4f6eb326eb156eaf86eadc6eabf6eaa26ea866ea6a6ea4d6ea316ea1,
        0x56e9f96e9dd6e9c16e9a56e98a6e96e6e9526e9376e91b6e9006e8e56e8ca6e8,
        0xaf6e8936e8786e85e6e8436e8286e80d6e7f36e7d86e7be6e7a36e7896e76f6e,
        0x7546e73a6e7206e7066e6ec6e6d36e6b96e69f6e6866e66c6e6536e6396e6206,
        0xe6076e5ed6e5d46e5bb6e5a26e5896e5706e5586e53f6e5266e50e6e4f56e4dd,
        0x6e4c46e4ac6e4946e47c6e4646e44c6e4346e41c6e4046e3ec6e3d46e3bd6e3a,
        0x56e38e6e3766e35f6e3486e3306e3196e3026e2eb6e2d46e2bd6e2a66e28f6e2,
        0x796e2626e24b6e2356e21e6e2086e1f26e1db6e1c56e1af6e1996e1836e16d6e,
        0x1576e1416e12b6e1166e1006e0ea6e0d56e0bf6e0aa6e0956e07f6e06a6e0556,
        0xe0406e02b6e0166e0016dfec6dfd76dfc26dfae6df996df846df706df5c6df47,
        0x6df336df1f6df0a6def66dee26dece6deba6dea66de926de7e6de6b6de576de4,
        0x36de306de1c6de096ddf66dde26ddcf6ddbc6dda96dd956dd826dd6f6dd5c6dd,
        0x4a6dd376dd246dd116dcff6dcec6dcda6dcc76dcb56dca26dc906dc7e6dc6c6d,
        0xc596dc476dc356dc236dc116dc006dbee6dbdc6dbca6dbb96dba76db966db846,
        0xdb736db616db506db3f6db2d6db1c6db0b6dafa6dae96dad86dac76dab76daa6,
        0x6da956da846da746da636da536da426da326da226da116da016d9f16d9e16d9d,
        0x16d9c16d9b16d9a16d9916d9816d9716d9626d9526d9436d9336d9246d9146d9,
        0x056d8f56d8e66d8d76d8c86d8b96d8aa6d89b6d88c6d87d6d86e6d85f6d8506d,
        0x8426d8336d8246d8166d8076d7f96d7ea6d7dc6d7ce6d7c06d7b16d7a36d7956,
        0xd7876d7796d76b6d75d6d7506d7426d7346d7266d7196d70b6d6fe6d6f06d6e3,
        0x6d6d66d6c86d6bb6d6ae6d6a16d6936d6866d6796d66c6d6606d6536d6466d63,
        0x96d62c6d6206d6136d6076d5fa6d5ee6d5e16d5d56d5c96d5bc6d5b06d5a46d5,
        0x986d58c6d5806d5746d5686d55c6d5516d5456d5396d52d6d5226d5166d50b6d,
        0x4ff6d4f46d4e96d4dd6d4d26d4c76d4bc6d4b16d4a66d49b6d4906d4856d47a6,
        0xd46f6d4646d45a6d44f6d4446d43a6d42f6d4256d41b6d4106d4066d3fc6d3f2,
        0x6d3e76d3dd6d3d36d3c96d3bf6d3b56d3ac6d3a26d3986d38e6d3856d37b6d37,
        0x26d3686d35f6d3556d34c6d3436d3396d3306d3276d31e6d3156d30c6d3036d2,
        0xfa6d2f16d2e86d2e06d2d76d2ce6d2c66d2bd6d2b56d2ac6d2a46d29b6d2936d,
        0x28b6d2836d27b6d2726d26a6d2626d25a6d2536d24b6d2436d23b6d2336d22c6,
        0xd2246d21d6d2156d20e6d2066d1ff6d1f86d1f06d1e96d1e26d1db6d1d46d1cd,
        0x6d1c66d1bf6d1b86d1b26d1ab6d1a46d19e6d1976d1906d18a6d1836d17d6d17,
        0x76d1716d16a6d1646d15e6d1586d1526d14c6d1466d1406d13a6d1356d12f6d1,
        0x296d1246d11e6d1186d1136d10e6d1086d1036d0fe6d0f96d0f36d0ee6d0e96d,
        0x0e46d0df6d0da6d0d66d0d16d0cc6d0c76d0c36d0be6d0ba6d0b56d0b16d0ac6,
        0xd0a86d0a46d0a06d09b6d0976d0936d08f6d08b6d0886d0846d0806d07c6d079,
        0x6d0756d0716d06e6d06a6d0676d0646d0606d05d6d05a6d0576d0546d0516d04,
        0xe6d04b6d0486d0456d0426d0406d03d6d03a6d0386d0356d0336d0316d02e6d0,
        0x2c6d02a6d0286d0266d0246d0226d0206d01e6d01c6d01a6d0186d0176d0156d,
        0x0146d0126d0116d00f6d00e6d00d6d00c6d00b6d0096d0086d0086d0076d0066,
        0xd0056d0046d0046d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x793fd793f1793da793b779389793507930d792be79266792037919779122790a,
        0x57901f78f9178efb78e5f78dbd78d1478c6678bb378afb78a3f7897e788ba787,
        0xf3787297865c7858d784bc783e9783157823f781697809277fba77ee277e0a77,
        0xd3177c5977b8177aa9779d2778fb778257774f7767a775a7774d477402773317,
        0x726177192770c576ff876f2d76e6376d9b76cd476c0e76b4976a86769c476904,
        0x7684576787766ca7660f765557649d763e6763317627c761c9761187606875fb,
        0x975f0b75e5f75db475d0a75c6275bba75b1475a70759cc7592a75889757e9757,
        0x4b756ad7561175576754dc75443753ab753147527f751ea75157750c57503374,
        0xfa374f1474e8674df874d6c74ce174c5774bcd74b4574abd74a37749b17492c7,
        0x48a974826747a474722746a274623745a474526744a97442d743b174337742bd,
        0x74244741cc74154740dd7406773ff273f7d73f0973e9673e2473db273d4173cd,
        0x073c6173bf273b8373b1573aa873a3c739d073965738fa7389073827737be737,
        0x56736ee7368773621735bb73556734f17348d73429733c67336373301732a073,
        0x23f731de7317e7311f730c0730617300372fa672f4972eec72e9072e3572dda7,
        0x2d7f72d2572ccb72c7272c1972bc172b6972b1172aba72a6472a0d729b872962,
        0x7290d728b97286472811727bd7276a72718726c67267472622725d1725817253,
        0x0724e07249172442723f3723a47235672308722bb7226e72221721d572189721,
        0x3d720f2720a77205c7201171fc771f7e71f3471eeb71ea271e5a71e1171dca71,
        0xd8271d3b71cf471cad71c6771c2071bdb71b9571b5071b0b71ac671a8271a3e7,
        0x19fa719b67197371930718ed718ab7186971827717e5717a37176271721716e1,
        0x716a07166071620715e1715a17156271523714e4714a6714687142a713ec713a,
        0xe7137171334712f7712bb7127e7124271206711cb7118f7115471119710de710,
        0xa3710697102f70ff570fbb70f8270f4870f0f70ed670e9d70e6570e2d70df470,
        0xdbc70d8570d4d70d1670cdf70ca870c7170c3a70c0470bce70b9870b6270b2d7,
        0x0af770ac270a8d70a5870a23709ef709ba70986709527091e708eb708b770884,
        0x708517081e707eb707b8707867075470722706f0706be7068c7065b70629705f,
        0x8705c770596705667053570505704d5704a5704757044570416703e6703b7703,
        0x88703597032a702fb702cd7029f702707024270214701e7701b97018b7015e70,
        0x13170104700d7700aa7007d70051700256fff86ffcc6ffa06ff746ff496ff1d6,
        0xfef26fec66fe9b6fe706fe456fe1b6fdf06fdc56fd9b6fd716fd476fd1d6fcf3,
        0x6fcc96fca06fc766fc4d6fc236fbfa6fbd16fba86fb806fb576fb2f6fb066fad,
        0xe6fab66fa8e6fa666fa3e6fa166f9ef6f9c76f9a06f9796f9526f92b6f9046f8,
        0xdd6f8b66f8906f8696f8436f81d6f7f76f7d16f7ab6f7856f7606f73a6f7156f,
        0x6ef6f6ca6f6a56f6806f65b6f6366f6126f5ed6f5c96f5a46f5806f55c6f5386,
        0xf5146f4f06f4cc6f4a96f4856f4626f43e6f41b6f3f86f3d56f3b26f38f6f36c,
        0x6f34a6f3276f3056f2e26f2c06f29e6f27c6f25a6f2386f2166f1f46f1d36f1b,
        0x16f1906f16f6f14d6f12c6f10b6f0ea6f0c96f0a96f0886f0676f0476f0266f0,
        0x066efe66efc66efa66ef866ef666ef466ef266ef076eee76eec86eea96ee896e,
        0xe6a6ee4b6ee2c6ee0d6edee6edd06edb16ed926ed746ed556ed376ed196ecfb6,
        0xecdd6ecbf6eca16ec836ec656ec486ec2a6ec0c6ebef6ebd26ebb46eb976eb7a,
        0x6eb5d6eb406eb236eb076eaea6eacd6eab16ea946ea786ea5c6ea3f6ea236ea0,
        0x76e9eb6e9cf6e9b36e9986e97c6e9606e9456e9296e90e6e8f26e8d76e8bc6e8,
        0xa16e8866e86b6e8506e8356e81b6e8006e7e56e7cb6e7b06e7966e77c6e7626e,
        0x7476e72d6e7136e6f96e6e06e6c66e6ac6e6926e6796e65f6e6466e62c6e6136,
        0xe5fa6e5e16e5c86e5af6e5966e57d6e5646e54b6e5336e51a6e5016e4e96e4d1,
        0x6e4b86e4a06e4886e4706e4586e4406e4286e4106e3f86e3e06e3c96e3b16e39,
        0x96e3826e36b6e3536e33c6e3256e30e6e2f66e2df6e2c86e2b26e29b6e2846e2,
        0x6d6e2576e2406e22a6e2136e1fd6e1e66e1d06e1ba6e1a46e18e6e1786e1626e,
        0x14c6e1366e1206e10b6e0f56e0e06e0ca6e0b56e09f6e08a6e0756e05f6e04a6,
        0xe0356e0206e00b6dff66dfe16dfcd6dfb86dfa36df8f6df7a6df666df516df3d,
        0x6df296df146df006deec6ded86dec46deb06de9c6de886de756de616de4d6de3,
        0xa6de266de136ddff6ddec6ddd96ddc56ddb26dd9f6dd8c6dd796dd666dd536dd,
        0x406dd2d6dd1b6dd086dcf56dce36dcd06dcbe6dcab6dc996dc876dc756dc626d,
        0xc506dc3e6dc2c6dc1a6dc086dbf76dbe56dbd36dbc16dbb06db9e6db8d6db7b6,
        0xdb6a6db596db476db366db256db146db036daf26dae16dad06dabf6daae6da9d,
        0x6da8d6da7c6da6c6da5b6da4b6da3a6da2a6da1a6da096d9f96d9e96d9d96d9c,
        0x96d9b96d9a96d9996d9896d9796d96a6d95a6d94a6d93b6d92b6d91c6d90c6d8,
        0xfd6d8ee6d8df6d8cf6d8c06d8b16d8a26d8936d8846d8756d8666d8586d8496d,
        0x83a6d82c6d81d6d80f6d8006d7f26d7e36d7d56d7c76d7b96d7aa6d79c6d78e6,
        0xd7806d7726d7646d7576d7496d73b6d72d6d7206d7126d7056d6f76d6ea6d6dc,
        0x6d6cf6d6c26d6b46d6a76d69a6d68d6d6806d6736d6666d6596d64c6d6406d63,
        0x36d6266d61a6d60d6d6006d5f46d5e86d5db6d5cf6d5c36d5b66d5aa6d59e6d5,
        0x926d5866d57a6d56e6d5626d5566d54b6d53f6d5336d5286d51c6d5116d5056d,
        0x4fa6d4ee6d4e36d4d86d4cc6d4c16d4b66d4ab6d4a06d4956d48a6d47f6d4756,
        0xd46a6d45f6d4546d44a6d43f6d4356d42a6d4206d4156d40b6d4016d3f76d3ec,
        0x6d3e26d3d86d3ce6d3c46d3ba6d3b16d3a76d39d6d3936d38a6d3806d3766d36,
        0xd6d3636d35a6d3516d3476d33e6d3356d32c6d3226d3196d3106d3076d2fe6d2,
        0xf66d2ed6d2e46d2db6d2d36d2ca6d2c16d2b96d2b06d2a86d2a06d2976d28f6d,
        0x2876d27f6d2776d26e6d2666d25e6d2576d24f6d2476d23f6d2376d2306d2286,
        0xd2206d2196d2116d20a6d2036d1fb6d1f46d1ed6d1e66d1df6d1d86d1d16d1ca,
        0x6d1c36d1bc6d1b56d1ae6d1a86d1a16d19a6d1946d18d6d1876d1806d17a6d17,
        0x46d16d6d1676d1616d15b6d1556d14f6d1496d1436d13d6d1376d1326d12c6d1,
        0x266d1216d11b6d1166d1106d10b6d1066d1006d0fb6d0f66d0f16d0ec6d0e76d,
        0x0e26d0dd6d0d86d0d36d0ce6d0ca6d0c56d0c06d0bc6d0b76d0b36d0af6d0aa6,
        0xd0a66d0a26d09e6d0996d0956d0916d08d6d0896d0866d0826d07e6d07a6d077,
        0x6d0736d0706d06c6d0696d0656d0626d05f6d05b6d0586d0556d0526d04f6d04,
        0xc6d0496d0466d0446d0416d03e6d03c6d0396d0376d0346d0326d02f6d02d6d0,
        0x2b6d0296d0276d0256d0236d0216d01f6d01d6d01b6d0196d0186d0166d0146d,
        0x0136d0126d0106d00f6d00e6d00c6d00b6d00a6d0096d0086d0076d0066d0056,
        0xd0056d0046d0036d0036d0026d0026d0016d0016d0016d0006d0006d0006d000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 148 197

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
        checkHeight grid (reachTick 148 197) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 148 197 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 148 197 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 148 197 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 148 197 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 148 197 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 148 197 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 197 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 197 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 148 197 :=
    (Slice.join 151999
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 148 197 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 197 151040 151999 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 197 152000 152063 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 148 197 :=
    (Slice.join 151999
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP148P197
