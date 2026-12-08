Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774166;
	b=3qIW5OB66KE4S0q2wPWaJ8RCSAVwhMJZIx9grr1a+UzZjozEIwwU4jkEY6pVI+Kz9o7/
	 AaaxObh7myCot+rYttyNqzmJNsJyAsp54Xu327Xg+U9WFDnN0AiBQxTLPH7ygCNUeGoYF
	 NLXW9rcwTl44A/uF2UeEfbyA446nNJUDz/yDnzntINBDJ67fqQ519VApQboQCVv/+JIAq
	 DhQPVAQz3PzRNZa31VwsDyJGLUrp4Lsny0IYelOyorwJOtX1z1rmRDqMqiosb/eZJ6YiC
	 MpmsarwZUNJUKkFdMU4Iyuf1RtGVUDEjWOSX6icsNcVnFQRbts4xgzRkwuooa1oEDjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dqN3o3sI7BOI0iRwvDV9ylD5xarulR8pLjoGNTNrVyk=;
	b=Ms2K+AVoUtBEAxmPqc/KMxzw7C/DmL67waHtpO0TKKhUmsxbQj+pSY1h/v30763VGIUG
	 vcovYF+ddzyB7c24EnNFxcAikbZ3LMw2lRZUahzDKyaCHocMs3/ck4sQeKjwkq70nLlFM
	 FauscsVu1Xxq40SVNE71Bd/WN3m9F16TJqjmIcmAWCkBmp8QTuNtW4ZU08nl+u68GgPkC
	 kE907BYGf+QIFim6rQVZNnhjxndy3uB5hxkCwuIfDh0v6nCc9Wbz++YaxLYZK8YDw0zi0
	 bgMa2ctGiCv+gFNN5+7WuEUtVIy8iW432VspmXc1PLrLEU76wrA5OralRookBCYx77w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRux1d7x;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 985BB606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 23:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 985BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRux1d7x
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-55b8cd4e2abso2814911cf.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 15:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796774164; x=1797378964; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dqN3o3sI7BOI0iRwvDV9ylD5xarulR8pLjoGNTNrVyk=;
        b=kRux1d7xpaplw2WqOzCu4itnttV3WCwNtmssszz739o7Y6XiwC8tSOww0e/fWiUMUX
         F4rNOi52Z96QgGphIBJN1sTU2bnL+IgQlG7JiyQMB4MYOSsN3elgiWr75K45Q/mXcSkA
         Vb+/JUksy09cPZI9wj3D3WOlAVGRkt/0UwHyhkKEXCJ5wVsyHeTTsv9aEK0/l7QrpzrQ
         9EX33CF6Jij1JcmJzgblAc8XMGfyofqySllFQqFZk1lsr8YNlAEebt4YzDI5HBGM6Lhd
         5Ogq/bzZVoY7/HhCZp6V6YbjCfVnA5Z5GfAUB6BEmv4I3pBx/W9OOc/gqufTFwzrriRC
         kLdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774164; x=1797378964;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dqN3o3sI7BOI0iRwvDV9ylD5xarulR8pLjoGNTNrVyk=;
        b=ySp6G7Gb3/mHNdP5k7b2AMenxLIoVPsMMoZe4w+7pFg/FRzcNzIb0Jzi55LlC9+dzA
         BbKcjb2KOcET8qTq5PuO5jd1pOHIxmFCy1KkqYUw8N3DToJpEagPhPal/6C7N0Gor9ZA
         qNozxiD/jW/d/j6BhznSxCggmrBsYH2ZikTjsCJjzuBfSbZjmH7QVz5kZpjUqlsmHxxL
         DQkPnJawbBsf1xQlcXeDxa59iF4Hm6/8ncnAtyBQ45Psrdil8DzcXMbBJ89ZVvMZ3Llu
         vPgUPwLp/fqmBeeHED1yZCl/xsQyl2SxUU//IAaofJ/BNjkycXKcswgGmjMCNccUDlWU
         IPPg==
