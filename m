Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.56
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796659229;
	b=QTJeas01Xk4+VhODQcYsZQSkz+GcCDgupdpiWH/gOselaRUqbSs2z9dDeWDmCRuv0pHb
	 6ar750LCndByCsDXLNxR/I2SA4ruDuRAz4rr8Ly1J6OqRL3GWs4fIM4huHhRxFoQ1c0gI
	 dcjoEWrGWPB6TknwKOonWzE3va1C6IOi57Kw9y8iHrKVXQmdbfMqUX65p85T7vGAWX084
	 d0JnDPh/6kOx0xt33JFGQP7BxlxppvwhMX6ZJgKWUuwTdPBNMCEQHmd8SDNQVatxp/rV+
	 3MJw/MExmi1quxrU8Sp0oMIrk1dqhdCALBRsYyJ0q3y6ACXZCusodVfTfcsjXSH3hwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659229;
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
	bh=X87piYnk/V1VwBLMLI41JQNVOVYldecwAkABSLwK5bc=;
	b=p4HPERBs7qVTmdRCcGiL52qZKU5uutnjELIy4sYiKE9SdulRx0uxJ0KKQjGHumz+I56l
	 SCWEhK1J3yO5sLM7uo06xC/u92UznN1VCMpfXfXJjznDfxe75xjBZTV3cYn9dFKiep4uU
	 KkyBoi7sD/1xamTOP56MzSfG9F5nZ0zTRMSK1UUHmC22aJ7SH8OH3hhTkY7uvYKHa3Lyj
	 zCqQgd/pNayDnvo/PNCQ6XtsKLnR24NZNYpt7JTQBl4JHAz5nAwr5H8yBHPZ9Z3Ntw3ow
	 Dff6U2hfxU2CDSXkZ9LQaKrHgfjIilbfuaexDsW+YK8S3r8lYzC/78lPj2iaBDvqfjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aLhbpNTm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.56
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013056.outbound.protection.outlook.com [40.107.159.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259D4606A31D;
	Mon,  7 Dec 2026 16:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aLhbpNTm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AvcbVYCrw++NBI1DCMmt/EOhBJ1J/FhDGihiRGIPTDaOzN+NwbGoPcOz5fOA7B/tMQ/P6ecRJHq7EOBkth4cw+K+M/tbeP73YZ02p280/Okr5NmHwU3o3Nte+uvECuc3N+9OmFfnjbychsrLSIgYOnzFo1g19AwmvJO5haLmt7C8SISq/0K9wt/ndGyrIawMFhqvrqstwjc+bAttyLzIszfwsMISBM9sEQ20YKQc3fCWJRqBPTq3/oTE2vjiJXC794NYLxFcGHRN5Gz+TjW4NhHW0aFoGX+nGoupOjWFlsAbpogQImYjnJUUSqj7h2Nxsbq1arHkplXoZDUTQodzew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=X87piYnk/V1VwBLMLI41JQNVOVYldecwAkABSLwK5bc=;
 b=KPE7acqKUA+JGkqBCIf6mmrrimE9Lze/9X9JJg3a8P1uQKE9RmTY1ZAoD7g6xuWLrmcVRlCYkNfqLSVNIwqccCpUECuD1/9KCiXThtxU6djeki5IwVzb8tEg6WyiKhmtM57KDhKKdpI9rh2X9+SN/2ejot/bzE0Xl/vNoHAJUn/tHmTCI7qqbALzE8tYt6ANaZOwp0R8nNw7DQYak7aIRgeqq57oI5frZv38rK6ozbPGImutHx17VvPJD0hxsjJc74MYYm6mj9QSCzkBRVo8jXOv6C4o5QTGaOb/fVuJc0o7+vwd5xndxBteuF/7f5pOWAVTgfPsFg91BkZTKpJPRQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=X87piYnk/V1VwBLMLI41JQNVOVYldecwAkABSLwK5bc=;
 b=aLhbpNTmM33XmL0ZSmpbgDDKB/4Acl9BCHWHxOfRP1e2uZD21wxXrKXC7iSEzW9cf2zVJrSQ/1bJIpR5lR5C+497R+TMhSaqzsO4wDrUBwOqZxyGIxaOZHgDH3Qz3ekIwYLRQ/AkH8U8yuHXmr/4F2ObjQldBRq0eal7ryoTaHAW2E1XE0EXmHSdLhj9AD8NVjt13iEcPDtSp5+bPclKJSfs47k/lWVUPoOS7gvEn2sQdSg/rqoozjviHlevWjXFmgRD6XsetU4PTHOS/vSFMW/7eq0XX9LqoPO5d7jKCbVXcx5EY0WGv4ktDkC8w9xurSRc9XMTyJgkzd9liTjj3g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VE1PR04MB7423.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 16:00:25 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 16:00:25 +0000
Date: Mon, 7 Dec 2026 10:00:18 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Wang Haoran <haoranwangsec@gmail.com>
Cc: Keguang Zhang <keguang.zhang@gmail.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, linux-mips@vger.kernel.org,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] dmaengine: loongson1: reject zero-length sg requests
 in prep_slave_sg
