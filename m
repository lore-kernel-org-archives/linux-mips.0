Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876076;
	b=08xIvMB3GYTee8sbzBXSyy1pimHnMJDqww+gaYdh17QAbc6MxMs1xUQeBihAmnhjnqNW
	 H6Kt7azbP39MDpj8eevdOke60rp/O3IUYsd7SrS2hWaekWnAPqEPQH/gEATHouZCH+Lq4
	 iKWq+87S0Hq+cibnLl8X7k2pXbNtbFM1gXGZ5GyP4WMgX3kwsK0sH9B2E+WD0dNw8DVdQ
	 VYOQ4FL7X0h0qKPzfIYfMsSGiByE2r9q/DrDOpeJQo7zqIrLM1f2AJiTvUXNbBe1SKm4Z
	 TKB9+yBFhzmov7B3YwhooHWTytO1o+hBfzng33Rh+ZVOrsV7SFW04ZPf7afVo2GOEWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=tD+/ANPj6P96Uv5xsPq4DqO6ByR2JTMlq68/w8QTFA4=;
	b=Doe0UA3FA53UHPG4FmdGLwKD9pymM/ayNalRgfJ0QJzMu3o9OfZJiKvMuBhw5RgywfTd
	 Zzru+66OqKadgy15wJ0LtGj5Cjyez1AJMrCW2saShqhafMotNv5GZPpy3v1RpSOCC2LhU
	 rx/s0LK6M0vQjUm9s8Cf7dNev08wNZZUyS4PYkPnw+wotJ0dk1zfq4R+dDTE0LYL0MIFL
	 WD0kg76vMvMZje5giqMKVE1SV7WG5m67A6jMozVbeROcmaRnew3uDp6YUtCstPVDGG/qs
	 S3KftQmBnY88mg9yyNTs+Q93JyupMP/Iu408OLvxtFJxYavlmS6eU7swP6ZzJkHbmqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+3T7c3D;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AE16097306
	for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 18:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70AE16097306
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r+3T7c3D
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a3c08d6928so6497966c88.0
        for <linux-mips@vger.kernel.org>; Mon, 21 Dec 2026 10:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876075; x=1798480875; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tD+/ANPj6P96Uv5xsPq4DqO6ByR2JTMlq68/w8QTFA4=;
        b=r+3T7c3DRTReIh8sMh8aAcHxngYnjzw/vNIt54wuyJsi350vvHbe8L9Ujm1T89matg
         SSTS4ntGCwOY0h7BJLkOIgXdEgzetBDAeA49EHKzKPC3Q5Y5nK/uPKMRGzah+Kb9hKbJ
         GJKaTjzy+Wk8dpSyKcWtFstq/yLJdngzddg9Wjw4sNMpCMq4DugmdNQqQe3RTlHaJVK5
         f4H4Ow68AnGNzkSo4FwMtATmJikkHrA4CHgxWaIEdk58fOApk8hAPqRqnYHfFCKLGqJc
         PMjoHCnjfJLYohNk4UJJeXeUS5Pf6mvHgC6skfDyPDpqRamBNdCrzh2qBibVub++Z7uZ
         tE3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876075; x=1798480875;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tD+/ANPj6P96Uv5xsPq4DqO6ByR2JTMlq68/w8QTFA4=;
        b=UzE2SlPvHrbKmJSvSWgoQkFWgbOoegx3LLpCik00sTS4cqi/VbxjcAfseBpydc15Xa
         3ueUnhrCq+OJGedRaSflxZ80KLrEuIRLVOivKr+ytjbg9ygtMgh1bvHpjvXQoFzRofHf
         MHjqQbYsROnPmUKDvz3y7qLcHIU1e3IwS6HJPGplgIx9J/2ZbyUomrA5hMFJUl5XJFom
         QlX33ffvGBcepAYSU1jS//ANVzy3dRBCpej5D9IgAdblWH768ftLZfVLhKotXttIHGlz
         /adh6laBPDvCrLZpbdvZAz4Ton8JAVOw9eKAsXNVazvNRT7kqrHyKdmpn2YWMnt4YvQt
         X6Zg==
X-Gm-Message-State: AB4q+uF5QLktuIcZVGmjQ+HyNqE7m0WiQfFfP6v7ZJatULIKwI7Dxbxz
	ZX0x3v4bO3hGvNCamg7q45aWKc+zH7h0QoAAKh7ECJ36zazwmslr74+gitSGwQ==
X-Gm-Gg: AZFdTZfpnD23J+8LnARmAFiYs0m9kmkPCZ6T8bwmVwhsc9eUZMw0PLNiJLIwAOoVfiV
	VCAPszRbt1XxSaIwDclbU/ovsdzVng9wPuot0NMD4zGcJA5OnM6q5s9jE/8pSxIPF6SCdFu9qEp
	CxcxJLPC1zJdCnWYeFonRgzbCsgultjWmu0baEYehE6lmGnycLopZs1lylOkjEHkaL0AAIwvpIQ
	nZZJ1kG8+r/EGg+u9z9UTYqKWye31rnGZNpo1bGuNaGFQiDop5mGrSL5KLPej/dAgVensrgtPAD
	AmKW7XTKF0MHeotkVTOCM2/kNhgpJ9xkYWEhqMDBhl9rIAqHOX9lGZrG209pivQVEDdtOuWkOUt
	IzV9NAbGVBL6lzjIrQxYQOMaFadWEewoHY5KQBfYV/HoDI8bMiZW+hrCCRZBHeCkZs5ulsY5JQJ
	pNeZHaLzvmjvEGxjUZK7HiFKeTWUo34ach6QSWegdd3+Ju+DjmWY2Yx42sTbFy6mw2K1s3PLApR
	4tBg0LFqjcBXtVtw87nfSqWL7uUT8JlXOhShW2JM+N/cJNOKABkStJmtRENSBP6Di+R2ugZffld
	l9oMA7vddYjofJ0ZVQsZIJN2/Xo37Q==
X-Received: by 2002:a05:701a:695c:10b0:1b7:7a81:7a22 with SMTP id a92af1059eb24-1c14a374e4emr7166009c88.2.1797876075454;
        Mon, 21 Dec 2026 10:01:15 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm27093253c88.0.2026.12.21.10.01.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:01:14 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	kaloz@openwrt.org,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 1/3] MIPS: Use the generic ELF definitions in asm/module.h
Date: Mon, 21 Dec 2026 10:00:57 -0800
Message-ID: <20261221180103.2650564-2-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221180103.2650564-1-f.fainelli@gmail.com>
References: <20261221180103.2650564-1-f.fainelli@gmail.com>
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ELF type aliases and relocation accessors for 32-bit and 64-bit
MIPS match those in asm-generic/module.h. Include that header and
drop the duplicate definitions.

MIPS already selects HAVE_MOD_ARCH_SPECIFIC, so the generic header
leaves struct mod_arch_specific to the architecture. Keep the MIPS
relocation types and accessors for the special ELF64 layout.

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>
Signed-off-by: Florian Fainelli <f.fainelli@gmail.com>
---
Changes in v2:

- added Signed-of-by, Philippe Reviewed-by tag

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

