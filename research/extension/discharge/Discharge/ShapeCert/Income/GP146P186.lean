import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P186

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000767fe767f8767ef767e2767d1767bd767a4767897676a7674776720766f,
        0x7766ca76699766667662f765f5765b87657876535764f0764a87645d7640f763,
        0xbf7636d76318762c1762677620c761ae7614f760ee7608b7602675fc075f5875,
        0xeee75e8375e1775daa75d3b75ccb75c5a75be875b7575b0175a8d75a17759a17,
        0x592a758b27583a757c275749756cf75655755db75560754e57546a753ee75373,
        0x752f77527b751ff75183751077508b7500f74f9374f1774e9b74e2074da474d2,
        0x974cad74c3274bb774b3d74ac274a48749ce74955748dc74863747ea74771746,
        0xf9746827460a745937451d744a674431743bb74346742d17425d741e97417674,
        0x102740907401e73fac73f3a73ec973e5973de973d7973d0a73c9b73c2d73bbf7,
        0x3b5173ae473a7873a0c739a073935738ca73860737f67378c73723736bb73653,
        0x735eb735847351d734b773451733eb7338673322732bd7325a731f6731937313,
        0x1730cf7306d7300c72fab72f4b72eeb72e8b72e2c72dce72d6f72d1172cb472c,
        0x5772bfa72b9e72b4272ae672a8b72a31729d67297c72923728c9728717281872,
        0x7c07276972711726ba726647260e725b8725627250d724b87246472410723bc7,
        0x236972316722c3722717221f721cd7217c7212b720da7208a7203a71fea71f9b,
        0x71f4c71efd71eaf71e6171e1371dc671d7971d2c71ce071c9371c4771bfc71bb,
        0x171b6671b1b71ad171a8771a3d719f3719aa7196171918718d07188871840717,
        0xf9717b17176a71724716dd71697716517160b715c6715817153c714f8714b371,
        0x46f7142b713e8713a4713617131f712dc7129a7125871216711d471193711527,
        0x1111710d071090710507101070fd070f9170f5170f1270ed470e9570e5770e19,
        0x70ddb70d9d70d6070d2270ce570ca970c6c70c3070bf370bb870b7c70b4070b0,
        0x570aca70a8f70a5470a1a709df709a57096b70932708f8708bf708867084d708,
        0x14707db707a37076b70733706fb706c37068c706557061e705e7705b07057a70,
        0x5437050d704d7704a27046c7043770401703cc70397703637032e702fa702c57,
        0x02917025d7022a701f6701c37018f7015c7012a700f7700c470092700607002d,
        0x6fffc6ffca6ff986ff676ff356ff046fed36fea26fe726fe416fe116fde06fdb,
        0x06fd806fd516fd216fcf16fcc26fc936fc646fc356fc066fbd86fba96fb7b6fb,
        0x4d6fb1e6faf16fac36fa956fa686fa3a6fa0d6f9e06f9b36f9866f9596f92d6f,
        0x9006f8d46f8a86f87c6f8506f8246f7f96f7cd6f7a26f7766f74b6f7206f6f56,
        0xf6cb6f6a06f6766f64b6f6216f5f76f5cd6f5a36f5796f5506f5266f4fd6f4d3,
        0x6f4aa6f4816f4586f4306f4076f3de6f3b66f38e6f3656f33d6f3156f2ed6f2c,
        0x66f29e6f2776f24f6f2286f2016f1da6f1b36f18c6f1656f13e6f1186f0f16f0,
        0xcb6f0a56f07f6f0596f0336f00d6efe86efc26ef9d6ef776ef526ef2d6ef086e,
        0xee36eebe6ee996ee756ee506ee2c6ee076ede36edbf6ed9b6ed776ed536ed306,
        0xed0c6ece96ecc56eca26ec7f6ec5b6ec386ec156ebf36ebd06ebad6eb8b6eb68,
        0x6eb466eb246eb016eadf6eabd6ea9b6ea7a6ea586ea366ea156e9f36e9d26e9b,
        0x16e9906e96f6e94e6e92d6e90c6e8eb6e8ca6e8aa6e88a6e8696e8496e8296e8,
        0x096e7e96e7c96e7a96e7896e7696e74a6e72a6e70b6e6ec6e6cc6e6ad6e68e6e,
        0x66f6e6506e6316e6136e5f46e5d56e5b76e5996e57a6e55c6e53e6e5206e5026,
        0xe4e46e4c66e4a86e48b6e46d6e44f6e4326e4156e3f76e3da6e3bd6e3a06e383,
        0x6e3666e3496e32d6e3106e2f36e2d76e2ba6e29e6e2826e2666e24a6e22d6e21,
        0x26e1f66e1da6e1be6e1a26e1876e16b6e1506e1346e1196e0fe6e0e36e0c86e0,
        0xad6e0926e0776e05c6e0416e0276e00c6dff26dfd76dfbd6dfa36df886df6e6d,
        0xf546df3a6df206df066deed6ded36deb96dea06de866de6d6de536de3a6de216,
        0xde076ddee6ddd56ddbc6dda36dd8b6dd726dd596dd416dd286dd0f6dcf76dcdf,
        0x6dcc66dcae6dc966dc7e6dc666dc4e6dc366dc1e6dc066dbef6dbd76dbbf6dba,
        0x86db906db796db626db4b6db336db1c6db056daee6dad76dac06daaa6da936da,
        0x7c6da666da4f6da386da226da0c6d9f56d9df6d9c96d9b36d99d6d9876d9716d,
        0x95b6d9456d92f6d91a6d9046d8ef6d8d96d8c46d8ae6d8996d8846d86e6d8596,
        0xd8446d82f6d81a6d8056d7f16d7dc6d7c76d7b26d79e6d7896d7756d7606d74c,
        0x6d7386d7236d70f6d6fb6d6e76d6d36d6bf6d6ab6d6976d6836d6706d65c6d64,
        0x86d6356d6216d60e6d5fb6d5e76d5d46d5c16d5ae6d59b6d5886d5756d5626d5,
        0x4f6d53c6d5296d5176d5046d4f16d4df6d4cc6d4ba6d4a86d4956d4836d4716d,
        0x45f6d44d6d43b6d4296d4176d4056d3f36d3e16d3d06d3be6d3ac6d39b6d3896,
        0xd3786d3666d3556d3446d3336d3226d3106d2ff6d2ee6d2dd6d2cd6d2bc6d2ab,
        0x6d29a6d28a6d2796d2686d2586d2486d2376d2276d2166d2066d1f66d1e66d1d,
        0x66d1c66d1b66d1a66d1966d1866d1766d1676d1576d1486d1386d1286d1196d1,
        0x0a6d0fa6d0eb6d0dc6d0cd6d0bd6d0ae6d09f6d0906d0816d0736d0646d0556d,
        0x0466d0386d0296d01a6d00c6cffd6cfef6cfe16cfd26cfc46cfb66cfa86cf9a6,
        0xcf8c6cf7e6cf706cf626cf546cf466cf396cf2b6cf1d6cf106cf026cef56cee7,
        0x6ceda6cecc6cebf6ceb26cea56ce986ce8b6ce7e6ce716ce646ce576ce4a6ce3,
        0xd6ce306ce246ce176ce0b6cdfe6cdf26cde56cdd96cdcc6cdc06cdb46cda86cd,
        0x9c6cd906cd846cd786cd6c6cd606cd546cd486cd3d6cd316cd256cd1a6cd0e6c,
        0xd036ccf76ccec6cce16ccd56ccca6ccbf6ccb46cca96cc9e6cc936cc886cc7d6,
        0xcc726cc676cc5d6cc526cc476cc3d6cc326cc286cc1e6cc136cc096cbff6cbf4,
        0x6cbea6cbe06cbd66cbcc6cbc26cbb86cbae6cba46cb9b6cb916cb876cb7e6cb7,
        0x46cb6b6cb616cb586cb4e6cb456cb3c6cb336cb296cb206cb176cb0e6cb056ca,
        0xfc6caf36caeb6cae26cad96cad06cac86cabf6cab76caae6caa66ca9d6ca956c,
        0xa8d6ca856ca7c6ca746ca6c6ca646ca5c6ca546ca4c6ca456ca3d6ca356ca2e6,
        0xca266ca1e6ca176ca0f6ca086ca016c9f96c9f26c9eb6c9e46c9dd6c9d56c9ce,
        0x6c9c76c9c16c9ba6c9b36c9ac6c9a56c99f6c9986c9926c98b6c9856c97e6c97,
        0x86c9726c96b6c9656c95f6c9596c9536c94d6c9476c9416c93b6c9356c9306c9,
        0x2a6c9246c91f6c9196c9146c90e6c9096c9046c8ff6c8f96c8f46c8ef6c8ea6c,
        0x8e56c8e06c8db6c8d66c8d16c8cd6c8c86c8c36c8bf6c8ba6c8b66c8b16c8ad6,
        0xc8a96c8a46c8a06c89c6c8986c8946c8906c88c6c8886c8846c8806c87d6c879,
        0x6c8756c8726c86e6c86b6c8676c8646c8616c85d6c85a6c8576c8546c8516c84,
        0xe6c84b6c8486c8456c8436c8406c83d6c83b6c8386c8366c8336c8316c82e6c8,
        0x2c6c82a6c8286c8266c8246c8226c8206c81e6c81c6c81a6c8196c8176c8156c,
        0x8146c8126c8116c80f6c80e6c80d6c80c6c80b6c80a6c8086c8086c8076c8066,
        0xc8056c8046c8046c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x767ff767fb767f4767e8767d9767c7767b1767977677976758767337670c766e,
        0x0766b27667f7664a76612765d7765987655776513764cc7648276436763e7763,
        0x9676342762ec7629476239761dd7617f7611e760bc7605875ff375f8b75f2375,
        0xeb975e4d75de075d7275d0375c9275c2175bae75b3b75ac775a52759dc759657,
        0x58ee75876757fe757857570c75692756177559d75522754a77542c753b075335,
        0x752b97523d751c175145750c97504d74fd174f5574ed974e5d74de274d6674ce,
        0xb74c7074bf574b7a74aff74a8574a0b74991749187489f74826747ad74735746,
        0xbd74646745cf74558744e17446b743f6743807430b7429774223741af7413c74,
        0x0c97405773fe573f7373f0273e9173e2173db173d4173cd273c6473bf673b887,
        0x3b1b73aae73a42739d67396a738ff738957382b737c173758736ef736877361f,
        0x735b773550734ea734847341e733b973354732ef7328b73228731c5731627310,
        0x07309e7303c72fdb72f7b72f1b72ebb72e5c72dfd72d9e72d4072ce272c8572c,
        0x2872bcc72b7072b1472ab972a5e72a03729a97294f728f67289d72844727ec72,
        0x7947273d726e67268f72639725e37258d72538724e37248e7243a723e6723927,
        0x233f722ec7229a72248721f6721a57215372103720b2720627201271fc371f74,
        0x71f2571ed671e8871e3a71ded71d9f71d5271d0671cb971c6d71c2271bd671b8,
        0xb71b4071af671aab71a6271a18719cf719857193d718f4718ac718647181c717,
        0xd57178e7174771700716ba716747162e715e9715a47155f7151a714d57149171,
        0x44d7140a713c67138371340712fd712bb7127971237711f5711b471172711317,
        0x10f1710b0710707103070ff070fb070f7170f3270ef370eb470e7670e3870dfa,
        0x70dbc70d7e70d4170d0470cc770c8a70c4e70c1270bd570b9a70b5e70b2370ae,
        0x770aac70a7170a37709fc709c2709887094e70915708db708a27086970830707,
        0xf8707bf707877074f70717706df706a8706707063970602705cc705957055f70,
        0x528704f2704bc70487704517041c703e7703b27037d7034870314702df702ab7,
        0x02777024370210701dc701a9701767014370110700dd700ab700797004670014,
        0x6ffe36ffb16ff7f6ff4e6ff1d6feec6febb6fe8a6fe596fe296fdf96fdc86fd9,
        0x86fd696fd396fd096fcda6fcab6fc7b6fc4c6fc1e6fbef6fbc06fb926fb646fb,
        0x356fb076fada6faac6fa7e6fa516fa246f9f66f9c96f99c6f9706f9436f9176f,
        0x8ea6f8be6f8926f8666f83a6f80e6f7e36f7b76f78c6f7616f7366f70b6f6e06,
        0xf6b56f68b6f6606f6366f60c6f5e26f5b86f58e6f5646f53b6f5116f4e86f4bf,
        0x6f4966f46d6f4446f41b6f3f36f3ca6f3a26f3796f3516f3296f3016f2da6f2b,
        0x26f28a6f2636f23b6f2146f1ed6f1c66f19f6f1786f1526f12b6f1056f0de6f0,
        0xb86f0926f06c6f0466f0206effa6efd56efaf6ef8a6ef656ef3f6ef1a6eef56e,
        0xed06eeac6ee876ee626ee3e6ee1a6edf56edd16edad6ed896ed656ed416ed1e6,
        0xecfa6ecd76ecb36ec906ec6d6ec4a6ec276ec046ebe16ebbf6eb9c6eb796eb57,
        0x6eb356eb126eaf06eace6eaac6ea8b6ea696ea476ea266ea046e9e36e9c16e9a,
        0x06e97f6e95e6e93d6e91c6e8fb6e8db6e8ba6e89a6e8796e8596e8396e8196e7,
        0xf96e7d96e7b96e7996e7796e75a6e73a6e71b6e6fb6e6dc6e6bd6e69e6e67f6e,
        0x6606e6416e6226e6036e5e56e5c66e5a86e5896e56b6e54d6e52f6e5116e4f36,
        0xe4d56e4b76e4996e47c6e45e6e4416e4236e4066e3e96e3cc6e3af6e3926e375,
        0x6e3586e33b6e31e6e3026e2e56e2c96e2ac6e2906e2746e2586e23b6e21f6e20,
        0x46e1e86e1cc6e1b06e1956e1796e15e6e1426e1276e10c6e0f06e0d56e0ba6e0,
        0x9f6e0846e0696e04f6e0346e0196dfff6dfe46dfca6dfb06df956df7b6df616d,
        0xf476df2d6df136def96dee06dec66deac6de936de796de606de476de2d6de146,
        0xddfb6dde26ddc96ddb06dd976dd7e6dd656dd4d6dd346dd1c6dd036dceb6dcd3,
        0x6dcba6dca26dc8a6dc726dc5a6dc426dc2a6dc126dbfb6dbe36dbcb6dbb46db9,
        0xc6db856db6d6db566db3f6db286db116dafa6dae36dacc6dab56da9e6da876da,
        0x716da5a6da446da2d6da176da016d9ea6d9d46d9be6d9a86d9926d97c6d9666d,
        0x9506d93a6d9256d90f6d8f96d8e46d8ce6d8b96d8a46d88e6d8796d8646d84f6,
        0xd83a6d8256d8106d7fb6d7e66d7d16d7bd6d7a86d7936d77f6d76b6d7566d742,
        0x6d72e6d7196d7056d6f16d6dd6d6c96d6b56d6a16d68d6d67a6d6666d6526d63,
        0xf6d62b6d6186d6046d5f16d5de6d5ca6d5b76d5a46d5916d57e6d56b6d5586d5,
        0x456d5336d5206d50d6d4fb6d4e86d4d66d4c36d4b16d49e6d48c6d47a6d4686d,
        0x4566d4446d4326d4206d40e6d3fc6d3ea6d3d86d3c76d3b56d3a46d3926d3816,
        0xd36f6d35e6d34d6d33b6d32a6d3196d3086d2f76d2e66d2d56d2c46d2b36d2a3,
        0x6d2926d2816d2716d2606d2506d23f6d22f6d21f6d20e6d1fe6d1ee6d1de6d1c,
        0xe6d1be6d1ae6d19e6d18e6d17e6d16f6d15f6d14f6d1406d1306d1216d1116d1,
        0x026d0f36d0e36d0d46d0c56d0b66d0a76d0986d0896d07a6d06b6d05c6d04e6d,
        0x03f6d0306d0226d0136d0056cff66cfe86cfda6cfcb6cfbd6cfaf6cfa16cf936,
        0xcf856cf776cf696cf5b6cf4d6cf3f6cf326cf246cf166cf096cefb6ceee6cee0,
        0x6ced36cec66ceb96ceab6ce9e6ce916ce846ce776ce6a6ce5d6ce506ce446ce3,
        0x76ce2a6ce1d6ce116ce046cdf86cdeb6cddf6cdd36cdc66cdba6cdae6cda26cd,
        0x966cd8a6cd7e6cd726cd666cd5a6cd4e6cd426cd376cd2b6cd206cd146cd086c,
        0xcfd6ccf26cce66ccdb6ccd06ccc56ccb96ccae6cca36cc986cc8d6cc836cc786,
        0xcc6d6cc626cc576cc4d6cc426cc386cc2d6cc236cc186cc0e6cc046cbf96cbef,
        0x6cbe56cbdb6cbd16cbc76cbbd6cbb36cba96cba06cb966cb8c6cb826cb796cb6,
        0xf6cb666cb5c6cb536cb4a6cb406cb376cb2e6cb256cb1c6cb136cb0a6cb016ca,
        0xf86caef6cae66cadd6cad56cacc6cac36cabb6cab26caaa6caa26ca996ca916c,
        0xa896ca816ca786ca706ca686ca606ca586ca506ca496ca416ca396ca316ca2a6,
        0xca226ca1b6ca136ca0c6ca046c9fd6c9f66c9ee6c9e76c9e06c9d96c9d26c9cb,
        0x6c9c46c9bd6c9b66c9b06c9a96c9a26c99b6c9956c98e6c9886c9816c97b6c97,
        0x56c96f6c9686c9626c95c6c9566c9506c94a6c9446c93e6c9386c9336c92d6c9,
        0x276c9226c91c6c9176c9116c90c6c9066c9016c8fc6c8f76c8f26c8ec6c8e76c,
        0x8e26c8de6c8d96c8d46c8cf6c8ca6c8c66c8c16c8bd6c8b86c8b46c8af6c8ab6,
        0xc8a76c8a26c89e6c89a6c8966c8926c88e6c88a6c8866c8826c87e6c87b6c877,
        0x6c8736c8706c86c6c8696c8666c8626c85f6c85c6c8596c8556c8526c84f6c84,
        0xc6c84a6c8476c8446c8416c83e6c83c6c8396c8376c8346c8326c8306c82d6c8,
        0x2b6c8296c8276c8256c8236c8216c81f6c81d6c81b6c8196c8186c8166c8156c,
        0x8136c8126c8106c80f6c80e6c80c6c80b6c80a6c8096c8086c8076c8066c8056,
        0xc8056c8046c8036c8036c8026c8026c8016c8016c8016c8006c8006c8006c800
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 146 186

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
        checkHeight grid (reachTick 146 186) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 146 186 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 146 186 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 146 186 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 146 186 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 146 186 :=
    scanned valid (by decide +kernel)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP146P186
