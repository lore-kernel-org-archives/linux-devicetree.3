Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305888;
	b=ircMgx1fzu20cDwCOUoAsvNAT65dlT1hRzb3CVbQcOvIQHUfsse7DgBLor++nGYdfMRL
	 6tTw9o21PQF0nTNIxgQLmVAfGlGI3e5xYuBvDmMDa4AjO7Pm+g0OASs5YFjelRi+8r7Wp
	 3mtLdGazwYqSFiWb8Xum2DAH+tyktRvbnJsF0tUw0KkRfpLD6W5Bfm4w6dv8fPRZUtFxg
	 w1y0KiJvh1+93TQqBp0KC3EU2o5g5AxaznpTfVOHqU7z2I6xG4u7iRPKm0K/K9RgMP5OI
	 op7uy8GI/mXUjznC++h7Xp8nH8+BHKdf2P2N+HYmr/IrPeyh0573Tq5yIy9PNs8qNgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=T+rWTAbMZ/2LPB5rUUkGLqdgqZQ+VV9lvF8K4LQnRJ4=;
	b=WRwMXGjd7ZNsxTGBbesAKFtajmLywDnP3EWuXrdzXHv2GkcyGMfxExSi0C983O+LZAA8
	 8N3KO+cWVxGmnzoLbZPOAfomCfN042tfe0FZJI93Ded60E9KBB1JU6d/kYohfDOleRoii
	 AsygvwnkdowlUsQJS24N/wqihtql5T5ufULoB76DzfAakHmmnrH7H/6a//4zMcOsZV36L
	 xNKpWLSG5R5Az3QNDmxW2Rr3o9oUd3FnD/Jbk7X2yay6U7J9Ka9uEUAly/vc/jVUYFqWo
	 +ENeDdcsT0M2y+3FxliTs98mE4LovaGlhXvHOX0kcEeUvtH0cBnrjKdMKjYt21HUawQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LtLCflmH;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF59E606A335
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:51:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF59E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LtLCflmH
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so124419395e9.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:51:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796305886; x=1796910686; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T+rWTAbMZ/2LPB5rUUkGLqdgqZQ+VV9lvF8K4LQnRJ4=;
        b=LtLCflmHsqYKasSfKJmufO9Kc70c8DKf3kI6Wxse7YAQA0yzXhywskLn7ycMaQ5wyA
         A9tQ5cKbbJaBcVyQFqEoI3UqdMyZGcCw/BPUWceXc+aL4xCHpSa51KKA7yuAPKv8l4EC
         Ndx+PYkW7gB6KR+FphnOZH8604Zte30Uaabcs+aqas45eAWLjvopluWPGSFIovbAlBKN
         RJRh8gY6NkIyhNoNxiWn4Ai9jYLIPfW73TJsbqLlBrifxCL/Aigw+k+mi0JzHKvWSX69
         SfWhY0h8lT6jt0lnM8FpOCArft81NGA2yDh0c7nOgikn17yZIMloNr57Gh2kF6gi5zvc
         TkVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305886; x=1796910686;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+rWTAbMZ/2LPB5rUUkGLqdgqZQ+VV9lvF8K4LQnRJ4=;
        b=O+i1FwJenbZG1DcEegb55i5fGuSkRQkSaWOMXAcJyjhs+nTIlhCFZu2U+EZ19uHSan
         qDibau65UyDgdWlciMtx0dGm9qaDhDonS/vlsd9kDUceDzQWc1wLjYrFaic6iz3kyx3i
         mhdWCYCtCZvQS0U6HgzIlGcloM2FJTmRx1vePQ8+Bag+aCgj6SQ6GiMxiZyPGWHvuhHF
         pHYnH1trYTSp8c/4DW8JZZMowZ52r1U2Wclg6Zc9cjB/keHLz5wkXcvxkp5vBMkcnyDc
         Fl1RBrujyrYsUQ49/aTRnzgx8CiunNOF7kMu9P/FCzwUz5d5diRul9Jxico13XSRI89f
         ELQQ==
X-Forwarded-Encrypted: i=1; AL+hErEPwSM+oPkZ/4TP3BektgQ1n6YHwXAtXJn6mkd2krXwhsztQdvKPlT2SPtu/408QZBHL1E2rKBSK9oE@vger.kernel.org
X-Gm-Message-State: APuU4Z+493wdgjihhVlbaJrZ5jetqV1u8pVIsiJZuOnDmHUmI73EhUe2
	NV092YuwsiyBShIKhg4FpuNsLB+9D79jamhT1RC4TSXrYGQH8QkObpf4ng+06oYCSls=
X-Gm-Gg: AZFdTZffzn6LcW7fftrku2CN76a4UocBEJfyM8ojhmcV+btOnFm+OI/kiWyk28mByKo
	9Bm5aL2X65EjFEndFiG4yW54a9kWmob4eso3tf3m4FN18VnrYYF0wisSakuoGlA9CshKhtQBjUN
	lPcBBMt10gSKOzozfYgsNIqoHv9AwpUID33PDjKVsdoaPZo768zw0fxVFlKHJFZO4P101hHERcz
	wPaM9h9VtHIggOsqcsDdGgkiJblzH4ty85q6swo6XeciYOCWjbpd5nvqBMt24sXgnVLRG2YUyOF
	7eJYMbVbTaxYVP1gMw9MV59tmNOlPa2vFQZnGo2UBtYHvvcip9MbB5U4BZWHknYMwXnO9ajAVxu
	TzyKwQfqGUTdf0xWSzlaHStJJhppTP/SWwMmxG8EODMVQG00JaYGVqS7Hf4qf5bE1rLTclDydnW
	WvOEVxih7q7hY85LDVAXE+ucsqFv/BVhwG5MvW8uUqDIvDNoQ1NNwHjRpHEKRAJE4sIXebZNFIw
	hhk/kKfmDnyIEzAhQQw72L4j+BIqp9q9bfJtNVlpPqpToeLXCAOYFuKVU8k1emjvRE1JWSZx7pk
	RACcRnVvTayggG5lMKwz140EHyTeD8sw65yrnl5xS9NYDp5O
