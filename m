Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.79
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797364169;
	b=amYWnmDuXbtKDYsnkPdfFDOBlIrOhc5bH8ni1F9KR0oJfbFkEnu5TPmuBSCw4iCV5MJi
	 pmtge1yDtQ2r5Z/BEedzhnZToTWjbwm5YiiiptesZGTwD9dsWiRTz4PkuzaqyNp6rI/+z
	 JLBEfhr60lUCJgTakK1VZub80K75+sFvZQuPU+FvT1DMWOVa+k0BzRkJy/4BWimWhjY1Q
	 hlRdW8jKL0WEnTaRovrxe061qmVdfwqVOYcUyXdQCSdOeSAbKT6sy97vQFUri//3ILf+Y
	 HfHGIGyubbZw9w9HbHlsbV1TUDA7ETtPbcUYDqlZc7sWuxWjAoLpcOYDWQgp9D6d+5w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364169;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:To:Cc:References:Subject:From:Content-Language:Reply-To:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=4GSkyQfc0qhY+NQbqmr8ioeYVRDfwQDLMQqpAWBXO7k=;
	b=XFzh5aF9UmyLolETycTHG4eP6qko4AzJYsOrN9d4C2gXA7v2BfEYpibn7YpsTUrtxaFj
	 onLG9bmgapAvynYeuz5OVoFIuBNr/GQGCIUzm9FDuH9sbd7Z1JB/dB5PLBC5TnPESURXM
	 3mDMB5MI3xD6dvNwUlgsaCbHnhAT4JSe3oCFOmcZ5Jjxnudkisj3f0kgXX+TuUSeec8FE
	 AtlVAukwnhziYn4NjRzWdO+6Cx11Qs1GmnHSeaJambNHb3AfvjCeC1z6l93pf24fZiS2H
	 UbPIPxDha7opl0IFC9lh2pVQVN/LFDB4d7J4Ju+FrDVo7LrN4LvUgXV31ruvsRGI0tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Gk9V5Lm5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.51.79
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazolkn19013079.outbound.protection.outlook.com [52.103.51.79])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6DE8606A31D;
	Tue, 15 Dec 2026 19:49:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6DE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=Gk9V5Lm5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DaBjFQVNCqqQ6jv4IxpJ9nSWfG1c25S28AC8WaWStD/tvSMNgqMcYD7wWoKM1nurc/eOpbzsqsloobn7S3fUVLDGaOOeGvM2hZc/B2st/SMYrZuTvXzYs19DnfcLL9xVSuZcoSjUyy3Qh2x6aDHNQPbY2RP/NTVm/ErdgceurGj4peAiNl6vYm2ZrpQlbW+QvK6gPR4iZ1ONNZLiJW/MDDz6gzsemdpx9KN0/0xOWceBP6bx5HFdipbfU2x1GeIjYKjWzb2nPO5FdAZlSnZuAdXjuquQyUvMPYx1ws0eUqSeZ2eFRELdsed7PK47EBM1WfvG/f6A7UWqrFKd2EOuOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4GSkyQfc0qhY+NQbqmr8ioeYVRDfwQDLMQqpAWBXO7k=;
 b=FYsliy60aYLMkv9RKvPSzh+am+TUudqvP6J3wInCVTFEEXxgscvo8+GqeKE6PsKThioMIzp2qYJHZzk8iC4GC0hoeRBF8DBhxZCA7jm4A66Byykni7R+m7OykiQZ0jKqrWfxk5MzjyQzry+1ndERFckp9C3u4McWHLrGWdD2f9hMXEdBjJi6OdVXiZV+HLA2ho4vn2OurIIBudfG6Fvd9+Sm9OWE0ld2hZqB/Sp6Le6ZklEXo65a6Gk+MddT6gs8vg/AxycaQs4pns37rA0N8ecqcA1weaXxK23MhEhgN0As0/2kFjt8lYd2Nu/QYmv2eTsoU/11JfDKbgmNYBeXTg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=4GSkyQfc0qhY+NQbqmr8ioeYVRDfwQDLMQqpAWBXO7k=;
 b=Gk9V5Lm5pWJn57WpsvwRmVrfMoUlykn68Kzjd4k4wrr3la5NduiTCWw/uM/UNPkNXwBpdjmptj5pJOmVvirOqYdYgMlzToJGlJEZunyhcfaOGafnbJWnqmDAv0AWIvkFekuLGqErMmbAdQIAY/BnZXogIqPsBRDa4w8Srv4oRgp1LUhYO1E28UEGag0nmZGnfxKRW8GRnL/OXIFTQNg8+RHSa2GTypfYgZrXn/6K8m8HJQWIJZVGrNyHCAlVhyphBulZO2AtmaMCIV4p4VE3nQJp6Cj+7xrgKeXP1pAOgsn1VUJFD7MIMrdYeuOECLh62lXgKs0wJeZty6yYbbQ9EQ==
