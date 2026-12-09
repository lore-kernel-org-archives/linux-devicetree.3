Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796774720;
	b=wHoXLLsDlohmW4eGy4vBqYXUzoKmskp7XAiSk4W59YpVQpNET+MwnRP7e617h0t8mlPW
	 QaP8LjL9pOk3qLSCRwqLwxiUqBvhxWKZPRSvDhQDbQOts8lcFOnGRH9qwkcM/UzW/8b3E
	 eKc/NLdsJgup+5JnwxS3Fh+r2EIEHIXH5HKMkY4Y3KyLjb5S6UexntOv8yOg1fwiH1Ikd
	 HNXPpS9QACn1JH4ZmZBcz0eWZr55xWmrmfL6tuYRB8TyP7xSikD9yjQqYQInOUoRSYO3e
	 icS9XisRPOs1OtrVFPIY3XMc73bL6vRShq1Y6+NIbVLWh0ABzS30+wj5z/8KjuHlmgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
	b=n+5Cy4Wa4fJWXoF1hIei9apr6CMyLdJ/X7UO1fn1XT70vR/dNFbfhqJcH8nZx2M0/018
	 5ILfR0GKphMjRpDi4Cw9ZyAEv/ZNKekhoTbS11Iek7cUcMw6CM5KzescfF5ne53ciVcTZ
	 rb5Wk+hc/bJVOUFJdFg3G3NvWdzx2daaYrhLpFWwQ+//AcqHdcOwNNtUxQ/u0nHVN2ifq
	 exFtcnKIJCzd5NN2MQlVic0eIwi/eJ8IjR26KWoPfY/XAqtTl795v72rKADHQ5FVI5k0Y
	 UPj24tA7ekTpvMk2QWrMsr28mAXBQhT194jZqfcrTiuDW9nk59vQ+h8Tja93kQWn/dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5mSXAul;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A45606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 00:05:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A45606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H5mSXAul
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-949680e6d83so39995185a.3
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 16:05:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796774719; x=1797379519; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
        b=H5mSXAulqpojIYVmYoUMNaUH/V3ieWqCulGolxMbOSWuUw5yx3R/TPm3i913aAqp9D
         0EnSnLsOos7+rB6s2l2UA7c00OM/h77TPg9odk0pNgY1IQxHiKhqTCYexD0en/8aWwZ1
         0M9eOuRF6L8yaXb8fmiWRVfpiKsm84xW3zQ8k24EWCVaqwJMxcV+oBzcFuv16ZYXM1d6
         fzSCyP6rgnotWTgWSTmp58aLR67vDqQedDfy9aEpjKExJ09LQF0KY/A0EziRi1cozgF7
         UksaB36r6m0ZQf6cV7Y0ycrTfmi48hqRYgcXfC3xtieoO0qkYap86DWY5nmyBoFmYwEE
         FomQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774719; x=1797379519;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vS/m9M647Is7luwGhnwlw7zQ6npPV7t4lD9jA3cyqPw=;
        b=O+KVm560bl3hRuwFn3YOlwhpL+d8vCgCRnxBqKK4lhbdzP8LfSP5xWd+pEtS/PgTv0
         CZTolKXX64CMneX2MbzV6ZZWpb4cW7orY6b535U12tu8qB0Zjw+DegnWrxWEYrWhm10z
         nIXQzhXJW+IR2vnVFJFf1WbbXpEIakFYINJVqGrx/vxiLQvvSnIjfl359tLZvrArEkYr
         kJniaCK54Yx6rPE4A2gchuPV8ZVhQTTXKl/tmdcGBTLTLLcQkZMjZeofxokRAuZI5ExM
         Uf9QqZ8OVZ7D0FiDSXVc5KKcQIhHofehQHEzDgRVe9uG5qT6T/NTr46M6kSI6BwyE7ex
         ggMA==
X-Forwarded-Encrypted: i=1; AL+hErHvxKBj/1GhUDZ2Ab6WeX6XZMmGUI42YU0REzbZnBVBH2BATJH+kcIW9vD7EEsJGdOo9Cb4pxUbbBD3@vger.kernel.org
X-Gm-Message-State: APuU4Z/Lz/1u/mEsLxf4OM0mfkaJj9D7leoh9RK2wxATT51rYl1eyjEY
	aZ6obwbhMaYYgdz2J51qvE5UDc/nz8yGxvpWTS1uVEqmLbmWonYqvenJ
