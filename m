Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053543;
	b=iMpK6GFKA6s9UO57N3+2ErIZceoZkXGtd+I41drPk0LXQBTo8T13naJU6CsZat92wBJx
	 OorMVJyFHYowWIZ9jaT8HcArlYPVGhBBwM+HsaZvV/RGMREGAyc6y8QNrSt0gcMCu+AZX
	 GFwDklDR0Ac+5cmjDIN2ZMk8g3zOjKgMpfif3lKy98g+YwaHYXMIdMBqyRaf4DVgthWsx
	 14CYGIselKI+u2fbbhv0yr0v92ns204hHT4xLG7I3WcahzVl3ktQpWbdTTUhFUmf+9FWA
	 Uk3Oxxo2raKwGV2tdf6efp8HxwuS1T8annnWqjPXTEmgO9EVlNHBVVZwzluv1trHxqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053543;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Uvuj0WO/bp5FEgeyynsvTKnQ39wxsKhf84pzMW+S3UQ=;
	b=gN8rxz0i78Y6tPN+KSk1mQ6xAw4SfL8f7fPc5LS9S2piafAD/Prqb3WkO0vhoG9PgCpX
	 dcG5pWG6BPmB3xhYvh7qsM8syNFv+ohb4QlgT7M7VHnpxPKHETxURsbBpoYa4FKckXakT
	 zdZFUbm8YLOXIjj+71cn7gpzV1ap/3o6nkf2agaadEeEs+plt+Rdj6bnmV+34iU5GHN2O
	 rQMax1IIkz0z52TRmghfs3+S2HU8OgLURYjDOniK0GoLY4f62CWiGapuDui3QeERFxBeh
	 +wT1/ntXfg4mrUT9xKQmo4xT6dM0wXb9ss7GxcBHW3NSm1wapYeL2txfseO1Bdcwnqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=NU3b6Ac+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ZMMHwaAA;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0F4A606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0F4A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=NU3b6Ac+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=ZMMHwaAA
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id B8A981380695
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 10:45:41 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 10:45:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796053537;
	 x=1796057137; bh=Uvuj0WO/bp5FEgeyynsvTKnQ39wxsKhf84pzMW+S3UQ=; b=
	NU3b6Ac+Ny6ycT1U21xePH0cJMU/WnRmBxwe7U/ltg4Z7Si87A7zAIXfOEHTlyzi
	EQcw5Q7hPksHGf20V+/FVXzx2j8VBdNaCPfm8Cftdlx2tBFvjOyzuCsxUxIL/iz3
	Pll36BkKIIIbN6Eyyf/461SVZWE/kKbdBv/klUipyunWcEJyPzJ0iNBTKt1A00QV
	6rhZlxI5z17X+Ph8RC8hOfzhLgGQDpRcDE16eB7AdJoDnKXX1ferRK3fI14GmNHQ
	1VJ0M6A2+FVYLmxIHO43rzLDLBmkKnTi2Yj2/SyTX/8/hUHIymYboS3XRbgtnAzi
	s+J2ZbXsfHfoV44KsW5mSg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796053537; x=
	1796057137; bh=Uvuj0WO/bp5FEgeyynsvTKnQ39wxsKhf84pzMW+S3UQ=; b=Z
	MMHwaAA4buZePPY4ppSHoFyZLcBf8Yr7ldfrSTzTQc1AF4/Jd0LxlN9HwQyL3ALJ
	qPIWfmKHak9mjn97yRxBRNavzM8nNLdlOBuFkkaN74H4KEgay+lBP16qOpLaIQdI
	hQnzO/Ku7WEvnhnF88Hh2vR/8XYCT4JZ4oTJWyWs0IZfcBpbP1DoqUnfoocOQDSN
	WVfD3biMeQNIE0e6qH9Fk4feg6k/7BKrxRl+aPfEL/bJPDynscuzWEp1s+RWe6G3
	BDrlHWwlJSWbvoa74ckV859kTYY7KbQGGYAgi0DmYuEAlI7QLU6aLYauyTXwTmFm
	Kg4hhpxcyPm3lNXknFaJQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796053537; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:hvH60vdAfWOJq63mX/85fDeq5ArUgY8ME1jIx3+M5flwcFc
	8w/EJiaBcS15P1lS8hgFrHHvXi08t3avzxFEk7fn3++HzzUzEbA2HyJL0tzgKl9g
	gfZJSdsi8i0sF1QfwRgwQ2cj8S1CSkJ6Ru3Ad5sZew05v+/1wPcmC8Cdqaar5Wg6
	ULhpYzi+bfJLQ11MkfUNP3JFHWFNacDgwXlGL8Qezi3IydCExbMPIwTSrwTmMUoY
	dKIVXGRfGuOIOxY9gnRoNuKKn9yJucUOy29dFmlzNb56Zx5nQMOQgmt7HYkfYEO7
	k+ifT8LZfALNJbGT5fJ3tVAtzbcz3bKjhz6IT6g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:DYOFFXLkKkIU+xUCqztcMY3KD9idz7x6eXAdNjdAq8M=:Eywcu3OqgDHxuYA1zY7ux3yvUelw0wokIML4fzizAlM=;
