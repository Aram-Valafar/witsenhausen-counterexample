import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P245

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000853fb853eb853d0853ab8537c8534385300852b48525f852018519b8512,
        0xe850b88503c84fb984f3084ea184e0d84d7484cd684c3584b9084ae884a3d849,
        0x8f848df8482d84779846c38460d845558449d843e48432b84271841b8840ff84,
        0x04583f8d83ed483e1c83d6583caf83bf983b4483a90839dd8392b8387a837ca8,
        0x371b8366e835c2835178346d833c48331d83277831d28312e8308c82feb82f4b,
        0x82ead82e1082d7482cd982c4082ba882b1182a7b829e782954828c282831827a,
        0x28271382686825fa8256f824e68245d823d68234f822ca82246821c382141820,
        0xc08204081fc181f4381ec681e4a81dcf81d5581cdc81c6481bed81b7781b0181,
        0xa8d81a19819a781935818c481854817e481776817088169b8162f815c4815598,
        0x14ef814868141e813b681350812ea812848121f811bb81158810f58109481032,
        0x80fd280f7280f1280eb380e5580df880d9b80d3f80ce380c8880c2d80bd380b7,
        0xa80b2180ac980a7180a1a809c48096d80918808c38086e8081a807c780774807,
        0x21806cf8067e8062d805dc8058c8053c804ed8049e8045080402803b58036880,
        0x31b802cf8028480238801ee801a3801598010f800c68007d800357ffed7ffa57,
        0xff5e7ff177fed17fe8b7fe457fdff7fdba7fd767fd317fced7fcaa7fc667fc23,
        0x7fbe17fb9e7fb5c7fb1b7fad97fa987fa587fa177f9d77f9987f9587f9197f8d,
        0xa7f89c7f85e7f8207f7e27f7a57f7687f72b7f6ef7f6b27f6777f63b7f6007f5,
        0xc47f58a7f54f7f5157f4db7f4a17f4687f42e7f3f67f3bd7f3847f34c7f3147f,
        0x2dc7f2a57f26e7f2377f2007f1ca7f1937f15d7f1277f0f27f0bd7f0877f0527,
        0xf01e7efe97efb57ef817ef4d7ef1a7eee67eeb37ee807ee4e7ee1b7ede97edb7,
        0x7ed857ed537ed227ecf07ecbf7ec8e7ec5e7ec2d7ebfd7ebcd7eb9d7eb6d7eb3,
        0xd7eb0e7eadf7eab07ea817ea527ea247e9f67e9c77e9997e96c7e93e7e9117e8,
        0xe47e8b67e88a7e85d7e8307e8047e7d87e7ac7e7807e7547e7287e6fd7e6d27e,
        0x6a77e67c7e6517e6267e5fc7e5d27e5a87e57e7e5547e52a7e5007e4d77e4ae7,
        0xe4857e45c7e4337e40a7e3e27e3b97e3917e3697e3417e3197e2f27e2ca7e2a3,
        0x7e27c7e2547e22d7e2077e1e07e1b97e1937e16d7e1467e1207e0fa7e0d57e0a,
        0xf7e0897e0647e03f7e01a7dff47dfd07dfab7df867df627df3d7df197def57de,
        0xd17dead7de897de657de427de1e7ddfb7ddd87ddb47dd917dd6f7dd4c7dd297d,
        0xd077dce47dcc27dca07dc7d7dc5b7dc3a7dc187dbf67dbd47dbb37db927db707,
        0xdb4f7db2e7db0d7daed7dacc7daab7da8b7da6a7da4a7da2a7da0a7d9ea7d9ca,
        0x7d9aa7d98a7d96b7d94b7d92c7d90c7d8ed7d8ce7d8af7d8907d8717d8527d83,
        0x47d8157d7f77d7d87d7ba7d79c7d77e7d7607d7427d7247d7067d6e97d6cb7d6,
        0xae7d6907d6737d6567d6397d61c7d5ff7d5e27d5c57d5a87d58c7d56f7d5537d,
        0x5367d51a7d4fe7d4e27d4c67d4aa7d48e7d4727d4577d43b7d4207d4047d3e97,
        0xd3ce7d3b27d3977d37c7d3617d3467d32c7d3117d2f67d2dc7d2c17d2a77d28d,
        0x7d2727d2587d23e7d2247d20a7d1f07d1d67d1bd7d1a37d1897d1707d1567d13,
        0xd7d1247d10b7d0f17d0d87d0bf7d0a67d08e7d0757d05c7d0437d02b7d0127cf,
        0xfa7cfe27cfc97cfb17cf997cf817cf697cf517cf397cf217cf097cef27ceda7c,
        0xec37ceab7ce947ce7c7ce657ce4e7ce377ce207ce097cdf27cddb7cdc47cdad7,
        0xcd977cd807cd697cd537cd3d7cd267cd107ccfa7cce37cccd7ccb77cca17cc8b,
        0x7cc757cc607cc4a7cc347cc1f7cc097cbf37cbde7cbc97cbb37cb9e7cb897cb7,
        0x47cb5f7cb4a7cb357cb207cb0b7caf67cae17cacd7cab87caa37ca8f7ca7a7ca,
        0x667ca527ca3d7ca297ca157ca017c9ed7c9d97c9c57c9b17c99d7c98a7c9767c,
        0x9627c94f7c93b7c9287c9147c9017c8ed7c8da7c8c77c8b47c8a17c88e7c87b7,
        0xc8687c8557c8427c82f7c81c7c80a7c7f77c7e47c7d27c7bf7c7ad7c79b7c788,
        0x7c7767c7647c7527c7407c72d7c71b7c7097c6f87c6e67c6d47c6c27c6b07c69,
        0xf7c68d7c67c7c66a7c6597c6477c6367c6257c6137c6027c5f17c5e07c5cf7c5,
        0xbe7c5ad7c59c7c58b7c57a7c5697c5597c5487c5377c5277c5167c5067c4f57c,
        0x4e57c4d57c4c47c4b47c4a47c4947c4847c4747c4647c4547c4447c4347c4247,
        0xc4147c4057c3f57c3e57c3d67c3c67c3b77c3a77c3987c3887c3797c36a7c35b,
        0x7c34b7c33c7c32d7c31e7c30f7c3007c2f17c2e27c2d47c2c57c2b67c2a77c29,
        0x97c28a7c27c7c26d7c25f7c2507c2427c2337c2257c2177c2097c1fa7c1ec7c1,
        0xde7c1d07c1c27c1b47c1a67c1987c18b7c17d7c16f7c1617c1547c1467c1397c,
        0x12b7c11e7c1107c1037c0f57c0e87c0db7c0ce7c0c07c0b37c0a67c0997c08c7,
        0xc07f7c0727c0657c0587c04c7c03f7c0327c0257c0197c00c7c0007bff37bfe7,
        0x7bfda7bfce7bfc17bfb57bfa97bf9d7bf907bf847bf787bf6c7bf607bf547bf4,
        0x87bf3c7bf307bf247bf197bf0d7bf017bef57beea7bede7bed37bec77bebc7be,
        0xb07bea57be997be8e7be837be787be6c7be617be567be4b7be407be357be2a7b,
        0xe1f7be147be097bdff7bdf47bde97bdde7bdd47bdc97bdbe7bdb47bda97bd9f7,
        0xbd957bd8a7bd807bd767bd6b7bd617bd577bd4d7bd437bd387bd2e7bd247bd1a,
        0x7bd117bd077bcfd7bcf37bce97bcdf7bcd67bccc7bcc37bcb97bcaf7bca67bc9,
        0xc7bc937bc8a7bc807bc777bc6e7bc647bc5b7bc527bc497bc407bc377bc2e7bc,
        0x257bc1c7bc137bc0a7bc017bbf87bbf07bbe77bbde7bbd67bbcd7bbc57bbbc7b,
        0xbb47bbab7bba37bb9a7bb927bb8a7bb817bb797bb717bb697bb617bb597bb517,
        0xbb497bb417bb397bb317bb297bb217bb197bb127bb0a7bb027bafb7baf37baeb,
        0x7bae47badc7bad57bace7bac67babf7bab87bab07baa97baa27ba9b7ba947ba8,
        0xd7ba867ba7f7ba787ba717ba6a7ba637ba5c7ba557ba4f7ba487ba417ba3b7ba,
        0x347ba2d7ba277ba207ba1a7ba147ba0d7ba077ba017b9fa7b9f47b9ee7b9e87b,
        0x9e27b9dc7b9d67b9d07b9ca7b9c47b9be7b9b87b9b27b9ac7b9a77b9a17b99b7,
        0xb9967b9907b98b7b9857b9807b97a7b9757b96f7b96a7b9657b95f7b95a7b955,
        0x7b9507b94b7b9467b9417b93c7b9377b9327b92d7b9287b9237b91f7b91a7b91,
        0x57b9117b90c7b9077b9037b8fe7b8fa7b8f67b8f17b8ed7b8e87b8e47b8e07b8,
        0xdc7b8d87b8d47b8cf7b8cb7b8c77b8c37b8c07b8bc7b8b87b8b47b8b07b8ac7b,
        0x8a97b8a57b8a27b89e7b89a7b8977b8937b8907b88d7b8897b8867b8837b8807,
        0xb87c7b8797b8767b8737b8707b86d7b86a7b8677b8647b8617b85f7b85c7b859,
        0x7b8567b8547b8517b84f7b84c7b84a7b8477b8457b8427b8407b83e7b83c7b83,
        0x97b8377b8357b8337b8317b82f7b82d7b82b7b8297b8277b8267b8247b8227b8,
        0x217b81f7b81d7b81c7b81a7b8197b8177b8167b8157b8137b8127b8117b8107b,
        0x80f7b80d7b80c7b80b7b80a7b80a7b8097b8087b8077b8067b8067b8057b8047,
        0xb8047b8037b8037b8027b8027b8017b8017b8017b8017b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x853fd853f3853dd853be853938535f85322852da8528a85230851ce85164850f,
        0x38507a84ffa84f7484ee884e5684dc084d2584c8584be284b3c84a92849e5849,
        0x3684885847d28471d84667845b0844f88444084387842ce842148415b840a183,
        0xfe883f3083e7783dc083d0983c5383b9e83ae983a3683983838d283821837728,
        0x36c4836178356c834c18341883370832c9832248317f830dd8303b82f9b82efc,
        0x82e5e82dc182d2682c8c82bf382b5c82ac682a318299d8290b82879827e98275,
        0xa826cc82640825b58252a824a182419823928230d82288822048218282100820,
        0x808200081f8281f0481e8881e0d81d9281d1981ca081c2881bb281b3c81ac781,
        0xa53819e08196d818fc8188b8181c817ad8173f816d181665815f98158e815248,
        0x14bb81452813ea813838131c812b781252811ed8118a81127810c48106381002,
        0x80fa180f4280ee380e8480e2680dc980d6d80d1180cb580c5a80c0080ba780b4,
        0xe80af580a9d80a46809ef8099880943808ed8089880844807f08079d8074a806,
        0xf8806a68065580604805b48056480515804c68047780429803dc8038e8034280,
        0x2f5802a98025e80213801c88017e80134800eb800a280059800117ffc97ff827,
        0xff3b7fef47fead7fe687fe227fddd7fd987fd537fd0f7fccb7fc887fc457fc02,
        0x7fbbf7fb7d7fb3b7fafa7fab97fa787fa387f9f77f9b77f9787f9397f8fa7f8b,
        0xb7f87d7f83f7f8017f7c37f7867f7497f70d7f6d07f6947f6597f61d7f5e27f5,
        0xa77f56c7f5327f4f87f4be7f4847f44b7f4127f3d97f3a17f3687f3307f2f87f,
        0x2c17f2897f2527f21b7f1e57f1ae7f1787f1427f10d7f0d77f0a27f06d7f0387,
        0xf0047efcf7ef9b7ef677ef347ef007eecd7ee9a7ee677ee347ee027edd07ed9e,
        0x7ed6c7ed3a7ed097ecd87eca77ec767ec457ec157ebe57ebb57eb857eb557eb2,
        0x67eaf67eac77ea987ea6a7ea3b7ea0d7e9de7e9b07e9837e9557e9277e8fa7e8,
        0xcd7e8a07e8737e8477e81a7e7ee7e7c27e7967e76a7e73e7e7137e6e77e6bc7e,
        0x6917e6667e63c7e6117e5e77e5bd7e5937e5697e53f7e5157e4ec7e4c27e4997,
        0xe4707e4477e41f7e3f67e3ce7e3a57e37d7e3557e32d7e3067e2de7e2b67e28f,
        0x7e2687e2417e21a7e1f37e1cd7e1a67e1807e1597e1337e10d7e0e77e0c27e09,
        0xc7e0777e0517e02c7e0077dfe27dfbd7df987df747df4f7df2b7df077dee37de,
        0xbf7de9b7de777de537de307de0c7dde97ddc67dda37dd807dd5d7dd3a7dd187d,
        0xcf57dcd37dcb17dc8e7dc6c7dc4a7dc297dc077dbe57dbc47dba27db817db607,
        0xdb3f7db1e7dafd7dadc7dabb7da9b7da7a7da5a7da3a7da1a7d9fa7d9da7d9ba,
        0x7d99a7d97a7d95b7d93b7d91c7d8fd7d8dd7d8be7d89f7d8807d8627d8437d82,
        0x47d8067d7e77d7c97d7ab7d78d7d76f7d7517d7337d7157d6f77d6da7d6bc7d6,
        0x9f7d6827d6647d6477d62a7d60d7d5f07d5d37d5b77d59a7d57d7d5617d5457d,
        0x5287d50c7d4f07d4d47d4b87d49c7d4807d4657d4497d42d7d4127d3f77d3db7,
        0xd3c07d3a57d38a7d36f7d3547d3397d31e7d3047d2e97d2ce7d2b47d29a7d27f,
        0x7d2657d24b7d2317d2177d1fd7d1e37d1c97d1b07d1967d17d7d1637d14a7d13,
        0x07d1177d0fe7d0e57d0cc7d0b37d09a7d0817d0687d0507d0377d01f7d0067cf,
        0xee7cfd57cfbd7cfa57cf8d7cf757cf5d7cf457cf2d7cf157cefe7cee67cece7c,
        0xeb77ce9f7ce887ce717ce5a7ce427ce2b7ce147cdfd7cde67cdcf7cdb97cda27,
        0xcd8b7cd757cd5e7cd487cd317cd1b7cd057ccee7ccd87ccc27ccac7cc967cc80,
        0x7cc6a7cc557cc3f7cc297cc147cbfe7cbe97cbd37cbbe7cba97cb937cb7e7cb6,
        0x97cb547cb3f7cb2a7cb157cb007caec7cad77cac27caae7ca997ca857ca707ca,
        0x5c7ca487ca337ca1f7ca0b7c9f77c9e37c9cf7c9bb7c9a77c9937c9807c96c7c,
        0x9587c9457c9317c91e7c90a7c8f77c8e47c8d07c8bd7c8aa7c8977c8847c8717,
        0xc85e7c84b7c8387c8267c8137c8007c7ee7c7db7c7c97c7b67c7a47c7917c77f,
        0x7c76d7c75b7c7497c7367c7247c7127c7017c6ef7c6dd7c6cb7c6b97c6a87c69,
        0x67c6847c6737c6617c6507c63f7c62d7c61c7c60b7c5fa7c5e87c5d77c5c67c5,
        0xb57c5a47c5937c5837c5727c5617c5507c5407c52f7c51f7c50e7c4fe7c4ed7c,
        0x4dd7c4cd7c4bc7c4ac7c49c7c48c7c47c7c46c7c45c7c44c7c43c7c42c7c41c7,
        0xc40c7c3fd7c3ed7c3dd7c3ce7c3be7c3af7c39f7c3907c3817c3717c3627c353,
        0x7c3447c3357c3267c3177c3087c2f97c2ea7c2db7c2cc7c2bd7c2af7c2a07c29,
        0x17c2837c2747c2667c2577c2497c23b7c22c7c21e7c2107c2027c1f37c1e57c1,
        0xd77c1c97c1bb7c1ad7c19f7c1927c1847c1767c1687c15b7c14d7c13f7c1327c,
        0x1247c1177c1097c0fc7c0ef7c0e17c0d47c0c77c0ba7c0ad7c0a07c0937c0867,
        0xc0797c06c7c05f7c0527c0457c0387c02c7c01f7c0127c0067bff97bfed7bfe0,
        0x7bfd47bfc87bfbb7bfaf7bfa37bf967bf8a7bf7e7bf727bf667bf5a7bf4e7bf4,
        0x27bf367bf2a7bf1e7bf137bf077befb7bef07bee47bed87becd7bec17beb67be,
        0xaa7be9f7be947be887be7d7be727be677be5c7be517be457be3a7be2f7be257b,
        0xe1a7be0f7be047bdf97bdee7bde47bdd97bdce7bdc47bdb97bdaf7bda47bd9a7,
        0xbd8f7bd857bd7b7bd707bd667bd5c7bd527bd487bd3e7bd337bd297bd1f7bd15,
        0x7bd0c7bd027bcf87bcee7bce47bcdb7bcd17bcc77bcbe7bcb47bcab7bca17bc9,
        0x87bc8e7bc857bc7c7bc727bc697bc607bc577bc4d7bc447bc3b7bc327bc297bc,
        0x207bc177bc0f7bc067bbfd7bbf47bbeb7bbe37bbda7bbd17bbc97bbc07bbb87b,
        0xbaf7bba77bb9e7bb967bb8e7bb867bb7d7bb757bb6d7bb657bb5d7bb557bb4d7,
        0xbb457bb3d7bb357bb2d7bb257bb1d7bb157bb0e7bb067bafe7baf77baef7bae8,
        0x7bae07bad97bad17baca7bac37babb7bab47baad7baa57ba9e7ba977ba907ba8,
        0x97ba827ba7b7ba747ba6d7ba667ba5f7ba597ba527ba4b7ba457ba3e7ba377ba,
        0x317ba2a7ba247ba1d7ba177ba107ba0a7ba047b9fd7b9f77b9f17b9eb7b9e57b,
        0x9df7b9d97b9d37b9cd7b9c77b9c17b9bb7b9b57b9af7b9aa7b9a47b99e7b9987,
        0xb9937b98d7b9887b9827b97d7b9777b9727b96d7b9677b9627b95d7b9587b953,
        0x7b94d7b9487b9437b93e7b9397b9347b92f7b92b7b9267b9217b91c7b9187b91,
        0x37b90e7b90a7b9057b9017b8fc7b8f87b8f37b8ef7b8eb7b8e67b8e27b8de7b8,
        0xda7b8d67b8d17b8cd7b8c97b8c57b8c17b8be7b8ba7b8b67b8b27b8ae7b8ab7b,
        0x8a77b8a37b8a07b89c7b8997b8957b8927b88e7b88b7b8887b8847b8817b87e7,
        0xb87b7b8787b8757b8717b86e7b86b7b8697b8667b8637b8607b85d7b85a7b858,
        0x7b8557b8537b8507b84d7b84b7b8487b8467b8447b8417b83f7b83d7b83b7b83,
        0x87b8367b8347b8327b8307b82e7b82c7b82a7b8287b8277b8257b8237b8217b8,
        0x207b81e7b81d7b81b7b81a7b8187b8177b8157b8147b8137b8117b8107b80f7b,
        0x80e7b80d7b80c7b80b7b80a7b8097b8087b8077b8077b8067b8057b8057b8047,
        0xb8037b8037b8027b8027b8027b8017b8017b8017b8007b8007b8007b8007b800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 206 245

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
        checkHeight grid (reachTick 206 245) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 206 245 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 206 245 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP206P245
