Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785780;
	b=aXKopTvIAqaD+H6tMiNo/aeQl5HG1DY/DI22DcUwkVPbyvRf/edj1+lmayi85WUz7aSv
	 5P5LoZJwtHiXkqTJcWd6acg6w9UIjTxlFsNPbXeB4GJvcmnSl7beC7bcGG5T2oc96VoIz
	 KSumgv9dh5Q2Hb3pFmBcUqWIP/kRHX0SUutuRb9/iRLVA18q34o9ehk8zqsNjUPajk/Ve
	 wBT9/Ax96QEYcYvdgLI+cf4tR9jzEJPa7Fbh5F550/weuRtfS5Huf0ta4xW+ssOFFv0A9
	 2bli4E2L+z6MKM9fyA3QpyuWAPn4Zc7wXISvz0Smw8Gm2VL2Yjq8TIIlpb8K5m+s6TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=c+vHXSf45pQ/n2rvKzQwmcoGwKcbqHLeYEJBaDJHjck=;
	b=PHSS35a+s79oXlMfjRjrO3GSafsuMwysg1avNxLkhuxBmDhXxfoYSl0i//aoWUiVjuX1
	 +yZSiPP3e7CfxBVtofLRgcILefFUeH2eSFkjsP7Ea8KaGopC/NGHDgup6pLLYyeIqJRVk
	 1Vj81QZNYrtAIzwp1JzVPKmUgYJcDCibJk5/kXOrt6GbMQPISn91Du2r1yaOckOg4T/9P
	 Ci0d/vLqxk80UNnY6ePUXKoBEALABpPaW5vegGyFR8LeTpxZ45E+NeHvD9g8zSZpf6gj/
	 1wMoEs9SbwqHQb8mfPrG4IWLp3AMbdiTITShSBUUgS9YjSQ8g1cMtA7NT8BVHqlv8wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrArU9LT;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EC4606A325
	for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 16:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EC4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PrArU9LT
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38abd922fc3so241211eec.0
        for <linux-mips@vger.kernel.org>; Sun, 20 Dec 2026 08:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797785779; x=1798390579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c+vHXSf45pQ/n2rvKzQwmcoGwKcbqHLeYEJBaDJHjck=;
        b=PrArU9LT+cuJyKvGd/CC0qoUt62cmywY+0uSOJmIU7Devdz+xic6Vb3vwsqiwri3Ih
         NI1KpsVegNnb04RzVmfggOr6nFugj7UY3RH9ZqfslBfs+TTFSGovZiiHnPMK61yNyCOF
         31ObRMauvnnZzhvN64CjTHl1hr0RCKNImqrIlpr81AzL0/Nx6+zn+XUFvkwQQEPPeE7h
         YECOTaSQys1Ow6rr9BZasZhDcOK9BzM4RQ4WFSJbsZU1VTBOatyTHNzuLhuRSU6nxK9u
         C25rOdSaZ/cDJqbJW5UvWypdswTTHNNHyZWwuG06Mrm4bOFuj3qx6D4sa2q4mS0JdC/v
         LlYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797785779; x=1798390579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=c+vHXSf45pQ/n2rvKzQwmcoGwKcbqHLeYEJBaDJHjck=;
        b=rQR0FhMDt8zF+v2knhd2sCsPpKqeiVPYA3RNBlXdhL1QqWzO9Z8fZdhsA9+eYvpdC8
         NkX3Knq4syQfyBZlnb2fZlpXBDuFN8jScwyjcO8rQes8rtpb0cjB4nVtbTBATcbbDYtC
         coHo6iIYRQ8MtBIzblILrGc+4DYEpBAUDmOv9lUS9qwHd6B/R1Pji7uXCKc4NstiWj41
         7PuGkWZnO1fzd0keUUatbVB94dR4f11pW5VQY5L+YT7SbbJKRWKAYnnJDYvnn2chflF6
         RptdSgw/LxcgNVYBVWZNL/SMLR8GaNkPeVcKmPZ1h10eBfDbQ+LJ5K5n2Evq5u6y1HDO
         xcTA==
X-Gm-Message-State: AB4q+uFMq/KEY/APl2gnExay9ttsQOM6wS4YH46yTDL7yOm4Wd+BlwBU
	tlZyg9CP1If6QLIa19wRIp8H1/b6x0axcqgSNJn1x/t4uPl2+qV9fqWsbPiN0A==