X-ME-Sender: <xms:HpoNa7oq4Wm2LxP9wXx05IHXeHY0dyaGTbL60HvcO1oaR0Yg8jRFCA>
    <xme:HpoNawchSew8FuWizFCMq13OZOfTpanvYZWlcxBq_Uf6kZA8UpB1OOmQeAOmXhVAG
    hdZop7Nyh_ckowUFocyKCznn7v6xs067kYENyWq9sTW-wyiezAuh3k>
X-ME-Proxy-Cause: dmFkZTFz+W/tdSakuvCt0kWTLW33vgGXJ+pAzs5TaeLd2814oVCx2Svy4hVUtjPtnnEPwy
    gf5+j9Ojrf4Nvx42YzLlYZb+eWvv5ahxbuMmHB4HfreuDqY901bdbAoVYlJYLEK2Ho475l
    Iidi/gvJChuAInSXZm/Z9o/1RQ+uX5yYPFMzWFjnbQSTyvd+9dHe2XJ89HpLNsd+S1dRgI
    yPMxZvN9TjrKAN8sZjNOYsWEPi9lPX1vNfeyqKL8KmEMyuVFaHacR1NT5lpI6+zrzeq+sb
    gofe3N6mj4LJLzrkpRcMqwXmI8QK2wEVhHM/uEh+UkV/CQKyffhiq6wxBNR1baT67JEiA6
    CsGfIHzW3crBkX4Wa1ZdVX/2DjA7JRGjADI84lK/4YVQtila+mHOJcfU/vmlXgS1UPNlFG
    1Gh0PKOudMqygHwlF/d8srWhdyQTYx5Ugk/sH5Ie+GZjPflObRnhrmOXn2q5IORPtRKpR5
    KUypv5ME/cm+9nceugZW9NcNN7Ag6LOhq9bam8Vi4LgmNi+k4SuG061qIzbrPVS0SWHtdS
    6XI+ccjx0smHkbivTvRI3eE5TlXZciafDm2FcznWV7tpO+azqCpbOPRiOfcEtV7RMpOPth
    OuLJ553YXMzzu0A8ULEHmBbthwDVL3+/7nBtfsGeQLLxSRf4C8qXoAs1XaSw
X-ME-Proxy: <xmx:H5oNa6NkLraX-PTuHHKaiJ-7O5Wg9CvPi6ztHOLruc9HEqBOoBwb1A>
    <xmx:H5oNa6iIHZMNI1Lw-q0gMkk5oZ9UGmKsGK-UepuJvrFAHXczazJDYg>
    <xmx:H5oNawi2xB1hWNvY7w4RYD8omuqJ-aTE7F3Iy6UbQO_YDXnn97bwlQ>
    <xmx:H5oNaxKDq1K7CZ-G_IoLVydtNOFx69Xsgb1k9NwrLBF_6xqfLwhWFw>
    <xmx:IJoNa2RzogmxVJnOLWOE7cs94La9-EzwLSJ_U7vHKCno1cG56TWE4eHJ>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5D6CDF8009C; Mon, 30 Nov 2026 10:45:34 -0500 (EST)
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
Date: Mon, 30 Nov 2026 16:45:14 +0100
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
Message-Id: <58c05d68-5b89-495c-a4ba-c6b22e8e37dc@app.fastmail.com>
In-Reply-To: 
 <20261130114635.2828952-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: 
 <20261130114635.2828952-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
 <20261130114635.2828952-7-prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: Re: [PATCH v2 6/6] arm64: dts: renesas: r9a09g087: Drop GBETH filter
 properties
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Mon, Nov 30, 2026, at 12:46, Prabhakar wrote:
> From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
>
> Both 'snps,perfect-filter-entries' and 'snps,multicast-filter-bins' are
> discoverable from the MAC hardware feature registers of the GMAC IPs on
> RZ/N2H. The stmmac driver does not parse these properties for
> "snps,dwmac-5.20", and derives the number of perfect filter entries and
> hash table bins from the hardware feature registers instead.
>
> Drop the redundant properties. No functional change.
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