X-Forwarded-Encrypted: i=1; AL+hErEabCSMno1ZCCcjxfPYyEofNWyakOk7WeFpFjxtIOOxptVqauobxNG0leOi7uDXas6V1eJGMfnR0vDb@vger.kernel.org
X-Gm-Message-State: APuU4Z+CzNj31LDAU/C3nWJ/vVMEY8rgihWi9cr6s5r5itaRah8OOI5z
	66vKI8uQlE6PO0o8+wEZqh8qwx0AcVe6V2TqtJeC8Ip+BkMdbPkkxQril028XVe+JYQ=
X-Gm-Gg: AZFdTZcXYteF/3DQfMsnPuKwpCRRQaJDlAz5HAOzP05UfjVNIt/LhVhKG6dYDWhXKa0
	cS9ANqM0qf68TaRgCFBm6twIE1VUsYNVjPpzl8US85AtDE2GKDpUeFFTzb9qnp3ydXtb3IElQET
	szrKj2Q+eCjMRNgkVgoEaCURF/7Qi2iqAcrqDVnsddO0RDgHKPI0vUrdwlmDE1dmnmIKdUX4Wqq
	Db/TJEIG7nEHnOxSkPudXJvAmh4RZRxm40iLx4BLeFprzMn/dun4DKc7M3o1Siy+d6tU+zg1mlp
	NV2Cn5Pq+/f8gAsnycLpPI7wrA9G6MKBVSYztl0bNvhctcV5MXztlR1tugwHVraWjVLN1+jLTDT
	MJeFNSjhAo9jlra/Ob/JJcjLiIYp3casv7ikm6pxlYGp5bUX+Bslx4MPFnafBm76CSGQmSMkUt1
	vd9T6bLJqUOAyLcCY4UMo8EMebbuYfgaS0XmBLDQinYeL71qF+B7aEq6dFyFvI6jngButHrq9JZ
	Z/B3z3QlPDmYRTn+k3VukFDqLHi6jgTU+s7iFYjThsG1Ea0NeDuvVi5iBA/BIIx1uPZFiDn9TGT
	kiexLzX/xHbHBBB34khHFs5sUQLg5LT+PBHpG78n7xqknehhlIImSmGCgJ3KB4jDc8TpbzR/0oY
	Z28ayFMmrGzQ+5WE5xj93WznSomUBC2Bn5RUP6mqwt9xR71BvWRA=
X-Received: by 2002:a05:622a:14c6:b0:536:92a8:aa99 with SMTP id d75a77b69052e-55e7da6b184mr10751421cf.71.1796774164179;
        Tue, 08 Dec 2026 15:56:04 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c3157656sm5932586d6.24.2026.12.08.15.56.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:56:03 -0800 (PST)
Message-ID: <7c8bb877-a0db-4d7f-a5cf-14dc1dbaeb67@gmail.com>
Date: Tue, 8 Dec 2026 18:56:02 -0500
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 02/13] drm/mediatek: Implement Display Stream
 Compression support
To: sashiko-reviews@lists.linux.dev,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: robh@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
 dri-devel@lists.freedesktop.org
References: <20260916110825.102631-1-angelogioacchino.delregno@collabora.com>
 <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
 <20260916112209.15D5A1F00893@smtp.kernel.org>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20260916112209.15D5A1F00893@smtp.kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Angelo,

