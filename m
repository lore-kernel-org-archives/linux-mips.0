Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643325;
	b=wglIptJ+vIVo+CxMUxqk/bKRwzWGWDzF0HYPO+tWf4R0XEEThAvP1jL6a71e5wSbQvO7
	 tlzLVtcVw4uqjizyIHvy0Q2w4kfF9xk1ABHwSlF5OCJherlurjphfDbFnmhxpFyrw7OOi
	 OgqR/XxurvXCBhLdkKIGDPprjRPaMWdXtXzvJZHbKejoOPIT+aXNmO8045EenCeD598K6
	 iBq4aUDnibrjSPaMIqFZFeVCnO2H5VVc7UdYKFpr7PDpeMj55DXQZ5VXKZ9/JBiNeA8DK
	 axpS7C/kJZRFfqh6GvkIhT55TFeOef5g+CTJprHJro8Tb/8aSex8MoNuryW/G/A1zsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643325;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=+jk4sg+ErLpNzWYe25SUHtIySBNp+thDar4Au0d6Qvk=;
	b=djVJr2PXX575XKbqnCXDIzN9XTZozbbPE5Xd2UohIWPG64yh7jpCCQwZF3JK1gRBYgpF
	 9ApwKiXsGbRbKoerqJwnLpNrj/UK/0E8OujTFgzlp5R69mpdk6wesu6V75+KAgruONb8U
	 ZKnsFR72UJngia7ktQPoVnRXcxIPTMF4SZvGWPhuJM9rkhTAp1y4ZGU2ydMw2uB59nwQ9
	 ph4wTVekNQ5HFC7fCXe0we0NPVC/k2ALdzDjajpuH1F+8GjXJCHYJHdtPXRGMgm+wQqu3
	 r3r1CAiixTHT+/lw/DoMg6Am93726Xeylt/jQZ8uKod47rCIekt3z/b76traATl04sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxcVyy4j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3B1606A322
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 11:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxcVyy4j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B4051F00A07
	for <linux-mips@vger.kernel.org>; Mon,  7 Dec 2026 11:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643324;
	bh=+jk4sg+ErLpNzWYe25SUHtIySBNp+thDar4Au0d6Qvk=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=fxcVyy4jOtGH5UuNSx7A36eWA2s/BFscSzOnCFlQp3u187FqjU+8iCqWfeV+z7PbV
	 c8tRKPTAupysR3gwuLzGGAP2q8eczouPJcVHkohCE8F9wF85mwSKdEyqF/Gn/Sn7Vz
	 U5Wi8pGln38pbmrfMvtSSmX02H6L5u6lMKvNb7RlE8aymgiNI91S4wp1ZFj2UNm8aW
	 6eL6CSiUC7B4CWK1B/QjAwhRD+6Abu4ByHphkY07VzqG1iqkey07p08ntSNO8PFyTK
	 IjABb2lkdYRw0xNlLIjsqd4UWmwFiR/UeIgOhePyJ80nvbOACN5YidfX+Kao/sF/Mt
	 fpHQlGYL4fcrQ==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id A95E1198004A;
	Mon,  7 Dec 2026 06:35:22 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Mon, 07 Dec 2026 06:35:22 -0500
X-ME-Sender: <xms:-ZkWa7JQB_eoFkgebgooAhL6I_HuS3WH07lY9QXUzu18IVha0LRzAw>
    <xme:-ZkWa58bRFz-jWlnuvtYw-2fDFzrwn2t6yIb_VaVMgU8BVkOEJZsW_o7pA1kJOmia
    043McbiaFq8Zv1v_GZRWLs_n_dveDVV6izckeIm_-JK4gJrLBvAcblp>
