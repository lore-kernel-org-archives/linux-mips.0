Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796222216;
	b=Xi7Zg66SFDAkQreH/jRr95cy1GCwxxV1a8tmbcPLIh2xgnel7Wz0hTYMXjGuovr9vPj3
	 XCucGpZL2oTD7x9jrsSsnkUsBV71WRVfe9bTLaWdx0Vr+CYX94p+ahsr6kMwByHhieDZl
	 GuH4XrZdipmkL1EegNmA2cWlD+qbABgQjBJbsw0MepBLxYLIUKXIgij+GK0kF/qy/v8gl
	 SuebU+1PL7lNtW6gJHiPdgJjFDndx6dYJdyLUlPbod2Iah2Hl0x+eUUtj93cCg3wQB2wP
	 +lIeEPZ+snJ+k34cEaqcIsNizMH3dgmAXWctYzhLWIhKN8pmr1on8WmLbpmom1wllVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
	b=iwfOP4GSfseHsHMn1Aw4sZzg6Jf62Rc6k2oX87ikh8fDaVoUAcefiqlIJwOeut6jqk96
	 EY6Ajnr9mjAql1zti0QGMUmW6qr24u3fvS+iZcsv2P7FBHH9CHShH6FBgWgmBRbRfeNsv
	 HdU4KLtSqHUtUaunEnxNXqB/m0t7jGDkLjJj3oBwwyHKXQ8l+tSdDI7ud6twc4c3CTogy
	 9BpLL+5YKxTYiTecaklX36SRS8jn7jvwf/APzUhwd/sMb7RiO19MlMX506fDH6V/Ime7k
	 k/WeHcVC9UShW/gMX1IRYSblImiBg3WYlJMztwE4rwlqF8WhDbn/f+4jx+w5ciK3Gag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZlDTa7KI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C43606A32C
	for <linux-mips@vger.kernel.org>; Wed,  2 Dec 2026 14:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83C43606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=ZlDTa7KI
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-491846221ffso11524606f8f.3
        for <linux-mips@vger.kernel.org>; Wed, 02 Dec 2026 06:36:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796222214; cv=none;
        d=google.com; s=arc-20260327;
        b=hPBBXHw0AYzvekN3lTeOuKP5SDyr/a9TbFMbH4d6dgZAoIVP80D8iSXFXJnMNyslA1
         CkuZQ3jDJJIwPTj7kr4bmEosuCI1p28HDxgMZvrI2+DHYZuDbnwh6p6KJobLoakEfAtR
         raKq/ij66TdxvdXKrg89tBIK+5ClGZn5p6Qd0vsNY6Vgl+dJuc8zrz5etmi6d0eFbyJQ
         hZbMsc2tfKi0yboC+xFZiN4023Eyu3vltvImrXab2HVBxD6zcBIq1HmJcnACjbLgCJ+G
         4ofDzqchnnffoc+8zHc6++uL3VzqwKTqOm9NCJg29SPDlcMJHyKcaG4sUa3zNqil5gfj
         m/uQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        fh=Dl3HClLejOwZrngOViP4/IIbPuGCdBb1YfkfjjuC2Bc=;
        b=eJMDv1WDL9QjV+da2lWU5/aZ9VSwMQsiOQaK5nJrSZPaYSW/LAFB2em5G7To0rDUQl
         HCmTaJqUebhyDX4Bfiy+HwvLGSKCpqmq1aYtFuo+tv4yyZNzuzAfZ4fdevrly6KbCBrr
         o3gsKfDenEeUgCD788mml0VxQg6cMXfJgi+qm1QUG8rkURiMjN15tz7eYwQWBviLrAlh
         GurUKlJOpPDbcMJ5Lu3GWGgMGeLKuuZ/aEf0emVg7y9k1IQYrGStnPUuSDyMOI1VJBE6
         FIa2zLbggXQvR/Zdk6M6RQtj6RqPGhfr40btpcJZOgOqxkybgtfBKmqEnIAW/S00wcAw
         DhBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1796222214; x=1796827014; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=ZlDTa7KIu+eeSRtbSPGbuH4qvwnyOCtF9ZOR3/+b7BlsU293nWqC8c1K8RVZ/IxYzJ
         0aD1Gy+yk9fsNplmALPhD5HlHMk28TEp2oABD38C6NnTGYr9vVN4UzUoVmIyaHHznPzM
         pG7fS6XOIYAJm6xZTOzCENBXvWTCw1pPPFCw63YBBnzv0b02+tbDCbNjNN0oTjpi7F+j
         t1SUxw/mEB68M7Ds9f3Zgim+puauPCD0T/IjrD0PfDG3UMVuLK7ON49zLL8H2axlHcCl
         8/7T0rLhlVdYgZBpgrmsap+myzdiP+sPmS9CU0w1WWDK72ipwmI8m7vGdp+CfURqHHHQ
         OESQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222214; x=1796827014;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvmoN7SzOHwUJRHk83+Jje2b0oi9CllS8Th2tQe7slc=;
        b=0NtxA5//8t3ve4px8y6sjPRQllJlp1gu7Jn8rPuf0PUfeaPyN/Mq0HeCCbrnp6MBYf
         J5cpiiXFcqazAJ0f0zhdZs7+Kclx0EbcWrrRUZmMsIGSCAdkhhBaxEQp8sHViPb7JUEM
         UCuxiHym+TYvJfJC4xCHfZsh70L5qrTZVZEj29lrdt9cBfOClxhONmfdF2DSj6D2G5YZ
         dLSRA7L1tem0kgdED9gzIk/1grpoU5LJ74HVY2XtAw2p+29U2FFjeYXgza1ZIeIVuAio
         p50B0czDUyUX24SYKRK87qmreCVJ2YoKnrH04Zz3tmVWH9ZWMCqD8WxWTMjpow23Cqed
         X7mQ==
