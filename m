Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989192;
	b=AtFQVrr5g6cM5IZgjhOYCmnZe7kYJF56QJykrG9Zh0oyi/mrTdhkt+r84N5hcvEgTNKO
	 STbrFIqO+ojeRdSHsezo50MBuEGUOjCMIn7PELX7pgUiqMl0hsdIj3rwq33kIxzTrGaIe
	 7CrsQaHUa93/i2gwsLoIf6krQ8DoOKfs5Fhno5vz+qNMBrVTc8q9euBoSD6qCI1q9aKpH
	 kWyQbC2ohaxfSSRmSR4Q3dBsNRqio51TwXJ7QAezgGSefWxB58n3LGGveChBV8tU3dY33
	 pF1aslHoAL9dnTfO1efkocP0UbrVfleuh1+vI61LkX4Pw/8SV1zNooaZLhFEacw5+Uw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989192;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=KW2RJrX2sfRu6fEuTA5Xzez2crAPoTPfQxO0ylJDWlY=;
	b=l/OLpc6Gn0rne+j9Lh4OrIvQWTvxLRxv7KEnb0fE9r6vZYzxkgx58/yZA+BXfJ8bRDAd
	 bCMdKozYkfUbJLSrp/VnNouS0b9DzXObthBt9IAFxYk5yUlTpVzQFz3LDaut7iiL2DyUG
	 PJ0csYntWM2MjK1Yab+XgzEK1gVxgOGCcP4TtPg7hd9cAQIaytKdHTyDj881IScQ/FaTe
	 yx3ijAegnbj9DN3x0nfebCaXc8LMOods4Z3kWljPg2iLf2IEm+5ojguI0cQ4clvRdjQLc
	 eeeS7hkz92odyuQ0c4s0ViuFeelzLHW6xJ0RzN5SPMCiMPpdlKxflEaD8/n1MdBONWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goldelico.com;
	spf=pass smtp.mailfrom=goldelico.com;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=O98hTnKj;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ibADyF04;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA666606A31A;
	Fri, 11 Dec 2026 11:39:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA666606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=goldelico.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goldelico.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=goldelico.com header.i=@goldelico.com header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=O98hTnKj;
	dkim=pass header.d=goldelico.com header.i=@goldelico.com header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ibADyF04
ARC-Seal: i=1; a=rsa-sha256; t=1796989167; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=AkI6lL2NjEog5F4NL2Aos+1Fafm6DOE1buAhuHnF4iD0geikb6O620LuNyftJZxFoK
    rcYUj381ZIq5jPxkzP1rncWA/X13eQiy85eNN62pTOuAG9u117BOvbLS9js+nJ3xCO1r
    pwFIMs70OtQHA1yczjsDEl3bhFld0QvlRVn6Vz97GTBMeCnTRuexY9ArVNOZVRtJ3Svn
    MQ4WmfYpiouru/j44KLNQD1qFzH1pzZ3YpmUqbdOafS2PnphbgptSkeH8d1ouqyXvNRq
    An1tvRwGZLLAq+DjBlRev0Kp2RuhWHN+Q2bCtDMeMcE5chF8M24JI6ucnTBcpjsu0SvW
    0C2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796989167;
    s=strato-dkim-0002; d=strato.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=KW2RJrX2sfRu6fEuTA5Xzez2crAPoTPfQxO0ylJDWlY=;
    b=rCtA2YMn8D5JKJFiNXahQAZBHtmntDM8WP5edYKjhX/iH9wBWvOrFJVVno1vuU86nv
    aU+SIQw1hNMhiTZ53dUVuCgEhbhqRu92oUa0e7sNKIsCKsyLSufoVkJb7qaR799LmMdN
    p1HkRQhYqGICafqZxh3kt2215oY0y/vyES4qoFeioqTg3qfS0ULktLc1g89rrq1rIckV
    nuSSanooVrMISMH0g2EAfLZdFp2GGLCNyCuzcy8705RZPUBHnU0jwwDG2kzlDmWWb6eG
    Y1SEL5/AP5g91S2QjXftIJlAuBKKQB3nu/0POLD0HIjvMI8pAGI0q0OZLlErqmbcKr4f
    mxbw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796989167;
    s=strato-dkim-0002; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=KW2RJrX2sfRu6fEuTA5Xzez2crAPoTPfQxO0ylJDWlY=;
    b=O98hTnKjVhEEVcSQqd790J/EUKpJuz0Pu9iZ8wUl/w5anfTO4WxvAc8A+sur5zA37J
    4AJ8AQrygs9IymQ9c4TQI0KR2wHivli4UOVr2Mot4R8XlIEJrQxKiCuKJRRl3WwX9LjA
    8FwC5f4lU01cOij6Tt48LGut8HWJsjNf49N8babUqNxDXPQmbxRtXK2Wewutp0RYIAit
    ohm5vfgVa00267kgNg35QWcpGi7Zshp5tRTTVKSrj/hYPgI4PrRZSq6iFORrC6hKHbmO
    Q/EHANf7fwgqrRX0ngrSr5H66l9iadXwVYOv5b3XReSaY1+VLiy0RGfudplmB68thhWZ
    ZIzg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796989167;
    s=strato-dkim-0003; d=goldelico.com;
    h=To:References:Message-Id:Cc:Date:In-Reply-To:From:Subject:Cc:Date:
    From:Subject:Sender;
    bh=KW2RJrX2sfRu6fEuTA5Xzez2crAPoTPfQxO0ylJDWlY=;
    b=ibADyF04gxiwODDuLKwV9b4A5GXadlsMGakqdAg0XssfBQWBgNDizZ6ZR3O20E4icq
    nckbmi2AcLcioWuJLqCA==
