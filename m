Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.95
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797302664;
	b=ZtCnw8RcMGzKxphIIjr1Bf71xKAms1gFyOLeZBoRMHeWkMqY7mY9kaEH80YA23lJMl7Z
	 e876I/KSt33UJV3R8vVd3tYFDS50qJHg02kwFYb7EP5IGB7Q1zCPqrzZgKOHhaMuN9ghJ
	 mtEJ8ss7GcC4bFd5RCSa441ozrzvzbgkzk0eBBKumosZk4KIc6vgurZSFzKavxdCiyh8H
	 0ZqnSdYQn+dK7FMuKx+uTTNs02AUyJVfOkU6wcuEeE/t0prW1fpxCfY3TzZ3VmLqxrCEN
	 IUSPGY9657zk5fo0cMvv0pOXVIV94M0jwIC+dGcecTRlXdKWfhxHf/E+r9aWeejcovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797302664;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=RbkFyTrz/9p/a+HbgPG7FPljggbVz1/Y0Z4FdXCsB3g=;
	b=kT0HguUpDJE0Nn7khECbNEpaJSMMjzNICf1BbgPACXqDdf/gh5qTA7aC6ZiO3ZH6kRNc
	 h70GIe5zN3kwRyZGUhue8dfLQTWoi9kQD7EBpON9ymN0gc38tq2T2txjm/MvKrgdkJ8SA
	 cBxnVB5jq39r4Kz+SNqduxEbmpOTgmU4ZHJyAcjIhNIexffZUiTEoIxg6/fSBotQiOkEE
	 8wmNU9Cp/Gnn4abaZui5XFOxDiR/aoBbbivfS1wE8YuC0+SjyHiLCSJTfnA+Xftl5TWh5
	 T4C4rTvXJaPLiF9fu20Cqe9oE/DEqxTf0GUYDlUzQI8BvnlVVbX8wvOfFZLuhEYtmLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jzCRhvVE;
	arc=none smtp.remote-ip=220.197.31.95