X-Gm-Gg: AZFdTZeegA+dLQwB1lKaaQv3aTL66xrghQWZL/i+wodJ7HD36DoqVrTO/Nyju75PoxR
	0CBqdtmtHwBJVRzuzdUzy+XlAdWZRf/KlLs+eJRK1ejTM9j3e6MPrrlEKirENbmF6cpTvUoHzJP
	8bNpGouCJ7Mc3KYTw0AHphJSZir0wSuqm6jj0njocw0Qb+irpqGj1Qbbus6jarpIbsNTvSwhWw9
	5ASFzW15DrdeLzrnioEGIaYmQY7tTDBJ2bPeKo6Wz6mKmAcgzo7y6YDtgHSwtodB5Uh+4WHgiCe
	LQDo7sVjlBTQ+WSZ6PmsPAgnbrjns39p79ts+1StkXOTZnr7vQEjFfX9hVdzNzYCzw5vSx26PTV
	+KEJa45EF/AOJHXjdGEIuH9YttFXMccDCcVuYwzekDwrEpxdEsKX2I3F13Y4kBxe8GRMwFyqHUP
	OOO61DsJQqeScDOXF8Qe0oHlqbloUVT1uWnRjyEmLVZ/8Xd9XvpmdpXktPK82sDS8Cs6DWkNrqA
	45rWvkFtHJleg58OA9+I/xu7a8gy3UtrJpaG0dWoXeK/5VsyJE3DP1jc50FotxUpV3S9jcXVGuc
	proWNT2PuEXtKMhoPbUwKkrmZrZmWDYvfvBGo7i6W8JuOs7ZBhj6ErGwI7CY9C51aXgHAtZIyZy
	REiOueng8Nb7Upxmb3olG5KGO/2+q4+q3aYFtTJR2iDNkP8RysWI=
X-Received: by 2002:a05:620a:2b96:b0:949:7b15:95c9 with SMTP id af79cd13be357-94ac2f4276emr190193985a.39.1796774718982;
        Tue, 08 Dec 2026 16:05:18 -0800 (PST)
Received: from ?IPV6:2600:4040:5abf:f200::9dd? ([2600:4040:5abf:f200::9dd])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac43f90cbsm45521085a.15.2026.12.08.16.05.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 16:05:18 -0800 (PST)
Message-ID: <1890c707-ff83-417f-ae56-a94f5dfdb321@gmail.com>
Date: Tue, 8 Dec 2026 19:05:17 -0500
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
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 chunkuang.hu@kernel.org
Cc: p.zabel@pengutronix.de, maarten.lankhorst@linux.intel.com,
 mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 matthias.bgg@gmail.com, jitao.shi@mediatek.com,
 dri-devel@lists.freedesktop.org, linux-mediatek@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, kernel@collabora.com,
 justin.yeh@mediatek.com, jason-jh.lin@mediatek.com
References: <20260916110825.102631-1-angelogioacchino.delregno@collabora.com>
 <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
Content-Language: en-US
From: Haipeng Lin <jimmie.lin@gmail.com>
In-Reply-To: <20260916110825.102631-3-angelogioacchino.delregno@collabora.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 9/16/26 7:08 AM, AngeloGioacchino Del Regno wrote:
[...]
> For the time being, even though the latest MediaTek SoCs do
> support DSC v1.2, only DSC v1.1 pre-scr support is implemented
> as an initial contribution (which is rather big, and 1.2 would
> make it even bigger - but that can anyway be implemented later).
> 

[...]

> +static int mtk_dsi_set_dsc_params(struct mtk_dsi *dsi)
> +{
> +	struct drm_dsc_config *dsc = dsi->dsc;
> +	struct device *dev = dsi->host.dev;
> +	int ret;
> +
> +	if (dsc->bits_per_pixel & GENMASK(3, 0)) {
> +		dev_err(dev, "Fractional bits_per_pixel not supported\n");
> +		return -EINVAL;
> +	}
> +
> +	if (dsc->bits_per_component != 8) {
> +		dev_err(dev, "%u bits per component is not supported\n",
> +			dsc->bits_per_component);
> +		return -EINVAL;
> +	}
> +
> +	dsc->simple_422 = false;
> +	dsc->convert_rgb = true;
> +	dsc->vbr_enable = false;
> +
> +	drm_dsc_set_const_params(dsc);
> +	drm_dsc_set_rc_buf_thresh(dsc);
> +
> +	ret = drm_dsc_setup_rc_params(dsc, DRM_DSC_1_2_444);
> +	if (ret) {
> +		dev_err(dev, "Cannot find DSC RC params\n");
> +		return ret;
> +	}
> +
> +	dsc->initial_scale_value = drm_dsc_initial_scale_value(dsc);
> +	dsc->line_buf_depth = dsc->bits_per_component + 1;
> +
> +	return drm_dsc_compute_rc_parameters(dsc);
> +}[...]

Hi Angelo,

I ran into a related issue on my MT6835 tablet with BOE/HX83102J panel.
mtk_dsi_set_dsc_params() right now always overwrites dsi->dsc even
when the panel driver already populated its own RC parameters.

The panel on this tablet hardcodes its own PPS/RC table instead of
taking a standard PPS packet from the host. Its expected table matches
DRM_DSC_1_1_PRE_SCR (except range 14 max_qp = 13) so neither the 1_1 or
1_2 helper tables match the hardware.

Would it be possible to skip the drm_dsc_set_const_params() / 
drm_dsc_setup_rc_params() / drm_dsc_compute_rc_parameters() block when
the panel already supplied them, e.g. if (dsc->rc_model_size) return 0?

Perhaps that could keep the current behavior intact for panels that
only fill in basic geometry while allowing panels with fixed/custom RC
tables to use their own without clobbering the SoC encoder side.

Thanks,
Haipeng