X-RZG-AUTH: ":JGIXVUS7cutRB/49FwqZ7WcJeFKiMhflhwDubTJ9qVpwcQVkPW4I1HrViJoKy8iN5rYnMCCUAK+Wp7VtGhfulp2WrHiB"
Received: from smtpclient.apple
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Qb56a22BBBdPHNE
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (curve X9_62_prime256v1 with 256 ECDH bits, eq. 3072 bits RSA))
	(Client did not present a certificate);
    Fri, 11 Dec 2026 12:39:25 +0100 (CET)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3826.700.81.1.11\))
Subject: Re: [PATCH v3 0/8] MIPS: Ingenic: Add XBurst / XBurst II
 infrastructure and improve overall Ingenic SoC support
From: "H. Nikolaus Schaller" <hns@goldelico.com>
In-Reply-To: <axvUl8mtnPGQoc4n@alpha.franken.de>
Date: Fri, 11 Dec 2026 12:38:54 +0100
Cc: Paul Cercueil <paul@crapouillou.net>,
 Paul Burton <paulburton@kernel.org>,
 =?utf-8?B?IuWRqOeQsOadsCwgUGVuZ3BlbmcgSG91Ig==?= <pengpeng@iscas.ac.cn>,
 Takashi Iwai <tiwai@suse.de>,
 Janusz Krzysztofik <jmkrzyszt@gmail.com>,
 David Heidelberg <david@ixit.cz>,
 Paul Boddie <paul@boddie.org.uk>,
 "Maciej W . Rozycki" <macro@orcam.me.uk>,
 Jiaxun Yang <jiaxun.yang@flygoat.com>,
 Danilo Krummrich <dakr@kernel.org>,
 Vinod Koul <vkoul@kernel.org>,
 linux-mips@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 letux-kernel@openphoenux.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <6FBA3C25-7070-4DE9-A2C2-2C0D035F20F2@goldelico.com>
References: <cover.1795886445.git.hns@goldelico.com>
 <axvUl8mtnPGQoc4n@alpha.franken.de>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
X-Mailer: Apple Mail (2.3826.700.81.1.11)



