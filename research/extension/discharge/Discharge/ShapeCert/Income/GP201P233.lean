import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P233

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000823fe823f9823f1823e5823d5823c3823ad823948237882359823368231,
        0x1822e8822bc8228e8225d82229821f2821b98217d8213f820fe820bb82076820,
        0x2e81fe581f9a81f4c81efd81eac81e5981e0581daf81d5881cff81ca581c4a81,
        0xbed81b8f81b3081ad181a7081a0e819ac81949818e5818808181b817b58174f8,
        0x16e8816818161a815b281549814e1814788140f813a68133d812d48126a81201,
        0x811988112e810c58105c80ff280f8980f2080eb780e4f80de680d7e80d1680ca,
        0xe80c4680bdf80b7880b1180aaa80a44809de8097880913808ae80849807e5807,
        0x818071d806ba80657805f58059280531804cf8046e8040e803ae8034e802ee80,
        0x28f80231801d38017580118800bb8005e800027ffa67ff4b7fef07fe967fe3c7,
        0xfde27fd897fd307fcd87fc807fc287fbd17fb7a7fb247face7fa787fa237f9ce,
        0x7f97a7f9267f8d27f87f7f82c7f7da7f7887f7367f6e57f6947f6447f5f47f5a,
        0x47f5557f5067f4b77f4697f41b7f3ce7f3817f3347f2e77f29b7f2507f2047f1,
        0xb97f16f7f1257f0db7f0917f0487efff7efb67ef6e7ef267eedf7ee977ee517e,
        0xe0a7edc47ed7e7ed387ecf37ecae7ec697ec257ebe17eb9d7eb5a7eb167ead47,
        0xea917ea4f7ea0d7e9cb7e98a7e9497e9087e8c77e8877e8477e8077e7c87e789,
        0x7e74a7e70b7e6cd7e68f7e6517e6147e5d77e59a7e55d7e5207e4e47e4a87e46,
        0xc7e4317e3f67e3bb7e3807e3467e30b7e2d17e2987e25e7e2257e1ec7e1b37e1,
        0x7a7e1427e10a7e0d27e09b7e0637e02c7dff57dfbe7df887df517df1b7dee57d,
        0xeb07de7a7de457de107dddb7dda67dd727dd3e7dd0a7dcd67dca27dc6f7dc3c7,
        0xdc097dbd67dba37db717db3e7db0c7dada7daa97da777da467da157d9e47d9b3,
        0x7d9837d9527d9227d8f27d8c27d8937d8637d8347d8057d7d67d7a77d7787d74,
        0xa7d71b7d6ed7d6bf7d6927d6647d6367d6097d5dc7d5af7d5827d5567d5297d4,
        0xfd7d4d17d4a57d4797d44d7d4217d3f67d3cb7d3a07d3757d34a7d31f7d2f57d,
        0x2ca7d2a07d2767d24c7d2227d1f97d1cf7d1a67d17d7d1547d12b7d1027d0d97,
        0xd0b17d0887d0607d0387d0107cfe87cfc07cf997cf717cf4a7cf237cefc7ced5,
        0x7ceae7ce887ce617ce3b7ce147cdee7cdc87cda27cd7c7cd577cd317cd0c7cce,
        0x67ccc17cc9c7cc777cc527cc2e7cc097cbe57cbc07cb9c7cb787cb547cb307cb,
        0x0c7cae97cac57caa27ca7e7ca5b7ca387ca157c9f27c9cf7c9ad7c98a7c9687c,
        0x9457c9237c9017c8df7c8bd7c89b7c8797c8587c8367c8157c7f37c7d27c7b17,
        0xc7907c76f7c74e7c72e7c70d7c6ed7c6cc7c6ac7c68c7c66c7c64c7c62c7c60c,
        0x7c5ec7c5cd7c5ad7c58e7c56e7c54f7c5307c5117c4f27c4d37c4b47c4957c47,
        0x77c4587c43a7c41c7c3fd7c3df7c3c17c3a37c3857c3677c34a7c32c7c30f7c2,
        0xf17c2d47c2b67c2997c27c7c25f7c2427c2257c2097c1ec7c1cf7c1b37c1967c,
        0x17a7c15e7c1417c1257c1097c0ed7c0d17c0b67c09a7c07e7c0637c0477c02c7,
        0xc0117bff57bfda7bfbf7bfa47bf897bf6e7bf537bf397bf1e7bf047bee97becf,
        0x7beb47be9a7be807be667be4c7be327be187bdfe7bde47bdcb7bdb17bd987bd7,
        0xe7bd657bd4c7bd327bd197bd007bce77bcce7bcb57bc9c7bc847bc6b7bc527bc,
        0x3a7bc217bc097bbf17bbd87bbc07bba87bb907bb787bb607bb487bb307bb197b,
        0xb017bae97bad27baba7baa37ba8c7ba747ba5d7ba467ba2f7ba187ba017b9ea7,
        0xb9d37b9bd7b9a67b98f7b9797b9627b94c7b9357b91f7b9097b8f37b8dc7b8c6,
        0x7b8b07b89a7b8857b86f7b8597b8437b82e7b8187b8027b7ed7b7d87b7c27b7a,
        0xd7b7987b7827b76d7b7587b7437b72e7b7197b7057b6f07b6db7b6c67b6b27b6,
        0x9d7b6897b6747b6607b64c7b6377b6237b60f7b5fb7b5e77b5d37b5bf7b5ab7b,
        0x5977b5847b5707b55c7b5497b5357b5227b50e7b4fb7b4e77b4d47b4c17b4ae7,
        0xb49b7b4887b4757b4627b44f7b43c7b4297b4167b4047b3f17b3de7b3cc7b3b9,
        0x7b3a77b3957b3827b3707b35e7b34c7b3397b3277b3157b3037b2f17b2e07b2c,
        0xe7b2bc7b2aa7b2997b2877b2757b2647b2527b2417b2307b21e7b20d7b1fc7b1,
        0xeb7b1d97b1c87b1b77b1a67b1957b1847b1747b1637b1527b1417b1317b1207b,
        0x1107b0ff7b0ef7b0de7b0ce7b0be7b0ad7b09d7b08d7b07d7b06d7b05d7b04d7,
        0xb03d7b02d7b01d7b00d7affd7afee7afde7afce7afbf7afaf7afa07af907af81,
        0x7af727af627af537af447af357af257af167af077aef87aee97aedb7aecc7aeb,
        0xd7aeae7ae9f7ae917ae827ae737ae657ae567ae487ae3a7ae2b7ae1d7ae0f7ae,
        0x007adf27ade47add67adc87adba7adac7ad9e7ad907ad827ad747ad667ad597a,
        0xd4b7ad3d7ad307ad227ad157ad077acfa7acec7acdf7acd27acc57acb77acaa7,
        0xac9d7ac907ac837ac767ac697ac5c7ac4f7ac427ac357ac297ac1c7ac0f7ac03,
        0x7abf67abe97abdd7abd07abc47abb87abab7ab9f7ab937ab867ab7a7ab6e7ab6,
        0x27ab567ab4a7ab3e7ab327ab267ab1a7ab0e7ab037aaf77aaeb7aadf7aad47aa,
        0xc87aabd7aab17aaa67aa9a7aa8f7aa847aa787aa6d7aa627aa577aa4b7aa407a,
        0xa357aa2a7aa1f7aa147aa097a9fe7a9f47a9e97a9de7a9d37a9c97a9be7a9b37,
        0xa9a97a99e7a9947a9897a97f7a9757a96a7a9607a9567a94c7a9417a9377a92d,
        0x7a9237a9197a90f7a9057a8fb7a8f17a8e87a8de7a8d47a8ca7a8c17a8b77a8a,
        0xd7a8a47a89a7a8917a8877a87e7a8757a86b7a8627a8597a8507a8467a83d7a8,
        0x347a82b7a8227a8197a8107a8077a7fe7a7f67a7ed7a7e47a7db7a7d37a7ca7a,
        0x7c17a7b97a7b07a7a87a79f7a7977a78e7a7867a77e7a7767a76d7a7657a75d7,
        0xa7557a74d7a7457a73d7a7357a72d7a7257a71d7a7157a70e7a7067a6fe7a6f6,
        0x7a6ef7a6e77a6e07a6d87a6d17a6c97a6c27a6ba7a6b37a6ac7a6a57a69d7a69,
        0x67a68f7a6887a6817a67a7a6737a66c7a6657a65e7a6577a6517a64a7a6437a6,
        0x3c7a6367a62f7a6287a6227a61b7a6157a60f7a6087a6027a5fc7a5f57a5ef7a,
        0x5e97a5e37a5dd7a5d67a5d07a5ca7a5c47a5bf7a5b97a5b37a5ad7a5a77a5a17,
        0xa59c7a5967a5907a58b7a5857a5807a57a7a5757a56f7a56a7a5657a55f7a55a,
        0x7a5557a5507a54b7a5467a5417a53b7a5367a5327a52d7a5287a5237a51e7a51,
        0x97a5157a5107a50b7a5077a5027a4fe7a4f97a4f57a4f07a4ec7a4e87a4e37a4,
        0xdf7a4db7a4d77a4d37a4ce7a4ca7a4c67a4c27a4be7a4bb7a4b77a4b37a4af7a,
        0x4ab7a4a87a4a47a4a07a49d7a4997a4967a4927a48f7a48b7a4887a4857a4817,
        0xa47e7a47b7a4787a4757a4727a46f7a46c7a4697a4667a4637a4607a45d7a45a,
        0x7a4587a4557a4527a4507a44d7a44b7a4487a4467a4437a4417a43f7a43d7a43,
        0xa7a4387a4367a4347a4327a4307a42e7a42c7a42a7a4287a4267a4247a4237a4,
        0x217a41f7a41e7a41c7a41b7a4197a4187a4167a4157a4147a4127a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x823ff823fc823f5823eb823dd823cc823b8823a182386823688234782323822f,
        0xc822d2822a582275822438220d821d58219b8215e8211e820dd8209882052820,
        0x0a81fbf81f7381f2481ed481e8281e2f81dda81d8381d2b81cd281c7781c1b81,
        0xbbe81b6081b0081aa081a3f819dd8197a81917818b28184d817e8817828171b8,
        0x16b48164d815e58157d81515814ac81443813db81371813088129f81236811cc,
        0x81163810f9810908102780fbe80f5480eec80e8380e1a80db280d4a80ce280c7,
        0xa80c1280bab80b4480add80a7780a11809ab80945808e08087b80817807b3807,
        0x4f806eb8068880626805c380561805008049f8043e803de8037e8031e802bf80,
        0x26080202801a480146800e98008c800307ffd47ff787ff1d7fec37fe687fe0f7,
        0xfdb57fd5c7fd047fcab7fc547fbfc7fba57fb4f7faf97faa37fa4d7f9f87f9a4,
        0x7f9507f8fc7f8a97f8567f8037f7b17f75f7f70e7f6bd7f66c7f61c7f5cc7f57,
        0xc7f52d7f4de7f4907f4427f3f47f3a77f35a7f30e7f2c17f2767f22a7f1df7f1,
        0x947f14a7f1007f0b67f06c7f0237efdb7ef927ef4a7ef027eebb7ee747ee2d7e,
        0xde77eda17ed5b7ed157ecd07ec8b7ec477ec037ebbf7eb7b7eb387eaf57eab27,
        0xea707ea2e7e9ec7e9aa7e9697e9287e8e77e8a77e8677e8277e7e87e7a87e769,
        0x7e72b7e6ec7e6ae7e6707e6327e5f57e5b87e57b7e53f7e5027e4c67e48a7e44,
        0xf7e4137e3d87e39d7e3637e3287e2ee7e2b57e27b7e2417e2087e1cf7e1977e1,
        0x5e7e1267e0ee7e0b67e07f7e0477e0107dfd97dfa37df6c7df367df007deca7d,
        0xe957de5f7de2a7ddf57ddc17dd8c7dd587dd247dcf07dcbc7dc887dc557dc227,
        0xdbef7dbbc7db8a7db577db257daf37dac27da907da5f7da2d7d9fc7d9cc7d99b,
        0x7d96a7d93a7d90a7d8da7d8aa7d87b7d84b7d81c7d7ed7d7be7d78f7d7617d73,
        0x37d7047d6d67d6a87d67b7d64d7d6207d5f37d5c67d5997d56c7d53f7d5137d4,
        0xe77d4bb7d48f7d4637d4377d40c7d3e07d3b57d38a7d35f7d3357d30a7d2e07d,
        0x2b57d28b7d2617d2377d20e7d1e47d1bb7d1917d1687d13f7d1167d0ee7d0c57,
        0xd09d7d0747d04c7d0247cffc7cfd47cfad7cf857cf5e7cf377cf0f7cee87cec2,
        0x7ce9b7ce747ce4e7ce277ce017cddb7cdb57cd8f7cd6a7cd447cd1e7ccf97ccd,
        0x47ccaf7cc8a7cc657cc407cc1b7cbf77cbd27cbae7cb8a7cb667cb427cb1e7ca,
        0xfa7cad77cab37ca907ca6d7ca497ca267ca037c9e17c9be7c99b7c9797c9567c,
        0x9347c9127c8f07c8ce7c8ac7c88a7c8687c8477c8257c8047c7e37c7c27c7a17,
        0xc7807c75f7c73e7c71d7c6fd7c6dc7c6bc7c69c7c67c7c65c7c63c7c61c7c5fc,
        0x7c5dc7c5bd7c59d7c57e7c55f7c53f7c5207c5017c4e27c4c47c4a57c4867c46,
        0x87c4497c42b7c40c7c3ee7c3d07c3b27c3947c3767c3597c33b7c31d7c3007c2,
        0xe27c2c57c2a87c28b7c26e7c2517c2347c2177c1fa7c1de7c1c17c1a47c1887c,
        0x16c7c14f7c1337c1177c0fb7c0df7c0c47c0a87c08c7c0717c0557c03a7c01e7,
        0xc0037bfe87bfcd7bfb27bf977bf7c7bf617bf467bf2b7bf117bef67bedc7bec2,
        0x7bea77be8d7be737be597be3f7be257be0b7bdf17bdd87bdbe7bda47bd8b7bd7,
        0x27bd587bd3f7bd267bd0d7bcf47bcdb7bcc27bca97bc907bc777bc5f7bc467bc,
        0x2e7bc157bbfd7bbe57bbcc7bbb47bb9c7bb847bb6c7bb547bb3c7bb257bb0d7b,
        0xaf57bade7bac67baaf7ba977ba807ba697ba527ba3b7ba247ba0d7b9f67b9df7,
        0xb9c87b9b17b99b7b9847b96d7b9577b9417b92a7b9147b8fe7b8e87b8d17b8bb,
        0x7b8a57b88f7b87a7b8647b84e7b8387b8237b80d7b7f87b7e27b7cd7b7b87b7a,
        0x27b78d7b7787b7637b74e7b7397b7247b70f7b6fa7b6e57b6d17b6bc7b6a87b6,
        0x937b67f7b66a7b6567b6427b62d7b6197b6057b5f17b5dd7b5c97b5b57b5a17b,
        0x58d7b57a7b5667b5527b53f7b52b7b5187b5047b4f17b4de7b4cb7b4b77b4a47,
        0xb4917b47e7b46b7b4587b4457b4327b4207b40d7b3fa7b3e87b3d57b3c37b3b0,
        0x7b39e7b38b7b3797b3677b3557b3427b3307b31e7b30c7b2fa7b2e87b2d77b2c,
        0x57b2b37b2a17b2907b27e7b26d7b25b7b24a7b2387b2277b2167b2047b1f37b1,
        0xe27b1d17b1c07b1af7b19e7b18d7b17c7b16b7b15a7b14a7b1397b1287b1187b,
        0x1077b0f77b0e67b0d67b0c67b0b57b0a57b0957b0857b0757b0657b0557b0457,
        0xb0357b0257b0157b0057aff57afe67afd67afc77afb77afa77af987af897af79,
        0x7af6a7af5b7af4b7af3c7af2d7af1e7af0f7af007aef17aee27aed37aec47aeb,
        0x57aea77ae987ae897ae7b7ae6c7ae5e7ae4f7ae417ae327ae247ae167ae077ad,
        0xf97adeb7addd7adcf7adc17adb37ada57ad977ad897ad7b7ad6d7ad607ad527a,
        0xd447ad377ad297ad1b7ad0e7ad017acf37ace67acd87accb7acbe7acb17aca47,
        0xac967ac897ac7c7ac6f7ac627ac557ac497ac3c7ac2f7ac227ac167ac097abfc,
        0x7abf07abe37abd77abca7abbe7abb17aba57ab997ab8d7ab807ab747ab687ab5,
        0xc7ab507ab447ab387ab2c7ab207ab147ab087aafd7aaf17aae57aada7aace7aa,
        0xc27aab77aaab7aaa07aa957aa897aa7e7aa737aa677aa5c7aa517aa467aa3b7a,
        0xa307aa257aa1a7aa0f7aa047a9f97a9ee7a9e37a9d97a9ce7a9c37a9b97a9ae7,
        0xa9a47a9997a98f7a9847a97a7a96f7a9657a95b7a9517a9467a93c7a9327a928,
        0x7a91e7a9147a90a7a9007a8f67a8ec7a8e37a8d97a8cf7a8c57a8bc7a8b27a8a,
        0x97a89f7a8967a88c7a8837a8797a8707a8677a85d7a8547a84b7a8427a8397a8,
        0x307a8277a81e7a8157a80c7a8037a7fa7a7f17a7e87a7e07a7d77a7ce7a7c67a,
        0x7bd7a7b47a7ac7a7a37a79b7a7937a78a7a7827a77a7a7717a7697a7617a7597,
        0xa7517a7497a7417a7397a7317a7297a7217a7197a7117a70a7a7027a6fa7a6f3,
        0x7a6eb7a6e37a6dc7a6d47a6cd7a6c67a6be7a6b77a6af7a6a87a6a17a69a7a69,
        0x37a68c7a6847a67d7a6767a66f7a6687a6627a65b7a6547a64d7a6467a6407a6,
        0x397a6327a62c7a6257a61f7a6187a6127a60b7a6057a5ff7a5f87a5f27a5ec7a,
        0x5e67a5e07a5da7a5d37a5cd7a5c77a5c17a5bc7a5b67a5b07a5aa7a5a47a59f7,
        0xa5997a5937a58e7a5887a5827a57d7a5787a5727a56d7a5677a5627a55d7a558,
        0x7a5527a54d7a5487a5437a53e7a5397a5347a52f7a52a7a5257a5217a51c7a51,
        0x77a5127a50e7a5097a5047a5007a4fb7a4f77a4f37a4ee7a4ea7a4e57a4e17a4,
        0xdd7a4d97a4d57a4d17a4cc7a4c87a4c47a4c07a4bd7a4b97a4b57a4b17a4ad7a,
        0x4a97a4a67a4a27a49f7a49b7a4977a4947a4907a48d7a48a7a4867a4837a4807,
        0xa47d7a4797a4767a4737a4707a46d7a46a7a4677a4647a4617a45f7a45c7a459,
        0x7a4567a4547a4517a44f7a44c7a44a7a4477a4457a4427a4407a43e7a43b7a43,
        0x97a4377a4357a4337a4317a42f7a42d7a42b7a4297a4277a4257a4247a4227a4,
        0x207a41f7a41d7a41b7a41a7a4187a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 233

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
        checkHeight grid (reachTick 201 233) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 233 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 233 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P233