On 9/16/26 7:22 AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential issue(s) to consider:
> - [High] drm/mediatek: dsc: Hardware enabled before configuration causing mid-flight reconfiguration
> - [High] drm/mediatek: dsc: Stale dsc_config_done flag breaks non-DSC display modes
> - [Medium] drm/mediatek: mtk_dsi: Uninitialized DSC slice_chunk_size used in early PS control write
> --
> 
> commit 28d40a7882b85945a98abc9cb60efffdd694dc30
> Author: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
> 
> drm/mediatek: Implement Display Stream Compression support
> 
> This commit introduces a new driver for the Display Stream Compression (DSC)
> IP and adds DSC parameter handling to the mtk_dsi driver to compute and
> configure the required compression parameters.
> 
>> diff --git a/drivers/gpu/drm/mediatek/mtk_crtc.c b/drivers/gpu/drm/mediatek/mtk_crtc.c
>> --- a/drivers/gpu/drm/mediatek/mtk_crtc.c
>> +++ b/drivers/gpu/drm/mediatek/mtk_crtc.c
> [ ... ]
>> @@ -406,6 +409,17 @@ static int mtk_crtc_ddp_hw_init(struct mtk_crtc *mtk_crtc)
>>  	for (i = 0; i < mtk_crtc->ddp_comp_nr; i++) {
>>  		struct mtk_ddp_comp *comp = mtk_crtc->ddp_comp[i];
> [ ... ]
>>  		mtk_ddp_comp_config(comp, width, height, vrefresh, bpc, NULL);
>>  		mtk_ddp_comp_start(comp);
>>  	}
>>  
>> +	/* Setup the DSC if present, with the config coming from DSI */
>> +	if (comp_dsc && comp_dsi) {
>> +		dsc_cfg = mtk_dsi_get_dsc_config(comp_dsi->dev);
>> +		if (dsc_cfg)
>> +			mtk_ddp_comp_dsc_setup(comp_dsc, dsc_cfg);
>> +	}
> 
> [Severity: High]
> In the loop above, mtk_ddp_comp_start() is called for all components, which
> would execute mtk_dsc_start() and set the DSC_EN bit. Since
> mtk_ddp_comp_dsc_setup() is only called after this loop finishes, does this
> enable the DSC IP hardware before its configuration registers are initialized?
> 
>> diff --git a/drivers/gpu/drm/mediatek/mtk_disp_dsc.c b/drivers/gpu/drm/mediatek/mtk_disp_dsc.c
>> --- /dev/null
>> +++ b/drivers/gpu/drm/mediatek/mtk_disp_dsc.c
> [ ... ]
>> +void mtk_dsc_stop(struct device *dev)
>> +{
>> +	struct mtk_dsc *disp_dsc = dev_get_drvdata(dev);
>> +
>> +	writel(0, disp_dsc->reg + DISP_REG_DSC_CON);
>> +}
> 
> [Severity: High]
> When the hardware is stopped here, the disp_dsc->dsc_config_done flag isn't
> cleared. If the display pipeline is later restarted in a non-DSC mode, will
> this stale flag cause mtk_dsc_start() to skip the bypass mode setup and
> incorrectly enable the compression hardware?
> 
>> diff --git a/drivers/gpu/drm/mediatek/mtk_dsi.c b/drivers/gpu/drm/mediatek/mtk_dsi.c
>> --- a/drivers/gpu/drm/mediatek/mtk_dsi.c
>> +++ b/drivers/gpu/drm/mediatek/mtk_dsi.c
[...]

Thanks for this patchset, I'm using it to bring up mainline on a Moto
Pad 2026 (MT6835). I ran into sashiko's flagged first issue on real
hardware and saw a consequence of the stale dsc_config_done flag
(second issue) when re-enabling the display in DSC mode without 
switching to non-DSC (needed to get touch working...)

First enable: mtk_dsc_start() sees !dsc_config_done and starts DSC in
bypass.
Later enables: mtk_dsc_stop() wrote CON = 0 without clearing
dsc_config_done, so mtk_dsc_start() sets EN on a cleared control 
register.

In both cases mtk_dsc_setup() then disables and re-enables DSC_EN mid-
-stream after the loop. The panel receives a malformed stream for a 
moment at every enable, on this hardware the panel can't recover from
that unless it is reinitialized, showing some snow/static patterns.
Manually toggling DSC_EN off and back on mid-stream reproduces the same
garbled state until the panel is reinitialized. 

Moving mtk_ddp_comp_dsc_setup() before the config/start loop fixes this
on my hardware (clearing dsc_config_done in mtk_dsc_stop() would still be
needed for switching back to non-DSC.)

Thanks,
Haipeng
