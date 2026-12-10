Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908325;
	b=EGHhtz/RBaj/p935jk3/59jObiSE+q4/hTge+PWWSdwkDbwWy4b+XiIjX6p5qiLVrHdM
	 fJ9FPPqTOtk1rDmNEBuAN66c0X1q2wB84djzEUv9hS1pqey/Wfg1S+Y9gN58sCCqOl74o
	 3+EO1qGbgFJ7vUVWJKzcQfNsDLTpkc9jyvhHZTdLYpI36PoIOuHpR4L0Op5DP2oYOl24t
	 WewN7/+jiu3rArMR4c4NHbNmRDd+GQp5JLudlXsSUpfDaRnMtZOYGArJqaP+RBZJFxtay
	 TQ7df7MPDfxKkcpp+Kp+ZQMgzajvaQuQeKxcgwHMRu3IibmQEuVl5w1Yue1diqloP9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908325;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:
	 X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=I/F/4Y6Ju4CxfkQFdG5KJ2jwAjiZCnPsnlZAxIUdL2g=;
	b=fzwkDO8BCIQyFVseen/2ZsWlljESQF5r1BQYvOcx8EXHVpRxFcya5jS6KLxgS94DAqOC
	 pNC1grTum7IPtzLFnUfGL+E55nLG5uDOWCkHJyjQNR51FyIeGru0tN1oXC3OZBMZcrQpu
	 nmQ4qMqHpGewyDq6lDcs/RWoVjvHbCfxd1djq3OVzxZIFDmp47PIX73cxar4govnjmYDM
	 pv7myqHRyBBMa+8qYVEXINcBgpgdx8wKlN4+b1GXqrItGJYeK3tD/nnbHYTVaMgh9tvA1
	 flSQ/cy+oMRcwmo56FMr9Lt8GJCDohDYrKwmqr4HrQLVP4xzGGVxN/zbWFeurjSsNWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=exVWU0L1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pfA3y5Lo;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=GBWTpLS0;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="WSR3/uLq";
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A77606A325;
	Thu, 10 Dec 2026 13:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A77606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=exVWU0L1;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=pfA3y5Lo;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=GBWTpLS0;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=WSR3/uLq
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D096221C83;
	Thu, 10 Dec 2026 13:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796908323;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=I/F/4Y6Ju4CxfkQFdG5KJ2jwAjiZCnPsnlZAxIUdL2g=;
	b=exVWU0L1/PBQVYwfxgA69YGWqU3Q3fTyEubjF4nGcwdBDdtxzMOfs1HMHHbV28XpqiStWQ
	CLOHg/wRXY8peCeaN4GRNFC1E6K3KeCeK0gN4LWcdmMlSsu3oQq/HNDgB+trWJ54JdOY5R
	YGYbaHQH7i2B5cIMS8JlQT/1I4QiZEI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796908323;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=I/F/4Y6Ju4CxfkQFdG5KJ2jwAjiZCnPsnlZAxIUdL2g=;
	b=pfA3y5LoTckgMMEs3GfPVClF+ppjtZyPE2P2gbhvujOUB8Ts2+iwlIdtvcdjYIDeTANVBC
	bcOxdGqBImo3/4Bw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=GBWTpLS0;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b="WSR3/uLq"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796908321;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=I/F/4Y6Ju4CxfkQFdG5KJ2jwAjiZCnPsnlZAxIUdL2g=;
	b=GBWTpLS0lIb8t8BIi87vdTEZHNIndX/xx8BcoXr7aPHAPuA8QzWTq8TTU4O4HMXTaS88tL
	tF8N7IeziXyEYGe0fb0j7QigB8vJ6My+cKMWyDXgXiqlRkuA5Z44Wys7xRoiJEtYc6lRhu
	CvXUVsQRwu+/xnbm+sGgP8O5S+AfmZw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796908321;
	h=from:from:reply-to:reply-to:date:date:message-id:message-id:to:to:
	 cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=I/F/4Y6Ju4CxfkQFdG5KJ2jwAjiZCnPsnlZAxIUdL2g=;
	b=WSR3/uLqMsXYpEWusPYxzFzRDV5gYEH0E+zA1sMYnLnMwP+Q0i9pKBPQj2IaRzE8JIrxns
	U2OIcFXsaUyEYyDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 776E213682;
	Thu, 10 Dec 2026 13:12:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id cDv/EyGlGmuUIwAAD6G6ig
	(envelope-from <pvorel@suse.cz>); Thu, 10 Dec 2026 13:12:01 +0000
Date: Thu, 10 Dec 2026 14:11:59 +0100
From: Petr Vorel <pvorel@suse.cz>
To: Rob Herring <robh@kernel.org>, Bjorn Andersson <andersson@kernel.org>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
	Luca Weiss <luca.weiss@fairphone.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Sreeshankar K <sreeshankar0910@gmail.com>
Subject: Re: [PATCH v2 1/1] dt-bindings: clock: qcom: Mention also SM7225
Message-ID: <20261210131159.GA206249@pevik>
Reply-To: Petr Vorel <pvorel@suse.cz>
References: <20261201141508.70243-1-pvorel@suse.cz>
 <20261208161459.GA447111-robh@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208161459.GA447111-robh@kernel.org>
X-Rspamd-Queue-Id: D096221C83
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-11.21 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	HAS_REPLYTO(0.30)[pvorel@suse.cz];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	RCVD_TLS_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,fairphone.com,kernel.org,gmail.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:replyto,suse.cz:dkim,checkpatch.pl:url,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	TAGGED_RCPT(0.00)[dt];
	RCPT_COUNT_SEVEN(0.00)[7];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	REPLYTO_EQ_FROM(0.00)[]
X-Spam-Level: 
X-Spam-Score: -11.21

> On Tue, Dec 01, 2026 at 03:15:08PM +0100, Petr Vorel wrote:
> > SM6350 GCC clock bindings are used also for SM7225. Document that.

> > Follow-up: 134283324d404 ("arm64: dts: qcom: Add SM7225 device tree")

> Not a standard tag.

I'm sorry. Lesson learned to use checkpatch.pl not on the file, but on the patch
being send.

Shell I send v3 or Bjorn, can you modify the commit and rebase?
Or too late?

Kind regards,
Petr
