import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P249

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000863f1863c58637c863188629986203861548609185fbb85ed485ddd85cd,
        0xa85bcc85ab3859928586c8574085611854df853ab85276851428500e84eda84d,
        0xa884c7984b4b84a20848f7847d1846af84591844758435d84248841378402a83,
        0xf1f83e1983d1683c1683b1a83a228392d8383b8374c836618357983494833b18,
        0x32d3831f78311e8304782f7482ea382dd582d0a82c4182b7b82ab8829f682937,
        0x8287b827c182708826538259f824ed8243e82390822e58223b82194820ee8204,
        0xa81fa881f0781e6881dcb81d3081c9681bfe81b6881ad381a3f819ad8191d818,
        0x8d8180081773816e88165f815d68154f814c981445813c18133f812be8123e81,
        0x1bf81142810c58104a80fd080f5680ede80e6780df080d7b80d0780c9480c218,
        0x0bb080b3f80acf80a61809f38098680919808ae80843807da8077180709806a1,
        0x8063b805d5805708050b804a780445803e28038180320802c08026080201801a,
        0x380145800e98008c800317ffd57ff7b7ff217fec87fe6f7fe177fdbf7fd687fd,
        0x127fcbc7fc677fc127fbbe7fb6a7fb177fac47fa727fa207f9cf7f97e7f92d7f,
        0x8de7f88e7f8407f7f17f7a37f7567f7097f6bc7f6707f6247f5d97f58e7f5437,
        0xf4f97f4b07f4677f41e7f3d57f38d7f3467f2fe7f2b87f2717f22b7f1e57f1a0,
        0x7f15b7f1167f0d27f08e7f04a7f0077efc47ef827ef3f7eefe7eebc7ee7b7ee3,
        0xa7edf97edb97ed797ed3a7ecfa7ecbb7ec7d7ec3e7ec007ebc27eb857eb487eb,
        0x0b7eace7ea927ea567ea1a7e9de7e9a37e9687e92e7e8f37e8b97e87f7e8467e,
        0x80c7e7d37e79a7e7627e72a7e6f17e6ba7e6827e64b7e6147e5dd7e5a67e5707,
        0xe53a7e5047e4ce7e4997e4647e42f7e3fa7e3c57e3917e35d7e3297e2f57e2c2,
        0x7e28f7e25c7e2297e1f67e1c47e1927e1607e12e7e0fc7e0cb7e09a7e0697e03,
        0x87e0087dfd77dfa77df777df477df187dee87deb97de8a7de5b7de2c7ddfe7dd,
        0xcf7dda17dd737dd467dd187dcea7dcbd7dc907dc637dc367dc0a7dbdd7dbb17d,
        0xb857db597db2d7db027dad67daab7da807da557da2a7d9ff7d9d57d9ab7d9807,
        0xd9567d92c7d9037d8d97d8b07d8867d85d7d8347d80c7d7e37d7ba7d7927d76a,
        0x7d7417d71a7d6f27d6ca7d6a27d67b7d6547d62d7d6067d5df7d5b87d5917d56,
        0xb7d5447d51e7d4f87d4d27d4ac7d4877d4617d43c7d4167d3f17d3cc7d3a77d3,
        0x827d35e7d3397d3157d2f07d2cc7d2a87d2847d2607d23c7d2197d1f57d1d27d,
        0x1af7d18b7d1687d1467d1237d1007d0dd7d0bb7d0997d0767d0547d0327d0107,
        0xcfee7cfcd7cfab7cf8a7cf687cf477cf267cf057cee47cec37cea27ce827ce61,
        0x7ce417ce207ce007cde07cdc07cda07cd807cd607cd417cd217cd027cce27ccc,
        0x37cca47cc857cc667cc477cc287cc0a7cbeb7cbcc7cbae7cb907cb727cb537cb,
        0x357cb177cafa7cadc7cabe7caa17ca837ca667ca487ca2b7ca0e7c9f17c9d47c,
        0x9b77c99a7c97e7c9617c9447c9287c90c7c8ef7c8d37c8b77c89b7c87f7c8637,
        0xc8477c82c7c8107c7f57c7d97c7be7c7a27c7877c76c7c7517c7367c71b7c700,
        0x7c6e67c6cb7c6b07c6967c67b7c6617c6477c62d7c6137c5f87c5df7c5c57c5a,
        0xb7c5917c5777c55e7c5447c52b7c5117c4f87c4df7c4c67c4ad7c4947c47b7c4,
        0x627c4497c4307c4187c3ff7c3e67c3ce7c3b67c39d7c3857c36d7c3557c33d7c,
        0x3257c30d7c2f57c2dd7c2c67c2ae7c2977c27f7c2687c2507c2397c2227c20b7,
        0xc1f37c1dc7c1c57c1af7c1987c1817c16a7c1547c13d7c1277c1107c0fa7c0e3,
        0x7c0cd7c0b77c0a17c08b7c0757c05f7c0497c0337c01d7c0087bff27bfdc7bfc,
        0x77bfb17bf9c7bf877bf717bf5c7bf477bf327bf1d7bf087bef37bede7bec97be,
        0xb57bea07be8b7be777be627be4e7be397be257be117bdfc7bde87bdd47bdc07b,
        0xdac7bd987bd847bd707bd5d7bd497bd357bd227bd0e7bcfb7bce77bcd47bcc07,
        0xbcad7bc9a7bc877bc747bc617bc4e7bc3b7bc287bc157bc027bbef7bbdd7bbca,
        0x7bbb77bba57bb927bb807bb6e7bb5b7bb497bb377bb257bb137bb017baef7bad,
        0xd7bacb7bab97baa77ba957ba847ba727ba607ba4f7ba3d7ba2c7ba1a7ba097b9,
        0xf87b9e67b9d57b9c47b9b37b9a27b9917b9807b96f7b95e7b94d7b93d7b92c7b,
        0x91b7b90b7b8fa7b8ea7b8d97b8c97b8b87b8a87b8987b8887b8777b8677b8577,
        0xb8477b8377b8277b8177b8077b7f87b7e87b7d87b7c87b7b97b7a97b79a7b78a,
        0x7b77b7b76b7b75c7b74d7b73d7b72e7b71f7b7107b7017b6f27b6e37b6d47b6c,
        0x57b6b67b6a77b6997b68a7b67b7b66d7b65e7b6507b6417b6337b6247b6167b6,
        0x087b5f97b5eb7b5dd7b5cf7b5c17b5b37b5a57b5977b5897b57b7b56d7b55f7b,
        0x5517b5447b5367b5287b51b7b50d7b5007b4f27b4e57b4d87b4ca7b4bd7b4b07,
        0xb4a37b4957b4887b47b7b46e7b4617b4547b4477b43b7b42e7b4217b4147b408,
        0x7b3fb7b3ee7b3e27b3d57b3c97b3bc7b3b07b3a47b3977b38b7b37f7b3727b36,
        0x67b35a7b34e7b3427b3367b32a7b31e7b3127b3077b2fb7b2ef7b2e37b2d87b2,
        0xcc7b2c07b2b57b2a97b29e7b2927b2877b27c7b2707b2657b25a7b24f7b2447b,
        0x2397b22d7b2227b2177b20c7b2027b1f77b1ec7b1e17b1d67b1cc7b1c17b1b67,
        0xb1ac7b1a17b1977b18c7b1827b1777b16d7b1637b1587b14e7b1447b13a7b130,
        0x7b1267b11c7b1117b1087b0fe7b0f47b0ea7b0e07b0d67b0cd7b0c37b0b97b0b,
        0x07b0a67b09c7b0937b0897b0807b0777b06d7b0647b05b7b0517b0487b03f7b0,
        0x367b02d7b0247b01b7b0127b0097b0007aff77afee7afe67afdd7afd47afcb7a,
        0xfc37afba7afb27afa97afa17af987af907af887af7f7af777af6f7af667af5e7,
        0xaf567af4e7af467af3e7af367af2e7af267af1e7af167af0f7af077aeff7aef8,
        0x7aef07aee87aee17aed97aed27aeca7aec37aebb7aeb47aead7aea67ae9e7ae9,
        0x77ae907ae897ae827ae7b7ae747ae6d7ae667ae5f7ae587ae517ae4b7ae447ae,
        0x3d7ae367ae307ae297ae237ae1c7ae167ae0f7ae097ae027adfc7adf67adf07a,
        0xde97ade37addd7add77add17adcb7adc57adbf7adb97adb37adad7ada87ada27,
        0xad9c7ad977ad917ad8b7ad867ad807ad7b7ad757ad707ad6a7ad657ad607ad5b,
        0x7ad557ad507ad4b7ad467ad417ad3c7ad377ad327ad2d7ad287ad237ad1e7ad1,
        0xa7ad157ad107ad0c7ad077ad027acfe7acf97acf57acf17acec7ace87ace47ac,
        0xdf7acdb7acd77acd37accf7accb7acc77acc37acbf7acbb7acb77acb37acaf7a,
        0xcac7aca87aca47aca07ac9d7ac997ac967ac927ac8f7ac8c7ac887ac857ac827,
        0xac7e7ac7b7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac607ac5d7ac5b,
        0x7ac587ac557ac537ac507ac4d7ac4b7ac487ac467ac447ac417ac3f7ac3d7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x863f9863db863a18634a862d88624e861ab860f28602585f4685e5785d5a85c5,
        0x185b3e85a21858fd857d4856a785577854438530f851db850a684f7284e3f84d,
        0x0f84be084ab48498a848638473f8461f84501843e8842d1841be840af83fa383,
        0xe9b83d9683c9583b9783a9d839a6838b3837c2836d5835ec8350583422833418,
        0x326483189830b282fdd82f0b82e3c82d6f82ca582bde82b1982a5682996828d8,
        0x8281d82764826ad825f88254682495823e78233a82290821e7821408209b81ff,
        0x881f5781eb781e1a81d7d81ce381c4a81bb381b1d81a89819f681964818d5818,
        0x46817b98172d816a38161a815928150c814878140381380812fe8127e811ff81,
        0x18081103810878100c80f9380f1a80ea280e2b80db680d4180ccd80c5a80be88,
        0x0b7780b0780a9880a29809bc8094f808e3808798080e807a58073c806d58066e,
        0x80607805a28053d804d98047680413803b180350802f08029080231801d28017,
        0x480117800ba8005e800037ffa87ff4e7fef47fe9b7fe437fdeb7fd947fd3d7fc,
        0xe77fc917fc3c7fbe87fb947fb407faed7fa9b7fa497f9f77f9a67f9567f9057f,
        0x8b67f8677f8187f7ca7f77c7f72f7f6e27f6967f64a7f5fe7f5b37f5697f51e7,
        0xf4d57f48b7f4427f3f97f3b17f3697f3227f2db7f2947f24e7f2087f1c27f17d,
        0x7f1387f0f47f0b07f06c7f0297efe67efa37ef607ef1e7eedd7ee9b7ee5a7ee1,
        0xa7edd97ed997ed597ed1a7ecdb7ec9c7ec5d7ec1f7ebe17eba47eb667eb297ea,
        0xec7eab07ea747ea387e9fc7e9c17e9867e94b7e9107e8d67e89c7e8627e8297e,
        0x7f07e7b77e77e7e7467e70d7e6d67e69e7e6667e62f7e5f87e5c17e58b7e5557,
        0xe51f7e4e97e4b37e47e7e4497e4147e3df7e3ab7e3777e3437e30f7e2dc7e2a8,
        0x7e2757e2427e2107e1dd7e1ab7e1797e1477e1157e0e47e0b27e0817e0517e02,
        0x07dfef7dfbf7df8f7df5f7df2f7df007ded17dea17de727de447de157dde77dd,
        0xb87dd8a7dd5c7dd2f7dd017dcd47dca77dc7a7dc4d7dc207dbf47dbc77db9b7d,
        0xb6f7db437db177daec7dac17da957da6a7da3f7da157d9ea7d9c07d9957d96b7,
        0xd9417d9187d8ee7d8c47d89b7d8727d8497d8207d7f77d7cf7d7a67d77e7d756,
        0x7d72d7d7067d6de7d6b67d68f7d6677d6407d6197d5f27d5cb7d5a57d57e7d55,
        0x87d5317d50b7d4e57d4bf7d4997d4747d44e7d4297d4047d3df7d3ba7d3957d3,
        0x707d34b7d3277d3027d2de7d2ba7d2967d2727d24e7d22b7d2077d1e47d1c07d,
        0x19d7d17a7d1577d1347d1117d0ef7d0cc7d0aa7d0877d0657d0437d0217cfff7,
        0xcfde7cfbc7cf9a7cf797cf587cf367cf157cef47ced37ceb37ce927ce717ce51,
        0x7ce307ce107cdf07cdd07cdb07cd907cd707cd507cd317cd117ccf27ccd37ccb,
        0x37cc947cc757cc567cc387cc197cbfa7cbdc7cbbd7cb9f7cb817cb627cb447cb,
        0x267cb097caeb7cacd7caaf7ca927ca747ca577ca3a7ca1d7c9ff7c9e27c9c67c,
        0x9a97c98c7c96f7c9537c9367c91a7c8fe7c8e17c8c57c8a97c88d7c8717c8557,
        0xc83a7c81e7c8027c7e77c7cb7c7b07c7957c77a7c75f7c7447c7297c70e7c6f3,
        0x7c6d87c6be7c6a37c6897c66e7c6547c63a7c6207c6057c5eb7c5d27c5b87c59,
        0xe7c5847c56b7c5517c5387c51e7c5057c4eb7c4d27c4b97c4a07c4877c46e7c4,
        0x557c43d7c4247c40b7c3f37c3da7c3c27c3aa7c3917c3797c3617c3497c3317c,
        0x3197c3017c2e97c2d27c2ba7c2a27c28b7c2737c25c7c2457c22d7c2167c1ff7,
        0xc1e87c1d17c1ba7c1a37c18c7c1767c15f7c1487c1327c11b7c1057c0ef7c0d8,
        0x7c0c27c0ac7c0967c0807c06a7c0547c03e7c0287c0127bffd7bfe77bfd27bfb,
        0xc7bfa77bf917bf7c7bf677bf527bf3c7bf277bf127befd7bee97bed47bebf7be,
        0xaa7be967be817be6c7be587be437be2f7be1b7be077bdf27bdde7bdca7bdb67b,
        0xda27bd8e7bd7a7bd677bd537bd3f7bd2b7bd187bd047bcf17bcdd7bcca7bcb77,
        0xbca47bc907bc7d7bc6a7bc577bc447bc317bc1e7bc0c7bbf97bbe67bbd37bbc1,
        0x7bbae7bb9c7bb897bb777bb657bb527bb407bb2e7bb1c7bb0a7baf87bae67bad,
        0x47bac27bab07ba9e7ba8c7ba7b7ba697ba587ba467ba357ba237ba127ba007b9,
        0xef7b9de7b9cd7b9bc7b9ab7b9997b9887b9787b9677b9567b9457b9347b9247b,
        0x9137b9027b8f27b8e17b8d17b8c17b8b07b8a07b8907b87f7b86f7b85f7b84f7,
        0xb83f7b82f7b81f7b80f7b7ff7b7f07b7e07b7d07b7c17b7b17b7a17b7927b782,
        0x7b7737b7647b7547b7457b7367b7277b7187b7087b6f97b6ea7b6db7b6cd7b6b,
        0xe7b6af7b6a07b6917b6837b6747b6657b6577b6487b63a7b62b7b61d7b60f7b6,
        0x007b5f27b5e47b5d67b5c87b5ba7b5ac7b59e7b5907b5827b5747b5667b5587b,
        0x54b7b53d7b52f7b5227b5147b5077b4f97b4ec7b4de7b4d17b4c47b4b67b4a97,
        0xb49c7b48f7b4827b4757b4687b45b7b44e7b4417b4347b4277b41b7b40e7b401,
        0x7b3f57b3e87b3db7b3cf7b3c27b3b67b3aa7b39d7b3917b3857b3797b36c7b36,
        0x07b3547b3487b33c7b3307b3247b3187b30c7b3017b2f57b2e97b2dd7b2d27b2,
        0xc67b2bb7b2af7b2a47b2987b28d7b2817b2767b26b7b2607b2547b2497b23e7b,
        0x2337b2287b21d7b2127b2077b1fc7b1f17b1e67b1dc7b1d17b1c67b1bc7b1b17,
        0xb1a67b19c7b1917b1877b17d7b1727b1687b15e7b1537b1497b13f7b1357b12b,
        0x7b1217b1177b10d7b1037b0f97b0ef7b0e57b0db7b0d17b0c87b0be7b0b47b0a,
        0xb7b0a17b0987b08e7b0857b07b7b0727b0697b05f7b0567b04d7b0447b03b7b0,
        0x317b0287b01f7b0167b00d7b0047affc7aff37afea7afe17afd87afd07afc77a,
        0xfbf7afb67afad7afa57af9c7af947af8c7af837af7b7af737af6b7af627af5a7,
        0xaf527af4a7af427af3a7af327af2a7af227af1a7af137af0b7af037aefb7aef4,
        0x7aeec7aee47aedd7aed57aece7aec77aebf7aeb87aeb07aea97aea27ae9b7ae9,
        0x47ae8c7ae857ae7e7ae777ae707ae697ae627ae5c7ae557ae4e7ae477ae407ae,
        0x3a7ae337ae2d7ae267ae1f7ae197ae127ae0c7ae067adff7adf97adf37aded7a,
        0xde67ade07adda7add47adce7adc87adc27adbc7adb67adb07adab7ada57ad9f7,
        0xad997ad947ad8e7ad887ad837ad7d7ad787ad737ad6d7ad687ad627ad5d7ad58,
        0x7ad537ad4e7ad487ad437ad3e7ad397ad347ad2f7ad2b7ad267ad217ad1c7ad1,
        0x77ad137ad0e7ad097ad057ad007acfc7acf77acf37acee7acea7ace67ace17ac,
        0xdd7acd97acd57acd17accd7acc97acc57acc17acbd7acb97acb57acb17acad7a,
        0xcaa7aca67aca27ac9f7ac9b7ac987ac947ac917ac8d7ac8a7ac867ac837ac807,
        0xac7d7ac7a7ac767ac737ac707ac6d7ac6a7ac677ac647ac627ac5f7ac5c7ac59,
        0x7ac567ac547ac517ac4f7ac4c7ac4a7ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1f7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac117ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 249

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
        checkHeight grid (reachTick 203 249) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 249 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 249 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P249
