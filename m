Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.142
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582022;
	b=mkgGQacxEgHPmihio+8SwHJRlJqtsKUADXfKMa+N2BHKL6IMSk3Y0EkIowBnpmv0uZ8Z
	 FkdqAsrSDGwfchoeuk/aB6Y/u1aASnRUxI0OGx1JbSLquqeLDopJKYJLge5wZZOQEUbyH
	 +bijwA+eyCcDQgYsWbKR37h0jgGWFxlwsI/OWU7L5iwpyLNr7pMTxTzcavVj0BkVdeMU8
	 aftvok+isjjztIVXT/0OcCz3si6WnHXtmBrqqw6jykFkT7q6RTE2+XfZMRIxLVJzuSkkm
	 iuO2yhCnNDitJV71pgFLVgRY+UGMzbT02wdKIbE909/YyRaj5Gcxg387SOvh1cNnTqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582022;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=W9b+yzViOVmmqtVg14FWK4qYwASovZSoWPLipHdBtow=;
	b=gAqRyiysdR0wCwAzFJ3noBkXVR+6EaGsBaxgdazE/Z/hAYk2B5LG1xyJDH/1MJjyFamh
	 i2/r/4ziwZD7gh2TOAIVo2eKC38ROFuQej0nMc88J5srF9qtuhACtW+/JWvLC5TDp1606
	 Nkc1ATGNbAa9e3ZjfZhh2ONKYH7o6QfGmbR5XFJT0uoTItt1e1+4951hiDl923WBqNzfA
	 D1xJTfxGRvFtxS4FO8KG71DvKhddwqUauOUupQUJ7gML1eeQA56jc7vnuEANx2Gr3eC66
	 mHLuLR14EIYoB1cY4k0adC4uBEOodJdgu2Pnznu/Xr44zaOSDGeay0g9jODVJpqTEKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b="aW5/36qA";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=orC9uCNO;
	arc=none smtp.remote-ip=202.12.124.142
Received: from flow-b7-smtp.messagingengine.com (flow-b7-smtp.messagingengine.com [202.12.124.142])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2BCB606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2BCB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=aW5/36qA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=orC9uCNO
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id C158A130088C
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 03:20:20 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Fri, 18 Dec 2026 03:20:20 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797582015;
	 x=1797585615; bh=W9b+yzViOVmmqtVg14FWK4qYwASovZSoWPLipHdBtow=; b=
	aW5/36qAINOw9FVdG1VBH2DT0SX5jtJoLCK4OUtad5wHm/GLQnwbSgfOru8gurzW
	5cbPRGHdtfOyAsRal+mnJwy6TEztp1izawecH2CqFHhcw7O5rRONXtjj3NkYL/Ds
	JP2aLxAZyegAD4NqOoVHyL3AQYCgRETR+huNeu4KQ0Z6wQPYN1L8nLfji4StTBF+
	nB+jJf88W767FXhYh9VVsS7M4WgGiFL2U08/MDwzpLmVXxLiZjLRvgLOMJF2nB8U
	LRPJsBIcy6cX42dlfY8/flV8aRX+UHlBhBfUNGgmS3YTH7MHHNjGy8eqHKzw5kCl
	hZ9x8nXXWmWc7oEo8kQ6fQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582015; x=
	1797585615; bh=W9b+yzViOVmmqtVg14FWK4qYwASovZSoWPLipHdBtow=; b=o
	rC9uCNOQ4NStPaGa46l4AOxuscSSr935QPkM6GQg2uLp3qBKQOlQTK96hWcUWHwr
	Lki5ZZGW913u90HGa3h4RcKzP3b61Mp5H5gc6BzuGQUsZ04j6/cycC13HYyZMreg
	F6pEq8qVAnGwLFAl5f6SZ6rw2cmOy+PAs91074D4UeqfmnU80ICM2hlQ+ARLs4Jo
	iTNdX/p6X0t3k9TUIWC7nZ4ZYwxvIxatcJmxDjb0XkC+T3DwiJAgR7Zn27Qh8GI+
	FEASxLxzUfrrfZH2jQqMSDdyknOUMlMSCesZPUIV0gggIlSigb6750ceVbIqQNk6
	4PCJS36hetkrEj9IlhiRw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582015; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGRldmljZXRyZWVAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:mRIIOS4Y+qtMqGrM6gEg8Sd1VWXhvfpXBI0B96ba+z7MHjb
	ZddHb0+vCla00bBP481Ldhq3zpiTaZoIWOWYvBbojd/TtZo4QGNTTunuBBdO65tV
	5P6t3ZWkkJr1O+FA/GkDeggIueWFTsTRkZ4RddPFguenKb6uYyvI8to+fGgAmJuT
	BB7rUTX8gqNZlRM108pfheto49LaBtDEhUEv+0oSB+icmuujukbTYOR5G8EEzBLp
	AqYJFfNSaJ0hoxFktX2VaIMxtX6s1IEgeV7VR2zGrQGkaRCE1rYXW7kvCAOpRLVX
	839MXEY63t4QRYERSYZ5QQAkcP4CEb577WS5CVw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kkcWdLj7cPKJ9GhB2LNHr2jevD7PfnYVyqktK0ogHuc=:h5F1VNHztkCQc2PRGJKRLxOjpWLyLW4vKGaY9Z+GxtY=;
