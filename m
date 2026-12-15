Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295896;
	b=iC2b6acNvA/rWtuuHX2ZkiCUoYRvXo0ZHYVUABP5dHWpf+chznoarKS2oAgnm302Bc8G
	 GaA1gBLEnni0379vXfFWTsT88OiDgtgiPorSr3LYPf1cWWoci5YTGi6LVEs89rE1taDYt
	 SeEjqgZF5PsUoi8e1aJSwsKb4C0ACLM0QehVvyC00dxgu+Eamsaoauw98QpKcAayMb8Gb
	 VdQ0Jglc4UIs5bRreD9Z3WKTo1szb5940Q6B8MRr4rfueIQ6lxLp/y9v7Q3U4XZil4Plo
	 Qi+P71DSHysgi+NLun8j3z6Ry0Jd//hLcHD9prxd/dYC7VXZuEkt72XLUn8FtvZnZqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295896;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	b=ekeWZ90F0YUI5AS4A9MZZZ0NtzSakSc3kPVFZC83HiAChRcnsGjd8DrihLbZb0y3eE1U
	 vuDW9kE0h2FfRSLuC+OQ+8tqbOCHnHhZcZIrAUCT7q7kaz86xEpt4My+UU5IwBARezbqv
	 kFGzJVALBNyyTcTQ0133qcUZD4Yaooo9bGWSjsa8MX8LlvMDGe6j4qzJcBT5wjBvLWTix
	 K5e3nnfyLaCu7gU0ewLJwzwN4G2F8bKd7mZhi1gUoOUv769z82EBvozI89SRF/fata+BQ
	 K80hf7vOiI9s2UrDKJ25jSaix4LElXVAg2cJI3s4dpf9Jryv0Mzf2GLdy8nscCAyYmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JF/iakXs";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9289606A339
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JF/iakXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 920411F01574
	for <linux-mips@vger.kernel.org>; Tue, 15 Dec 2026 00:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295896;
	bh=Q82/pRq4NGHLxDTZAweU40boP4sw/UK/oZ3iuVuUMlI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JF/iakXsNqK5ON0UIl8lUXq7AoAkKE9g7CDs8DudGWZzKctTIUqKsgcrBx2ZU2lt+
	 RFRRuOWP0MdfZ++QaGrv+jO/X6Te4ijBZ9xOFCeq79D4kJdbtR6so7NdNmdR2ZSU/l
	 Sy6VpAMKbur3AdGete219XTkQHdUEjMbnTwurhgZ7THobUPT4IOrLujwBEM7j6+hcL
	 /RDe6rSpaV9QyJU3hMs4C0ew9MrTre3m49G/tjDG+ESC36ggcPVD+HQzmevcThDmMq
	 B/Wt0RjQNbm0slJT0nFjOBleTu2M8zW1wNj1BWBIJ/Duupriz8+D0G+w4rUMXEI3Hc
	 DNSgQoNF9LZIg==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94b067cc4bdso27710985a.0
        for <linux-mips@vger.kernel.org>; Mon, 14 Dec 2026 16:51:36 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHV/rVt5FPfs0TFn8Si4Z3YZmciVdAh9fB8aP4d6P2JpycKBmk0tm5x938NXlK8rqbxDG648XwbML/s@vger.kernel.org
X-Gm-Message-State: APuU4Z89R61drlzeVxu6xOMvGGAjsTVNFs+UypmkLPwaAJZ2/Sx9kqiC
	cOz5Pm3x+3wCycS6aTc3KZsa1AfIWmxueTW7ESuB6+BFg+1pYqW3frvibbZSYZTIFsMjA25E+Bq
	zBIfZurmKiqcKV4nJq8a+51ZolPM4FYI=
X-Received: by 2002:a05:620a:f04:b0:94a:73ca:671f with SMTP id
 af79cd13be357-94cae950cb8mr106202485a.38.1797295895525; Mon, 14 Dec 2026
 16:51:35 -0800 (PST)
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
 <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com> <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <20261214152708.56270e66@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:51:24 -0800
X-Gmail-Original-Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
X-Gm-Features: Aa3M54rXRvxKqTK49oF27tMHIieTKEgGc6g5_1XsZSw7plf6g0nL-IpKR9xcWAQ
Message-ID: <CAPhsuW67tGOAQQn1M4_rrOFW-g96Qo+Skigo_PMg5sLmaRDp4Q@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Steven,

On Mon, Dec 14, 2026 at 12:27=E2=80=AFPM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 14 Dec 2026 10:48:15 -0800
> Song Liu <song@kernel.org> wrote:
>
> > On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrot=
e:
> > >
> > > Hi Masami,
> > >
> > > Could you please review this version?
> > >
> > > Hi Steven,
> > >
> > > How should we proceed from here? We are already at 7.4-rc6. Shall
> > > we add this to linux-next soon?
> >
> > Hi Steven and Masami,
> >
> > Could you please share your thoughts on the plan for this work? If we
> > decide to delay the set, maybe we should land some of these
> > s/inline/__always_inline/ changes soon?
>
> I would rather have each of the subsystem maintainers pull in their own
> changes. I could take the ftrace ones now too.
>
> If they do not and they have no objection, I could get this ready for aft=
er
> the merge window and make a release shortly after -rc1 or -rc2 comes out.
> Then we can give the maintainers the rest of the release cycle to complai=
n
> about it.

Some patches (17, 19, etc.) in this set apply s/inline/__always_inline/ for=
 the
tracing subsystem. Shall we apply them to 7.5?

Thanks,
Song
