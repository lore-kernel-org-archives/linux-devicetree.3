Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798045653;
	b=Ii+iwMpiiEViXmlk8Uc22HC5BmHN/93B8U7Lrb+Qs2UOLr7r+H64RnPHDKV/VMIYlzzd
	 bKpHRHyykoZemV4n8cDf0uFUzuOLjQWZIOjdpoBc7wFpw7JZy8DzalDiQHFAUn27Mn2DW
	 QxdKS0rFhhgS5oCkAwE3mP5Db/VWPggH2Xd9pmG13ZHl00Teuj8J0FE78bvQNGUJiNeGD
	 NYVuIb1G5E96xHr1iG4VGwhZfduJP4VxKTMWJFcdaK2QpgDBv87tFsc7mjfIPxYTg67wk
	 AGdw9fguRDo09g/QM2vLX38HkYVaDSwbe9w9+Wv6RYuH1M+zdaUAk13HVk5AjMmTDWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045653;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type;
	bh=N/n0qXsNNuJhSANtS3Hfjp7FQ3Hybm72aSC836jskj8=;
	b=T9zeh7ozPqaQ+LatFfUaCJ91v3z3PvgHuDZ9O0q5FcnOd8EFJrS28rvyeNgF3T6UQqx3
	 /VqpmRgRHx/VfV4LzNA+MqNB0VrMpW4na9zDtY6ZKYFL4FwhfjN3UWjC/rxXLsdxR9toP
	 aAxCD39PvT2t7YPLpZ0G2oN2tZXVER2PCtCks0ODNjZ+jsjyaBmRT3KFC8cxE4faXXBg9
	 VvTVVI02YWTEEJRF1gRlRxGl6ugwoBhwtExZRsEoKtzs9ukSHzowv0fSUzuxosZeZ8wpl
	 ZnK78PjDJP+Pi5F+t8MqsbvRddjngeCXM9OOwO5zTgmPwv07ccAiLy/Xc7imvZR/qrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Qn4nUBVL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A29C606A31A
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 17:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A29C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Qn4nUBVL
ARC-Seal: i=1; a=rsa-sha256; t=1798045601; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=leKIv8HsC1Xe5Zr/rK2tq67x4NFGPJtQbSdrcoiOQ4o488ELy/WQm0SWhZxD6K2VZBy5F0Sh4tBu4mId6n5qEdCEOgQdALHjPWZulPypaEXemT4fEUJbhDGOjOhXDoHAjIVpDedD7Vc8UBKpsgaEL/XFgZArG785oV6emgrjPMQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798045601; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=N/n0qXsNNuJhSANtS3Hfjp7FQ3Hybm72aSC836jskj8=; 
	b=hhp2x2wK4l9Qom1GmNiGs0WrCiugksBfQvESBu7NmOpDsqsjT7chnGBWHr91wbFFr3g6BvlQUOWRSWZcN2KcYaw6UlyXrpuyhhDTbXhXkv0vG6uEwjgyYdtZFb6FJ9OJLwrEdOyAnpr6u7QPxUU+oHExMrpzxP1fCVKjvkTJYiA=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=nicolas.frattaroli@collabora.com;
	dmarc=pass header.from=<nicolas.frattaroli@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Qn4nUBVLgTB97FRvWhQf05wsfvQgyM1r6iDDSU+/O13ejjOKSxXq2eFfFc0ocFnoXWouin991HHVfrYTh7iXwMgcx5wuAWKQ4TLYpUJgATucuEjhcbiX7HMI1WR5bgRvENviD96YrrNp2Dr1irPbrFaXvR1ig6Z1JRYEWpA5378=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=N/n0qXsNNuJhSANtS3Hfjp7FQ3Hybm72aSC836jskj8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798045596936244.15657417495163;
	Wed, 23 Dec 2026 09:06:36 -0800 (PST)
From: Nicolas Frattaroli <nicolas.frattaroli@collabora.com>
To: Sandy Huang <hjc@rock-chips.com>,
 Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>,
 Andy Yan <andyshrk@163.com>, Neil Armstrong <neil.armstrong@linaro.org>,
 Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Alexey Charkov <alchark@gmail.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 Dmitry Baryshkov <lumag@kernel.org>, joachim.eastwood@gmail.com
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Joachim Eastwood <joachim.eastwood@gmail.com>
Subject:
 Re: [PATCH v2 1/4] drm/bridge: synopsys: dw-hdmi-qp: Propagate the bus format
 to the bridge input
Date: Wed, 23 Dec 2026 18:06:28 +0100
Message-ID: <t2Q4iuKtTVe_1xb2exldCg@collabora.com>
In-Reply-To: <20261201-dw-hdmi-qp-bridge_attach-v2-1-a00c3e230898@gmail.com>
References:
 <20261201-dw-hdmi-qp-bridge_attach-v2-0-a00c3e230898@gmail.com>
 <20261201-dw-hdmi-qp-bridge_attach-v2-1-a00c3e230898@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

On Tuesday, 1 December 2026 17:34:41 Central European Standard Time Joachim Eastwood via B4 Relay wrote:
> From: Joachim Eastwood <joachim.eastwood@gmail.com>
> 
> Propagate the output format to the input, so the negotiated format is
> available no matter what follows the bridge.

Why? Wouldn't the MEDIA_BUS_FMT_FIXED case already handle this case?

> There is no functional
> change when dw-hdmi-qp is the last bridge, as the glue already uses the
> output format in that case.
> 
> Signed-off-by: Joachim Eastwood <joachim.eastwood@gmail.com>
> ---
>  drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> index 9842209288369..eed249aca1e23 100644
> --- a/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> +++ b/drivers/gpu/drm/bridge/synopsys/dw-hdmi-qp.c
> @@ -1026,6 +1026,7 @@ static void dw_hdmi_qp_bridge_hpd_disable(struct drm_bridge *bridge)
>  
>  static const struct drm_bridge_funcs dw_hdmi_qp_bridge_funcs = {
>  	.atomic_get_output_bus_fmts = drm_atomic_helper_bridge_get_hdmi_output_bus_fmts,
> +	.atomic_get_input_bus_fmts = drm_atomic_helper_bridge_propagate_bus_fmt,
>  	.atomic_duplicate_state = drm_atomic_helper_bridge_duplicate_state,
>  	.atomic_destroy_state = drm_atomic_helper_bridge_destroy_state,
>  	.atomic_create_state = drm_atomic_helper_bridge_create_state,
> 
> 




