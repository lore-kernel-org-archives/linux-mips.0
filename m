Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796547279;
	b=KWv6yZjjwq8Z4i9KEhJFnsxRi6QVaArCbwoEoicbGMZ6BkoRjeYqTkw24aGD6bgB5S3C
	 u6IiQX8j6waaOQjwC/MRJohRxege4FJbJ5l2w8bsnOuuAoNoAh0RL1SsaeNfhNWL2FiGF
	 nYw2RfOfN5Ui2TDySSA49Rlb9yRoktbD+o3AjQNQEphm77WLcHsFDSLeoGaefwu1uz262
	 2uZ28qE9+ILUzpc756fvpiCzB/s6QuVXPRoe/OEffg1MszE1sfr+cfOH224xZaYfF6xt1
	 l9ntvUgPyt3U/M3LDrBZeuTEzNtFpyrYeBzrfcHke4ztsAwCDb+w5OuK/Lvz0zhHhUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547279;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=CmeabaS8jRCD2used4DOWOxr1zuAcdOoO6qRtJu0HcE=;
	b=NRoxK6Q4tJf61gC5bCExkh8Jqb4TgP+a+5oq5cCnORkmmgfF1v1oghbxxqIMcX90uxAe
	 zHYWz+WGm1WiiFIgZyPw8OrGMUuIMiLMvBhzDgQOCqE2Cqr0uBDI96j6P0bFxV0jwHb0D
	 9U75cPGS1Nkhbt6/CtpLIPnP7OoSiX9HJba0NTlAHx0jSnACqlYlFqxkWBeNlrovIAxLH
	 t3xVQ+QZ8YvJjA7ITJvU4vQIT2K3mVSyE0Pih9hDPuk9nkM7BwtsLp/Qo66ZRrNXRZbRG
	 Qu0u8joV1xzhmqVFMVXIbIGZa1njJmoPKlHEagix5lYXoVNKW+b4cajT/7AHsz9XCIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mobileye.com;
	spf=pass smtp.mailfrom=mobileye.com;
	dkim=pass header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=selector1 header.b=k3zasopc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.84.34
