Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148086;
	b=stBY3q8bzbISrNi13t8DtV2eWPnrgzk+LT1+oRa2mHSSTxufPW3+rzmaFRN9daf/bG+L
	 x2oZZHFOwl10xI/SmMHPlbzC0OPJ9n0eN1Z0/zGjo4IYPG1FxpCP4o3ECw8lVdjbCQKbf
	 vbA+uvv7EiyIIESHK8K41iJPPj+yH7otOWegugRDgG2U2zXC1CaOG+p5EGWOy5VlY8wmS
	 PUl++c/gPlXuQeiQHeERNjsYt0CaGkRXHcf9aAX3gQc+i3uG4SA35so7NPzPueIZ36qct
	 LxWfKBOUNqVdPWtqimdt9K7z5el2EBlT8rGc/dDyXcYTFmmVJlhHp1g0OXo5sHKf8uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148086;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e0Fr1ZF/X2LkwDJ4oAoJcQgrgrWaVyDO7B4j7ZQIBhw=;
	b=z+qlid73rNbsuUs7QNG2k3xqctChNPQiXy2KmQIivyhqq/D7ZAyMY0BTCtRD4JtlnsU8
	 CxmHdSvm7bg/lExrspE8pKibj/lSmNpZ02AyGYXwPuhuOelGVObbiww1XF5etaNuWaTSZ
	 ZE+9vsJCVbkf365ac3B/2AzcNSrWq/aYPP17OmtAfCZwQ79l74OzubxCxnNZdcAgDl5mt
	 FDMqj2p0MgYQvWkq+/HuO47ABYNG2VaeCrijCJN85F7UdqvcvR1jrMixYInAlHNVcTzo/
	 VDXfhOf7Uqjq7bc5FfkcPdxpYpjucRl1QUvRUaX7pnk0WvPRwqPOsPBOfBMk7GmYnOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=P2K6WQLS;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PJ8W6cqB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3E7606A31A;
	Tue,  1 Dec 2026 18:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=P2K6WQLS;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=PJ8W6cqB
