import Discharge.ShapeCert.Income.Coverage
import Discharge.ShapeCert.Charts.Atlas
import Discharge.ShapeCert.Income.Stream
import Mathlib.Tactic.Eval

namespace Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P198

set_option maxHeartbeats 400000000
set_option maxRecDepth 32000
set_option exponentiation.threshold 1024

private def heights : ℕ := eval% ([
        0x00000797f5797d5797a079756796f879688796037956f794ca79414793507928,
        0x0791a4790bc78fc978ece78dcb78cc278bb278a9d78983788677874778624784,
        0xff783da782b37818d7806577f3e77e1877cf477bcf77aae7798c7786d7774f77,
        0x6347751b77403772ee771db770cb76fbd76eb276da976ca376b9e76a9d7699e7,
        0x68a1767a7766b0765bb764c9763d8762eb76200761177603075f4c75e6a75d8b,
        0x75cad75bd275af975a227594d7587b757aa756dc7560f755457547c753b5752f,
        0x17522d7516d750ad74ff074f3474e7a74dc274d0b74c5674ba374af174a40749,
        0x92748e5748397478f746e67463f74599744f474451743b07430f74270741d274,
        0x1367409a7400073f6873ed073e3973da473d1073c7d73beb73b5b73acb73a3c7,
        0x39af73922738977380c73783736fb73673735ed73567734e27345f733dc7335a,
        0x732d973259731da7315c730de7306172fe572f6a72ef072e7772dfe72d8672d0,
        0xf72c9972c2372bae72b3a72ac772a54729e272971729017289172821727b3727,
        0x45726d87266b725ff7259472529724bf72456723ed723857231d722b67224f72,
        0x1ea721847211f720bb7205871ff471f9271f3071ece71e6d71e0d71dad71d4d7,
        0x1cee71c9071c3271bd471b7771b1b71abf71a6371a08719ae71953718fa718a0,
        0x71848717ef7179771740716e9716927163c715e6715907153b714e7714937143,
        0xf713eb7139871346712f4712a271250711ff711ae7115e7110e710bf7106f710,
        0x2070fd270f8470f3670ee870e9b70e4e70e0270db670d6a70d1e70cd370c8970,
        0xc3e70bf470baa70b6070b1770ace70a8670a3d709f5709ae709667091f708d87,
        0x08927084c70806707c07077b70736706f1706ac7066870624705e07059d7055a,
        0x70517704d470492704507040e703cc7038b7034a70309702c970288702487020,
        0x8701c9701897014a7010b700cd7008e70050700126ffd56ff976ff5a6ff1d6fe,
        0xe06fea46fe676fe2b6fdef6fdb46fd786fd3d6fd026fcc76fc8c6fc526fc186f,
        0xbde6fba46fb6b6fb316faf86fabf6fa866fa4e6fa166f9dd6f9a56f96e6f9366,
        0xf8ff6f8c86f8916f85a6f8236f7ed6f7b76f7816f74b6f7156f6e06f6aa6f675,
        0x6f6406f60b6f5d76f5a26f56e6f53a6f5066f4d26f49f6f46c6f4386f4056f3d,
        0x26f3a06f36d6f33b6f3096f2d76f2a56f2736f2416f2106f1df6f1ae6f17d6f1,
        0x4c6f11b6f0eb6f0bb6f08b6f05b6f02b6effb6efcc6ef9c6ef6d6ef3e6ef0f6e,
        0xee06eeb26ee836ee556ee266edf86edcb6ed9d6ed6f6ed426ed146ece76ecba6,
        0xec8d6ec606ec346ec076ebdb6ebaf6eb826eb576eb2b6eaff6ead36eaa86ea7d,
        0x6ea526ea266e9fc6e9d16e9a66e97c6e9516e9276e8fd6e8d36e8a96e87f6e85,
        0x56e82c6e8036e7d96e7b06e7876e75e6e7356e70d6e6e46e6bc6e6936e66b6e6,
        0x436e61b6e5f36e5cc6e5a46e57d6e5556e52e6e5076e4e06e4b96e4926e46b6e,
        0x4456e41e6e3f86e3d26e3ab6e3856e3606e33a6e3146e2ee6e2c96e2a46e27e6,
        0xe2596e2346e20f6e1ea6e1c56e1a16e17c6e1586e1336e10f6e0eb6e0c76e0a3,
        0x6e07f6e05c6e0386e0146dff16dfce6dfab6df876df646df416df1f6defc6ded,
        0x96deb76de946de726de506de2e6de0b6ddea6ddc86dda66dd846dd636dd416dd,
        0x206dcfe6dcdd6dcbc6dc9b6dc7a6dc596dc396dc186dbf76dbd76dbb66db966d,
        0xb766db566db366db166daf66dad66dab66da976da776da586da396da196d9fa6,
        0xd9db6d9bc6d99d6d97e6d9606d9416d9226d9046d8e56d8c76d8a96d88b6d86d,
        0x6d84f6d8316d8136d7f56d7d86d7ba6d79c6d77f6d7626d7446d7276d70a6d6e,
        0xd6d6d06d6b36d6976d67a6d65d6d6416d6246d6086d5eb6d5cf6d5b36d5976d5,
        0x7b6d55f6d5436d5276d50c6d4f06d4d56d4b96d49e6d4826d4676d44c6d4316d,
        0x4166d3fb6d3e06d3c56d3aa6d3906d3756d35b6d3406d3266d30c6d2f16d2d76,
        0xd2bd6d2a36d2896d26f6d2566d23c6d2226d2096d1ef6d1d66d1bc6d1a36d18a,
        0x6d1716d1586d13f6d1266d10d6d0f46d0db6d0c36d0aa6d0916d0796d0616d04,
        0x86d0306d0186d0006cfe86cfd06cfb86cfa06cf886cf706cf596cf416cf296cf,
        0x126cefb6cee36cecc6ceb56ce9e6ce876ce706ce596ce426ce2b6ce146cdfe6c,
        0xde76cdd06cdba6cda46cd8d6cd776cd616cd4a6cd346cd1e6cd086ccf26ccdd6,
        0xccc76ccb16cc9b6cc866cc706cc5b6cc456cc306cc1b6cc056cbf06cbdb6cbc6,
        0x6cbb16cb9c6cb876cb736cb5e6cb496cb356cb206cb0c6caf76cae36cace6cab,
        0xa6caa66ca926ca7e6ca6a6ca566ca426ca2e6ca1a6ca076c9f36c9df6c9cc6c9,
        0xb86c9a56c9916c97e6c96b6c9586c9456c9316c91e6c90b6c8f96c8e66c8d36c,
        0x8c06c8ae6c89b6c8886c8766c8636c8516c83f6c82c6c81a6c8086c7f66c7e46,
        0xc7d26c7c06c7ae6c79c6c78b6c7796c7676c7566c7446c7336c7216c7106c6ff,
        0x6c6ed6c6dc6c6cb6c6ba6c6a96c6986c6876c6766c6656c6556c6446c6336c62,
        0x36c6126c6026c5f16c5e16c5d16c5c06c5b06c5a06c5906c5806c5706c5606c5,
        0x506c5406c5306c5216c5116c5016c4f26c4e26c4d36c4c46c4b46c4a56c4966c,
        0x4876c4776c4686c4596c44a6c43b6c42d6c41e6c40f6c4006c3f26c3e36c3d56,
        0xc3c66c3b86c3a96c39b6c38d6c37e6c3706c3626c3546c3466c3386c32a6c31c,
        0x6c30f6c3016c2f36c2e66c2d86c2ca6c2bd6c2b06c2a26c2956c2886c27a6c26,
        0xd6c2606c2536c2466c2396c22c6c21f6c2136c2066c1f96c1ec6c1e06c1d36c1,
        0xc76c1ba6c1ae6c1a26c1956c1896c17d6c1716c1656c1596c14d6c1416c1356c,
        0x1296c11d6c1126c1066c0fa6c0ef6c0e36c0d86c0cd6c0c16c0b66c0ab6c09f6,
        0xc0946c0896c07e6c0736c0686c05d6c0526c0486c03d6c0326c0286c01d6c013,
        0x6c0086bffe6bff36bfe96bfdf6bfd46bfca6bfc06bfb66bfac6bfa26bf986bf8,
        0xe6bf856bf7b6bf716bf676bf5e6bf546bf4b6bf416bf386bf2f6bf256bf1c6bf,
        0x136bf0a6bf016bef86beef6bee66bedd6bed46becb6bec36beba6beb16bea96b,
        0xea06be986be8f6be876be7f6be766be6e6be666be5e6be566be4e6be466be3e6,
        0xbe366be2e6be276be1f6be176be106be086be016bdf96bdf26bdeb6bde36bddc,
        0x6bdd56bdce6bdc76bdc06bdb96bdb26bdab6bda46bd9e6bd976bd906bd8a6bd8,
        0x36bd7d6bd766bd706bd696bd636bd5d6bd576bd516bd4b6bd456bd3f6bd396bd,
        0x336bd2d6bd276bd226bd1c6bd166bd116bd0b6bd066bd016bcfb6bcf66bcf16b,
        0xcec6bce76bce26bcdd6bcd86bcd36bcce6bcc96bcc46bcc06bcbb6bcb76bcb26,
        0xbcae6bca96bca56bca16bc9c6bc986bc946bc906bc8c6bc886bc846bc806bc7c,
        0x6bc796bc756bc716bc6e6bc6a6bc676bc636bc606bc5d6bc5a6bc566bc536bc5,
        0x06bc4d6bc4a6bc476bc446bc426bc3f6bc3c6bc3a6bc376bc356bc326bc306bc,
        0x2d6bc2b6bc296bc276bc256bc236bc216bc1f6bc1d6bc1b6bc196bc186bc166b,
        0xc146bc136bc116bc106bc0f6bc0d6bc0c6bc0b6bc0a6bc096bc086bc076bc066,
        0xbc056bc046bc046bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def middles : ℕ := eval% ([
        0x797fb797e5797ba7977b79727796c079645795b97951c7946f793b2792e87921,
        0x17912f7904178f4b78e4c78d4678c3978b2678a0f788f4787d6786b478590784,
        0x6b783457821f780f877fd077eaa77d8577c6077b3d77a1b778fb777dd776c077,
        0x5a67748e7737777264771527704376f3776e2c76d2576c1f76b1d76a1c7691f7,
        0x68247672b76635765417645076361762747618a760a375fbd75eda75dfa75d1b,
        0x75c3f75b6575a8d759b7758e3758127574275675755a9754e075418753527528,
        0xe751cc7510c7504e74f9174ed674e1d74d6674cb074bfc74b4974a98749e9749,
        0x3b7488e747e37473a74692745eb74546744a2744007435f742bf742217418474,
        0x0e87404d73fb473f1b73e8473def73d5a73cc673c3473ba373b1273a83739f57,
        0x3968738dc73851737c77373f736b773630735aa73524734a07341d7339b73319,
        0x73299732197319a7311d7309f7302372fa872f2d72eb372e3a72dc272d4b72cd,
        0x472c5e72be972b7472b0072a8d72a1b729aa72939728c872859727ea7277c727,
        0x0e726a172635725c97255e724f47248a72421723b972351722e9722837221c72,
        0x1b772152720ed720897202671fc371f6171eff71e9e71e3d71ddd71d7d71d1e7,
        0x1cbf71c6171c0371ba671b4971aed71a9171a36719db7198071926718cd71874,
        0x7181b717c37176b71714716bd7166771611715bb7156671511714bd714697141,
        0x5713c27136f7131d712cb7127971228711d77118671136710e6710977104870f,
        0xf970fab70f5d70f0f70ec270e7570e2870ddc70d9070d4470cf970cae70c6370,
        0xc1970bcf70b8570b3c70af370aaa70a6170a19709d17098a70943708fc708b57,
        0x086f70829707e37079d7075870713706ce7068a7064670602705bf7057b70538,
        0x704f6704b3704717042f703ed703ac7036a70329702e9702a87026870228701e,
        0x8701a97016a7012b700ec700ae7006f700316fff36ffb66ff786ff3b6fefe6fe,
        0xc26fe856fe496fe0d6fdd16fd966fd5a6fd1f6fce46fcaa6fc6f6fc356fbfb6f,
        0xbc16fb876fb4e6fb156fadc6faa36fa6a6fa326f9f96f9c16f98a6f9526f91a6,
        0xf8e36f8ac6f8756f83e6f8086f7d26f79c6f7666f7306f6fa6f6c56f6906f65b,
        0x6f6266f5f16f5bd6f5886f5546f5206f4ec6f4b96f4856f4526f41f6f3ec6f3b,
        0x96f3866f3546f3226f2f06f2be6f28c6f25a6f2296f1f76f1c66f1956f1646f1,
        0x346f1036f0d36f0a36f0736f0436f0136efe36efb46ef856ef556ef266eef86e,
        0xec96ee9a6ee6c6ee3e6ee0f6ede16edb46ed866ed586ed2b6ecfe6ecd16eca46,
        0xec776ec4a6ec1d6ebf16ebc56eb996eb6c6eb416eb156eae96eabe6ea926ea67,
        0x6ea3c6ea116e9e66e9bb6e9916e9666e93c6e9126e8e86e8be6e8946e86a6e84,
        0x16e8176e7ee6e7c56e79c6e7736e74a6e7216e6f86e6d06e6a86e67f6e6576e6,
        0x2f6e6076e5df6e5b86e5906e5696e5426e51a6e4f36e4cc6e4a56e47f6e4586e,
        0x4316e40b6e3e56e3bf6e3986e3726e34d6e3276e3016e2dc6e2b66e2916e26c6,
        0xe2476e2216e1fd6e1d86e1b36e18f6e16a6e1466e1216e0fd6e0d96e0b56e091,
        0x6e06d6e04a6e0266e0036dfdf6dfbc6df996df766df536df306df0d6deeb6dec,
        0x86dea56de836de616de3f6de1d6ddfa6ddd96ddb76dd956dd736dd526dd306dd,
        0x0f6dcee6dccd6dcac6dc8b6dc6a6dc496dc286dc086dbe76dbc76dba66db866d,
        0xb666db466db266db066dae66dac66daa76da876da686da486da296da0a6d9eb6,
        0xd9cc6d9ad6d98e6d96f6d9506d9326d9136d8f56d8d66d8b86d89a6d87c6d85e,
        0x6d8406d8226d8046d7e66d7c96d7ab6d78e6d7706d7536d7366d7196d6fc6d6d,
        0xf6d6c26d6a56d6886d66b6d64f6d6326d6166d5fa6d5dd6d5c16d5a56d5896d5,
        0x6d6d5516d5356d51a6d4fe6d4e26d4c76d4ab6d4906d4756d45a6d43e6d4236d,
        0x4086d3ed6d3d36d3b86d39d6d3836d3686d34d6d3336d3196d2ff6d2e46d2ca6,
        0xd2b06d2966d27c6d2626d2496d22f6d2156d1fc6d1e26d1c96d1b06d1966d17d,
        0x6d1646d14b6d1326d1196d1006d0e86d0cf6d0b66d09e6d0856d06d6d0546d03,
        0xc6d0246d00c6cff46cfdc6cfc46cfac6cf946cf7c6cf646cf4d6cf356cf1e6cf,
        0x066ceef6ced86cec06cea96ce926ce7b6ce646ce4d6ce366ce206ce096cdf26c,
        0xddc6cdc56cdaf6cd986cd826cd6c6cd566cd3f6cd296cd136ccfd6cce76ccd26,
        0xccbc6cca66cc916cc7b6cc666cc506cc3b6cc256cc106cbfb6cbe66cbd16cbbc,
        0x6cba76cb926cb7d6cb686cb546cb3f6cb2a6cb166cb016caed6cad96cac46cab,
        0x06ca9c6ca886ca746ca606ca4c6ca386ca246ca106c9fd6c9e96c9d56c9c26c9,
        0xae6c99b6c9886c9746c9616c94e6c93b6c9286c9156c9026c8ef6c8dc6c8ca6c,
        0x8b76c8a46c8926c87f6c86d6c85a6c8486c8366c8236c8116c7ff6c7ed6c7db6,
        0xc7c96c7b76c7a56c7946c7826c7706c75e6c74d6c73b6c72a6c7196c7076c6f6,
        0x6c6e56c6d46c6c26c6b16c6a06c68f6c67f6c66e6c65d6c64c6c63c6c62b6c61,
        0xa6c60a6c5f96c5e96c5d96c5c86c5b86c5a86c5986c5886c5786c5686c5586c5,
        0x486c5386c5296c5196c5096c4fa6c4ea6c4db6c4cb6c4bc6c4ad6c49d6c48e6c,
        0x47f6c4706c4616c4526c4436c4346c4256c4166c4086c3f96c3ea6c3dc6c3cd6,
        0xc3bf6c3b06c3a26c3946c3866c3776c3696c35b6c34d6c33f6c3316c3236c316,
        0x6c3086c2fa6c2ec6c2df6c2d16c2c46c2b66c2a96c29c6c28e6c2816c2746c26,
        0x76c25a6c24d6c2406c2336c2266c2196c20c6c1ff6c1f36c1e66c1da6c1cd6c1,
        0xc16c1b46c1a86c19c6c18f6c1836c1776c16b6c15f6c1536c1476c13b6c12f6c,
        0x1236c1186c10c6c1006c0f56c0e96c0de6c0d26c0c76c0bc6c0b06c0a56c09a6,
        0xc08f6c0846c0796c06e6c0636c0586c04d6c0426c0386c02d6c0226c0186c00d,
        0x6c0036bff86bfee6bfe46bfda6bfcf6bfc56bfbb6bfb16bfa76bf9d6bf936bf8,
        0xa6bf806bf766bf6c6bf636bf596bf506bf466bf3d6bf336bf2a6bf216bf186bf,
        0x0e6bf056befc6bef36beea6bee16bed86bed06bec76bebe6beb66bead6bea46b,
        0xe9c6be946be8b6be836be7b6be726be6a6be626be5a6be526be4a6be426be3a6,
        0xbe326be2b6be236be1b6be146be0c6be046bdfd6bdf66bdee6bde76bde06bdd9,
        0x6bdd16bdca6bdc36bdbc6bdb56bdae6bda86bda16bd9a6bd946bd8d6bd866bd8,
        0x06bd796bd736bd6d6bd666bd606bd5a6bd546bd4e6bd486bd426bd3c6bd366bd,
        0x306bd2a6bd256bd1f6bd196bd146bd0e6bd096bd036bcfe6bcf96bcf36bcee6b,
        0xce96bce46bcdf6bcda6bcd56bcd06bccc6bcc76bcc26bcbd6bcb96bcb46bcb06,
        0xbcab6bca76bca36bc9e6bc9a6bc966bc926bc8e6bc8a6bc866bc826bc7e6bc7b,
        0x6bc776bc736bc706bc6c6bc696bc656bc626bc5e6bc5b6bc586bc556bc526bc4,
        0xf6bc4c6bc496bc466bc436bc406bc3e6bc3b6bc386bc366bc336bc316bc2f6bc,
        0x2c6bc2a6bc286bc266bc246bc226bc206bc1e6bc1c6bc1a6bc186bc176bc156b,
        0xc146bc126bc116bc0f6bc0e6bc0d6bc0b6bc0a6bc096bc086bc076bc066bc066,
        0xbc056bc046bc036bc036bc026bc026bc016bc016bc016bc006bc006bc006bc00
    ] : List ℕ).foldl (fun a b => (a <<< 256)+b) 0

private def grid := tile 143 198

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
        checkHeight grid (reachTick 143 198) matrix (probes heights) = true := by
    rw [← Stream.tested_eq]
    decide +kernel

private theorem speed_ok : checkVariance grid speedTable (probes middles) = true := by
    rw [← Stream.varianceTest_eq]
    decide +kernel

theorem valid : ledger.Valid 143 198 :=
    ⟨by decide +kernel,⟨_,heights_ok⟩,⟨_,speed_ok⟩⟩

theorem paid031 : Done (Earns Charts.extra .split₁ .third true)
        .split₁ .third true 143 198 :=
    scanned valid (by decide +kernel)

theorem paid041 : Done (Earns Charts.extra .split₁ .fourth true)
        .split₁ .fourth true 143 198 :=
    scanned valid (by decide +kernel)

theorem paid141 : Done (Earns Charts.extra .split₂ .fourth true)
        .split₂ .fourth true 143 198 :=
    scanned valid (by decide +kernel)

theorem paid231 : Done (Earns Charts.extra .double₁ .third true)
        .double₁ .third true 143 198 :=
    scanned valid (by decide +kernel)

theorem paid241 : Done (Earns Charts.extra .double₁ .fourth true)
        .double₁ .fourth true 143 198 :=
    scanned valid (by decide +kernel)

private theorem range331_0 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 198 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range331_1 : Slice (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 198 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid331 : Done (Earns Charts.extra .double₂ .third true)
        .double₂ .third true 143 198 :=
    (Slice.join 146879
        range331_0
        range331_1)

theorem paid341 : Done (Earns Charts.extra .double₂ .fourth true)
        .double₂ .fourth true 143 198 :=
    scanned valid (by decide +kernel)

private theorem range430_0 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 198 145920 146879 :=
    scanned valid (by decide +kernel)

private theorem range430_1 : Slice (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 198 146880 146943 :=
    scanned valid (by decide +kernel)

theorem paid430 : Done (Earns Charts.extra .late₁ .third false)
        .late₁ .third false 143 198 :=
    (Slice.join 146879
        range430_0
        range430_1)

end Witsenhausen.Anchor.Discharge.ShapeCert.Income.GP143P198
