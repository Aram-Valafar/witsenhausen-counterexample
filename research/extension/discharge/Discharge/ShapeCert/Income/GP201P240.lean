import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P240

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000083ffb83fed83fd583fb383f8883f5583f1883ed383e8583e3083dd283d6,
        0xe83d0383c9083c1783b9983b1583a8c839fe8396c838d68383c8379f836fe836,
        0x5b835b58350d83463833b78330a8325b831ac830fc8304b82f9982ee782e3682,
        0xd8382cd182c1f82b6e82abc82a0c8295c828ac827fd8274f826a1825f5825498,
        0x249e823f48234b822a3821fd82157820b28200f81f6c81ecb81e2b81d8c81cee,
        0x81c5281bb681b1c81a83819ea81954818be81829817968170481673815e38155,
        0x4814c681439813ae813238129a812118118a811048107f80ffb80f7780ef580e,
        0x7480df480d7580cf780c7a80bfd80b8280b0880a8e80a168099e80927808b180,
        0x83c807c880755806e280670806008059080520804b280444803d78036b803008,
        0x02958022b801c28015a800f28008b800257ffbf7ff5b7fef67fe937fe307fdce,
        0x7fd6c7fd0b7fcab7fc4b7fbec7fb8d7fb307fad27fa767fa197f9be7f9637f90,
        0x97f8af7f8567f7fd7f7a57f74d7f6f67f69f7f6497f5f47f59f7f54a7f4f67f4,
        0xa27f44f7f3fd7f3ab7f3597f3087f2b77f2677f2177f1c87f1797f12a7f0dc7f,
        0x08f7f0427eff57efa97ef5d7ef117eec67ee7c7ee317ede77ed9e7ed557ed0c7,
        0xecc47ec7c7ec347ebed7eba67eb607eb1a7ead47ea8f7ea4a7ea057e9c17e97d,
        0x7e9397e8f67e8b37e8707e82e7e7ec7e7aa7e7697e7287e6e77e6a67e6667e62,
        0x67e5e77e5a87e5697e52a7e4ec7e4ae7e4707e4337e3f67e3b97e37c7e3407e3,
        0x047e2c87e28c7e2517e2167e1db7e1a17e1677e12d7e0f37e0ba7e0817e0487e,
        0x00f7dfd77df9f7df677df2f7def87dec07de897de537de1c7dde67ddb07dd7a7,
        0xdd447dd0f7dcda7dca57dc707dc3c7dc077dbd37dba07db6c7db397db057dad2,
        0x7daa07da6d7da3b7da087d9d67d9a57d9737d9427d9107d8df7d8af7d87e7d84,
        0xe7d81d7d7ed7d7bd7d78e7d75e7d72f7d7007d6d17d6a27d6737d6457d6177d5,
        0xe97d5bb7d58d7d5607d5327d5057d4d87d4ab7d47e7d4527d4257d3f97d3cd7d,
        0x3a17d3767d34a7d31f7d2f37d2c87d29d7d2727d2487d21d7d1f37d1c97d19f7,
        0xd1757d14b7d1227d0f87d0cf7d0a67d07d7d0547d02b7d0037cfda7cfb27cf8a,
        0x7cf627cf3a7cf127ceeb7cec37ce9c7ce757ce4e7ce277ce007cdd97cdb37cd8,
        0xc7cd667cd407cd1a7ccf47ccce7cca97cc837cc5e7cc387cc137cbee7cbc97cb,
        0xa57cb807cb5b7cb377cb137caef7caca7caa77ca837ca5f7ca3b7ca187c9f57c,
        0x9d17c9ae7c98b7c9687c9467c9237c9007c8de7c8bc7c8997c8777c8557c8337,
        0xc8117c7f07c7ce7c7ad7c78b7c76a7c7497c7287c7077c6e67c6c57c6a57c684,
        0x7c6647c6437c6237c6037c5e37c5c37c5a37c5837c5637c5447c5247c5057c4e,
        0x67c4c77c4a87c4897c46a7c44b7c42c7c40d7c3ef7c3d17c3b27c3947c3767c3,
        0x587c33a7c31c7c2fe7c2e07c2c37c2a57c2887c26a7c24d7c2307c2137c1f67c,
        0x1d97c1bc7c19f7c1837c1667c14a7c12d7c1117c0f57c0d87c0bc7c0a07c0847,
        0xc0697c04d7c0317c0167bffa7bfdf7bfc37bfa87bf8d7bf727bf577bf3c7bf21,
        0x7bf067beeb7bed17beb67be9c7be817be677be4d7be327be187bdfe7bde47bdc,
        0xa7bdb17bd977bd7d7bd647bd4a7bd317bd177bcfe7bce57bccc7bcb37bc9a7bc,
        0x817bc687bc4f7bc367bc1e7bc057bbec7bbd47bbbc7bba37bb8b7bb737bb5b7b,
        0xb437bb2b7bb137bafb7bae37bacc7bab47ba9c7ba857ba6d7ba567ba3f7ba277,
        0xba107b9f97b9e27b9cb7b9b47b99d7b9877b9707b9597b9437b92c7b9167b8ff,
        0x7b8e97b8d37b8bc7b8a67b8907b87a7b8647b84e7b8387b8237b80d7b7f77b7e,
        0x27b7cc7b7b77b7a17b78c7b7777b7617b74c7b7377b7227b70d7b6f87b6e37b6,
        0xce7b6ba7b6a57b6907b67c7b6677b6537b63e7b62a7b6167b6017b5ed7b5d97b,
        0x5c57b5b17b59d7b5897b5757b5617b54e7b53a7b5267b5137b4ff7b4ec7b4d87,
        0xb4c57b4b27b49e7b48b7b4787b4657b4527b43f7b42c7b4197b4067b3f37b3e1,
        0x7b3ce7b3bb7b3a97b3967b3847b3727b35f7b34d7b33b7b3287b3167b3047b2f,
        0x27b2e07b2ce7b2bc7b2aa7b2997b2877b2757b2647b2527b2417b22f7b21e7b2,
        0x0c7b1fb7b1ea7b1d87b1c77b1b67b1a57b1947b1837b1727b1617b1507b13f7b,
        0x12f7b11e7b10d7b0fd7b0ec7b0dc7b0cb7b0bb7b0ab7b09a7b08a7b07a7b06a7,
        0xb0597b0497b0397b0297b0197b00a7affa7afea7afda7afca7afbb7afab7af9c,
        0x7af8c7af7d7af6d7af5e7af4e7af3f7af307af217af127af037aef37aee47aed,
        0x57aec77aeb87aea97ae9a7ae8b7ae7d7ae6e7ae5f7ae517ae427ae347ae257ae,
        0x177ae097adfa7adec7adde7add07adc27adb37ada57ad977ad897ad7c7ad6e7a,
        0xd607ad527ad447ad377ad297ad1b7ad0e7ad007acf37ace57acd87accb7acbd7,
        0xacb07aca37ac967ac897ac7b7ac6e7ac617ac547ac477ac3b7ac2e7ac217ac14,
        0x7ac077abfb7abee7abe27abd57abc87abbc7abb07aba37ab977ab8a7ab7e7ab7,
        0x27ab667ab5a7ab4e7ab427ab357ab2a7ab1e7ab127ab067aafa7aaee7aae27aa,
        0xd77aacb7aac07aab47aaa87aa9d7aa917aa867aa7b7aa6f7aa647aa597aa4e7a,
        0xa427aa377aa2c7aa217aa167aa0b7aa007a9f57a9ea7a9e07a9d57a9ca7a9bf7,
        0xa9b57a9aa7a9a07a9957a98b7a9807a9767a96b7a9617a9577a94c7a9427a938,
        0x7a92e7a9247a91a7a9107a9067a8fc7a8f27a8e87a8de7a8d47a8cb7a8c17a8b,
        0x77a8ad7a8a47a89a7a8917a8877a87e7a8747a86b7a8627a8587a84f7a8467a8,
        0x3d7a8347a82b7a8227a8187a80f7a8077a7fe7a7f57a7ec7a7e37a7da7a7d27a,
        0x7c97a7c07a7b87a7af7a7a77a79e7a7967a78d7a7857a77d7a7747a76c7a7647,
        0xa75c7a7537a74b7a7437a73b7a7337a72b7a7237a71c7a7147a70c7a7047a6fc,
        0x7a6f57a6ed7a6e57a6de7a6d67a6cf7a6c77a6c07a6b97a6b17a6aa7a6a37a69,
        0xb7a6947a68d7a6867a67f7a6787a6717a66a7a6637a65c7a6557a64e7a6487a6,
        0x417a63a7a6337a62d7a6267a6207a6197a6137a60c7a6067a5ff7a5f97a5f37a,
        0x5ed7a5e67a5e07a5da7a5d47a5ce7a5c87a5c27a5bc7a5b67a5b07a5aa7a5a57,
        0xa59f7a5997a5937a58e7a5887a5837a57d7a5787a5727a56d7a5677a5627a55d,
        0x7a5587a5527a54d7a5487a5437a53e7a5397a5347a52f7a52a7a5257a5207a51,
        0xc7a5177a5127a50d7a5097a5047a5007a4fb7a4f77a4f27a4ee7a4e97a4e57a4,
        0xe17a4dd7a4d87a4d47a4d07a4cc7a4c87a4c47a4c07a4bc7a4b87a4b47a4b07a,
        0x4ad7a4a97a4a57a4a27a49e7a49a7a4977a4937a4907a48c7a4897a4867a4827,
        0xa47f7a47c7a4797a4767a4737a46f7a46c7a4697a4677a4647a4617a45e7a45b,
        0x7a4587a4567a4537a4507a44e7a44b7a4497a4467a4447a4427a43f7a43d7a43,
        0xb7a4397a4367a4347a4327a4307a42e7a42c7a42a7a4287a4277a4257a4237a4,
        0x217a4207a41e7a41c7a41b7a4197a4187a4167a4157a4147a4137a4117a4107a,
        0x40f7a40e7a40d7a40c7a40b7a40a7a4097a4087a4077a4067a4067a4057a4047,
        0xa4047a4037a4037a4027a4027a4017a4017a4017a4017a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x83ffe83ff483fe183fc483f9e83f6e83f3683ef583eac83e5a83e0183da083d3,
        0x883cc983c5383bd883b5783ad083a45839b58392083888837ed8374e836ac836,
        0x0783560834b78340c83360832b28320383153830a382ff282f4082e8e82ddc82,
        0xd2a82c7882bc682b1482a64829b38290382854827a5826f78264a8259e824f38,
        0x24488239f822f782250821a9821048206081fbd81f1b81e7b81ddb81d3d81ca0,
        0x81c0381b6981acf81a368199f8190881873817df8174d816bb8162a8159b8150,
        0xc8147f813f381368812de81255811ce81147810c18103c80fb980f3680eb580e,
        0x3480db480d3680cb880c3b80bbf80b4480acb80a52809d980962808ec8087680,
        0x8028078e8071b806a980638805c780558804e98047b8040e803a180335802ca8,
        0x0260801f78018e80126800bf800587fff27ff8d7ff287fec47fe617fdff7fd9d,
        0x7fd3b7fcdb7fc7b7fc1b7fbbc7fb5e7fb017faa47fa477f9ec7f9907f9367f8d,
        0xc7f8827f8297f7d17f7797f7217f6ca7f6747f61e7f5c97f5747f5207f4cc7f4,
        0x797f4267f3d47f3827f3307f2df7f28f7f23f7f1ef7f1a07f1527f1037f0b67f,
        0x0687f01b7efcf7ef837ef377eeec7eea17ee567ee0c7edc37ed797ed307ece87,
        0xeca07ec587ec117ebca7eb837eb3d7eaf77eab17ea6c7ea277e9e37e99f7e95b,
        0x7e9177e8d47e8917e84f7e80d7e7cb7e7897e7487e7077e6c77e6867e6467e60,
        0x77e5c77e5887e5497e50b7e4cd7e48f7e4517e4147e3d77e39a7e35e7e3227e2,
        0xe67e2aa7e26f7e2347e1f97e1be7e1847e14a7e1107e0d77e09d7e0647e02b7d,
        0xff37dfbb7df837df4b7df137dedc7dea57de6e7de377de017ddcb7dd957dd5f7,
        0xdd2a7dcf47dcbf7dc8b7dc567dc227dbed7dbb97db867db527db1f7daec7dab9,
        0x7da867da547da217d9ef7d9bd7d98c7d95a7d9297d8f87d8c77d8967d8667d83,
        0x57d8057d7d57d7a57d7767d7477d7177d6e87d6b97d68b7d65c7d62e7d6007d5,
        0xd27d5a47d5767d5497d51c7d4ee7d4c17d4957d4687d43c7d40f7d3e37d3b77d,
        0x38b7d3607d3347d3097d2de7d2b37d2887d25d7d2337d2087d1de7d1b47d18a7,
        0xd1607d1367d10d7d0e47d0ba7d0917d0687d0407d0177cfee7cfc67cf9e7cf76,
        0x7cf4e7cf267cefe7ced77ceaf7ce887ce617ce3a7ce137cdec7cdc67cd9f7cd7,
        0x97cd537cd2d7cd077cce17ccbb7cc967cc707cc4b7cc267cc017cbdc7cbb77cb,
        0x927cb6e7cb497cb257cb017cadc7cab87ca957ca717ca4d7ca2a7ca067c9e37c,
        0x9c07c99d7c97a7c9577c9347c9127c8ef7c8cd7c8aa7c8887c8667c8447c8227,
        0xc8017c7df7c7bd7c79c7c77b7c7597c7387c7177c6f67c6d67c6b57c6947c674,
        0x7c6537c6337c6137c5f37c5d37c5b37c5937c5737c5547c5347c5157c4f57c4d,
        0x67c4b77c4987c4797c45a7c43b7c41d7c3fe7c3e07c3c17c3a37c3857c3677c3,
        0x497c32b7c30d7c2ef7c2d27c2b47c2967c2797c25c7c23f7c2217c2047c1e77c,
        0x1ca7c1ae7c1917c1747c1587c13b7c11f7c1037c0e77c0ca7c0ae7c0927c0777,
        0xc05b7c03f7c0237c0087bfec7bfd17bfb67bf9a7bf7f7bf647bf497bf2e7bf13,
        0x7bef97bede7bec37bea97be8e7be747be5a7be407be257be0b7bdf17bdd77bdb,
        0xe7bda47bd8a7bd707bd577bd3d7bd247bd0b7bcf17bcd87bcbf7bca67bc8d7bc,
        0x747bc5b7bc437bc2a7bc117bbf97bbe07bbc87bbaf7bb977bb7f7bb677bb4f7b,
        0xb377bb1f7bb077baef7bad77bac07baa87ba917ba797ba627ba4a7ba337ba1c7,
        0xba057b9ee7b9d77b9c07b9a97b9927b97b7b9657b94e7b9377b9217b90a7b8f4,
        0x7b8de7b8c87b8b17b89b7b8857b86f7b8597b8437b82e7b8187b8027b7ec7b7d,
        0x77b7c17b7ac7b7977b7817b76c7b7577b7427b72d7b7177b7037b6ee7b6d97b6,
        0xc47b6af7b69b7b6867b6717b65d7b6487b6347b6207b60b7b5f77b5e37b5cf7b,
        0x5bb7b5a77b5937b57f7b56b7b5577b5447b5307b51c7b5097b4f57b4e27b4cf7,
        0xb4bb7b4a87b4957b4827b46e7b45b7b4487b4357b4227b4107b3fd7b3ea7b3d7,
        0x7b3c57b3b27b3a07b38d7b37b7b3687b3567b3447b3327b31f7b30d7b2fb7b2e,
        0x97b2d77b2c57b2b37b2a27b2907b27e7b26c7b25b7b2497b2387b2267b2157b2,
        0x047b1f27b1e17b1d07b1bf7b1ae7b19c7b18b7b17a7b16a7b1597b1487b1377b,
        0x1267b1167b1057b0f57b0e47b0d47b0c37b0b37b0a27b0927b0827b0727b0617,
        0xb0517b0417b0317b0217b0117b0027aff27afe27afd27afc37afb37afa37af94,
        0x7af847af757af667af567af477af387af287af197af0a7aefb7aeec7aedd7aec,
        0xe7aebf7aeb07aea17ae937ae847ae757ae677ae587ae497ae3b7ae2d7ae1e7ae,
        0x107ae017adf37ade57add77adc97adba7adac7ad9e7ad907ad827ad757ad677a,
        0xd597ad4b7ad3d7ad307ad227ad157ad077acfa7acec7acdf7acd17acc47acb77,
        0xaca97ac9c7ac8f7ac827ac757ac687ac5b7ac4e7ac417ac347ac277ac1b7ac0e,
        0x7ac017abf47abe87abdb7abcf7abc27abb67aba97ab9d7ab917ab847ab787ab6,
        0xc7ab607ab547ab487ab3c7ab307ab247ab187ab0c7ab007aaf47aae87aadd7aa,
        0xd17aac57aaba7aaae7aaa37aa977aa8c7aa807aa757aa6a7aa5e7aa537aa487a,
        0xa3d7aa327aa277aa1c7aa117aa067a9fb7a9f07a9e57a9da7a9d07a9c57a9ba7,
        0xa9af7a9a57a99a7a9907a9857a97b7a9717a9667a95c7a9527a9477a93d7a933,
        0x7a9297a91f7a9157a90b7a9017a8f77a8ed7a8e37a8d97a8cf7a8c67a8bc7a8b,
        0x27a8a97a89f7a8967a88c7a8837a8797a8707a8667a85d7a8547a84b7a8417a8,
        0x387a82f7a8267a81d7a8147a80b7a8027a7f97a7f07a7e87a7df7a7d67a7cd7a,
        0x7c57a7bc7a7b37a7ab7a7a27a79a7a7917a7897a7817a7787a7707a7687a7607,
        0xa7587a74f7a7477a73f7a7377a72f7a7277a71f7a7187a7107a7087a7007a6f9,
        0x7a6f17a6e97a6e27a6da7a6d37a6cb7a6c47a6bc7a6b57a6ae7a6a67a69f7a69,
        0x87a6917a6897a6827a67b7a6747a66d7a6667a65f7a6597a6527a64b7a6447a6,
        0x3d7a6377a6307a6297a6237a61c7a6167a60f7a6097a6037a5fc7a5f67a5f07a,
        0x5ea7a5e37a5dd7a5d77a5d17a5cb7a5c57a5bf7a5b97a5b37a5ad7a5a87a5a27,
        0xa59c7a5967a5917a58b7a5857a5807a57a7a5757a5707a56a7a5657a55f7a55a,
        0x7a5557a5507a54b7a5467a5407a53b7a5367a5317a52c7a5287a5237a51e7a51,
        0x97a5147a5107a50b7a5067a5027a4fd7a4f97a4f47a4f07a4ec7a4e77a4e37a4,
        0xdf7a4da7a4d67a4d27a4ce7a4ca7a4c67a4c27a4be7a4ba7a4b67a4b27a4af7a,
        0x4ab7a4a77a4a37a4a07a49c7a4997a4957a4927a48e7a48b7a4877a4847a4817,
        0xa47e7a47a7a4777a4747a4717a46e7a46b7a4687a4657a4627a45f7a45d7a45a,
        0x7a4577a4547a4527a44f7a44d7a44a7a4487a4457a4437a4407a43e7a43c7a43,
        0xa7a4377a4357a4337a4317a42f7a42d7a42b7a4297a4277a4267a4247a4227a4,
        0x207a41f7a41d7a41c7a41a7a4197a4177a4167a4147a4137a4127a4117a40f7a,
        0x40e7a40d7a40c7a40b7a40a7a4097a4087a4087a4077a4067a4057a4057a4047,
        0xa4037a4037a4027a4027a4027a4017a4017a4017a4007a4007a4007a4007a400
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 201 240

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
        checkHeight grid (reachTick 201 240) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 201 240 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 201 240 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP201P240