Received: from DB3PR0202CU003.outbound.protection.outlook.com (mail-northeuropeazon11010034.outbound.protection.outlook.com [52.101.84.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 327D8606A33F;
	Sun,  6 Dec 2026 08:54:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 327D8606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mobileye.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mobileye.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mobileye.com header.i=@mobileye.com header.a=rsa-sha256 header.s=selector1 header.b=k3zasopc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sd2BENWrJUGeUTwncdEnjsNK3VAWRii+XrsuKRsNpRvkBhBIcPUnXLrmMkSjegp80PE6HfBnRn+wkRRhfMnc7FZcKkPF/0zfWTxYg6fvjiIGnz22XCWDOj/DC5IUvZTbnPPj7s33daqc/aX1z7FYVh15Rj1kE9fZ92WIMS7OUKt/+JgY/6yvvl2/tjbEsENT9HMbwzMzn3CEzqe7AnNrbXn6SaaGRPGqa4icD29lJBCAu58cJNU6og+NkhBIoc+V9921UmACcF0kUr+IrJ8cHZgKtlnq10agDYfXTkjBKr6pUF9+wK5jsQ2Ugzh1VKCbArIS0yIGkbGWAdUGZMtC2A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CmeabaS8jRCD2used4DOWOxr1zuAcdOoO6qRtJu0HcE=;
 b=PzfROljc0C7AtquOEf2tXjCOGLAaAgQFTim820/8d8I/gOtTzuaZFwEWDWGd1cjOS7EmSJ8/C+d6qMQ2g0dG3q+lmrUuJb0AdJxdVWLQ4Y2M8wr8yvYJGbNfAb5bX/XhVi07pjvyZo2sGZQ0fkRMpDFyqH8SjcOsE3+aK1ipMYzd1KnKCgls91NfNW8TcByu+XLHl+IvFnX9d5iBII8T4LfbLat63ZueeKnMaC5IJPqVlQcoTUQxQKs7ujmeec3NQFzCfBQ8GjlI3LCE3R9nqK+EuZj9hfg3SOptWS8vQC0mtfjxNPol+w6bZzfDvlxRwwRMf2Tgv0hjlTAm54zbMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mobileye.com; dmarc=pass action=none header.from=mobileye.com;
 dkim=pass header.d=mobileye.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mobileye.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=CmeabaS8jRCD2used4DOWOxr1zuAcdOoO6qRtJu0HcE=;
 b=k3zasopcvKTzSxKboLPJJNTob3g0ttrlH2VFAMciKzEhc8DW8bS/EDiTmV30opJ0LzPx7hU1742C++ybmM5u8AXTxf8NZiyqtY+LHXx6y6uk9ncXoim6J9/aBN+fC29DAHlZ2xujHNVB5Hs6QoPNz4ZDj99vXRZnjZ5pR2TPMic=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mobileye.com;
Received: from ZR6PR09MB889505.eurprd09.prod.outlook.com
 (2603:10a6:910:e0::22) by VI3PR09MB828996.eurprd09.prod.outlook.com
 (2603:10a6:800:382::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Sun, 6 Dec
 2026 08:54:31 +0000
Received: from ZR6PR09MB889505.eurprd09.prod.outlook.com
 ([fe80::9006:1164:b51f:23a2]) by ZR6PR09MB889505.eurprd09.prod.outlook.com
 ([fe80::9006:1164:b51f:23a2%4]) with mapi id 15.21.0688.013; Sun, 6 Dec 2026
 08:54:31 +0000
Message-ID: <c1bdb364-56f9-4979-b27e-f9738c6a6765@mobileye.com>
Date: Sun, 6 Dec 2026 10:54:27 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] Add EyeQ6H I2C support
To: Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>,
 =?UTF-8?Q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 linux-mips@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
 Negev Hanoch <Negev.Hanoch@mobileye.com>
References: <20261127-b4-eyeq6h-i2c-v1-0-d3232984fe83@bootlin.com>
Content-Language: en-US
From: Vladimir Kondratiev <Vladimir.Kondratiev@mobileye.com>
In-Reply-To: <20261127-b4-eyeq6h-i2c-v1-0-d3232984fe83@bootlin.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::12) To ZR6PR09MB889505.eurprd09.prod.outlook.com
 (2603:10a6:910:e0::22)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR6PR09MB889505:EE_|VI3PR09MB828996:EE_
X-MS-Office365-Filtering-Correlation-Id: cba04424-6263-454b-15fe-08df53768ab6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|7416014|23010399003|1800799024|11063799006|261009223027099003|921020|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	eDX9oCPDq7HMAh+XuCGvN43uA3VyKvMOSpmdF9xsr5AgcZkV8o/7GTecrKX2kyvpgNwneulbKZcHcMGCdu8l+A6GLmAUu+v3H1mnU3RIH6LbOlWsACi9IRUSb95kGLGcV8aHCv3Bv1UT65aWFTM74d4CB2PsM+wYgVSuSrMbqN0YEE62FKTXXV/mAOPC0VljiOWOJP48UUijFE7M955BzgbS2eYBL2DHwSQi+rMGf4zsfKRJCMgmCgj3dX34eRnMXx06LjMfW/sbpibv1hGqte+cX5VN6PEK7ltEMPDPIMotZdLdGpziI9Bn1bDwmRb3Mytd4TjFUMhs0Qv06XPwhTw7v7zZ5o/Q90CQcAjpDVrIrG8BxkhoP7Yfi1PDAJj9PTDUnKRh0J9J0f+OJbzF8SmgZlPEUd4SbX80cePLlW6azcdaR8+rO468ChQjdpUFmk4EbWT/Tt5Temys+oFwIHGSH+0tHt1CV8W586WkmxwT+cpqtf/qOj/S3jmCI/3xS0j7crlifFcMS9kqYiZv7JgzdPSR341F3avnQl6tkdmmDVEYpnLdiwB2Q3lJL5K7tRBZxS2aFA2zwyrGBiVUBlCT7gr5pNXGHLk75bM2HyoWZH/PC6/TWfNlyenZCeuffwrcZo63tKaax5JoCSclAQ==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZR6PR09MB889505.eurprd09.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(7416014)(23010399003)(1800799024)(11063799006)(261009223027099003)(921020)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?VVZoL2xZSUMvY0E2dFJTRTZmZlc0SE1SZ1FhcTEzTGJFRDNPdHpxQ2R3akdr?=
 =?utf-8?B?MWFLL0xtcjl4SzJGMENjMnErd0dTWkwraUlJcS9Bd3lURjhMZ2dwNkZVV2ls?=
 =?utf-8?B?ekJCbm8rRFFRNG9LNE5QVE1janFXb2p2QURpMW9WVEZmMGYwcUVhMHRQdGoz?=
 =?utf-8?B?allwZm1ZWEIzQ3lOd0VKOXZZeFpwWk14eVcrWU91QVBHbFJUbG5XUmxzTG14?=
 =?utf-8?B?eDQxQWFyLzI1MlVQdkt1Vk5Sd0J3SjljQW1tSlRXT1NZWnBiUlZuSmRKanhY?=
 =?utf-8?B?SWFVWktsVFlCTy9KL21kdVNVb2lub2JCMnZSZkg5ZWdqN3QxdGJMcWNQa1lG?=
 =?utf-8?B?TjROTHd6V0J6UktjdGludEdydGh5R1BBRmV0SlRvdzBSVFZFQXlwQVNzQTlP?=
 =?utf-8?B?Mzl4emttcVBjWUdnQTF2SUJJVkZIQVJoYzdyMFlKeDJJWGU2bElnclZZRml2?=
 =?utf-8?B?ekpJekhRN2kvZENBVVR2Qm1yWlBQK05TbDExck9NVTgyM0tscys0eFJ5S1BW?=
 =?utf-8?B?OFovYlJ0NW0yQklXcnNNSFRwejZtdHlPdEthV0ZQbTJTQ2w2bi9jbldBUFhX?=
 =?utf-8?B?bEF3bFpUcnhwdGxzVWc5Vlo5TWxqVlNhWnlzOXJtMEFMd0N3Q0c2cUhXcnh6?=
 =?utf-8?B?UzM5S2Z4RE1WTGd2TWNXc1VIQlV4c2o5VmE3eXh2NWpFcmV3YURIc3lWWCtO?=
 =?utf-8?B?YS9JVHlRdkxnQXJ0WVJUNzRQQUVORFBpb0Q2M0hVdEIzQWx5SGFkS3QzVktV?=
 =?utf-8?B?ZXFJVXk1b3A3cGJ6T1BqUTg2WWgzMk56N00wSC96VGt3alVvMkNoVERZMVFx?=
 =?utf-8?B?dG5BdXdIU0FsQjFxeGZPL09IT2VCNkt0RGVvU2VXWDJxdXdKajllenJNK1FI?=
 =?utf-8?B?WjBQT1pYQzF0SjlqbE82bmZub1llYmtqZ3BIeFczb29Vcmd1MENOWTFUMGJX?=
 =?utf-8?B?ZXFLVklCVExZY2dWT3BjMm4rUHE3OFV6aU9LL2pCTDJ0ZGpkeVhacXpvazYx?=
 =?utf-8?B?aThvcUEzZWRWY2RXRFd5TTMxZ0Z2L1luNFRna2U1dWRMTXBFUnhKcnJNMjh5?=
 =?utf-8?B?OHhONE1rY244Tnp1SnNLNlF0Wk5XelJtMzUrN25zSXdmNE5DSnFTeUZBT21s?=
 =?utf-8?B?QzdnVW83T1NqY1lTdXAwQkpHaC9kODZyMmdqdS8zOHcvOTc4bzQvajZUTnpn?=
 =?utf-8?B?QzRDaWZwZkdRcEhOOFJCU1FMSS9VczVDLzNEeXkxVk91cVVjTTlQT2dGU25p?=
 =?utf-8?B?Q3BtRE9uN2J2Z00zSDF6OEtJZGZYQnlTamd1dTdzRFJXTnhscGJCSktHRysx?=
 =?utf-8?B?WHI3ZUxiNE1TNFJ4b2N3Tno1cENlM20yeCt5MERsOU54QUZSTFlrblkwZ24x?=
 =?utf-8?B?L2V6ZHVhMHd5UXQydzhZRjF4a3pKY0h1OEZrdVBaOXpiUTRISDJJZ3ovQ1o0?=
 =?utf-8?B?aGNlcldRSDhPcEoycmJUcmloZVRKbFlPaWQ5ZTlmMy9FYXpOTittQmwrY0kv?=
 =?utf-8?B?RDBiSXc0ekNMZVZDQzFtZjZHbWJ6QnBaRk1PNk1qd0o2a1VIWTF1ZXFKRHdq?=
 =?utf-8?B?all5bS9iMEpIbUM1RGdVa3dUb1I0eHNxaFUzUkxnWkFZTUE5aGVuUHZRQUs3?=
 =?utf-8?B?Qk5naXlYTXU0V1R4VFVqbGJjZHR4MmtoWW5hTTI4bDZmWm5zUHpmbXpMeVpm?=
 =?utf-8?B?dEFlU2R4dUJVM0hzcjVVNnFiVEorZHk2bXFxNmFxVnRsVTBUMk96Y2N2VEwr?=
 =?utf-8?B?TkkwaUY1ZzkvdEpqaWJ0R0JNM3ZzbjFSbjRWNVVXbDZzWmNYUWtBeUxZSER4?=
 =?utf-8?B?VXBuVzErZE9ab2NPaHJCSG9ENXNaVGVxZnJ0SnRkZmwrbFJ1dW9vQWJGL3Qw?=
 =?utf-8?B?dVc4UlZjSStTc1dUM1hMVExmZ0JWd0lkaUI5c2p6Vk5XSWxtNFdld1pQWlR1?=
 =?utf-8?B?SHQ1R0wyVWxWcWlWTVl1R1JaaHpQOTBoN1lKdlA4QmVNSFowam1od1Q0cXJG?=
 =?utf-8?B?a3lhVnEwTVhWczJWa2QrNXhjNExOc2tsOWxmZm1EaUJBWEZ0b0FXN3Nid2w4?=
 =?utf-8?B?Q3hONVB4RjNISnF2MWdIL25tdEtCVzZ5NkVuVGVRNEFDY1Y1dUFFeFJrMHZM?=
 =?utf-8?B?am1YdGZ4Q0p0bUhtcW9oc09vMmhySGh6M1UwVmF1bWp3Wml5d3ZKQ3N2eDFQ?=
 =?utf-8?B?RWRqNVB2S0c3eXFDV1dxUzhoN2dUanZBd0RTVU1RVTBEMWdaUGtlaVV3Mk1L?=
 =?utf-8?B?M1pJOTd1TDAvM1BsL0hJOUcxbFdFemlyeElJZXVlZVdxbS9LVHIzQldBOU9W?=
 =?utf-8?B?WE5ERTNUYk5HN0JqcUlyUXRoMEc2Y2hMTTJhbWhnRGQ5b2QxZXV0UT09?=
X-OriginatorOrg: mobileye.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cba04424-6263-454b-15fe-08df53768ab6
X-MS-Exchange-CrossTenant-AuthSource: ZR6PR09MB889505.eurprd09.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 06 Dec 2026 08:54:30.9295
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f85ba13-6953-46a6-9c5b-7599fd80e9aa
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W6OEC8aCWN9Sii+1tZAb3nYf1B3019VMqgBzlKlZ20HcfhA8COKy4Ff9VaOd4uUkZI8mpWqp2mdkEEig8/PCqA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI3PR09MB828996

On 11/27/26 18:09, Gregory CLEMENT wrote:
> EXTERNAL EMAIL: Do not click any links or open any attachments unless you trust the sender and know the content is safe.
> 
> This series adds I2C support for the EyeQ6H SoC.
> 
> While working on the series I did a little cleanup of the device tree
> with the first patch.
> 
> The second patch adds the clock IDs needed by the I2C controllers, the
> third adds the I2C serial and peripheral clocks to the clock driver,
> and the last one adds the four I2C controller nodes and enables I2C3 on
> the EPM6 board with its on-board TMP101 sensor.
> 
> Tests on the EPM6 board:
>  - All four I2C controllers probe.
>  - The TMP101 sensor reads temperature values at 100kHz and 400kHz.
>  - Raw i2cget and i2ctransfer accesses work.
> 
> The series is based on v7.4-rc1.
> 
> Signed-off-by: Gregory CLEMENT <gregory.clement@bootlin.com>
> ---
> Gregory CLEMENT (4):
>       MIPS: mobileye: dts: eyeq6h: clean up to follow dt-check-style
>       dt-bindings: clock: add Mobileye EyeQ6H I2C clock indexes
>       clk: eyeq: add EyeQ6H I2C clocks
>       MIPS: mobileye: dts: eyeq6h: add I2C controllers
> 
>  arch/mips/boot/dts/mobileye/eyeq6h-epm6.dts    |  14 +++-
>  arch/mips/boot/dts/mobileye/eyeq6h.dtsi        | 107 ++++++++++++++++++++-----
>  drivers/clk/clk-eyeq.c                         |   6 +-
>  include/dt-bindings/clock/mobileye,eyeq5-clk.h |   5 ++
>  4 files changed, 112 insertions(+), 20 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261118-b4-eyeq6h-i2c-2ff3a6b0818e
> 
> Best regards,
> --  
> Grégory CLEMENT, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com

Tested on the actual eyeq6h hardware.

Tested-by: Negev Hanoch <Negev.Hanoch@mobileye.com>
