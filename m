Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795984321;
	b=wiOY/r5Zcf16dHuCGZe+hqb+6VUASWdL+TJG0UT+p3phn6Vx3nT2XkScMh7STnqPk8fS
	 NnHkuQ/oglv37ATnJ8jgDpgYVApNkF7iIUvk7GHqUm09X68rm15RQp8VBLCnBMcNYXTeo
	 asWzAR5ve0iRV0QAkm7KBuRIZCwqhV1ytHBqLaoQB33LV/GMKq9rjGdXHkxrzjfDgQ0Rt
	 758huUjyURoIpXU9IdjwgQRDxUiBM5IazGSaCqxU3Z1soXPOGmK/OBvjuLGSHJS5dTUm+
	 aRL6yh1/iWV/cao7luLT2yDHsuQhMmFGh5xuVmwY8PcZIx3IBYa3tZjFvkCoHgeYJmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795984321;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:X-Microsoft-Original-Message-ID:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=jUszPTO+HC+h1tPahql+OlQ/m2FClCdKt4/RW/wu/II=;
	b=ED/IBA+lFDVvkYb02IYxxyHEUi15DW3bqixh3ktKGtCdD7ZE3omzogfMVzoM6bV308zz
	 9nDOyDZnV4uAqCutxJFIeMScDpt0SB4YNJozCqA9DEBPe4u0z5KZj8upsEYiXQDxzmdB2
	 9UgL20eKWmfTPYmulv15TJGRZstnmF9MtnCnD++TOeeeixUzS146TOp73WE+J2Ec2YOkv
	 B1IdutXp4i7GQ5Z4kPbgz7u3vHW5oMDEePl+gWGDQH/u7irNE4zAF06zzu545I+Z/dF1R
	 NV8rhmrBgYhnWcWb37M3OxOHSw/pPu4YRRstVK3EfHOFlQeZpchwcbkzreVVP1APvww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=jJVqA1Zv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.43.82
