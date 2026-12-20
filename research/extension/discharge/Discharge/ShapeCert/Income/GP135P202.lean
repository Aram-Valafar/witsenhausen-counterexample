import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P202

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x000007a7db7a76c7a6b67a5bf7a48b7a3287a19179fd879dff79c0c79a05797f,
        0x4795d7793b47918e78f6978d4678b287890e786f9784ed782ea780ed77ef877d,
        0x0c77b2a7794f7777e775b5773f47723c7708d76ee576d4676bad76a1d7689476,
        0x7127659776422762b47614d75fec75e9075d3a75bea75aa07595b7581b756e07,
        0x55aa754797534d752247510174fe174ec674daf74c9b74b8c74a807497874873,
        0x74772746747457a744827438e7429d741af740c373fdb73ef573e1273d3273c5,
        0x473b7973aa0739ca738f6738247375573687735bc734f37342d73368732a5731,
        0xe4731257306972fad72ef472e3c72d8772cd372c2072b6f72ac072a137296772,
        0x8bc728137276c726c6726217257e724dd7243c7239d722ff72263721c87212e7,
        0x209571ffe71f6871ed371e3f71dac71d1a71c8a71bfa71b6c71adf71a53719c7,
        0x7193d718b47182c717a57171e7169971615715917150f7148d7140c7138c7130,
        0xd7128f71212711957111a7109f7102570fab70f3370ebb70e4470dce70d5870c,
        0xe470c7070bfc70b8a70b1870aa670a36709c670957708e87087a7080d707a070,
        0x734706c97065e705f47058b70522704b970451703ea703847031e702b8702537,
        0x01ef7018b70127700c570062700016ff9f6ff3f6fede6fe7f6fe1f6fdc16fd62,
        0x6fd056fca76fc4a6fbee6fb926fb376fadc6fa816fa276f9cd6f9746f91b6f8c,
        0x36f86b6f8146f7bc6f7666f70f6f6ba6f6646f60f6f5ba6f5666f5126f4bf6f4,
        0x6c6f4196f3c76f3756f3236f2d26f2816f2306f1e06f1906f1416f0f26f0a36f,
        0x0556f0076efb96ef6b6ef1e6eed26ee856ee396eded6eda26ed576ed0c6ecc26,
        0xec776ec2e6ebe46eb9b6eb526eb096eac16ea796ea316e9ea6e9a26e95b6e915,
        0x6e8cf6e8886e8436e7fd6e7b86e7736e72e6e6ea6e6a66e6626e61e6e5db6e59,
        0x86e5556e5136e4d06e48e6e44c6e40b6e3c96e3886e3486e3076e2c76e2876e2,
        0x476e2076e1c86e1896e14a6e10b6e0cd6e08e6e0506e0136dfd56df986df5b6d,
        0xf1e6dee16dea56de686de2c6ddf16ddb56dd7a6dd3e6dd036dcc96dc8e6dc546,
        0xdc1a6dbe06dba66db6c6db336dafa6dac16da886da506da176d9df6d9a76d96f,
        0x6d9386d9006d8c96d8926d85b6d8256d7ee6d7b86d7826d74c6d7166d6e06d6a,
        0xb6d6766d6416d60c6d5d76d5a36d56e6d53a6d5066d4d26d49e6d46b6d4386d4,
        0x046d3d16d39e6d36c6d3396d3076d2d56d2a36d2716d23f6d20d6d1dc6d1ab6d,
        0x17a6d1496d1186d0e76d0b76d0866d0566d0266cff66cfc66cf976cf676cf386,
        0xcf096ceda6ceab6ce7c6ce4e6ce1f6cdf16cdc36cd956cd676cd396cd0c6ccde,
        0x6ccb16cc846cc576cc2a6cbfd6cbd06cba46cb776cb4b6cb1f6caf36cac76ca9,
        0xb6ca706ca446ca196c9ee6c9c36c9986c96d6c9426c9186c8ed6c8c36c8996c8,
        0x6f6c8456c81b6c7f16c7c86c79e6c7756c74c6c7226c6f96c6d16c6a86c67f6c,
        0x6576c62e6c6066c5de6c5b66c58e6c5666c53e6c5176c4ef6c4c86c4a16c47a6,
        0xc4536c42c6c4056c3de6c3b76c3916c36b6c3446c31e6c2f86c2d26c2ac6c287,
        0x6c2616c23c6c2166c1f16c1cc6c1a76c1826c15d6c1386c1136c0ef6c0ca6c0a,
        0x66c0826c05d6c0396c0156bff16bfce6bfaa6bf866bf636bf406bf1c6bef96be,
        0xd66beb36be906be6d6be4b6be286be066bde36bdc16bd9f6bd7d6bd5b6bd396b,
        0xd176bcf56bcd36bcb26bc906bc6f6bc4e6bc2c6bc0b6bbea6bbc96bba96bb886,
        0xbb676bb476bb266bb066bae66bac56baa56ba856ba656ba456ba266ba066b9e6,
        0x6b9c76b9a76b9886b9696b94a6b92b6b90c6b8ed6b8ce6b8af6b8906b8726b85,
        0x36b8356b8176b7f86b7da6b7bc6b79e6b7806b7626b7456b7276b7096b6ec6b6,
        0xce6b6b16b6946b6776b65a6b63c6b6206b6036b5e66b5c96b5ad6b5906b5736b,
        0x5576b53b6b51f6b5026b4e66b4ca6b4ae6b4926b4776b45b6b43f6b4246b4086,
        0xb3ed6b3d26b3b66b39b6b3806b3656b34a6b32f6b3146b2fa6b2df6b2c46b2aa,
        0x6b28f6b2756b25b6b2406b2266b20c6b1f26b1d86b1be6b1a56b18b6b1716b15,
        0x86b13e6b1256b10b6b0f26b0d96b0c06b0a76b08e6b0756b05c6b0436b02a6b0,
        0x126aff96afe16afc86afb06af976af7f6af676af4f6af376af1f6af076aeef6a,
        0xed76aec06aea86ae906ae796ae616ae4a6ae336ae1b6ae046aded6add66adbf6,
        0xada86ad916ad7b6ad646ad4d6ad376ad206ad0a6acf36acdd6acc76acb06ac9a,
        0x6ac846ac6e6ac586ac426ac2d6ac176ac016abec6abd66abc16abab6ab966ab8,
        0x06ab6b6ab566ab416ab2c6ab176ab026aaed6aad86aac36aaaf6aa9a6aa866aa,
        0x716aa5d6aa486aa346aa206aa0c6a9f76a9e36a9cf6a9bb6a9a86a9946a9806a,
        0x96c6a9596a9456a9326a91e6a90b6a8f76a8e46a8d16a8be6a8ab6a8986a8856,
        0xa8726a85f6a84c6a8396a8276a8146a8016a7ef6a7dc6a7ca6a7b86a7a56a793,
        0x6a7816a76f6a75d6a74b6a7396a7276a7156a7046a6f26a6e06a6cf6a6bd6a6a,
        0xc6a69a6a6896a6786a6676a6556a6446a6336a6226a6116a6006a5f06a5df6a5,
        0xce6a5bd6a5ad6a59c6a58c6a57b6a56b6a55b6a54a6a53a6a52a6a51a6a50a6a,
        0x4fa6a4ea6a4da6a4ca6a4bb6a4ab6a49b6a48c6a47c6a46d6a45d6a44e6a43f6,
        0xa4306a4206a4116a4026a3f36a3e46a3d56a3c66a3b86a3a96a39a6a38c6a37d,
        0x6a36e6a3606a3526a3436a3356a3276a3196a30a6a2fc6a2ee6a2e06a2d26a2c,
        0x56a2b76a2a96a29b6a28e6a2806a2736a2656a2586a24a6a23d6a2306a2226a2,
        0x156a2086a1fb6a1ee6a1e16a1d46a1c86a1bb6a1ae6a1a16a1956a1886a17c6a,
        0x16f6a1636a1576a14a6a13e6a1326a1266a11a6a10e6a1026a0f66a0ea6a0de6,
        0xa0d36a0c76a0bb6a0b06a0a46a0996a08d6a0826a0776a06b6a0606a0556a04a,
        0x6a03f6a0346a0296a01e6a0136a00969ffe69ff369fe969fde69fd469fc969fb,
        0xf69fb569faa69fa069f9669f8c69f8269f7869f6e69f6469f5a69f5069f4769f,
        0x3d69f3369f2a69f2069f1769f0d69f0469efb69ef169ee869edf69ed669ecd69,
        0xec469ebb69eb269ea969ea169e9869e8f69e8769e7e69e7669e6d69e6569e5d6,
        0x9e5469e4c69e4469e3c69e3469e2c69e2469e1c69e1469e0d69e0569dfd69df6,
        0x69dee69de769ddf69dd869dd069dc969dc269dbb69db469dad69da669d9f69d9,
        0x869d9169d8a69d8369d7d69d7669d7069d6969d6369d5c69d5669d5069d4969d,
        0x4369d3d69d3769d3169d2b69d2569d1f69d1a69d1469d0e69d0969d0369cfe69,
        0xcf869cf369cee69ce869ce369cde69cd969cd469ccf69cca69cc569cc069cbc6,
        0x9cb769cb269cae69ca969ca569ca069c9c69c9869c9369c8f69c8b69c8769c83,
        0x69c7f69c7b69c7769c7469c7069c6c69c6969c6569c6269c5e69c5b69c5869c5,
        0x469c5169c4e69c4b69c4869c4569c4269c4069c3d69c3a69c3769c3569c3269c,
        0x3069c2d69c2b69c2969c2769c2469c2269c2069c1e69c1c69c1b69c1969c1769,
        0xc1569c1469c1269c1169c0f69c0e69c0d69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0569c0469c0369c0369c0269c0269c0169c0169c0169c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x7a7ed7a7a37a7117a63a7a5247a3d87a25a7a0b279ee879d0279b05798f8796e,
        0x1794c17929c7907778e5378c3278a17787ff785ef783e7781e777fef77dff77c,
        0x1877a397786477696774d2773157716276fb776e1376c7776ae376956767d176,
        0x652764db76369761ff7609a75f3c75de475c9175b44759fc758ba7577c756447,
        0x5510753e2752b7751917507074f5274e3974d2474c1374b05749fb748f5747f2,
        0x746f2745f6744fd744077431574225741387404e73f6773e8373da173cc273be,
        0x673b0c73a347395f7388c737bc736ed736217355773490733ca7330673244731,
        0x84730c77300a72f5072e9872de172d2c72c7972bc772b1772a69729bc7291172,
        0x867727bf7271972673725d07252d7248c723ec7234e722b1722157217b720e17,
        0x204971fb271f1d71e8871df571d6371cd271c4271bb371b2571a9871a0d71982,
        0x718f871870717e871761716db71657715d371550714ce7144c713cc7134d712c,
        0xe71250711d371157710dc7106270fe870f6f70ef770e7f70e0970d9370d1e70c,
        0xa970c3670bc370b5170adf70a6e709fe7098e7091f708b170844707d77076a70,
        0x6ff7069470629705bf70556704ed704857041e703b770350702eb70285702217,
        0x01bd70159700f670093700316ffd06ff6f6ff0e6feae6fe4f6fdf06fd916fd33,
        0x6fcd66fc796fc1c6fbc06fb646fb096faae6fa546f9fa6f9a16f9486f8ef6f89,
        0x76f83f6f7e86f7916f73a6f6e46f68f6f6396f5e56f5906f53c6f4e86f4956f4,
        0x426f3f06f39d6f34c6f2fa6f2a96f2596f2086f1b86f1696f1196f0ca6f07c6f,
        0x02e6efe06ef926ef456eef86eeab6ee5f6ee136edc86ed7c6ed316ece76ec9c6,
        0xec526ec096ebbf6eb766eb2d6eae56ea9d6ea556ea0d6e9c66e97f6e9386e8f2,
        0x6e8ab6e8666e8206e7db6e7956e7516e70c6e6c86e6846e6406e5fd6e5b96e57,
        0x66e5346e4f16e4af6e46d6e42c6e3ea6e3a96e3686e3276e2e76e2a76e2676e2,
        0x276e1e76e1a86e1696e12a6e0ec6e0ad6e06f6e0316dff46dfb66df796df3c6d,
        0xeff6dec36de866de4a6de0e6ddd36dd976dd5c6dd216dce66dcab6dc716dc376,
        0xdbfd6dbc36db896db506db166dadd6daa56da6c6da336d9fb6d9c36d98b6d954,
        0x6d91c6d8e56d8ae6d8776d8406d8096d7d36d79d6d7676d7316d6fb6d6c66d69,
        0x06d65b6d6266d5f16d5bd6d5886d5546d5206d4ec6d4b86d4856d4516d41e6d3,
        0xeb6d3b86d3856d3526d3206d2ee6d2bc6d28a6d2586d2266d1f56d1c36d1926d,
        0x1616d1306d0ff6d0cf6d09e6d06e6d03e6d00e6cfde6cfaf6cf7f6cf506cf206,
        0xcef16cec26ce946ce656ce366ce086cdda6cdac6cd7e6cd506cd226ccf56ccc7,
        0x6cc9a6cc6d6cc406cc136cbe76cbba6cb8e6cb616cb356cb096cadd6cab16ca8,
        0x66ca5a6ca2f6ca036c9d86c9ad6c9826c9586c92d6c9026c8d86c8ae6c8846c8,
        0x5a6c8306c8066c7dc6c7b36c7896c7606c7376c70e6c6e56c6bc6c6946c66b6c,
        0x6426c61a6c5f26c5ca6c5a26c57a6c5526c52b6c5036c4dc6c4b46c48d6c4666,
        0xc43f6c4186c3f16c3cb6c3a46c37e6c3576c3316c30b6c2e56c2bf6c29a6c274,
        0x6c24e6c2296c2036c1de6c1b96c1946c16f6c14a6c1266c1016c0dc6c0b86c09,
        0x46c06f6c04b6c0276c0036bfe06bfbc6bf986bf756bf516bf2e6bf0b6bee86be,
        0xc56bea26be7f6be5c6be396be176bdf46bdd26bdb06bd8e6bd6c6bd4a6bd286b,
        0xd066bce46bcc36bca16bc806bc5e6bc3d6bc1c6bbfb6bbda6bbb96bb986bb786,
        0xbb576bb366bb166baf66bad56bab56ba956ba756ba556ba356ba166b9f66b9d7,
        0x6b9b76b9986b9786b9596b93a6b91b6b8fc6b8dd6b8be6b8a06b8816b8636b84,
        0x46b8266b8076b7e96b7cb6b7ad6b78f6b7716b7536b7366b7186b6fb6b6dd6b6,
        0xc06b6a26b6856b6686b64b6b62e6b6116b5f46b5d86b5bb6b59e6b5826b5656b,
        0x5496b52d6b5106b4f46b4d86b4bc6b4a06b4856b4696b44d6b4326b4166b3fb6,
        0xb3df6b3c46b3a96b38e6b3726b3576b33d6b3226b3076b2ec6b2d26b2b76b29d,
        0x6b2826b2686b24e6b2336b2196b1ff6b1e56b1cb6b1b26b1986b17e6b1656b14,
        0xb6b1316b1186b0ff6b0e66b0cc6b0b36b09a6b0816b0686b04f6b0376b01e6b0,
        0x056afed6afd46afbc6afa36af8b6af736af5b6af436af2b6af136aefb6aee36a,
        0xecb6aeb46ae9c6ae856ae6d6ae566ae3e6ae276ae106adf96ade26adcb6adb46,
        0xad9d6ad866ad6f6ad596ad426ad2b6ad156acfe6ace86acd26acbc6aca56ac8f,
        0x6ac796ac636ac4d6ac386ac226ac0c6abf66abe16abcb6abb66aba06ab8b6ab7,
        0x66ab616ab4b6ab366ab216ab0c6aaf76aae36aace6aab96aaa46aa906aa7b6aa,
        0x676aa536aa3e6aa2a6aa166aa026a9ed6a9d96a9c56a9b16a99e6a98a6a9766a,
        0x9626a94f6a93b6a9286a9146a9016a8ee6a8da6a8c76a8b46a8a16a88e6a87b6,
        0xa8686a8556a8436a8306a81d6a80b6a7f86a7e66a7d36a7c16a7af6a79c6a78a,
        0x6a7786a7666a7546a7426a7306a71e6a70d6a6fb6a6e96a6d86a6c66a6b56a6a,
        0x36a6926a6806a66f6a65e6a64d6a63c6a62b6a61a6a6096a5f86a5e76a5d66a5,
        0xc66a5b56a5a56a5946a5846a5736a5636a5536a5426a5326a5226a5126a5026a,
        0x4f26a4e26a4d26a4c36a4b36a4a36a4946a4846a4756a4656a4566a4466a4376,
        0xa4286a4196a40a6a3fb6a3ec6a3dd6a3ce6a3bf6a3b06a3a26a3936a3846a376,
        0x6a3676a3596a34a6a33c6a32e6a3206a3116a3036a2f56a2e76a2d96a2cb6a2b,
        0xe6a2b06a2a26a2946a2876a2796a26c6a25e6a2516a2446a2366a2296a21c6a2,
        0x0f6a2026a1f56a1e86a1db6a1ce6a1c16a1b46a1a86a19b6a18f6a1826a1766a,
        0x1696a15d6a1516a1446a1386a12c6a1206a1146a1086a0fc6a0f06a0e46a0d86,
        0xa0cd6a0c16a0b66a0aa6a09e6a0936a0886a07c6a0716a0666a05b6a0506a045,
        0x6a03a6a02f6a0246a0196a00e6a00369ff969fee69fe369fd969fce69fc469fb,
        0xa69faf69fa569f9b69f9169f8769f7d69f7369f6969f5f69f5569f4b69f4269f,
        0x3869f2e69f2569f1b69f1269f0969eff69ef669eed69ee469edb69ed269ec969,
        0xec069eb769eae69ea569e9c69e9469e8b69e8369e7a69e7269e6969e6169e596,
        0x9e5069e4869e4069e3869e3069e2869e2069e1869e1069e0969e0169df969df2,
        0x69dea69de369ddb69dd469dcd69dc569dbe69db769db069da969da269d9b69d9,
        0x469d8e69d8769d8069d7969d7369d6c69d6669d5f69d5969d5369d4d69d4669d,
        0x4069d3a69d3469d2e69d2869d2269d1d69d1769d1169d0c69d0669d0069cfb69,
        0xcf669cf069ceb69ce669ce169cdb69cd669cd169ccc69cc869cc369cbe69cb96,
        0x9cb569cb069cab69ca769ca369c9e69c9a69c9669c9169c8d69c8969c8569c81,
        0x69c7d69c7969c7669c7269c6e69c6b69c6769c6469c6069c5d69c5969c5669c5,
        0x369c5069c4d69c4a69c4769c4469c4169c3e69c3b69c3969c3669c3469c3169c,
        0x2f69c2c69c2a69c2869c2669c2369c2169c1f69c1d69c1c69c1a69c1869c1669,
        0xc1569c1369c1269c1069c0f69c0d69c0c69c0b69c0a69c0969c0869c0769c066,
        0x9c0569c0469c0469c0369c0269c0269c0169c0169c0169c0069c0069c0069c00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 135 202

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
        checkHeight grid (reachTick 135 202) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 135 202 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 135 202 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 135 202 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 135 202 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 135 202 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 135 202 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 202 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 202 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 135 202 :=
    (Slice.join 138687
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 135 202 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 202 137728 138687 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 202 138688 138751 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 135 202 :=
    (Slice.join 138687
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP135P202
