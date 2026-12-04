Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375593;
	b=u9EaE0UsPASxTEt7QlK8FZr3Yq4WRmtiYutHO5QdBzW+OFMfTlyjqpXXuEI1NFcB4+6t
	 GxEKOIYXJu4DY0ePCDY9y73IdRVMHBjWV4dkRD+GnYhbeAWfdxBYUmU13qMW6WxA8E4s1
	 aMiLDiJ4mDueJFjeIO+zax6r28AjqCWs5DGh0e/QxgPnEejY7UpdfoOrjzGlbdsOebwpb
	 3nGrJd3ZJ2NhfFuuUqXAJM4xwWsL6BxYAvfXsqYjJROBR9iU6h98O5C8j7H/kRgV6EivP
	 12Vx59AIvKm4EwdmdqbA+JfugWgOPdXOf4pcMpZ3AuBYmVT1nIfowpGD/NKPEAnBKZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375593;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=naAwBT+xbt/nPK1ClOg+rtFQ4V5aeC7J1sRIquN10ns=;
	b=SkLmUEJesEvC+Fh7YCGGr+3qYV8wXbFTWxPWtig9VmpIo+X+hNGEns2De1LlpWpJEWfJ
	 b8W+i1vDyXZ3OdyrELfuUXjg0j4g2w5aD5B+xiAlOuCeP9+1CtMvYDz4LC9yqmCHelcFQ
	 lKe8wM23s0HuOPkveKQ1oIXQINTmfyq/9ZODBfx9pl/e42iG47DfKNo9FQeNhnoh9tXYe
	 oqjV1ttJ9QKJkicFTyTIq6wq2CoVKrRTTAHhDedNFbbXQNHFr6vkdMfPV+kn2lkQiGWp0
	 +SXpd3RFbVqBtT7yuECrm22iVbV8V+FYQp2zn8njq5iqCwEDXSw/jqdARFXzLTC8LLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b="HnZO/Ac8";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bPsy4iCM;
	arc=none smtp.remote-ip=103.168.172.139
