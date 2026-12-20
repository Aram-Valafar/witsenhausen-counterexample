import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP215P248

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x0000085ffe85ff685fea85fd885fc285fa885f8885f6485f3b85f0e85edc85ea,
        0x785e6d85e2f85ded85da785d5e85d1185cc185c6e85c1785bbe85b6285b0385a,
        0xa285a3f859d985971859078589b8582d857be8574e856dc85668855f48557e85,
        0x50785490854188539f85325852ab85230851b585139850be8504284fc684f498,
        0x4ecd84e5184dd584d5884cdc84c6084be584b6984aee84a73849f88497e84904,
        0x8488b848118479984720846a984631845ba84544844ce84459843e484370842f,
        0xc8428984217841a584133840c28405283fe383f7383f0583e9783e2a83dbd83d,
        0x5183ce683c7b83c1183ba783b3e83ad583a6e83a06839a083939838d48386f83,
        0x80b837a783744836e18367f8361e835bd8355d834fd8349e8343f833e1833838,
        0x3326832ca8326e83212831b88315d83103830aa8305182ff982fa182f4a82ef3,
        0x82e9d82e4782df282d9d82d4882cf582ca182c4e82bfc82baa82b5882b0782ab,
        0x682a6682a16829c78297882929828db8288e82840827f4827a78275b82710826,
        0xc48267a8262f825e58259b8255282509824c18247982431823ea823a38235c82,
        0x316822d08228a8224582200821bc8217882134820f0820ad8206a8202881fe68,
        0x1fa481f6281f2181ee081ea081e5f81e1f81de081da081d6181d2381ce481ca6,
        0x81c6881c2b81bed81bb081b7481b3781afb81abf81a8481a4881a0d819d28199,
        0x88195e81924818ea818b0818778183e81805817cd817958175d81725816ee816,
        0xb68167f8164981612815dc815a6815708153a81505814d08149b814668143281,
        0x3fe813ca81396813628132f812fc812c9812968126381231811ff811cd8119b8,
        0x116a8113881107810d6810a681075810458101580fe580fb580f8580f5680f27,
        0x80ef880ec980e9a80e6c80e3e80e0f80de280db480d8680d5980d2c80cff80cd,
        0x280ca580c7880c4c80c2080bf480bc880b9c80b7180b4580b1a80aef80ac480a,
        0x9980a6f80a4480a1a809f0809c68099c809738094980920808f6808cd808a480,
        0x87c808538082b80802807da807b28078a807628073b80713806ec806c58069e8,
        0x0677806508062980603805dc805b6805908056a805448051e804f9804d3804ae,
        0x80489804638043f8041a803f5803d0803ac80387803638033f8031b802f7802d,
        0x4802b08028c802698024680223801ff801dd801ba80197801748015280130801,
        0x0d800eb800c9800a7800858006480042800217ffff7ffde7ffbd7ff9c7ff7b7f,
        0xf5a7ff397ff197fef87fed87feb77fe977fe777fe577fe377fe177fdf77fdd87,
        0xfdb87fd997fd797fd5a7fd3b7fd1c7fcfd7fcde7fcc07fca17fc827fc647fc45,
        0x7fc277fc097fbeb7fbcd7fbaf7fb917fb737fb567fb387fb1b7fafd7fae07fac,
        0x37faa67fa897fa6c7fa4f7fa327fa167f9f97f9dd7f9c07f9a47f9887f96b7f9,
        0x4f7f9337f9187f8fc7f8e07f8c47f8a97f88d7f8727f8567f83b7f8207f8057f,
        0x7ea7f7cf7f7b47f7997f77f7f7647f74a7f72f7f7157f6fa7f6e07f6c67f6ac7,
        0xf6927f6787f65e7f6447f62b7f6117f5f87f5de7f5c57f5ab7f5927f5797f560,
        0x7f5477f52e7f5157f4fc7f4e37f4cb7f4b27f4997f4817f4697f4507f4387f42,
        0x07f4087f3f07f3d87f3c07f3a87f3907f3787f3617f3497f3327f31a7f3037f2,
        0xec7f2d47f2bd7f2a67f28f7f2787f2617f24a7f2337f21d7f2067f1ef7f1d97f,
        0x1c27f1ac7f1967f17f7f1697f1537f13d7f1277f1117f0fb7f0e57f0cf7f0ba7,
        0xf0a47f08e7f0797f0637f04e7f0397f0237f00e7eff97efe47efcf7efba7efa5,
        0x7ef907ef7b7ef667ef517ef3d7ef287ef147eeff7eeeb7eed67eec27eeae7ee9,
        0xa7ee867ee717ee5d7ee497ee357ee227ee0e7edfa7ede67edd37edbf7edac7ed,
        0x987ed857ed717ed5e7ed4b7ed387ed247ed117ecfe7eceb7ecd87ecc57ecb37e,
        0xca07ec8d7ec7a7ec687ec557ec437ec307ec1e7ec0b7ebf97ebe77ebd57ebc27,
        0xebb07eb9e7eb8c7eb7a7eb687eb577eb457eb337eb217eb107eafe7eaed7eadb,
        0x7eaca7eab87eaa77ea957ea847ea737ea627ea517ea407ea2f7ea1e7ea0d7e9f,
        0xc7e9eb7e9da7e9c97e9b97e9a87e9987e9877e9777e9667e9567e9457e9357e9,
        0x257e9157e9047e8f47e8e47e8d47e8c47e8b47e8a47e8947e8857e8757e8657e,
        0x8567e8467e8367e8277e8177e8087e7f97e7e97e7da7e7cb7e7bb7e7ac7e79d7,
        0xe78e7e77f7e7707e7617e7527e7437e7347e7267e7177e7087e6fa7e6eb7e6dc,
        0x7e6ce7e6bf7e6b17e6a37e6947e6867e6787e6697e65b7e64d7e63f7e6317e62,
        0x37e6157e6077e5f97e5eb7e5de7e5d07e5c27e5b47e5a77e5997e58c7e57e7e5,
        0x717e5637e5567e5497e53b7e52e7e5217e5147e5077e4f97e4ec7e4df7e4d27e,
        0x4c57e4b97e4ac7e49f7e4927e4857e4797e46c7e45f7e4537e4467e43a7e42d7,
        0xe4217e4157e4087e3fc7e3f07e3e37e3d77e3cb7e3bf7e3b37e3a77e39b7e38f,
        0x7e3837e3777e36b7e3607e3547e3487e33d7e3317e3257e31a7e30e7e3037e2f,
        0x77e2ec7e2e17e2d57e2ca7e2bf7e2b47e2a87e29d7e2927e2877e27c7e2717e2,
        0x667e25b7e2507e2467e23b7e2307e2257e21b7e2107e2057e1fb7e1f07e1e67e,
        0x1db7e1d17e1c77e1bc7e1b27e1a87e19d7e1937e1897e17f7e1757e16b7e1617,
        0xe1577e14d7e1437e1397e12f7e1267e11c7e1127e1087e0ff7e0f57e0ec7e0e2,
        0x7e0d97e0cf7e0c67e0bc7e0b37e0aa7e0a07e0977e08e7e0857e07c7e0737e06,
        0x97e0607e0577e04e7e0467e03d7e0347e02b7e0227e01a7e0117e0087e0007df,
        0xf77dfee7dfe67dfdd7dfd57dfcd7dfc47dfbc7dfb47dfab7dfa37df9b7df937d,
        0xf8b7df837df7a7df727df6a7df637df5b7df537df4b7df437df3b7df347df2c7,
        0xdf247df1d7df157df0e7df067deff7def77def07dee87dee17deda7ded27decb,
        0x7dec47debd7deb67deaf7dea87dea17de9a7de937de8c7de857de7e7de777de7,
        0x07de6a7de637de5c7de567de4f7de497de427de3c7de357de2f7de287de227de,
        0x1c7de157de0f7de097de037ddfd7ddf77ddf17ddea7dde57dddf7ddd97ddd37d,
        0xdcd7ddc77ddc17ddbc7ddb67ddb07ddab7dda57dd9f7dd9a7dd947dd8f7dd8a7,
        0xdd847dd7f7dd7a7dd747dd6f7dd6a7dd657dd607dd5a7dd557dd507dd4b7dd46,
        0x7dd417dd3d7dd387dd337dd2e7dd297dd257dd207dd1b7dd177dd127dd0e7dd0,
        0x97dd057dd007dcfc7dcf87dcf37dcef7dceb7dce77dce37dcde7dcda7dcd67dc,
        0xd27dcce7dcca7dcc77dcc37dcbf7dcbb7dcb77dcb47dcb07dcac7dca97dca57d,
        0xca27dc9e7dc9b7dc977dc947dc907dc8d7dc8a7dc877dc837dc807dc7d7dc7a7,
        0xdc777dc747dc717dc6e7dc6b7dc687dc657dc637dc607dc5d7dc5b7dc587dc55,
        0x7dc537dc507dc4e7dc4b7dc497dc467dc447dc427dc407dc3d7dc3b7dc397dc3,
        0x77dc357dc337dc317dc2f7dc2d7dc2b7dc297dc287dc267dc247dc227dc217dc,
        0x1f7dc1e7dc1c7dc1b7dc197dc187dc167dc157dc147dc137dc117dc107dc0f7d,
        0xc0e7dc0d7dc0c7dc0b7dc0a7dc097dc087dc077dc077dc067dc057dc057dc047,
        0xdc047dc037dc037dc027dc027dc017dc017dc017dc017dc007dc007dc007dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x85fff85ffa85ff085fe185fcd85fb585f9885f7685f4f85f2485ef585ec185e8,
        0xa85e4e85e0e85dca85d8285d3785ce985c9785c4285beb85b9085b3385ad385a,
        0x7085a0c859a58593c858d185864857f68578685714856a28562e855b98554285,
        0x4cb85454853db85361852e88526d851f285177850fb850808500484f8784f0b8,
        0x4e8f84e1384d9684d1a84c9e84c2284ba784b2b84ab084a35849bb84941848c7,
        0x8484e847d58475c846e48466d845f68457f84509844938441e843aa84336842c,
        0x284250841dd8416c840fb8408a8401a83fab83f3c83ece83e6083df383d8783d,
        0x1b83cb083c4683bdc83b7283b0983aa183a3a839d38396c83907838a18383d83,
        0x7d98377583712836b08364e835ed8358d8352d834cd8346e83410833b2833558,
        0x32f88329c83240831e58318a83130830d78307e8302582fcd82f7582f1e82ec8,
        0x82e7282e1c82dc782d7382d1e82ccb82c7882c2582bd382b8182b2f82ade82a8,
        0xe82a3e829ee8299f8295082902828b4828678281a827cd8278182735826ea826,
        0x9f826548260a825c0825778252e824e58249d824558240d823c68237f8233982,
        0x2f3822ad8226882223821de8219a8215682112820cf8208c820498200781fc58,
        0x1f8381f4281f0181ec081e7f81e3f81dff81dc081d8181d4281d0381cc581c87,
        0x81c4981c0c81bcf81b9281b5581b1981add81aa181a6681a2b819f0819b58197,
        0xb8194081907818cd818948185b81822817e9817b1817798174181709816d2816,
        0x9b816648162d815f7815c18158b8155581520814ea814b5814818144c8141881,
        0x3e3813b08137c8134881315812e2812af8127d8124a81218811e6811b4811828,
        0x115181120810ef810be8108d8105d8102d80ffd80fcd80f9d80f6e80f3e80f0f,
        0x80ee080eb280e8380e5580e2780df880dcb80d9d80d7080d4280d1580ce880cb,
        0xb80c8f80c6280c3680c0a80bde80bb280b8680b5b80b3080b0580ada80aaf80a,
        0x8480a5a80a2f80a05809db809b1809878095e809348090b808e2808b98089080,
        0x8678083f80816807ee807c68079e807768074f8072780700806d8806b18068a8,
        0x06638063d80616805ef805c9805a38057d80557805318050b804e6804c08049b,
        0x80476804518042c80407803e3803be8039a80375803518032d80309802e5802c,
        0x28029e8027b802578023480211801ee801cb801a88018680163801418011e800,
        0xfc800da800b880096800758005380031800107ffef7ffcd7ffac7ff8b7ff6a7f,
        0xf4a7ff297ff087fee87fec77fea77fe877fe677fe477fe277fe077fde87fdc87,
        0xfda97fd897fd6a7fd4b7fd2c7fd0d7fcee7fccf7fcb07fc927fc737fc557fc36,
        0x7fc187fbfa7fbdc7fbbe7fba07fb827fb657fb477fb2a7fb0c7faef7fad27fab,
        0x47fa977fa7a7fa5e7fa417fa247fa077f9eb7f9ce7f9b27f9967f97a7f95d7f9,
        0x417f9257f90a7f8ee7f8d27f8b67f89b7f8807f8647f8497f82e7f8137f7f77f,
        0x7dc7f7c27f7a77f78c7f7717f7577f73c7f7227f7087f6ed7f6d37f6b97f69f7,
        0xf6857f66b7f6517f6387f61e7f6047f5eb7f5d17f5b87f59f7f5857f56c7f553,
        0x7f53a7f5217f5087f4f07f4d77f4be7f4a67f48d7f4757f45c7f4447f42c7f41,
        0x47f3fc7f3e47f3cc7f3b47f39c7f3847f36d7f3557f33d7f3267f30f7f2f77f2,
        0xe07f2c97f2b27f29a7f2837f26c7f2567f23f7f2287f2117f1fb7f1e47f1ce7f,
        0x1b77f1a17f18a7f1747f15e7f1487f1327f11c7f1067f0f07f0da7f0c47f0af7,
        0xf0997f0847f06e7f0597f0437f02e7f0197f0037efee7efd97efc47efaf7ef9a,
        0x7ef857ef717ef5c7ef477ef337ef1e7ef097eef57eee17eecc7eeb87eea47ee9,
        0x07ee7b7ee677ee537ee3f7ee2c7ee187ee047edf07eddd7edc97edb57eda27ed,
        0x8e7ed7b7ed687ed547ed417ed2e7ed1b7ed087ecf57ece27eccf7ecbc7eca97e,
        0xc967ec847ec717ec5e7ec4c7ec397ec277ec157ec027ebf07ebde7ebcc7ebb97,
        0xeba77eb957eb837eb717eb607eb4e7eb3c7eb2a7eb187eb077eaf57eae47ead2,
        0x7eac17eaaf7ea9e7ea8d7ea7c7ea6a7ea597ea487ea377ea267ea157ea047e9f,
        0x37e9e37e9d27e9c17e9b07e9a07e98f7e97f7e96e7e95e7e94e7e93d7e92d7e9,
        0x1d7e90c7e8fc7e8ec7e8dc7e8cc7e8bc7e8ac7e89c7e88d7e87d7e86d7e85d7e,
        0x84e7e83e7e82f7e81f7e8107e8007e7f17e7e27e7d27e7c37e7b47e7a57e7967,
        0xe7867e7777e7687e75a7e74b7e73c7e72d7e71e7e7107e7017e6f27e6e47e6d5,
        0x7e6c77e6b87e6aa7e69b7e68d7e67f7e6717e6627e6547e6467e6387e62a7e61,
        0xc7e60e7e6007e5f27e5e57e5d77e5c97e5bb7e5ae7e5a07e5927e5857e5777e5,
        0x6a7e55d7e54f7e5427e5357e5277e51a7e50d7e5007e4f37e4e67e4d97e4cc7e,
        0x4bf7e4b27e4a57e4987e48c7e47f7e4727e4667e4597e44d7e4407e4347e4277,
        0xe41b7e40e7e4027e3f67e3ea7e3dd7e3d17e3c57e3b97e3ad7e3a17e3957e389,
        0x7e37d7e3717e3667e35a7e34e7e3427e3377e32b7e3207e3147e3097e2fd7e2f,
        0x27e2e67e2db7e2d07e2c47e2b97e2ae7e2a37e2987e28d7e2827e2777e26c7e2,
        0x617e2567e24b7e2407e2357e22b7e2207e2157e20b7e2007e1f67e1eb7e1e17e,
        0x1d67e1cc7e1c17e1b77e1ad7e1a37e1987e18e7e1847e17a7e1707e1667e15c7,
        0xe1527e1487e13e7e1347e12a7e1217e1177e10d7e1047e0fa7e0f07e0e77e0dd,
        0x7e0d47e0ca7e0c17e0b87e0ae7e0a57e09c7e0927e0897e0807e0777e06e7e06,
        0x57e05c7e0537e04a7e0417e0387e02f7e0277e01e7e0157e00d7e0047dffb7df,
        0xf37dfea7dfe27dfd97dfd17dfc87dfc07dfb87dfaf7dfa77df9f7df977df8f7d,
        0xf877df7f7df767df6e7df677df5f7df577df4f7df477df3f7df387df307df287,
        0xdf207df197df117df0a7df027defb7def37deec7dee57dedd7ded67decf7dec8,
        0x7dec07deb97deb27deab7dea47de9d7de967de8f7de887de817de7b7de747de6,
        0xd7de667de607de597de527de4c7de457de3f7de387de327de2c7de257de1f7de,
        0x197de127de0c7de067de007ddfa7ddf47dded7dde77dde27dddc7ddd67ddd07d,
        0xdca7ddc47ddbe7ddb97ddb37ddad7dda87dda27dd9d7dd977dd927dd8c7dd877,
        0xdd817dd7c7dd777dd727dd6c7dd677dd627dd5d7dd587dd537dd4e7dd497dd44,
        0x7dd3f7dd3a7dd357dd317dd2c7dd277dd227dd1e7dd197dd157dd107dd0c7dd0,
        0x77dd037dcfe7dcfa7dcf67dcf17dced7dce97dce57dce17dcdc7dcd87dcd47dc,
        0xd07dccc7dcc87dcc57dcc17dcbd7dcb97dcb57dcb27dcae7dcaa7dca77dca37d,
        0xca07dc9c7dc997dc957dc927dc8f7dc8b7dc887dc857dc827dc7f7dc7c7dc787,
        0xdc757dc727dc707dc6d7dc6a7dc677dc647dc617dc5f7dc5c7dc597dc577dc54,
        0x7dc517dc4f7dc4c7dc4a7dc487dc457dc437dc417dc3e7dc3c7dc3a7dc387dc3,
        0x67dc347dc327dc307dc2e7dc2c7dc2a7dc287dc277dc257dc237dc227dc207dc,
        0x1e7dc1d7dc1b7dc1a7dc187dc177dc167dc147dc137dc127dc117dc107dc0e7d,
        0xc0d7dc0c7dc0b7dc0a7dc0a7dc097dc087dc077dc067dc067dc057dc047dc047,
        0xdc037dc037dc027dc027dc027dc017dc017dc017dc007dc007dc007dc007dc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 215 248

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
        checkHeight grid (reachTick 215 248) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 215 248 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid441 : Done (Earns Charts.extra .late₁ .fourth true)
        .late₁ .fourth true 215 248 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP215P248
