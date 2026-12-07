Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658143;
	b=RClTXh3X7hNMAXkLNehZXO+x0XvcLGMtUQsPkq5H2U7BcA5nnbWedwhN8lMhLZ7aZkH/
	 6biPgnbhNZUwQCM7kDyhMeEGBUL7GCQoEaCZ+MJGz9iCfbBr/vFFbr5OEYPObm9eTSTOc
	 CEhuqJODybUo6JQ/HUfFjli5huQuh85zrL9MXoI7/fW1qsJKtLzcb1ZEgz0hKdMQcUgHN
	 qjiEMaCVmh2puwkpN3r7BRydh9gXUjzM+93+opB8f0Xd9uzcE71Cjxz/FRWu+rDdzCH3A
	 v878+ZMtVawwMkQOkw8zG9IDj0NLrbRKI6A7Uw4AR+dO8Trc92+9/33mHOGsHt3WJqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658143;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 X-Spamd-Result:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id;
	bh=Ubgm5UqYyvwOi2RCZhBydw1Bibh8FJVN93BdDWQZWI8=;
	b=QlShngDLhMjwu3imX4Ri0WmHq9RT/DRJ1gQoIABNBpD9bn1GJrjrPnEESvOQIBWM9grd
	 ZIC30K1e3WjPqSnlRc9AsrFMln+ui9pd7fomHMx01qg8eAnPBCQrPTPNELucuOgEEbzJ6
	 dDzamChw7jOwitS46VAGCIFmpkD/s/98cwksp2KPXIzdyL14WLYOxJXwQQpmdv4ZnbVZ6
	 Pvudd3zGE5FLNudT4s1ZW0ahKTGWLL+tq8CCz1wLXiF+d8k01qerxVmn1rfWZ81uXqf8n
	 ZP7ZhcV2b5OgzoFXougTD6Cqpgb5CiZS13yFROYpuexaWLtsHKOEwJEsOvxZHmZoEZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QBkDiFC3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zzm+4czX;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QBkDiFC3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zzm+4czX;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C9C9606A326;
	Mon,  7 Dec 2026 15:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C9C9606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QBkDiFC3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zzm+4czX;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QBkDiFC3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Zzm+4czX
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1015F22863;
	Mon,  7 Dec 2026 15:42:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796658141; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ubgm5UqYyvwOi2RCZhBydw1Bibh8FJVN93BdDWQZWI8=;
	b=QBkDiFC3HmjfDMPf6d1/lDLmfv35O466d+VSV9yOz2vHGJa9gWSqcZ+/5OctrlYonffgLM
	NAC2HJ3PUTK+AgoUvGXSO3fdbMTbgizfTG2Dis9bC2XKKlobHvMxcSfWBUHDKswKwkTXha
	JotPI9zfiC+w6QTyJmH4Md8xr86pysA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796658141;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ubgm5UqYyvwOi2RCZhBydw1Bibh8FJVN93BdDWQZWI8=;
	b=Zzm+4czXU0I5NofxkTaAHEqoakxTt2+jIC7N1EcaUua+kyPPSimmaT7TtTKntCbhZPYIKn
	NFQ3XAV80HXVf7AQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=QBkDiFC3;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Zzm+4czX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796658141; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ubgm5UqYyvwOi2RCZhBydw1Bibh8FJVN93BdDWQZWI8=;
	b=QBkDiFC3HmjfDMPf6d1/lDLmfv35O466d+VSV9yOz2vHGJa9gWSqcZ+/5OctrlYonffgLM
	NAC2HJ3PUTK+AgoUvGXSO3fdbMTbgizfTG2Dis9bC2XKKlobHvMxcSfWBUHDKswKwkTXha
	JotPI9zfiC+w6QTyJmH4Md8xr86pysA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796658141;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Ubgm5UqYyvwOi2RCZhBydw1Bibh8FJVN93BdDWQZWI8=;
	b=Zzm+4czXU0I5NofxkTaAHEqoakxTt2+jIC7N1EcaUua+kyPPSimmaT7TtTKntCbhZPYIKn
	NFQ3XAV80HXVf7AQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B219C134C6;
	Mon,  7 Dec 2026 15:42:20 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id IZudIdzTFmsZNAAAD6G6ig
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:42:20 +0000
Date: Mon, 07 Dec 2026 16:42:20 +0100
Message-ID: <874icpqeqr.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: "Imre Kaloz" <kaloz@kernel.org>
Cc: "Takashi Iwai" <tiwai@suse.com>,
	"Jaroslav Kysela" <perex@perex.cz>,
	"Thomas Bogendoerfer" <tsbogend@alpha.franken.de>,
	linux-sound@vger.kernel.org,
	linux-mips@vger.kernel.org
Subject: Re: ice1724: identifying the SGI Tezro's on-board VT1724 (no EEPROM)
In-Reply-To: <31cb951a-bc28-41f7-ae8f-87413a26eeaf@app.fastmail.com>
References: <31cb951a-bc28-41f7-ae8f-87413a26eeaf@app.fastmail.com>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: linux-mips@vger.kernel.org
List-Id: <linux-mips.vger.kernel.org>
List-Post: <mailto:linux-mips@vger.kernel.org>
List-Help: <mailto:linux-mips+help@vger.kernel.org>
List-Subscribe: <mailto:linux-mips+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-mips+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-mips+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_TLS_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[6];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 1015F22863

On Mon, 07 Dec 2026 13:25:21 +0100,
Imre Kaloz wrote:
> 
> Hi Takashi, Jaroslav and Thomas,
> 
> The SGI Tezro tower has an on-board VT1724 with one AC'97 codec and no
> EEPROM, so it reports the chip's own subsystem ID, 1412:1724, and
> ice1724 sets it up as a Chaintech AV-710. With a "tezro" model and a
> matching EEPROM image it works, so the question is how to select it.
> 
> I could match it ahead of the AV-710 under #ifdef CONFIG_SGI_IP27, but
> that puts a platform #ifdef in a PCI driver and turns any AV-710 in an
> IP27 or IP35 slot into a Tezro. I could also take "no EEPROM" to mean
> Tezro, but I don't know whether every AV-710 has one.
> 
> I'd rather do it on the platform side: the IP35 code knows a Tezro
> tower before PCI is scanned, and the chip is always at the same place,
> so a header fixup could give just that device an SGI subsystem ID
> (vendor 0x10a9). ice1724 would then need to use
> pci->subsystem_vendor/subsystem_device instead of re-reading config
> space, and the Tezro becomes an ordinary table entry.
> 
> Would that work for you? Thomas, would such a fixup be fine in the
> IP27 code once the IP35 support is in?

Sounds reasonable to me.


thanks,

Takashi
