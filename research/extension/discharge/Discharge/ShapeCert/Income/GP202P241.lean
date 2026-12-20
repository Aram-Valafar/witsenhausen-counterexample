import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P241

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000843fb843ec843d4843b2843868435284313842cd8427e84227841c88416,
        0x2840f4840808400583f8583eff83e7483de483d4f83cb783c1b83b7b83ad883a,
        0x338398b838e18383583787836d88362883577834c5834138335f832ac831f883,
        0x1458309182fde82f2b82e7882dc782d1582c6582bb482b0582a57829a9828fd8,
        0x2851827a6826fd82654825ad8250782461823bd8231b82279821d8821398209b,
        0x81ffe81f6281ec781e2e81d9581cfe81c6881bd381b4081aad81a1c8198c818f,
        0xd8186f817e281756816cc81642815ba81533814ac81427813a3813208129e812,
        0x1d8119d8111d8109f8102280fa680f2b80eb080e3780dbe80d4780cd080c5a80,
        0xbe580b7180afe80a8c80a1a809a98093a808ca8085c807ef8078280716806ab8,
        0x0640805d78056e805058049e80437803d18036c80307802a38023f801dd8017b,
        0x80119800b8800587fff97ff9a7ff3c7fede7fe817fe247fdc87fd6d7fd127fcb,
        0x87fc5e7fc057fbad7fb557fafe7faa77fa507f9fa7f9a57f9507f8fc7f8a87f8,
        0x557f8027f7af7f75d7f70c7f6bb7f66b7f61b7f5cb7f57c7f52d7f4df7f4917f,
        0x4447f3f77f3aa7f35e7f3137f2c77f27c7f2327f1e87f19e7f1557f10c7f0c47,
        0xf07c7f0347efec7efa57ef5f7ef197eed37ee8d7ee487ee037edbf7ed7a7ed37,
        0x7ecf37ecb07ec6d7ec2b7ebe97eba77eb657eb247eae37eaa37ea637ea237e9e,
        0x37e9a47e9657e9267e8e87e8aa7e86c7e82e7e7f17e7b47e7777e73b7e6ff7e6,
        0xc37e6877e64c7e6117e5d67e59c7e5627e5287e4ee7e4b47e47b7e4427e4097e,
        0x3d17e3997e3617e3297e2f27e2ba7e2837e24d7e2167e1e07e1aa7e1747e13e7,
        0xe1097e0d37e09f7e06a7e0357e0017dfcd7df997df657df327deff7decc7de99,
        0x7de667de347de027ddd07dd9e7dd6c7dd3b7dd0a7dcd87dca87dc777dc477dc1,
        0x67dbe67dbb67db877db577db287daf97daca7da9b7da6c7da3e7da107d9e27d9,
        0xb47d9867d9587d92b7d8fe7d8d17d8a47d8777d84b7d81e7d7f27d7c67d79a7d,
        0x76e7d7437d7177d6ec7d6c17d6967d66b7d6417d6167d5ec7d5c27d5987d56e7,
        0xd5447d51b7d4f17d4c87d49f7d4767d44d7d4247d3fc7d3d37d3ab7d3837d35b,
        0x7d3337d30b7d2e47d2bc7d2957d26e7d2477d2207d1f97d1d27d1ac7d1867d15,
        0xf7d1397d1137d0ed7d0c87d0a27d07c7d0577d0327d00d7cfe87cfc37cf9e7cf,
        0x7a7cf557cf317cf0c7cee87cec47cea07ce7d7ce597ce357ce127cdef7cdcb7c,
        0xda87cd857cd627cd407cd1d7ccfa7ccd87ccb67cc937cc717cc4f7cc2d7cc0c7,
        0xcbea7cbc87cba77cb867cb647cb437cb227cb017cae07cac07ca9f7ca7f7ca5e,
        0x7ca3e7ca1e7c9fd7c9dd7c9be7c99e7c97e7c95e7c93f7c91f7c9007c8e17c8c,
        0x27c8a37c8847c8657c8467c8277c8097c7ea7c7cc7c7ad7c78f7c7717c7537c7,
        0x357c7177c6fa7c6dc7c6be7c6a17c6837c6667c6497c62c7c60f7c5f27c5d57c,
        0x5b87c59b7c57f7c5627c5467c5297c50d7c4f17c4d57c4b87c49d7c4817c4657,
        0xc4497c42d7c4127c3f67c3db7c3c07c3a57c3897c36e7c3537c3387c31d7c303,
        0x7c2e87c2cd7c2b37c2987c27e7c2647c24a7c22f7c2157c1fb7c1e17c1c87c1a,
        0xe7c1947c17a7c1617c1477c12e7c1157c0fb7c0e27c0c97c0b07c0977c07e7c0,
        0x657c04c7c0347c01b7c0037bfea7bfd27bfb97bfa17bf897bf717bf597bf417b,
        0xf297bf117bef97bee17beca7beb27be9a7be837be6c7be547be3d7be267be0f7,
        0xbdf87bde17bdca7bdb37bd9c7bd857bd6e7bd587bd417bd2b7bd147bcfe7bce8,
        0x7bcd17bcbb7bca57bc8f7bc797bc637bc4d7bc377bc227bc0c7bbf67bbe17bbc,
        0xb7bbb67bba17bb8b7bb767bb617bb4c7bb367bb217bb0c7baf87bae37bace7ba,
        0xb97baa47ba907ba7b7ba677ba527ba3e7ba2a7ba157ba017b9ed7b9d97b9c57b,
        0x9b17b99d7b9897b9757b9617b94e7b93a7b9267b9137b8ff7b8ec7b8d87b8c57,
        0xb8b27b89f7b88b7b8787b8657b8527b83f7b82c7b81a7b8077b7f47b7e17b7cf,
        0x7b7bc7b7aa7b7977b7857b7727b7607b74e7b73c7b7297b7177b7057b6f37b6e,
        0x17b6cf7b6bd7b6ac7b69a7b6887b6767b6657b6537b6427b6307b61f7b60e7b5,
        0xfc7b5eb7b5da7b5c97b5b87b5a67b5957b5857b5747b5637b5527b5417b5307b,
        0x5207b50f7b4ff7b4ee7b4de7b4cd7b4bd7b4ac7b49c7b48c7b47c7b46c7b45b7,
        0xb44b7b43b7b42b7b41c7b40c7b3fc7b3ec7b3dc7b3cd7b3bd7b3ad7b39e7b38e,
        0x7b37f7b3707b3607b3517b3427b3327b3237b3147b3057b2f67b2e77b2d87b2c,
        0x97b2ba7b2ab7b29d7b28e7b27f7b2717b2627b2537b2457b2377b2287b21a7b2,
        0x0b7b1fd7b1ef7b1e17b1d37b1c47b1b67b1a87b19a7b18c7b17f7b1717b1637b,
        0x1557b1477b13a7b12c7b11f7b1117b1037b0f67b0e97b0db7b0ce7b0c17b0b37,
        0xb0a67b0997b08c7b07f7b0727b0657b0587b04b7b03e7b0317b0247b0187b00b,
        0x7affe7aff27afe57afd87afcc7afc07afb37afa77af9a7af8e7af827af767af6,
        0x97af5d7af517af457af397af2d7af217af157af0a7aefe7aef27aee67aedb7ae,
        0xcf7aec37aeb87aeac7aea17ae957ae8a7ae7f7ae737ae687ae5d7ae527ae467a,
        0xe3b7ae307ae257ae1a7ae0f7ae047adf97adee7ade47add97adce7adc47adb97,
        0xadae7ada47ad997ad8f7ad847ad7a7ad6f7ad657ad5b7ad517ad467ad3c7ad32,
        0x7ad287ad1e7ad147ad0a7ad007acf67acec7ace27acd87accf7acc57acbb7acb,
        0x27aca87ac9f7ac957ac8c7ac827ac797ac6f7ac667ac5d7ac537ac4a7ac417ac,
        0x387ac2f7ac267ac1d7ac147ac0b7ac027abf97abf07abe77abdf7abd67abcd7a,
        0xbc57abbc7abb37abab7aba27ab9a7ab927ab897ab817ab797ab707ab687ab607,
        0xab587ab507ab487ab407ab387ab307ab287ab207ab187ab107ab087ab017aaf9,
        0x7aaf17aaea7aae27aadb7aad37aacc7aac47aabd7aab57aaae7aaa77aaa07aa9,
        0x87aa917aa8a7aa837aa7c7aa757aa6e7aa677aa607aa597aa527aa4c7aa457aa,
        0x3e7aa387aa317aa2a7aa247aa1d7aa177aa107aa0a7aa037a9fd7a9f77a9f17a,
        0x9ea7a9e47a9de7a9d87a9d27a9cc7a9c67a9c07a9ba7a9b47a9ae7a9a87a9a37,
        0xa99d7a9977a9927a98c7a9867a9817a97b7a9767a9717a96b7a9667a9617a95b,
        0x7a9567a9517a94c7a9477a9417a93c7a9377a9327a92e7a9297a9247a91f7a91,
        0xa7a9167a9117a90c7a9087a9037a8fe7a8fa7a8f57a8f17a8ed7a8e87a8e47a8,
        0xe07a8dc7a8d77a8d37a8cf7a8cb7a8c77a8c37a8bf7a8bb7a8b77a8b37a8b07a,
        0x8ac7a8a87a8a47a8a17a89d7a89a7a8967a8937a88f7a88c7a8887a8857a8827,
        0xa87f7a87b7a8787a8757a8727a86f7a86c7a8697a8667a8637a8607a85e7a85b,
        0x7a8587a8557a8537a8507a84e7a84b7a8497a8467a8447a8417a83f7a83d7a83,
        0xa7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a81f7a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x843fe843f4843e0843c38439c8436c84332842f0842a584252841f7841948412,
        0xb840ba8404283fc583f4183eb983e2b83d9983d0283c6883bca83b2983a85839,
        0xde839368388b837de8372f83680835cf8351d8346b833b883305832518319e83,
        0x0ea8303782f8482ed182e1f82d6d82cbc82c0c82b5c82aae82a0082953828a68,
        0x27fb82751826a88260082559824b48240f8236c822c98222882188820e98204c,
        0x81faf81f1481e7a81de181d4981cb381c1d81b8981af681a64819d481944818b,
        0x5818288179c8171181687815fe81576814ef81469813e581361812de8125d811,
        0xdc8115d810de8106080fe480f6880eed80e7380dfa80d8280d0b80c9580c2080,
        0xbab80b3780ac580a53809e280971809028089380825807b88074c806e0806758,
        0x060b805a280539804d18046a804048039e80339802d5802718020e801ab8014a,
        0x800e980088800287ffc97ff6b7ff0d7feaf7fe527fdf67fd9b7fd407fce57fc8,
        0xb7fc327fbd97fb817fb297fad27fa7b7fa257f9d07f97a7f9267f8d27f87e7f8,
        0x2b7f7d87f7867f7357f6e37f6937f6427f5f37f5a37f5547f5067f4b87f46a7f,
        0x41d7f3d07f3847f3387f2ed7f2a27f2577f20d7f1c37f17a7f1307f0e87f09f7,
        0xf0587f0107efc97ef827ef3c7eef67eeb07ee6a7ee257ede17ed9c7ed597ed15,
        0x7ecd27ec8f7ec4c7ec0a7ebc87eb867eb457eb047eac37ea837ea437ea037e9c,
        0x37e9847e9457e9077e8c97e88b7e84d7e8107e7d37e7967e7597e71d7e6e17e6,
        0xa57e66a7e62f7e5f47e5b97e57f7e5457e50b7e4d17e4987e45f7e4267e3ed7e,
        0x3b57e37d7e3457e30d7e2d67e29f7e2687e2317e1fb7e1c57e18f7e1597e1237,
        0xe0ee7e0b97e0847e04f7e01b7dfe77dfb37df7f7df4c7df187dee57deb27de7f,
        0x7de4d7de1b7dde97ddb77dd857dd537dd227dcf17dcc07dc8f7dc5f7dc2e7dbf,
        0xe7dbce7db9f7db6f7db3f7db107dae17dab27da847da557da277d9f97d9cb7d9,
        0x9d7d96f7d9427d9147d8e77d8ba7d88e7d8617d8347d8087d7dc7d7b07d7847d,
        0x7597d72d7d7027d6d77d6ac7d6817d6567d62c7d6017d5d77d5ad7d5837d5597,
        0xd52f7d5067d4dd7d4b37d48a7d4617d4397d4107d3e77d3bf7d3977d36f7d347,
        0x7d31f7d2f87d2d07d2a97d2817d25a7d2337d20c7d1e67d1bf7d1997d1727d14,
        0xc7d1267d1007d0da7d0b57d08f7d06a7d0447d01f7cffa7cfd57cfb17cf8c7cf,
        0x677cf437cf1f7cefa7ced67ceb27ce8e7ce6b7ce477ce247ce007cddd7cdba7c,
        0xd977cd747cd517cd2e7cd0c7cce97ccc77cca57cc827cc607cc3e7cc1d7cbfb7,
        0xcbd97cbb87cb967cb757cb547cb337cb127caf17cad07caaf7ca8f7ca6e7ca4e,
        0x7ca2e7ca0e7c9ed7c9cd7c9ae7c98e7c96e7c94f7c92f7c9107c8f07c8d17c8b,
        0x27c8937c8747c8557c8377c8187c7f97c7db7c7bd7c79e7c7807c7627c7447c7,
        0x267c7087c6eb7c6cd7c6b07c6927c6757c6577c63a7c61d7c6007c5e37c5c67c,
        0x5aa7c58d7c5707c5547c5377c51b7c4ff7c4e37c4c77c4ab7c48f7c4737c4577,
        0xc43b7c4207c4047c3e97c3cd7c3b27c3977c37c7c3617c3467c32b7c3107c2f5,
        0x7c2db7c2c07c2a67c28b7c2717c2577c23c7c2227c2087c1ee7c1d47c1bb7c1a,
        0x17c1877c16e7c1547c13b7c1217c1087c0ef7c0d67c0bc7c0a37c08b7c0727c0,
        0x597c0407c0277c00f7bff67bfde7bfc57bfad7bf957bf7d7bf657bf4d7bf357b,
        0xf1d7bf057beed7bed57bebe7bea67be8f7be777be607be497be317be1a7be037,
        0xbdec7bdd57bdbe7bda77bd917bd7a7bd637bd4d7bd367bd207bd097bcf37bcdd,
        0x7bcc67bcb07bc9a7bc847bc6e7bc587bc427bc2d7bc177bc017bbec7bbd67bbc,
        0x17bbab7bb967bb817bb6b7bb567bb417bb2c7bb177bb027baed7bad87bac47ba,
        0xaf7ba9a7ba867ba717ba5d7ba487ba347ba1f7ba0b7b9f77b9e37b9cf7b9bb7b,
        0x9a77b9937b97f7b96b7b9577b9447b9307b91d7b9097b8f67b8e27b8cf7b8bc7,
        0xb8a87b8957b8827b86f7b85c7b8497b8367b8237b8107b7fd7b7eb7b7d87b7c5,
        0x7b7b37b7a07b78e7b77c7b7697b7577b7457b7327b7207b70e7b6fc7b6ea7b6d,
        0x87b6c67b6b57b6a37b6917b67f7b66e7b65c7b64b7b6397b6287b6167b6057b5,
        0xf47b5e27b5d17b5c07b5af7b59e7b58d7b57c7b56b7b55a7b54a7b5397b5287b,
        0x5177b5077b4f67b4e67b4d57b4c57b4b57b4a47b4947b4847b4747b4637b4537,
        0xb4437b4337b4237b4147b4047b3f47b3e47b3d47b3c57b3b57b3a67b3967b387,
        0x7b3777b3687b3597b3497b33a7b32b7b31c7b30d7b2fd7b2ee7b2df7b2d17b2c,
        0x27b2b37b2a47b2957b2877b2787b2697b25b7b24c7b23e7b22f7b2217b2137b2,
        0x047b1f67b1e87b1da7b1cb7b1bd7b1af7b1a17b1937b1857b1787b16a7b15c7b,
        0x14e7b1417b1337b1257b1187b10a7b0fd7b0ef7b0e27b0d57b0c77b0ba7b0ad7,
        0xb0a07b0927b0857b0787b06b7b05e7b0517b0447b0387b02b7b01e7b0117b005,
        0x7aff87afeb7afdf7afd27afc67afb97afad7afa17af947af887af7c7af707af6,
        0x37af577af4b7af3f7af337af277af1b7af0f7af047aef87aeec7aee07aed57ae,
        0xc97aebe7aeb27aea77ae9b7ae907ae847ae797ae6e7ae627ae577ae4c7ae417a,
        0xe367ae2b7ae207ae157ae0a7adff7adf47ade97adde7add47adc97adbe7adb47,
        0xada97ad9e7ad947ad897ad7f7ad757ad6a7ad607ad567ad4b7ad417ad377ad2d,
        0x7ad237ad197ad0f7ad057acfb7acf17ace77acdd7acd47acca7acc07acb77aca,
        0xd7aca37ac9a7ac907ac877ac7d7ac747ac6b7ac617ac587ac4f7ac467ac3c7ac,
        0x337ac2a7ac217ac187ac0f7ac067abfd7abf57abec7abe37abda7abd27abc97a,
        0xbc07abb87abaf7aba77ab9e7ab967ab8d7ab857ab7d7ab747ab6c7ab647ab5c7,
        0xab547ab4c7ab447ab3c7ab347ab2c7ab247ab1c7ab147ab0c7ab047aafd7aaf5,
        0x7aaed7aae67aade7aad77aacf7aac87aac07aab97aab27aaaa7aaa37aa9c7aa9,
        0x57aa8e7aa877aa7f7aa787aa717aa6a7aa647aa5d7aa567aa4f7aa487aa427aa,
        0x3b7aa347aa2e7aa277aa207aa1a7aa137aa0d7aa077aa007a9fa7a9f47a9ed7a,
        0x9e77a9e17a9db7a9d57a9cf7a9c97a9c37a9bd7a9b77a9b17a9ab7a9a67a9a07,
        0xa99a7a9947a98f7a9897a9847a97e7a9797a9737a96e7a9697a9637a95e7a959,
        0x7a9537a94e7a9497a9447a93f7a93a7a9357a9307a92b7a9267a9217a91d7a91,
        0x87a9137a90f7a90a7a9057a9017a8fc7a8f87a8f37a8ef7a8eb7a8e67a8e27a8,
        0xde7a8d97a8d57a8d17a8cd7a8c97a8c57a8c17a8bd7a8b97a8b57a8b27a8ae7a,
        0x8aa7a8a67a8a37a89f7a89b7a8987a8947a8917a88d7a88a7a8877a8837a8807,
        0xa87d7a87a7a8777a8747a8707a86d7a86a7a8687a8657a8627a85f7a85c7a859,
        0x7a8577a8547a8517a84f7a84c7a84a7a8477a8457a8427a8407a83e7a83c7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8257a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 241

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
        checkHeight grid (reachTick 202 241) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 241 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 241 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P241
