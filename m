Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.238.236.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798464349;
	b=3IAu5+/w6QlXoY5r+ZeINm9ZAv9dkHI4cQsTIy6DtTGKbSSeLEM5Y9q0JvIuQpga3EW/
	 MW0GdwKH8XVi9vU+ydhhvrehxqPFmzZSo9LoFGZ43xH6pRQmkra3c/R3MZqUKsn1G9t/g
	 8dcDwWjqA8WyllLp0CpxDoz1JhvrGqxkKETzSNnII2WOD4cV5G+S8BPWyuM8UHtifmPJ6
	 TyZlm8aRv73kJNz3IF4wTUYug9WKX2VN73ghjml9q4HXfN3uC0noFxzoLG7v84rpZkK3c
	 0FkCJoYVfzoYtAOWoGxd5kxVEOUw7Qd55h5IXeW/N9r+ZWR7F6M4bt5xalKrBuuwcyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798464349;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Sx9PYnJ0milV6LmTSS5IV+m8WrkBszQ7VwlOgHiM4+0=;
	b=YGXsRYwXLchOV+fbgFv+8jR+08N6WtJDwT+NySWy4Mewsd5msE1zgDPkjOB8xyDbcBn+
	 F1ztwjgDSxRAVdm2GwWAR7bQGjbWkYOBh7ZtaEatCAyXQTvPQA6575U82yw+8DscyQl3K
	 /K34fm6T/gsTwyeaV4RZN7TXfemVvAnzPdB8RCFz5HhNGLCCNUqNfbvdgwIBj6ZUoBENP
	 X3AKuvCHJ2A/b/+eWpCpGv8L1s5P1QdZIO7AE795W2P/JbpK/p16en+WrW06c0Bd1Biim
	 6yiEZkoagZb7NJlS6UtPM1Dv0OFiCYmsB7NyptWbjGbgJEFKD17DhYBs2HlK8hjqFmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kemnade.info;
	spf=pass smtp.mailfrom=kemnade.info;
	dkim=pass header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=UQ0wHDgV;
	arc=none smtp.remote-ip=178.238.236.174
Received: from mail.andi.de1.cc (mail.andi.de1.cc [178.238.236.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A5E606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 13:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5A5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kemnade.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kemnade.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=UQ0wHDgV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=Sx9PYnJ0milV6LmTSS5IV+m8WrkBszQ7VwlOgHiM4+0=; t=1798464348; x=1799673948; 
	b=UQ0wHDgV9oJaSnFfEcngogrssIGpWBv/UiGv5IE3rlbmE0clPt97wo2/TLJEVZc3iEK8kDeVJAS
	NPvsvkVYZi0uh8jinmtF6gk2g4bnH3DWSiTthpt/osK9cJ5akbqEuOZhqTVkHO8dYm/0shbxvzKNa
	bZ/08KJZxYAPtygOQ9iinq4glYEr4SbbuN4owP7vCzwM3H9MCamIFr/7SPut2TW50xqdumvwiii+a
	uHpbF+s+p5+0YRGd5yi9JwwYANWLfxNh2IgoQG6S2YtmARgNSL4rOQvY+93Nh60/PLawVCJhTvXyW
	tGz0gc14UssDEHhfFGePKC3qepVewnaOAAkA==;
Date: Mon, 28 Dec 2026 14:25:37 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, Luca
 Ceresoli <luca.ceresoli@bootlin.com>, Tomi Valkeinen
 <tomi.valkeinen@ideasonboard.com>
Subject: Re: [PATCH v2 06/11] drm/bridge: tc358762: make LPTXTIMECNT
 configurable
Message-ID: <20261228142537.6b61c285@kemnade.info>
In-Reply-To: <sashiko-outbox-290312@kernel.org>
References: <20261228-b2-panel-via-bridge-v2-0-d33db8c0c0b5@kemnade.info>
	<20261228-b2-panel-via-bridge-v2-6-d33db8c0c0b5@kemnade.info>
	<sashiko-outbox-290312@kernel.org>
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

On Mon, 28 Dec 2026 11:34:35 +0000
sashiko-bot@kernel.org wrote:

> commit 64795a96cc692cf0782815102b36dbf0418a7971
> Author: Andreas Kemnade <andreas@kemnade.info>
> 
> drm/bridge: tc358762: make LPTXTIMECNT configurable
> 
> This commit replaces the hardcoded LPX_PERIOD constant with a per-device
> lpx_period field read from the optional "toshiba,lptxtimecnt" device
> property, defaulting to 3.
> 
> > diff --git a/drivers/gpu/drm/bridge/tc358762.c b/drivers/gpu/drm/bridge/tc358762.c
> > index c5ddfce549bfb..929d330a86188 100644
> > --- a/drivers/gpu/drm/bridge/tc358762.c
> > +++ b/drivers/gpu/drm/bridge/tc358762.c  
> 
> [ ... ]
> 
> > @@ -225,7 +225,7 @@ static void tc358762_pre_enable(struct drm_bridge *bridge,
> >  	tc358762_write(ctx, PPI_D1S_CLRSIPOCOUNT, 5);
> >  	tc358762_write(ctx, PPI_D0S_ATMR, 0);
> >  	tc358762_write(ctx, PPI_D1S_ATMR, 0);
> > -	tc358762_write(ctx, PPI_LPTXTIMECNT, LPX_PERIOD);
> > +	tc358762_write(ctx, PPI_LPTXTIMECNT, ctx->lpx_period);  
> 
> [ ... ]
> 
> > @@ -340,6 +340,9 @@ static int tc358762_parse_dt(struct tc358762 *ctx)
> >  	if (IS_ERR(ctx->reset_gpio))
> >  		return PTR_ERR(ctx->reset_gpio);
> >  
> > +	ctx->lpx_period = 3;
> > +	device_property_read_u32(dev, "toshiba,lptxtimecnt", &ctx->lpx_period);
> > +
> >  	return 0;
> >  }  
> 
> [Severity: Medium]
> Should PPI_LPTXTIMECNT be computed from the DSI timing instead of adding a
> raw register value property "toshiba,lptxtimecnt" to the DT ABI?
> 
> The commit message states that the real meaning of this value is not known
> from public sources, but sibling Toshiba TC3587xx drivers compute
> LPTXTIMECNT as the MIPI D-PHY T_LPX counter in HS byte-clock cycles minus
> 1 so that (LPTXTIMECNT + 1) * T_hsbyteclk >= 50 ns (see
> tc358768_bridge_atomic_pre_enable() in drivers/gpu/drm/bridge/tc358768.c
> and tc358746_apply_dphy_config() in drivers/media/i2c/tc358746.c).
> 
> On the Epson Moverio BT-200 at 36.8 MHz pixel clock, the hardcoded count
> of 3 falls below the 50 ns T_LPX minimum, which explains why register
> readback fails.  Hardcoding a static register count in DT locks in a
> permanent ABI that breaks whenever the mode, lane count, or HS byte clock
> changes; tc358762_pre_enable() already has mode->clock and the DSI lane
> and format configuration to derive this value dynamically.

That sounds odd, the review talks about HS mode clock, but at least for the
id register read we are in low power clock mode if I understand correctly.
So I doubt this reasoning. Tomi: can you confirm this?

Regards,
Andreas
