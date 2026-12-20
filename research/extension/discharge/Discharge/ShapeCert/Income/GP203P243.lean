import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P243

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084bfa84be984bcb84ba384b6f84b3184ae884a9584a38849d284962848e,
        0xb8486c847e584757846c28462884589844e48443b8438d842dd8422984172840,
        0xb883ffd83f3f83e8083dbf83cfe83c3b83b7983ab6839f38392f8386c837a983,
        0x6e78362583564834a4833e48332683268831ab830f08303682f7c82ec582e0e8,
        0x2d5982ca582bf282b4182a91829e3829368288a827e08273782690825ea82545,
        0x824a2824008235f822c08222382186820eb8205281fb981f2281e8c81df881d6,
        0x581cd381c4281bb381b2481a9781a0c81981818f78186f817e881762816dd816,
        0x59815d681554814d481454813d581358812db81260811e58116b810f38107b81,
        0x00480f8e80f1980ea580e3280dbf80d4e80cdd80c6e80bff80b9080b2380ab68,
        0x0a4b809e0809768090c808a38083b807d48076e80708806a38063e805db80578,
        0x80515804b480453803f28039380333802d5802778021a801bd8016180106800a,
        0xb800517fff77ff9e7ff457feed7fe967fe3f7fde87fd927fd3d7fce87fc947fc,
        0x407fbed7fb9a7fb477faf67faa47fa537fa037f9b37f9637f9147f8c67f8787f,
        0x82a7f7dd7f7907f7437f6f77f6ac7f6617f6167f5cb7f5827f5387f4ef7f4a67,
        0xf45e7f4167f3ce7f3877f3407f2fa7f2b47f26e7f2287f1e37f19f7f15a7f117,
        0x7f0d37f0907f04d7f00a7efc87ef867ef447ef037eec27ee817ee417ee017edc,
        0x17ed827ed437ed047ecc57ec877ec497ec0c7ebce7eb917eb557eb187eadc7ea,
        0xa07ea647ea297e9ee7e9b37e9787e93e7e9047e8ca7e8917e8577e81e7e7e67e,
        0x7ad7e7757e73d7e7057e6ce7e6967e65f7e6297e5f27e5bc7e5867e5507e51a7,
        0xe4e57e4af7e47a7e4467e4117e3dd7e3a97e3757e3417e30e7e2db7e2a87e275,
        0x7e2427e2107e1de7e1ac7e17a7e1487e1177e0e67e0b57e0847e0537e0237dff,
        0x37dfc37df937df637df347df047ded57dea67de777de497de1a7ddec7ddbe7dd,
        0x907dd637dd357dd087dcdb7dcae7dc817dc547dc287dbfb7dbcf7dba37db777d,
        0xb4c7db207daf57daca7da9f7da747da497da1e7d9f47d9ca7d9a07d9767d94c7,
        0xd9227d8f97d8cf7d8a67d87d7d8547d82b7d8037d7da7d7b27d78a7d7617d73a,
        0x7d7127d6ea7d6c37d69b7d6747d64d7d6267d5ff7d5d87d5b27d58b7d5657d53,
        0xf7d5197d4f37d4cd7d4a77d4827d45c7d4377d4127d3ed7d3c87d3a37d37e7d3,
        0x5a7d3357d3117d2ed7d2c97d2a57d2817d25d7d23a7d2167d1f37d1d07d1ad7d,
        0x18a7d1677d1447d1217d0ff7d0dc7d0ba7d0977d0757d0537d0317d0107cfee7,
        0xcfcc7cfab7cf897cf687cf477cf267cf057cee47cec37cea37ce827ce627ce41,
        0x7ce217ce017cde17cdc17cda17cd817cd627cd427cd237cd037cce47ccc57cca,
        0x67cc877cc687cc497cc2a7cc0c7cbed7cbcf7cbb17cb927cb747cb567cb387cb,
        0x1a7cafd7cadf7cac17caa47ca867ca697ca4c7ca2f7ca117c9f57c9d87c9bb7c,
        0x99e7c9817c9657c9487c92c7c9107c8f37c8d77c8bb7c89f7c8837c8687c84c7,
        0xc8307c8157c7f97c7de7c7c27c7a77c78c7c7717c7567c73b7c7207c7057c6eb,
        0x7c6d07c6b67c69b7c6817c6667c64c7c6327c6187c5fe7c5e47c5ca7c5b07c59,
        0x77c57d7c5647c54a7c5317c5177c4fe7c4e57c4cc7c4b37c49a7c4817c4687c4,
        0x4f7c4377c41e7c4057c3ed7c3d47c3bc7c3a47c38c7c3737c35b7c3437c32b7c,
        0x3147c2fc7c2e47c2cc7c2b57c29d7c2867c26e7c2577c2407c2297c2127c1fa7,
        0xc1e37c1cd7c1b67c19f7c1887c1717c15b7c1447c12e7c1177c1017c0eb7c0d4,
        0x7c0be7c0a87c0927c07c7c0667c0507c03b7c0257c00f7bff97bfe47bfce7bfb,
        0x97bfa47bf8e7bf797bf647bf4f7bf3a7bf257bf107befb7bee67bed17bebc7be,
        0xa87be937be7f7be6a7be567be417be2d7be197be047bdf07bddc7bdc87bdb47b,
        0xda07bd8c7bd787bd657bd517bd3d7bd2a7bd167bd037bcef7bcdc7bcc97bcb57,
        0xbca27bc8f7bc7c7bc697bc567bc437bc307bc1d7bc0a7bbf87bbe57bbd27bbc0,
        0x7bbad7bb9b7bb887bb767bb647bb517bb3f7bb2d7bb1b7bb097baf77bae57bad,
        0x37bac17baaf7ba9e7ba8c7ba7a7ba697ba577ba467ba347ba237ba117ba007b9,
        0xef7b9de7b9cd7b9bb7b9aa7b9997b9887b9787b9677b9567b9457b9347b9247b,
        0x9137b9037b8f27b8e27b8d17b8c17b8b07b8a07b8907b8807b8707b8607b8507,
        0xb8407b8307b8207b8107b8007b7f07b7e17b7d17b7c17b7b27b7a27b7937b783,
        0x7b7747b7647b7557b7467b7377b7287b7187b7097b6fa7b6eb7b6dc7b6cd7b6b,
        0xf7b6b07b6a17b6927b6847b6757b6667b6587b6497b63b7b62d7b61e7b6107b6,
        0x027b5f37b5e57b5d77b5c97b5bb7b5ad7b59f7b5917b5837b5757b5677b55a7b,
        0x54c7b53e7b5317b5237b5167b5087b4fb7b4ed7b4e07b4d37b4c57b4b87b4ab7,
        0xb49e7b4907b4837b4767b4697b45c7b4507b4437b4367b4297b41c7b4107b403,
        0x7b3f67b3ea7b3dd7b3d17b3c47b3b87b3ac7b39f7b3937b3877b37a7b36e7b36,
        0x27b3567b34a7b33e7b3327b3267b31a7b30e7b3037b2f77b2eb7b2df7b2d47b2,
        0xc87b2bd7b2b17b2a67b29a7b28f7b2837b2787b26d7b2627b2567b24b7b2407b,
        0x2357b22a7b21f7b2147b2097b1fe7b1f37b1e97b1de7b1d37b1c87b1be7b1b37,
        0xb1a97b19e7b1947b1897b17f7b1747b16a7b1607b1557b14b7b1417b1377b12d,
        0x7b1237b1197b10f7b1057b0fb7b0f17b0e77b0dd7b0d47b0ca7b0c07b0b77b0a,
        0xd7b0a37b09a7b0907b0877b07e7b0747b06b7b0627b0587b04f7b0467b03d7b0,
        0x347b02b7b0227b0197b0107b0077affe7aff57afec7afe37afdb7afd27afc97a,
        0xfc17afb87afb07afa77af9f7af967af8e7af867af7d7af757af6d7af657af5c7,
        0xaf547af4c7af447af3c7af347af2c7af247af1d7af157af0d7af057aefe7aef6,
        0x7aeee7aee77aedf7aed87aed07aec97aec17aeba7aeb37aeab7aea47ae9d7ae9,
        0x67ae8f7ae887ae807ae797ae727ae6c7ae657ae5e7ae577ae507ae497ae437ae,
        0x3c7ae357ae2f7ae287ae227ae1b7ae157ae0e7ae087ae017adfb7adf57adef7a,
        0xde87ade27addc7add67add07adca7adc47adbe7adb87adb27adad7ada77ada17,
        0xad9b7ad967ad907ad8a7ad857ad7f7ad7a7ad757ad6f7ad6a7ad647ad5f7ad5a,
        0x7ad557ad507ad4a7ad457ad407ad3b7ad367ad317ad2c7ad287ad237ad1e7ad1,
        0x97ad147ad107ad0b7ad077ad027acfd7acf97acf57acf07acec7ace77ace37ac,
        0xdf7acdb7acd77acd27acce7acca7acc67acc27acbe7acba7acb77acb37acaf7a,
        0xcab7aca77aca47aca07ac9d7ac997ac967ac927ac8f7ac8b7ac887ac857ac817,
        0xac7e7ac7b7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac607ac5d7ac5a,
        0x7ac587ac557ac527ac507ac4d7ac4b7ac487ac467ac437ac417ac3f7ac3c7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84bfd84bf184bda84bb784b8984b5084b0c84abe84a6684a058499a84927848a,
        0xb848288479d8470c84675845d8845368448f843e38433584282841cd84114840,
        0x5a83f9d83edf83e1f83d5e83c9c83bd983b1783a5383990838cd8380a8374783,
        0x685835c4835038344383384832c6832098314d8309282fd882f2082e6982db38,
        0x2cfe82c4b82b9982ae982a3a8298c828df828348278b826e38263c82597824f3,
        0x82450823af8231082271821d4821388209e8200581f6d81ed781e4281dae81d1,
        0xb81c8a81bfa81b6b81ade81a51819c68193c818b38182b817a58171f8169b816,
        0x178159581514814948141481396813198129d81222811a88112f810b78103f80,
        0xfc980f5380edf80e6b80df880d8780d1580ca580c3680bc780b5a80aed80a808,
        0x0a15809aa80941808d88086f80808807a18073b806d5806708060c805a980546,
        0x804e48048380422803c28036380304802a680248801eb8018f80133800d88007,
        0xe800247ffca7ff717ff197fec17fe6a7fe137fdbd7fd687fd127fcbe7fc6a7fc,
        0x167fbc37fb707fb1e7facd7fa7c7fa2b7f9db7f98b7f93c7f8ed7f89e7f8517f,
        0x8037f7b67f7697f71d7f6d17f6867f63b7f5f17f5a67f55d7f5137f4ca7f4827,
        0xf43a7f3f27f3ab7f3637f31d7f2d77f2917f24b7f2067f1c17f17d7f1387f0f5,
        0x7f0b17f06e7f02b7efe97efa77ef657ef247eee27eea27ee617ee217ede17eda,
        0x17ed627ed237ece57eca67ec687ec2a7ebed7ebb07eb737eb367eafa7eabe7ea,
        0x827ea477ea0b7e9d07e9967e95b7e9217e8e77e8ad7e8747e83b7e8027e7c97e,
        0x7917e7597e7217e6e97e6b27e67b7e6447e60d7e5d77e5a17e56b7e5357e4ff7,
        0xe4ca7e4957e4607e42b7e3f77e3c37e38f7e35b7e3287e2f47e2c17e28e7e25b,
        0x7e2297e1f77e1c57e1937e1617e12f7e0fe7e0cd7e09c7e06b7e03b7e00b7dfd,
        0xb7dfab7df7b7df4b7df1c7deed7debe7de8f7de607de327de037ddd57dda77dd,
        0x7a7dd4c7dd1e7dcf17dcc47dc977dc6a7dc3e7dc117dbe57dbb97db8d7db617d,
        0xb367db0a7dadf7dab47da897da5e7da347da097d9df7d9b57d98b7d9617d9377,
        0xd90d7d8e47d8bb7d8917d8687d8407d8177d7ee7d7c67d79e7d7757d74d7d726,
        0x7d6fe7d6d67d6af7d6887d6607d6397d6127d5ec7d5c57d59e7d5787d5527d52,
        0xc7d5067d4e07d4ba7d4957d46f7d44a7d4247d3ff7d3da7d3b67d3917d36c7d3,
        0x487d3237d2ff7d2db7d2b77d2937d26f7d24c7d2287d2057d1e17d1be7d19b7d,
        0x1787d1557d1327d1107d0ed7d0cb7d0a97d0867d0647d0427d0207cfff7cfdd7,
        0xcfbc7cf9a7cf797cf587cf367cf157cef47ced47ceb37ce927ce727ce517ce31,
        0x7ce117cdf17cdd17cdb17cd917cd717cd527cd327cd137ccf47ccd47ccb57cc9,
        0x67cc777cc587cc3a7cc1b7cbfd7cbde7cbc07cba17cb837cb657cb477cb297cb,
        0x0b7caee7cad07cab27ca957ca787ca5a7ca3d7ca207ca037c9e67c9c97c9ac7c,
        0x9907c9737c9577c93a7c91e7c9027c8e57c8c97c8ad7c8917c8767c85a7c83e7,
        0xc8227c8077c7eb7c7d07c7b57c79a7c77f7c7637c7497c72e7c7137c6f87c6dd,
        0x7c6c37c6a87c68e7c6747c6597c63f7c6257c60b7c5f17c5d77c5bd7c5a47c58,
        0xa7c5707c5577c53d7c5247c50b7c4f17c4d87c4bf7c4a67c48d7c4747c45c7c4,
        0x437c42a7c4127c3f97c3e17c3c87c3b07c3987c3807c3677c34f7c3377c3207c,
        0x3087c2f07c2d87c2c17c2a97c2927c27a7c2637c24b7c2347c21d7c2067c1ef7,
        0xc1d87c1c17c1aa7c1937c17d7c1667c1507c1397c1237c10c7c0f67c0e07c0c9,
        0x7c0b37c09d7c0877c0717c05b7c0457c0307c01a7c0047bfef7bfd97bfc47bfa,
        0xe7bf997bf847bf6e7bf597bf447bf2f7bf1a7bf057bef07bedb7bec77beb27be,
        0x9d7be897be747be607be4b7be377be237be0e7bdfa7bde67bdd27bdbe7bdaa7b,
        0xd967bd827bd6f7bd5b7bd477bd347bd207bd0c7bcf97bce67bcd27bcbf7bcac7,
        0xbc997bc857bc727bc5f7bc4c7bc397bc277bc147bc017bbee7bbdc7bbc97bbb6,
        0x7bba47bb927bb7f7bb6d7bb5b7bb487bb367bb247bb127bb007baee7badc7bac,
        0xa7bab87baa67ba957ba837ba717ba607ba4e7ba3d7ba2b7ba1a7ba097b9f87b9,
        0xe67b9d57b9c47b9b37b9a27b9917b9807b96f7b95e7b94e7b93d7b92c7b91b7b,
        0x90b7b8fa7b8ea7b8d97b8c97b8b97b8a87b8987b8887b8787b8687b8587b8487,
        0xb8387b8287b8187b8087b7f87b7e87b7d97b7c97b7b97b7aa7b79a7b78b7b77b,
        0x7b76c7b75d7b74e7b73e7b72f7b7207b7117b7027b6f37b6e47b6d57b6c67b6b,
        0x77b6a87b69a7b68b7b67c7b66e7b65f7b6517b6427b6347b6257b6177b6097b5,
        0xfa7b5ec7b5de7b5d07b5c27b5b47b5a67b5987b58a7b57c7b56e7b5617b5537b,
        0x5457b5387b52a7b51c7b50f7b5017b4f47b4e77b4d97b4cc7b4bf7b4b17b4a47,
        0xb4977b48a7b47d7b4707b4637b4567b4497b43c7b42f7b4237b4167b4097b3fd,
        0x7b3f07b3e37b3d77b3cb7b3be7b3b27b3a57b3997b38d7b3817b3747b3687b35,
        0xc7b3507b3447b3387b32c7b3207b3147b3097b2fd7b2f17b2e57b2da7b2ce7b2,
        0xc27b2b77b2ab7b2a07b2957b2897b27e7b2727b2677b25c7b2517b2467b23b7b,
        0x2307b2257b21a7b20f7b2047b1f97b1ee7b1e37b1d87b1ce7b1c37b1b87b1ae7,
        0xb1a37b1997b18e7b1847b17a7b16f7b1657b15b7b1507b1467b13c7b1327b128,
        0x7b11e7b1147b10a7b1007b0f67b0ec7b0e27b0d97b0cf7b0c57b0bb7b0b27b0a,
        0x87b09f7b0957b08c7b0827b0797b0707b0667b05d7b0547b04b7b0417b0387b0,
        0x2f7b0267b01d7b0147b00b7b0027aff97aff17afe87afdf7afd67afce7afc57a,
        0xfbd7afb47afab7afa37af9b7af927af8a7af817af797af717af697af617af587,
        0xaf507af487af407af387af307af287af217af197af117af097af017aefa7aef2,
        0x7aeeb7aee37aedb7aed47aecc7aec57aebe7aeb67aeaf7aea87aea17ae997ae9,
        0x27ae8b7ae847ae7d7ae767ae6f7ae687ae617ae5a7ae537ae4d7ae467ae3f7ae,
        0x397ae327ae2b7ae257ae1e7ae187ae117ae0b7ae057adfe7adf87adf27adec7a,
        0xde57addf7add97add37adcd7adc77adc17adbb7adb57adaf7adaa7ada47ad9e7,
        0xad997ad937ad8d7ad887ad827ad7d7ad777ad727ad6c7ad677ad627ad5d7ad57,
        0x7ad527ad4d7ad487ad437ad3e7ad397ad347ad2f7ad2a7ad257ad207ad1c7ad1,
        0x77ad127ad0d7ad097ad047ad007acfb7acf77acf27acee7acea7ace57ace17ac,
        0xdd7acd97acd47acd07accc7acc87acc47acc07acbc7acb87acb57acb17acad7a,
        0xca97aca67aca27ac9e7ac9b7ac977ac947ac907ac8d7ac8a7ac867ac837ac807,
        0xac7c7ac797ac767ac737ac707ac6d7ac6a7ac677ac647ac617ac5f7ac5c7ac59,
        0x7ac567ac547ac517ac4e7ac4c7ac497ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1f7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac117ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 243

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
        checkHeight grid (reachTick 203 243) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 243 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 243 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P243