> Am 11.12.2026 um 11:46 schrieb Thomas Bogendoerfer =
<tsbogend@alpha.franken.de>:
>=20
> On Sat, Nov 28, 2026 at 06:20:37PM +0100, H. Nikolaus Schaller wrote:
>> PATCH V3 2026-11-28 18:20:45:
>> The series updates the Ingenic platform support to allow clean =
transitions
>> between bootloader-provided Device Trees and built-in fallbacks. It =
provides
>> the foundational Kconfig, PRID, and CPU-probe blocks required for =
newer=20
>> Ingenic/Lumissil hardware generations (X1600, X2000, X2600) and adds =
JZ4730
>> for completeness.
>>=20
>> Changes since V2:
>> - Simplify BUILTIN_DTB help text.
>> - Keep the verified single Fixes trailer and stable Cc in patch 3.
>> - Set CPU_XBURST2 in the XBurst II CPU probe case.
>> - Drop the undefined MACH_X1500 and MACH_X2100 selections.
>> - Clarify the origin of X2000 Kconfig definitions without attributing
>>  unsupported co-development.
>> - Drop the platform load-address patch from v2; the addresses are not
>>  established as universal for the different bootloader setups.
>>=20
>> Testing of v3:
>> The updated series has been successfully merged into the Letux kernel
>> based on v7.4-rc4 and compile-tested.
>> Runtime testing on JZ4780 (CI20), X1600 (LX16) and X2000 (LX20)
>> showed no observed regressions.
>> The X2600 (LX26) boots into userspace but still exhibits stability
>> issues. These are being investigated separately and are outside the
>> intended scope of this series. Regression-free operation on X2600
>> has not yet been established.
>> Testing focused on a universal Ingenic kernel using a =
bootloader-provided
>> Device Tree, with the following configuration:
>>=20
>>    CONFIG_MIPS_GENERIC=3Dy
>>    CONFIG_MACH_GENERIC_CORE=3Dy
>>    # CONFIG_MIPS_GENERIC_KERNEL is not set
>>    # CONFIG_BMIPS_GENERIC is not set
>>    CONFIG_MACH_INGENIC_GENERIC=3Dy
>>    CONFIG_INGENIC_GENERIC_BOARD=3Dy
>>    # CONFIG_BUILTIN_DTB is not set
>>    CONFIG_MIPS_NO_APPENDED_DTB=3Dy
>>    # CONFIG_MIPS_ELF_APPENDED_DTB is not set
>>    # CONFIG_MIPS_RAW_APPENDED_DTB is not set
>>    # CONFIG_MIPS_CMDLINE_FROM_DTB is not set
>>    CONFIG_MIPS_CMDLINE_DTB_EXTEND=3Dy
>>=20
>> Not all combinations of built-in DTB, appended DTB and generic kernel
>> configuration have been tested.
>>=20
>> Review acknowledgments:
>> - Paul Cercueil suggested making BUILTIN_DTB selectable and reviewed
>>  the Fixes trailers, DT bindings, Kconfig selections and attribution.
>> - Olivier Louvignes contributed more analysis of XBurst PRID values
>>  and raised the X1600 writecombine configuration question.
>> - Hunter Laux suggested checking Config1.C2 for MXU support and
>>  reported a separate X2600 eretnc issue which is not covered here
>>  because it is not directly related.
>> - The kernel test robot reported the build issue addressed by the
>>  CPU_XBURST2 type patch.
>> - The series was reviewed for consistency and commit messages/notes
>>  improved using ChatGPT.
>>=20
>> PATCH V2 2026-11-12 09:10:31:
>> Changes to V1
>> - allow user selection of BUILTIN_DTB (suggested by Paul Cercueil =
<paul@crapouillou.net>)
>> - added the CPU_XBURTS2 type here to solve an issue reported by =
kernel test robot
>> - removed PRID_IMP_XBURST2_R2 and merged into single commit
>> - reviewed all PRID_IMP with data sheets and programming manuals
>> - added full x2600 and jz4730 definition for completeness
>> - added platform makefile and load address for X1600, X2000, X2600
>>=20
>> PATCH V1 2026-10-25 20:20:55:
>> The series updates the Ingenic platform support to allow clean =
transitions
>> between bootloader-provided Device Trees and built-in fallbacks. It =
provides
>> the foundational Kconfig, PRID, and CPU-probe blocks required for =
newer=20
>> Ingenic/Lumissil hardware generations (X1600, X2000, X2600).
>>=20
>> The first patch corrects an inverted Kconfig condition regarding =
appended=20
>> and built-in DTBs. This fix is necessary to allow configurations =
where=20
>> the kernel relies entirely on a Device Tree provided dynamically by =
the=20
>> bootloader instead of forcing a built-in fallback.
>>=20
>> The remaining patches implement CPU-probe initialization, correct =
PRID=20
>> mappings (including vendor-kernel values for the Ingenic A1 SoC),=20
>> platform load addresses, Kconfig updates, and generic board match =
updates.
>>=20
>> Structure of the series:
>> 1. MIPS: Ingenic: Fix inverted MIPS_NO_APPENDED_DTB logic in Kconfig
>> 2. MIPS: Ingenic: Add and update PRIDs for XBurst II R0 and R2
>> 3. MIPS: Ingenic: Expand Kconfig for X1600, X2000, and X2600 SoCs
>> 4. MIPS: Ingenic: Add cpu-probe setup for XBurst and XBurst II R2
>> 5. MIPS: generic: Add MACH_INGENIC type and compatible for X1600
>> 6. MIPS: Ingenic: Add Platform makefile for X1600 and X2000
>>=20
>> Testing:
>> The series has been compile-tested for generic Ingenic targets. PRID=20=

