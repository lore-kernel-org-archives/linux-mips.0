Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659436;
	b=DIQQSfMqdMHxJ3FWw0ewEDshv95n5yl1cYE7zY1P9oa0fmDEjuVN4xuqyuBIAHzijHZ2
	 RkZ6GDbG35uXl1Nb6M2Spry4MVZXlDGoAenwbM4emmSzS+GOi+1eazkD4yzqUKgbD/yE4
	 H8Ir9B594XBoiHxxBjM5Jgs29hAmJ4/II+sGMxorpLGAq/6KY6Lb5ZDOUSfGb96DrPWVl
	 e/YhQx5Jv2CXZjSoiVLf1K24locPBGxeScGll/+dI5549l8VwoxoAiEC2jrO/di6vn2px
	 aykhhqE9N0nsMJGnLt4rRwKKpAxQtMbsrO4WUw9+ahc33AWa/UFG+d38pGYVqYancRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659436;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=aky6Hu30Q3qFuSYY2GbN+2ygS8p+3yNQl2OHM1PE0r0=;
	b=zIQd0Eun6d+y0hCeIR285btlP2CPFs0S2/8m5y9auFV8nvsTXhfo/5+vZz7F2473wOpB
	 lDiGLc/wUH94zxSTydWha2/PeknLmWq6b19iYAeMZ2nSNx87u4QErY/4rwwO53dFW6VKt
	 tFLEIAxJOnckUrguQg4MOuGjzlUnA9JfORPdnlsnotAwG61jxAwB19nlNZJYxpdzb6mFT
	 +o8kdY94pm9onpfmuudy+GjDD7RmVSlTYTlgx49aE50tu4AosUEYuXbIf9aUKPXZcsWNk
	 yXwnqABkvtsHBngzmIJCpNZ63eX2nHuxRG7EwZdjLof/P2YjGJUmQZCEg+O5budOVow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wRSL5nr7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.3
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011003.outbound.protection.outlook.com [52.101.70.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8901F606A31D;
	Mon,  7 Dec 2026 16:03:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8901F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wRSL5nr7
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ug52OivJ51cDV4RE8Z8cKUM4EPgrSiA2/o8pQ5fDRzdAJsNsNyYCJczFQ2WNUtmVMb5Ks5ZrgriHS9DOlOr4gUvlIDAFwwhYZBhOFLP0YNlPdHnGVZOWXHgSlyGrIF6riVpL8N2uiRMQvLIYN4tooKTu+Me+x/EFwUGdcXA4qTg2FrNBeIRX0Tbbf44pDV4GllwQIdD4UWAqgDtxIzuUw1pAgtj6GRiAdnhK9hgiPWFWZpBKRtezTpfP+KsXO7tya1LNRqLYVc/PXMC5tLZnOlRktV3ONvkh5w3jUmGlE1ISvYCNTAPkOVdqurUpcKrpQyiYOYLJ3n06e7JEUTvGzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aky6Hu30Q3qFuSYY2GbN+2ygS8p+3yNQl2OHM1PE0r0=;
 b=ceisK4LqJ4bxRDjxSwWuZHUbgpQe1abvyYIBgAB8OP2GOtdkChD72xLCtH9ZTZJp9FZrMm7Q7aFQSWvDiljdG7zJQYtFqnQ1Um/Z9Uzg9yIFrU0bHLK07NRDV2qCLeS0KBEXgApTyofiXxoySMz29HtX7w+WtQuMayDNfem1BIrBUdWPNU4w66MPEmoTo0LhJHAJTVxDS1lKbE0Zv6PcLFvbyChlBbLebAM8pA1ofTfLt2HyS8QPVlfacf4aArWpFXN9HKVgH5M9DqNP8NuTmnCwPpH/uyPgWrYriLPJ9iPiHm5UdQmBJj8KEyGMJAzsJ5NXtLWqJp7pVfxTJqTChw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aky6Hu30Q3qFuSYY2GbN+2ygS8p+3yNQl2OHM1PE0r0=;
 b=wRSL5nr7k/hu8LaY3Ng5L1W68VEABqxZSCo8U8wmAWLToJ8ZEHugJHShBsHSyG3YZilVT5qRa53Ep/0emXYDEkmkH8vowxBLSWeibc8LmFNIoMpGwv6U50ug9nUBBx0isxnmaMQo49iwk3L+ODNl9ZA4qf0FUvGwMmyv4wTF9JwQ7iBtYBKLDygp0PJr8fp2m4c61FcGtGtZ2+BnN4UBdsiekqnaQ3XHi8FrJwAvXg8ug6ZEFS8R0FCi/xTNq5EkBMURY30MzEzQE7WlnhHmW+wE5vFEuBQTuxc64bQpynKYHAqRwuKc10KXtuQrdS2OLtqTQiFhSk2DsfH3DOYPwQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV4PR04MB509178.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec
 2026 16:03:51 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:03:51 +0000
Date: Mon, 7 Dec 2026 10:03:41 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Wang Haoran <haoranwangsec@gmail.com>
Cc: Keguang Zhang <keguang.zhang@gmail.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] dmaengine: loongson1: guard issue_pending against
 empty lli_list
