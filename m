Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430238;
	b=zRh/C9SyvkCPb4RjdZAXR+8K5C5Sdkq5ITVUgUw5Abr2HHfE8ERflrLDmOMmACmewLzC
	 kCHu+OMs1IoFh4TEHWum7Cc9zyM4mtv06wUThTAZP0is3lmG0huYnNSHkybU9NAYuHc9D
	 8x7PUhGzfY1ztz9OoQWn9Ch1Awt6gP4VGUS1sgd+jdzZxw4gIp00ehvf23H2qz84gcfvB
	 uy54SjlmntHmFvHNmixHPrJ9QPqNY4v3a9GEjCs/87I3g6Ml4GdRiJxtZrIr65xpPBsRl
	 M3UBP/WL8aQ9d6SX982Q1JKeGTgSsrGLfZ9mKXTViyDgk8+gQaR4WenCp2R9jXvUGkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430238;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=gu0IdQpv564ImKJfzoM0+B6oCXzAXFzVI1JqQwUQpac=;
	b=2TrVJJDz6WG8qHRyCTydOsjGqcexbYnWiuQfqMU2fHoUvim5gNDq5mX96/4HaMQ2OVxx
	 ksYOlaiBv1O/9iMDDKrwGM8Re24Dotjsmb9yWQr8zmPE1BZ04D6ds5zaVhgDvY3QCmyrt
	 RZem2O2J8XlQDjfM5Vqv+Mi51UCN7pUrO8+SUTd5IvKkob/9j/zmhjrUWmntcRkLWZi5j
	 PDyFIEXg1xfmO0gPMgTKCOs/9Wtpc+G6+bsQJEi2bQe69d2aj5AEVY0iv438Xnmj0O2Lb
	 z3ihv5vt7Hl3goDnvy8vVX5wCxe71A/2BLmxnumUQenAyqFNM6t55R9+0rw7YJSgc+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=X23sw0GF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="yM6I/QCi";
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117B2606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=X23sw0GF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yM6I/QCi
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id 05E2D1380305
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:10:36 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 09:10:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797430229;
	 x=1797433829; bh=gu0IdQpv564ImKJfzoM0+B6oCXzAXFzVI1JqQwUQpac=; b=
	X23sw0GFGRQbUyq8k+1kIEXvRuFtDgd5Q1WrRij2dz41w83Dpk6vV3c+QNIeSiIq
	2ZoRjEHcT4wL2muL8pX/AX5i4CEsWd4SWHyPXvz88VKYGigLPeNzOAeLmPPbyIPg
	eA3nVPB/7WJ1nMOKk92NOsAYyDh0rX4Acik91bjGyS1iGtXlmh0H6OFTsbABRXAI
	f6jBe05T69kDwcm+KH6U+XjouCdnR3cprLaJfYFGJ83Kaap+uT2MzTR5W3pvUKaf
	Vq5T1fRU0I24opzT/unsgxbo7xFkShRK25oMkRBO7U5c07nJ7lU+NZAVJFNd1bEo
	w7rZVcaTMK+BYA1bz0QT+g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797430229; x=
	1797433829; bh=gu0IdQpv564ImKJfzoM0+B6oCXzAXFzVI1JqQwUQpac=; b=y
	M6I/QCiIi7Lktu6sdoePDqcmR5uXxTMi00iYA/CgWwjMT2MGlrf3jwjSCM9/6rcL
	p6Novo8yBVvKRvKrDySWxpTR8dvvSjgi+gvhPsKSLVDh68V/Sq609neZ41UQxEPI
	5j/D5vFDIFMcAnCsc0yZXtg5/hLEcTg7u07BQjzKUSHyngHu7Rr6a/lEbVfY7psH
	xgE8J5AMVdf4x0ZJoJWO6vsa764b/akRwUVb2YahmA+Km+a0nzjit7reRQvHtEtL
	aglUdOpBvv9+GaYQtKK4dWSB2pglINrp1dspcyiI5BpaBhPswgio9bn6+PigBlj9
	IJaiK2e9pnOGZZgiIkBPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797430229; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:jcf7wq5m2lG/k/QZUUmwdY3fFXCZdAAuaDxFvDWuzY+nWzM
	bqgGk8AA/Crcu55dkIyo+vPBdcD4xoGqxBAfSCsMlE12sJGj50SUpufqAY0OalY2
	oTg+dVoTgL7gjYDbAN7v6gljeZkzklpxTXAyLwIJhoHkrjkggEZj3A7tTmkhS9en
	l5B1HGi6wAlLME6C6EXUKaz6BABOSN4PsbROvxW6mWCg3zKyk0LtwL4L9Ayz8Z+J
	0jLdUqT+aGiDJUmESbLo3iv3Z5LdwwnMWP1NJfGTALLQPZbPFDbxV26lWDqlSNm/
	pmpn4Co9o9oZ5o6Ofhf0gDgaKPxn7JvGUie9VSQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1nrv7U9tTI/iU5ldxhfaSF9VY4jwtuLuo+3sxj1wgAM=:vTCbbyMAJxI7CEeZkg1CY5PR/SSoDPH2ttGoM3A71bI=;
