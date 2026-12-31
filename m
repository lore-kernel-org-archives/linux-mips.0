Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798760654;
	b=CEUiFH9oIv1NrBrTB0+3qUaXJhCKCN40jKX6Mj67ki1hx5TpE4I9pPR3MMKenVsEs5H5
	 1wshKaAFzYgxchDwjWIa56oNHzMbJ+dt+gndLv/tot7E+JvIax8QcKBtZ6mX+1K8iCB4m
	 /CSgkkNtIiqAOD5rGyhCo+f2M5xNWf8ts+WC+KEOnDgLjSIMQ0bSKq0yDntVha03GJN10
	 z+LZgGnQk3yosmvMTkaZbNpCwit25lANvgB0d1BztleHSD9XXRXefcL5SEyfuijaUgAB/
	 1RaTeR4C1pIwsAT56j7JzT5BS5A2kU+2XUxe0gnSy895wI1+7MByVNancUaBAvU488Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798760654;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=cNDkSonM5ns5INt4o1oYOpTdGytsGqLfGX3sLVnl7UY=;
	b=P8RUFZa15l+TJwBVnxgIlK7Bd8KpE2xZ0GtYs4saW+ckAFTcMzXQw47TZUYfIeXv6IHK
	 yoDA7KB8GW1GXc26CtskgVqDRhvcgMlGb95CERbYmBRIrC8M8wGtOfqeipkxgzHvs3+59
	 BLfLMAl25We117Cip2iXmi+hgPQgY3xPBPE9xTnyBIN81c1csTrH8uQ3VcIi/U84KTZ8a
	 HM5j4ek6YqRJ7HpUaNEfVIke1QH7pPq3HvmKZI56gcXuVyjMeaSb1Y8NeFX9IWKkE+dxK
	 4Ha7AwvYLp3YAQp/OhO3ImXrr/8gJpLYg4nCKUtRQ1Dlh4Qsn/XlZFrM3juMpbgiHsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hotmail.com;
	spf=pass smtp.mailfrom=hotmail.com;
	dkim=pass header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TOj6rIZe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.33.24
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazolkn19011024.outbound.protection.outlook.com [52.103.33.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 979E3606A31F;
	Thu, 31 Dec 2026 23:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 979E3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=hotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hotmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hotmail.com header.i=@hotmail.com header.a=rsa-sha256 header.s=selector1 header.b=TOj6rIZe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vh8YMbh8YJAemaYbsYbo3oI33ubhHMiDWbYkjX9SS1xqn+iogU2VRv6En1T/FJxp96mbcNltnqr4/C3uZRAuVBtW9wms/5zKxUYlUa84WQI9fmIXIozpGuTsU8SD+Zs4htKmkIUpLiTx3KkQ+PND/Qw0RbvY0UAe3ZUemb1gMm35EjpZW2SZYSwQfVACSHSM85EoAe4wu63RWQHN4vmvdo+BNGmkG+8KObOzZtj8uVlW/Y4h9TxUNb0J143JKR1fG9zCwegHnGyQXwQuJnbayDJ/bg10/b/bGa/wgyKTi+rHVhBjB7As51jf7GudwgAq0wTtXi3ehdydGqJ8YgNEfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cNDkSonM5ns5INt4o1oYOpTdGytsGqLfGX3sLVnl7UY=;
 b=aGYkSeeJnljUIIwCiC+aEa3KnDS3SwkgWKyXplod+pV0XLQ+7e/lvDX7ctVOzLZRhh3EUnMLX2S7YClLiAeIOyft0u6UW/LLTXGYpzHDAGggpmFzyWD0Vf9pszuLu4XWRYBxK74/+0R/02Xk4l+e4yq+7HDEg+3taj7FfOUQYjfrh0AezbOR4E9MaHy6SEkeN+R8PjuYgL7glgO148sW8CSVqLZI1ky1CwIdx+vUe7uhiUDT5W7QGNJsUp1KpDOk11c2S3yPglHy3KBXZaOO3/wS0xysAA3xSwFiWBKDcAIwyApVT97JGYtBBkGjCx7l6uZcihlHrkKEvO0XxO83yA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=hotmail.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=cNDkSonM5ns5INt4o1oYOpTdGytsGqLfGX3sLVnl7UY=;
 b=TOj6rIZeGtsJgU0dHnJthBPuNhxwBCcXbDggzJ12Edt2iT3yTWiEoIgEkYYs955I2BGdvEUnBq58vzdzXipRF/tOYiXKHRNKNGPBaAemgs1qEssEzbpbKiic3JVUa881kCsR3ArQevpD79A6BfA7gQ9NcjAf1ztNPZWQ19EfFTZHukm/gHv0Hxi57oHIHSCLQ7YLSg6foax0mdBscQGf3dleashxpEHBCgJv0lb3sAfoy09tnXXbiSm11QWnLN2+QNry0w2leABHfCOmhjYQPNEimrrY0O5ouKN0gXSYBtL0G3sYMdmvpNlFQr0LQ09MWxv24FBgNCHzc1OPRlPIuA==
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM (2603:10a6:b10:f4::13)
 by DB8P191MB0746.EURP191.PROD.OUTLOOK.COM with HTTP via P2P; Thu, 31 Dec 2026
 23:44:09 +0000
Received: from BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c]) by BESP191MB2872.EURP191.PROD.OUTLOOK.COM
 ([fe80::ed7b:51dd:e043:627c%6]) with mapi id 15.21.0755.013; Thu, 31 Dec 2026
 23:44:09 +0000