X-Forwarded-Encrypted: i=1; AL+hErGdG3Amz2b2QnpR1Q8Xx/lcisDULgGC+kMvNn7m1PBvJ0sIuX7PI05IYfB/Mg1fI9iQARsFzysw7Uah@vger.kernel.org
X-Gm-Message-State: APuU4Z8wcBB66+nXwMuPRT76tuKNw8i1q3pZWseoia/BfWQ7kRuO3jvq
	YVccOFc6Or7SVZuY6dnJ0j1hlBy3uHH5cfzwgr7YumqKnaPMJap7oiopu0VpkFMYyVw+tGTWkAI
	MXzx1zMqu+117TupIl4PY0pB1hNtMG1QCLtNlFy5AqA==
X-Gm-Gg: AZFdTZdsynVnSsWcfbffzR+x6mrlIbGPYuut/apm3QtC0yNqlWbaj4GhmSzSStWN9fX
	6W0Gs29RnjlfF8YUEVfZi/N8cpllWaaFPPguv3B3K9MtQHJTOTe/z1fubMfAwZjiCMAEthqoRWi
	1bCbbgGWWcWdKF78iCPySBUg5pqsJ21tA8hAJPhk3bEnP9/8QaoBY+Xh43V2/239i9pvF0LznD6
	qwM6ZSuBDlIuQsazE8y5vH3Tja8kLmpqkcqqFYuhKuL9Fe5AfS5YZDUqAm+rkKqCkK/pLEvZpLL
	IGI35tO7FcbtycZvcnC9o/RHADqLiSpxqmHuNbmLj+BU4Zrr1UOcLVH7w9cgcnInlAUH900i0t4
	PcoreAJ+j+ZEhx3Kpc/AKp199xNWcAQSlaF7lrhkneAXqSLX122UkKhFFiosA+KlIC7oHu9hCew
	nAOPagi7iN+xCYD87ldccSZxkDh4QQCPofSRJNbP3GlkcReuj6BIGn7g==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id
 5b1f17b1804b1-4bb887ffee2mr767556035e9.9.1796222213652; Wed, 02 Dec 2026
 06:36:53 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com> <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 2 Dec 2026 20:06:42 +0530
