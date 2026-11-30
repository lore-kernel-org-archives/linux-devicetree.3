Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053454;
	b=kv1fduc1bnAdWyQVPd+GgsPAIM28KtREbrCy5tJsNOVdAV2WBaNBP0S3jtEOQb2bjLAy
	 rKEzPRmf25A31mC/ltU1h+DFuURn/sT+GwsDKvK6I+2y0nAvJjOCv+/Fi4rllpXnN46QT
	 Up+Onc9hYKHs0u7/IJAmQbzJcY1rM0lFDOWqUxZns8Uqq8AJ+C1whyW0SD6Qb+CQYuoZq
	 WQv6try2A26Ze6ejtCXXd0ws6tS2dGvqEOZaMgBPUMV5Hjz/lvuLJA1s9sC3VFDg3WhYp
	 IkBuBKsV27ivjxspIWl/StJVZbeieXvGryGa4TY/GTqxQLJZMzELs+R9yZliHu3zkjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053454;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=QxZoAB3fpzuZiFHFGNtTyXjGdMibB6YQjgJsJtnnbJA=;
	b=i8hETNorFftne83qkiLn8j3D0Maw/drjlJZ5ow2pdGMo7+0ztMHDmPBj0Pe1UYy4TeVc
	 VoAn8oFvFVIYX7A/WxR+dSIJtZLR8/NlLfWcfvelmTs9wBmB2XruMCboBRhme5I0CWsyB
	 Hime+tOhMaJUgcxyJC7edx1C15YfDyUC9n1opC67WWvqZ5g0M/ktUzGkdxr9CqiBiSfw+
	 4a9ROfGRwrSaFwLtt2DodOeCk7VKeJakjY+WDB9QXBC9tEUnivGD/pfQe37NJHlp3F+BA
	 XBUvoZYpb7r3uX8jQco+AkgRSAMgA678ORxcpI9LrPvGm3QQB+KKq98r7b00HjyO52Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b="hmJC2/qu";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=REEIeHhj;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D033D606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:44:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D033D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=hmJC2/qu;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=REEIeHhj
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id C031E13805DC
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:44:12 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 10:44:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796053448;
	 x=1796057048; bh=QxZoAB3fpzuZiFHFGNtTyXjGdMibB6YQjgJsJtnnbJA=; b=
	hmJC2/qumFgAvV6aJ0LjfkFgrWicKTFBJdNqcrQ4pMXgHAr7UuXET0VNICeXiivi
	BnGtO8Y45IuQyyCOiXjtukxE+AML+yg1dmMc3OOt+YsB38iJX49eavRNKqZengOa
	JpDrwalb24iMxphnTod3WHTyh0EUWX+8bkpSFKrXznFeuG03BRIQABbASTzeDxtD
	hSH97a3Kxl1OTjh7AiapMs5Z/zyvCeeMqmkSdw1OalodlNTvS5ow4ynoLlN6FkkS
	TaAKHMFZt+h0lr/W7pDddV127Yqjh13kNnNFQIw7DTM/+GcU/W813VkgEvfOmFgU
	tdpCO6/51ordfEJftCRSyg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796053448; x=
	1796057048; bh=QxZoAB3fpzuZiFHFGNtTyXjGdMibB6YQjgJsJtnnbJA=; b=R
	EEIeHhjKDa/z/VdNRpVwsnLREFzH52HiqklNUVIhxzuGjqDYwAp81jWTYkml7D7i
	c0PVPLUOkWuXvY/ocuFjydZbh9rAkipNQRQz/KHk9HOy8VtxUnkj0wUaPkKpBWTc
	GlesfQ+omcbPteh5PoG+aNUHLtunpcsfcY/e0lRYreM3+1EeEfzjDOWVfGMAq7xY
	JgDNboEnxn9hG5Hppps6UtMbALDZRS6MqnnfoapJECAeauUJas7/jsIMcW/0DgFe
	o5waUsaWV35oSqk6T9Ivh0pGuD2IXwEUSz5JWfETcRkvH/Q+xLbdk/iaN96CngWB
	V2PpbMg62OcFoDqot5kjA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796053448; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:NWxcqyvJ/kol2//VS0O9brt/ZBL29dWw0j9HJGHtCabJQKj
	EiF5ju5pTYdvx2CVLp2n2uKJ5Rz/ZnwOXmrN9uY8475DQ0mLWtqpK0/e8YkcM6S4
	gqv4jDAE6TBaqi1FvNo4weSUPJqUTMKxYxEyMFSOwvJESYC1tYjLVXQkdTWIs2NL
	WmYs1bKIS6Y0+KxwYOg5TA05fDq1VzDUayPeN2BeWYGGCxo5LeyA1N1ifQGsdGyA
	a5Pox7BMH0+8etWo2M3rJJaseWIe4Z7I28nAw+OU+a3e0q8BmT9lgbH/lmL/xFdF
	SM5KuYHhN0X/K39tsmprAP76y02G+gEQm+oMVSA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:NlRdN/OoKYQqUpYFSnS1Oj5otRro41GT73+n4swZoV0=:tBlF275ybGReRzZLC51niTJ9jCnPbzr7/fz+kmziVKo=;
