Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562593;
	b=IyeXd6pv55ZF2xU+nJ1upl7y3cHobBaYTh3VI+duqmm/h8pprc2WmHZhE2mkTmRhbDqj
	 /aNb0190O3bgQJyVjUAUJ6qwLqSsocvm+HJRZr1xI1guNdxH2Ue2lcXADjTD1xAmUBJxT
	 3kx8GlMtrKWI3Y2JTIYhK/BIrrfOr1g9QYHSe1q7OysrEYB8FsPmfTa5wJLrJ6f9D/wRY
	 9xR1QN+2/w1+jyYIYV/Azp35zDK0Xxu+N6mR4YjEOTWDH+Nj1g5weW8tzBS2JwtlrdV+j
	 Ykal7qzqoBzRlxxl7DWdyMC8yDuNXMy2jKl2vq0HvrmGBei1NPXxWHq6mwGqOx/2ubA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=8ST0uvvNlS+xWBAGRgjAUVRMXTnh5YdkG0y4qnX57tQ=;
	b=ntxoLSM3kwIazl0EaO4RGguNqLNUoAxN8xB/s5fC0YPEwYfob60zgtX2+c/m0lp+jdpX
	 pmOpeYGiOW9bkmrR7WOyg5B6dH44wz2ZYM9FHiz/gjTHl1iTf5AOWj1Wc+kEE7bu4Od65
	 iwbHzkIRQoY8D6RYjd2ZBrl0RZGBEkgZ1EOEXD+1JHqqLOkunpZzvQk9AgsuuyKU7j77n
	 Kt24qZe68UGlefeko49FPqW0CQKEwjNh7eGcJaF15XOKn9kGO5HFMoWswKPcfI/l8UVUI
	 n9rTW6QLgsZMeADzxh5UD6ioObNDnEy9tuIfRaB2vCixdT2xqT8C6eH+2GqobBgz5xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOQBtarN;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96AAC606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 16:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96AAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WOQBtarN
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so43567305e9.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 08:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562592; x=1799167392; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8ST0uvvNlS+xWBAGRgjAUVRMXTnh5YdkG0y4qnX57tQ=;
        b=WOQBtarNokb9NGy9RO/ra9xGrW0WaO9M/s9+ubwIc2hPbOUDg+NTKZ8u6eOZWBBSPW
         fEpMj6T9hsCiZTrlJBRod2BkP2Ce7T0O9c7FK0ftxiZ3Ge+Cv0EwA63XaH7d8e/7a1np
         JTcmKPDapLY54shIgi1CICY/74xFX0Uh5TFgQygtIp9823Gm11u8WhCDDIPrPE0BaZTN
         wO8JOfzXtBKYespIQhqfVhXJ4IEO/rmWdeisFP7DLYbc/3kLwUM8qTvN1Rb6SVCvMt2O
         ZTTSFcANCBNPzk/jBdxeGakK97Y1qGCcPfydfCIJPK+f08Udc2rKHjqdfTOzsnRXtDS3
         IzeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562592; x=1799167392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ST0uvvNlS+xWBAGRgjAUVRMXTnh5YdkG0y4qnX57tQ=;
        b=RVnff+mrl1LeUjqhaJiWKPe0Sj8MOynGeyZDdJuKnQU6glNoJixtQY4YZYFITAMB3s
         KSpXNezf57hBTLseyJs+4w3E9rhRD12OaMbZfuYc9R0djP33iXK3q6PkxQEBeRbFH6am
         iRK6KVGG4f7ricYofyYHd614ruQxvixr6KEGVU3BSxM22XcbDVS1C3Mq5tg/xoulcnDM
         7pPz2Z0hnNvk2/vNd+eH5TQjB8NLJYalipfATYSDuIoAkzMVa9IcDirKNxiqMiNTEdKo
         1IrfeSVhN+FMR8x9GbQgBFUoHVfxSNzk3sJuiGD3Eq4xhJoUzyPnb5E+10vHT2LYioEZ
         33/Q==
X-Forwarded-Encrypted: i=1; AL+hErHKFPG0WqFa/djOre0iCiZSsw8FpekbC2a1RklKsWAx4mv51lpBiuYz4xcm+Y0umbb4FFVrmjxDk9wx@vger.kernel.org
X-Gm-Message-State: AB4q+uFqYI2BpZlWV2hLQA5hfhGZru7NO8GEnbW5d0nkvdGdjHh7Amdz
	W8ArAn4T1WNydjvpiwzZCQ0II09Cdc1YRWc7C8R+UqvXmQFXBtxVaWHp