>> values for jz4780, x1600, X2000, X2600 were verified on real hardware=20=

>> (CI20, LX16, LX20 and LX26 boards respectively).
>>=20
>> Please review and consider for inclusion.
>>=20
>>=20
>> H. Nikolaus Schaller (7):
>>  MIPS: Kconfig: Allow user selection of BUILTIN_DTB with description
>>  MIPS: Ingenic: Configure CONFIG_BUILTIN_DTB=3Dy for Ingenic based
>>    devices
>>  MIPS: Ingenic: Do not force BUILTIN_DTB in Kconfig
>>  MIPS: Ingenic: Update Ingenic XBurst implementation IDs
>>  MIPS: generic: Add MACH_INGENIC type and compatible for X1600 and
>>    X2600
>>  MIPS: Ingenic: Expand Kconfig for X1600, X2000, and X2600 SoCs
>>  MIPS: Ingenic: Expand Kconfig by MACH_JZ4730
>>=20
>> =E5=91=A8=E7=90=B0=E6=9D=B0 (Zhou Yanjie) (1):
>>  MIPS: Ingenic: Add a new CPU_XBURST2 type
>>=20
>> arch/mips/Kconfig                      | 16 ++++++++--
>> arch/mips/configs/ci20_defconfig       |  1 +
>> arch/mips/configs/cu1000-neo_defconfig |  1 +
>> arch/mips/configs/cu1830-neo_defconfig |  1 +
>> arch/mips/configs/qi_lb60_defconfig    |  1 +
>> arch/mips/configs/rs90_defconfig       |  1 +
>> arch/mips/generic/board-ingenic.c      |  8 ++++-
>> arch/mips/include/asm/bootinfo.h       |  2 ++
>> arch/mips/include/asm/cpu-type.h       |  1 +
>> arch/mips/include/asm/cpu.h            | 13 ++++----
>> arch/mips/ingenic/Kconfig              | 41 =
++++++++++++++++++++++++++
>> arch/mips/kernel/cpu-probe.c           |  9 +++++-
>> arch/mips/kernel/idle.c                |  1 +
>> arch/mips/mm/dma-noncoherent.c         |  1 +
>> arch/mips/mm/tlbex.c                   |  1 +
>> 15 files changed, 88 insertions(+), 10 deletions(-)
>=20
> series applied to mips-next.
>=20
> There were merge conflicts because of the already applied SMP support.
> Please check the result of my merge resolution.

Hi Thomas,
thanks for applying the series!

I have reviewed the conflict resolutions against the submitted v3
series, in particular the CI20 defconfig, the XBurst CPU wait
handling and the JZ4780 Kconfig changes (we may revisit if we
add support and have tested SMP for x2000 and x2600).

The resolutions look correct to me and preserve both the previously
applied SMP support and the intended platform changes.

Thanks for taking care of this.

Best regards,
Nikolaus=
