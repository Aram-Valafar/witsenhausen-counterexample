import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P234

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000827fe827f9827f0827e4827d5827c2827ac827938277682756827338270,
        0xd826e4826b7826888265682622825ea825b08257382534824f3824af82469824,
        0x20823d68238a8233b822eb8229982245821f08219982141820e78208c8203081,
        0xfd281f7381f1481eb381e5181def81d8b81d2781cc281c5d81bf781b9081b298,
        0x1ac181a59819f1819888191f818b68184d817e3817798170f816a58163b815d1,
        0x81567814fd8149381429813c081356812ec812838121a811b181148810df8107,
        0x78100f80fa780f3f80ed880e7180e0b80da480d3e80cd980c7380c0e80baa80b,
        0x4580ae180a7e80a1b809b880956808f48089280831807d08077080710806b080,
        0x651805f28059480536804d88047b8041f803c3803678030b802b080256801fc8,
        0x01a280149800f0800978003f7ffe87ff907ff3a7fee37fe8d7fe387fde27fd8e,
        0x7fd397fce57fc927fc3f7fbec7fb997fb477faf67faa57fa547fa037f9b37f96,
        0x47f9147f8c57f8777f8297f7db7f78d7f7407f6f47f6a77f65b7f6107f5c57f5,
        0x7a7f52f7f4e57f49b7f4527f4087f3c07f3777f32f7f2e77f2a07f2597f2127f,
        0x1cb7f1857f13f7f0fa7f0b47f0707f02b7efe77efa37ef5f7ef1c7eed97ee967,
        0xee547ee117edcf7ed8e7ed4d7ed0c7eccb7ec8b7ec4a7ec0b7ebcb7eb8c7eb4d,
        0x7eb0e7ead07ea917ea537ea167e9d87e99b7e95e7e9227e8e57e8a97e86e7e83,
        0x27e7f77e7bc7e7817e7467e70c7e6d27e6987e65e7e6257e5ec7e5b37e57a7e5,
        0x427e5097e4d27e49a7e4627e42b7e3f47e3bd7e3867e3507e31a7e2e47e2ae7e,
        0x2787e2437e20e7e1d97e1a47e1707e13c7e1087e0d47e0a07e06c7e0397e0067,
        0xdfd37dfa17df6e7df3c7df0a7ded87dea67de747de437de127dde17ddb07dd80,
        0x7dd4f7dd1f7dcef7dcbf7dc8f7dc607dc307dc017dbd27dba37db757db467db1,
        0x87daea7dabc7da8e7da607da337da057d9d87d9ab7d97e7d9527d9257d8f97d8,
        0xcd7d8a17d8757d8497d81d7d7f27d7c77d79c7d7717d7467d71b7d6f17d6c67d,
        0x69c7d6727d6487d61e7d5f57d5cb7d5a27d5787d54f7d5267d4fe7d4d57d4ac7,
        0xd4847d45c7d4347d40c7d3e47d3bc7d3957d36d7d3467d31f7d2f87d2d17d2aa,
        0x7d2837d25d7d2367d2107d1ea7d1c47d19e7d1787d1527d12d7d1077d0e27d0b,
        0xd7d0987d0737d04e7d0297d0057cfe07cfbc7cf987cf747cf507cf2c7cf087ce,
        0xe47cec17ce9d7ce7a7ce577ce347ce117cdee7cdcb7cda87cd867cd637cd417c,
        0xd1f7ccfd7ccdb7ccb97cc977cc757cc547cc327cc117cbf07cbce7cbad7cb8c7,
        0xcb6b7cb4b7cb2a7cb097cae97cac97caa87ca887ca687ca487ca287ca087c9e9,
        0x7c9c97c9a97c98a7c96b7c94b7c92c7c90d7c8ee7c8d07c8b17c8927c8737c85,
        0x57c8377c8187c7fa7c7dc7c7be7c7a07c7827c7647c7477c7297c70b7c6ee7c6,
        0xd17c6b37c6967c6797c65c7c63f7c6227c6067c5e97c5cc7c5b07c5937c5777c,
        0x55b7c53f7c5237c5077c4eb7c4cf7c4b37c4977c47c7c4607c4457c4297c40e7,
        0xc3f37c3d87c3bd7c3a27c3877c36c7c3517c3377c31c7c3017c2e77c2cd7c2b2,
        0x7c2987c27e7c2647c24a7c2307c2167c1fc7c1e37c1c97c1af7c1967c17c7c16,
        0x37c14a7c1317c1187c0fe7c0e57c0cd7c0b47c09b7c0827c06a7c0517c0387c0,
        0x207c0087bfef7bfd77bfbf7bfa77bf8f7bf777bf5f7bf477bf2f7bf187bf007b,
        0xee87bed17beba7bea27be8b7be747be5c7be457be2e7be177be007bde97bdd37,
        0xbdbc7bda57bd8f7bd787bd627bd4b7bd357bd1f7bd087bcf27bcdc7bcc67bcb0,
        0x7bc9a7bc847bc6e7bc597bc437bc2d7bc187bc027bbed7bbd77bbc27bbad7bb9,
        0x87bb837bb6d7bb587bb437bb2e7bb1a7bb057baf07badb7bac77bab27ba9e7ba,
        0x897ba757ba607ba4c7ba387ba247ba107b9fc7b9e87b9d47b9c07b9ac7b9987b,
        0x9847b9717b95d7b9497b9367b9227b90f7b8fc7b8e87b8d57b8c27b8af7b89c7,
        0xb8897b8767b8637b8507b83d7b82a7b8177b8057b7f27b7e07b7cd7b7bb7b7a8,
        0x7b7967b7847b7717b75f7b74d7b73b7b7297b7177b7057b6f37b6e17b6cf7b6b,
        0xe7b6ac7b69a7b6897b6777b6667b6547b6437b6317b6207b60f7b5fe7b5ec7b5,
        0xdb7b5ca7b5b97b5a87b5977b5867b5767b5657b5547b5437b5337b5227b5127b,
        0x5017b4f17b4e07b4d07b4c07b4b07b49f7b48f7b47f7b46f7b45f7b44f7b43f7,
        0xb42f7b41f7b4107b4007b3f07b3e17b3d17b3c17b3b27b3a27b3937b3847b374,
        0x7b3657b3567b3477b3377b3287b3197b30a7b2fb7b2ec7b2dd7b2cf7b2c07b2b,
        0x17b2a27b2947b2857b2767b2687b2597b24b7b23d7b22e7b2207b2127b2037b1,
        0xf57b1e77b1d97b1cb7b1bd7b1af7b1a17b1937b1857b1787b16a7b15c7b14e7b,
        0x1417b1337b1267b1187b10b7b0fd7b0f07b0e37b0d57b0c87b0bb7b0ae7b0a17,
        0xb0937b0867b0797b06c7b0607b0537b0467b0397b02c7b0207b0137b0067affa,
        0x7afed7afe17afd47afc87afbb7afaf7afa37af967af8a7af7e7af727af667af5,
        0xa7af4e7af427af367af2a7af1e7af127af077aefb7aeef7aee37aed87aecc7ae,
        0xc17aeb57aeaa7ae9e7ae937ae887ae7c7ae717ae667ae5b7ae507ae447ae397a,
        0xe2e7ae237ae187ae0d7ae037adf87aded7ade27add87adcd7adc27adb87adad7,
        0xada37ad987ad8e7ad837ad797ad6f7ad647ad5a7ad507ad467ad3c7ad317ad27,
        0x7ad1d7ad137ad097ad007acf67acec7ace27acd87accf7acc57acbb7acb27aca,
        0x87ac9f7ac957ac8c7ac827ac797ac707ac667ac5d7ac547ac4b7ac427ac397ac,
        0x2f7ac267ac1d7ac157ac0c7ac037abfa7abf17abe87abe07abd77abce7abc67a,
        0xbbd7abb57abac7aba47ab9b7ab937ab8a7ab827ab7a7ab727ab697ab617ab597,
        0xab517ab497ab417ab397ab317ab297ab217ab1a7ab127ab0a7ab027aafb7aaf3,
        0x7aaeb7aae47aadc7aad57aacd7aac67aabf7aab77aab07aaa97aaa27aa9a7aa9,
        0x37aa8c7aa857aa7e7aa777aa707aa697aa627aa5b7aa557aa4e7aa477aa407aa,
        0x3a7aa337aa2d7aa267aa207aa197aa137aa0c7aa067aa007a9f97a9f37a9ed7a,
        0x9e77a9e17a9da7a9d47a9ce7a9c87a9c27a9bd7a9b77a9b17a9ab7a9a57a9a07,
        0xa99a7a9947a98f7a9897a9847a97e7a9797a9737a96e7a9687a9637a95e7a959,
        0x7a9537a94e7a9497a9447a93f7a93a7a9357a9307a92b7a9267a9227a91d7a91,
        0x87a9137a90f7a90a7a9067a9017a8fd7a8f87a8f47a8ef7a8eb7a8e77a8e27a8,
        0xde7a8da7a8d67a8d27a8ce7a8ca7a8c67a8c27a8be7a8ba7a8b67a8b27a8ae7a,
        0x8ab7a8a77a8a37a8a07a89c7a8997a8957a8927a88e7a88b7a8877a8847a8817,
        0xa87e7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a8607a85d7a85a,
        0x7a8577a8557a8527a84f7a84d7a84a7a8487a8467a8437a8417a83f7a83c7a83,
        0xa7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8247a8237a8,
        0x217a81f7a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x827ff827fc827f5827ea827dd827cc827b78279f82784827668274482720826f,
        0x8826ce826a08266f8263c82606825cd825928255482513824d18248c82444823,
        0xfb823b08236282313822c28226f8221b821c48216d82114820b98205e8200181,
        0xfa381f4381ee381e8281e2081dbd81d5981cf581c8f81c2a81bc381b5c81af58,
        0x1a8d81a25819bc81954818ea8188181818817ae81744816da81670816068159c,
        0x81532814c88145e813f48138a81321812b78124e811e58117c81113810ab8104,
        0x380fdb80f7380f0c80ea580e3e80dd780d7180d0b80ca680c4180bdc80b7780b,
        0x1380aaf80a4c809e98098780924808c38086180800807a08073f806e08068080,
        0x621805c38056580507804aa8044d803f18039580339802de8028380229801cf8,
        0x01758011c800c38006b800137ffbc7ff657ff0e7feb87fe627fe0d7fdb87fd63,
        0x7fd0f7fcbb7fc687fc157fbc27fb707fb1e7facd7fa7c7fa2b7f9db7f98b7f93,
        0xc7f8ed7f89e7f8507f8027f7b47f7677f71a7f6cd7f6817f6367f5ea7f59f7f5,
        0x547f50a7f4c07f4767f42d7f3e47f39b7f3537f30b7f2c37f27c7f2357f1ee7f,
        0x1a87f1627f11c7f0d77f0927f04d7f0097efc57ef817ef3d7eefa7eeb77ee757,
        0xee327edf07edaf7ed6d7ed2c7eceb7ecab7ec6a7ec2a7ebeb7ebab7eb6c7eb2d,
        0x7eaef7eab07ea727ea357e9f77e9ba7e97d7e9407e9047e8c77e88b7e8507e81,
        0x47e7d97e79e7e7637e7297e6ef7e6b57e67b7e6417e6087e5cf7e5967e55e7e5,
        0x267e4ed7e4b67e47e7e4477e40f7e3d87e3a27e36b7e3357e2ff7e2c97e2937e,
        0x25e7e2297e1f47e1bf7e18a7e1567e1227e0ee7e0ba7e0867e0537e0207dfed7,
        0xdfba7df877df557df237def17debf7de8d7de5c7de2a7ddf97ddc97dd987dd67,
        0x7dd377dd077dcd77dca77dc777dc487dc197dbea7dbbb7db8c7db5d7db2f7db0,
        0x17dad37daa57da777da497da1c7d9ef7d9c27d9957d9687d93b7d90f7d8e37d8,
        0xb77d88b7d85f7d8337d8087d7dc7d7b17d7867d75b7d7307d7067d6db7d6b17d,
        0x6877d65d7d6337d6097d5e07d5b67d58d7d5647d53b7d5127d4e97d4c17d4987,
        0xd4707d4487d4207d3f87d3d07d3a87d3817d3597d3327d30b7d2e47d2bd7d297,
        0x7d2707d2497d2237d1fd7d1d77d1b17d18b7d1657d1407d11a7d0f57d0d07d0a,
        0xa7d0857d0617d03c7d0177cff37cfce7cfaa7cf867cf627cf3e7cf1a7cef67ce,
        0xd37ceaf7ce8c7ce687ce457ce227cdff7cddd7cdba7cd977cd757cd527cd307c,
        0xd0e7ccec7ccca7cca87cc867cc657cc437cc227cc007cbdf7cbbe7cb9d7cb7c7,
        0xcb5b7cb3a7cb1a7caf97cad97cab87ca987ca787ca587ca387ca187c9f87c9d9,
        0x7c9b97c99a7c97a7c95b7c93c7c91d7c8fe7c8df7c8c07c8a17c8837c8647c84,
        0x67c8277c8097c7eb7c7cd7c7af7c7917c7737c7557c7387c71a7c6fd7c6df7c6,
        0xc27c6a57c6887c66b7c64e7c6317c6147c5f77c5db7c5be7c5a27c5857c5697c,
        0x54d7c5317c5157c4f97c4dd7c4c17c4a57c48a7c46e7c4537c4377c41c7c4017,
        0xc3e57c3ca7c3af7c3947c3797c35f7c3447c3297c30f7c2f47c2da7c2bf7c2a5,
        0x7c28b7c2717c2577c23d7c2237c2097c1ef7c1d67c1bc7c1a37c1897c1707c15,
        0x77c13d7c1247c10b7c0f27c0d97c0c07c0a77c08f7c0767c05d7c0457c02c7c0,
        0x147bffb7bfe37bfcb7bfb37bf9b7bf837bf6b7bf537bf3b7bf237bf0c7bef47b,
        0xedd7bec57beae7be967be7f7be687be517be3a7be237be0c7bdf57bdde7bdc77,
        0xbdb17bd9a7bd837bd6d7bd567bd407bd2a7bd137bcfd7bce77bcd17bcbb7bca5,
        0x7bc8f7bc797bc647bc4e7bc387bc237bc0d7bbf87bbe27bbcd7bbb77bba27bb8,
        0xd7bb787bb637bb4e7bb397bb247bb0f7bafa7bae67bad17babc7baa87ba937ba,
        0x7f7ba6b7ba567ba427ba2e7ba1a7ba067b9f27b9de7b9ca7b9b67b9a27b98e7b,
        0x97a7b9677b9537b9407b92c7b9197b9057b8f27b8df7b8cb7b8b87b8a57b8927,
        0xb87f7b86c7b8597b8467b8347b8217b80e7b7fc7b7e97b7d67b7c47b7b17b79f,
        0x7b78d7b77a7b7687b7567b7447b7327b7207b70e7b6fc7b6ea7b6d87b6c67b6b,
        0x57b6a37b6917b6807b66e7b65d7b64b7b63a7b6297b6177b6067b5f57b5e47b5,
        0xd37b5c27b5b17b5a07b58f7b57e7b56d7b55d7b54c7b53b7b52b7b51a7b5097b,
        0x4f97b4e97b4d87b4c87b4b87b4a77b4977b4877b4777b4677b4577b4477b4377,
        0xb4277b4177b4087b3f87b3e87b3d97b3c97b3ba7b3aa7b39b7b38b7b37c7b36d,
        0x7b35d7b34e7b33f7b3307b3217b3127b3037b2f47b2e57b2d67b2c77b2b87b2a,
        0xa7b29b7b28c7b27e7b26f7b2617b2527b2447b2357b2277b2197b20b7b1fc7b1,
        0xee7b1e07b1d27b1c47b1b67b1a87b19a7b18c7b17e7b1717b1637b1557b1487b,
        0x13a7b12c7b11f7b1117b1047b0f77b0e97b0dc7b0cf7b0c17b0b47b0a77b09a7,
        0xb08d7b0807b0737b0667b0597b04c7b03f7b0337b0267b0197b00d7b0007aff3,
        0x7afe77afda7afce7afc27afb57afa97af9d7af907af847af787af6c7af607af5,
        0x47af487af3c7af307af247af187af0c7af017aef57aee97aede7aed27aec67ae,
        0xbb7aeaf7aea47ae997ae8d7ae827ae777ae6b7ae607ae557ae4a7ae3f7ae347a,
        0xe297ae1e7ae137ae087adfd7adf27ade87addd7add27adc87adbd7adb27ada87,
        0xad9d7ad937ad887ad7e7ad747ad697ad5f7ad557ad4b7ad417ad367ad2c7ad22,
        0x7ad187ad0e7ad057acfb7acf17ace77acdd7acd47acca7acc07acb77acad7aca,
        0x37ac9a7ac907ac877ac7e7ac747ac6b7ac627ac597ac4f7ac467ac3d7ac347ac,
        0x2b7ac227ac197ac107ac077abfe7abf57abed7abe47abdb7abd37abca7abc17a,
        0xbb97abb07aba87ab9f7ab977ab8f7ab867ab7e7ab767ab6e7ab657ab5d7ab557,
        0xab4d7ab457ab3d7ab357ab2d7ab257ab1e7ab167ab0e7ab067aaff7aaf77aaef,
        0x7aae87aae07aad97aad17aaca7aac27aabb7aab47aaac7aaa57aa9e7aa977aa9,
        0x07aa897aa827aa7b7aa747aa6d7aa667aa5f7aa587aa517aa4b7aa447aa3d7aa,
        0x377aa307aa297aa237aa1c7aa167aa0f7aa097aa037a9fc7a9f67a9f07a9ea7a,
        0x9e47a9de7a9d77a9d17a9cb7a9c57a9bf7a9ba7a9b47a9ae7a9a87a9a27a99d7,
        0xa9977a9917a98c7a9867a9817a97b7a9767a9707a96b7a9667a9617a95b7a956,
        0x7a9517a94c7a9477a9427a93d7a9387a9337a92e7a9297a9247a91f7a91b7a91,
        0x67a9117a90d7a9087a9037a8ff7a8fa7a8f67a8f17a8ed7a8e97a8e47a8e07a8,
        0xdc7a8d87a8d47a8d07a8cc7a8c87a8c47a8c07a8bc7a8b87a8b47a8b07a8ac7a,
        0x8a97a8a57a8a17a89e7a89a7a8977a8937a8907a88c7a8897a8867a8827a87f7,
        0xa87c7a8797a8767a8737a8707a86d7a86a7a8677a8647a8617a85e7a85b7a859,
        0x7a8567a8537a8517a84e7a84c7a8497a8477a8447a8427a8407a83d7a83b7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8257a8237a8227a8,
        0x207a81e7a81d7a81b7a81a7a8187a8177a8167a8147a8137a8127a8107a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 234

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
        checkHeight grid (reachTick 202 234) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 234 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 234 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P234
