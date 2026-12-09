Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808586;
	b=t1vDP7UC+9Ygi9kLVv4xGqkIYZlxeT16ZfFuqvfRVP+QPi0klI2IraEMWD7ZNYbmkcOM
	 HJeKp8aJ+ZmO0fig6XmqpzHsLUniDNo8B8pCvCmHSj6P1tu0YyYjIO6TrR4iu6wbz8aOF
	 TArtryZ/ccVZlT6hlJVVlCZFVMBH8TRFoTEbpDH5LzPR47Uuj3XetztQrGLY3djdyCrCX
	 eq0B1mpoeImkGqzTI39AHbIZ+Qas9yefpYnKGTDwgbT6p4w7OdzCOkWpsdQ9K17d1itJd
	 xImevxwfCg/VvEK5PAdGICpc5n89Taa+TZ2kp3LlyS1KeOlQK8XaRCJmgHiCBx7aqHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808586;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=IFSijaDrha19vOepSkJKUywAD4k0ElY5At1pXi++Fss=;
	b=21T095bQ0sqK3uP8orASoUSCesL8S9bqHnxBFxpI4CO34yMwUfgJkV425IzZxhuu5v7m
	 2Hxhot9AS2noWMDIxDXzDdPTJMIenWSG96rI2CVU+36SWB1DzQZvDA3sKeRtxMtjXFsp0
	 VJJUbEnr4l/wY46geb4ATjCJG/1Rb5M5kKTRRkQhTVQervVkb9Jhu4/Ok/b4KUOQFSiej
	 DoUYaeAfEb8WiYBNcDUtR7q6lh1tOC6Ezb/AhumhhAaU4F9rSqchIJdjKN+y+9qsDmiJG
	 nEKdQunD710l3QP18+4LbKdsHRpZhYCD98zkjd8riiq82em6WMldsWRhWk6fnNvPwpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Kaxk+sCX;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A71606A680
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:29:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10A71606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Kaxk+sCX
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id D47A3C08C90;
	Wed,  9 Dec 2026 09:29:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CB9E3601DE;
	Wed,  9 Dec 2026 09:29:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 20DBF11ED084E;
	Wed, 09 Dec 2026 10:29:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796808582; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=IFSijaDrha19vOepSkJKUywAD4k0ElY5At1pXi++Fss=;
	b=Kaxk+sCXAQklKkAteJqfSMwCg4OrnVvshPYMw8QxACPALbjBr56j8VvNeTVN2Cmi3akyU5
	JuYdsgLt48DA3oSpgTF/o7g+2M9boHVrTQjT6MnE3ykBrrLftXduVsURRbbCcc9+NZDwBR
	9goCSKKk+PyUGe0PGFmt5Ekkv2xsmB+gV480rV9ACz9xklYoRQvK8+M4oIyG4GZuzN9lQH
	CIabjDJCAPBKQc8zTPqp+IPIeOvxAVXYfebt0uyNwNtLpsBsXa9ob13FeE+zwFtuNpTKF2
	+uvHfhhxjlEK1U39HbxW6vOiDLOVRutAlcnkDv2S2d5SQOkGKn5RMhoiKT484A==
Message-ID: <7ebfbc59-2ecb-4b38-9a57-3c78af5811d5@bootlin.com>
Date: Wed, 9 Dec 2026 10:29:38 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v4 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261208-feature_sfto340xc-v4-0-f1d2d843788f@bootlin.com>
 <20261208-feature_sfto340xc-v4-2-f1d2d843788f@bootlin.com>
 <sashiko-outbox-256926@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-256926@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/8/26 16:40, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/panel: ilitek-ili9881c: remote data-lanes overrides
>    2-lane panels to 4
> - [Medium] drm/panel: ilitek-ili9881c: 3-lane DT falls back to 4 lanes
>    in probe
> --
> 
> commit bbe12662b2a8e83d6d9ed6ebb47fce8eec47887c
> Author: Kory Maincent <kory.maincent@bootlin.com>
> 
> drm/panel: ilitek-ili9881c: Add support for two-lane configuration
> 
> This commit adds two-lane DSI support to the ILI9881C panel driver by
> programming page 1 register 0xB7 when configured for two lanes, and reads
> the lane count from the remote endpoint's data-lanes property with the
> panel descriptor as a fallback.
> 
>> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> index 0854c4cf7ebd7..f0fa2f995bbdc 100644
>> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> 
> [ ... ]
> 
>> @@ -3012,14 +3024,20 @@ static int ili9881c_dsi_probe(struct mipi_dsi_device *dsi)
>>   	if (ret)
>>   		return ret;
>>   
>> +	dsi->mode_flags = ctx->desc->mode_flags;
>> +	dsi->format = MIPI_DSI_FMT_RGB888;
>> +	ret = drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, 4);
>> +	if (ret < 0 || ret == 3) {
>> +		dev_info(&dsi->dev, "No or wrong devicetree lanes number\n");
>> +		dsi->lanes = ctx->desc->lanes;
> 
> [Severity: Medium]
> Should an explicit 3-lane remote endpoint fall back to ctx->desc->lanes?
> 
> drm_of_get_data_lanes_count_remote() only returns 3 when the remote
> endpoint specifies three data-lanes.  On a 4-lane panel descriptor, falling
> back sets dsi->lanes to 4 on a 3-lane host, either failing attach with
> -EINVAL or driving an unwired lane instead of rejecting it or using 2 lanes.
> 
> Also, since port and data-lanes are optional in the binding, valid device
> trees that omit them will log "No or wrong devicetree lanes number" on
> every boot.

Yes but either we report nothing if there is something wrong, or we 
report it every times it's not described. There is no way to differ 
between no data-lanes property or a wrong one.

>> +	} else {
>> +		dsi->lanes = ret;
>> +	}
> 
> [Severity: Medium]
> Can this overwrite dsi->lanes to 4 on panels that only support 2 lanes?

Yes, but I think the devicetree should prevail on the driver config.
As data-lanes parameter devicetree was not parsed until now I don't 
think will be a lots of it in the devicetree.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

