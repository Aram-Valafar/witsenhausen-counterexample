import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P252

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000086fe586f9586f1286e5f86d7f86c7c86b5286a0d868b08673d865bb8642,
        0xf86299860fd85f5d85dbd85c1d85a80858e58574e855bc85430852a98512784f,
        0xad84e3984cca84b6384a01848a68475284604844bc8437b8423e8410883fd783,
        0xeac83d8783c6683b4a83a3383922838158370c83608835098340d83315832218,
        0x31328304682f5e82e7982d9782cb982bde82b0782a328296182892827c7826fe,
        0x8263882574824b3823f5823398227f821c8821138206081fb081f0281e5581da,
        0xb81d0381c5d81bb881b1681a75819d6819398189e818048176c816d681641815,
        0xad8151c8148b813fc8136f812e381258811cf81147810c08103b80fb780f3480,
        0xeb280e3280db280d3480cb780c3b80bc080b4780ace80a56809df8096a808f58,
        0x08818080f8079d8072c806bc8064d805df80572805058049a8042f803c58035c,
        0x802f38028c80225801bf8015a800f5800918002e7ffcc7ff6a7ff097fea97fe4,
        0xa7fdeb7fd8c7fd2f7fcd27fc757fc1a7fbbe7fb647fb0a7fab17fa587fa007f9,
        0xa87f9517f8fb7f8a57f8507f7fb7f7a67f7537f6ff7f6ad7f65a7f6097f5b77f,
        0x5677f5177f4c77f4777f4297f3da7f38c7f33f7f2f27f2a57f2597f20d7f1c27,
        0xf1777f12d7f0e37f0997f0507f0077efbf7ef777ef2f7eee87eea17ee5b7ee15,
        0x7edcf7ed8a7ed457ed007ecbc7ec787ec357ebf17ebae7eb6c7eb2a7eae87eaa,
        0x67ea657ea247e9e47e9a47e9647e9247e8e57e8a67e8677e8297e7eb7e7ad7e7,
        0x707e7337e6f67e6b97e67d7e6417e6057e5ca7e58f7e5547e5197e4df7e4a57e,
        0x46b7e4317e3f87e3bf7e3867e34e7e3157e2dd7e2a67e26e7e2377e2007e1c97,
        0xe1927e15c7e1267e0f07e0ba7e0857e0507e01b7dfe67dfb27df7e7df497df16,
        0x7dee27deaf7de7b7de487de167dde37ddb17dd7f7dd4d7dd1b7dce97dcb87dc8,
        0x77dc567dc257dbf57dbc47db947db647db357db057dad67daa67da777da487da,
        0x1a7d9eb7d9bd7d98f7d9617d9337d9067d8d87d8ab7d87e7d8517d8247d7f87d,
        0x7cb7d79f7d7737d7477d71b7d6f07d6c47d6997d66e7d6437d6187d5ee7d5c37,
        0xd5997d56f7d5457d51b7d4f17d4c77d49e7d4757d44c7d4237d3fa7d3d17d3a9,
        0x7d3807d3587d3307d3087d2e07d2b87d2917d26a7d2427d21b7d1f47d1cd7d1a,
        0x77d1807d1597d1337d10d7d0e77d0c17d09b7d0757d0507d02a7d0057cfe07cf,
        0xbb7cf967cf717cf4c7cf287cf037cedf7cebb7ce977ce737ce4f7ce2b7ce087c,
        0xde47cdc17cd9e7cd7b7cd587cd357cd127ccef7cccd7ccaa7cc887cc657cc437,
        0xcc217cbff7cbde7cbbc7cb9a7cb797cb587cb367cb157caf47cad37cab27ca91,
        0x7ca717ca507ca307ca107c9ef7c9cf7c9af7c98f7c96f7c9507c9307c9107c8f,
        0x17c8d27c8b27c8937c8747c8557c8367c8187c7f97c7da7c7bc7c79d7c77f7c7,
        0x617c7437c7257c7077c6e97c6cb7c6ae7c6907c6737c6557c6387c61b7c5fe7c,
        0x5e07c5c47c5a77c58a7c56d7c5517c5347c5187c4fb7c4df7c4c37c4a77c48b7,
        0xc46f7c4537c4377c41b7c4007c3e47c3c97c3ad7c3927c3777c35c7c3417c326,
        0x7c30b7c2f07c2d57c2bb7c2a07c2867c26b7c2517c2367c21c7c2027c1e87c1c,
        0xe7c1b47c19a7c1817c1677c14d7c1347c11a7c1017c0e87c0cf7c0b57c09c7c0,
        0x837c06a7c0527c0397c0207c0077bfef7bfd67bfbe7bfa57bf8d7bf757bf5d7b,
        0xf457bf2d7bf157befd7bee57becd7beb57be9e7be867be6f7be577be407be297,
        0xbe117bdfa7bde37bdcc7bdb57bd9e7bd887bd717bd5a7bd437bd2d7bd167bd00,
        0x7bcea7bcd37bcbd7bca77bc917bc7b7bc657bc4f7bc397bc237bc0d7bbf77bbe,
        0x27bbcc7bbb77bba17bb8c7bb767bb617bb4c7bb377bb227bb0d7baf87bae37ba,
        0xce7bab97baa47ba907ba7b7ba677ba527ba3e7ba297ba157ba017b9ec7b9d87b,
        0x9c47b9b07b99c7b9887b9747b9607b94d7b9397b9257b9127b8fe7b8eb7b8d77,
        0xb8c47b8b07b89d7b88a7b8777b8647b8517b83e7b82b7b8187b8057b7f27b7df,
        0x7b7cd7b7ba7b7a87b7957b7837b7707b75e7b74b7b7397b7277b7157b7037b6f,
        0x17b6df7b6cd7b6bb7b6a97b6977b6857b6747b6627b6507b63f7b62d7b61c7b6,
        0x0b7b5f97b5e87b5d77b5c67b5b47b5a37b5927b5817b5707b55f7b54f7b53e7b,
        0x52d7b51c7b50c7b4fb7b4ea7b4da7b4c97b4b97b4a97b4987b4887b4787b4687,
        0xb4587b4487b4377b4277b4187b4087b3f87b3e87b3d87b3c97b3b97b3a97b39a,
        0x7b38a7b37b7b36b7b35c7b34d7b33d7b32e7b31f7b3107b3017b2f27b2e37b2d,
        0x47b2c57b2b67b2a77b2987b2897b27b7b26c7b25d7b24f7b2407b2327b2237b2,
        0x157b2077b1f87b1ea7b1dc7b1ce7b1c07b1b27b1a37b1957b1887b17a7b16c7b,
        0x15e7b1507b1427b1357b1277b1197b10c7b0fe7b0f17b0e37b0d67b0c97b0bb7,
        0xb0ae7b0a17b0947b0877b07a7b06c7b05f7b0537b0467b0397b02c7b01f7b012,
        0x7b0067aff97afec7afe07afd37afc77afba7afae7afa17af957af897af7c7af7,
        0x07af647af587af4c7af407af347af287af1c7af107af047aef87aeed7aee17ae,
        0xd57aec97aebe7aeb27aea77ae9b7ae907ae847ae797ae6e7ae627ae577ae4c7a,
        0xe417ae367ae2b7ae207ae157ae0a7adff7adf47ade97adde7add37adc97adbe7,
        0xadb37ada97ad9e7ad947ad897ad7f7ad747ad6a7ad607ad557ad4b7ad417ad37,
        0x7ad2c7ad227ad187ad0e7ad047acfa7acf07ace77acdd7acd37acc97acbf7acb,
        0x67acac7aca37ac997ac8f7ac867ac7d7ac737ac6a7ac607ac577ac4e7ac457ac,
        0x3c7ac327ac297ac207ac177ac0e7ac057abfc7abf47abeb7abe27abd97abd17a,
        0xbc87abbf7abb77abae7aba67ab9d7ab957ab8c7ab847ab7c7ab737ab6b7ab637,
        0xab5b7ab527ab4a7ab427ab3a7ab327ab2a7ab227ab1b7ab137ab0b7ab037aafb,
        0x7aaf47aaec7aae57aadd7aad57aace7aac67aabf7aab87aab07aaa97aaa27aa9,
        0xb7aa937aa8c7aa857aa7e7aa777aa707aa697aa627aa5b7aa547aa4e7aa477aa,
        0x407aa397aa337aa2c7aa267aa1f7aa187aa127aa0c7aa057a9ff7a9f97a9f27a,
        0x9ec7a9e67a9e07a9d97a9d37a9cd7a9c77a9c17a9bb7a9b67a9b07a9aa7a9a47,
        0xa99e7a9997a9937a98d7a9887a9827a97d7a9777a9727a96c7a9677a9627a95c,
        0x7a9577a9527a94d7a9487a9437a93d7a9387a9337a92f7a92a7a9257a9207a91,
        0xb7a9167a9127a90d7a9087a9047a8ff7a8fb7a8f67a8f27a8ed7a8e97a8e57a8,
        0xe07a8dc7a8d87a8d47a8d07a8cc7a8c87a8c47a8c07a8bc7a8b87a8b47a8b07a,
        0x8ac7a8a97a8a57a8a17a89e7a89a7a8977a8937a8907a88c7a8897a8867a8827,
        0xa87f7a87c7a8797a8757a8727a86f7a86c7a8697a8667a8637a8617a85e7a85b,
        0x7a8587a8567a8537a8507a84e7a84b7a8497a8467a8447a8427a83f7a83d7a83,
        0xb7a8387a8367a8347a8327a8307a82e7a82c7a82a7a8287a8267a8257a8237a8,
        0x217a8207a81e7a81c7a81b7a8197a8187a8167a8157a8147a8127a8117a8107a,
        0x80f7a80e7a80d7a80c7a80b7a80a7a8097a8087a8077a8067a8067a8057a8047,
        0xa8047a8037a8037a8027a8027a8017a8017a8017a8017a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x86ff386fbd86f5386eb886dee86cfc86be586aad8695c867f486679864f28636,
        0x1861c88602985e8985ce985b4b859af8581685682854f38536a851e58506784e,
        0xf084d7f84c1484ab084952847fa846a98455e84419842da841a18406e83f4083,
        0xe1883cf583bd683abd839a98389a8378f83689835878348a833908329a831a98,
        0x30bb82fd182eea82e0782d2782c4b82b7282a9c829c9828f98282c827618269a,
        0x825d5825138245382396822db822238216d820b98200881f5881eab81e0081d5,
        0x781caf81c0a81b6781ac581a2581987818eb81851817b8817208168b815f7815,
        0x64814d381443813b5813298129d812138118b811038107d80ff980f7580ef380,
        0xe7280df280d7380cf580c7980bfd80b8380b0a80a9280a1b809a48092f808bb8,
        0x0848807d680764806f48068480616805a88053b804cf80464803fa8039080327,
        0x802bf80258801f28018c80127800c3800607fffd7ff9b7ff3a7fed97fe797fe1,
        0xa7fdbb7fd5d7fd007fca37fc477fbec7fb917fb377fadd7fa847fa2c7f9d47f9,
        0x7d7f9267f8d07f87a7f8257f7d07f77c7f7297f6d67f6837f6317f5e07f58f7f,
        0x53f7f4ef7f49f7f4507f4017f3b37f3657f3187f2cb7f27f7f2337f1e87f19d7,
        0xf1527f1087f0be7f0757f02c7efe37ef9b7ef537ef0c7eec57ee7e7ee387edf2,
        0x7edac7ed677ed227ecde7ec9a7ec567ec137ebd07eb8d7eb4b7eb097eac77ea8,
        0x67ea457ea047e9c47e9847e9447e9057e8c57e8877e8487e80a7e7cc7e78f7e7,
        0x517e7147e6d87e69b7e65f7e6237e5e77e5ac7e5717e5367e4fc7e4c27e4887e,
        0x44e7e4157e3db7e3a37e36a7e3327e2f97e2c17e28a7e2527e21b7e1e47e1ae7,
        0xe1777e1417e10b7e0d57e0a07e06a7e0357e0017dfcc7df987df637df307defc,
        0x7dec87de957de627de2f7ddfc7ddca7dd987dd667dd347dd027dcd17dca07dc6,
        0xe7dc3e7dc0d7dbdd7dbac7db7c7db4c7db1d7daed7dabe7da8f7da607da317da,
        0x037d9d47d9a67d9787d94a7d91c7d8ef7d8c17d8947d8677d83a7d80e7d7e17d,
        0x7b57d7897d75d7d7317d7057d6da7d6af7d6837d6587d62e7d6037d5d87d5ae7,
        0xd5847d55a7d5307d5067d4dc7d4b37d4897d4607d4377d40e7d3e67d3bd7d394,
        0x7d36c7d3447d31c7d2f47d2cc7d2a57d27d7d2567d22f7d2087d1e17d1ba7d19,
        0x37d16d7d1467d1207d0fa7d0d47d0ae7d0887d0637d03d7d0187cff37cfcd7cf,
        0xa87cf847cf5f7cf3a7cf167cef17cecd7cea97ce857ce617ce3d7ce1a7cdf67c,
        0xdd37cdaf7cd8c7cd697cd467cd237cd007ccde7ccbb7cc997cc777cc547cc327,
        0xcc107cbef7cbcd7cbab7cb8a7cb687cb477cb267cb057cae47cac37caa27ca81,
        0x7ca617ca407ca207c9ff7c9df7c9bf7c99f7c97f7c95f7c9407c9207c9017c8e,
        0x17c8c27c8a37c8847c8657c8467c8277c8087c7ea7c7cb7c7ad7c78e7c7707c7,
        0x527c7347c7167c6f87c6da7c6bc7c69f7c6817c6647c6477c6297c60c7c5ef7c,
        0x5d27c5b57c5987c57b7c55f7c5427c5267c5097c4ed7c4d17c4b57c4997c47d7,
        0xc4617c4457c4297c40e7c3f27c3d67c3bb7c3a07c3847c3697c34e7c3337c318,
        0x7c2fd7c2e37c2c87c2ad7c2937c2787c25e7c2447c2297c20f7c1f57c1db7c1c,
        0x17c1a77c18e7c1747c15a7c1417c1277c10e7c0f47c0db7c0c27c0a97c0907c0,
        0x777c05e7c0457c02c7c0147bffb7bfe27bfca7bfb27bf997bf817bf697bf517b,
        0xf397bf217bf097bef17bed97bec17beaa7be927be7b7be637be4c7be347be1d7,
        0xbe067bdef7bdd87bdc17bdaa7bd937bd7c7bd657bd4f7bd387bd227bd0b7bcf5,
        0x7bcde7bcc87bcb27bc9c7bc867bc707bc5a7bc447bc2e7bc187bc027bbed7bbd,
        0x77bbc17bbac7bb977bb817bb6c7bb577bb417bb2c7bb177bb027baed7bad87ba,
        0xc47baaf7ba9a7ba857ba717ba5c7ba487ba337ba1f7ba0b7b9f67b9e27b9ce7b,
        0x9ba7b9a67b9927b97e7b96a7b9577b9437b92f7b91b7b9087b8f47b8e17b8cd7,
        0xb8ba7b8a77b8947b8807b86d7b85a7b8477b8347b8217b80e7b7fc7b7e97b7d6,
        0x7b7c37b7b17b79e7b78c7b7797b7677b7557b7427b7307b71e7b70c7b6fa7b6e,
        0x87b6d67b6c47b6b27b6a07b68e7b67d7b66b7b6597b6487b6367b6257b6137b6,
        0x027b5f17b5df7b5ce7b5bd7b5ac7b59b7b58a7b5797b5687b5577b5467b5357b,
        0x5257b5147b5037b4f37b4e27b4d27b4c17b4b17b4a17b4907b4807b4707b4607,
        0xb4507b43f7b42f7b4207b4107b4007b3f07b3e07b3d07b3c17b3b17b3a27b392,
        0x7b3827b3737b3647b3547b3457b3367b3267b3177b3087b2f97b2ea7b2db7b2c,
        0xc7b2bd7b2ae7b2a07b2917b2827b2737b2657b2567b2487b2397b22b7b21c7b2,
        0x0e7b2007b1f17b1e37b1d57b1c77b1b97b1aa7b19c7b18f7b1817b1737b1657b,
        0x1577b1497b13c7b12e7b1207b1137b1057b0f87b0ea7b0dd7b0cf7b0c27b0b57,
        0xb0a87b09a7b08d7b0807b0737b0667b0597b04c7b03f7b0327b0257b0197b00c,
        0x7afff7aff37afe67afd97afcd7afc07afb47afa87af9b7af8f7af837af767af6,
        0xa7af5e7af527af467af3a7af2e7af227af167af0a7aefe7aef27aee77aedb7ae,
        0xcf7aec47aeb87aead7aea17ae967ae8a7ae7f7ae737ae687ae5d7ae527ae467a,
        0xe3b7ae307ae257ae1a7ae0f7ae047adf97adee7ade47add97adce7adc37adb97,
        0xadae7ada37ad997ad8e7ad847ad797ad6f7ad657ad5a7ad507ad467ad3c7ad31,
        0x7ad277ad1d7ad137ad097acff7acf57aceb7ace27acd87acce7acc47acbb7acb,
        0x17aca77ac9e7ac947ac8b7ac817ac787ac6e7ac657ac5c7ac537ac497ac407ac,
        0x377ac2e7ac257ac1c7ac137ac0a7ac017abf87abef7abe67abde7abd57abcc7a,
        0xbc47abbb7abb27abaa7aba17ab997ab907ab887ab807ab777ab6f7ab677ab5f7,
        0xab577ab4e7ab467ab3e7ab367ab2e7ab267ab1e7ab177ab0f7ab077aaff7aaf8,
        0x7aaf07aae87aae17aad97aad27aaca7aac37aabb7aab47aaad7aaa57aa9e7aa9,
        0x77aa907aa897aa827aa7b7aa737aa6d7aa667aa5f7aa587aa517aa4a7aa437aa,
        0x3d7aa367aa2f7aa297aa227aa1c7aa157aa0f7aa087aa027a9fc7a9f57a9ef7a,
        0x9e97a9e37a9dd7a9d67a9d07a9ca7a9c47a9be7a9b87a9b37a9ad7a9a77a9a17,
        0xa99b7a9967a9907a98b7a9857a97f7a97a7a9747a96f7a96a7a9647a95f7a95a,
        0x7a9557a94f7a94a7a9457a9407a93b7a9367a9317a92c7a9277a9227a91e7a91,
        0x97a9147a90f7a90b7a9067a9027a8fd7a8f97a8f47a8f07a8eb7a8e77a8e37a8,
        0xde7a8da7a8d67a8d27a8ce7a8ca7a8c67a8c27a8be7a8ba7a8b67a8b27a8ae7a,
        0x8ab7a8a77a8a37a8a07a89c7a8987a8957a8917a88e7a88b7a8877a8847a8817,
        0xa87d7a87a7a8777a8747a8717a86e7a86b7a8687a8657a8627a85f7a85c7a85a,
        0x7a8577a8547a8527a84f7a84c7a84a7a8487a8457a8437a8407a83e7a83c7a83,
        0xa7a8377a8357a8337a8317a82f7a82d7a82b7a8297a8277a8267a8247a8227a8,
        0x207a81f7a81d7a81c7a81a7a8197a8177a8167a8147a8137a8127a8117a80f7a,
        0x80e7a80d7a80c7a80b7a80a7a8097a8087a8087a8077a8067a8057a8057a8047,
        0xa8037a8037a8027a8027a8027a8017a8017a8017a8007a8007a8007a8007a800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 202 252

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
        checkHeight grid (reachTick 202 252) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 202 252 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 202 252 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP202P252
