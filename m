Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.36
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798565938;
	b=AdTQhVTgwwTt58DQKO4lkMeuhOMNImOjOwJsSi/qnqFEEegYWx4Jih+liYtuR+d8iP04
	 duJZVJXJOyn8CMGuFkauP18V4p38jwNwQ6aesJdvJAIsbDyuu6P2DIYDXYSq9OmYqMkJA
	 1Na/LZD3nNwVpWNh2yR1VBzcTbVQVRjhVlB/q5aP8kzC8M76pWoWcwjU+T0RFFGtbehNd
	 99L1iDdpXRDbGrShsBiCnWMCGuH2B5b+8xwaJPur0d41HGt0lL6h3YoPjzVmSHMrK8EGI
	 vr3Dr5b0SW+YNbdTE2fgrRndEAfRYRH2eHREZHT993TZWT6h30uuV1OvLaymui8zE3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798565938;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=TwFqrG+lqomlGy7v7LwTkXCQO5xmUOgh4KJoxjmaD6U=;
	b=oJO7FhAnYNVRhku6SZftpeX5U7cPbFxod/Y2uhu05UFyMLPhnMHD77TQ35BJ+WzuYKMb
	 vTTauHuP2wbC10flNloE74u6GW6TRMxrkZW/Y1bef5lrS/pxtGRjL56MZjelZBu2aYNhS
	 mBSENZ6tyGyhs/Gnqab5SA1cnQdM+l2cExvxLoriMz5WR/yo9wxTXTmKZL5vC4DRiApvs
	 FQPS1IKk0Y6WYix3SNdN0Ow+lqGS3SBUQcx1FAxcnKwXrrU+fxsROpDpcrWGPvjiAOmR0
	 dDsX6iflp7v4p3GpcwavJt/YO8tHJT9w8nhHXSC1y9ZoUuLAzlHyqnzU63WR3bqYmCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LHvz9FjA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.194.36
Received: from SN4PR0501CU005.outbound.protection.outlook.com (mail-southcentralusazon11011036.outbound.protection.outlook.com [40.93.194.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBBF606A31F;
	Tue, 29 Dec 2026 17:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DBBF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=LHvz9FjA
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fZdX9P+61dar0r5Fk/fPKesd85unuadnqCncF2VNEH2GS15zdTJ2HaDQL3EDFzNTcCyOua3EVBWFsWmWEbOOWXZyRgXlwdKUF6lz3A4BAoSpfQyb3xXJkZwSugZcAwg6XS4R9Gdb84HzgszbguXAHRMXyBtxH7JKa48zSBTzGBe6JpUPyy54nsC/Mm4Jb+/nu47NetDy+MYoxQdYskCSYTbukV9QO4pma8Y7P8HUrCrdAZYr+Um6GyaASFTAOqN6YbcQUHG+hR/nXChOZkzdvH6iUbB/4SuophV7ym5XKsejAEci/koBbAC2MyoyNsnxSEpXVvSNzskNiivpYsclHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TwFqrG+lqomlGy7v7LwTkXCQO5xmUOgh4KJoxjmaD6U=;
 b=TDyfsd98U5hdxVIT/dlny9KoSzLLWKCXX4kb3z7ea6uPoM0fO0Z+AWLfxd472fnE4y+VkoUCw8uy+DnWMJpbdihnsb3Z9PAd8i29Nb3/U/5VZPLKDhSrIATwHfxZVZK8SQ1Zgg72AKUcnRHbwh5ZDy5oOWg4mbfXC28XN1UHqtRL1Bf2Hxue+HRX+vGn2/ekMb0Re6DB1MauVlKAzHtNSJxRn9CmfzkkonbBfcJaTADjkswLBPFFe/k/nmuK2cQwrAG2std4DOQBT9LvLeVm5WwYJECFJ5qJTUZzKHVcT8XemFVaQISQye24RplV0MHKVQSPWsr/7srz4L0r0ehUwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=TwFqrG+lqomlGy7v7LwTkXCQO5xmUOgh4KJoxjmaD6U=;
 b=LHvz9FjAIkPE+ULkFjmb6nYMNj4eGGCimj9cLioS92EuAzfncpQvMoggxRTz+h1tYgnscLjOGKGl5zNyivyGI9LpWJTcIuLyjiQr1K8bQncScmpvJfieKiMUvuRDD6kpuNW2ynwxyBGiffgKMWv5rv+S3wsHBYIOtnYPMDc8dRNPXSafWNm597kzG8i0q79zZEPIG9qqWuUv0rr2H4OrpRya6oMmohK/i5lbdI8kV2Es62IgHFZzNaKdJif+vZuqyMWRbOal/87OnKmLxE9cHM1Po3px0creysCspHujE/h2JVF4q3uv9sC85DwdqBIzmlxX0I7MpqHRJTYc8/XqxQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5)
 by MN2PR12MB4455.namprd12.prod.outlook.com (2603:10b6:208:265::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 17:38:54 +0000
Received: from BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4]) by BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4%7]) with mapi id 15.21.0755.011; Tue, 29 Dec 2026
 17:38:54 +0000