X-ME-Sender: <xms:z5sia2JdJbgQko9NXnZ8aI7gLz6o17VzGSoTAduG5tBpoca7iOLOug>
    <xme:z5sia4-ited2ORfQaHJV5NLujoh8r2WR-gjp7pQJHQsE0gC6-Ot7CWqUquJXmLwIY
    y1F-x5ch9Skmuhj40o7sY5H_EnkaE_AT8kyGWIQdQqsPr1tDFBpla-W>
X-ME-Proxy-Cause: dmFkZTFV2AA11Mh5Ao6Ht7gtmy+YxMFEIwW5xCWz/6jX4bePGhYryOtwg9LZFbfUkTwCNk
    UagoxMXEaXg7PK3cPHD/SadBCdvH1uKFPHcPhpWyNLdutV4umOZP1PaO5xF3ORgdIYHLJ3
    /doVKuVxhZUsXSrGYP3d2psA7Pz/c7cqKLZpPirkx1CFKx3KtxpOK7oCuQbrwznfCZyI0W
    /iBPtEGhf78wpcaQ3cG/YSA0Sus150tnLs98fLtwtTz1smYJg1zkE0hvhpA0PUl0FYB5Og
    AODxGubPglPPkJfmJMg9xfthvlLUso1VmkZAMj1c8FOxMUn4vRPko/2i+QczLFvd5sI4L8
    GYeSI0XYCUd6Sgmq8q27oEvo2Aj+c3IhN+0LgNNkAnYJVoSPRb4RDYn46vw/5E7YAagSoZ
    NkR+AytNUxeImR5s4xGwSsBXzg0GEj320WKSx6iSHJCADKVWB6E0rTgvdgOFppymTmdVuE
    fjsQLeIqnMlNc2ZIivWMd/azBbTf0kg3o+Y7ydugQBjX3iit+5aH0iI2FZSPvBzayHzoi8
    2LOfbNQVqd2+M0MfbGH58PBJU4nVHhBKYYg8WbyQURcqUcDidnx3vJInNAkvrguNSsdkQR
    3yHIQVJDMzYPd5fyuvOT4GA7Je8E7vP4tkiGtZi3vpzgHsONwQVKX45V2I3Q
X-ME-Proxy: <xmx:0psia_vMl-FI_r_3EWck3C-S356K42AegrQyI6_IgVKJrOfdEkMRrg>
    <xmx:0psia-2yomTvz81laliJW8BPAXfX5dX4pZPak688g4MU6tq5GxcsjA>
    <xmx:0psia-zV7vmgXfub0imL5kkNJDReN8vSyJPExpoiOMhMS2tFerr3ZA>
    <xmx:0psiaxW0zpyVNIFvz10yWXKXY9Qia0Pmfu4BQQbe_pe_1AtpPzn2Bw>
    <xmx:1ZsiawefFGc5VgdtNA3y9QfiI6X7FrzoABPL8PooOWQ_4Qyfvgf26Ie3>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 7165AF8009E; Wed, 16 Dec 2026 09:10:23 -0500 (EST)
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
X-ThreadId: A6zBcjvMxxss
Date: Wed, 16 Dec 2026 15:10:03 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-i3c@lists.infradead.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org,
 "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 "Tommaso Merciai" <tommaso.merciai.xr@bp.renesas.com>,
 "Alexandre Belloni" <alexandre.belloni@bootlin.com>,
 "Frank Li" <Frank.Li@nxp.com>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Linus Walleij" <linusw@kernel.org>
Message-Id: <6974aaaa-3884-4be0-898c-d909a9763c03@app.fastmail.com>
In-Reply-To: 
 <20261209-divo-ssgrlpcsrc-2966-i3c-v4-4-6e3098ede5b7@renesas.com>
References: <20261209-divo-ssgrlpcsrc-2966-i3c-v4-0-6e3098ede5b7@renesas.com>
 <20261209-divo-ssgrlpcsrc-2966-i3c-v4-4-6e3098ede5b7@renesas.com>
Subject: Re: [PATCH v4 4/6] pinctrl: renesas: rzg2l: Split SoC-specific masks in struct
 rzg2l_register_masks
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 9, 2026, at 12:37, Diogo Ivo wrote:
> struct rzg2l_register_masks declares the masks of the OTHER_POC register
> of RZ/G3L and of the I3C_SET_POC register of RZ/G3S in two branches of an
> anonymous union. As both branches share the same storage, initializing both
> other_poc_pvdd1833_oth_awo_poc and i3c_set_poc on RZ/G3L would have the
> designated initializers override each other, ending up with the I3C_SET_POC
> value in the PVDD1833_OTH_AWO_POC mask.
>
> Fix this by declaring all masks in a flat struct. While this technically
> wastes a few bytes in SoCs that don't need all the masks it makes adding
> new masks simpler, so the trade-off is worth it.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>
> ---
> Changes in v3:
>  - Flatten the layout to a single struct containing all masks

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
i.e. will queue in renesas-pinctrl for v7.6.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
