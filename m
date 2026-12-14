Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269150;
	b=i9CbFB4cJf3wSC7wO3G9oYW1/RUqNyooqj9nXa+iWKwqDkEq1ISdF/Fmt3oqO53ExJGU
	 5p5nzzHfONMxtYc7f0zzVf0SmqPhqF4PiaU6s1ojvIkwPZsvYdMFRVFn9U83fmiu38h2G
	 N6SkDdbTX8oVSq8k7X+24XJ9s6ubeOwHaS355whWEA75pR0JEddVU2HZyyO1+HlEfv95w
	 ZtRPtPAgZAHuipyfzQtcySTiFu1TPJJnecRrgEiKTozJxNZEG7S+fvoOiVBCZkKNI5GZ3
	 elqky1dUa7m9vb/RXLdp4OVKnrikUg0k8I6vDKL6tQkscLsiRKOBTBBiNUkm5xaUsbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269150;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=nDYNaJ4WwEJVyOUY7ytS8w0/f52OpI6Yp2zvyt71DuU=;
	b=3JdYN9ZADkAQr8n8rQo+1+STHRlnvp4RROwMqprDK/8jquCXlM58pH9ikFJAy4ngFfxo
	 uRO7kjhpLxvamazL7iJNhAAxM+6Nk10LHkv8CMFxkN9ThptVwsxs3vsBsmdMOPkqZSyJZ
	 UGRm2tUmSt7l3Rutr4s6yiEaC9boib2CPDB/jtFwqYcKng3YBogZrPGZp+PdpCzjhr2zE
	 E2c2xuczzRx7tnSBkPooRqcoSMzB57KB8TR6s4Bp1DN3KYo7QpQp9RgU84+uOVlq3a5a/
	 WQahgZaeOvHpHrYR4Kp6qAJ6g1PxYBkBSpG6r5omDb8vHgum5FLSEkdPtM99avsyN0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=elLTkXtm;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A65E606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 17:25:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A65E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=elLTkXtm
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 19CFBC0A2BA;
	Mon, 14 Dec 2026 17:26:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6D4F060223;
	Mon, 14 Dec 2026 17:25:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0C710103C1B4C;
	Mon, 14 Dec 2026 18:25:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797269146; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nDYNaJ4WwEJVyOUY7ytS8w0/f52OpI6Yp2zvyt71DuU=;
	b=elLTkXtmymL8MV1mYZHq+mjoPZOUrsiRrrccA5bau4kLQCwRZC+n2ip/FeFotp3dWksJNr
	3ezZGBLHUQBn9saZVCQxgoDdsSZaJ8UWCo+p/PDK7z1ZwE5tClD6qoVS06ttK95NUPiu53
	BIfVE4X+P3YsWxb7+6B9xs0CSt8u0p1VQ7HOtG4NC8aMuL1zLtC+ni+QqpUD6wPJNxDHNl
	f0KmevvlvXPy8gx29dRRxkzCvDElNtQZd/ba2NTBdLcGstR+Y+rvVH/6ZbpzMMhIDWV1Rs
	hoGISWAuppqK7gRbkl4ItNUub/Rt2OktKxLpuI2VqMTJBwabtZZRyPvECcrGBw==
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
Subject: Re: [PATCH v4 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, luca.ceresoli@bootlin.com, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
 <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
Date: Mon, 14 Dec 2026 18:25:38 +0100
Message-Id: <179726913802.265576.11502954984296058607.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

> Enable support for two-lane configuration which is done by setting the
> LANSEL_SW_EN and LANSEL_SW bits in the Pad Control register.
>
> Configure the number of DSI data lanes from the data-lanes property of
> the remote (DSI host side) endpoint.  This property takes priority over
> the panel descriptor value, which is now only used as a fallback.
>
> Signed-off-by: Kory Maincent <kory.maincent@bootlin.com>
>
> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> index 0854c4cf7ebd..f0fa2f995bbd 100644
> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> @@ -2612,6 +2612,16 @@ static void ili9881c_send_cmd_data(struct mipi_dsi_multi_context *mctx, u8 cmd,
>  	mipi_dsi_dcs_write_buffer_multi(mctx, buf, sizeof(buf));
>  }
>
> +static void ili9881c_set_lanes_cfg(struct mipi_dsi_multi_context *mctx)
> +{
> +	if (mctx->dsi->lanes != 2)
> +		return;
> +
> +	ili9881c_switch_page(mctx, 1);
> +
> +	ili9881c_send_cmd_data(mctx, 0xB7, 0x3);
> +}

I'd feel safer if you always write the register value, not only in the
2-lane case:

	ili9881c_send_cmd_data(mctx, 0xB7,
	                       mctx->dsi->lanes == 2 ? 0x3 : 0x??);

>  static int ili9881c_prepare(struct drm_panel *panel)
>  {
>  	struct ili9881c *ctx = panel_to_ili9881c(panel);
> @@ -2652,6 +2662,8 @@ static int ili9881c_prepare(struct drm_panel *panel)
>  					       instr->arg.cmd.data);
>  	}
>
> +	ili9881c_set_lanes_cfg(&mctx);
> +
>  	ili9881c_switch_page(&mctx, 0);
>
>  	if (ctx->address_mode)
> @@ -3012,14 +3024,20 @@ static int ili9881c_dsi_probe(struct mipi_dsi_device *dsi)
>  	if (ret)
>  		return ret;
>
> +	dsi->mode_flags = ctx->desc->mode_flags;
> +	dsi->format = MIPI_DSI_FMT_RGB888;
> +	ret = drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, 4);
> +	if (ret < 0 || ret == 3) {

Out of curiosity, is 1-lane a potentially valid configuration?

> +		dev_info(&dsi->dev, "No or wrong devicetree lanes number\n");
> +		dsi->lanes = ctx->desc->lanes;

Luca

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

