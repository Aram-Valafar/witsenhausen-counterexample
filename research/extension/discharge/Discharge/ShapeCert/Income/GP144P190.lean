import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P190

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000777fc777f1777df777c5777a47777d7774e77719776dc7769a776507760,
        0x1775ac77551774f07748a7741f773ae7733a772c077242771c07713b770b1770,
        0x2476f9476f0176e6b76dd376d3876c9a76bfb76b5a76ab776a127696c768c576,
        0x81d76773766c97661d76571764c5764187636b762bd7621076162760b4760067,
        0x5f5875eaa75dfd75d5075ca375bf675b4a75a9f759f3759497589f757f67574d,
        0x756a5755fd75556754b07540b75366752c3752207517d750dc7503b74f9c74ef,
        0xd74e5f74dc174d2574c8974bef74b5574abc74a247498c748f674860747cc747,
        0x38746a57461374582744f174462743d374345742b87422c741a1741167408d74,
        0x00473f7b73ef473e6e73de873d6373cdf73c5c73bd973b5773ad673a56739d77,
        0x3958738da7385d737e073764736e97366f735f57357c735047348c734157339f,
        0x73329732b473240731cc73159730e7730757300472f9472f2472eb572e4672dd,
        0x872d6b72cfe72c9272c2672bbb72b5172ae772a7e72a15729ad72945728de728,
        0x7772811727ac72747726e27267e7261b725b872556724f47249272431723d172,
        0x37172311722b272254721f6721987213b720de720827202671fcb71f7071f167,
        0x1ebc71e6271e0971db071d5871d0071ca871c5171bfb71ba471b4e71af971aa4,
        0x71a4f719fb719a77195371900718ad7185b71809717b77176671715716c47167,
        0x471624715d57158571537714e87149a7144c713fe713b17136571318712cc712,
        0x8071234711e97119e7115471109710c0710767102d70fe370f9b70f5270f0a70,
        0xec270e7b70e3370dec70da670d5f70d1970cd370c8e70c4870c0370bbf70b7a7,
        0x0b3670af270aae70a6b70a28709e5709a2709607091e708dc7089a7085970818,
        0x707d7707967075670716706d6706967065770618705d97059a7055b7051d704d,
        0xf704a17046470427703e9703ad7037070333702f7702bb7027f7024470208701,
        0xcd70192701587011d700e3700a97006f700356fffb6ffc26ff896ff506ff176f,
        0xedf6fea76fe6e6fe376fdff6fdc76fd906fd596fd226fceb6fcb46fc7e6fc486,
        0xfc126fbdc6fba66fb716fb3b6fb066fad16fa9c6fa686fa336f9ff6f9cb6f997,
        0x6f9636f9306f8fc6f8c96f8966f8636f8306f7fe6f7cb6f7996f7676f7356f70,
        0x36f6d26f6a06f66f6f63e6f60d6f5dc6f5ab6f57b6f54a6f51a6f4ea6f4ba6f4,
        0x8a6f45b6f42b6f3fc6f3cd6f39e6f36f6f3406f3126f2e36f2b56f2876f2596f,
        0x22b6f1fd6f1d06f1a26f1756f1486f11b6f0ee6f0c16f0946f0686f03c6f00f6,
        0xefe36efb76ef8c6ef606ef346ef096eede6eeb36ee876ee5d6ee326ee076eddd,
        0x6edb26ed886ed5e6ed346ed0a6ece06ecb76ec8d6ec646ec3a6ec116ebe86ebb,
        0xf6eb976eb6e6eb456eb1d6eaf56eacc6eaa46ea7c6ea546ea2d6ea056e9de6e9,
        0xb66e98f6e9686e9416e91a6e8f36e8cc6e8a66e87f6e8596e8326e80c6e7e66e,
        0x7c06e79a6e7756e74f6e72a6e7046e6df6e6ba6e6956e6706e64b6e6266e6016,
        0xe5dd6e5b86e5946e56f6e54b6e5276e5036e4df6e4bc6e4986e4746e4516e42e,
        0x6e40a6e3e76e3c46e3a16e37e6e35c6e3396e3166e2f46e2d16e2af6e28d6e26,
        0xb6e2496e2276e2056e1e36e1c26e1a06e17f6e15d6e13c6e11b6e0fa6e0d96e0,
        0xb86e0976e0766e0566e0356e0156dff46dfd46dfb46df946df746df546df346d,
        0xf146def56ded56deb66de966de776de586de386de196ddfa6dddb6ddbd6dd9e6,
        0xdd7f6dd616dd426dd246dd066dce76dcc96dcab6dc8d6dc6f6dc516dc346dc16,
        0x6dbf86dbdb6dbbe6dba06db836db666db496db2c6db0f6daf26dad56dab86da9,
        0xc6da7f6da636da466da2a6da0e6d9f26d9d66d9ba6d99e6d9826d9666d94a6d9,
        0x2f6d9136d8f86d8dc6d8c16d8a66d88a6d86f6d8546d8396d81e6d8046d7e96d,
        0x7ce6d7b46d7996d77f6d7646d74a6d7306d7166d6fb6d6e16d6c86d6ae6d6946,
        0xd67a6d6606d6476d62d6d6146d5fa6d5e16d5c86d5af6d5966d57d6d5646d54b,
        0x6d5326d5196d5006d4e86d4cf6d4b76d49e6d4866d46e6d4556d43d6d4256d40,
        0xd6d3f56d3dd6d3c56d3ae6d3966d37e6d3676d34f6d3386d3216d3096d2f26d2,
        0xdb6d2c46d2ad6d2966d27f6d2686d2516d23a6d2246d20d6d1f76d1e06d1ca6d,
        0x1b36d19d6d1876d1716d15b6d1456d12f6d1196d1036d0ed6d0d86d0c26d0ac6,
        0xd0976d0816d06c6d0576d0416d02c6d0176d0026cfed6cfd86cfc36cfae6cf99,
        0x6cf856cf706cf5b6cf476cf326cf1e6cf096cef56cee16cecd6ceb86cea46ce9,
        0x06ce7c6ce696ce556ce416ce2d6ce1a6ce066cdf26cddf6cdcb6cdb86cda56cd,
        0x926cd7e6cd6b6cd586cd456cd326cd1f6cd0c6ccfa6cce76ccd46ccc26ccaf6c,
        0xc9c6cc8a6cc786cc656cc536cc416cc2f6cc1c6cc0a6cbf86cbe66cbd56cbc36,
        0xcbb16cb9f6cb8e6cb7c6cb6a6cb596cb476cb366cb256cb136cb026caf16cae0,
        0x6cacf6cabe6caad6ca9c6ca8b6ca7a6ca6a6ca596ca486ca386ca276ca176ca0,
        0x76c9f66c9e66c9d66c9c56c9b56c9a56c9956c9856c9756c9666c9566c9466c9,
        0x366c9276c9176c9076c8f86c8e96c8d96c8ca6c8bb6c8ab6c89c6c88d6c87e6c,
        0x86f6c8606c8516c8426c8346c8256c8166c8076c7f96c7ea6c7dc6c7cd6c7bf6,
        0xc7b16c7a26c7946c7866c7786c76a6c75c6c74e6c7406c7326c7246c7176c709,
        0x6c6fb6c6ee6c6e06c6d36c6c56c6b86c6ab6c69d6c6906c6836c6766c6696c65,
        0xc6c64f6c6426c6356c6286c61b6c60f6c6026c5f56c5e96c5dc6c5d06c5c36c5,
        0xb76c5ab6c59f6c5926c5866c57a6c56e6c5626c5566c54a6c53e6c5336c5276c,
        0x51b6c5106c5046c4f86c4ed6c4e16c4d66c4cb6c4bf6c4b46c4a96c49e6c4936,
        0xc4886c47d6c4726c4676c45c6c4526c4476c43c6c4326c4276c41c6c4126c408,
        0x6c3fd6c3f36c3e96c3de6c3d46c3ca6c3c06c3b66c3ac6c3a26c3986c38f6c38,
        0x56c37b6c3716c3686c35e6c3556c34b6c3426c3396c32f6c3266c31d6c3146c3,
        0x0b6c3026c2f96c2f06c2e76c2de6c2d56c2cc6c2c46c2bb6c2b36c2aa6c2a26c,
        0x2996c2916c2886c2806c2786c2706c2686c2606c2586c2506c2486c2406c2386,
        0xc2306c2296c2216c2196c2126c20a6c2036c1fb6c1f46c1ed6c1e56c1de6c1d7,
        0x6c1d06c1c96c1c26c1bb6c1b46c1ad6c1a76c1a06c1996c1936c18c6c1856c17,
        0xf6c1796c1726c16c6c1666c15f6c1596c1536c14d6c1476c1416c13b6c1356c1,
        0x306c12a6c1246c11f6c1196c1146c10e6c1096c1036c0fe6c0f96c0f36c0ee6c,
        0x0e96c0e46c0df6c0da6c0d56c0d16c0cc6c0c76c0c26c0be6c0b96c0b56c0b06,
        0xc0ac6c0a76c0a36c09f6c09b6c0976c0936c08e6c08b6c0876c0836c07f6c07b,
        0x6c0776c0746c0706c06d6c0696c0666c0626c05f6c05c6c0596c0566c0526c04,
        0xf6c04c6c0496c0476c0446c0416c03e6c03c6c0396c0376c0346c0326c02f6c0,
        0x2d6c02b6c0296c0266c0246c0226c0206c01e6c01d6c01b6c0196c0176c0166c,
        0x0146c0136c0116c0106c00e6c00d6c00c6c00b6c00a6c0096c0086c0076c0066,
        0xc0056c0046c0046c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x777fe777f7777e8777d2777b5777917776577733776fa776bb7767577629775d,
        0x77757e77520774bd77454773e677374772fc77281772017717d770f67706a76f,
        0xdc76f4b76eb676e1f76d8576ce976c4a76baa76b0876a64769bf769187687076,
        0x7c77671e76673765c77651b7646e763c17631476266761b87610a7605c75fae7,
        0x5f0175e5375da675cf975c4c75ba075af475a497599e758f47584a757a1756f8,
        0x75651755a9755037545d753b87531475271751ce7512c7508b74feb74f4c74ea,
        0xd74e1074d7374cd774c3c74ba174b0874a6f749d874941748ab7481674782746,
        0xee7465c745ca74539744a97441a7438c742fe74272741e67415b740d17404873,
        0xfbf73f3873eb173e2b73da573d2173c9d73c1a73b9873b1773a9673a16739977,
        0x39197389b7381e737a273726736ac73632735b873540734c873450733da73364,
        0x732ef7327a732067319373120730ae7303d72fcc72f5c72eec72e7d72e0f72da,
        0x272d3472cc872c5c72bf172b8672b1c72ab272a49729e17297972911728aa728,
        0x44727de7277972714726b07264c725e97258772525724c37246272401723a172,
        0x341722e27228372225721c77216a7210d720b07205471ff971f9d71f4371ee87,
        0x1e8f71e3571ddc71d8471d2c71cd471c7d71c2671bcf71b7971b2371ace71a79,
        0x71a25719d17197d7192a718d77188471832717e07178e7173d716ec7169c7164,
        0xc715fc715ad7155e7150f714c17147371425713d87138b7133e712f2712a6712,
        0x5a7120f711c4711797112f710e47109b710517100870fbf70f7670f2e70ee670,
        0xe9e70e5770e1070dc970d8270d3c70cf670cb070c6b70c2670be170b9c70b587,
        0x0b1470ad070a8d70a4970a06709c3709817093f708fd708bb7087a70838707f7,
        0x707b77077670736706f6706b67067670637705f8705b97057b7053c704fe704c,
        0x0704837044570408703cb7038e7035270315702d97029d7026270226701eb701,
        0xb0701757013a70100700c67008c70052700186ffdf6ffa66ff6d6ff346fefb6f,
        0xec36fe8a6fe526fe1b6fde36fdac6fd746fd3d6fd066fcd06fc996fc636fc2d6,
        0xfbf76fbc16fb8b6fb566fb216faec6fab76fa826fa4d6fa196f9e56f9b16f97d,
        0x6f9496f9166f8e36f8af6f87c6f84a6f8176f7e46f7b26f7806f74e6f71c6f6e,
        0xa6f6b96f6876f6566f6256f5f46f5c36f5936f5626f5326f5026f4d26f4a26f4,
        0x726f4436f4146f3e46f3b56f3866f3586f3296f2fa6f2cc6f29e6f2706f2426f,
        0x2146f1e66f1b96f18b6f15e6f1316f1046f0d76f0ab6f07e6f0526f0256eff96,
        0xefcd6efa16ef766ef4a6ef1f6eef36eec86ee9d6ee726ee476ee1c6edf26edc7,
        0x6ed9d6ed736ed496ed1f6ecf56eccb6eca26ec786ec4f6ec266ebfd6ebd46eba,
        0xb6eb826eb5a6eb316eb096eae06eab86ea906ea686ea416ea196e9f16e9ca6e9,
        0xa36e97b6e9546e92d6e9066e8e06e8b96e8926e86c6e8466e81f6e7f96e7d36e,
        0x7ad6e7886e7626e73c6e7176e6f16e6cc6e6a76e6826e65d6e6386e6136e5ef6,
        0xe5ca6e5a66e5826e55d6e5396e5156e4f16e4ce6e4aa6e4866e4636e43f6e41c,
        0x6e3f96e3d66e3b36e3906e36d6e34a6e3286e3056e2e36e2c06e29e6e27c6e25,
        0xa6e2386e2166e1f46e1d26e1b16e18f6e16e6e14d6e12b6e10a6e0e96e0c86e0,
        0xa76e0876e0666e0456e0256e0046dfe46dfc46dfa46df846df646df446df246d,
        0xf046dee56dec56dea66de866de676de486de296de0a6ddeb6ddcc6ddad6dd8f6,
        0xdd706dd516dd336dd156dcf66dcd86dcba6dc9c6dc7e6dc606dc436dc256dc07,
        0x6dbea6dbcc6dbaf6db926db746db576db3a6db1d6db006dae36dac76daaa6da8,
        0xd6da716da556da386da1c6da006d9e46d9c86d9ac6d9906d9746d9586d93c6d9,
        0x216d9056d8ea6d8cf6d8b36d8986d87d6d8626d8476d82c6d8116d7f66d7dc6d,
        0x7c16d7a66d78c6d7716d7576d73d6d7236d7096d6ee6d6d46d6bb6d6a16d6876,
        0xd66d6d6546d63a6d6216d6076d5ee6d5d56d5bb6d5a26d5896d5706d5576d53e,
        0x6d5256d50d6d4f46d4db6d4c36d4aa6d4926d47a6d4626d4496d4316d4196d40,
        0x16d3e96d3d16d3ba6d3a26d38a6d3736d35b6d3446d32c6d3156d2fe6d2e66d2,
        0xcf6d2b86d2a16d28a6d2736d25d6d2466d22f6d2186d2026d1eb6d1d56d1bf6d,
        0x1a86d1926d17c6d1666d1506d13a6d1246d10e6d0f86d0e26d0cd6d0b76d0a26,
        0xd08c6d0776d0616d04c6d0376d0216d00c6cff76cfe26cfcd6cfb86cfa46cf8f,
        0x6cf7a6cf666cf516cf3c6cf286cf146ceff6ceeb6ced76cec36ceae6ce9a6ce8,
        0x66ce726ce5f6ce4b6ce376ce236ce106cdfc6cde96cdd56cdc26cdae6cd9b6cd,
        0x886cd756cd626cd4f6cd3c6cd296cd166cd036ccf06ccdd6cccb6ccb86cca66c,
        0xc936cc816cc6e6cc5c6cc4a6cc386cc266cc136cc016cbef6cbde6cbcc6cbba6,
        0xcba86cb966cb856cb736cb626cb506cb3f6cb2d6cb1c6cb0b6cafa6cae96cad7,
        0x6cac66cab56caa56ca946ca836ca726ca616ca516ca406ca306ca1f6ca0f6c9f,
        0xe6c9ee6c9de6c9ce6c9bd6c9ad6c99d6c98d6c97d6c96d6c95e6c94e6c93e6c9,
        0x2e6c91f6c90f6c9006c8f06c8e16c8d26c8c26c8b36c8a46c8956c8866c8776c,
        0x8686c8596c84a6c83b6c82c6c81d6c80f6c8006c7f26c7e36c7d56c7c66c7b86,
        0xc7aa6c79b6c78d6c77f6c7716c7636c7556c7476c7396c72b6c71e6c7106c702,
        0x6c6f56c6e76c6d96c6cc6c6bf6c6b16c6a46c6976c6896c67c6c66f6c6626c65,
        0x56c6486c63b6c62e6c6226c6156c6086c5fc6c5ef6c5e36c5d66c5ca6c5bd6c5,
        0xb16c5a56c5986c58c6c5806c5746c5686c55c6c5506c5446c5386c52d6c5216c,
        0x5156c50a6c4fe6c4f36c4e76c4dc6c4d06c4c56c4ba6c4af6c4a46c4986c48d6,
        0xc4826c4776c46d6c4626c4576c44c6c4416c4376c42c6c4226c4176c40d6c402,
        0x6c3f86c3ee6c3e46c3d96c3cf6c3c56c3bb6c3b16c3a76c39d6c3936c38a6c38,
        0x06c3766c36d6c3636c35a6c3506c3476c33d6c3346c32b6c3216c3186c30f6c3,
        0x066c2fd6c2f46c2eb6c2e26c2da6c2d16c2c86c2bf6c2b76c2ae6c2a66c29d6c,
        0x2956c28d6c2846c27c6c2746c26c6c2646c25c6c2546c24c6c2446c23c6c2346,
        0xc22c6c2256c21d6c2166c20e6c2076c1ff6c1f86c1f06c1e96c1e26c1db6c1d4,
        0x6c1cd6c1c66c1bf6c1b86c1b16c1aa6c1a36c19d6c1966c18f6c1896c1826c17,
        0xc6c1756c16f6c1696c1636c15c6c1566c1506c14a6c1446c13e6c1386c1336c1,
        0x2d6c1276c1216c11c6c1166c1116c10b6c1066c1016c0fb6c0f66c0f16c0ec6c,
        0x0e76c0e26c0dd6c0d86c0d36c0ce6c0c96c0c56c0c06c0bb6c0b76c0b26c0ae6,
        0xc0aa6c0a56c0a16c09d6c0996c0956c0906c08c6c0896c0856c0816c07d6c079,
        0x6c0766c0726c06e6c06b6c0686c0646c0616c05d6c05a6c0576c0546c0516c04,
        0xe6c04b6c0486c0456c0426c0406c03d6c03a6c0386c0356c0336c0306c02e6c0,
        0x2c6c02a6c0276c0256c0236c0216c01f6c01d6c01c6c01a6c0186c0176c0156c,
        0x0136c0126c0106c00f6c00e6c00d6c00b6c00a6c0096c0086c0076c0066c0056,
        0xc0056c0046c0036c0036c0026c0026c0016c0016c0016c0006c0006c0006c000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 144 190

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
        checkHeight grid (reachTick 144 190) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 144 190 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 144 190 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 144 190 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 144 190 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 144 190 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 144 190 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 190 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 190 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 144 190 :=
    (Slice.join 147903
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 144 190 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 190 146944 147903 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 190 147904 147967 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 144 190 :=
    (Slice.join 147903
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP144P190