From: "waltuh ." <Petv11@hotmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
CC: "Maciej W.Rozycki" <macro@orcam.me.uk>, "linux-mips@vger.kernel.org"
	<linux-mips@vger.kernel.org>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>
Subject: [PATCH] MIPS: multi3: add a prototype for __multi3
Thread-Topic: [PATCH] MIPS: multi3: add a prototype for __multi3
Thread-Index: AQHdmYDUryCwVgegG0OyH+74AhcGXQ==
Date: Thu, 31 Dec 2026 23:44:09 +0000
Message-ID:
 <BESP191MB2872277224A24156EE49891BD82FA@BESP191MB2872.EURP191.PROD.OUTLOOK.COM>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: BESP191MB2872:EE_|DB8P191MB0746:EE_
x-ms-publictraffictype: Email
client-request-id: 35cec133-1e4b-4738-9bdd-f311fd1ac6e8
request-id: 639c499d-1b1d-4c8a-aaba-08df6797f6f0
x-ms-office365-filtering-correlation-id: 639c499d-1b1d-4c8a-aaba-08df6797f6f0
x-microsoft-antispam:
 BCL:0;ARA:14566002|5062599005|261223233016899003|15080799012|4040399003|4140399003|22091999003|25031999004|24021099003|12121999013|24121999003|38102599003|41001999006|8062599012|8060799015|22121099003|31061999003|19110799012|39105399006|26121999007|440099028|4302099013|3412199025|26104999009|10035399007|102099032|1602099012|40105399003|3430499035;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?OrrC4myWRNnSeH3V2MLycv/LplLZmbLJHiXhSFf0vAPtii/5Cj4DoeCyEzNa?=
 =?us-ascii?Q?v2d8jo/W6vldQ7Z1VR91dkTOnQC6QoTq0db26HBnqTU26DAhMZISvbhlM3Wu?=
 =?us-ascii?Q?UVQScLeQ31VctILjHxxzv93sqJQiUCh7PKAkX/bSj9iCVFAT/5dKWLn3v0EC?=
 =?us-ascii?Q?flI9BfIrz09QQqwong8HBNFUPCM236Kg/6Qk9ZgEckoy35MxKCPQO3dbyldR?=
 =?us-ascii?Q?i1mZ0nnygdZUT64FNbm0PTh4SUUZPBipYOiwHr6+ylPz405/v/0Ynmkwkquq?=
 =?us-ascii?Q?H7GqElAN7Ovq6xMk/6XAEi7HcVWdKDOpnsr4sW9bY96wMXHinpkpLjDARcvc?=
 =?us-ascii?Q?Tu1J1KZ4r3Yy6O9J0/jr9WaWd+PQNJhs4HfhLXPv4qpI3Txc/KQl2zA1hUL2?=
 =?us-ascii?Q?7addwJUTZuA6xWkvG03k8IMDcqmaZnQHzUTjrb7GmkvAPD+UcbhNL3qBNhCT?=
 =?us-ascii?Q?XsB4nr/Ie8ca1R7iYbND4mdyE/1CCpsXOGsiaiOeKlraci+In8E5lT67N3ix?=
 =?us-ascii?Q?CjKt0G8OLGSlg4u0X8fcjbOfitWhTTkziqDZH2blOHG5uosqGvqDS5iqEESD?=
 =?us-ascii?Q?bgpDXzp44PForT1k+PfVQkQjdcLoNcX3MKLO6zIe8twp+v8dXwjV8mcGkg4G?=
 =?us-ascii?Q?nEnHxrcdSio3vQflWIGRDnm7IqL0XcQ09/xeMPQLfF0sH8jeNg4c9e50UJJb?=
 =?us-ascii?Q?6cUmoJQPp9gDWfk9vwht4y/6UGi8b6MOpjqw6hrXhGjd50B4/TapmfYaIKvV?=
 =?us-ascii?Q?uuDKOMeMcwmPTOR6eeqs0c9f/vlfwY3V7QJWD4wV72SFz+MZw9Bff2yoHMcW?=
 =?us-ascii?Q?LKhNEssbv7RUqPkIBLd5NiV9D+tH144SWkXhg7Nu6Uh91MjLfzrr64kfzNry?=
 =?us-ascii?Q?qpmtB/NZRR4iru7vRDf+Y1y4MuIJSpl99onW/+Fadh2wiUrvSUvU08S3BHJX?=
 =?us-ascii?Q?HpkMCRqhgXT1FyhMUUPTDEitIt7XD0HnazcOiw+2W8Vipo+zhzokxLIA50+T?=
 =?us-ascii?Q?x0q1ph2YBzqzkCEzNtWJ/eKZhIburB2GMp0uenW/iekSSsgo9csiNGG7V03K?=
 =?us-ascii?Q?35hJeK8MpsNnMySohLcpVbhsbGe22kLlC0CuaPAiSixz1Ti8De6ydI+BVqoa?=
 =?us-ascii?Q?Kr0sGyw9KQTv7QefbMM8YB3xAMnwrnLLy/4vmDCJk7KAXXG/BOkdt6hzFxZx?=
 =?us-ascii?Q?R2HmH4jDsUe/yFll5SVthiLxyj7wdlwO5COOqtb4z3ziFzz/3Gj6YskreJaM?=
 =?us-ascii?Q?84aBxRgZ2bk0USxcPwBsJp/VLgQFeT9VcO4jNWhiJg=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?ON0sMhK1u3ucPL7Oh2QlWazB5Tubfj4tL7EUNck+g3YLuMq8daI1tcgFj3F3?=
 =?us-ascii?Q?mek4q1HhRkU6vFeFsDcQgh4pigy3VMz/BbigYDtgi3NviPgCj3CxMj0EA2oF?=
 =?us-ascii?Q?2Q5hRIZ1nm9FW8dv5S/SzrxNGjG4tn5I9pQppHfhqyIjUKZNOIskBohksw+V?=
 =?us-ascii?Q?QaDzwzEaqUKqT+ZVKpfYqGV5b7UJy4/52lwrIBZCqoIv8moS5MnT1itmnhFN?=
 =?us-ascii?Q?gwKMiNAX43bUjZ/UXZr+9sPoRKV/OWho+hNZK0Q4B1YSB/zXb6he91aqsQcY?=
 =?us-ascii?Q?fzFKuYSzog2m42qlO/r/xC0MgN3wE92dgXvz1eQl/2ptqOvvXKXsyJG/pUZR?=
 =?us-ascii?Q?t7w5Jq77x5GXyDbpKMLjdBGupqhViUnIfRrrz0U3oY1C4we2eLPyJ3J607ei?=
 =?us-ascii?Q?vqf0R0I16QQT7aEnQ2D9EtFowGXqMdRWJpR9NVgr9zm3rfPhb3gqCaCZCGWE?=
 =?us-ascii?Q?E1lEdFBTWuZgM0yM78gXhw3CbMzHspmHHaPJzWOmRFFakQp3w9dVUxg4t1lT?=
 =?us-ascii?Q?m8RZyT7sRdBvnEtMVpTWPKxZdTqOuLXN6yccikkrBr7O+pyvVoAP/s9PdpSA?=
 =?us-ascii?Q?nbQGZxRsWcS2P412/0k2Gnyg2Esuv/5coRiD1YuW621ayWXf6Xk+O0StJLeP?=
 =?us-ascii?Q?oCqKrM5U6wrDkkjzcHH1gMzcwCOxeLibkPxlNJXs0I+wNGjgTfsHrgiAsY4y?=
 =?us-ascii?Q?G+DAgGIfZ9x+BnkceL0DMZOAL6cfdbVIuJ84XK/Qrfla67AWD3Ju/iYoIzTk?=
 =?us-ascii?Q?f4s3hsXZqn5QWFAFFt1M+r46Ftfgynr6NSd3JgXYEtayFNWk8qfrdwdFKHGf?=
 =?us-ascii?Q?U43drqoMaZUP4H738S+05klwv4NV7hG7nybkmo2Ocv5uCQ+Sj9w6tBHcUPup?=
 =?us-ascii?Q?TfUOEpajq5FI5qVaVrzwAJIHeZIPtOAB4nnhdi5J+9vzJHpiz+kktIG25Dc7?=
 =?us-ascii?Q?j7PtQMKClmIwthGywUmdFhhJ4absuM6+bQztMjc9OzjioI7j+VQbmZrlsXQh?=
 =?us-ascii?Q?zTDrxft339iYHl7Wbx3yh0YE2S1MUQVvOPlel+Bml95FQ0s8gVKSAXDSwiNL?=
 =?us-ascii?Q?qjmRGyZ24Xgs7qUB1Ffc0x13HL9xICKeJMaXJQTloS6cki2Q390oRSnBdcST?=
 =?us-ascii?Q?ouJHhA0qNzvRlCZLKJ5tHhFtLOdaBTUCXSQUEz0tnK9RNkwW+IuknWVP8+wS?=
 =?us-ascii?Q?Bi0GkbhInacxXceDwKBTF4d6yd4ZenPTxv2WwxtdNnv9h4hj94uVyOBTrlnV?=
 =?us-ascii?Q?i0UcYoUcbbqjqJK5g0CFN68dSgIZCqoK95I8/yoqGZFRlZc80rUMVLEKoooT?=
 =?us-ascii?Q?yfJb1bbko0lxFqb8lv4KX0QZgPWkhumKVAmvYN/KfZGv0cPuudqEi1mSRFO5?=
 =?us-ascii?Q?fpvYWp0=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <498A1E94BC286F45AF8944E8BA387715@EURP191.PROD.OUTLOOK.COM>
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: sct-15-20-9412-4-msonline-outlook-061ba.templateTenant
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BESP191MB2872.EURP191.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 639c499d-1b1d-4c8a-aaba-08df6797f6f0
X-MS-Exchange-CrossTenant-originalarrivaltime: 31 Dec 2026 23:44:09.0321
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DB8P191MB0746

