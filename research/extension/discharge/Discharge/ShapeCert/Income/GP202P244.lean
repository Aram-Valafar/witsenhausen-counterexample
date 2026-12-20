import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ff884fe184fba84f8584f4084eef84e8e84e2284da984d2484c9484bf,
        0xb84b5884aad849f98493f8487e847b8846ec8461c845498447284399842bd841,
        0xdf841008402083f3f83e5e83d7c83c9b83bba83ada839fb8391c8383e8376283,
        0x687835ad834d5833fe833298325683184830b482fe682f1a82e4f82d8782cc08,
        0x2bfb82b3882a77829b7828fa8283e82784826cd8261682562824b0823ff82350,
        0x822a2821f78214d820a581ffe81f5981eb681e1481d7481cd581c3881b9c81b0,
        0x281a69819d28193c818a88181581783816f381663815d681549814be81434813,
        0xab813248129d8121881194811118108f8100f80f8f80f1180e9380e1780d9b80,
        0xd2180ca780c2f80bb880b4180acc80a57809e380970808ff8088e8081d807ae8,
        0x0740806d280665805f98058e80524804ba80451803e9803828031b802b580250,
        0x801ec8018880125800c380061800007ffa07ff407fee17fe837fe257fdc87fd6,
        0xb7fd0f7fcb47fc597fbff7fba57fb4c7faf47fa9c7fa447f9ee7f9977f9427f8,
        0xec7f8987f8437f7f07f79d7f74a7f6f87f6a67f6557f6047f5b47f5647f5157f,
        0x4c67f4787f42a7f3dc7f38f7f3427f2f67f2aa7f25f7f2147f1ca7f17f7f1367,
        0xf0ec7f0a37f05b7f0137efcb7ef847ef3d7eef67eeb07ee6a7ee247eddf7ed9a,
        0x7ed567ed127ecce7ec8b7ec487ec057ebc27eb807eb3f7eafd7eabc7ea7b7ea3,
        0xb7e9fb7e9bb7e97b7e93c7e8fd7e8bf7e8807e8427e8057e7c77e78a7e74d7e7,
        0x117e6d47e6987e65d7e6217e5e67e5ab7e5717e5367e4fc7e4c27e4897e44f7e,
        0x4167e3dd7e3a57e36d7e3347e2fd7e2c57e28e7e2577e2207e1e97e1b37e17d7,
        0xe1477e1117e0dc7e0a67e0717e03c7e0087dfd47df9f7df6b7df387df047ded1,
        0x7de9e7de6b7de387de067ddd47dda27dd707dd3e7dd0d7dcdc7dcab7dc7a7dc4,
        0x97dc197dbe87dbb87db887db597db297dafa7dacb7da9c7da6d7da3e7da107d9,
        0xe27d9b47d9867d9587d92b7d8fd7d8d07d8a37d8767d8497d81d7d7f07d7c47d,
        0x7987d76c7d7417d7157d6ea7d6bf7d6937d6697d63e7d6137d5e97d5be7d5947,
        0xd56a7d5407d5177d4ed7d4c47d49b7d4727d4497d4207d3f77d3cf7d3a67d37e,
        0x7d3567d32e7d3067d2de7d2b77d28f7d2687d2417d21a7d1f37d1cd7d1a67d17,
        0xf7d1597d1337d10d7d0e77d0c17d09b7d0767d0507d02b7d0067cfe17cfbc7cf,
        0x977cf727cf4e7cf297cf057cee17cebd7ce997ce757ce517ce2e7ce0a7cde77c,
        0xdc37cda07cd7d7cd5a7cd377cd157ccf27ccd07ccad7cc8b7cc697cc477cc257,
        0xcc037cbe17cbc07cb9e7cb7d7cb5b7cb3a7cb197caf87cad77cab77ca967ca75,
        0x7ca557ca347ca147c9f47c9d47c9b47c9947c9747c9557c9357c9167c8f67c8d,
        0x77c8b87c8997c87a7c85b7c83c7c81d7c7ff7c7e07c7c27c7a37c7857c7677c7,
        0x497c72b7c70d7c6ef7c6d27c6b47c6967c6797c65c7c63e7c6217c6047c5e77c,
        0x5ca7c5ad7c5917c5747c5577c53b7c51f7c5027c4e67c4ca7c4ae7c4927c4767,
        0xc45a7c43e7c4237c4077c3ec7c3d07c3b57c39a7c37e7c3637c3487c32d7c313,
        0x7c2f87c2dd7c2c27c2a87c28d7c2737c2597c23e7c2247c20a7c1f07c1d67c1b,
        0xc7c1a37c1897c16f7c1567c13c7c1237c1097c0f07c0d77c0be7c0a57c08c7c0,
        0x737c05a7c0417c0297c0107bff77bfdf7bfc67bfae7bf967bf7e7bf657bf4d7b,
        0xf357bf1d7bf057beee7bed67bebe7bea77be8f7be787be607be497be327be1a7,
        0xbe037bdec7bdd57bdbe7bda77bd917bd7a7bd637bd4d7bd367bd1f7bd097bcf3,
        0x7bcdc7bcc67bcb07bc9a7bc847bc6e7bc587bc427bc2c7bc167bc017bbeb7bbd,
        0x57bbc07bbab7bb957bb807bb6b7bb557bb407bb2b7bb167bb017baec7bad77ba,
        0xc37baae7ba997ba857ba707ba5b7ba477ba337ba1e7ba0a7b9f67b9e27b9ce7b,
        0x9ba7b9a67b9927b97e7b96a7b9567b9427b92f7b91b7b9087b8f47b8e17b8cd7,
        0xb8ba7b8a77b8937b8807b86d7b85a7b8477b8347b8217b80e7b7fc7b7e97b7d6,
        0x7b7c47b7b17b79f7b78c7b77a7b7677b7557b7437b7317b71e7b70c7b6fa7b6e,
        0x87b6d67b6c47b6b27b6a17b68f7b67d7b66c7b65a7b6487b6377b6267b6147b6,
        0x037b5f17b5e07b5cf7b5be7b5ad7b59c7b58b7b57a7b5697b5587b5477b5367b,
        0x5267b5157b5047b4f47b4e37b4d37b4c37b4b27b4a27b4927b4817b4717b4617,
        0xb4517b4417b4317b4217b4117b4017b3f17b3e27b3d27b3c27b3b37b3a37b394,
        0x7b3847b3757b3657b3567b3477b3377b3287b3197b30a7b2fb7b2ec7b2dd7b2c,
        0xe7b2bf7b2b07b2a17b2937b2847b2757b2677b2587b2497b23b7b22d7b21e7b2,
        0x107b2017b1f37b1e57b1d77b1c97b1bb7b1ac7b19e7b1917b1837b1757b1677b,
        0x1597b14b7b13e7b1307b1227b1157b1077b0fa7b0ec7b0df7b0d27b0c47b0b77,
        0xb0aa7b09d7b08f7b0827b0757b0687b05b7b04e7b0417b0357b0287b01b7b00e,
        0x7b0027aff57afe87afdc7afcf7afc37afb67afaa7af9e7af917af857af797af6,
        0xd7af607af547af487af3c7af307af247af187af0c7af017aef57aee97aedd7ae,
        0xd27aec67aebb7aeaf7aea37ae987ae8d7ae817ae767ae6b7ae5f7ae547ae497a,
        0xe3e7ae337ae287ae1d7ae127ae077adfc7adf17ade67addb7add17adc67adbb7,
        0xadb17ada67ad9b7ad917ad867ad7c7ad727ad677ad5d7ad537ad487ad3e7ad34,
        0x7ad2a7ad207ad167ad0c7ad027acf87acee7ace47acda7acd17acc77acbd7acb,
        0x47acaa7aca07ac977ac8d7ac847ac7a7ac717ac687ac5e7ac557ac4c7ac437ac,
        0x3a7ac307ac277ac1e7ac157ac0c7ac037abfb7abf27abe97abe07abd77abcf7a,
        0xbc67abbd7abb57abac7aba47ab9b7ab937ab8b7ab827ab7a7ab727ab697ab617,
        0xab597ab517ab497ab417ab397ab317ab297ab217ab197ab117ab0a7ab027aafa,
        0x7aaf27aaeb7aae37aadc7aad47aacd7aac57aabe7aab67aaaf7aaa87aaa17aa9,
        0x97aa927aa8b7aa847aa7d7aa767aa6f7aa687aa617aa5a7aa537aa4d7aa467aa,
        0x3f7aa387aa327aa2b7aa257aa1e7aa187aa117aa0b7aa047a9fe7a9f87a9f17a,
        0x9eb7a9e57a9df7a9d97a9d37a9cd7a9c77a9c17a9bb7a9b57a9af7a9a97a9a37,
        0xa99e7a9987a9927a98d7a9877a9827a97c7a9777a9717a96c7a9667a9617a95c,
        0x7a9577a9517a94c7a9477a9427a93d7a9387a9337a92e7a9297a9247a91f7a91,
        0xb7a9167a9117a90d7a9087a9037a8ff7a8fa7a8f67a8f17a8ed7a8e97a8e47a8,
        0xe07a8dc7a8d87a8d47a8cf7a8cb7a8c77a8c37a8bf7a8bb7a8b87a8b47a8b07a,
        0x8ac7a8a87a8a57a8a17a89d7a89a7a8967a8937a88f7a88c7a8897a8857a8827,
        0xa87f7a87c7a8787a8757a8727a86f7a86c7a8697a8667a8637a8607a85e7a85b,
        0x7a8587a8557a8537a8507a84e7a84b7a8497a8467a8447a8417a83f7a83d7a83,
        0xb7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a8207a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84ffc84fed84fce84f9f84f6284f1784ebe84e5884de584d6684cdc84c4784ba,
        0x984b0284a528499b848dd8481a8475184683845b2844dd844058432a8424d841,
        0x6f8408f83faf83ecd83dec83d0b83c2a83b4983a698398a838ac837cf836f383,
        0x619835408346983393832bf831ec8311b8304c82f7f82eb482dea82d2282c5d8,
        0x2b9982ad782a16829588289b827e18272882671825bc8250882457823a7822f9,
        0x8224c821a1820f88205181fab81f0781e6481dc381d2481c8681bea81b4f81ab,
        0x581a1d81987818f28185e817cb8173a816ab8161c8158f8150381479813ef813,
        0x67812e08125a811d681152810d08104f80fcf80f5080ed280e5580dd980d5e80,
        0xce480c6b80bf380b7c80b0680a9180a1d809aa80937808c680855807e6807778,
        0x07098069c8062f805c480559804ef804868041d803b58034e802e8802838021e,
        0x801ba80156800f480092800307ffd07ff707ff107feb27fe537fdf67fd997fd3,
        0xd7fce17fc867fc2c7fbd27fb797fb207fac87fa707fa197f9c27f96c7f9177f8,
        0xc27f86d7f81a7f7c67f7737f7217f6cf7f67d7f62c7f5dc7f58c7f53c7f4ed7f,
        0x49f7f4517f4037f3b57f3697f31c7f2d07f2857f2397f1ef7f1a47f15a7f1117,
        0xf0c87f07f7f0377efef7efa77ef607ef197eed37ee8d7ee477ee027edbd7ed78,
        0x7ed347ecf07ecac7ec697ec267ebe47eba17eb5f7eb1e7eadd7ea9c7ea5b7ea1,
        0xb7e9db7e99b7e95c7e91d7e8de7e8a07e8617e8237e7e67e7a97e76c7e72f7e6,
        0xf37e6b67e67b7e63f7e6047e5c97e58e7e5537e5197e4df7e4a57e46c7e4337e,
        0x3fa7e3c17e3897e3507e3187e2e17e2a97e2727e23b7e2047e1ce7e1987e1627,
        0xe12c7e0f67e0c17e08c7e0577e0227dfee7dfb97df857df527df1e7deeb7deb7,
        0x7de847de527de1f7dded7ddbb7dd897dd577dd267dcf47dcc37dc927dc617dc3,
        0x17dc007dbd07dba07db717db417db127dae27dab37da847da567da277d9f97d9,
        0xcb7d99d7d96f7d9417d9147d8e77d8b97d88c7d8607d8337d8077d7da7d7ae7d,
        0x7827d7577d72b7d6ff7d6d47d6a97d67e7d6537d6287d5fe7d5d47d5a97d57f7,
        0xd5557d52c7d5027d4d97d4af7d4867d45d7d4347d40b7d3e37d3ba7d3927d36a,
        0x7d3427d31a7d2f27d2cb7d2a37d27c7d2557d22e7d2077d1e07d1b97d1937d16,
        0xc7d1467d1207d0fa7d0d47d0ae7d0897d0637d03e7d0187cff37cfce7cfa97cf,
        0x857cf607cf3c7cf177cef37cecf7ceab7ce877ce637ce3f7ce1c7cdf87cdd57c,
        0xdb27cd8f7cd6c7cd497cd267cd037cce17ccbe7cc9c7cc7a7cc587cc367cc147,
        0xcbf27cbd07cbaf7cb8d7cb6c7cb4b7cb2a7cb097cae87cac77caa67ca867ca65,
        0x7ca457ca247ca047c9e47c9c47c9a47c9847c9657c9457c9257c9067c8e77c8c,
        0x77c8a87c8897c86a7c84b7c82d7c80e7c7ef7c7d17c7b37c7947c7767c7587c7,
        0x3a7c71c7c6fe7c6e07c6c37c6a57c6887c66a7c64d7c6307c6137c5f67c5d97c,
        0x5bc7c59f7c5827c5667c5497c52d7c5107c4f47c4d87c4bc7c4a07c4847c4687,
        0xc44c7c4317c4157c3f97c3de7c3c37c3a77c38c7c3717c3567c33b7c3207c305,
        0x7c2ea7c2d07c2b57c29b7c2807c2667c24c7c2317c2177c1fd7c1e37c1c97c1a,
        0xf7c1967c17c7c1627c1497c12f7c1167c0fd7c0e47c0ca7c0b17c0987c07f7c0,
        0x667c04e7c0357c01c7c0047bfeb7bfd37bfba7bfa27bf8a7bf717bf597bf417b,
        0xf297bf117befa7bee27beca7beb27be9b7be837be6c7be557be3d7be267be0f7,
        0xbdf87bde17bdca7bdb37bd9c7bd857bd6e7bd587bd417bd2b7bd147bcfe7bce7,
        0x7bcd17bcbb7bca57bc8f7bc797bc637bc4d7bc377bc217bc0c7bbf67bbe07bbc,
        0xb7bbb57bba07bb8a7bb757bb607bb4b7bb367bb217bb0c7baf77bae27bacd7ba,
        0xb87baa37ba8f7ba7a7ba667ba517ba3d7ba287ba147ba007b9ec7b9d87b9c47b,
        0x9b07b99c7b9887b9747b9607b94c7b9397b9257b9117b8fe7b8ea7b8d77b8c47,
        0xb8b07b89d7b88a7b8777b8647b8517b83e7b82b7b8187b8057b7f27b7e07b7cd,
        0x7b7ba7b7a87b7957b7837b7707b75e7b74c7b73a7b7277b7157b7037b6f17b6d,
        0xf7b6cd7b6bb7b6aa7b6987b6867b6747b6637b6517b6407b62e7b61d7b60b7b5,
        0xfa7b5e97b5d87b5c67b5b57b5a47b5937b5827b5717b5607b5507b53f7b52e7b,
        0x51d7b50d7b4fc7b4ec7b4db7b4cb7b4ba7b4aa7b49a7b4897b4797b4697b4597,
        0xb4497b4397b4297b4197b4097b3f97b3e97b3da7b3ca7b3ba7b3ab7b39b7b38c,
        0x7b37c7b36d7b35e7b34e7b33f7b3307b3217b3117b3027b2f37b2e47b2d57b2c,
        0x67b2b87b2a97b29a7b28b7b27c7b26e7b25f7b2517b2427b2347b2257b2177b2,
        0x097b1fa7b1ec7b1de7b1d07b1c27b1b47b1a57b1987b18a7b17c7b16e7b1607b,
        0x1527b1457b1377b1297b11c7b10e7b1017b0f37b0e67b0d87b0cb7b0be7b0b07,
        0xb0a37b0967b0897b07c7b06f7b0627b0557b0487b03b7b02e7b0217b0157b008,
        0x7affb7afef7afe27afd57afc97afbd7afb07afa47af977af8b7af7f7af737af6,
        0x67af5a7af4e7af427af367af2a7af1e7af127af077aefb7aeef7aee37aed87ae,
        0xcc7aec07aeb57aea97ae9e7ae927ae877ae7c7ae707ae657ae5a7ae4e7ae437a,
        0xe387ae2d7ae227ae177ae0c7ae017adf67adeb7ade17add67adcb7adc07adb67,
        0xadab7ada17ad967ad8c7ad817ad777ad6c7ad627ad587ad4e7ad437ad397ad2f,
        0x7ad257ad1b7ad117ad077acfd7acf37ace97acdf7acd67accc7acc27acb87aca,
        0xf7aca57ac9c7ac927ac897ac7f7ac767ac6c7ac637ac5a7ac517ac477ac3e7ac,
        0x357ac2c7ac237ac1a7ac117ac087abff7abf67abed7abe57abdc7abd37abca7a,
        0xbc27abb97abb17aba87aba07ab977ab8f7ab867ab7e7ab767ab6e7ab657ab5d7,
        0xab557ab4d7ab457ab3d7ab357ab2d7ab257ab1d7ab157ab0d7ab067aafe7aaf6,
        0x7aaef7aae77aadf7aad87aad07aac97aac17aaba7aab37aaab7aaa47aa9d7aa9,
        0x67aa8f7aa877aa807aa797aa727aa6b7aa647aa5e7aa577aa507aa497aa427aa,
        0x3c7aa357aa2e7aa287aa217aa1b7aa147aa0e7aa077aa017a9fb7a9f47a9ee7a,
        0x9e87a9e27a9dc7a9d67a9d07a9ca7a9c47a9be7a9b87a9b27a9ac7a9a67a9a07,
        0xa99b7a9957a98f7a98a7a9847a97f7a9797a9747a96e7a9697a9647a95e7a959,
        0x7a9547a94f7a94a7a9457a93f7a93a7a9357a9307a92c7a9277a9227a91d7a91,
        0x87a9147a90f7a90a7a9067a9017a8fd7a8f87a8f47a8ef7a8eb7a8e77a8e27a8,
        0xde7a8da7a8d67a8d17a8cd7a8c97a8c57a8c17a8bd7a8b97a8b67a8b27a8ae7a,
        0x8aa7a8a77a8a37a89f7a89c7a8987a8957a8917a88e7a88a7a8877a8847a8807,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85c7a85a,
        0x7a8577a8547a8517a84f7a84c7a84a7a8477a8457a8437a8407a83e7a83c7a83,
        0x97a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8267a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 244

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
        checkHeight grid (reachTick 202 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P244
