import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P236

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082ffe82ff982ff082fe382fd382fc082fa982f8f82f7282f5182f2c82f0,
        0x582edb82ead82e7d82e4982e1382dda82d9e82d6082d1f82cdc82c9682c4e82c,
        0x0482bb882b6982b1982ac682a7282a1d829c58296c82912828b682859827fb82,
        0x79b8273b826d98267682613825ae82549824e38247c82415823ad82345822dc8,
        0x2273822098219f82135820ca8205f81ff481f8981f1e81eb381e4881ddc81d71,
        0x81d0681c9a81c2f81bc481b5981aee81a8481a19819af81945818dc818728180,
        0x9817a081737816cf81667815ff8159881531814ca81463813fe8139881333812,
        0xce8126981205811a28113e810dc810798101780fb680f5480ef480e9380e3380,
        0xdd480d7580d1680cb880c5a80bfd80ba080b4480ae880a8c80a31809d68097c8,
        0x0922808c98086f80817807bf8076780710806b9806628060c805b7805618050d,
        0x804b88046480411803be8036b80318802c78027580224801d38018380133800e,
        0x380094800457fff77ffa97ff5b7ff0e7fec17fe747fe287fddc7fd907fd457fc,
        0xfb7fcb07fc667fc1c7fbd37fb8a7fb417faf97fab17fa6a7fa227f9db7f9957f,
        0x94e7f9087f8c37f87d7f8387f7f47f7af7f76b7f7277f6e47f6a17f65e7f61b7,
        0xf5d97f5977f5567f5147f4d37f4937f4527f4127f3d27f3927f3537f3147f2d5,
        0x7f2977f2597f21b7f1dd7f1a07f1627f1267f0e97f0ad7f0707f0357eff97efb,
        0xe7ef837ef487ef0d7eed37ee997ee5f7ee257edec7edb37ed7a7ed417ed097ec,
        0xd17ec997ec617ec2a7ebf27ebbb7eb857eb4e7eb187eae27eaac7ea767ea407e,
        0xa0b7e9d67e9a17e96d7e9387e9047e8d07e89c7e8687e8357e8027e7cf7e79c7,
        0xe7697e7377e7057e6d37e6a17e66f7e63e7e60d7e5dc7e5ab7e57a7e5497e519,
        0x7e4e97e4b97e4897e45a7e42a7e3fb7e3cc7e39d7e36e7e3407e3117e2e37e2b,
        0x57e2877e2597e22c7e1fe7e1d17e1a47e1777e14a7e11e7e0f17e0c57e0997e0,
        0x6d7e0417e0167dfea7dfbf7df947df697df3e7df137dee97debe7de947de6a7d,
        0xe407de167dded7ddc37dd9a7dd707dd477dd1e7dcf67dccd7dca47dc7c7dc547,
        0xdc2c7dc047dbdc7dbb47db8c7db657db3e7db167daef7dac87daa27da7b7da54,
        0x7da2e7da087d9e27d9bc7d9967d9707d94a7d9257d8ff7d8da7d8b57d8907d86,
        0xb7d8467d8217d7fd7d7d87d7b47d7907d76c7d7487d7247d7007d6dc7d6b97d6,
        0x957d6727d64f7d62c7d6097d5e67d5c37d5a17d57e7d55c7d5397d5177d4f57d,
        0x4d37d4b17d48f7d46e7d44c7d42b7d4097d3e87d3c77d3a67d3857d3647d3437,
        0xd3237d3027d2e27d2c17d2a17d2817d2617d2417d2217d2017d1e27d1c27d1a3,
        0x7d1837d1647d1457d1267d1077d0e87d0c97d0aa7d08c7d06d7d04f7d0307d01,
        0x27cff47cfd67cfb87cf9a7cf7c7cf5e7cf417cf237cf067cee87cecb7ceae7ce,
        0x917ce747ce577ce3a7ce1d7ce007cde47cdc77cdab7cd8e7cd727cd567cd3a7c,
        0xd1e7cd027cce67ccca7ccae7cc937cc777cc5c7cc407cc257cc0a7cbee7cbd37,
        0xcbb87cb9d7cb827cb687cb4d7cb327cb187cafd7cae37cac97caae7ca947ca7a,
        0x7ca607ca467ca2c7ca127c9f97c9df7c9c67c9ac7c9937c9797c9607c9477c92,
        0xe7c9147c8fb7c8e27c8ca7c8b17c8987c87f7c8677c84e7c8367c81d7c8057c7,
        0xed7c7d57c7bd7c7a57c78d7c7757c75d7c7457c72d7c7167c6fe7c6e77c6cf7c,
        0x6b87c6a07c6897c6727c65b7c6447c62d7c6167c5ff7c5e87c5d17c5bb7c5a47,
        0xc58e7c5777c5617c54a7c5347c51e7c5087c4f17c4db7c4c57c4af7c49a7c484,
        0x7c46e7c4587c4437c42d7c4187c4027c3ed7c3d77c3c27c3ad7c3987c3837c36,
        0xe7c3597c3447c32f7c31a7c3057c2f17c2dc7c2c77c2b37c29e7c28a7c2767c2,
        0x617c24d7c2397c2257c2117c1fd7c1e97c1d57c1c17c1ad7c1997c1867c1727c,
        0x15f7c14b7c1387c1247c1117c0fd7c0ea7c0d77c0c47c0b17c09e7c08b7c0787,
        0xc0657c0527c03f7c02d7c01a7c0077bff57bfe27bfd07bfbd7bfab7bf997bf86,
        0x7bf747bf627bf507bf3e7bf2c7bf1a7bf087bef67bee47bed37bec17beaf7be9,
        0xe7be8c7be7b7be697be587be467be357be247be137be017bdf07bddf7bdce7bd,
        0xbd7bdac7bd9b7bd8b7bd7a7bd697bd587bd487bd377bd277bd167bd067bcf57b,
        0xce57bcd57bcc47bcb47bca47bc947bc847bc747bc647bc547bc447bc347bc247,
        0xbc157bc057bbf57bbe67bbd67bbc77bbb77bba87bb987bb897bb7a7bb6a7bb5b,
        0x7bb4c7bb3d7bb2e7bb1f7bb107bb017baf27bae37bad47bac67bab77baa87ba9,
        0xa7ba8b7ba7c7ba6e7ba607ba517ba437ba347ba267ba187ba0a7b9fc7b9ed7b9,
        0xdf7b9d17b9c37b9b57b9a87b99a7b98c7b97e7b9707b9637b9557b9487b93a7b,
        0x92c7b91f7b9127b9047b8f77b8ea7b8dc7b8cf7b8c27b8b57b8a87b89b7b88e7,
        0xb8817b8747b8677b85a7b84d7b8407b8347b8277b81a7b80e7b8017b7f57b7e8,
        0x7b7dc7b7cf7b7c37b7b77b7aa7b79e7b7927b7867b77a7b76e7b7627b7567b74,
        0xa7b73e7b7327b7267b71a7b70e7b7037b6f77b6eb7b6e07b6d47b6c97b6bd7b6,
        0xb27b6a67b69b7b6907b6847b6797b66e7b6637b6587b64d7b6427b6377b62c7b,
        0x6217b6167b60b7b6007b5f57b5eb7b5e07b5d57b5cb7b5c07b5b67b5ab7b5a17,
        0xb5967b58c7b5817b5777b56d7b5637b5587b54e7b5447b53a7b5307b5267b51c,
        0x7b5127b5087b4fe7b4f57b4eb7b4e17b4d77b4ce7b4c47b4ba7b4b17b4a77b49,
        0xe7b4947b48b7b4827b4787b46f7b4667b45d7b4537b44a7b4417b4387b42f7b4,
        0x267b41d7b4147b40b7b4037b3fa7b3f17b3e87b3e07b3d77b3ce7b3c67b3bd7b,
        0x3b57b3ac7b3a47b39c7b3937b38b7b3837b37a7b3727b36a7b3627b35a7b3527,
        0xb34a7b3427b33a7b3327b32a7b3227b31a7b3137b30b7b3037b2fc7b2f47b2ed,
        0x7b2e57b2de7b2d67b2cf7b2c77b2c07b2b97b2b17b2aa7b2a37b29c7b2957b28,
        0xe7b2877b2807b2797b2727b26b7b2647b25d7b2567b24f7b2497b2427b23b7b2,
        0x357b22e7b2287b2217b21b7b2147b20e7b2087b2017b1fb7b1f57b1ef7b1e97b,
        0x1e27b1dc7b1d67b1d07b1ca7b1c47b1bf7b1b97b1b37b1ad7b1a77b1a27b19c7,
        0xb1967b1917b18b7b1867b1807b17b7b1757b1707b16b7b1657b1607b15b7b156,
        0x7b1517b14b7b1467b1417b13c7b1377b1327b12e7b1297b1247b11f7b11a7b11,
        0x67b1117b10c7b1087b1037b0ff7b0fa7b0f67b0f27b0ed7b0e97b0e57b0e07b0,
        0xdc7b0d87b0d47b0d07b0cc7b0c87b0c47b0c07b0bc7b0b87b0b47b0b17b0ad7b,
        0x0a97b0a57b0a27b09e7b09b7b0977b0947b0907b08d7b08a7b0867b0837b0807,
        0xb07d7b0797b0767b0737b0707b06d7b06a7b0677b0647b0627b05f7b05c7b059,
        0x7b0577b0547b0517b04f7b04c7b04a7b0477b0457b0437b0407b03e7b03c7b03,
        0xa7b0377b0357b0337b0317b02f7b02d7b02b7b0297b0287b0267b0247b0227b0,
        0x217b01f7b01d7b01c7b01a7b0197b0177b0167b0157b0137b0127b0117b0107b,
        0x00f7b00e7b00c7b00b7b00a7b00a7b0097b0087b0077b0067b0067b0057b0047,
        0xb0047b0037b0037b0027b0027b0017b0017b0017b0017b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82fff82ffc82ff482fea82fdb82fca82fb582f9c82f8082f6182f3f82f1982ef,
        0x082ec482e9582e6382e2e82df782dbc82d7f82d3f82cfd82cb982c7282c2982b,
        0xde82b9082b4182aef82a9c82a47829f1829998293f828e4828888282a827cb82,
        0x76b8270a826a782644825e08257c82516824b082449823e18237982310822a78,
        0x223e821d48216a820ff820958202a81fbf81f5481ee881e7d81e1281da681d3b,
        0x81cd081c6581bfa81b8f81b2481ab981a4e819e48197a81910818a78183d817d,
        0x48176b817038169b81633815cb81564814fd8149681430813cb8136581300812,
        0x9b81237811d3811708110d810aa8104880fe680f8580f2480ec380e6380e0380,
        0xda480d4580ce780c8980c2b80bce80b7280b1580aba80a5e80a03809a98094f8,
        0x08f58089c80843807eb807938073b806e48068d80637805e18058c80537804e2,
        0x8048e8043a803e78039480342802ef8029e8024c801fb801ab8015b8010b800b,
        0xb8006c8001e7ffcf7ff827ff347fee77fe9a7fe4e7fe027fdb67fd6b7fd207fc,
        0xd57fc8b7fc417fbf87fbae7fb667fb1d7fad57fa8d7fa467f9ff7f9b87f9717f,
        0x92b7f8e57f8a07f85b7f8167f7d17f78d7f7497f7067f6c27f67f7f63d7f5fa7,
        0xf5b87f5767f5357f4f47f4b37f4727f4327f3f27f3b27f3737f3337f2f57f2b6,
        0x7f2787f23a7f1fc7f1be7f1817f1447f1077f0cb7f08e7f0527f0177efdb7efa,
        0x07ef657ef2a7eef07eeb67ee7c7ee427ee097edcf7ed967ed5e7ed257eced7ec,
        0xb57ec7d7ec457ec0e7ebd77eba07eb697eb337eafd7eac77ea917ea5b7ea267e,
        0x9f17e9bc7e9877e9527e91e7e8ea7e8b67e8827e84f7e81b7e7e87e7b57e7837,
        0xe7507e71e7e6ec7e6ba7e6887e6577e6257e5f47e5c37e5927e5627e5317e501,
        0x7e4d17e4a17e4717e4427e4127e3e37e3b47e3857e3577e3287e2fa7e2cc7e29,
        0xe7e2707e2427e2157e1e87e1bb7e18e7e1617e1347e1087e0db7e0af7e0837e0,
        0x577e02c7e0007dfd57dfa97df7e7df537df297defe7ded47dea97de7f7de557d,
        0xe2b7de017ddd87ddae7dd857dd5c7dd337dd0a7dce17dcb97dc907dc687dc407,
        0xdc177dbf07dbc87dba07db797db517db2a7db037dadc7dab57da8e7da687da41,
        0x7da1b7d9f57d9cf7d9a97d9837d95d7d9377d9127d8ed7d8c77d8a27d87d7d85,
        0x87d8347d80f7d7ea7d7c67d7a27d77e7d75a7d7367d7127d6ee7d6cb7d6a77d6,
        0x847d6617d63d7d61a7d5f77d5d57d5b27d58f7d56d7d54b7d5287d5067d4e47d,
        0x4c27d4a07d47f7d45d7d43b7d41a7d3f97d3d87d3b67d3957d3757d3547d3337,
        0xd3127d2f27d2d27d2b17d2917d2717d2517d2317d2117d1f27d1d27d1b27d193,
        0x7d1747d1547d1357d1167d0f77d0d87d0ba7d09b7d07c7d05e7d03f7d0217d00,
        0x37cfe57cfc77cfa97cf8b7cf6d7cf4f7cf327cf147cef77ceda7cebc7ce9f7ce,
        0x827ce657ce487ce2b7ce0f7cdf27cdd57cdb97cd9c7cd807cd647cd487cd2c7c,
        0xd107ccf47ccd87ccbc7cca07cc857cc697cc4e7cc327cc177cbfc7cbe17cbc67,
        0xcbab7cb907cb757cb5a7cb407cb257cb0b7caf07cad67cabc7caa17ca877ca6d,
        0x7ca537ca397ca1f7ca067c9ec7c9d27c9b97c99f7c9867c96d7c9537c93a7c92,
        0x17c9087c8ef7c8d67c8bd7c8a47c88c7c8737c85b7c8427c82a7c8117c7f97c7,
        0xe17c7c97c7b17c7997c7817c7697c7517c7397c7217c70a7c6f27c6db7c6c37c,
        0x6ac7c6957c67e7c6667c64f7c6387c6217c60a7c5f47c5dd7c5c67c5af7c5997,
        0xc5827c56c7c5557c53f7c5297c5137c4fd7c4e67c4d07c4ba7c4a57c48f7c479,
        0x7c4637c44e7c4387c4227c40d7c3f77c3e27c3cd7c3b87c3a27c38d7c3787c36,
        0x37c34e7c3397c3247c3107c2fb7c2e67c2d27c2bd7c2a97c2947c2807c26b7c2,
        0x577c2437c22f7c21b7c2077c1f37c1df7c1cb7c1b77c1a37c1907c17c7c1687c,
        0x1557c1417c12e7c11a7c1077c0f47c0e17c0cd7c0ba7c0a77c0947c0817c06e7,
        0xc05b7c0497c0367c0237c0117bffe7bfeb7bfd97bfc77bfb47bfa27bf8f7bf7d,
        0x7bf6b7bf597bf477bf357bf237bf117beff7beed7bedb7beca7beb87bea67be9,
        0x57be837be727be607be4f7be3e7be2c7be1b7be0a7bdf97bde87bdd77bdc67bd,
        0xb57bda47bd937bd827bd717bd617bd507bd3f7bd2f7bd1e7bd0e7bcfd7bced7b,
        0xcdd7bccd7bcbc7bcac7bc9c7bc8c7bc7c7bc6c7bc5c7bc4c7bc3c7bc2c7bc1c7,
        0xbc0d7bbfd7bbed7bbde7bbce7bbbf7bbaf7bba07bb917bb817bb727bb637bb54,
        0x7bb447bb357bb267bb177bb087baf97baeb7badc7bacd7babe7bab07baa17ba9,
        0x27ba847ba757ba677ba587ba4a7ba3c7ba2d7ba1f7ba117ba037b9f57b9e67b9,
        0xd87b9ca7b9bc7b9af7b9a17b9937b9857b9777b96a7b95c7b94e7b9417b9337b,
        0x9267b9187b90b7b8fd7b8f07b8e37b8d67b8c87b8bb7b8ae7b8a17b8947b8877,
        0xb87a7b86d7b8607b8547b8477b83a7b82d7b8217b8147b8077b7fb7b7ee7b7e2,
        0x7b7d67b7c97b7bd7b7b17b7a47b7987b78c7b7807b7747b7687b75c7b7507b74,
        0x47b7387b72c7b7207b7147b7097b6fd7b6f17b6e67b6da7b6ce7b6c37b6b87b6,
        0xac7b6a17b6957b68a7b67f7b6747b6687b65d7b6527b6477b63c7b6317b6267b,
        0x61b7b6107b6067b5fb7b5f07b5e57b5db7b5d07b5c57b5bb7b5b07b5a67b59b7,
        0xb5917b5877b57c7b5727b5687b55d7b5537b5497b53f7b5357b52b7b5217b517,
        0x7b50d7b5037b4f97b4f07b4e67b4dc7b4d27b4c97b4bf7b4b67b4ac7b4a37b49,
        0x97b4907b4867b47d7b4747b46a7b4617b4587b44f7b4467b43d7b4347b42b7b4,
        0x227b4197b4107b4077b3fe7b3f57b3ed7b3e47b3db7b3d37b3ca7b3c27b3b97b,
        0x3b17b3a87b3a07b3977b38f7b3877b37f7b3767b36e7b3667b35e7b3567b34e7,
        0xb3467b33e7b3367b32e7b3267b31e7b3177b30f7b3077b3007b2f87b2f07b2e9,
        0x7b2e17b2da7b2d27b2cb7b2c47b2bc7b2b57b2ae7b2a77b29f7b2987b2917b28,
        0xa7b2837b27c7b2757b26e7b2677b2607b25a7b2537b24c7b2457b23f7b2387b2,
        0x327b22b7b2257b21e7b2187b2117b20b7b2057b1fe7b1f87b1f27b1ec7b1e67b,
        0x1df7b1d97b1d37b1cd7b1c77b1c17b1bc7b1b67b1b07b1aa7b1a47b19f7b1997,
        0xb1947b18e7b1887b1837b17d7b1787b1737b16d7b1687b1637b15d7b1587b153,
        0x7b14e7b1497b1447b13f7b13a7b1357b1307b12b7b1267b1227b11d7b1187b11,
        0x37b10f7b10a7b1067b1017b0fd7b0f87b0f47b0ef7b0eb7b0e77b0e27b0de7b0,
        0xda7b0d67b0d27b0ce7b0ca7b0c67b0c27b0be7b0ba7b0b67b0b27b0af7b0ab7b,
        0x0a77b0a47b0a07b09c7b0997b0957b0927b08f7b08b7b0887b0857b0817b07e7,
        0xb07b7b0787b0757b0727b06f7b06c7b0697b0667b0637b0607b05d7b05b7b058,
        0x7b0557b0537b0507b04e7b04b7b0497b0467b0447b0417b03f7b03d7b03b7b03,
        0x87b0367b0347b0327b0307b02e7b02c7b02a7b0287b0277b0257b0237b0217b0,
        0x207b01e7b01d7b01b7b01a7b0187b0177b0157b0147b0137b0127b0107b00f7b,
        0x00e7b00d7b00c7b00b7b00a7b0097b0087b0077b0077b0067b0057b0057b0047,
        0xb0037b0037b0027b0027b0027b0017b0017b0017b0007b0007b0007b0007b000
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 204 236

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
        checkHeight grid (reachTick 204 236) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 204 236 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 204 236 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP204P236
