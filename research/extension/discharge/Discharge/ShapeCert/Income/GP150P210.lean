import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P210

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007c7e77c79c7c7227c6797c5a57c4ad7c38e7c2537c0fc7bf8d7be0b7bc7,
        0xa7badc7b9347b7847b5d07b4197b2617b0a97aef27ad3e7ab8e7a9e17a8377a6,
        0x937a4f57a35b7a1c77a03979eb079d2e79bb279a3b798cb7975f795fa7949b79,
        0x341791ed7909d78f5378e0e78ccf78b9478a5e7892d78801786d8785b5784957,
        0x837a78263781507804077f3577e2d77d2977c2877b2b77a317793b7784777757,
        0x7766a7758077498773b4772d2771f3771177703e76f6776e9276dc076cf076c2,
        0x376b5876a8f769c8769047684176781766c3766067654c76494763dd76328762,
        0x75761c4761157606775fbb75f1075e6775dc075d1a75c7675bd375b3275a9275,
        0x9f475957758bb7582175788756f07565a755c5755317549e7540d7537c752ed7,
        0x525f751d375147750bc7503374faa74f2374e9d74e1774d9374d0f74c8d74c0b,
        0x74b8b74b0b74a8d74a0f74992749167489b74821747a77472f746b774640745c,
        0xa74555744e07446d743fa7438774316742a574235741c674157740e97407c740,
        0x0f73fa373f3873ece73e6473dfa73d9273d2a73cc373c5c73bf673b9073b2b73,
        0xac773a6373a007399d7393b738da7387973818737b873759736fa7369c7363e7,
        0x35e17358473528734cc7347173416733bc7336273309732b073257731ff731a8,
        0x73151730fa730a47304e72ff972fa472f5072efc72ea872e5572e0272db072d5,
        0xe72d0c72cbb72c6a72c1a72bca72b7a72b2b72adc72a8d72a3f729f1729a4729,
        0x577290a728be7287272826727db7279072745726fb726b1726677261e725d572,
        0x58c72544724fc724b47246d72426723df72398723527230c722c7722817223c7,
        0x21f8721b37216f7212b720e8720a4720617201f71fdc71f9a71f5871f1771ed5,
        0x71e9471e5371e1371dd271d9271d5271d1371cd471c9571c5671c1771bd971b9,
        0xb71b5d71b1f71ae271aa571a6871a2b719ef719b3719777193b71900718c4718,
        0x897184e71814717d97179f717657172c716f2716b971680716477160e715d671,
        0x59d715657152d714f6714be714877145071419713e2713ac713767133f7130a7,
        0x12d47129e7126971234711ff711ca71195711617112d710f9710c5710917105e,
        0x7102a70ff770fc470f9170f5f70f2c70efa70ec870e9670e6470e3370e0170dd,
        0x070d9f70d6e70d3d70d0c70cdc70cab70c7b70c4b70c1b70bec70bbc70b8d70b,
        0x5e70b2f70b0070ad170aa270a7470a4670a17709e9709bc7098e709607093370,
        0x906708d8708ab7087f7085270825707f9707cd707a070774707497071d706f17,
        0x06c67069a7066f7064470619705ee705c4705997056f705457051a704f0704c7,
        0x7049d704737044a70420703f7703ce703a57037c703537032b70302702da702b,
        0x270289702617023a70212701ea701c37019b701747014d70126700ff700d8700,
        0xb17008a700647003e700176fff16ffcb6ffa56ff7f6ff5a6ff346ff0f6fee96f,
        0xec46fe9f6fe7a6fe556fe306fe0b6fde76fdc26fd9e6fd796fd556fd316fd0d6,
        0xfce96fcc56fca26fc7e6fc5b6fc376fc146fbf16fbce6fbab6fb886fb656fb42,
        0x6fb206fafd6fadb6fab96fa966fa746fa526fa306fa0f6f9ed6f9cb6f9aa6f98,
        0x86f9676f9466f9256f9046f8e36f8c26f8a16f8806f8606f83f6f81f6f7ff6f7,
        0xde6f7be6f79e6f77e6f75e6f73f6f71f6f6ff6f6e06f6c06f6a16f6826f6636f,
        0x6446f6256f6066f5e76f5c86f5aa6f58b6f56d6f54e6f5306f5126f4f46f4d56,
        0xf4b86f49a6f47c6f45e6f4406f4236f4056f3e86f3cb6f3ae6f3906f3736f356,
        0x6f3396f31d6f3006f2e36f2c76f2aa6f28e6f2716f2556f2396f21d6f2016f1e,
        0x56f1c96f1ad6f1916f1766f15a6f13e6f1236f1086f0ec6f0d16f0b66f09b6f0,
        0x806f0656f04a6f0306f0156effa6efe06efc56efab6ef916ef766ef5c6ef426e,
        0xf286ef0e6eef46eeda6eec16eea76ee8d6ee746ee5a6ee416ee286ee0e6edf56,
        0xeddc6edc36edaa6ed916ed786ed5f6ed476ed2e6ed166ecfd6ece56eccc6ecb4,
        0x6ec9c6ec846ec6c6ec546ec3c6ec246ec0c6ebf46ebdc6ebc56ebad6eb966eb7,
        0xe6eb676eb506eb396eb216eb0a6eaf36eadc6eac56eaaf6ea986ea816ea6a6ea,
        0x546ea3d6ea276ea106e9fa6e9e46e9ce6e9b86e9a16e98b6e9766e9606e94a6e,
        0x9346e91e6e9096e8f36e8de6e8c86e8b36e89d6e8886e8736e85e6e8496e8346,
        0xe81f6e80a6e7f56e7e06e7cc6e7b76e7a26e78e6e7796e7656e7506e73c6e728,
        0x6e7146e7006e6ec6e6d76e6c46e6b06e69c6e6886e6746e6616e64d6e63a6e62,
        0x66e6136e5ff6e5ec6e5d96e5c66e5b26e59f6e58c6e5796e5666e5546e5416e5,
        0x2e6e51b6e5096e4f66e4e46e4d16e4bf6e4ac6e49a6e4886e4766e4646e4526e,
        0x4406e42e6e41c6e40a6e3f86e3e66e3d56e3c36e3b26e3a06e38f6e37d6e36c6,
        0xe35b6e3496e3386e3276e3166e3056e2f46e2e36e2d26e2c16e2b16e2a06e28f,
        0x6e27f6e26e6e25e6e24d6e23d6e22d6e21c6e20c6e1fc6e1ec6e1dc6e1cc6e1b,
        0xc6e1ac6e19c6e18c6e17d6e16d6e15d6e14e6e13e6e12f6e11f6e1106e1016e0,
        0xf16e0e26e0d36e0c46e0b56e0a66e0976e0886e0796e06a6e05c6e04d6e03e6e,
        0x0306e0216e0136e0046dff66dfe86dfd96dfcb6dfbd6dfaf6dfa16df936df856,
        0xdf776df696df5b6df4d6df406df326df256df176df096defc6deef6dee16ded4,
        0x6dec76deb96deac6de9f6de926de856de786de6b6de5e6de526de456de386de2,
        0xc6de1f6de126de066ddfa6dded6dde16ddd46ddc86ddbc6ddb06dda46dd986dd,
        0x8c6dd806dd746dd686dd5c6dd516dd456dd396dd2e6dd226dd176dd0b6dd006d,
        0xcf46dce96dcde6dcd36dcc76dcbc6dcb16dca66dc9b6dc906dc866dc7b6dc706,
        0xdc656dc5b6dc506dc466dc3b6dc316dc266dc1c6dc126dc076dbfd6dbf36dbe9,
        0x6dbdf6dbd56dbcb6dbc16dbb76dbad6dba36db9a6db906db866db7d6db736db6,
        0xa6db616db576db4e6db456db3b6db326db296db206db176db0e6db056dafc6da,
        0xf36daeb6dae26dad96dad16dac86dabf6dab76daaf6daa66da9e6da966da8d6d,
        0xa856da7d6da756da6d6da656da5d6da556da4d6da466da3e6da366da2f6da276,
        0xda1f6da186da116da096da026d9fb6d9f36d9ec6d9e56d9de6d9d76d9d06d9c9,
        0x6d9c26d9bb6d9b56d9ae6d9a76d9a06d99a6d9936d98d6d9866d9806d97a6d97,
        0x36d96d6d9676d9616d95b6d9556d94f6d9496d9436d93d6d9386d9326d92c6d9,
        0x276d9216d91b6d9166d9116d90b6d9066d9016d8fb6d8f66d8f16d8ec6d8e76d,
        0x8e26d8dd6d8d86d8d46d8cf6d8ca6d8c66d8c16d8bc6d8b86d8b46d8af6d8ab6,
        0xd8a76d8a26d89e6d89a6d8966d8926d88e6d88a6d8866d8836d87f6d87b6d877,
        0x6d8746d8706d86d6d8696d8666d8636d85f6d85c6d8596d8566d8536d8506d84,
        0xd6d84a6d8476d8446d8426d83f6d83c6d83a6d8376d8356d8326d8306d82e6d8,
        0x2c6d8296d8276d8256d8236d8216d81f6d81d6d81c6d81a6d8186d8176d8156d,
        0x8146d8126d8116d80f6d80e6d80d6d80c6d80a6d8096d8086d8076d8076d8066,
        0xd8056d8046d8046d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7c7f37c7c27c75f7c6cd7c60e7c5287c41d7c2ef7c1a67c0437beca7bd407bba,
        0x87ba057b8597b6a77b4f17b33a7b1827afcb7ae157ac637aab47a9097a7627a5,
        0xc17a4257a28f7a0fd79f7279ded79c6e79af47998179813796ab79549793ec79,
        0x2957914378ff778eaf78d6d78c3078af8789c4788957876b7864578524784067,
        0x82ed781d8780c777fb977eb077daa77ca777ba877aad779b5778c0777ce776e0,
        0x775f47750b77425773427726277185770aa76fd176efc76e2876d5876c8976bb,
        0xd76af376a2b76966768a2767e17672176664765a9764ef7643876382762ce762,
        0x1c7616c760bd7601075f6575ebb75e1375d6d75cc875c2475b8275ae275a4375,
        0x9a5759097586e757d47573c756a57560f7557b754e775455753c475335752a67,
        0x52197518d751017507774fee74f6674edf74e5a74dd574d5174cce74c4c74bcb,
        0x74b4b74acc74a4e749d074954748d87485e747e47476b746f37467c746057458,
        0xf7451a744a674433743c07434e742dd7426d741fd7418e74120740b27404573f,
        0xd973f6e73f0373e9973e2f73dc673d5e73cf673c8f73c2973bc373b5e73af973,
        0xa9573a31739ce7396c7390a738a973848737e8737897372a736cb7366d7360f7,
        0x35b273556734fa7349e73443733e97338f73335732dc732837322b731d37317c,
        0x73125730cf730797302372fce72f7a72f2572ed272e7e72e2b72dd972d8672d3,
        0x572ce372c9272c4272bf172ba272b5272b0372ab472a6672a18729ca7297d729,
        0x30728e4728987284c72800727b57276a72720726d67268c72642725f9725b072,
        0x56872520724d8724907244972402723bb723757232f722e9722a47225f7221a7,
        0x21d5721917214d72109720c6720837204071ffd71fbb71f7971f3771ef671eb5,
        0x71e7471e3371df271db271d7271d3371cf371cb471c7571c3671bf871bba71b7,
        0xc71b3e71b0171ac371a8671a4a71a0d719d171995719597191d718e2718a7718,
        0x6c71831717f7717bc71782717487170f716d57169c716637162a715f2715b971,
        0x5817154971511714da714a27146b71434713fe713c7713917135a71324712ef7,
        0x12b9712847124e71219711e4711b07117b7114771113710df710ab7107771044,
        0x7101170fde70fab70f7870f4670f1370ee170eaf70e7d70e4b70e1a70de870db,
        0x770d8670d5570d2570cf470cc470c9370c6370c3370c0470bd470ba570b7570b,
        0x4670b1770ae870aba70a8b70a5d70a2e70a00709d2709a570977709497091c70,
        0x8ef708c270895708687083c7080f707e3707b67078a7075e7073370707706db7,
        0x06b0706857065a7062f70604705d9705ae705847055a7052f70505704db704b2,
        0x704887045e704357040c703e2703b970391703687033f70316702ee702c67029,
        0xe702757024d70226701fe701d6701af70187701607013970112700eb700c4700,
        0x9e70077700517002a700046ffde6ffb86ff926ff6d6ff476ff216fefc6fed76f,
        0xeb16fe8c6fe676fe426fe1e6fdf96fdd46fdb06fd8b6fd676fd436fd1f6fcfb6,
        0xfcd76fcb36fc906fc6c6fc496fc266fc026fbdf6fbbc6fb996fb766fb546fb31,
        0x6fb0f6faec6faca6faa86fa856fa636fa416fa206f9fe6f9dc6f9bb6f9996f97,
        0x86f9566f9356f9146f8f36f8d26f8b16f8916f8706f8506f82f6f80f6f7ef6f7,
        0xce6f7ae6f78e6f76e6f74f6f72f6f70f6f6f06f6d06f6b16f6926f6726f6536f,
        0x6346f6156f5f66f5d86f5b96f59a6f57c6f55d6f53f6f5216f5036f4e56f4c76,
        0xf4a96f48b6f46d6f44f6f4326f4146f3f76f3d96f3bc6f39f6f3826f3656f348,
        0x6f32b6f30e6f2f16f2d56f2b86f29c6f27f6f2636f2476f22b6f20f6f1f36f1d,
        0x76f1bb6f19f6f1836f1686f14c6f1316f1156f0fa6f0df6f0c46f0a96f08d6f0,
        0x736f0586f03d6f0226f0086efed6efd26efb86ef9e6ef836ef696ef4f6ef356e,
        0xf1b6ef016eee76eecd6eeb46ee9a6ee806ee676ee4e6ee346ee1b6ee026ede96,
        0xedcf6edb66ed9e6ed856ed6c6ed536ed3a6ed226ed096ecf16ecd96ecc06eca8,
        0x6ec906ec786ec606ec486ec306ec186ec006ebe86ebd16ebb96eba26eb8a6eb7,
        0x36eb5b6eb446eb2d6eb166eaff6eae86ead16eaba6eaa36ea8c6ea766ea5f6ea,
        0x496ea326ea1c6ea056e9ef6e9d96e9c36e9ad6e9966e9806e96b6e9556e93f6e,
        0x9296e9146e8fe6e8e86e8d36e8bd6e8a86e8936e87e6e8686e8536e83e6e8296,
        0xe8146e7ff6e7eb6e7d66e7c16e7ad6e7986e7836e76f6e75b6e7466e7326e71e,
        0x6e70a6e6f66e6e16e6ce6e6ba6e6a66e6926e67e6e66a6e6576e6436e6306e61,
        0xc6e6096e5f66e5e26e5cf6e5bc6e5a96e5966e5836e5706e55d6e54a6e5376e5,
        0x256e5126e4ff6e4ed6e4da6e4c86e4b66e4a36e4916e47f6e46d6e45b6e4496e,
        0x4376e4256e4136e4016e3ef6e3de6e3cc6e3ba6e3a96e3976e3866e3746e3636,
        0xe3526e3416e3306e31e6e30d6e2fc6e2eb6e2db6e2ca6e2b96e2a86e2986e287,
        0x6e2766e2666e2556e2456e2356e2246e2146e2046e1f46e1e46e1d46e1c46e1b,
        0x46e1a46e1946e1856e1756e1656e1566e1466e1376e1276e1186e1086e0f96e0,
        0xea6e0db6e0cc6e0bc6e0ad6e09e6e0906e0816e0726e0636e0546e0466e0376e,
        0x0296e01a6e00c6dffd6dfef6dfe16dfd26dfc46dfb66dfa86df9a6df8c6df7e6,
        0xdf706df626df546df476df396df2b6df1e6df106df036def56dee86dedb6decd,
        0x6dec06deb36dea66de996de8c6de7f6de726de656de586de4b6de3f6de326de2,
        0x56de196de0c6de006ddf36dde76dddb6ddce6ddc26ddb66ddaa6dd9e6dd926dd,
        0x866dd7a6dd6e6dd626dd566dd4b6dd3f6dd336dd286dd1c6dd116dd056dcfa6d,
        0xcef6dce36dcd86dccd6dcc26dcb76dcac6dca16dc966dc8b6dc806dc756dc6b6,
        0xdc606dc556dc4b6dc406dc366dc2b6dc216dc176dc0c6dc026dbf86dbee6dbe4,
        0x6dbda6dbd06dbc66dbbc6dbb26dba86db9f6db956db8b6db826db786db6f6db6,
        0x56db5c6db526db496db406db376db2e6db256db1b6db126db0a6db016daf86da,
        0xef6dae66dade6dad56dacc6dac46dabb6dab36daaa6daa26da9a6da926da896d,
        0xa816da796da716da696da616da596da516da496da426da3a6da326da2b6da236,
        0xda1c6da146da0d6da056d9fe6d9f76d9f06d9e96d9e16d9da6d9d36d9cc6d9c6,
        0x6d9bf6d9b86d9b16d9aa6d9a46d99d6d9976d9906d98a6d9836d97d6d9776d97,
        0x06d96a6d9646d95e6d9586d9526d94c6d9466d9406d93a6d9356d92f6d9296d9,
        0x246d91e6d9196d9136d90e6d9096d9036d8fe6d8f96d8f46d8ef6d8ea6d8e56d,
        0x8e06d8db6d8d66d8d16d8cd6d8c86d8c36d8bf6d8ba6d8b66d8b16d8ad6d8a96,
        0xd8a56d8a06d89c6d8986d8946d8906d88c6d8886d8846d8816d87d6d8796d876,
        0x6d8726d86f6d86b6d8686d8646d8616d85e6d85b6d8586d8546d8516d84e6d84,
        0xc6d8496d8466d8436d8406d83e6d83b6d8396d8366d8346d8316d82f6d82d6d8,
        0x2b6d8286d8266d8246d8226d8206d81e6d81d6d81b6d8196d8176d8166d8146d,
        0x8136d8116d8106d80f6d80d6d80c6d80b6d80a6d8096d8086d8076d8066d8056,
        0xd8056d8046d8036d8036d8026d8026d8016d8016d8016d8006d8006d8006d800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 150 210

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
        checkHeight grid (reachTick 150 210) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 150 210 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 150 210 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 150 210 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 150 210 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 150 210 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 150 210 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 210 153088 154047 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 210 154048 154111 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 150 210 :=
    (Slice.join 154047
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 150 210 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP150P210