Received: from mail-m1973195.qiye.163.com (mail-m1973195.qiye.163.com [220.197.31.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538BB606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538BB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jzCRhvVE
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70ee1d1ae;
	Tue, 15 Dec 2026 10:44:12 +0800 (GMT+08:00)
Message-ID: <b27b1d1a-505e-4de5-b235-6e6d2593f9f0@rock-chips.com>
Date: Tue, 15 Dec 2026 10:44:10 +0800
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
Subject: Re: [PATCH v2 2/3] drm/rockchip: vop: Add support for RK3308
To: thesnowfield@sakurapi.org
Cc: Sandy Huang <hjc@rock-chips.com>, =?UTF-8?Q?Heiko_St=C3=BCbner?=
 <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, Yuanpai Zhang <ssp97@sakurapi.org>
References: <20261208-b4-rk3308-vop-v2-0-7697e1ae05c0@sakurapi.org>
 <20261208-b4-rk3308-vop-v2-2-7697e1ae05c0@sakurapi.org>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <20261208-b4-rk3308-vop-v2-2-7697e1ae05c0@sakurapi.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa277960e6503a7kunm13c07ac8799a41
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTU8ZVhgZHkxPGkIfThoYSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=jzCRhvVEU+pRbG4yySGLEq/RN8m/jLKA3FfxoWzn+p5k8DqBh4+nJg86tNZIcHwpd/24A6CvSPJJBo4gNzLiAvo8MLR7ewFF/w64Nn32GL6be9rpOST8CwQ2rsIrCcw/y72fRq9BI8QePtbag8kQOC/YQmHgxqX+8i1Q9xoAxNU=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=RbkFyTrz/9p/a+HbgPG7FPljggbVz1/Y0Z4FdXCsB3g=;
	h=date:mime-version:subject:message-id:from;

On 12/8/2026 11:55 AM, Chiyuki Akatsuki via B4 Relay wrote:
> From: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
> 
> Add VOP support for the Rockchip RK3308 SoC:
> - Internal RGB LCDC output interface.
> - WIN0 (primary, with scaling) and WIN1 (cursor) planes.
> - Max output resolution of 1920x1080.
> 
> Co-developed-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Yuanpai Zhang <ssp97@sakurapi.org>
> Signed-off-by: Chiyuki Akatsuki <thesnowfield@sakurapi.org>
> ---
>  drivers/gpu/drm/rockchip/rockchip_vop_reg.c | 40 +++++++++++++++++++++++++++++
>  1 file changed, 40 insertions(+)
> 
> diff --git a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> index 72301e0a3..38fb863be 100644
> --- a/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> +++ b/drivers/gpu/drm/rockchip/rockchip_vop_reg.c
> @@ -1234,6 +1234,44 @@ static const struct vop_data rk3506_vop = {
>  	.max_output = { 1280, 1280 },
>  };
>  
> +static const struct vop_output rk3308_output = {
> +	.rgb_en = VOP_REG(PX30_DSP_CTRL0, 0x1, 0),
> +	.rgb_dclk_pol = VOP_REG(PX30_DSP_CTRL0, 0x1, 1),
> +	.rgb_pin_pol = VOP_REG(PX30_DSP_CTRL0, 0x7, 2),
> +};
> +
> +static const struct vop_common rk3308_common = {
> +	.standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1),
> +	.cfg_done = VOP_REG_SYNC(PX30_REG_CFG_DONE, 0x1, 0),
> +	.dsp_blank = VOP_REG(PX30_DSP_CTRL2, 0x1, 14),
> +	.dither_down_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 8),
> +	.dither_down_sel = VOP_REG(PX30_DSP_CTRL2, 0x1, 7),
> +	.dither_down_mode = VOP_REG(PX30_DSP_CTRL2, 0x1, 6),
> +	.dither_up = VOP_REG(PX30_DSP_CTRL2, 0x1, 2),
> +	.dsp_lut_en = VOP_REG(PX30_DSP_CTRL2, 0x1, 5),
> +	.gate_en = VOP_REG(PX30_SYS_CTRL2, 0x1, 0),
> +	.out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16),
> +};
> +
> +static const struct vop_win_data rk3308_vop_win_data[] = {
> +	{ .base = 0x00, .phy = &px30_win0_data,
> +	  .type = DRM_PLANE_TYPE_PRIMARY },
> +	{ .base = 0x00, .phy = &px30_win1_data,
> +	  .type = DRM_PLANE_TYPE_CURSOR },
> +};
> +
> +static const struct vop_data rk3308_vop = {
> +	.version = VOP_VERSION(2, 7),
> +	.feature = VOP_FEATURE_INTERNAL_RGB,
> +	.intr = &px30_intr,
> +	.common = &rk3308_common,
> +	.modeset = &px30_modeset,
> +	.output = &rk3308_output,
> +	.win = rk3308_vop_win_data,
> +	.win_size = ARRAY_SIZE(rk3308_vop_win_data),
> +	.max_output = { 1920, 1080 },
> +};
> +
>  static const struct vop_common rv1126_common = {
>  	.standby = VOP_REG_SYNC(PX30_SYS_CTRL2, 0x1, 1),
>  	.out_mode = VOP_REG(PX30_DSP_CTRL2, 0xf, 16),
> @@ -1302,6 +1340,8 @@ static const struct of_device_id vop_driver_dt_match[] = {
>  	  .data = &rk3188_vop },
>  	{ .compatible = "rockchip,rk3288-vop",
>  	  .data = &rk3288_vop },
> +	{ .compatible = "rockchip,rk3308-vop",
> +	  .data = &rk3308_vop },
>  	{ .compatible = "rockchip,rk3368-vop",
>  	  .data = &rk3368_vop },
>  	{ .compatible = "rockchip,rk3366-vop",
> 

Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>

-- 
Best, 
Chaoyi