Received: from pps.filterd (m0374955.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1HaDpm1219536;
	Tue, 1 Dec 2026 11:59:51 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=e0Fr1ZF/X2LkwDJ4oAoJcQgrgrWaVyDO7B4j7ZQIB
	hw=; b=P2K6WQLS6WyZ8za7+M5YH/C75juWPD0AjCmp+saSc6tVzC642zLWgZLHb
	H/ThcNClGb3ETZFqwFq5vBrq/sTcndCNIwOeXCSFPIwpbZDbbBV79QpHBmd6y68a
	EL9+a2e9CwWNEhGjKZlwitVl5o2jjQYUZmkg6fa/uwqWebdGkb5Wn5m9G12J1sWF
	DzVF530ZDwBcvq093+78IVD4SeNJtrmRuOgxVKEfuXfdlGdgkHfu23qQajKS+bbx
	yH9jxYZcWd9wnu2gmKZtGioDJPE93Z0W7rTJMR2cUI3v7/z36x1+XFmO+XYFEmqS
	CCOjgM5UEk7VE4wXg06+3LEtf39ZA==
Received: from ch4pr04cu002.outbound.protection.outlook.com (mail-northcentralusazon11013032.outbound.protection.outlook.com [40.107.201.32])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4ja2sjr3j0-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 11:59:51 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iebeGSp8qls6jgR8k+qReZxhQRK5OKVMkW9O3SgRb8m53xqIQrICF/DYLKgWCPDMZ67Y3kcPfrBTYptCT4Vz97CUsd4HFFkSqMsBfIbsTYGqp9R5zp5+GkSqaj5n1HSjSKkd6/Fm0WdZXQfNKoDci1wRJ8jQIDoO2Pwjpfa7YDSCMvIE0AlS+x6icVa+c83oNSP5dX/rGVlE1PA625mLB+qYlj0lp6HUYbcPirmePms/xMB51lcdI7lWi9qO9TXUyG4yXgY+4l4O4yZZELxePZ6RHed22z82k/1ANznl76VQawjKTkvyD8oMb1QaF/bdU6xEkjXoeWHy1kneMUUVhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=e0Fr1ZF/X2LkwDJ4oAoJcQgrgrWaVyDO7B4j7ZQIBhw=;
 b=uIGKqOZXTb/Oax6GbgS0SE3xk70McYE09q7r2ZRsvP1/SrUKlAp/vNC96MQiFDyPewbM6f7A+RQvoavDcO9KUz3MvnSA3cCnAkVa696YFgMpAgccaICvAN/j+HYpvztsrFc5JCotO/tGm44I7Pel/A4XXYs8TT9aP2iBZrZFXqPV+DUGnb2p4c1a50rWmdRWQLnFs8MYo6r5nZgqexTT06FIXug/zrWeslJRELHb4jhNVfRm6lMJ68L/Hp10VWUZCglVxW5B5i2avf4WkpLvrkpud6X1SxiU5KRVq6wKdFvpBz97ejvR2oo1GPJSE1Mh3+CXdFf6ct+D093gHKibEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=e0Fr1ZF/X2LkwDJ4oAoJcQgrgrWaVyDO7B4j7ZQIBhw=;
 b=PJ8W6cqB+PUfWzf/5kJB3TgCBLxKwN2GgAJvV1I3bY3tSo6rVD0I9W76hbrvq6q81HBWKnMzanZjf/tlhnQRAl/BeT88nDFnmeMepQSCiESDho0kPKT1srJYfzD9gyrwbZ7qNomhC4kGaoY0CRInvnRu8uotLrKSKPjUH4mmn8s=
Received: from LV3P220CA0051.NAMP220.PROD.OUTLOOK.COM (2603:10b6:408:2c1::17)
 by MN6PR10MB8094.namprd10.prod.outlook.com (2603:10b6:208:4ee::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 17:59:47 +0000
Received: from BL6PEPF0006C3DA.namprd02.prod.outlook.com
 (2603:10b6:408:2c1:cafe::4e) by LV3P220CA0051.outlook.office365.com
 (2603:10b6:408:2c1::17) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Tue, 1
 Dec 2026 17:59:42 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 BL6PEPF0006C3DA.mail.protection.outlook.com (10.167.249.228) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Tue, 1 Dec 2026 17:59:32 +0000
Received: from DFLE207.ent.ti.com (10.64.6.65) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:58:33 -0600
Received: from DFLE207.ent.ti.com (10.64.6.65) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Tue, 1 Dec
 2026 11:58:33 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE207.ent.ti.com
 (10.64.6.65) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Tue, 1 Dec 2026 11:58:33 -0600
Received: from [10.249.32.75] ([10.249.32.75])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B1HwWqm3900257;
	Tue, 1 Dec 2026 11:58:32 -0600
Message-ID: <91e3e986-6336-464f-b59d-b68e179ecb58@ti.com>
Date: Tue, 1 Dec 2026 11:58:32 -0600
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] reset: Remove ARCH_HAS_RESET_CONTROLLER Kconfig symbol
To: Philipp Zabel <p.zabel@pengutronix.de>,
        Russell King
	<linux@armlinux.org.uk>,
        Catalin Marinas <catalin.marinas@arm.com>,
        "Will
 Deacon" <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
        "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>,
        Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
        Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
        Arnd Bergmann <arnd@arndb.de>
CC: <linux-arm-kernel@lists.infradead.org>, <linux-mips@vger.kernel.org>,
        <linux-riscv@lists.infradead.org>, <linux-kernel@vger.kernel.org>
References: <20261120174751.49247-1-afd@ti.com>
 <1edc1d929eef012db0ef006b693a027fcf3883fc.camel@pengutronix.de>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <1edc1d929eef012db0ef006b693a027fcf3883fc.camel@pengutronix.de>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BL6PEPF0006C3DA:EE_|MN6PR10MB8094:EE_
X-MS-Office365-Filtering-Correlation-Id: 0ff38f1e-2dbd-4dbc-d28d-08df4fd4da6e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|7416014|82310400026|376014|921020|56012099006|261028144727099003|10067099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info:
	uHdX5lFBkjyraWJCuSPBGw6Vh1MRt8tpHyBqF8sjIY0KCm6dgwufuC9k4OYGIqOoqwtKcpcPQ1yq/xYsM+RnUtTJibEhp1GntjRJEibV7AmO5eYdEJMGshEilsbsd0Cbn/xLGdkm8CMP9F2vcRDs1spZJJ8haAqoFr7TrX3ot3+OVd09va52n7ZcKYZL7/8Maj6SkEstSZQZ6dYijX2SPXHxw4jiw1dHAz8AKoNaEVoydk0a7F2kRmastL2jCMAlfosgl4MFp9A/NqfWesToC+7eah6NT4YK4lw76CG+ww7H8iR8MIcOtOeommoalazECJLzW06Ju/P/Ux4NwSu0Fqd1whCzKciacQ9wad6wfS+yYf19IujsnCQbr/36TtyP+nUg5ICmSj9og+cSoyhpJiCFg8tXgmDJRcHQEhnJiYeAN/XVLmsEMUFn8gg/lkz6IF6Yv0W1nPZx+bLnLimLh6umCQz6+n+nsCfXog9mGAgLuzG1b9dKrDHbwxh+8fDs9xetypQNDvjJeVR5NH20jjsYozfDVgS5YKnR7IitNL3D5Mrr3IwJwGMMZWOvonKoSjbq5lZOswA+K6nbuT7dUlVua6s8T7siErYUhqNHY/86oLU4DwM4ZVls1phjHd8eEVgPxjkUi0gIbbEGxY+bFw4+yoBsgNlkc6SoCzdpdwrj8mkHtAwOCju5b62YHNhAnv9HxPZmmESA00W9uvBaWAzfao5uVPl8t4epBFivsZOUTRmeGKks9y5NbnWkXGJJ
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(7416014)(82310400026)(376014)(921020)(56012099006)(261028144727099003)(10067099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(22082099003)(18002099003)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YuSpfqrN5pYcNyo/u3KtWkrDcB3Uh86lVMz8/7hsFhtpoOUi6s5DV7sRnM0WUFz79WAVHvaw5Y8gD32nPAm3m7fEMMF15/JfipKj0tt+pATf8Y5I0UhOgvl4xQrV2tCSPus70FMI4jYeGUZVBMczMJvHpWkU9hNBoUj5C1rs5iAZtM/yivdiGeovRuAAY15FtB8nJ8cdOlyaV4V9L70Fo17Q87IRXaQUazY5X2jCeUfreZE/T5/rhj+bd3EVturcrfSQ9xJ4bRtJ5wBt0IsyeHZGDwYS5iESdeV3XJsAZfFwlVx5T+a7HnB5cnR7SiH/rZdI0TzCSKcL6IOJC79DiB8kWk9XJTOJJ9QgCJKo55NlrOwOmrJtUd1+7KGEKxhyggdDU1FvHcSFaVUZL1O8r9+XyU8gNyKJ7dbW6t6g3yb0cSiIsu8WGFbZyCAQFLpJ
X-Exchange-RoutingPolicyChecked:
	OE+pDACzkFk2wAU/6FYdL+pssh+nKZb/XoATtqBIIIWn+/ruQgUbuF62U0lF1kKJSCa5PQ/oxs93qB9EzYae+Bxa/9gaPKHct5YCMb+sN0pyllizHRZ3MG9lin75trXYcWYceAKDVm78NyCd6x0+xaMH31xQpeTEyln9Re7mEzejkMk2bHTDV3I8ud+RQP76TXQB7A82b1/UxiSBy9MLUfy4Li7rnnyeDzNUh/LBYfs4Pco6h/Tpnla1AvUGBLCpa8pjFhIOAOHOMCNnzprK/e279+RUrAJG1/sS8I014Qg1tFwBRSkpLMvt9K9WZzSg6CXC8f4k625BSQ9kDr5caQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 17:59:32.5049
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 0ff38f1e-2dbd-4dbc-d28d-08df4fd4da6e
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BL6PEPF0006C3DA.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR10MB8094
X-Proofpoint-GUID: lkhW07xL3vredJD3To-K6fx8vTF_vNVr
X-Authority-Analysis: v=2.4 cv=XsFvqlF9 c=1 sm=1 tr=0 ts=6b0f0b17 cx=c_pps
 a=/wW/AzpUxuI2oar4/bQbzw==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=fPAWb5peG099m5CrUpKH:22 a=2dCi_FsMPcxHPCwDuPIA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MSBTYWx0ZWRfX1SCfxHpGimei
 hCSfKAFOdDDQX5uc1JRQZu6fo+nRYvNxk7ovYpZTwL09x/ja8rNk/4950o8gBtzI89wOvyQh9m6
 bNi9VpLLXM4artg2quHHYXdAl0eUC8x8NzOqkkactdsFLswrZR4QM71UcBvb7HEkb6j5RXDOShr
 P1hPav1Izd1RBQRVIDWtNhx2gLGAcrVryKzBRPKItXSaeK9ethxvwCNwNvgQLgIuCPKevSzt04T
 yEQHE1qft2ydQT+wcsvXO4Rbzw4ZA+ffngdZBy9cZuibYY/xyItLl2VBSRWb90maEYw0X9VIs33
 QIZP4v1TSY81k4Pr0gYYEa1HM1qDLPzv6xv+qDCppNdQi+zk0abNHWxPG2yMnD9vV+/j0d1VMIr
 NZ58A1iLgYE7NAETNZOce05dtzXswqsypNLM7BkfBuPToKB0+/YiQnAdliTeBNUyPqQTMJAp4bW
 5NKn8Hit4jA2BVBHWsA==
X-Proofpoint-ORIG-GUID: lkhW07xL3vredJD3To-K6fx8vTF_vNVr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MSBTYWx0ZWRfX49Ft6GNEt1He
 WBPUBySUhm/cNelMsUTsUVfoQV7Ou+F/OgVeeekw86QjvzT2SnwxtczJXpvRPy6Hz4hGYCe7gQU
 AdYMMSPVsOl0U67+ETt+95qZGHqYf+o=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 impostorscore=0 phishscore=0 spamscore=0
 clxscore=1015 priorityscore=1501 adultscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010071

On 12/1/26 9:22 AM, Philipp Zabel wrote:
> On Fr, 2026-11-20 at 11:47 -0600, Andrew Davis wrote:
>> Many ARCH_HAS_* symbols change some behavior based on what an ARCH
>> supports, but ARCH_HAS_RESET_CONTROLLER is used only to set a default
>> for RESET_CONTROLLER. Those ARCH symbols that select this can skip the
>> middleman and directly select RESET_CONTROLLER, and many already do.
>>
>> Replace all selection of this symbol with a direct selection of
>> RESET_CONTROLLER when it is not already in the selection list.
> 
> This part is what makes the "minimal builds without reset support"
> (mentioned further below) impossible on those ARCHes. I'm not sure if
> that is an issue for anyone or not.
> 
>> When
>> RESET_CONTROLLER is also already selected we can simply remove the
>> ARCH_HAS_RESET_CONTROLLER without changing existing behavior.
> 
> Ack.
> 
>> Some ARCHs "select" this symbol when they actually "depend on" the
>> RESET_CONTROLLER framework to build, in those cases the indirect select
>> could lead to broken randconfig builds.
> 
> How so?
> 
> RESET_CONTROLLER is boolean and has no dependencies, so selecting it
> instead of depending on it should not make any difference.
> 

Correct, "depending on" or "selecting" RESET_CONTROLLER makes no
difference in this case, but that isn't what these platforms did before
this patch. They selected ARCH_HAS_RESET_CONTROLLER (which is what DT
should tell us, not kconfig), which only made RESET_CONTROLLER "default y",
allowing it to still be deselected by randconfig. In the case where the
platform code actually did depend on RESET_CONTROLLER this "default y" was
not strong enough to prevent bad configs. "Select" is.

We still now need to go back and find which platforms really depended on
it, and which only "wanted" it (which should not be described in kconfig
IMHO, users want features, not platforms). This patch only takes the safe
first step and makes platforms select it directly.

>> In cases when it is not needed
>> for building the ARCH code, these selections can be removed to allow for
>> minimal builds without reset support.
> 
> "... again."
> 

Fair, as you pointed out above, this does lock some of these platforms
into including the RESET_CONTROLLER framework, when before it could have
been disabled manually if one desired. I'll go and individually relax this
for platforms that don't strictly need it next. If we wanted exact behavior
as before, then we could have switched to "imply RESET_CONTROLLER", but
Arnd pushed back at even the suggestion of using "imply" in v1.

Andrew

> 
> regards
> Philipp

