Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407543;
	b=AdQhpefR2gvNs0WoWy6TRUy9WKTwxHRZlEpik9gr8AjFjbvgDntQlBfdc13gXJ4pL/qe
	 nI8xFRuJHQkRND79M7cj6HTSEIN1b5wwfNbxZcz3lDyxLeRg9CACycL5aYvkbHa3LIblO
	 jeG9DRBEiyiT36a7s/rP7SuIvB0dwlg1t083xFrFx00z7+JQ9iy9bq0QPj81rBegEQkR+
	 9EFZS2pvy+1yEW7SRoS2WA5xmPgckcaFlq1uMI9qQe/5P9SPr8jP6giSiX+iB+brFIu8R
	 dziOzpJihGK+bo123sYuZWHOpGVmi0oLeVb5IndHWZ8Qimsb0/6oYHWCJHxzgsCyI4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407543;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=5140Ew8jUrncCWfAjP3mvPoO+8Uy+f959UX8Y4z9Sfk=;
	b=eYiFUETeutGtXJQhjeJL5cgndBPe4IkLW0F0AykI9p3Jlhl+oihfMzO6OrGDNJzqm9Qr
	 XpuDGh9ut6f/OMgxLAAeXkGqjt8Ghhm6H+lmP2ZqGYgcZStPL6/DEf+czwxdjbzZXUvcK
	 AMCY+A0IsrMEDzU5G1awECed6G06zpDstLaF8rr6J2zNs65r12elUvTHo7ebISQfhrsh5
	 Sh9rRa/68axNmhzM3kZlR/ARGCPKxa3nOyNNqpqUUMFNgN8TQN/vVl9PunP3/wmPuXJg+
	 6F2dRKclIC9mS44LdszWXHCt1FQx36iesBd74i36+XTNrgty1I2N0Uwb4k3sVue7mcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1gJueQhP;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D34606A6BB
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 18:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D34606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1gJueQhP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 6FE07C026DB
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 18:05:52 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6239F603C4;
	Fri,  4 Dec 2026 18:05:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6516511EA1830;
	Fri, 04 Dec 2026 19:05:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796407535; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=5140Ew8jUrncCWfAjP3mvPoO+8Uy+f959UX8Y4z9Sfk=;
	b=1gJueQhP+V1gIlOcBkGGH+I+uNjuFcTuOKRffNdcAN0Eek3nspkGkTbAGMpjVayejTJm0J
	2s2mLbF3QyMerpSaa+YEhAggKVrZCGw+MKU0RCrMjfbNKnM0XCtTRs3rjyGOMwqY1XaedM
	PclTpkHxyl2fDhrnZ2TmWCETmWkN8f6DgY9qR1XrnhHZ0W+KCoE91I9Yb+VwTSiJ9elJrQ
	BbUu7N34NwmA/QXU1a9f1dhIvmt9FcnH7Ux8K5HYsUyidotvnEv+a8KMOnEG1umHZwnV2c
	ApsOrWP+oXbGSG5qv923h+hhISHtUozvXac/a83T6hIOQtba9t7JhXqEuX4oJw==
Message-ID: <b65860c0-321a-4834-a0a4-9054f061120c@bootlin.com>
Date: Fri, 4 Dec 2026 19:05:33 +0100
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
Subject: Re: [PATCH v3 2/3] drm/panel: ilitek-ili9881c: Add support for
 two-lane configuration
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 robh@kernel.org, conor+dt@kernel.org
References: <20261204-feature_sfto340xc-v3-0-2417aeda6126@bootlin.com>
 <20261204-feature_sfto340xc-v3-2-2417aeda6126@bootlin.com>
 <sashiko-outbox-250316@kernel.org>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <sashiko-outbox-250316@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3



On 12/4/26 18:28, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] drm/panel: ilitek-ili9881c: ili9881c_dsi_probe() attaches with
>    0 lanes
> - [Low] drm/panel: ilitek-ili9881c: missing newlines in
>    ili9881c_dsi_probe() logs
> --
> 
> commit e899140e568f50f7b97bce08c9f86acfc451c3c2
> Author: Kory Maincent <kory.maincent@bootlin.com>
> 
> drm/panel: ilitek-ili9881c: Add support for two-lane configuration
> 
> This commit adds support for two-lane configuration in the ILI9881c panel
> driver and reads the lane count from the remote DSI endpoint when the panel
> descriptor omits it.
> 
>> diff --git a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> index 0854c4cf7ebd7..a858830c9f520 100644
>> --- a/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
>> +++ b/drivers/gpu/drm/panel/panel-ilitek-ili9881c.c
> 
> [ ... ]
> 
>> @@ -3012,13 +3024,22 @@ static int ili9881c_dsi_probe(struct mipi_dsi_device *dsi)
>>   	if (ret)
>>   		return ret;
>>   
>> -	ret = devm_drm_panel_add(&dsi->dev, &ctx->panel);
>> -	if (ret)
>> -		return ret;
>> -
>>   	dsi->mode_flags = ctx->desc->mode_flags;
>>   	dsi->format = MIPI_DSI_FMT_RGB888;
>>   	dsi->lanes = ctx->desc->lanes;
>> +	if (!dsi->lanes) {
>> +		ret = drm_of_get_data_lanes_count_remote(dsi->dev.of_node, 0, -1, 2, 4);
>> +		if (ret < 0)
>> +			dev_info(&dsi->dev, "No lanes number described");
>> +		else if (ret != 2 && ret != 4)
>> +			dev_warn(&dsi->dev, "Wrong lanes number");
> 
> [Severity: Low]
> Both dev_info() and dev_warn() strings are missing a trailing '\n', unlike
> the other log messages in this driver.

Oops indeed.

>> +		else
>> +			dsi->lanes = ret;
>> +	}
>> +
>> +	ret = devm_drm_panel_add(&dsi->dev, &ctx->panel);
>> +	if (ret)
>> +		return ret;
>>   
>>   	return devm_mipi_dsi_attach(&dsi->dev, dsi);
>>   }
> 
> [Severity: High]
> Can this call devm_mipi_dsi_attach() with dsi->lanes set to 0?
>
> When ctx->desc->lanes is 0 and the remote endpoint omits data-lanes or
> specifies an unsupported count such as 3, ili9881c_dsi_probe() logs a
> message and falls through without setting dsi->lanes or returning an error.
> 
> DSI host drivers assume device->lanes >= 1: vc4_dsi_host_attach() divides
> by dsi->lanes directly, causing a divide-by-zero oops during attach, and
> dw_mipi_dsi_get_minimum_lbcc() indexes minimum_lbccs[dsi->lanes - 1],
> causing an out-of-bounds read.
> 
> Also, drm_of_get_data_lanes_count_remote() returns -EINVAL for out-of-range
> counts as well as missing properties, so the ret < 0 branch misreports
> invalid lane counts as missing.  Returning an error on both failure
> branches, as jadard_dsi_probe() does, avoids attaching with zero lanes.

I can't do that, because this will broke panel like the kd050hdfia020 
which have no lanes number described in the descriptor and maybe no 
data-lanes devicetree parameter.

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

