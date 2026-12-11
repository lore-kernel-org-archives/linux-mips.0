Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022149;
	b=4gFWMt+tSWADSM4dJvCFqSqlTgfMcQgb7gUqIaE6BGm8Cf3IzsCV1h7dMkyA0bJecHZj
	 MfpzKSK1sqeWbK5iGyy+tdQedBOiudK2aucDuMZFGnxKQFd/vjxgvkKTdJ7JruxvhMxoj
	 W6qUTlR8dneB7rsV7EA6rhQKG9IdQyzSs1yJ0/Iqys1+A++nvG6djygX+/vHQKAevLvOO
	 VrbYyeZP0ypHaiqIXnw9QW+ehnxqkSpLWYnlU7kDi06djrgwrEP/T4YbxTpHvpdUIdES0
	 jS4VHDu+Au/Zl233pNYyg9n+aJEk8tHcdfPvioGsWDIocbdRVbMzmNuZGQRn4C5NJ+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022149;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=COM50pU5sgcpybxPDAmF91XvjugadNvnzv2/K1o9zTw=;
	b=t5EXaPqaPLQd/5OEFL4s/A1ZrhNVsGLZNtUXZ1Xkx6e3Gt1hitQaE2oM5Tz7IxB1DPIv
	 HPr6m0uSCbvq6+fjjAROXAbaC39Qzg0hkDDun+BYBsHSU3ox7dyUwRgBrKMatc0d2e0Dh
	 Vp6WpWmJHw4EgUq6j9RITnYwu/RTibxtx7szGOwU0vYaS1oVUsbopKKB0Hgnx1vsXuoIZ
	 o64PVQna31lEa4QQNrTt/7iCZ9JU4GNgQ6LVdemW7NP+ElBj4JgBgrrlL9coxSILUiDgu
	 27iscZpCPzKwDwC9y7cxdJIm3rYAZQ2sPlYfb8Db42PwCaZ4tK1KWrKMasVbHilCwkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAx5TFHg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A1A606A6AA;
	Fri, 11 Dec 2026 20:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KAx5TFHg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1BB51F01568;
	Fri, 11 Dec 2026 20:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797022149;
	bh=COM50pU5sgcpybxPDAmF91XvjugadNvnzv2/K1o9zTw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=KAx5TFHg1miwDSZ/hArhblw404ZGlN3zY3OI0uZ5XefPz8bUZfEVqwsVObYAAJHVU
	 geNnghzcQC0dLf+RIREnwjp3qvjVXBocqD225R7dg3y/9RQebOGxLH3DvADXep7bqN
	 YinDnxwZ9treXtp4AoMKFQAZMguQGcPTUG5brn0U3xPUluy0vloc7hd20YRtC3aCEN
	 FgYmLO0s96Ug4P1QxIWen5sW3fnncOu1agRIDw0zW01w8Nkg5xJbR4vKtM4P3NNyHY
	 frjyTtVKTXCgL5pbwZf4hh8Y+E1OkPL8uWa2LPJcleYwPSlNAPEMeT057/fYW7V+CK
	 GoljBKGMLY2VQ==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id 16048198003A;
	Fri, 11 Dec 2026 15:49:07 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Fri, 11 Dec 2026 15:49:07 -0500
X-ME-Sender: <xms:wWEca3EBGi0XcrdXmPRjeMg2IbO3vxCetxJUBdBmbRqvcLKE0wHkaQ>
    <xme:wWEca_L2GL-0yV8R-7zcrWmmF59bUzXYD36vshe_CPEWoduKZIkCA9djicZs9L9yr
    C0N9HJI3UotmoqNPr31f_zDHYKJ-wgA7GMpv2DgYb9lmstl8EFf3Kc>
X-ME-Proxy-Cause: dmFkZTFpf7dCAB2OWG2fKwjDSSbjIByZ6r7MIb0Ovx7O5FuWv1tkxgZJ5Pffuubx154lQ8
    LC40w2rCMp5PNq+fliTiftOMzYhxiJP38ZZKdPZOXjFWqrFGJE5GV+HzqkEIcMCsOGp/3t
    jAGu2Z1qAWKuDbc2gavNx7iCFnZpfW8rYZyNcupNdK4w9/8EpbqrZ1INtLF4aLuJCTomZ0
    VCtOah6uAHXACakdzGKaX925qxrNWrsAyNxkuxV5xLbND4OnF4OnPCc7FP7lwohYyY0cKI
    iSLQEyUjyqoc3CtbawwB1pE+lI/9zk4aKa9592ddURMrHs2hTs93S06o4Uq8qtSFmJQHO1
    vNPQ9+y+6RzEXt0o2d9dTayG/GsHxCh0zlRojZyQuXSKkVOun6v0uw3l/tTRva9OIhEg1s
    rFDKB1LXBgge97TcNIy9PxeaD31OilbF204tGDhK8+ge357AyDGzjZHrzw73iU1VXfqmXc
    A27iPkB/iuF8i676bbbomHpKSfD0JMyYGvyQ8HlgA9ssC6HaLjMi8HtFVR/YP/YyOLYlbW
    QrnfMjhDdjz29pduw/wC2nTr9K5752YGQNft8bSr6Cae0XwPiOC6X5fbmVNq/6KgSa18aS
    YPkywR4ARhzn/XCZMwRIX9+1Pivq2+AkScP4aK+Y2KYiG/TiWGdpJ54PF06w