Hi Thomas,

Building mips64r6 with GCC 8 or 9 and W=3D1 warns that __multi3 has no
previous prototype. It is defined at file scope with no declaration above
it. bswapdi.c right next to it declares __bswapdi2 for the same reason, so
this does the same.

There is no mips toolchain here, so mips64r6 itself is not build-tested. I
did reproduce the warning and its removal against the same function body
with the same flags, and checkpatch is clean.

Thanks,
Mahmoud

From 1f0cdff721ba6cfa586f83a972bbf98a9fb31fc1 Mon Sep 17 00:00:00 2001
From: Mahmoud Ahmed <petv11@hotmail.com>
Date: Fri, 1 Jan 2027 01:43:35 +0200
Subject: [PATCH] MIPS: multi3: add a prototype for __multi3

Building mips64r6 with GCC 8 or 9 and W=3D1 warns:

  arch/mips/lib/multi3.c:33:17: warning: no previous prototype for '__multi=
3' [-Wmissing-prototypes]

__multi3() is defined at file scope with no prior declaration. Declare it
above the definition, the same way __bswapdi2() is declared in bswapdi.c
next to it.

Fixes: ec8bf1881491 ("MIPS: Fix the GCC version check for `__multi3' workar=
ound")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261231230102.yaRzMzNX-lkp@i=
ntel.com/
Signed-off-by: Mahmoud Ahmed <petv11@hotmail.com>
---
 arch/mips/lib/multi3.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/arch/mips/lib/multi3.c b/arch/mips/lib/multi3.c
index 92b3778bb..30bb6dd13 100644
--- a/arch/mips/lib/multi3.c
+++ b/arch/mips/lib/multi3.c
@@ -29,6 +29,9 @@ static inline long long notrace dmuhu(long long a, long l=
ong b)
 	return res;
 }
=20
+/* To silence -Wmissing-prototypes. */
+ti_type notrace __multi3(ti_type a, ti_type b);
+
 /* multiply 128-bit values, low 128-bits returned */
 ti_type notrace __multi3(ti_type a, ti_type b)
 {
--=20
2.34.1