X-Gm-Features: Aa3M54pao9K9wql_N45GKeyc0PHc-VugHBlfJcqDzi-GKBAvUpWGWCjBhnlcoDI
Message-ID: <CAAhSdy3LNa884g5rLf6azM2VdU_oat04kwxtqdTeAS-8iifczw@mail.gmail.com>
Subject: Re: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
To: Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen <chenhuacai@kernel.org>, 
	WANG Xuerui <kernel@xen0n.name>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Andrew Morton <akpm@linux-foundation.org>, Kairui Song <kasong@tencent.com>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>, Bibo Mao <maobibo@loongson.cn>, 
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, x86@kernel.org, 
	"H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Jonas Bonn <jonas@southpole.se>, 
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>, Stafford Horne <shorne@gmail.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 10:38=E2=80=AFPM Yeoreum Yun <yeoreum.yun@arm.com> w=
rote:
>
> The behaviour of pXdp_get() will change with generic compile-time folded
> page tables. To prepare for that, rework get_hva_mapping_size() to avoid
> passing the address of a stack copy of a pXd to pXd_offset(), so that
> the folded entries' value is ignored.
>
> Replace these uses of stack-based pXd values with pXd_offset_lockless().
> There should be no functional change.
>
> Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c=
9@kernel.org/
> Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
> Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
> Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>

LGTM.

Reviewed-by: Anup Patel <anup@brainfault.org>

Regards,
Anup

> ---
>  arch/riscv/kvm/mmu.c | 20 ++++++++++++--------
>  1 file changed, 12 insertions(+), 8 deletions(-)
>
> diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
> index 738d9ee1eac9d..5d5225f006ee5 100644
> --- a/arch/riscv/kvm/mmu.c
> +++ b/arch/riscv/kvm/mmu.c
> @@ -450,10 +450,10 @@ static int get_hva_mapping_size(struct kvm *kvm,
>  {
>         int size =3D PAGE_SIZE;
>         unsigned long flags;
> -       pgd_t pgd;
> -       p4d_t p4d;
> -       pud_t pud;
> -       pmd_t pmd;
> +       pgd_t *pgdp, pgd;
> +       p4d_t *p4dp, p4d;
> +       pud_t *pudp, pud;
> +       pmd_t *pmdp, pmd;
>
>         /*
>          * Disable IRQs to prevent concurrent tear down of host page tabl=
es,
> @@ -469,15 +469,18 @@ static int get_hva_mapping_size(struct kvm *kvm,
>          * value) and then p*d_offset() walks into the target huge page i=
nstead
>          * of the old page table (sees the new value).
>          */
> -       pgd =3D pgdp_get(pgd_offset(kvm->mm, hva));
> +       pgdp =3D pgd_offset(kvm->mm, hva);
> +       pgd =3D pgdp_get(pgdp);
>         if (pgd_none(pgd))
>                 goto out;
>
> -       p4d =3D p4dp_get(p4d_offset(&pgd, hva));
> +       p4dp =3D p4d_offset_lockless(pgdp, pgd, hva);
> +       p4d =3D p4dp_get(p4dp);
>         if (p4d_none(p4d) || !p4d_present(p4d))
>                 goto out;
>
> -       pud =3D pudp_get(pud_offset(&p4d, hva));
> +       pudp =3D pud_offset_lockless(p4dp, p4d, hva);
> +       pud =3D pudp_get(pudp);
>         if (pud_none(pud) || !pud_present(pud))
>                 goto out;
>
> @@ -486,7 +489,8 @@ static int get_hva_mapping_size(struct kvm *kvm,
>                 goto out;
>         }
>
> -       pmd =3D pmdp_get(pmd_offset(&pud, hva));
> +       pmdp =3D pmd_offset_lockless(pudp, pud, hva);
> +       pmd =3D pmdp_get(pmdp);
>         if (pmd_none(pmd) || !pmd_present(pmd))
>                 goto out;
>
>
> --
> 2.43.0
>