Message-ID: <axbY3eYe2Tb5ON-9@SMW015318>
References: <179663395238.19732.4617208337571372786@gmail.com>
 <179663395238.19732.16259198951903543691@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179663395238.19732.16259198951903543691@gmail.com>
X-ClientProxiedBy: PH3PEPF0000409D.namprd05.prod.outlook.com
 (2603:10b6:518:1::50) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV4PR04MB509178:EE_
X-MS-PublicTrafficType: Email
client-request-id: f671e285-2413-4c21-a49d-43eef04ae10f
request-id: 9f9d3441-c71d-45aa-3850-08df547baf39
X-MS-Office365-Filtering-Correlation-Id: 9f9d3441-c71d-45aa-3850-08df547baf39
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|366016|376014|23010399003|1800799024|4143699003|11063799006|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	358RK5zURsCoOqmqjvFl4cRB8jtCntWUvVa4QSO79dTFRdsF7i13K7ysK/pNx/JPVGGbvQsv/UMvYKFJbDIY4IEa6RJkR6EWlbhw01P836ncL/x9s8+5uzvR0+pHitk7bYziVuHxiLWzqrQJPrfQxJqcJ/xk3Mw6QXdrMir929/I0OXfCOWc7jeM/pShCNGGrFywdyftf6WHnf1oMKUGJpR+3/lZBmp3kmU9bDSbc5qK9JeeBO2DJBuSYxF/bIdJt4g6nceV7L++6qW1iFTtzo8gdhBDgRc/CiNF3bQsMJNsBvm6wDn6S+UBRlXyH3FZ75HeyX/JLXfDcB4VqbPmJdN0jxaJCV6YwgKfIyWtOsCBZ/Hv2GAT3Ar8EhyZ+FdrEYT44kB00Nnj+bhJcMaQZVd3I8OkVPe//zMqbgRQtWxrLataGjuJ4Tk34GdTJ6si33YS2hkm7q58yKFbPpF+v2Th73H1mrerTmpBe1DMnI+hqCxbv2OZ9w2oXCTG7z+FYtXSmu4p107rPv71NgRrJXJBSbP6oyYZTtOJmMBbMRoNccB6dCY5aHQFIZAOu5zOm85M9iU/+ogG9XZvQQq8mqirrmhAaIIT1oE0XKTi3f5Sazoko4OrW2P/y7gbDYuGoKA9EpfFUzliqUak3SDdm8H+NIUFrFzEwJVZqyh8pE4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(366016)(376014)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?JRzcxM4kKEn23kpI6erDDwhreZbEwMAqJOKejd3yuh2Xe7U2xSnOxX9eZhqo?=
 =?us-ascii?Q?bM33TAclOgBJa5JdPs8iFpe16rmgVFllN3gRZgevDXiIG2oMPqt5D7qiZjrq?=
 =?us-ascii?Q?iKcQCUxV0Rd5Hqx9TwNbHmSOAAcB2b6y8KbwuKrrL6Z/D912N+mqp3ZwpD3b?=
 =?us-ascii?Q?ESVnxtxunxfPGeL60olD/WvOo8aVEeqkiCTmis8cSEqxJbS69ZuvpDU+vGp8?=
 =?us-ascii?Q?OlpUoPm2vxuW413HNOLYbl8VIV6kq8CzHRKQ1i3YJJmGBvy5FH4G9q3VCDUl?=
 =?us-ascii?Q?oFziipTiEH8jnOPsYWB5v5ZEURh0ywD4fXnjtXfk4xX5+vN53/QCS70CGMyw?=
 =?us-ascii?Q?jgA2q4J3bafLiW1u2tSzJCSNQqXnnqN7XogfHWi0J2LSKezma3to6TQ9sKGG?=
 =?us-ascii?Q?5QtO6/iZZZ+f092V5wzPkE55s5dFE5S8Qd6AxtsHCmoHe21uWnkCOXfmgCql?=
 =?us-ascii?Q?2wePcjKuWDJE8OiSOWyC1+x6rAWP38TSPfDChOdsgu1XD7Dz2s70vkanxpW8?=
 =?us-ascii?Q?pon/SwEPnPNbeEd9In+3MpNrjVlzOp5y7fqStEUX54NuEV6TD4ftDeFaLo3y?=
 =?us-ascii?Q?47qftcgaSIBawEmGd0NkAf+HINNM4fDG0U92vlT7uvdRt4yu6EXPvSVoouRA?=
 =?us-ascii?Q?1BxXFnHfaLsM5NH8fIZPZr1AMqWWkx6mXXGQjGP6ILYjg4txLmVffI4ft/SW?=
 =?us-ascii?Q?yAu9Q7ELP68mZzfMXmJLSHUlChASN7kIfMoqgtnzyys+QPULMsdoSTkF80d8?=
 =?us-ascii?Q?paUlpOng5k9KxZL88hL6AqlbPt71Valmfm5pvPU4dmna1MmJhKGZu1lf/r8G?=
 =?us-ascii?Q?BDEGB8+3hCf4gLWdQ3KE/ZGgK888JlLR7mETMh+ONM87SJYw0ImacPvMAFlT?=
 =?us-ascii?Q?JnWEKMJ4wOoJ+vwsCR18zkFAsShXqWHMrVhXZaRbND/OG5GloYQvHiwnyPA7?=
 =?us-ascii?Q?XQpm1tNz9+OflsR8TUI1W6YNIyzKN1dikqN8j955cYqalULGmxzPfFHys6JC?=
 =?us-ascii?Q?BS6huNubvP8U/cM7xnW7+eEzl8GMQrAlyfRiI38P5xaU2IWE0z9VRtJDpb85?=
 =?us-ascii?Q?0Om3sT/34K/SxsIiDD9hagtwvvRV9ihLvzIqPdsOEmMkwHrYJZa8zxx+l++1?=
 =?us-ascii?Q?7Y6d1UCWe5QvN7P9kFhY5otgGPUNSd2C+MLVBC804l2/7d8Zov1IjeSyIeC/?=
 =?us-ascii?Q?Ip5Egy+S/7XYFyh678Pq63RMFrV0tHmLBAmxB1lkSvcnL3Q4kySDmvi/ibFp?=
 =?us-ascii?Q?45AB+UhGW4bkEx9zrhqDaY26Ycmr+ByLhP74bWP9RNlZ5x+tWHH+vjEyh7gT?=
 =?us-ascii?Q?dRGvf/5ANeOUHg5C0wz9/hv4yYJU1EUVuP2o9HdU/CyvF9PDr/ovCtp894RC?=
 =?us-ascii?Q?DL1Ov6i7FjCTKIE7QvQb75huYaiVVHWiIszVokZgRfSXoRSPNxqd0yUwPrCI?=
 =?us-ascii?Q?eXU9O1NMGit2/ab+zp1ku9vz7L4iBmetzh1Q1nh3w4azapL/Y939PcyA5mhc?=
 =?us-ascii?Q?TLvSRcXW0EpAqAKcmYswzU1UZPJuTgZErXyytLQO9WMMzM/HVP/LLwkon0yr?=
 =?us-ascii?Q?RpOkBLF2l1uAC4IhFOfNkE7B+fvb5gIJz3cgxDPTIW3tAFRmJoch9IbPRqOR?=
 =?us-ascii?Q?SGgoKLey4TOokDMPGp6knB6Sb26/R7cGcuW21TFPE14t3wlXpM+sXkMC3zEe?=
 =?us-ascii?Q?REIevgukR+Ij5ojFBwRJgGOU1+ra+VABCxUknynn0GHfOc/q5F4yhI8hGuFR?=
 =?us-ascii?Q?0cdaMzasZp0qt+dMFbJwudph1YvWkGKOREpbKP4FMUAJ1cSWReDf?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9f9d3441-c71d-45aa-3850-08df547baf39
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:03:50.9561
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3CoHMY6r/GC7pHFqvfJ5nFFmt1bF3kYHe9mcpB8v/6hL+Xl0Kx0z2/3xyKAVLwWJnlJB9bIDPCozWH//CPMFwTinQfLK73StwTNJ259zsrAHLgPwVKdpZyEVdWO2OqOB
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV4PR04MB509178

On Mon, Dec 07, 2026 at 04:59:12PM +0800, Wang Haoran wrote:
> ls1x_dma_issue_pending() calls list_first_entry() on desc->lli_list, which
> can be empty and returns a wild pointer instead of NULL.
>
> Use list_first_entry_or_null() and skip the transfer when the list is
> empty.
>
> Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
> Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/loongson/loongson1-apb-dma.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
> index d24331292d49..b0cf307631d4 100644
> --- a/drivers/dma/loongson/loongson1-apb-dma.c
> +++ b/drivers/dma/loongson/loongson1-apb-dma.c
> @@ -476,8 +476,11 @@ static void ls1x_dma_issue_pending(struct dma_chan *dchan)
>  			struct ls1x_dma_desc *desc = to_ls1x_dma_desc(vd);
>  			struct ls1x_dma_lli *lli;
>
> -			lli = list_first_entry(&desc->lli_list,
> -					       struct ls1x_dma_lli, node);
> +			lli = list_first_entry_or_null(&desc->lli_list,
> +						       struct ls1x_dma_lli, node);
> +			if (!lli)
> +				return;
> +
>  			ls1x_dma_start(chan, &lli->phys);
>  		}
>  	}
