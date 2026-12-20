import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P244

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000084ff984fe584fc384f9484f5884f1084ebb84e5b84df084d7a84cfa84c7,
        0x284be084b4684aa5849fd8494f8489c847e38472584664845a0844d88440e843,
        0x4184273841a3840d38400183f2e83e5c83d8983cb683be583b1283a418397183,
        0x8a1837d383705836398356e834a4833dc833158324f8318c830c98300882f498,
        0x2e8b82dcf82d1582c5c82ba582af082a3c8298a828d98282a8277d826d182627,
        0x8257e824d7824328238e822ec8224b821ab8210d8207181fd681f3c81ea481e0,
        0xd81d7781ce381c5181bbf81b2f81aa081a1381986818fb81871817e881761816,
        0xda81655815d18154e814cc8144b813cc8134d812cf81253811d78115d810e381,
        0x06a80ff380f7c80f0680e9180e1e80dab80d3880cc780c5780be780b7880b0b8,
        0x0a9e80a31809c68095b808f18088880820807b880751806eb8068680621805bd,
        0x8055a804f78049580434803d38037380314802b580257801f98019d80140800e,
        0x58008a8002f7ffd57ff7c7ff237fecb7fe737fe1c7fdc67fd707fd1a7fcc57fc,
        0x717fc1d7fbca7fb777fb247fad27fa817fa307f9df7f98f7f9407f8f17f8a27f,
        0x8547f8067f7b97f76c7f7207f6d47f6887f63d7f5f27f5a87f55e7f5147f4cb7,
        0xf4827f43a7f3f27f3aa7f3637f31c7f2d67f2907f24a7f2057f1c07f17b7f137,
        0x7f0f37f0af7f06c7f0297efe67efa47ef627ef217eedf7ee9e7ee5e7ee1e7edd,
        0xe7ed9e7ed5f7ed1f7ece17eca27ec647ec267ebe97ebab7eb6e7eb327eaf57ea,
        0xb97ea7d7ea427ea067e9cb7e9907e9567e91c7e8e27e8a87e86e7e8357e7fc7e,
        0x7c47e78b7e7537e71b7e6e37e6ac7e6757e63e7e6077e5d07e59a7e5647e52e7,
        0xe4f97e4c37e48e7e4597e4257e3f07e3bc7e3887e3547e3207e2ed7e2ba7e287,
        0x7e2547e2227e1ef7e1bd7e18b7e15a7e1287e0f77e0c67e0957e0647e0337e00,
        0x37dfd37dfa37df737df437df147dee57deb67de877de587de2a7ddfb7ddcd7dd,
        0x9f7dd717dd447dd167dce97dcbc7dc8f7dc627dc367dc097dbdd7dbb17db857d,
        0xb597db2e7db027dad77daac7da817da567da2b7da017d9d67d9ac7d9827d9587,
        0xd92e7d9057d8db7d8b27d8897d8607d8377d80e7d7e67d7bd7d7957d76d7d745,
        0x7d71d7d6f57d6ce7d6a67d67f7d6587d6317d60a7d5e37d5bc7d5967d56f7d54,
        0x97d5237d4fd7d4d77d4b17d48c7d4667d4417d41c7d3f77d3d27d3ad7d3887d3,
        0x637d33f7d31b7d2f67d2d27d2ae7d28a7d2677d2437d21f7d1fc7d1d97d1b57d,
        0x1927d16f7d14c7d12a7d1077d0e57d0c27d0a07d07e7d05c7d03a7d0187cff67,
        0xcfd47cfb37cf917cf707cf4f7cf2e7cf0d7ceec7cecb7ceaa7ce8a7ce697ce49,
        0x7ce287ce087cde87cdc87cda87cd897cd697cd497cd2a7cd0a7cceb7cccc7cca,
        0xd7cc8e7cc6f7cc507cc317cc137cbf47cbd67cbb77cb997cb7b7cb5d7cb3f7cb,
        0x217cb037cae57cac87caaa7ca8d7ca6f7ca527ca357ca187c9fb7c9de7c9c17c,
        0x9a47c9877c96b7c94e7c9327c9157c8f97c8dd7c8c17c8a57c8897c86d7c8517,
        0xc8367c81a7c7ff7c7e37c7c87c7ad7c7917c7767c75b7c7407c7257c70b7c6f0,
        0x7c6d57c6bb7c6a07c6867c66b7c6517c6377c61d7c6037c5e97c5cf7c5b57c59,
        0xb7c5827c5687c54f7c5357c51c7c5037c4e97c4d07c4b77c49e7c4857c46c7c4,
        0x547c43b7c4227c40a7c3f17c3d97c3c07c3a87c3907c3787c3607c3487c3307c,
        0x3187c3007c2e87c2d07c2b97c2a17c28a7c2727c25b7c2447c22c7c2157c1fe7,
        0xc1e77c1d07c1b97c1a37c18c7c1757c15e7c1487c1317c11b7c1057c0ee7c0d8,
        0x7c0c27c0ac7c0967c0807c06a7c0547c03e7c0287c0127bffd7bfe77bfd27bfb,
        0xc7bfa77bf927bf7c7bf677bf527bf3d7bf287bf137befe7bee97bed47bebf7be,
        0xab7be967be827be6d7be597be447be307be1c7be077bdf37bddf7bdcb7bdb77b,
        0xda37bd8f7bd7b7bd677bd547bd407bd2c7bd197bd057bcf27bcdf7bccb7bcb87,
        0xbca57bc927bc7e7bc6b7bc587bc457bc327bc207bc0d7bbfa7bbe77bbd57bbc2,
        0x7bbb07bb9d7bb8b7bb787bb667bb547bb427bb2f7bb1d7bb0b7baf97bae77bad,
        0x57bac37bab27baa07ba8e7ba7c7ba6b7ba597ba487ba367ba257ba147ba027b9,
        0xf17b9e07b9cf7b9be7b9ac7b99b7b98a7b97a7b9697b9587b9477b9367b9267b,
        0x9157b9047b8f47b8e37b8d37b8c37b8b27b8a27b8927b8827b8717b8617b8517,
        0xb8417b8317b8217b8127b8027b7f27b7e27b7d37b7c37b7b37b7a47b7947b785,
        0x7b7757b7667b7577b7487b7387b7297b71a7b70b7b6fc7b6ed7b6de7b6cf7b6c,
        0x07b6b17b6a37b6947b6857b6777b6687b6597b64b7b63c7b62e7b6207b6117b6,
        0x037b5f57b5e77b5d87b5ca7b5bc7b5ae7b5a07b5927b5847b5777b5697b55b7b,
        0x54d7b5407b5327b5247b5177b5097b4fc7b4ee7b4e17b4d47b4c67b4b97b4ac7,
        0xb49f7b4927b4857b4787b46b7b45e7b4517b4447b4377b42a7b41d7b4117b404,
        0x7b3f77b3eb7b3de7b3d27b3c57b3b97b3ad7b3a07b3947b3887b37b7b36f7b36,
        0x37b3577b34b7b33f7b3337b3277b31b7b30f7b3047b2f87b2ec7b2e07b2d57b2,
        0xc97b2be7b2b27b2a77b29b7b2907b2847b2797b26e7b2627b2577b24c7b2417b,
        0x2367b22b7b2207b2157b20a7b1ff7b1f47b1e97b1df7b1d47b1c97b1bf7b1b47,
        0xb1a97b19f7b1947b18a7b17f7b1757b16b7b1607b1567b14c7b1427b1387b12d,
        0x7b1237b1197b10f7b1057b0fc7b0f27b0e87b0de7b0d47b0cb7b0c17b0b77b0a,
        0xe7b0a47b09b7b0917b0887b07e7b0757b06b7b0627b0597b0507b0467b03d7b0,
        0x347b02b7b0227b0197b0107b0077affe7aff67afed7afe47afdb7afd37afca7a,
        0xfc17afb97afb07afa87af9f7af977af8e7af867af7e7af767af6d7af657af5d7,
        0xaf557af4d7af457af3d7af357af2d7af257af1d7af157af0d7af067aefe7aef6,
        0x7aeef7aee77aee07aed87aed17aec97aec27aeba7aeb37aeac7aea47ae9d7ae9,
        0x67ae8f7ae887ae817ae7a7ae737ae6c7ae657ae5e7ae577ae507ae4a7ae437ae,
        0x3c7ae367ae2f7ae287ae227ae1b7ae157ae0e7ae087ae027adfb7adf57adef7a,
        0xde97ade37addc7add67add07adca7adc47adbe7adb87adb37adad7ada77ada17,
        0xad9c7ad967ad907ad8b7ad857ad807ad7a7ad757ad6f7ad6a7ad657ad5f7ad5a,
        0x7ad557ad507ad4b7ad457ad407ad3b7ad367ad317ad2d7ad287ad237ad1e7ad1,
        0x97ad157ad107ad0b7ad077ad027acfe7acf97acf57acf07acec7ace87ace37ac,
        0xdf7acdb7acd77acd27acce7acca7acc67acc27acbe7acba7acb77acb37acaf7a,
        0xcab7aca87aca47aca07ac9d7ac997ac967ac927ac8f7ac8b7ac887ac857ac817,
        0xac7e7ac7b7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac607ac5d7ac5a,
        0x7ac587ac557ac527ac507ac4d7ac4b7ac487ac467ac437ac417ac3f7ac3c7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x84ffd84fef84fd484fab84f7684f3484ee584e8b84e2584db584d3a84cb684c2,
        0x984b9384af584a51849a6848f58483f84784846c4846028453c84472843a7842,
        0xda8420b8413a8406983f9783ec483df283d1f83c4d83b7b83aa9839d88390883,
        0x8398376b8369e835d3835088343f83378832b1831ed8312a8306882fa882eea8,
        0x2e2d82d7282cb882c0082b4a82a95829e28293182881827d3827278267c825d2,
        0x8252a82484823df8233c8229b821fa8215c820bf8202381f8981ef081e5881dc,
        0x281d2d81c9a81c0881b7781ae781a59819cc81940818b68182c817a48171d816,
        0x97816138158f8150d8148b8140b8138c8130e81291812158119a81120810a681,
        0x02e80fb780f4180ecc80e5780de480d7180d0080c8f80c1f80bb080b4180ad48,
        0x0a67809fb8099080926808bc80854807ec807848071e806b880653805ef8058b,
        0x80528804c68046480403803a380343802e48028680228801cb8016e80112800b,
        0x78005c800027ffa97ff507fef77fe9f7fe487fdf17fd9b7fd457fcf07fc9b7fc,
        0x477fbf37fba07fb4d7fafb7faaa7fa587fa087f9b77f9687f9187f8c97f87b7f,
        0x82d7f7df7f7927f7467f6f97f6ae7f6627f6177f5cd7f5837f5397f4ef7f4a77,
        0xf45e7f4167f3ce7f3877f3407f2f97f2b37f26d7f2277f1e27f19d7f1597f115,
        0x7f0d17f08d7f04a7f0087efc57ef837ef417ef007eebf7ee7e7ee3e7edfd7edb,
        0xe7ed7e7ed3f7ed007ecc17ec837ec457ec077ebca7eb8d7eb507eb137ead77ea,
        0x9b7ea5f7ea247e9e97e9ae7e9737e9397e8ff7e8c57e88b7e8527e8197e7e07e,
        0x7a77e76f7e7377e6ff7e6c77e6907e6597e6227e5ec7e5b57e57f7e5497e5137,
        0xe4de7e4a97e4747e43f7e40a7e3d67e3a27e36e7e33a7e3077e2d37e2a07e26e,
        0x7e23b7e2087e1d67e1a47e1727e1417e10f7e0de7e0ad7e07c7e04c7e01b7dfe,
        0xb7dfbb7df8b7df5b7df2c7defc7decd7de9e7de6f7de417de127dde47ddb67dd,
        0x887dd5b7dd2d7dd007dcd37dca57dc797dc4c7dc1f7dbf37dbc77db9b7db6f7d,
        0xb437db187daec7dac17da967da6b7da417da167d9eb7d9c17d9977d96d7d9437,
        0xd91a7d8f07d8c77d89d7d8747d84b7d8237d7fa7d7d27d7a97d7817d7597d731,
        0x7d7097d6e17d6ba7d6937d66b7d6447d61d7d5f67d5d07d5a97d5837d55c7d53,
        0x67d5107d4ea7d4c47d49f7d4797d4547d42e7d4097d3e47d3bf7d39a7d3767d3,
        0x517d32d7d3087d2e47d2c07d29c7d2787d2557d2317d20e7d1ea7d1c77d1a47d,
        0x1817d15e7d13b7d1187d0f67d0d37d0b17d08f7d06d7d04b7d0297d0077cfe57,
        0xcfc47cfa27cf817cf5f7cf3e7cf1d7cefc7cedb7cebb7ce9a7ce797ce597ce39,
        0x7ce187cdf87cdd87cdb87cd987cd797cd597cd397cd1a7ccfb7ccdb7ccbc7cc9,
        0xd7cc7e7cc5f7cc417cc227cc037cbe57cbc67cba87cb8a7cb6c7cb4e7cb307cb,
        0x127caf47cad67cab97ca9b7ca7e7ca607ca437ca267ca097c9ec7c9cf7c9b27c,
        0x9967c9797c95c7c9407c9247c9077c8eb7c8cf7c8b37c8977c87b7c85f7c8447,
        0xc8287c80c7c7f17c7d67c7ba7c79f7c7847c7697c74e7c7337c7187c6fd7c6e3,
        0x7c6c87c6ad7c6937c6797c65e7c6447c62a7c6107c5f67c5dc7c5c27c5a87c58,
        0xf7c5757c55b7c5427c5297c50f7c4f67c4dd7c4c47c4ab7c4927c4797c4607c4,
        0x477c42f7c4167c3fd7c3e57c3cd7c3b47c39c7c3847c36c7c3547c33c7c3247c,
        0x30c7c2f47c2dc7c2c57c2ad7c2967c27e7c2677c24f7c2387c2217c20a7c1f37,
        0xc1dc7c1c57c1ae7c1977c1807c16a7c1537c13d7c1267c1107c0f97c0e37c0cd,
        0x7c0b77c0a17c08b7c0757c05f7c0497c0337c01d7c0087bff27bfdc7bfc77bfb,
        0x27bf9c7bf877bf727bf5c7bf477bf327bf1d7bf087bef37bedf7beca7beb57be,
        0xa07be8c7be777be637be4e7be3a7be267be117bdfd7bde97bdd57bdc17bdad7b,
        0xd997bd857bd717bd5e7bd4a7bd367bd237bd0f7bcfc7bce87bcd57bcc27bcae7,
        0xbc9b7bc887bc757bc627bc4f7bc3c7bc297bc167bc037bbf17bbde7bbcb7bbb9,
        0x7bba67bb947bb827bb6f7bb5d7bb4b7bb387bb267bb147bb027baf07bade7bac,
        0xc7babb7baa97ba977ba857ba747ba627ba517ba3f7ba2e7ba1c7ba0b7b9fa7b9,
        0xe87b9d77b9c67b9b57b9a47b9937b9827b9717b9607b94f7b93f7b92e7b91d7b,
        0x90d7b8fc7b8ec7b8db7b8cb7b8bb7b8aa7b89a7b88a7b87a7b8697b8597b8497,
        0xb8397b8297b8197b80a7b7fa7b7ea7b7da7b7cb7b7bb7b7ac7b79c7b78d7b77d,
        0x7b76e7b75e7b74f7b7407b7317b7227b7127b7037b6f47b6e57b6d67b6c87b6b,
        0x97b6aa7b69b7b68c7b67e7b66f7b6617b6527b6447b6357b6277b6187b60a7b5,
        0xfc7b5ee7b5df7b5d17b5c37b5b57b5a77b5997b58b7b57d7b5707b5627b5547b,
        0x5467b5397b52b7b51e7b5107b5037b4f57b4e87b4da7b4cd7b4c07b4b37b4a57,
        0xb4987b48b7b47e7b4717b4647b4577b44a7b43d7b4317b4247b4177b40a7b3fe,
        0x7b3f17b3e57b3d87b3cc7b3bf7b3b37b3a67b39a7b38e7b3827b3757b3697b35,
        0xd7b3517b3457b3397b32d7b3217b3157b3097b2fe7b2f27b2e67b2db7b2cf7b2,
        0xc37b2b87b2ac7b2a17b2957b28a7b27f7b2737b2687b25d7b2527b2477b23b7b,
        0x2307b2257b21a7b20f7b2047b1fa7b1ef7b1e47b1d97b1cf7b1c47b1b97b1af7,
        0xb1a47b19a7b18f7b1857b17a7b1707b1667b15b7b1517b1477b13d7b1337b128,
        0x7b11e7b1147b10a7b1007b0f77b0ed7b0e37b0d97b0cf7b0c67b0bc7b0b27b0a,
        0x97b09f7b0967b08c7b0837b0797b0707b0677b05e7b0547b04b7b0427b0397b0,
        0x307b0277b01e7b0157b00c7b0037affa7aff17afe87afe07afd77afce7afc67a,
        0xfbd7afb47afac7afa37af9b7af937af8a7af827af7a7af717af697af617af597,
        0xaf517af497af417af397af317af297af217af197af117af0a7af027aefa7aef2,
        0x7aeeb7aee37aedc7aed47aecd7aec57aebe7aeb77aeaf7aea87aea17ae9a7ae9,
        0x27ae8b7ae847ae7d7ae767ae6f7ae687ae617ae5b7ae547ae4d7ae467ae407ae,
        0x397ae327ae2c7ae257ae1f7ae187ae127ae0b7ae057adff7adf87adf27adec7a,
        0xde67addf7add97add37adcd7adc77adc17adbb7adb67adb07adaa7ada47ad9e7,
        0xad997ad937ad8d7ad887ad827ad7d7ad777ad727ad6d7ad677ad627ad5d7ad57,
        0x7ad527ad4d7ad487ad437ad3e7ad397ad347ad2f7ad2a7ad257ad207ad1c7ad1,
        0x77ad127ad0e7ad097ad047ad007acfb7acf77acf27acee7acea7ace57ace17ac,
        0xdd7acd97acd57acd07accc7acc87acc47acc07acbc7acb97acb57acb17acad7a,
        0xca97aca67aca27ac9e7ac9b7ac977ac947ac907ac8d7ac8a7ac867ac837ac807,
        0xac7d7ac797ac767ac737ac707ac6d7ac6a7ac677ac647ac617ac5f7ac5c7ac59,
        0x7ac567ac547ac517ac4f7ac4c7ac497ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1f7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac117ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 244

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
        checkHeight grid (reachTick 203 244) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 244 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 244 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P244