Received: from AM8P190MB0963.EURP190.PROD.OUTLOOK.COM (2603:10a6:20b:1c6::7)
 by BR2P190MB2797.EURP190.PROD.OUTLOOK.COM with HTTP via P2P; Tue, 15 Dec 2026
 19:49:23 +0000
Received: from AM8P190MB0963.EURP190.PROD.OUTLOOK.COM
 ([fe80::b71:5336:8fd0:af6]) by AM8P190MB0963.EURP190.PROD.OUTLOOK.COM
 ([fe80::b71:5336:8fd0:af6%6]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 19:49:22 +0000
Message-ID:
 <AM8P190MB0963B733E6D0C22BC201D4078F5F2@AM8P190MB0963.EURP190.PROD.OUTLOOK.COM>
Date: Tue, 15 Dec 2026 20:49:21 +0100
User-Agent: Mozilla Thunderbird
To: alessio.ferri@mythread.it
Cc: b43-dev@lists.infradead.org, egc112@msn.com,
 linux-kernel@vger.kernel.org, linux-mips@vger.kernel.org,
 linux-wireless@vger.kernel.org, m@bues.ch, ville+git@takio.fi,
 vit9696@protonmail.com, zajec5@gmail.com
References: <20261109-bcma-ac-rev1-v4-0-de1262c18b54@mythread.it>
Subject: Re: [PATCH wireless-next v4 00/10] bcma-ac-rev1: support 4352/4360
 rev3 chips
From: egc <egc112@outlook.com>
Content-Language: nl, en-GB
Reply-To: egc112@msn.com
In-Reply-To: <20261109-bcma-ac-rev1-v4-0-de1262c18b54@mythread.it>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS9PR06CA0336.eurprd06.prod.outlook.com
 (2603:10a6:20b:466::6) To AM8P190MB0963.EURP190.PROD.OUTLOOK.COM
 (2603:10a6:20b:1c6::7)
X-Microsoft-Original-Message-ID:
 <f728476b-d73b-4823-ad93-5aaba700deb5@outlook.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: AM8P190MB0963:EE_|BR2P190MB2797:EE_
X-MS-PublicTrafficType: Email
client-request-id: 7e7f55dd-a29e-42d4-a556-57bf651a0c12
request-id: 1909a7f9-2a50-43bd-90e1-08df5ae4833a
X-MS-Office365-Filtering-Correlation-Id: 1909a7f9-2a50-43bd-90e1-08df5ae4833a
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|24021099003|39105399006|4140399003|25010399006|8060799015|22141099003|37011999003|6090799003|5072599009|19110799012|15080799012|23021999003|40105399003|3412199025|26104999009|440099028;
X-Microsoft-Antispam-Message-Info:
	=?utf-8?B?TmpMK0g2SXdic3dlZ01SQjg1Z05JZ2dzdjl2YWtEUWdyVURhN3hwL2hxd0Vi?=
 =?utf-8?B?TVhPQVU0L3lPVDVWN2tPNm5sZURqWEEwL054VEE3bzlmRzRobUNyUTJwekkx?=
 =?utf-8?B?dEVCbU5BRDJTaVZ5RlljaWJMQ3BTbnExZ0NyVzRvSkVsbUt1eTlpSjMyV29L?=
 =?utf-8?B?M2g3WDRSMEZoVFhDNDZkMndoWmxZdkZOcXV0eFc0RjJlaWRrS1QwZUE3bERH?=
 =?utf-8?B?ei95RW5NelpWWENsRmQ4OFZibk1SSzJZQVZlcmV4a2loVDZ2aEJqOXY5QlRu?=
 =?utf-8?B?MUNyTFkvK2NLR3hVL0lKcDFYSDhZMmhDWVlQRENYUVlOc28vLzNxektGeGVJ?=
 =?utf-8?B?aFFlR1B3YmNLU2ZPOVVtQ09RZ1U5YkRLemFmZEV6aEZ2SHhyV3JQcFM3ZjRG?=
 =?utf-8?B?M004c1poYW13cXZWMHd1bXY3QzIxa3hoY0UvZytudlJHNnpPUFRLbTQ1V3FU?=
 =?utf-8?B?QlFoc0lKdGJRd0REN0pNT1VxcDJEbEZoM2Jha0pZNzRsRGNSTmZkZE4zZUY4?=
 =?utf-8?B?VTlNRlBTMDczSGVDZlJ6Y1dXa085bUJUL2FvczljZXhHSWpvZHhBSDhDSk9v?=
 =?utf-8?B?VWxxcDcycHh5N2ZaQW5ZRW96aU9vSWsvQlRCdVJKWnZ5R1JDd21GWjVCN2sr?=
 =?utf-8?B?NEhFTjJ3ZU1NNFpiS3hZeFlRTUMrck5vdFhIUjdHbTdZRjc0akhuOExHVVY0?=
 =?utf-8?B?bU9ydWdRWGFPVVpTdUViN2x4azhzeVZnenVpSUpJN1NCZVBIbkt5NERreWVh?=
 =?utf-8?B?Z3NrdWw2VE00QW5SdnlYUlpnYklHbnMrcVNkeTQ1eEh0UkV0MG9wSklTNGYv?=
 =?utf-8?B?aEcwOG5uWVVuR2wrM3VqTW5VVUgyMFBmVzJQdVl3WGdBbHZrS1FhUk55eGNV?=
 =?utf-8?B?cE9aTjUxMGUrQyttMm5LeHRtajR1QlluSlBuTWIvL1pGV1M5MndEWW1HL0ds?=
 =?utf-8?B?NUVWd2REUzUwalhyR3JtN0E4c0s5M1dlVzBOMjFzRm5BdUVuWmNsYW9tS3lM?=
 =?utf-8?B?bHEza0k0SEdRU3RBMjY4dnNmdFI1TUJkTjBKOVJabzVNYSt1U3RzbzBTZ3Ru?=
 =?utf-8?B?U3I1VWJ2bGZVQUd1Q05EY2IxUktVK3dWejJHQ1EzLzM5OFUxb01HSDVpeDNP?=
 =?utf-8?B?QWVyUXZ4dDBybkp5RlppZ095bkJKSHhmcmpvdlFhajVXa2Vyd1NBWEo2Wk5O?=
 =?utf-8?B?YzJVTVBUT2RTZ29wMnBSZ2RiSzRReXcyNzhQQ3RORnFOK3RvOVNWUEk1T1Jx?=
 =?utf-8?B?dmEwYkRwcUswZHZrRWgvcnJHNlZ4Z212L2lveWJMQVEwL0Q5VlpFYlMzZUlU?=
 =?utf-8?B?bnpEd0ZXenpWbzlwNzNkUG9MMU9wYjRoU3ozd0xtYW5MbEFTVXdVeWhkMVBL?=
 =?utf-8?B?cTZUZVV2L05maEE9PQ==?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?ZkFBV1lBakhSQUVGK1BOUW5IR1lZOXp4NGRJYkxESXU0VUVyN20wWStNajVL?=
 =?utf-8?B?aElhTDBOdnI5ekJibklkZXVaNU56SXA1ZXFDU0RrUGg0SThmMDY3VndIdHpX?=
 =?utf-8?B?NHE0cXM5cnQ0U2dJSTl5K2cxbFJ1dkRBODFJWXUvQWYwang4UWQ5MXpZdXVh?=
 =?utf-8?B?UnU1R2lXR01OWFl1eG13MXRPOCtnSGJtdm9IWEV6WmtMaWMwTXdCK1I0dUx2?=
 =?utf-8?B?ZmZQeW9INEF4dkh4cVB3R0FEUXQ5b3E1YjRWekdSMWJhOG5ITFhDK3h3S1Rs?=
 =?utf-8?B?cTFnT2NubzQzYjd5WVU4WnF1b0N2S3k3STNiLzVGSlk5bEFHL2dLbitSQ0lE?=
 =?utf-8?B?aHM3UkNvSXl1R3kwd2xzV1lybE5mTXRXU2tUWSs5U1RuS25jN1R5MHNpR0Q4?=
 =?utf-8?B?VGRLNGNjaUpRVC9xN1AvYWFiL2JiVUJtQ284RnB1QVA2LytHR0JUYTh1Q0Uv?=
 =?utf-8?B?RktoSlFuQXd4WjNIaURlYXhqTWdNYzRHbm11ZXZuQXNybWFKM3VpMmp6Tlh0?=
 =?utf-8?B?RElQV29YdU5rTkNKUTg1YzNURVEvelY0UnpzdDBERi9yN3JZUC9hQ1ZtNlI0?=
 =?utf-8?B?bjhaYjZmb2ZnbTVYUUpmK0xINFVyU3dSYkJCRENpMjcrdTZJTDE0dDduVTkx?=
 =?utf-8?B?N1hwSGJWWFpkTDVwNGw2WnZQNDNzblRhNTNHZ1hxMkZ5ckZwOU9wSUVzT2Ry?=
 =?utf-8?B?emw2OG5FUzhzbVZvUnhBVUVLeWM0K3c1c21MckU4RkE2VkxXUjdaY2I2dWUr?=
 =?utf-8?B?RG9jQnBRc2JXdkN0dEExOURuU3IwUDFqbzd6bkVzeS9Sdk5UTUxPSkNvMlJE?=
 =?utf-8?B?SW8wSkhMb1lvRURRSTF0K1JGS2Vvd2d2elQ2TEdrUkhBMmNQbzlNUm1GbkdX?=
 =?utf-8?B?V3FGSUR0b2ZhZllGUktPeG5KYSs1cWdlMTYzRFUzMElIc3lVOWJYcTlnRnla?=
 =?utf-8?B?K2ZTU3h3VFpWbXpOSk1Felk0S200YU92YXE5SktGVGQxekROYVZDMDJ6OUF6?=
 =?utf-8?B?ZVNUYkp0bnFUQmlCNWxxc0xOTll2VkdqWGpBU0J5Y3Iwd3EzWVFQR0xIOUFx?=
 =?utf-8?B?YXhCN0NGdG9NaGx6Q1FxS2tiOHZTZkhRbjZDK1BsR0dLZlBYUGVwT0p1b09n?=
 =?utf-8?B?U0k2RUVheFZuRTVrczlzalpFak5YT1ZJaEZlSGJvN0NpU01KdlRDMXlnUmxC?=
 =?utf-8?B?M0c2b0pBckRsZUF6VFpSeWlmOUF2Q2ZvQ0VVYytLNmFveCtFQXNJNmJRY0VK?=
 =?utf-8?B?S3VORDBiUHduSFFGTUhHN1N5Y3ZWUVQwNm54RHZWUWZTVEF5eXU4aGYrNDd4?=
 =?utf-8?B?TkMwRVJ2eWZzbFNrdGg0V01heGcxb2xTUzBBT0E2VFEwUlhsdm42Sk1zcFJy?=
 =?utf-8?B?bk5WdDZIa04vaEc0MTRNbUFkM3pDZVRIVStWTCt5RDRSWVQ1V3JvNEdyS1FE?=
 =?utf-8?B?Y3EvZk93SmN4ek1yL2xCZFcxcSt5aWY4UGRHcXI1aFVHUlpIWHZmbnJNWk1r?=
 =?utf-8?B?R3IxMTI4R0grODh1VGd5eFptUG1tbzNqcFpvQjBzOG1xMHNRZUExSEdWeXho?=
 =?utf-8?B?RDZyZXR2L3hZdUMwNTNFVDhWQkszOUx4dFQ3UGJGUjRjWUhhN3F1THFibWhW?=
 =?utf-8?B?M3hGKzFWNStzL0RsR1Z4bEwwbFVtcExlbjJIdTV0NWE5QlB4TU40NUFFenJC?=
 =?utf-8?B?eElmQTdoZHhJMTAzUDhqalR2T0pETHhRWmxsVnhZcy9wMDVzOXYzc2psMzZF?=
 =?utf-8?B?d29RYVlpRUxiMzNXeHAybEpsL1pKVFFDNHdpZW1CNEM0RGpESk1xTTgwOVF1?=
 =?utf-8?B?cE4zelY1aUt5Smg0M3BLR2s0bkJEandGc2JwRy9icXNQYjh2UXgrNlF6R3RF?=
 =?utf-8?B?ektQSk9CZnQrbm9xYnJ2S1l2aysvUUFSSFkwK1NnY0t6VDRFcXZhQUZFKzhF?=
 =?utf-8?Q?DO6LFUJ9QUhHqRdyhrkiiJQjBHN1HhaU?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1909a7f9-2a50-43bd-90e1-08df5ae4833a
X-MS-Exchange-CrossTenant-AuthSource: AM8P190MB0963.EURP190.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 19:49:22.7574
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BR2P190MB2797

On Mon, Nov 09, 2026 at 02:17:50AM +0100, Alessio Ferri wrote:
 > Most of the series was tested by Erik Conijin and Ville Takio, both are
 > cc-ed, but i don't know if i can put their tested by directly in the
 > commit myself or if it is a very suspicious thing to do.

Tested-by: Erik Conijn <egc112@msn.com> # Netgear R7000, Linksys EA6900, 
Netgear R6400 v2

What this covers, so it is not read as more than it is:

Most of my testing ran on the same changes as carried in OpenWrt
(the bcma patch of the kmod-b43-next pull request), on OpenWrt main
with 6.18, not on v4 byte for byte. All boards are Northstar routers
without an SROM on the radios, so the radio data comes through the
NVRAM fallback (sromrev=11), and all their BCM4360s are chip rev 3:

- Netgear R7000 and Linksys EA6900: both BCM4360s (core rev 42) come
   up and have run the out-of-tree b43-next driver under load for many
   hours, with no bcma errors.
- The PMU/PLL, the PCIe2 HT request, FORCEHT and the NVRAM parts
   (revision 11 fields, ledbh4-15, boardflags3) run on these boards.

I then applied v4 01-09 to the same 6.18 sources and compared the
result with what I tested. The BBPLL values v4 computes come out at
the constants I tested (PLL_CTL2 0x0c31, PLL_CTL3 0x100e). The two
behaviour changes that reach these boards I checked on a Netgear
R6400 v2 (BCM4331 + BCM4360 rev 3) from a cold start:

- 02/10 skips the BBPLL when HT is already up: on this board the
   BCM4360 comes up without HT (CLKCTLST 0x00010040) and with a 40 MHz
   ALP clock, so v4 programs the PLL. That matters here: the PLL starts
   at PLL_CTL3 0x00133333 on this board.
- 04/10 sets ASYNCGPIO on every chipcommon rev >= 21: CORECTL goes
   from 0x39 to 0x3d on the SoC (ccrev 42) and from 0x08 to 0x0c on the
   BCM4331 (ccrev 37); the BCM4360 already has it. Both radios come up
   and pass traffic, and the GPIO buttons are still registered.

Not covered: chip rev 4 and later (02/10, 03/10), the single-band PCI
IDs 0x43a1/0x43a2/0x43b2, a radio with a real SROM, and 10/10 (b43
itself; these boards run b43-next).

Erik