Received: from TYDPR03CU002.outbound.protection.outlook.com (mail-japaneastazolkn19013082.outbound.protection.outlook.com [52.103.43.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139A6606A31C;
	Sun, 29 Nov 2026 20:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 139A6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=jJVqA1Zv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=aE/dJjcEsJ8eXmzuTq6jA4du7ir73RlqoFe9AcG6ovz6VWEMKt7at8gmn7fis9jNAQrF3TLuV9WnGYHTts/Vo4OLvyDeTbCJaglV0bKv66VvUxikB38feK5q3BAy/d/qTErHUqJ9l9LnaNmBYcjXNlsBkp1cap2spXycSFOOktj6RbBkiWBL4ca9jHO20EAQ+NjRqXBCvA3hvGhnJXkMvCxElUqHK0bEbKeBvaAAiWXGEZYGUYxbdZWwF04RwRP8C4ZlMgQKUIomHx9hEBdH2WKFvxKvKf6nJs7uBmDALNH5H3OleOMVb/WeJDxLpQhcJEIYrkEawPGFrRhM01mqVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jUszPTO+HC+h1tPahql+OlQ/m2FClCdKt4/RW/wu/II=;
 b=YuuRIkMvTR4A9ohFK25XKI2hWePgWmm1G0/1CwFsLwDzomOx1JqWltBRdTdEuiUSlqypWcW/ZlQ0gt865PEW4mWhtLXrDvglGLOgusqUEiXPXz9r+zWep5ycKjY2Qn1s1A4CEQQyQgjLb/FIWGPlaWaT7qKT/jaeFKr5VolIr1WgkcTafnqxJCuAca7BSiFfttlKJ22buLpTREibFei6R9nYE7XguBTk68gT7cHq0CkxjH3AujBIu5n+GeD3W+lN2ib3+TPzuLz8Ho2mziUIFTLtLflJl6SBhp+ZbhdtWtiOUYtzZH4g/WTRIsBieKN9YGMXWVHu5nxwjWAvNTVT8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jUszPTO+HC+h1tPahql+OlQ/m2FClCdKt4/RW/wu/II=;
 b=jJVqA1ZvtFX96KstNd4gIjAewBjXy/lx+jhLwayfz5Hw9xy9nqjcygxvUKXgUuowDpjudkpl5N6r+cdkb/zSHxhq2n7pd6gjxZ/v7z4yGEENEyMuGK8ioirQEAzz2kDy+Ypcc2fnOntjFowvPlp22A5CUoA6Y7SjKOY0ttxxXiMj3ihYoTqhQExk6k+uY0P2CqKLUbK6Vl8+uSLpL4N2a5Irvj7mSRTZFIolaSLSbNYWJ3uUoNFTUnb2ROyXtQhINAiCtKExuDQqIAFexdAo1HkZDZMqv4Z6n8aojMR0Z5DbkSgG0AsMtZlK5UTqUff/aBYMn6UejN5v8LrtBJ+0aw==
Received: from PSAPR03MB5640.apcprd03.prod.outlook.com (2603:1096:301:61::12)
 by TY0PR03MB8176.apcprd03.prod.outlook.com with HTTP via P2P; Sun, 29 Nov
 2026 20:31:58 +0000
Received: from PSAPR03MB5640.apcprd03.prod.outlook.com
 ([fe80::a7a8:9b1:b466:b1ea]) by PSAPR03MB5640.apcprd03.prod.outlook.com
 ([fe80::a7a8:9b1:b466:b1ea%4]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 20:31:58 +0000
From: Shirong Qu <qc_n3ep@outlook.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	"Maciej W . Rozycki" <macro@orcam.me.uk>
Cc: linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MIPS: Mask FCSR Cause bits in native do_fpe() path
Date: Mon, 30 Nov 2026 04:31:41 +0800
Message-ID:
 <PSAPR03MB564099854E507E6479AE8F08D94F2@PSAPR03MB5640.apcprd03.prod.outlook.com>
X-Mailer: git-send-email 2.56.1
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TYCP286CA0050.JPNP286.PROD.OUTLOOK.COM
 (2603:1096:400:2b5::8) To PSAPR03MB5640.apcprd03.prod.outlook.com
 (2603:1096:301:61::12)
X-Microsoft-Original-Message-ID: <20261129203141.630571-1-qc_n3ep@outlook.com>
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
X-MS-TrafficTypeDiagnostic: PSAPR03MB5640:EE_|TY0PR03MB8176:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0ae61b2c-4bfe-40b4-a014-82874c7ff4e4
request-id: c5b1cc6a-1e52-4720-51b2-08df4e57d0b1
X-Microsoft-Antispam:
	BCL:0;ARA:14566002|25010399006|4140399003|39105399006|19101099003|260925184616899003|8060799015|19110799012|22121099003|5072599009|41001999006|5062599005|15080799012|23021999003|40105399003|10025399003|3412199025|440099028;
X-Microsoft-Antispam-Message-Info:
	=?us-ascii?Q?50QIkhAqnRuyFMb34H2zBIjmih4G8fhCIVuzMyLKdMR2pFCpC/6+9fsk9Z41?=
 =?us-ascii?Q?9R3Wa0A0a/JywrNb+Nco3XzMN5716KaIs3brmgyTPlhJipwXyhbpeHPB1noW?=
 =?us-ascii?Q?AaK1GuZ64RIoImy9gOPSm21j7uGvjj15mfIZgPFlYI2wqQxasNtbocsROdZY?=
 =?us-ascii?Q?405pP5XD1YStyFV7y3aaRkAg1IO5g6Na46pU+457KDt8u3N7cHyLfLYlTy/H?=
 =?us-ascii?Q?BWOT8HAtZQoJgTZ0pcb08tiq5mGoHLDU9uOw1NmPqpDk6ca0+Wq1lYb2KYAl?=
 =?us-ascii?Q?INQYZfMMIf+I3zLUappdKI8ORqZsljx9FBDE93ujH4/oWnXKDG9nMWNBNLas?=
 =?us-ascii?Q?mtjzfm0pj4qfax3whHptrH50xN1CRyr0qrfkDHKYzUg7cJn5gZHpBzz45kaD?=
 =?us-ascii?Q?aT19LHFgf79SKn3OUiiFgdSlzV75wU4OASX+KGfMgdgb67KaIY9LerBlHn11?=
 =?us-ascii?Q?ACDtxgNUmqthL++WplSG4+bnpa1TPmAmKW8NGiM+Ua+Rx+9CqJVzOD61rHNc?=
 =?us-ascii?Q?AGwVKSJsNKxT7SN0s1bEqyn6CzefL2VELgSO+E4xyH0CMfrtE+2Im2YWfu3t?=
 =?us-ascii?Q?uhSYVV2uGSTgRxpP4q1qSDyf58vl3ctjcoonqoPfkQ2gMhJcnXwbT8HBtYKe?=
 =?us-ascii?Q?hGvUYaxtUUq1ysY+dQ0QCa/LpCvP+ovMD0Z4mRqru1cih9/AE9sSFQXmIR7N?=
 =?us-ascii?Q?SIIXmxzbvnwk9ocnufYNJ9cRXgWy2kH0that+zUljqcgb12lOp4fqqosyaw2?=
 =?us-ascii?Q?oIq+vWR95l8H9Mcd9BrhHvTN8x8wjwA7GsC6bPQjvOEXaJWKK0Jk5JsWn4uT?=
 =?us-ascii?Q?FN5CQWOtV1ieIBGOHn5M0lxVg7P3NhLcpsX4ssFbI+n6R2cq+mko4Bc9rgAL?=
 =?us-ascii?Q?ZSzEM+Q5YS2iFiq++G/ZzQThwio7HS+PM+7w3tYPLmHKd4lEIBMYWH585w5L?=
 =?us-ascii?Q?BFYMAOVKJViwpe0zgMqh0pFmvsl0VkmdImN7RHlV27Pw9epPiSJARJV4DWmy?=
 =?us-ascii?Q?jASkf2iG1TeI58UVShNYKsZOrVlFv70tee4QcDlJO9FieOFc42FShWkeDhWg?=
 =?us-ascii?Q?QqKNVlKl?=
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?EP2xNxOJ0HUvQx3c+fvZ0y/+6I2SMk4pArFBNxYEn6KTTC3ifIEDOOCpN9H+?=
 =?us-ascii?Q?ql7CnuOIK9Sqg9z1ZP3oJHExLh5Gu9i16/s661TSBq8qi6+IuOVebcfIsrYM?=
 =?us-ascii?Q?csK0Q154Li4yRCLGrzKiXgRJ9Mj/fk9ZeUNF3VCQqI5ADLBHT7a628HL45LU?=
 =?us-ascii?Q?aS+VIm0tCNJlpd759snh/UkIEv7LybJv0GKRQBc69zkwWWatp0JX0DtmEN+e?=
 =?us-ascii?Q?tYJB9cDksbAIFCyqbmRMHXq7smv9b6iGkaULP9nEFtTzqEJ+OWEJY5UX1rvW?=
 =?us-ascii?Q?MxhsnOiSCFf7f8A7lzlCjl1WkF0aPAvLV3EIzAFvYzrXMmJbaxn2WJZ1Tk7j?=
 =?us-ascii?Q?PYQH5hdvNDSiwc0znNat/gVlfOgdwNA3IYw9FKtvpzPH9fWJejBoqhoQnpTW?=
 =?us-ascii?Q?ZbK586eFsQM+dyFeNA0PtG1R05+/HTilOVRTgK5w2fQAylRklq78XfqwmnT+?=
 =?us-ascii?Q?f7XOPM/Bbug4qWr+h7sYgEZojeAi5camx6IjVGZoPSxqTFc/3vh3fEl/qML9?=
 =?us-ascii?Q?8grPCfy7XtzKJEe+WVBn+pLePEVwdVrNWyflaqhzH9oYf84nIwwJ+B/03cmC?=
 =?us-ascii?Q?CqvEm7uwY6QWxcBv8wXDR+C/H77nNzAZdp0330nQFsQdTwCWpcYADzaauqRx?=
 =?us-ascii?Q?nAwjKXZ1Sx0cur/SvaO7JK4FjFWyAxEowVJ9kBRBmtUc6Qp6W3gUpn5qlGeg?=
 =?us-ascii?Q?rdicxy3jm1EfOXsv2EB6JVtD8Zn+8LlwUiTrvDoLdiEcXm0vCwvMDmRyvOmp?=
 =?us-ascii?Q?TWPjdOFkKWkHYOv32pp6+DJLlrwotcQOQhDQBJ8iLL3tpbfRG3E7APUazT52?=
 =?us-ascii?Q?iFmFQOtz8DqeLciH2PtNND6dvx5YXf581HF4LGC4w4Eri2LUn7YH3Nm65qo/?=
 =?us-ascii?Q?o0VHB3RNED14DRCRxG6DX+dym/qWNrODJi6qtOUD0O38chcNV9nfjU4s/FAE?=
 =?us-ascii?Q?/gtpQXvzX7/Sqn6lZWhY44rrFO6HE9hj0EpQYkmmKxiE/l+oW6QSIiFz52gR?=
 =?us-ascii?Q?QUYNGf8iPIWzJFWhYzchPp6iyE8++lDyDbZ0Cra8fnXHuXwG/9DAnMoDwpkW?=
 =?us-ascii?Q?AlfJo1lTH0wBvGlpH2pry31YtzjgC8Gqm1xKSBaG49R6UKIz65gewLs6EokF?=
 =?us-ascii?Q?FaAdfoPbCqPYs6OdQn10Z7slTxjuVi4mdF+9LrD7JEwrrtAfahXEogz6SbVx?=
 =?us-ascii?Q?MaSmJbZh8ZP4SHV948HfDEMmS3KeW2dMnBdU7rf7zjzYqGFy9fextTo7se8w?=
 =?us-ascii?Q?wJ0+NrzJkv8AEB7EWPKnnaM8zGpNC6Hl8RItjQifRNd3dGsoZSCoGbZUEkPn?=
 =?us-ascii?Q?koOxdmTNjwBbaGdNuajZnHQEyxnTzDcWa/WuHV37XdLlcFlmJVDdYJV+OmUZ?=
 =?us-ascii?Q?fggdJEfTKIqEH5sDypLkt/MjQlPL?=
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c5b1cc6a-1e52-4720-51b2-08df4e57d0b1
X-MS-Exchange-CrossTenant-AuthSource: PSAPR03MB5640.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 20:31:58.1921
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: TY0PR03MB8176

Commit 5a1aca4469fd ("MIPS: Fix FCSR Cause bit handling for correct
SIGFPE issue") factored force_fcr31_sig() out of process_fpemu_return()
and moved the Cause-against-Enable masking to its callers via
mask_fcr31_x(), but missed the native FPE else branch in do_fpe().

On MIPS, hardware FPU instructions update the FCSR Cause bits for all
exceptions raised by the instruction regardless of the Enable bits, and
trap when any enabled Cause bit is set. Because force_fcr31_sig() checks
Cause bits in fixed priority order, passing the raw fcr31 can report a
masked exception instead of the enabled one that triggered the trap (for
example, enabling only FPU_CSR_INE_E and executing DBL_MAX * 2.0 sets
both Cause.O and Cause.I, reporting FPE_FLTOVF instead of FPE_FLTRES).

Mask fcr31 with mask_fcr31_x() in the native branch of do_fpe() before
passing it to process_fpemu_return().

Cc: stable@vger.kernel.org
Fixes: 5a1aca4469fd ("MIPS: Fix FCSR Cause bit handling for correct SIGFPE issue")
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
---
Tested on QEMU mips64el (malta, -cpu I6400) with a standalone user-space
test that enables only FPU_CSR_INE_E and evaluates DBL_MAX * 2.0: si_code
changes from FPE_FLTOVF (4) before this patch to FPE_FLTRES (6) after
this patch.

AI assistance (Gemini) was used to help locate the missed call site from
commit 5a1aca4469fd, draft the patch and changelog, and build the QEMU
test harness; the author reviewed all changes and verified the test
results.

 arch/mips/kernel/traps.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/mips/kernel/traps.c b/arch/mips/kernel/traps.c
index 8ec1e185b35c..bf9e4f4b5aa6 100644
--- a/arch/mips/kernel/traps.c
+++ b/arch/mips/kernel/traps.c
@@ -916,6 +916,7 @@ asmlinkage void do_fpe(struct pt_regs *regs, unsigned long fcr31)
 		/* Restore the hardware register state */
 		own_fpu(1);	/* Using the FPU again.	 */
 	} else {
+		fcr31 = mask_fcr31_x(fcr31);
 		sig = SIGFPE;
 		fault_addr = (void __user *) regs->cp0_epc;
 	}

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
-- 
2.56.1