X-ME-Proxy: <xmx:w2Eca7LD8TCjehbAKGFevvdWTZuZYW_rQOa88EkSj3sk_wCKxyrWkQ>
    <xmx:w2Eca2L_CDSKRUTp1bzCGhxqxlHSIwOZDorfNtto49qzMIzrCfM4cA>
    <xmx:w2Eca4vWiBXwJMozIkP3H7oL_KOx0WnE5VoQT73gYxzGvm-82MU3bg>
    <xmx:w2EcazRJSEeN2ceAema0NJaZKlInG9LLpViCuVRk9YJ3w2QgTi9yjg>
    <xmx:w2Eca-MYvYzp_U5PhXNYbR9tkwCYNb7Xy6nxLbWV7aKbwsNZrnXc2lG2>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 9BF6D2F8005C; Fri, 11 Dec 2026 15:49:05 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AcpMEPY0sVz-
Date: Fri, 11 Dec 2026 21:48:45 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <66633d64-25cf-4cac-89ad-e03d31018c9f@app.fastmail.com>
In-Reply-To: <axwSV8RZ_QdsOyhJ@alpha.franken.de>
References: <cover.1796598827.git.kaloz@kernel.org>
 <aa381e5f1cdc0c99d15d59657632dbf40ae14757.1796598827.git.kaloz@kernel.org>
 <axvjCb8zW73qAqNt@alpha.franken.de>
 <48e11577-c5df-4b18-a34b-6ce02fb6069d@app.fastmail.com>
 <axwSV8RZ_QdsOyhJ@alpha.franken.de>
Subject: Re: [PATCH v3 12/30] MIPS: SGI-IP27: xbow_probe(): recognize
 KLTYPE_PBRICK_XBOW
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 11, 2026, at 16:10, Thomas Bogendoerfer wrote:
> On Fri, Dec 11, 2026 at 03:59:54PM +0100, Imre Kaloz wrote:
>> On Fri, Dec 11, 2026, at 12:48, Thomas Bogendoerfer wrote:
>> > On Mon, Dec 07, 2026 at 12:39:26PM +0100, Imre Kaloz wrote:
>> >> An IP35-family chassis records its crossbar board as KLTYPE_PBRICK_XBOW
>> >> rather than the KLTYPE_MIDPLANE8 an Origin 200/2000 midplane carries, so
>> >> xbow_probe() found no board record and never set up the crossbar. Fall
>> >> back to the brick type when the midplane lookup misses, and warn when
>> >> neither matches.
>> >> 
>> >> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
>> >> ---
>> >>  arch/mips/sgi-ip27/ip27-xtalk.c | 15 +++++++++++++--
>> >>  1 file changed, 13 insertions(+), 2 deletions(-)
>> >> 
>> >> diff --git a/arch/mips/sgi-ip27/ip27-xtalk.c b/arch/mips/sgi-ip27/ip27-xtalk.c
>> >> index 5519eeb3f339..0d47e361d943 100644
>> >> --- a/arch/mips/sgi-ip27/ip27-xtalk.c
>> >> +++ b/arch/mips/sgi-ip27/ip27-xtalk.c
>> >> @@ -166,8 +166,19 @@ static int xbow_probe(nasid_t nasid)
>> >>  	 * need to probe xbow
>> >>  	 */
>> >>  	brd = find_lboard((lboard_t *)KL_CONFIG_INFO(nasid), KLTYPE_MIDPLANE8);
>> >> -	if (!brd)
>> >> -		return -ENODEV;
>> >
>> > did you miss to include my suggested change or have you found a corner
>> > case, where it doesn't work ?
>> 
>> I missed it, sorry. I'll send a v4 of just this patch using your suggestion, and thanks for applying the rest.
>
> np, I stopped at the L1 part, because I'm not sure whether a polling
> driver is the right way. My L1 driver is already using interrupts and
> supports console over L1. But I need to look closer, if combining both
> is feasable/usefull.

Fair point. I had a look at the ip35 branch in your tree, and I think
combining them makes sense.

The one thing that keeps a polled path in the picture is the callers
that can't wait for an interrupt: the brick type is read in
plat_mem_setup(), restart and power off run after smp_send_stop()
with interrupts off, and the panic LED/display update runs from the
panic notifier. Everything else (part numbers, the MAC address,
LEDs and display at runtime) can just as well go through an
interrupt-driven path, and that also gets rid of the interrupts-off
windows of the current version.

So what I'd suggest is a single driver: one parser and one lock,
polled until the L1 interrupt is set up and for the atomic callers,
interrupt-driven otherwise, with responses on subchannel 0x10 going to
the request that waits for them and the console subchannel feeding
your ttySC tty. For the interrupt it would need your patch that lets
hub_domain_alloc() hand out a hardwired bit (irq_alloc_info.bit), so
UART_INTR can be requested.

I'd rebuild the L1 patches of v3 that way. I'd also fix the frame
parser while at it: a doubled or shared 0x7e flag makes both versions
lose frames, and the receive buffer needs a bound.

Two more things from testing the applied part on a dual-CPU Tezro
today. Without 22/30 the w1 masters on the XBridge/PIC stall the boot,
and with 22 alone the bridges never probe, because 21 is what takes
the board part number from the L1. So 19-22 need to go in together,
which ties them to the L1 question above.

And please skip 27/30 (the topology package id). It only changes what
/proc/cpuinfo and the CPU topology report, but it makes every COW page
copy send a synchronous cross-CPU flush that these CPUs don't need,
about two per copied page on the Tezro against almost none without it.
I'll drop it from the next version.

If you'd rather go a different way, for example the polled version
first and the interrupt path and tty on top later, that works for me
as well.

> So just sending an updated version of this patch would be enough.

Done :)


Thanks,
Imre