Date: Tue, 29 Dec 2026 12:38:53 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Florian Fainelli <f.fainelli@gmail.com>
Cc: linux-mips@vger.kernel.org, kaloz@openwrt.org,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	open list <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH] MIPS: Speed up the IRQ-masked bitops fallback
Message-ID: <azPwLddZW9KYJLPc@yury>
References: <20261217191531.1298617-1-f.fainelli@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217191531.1298617-1-f.fainelli@gmail.com>
X-ClientProxiedBy: BN9PR03CA0540.namprd03.prod.outlook.com
 (2603:10b6:408:131::35) To BL1PR12MB5705.namprd12.prod.outlook.com
 (2603:10b6:208:384::5)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5705:EE_|MN2PR12MB4455:EE_
X-MS-Office365-Filtering-Correlation-Id: 5d965f25-6aa3-4f42-4957-08df65d29c09
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|261223233116899003|366016|1800799024|23010399003|11063799006|56012099006|6133799003|22082099003|18002099003|261028144727099003|261026121527099003|261026130827099003|261026140227099003|261022075727099003|261026135527099003|261021133027099003|261022115727099003|261021130227099003|261022113327099003|261021135927099003|261021123027099003|261009223027099003|261102130727099003|261102123227099003|261021121427099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	p7x/tLXl2vFSDbtMsACApBljh4GoUCWdVIxUBtHrYsXfI5wlhbdd6E0Ws/u0AHX0+1isz4WBkoU91wDbdL9fMQMC8uY/+ULGYraf8LmIYKlkrj+zt3y42FaEVyAEbx0UOVp0Ewt8swbJjtR6oJJXbZ6INtYCED+Df2w9ESTPHi8ZnrKjXRHXqqyLF0bx8XW0vJoUuh7XGCTqJ6P82Eh+l44pIodGU6pbU7nzV8P58hkCrWttRkXhO1L0abndUux9qUDl6m2msmyPY0Qet77yKROxUWFtTw1xZyMXOPSnliSzhqGzyShQgV3LjzsqaG9FLJrh3LDe/diUTxFNMnqsIRXc8jEmWJXXy1tH4W78CkaT/hQxPPclbeRekprx13YljgljhgCUKdbCBOV3D0G7V761Q5BJuv1VG2n5FgX60AVP8iYelKe3QNMchB4PrAghsTAGJgATR9jytVaVoFYrMNIX10n2ViwucSOF4ECXuAE9m9YATe2VA/dwmjyJRSS0y9N9nem8b1EyzE74GKZ9iuAUDMsiqo1F++AALHVSCFtSkST7VQ4ifL8ZXNmAlQEmI5uKXs+4/VhgjFskn08gI2z2tm/oRV6x5p3y6u6wCqikGf2b3adriVtK6M0sgCjD+nEvzPB8/mx0HR/XFIU+GGNLXNpIkEi7F/4SH7K9tGE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5705.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(261223233116899003)(366016)(1800799024)(23010399003)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261026121527099003)(261026130827099003)(261026140227099003)(261022075727099003)(261026135527099003)(261021133027099003)(261022115727099003)(261021130227099003)(261022113327099003)(261021135927099003)(261021123027099003)(261009223027099003)(261102130727099003)(261102123227099003)(261021121427099003)(261022105027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KGq67CLqOTNlL2+Eerii5wu77cFucOnJFxmzNIu5m1kr5Tn3Bc4Oop6yOCQf?=
 =?us-ascii?Q?EHFDNuSS+pjLjLz3JC6bNjqhOb6ZnMVBYvwZ2wzMHAwHkQ1ACj3D0jVqXvdF?=
 =?us-ascii?Q?PNVh2ky7J5QDhrOM1WgFeFvpPuhjQa3ZiSsBTPg3Y/W8f5SrfvjGPnSaePPH?=
 =?us-ascii?Q?V+8wFH12fMWajs+8R1JesTQr6kOnpaH65Fo3KjIQ7kpjPjrbTfnR6ssdo6en?=
 =?us-ascii?Q?15o2kNQBSROZzJi2gwkadCJSnmiVzf6ui+A2qE5TBTevfFthGsg0Qm0lpnte?=
 =?us-ascii?Q?8ZTT/19k1eGlM2KLe1qOAzOGgJEgNfJXqsbtWIjKPlRSBgCELmDcxJgFreK4?=
 =?us-ascii?Q?R07PXaWGjmUpw3sctnfLoeieuDnwiN4KxI2Iuay5DW6fHZ/J8B5GPsjyonBs?=
 =?us-ascii?Q?QLItygFS08BJJh/ukXwtPabbmpSlq8svCaBQtcdyBH8CY8LgF+ERxEb99GRb?=
 =?us-ascii?Q?nZ25UxsXmBQb6X+wgN6FxHt+v2c1mvCeJV96ZEdhBhStlsk+DX3yUyzRrWsj?=
 =?us-ascii?Q?LiE2uuzKbh8xvMvE2xh+R0xJ8IbmFI5+W5KE4SaWiL5JnYSZYxHYI2euqIhl?=
 =?us-ascii?Q?OwA5mI359T83AwKaJjWrWlqjbdOblRswpo9hfcqbN8g+qs/08o0RrkZXioF7?=
 =?us-ascii?Q?COtFqcNBFMdZCWa7ExsqzmTgQJzZaM+a40Goy4EV4CRicZgQ/FWDkIWXBp7Q?=
 =?us-ascii?Q?Inlx4Qt93yYPg0kn3SKnLHdTydIg++zP6slah9755SxZzx7un33CG/SfIzdG?=
 =?us-ascii?Q?Pu2VJ91rj80qiddpZRHKWElt4OCtUs4VtPehvhmhOMsOD6hz4onARsxYnHjs?=
 =?us-ascii?Q?/a25T5Hmt/rmo7f2wbAo6Qc1xDeIv6LVnPTApS1smdTP05UKfj5wRlSD5iUs?=
 =?us-ascii?Q?HGifxUp1UH5ZUqREDaRwBNObUllq40t/Jj5nvozzoNLBlHqpVO3jerCxkuXG?=
 =?us-ascii?Q?JVEw2Z6Urbux6Mftx8zSm3zT+tQub7dtPsJDnZjQCm28hC2mzpb8xHUwp66x?=
 =?us-ascii?Q?s45x2tEEDYo7+rGMBDYaijVPQmybKK93bYpIIDzaunYsHEfFimLxCiMu4IRg?=
 =?us-ascii?Q?6u0ru+inejZPFMGwCeYSJfac/V6aNiD4CoeH48CkRWH0gZ6TzhKbtUx9hlK1?=
 =?us-ascii?Q?N7SeGy0wVCgtjt9zBZ7QMRD4lg44DY1fMfIsnWOa33LgzKOOz/oWZlbKgzDI?=
 =?us-ascii?Q?NO+FthVCPLMymPUdbrrx6RtzKY+9Whz9AJDp1voC8g3FMFvZxnHMnF8qDtRQ?=
 =?us-ascii?Q?BDHd7GHoUYu8LldD6wqxkR0FE2XYjJMEHgzOw8Sc0joOrN+IJ0/WuEpF98fa?=
 =?us-ascii?Q?PSbyd+LP9O5G/iGIrrdP1nuQzPibLO8C7AbvPeaBEn9/PQh1xqbSSU00UskI?=
 =?us-ascii?Q?jfGakuUfjtiQsxK7DT7xdjsnvHMVw+PLcWgNKMohvIVQ6VaYT8HXT+eVf5qn?=
 =?us-ascii?Q?I769dnd0j3gk7cTeHZ5lF8+VvEYJK2hj+vGV+b3HS0AC4WDpclcaU7BU5R4v?=
 =?us-ascii?Q?OUmn8e3Zl1ijW0ugXjhb4XzWm77tICkACjB46XaJoDIXbV3o8+mhbUv6maMj?=
 =?us-ascii?Q?BKRCiVNlRSO8jTHJHkOK69sxEeSc3SJqDXAzVs3Enx4DfwCImBhXr4FZBTj8?=
 =?us-ascii?Q?KGh/bHYBR9HugPrnehoI0opjw67TL0I2M7el8x4706XQ8h29hcG06sa7HF1a?=
 =?us-ascii?Q?TdGOintjaCfXSccKQkpi9TZcxyh/iU67X8gBUy+tWaKTiFe8QgRuMUm91x4g?=
 =?us-ascii?Q?UUW6QTB+0g=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5d965f25-6aa3-4f42-4957-08df65d29c09
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 17:38:54.7443
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6dRLIC20HkuOI4Cxe0wOMUvYeuSO1b4dwO2e97NusIGewI230juBu1eXod5/IOXUsbFoBqPhLlflmD70Ck23Ig==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4455

On Thu, Dec 17, 2026 at 11:15:24AM -0800, Florian Fainelli wrote:
> Without LL/SC, the MIPS test-and-modify bitops read the same volatile
> word twice. Use generic non-atomic bitops under the existing IRQ
> protection to test and update the word with a single load.
> 
> Only the read-modify-write needs IRQ protection. Compute the target
> word address (addr) and bit offset (nr) before raw_local_irq_save()
> so the compiler can keep this work outside the critical section
> whenever possible and shorten the time spent with IRQs disabled.
> 
> Move the fallbacks into mips-atomic.c so the compiler can inline the
> IRQ save and restore helpers. On the 64-bit Cobalt Qube 2 build,
> GCC 15.3 eliminates two calls per operation.
> 
> A kernel initcall timed the old and new fallbacks directly with
> ktime_get_ns() in the same boot, rotating the order each round.
> After a warm-up, it ran 12 rounds of 50,000 iterations per sequence
> on a private two-word bitmap. Times are medians in ns per sequence.
> The first sequence runs test-and-set-lock, test-and-change and
> test-and-clear.
> 
>                     Test and modify         Set, change, clear
> Kernel              Old     New  Change       Old     New  Change
> Qube 2 64-bit    795.41  498.66 -37.31%    674.82  473.91 -29.77%
> Qube 2 32-bit    766.13  494.55 -35.45%    656.90  446.20 -32.08%
> SiByte 64-bit    172.89  146.58 -15.22%    154.06  136.58 -11.35%
> SiByte 32-bit    172.84  150.34 -13.02%    154.06  136.57 -11.35%
> MTX-1            508.42  449.22 -11.64%    453.49  414.43  -8.61%
> CI20             143.31  140.84  -1.72%    130.61  130.75  +0.11%
> 
> QEMU MIPS32r2   1208.91 1159.32  -4.10%   1044.84 1044.82   0.00%
> QEMU MIPS64r2   1234.29 1186.25  -3.89%   1120.65 1088.65  -2.86%
> QEMU Nevada     2528.48 1648.08 -34.82%   2169.38 1500.05 -30.85%
> 
> Only the 64-bit Qube 2 kernel normally uses this fallback among the
> boards tested. The others use LL/SC, which is unchanged. The CI20
> set/change/clear difference is within run-to-run variation.
> QEMU timings use virtual time (-icount). The Nevada kernel ran on
> an emulated 24Kf.

Can you submit that test as well? We've got lib/test_bitops.c, but it
only benchmarks fns(). Would be nice to add your tests in there.

> Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
> ---
>  arch/mips/include/asm/bitops.h |   5 +-
>  arch/mips/lib/Makefile         |   2 +-
>  arch/mips/lib/bitops.c         | 162 ---------------------------------
>  arch/mips/lib/mips-atomic.c    | 144 ++++++++++++++++++++++++++++-
>  4 files changed, 144 insertions(+), 169 deletions(-)
>  delete mode 100644 arch/mips/lib/bitops.c
> 
> diff --git a/arch/mips/include/asm/bitops.h b/arch/mips/include/asm/bitops.h
> index 42f88452c920..c3e54e93fd3d 100644
> --- a/arch/mips/include/asm/bitops.h
> +++ b/arch/mips/include/asm/bitops.h
> @@ -60,10 +60,7 @@
>  	__orig;							\
>  })
>  
> -/*
> - * These are the "slower" versions of the functions and are in bitops.c.
> - * These functions call raw_local_irq_{save,restore}().
> - */
> +/* IRQ-masked fallbacks for CPUs without usable LL/SC. */
>  void __mips_set_bit(unsigned long nr, volatile unsigned long *addr);
>  void __mips_clear_bit(unsigned long nr, volatile unsigned long *addr);
>  void __mips_change_bit(unsigned long nr, volatile unsigned long *addr);
> diff --git a/arch/mips/lib/Makefile b/arch/mips/lib/Makefile
> index 5d5b993cbc2b..03f21ebb3b8b 100644
> --- a/arch/mips/lib/Makefile
> +++ b/arch/mips/lib/Makefile
> @@ -3,7 +3,7 @@
>  # Makefile for MIPS-specific library files..
>  #
>  
> -lib-y	+= bitops.o csum_partial.o delay.o memcpy.o memset.o \
> +lib-y	+= csum_partial.o delay.o memcpy.o memset.o \
>  	   mips-atomic.o strncpy_user.o \
>  	   strnlen_user.o uncached.o
>  
> diff --git a/arch/mips/lib/bitops.c b/arch/mips/lib/bitops.c
> deleted file mode 100644
> index 00aee98e9d54..000000000000
> --- a/arch/mips/lib/bitops.c
> +++ /dev/null
> @@ -1,162 +0,0 @@
> -/*
> - * This file is subject to the terms and conditions of the GNU General Public
> - * License.  See the file "COPYING" in the main directory of this archive
> - * for more details.
> - *
> - * Copyright (c) 1994-1997, 99, 2000, 06, 07 Ralf Baechle (ralf@linux-mips.org)
> - * Copyright (c) 1999, 2000  Silicon Graphics, Inc.
> - */
> -#include <linux/bitops.h>
> -#include <linux/bits.h>
> -#include <linux/irqflags.h>
> -#include <linux/export.h>
> -
> -
> -/**
> - * __mips_set_bit - Atomically set a bit in memory.  This is called by
> - * set_bit() if it cannot find a faster solution.
> - * @nr: the bit to set
> - * @addr: the address to start counting from
> - */
> -void __mips_set_bit(unsigned long nr, volatile unsigned long *addr)
> -{
> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
> -	unsigned int bit = nr % BITS_PER_LONG;
> -	unsigned long mask;
> -	unsigned long flags;
> -
> -	mask = 1UL << bit;
> -	raw_local_irq_save(flags);
> -	*a |= mask;
> -	raw_local_irq_restore(flags);
> -}
> -EXPORT_SYMBOL(__mips_set_bit);
> -
> -
> -/**
> - * __mips_clear_bit - Clears a bit in memory.  This is called by clear_bit() if
> - * it cannot find a faster solution.
> - * @nr: Bit to clear
> - * @addr: Address to start counting from
> - */
> -void __mips_clear_bit(unsigned long nr, volatile unsigned long *addr)
> -{
> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
> -	unsigned int bit = nr % BITS_PER_LONG;
> -	unsigned long mask;
> -	unsigned long flags;
> -
> -	mask = 1UL << bit;
> -	raw_local_irq_save(flags);
> -	*a &= ~mask;
> -	raw_local_irq_restore(flags);
> -}
> -EXPORT_SYMBOL(__mips_clear_bit);
> -
> -
> -/**
> - * __mips_change_bit - Toggle a bit in memory.	This is called by change_bit()
> - * if it cannot find a faster solution.
> - * @nr: Bit to change
> - * @addr: Address to start counting from
> - */
> -void __mips_change_bit(unsigned long nr, volatile unsigned long *addr)
> -{
> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
> -	unsigned int bit = nr % BITS_PER_LONG;
> -	unsigned long mask;
> -	unsigned long flags;
> -
> -	mask = 1UL << bit;
> -	raw_local_irq_save(flags);
> -	*a ^= mask;
> -	raw_local_irq_restore(flags);
> -}
> -EXPORT_SYMBOL(__mips_change_bit);
> -
> -
> -/**
> - * __mips_test_and_set_bit_lock - Set a bit and return its old value.  This is
> - * called by test_and_set_bit_lock() if it cannot find a faster solution.
> - * @nr: Bit to set
> - * @addr: Address to count from
> - */
> -int __mips_test_and_set_bit_lock(unsigned long nr,
> -				 volatile unsigned long *addr)
> -{
> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
> -	unsigned int bit = nr % BITS_PER_LONG;
> -	unsigned long mask;
> -	unsigned long flags;
> -	int res;
> -
> -	mask = 1UL << bit;
> -	raw_local_irq_save(flags);
> -	res = (mask & *a) != 0;
> -	*a |= mask;
> -	raw_local_irq_restore(flags);
> -	return res;
> -}
> -EXPORT_SYMBOL(__mips_test_and_set_bit_lock);
> -
> -
> -/**
> - * __mips_test_and_clear_bit - Clear a bit and return its old value.  This is
> - * called by test_and_clear_bit() if it cannot find a faster solution.
> - * @nr: Bit to clear
> - * @addr: Address to count from
> - */
> -int __mips_test_and_clear_bit(unsigned long nr, volatile unsigned long *addr)
> -{
> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
> -	unsigned int bit = nr % BITS_PER_LONG;
> -	unsigned long mask;
> -	unsigned long flags;
> -	int res;
> -
> -	mask = 1UL << bit;
> -	raw_local_irq_save(flags);
> -	res = (mask & *a) != 0;
> -	*a &= ~mask;
> -	raw_local_irq_restore(flags);
> -	return res;
> -}
> -EXPORT_SYMBOL(__mips_test_and_clear_bit);
> -
> -
> -/**
> - * __mips_test_and_change_bit - Change a bit and return its old value.	This is
> - * called by test_and_change_bit() if it cannot find a faster solution.
> - * @nr: Bit to change
> - * @addr: Address to count from
> - */
> -int __mips_test_and_change_bit(unsigned long nr, volatile unsigned long *addr)
> -{
> -	volatile unsigned long *a = &addr[BIT_WORD(nr)];
> -	unsigned int bit = nr % BITS_PER_LONG;
> -	unsigned long mask;
> -	unsigned long flags;
> -	int res;
> -
> -	mask = 1UL << bit;
> -	raw_local_irq_save(flags);
> -	res = (mask & *a) != 0;
> -	*a ^= mask;
> -	raw_local_irq_restore(flags);
> -	return res;
> -}
> -EXPORT_SYMBOL(__mips_test_and_change_bit);
> -
> -bool __mips_xor_is_negative_byte(unsigned long mask,
> -		volatile unsigned long *addr)
> -{
> -	unsigned long flags;
> -	unsigned long data;
> -
> -	raw_local_irq_save(flags);
> -	data = *addr;
> -	*addr = data ^ mask;
> -	raw_local_irq_restore(flags);
> -
> -	return (data & BIT(7)) != 0;
> -}
> diff --git a/arch/mips/lib/mips-atomic.c b/arch/mips/lib/mips-atomic.c
> index a9b72eacfc0b..d68e8afe04ab 100644
> --- a/arch/mips/lib/mips-atomic.c
> +++ b/arch/mips/lib/mips-atomic.c
> @@ -3,14 +3,16 @@
>   * License.  See the file "COPYING" in the main directory of this archive
>   * for more details.
>   *
> - * Copyright (C) 1994, 95, 96, 97, 98, 99, 2003 by Ralf Baechle
> + * Copyright (C) 1994-2000, 2003, 2006, 2007 Ralf Baechle (ralf@linux-mips.org)
>   * Copyright (C) 1996 by Paul M. Antoine
> - * Copyright (C) 1999 Silicon Graphics
> + * Copyright (C) 1999, 2000 Silicon Graphics, Inc.
>   * Copyright (C) 2000 MIPS Technologies, Inc.