X-Gm-Gg: AZFdTZdKt0ae1bobrBZAUHEFVgZkW4tC0+GIOXMOw1FJMdKaEOEpErGTapcmOWyCOWg
	1BR5A8fwmDVB690iNRQQPzOP8SP1dyuC9u78VjTBV3PPk2Llb56J80aVr00YE3axWFniib55Ahl
	EvOpdq08FFKwBdHMvl+qApZMF0cfaYdSQN4I33XdJ9oqKqKY/Xb6tXW7MqzwSl7V7yhH8zi1+7R
	ixuw6VMqGkqft4xaDOVWbE++EKcvObFQ/68l91u7iW0jpQ7cKucN/OIsUAX1k+YfwC6Jz+2bvuf
	1W3NbwLBbrOucYfOlKUpRsy3A10zhedrNWpGz9MwAGvg0/6yoUutGvjlZzioUYKftZfUkmTYuMy
	L24tsI+RnSOw2A3JiV9i+U42qEnFlVuPnfv2BTDwm/MfKDzD100PKY7+H0AxiYod0VbHOeVOu0U
	bYIcK9FafwgxwZDD7l+6RcARCc0zoQ9u3QbO7FsnMF8FPJbBw/r+zx5Gz/OWiF+FsI42PHjTzIt
	MSQg1L6+1PSdED+KJMKgBsfhYPDzMiyk5jXY+8eI+sRJaIO1lR8roSqYVEd7Q6V6qzV5iyeMaE2
	ou+e5gAu2LuX94fjaSeIj/xr3Tnwgg==
X-Received: by 2002:a05:7300:f692:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38a9a362dc8mr7392292eec.27.1797785778826;
        Sun, 20 Dec 2026 08:56:18 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm16516250c88.14.2026.12.20.08.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:56:17 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: geert@linux-m68k.org,
	kaloz@kernel.org,
	tsbogend@alpha.franken.de,
	Florian Fainelli <f.fainelli@gmail.com>,
	linux-kernel@vger.kernel.org (open list)
Subject: [PATCH 1/3] MIPS: Use the generic ELF definitions in asm/module.h
Date: Sun, 20 Dec 2026 08:54:34 -0800
Message-ID: <20261220165444.2601479-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220165444.2601479-1-f.fainelli@gmail.com>
References: <20261220165444.2601479-1-f.fainelli@gmail.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The ELF type aliases and relocation accessors for 32-bit and 64-bit
MIPS match those in asm-generic/module.h. Include that header and
drop the duplicate definitions.

MIPS already selects HAVE_MOD_ARCH_SPECIFIC, so the generic header
leaves struct mod_arch_specific to the architecture. Keep the MIPS
relocation types and accessors for the special ELF64 layout.

OpenAI Codex assisted with the conversion, testing and commit message.
---
 arch/mips/include/asm/module.h | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/arch/mips/include/asm/module.h b/arch/mips/include/asm/module.h
index 724a0882576b..a6a881d258b2 100644
--- a/arch/mips/include/asm/module.h
+++ b/arch/mips/include/asm/module.h
@@ -5,6 +5,7 @@
 #include <linux/list.h>
 #include <linux/elf.h>
 #include <asm/extable.h>
+#include <asm-generic/module.h>
 
 struct mod_arch_specific {
 	/* Data Bus Error exception tables */
@@ -36,15 +37,6 @@ typedef struct {
 } Elf64_Mips_Rela;
 
 #ifdef CONFIG_32BIT
-#define Elf_Shdr	Elf32_Shdr
-#define Elf_Sym		Elf32_Sym
-#define Elf_Ehdr	Elf32_Ehdr
-#define Elf_Addr	Elf32_Addr
-#define Elf_Rel		Elf32_Rel
-#define Elf_Rela	Elf32_Rela
-#define ELF_R_TYPE(X)	ELF32_R_TYPE(X)
-#define ELF_R_SYM(X)	ELF32_R_SYM(X)
-
 #define Elf_Mips_Rel	Elf32_Rel
 #define Elf_Mips_Rela	Elf32_Rela
 
@@ -54,15 +46,6 @@ typedef struct {
 #endif
 
 #ifdef CONFIG_64BIT
-#define Elf_Shdr	Elf64_Shdr
-#define Elf_Sym		Elf64_Sym
-#define Elf_Ehdr	Elf64_Ehdr
-#define Elf_Addr	Elf64_Addr
-#define Elf_Rel		Elf64_Rel
-#define Elf_Rela	Elf64_Rela
-#define ELF_R_TYPE(X)	ELF64_R_TYPE(X)
-#define ELF_R_SYM(X)	ELF64_R_SYM(X)
-
 #define Elf_Mips_Rel	Elf64_Mips_Rel
 #define Elf_Mips_Rela	Elf64_Mips_Rela
 
-- 
2.53.0

