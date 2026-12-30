Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619630;
	b=4bq9nLhEdMPUIOxvTIbgvs75+U47WTDTo+KVCPs7+yY8eiH6BXljnUy12ymNcrHzDJFu
	 pCbjRDz+ijqRFoUmsfh8+2KBgcbD30cE9F00xAwu5coReWC8PZfjztn9lGB68KPYgolDs
	 43k14mBNOYIDpdsA2YiY5KH5LrWiMOWhNLm6l4h1ZtCnRmCvtltTDSiExkHJZKGmhijgN
	 e7Cbb9UwFSAlZf5/tR9l6wEJMUYtb1WcY8KLjyEO58jZr/MmC09E+lk72ElFgdZ7NsOEX
	 vlJjs44YnkiSYoMWq1PHaQAWw5dvuVDiXnPSiNkIBZUVVegxANMiiz5ypKVGKWCDfaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619630;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kJw3u1wXu+Akiee4AhvdcJkvyVeymG2HiS+wgrOXc5k=;
	b=ljzQ0q3vn4tlNL5JR8++lNfBUEDLeQ2Eaic4LetVLB/NAuBG53523ql5SblRwC8rwq5P
	 oHp+qQs/DVVQD38UGBLTxU98rdR6GnIYojvk16CqAh227Hsaj5vypsu6v7/eSLLt2gK58
	 5ecgCi3u05Ih+Y+2aq7KC9l6eOFuqdBqv4jxQT4VTrLpwa/9+Cccv2/w8vnSJcvvrdO0O
	 fnTcunCnyq3Z/Y0qNhVpTrdssYbDc2U7NQjUMYjVl8vmcrSiHi1JX4zzoJIFyrNzXp81M
	 cxMmd0sTGJ++jGCoPuHUWkfp0i9Mh0q1LypTvJxTWQU72TSTH1i3AbD2xqVYolYCiHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnQxd7PG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EFF606A335
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MnQxd7PG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9E7F1F000D9;
	Wed, 30 Dec 2026 08:33:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798619630;
	bh=kJw3u1wXu+Akiee4AhvdcJkvyVeymG2HiS+wgrOXc5k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=MnQxd7PGXqdHr9decYAaG+ybAJbAKfHax6VogU1X/+lL7lsBINDfcWszC6xY9Cr1m
	 rA08DMRi2sbSNBpkq0dKwEPoJNGu2UQ6apUtt1Z8Zqp71R4rhSSaYxjW1CpuDRMMgO
	 5TmnFqirdWQL/30MGe6O9UEo7PGY7b9xSBMBZarYgTiC1DbIgKZ/4s8l5xnG43+Bxy
	 gF+MoEe04lwpoZ2PdilkmYV6KamOnk/1GbTm5aUFNO3blRsjm6hkdHFOTRfQc/7nhs
	 /wAktzq7hp/swX6xr7JYI5nms4ESX2wCAuhBcmX3h57D8e+wiUeShxubyofCXUCast
	 ErMf/TRWRnNew==
Date: Wed, 30 Dec 2026 09:33:46 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Brad Fitzpatrick <brad@danga.com>
Cc: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
	Heiko =?utf-8?Q?St=C3=BCbner?= <heiko@sntech.de>, Andy Yan <andyshrk@163.com>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Damon Ding <damon.ding@rock-chips.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4 1/3] dt-bindings: display: vop2: require the output
 interface id in port endpoints
Message-ID: <20261230-new-sympathetic-frog-b5ddc3@quoll>
References: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
 <20261229-bradfitz-vop2-endpoint-interface-id-v4-1-6810e8ddb453@danga.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261229-bradfitz-vop2-endpoint-interface-id-v4-1-6810e8ddb453@danga.com>

On Tue, Dec 29, 2026 at 05:46:47PM +0000, Brad Fitzpatrick wrote:
> The reg of an endpoint under a VOP2 video port is the output interface
> id (ROCKCHIP_VOP2_EP_* from include/dt-bindings/soc/rockchip,vop2.h),
> not an endpoint index. rockchip_drm_encoder_set_crtc_endpoint_id()
> parses it to decide which interface mux to program, and id 0 is not a
> valid interface.
> 
> The NanoPi R3S (RK3566) dts ships its HDMI port disabled with no
> endpoints, so I wired it up myself and got the vp0 endpoint wrong:
> reg = <0> instead of the interface id. It had passed dtbs_check, but at
> runtime the interface mux was never programmed and instead I was left
> debugging a mysterious port mux done timeouts and flip_done warnings
> that look like a VOP2 timing bug.
> 
> I verified dtbs_check still passes on the 130 in-tree arm64 dtbs with
> a vop2.

This does not belong to commit msg. It's obvious that you need to test
the binding, no need to write it.

> 
> Signed-off-by: Brad Fitzpatrick <brad@danga.com>
> ---
>  .../devicetree/bindings/display/rockchip/rockchip-vop2.yaml | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> index 93da1fb9adc47..21a2b1248232a 100644
> --- a/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> +++ b/Documentation/devicetree/bindings/display/rockchip/rockchip-vop2.yaml
> @@ -112,6 +112,19 @@ properties:
>          $ref: /schemas/graph.yaml#/properties/port
>          description: Output endpoint of VP0/1/2/3.
>  
> +        patternProperties:
> +          "^endpoint(@[0-9a-f]+)?$":
> +            $ref: /schemas/graph.yaml#/properties/endpoint
> +            description: |
> +              Connection to one of the VOP2 output interfaces. The reg
> +              value is the interface id, one of the ROCKCHIP_VOP2_EP_*
> +              defines from dt-bindings/soc/rockchip,vop2.h.

Unfortunately this feels wrong. The endpoing address rather defines
hardware port on this device side, not the remote.

Best regards,
Krzysztof