X-ME-Sender: <xms:uuwka9eOwQEuPYiakVkFr6NRUxxUCGp0QRvOl3kbfhGAADqkjwo0AQ>
    <xme:uuwka2DPgaG03b2TmLFftE6MVej0BS_tt0iSo7dSTuamlPLhEfL8Tk_F0QbEZzbqt
    WLCVEx59KsnNeR4iutptL7wZ3zNkFhtX77kj94hXg9DHbInAC6XW8Qkqw>
X-ME-Proxy-Cause: dmFkZTEzkUZFkELyL/Dk+fHP0yWiz1O0o9axyS+xEsyuHgbGwkHNW+OJnu7D/qlWB9MIxA
    r+g0GP/qCeRgDpjp/9Ze4c5TGfvSh+E8NHbLp+xuIEgVHlW4BekzQY755ELjMabaLzZHHP
    p3hCH/pO7691+mRvOz4+EDqaI+TcS1Ck9ewR0Qj1NT1GkpUojSGaZg+DaUSI4/MGfLPQNP
    yKYMJHYb4pXswFmmRxjoqAqdlrh/OtK+ICo9TycUgFrjRTT02gPQb7x14IpP82SDkALnyG
    bE5zpMrSFHiL+IX/fRLi08BtL/yo+fnP2EleBmGInssa+0v3x2UyGnWpTXucvdSRjUFojE
    zKCax+F8/gkKFrX8+xaLY7bOwc2tIXLp5UGcuuQ21TWAZrUn929+5peKLUoK6yMKqhu0yd
    ESJv+dcnM9IShKfqKTiWEvd1cjquR5491SIOrQQpFLKkouL0hIRSdKa1OpSy/vyCa2nL3M
    nnN8o/G/wSv69kIREmno+jqkTvtk9dGkVz187vtgrJiKN9e9xKrP4L0t9FXvWmR1qknmw/
    UdsbFznRFRD2zJZkpITwp3eVeO5zTg9Bo1+T9gsiQwL4DUq8ZxlyXiZig+Gv2aNIWzTaZ1
    HgZ7wceVO+BDbAYlAzmSkl0uJUTg555VHheSHWLJT8oZV2kw5B1dx+KqWR7Q
X-ME-Proxy: <xmx:vOwka7HoT2d8THd65DEOvp9P6hbAWOuGBURzDW-Es_s4DegBhDi0CA>
    <xmx:vOwka92vyw9fqbl-y8OgLo6u2gbMvGiXIwsdpRolA755JnTOHoiCgQ>
    <xmx:vOwka8NAdapLHbhDc2eYxHgEPIuh1cw5KFbgqSg1QOPPdwW8svWAQg>
    <xmx:vOwka9bSeIPK8WqKD57FPJKY5k0xF-awQBmaUlmMsGgxCi83S7aFWQ>
    <xmx:vuwkawBXP9GRt0b5NuKmE6GhX0t06S0tWVZjhgGsrnx9t_zAWpbYLye2>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 362FDF8009E; Fri, 18 Dec 2026 03:20:10 -0500 (EST)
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
X-ThreadId: AUv4ZwU1RV7o
Date: Fri, 18 Dec 2026 09:19:49 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Wolfram Sang" <wsa+renesas@sang-engineering.com>,
 linux-renesas-soc@vger.kernel.org
Cc: "Krzysztof Kozlowski" <krzysztof.kozlowski@oss.qualcomm.com>,
 "Wim Van Sebroeck" <wim@linux-watchdog.org>,
 "Guenter Roeck" <linux@roeck-us.net>, "Rob Herring" <robh@kernel.org>,
 "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 linux-watchdog@vger.kernel.org, devicetree@vger.kernel.org
Message-Id: <ea8122cb-f094-485d-a3fd-bc1f23baf626@app.fastmail.com>
In-Reply-To: <20261217114329.21153-5-wsa+renesas@sang-engineering.com>
References: <20261217114329.21153-4-wsa+renesas@sang-engineering.com>
 <20261217114329.21153-5-wsa+renesas@sang-engineering.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: watchdog: rcar-gen3-wwdt: Add R-Car X5H
 support
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Wolfram,

On Thu, Dec 17, 2026, at 12:43, Wolfram Sang wrote:
> And with it, the family compatible for the Gen5 family. This instance
> utilizes 2 resets, but only 1 interrupt and clock.
>
> Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Thanks for the update!

> Changes since v1:
> * added tag (Thanks Krzysztof)

Seems you lost mentioning:
* add else-branch to enforce old settings for Gen3/4

Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