X-ME-Proxy-Cause: dmFkZTGvrLMvSnb7vdOk+2L00jD4Bp85j2n7sDRO3Z4MssFNVhvcokfB8zK/HhMgoPL4s9
    1SD3Mml8aLoVG3C+YsSxmfuG398qDlsDf09D+1AYcbmxBmMd1348WMChf2O31u+xeXo5//
    QKjEc3UY4eBY9et1XoBQslRv0SVIpiQPnzgQszCA2OaY2E3HEmSL8v1Wo0ALCwWzOePTbr
    wUNYLMrF0JWTj+biRfz9rzA0RbDXK5aFDvqNfr0kuBeVJrFGy/71Xp+EaiQq66QwAZQnjc
    78CatqjxtSs3h9RWAOvK8XixxrFOIPbbsWd7LFGjbZEmp7LnvlGMLR66NHS38GikGPcXSq
    YW5gsD+DGwtl4ol8A0yXyxiln4d3wV/5cEjIEFz1JtG0F2y/ndHD2IQkHR/Liw7z4PGtzK
    29NSjMpMIbngCRbsZVaLXLPyJN4x733NWpn0ilKyRoa3Tq7ZAVLsvmmi+KfPcxt5tE+cFP
    81ZQisogLU7f+SLvqh7Ksp9LiC0jKQnOnClARS2rOb1Ke7ysLy5huY8efikbZMt4qkWzk8
    gQf7/zwGgmMCVVLpXrqqXbnkhaZurwesyBe/h1zxWHiIqN1RA5KavEftZ2Kwnq7oPLXry5
    YMFhgIQW6DeM/uHcwTM9fIRA+tAaqcu4wKB9OmqCPpFVKIXOjrLetifKmK6w
X-ME-Proxy: <xmx:-pkWa02sDzUG-h1kQS0D-XVxzZDrNCLl7mMPFSUHArvqCe7--aLO2g>
    <xmx:-pkWa19xomTErYI9ErsnyhII1eoydk67r_MubNRmOTLALAL39sOUiw>
    <xmx:-pkWa1MyrFNK6GTxtSYRTXu5v5ZPD0En8R4JNlerVCjZZtGGspg1OQ>
    <xmx:-pkWa5cprTmf3uCfVsQOKJjGefhnc8czcfChcagiI-sHY93DfcnTvg>
    <xmx:-pkWa0UcYqD5gS_0E2orysEcPV38OV74_5llxwSGThKCHCvXa4QeeZNn>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 97EB92F8005C; Mon,  7 Dec 2026 06:35:21 -0500 (EST)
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
X-ThreadId: AYXulGLqK7HZ
Date: Mon, 07 Dec 2026 12:34:57 +0100
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org, linux-kernel@vger.kernel.org,
 "Lee Jones" <lee@kernel.org>
Message-Id: <33c9c3c5-30f6-4d16-9303-b83b5ddae310@app.fastmail.com>
In-Reply-To: <axVAORrsIw-tIZFr@alpha.franken.de>
References: <cover.1791890466.git.kaloz@kernel.org>
 <b7cfc6e2171c2fdbda2b37fb2b9d3816c297b42c.1791890466.git.kaloz@kernel.org>
 <axQRUmXg5T-dloVi@alpha.franken.de>
 <27fba7a5-0925-46f4-a522-f54f4108b4ca@app.fastmail.com>
 <axVAORrsIw-tIZFr@alpha.franken.de>
Subject: Re: [PATCH v2 13/53] MIPS: SGI-IP27: add the Bedrock hub register windows
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Sun, Dec 6, 2026, at 12:00, Thomas Bogendoerfer wrote:
> On Sat, Dec 05, 2026 at 04:07:11PM +0100, Imre Kaloz wrote:
>> Hi Thomas,
>> 
>> On Sat, Dec 5, 2026, at 14:27, Thomas Bogendoerfer wrote:
>> 
>> > why not the name file bedrock.h ? 
>> 
>> I named it after sn0/hub.h, which it sits next to in agent.h, and the
>> old IP35 arm there already included sn1/hub.h.
>> 
>> I can rename it to bedrock.h in next round if it's preferred.
>
> as everything talks about bedrock, please use bedrock.h. Maybe instead
> of HUB*_IP35 using BEDR* defines would express the same. But I have
> not hard feelings about that, so depends on the amount of work needed
> for changing.

Done in v3: the header is sn1/bedrock.h and the defines use a BEDR_ prefix.

v3 follows shortly


Thanks,
Imre