Received: from flow-a4-smtp.messagingengine.com (flow-a4-smtp.messagingengine.com [103.168.172.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB45A606A32C
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 09:13:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB45A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=HnZO/Ac8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bPsy4iCM
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id B0D771380209
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 04:13:11 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 04 Dec 2026 04:13:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796375587;
	 x=1796379187; bh=naAwBT+xbt/nPK1ClOg+rtFQ4V5aeC7J1sRIquN10ns=; b=
	HnZO/Ac8DgjqzAVvJ6PMQTbzpt+wWkNINTfI5A1C1+FXDMgRjwKr5c7yTM5lJ2GX
	OyD+EM4mHLYi4gDTxLNHhIdLebW/4jFZOZ1pmtvLBFgoUeAhHkGGZ83LKAK5+RF7
	gm81UUoe8PxF9mLWvK5NuY6aNIRT4KXTJERgMUi9GLepkC+lNN+nDeocAmp1P/01
	kA7nHu7J2BwGqbTyy3MPQlKvXxDT9ozmDXKXKT9njuwmkeNZp0heSqozL4Rxyw8S
	grrhIywA5JffNcx30pMzVtk1ar3dQO+aSTddUyI+6pw1JB0HoCIYxwqVwD6Fp7Hh
	F492Kdoa8D4WrPksxIGocA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796375587; x=
	1796379187; bh=naAwBT+xbt/nPK1ClOg+rtFQ4V5aeC7J1sRIquN10ns=; b=b
	Psy4iCM2VlrhIibr57Gs1tIT7gEDmixgHOSCMkpHkB4A4eihgKsbI+yNTezskm/Q
	QURZQqvE6QaVvzW+8osIZb7jDH7MoyVWoWR+uj0m01cuiQCC/z+2xlscI+A/BFKX
	9DtWUKrnJ17uNSFrRjdMyJGP/oZl57wWvK7CC13Ch8VGo5INtr32LbIa6nZ6wuKd
	1UfbNw/WYjt5GtE3TeRQBuPIQXrX9ZzAbCSo5hF3nD0Hcgx71kQ4deCS3vCZAAEY
	/1ryCtiRIVORknUYKq4ihzwzEIakEPmkeatiJcZdyUiNQZ5tvb34D7FyYkIEinEQ
	FyX4Gmy2tPAXPOZzMjB3Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796375587; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:fJKfwJgJmhE7+DNZD+Brlu/liD/YZPNHLs4gutpif3eeHxN
	qyXIV53RbE0MZ6TN/tf8ZH9LZumgGAjb3Y0Pousd0WEdaq0ShVW5jDjmv9JJ1IZ4
	AKOklBHxCwfcgxRdp2Xd9dkWJmLodhRFINAIg04KlmWmt/x2mfaDINJuR3ddvhVw
	iFoHcKo914ly8QNBJLI8gLM1qdP5QAUJNsS0ryNukKS5vqBmYX9VVntFExeT09v3
	1SBb2tzmGQvbrFEggD+nlyPpbAUkHfnxTExQT4NLCzw9JmfngwVfxm01NAUQbCzI
	E/BvktIcTGkKC8Fp/eUxW77e6bCYHj9YzavlAbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PZYpAIEj6XvwuHrXQCCPj/9od27YUxg7gBB2FodLwf0=:WhGroQbVe3wZV8RTItCn0gneB5VsdyBdsNH/0cAQE/k=;
X-ME-Sender: <xms:H4QSa4e4EPOKJxK6QRrKNiSrElFWEBf_dQK6zByScoml2LPGo5xc2Q>
    <xme:H4QSa1Cv6o24nrA-EQwQ9XSmMMoRdpbMxneVAp8bZd-_ERKABsLBXZLvWiZ5tsPoU
    59iRQNWO2ue-Fb3NVApCvSosz9wywl8LteIx9EFSib-fmt-dTknv_V6>
X-ME-Proxy-Cause: dmFkZTEAFF5NGClA05KLrQpzln1A9zhQk5oRq865XDIydzz4K/2JmS4763S5DSmJFAmbMw
    YmMLSARG2Bzj9p7tu0hfYG9ftljJwua0EDsESYO0PLgS/C46z2dvOqjADDP2BH+m5q4Kpj
    ExKCbAXTAPKS86tY2TXyLqC4GiQPt7LqkCi2xBSmkpwd+IoN3zzil7meBNjVidSJ4JlNHe
    pgOqUhJpbpyB+9StMuWNJkrjV+07osJuGec3ZtA1B3FJCGrPXQbFI3hSRRE1j7sAQtWZcB
    vukqQLxbFk8jogeLnipWcJW6unq/MDvriE/KJ1HAE0YGP8CxGhFzTUW5zNJQKKPoB3x6m4
    N7HYEjncxObnUTHHACG1XCfULs0yKu3Dz2pRRNCF8/mkTvjgFOdelyklzPRK5Ll3v08Nfr
    uqYrfmEsW4cNth2aek3xGJnHjWw09UxwlZNkscjq+FbltZQTVwPBZV0Uaaaawj1HBVRNUp
    bJ1W6/5GTunmEXDdb7PsUaeA/sRskjirEHxSKDHxv07DigDSZlUu+Y47wYJL5lHkqXrLzR
    pIvUAKJqKltEjEpB6/DCP0rxYH1pxiB/7E+g4IwZEZcM0ZYblb+V87ePcHHsistPmr9Cv1
    xCunNqHXNbJVj77g4KNhqmnd3hE8SyIgPT5ZKV9UZdGh3XUc8CVcs1sSe9AA
X-ME-Proxy: <xmx:IYQSazBpp7D48S9cV9Jxn0no4azBgSlKws6hpdl2pBmPdDv0p9hKzA>
    <xmx:IYQSaxv6evrcHRrgIUJ9y9WIcp_qecgqKKbBpORQQlpccHWzUImqqg>
    <xmx:IYQSa6KBb6fE96y6IP5-Dfie-GWzYRpw2_gXjNhGYLn4AnUWN81DsA>
    <xmx:IYQSawZEwti0Ccdxtn2rBA0iWyoycusEknqwL1H742Hh8-y4ZG_f8w>
    <xmx:I4QSa7xACaD8RUUFq9bmatjHUNMWGCEz08N4Zonbba90ixB4YsMzi0Ao>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 51D6CF8009C; Fri,  4 Dec 2026 04:13:03 -0500 (EST)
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
X-ThreadId: AgHwZ5soo8DZ
Date: Fri, 04 Dec 2026 10:12:43 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 linux-renesas-soc@vger.kernel.org
Cc: "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Message-Id: <f89cdfad-6a3d-4a5a-8975-ce8b552c50c3@app.fastmail.com>
In-Reply-To: <20261204081949.3794-5-wsa+renesas@sang-engineering.com>
References: <20261204081949.3794-4-wsa+renesas@sang-engineering.com>
 <20261204081949.3794-5-wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH 1/2] dt-bindings: watchdog: renesas,wdt: Add R-Car X5H support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Fri, Dec 4, 2026, at 09:19, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family.
>
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