Message-ID: <axbYEr-KBWZPRSr8@SMW015318>
References: <179664250136.7144.6299811304789215638@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179664250136.7144.6299811304789215638@gmail.com>
X-ClientProxiedBy: CPAP307CA0003.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380:3::7)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VE1PR04MB7423:EE_
X-MS-PublicTrafficType: Email
client-request-id: 790c1757-7b2d-42b5-a977-6d4b5225e5cb
request-id: dc2e4fe4-b158-44b9-01c9-08df547b34ab
X-MS-Office365-Filtering-Correlation-Id: dc2e4fe4-b158-44b9-01c9-08df547b34ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|19092799006|376014|18002099003|22082099003|10067099003|261028144727099003|56012099006|261026121527099003|261102123227099003|261026140227099003|261021121427099003|261022105027099003|261022075727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	BmKoyBooqXFWeplsHbbvXX0MqyLfpuqlH7RpV2GUhJv92AGhUcO/H96akoWPQ/qWVgY8l9PXlMM41VqdDQsfAPk2XdMnr1jQUKTNsX9iJyWwYr3zdX8QO0EbOUnB3qAtxRoYkHW5pcNtCxrShByhFZMgy6ppbNwyUZXBrAagHH6P/fjUXvD0bswTWOhNhMDSh9mI1x56Zj4xbwY+E1qdyHuqUsNmMeFS9SnSzV2OdNlZcd/AG14OsukLDm/pdWY5Xcjbe6oRAgviHDdz5WN1nYzagBhO8o+rJzl5bS599t63xhIEm7Fw8rdeZOPpku9tL9kwerWcG1yOFAteygg1YdtXN4H0lMfdtMcNkgzSWAG3/uBq/Z7l6n98c9vmpwhHf+X2Yi3KUryIeUsRm07o3ORMl0NNenYJi4A8fiqeG8GtOjWqbSAYDsUDgVzQkM6ew1T27+d4EASluE0MTH0KnUn+oh4ArcbALYERVcmIwbcuIZ+u7hkYf5ICjJa3YQNFsXRmqDjcKlFuWGYgBuhC3WrnV8uFyahGXonyLWtBrsn+7CxN10LlNOs/uuwBDXk31H7uiZM24TooJIoMy+SV4MSToq/J5aeBzEp368tQRnYtT0RzSmbA8hCXqqT+F9ui
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(19092799006)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(56012099006)(261026121527099003)(261102123227099003)(261026140227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?WP8LQWTiiO9gzuaBU9thEhDP0gNyjSE2ciC0pcPv3b2oROI8TVvFHTKoxkgA?=
 =?us-ascii?Q?YUGDsY0z3DqRfCXMjecwNUxrKcUMpj9rPMzRzxgY2W/LsRcHeJAGBbPHyUE0?=
 =?us-ascii?Q?nfQ1N9M0Mv31BynIvuhL0tmdL2xDty9EB3S46uw4OD1PgWpjhNhMDMQX+oJs?=
 =?us-ascii?Q?uuDVeoDPr+qDS3UmFvJCxYrfmN3Q7AqHXL1HrozV1ZuIVkJkWLzuw53kl0oD?=
 =?us-ascii?Q?wSd2B6w/hr/Delgbdchmv+l62lse0fewtsajnBo0/Yh3cVUMbr6A9W6GtxHS?=
 =?us-ascii?Q?CSLjolVIuTB3fs6XKXft+MVJ3R1Tonj69iEgBXK3p72ozfaAFmFZOHStggx2?=
 =?us-ascii?Q?cSu2clSIJDEDufbG82hPXTpKGmTNHgSmCTX9CW00SFM674EsONDElFwIAByI?=
 =?us-ascii?Q?RMiBaSLsI+a3rYhOMLiqG7Evn/KeQp/v3cavkk/NsSWJHHEDnW5kUzDccnkP?=
 =?us-ascii?Q?1zEpZ8IPcJsbvsf3KHKFK7r/m2VfUcgixQI/FC5M1uLGAvhUH38A3q7mt2k9?=
 =?us-ascii?Q?EoH/3mSm7B9qzn5RN8ZFMOdhcUIhVX7VtT8aopQHk5npRao+RAVVWRlBP8GB?=
 =?us-ascii?Q?tuL6JwxB/3mlUKXmtOPeWwrptm5k8jWboqMoc9hxDqaJc6/11bOxBhH9xw/O?=
 =?us-ascii?Q?vj3d4H39EAwq40dmGkF97SNKp6ufVtdUTjvNRTEf60nC9wzMMtLuJJFrxIqr?=
 =?us-ascii?Q?RrHYkgnYr0OBbWMKB8I+l+9douNIWhK8b23SlgViEYn54dhfZCV+hhoY5lii?=
 =?us-ascii?Q?3uZWR2ReNaQ19nIono8Pd4uSVRCgFfdSKEkE9AhOiffdkI7IlmQUhNmVjYwG?=
 =?us-ascii?Q?GdFUDpTDHkhcuJPowho+6uo1oBZBG16rSZ4gR8SzDj8dOTsLajyAld+vn78a?=
 =?us-ascii?Q?EGt7JdOe2FiZm8pBe/L24BYm7wMe87stLkUhEo2n0tMysjbVYt4GQjjuBSyG?=
 =?us-ascii?Q?9GqHwvjuQTkkMkw1WoKPC5nAFgbiXLvK0MFp8o/osvxY4X0AeGjdx4AVdTDe?=
 =?us-ascii?Q?4ijEdbgY0H89DQ7ptr8hldX72ywNwskWeJiqkssXQNZxRTV+eTzUSugK7UD5?=
 =?us-ascii?Q?LtLmKMG9aB7dsEFE2hak21CLb9dPwg5TmhfE+mQ/uY1TfpNv/h3E4/W3Cc/B?=
 =?us-ascii?Q?q097MG+J5Gx669/lmMw24kwU+vUWjI4vo8hxPMvAaSusWBFzXarOqf66cWBi?=
 =?us-ascii?Q?9xJGZSYEfB921hPfftNKiLYConYxBmmcIw/53qIiNv9Sr2SJHNf2fWRC1azN?=
 =?us-ascii?Q?TeeSKfUgPzmti37bXp1sKYGxiTD/+UWCo/tbi1tlVs6cGvzj7M1N3mQfdkl5?=
 =?us-ascii?Q?T10YaXXHYgt+WjmGahYVUyZCltP52sHg0XD05Ae99E4ObSXKVFa1MIzoWX1F?=
 =?us-ascii?Q?NiKzTyUGlH/Lvx1NAoYF6Mpg/XkR6ujhi2x817fbTESZqs4z+VbOv45w47wQ?=
 =?us-ascii?Q?5mYIyWQlbZqoXKa69dpxVIThvfek+EotAvUXTIP3SeybVbMZR1kr/ZcQlIFs?=
 =?us-ascii?Q?kvttrGN/P6tfnTVmwyrDg8vjn9gZ6czGwT+uYqclHOYL09Bxp1pNMogr7dcf?=
 =?us-ascii?Q?61HJ1YB2h7iTr1P2bADHofDWwVpLrXnJ147B22bYse38iRQxdDXmD0kD9qie?=
 =?us-ascii?Q?6/sZZsKnlYziju/BDXK6o3qzBbXrF4w5nDF156GiwGndPEVXCg6OcpcgibEj?=
 =?us-ascii?Q?SNeNvl8ZVFgVebiJFKNBE3he4XPnULGa/q7cx9+jppoDh/lA9m/Gs1cbX7sq?=
 =?us-ascii?Q?dnbPxGJxIoeGdzgEzW2y1Vi/ghsaqymwcSUfiMXp3H4I2JPfUEG5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc2e4fe4-b158-44b9-01c9-08df547b34ab
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 16:00:25.4469
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: pjafZ1gugnH3THvQ7/96bR6XNugWffl/9gttV9f+7nU9QxGAFvlpEUHroBj3Q7gNGcWL86dJgLJiDwQHscVu4C3EYyy/ZhJTpJKGiInbSQjqWA/QJ/sba6/4Anc7cyBN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VE1PR04MB7423

On Mon, Dec 07, 2026 at 07:21:41PM +0800, Wang Haoran wrote:
> dmaengine_prep_slave_sg() forwards an sg_len of 0 to the driver
> unmodified. ls1x_dma_prep_slave_sg() does not reject it, and
> ls1x_dma_prep_lli() then builds no LLIs (the for_each_sg() loop body
> never executes) yet still returns success, producing a descriptor with
> an empty lli_list that is queued as a valid transfer.
>
> Reject sg_len == 0 requests early. A zero-length transfer is meaningless
> anyway.
>
> This issue was found by static analysis.
>
> Fixes: e06c432312148 ("dmaengine: Loongson1: Add Loongson-1 APB DMA driver")
> Reviewed-by: Frank Li <Frank.Li@nxp.com>
> Signed-off-by: Wang Haoran <haoranwangsec@gmail.com>
> ---

Can you direct fix it at dmaengine.h to avoid fix it at every dmaengine
drivers?

Frank

> v1: https://lore.kernel.org/r/20261026115113.3359939-1-lixicaicai@gmail.com
>
> Changes in v2:
> - Split the two independent fixes into separate patches, as Frank Li
>   requested. No code change.
>
> Changes in v3:
> - Drop patch 2/2, the issue_pending() guard. Sashiko's review noted that
>   rejecting zero-length requests here already makes the empty lli_list
>   unreachable, and that the guard's early return would wedge the channel
>   by skipping ls1x_dma_start() without completing the descriptor.
>
>  drivers/dma/loongson/loongson1-apb-dma.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/drivers/dma/loongson/loongson1-apb-dma.c b/drivers/dma/loongson/loongson1-apb-dma.c
> index 10a1920ff6c2..d24331292d49 100644
> --- a/drivers/dma/loongson/loongson1-apb-dma.c
> +++ b/drivers/dma/loongson/loongson1-apb-dma.c
> @@ -297,6 +297,9 @@ ls1x_dma_prep_slave_sg(struct dma_chan *dchan, struct scatterlist *sgl,
>  	dev_dbg(dmaengine_chan_dev(dchan), "sg_len=%u flags=0x%lx dir=%s\n",
>  		sg_len, flags, dmaengine_get_direction_text(dir));
>
> +	if (!sg_len)
> +		return NULL;
> +
>  	desc = ls1x_dma_alloc_desc();
>  	if (!desc)
>  		return NULL;