Not sure about this copyright section. But at least, please add Ralf
in CC for it.

>   */
>  #include <asm/irqflags.h>
>  #include <asm/hazards.h>
> +#include <linux/bitops.h>
>  #include <linux/compiler.h>
> +#include <linux/irqflags.h>
>  #include <linux/preempt.h>
>  #include <linux/export.h>
>  #include <linux/stringify.h>
> @@ -111,3 +113,141 @@ notrace void arch_local_irq_restore(unsigned long flags)
>  EXPORT_SYMBOL(arch_local_irq_restore);
>  
>  #endif /* !CONFIG_CPU_HAS_DIEI */
> +
> +/*
> + * Keep the non-LL/SC bit operations here so the compiler can inline the
> + * IRQ helpers above. Split the bit number before masking interrupts to
> + * keep the word address calculation out of the critical section.
> + */
> +
> +/**
> + * __mips_set_bit - Atomically set a bit in memory.  This is called by
> + * set_bit() if it cannot find a faster solution.
> + * @nr: the bit to set
> + * @addr: the address to start counting from
> + */
> +void __mips_set_bit(unsigned long nr, volatile unsigned long *addr)
> +{
> +	unsigned long flags;
> +
> +	addr += BIT_WORD(nr);
> +	nr %= BITS_PER_LONG;

set_bit() already does this math, so you don't have to. With that, this
function may be as simple as:

 DEFINE_LOCK_GUARD_0(raw_irqsave,
 		    raw_local_irq_save(_T->flags),
 		    raw_local_irq_restore(_T->flags),
 		    unsigned long flags)
 
 void __mips_set_bit(unsigned long nr, volatile unsigned long *addr)
 {
 	guard(raw_irqsave)();
 	__set_bit(nr, addr);
 }

And with that, maybe it's worth to inline those 2 lines straight into
set_bit(), and get rid of the outline calls entirely? That would need
to have inline versions of arch_local_irq_save(), though, to keep your
optimization alive. But it might worth it for ops like set_bit()...

Thanks,
Yury

> +	raw_local_irq_save(flags);
> +	__set_bit(nr, addr);
> +	raw_local_irq_restore(flags);
> +}
> +EXPORT_SYMBOL(__mips_set_bit);
> +
> +/**
> + * __mips_clear_bit - Clears a bit in memory.  This is called by clear_bit() if
> + * it cannot find a faster solution.
> + * @nr: Bit to clear
> + * @addr: Address to start counting from
> + */
> +void __mips_clear_bit(unsigned long nr, volatile unsigned long *addr)
> +{
> +	unsigned long flags;
> +
> +	addr += BIT_WORD(nr);
> +	nr %= BITS_PER_LONG;
> +	raw_local_irq_save(flags);
> +	__clear_bit(nr, addr);
> +	raw_local_irq_restore(flags);
> +}
> +EXPORT_SYMBOL(__mips_clear_bit);
> +
> +/**
> + * __mips_change_bit - Toggle a bit in memory. This is called by change_bit()
> + * if it cannot find a faster solution.
> + * @nr: Bit to change
> + * @addr: Address to start counting from
> + */
> +void __mips_change_bit(unsigned long nr, volatile unsigned long *addr)
> +{
> +	unsigned long flags;
> +
> +	addr += BIT_WORD(nr);
> +	nr %= BITS_PER_LONG;
> +	raw_local_irq_save(flags);
> +	__change_bit(nr, addr);
> +	raw_local_irq_restore(flags);
> +}
> +EXPORT_SYMBOL(__mips_change_bit);
> +
> +/**
> + * __mips_test_and_set_bit_lock - Set a bit and return its old value.  This is
> + * called by test_and_set_bit_lock() if it cannot find a faster solution.
> + * @nr: Bit to set
> + * @addr: Address to count from
> + */
> +int __mips_test_and_set_bit_lock(unsigned long nr,
> +				 volatile unsigned long *addr)
> +{
> +	unsigned long flags;
> +	int res;
> +
> +	addr += BIT_WORD(nr);
> +	nr %= BITS_PER_LONG;
> +	raw_local_irq_save(flags);
> +	res = __test_and_set_bit(nr, addr);
> +	raw_local_irq_restore(flags);
> +
> +	return res;
> +}
> +EXPORT_SYMBOL(__mips_test_and_set_bit_lock);
> +
> +/**
> + * __mips_test_and_clear_bit - Clear a bit and return its old value.  This is
> + * called by test_and_clear_bit() if it cannot find a faster solution.
> + * @nr: Bit to clear
> + * @addr: Address to count from
> + */
> +int __mips_test_and_clear_bit(unsigned long nr, volatile unsigned long *addr)
> +{
> +	unsigned long flags;
> +	int res;
> +
> +	addr += BIT_WORD(nr);
> +	nr %= BITS_PER_LONG;
> +	raw_local_irq_save(flags);
> +	res = __test_and_clear_bit(nr, addr);
> +	raw_local_irq_restore(flags);
> +
> +	return res;
> +}
> +EXPORT_SYMBOL(__mips_test_and_clear_bit);
> +
> +/**
> + * __mips_test_and_change_bit - Change a bit and return its old value. This is
> + * called by test_and_change_bit() if it cannot find a faster solution.
> + * @nr: Bit to change
> + * @addr: Address to count from
> + */
> +int __mips_test_and_change_bit(unsigned long nr, volatile unsigned long *addr)
> +{
> +	unsigned long flags;
> +	int res;
> +
> +	addr += BIT_WORD(nr);
> +	nr %= BITS_PER_LONG;
> +	raw_local_irq_save(flags);
> +	res = __test_and_change_bit(nr, addr);
> +	raw_local_irq_restore(flags);
> +
> +	return res;
> +}
> +EXPORT_SYMBOL(__mips_test_and_change_bit);
> +
> +bool __mips_xor_is_negative_byte(unsigned long mask,
> +				 volatile unsigned long *addr)
> +{
> +	unsigned long flags;
> +	unsigned long data;
> +
> +	raw_local_irq_save(flags);
> +	data = *addr;
> +	*addr = data ^ mask;
> +	raw_local_irq_restore(flags);
> +
> +	return (data & BIT(7)) != 0;
> +}
> 
> base-commit: 6db33d71bbb2f4c6e379c2291ae7640bf58ef09a