X-Gm-Gg: AZFdTZes4NcC7HgnvMe+/28pAM+sI50xU6DBxTIGycrQJdPZPSyY3O/R8kGNs9dwFDB
	oensFtWbKwcFP4SXnpuGCS1OFdUObCHx3JslPwidzRndzrtfivpujS8RKuW1D1+3gGSuxijxLBD
	7Y5ryJh+J2zw0HgJ+wJSsKOLbnP9ivzY9Kn4nDhkUF33VrngHdEByClX6X7CHTc1rLOscA3/3ea
	N88OSQk2z3/zec0hQ9CsuW6VWaADWUlW+ZIZSZQhl7aRKhIIWpkdHepwAcBaWnnrkojnHJQZGiI
	H69+T3+sH+d9g/+dG+0HDm6Q5Y9qylY2IKgdCs+EADE4QUeSg7RVOWmiuJ/SOS5bFX6UpmsbKa9
	EvCJT4MpacjegHxjGXkEgEWGdPeWpGUqqr29F3En+JVovpHzI5QwpK11tPqxOtgwP297bhmyuxw
	ITkZDMurUgcw3Hdj0cJnHRyVX5L/5en+CPHzFAhdvrsE47iTi1Q9PGh3umGVC2R9PDhU67qD4Jw
	xO7t9px3EGt+GWyycB8bI6Zg3SCdeQjHPbWMfit4MSlupTdv4zzbu/RxNpsb2lsbP0CcJk08UIU
	6L1yRDo8auAt4UlRaBrlv/XO2vWNJ9EpXMPijCqpFu052pc=
X-Received: by 2002:a05:600c:620b:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdcf8b0938mr377629805e9.22.1798562591616;
        Tue, 29 Dec 2026 08:43:11 -0800 (PST)
Received: from owl5 ([2001:861:3201:3d10:21d4:3664:9500:2a70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm852183615e9.13.2026.12.29.08.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:43:11 -0800 (PST)
Date: Tue, 29 Dec 2026 17:43:09 +0100
From: Gary Bisson <bisson.gary@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org,
	robh@kernel.org, conor+dt@kernel.org,
	angelogioacchino.delregno@collabora.com
Subject: Re: [PATCH 1/4] ASoC: mediatek: mt8188-mt6359: drop SOF links when
 there is no ADSP
Message-ID: <azPjHXTFUF-SqCct@owl5>
References: <20261229-mtkaudio-v1-0-07b0e52667f0@gmail.com>
 <20261229-mtkaudio-v1-1-07b0e52667f0@gmail.com>
 <sashiko-outbox-291740@kernel.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-291740@kernel.org>

On Tue, Dec 29, 2026 at 03:38:15PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] ASoC: mediatek: late num_links truncation skips SOF link
>   cleanup
> - [Medium] ASoC: mediatek: static card num_links not restored on unbind
> --
> 
> commit 15280a826d32da357508bbf8f37332631e506967
> Author: Gary Bisson <bisson.gary@gmail.com>
> 
> ASoC: mediatek: mt8188-mt6359: drop SOF links when there is no ADSP
> 
> This commit sets card->num_links to DAI_LINK_REGULAR_NUM in
> mt8188_mt6359_soc_card_probe() when soc_card_data->sof_priv is NULL,
> omitting the AFE_SOF_* DAI links when no ADSP is configured.
> 
> > diff --git a/sound/soc/mediatek/mt8188/mt8188-mt6359.c b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> > index f07aeb6371083..0406e3bcaa407 100644
> > --- a/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> > +++ b/sound/soc/mediatek/mt8188/mt8188-mt6359.c
> > @@ -1336,6 +1336,9 @@ static int mt8188_mt6359_soc_card_probe(struct mtk_soc_card_data *soc_card_data,
> >  	if (legacy)
> >  		return -EINVAL;
> >  
> > +	if (!soc_card_data->sof_priv)
> > +		card->num_links = DAI_LINK_REGULAR_NUM;
> > +
> >  	for_each_card_prelinks(card, i, dai_link) {
> >  		if (strcmp(dai_link->name, "DPTX_BE") == 0) {
> >  			if (dai_link->num_codecs &&
> 
> [Severity: Medium]
> Is truncating card->num_links inside mt8188_mt6359_soc_card_probe() too
> late?
> 
> mtk_soundcard_common_probe() runs the platforms->of_node loop and
> parse_dai_link_info(card) across all links before calling
> pdata->soc_probe().  Without adsp_node, it writes platform_node into the
> static AFE_SOF_* links and acquires any codec references parsed on them.
> 
> After card->num_links is shortened to DAI_LINK_REGULAR_NUM,
> clean_card_reference() skips the AFE_SOF_* entries on error or unbind,
> leaking those codec references and leaving dangling codecs pointers.
> The SOF links should be excluded before those loops run.
> 
> [Severity: Medium]
> Does mutating card->num_links here leave static mt8188_mt6359_soc_card
> permanently truncated across unbind and rebind?
> 
> mtk_soundcard_common_probe() saves orig_num_links, but only restores it on
> probe failure under err_restore_dais and not on unbind.  A later rebind
> with mediatek,adsp present (for example via a DT overlay) then loses the
> AFE_SOF_* links and fails with -EINVAL in mtk_sof_dailink_parse_of().
> 
> Registering a devm action to restore orig_num_links on unbind, similar to
> mtk_soundcard_restore_name(), would keep the static card intact.

That's fair, in order to properly remove the adsp links it would require
to change the common code in mtk-soundcard-driver.c.

As it becomes a larger patch, I'll drop this fix from the series in my
v2 in favor of enabling the adsp in the device tree. But that means that
the adsp isn't really optional afterall.

Regards,
Gary
