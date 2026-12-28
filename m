Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462489;
	b=eCT+i52eoD4SA7cZriAM8ruomEgrXttRq3EyRCHUkCK9hhZjbvz+Y4RrRWWpsiIX7Xn1
	 4uPWergelJ9fh0XbcvdLFI2iA2VWPmep8B6CPA+fEoIr4cmeD3uJ+8HzfdZB/QZLi2kmt
	 Amyq1fhJRLbIhO1dK9/pm8HC7eUq8NSoG9TAUuENZdK9W2ktSYyqAg0d9vCefLMbiKbuc
	 mdzJ3MRny8J06484nomalShSggbGM4e8KXgCfTG3qEpQJixGarM1xzpMhxUmeOz7m2dFC
	 jVmIo09DADSJvqLTsTNpbyuxfCZU7cbg/BmNKHUV8bIWf6t9sMJM1KK1Da9wPALTc0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462489;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ph0hD1rwzNfzVy/6zZvLoha58LMNOMqTvPQ6n53fB24=;
	b=so8X+dQHgrcMEWLd/qvADwg4myNa1hKojgmsd0SA6XbuRsNkNBB6p4qP8zrFLj53dQCQ
	 mQccEr14eLyrKLo952DUn/py0Fgj/30sZzcCUGfLsAZ1mLsmswt9tvYm3xvkhS4dYBC48
	 jwJmZWsbVE+muaqybVNlUa+sQ7FUeRCqZ2GGVOFDyEmLmR5/XVWGfCEP7NxwYaDjJ6tj+
	 701+xiLMf1zso5PzzppTh54UtnxJBQD0gyONxRSJE881KaeQQA7zn7n3b4xm+Krcovxjn
	 mISejqEwfW7sM0uW8N9hmdJa4ru3eaVsndQlhxsEMxCx/C8XEqUc6evucLcnmG2p4+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=FroH4Zvy;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3317A606A684
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3317A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=FroH4Zvy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=Ph0hD1rwzNfzVy/6zZvLoha58LMNOMqTvPQ6n53fB24=; t=1798462488; x=1799672088; 
	b=FroH4ZvypP+l2pjyFRXgP4w3min/DsTb+ui9dWNvnwhTY23SR5r63VYo5WyuZCmF95XPgmSTgtm
	zweBP3JpJXg4V2hWpiIlhvADomzQT+ha0y65hNZ+AbDIf7B68s/Y37b7OOOk7NQq0rfgjlTuvhCv4
	yooEVwbBzzKrnD5e9spcs9pQeL6qPJgsoDffc1P8yMVeU8TNCmf4tqrIrYi5jP+Z7repVz1W+L8yr
	VRe/Y1rnNIZxCcMrtZf371YjNpTM8UcmKEdzMxtZvjdYCQV5JhonkB9PL7bNlYbWthb1H61k+vIdx
	TYzCEam2g03eZehAupRLcTfLWjbEE1tQ4Dog==;
Date: Mon, 28 Dec 2026 13:54:37 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 11/11] ARM: dts: ti/omap: omap4-embt2ws: Add displays
Message-ID: <20261228135437.4c17b08f@kemnade.info>
In-Reply-To: <sashiko-outbox-290331@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-11-d33db8c0c0b5@kemnade.info>
	<sashiko-outbox-290331@kernel.org>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 28 Dec 2026 11:45:32 +0000
sashiko-bot@kernel.org wrote:

[...]
> [Severity: High]
> Is GPIO_ACTIVE_LOW inverted for reset-gpios on both &dsi1/bridge@0 and
> &dsi2/bridge@0?
> 
> gpio1 pin 15 was previously hogged output-high to keep the bridges out of
> reset.  In drivers/gpu/drm/bridge/tc358762.c, tc358762_parse_dt() requests
> reset-gpios with GPIOD_OUT_LOW, tc358762_pre_enable() drives logical 1
> while the bridge is active, and tc358762_post_disable() drives logical 0.
> 
> With GPIO_ACTIVE_LOW, tc358762_pre_enable() drives gpio1 pin 15 physically
> low, holding both TC358762 bridges in hardware reset whenever either
> display is enabled.  The other in-tree toshiba,tc358762 user specifies
> GPIO_ACTIVE_HIGH.
> 
There is a fix in drm-misc-fixes but not in drm-misc-next. So this issue will
go away by itself in the next version.

> > +		clocks = <&tc358762_refclk>;
> > +		dsi-lanes = <2>;  
> 
> [Severity: Medium]
> Can the 2-lane PLL error path in tc358762_pre_enable() leak ctx->regulator
> and leave ctx->reset_gpio asserted?
> 
> Setting dsi-lanes = <2> exercises the 2-lane path added in commit
> "drm/bridge: tc358762: Basic support for 2 lanes".  tc358762_pre_enable()
> enables ctx->regulator and drives ctx->reset_gpio high before the
> dsi->lanes == 2 block, whose early error returns skip setting
> ctx->pre_enabled = true.
> 
> When the pipeline is later disabled, tc358762_post_disable() returns early
> on !ctx->pre_enabled without disabling the regulator or deasserting the
> shared reset GPIO.
> 
I had the impression that these problems already exist. But maybe I
misread tc358762_post_disable()

[...]
> > +
> > +			display@0 {
> > +				compatible = "epson,panel-bt200";
> > +				reg = <0>;  
> 
> [Severity: High]
> Does placing display@0 under bridge@0/spi while bridge@0 port@1 depends on
> it break modular panel autoloading?
>
> tc358762_probe() registers the SPI controller with
> devm_spi_register_controller() (creating child display@0) and immediately
> calls tc358762_parse_dt() -> devm_drm_of_get_bridge().  If
> panel-epson-bt200.ko is not yet loaded, devm_drm_of_get_bridge() returns
> -EPROBE_DEFER.
> 
> That triggers devres cleanup -> spi_unregister_controller(), which
> immediately unregisters and deletes display@0 before udev can read its
> modalias to autoload panel-epson-bt200.ko, leaving both displays unprobed.
> 
hmm, shouldn't udev get an event about the new device, autoload the module.
Ok, then, something must trigger the deferred probe again. Maybe do
the two displays help each other here? That seems to be itchy.
Never seen this issue in practice.

Regards,
Andreas
