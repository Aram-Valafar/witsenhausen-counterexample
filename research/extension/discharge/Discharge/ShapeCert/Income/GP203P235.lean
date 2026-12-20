import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P235

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000082bfe82bf982bf082be482bd482bc182bab82b9182b7482b5382b3082b0,
        0x982adf82ab282a8382a5082a1a829e2829a78296a8292a828e7828a38285b828,
        0x12827c7827798272a826d98268682631825db825838252a824cf824738241582,
        0x3b782357822f68229582232821cf8216a821058209f8203981fd281f6b81f038,
        0x1e9a81e3181dc881d5f81cf581c8b81c2181bb681b4c81ae181a7781a0c819a1,
        0x81937818cc81861817f78178d81722816b88164e815e58157b81512814a98144,
        0x0813d78136f81307812a081238811d18116a811048109e8103880fd380f6e80f,
        0x0a80ea580e4280dde80d7b80d1980cb680c5580bf380b9280b3280ad180a7280,
        0xa12809b480955808f7808998083c807df8078380727806cc8067180616805bc8,
        0x056280509804b080457803ff803a780350802f9802a38024d801f7801a28014d,
        0x800f9800a5800517fffe7ffab7ff597ff077feb57fe647fe137fdc37fd737fd2,
        0x37fcd47fc857fc377fbe97fb9b7fb4d7fb007fab47fa687fa1c7f9d07f9857f9,
        0x3a7f8f07f8a57f85c7f8127f7c97f7807f7387f6f07f6a87f6617f61a7f5d37f,
        0x58d7f5477f5017f4bb7f4767f4317f3ed7f3a97f3657f3217f2de7f29b7f2597,
        0xf2167f1d47f1927f1517f1107f0cf7f08e7f04e7f00e7efce7ef8f7ef507ef11,
        0x7eed27ee947ee567ee187eddb7ed9d7ed607ed247ece77ecab7ec6f7ec337ebf,
        0x87ebbd7eb827eb477eb0c7ead27ea987ea5e7ea257e9ec7e9b37e97a7e9417e9,
        0x097e8d17e8997e8627e82a7e7f37e7bc7e7857e74f7e7197e6e37e6ad7e6777e,
        0x6427e60c7e5d77e5a37e56e7e53a7e5067e4d27e49e7e46a7e4377e4047e3d17,
        0xe39e7e36c7e3397e3077e2d57e2a37e2727e2407e20f7e1de7e1ad7e17d7e14c,
        0x7e11c7e0ec7e0bc7e08c7e05d7e02d7dffe7dfcf7dfa07df717df437df147dee,
        0x67deb87de8a7de5d7de2f7de027ddd57dda87dd7b7dd4e7dd217dcf57dcc97dc,
        0x9d7dc717dc457dc1a7dbee7dbc37db987db6d7db427db177daed7dac27da987d,
        0xa6e7da447da1a7d9f07d9c77d99e7d9747d94b7d9227d8fa7d8d17d8a87d8807,
        0xd8587d8307d8087d7e07d7b87d7907d7697d7427d71a7d6f37d6cc7d6a67d67f,
        0x7d6587d6327d60c7d5e67d5c07d59a7d5747d54e7d5297d5037d4de7d4b97d49,
        0x47d46f7d44a7d4257d4017d3dc7d3b87d3947d3707d34c7d3287d3047d2e07d2,
        0xbd7d2997d2767d2537d2307d20d7d1ea7d1c77d1a57d1827d1607d13d7d11b7d,
        0x0f97d0d77d0b57d0937d0727d0507d02e7d00d7cfec7cfcb7cfaa7cf897cf687,
        0xcf477cf267cf067cee57cec57cea57ce847ce647ce447ce257ce057cde57cdc6,
        0x7cda67cd877cd677cd487cd297cd0a7cceb7cccc7ccad7cc8f7cc707cc527cc3,
        0x37cc157cbf77cbd97cbbb7cb9d7cb7f7cb617cb447cb267cb087caeb7cace7ca,
        0xb17ca937ca767ca597ca3c7ca207ca037c9e67c9ca7c9ad7c9917c9747c9587c,
        0x93c7c9207c9047c8e87c8cc7c8b17c8957c8797c85e7c8427c8277c80c7c7f17,
        0xc7d67c7ba7c7a07c7857c76a7c74f7c7347c71a7c6ff7c6e57c6cb7c6b07c696,
        0x7c67c7c6627c6487c62e7c6147c5fb7c5e17c5c77c5ae7c5947c57b7c5617c54,
        0x87c52f7c5167c4fd7c4e47c4cb7c4b27c4997c4817c4687c4507c4377c41f7c4,
        0x067c3ee7c3d67c3be7c3a67c38e7c3767c35e7c3467c32e7c3177c2ff7c2e77c,
        0x2d07c2b97c2a17c28a7c2737c25c7c2457c22d7c2177c2007c1e97c1d27c1bb7,
        0xc1a57c18e7c1787c1617c14b7c1347c11e7c1087c0f27c0dc7c0c67c0b07c09a,
        0x7c0847c06e7c0587c0437c02d7c0187c0027bfed7bfd77bfc27bfad7bf987bf8,
        0x37bf6e7bf587bf447bf2f7bf1a7bf057bef07bedc7bec77beb27be9e7be8a7be,
        0x757be617be4d7be387be247be107bdfc7bde87bdd47bdc07bdac7bd997bd857b,
        0xd717bd5e7bd4a7bd377bd237bd107bcfd7bce97bcd67bcc37bcb07bc9d7bc8a7,
        0xbc777bc647bc517bc3e7bc2b7bc197bc067bbf37bbe17bbce7bbbc7bbaa7bb97,
        0x7bb857bb737bb617bb4e7bb3c7bb2a7bb187bb067baf57bae37bad17babf7baa,
        0xe7ba9c7ba8a7ba797ba677ba567ba447ba337ba227ba117b9ff7b9ee7b9dd7b9,
        0xcc7b9bb7b9aa7b9997b9897b9787b9677b9567b9467b9357b9247b9147b9037b,
        0x8f37b8e37b8d27b8c27b8b27b8a27b8927b8817b8717b8617b8517b8427b8327,
        0xb8227b8127b8027b7f37b7e37b7d37b7c47b7b47b7a57b7967b7867b7777b768,
        0x7b7587b7497b73a7b72b7b71c7b70d7b6fe7b6ef7b6e07b6d17b6c37b6b47b6a,
        0x57b6977b6887b6797b66b7b65c7b64e7b6407b6317b6237b6157b6077b5f87b5,
        0xea7b5dc7b5ce7b5c07b5b27b5a47b5967b5897b57b7b56d7b55f7b5527b5447b,
        0x5377b5297b51c7b50e7b5017b4f37b4e67b4d97b4cc7b4be7b4b17b4a47b4977,
        0xb48a7b47d7b4707b4637b4567b4497b43d7b4307b4237b4177b40a7b3fd7b3f1,
        0x7b3e47b3d87b3cc7b3bf7b3b37b3a77b39a7b38e7b3827b3767b36a7b35e7b35,
        0x27b3467b33a7b32e7b3227b3167b30a7b2ff7b2f37b2e77b2dc7b2d07b2c57b2,
        0xb97b2ae7b2a27b2977b28c7b2807b2757b26a7b25f7b2547b2497b23d7b2327b,
        0x2277b21d7b2127b2077b1fc7b1f17b1e67b1dc7b1d17b1c67b1bc7b1b17b1a77,
        0xb19c7b1927b1877b17d7b1737b1697b15e7b1547b14a7b1407b1367b12c7b122,
        0x7b1187b10e7b1047b0fa7b0f07b0e67b0dd7b0d37b0c97b0c07b0b67b0ad7b0a,
        0x37b09a7b0907b0877b07d7b0747b06b7b0617b0587b04f7b0467b03d7b0347b0,
        0x2b7b0227b0197b0107b0077affe7aff57afed7afe47afdb7afd37afca7afc17a,
        0xfb97afb07afa87afa07af977af8f7af877af7e7af767af6e7af667af5e7af557,
        0xaf4d7af457af3d7af367af2e7af267af1e7af167af0e7af077aeff7aef77aef0,
        0x7aee87aee17aed97aed27aeca7aec37aebc7aeb47aead7aea67ae9f7ae987ae9,
        0x07ae897ae827ae7b7ae747ae6d7ae677ae607ae597ae527ae4b7ae457ae3e7ae,
        0x377ae317ae2a7ae247ae1d7ae177ae107ae0a7ae047adfd7adf77adf17adeb7a,
        0xde57adde7add87add27adcc7adc67adc07adbb7adb57adaf7ada97ada37ad9e7,
        0xad987ad927ad8d7ad877ad827ad7c7ad777ad727ad6c7ad677ad627ad5c7ad57,
        0x7ad527ad4d7ad487ad437ad3e7ad397ad347ad2f7ad2a7ad257ad207ad1c7ad1,
        0x77ad127ad0e7ad097ad047ad007acfb7acf77acf37acee7acea7ace67ace17ac,
        0xdd7acd97acd57acd17accd7acc97acc57acc17acbd7acb97acb57acb17acae7a,
        0xcaa7aca67aca37ac9f7ac9b7ac987ac947ac917ac8e7ac8a7ac877ac847ac807,
        0xac7d7ac7a7ac777ac747ac717ac6e7ac6b7ac687ac657ac627ac5f7ac5c7ac5a,
        0x7ac577ac547ac527ac4f7ac4d7ac4a7ac487ac457ac437ac417ac3e7ac3c7ac3,
        0xa7ac387ac357ac337ac317ac2f7ac2d7ac2b7ac2a7ac287ac267ac247ac227ac,
        0x217ac1f7ac1d7ac1c7ac1a7ac197ac187ac167ac157ac137ac127ac117ac107a,
        0xc0f7ac0e7ac0d7ac0b7ac0b7ac0a7ac097ac087ac077ac067ac067ac057ac047,
        0xac047ac037ac037ac027ac027ac017ac017ac017ac017ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x82bff82bfc82bf582bea82bdc82bcb82bb682b9e82b8282b6482b4282b1c82af,
        0x482ac982a9a82a6982a35829fe829c5829888294a82908828c58287f82837827,
        0xec827a08275282701826af8265b82606825af82556824fc824a182444823e682,
        0x38782327822c582263822008219c82138820d28206c8200581f9e81f3681ece8,
        0x1e6681dfd81d9381d2a81cc081c5681beb81b8181b1681aac81a41819d68196c,
        0x81901818968182c817c281757816ed8168381619815b081546814dd814748140,
        0xc813a38133b812d38126c812058119e81137810d18106b8100680fa080f3c80e,
        0xd780e7380e1080dad80d4a80ce780c8580c2480bc380b6280b0180aa180a4280,
        0x9e38098480926808c88086b8080e807b180755806f98069e80643805e98058f8,
        0x0535804dc804838042b803d38037c80324802ce8027880222801cc8017780123,
        0x800cf8007b800277ffd57ff827ff307fede7fe8d7fe3c7fdeb7fd9b7fd4b7fcf,
        0xc7fcac7fc5e7fc107fbc27fb747fb277fada7fa8e7fa417f9f67f9aa7f95f7f9,
        0x157f8ca7f8807f8377f7ee7f7a57f75c7f7147f6cc7f6847f63d7f5f67f5b07f,
        0x56a7f5247f4de7f4997f4547f40f7f3cb7f3877f3437f3007f2bd7f27a7f2377,
        0xf1f57f1b37f1727f1307f0ef7f0af7f06e7f02e7efee7efaf7ef6f7ef307eef2,
        0x7eeb37ee757ee377edf97edbc7ed7f7ed427ed057ecc97ec8d7ec517ec157ebd,
        0xa7eb9f7eb647eb2a7eaef7eab57ea7b7ea427ea087e9cf7e9967e95e7e9257e8,
        0xed7e8b57e87d7e8467e80f7e7d87e7a17e76a7e7347e6fe7e6c87e6927e65c7e,
        0x6277e5f27e5bd7e5887e5547e5207e4ec7e4b87e4847e4517e41d7e3ea7e3b87,
        0xe3857e3527e3207e2ee7e2bc7e28b7e2597e2287e1f77e1c67e1957e1647e134,
        0x7e1047e0d47e0a47e0747e0457e0157dfe67dfb77df897df5a7df2c7defd7dec,
        0xf7dea17de737de467de187ddeb7ddbe7dd917dd647dd387dd0b7dcdf7dcb37dc,
        0x877dc5b7dc2f7dc047dbd87dbad7db827db577db2c7db027dad77daad7da837d,
        0xa597da2f7da057d9dc7d9b27d9897d9607d9377d90e7d8e57d8bd7d8947d86c7,
        0xd8447d81c7d7f47d7cc7d7a47d77d7d7557d72e7d7077d6e07d6b97d6927d66c,
        0x7d6457d61f7d5f97d5d37d5ad7d5877d5617d53b7d5167d4f17d4cb7d4a67d48,
        0x17d45c7d4387d4137d3ee7d3ca7d3a67d3827d35e7d33a7d3167d2f27d2cf7d2,
        0xab7d2887d2647d2417d21e7d1fb7d1d97d1b67d1937d1717d14e7d12c7d10a7d,
        0x0e87d0c67d0a47d0827d0617d03f7d01e7cffc7cfdb7cfba7cf997cf787cf577,
        0xcf377cf167cef67ced57ceb57ce957ce747ce547ce347ce157cdf57cdd57cdb6,
        0x7cd967cd777cd587cd397cd197ccfa7ccdc7ccbd7cc9e7cc807cc617cc437cc2,
        0x47cc067cbe87cbca7cbac7cb8e7cb707cb527cb357cb177cafa7cadc7cabf7ca,
        0xa27ca857ca687ca4b7ca2e7ca117c9f57c9d87c9bb7c99f7c9837c9667c94a7c,
        0x92e7c9127c8f67c8da7c8be7c8a37c8877c86c7c8507c8357c8197c7fe7c7e37,
        0xc7c87c7ad7c7927c7777c75c7c7427c7277c70d7c6f27c6d87c6bd7c6a37c689,
        0x7c66f7c6557c63b7c6217c6077c5ee7c5d47c5ba7c5a17c5887c56e7c5557c53,
        0xc7c5227c5097c4f07c4d77c4bf7c4a67c48d7c4747c45c7c4437c42b7c4137c3,
        0xfa7c3e27c3ca7c3b27c39a7c3827c36a7c3527c33a7c3227c30b7c2f37c2dc7c,
        0x2c47c2ad7c2967c27e7c2677c2507c2397c2227c20b7c1f47c1dd7c1c77c1b07,
        0xc1997c1837c16c7c1567c1407c1297c1137c0fd7c0e77c0d17c0bb7c0a57c08f,
        0x7c0797c0637c04e7c0387c0227c00d7bff77bfe27bfcd7bfb77bfa27bf8d7bf7,
        0x87bf637bf4e7bf397bf247bf0f7befb7bee67bed17bebd7bea87be947be7f7be,
        0x6b7be577be427be2e7be1a7be067bdf27bdde7bdca7bdb67bda37bd8f7bd7b7b,
        0xd687bd547bd407bd2d7bd1a7bd067bcf37bce07bccc7bcb97bca67bc937bc807,
        0xbc6d7bc5a7bc487bc357bc227bc0f7bbfd7bbea7bbd87bbc57bbb37bba07bb8e,
        0x7bb7c7bb6a7bb577bb457bb337bb217bb0f7bafd7baec7bada7bac87bab67baa,
        0x57ba937ba827ba707ba5f7ba4d7ba3c7ba2b7ba197ba087b9f77b9e67b9d57b9,
        0xc47b9b37b9a27b9917b9807b96f7b95f7b94e7b93d7b92d7b91c7b90c7b8fb7b,
        0x8eb7b8db7b8ca7b8ba7b8aa7b89a7b8897b8797b8697b8597b8497b83a7b82a7,
        0xb81a7b80a7b7fb7b7eb7b7db7b7cc7b7bc7b7ad7b79d7b78e7b77f7b76f7b760,
        0x7b7517b7427b7337b7247b7157b7067b6f77b6e87b6d97b6ca7b6bb7b6ad7b69,
        0xe7b68f7b6817b6727b6647b6557b6477b6387b62a7b61c7b60e7b5ff7b5f17b5,
        0xe37b5d57b5c77b5b97b5ab7b59d7b5907b5827b5747b5667b5597b54b7b53d7b,
        0x5307b5227b5157b5077b4fa7b4ed7b4df7b4d27b4c57b4b87b4ab7b49e7b4917,
        0xb4837b4777b46a7b45d7b4507b4437b4367b42a7b41d7b4107b4047b3f77b3eb,
        0x7b3de7b3d27b3c57b3b97b3ad7b3a07b3947b3887b37c7b3707b3647b3587b34,
        0xc7b3407b3347b3287b31c7b3107b3057b2f97b2ed7b2e27b2d67b2ca7b2bf7b2,
        0xb47b2a87b29d7b2917b2867b27b7b2707b2647b2597b24e7b2437b2387b22d7b,
        0x2227b2177b20c7b2017b1f77b1ec7b1e17b1d67b1cc7b1c17b1b77b1ac7b1a27,
        0xb1977b18d7b1827b1787b16e7b1637b1597b14f7b1457b13b7b1317b1277b11d,
        0x7b1137b1097b0ff7b0f57b0eb7b0e27b0d87b0ce7b0c47b0bb7b0b17b0a87b09,
        0xe7b0957b08b7b0827b0797b06f7b0667b05d7b0547b04b7b0417b0387b02f7b0,
        0x267b01d7b0147b00c7b0037affa7aff17afe87afe07afd77afce7afc67afbd7a,
        0xfb57afac7afa47af9b7af937af8b7af827af7a7af727af6a7af627af5a7af517,
        0xaf497af417af397af327af2a7af227af1a7af127af0b7af037aefb7aef47aeec,
        0x7aee47aedd7aed67aece7aec77aebf7aeb87aeb17aea97aea27ae9b7ae947ae8,
        0xd7ae867ae7f7ae787ae717ae6a7ae637ae5c7ae557ae4f7ae487ae417ae3b7ae,
        0x347ae2d7ae277ae207ae1a7ae147ae0d7ae077ae017adfa7adf47adee7ade87a,
        0xde27addb7add57adcf7adc97adc37adbe7adb87adb27adac7ada67ada17ad9b7,
        0xad957ad907ad8a7ad857ad7f7ad7a7ad747ad6f7ad6a7ad647ad5f7ad5a7ad55,
        0x7ad4f7ad4a7ad457ad407ad3b7ad367ad317ad2c7ad287ad237ad1e7ad197ad1,
        0x57ad107ad0b7ad077ad027acfe7acf97acf57acf07acec7ace87ace37acdf7ac,
        0xdb7acd77acd37accf7accb7acc77acc37acbf7acbb7acb77acb37acaf7acac7a,
        0xca87aca47aca17ac9d7ac9a7ac967ac937ac8f7ac8c7ac887ac857ac827ac7f7,
        0xac7c7ac787ac757ac727ac6f7ac6c7ac697ac667ac637ac617ac5e7ac5b7ac58,
        0x7ac567ac537ac507ac4e7ac4b7ac497ac467ac447ac427ac3f7ac3d7ac3b7ac3,
        0x97ac377ac347ac327ac307ac2e7ac2c7ac2a7ac297ac277ac257ac237ac227ac,
        0x207ac1e7ac1d7ac1b7ac1a7ac187ac177ac157ac147ac137ac127ac107ac0f7a,
        0xc0e7ac0d7ac0c7ac0b7ac0a7ac097ac087ac077ac077ac067ac057ac057ac047,
        0xac037ac037ac027ac027ac027ac017ac017ac017ac007ac007ac007ac007ac00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 203 235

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
        checkHeight grid (reachTick 203 235) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 203 235 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 203 235 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP203P235
