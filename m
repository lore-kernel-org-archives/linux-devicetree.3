Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628037;
	b=HGlJK0qxj7+jiwEUoiKj1GV4K0aH2hT9hVia3FvSB6hUtVssyZ0pncePKL89dhN0u0q7
	 sSJaNYx41E4Mv/Duty5YE9WZpD6SDIlJNJnjEis+ONGWjdXkBEkUPUDhZWuzQ8V8WixtS
	 eJTXq4Nmmjmoe49E38dFRu/d8322hXlU0zvuqieAhV7v0zc46RvAVdbEH3UYGgEsFgXaQ
	 p2xiv9MM6pa7P62WxzFO8FF6u6mdhkHz0G/XWd0jElddapfOfu0TFe9BtMbdkOiyt00tV
	 eOx3gxOZZYTM5BYDrWGRbYP4G6pT5cSuk/e61DCqHiFJxSjFtOMuhGIy3f+ENtMl/pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628037;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RcHai+PAZc7OojGFX/oEs8fSmq8IkHPZdQPpd3WYou0=;
	b=LQlf++6HL0jO6E/qaHL3ZLztA/7jpe/JGIZd8Pn/b0HAeKExIPUAE2uBniBn670f/c76
	 gI9CIabldbdnPnOgOZudC9/+EkXABHSnlNv2c/w08KEl3JDEpSMN1aXjyY7f2jUC6+sqN
	 oAJn1fQEcoLwkcYJmse2H8dDCgMOrrVnNZDS8NFKuEHhJKuJHdJ5AkWO7NUsY/19rNIVE
	 iWHmNf+IT7UXyO+7u9s+Dh1ZGQgDtH2Yyioi56DsV/SxD8t+CbdjgMCz/AuYpRz/vsWga
	 3oH7Kr8Qed2aYhZuj+k/K8vOSCcspfYI/HBpt91sy27kOjj3MFS7UGQsIQMc6AhZfnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rj2KgRz7;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6039A606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:53:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6039A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=rj2KgRz7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=RcHai+PAZc7OojGFX/oEs8fSmq8IkHPZdQPpd3WYou0=; t=1798628036; x=1799837636; 
	b=rj2KgRz7KwdGodj+8HZtsDElrU0jECGAm6Jb55b4shu3qaNSPH2DUBJ+Cbb64piX2EFoPxss/l1
	vQuWpYPzYP2FSPdlbMKjF6x1C+YXh0H+E2sSFXpkK/YegTYPT2pMe0GcKRn95eOTNYwr435NY6ujK
	lYW7ZjnjbpcY2t9kK9RNOOa9QJ6QBwauIJLd8GcSveReHK3JwWd6XwsGypsMFPOAyJYwlHoBw1JpX
	kZ3I9C4zJiLUVc0OUapKoQ5kXkVlDWmDrpL80oE53B7FUFJ+wAYpjvYIXFOhRHxnOtcivY4etiTwo
	McRHhgp5udwBgaXUxfh61c30qJDt2vb3LOzA==;
Date: Wed, 30 Dec 2026 11:53:36 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org, Neil Armstrong <neil.armstrong@linaro.org>,
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss
 <rfoss@kernel.org>, Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Marek Vasut <marex@denx.de>,
 Aaro Koskinen <aaro.koskinen@iki.fi>, Kevin Hilman <khilman@baylibre.com>,
 Roger Quadros <rogerq@kernel.org>, Tony Lindgren <tony@atomide.com>,
 hns@goldelico.com
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 05/11] drm/bridge: tc358762: add SPI master support
 to control panels
Message-ID: <20261230115336.3c673cca@kemnade.info>
In-Reply-To: <sashiko-outbox-290315@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-5-d33db8c0c0b5@kemnade.info>
	<sashiko-outbox-290315@kernel.org>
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

On Mon, 28 Dec 2026 11:37:03 +0000
sashiko-bot@kernel.org wrote:

> > +	put_unaligned_le16(WCMDQUE, data);
> > +	memcpy(data + 2, t->tx_buf, t->len);
> > +
> > +	return mipi_dsi_generic_write(dsi, data, t->len + 2);
> > +}  
> 
> [Severity: High]
> Can this return value cause every SPI transfer to time out?
> 
> mipi_dsi_generic_write() returns the positive number of bytes transmitted on
> success (for example, dw_mipi_dsi_host_transfer() returns packet.size).
> spi_transfer_one_message() treats any positive return from transfer_one() as
> an in-flight asynchronous transfer and waits in spi_transfer_wait() for
> spi_finalize_current_transfer(), which tc358762_spi_transfer_one() never
> calls.

That is not true, Some drivers return 0 on success (e.g. omapdrm), some return
the number of bytess. So it works for me...
Yes, according to the API comment, it should return number of bytes.
What is unclear is the expectation of the consumer side, especially consumers
moved from drivers/gpu/drm/omapdrm/displays. backlight_ops.update_status
in panel-dsi-cm gets some return value from some dsi write passed, so
probably it expects zero on success. So just fixing omapdrm will probably give
some fallout.

For this patch series, I will change return handling to error is ret < 0.


> [Severity: Medium]
> Should ctx->pre_enabled be set to true when regulator_enable() or
> tc358762_clear_error() fails?
> 
> tc358762_spi_transfer_one() relies solely on ctx->pre_enabled to decide
> whether the bridge is ready for WCMDQUE writes.  If regulator_enable() or
> any register write fails during tc358762_pre_enable(), setting
> ctx->pre_enabled unconditionally allows SPI transfers to be sent to an
> unpowered bridge or an unconfigured SPI master.  Tracking SPI readiness
> separately from regulator balance avoids this.
> 
Well, I do not think that any write should be attempted on an unpowered
chip, so bailing out there early should be the way to do.

Regards,
Andreas
