import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085ff385fce85f8f85f3985ecb85e4a85db285d0985c4e85b8285aa9859c,
        0x4858d3857d8856d5855cc854bc853a985291851768505a84f3d84e1f84d0184b,
        0xe484ac7849ac848928477a84665845518444184333842288411f8401983f1783,
        0xe1783d1a83c2083b2a83a3683946838588376d83686835a1834bf833e0833048,
        0x322a831548308082fae82ee082e1382d4982c8282bbd82afb82a3b8297d828c1,
        0x82808827518269c825e98253782488823dc8233082287821e08213a8209781ff,
        0x581f5481eb681e1981d7e81ce481c4c81bb681b2181a8d819fb8196a818db818,
        0x4d817c181736816ac816238159c81516814918140e8138c8130a8128a8120b81,
        0x18d81111810958101b80fa180f2980eb180e3b80dc580d5080cdd80c6a80bf88,
        0x0b8880b1880aa980a3b809cd80961808f58088a80820807b78074f806e780680,
        0x8061a805b480550804ec8048980426803c48036380303802a380244801e58018,
        0x78012a800ce80072800167ffbc7ff627ff087feaf7fe577fdff7fda87fd517fc,
        0xfb7fca57fc507fbfb7fba77fb547fb017faae7fa5c7fa0b7f9ba7f9697f9197f,
        0x8ca7f87b7f82c7f7de7f7907f7437f6f67f6aa7f65e7f6127f5c77f57c7f5327,
        0xf4e87f49f7f4567f40d7f3c57f37d7f3367f2ee7f2a87f2617f21b7f1d67f191,
        0x7f14c7f1077f0c37f07f7f03c7eff97efb67ef747ef327eef07eeae7ee6d7ee2,
        0xd7edec7edac7ed6c7ed2d7ecee7ecaf7ec707ec327ebf47ebb67eb797eb3c7ea,
        0xff7eac27ea867ea4a7ea0f7e9d37e9987e95d7e9237e8e87e8ae7e8757e83b7e,
        0x8027e7c97e7907e7587e71f7e6e77e6b07e6787e6417e60a7e5d37e59d7e5667,
        0xe5307e4fb7e4c57e4907e45a7e4267e3f17e3bc7e3887e3547e3207e2ed7e2b9,
        0x7e2867e2537e2217e1ee7e1bc7e18a7e1587e1267e0f57e0c37e0927e0617e03,
        0x17e0007dfd07dfa07df707df407df107dee17deb27de837de547de257ddf77dd,
        0xc97dd9a7dd6c7dd3f7dd117dce47dcb77dc897dc5d7dc307dc037dbd77dbab7d,
        0xb7f7db537db277dafc7dad07daa57da7a7da4f7da247d9fa7d9cf7d9a57d97b7,
        0xd9517d9277d8fd7d8d47d8aa7d8817d8587d82f7d8067d7dd7d7b57d78d7d764,
        0x7d73c7d7147d6ec7d6c57d69d7d6767d64f7d6287d6017d5da7d5b37d58c7d56,
        0x67d5407d5197d4f37d4cd7d4a87d4827d45c7d4377d4127d3ed7d3c87d3a37d3,
        0x7e7d3597d3357d3107d2ec7d2c87d2a47d2807d25c7d2387d2157d1f17d1ce7d,
        0x1ab7d1877d1647d1427d11f7d0fc7d0da7d0b77d0957d0737d0507d02e7d00d7,
        0xcfeb7cfc97cfa77cf867cf657cf437cf227cf017cee07cebf7ce9f7ce7e7ce5e,
        0x7ce3d7ce1d7cdfd7cddc7cdbc7cd9d7cd7d7cd5d7cd3d7cd1e7ccfe7ccdf7ccc,
        0x07cca17cc827cc637cc447cc257cc067cbe87cbc97cbab7cb8d7cb6f7cb507cb,
        0x327cb147caf77cad97cabb7ca9e7ca807ca637ca467ca287ca0b7c9ee7c9d17c,
        0x9b47c9987c97b7c95e7c9427c9257c9097c8ed7c8d17c8b47c8987c87d7c8617,
        0xc8457c8297c80e7c7f27c7d77c7bb7c7a07c7857c76a7c74f7c7347c7197c6fe,
        0x7c6e37c6c97c6ae7c6947c6797c65f7c6457c62a7c6107c5f67c5dc7c5c27c5a,
        0x97c58f7c5757c55c7c5427c5297c50f7c4f67c4dd7c4c47c4ab7c4927c4797c4,
        0x607c4477c42e7c4167c3fd7c3e57c3cc7c3b47c39b7c3837c36b7c3537c33b7c,
        0x3237c30b7c2f37c2dc7c2c47c2ac7c2957c27d7c2667c24e7c2377c2207c2097,
        0xc1f27c1db7c1c47c1ad7c1967c17f7c1697c1527c13b7c1257c10e7c0f87c0e2,
        0x7c0cb7c0b57c09f7c0897c0737c05d7c0477c0317c01c7c0067bff07bfdb7bfc,
        0x57bfb07bf9a7bf857bf707bf5b7bf467bf307bf1b7bf067bef27bedd7bec87be,
        0xb37be9e7be8a7be757be617be4c7be387be247be0f7bdfb7bde77bdd37bdbf7b,
        0xdab7bd977bd837bd6f7bd5b7bd487bd347bd207bd0d7bcf97bce67bcd37bcbf7,
        0xbcac7bc997bc867bc727bc5f7bc4c7bc397bc277bc147bc017bbee7bbdc7bbc9,
        0x7bbb67bba47bb917bb7f7bb6d7bb5a7bb487bb367bb247bb127baff7baed7bad,
        0xc7baca7bab87baa67ba947ba837ba717ba5f7ba4e7ba3c7ba2b7ba197ba087b9,
        0xf77b9e67b9d47b9c37b9b27b9a17b9907b97f7b96e7b95d7b94d7b93c7b92b7b,
        0x91a7b90a7b8f97b8e97b8d87b8c87b8b77b8a77b8977b8877b8767b8667b8567,
        0xb8467b8367b8267b8167b8077b7f77b7e77b7d77b7c87b7b87b7a87b7997b789,
        0x7b77a7b76b7b75b7b74c7b73d7b72e7b71e7b70f7b7007b6f17b6e27b6d37b6c,
        0x47b6b67b6a77b6987b6897b67b7b66c7b65d7b64f7b6407b6327b6247b6157b6,
        0x077b5f97b5ea7b5dc7b5ce7b5c07b5b27b5a47b5967b5887b57a7b56c7b55f7b,
        0x5517b5437b5357b5287b51a7b50d7b4ff7b4f27b4e47b4d77b4ca7b4bc7b4af7,
        0xb4a27b4957b4887b47b7b46e7b4617b4547b4477b43a7b42d7b4207b4147b407,
        0x7b3fa7b3ee7b3e17b3d57b3c87b3bc7b3af7b3a37b3977b38a7b37e7b3727b36,
        0x67b35a7b34e7b3427b3367b32a7b31e7b3127b3067b2fa7b2ef7b2e37b2d77b2,
        0xcc7b2c07b2b47b2a97b29e7b2927b2877b27b7b2707b2657b25a7b24e7b2437b,
        0x2387b22d7b2227b2177b20c7b2017b1f67b1ec7b1e17b1d67b1cb7b1c17b1b67,
        0xb1ab7b1a17b1967b18c7b1817b1777b16d7b1627b1587b14e7b1447b1397b12f,
        0x7b1257b11b7b1117b1077b0fd7b0f37b0ea7b0e07b0d67b0cc7b0c37b0b97b0a,
        0xf7b0a67b09c7b0937b0897b0807b0767b06d7b0647b05a7b0517b0487b03f7b0,
        0x367b02d7b0247b01b7b0127b0097b0007aff77afee7afe57afdd7afd47afcb7a,
        0xfc37afba7afb17afa97afa17af987af907af877af7f7af777af6e7af667af5e7,
        0xaf567af4e7af467af3e7af367af2e7af267af1e7af167af0e7af077aeff7aef7,
        0x7aef07aee87aee17aed97aed27aeca7aec37aebb7aeb47aead7aea57ae9e7ae9,
        0x77ae907ae897ae827ae7b7ae747ae6d7ae667ae5f7ae587ae517ae4a7ae447ae,
        0x3d7ae367ae307ae297ae237ae1c7ae167ae0f7ae097ae027adfc7adf67adf07a,
        0xde97ade37addd7add77add17adcb7adc57adbf7adb97adb37adad7ada87ada27,
        0xad9c7ad967ad917ad8b7ad867ad807ad7b7ad757ad707ad6a7ad657ad607ad5b,
        0x7ad557ad507ad4b7ad467ad417ad3c7ad377ad327ad2d7ad287ad237ad1e7ad1,
        0xa7ad157ad107ad0c7ad077ad027acfe7acf97acf57acf17acec7ace87ace47ac,
        0xdf7acdb7acd77acd37accf7accb7acc77acc37acbf7acbb7acb77acb37acaf7a,
        0xcab7aca87aca47aca07ac9d7ac997ac967ac927ac8f7ac8b7ac887ac857ac827,
        0xac7e7ac7b7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac607ac5d7ac5b,
        0x7ac587ac557ac527ac507ac4d7ac4b7ac487ac467ac447ac417ac3f7ac3d7ac3,
        0xa7ac387ac367ac347ac327ac307ac2e7ac2c7ac2a7ac287ac267ac247ac237ac,
        0x217ac1f7ac1e7ac1c7ac1b7ac197ac187ac167ac157ac147ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85ffa85fe085fae85f6485f0285e8a85dfd85d5d85caa85be785b1585a358594,
        0xa85854857558564f85542854318531b85202850e784fca84ead84d8f84c7184b,
        0x5484a388491e84805846ee845da844c8843b8842ac841a28409b83f9783e9583,
        0xd9783c9c83ba483aaf839bd838ce837e2836f9836128352f8344f83371832968,
        0x31be830e98301682f4682e7982dae82ce582c1f82b5b82a9a829db8291e82864,
        0x827ac826f6826418258f824df8243182385822db822338218d820e88204581fa,
        0x481f0581e6781dcb81d3181c9881c0081b6b81ad681a44819b28192281894818,
        0x078177b816f181667815df81559814d38144f813cc8134b812ca8124a811cc81,
        0x14f810d38105880fde80f6580eed80e7680e0080d8b80d1680ca380c3180bc08,
        0x0b4f80ae080a7180a04809978092b808bf80855807eb807838071b806b38064d,
        0x805e7805828051e804ba80457803f58039480333802d38027380214801b68015,
        0x9800fc800a0800447ffe97ff8e7ff357fedb7fe837fe2b7fdd37fd7c7fd267fc,
        0xd07fc7a7fc267fbd17fb7e7fb2a7fad87fa857fa347f9e27f9927f9417f8f17f,
        0x8a27f8537f8057f7b77f7697f71c7f6d07f6847f6387f5ec7f5a27f5577f50d7,
        0xf4c37f47a7f4317f3e97f3a17f3597f3127f2cb7f2847f23e7f1f97f1b37f16e,
        0x7f1297f0e57f0a17f05e7f01a7efd77ef957ef537ef117eecf7ee8e7ee4d7ee0,
        0xc7edcc7ed8c7ed4c7ed0d7ecce7ec8f7ec517ec137ebd57eb977eb5a7eb1d7ea,
        0xe17eaa47ea687ea2c7e9f17e9b67e97b7e9407e9067e8cb7e8917e8587e81e7e,
        0x7e57e7ac7e7747e73b7e7037e6cc7e6947e65d7e6257e5ef7e5b87e5827e54b7,
        0xe5157e4e07e4aa7e4757e4407e40b7e3d77e3a27e36e7e33a7e3077e2d37e2a0,
        0x7e26d7e23a7e2077e1d57e1a37e1717e13f7e10d7e0dc7e0ab7e07a7e0497e01,
        0x87dfe87dfb87df887df587df287def97dec97de9a7de6b7de3d7de0e7dde07dd,
        0xb17dd837dd567dd287dcfa7dccd7dca07dc737dc467dc1a7dbed7dbc17db957d,
        0xb697db3d7db117dae67daba7da8f7da647da397da0f7d9e47d9ba7d9907d9667,
        0xd93c7d9127d8e87d8bf7d8967d86c7d8437d81a7d7f27d7c97d7a17d7787d750,
        0x7d7287d7007d6d97d6b17d68a7d6627d63b7d6147d5ed7d5c67d5a07d5797d55,
        0x37d52d7d5067d4e07d4bb7d4957d46f7d44a7d4247d3ff7d3da7d3b57d3907d3,
        0x6c7d3477d3227d2fe7d2da7d2b67d2927d26e7d24a7d2267d2037d1df7d1bc7d,
        0x1997d1767d1537d1307d10d7d0eb7d0c87d0a67d0847d0617d03f7d01d7cffc7,
        0xcfda7cfb87cf977cf757cf547cf337cf127cef17ced07ceaf7ce8e7ce6e7ce4d,
        0x7ce2d7ce0d7cded7cdcc7cdac7cd8d7cd6d7cd4d7cd2e7cd0e7ccef7cccf7ccb,
        0x07cc917cc727cc537cc347cc167cbf77cbd97cbba7cb9c7cb7e7cb5f7cb417cb,
        0x237cb067cae87caca7caac7ca8f7ca727ca547ca377ca1a7c9fd7c9e07c9c37c,
        0x9a67c9897c96d7c9507c9347c9177c8fb7c8df7c8c37c8a67c88a7c86f7c8537,
        0xc8377c81b7c8007c7e47c7c97c7ae7c7927c7777c75c7c7417c7267c70b7c6f1,
        0x7c6d67c6bb7c6a17c6867c66c7c6527c6377c61d7c6037c5e97c5cf7c5b57c59,
        0xc7c5827c5687c54f7c5357c51c7c5037c4e97c4d07c4b77c49e7c4857c46c7c4,
        0x537c43b7c4227c4097c3f17c3d87c3c07c3a87c38f7c3777c35f7c3477c32f7c,
        0x3177c2ff7c2e77c2d07c2b87c2a07c2897c2717c25a7c2437c22c7c2147c1fd7,
        0xc1e67c1cf7c1b87c1a17c18b7c1747c15d7c1477c1307c11a7c1037c0ed7c0d7,
        0x7c0c07c0aa7c0947c07e7c0687c0527c03c7c0277c0117bffb7bfe67bfd07bfb,
        0xb7bfa57bf907bf7a7bf657bf507bf3b7bf267bf117befc7bee77bed27bebd7be,
        0xa97be947be807be6b7be577be427be2e7be197be057bdf17bddd7bdc97bdb57b,
        0xda17bd8d7bd797bd657bd527bd3e7bd2a7bd177bd037bcf07bcdc7bcc97bcb67,
        0xbca27bc8f7bc7c7bc697bc567bc437bc307bc1d7bc0a7bbf87bbe57bbd27bbc0,
        0x7bbad7bb9b7bb887bb767bb637bb517bb3f7bb2d7bb1b7bb087baf67bae47bad,
        0x37bac17baaf7ba9d7ba8b7ba7a7ba687ba577ba457ba347ba227ba117b9ff7b9,
        0xee7b9dd7b9cc7b9bb7b9aa7b9997b9887b9777b9667b9557b9447b9337b9237b,
        0x9127b9027b8f17b8e07b8d07b8c07b8af7b89f7b88f7b87f7b86e7b85e7b84e7,
        0xb83e7b82e7b81e7b80e7b7ff7b7ef7b7df7b7cf7b7c07b7b07b7a17b7917b782,
        0x7b7727b7637b7547b7447b7357b7267b7177b7087b6f97b6ea7b6db7b6cc7b6b,
        0xd7b6ae7b69f7b6917b6827b6737b6657b6567b6487b6397b62b7b61c7b60e7b6,
        0x007b5f27b5e37b5d57b5c77b5b97b5ab7b59d7b58f7b5817b5737b5657b5587b,
        0x54a7b53c7b52f7b5217b5147b5067b4f97b4eb7b4de7b4d07b4c37b4b67b4a97,
        0xb49b7b48e7b4817b4747b4677b45a7b44d7b4407b4347b4277b41a7b40d7b401,
        0x7b3f47b3e87b3db7b3ce7b3c27b3b67b3a97b39d7b3917b3847b3787b36c7b36,
        0x07b3547b3487b33c7b3307b3247b3187b30c7b3007b2f47b2e97b2dd7b2d17b2,
        0xc67b2ba7b2af7b2a37b2987b28c7b2817b2767b26a7b25f7b2547b2497b23e7b,
        0x2337b2287b21d7b2127b2077b1fc7b1f17b1e67b1db7b1d17b1c67b1bb7b1b17,
        0xb1a67b19c7b1917b1877b17c7b1727b1677b15d7b1537b1497b13f7b1347b12a,
        0x7b1207b1167b10c7b1027b0f87b0ee7b0e57b0db7b0d17b0c77b0be7b0b47b0a,
        0xa7b0a17b0977b08e7b0847b07b7b0727b0687b05f7b0567b04d7b0437b03a7b0,
        0x317b0287b01f7b0167b00d7b0047affb7aff37afea7afe17afd87afd07afc77a,
        0xfbe7afb67afad7afa57af9c7af947af8b7af837af7b7af737af6a7af627af5a7,
        0xaf527af4a7af427af3a7af327af2a7af227af1a7af127af0b7af037aefb7aef4,
        0x7aeec7aee47aedd7aed57aece7aec67aebf7aeb87aeb07aea97aea27ae9b7ae9,
        0x37ae8c7ae857ae7e7ae777ae707ae697ae627ae5b7ae557ae4e7ae477ae407ae,
        0x3a7ae337ae2c7ae267ae1f7ae197ae127ae0c7ae067adff7adf97adf37adec7a,
        0xde67ade07adda7add47adce7adc87adc27adbc7adb67adb07adaa7ada57ad9f7,
        0xad997ad947ad8e7ad887ad837ad7d7ad787ad727ad6d7ad687ad627ad5d7ad58,
        0x7ad537ad4e7ad487ad437ad3e7ad397ad347ad2f7ad2a7ad267ad217ad1c7ad1,
        0x77ad137ad0e7ad097ad057ad007acfc7acf77acf37acee7acea7ace67ace17ac,
        0xdd7acd97acd57acd17accd7acc97acc57acc17acbd7acb97acb57acb17acad7a,
        0xcaa7aca67aca27ac9f7ac9b7ac987ac947ac917ac8d7ac8a7ac867ac837ac807,
        0xac7d7ac7a7ac767ac737ac707ac6d7ac6a7ac677ac647ac627ac5f7ac5c7ac59,
        0x7ac567ac547ac517ac4f7ac4c7ac4a7ac477ac457ac427ac407ac3e7ac3b7ac3,
        0x97ac377ac357ac337ac317ac2f7ac2d7ac2b7ac297ac277ac257ac247ac227ac,
        0x207ac1f7ac1d7ac1b7ac1a7ac187ac177ac167ac147ac137ac127ac117ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac087ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 248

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
        checkHeight grid (reachTick 203 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P248