X-ME-Sender: <xms:xZkNa9kAqyMZmmTCZ129Jys4rim32ANyx_mgSvNJrLUVjynegYpw6A>
    <xme:xZkNazomLaSdUIOMzZur-krbD33dhlnK03HRNKFyCu0H6WE5RLSbz0UAB-y1bKmro
    _yssKEoOlqbv8ASiP4Ljqo6HaBxChq4WvzyraxGVFNjw-nCOdheTg>
X-ME-Proxy-Cause: dmFkZTFCx6S7yY0IH42AiqnvNPjTv0ItWM0jMtnmv4vJoNpzAGfYaUkIXCpPe2kJRE0Lgj
    dVymnz+LcMOTDk3U9D7TMn7q5aRnOzSPfQcJSkZVL/Fou9Hgj8Kv0sUQN8RFny/RA7NXOT
    3pLeJIo6wNFhM8tZmwUgASpiwWphTEDxKEyNxkBeq0GjxWRT+/4jVkrTFL9Cl/dj2fiAJb
    pCXW5tKAreuqUa5cGBoHcYvrFK5sKgEncjSyJWMCBlbvFF+r0DRhOhyu3pEhX5GFdNlkKg
    rxTn7ZmnWxtIrs4q9teSa9cVH7/u/efdX94DufPVcekiyfdBFouZxRDscQz17PNvz5R4dc
    BbLewylPgE+8yqdAq0Rqz+Yu1ynVt1G6Hp9mzXIs4UO4md0Dol40repbPS3eBibx87AzkU
    zw0YCv+FNZFzJuWB8PtxFKkkIgVUd8nXrOZmdEYxEPv4Vh0lbOLAmHPCsDnpbHsBUw/Omw
    SXRG3TUMXg3+ly9b9W+Ir1TDJvqLWlRy58e4PbZZQo5PUi5VOqd5FRdk8On3NJK28pFVmE
    MXfcPxY7XBiA8am+hmVfwmWj+cLyktq4ixVAxLlKA1uXjysCLzVSCod/QpfkpxuWtJo0yA
    Crr9d2tK4V5GVObqX4DGtGr9RqF0yvQgrkeZ+6ltTweeXwDH6ixJdQC9erGQ
X-ME-Proxy: <xmx:xpkNa5KXOOMagqR97mnqvUn1QZroxDwRlc5z_M7MsQPPTs-woVhRng>
    <xmx:xpkNa2vyiyCUyicw-w2SUrlOU_P1YOGP2VnnKevgfJeATApLWFgZhA>
    <xmx:xpkNaw_wkCJItl76sGTUK0Z4QNXZvylWbjHY_wEJ2QiFF4mNWQUVGw>
    <xmx:xpkNaw2CNmpR_lhyRYltISYVgq3RjKWYUzvSKWZccSmnqMG6az6Yqw>
    <xmx:x5kNa-8Vkq7dcpY13VtpTDJIOzfdnwG7Xax01EoIgTLSKmPWRrW6t6S0>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 484B6F8009C; Mon, 30 Nov 2026 10:44:05 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AfpHIwylh7nw
Date: Mon, 30 Nov 2026 16:43:45 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: Prabhakar <prabhakar.csengg@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org,
 Prabhakar <prabhakar.csengg+renesas@gmail.com>,
 "Biju Das" <biju.das.jz@bp.renesas.com>,
 "Fabrizio Castro" <fabrizio.castro.jz@renesas.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 "Magnus Damm" <magnus.damm@gmail.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>
Message-Id: <edf8b8ac-09d6-484c-860d-381e44b24b46@app.fastmail.com>
In-Reply-To: 
 <20261130114635.2828952-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: 
 <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261130114635.2828952-4-prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH v2 3/6] arm64: dts: renesas: r9a09g056: Drop GBETH filter
 properties
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 12:46, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> The GBETH nodes on RZ/V2N specify 'snps,perfect-filter-entries = <128>',
> but the IP provides only 32 perfect filter entries.
>
> Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
> discoverable from the MAC hardware feature registers. The stmmac driver
> does not parse these properties for "snps,dwmac-5.20", and derives the
> number of perfect filter entries and hash table bins from the hardware
> feature registers instead.
>
> Drop both properties instead of correcting the value. There is no
> functional change for Linux.
>
> Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-devel for v7.5.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
