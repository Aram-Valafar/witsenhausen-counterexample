import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P208

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007bfc87bf247be197bcb27bafb7b9097b6da7b4897b2197af947ad027aa6,
        0xf7a7d97a5467a2b87a03679dbd79b51798f07969b794547921b78fee78dcd78b,
        0xba789b3787b8785c9783e47820b7803c77e7877cbd77b0d77965777c67763077,
        0x4a27731c7719e7702676eb676d4e76bec76a907693a767eb766a17655d7641e7,
        0x62e4761b07608175f5675e3075d0f75bf275ad9759c5758b5757a87569f7559a,
        0x754987539b752a0751a9750b474fc474ed674deb74d0374c1e74b3c74a5c7497,
        0xf748a5747cd746f8746257455574487743bb742f17422974164740a173fdf73f,
        0x2073e6373da773cee73c3673b8073acc73a1973968738ba7380c73760736b673,
        0x60d73566734c07341c73379732d8732387319a730fc7306072fc672f2c72e947,
        0x2dfe72d6872cd472c4072bae72b1d72a8e729ff72971728e572859727cf72746,
        0x726bd72636725b07252a724a672422723a07231e7229e7221e7219f72121720a,
        0x47202771fac71f3171eb771e3e71dc671d4e71cd771c6271bec71b7871b0471a,
        0x9171a1f719ad7193d718cc7185d717ee7178071712716a671639715ce7156371,
        0x4f97148f71426713be71356712ee7128871222711bc71157710f37108f7102c7,
        0x0fc970f6770f0570ea470e4370de370d8470d2470cc670c6870c0a70bad70b50,
        0x70af470a9870a3d709e2709887092e708d57087c70823707cb707737071c706c,
        0x57066f70619705c47056e7051a704c5704717041e703cb7037870326702d4702,
        0x8270231701e07018f7013f700ef700a070051700026ffb46ff666ff186fecb6f,
        0xe7e6fe316fde56fd996fd4d6fd026fcb76fc6d6fc226fbd86fb8e6fb456fafc6,
        0xfab36fa6b6fa236f9db6f9936f94c6f9056f8be6f8786f8326f7ec6f7a66f761,
        0x6f71c6f6d76f6936f64f6f60b6f5c76f5846f5416f4fe6f4bb6f4796f4376f3f,
        0x56f3b46f3726f3316f2f16f2b06f2706f2306f1f06f1b06f1716f1326f0f36f0,
        0xb56f0766f0386effa6efbc6ef7f6ef426ef056eec86ee8c6ee4f6ee136edd76e,
        0xd9b6ed606ed256ecea6ecaf6ec746ec3a6ec006ebc66eb8c6eb526eb196eae06,
        0xeaa76ea6e6ea366e9fd6e9c56e98d6e9556e91e6e8e66e8af6e8786e8416e80a,
        0x6e7d46e79e6e7686e7326e6fc6e6c66e6916e65c6e6276e5f26e5bd6e5896e55,
        0x56e5206e4ec6e4b96e4856e4526e41e6e3eb6e3b86e3856e3536e3206e2ee6e2,
        0xbc6e28a6e2586e2276e1f56e1c46e1936e1626e1316e1006e0cf6e09f6e06f6e,
        0x03f6e00f6dfdf6dfaf6df806df516df216def26dec46de956de666de386de096,
        0xdddb6ddad6dd7f6dd526dd246dcf76dcc96dc9c6dc6f6dc426dc156dbe96dbbc,
        0x6db906db646db386db0c6dae06dab46da896da5d6da326da076d9dc6d9b16d98,
        0x66d95b6d9316d9066d8dc6d8b26d8886d85e6d8346d80b6d7e16d7b86d78e6d7,
        0x656d73c6d7136d6ea6d6c26d6996d6716d6486d6206d5f86d5d06d5a86d5816d,
        0x5596d5316d50a6d4e36d4bc6d4946d46e6d4476d4206d3f96d3d36d3ac6d3866,
        0xd3606d33a6d3146d2ee6d2c86d2a36d27d6d2586d2326d20d6d1e86d1c36d19e,
        0x6d1796d1556d1306d10c6d0e76d0c36d09f6d07b6d0576d0336d00f6cfec6cfc,
        0x86cfa56cf816cf5e6cf3b6cf186cef56ced26ceaf6ce8c6ce6a6ce476ce256ce,
        0x036cde06cdbe6cd9c6cd7a6cd596cd376cd156ccf46ccd26ccb16cc906cc6f6c,
        0xc4d6cc2c6cc0c6cbeb6cbca6cba96cb896cb686cb486cb286cb086cae86cac86,
        0xcaa86ca886ca686ca486ca296ca096c9ea6c9cb6c9ab6c98c6c96d6c94e6c92f,
        0x6c9116c8f26c8d36c8b56c8966c8786c85a6c83b6c81d6c7ff6c7e16c7c36c7a,
        0x66c7886c76a6c74d6c72f6c7126c6f56c6d76c6ba6c69d6c6806c6636c6466c6,
        0x2a6c60d6c5f06c5d46c5b76c59b6c57f6c5636c5466c52a6c50e6c4f36c4d76c,
        0x4bb6c49f6c4846c4686c44d6c4316c4166c3fb6c3e06c3c56c3aa6c38f6c3746,
        0xc3596c33e6c3246c3096c2ef6c2d46c2ba6c2a06c2866c26c6c2516c2386c21e,
        0x6c2046c1ea6c1d06c1b76c19d6c1846c16a6c1516c1386c11f6c1056c0ec6c0d,
        0x36c0bb6c0a26c0896c0706c0586c03f6c0276c00e6bff66bfdd6bfc56bfad6bf,
        0x956bf7d6bf656bf4d6bf356bf1e6bf066beee6bed76bebf6bea86be906be796b,
        0xe626be4b6be346be1d6be066bdef6bdd86bdc16bdab6bd946bd7d6bd676bd506,
        0xbd3a6bd246bd0e6bcf76bce16bccb6bcb56bc9f6bc896bc746bc5e6bc486bc33,
        0x6bc1d6bc086bbf26bbdd6bbc86bbb26bb9d6bb886bb736bb5e6bb496bb346bb1,
        0xf6bb0b6baf66bae16bacd6bab86baa46ba906ba7b6ba676ba536ba3f6ba2b6ba,
        0x176ba036b9ef6b9db6b9c76b9b36b9a06b98c6b9796b9656b9526b93f6b92b6b,
        0x9186b9056b8f26b8df6b8cc6b8b96b8a66b8936b8806b86e6b85b6b8486b8366,
        0xb8236b8116b7ff6b7ec6b7da6b7c86b7b66b7a46b7926b7806b76e6b75c6b74a,
        0x6b7396b7276b7156b7046b6f26b6e16b6d06b6be6b6ad6b69c6b68b6b67a6b66,
        0x96b6586b6476b6366b6256b6146b6046b5f36b5e26b5d26b5c16b5b16b5a16b5,
        0x906b5806b5706b5606b5506b5406b5306b5206b5106b5006b4f06b4e16b4d16b,
        0x4c16b4b26b4a26b4936b4846b4746b4656b4566b4476b4386b4296b41a6b40b6,
        0xb3fc6b3ed6b3de6b3cf6b3c16b3b26b3a46b3956b3876b3786b36a6b35c6b34e,
        0x6b33f6b3316b3236b3156b3076b2f96b2ec6b2de6b2d06b2c26b2b56b2a76b29,
        0xa6b28c6b27f6b2716b2646b2576b24a6b23c6b22f6b2226b2156b2086b1fc6b1,
        0xef6b1e26b1d56b1c96b1bc6b1af6b1a36b1966b18a6b17e6b1716b1656b1596b,
        0x14d6b1416b1356b1296b11d6b1116b1056b0f96b0ee6b0e26b0d66b0cb6b0bf6,
        0xb0b46b0a96b09d6b0926b0876b07c6b0706b0656b05a6b04f6b0446b03a6b02f,
        0x6b0246b0196b00f6b0046aff96afef6afe56afda6afd06afc66afbb6afb16afa,
        0x76af9d6af936af896af7f6af756af6b6af626af586af4e6af456af3b6af326af,
        0x286af1f6af166af0c6af036aefa6aef16aee86aedf6aed66aecd6aec46aebb6a,
        0xeb26aeaa6aea16ae986ae906ae876ae7f6ae776ae6e6ae666ae5e6ae566ae4e6,
        0xae466ae3e6ae366ae2e6ae266ae1e6ae166ae0f6ae076adff6adf86adf06ade9,
        0x6ade26adda6add36adcc6adc56adbe6adb76adb06ada96ada26ad9b6ad946ad8,
        0xe6ad876ad806ad7a6ad736ad6d6ad666ad606ad5a6ad546ad4d6ad476ad416ad,
        0x3b6ad356ad2f6ad2a6ad246ad1e6ad186ad136ad0d6ad086ad026acfd6acf76a,
        0xcf26aced6ace86ace36acdd6acd86acd36accf6acca6acc56acc06acbc6acb76,
        0xacb26acae6aca96aca56aca16ac9c6ac986ac946ac906ac8c6ac886ac846ac80,
        0x6ac7c6ac786ac746ac716ac6d6ac6a6ac666ac636ac5f6ac5c6ac596ac566ac5,
        0x26ac4f6ac4c6ac496ac466ac436ac416ac3e6ac3b6ac396ac366ac346ac316ac,
        0x2f6ac2c6ac2a6ac286ac266ac246ac226ac206ac1e6ac1c6ac1a6ac186ac176a,
        0xc156ac136ac126ac106ac0f6ac0e6ac0c6ac0b6ac0a6ac096ac086ac076ac066,
        0xac056ac046ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7bfe47bf767be9d7bd647bbd47b9fe7b7ed7b5ac7b34b7b0d07ae447abb27a91,
        0xd7a6897a3f97a17179ef379c8179a1b797c079572793337910078ed978cbf78a,
        0xb3788b2786bd784d3782f47812077f5777d9877be377a3777893776f97756777,
        0x3dd7725b770e076f6c76e0076c9b76b3c769e37689176744765fd764bc763807,
        0x62497611775fea75ec275d9f75c7f75b6575a4e7593c7582d757237561c75518,
        0x754197531c752237512e7503b74f4c74e6074d7674c9074bac74acb749ed7491,
        0x274839747627468e745bc744ed74420743557428d741c6741027403f73f7f73e,
        0xc173e0473d4a73c9173bda73b2573a72739c07391173862737b67370b7366173,
        0x5b9735137346e733ca7332873288731e97314b730ae7301372f7972ee072e497,
        0x2db272d1d72c8a72bf772b6672ad572a46729b87292b7289f728147278a72701,
        0x7267a725f37256d724e872464723e17235f722de7225d721de72160720e27206,
        0x571fe971f6e71ef471e7a71e0271d8a71d1371c9c71c2771bb271b3e71acb71a,
        0x58719e671975719047189471825717b771749716dc7166f71604715987152e71,
        0x4c47145a713f27138a71322712bb71255711ef7118a71125710c17105d70ffa7,
        0x0f9870f3670ed470e7370e1370db370d5470cf570c9770c3970bdb70b7e70b22,
        0x70ac670a6b70a10709b57095b70901708a87084f707f77079f70748706f17069,
        0xa70644705ee7059970544704ef7049b70447703f4703a17034f702fc702ab702,
        0x5970208701b77016770117700c8700787002a6ffdb6ff8d6ff3f6fef26fea46f,
        0xe586fe0b6fdbf6fd736fd286fcdd6fc926fc476fbfd6fbb36fb6a6fb206fad86,
        0xfa8f6fa476f9ff6f9b76f96f6f9286f8e16f89b6f8556f80f6f7c96f7846f73e,
        0x6f6fa6f6b56f6716f62d6f5e96f5a56f5626f51f6f4dd6f49a6f4586f4166f3d,
        0x46f3936f3526f3116f2d06f2906f2506f2106f1d06f1916f1526f1136f0d46f0,
        0x956f0576f0196efdb6ef9e6ef606ef236eee66eeaa6ee6d6ee316edf56edb96e,
        0xd7e6ed426ed076eccc6ec926ec576ec1d6ebe36eba96eb6f6eb366eafc6eac36,
        0xea8a6ea526ea196e9e16e9a96e9716e9396e9026e8cb6e8936e85c6e8266e7ef,
        0x6e7b96e7836e74d6e7176e6e16e6ac6e6766e6416e60c6e5d86e5a36e56f6e53,
        0xa6e5066e4d36e49f6e46b6e4386e4056e3d26e39f6e36c6e33a6e3076e2d56e2,
        0xa36e2716e23f6e20e6e1dc6e1ab6e17a6e1496e1186e0e86e0b76e0876e0576e,
        0x0276dff76dfc76df986df686df396df0a6dedb6deac6de7d6de4f6de216ddf26,
        0xddc46dd966dd686dd3b6dd0d6dce06dcb36dc866dc596dc2c6dbff6dbd26dba6,
        0x6db7a6db4e6db226daf66daca6da9e6da736da476da1c6d9f16d9c66d99b6d97,
        0x16d9466d91c6d8f16d8c76d89d6d8736d8496d81f6d7f66d7cc6d7a36d77a6d7,
        0x516d7286d6ff6d6d66d6ad6d6856d65d6d6346d60c6d5e46d5bc6d5946d56d6d,
        0x5456d51e6d4f66d4cf6d4a86d4816d45a6d4336d40d6d3e66d3c06d3996d3736,
        0xd34d6d3276d3016d2db6d2b66d2906d26a6d2456d2206d1fb6d1d66d1b16d18c,
        0x6d1676d1436d11e6d0fa6d0d56d0b16d08d6d0696d0456d0216cffd6cfda6cfb,
        0x66cf936cf706cf4c6cf296cf066cee36cec06ce9e6ce7b6ce596ce366ce146cd,
        0xf26cdcf6cdad6cd8b6cd6a6cd486cd266cd056cce36ccc26cca06cc7f6cc5e6c,
        0xc3d6cc1c6cbfb6cbda6cbba6cb996cb796cb586cb386cb186caf86cad86cab86,
        0xca986ca786ca586ca396ca196c9fa6c9da6c9bb6c99c6c97d6c95e6c93f6c920,
        0x6c9016c8e36c8c46c8a66c8876c8696c84b6c82c6c80e6c7f06c7d26c7b56c79,
        0x76c7796c75c6c73e6c7216c7036c6e66c6c96c6ac6c68f6c6726c6556c6386c6,
        0x1b6c5ff6c5e26c5c66c5a96c58d6c5716c5556c5386c51c6c5006c4e56c4c96c,
        0x4ad6c4926c4766c45a6c43f6c4246c4086c3ed6c3d26c3b76c39c6c3816c3676,
        0xc34c6c3316c3176c2fc6c2e26c2c76c2ad6c2936c2796c25f6c2446c22b6c211,
        0x6c1f76c1dd6c1c46c1aa6c1906c1776c15e6c1446c12b6c1126c0f96c0e06c0c,
        0x76c0ae6c0956c07d6c0646c04b6c0336c01a6c0026bfea6bfd16bfb96bfa16bf,
        0x896bf716bf596bf416bf296bf126befa6bee26becb6beb46be9c6be856be6e6b,
        0xe566be3f6be286be116bdfa6bde36bdcd6bdb66bd9f6bd896bd726bd5c6bd456,
        0xbd2f6bd196bd026bcec6bcd66bcc06bcaa6bc946bc7f6bc696bc536bc3d6bc28,
        0x6bc126bbfd6bbe76bbd26bbbd6bba86bb936bb7d6bb686bb546bb3f6bb2a6bb1,
        0x56bb006baec6bad76bac36baae6ba9a6ba856ba716ba5d6ba496ba356ba216ba,
        0x0d6b9f96b9e56b9d16b9bd6b9aa6b9966b9826b96f6b95c6b9486b9356b9226b,
        0x90e6b8fb6b8e86b8d56b8c26b8af6b89c6b88a6b8776b8646b8526b83f6b82d6,
        0xb81a6b8086b7f66b7e36b7d16b7bf6b7ad6b79b6b7896b7776b7656b7536b741,
        0x6b7306b71e6b70d6b6fb6b6ea6b6d86b6c76b6b66b6a46b6936b6826b6716b66,
        0x06b64f6b63e6b62d6b61d6b60c6b5fb6b5eb6b5da6b5ca6b5b96b5a96b5986b5,
        0x886b5786b5686b5586b5486b5386b5286b5186b5086b4f86b4e86b4d96b4c96b,
        0x4ba6b4aa6b49b6b48b6b47c6b46d6b45d6b44e6b43f6b4306b4216b4126b4036,
        0xb3f46b3e66b3d76b3c86b3ba6b3ab6b39c6b38e6b3806b3716b3636b3556b346,
        0x6b3386b32a6b31c6b30e6b3006b2f26b2e56b2d76b2c96b2bb6b2ae6b2a06b29,
        0x36b2856b2786b26b6b25d6b2506b2436b2366b2296b21c6b20f6b2026b1f56b1,
        0xe86b1dc6b1cf6b1c26b1b66b1a96b19d6b1906b1846b1786b16b6b15f6b1536b,
        0x1476b13b6b12f6b1236b1176b10b6b0ff6b0f46b0e86b0dc6b0d16b0c56b0ba6,
        0xb0ae6b0a36b0986b08c6b0816b0766b06b6b0606b0556b04a6b03f6b0346b029,
        0x6b01f6b0146b0096afff6aff46afea6afdf6afd56afcb6afc06afb66afac6afa,
        0x26af986af8e6af846af7a6af706af676af5d6af536af496af406af366af2d6af,
        0x246af1a6af116af086aefe6aef56aeec6aee36aeda6aed16aec86aec06aeb76a,
        0xeae6aea56ae9d6ae946ae8c6ae836ae7b6ae726ae6a6ae626ae5a6ae526ae4a6,
        0xae426ae3a6ae326ae2a6ae226ae1a6ae126ae0b6ae036adfc6adf46aded6ade5,
        0x6adde6add76add06adc86adc16adba6adb36adac6ada56ad9e6ad986ad916ad8,
        0xa6ad846ad7d6ad766ad706ad6a6ad636ad5d6ad576ad506ad4a6ad446ad3e6ad,
        0x386ad326ad2c6ad276ad216ad1b6ad156ad106ad0a6ad056acff6acfa6acf56a,
        0xcef6acea6ace56ace06acdb6acd66acd16accc6acc76acc36acbe6acb96acb56,
        0xacb06acac6aca76aca36ac9e6ac9a6ac966ac926ac8e6ac8a6ac866ac826ac7e,
        0x6ac7a6ac766ac736ac6f6ac6b6ac686ac646ac616ac5e6ac5a6ac576ac546ac5,
        0x16ac4e6ac4b6ac486ac456ac426ac3f6ac3d6ac3a6ac376ac356ac326ac306ac,
        0x2e6ac2b6ac296ac276ac256ac236ac216ac1f6ac1d6ac1b6ac196ac176ac166a,
        0xc146ac136ac116ac106ac0e6ac0d6ac0c6ac0b6ac0a6ac086ac076ac076ac066,
        0xac056ac046ac036ac036ac026ac026ac016ac016ac016ac006ac006ac006ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 139 208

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
        checkHeight grid (reachTick 139 208) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 139 208 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 139 208 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 139 208 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 139 208 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 139 208 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 139 208 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 208 141824 142783 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 208 142784 142847 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 139 208 :=
    (Slice.join 142783
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 139 208 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 139 208 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP139P208