X-Received: by 2002:a05:600c:a11:b0:4a2:e0c:2b0a with SMTP id 5b1f17b1804b1-4bb888120famr877160275e9.16.1796305886295;
        Thu, 03 Dec 2026 05:51:26 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff53b41sm89880155e9.0.2026.12.03.05.51.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:51:25 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 3/4] reset: toshiba: introduce a TC9564 reset driver
From: Jerome Brunet <jbrunet@baylibre.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Alex Elder <elder@riscstar.com>, sboyd@kernel.org, 
 bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org, 
 krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org, 
 konradybcio@kernel.org, abelvesa@kernel.org, arnd@arndb.de, 
 gregkh@linuxfoundation.org, daniel@riscstar.com, 
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com, 
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com, 
 marex@nabladev.com, changhuang.liang@starfivetech.com, 
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Jerome Brunet <jbrunet@baylibre.com>
In-Reply-To: <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-4-elder@riscstar.com>
 <177dec54772e01a5ee48feaf27fc600f7fd4708d.camel@pengutronix.de>
Date: Thu, 03 Dec 2026 14:51:24 +0100
Message-Id: <179630588443.3767986.11954138491151588195.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3284; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=6up20wntL7YVctkEeozkopSOIaV/xwus7cv2pL7X27o=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCxXfsGRUWN7p5zH0QF2A7aQczi0eh7HM5fg85x5PTq
 j/N/uvSUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgIlEVjD809vRG72IZSffSYbP
 k3QUD3/yOJ+e+tVsLdP8TanmMfv1mhn+8K5PFBc3ZZordJNruU/65q0zny3c6BMXUPi0LX9rO0M
 dEwA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

On 2026-12-01 18:11:39+01:00, Philipp Zabel wrote:
> On Di, 2026-12-01 at 10:08 -0600, Alex Elder wrote:
> 
> > Define a new auxiliary device driver that manages resets implemented
> > by the Toshiba TC9564 SoC.  The TC9564 clock driver creates the reset
> > device, which will bind to this driver.
> > 
> > The reset controller uses two registers to control a set of 13 resets
> > that can be asserted or deasserted.  Only a subset of the resets can
> > currently be managed.  The I2C and PCIE resets treated as CRITICAL,
> > meaning their state should never change (and any attempt to do so
> > results in a warning).
> > 
> > The MMIO region containing the two control registers is mapped by
> > the clock controller driver, and passed via the auxiliary device's
> > platform data.
> > 
> > The reset driver should normally be present whenever the TC9564 clock
> > driver is enabled, so have the COMMON_CLK_TC9564 config option *imply*
> > the reset driver's config option, RESET_TC9564.
> > 
> > Co-developed-by: Daniel Thompson <daniel@riscstar.com>
> > Signed-off-by: Daniel Thompson <daniel@riscstar.com>
> > Signed-off-by: Alex Elder <elder@riscstar.com>
> > ---
> > v4: - This is a new patch containing a new auxiliary driver for the
> >       reset device.  This code was previously included in the clock
> >       driver.
> >     - Checking for attempts to update "critical" resets is no longer
> >       done at assert/deassert time.  Instead, the reset controller
> >       defines a new fwnode_xlate callback to check it at "get" time.
> >     - The spinlock used to wrap read/modify/write updates to the
> >       reset control registers is now handled by guard().
> > 
> >  MAINTAINERS                  |   1 +
> >  drivers/clk/Kconfig          |   1 +
> >  drivers/reset/Kconfig        |   7 ++
> >  drivers/reset/Makefile       |   1 +
> >  drivers/reset/reset-tc9564.c | 190 +++++++++++++++++++++++++++++++++++
> >  5 files changed, 200 insertions(+)
> >  create mode 100644 drivers/reset/reset-tc9564.c
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index aa52ede9a1aa3..8fe319f72eace 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -28744,6 +28744,7 @@ M:	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
> >  M:	Alex Elder <elder@kernel.org>
> >  M:	Daniel Thompson <danielt@kernel.org>
> >  S:	Maintained
> > +F:	drivers/reset/reset-tc9564.c
> >  F:	include/dt-bindings/reset/toshiba,tc9564.h
> >  
> >  TOSHIBA WMI HOTKEYS DRIVER
> > diff --git a/drivers/clk/Kconfig b/drivers/clk/Kconfig
> > index a3d89c55f17a5..c78c5a817adec 100644
> > --- a/drivers/clk/Kconfig
> > +++ b/drivers/clk/Kconfig
> > @@ -187,6 +187,7 @@ config COMMON_CLK_CDCE706
> >  
> >  config COMMON_CLK_TC9564
> >  	tristate "Toshiba TC9564 clock support"
> > +	imply RESET_TC9564
> 
> I'd make RESET_TC9564 default COMMON_CLK_TC9564 instead.

That was my suggestion Philipp. Both are Ok Kconfig wise
The idea with imply is both reference are on single side
Both Kconfig and driver string are on the clock side.

With default, the Kconfig ref in in reset while aux driver
reference is still in clock. It feels a little less neat to me

The reset needs to select the AUX BUS though

-- 
Jerome

