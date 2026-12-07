Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633026;
	b=wdOhYULto+LmyGYGsZDnyyRprrN8S0vhBS2IOfH218RKGF4APQztcRTu+I65zDNzScAW
	 oXYsa+LsRPwiSxOQDJIuOSmGAPFrcl9xEx6w4ADRUQCLgsbDwhMlyPnnF3n2nSLTwXXuH
	 Mzrf4d74X6/rl9wRxh6ZkFkhK0Rf4SMIiLLuAj5Wu70NRfCoOKC+/xoqKB7Eam5leKZi5
	 F735OECIBZ67vqgpZEIYAKlnDoUDtm0XopMk5R9kN4BFxRZkjmQwtic6eyouPCWxpbq43
	 8whYMJxrswCoCYixMkNFRiAcLXbuYDnhaDRMJBBFa4O7ThIc8Em0nVpnCEZODTcl0ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633026;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=0MkabzXEF2rlheWqVfcTjuen8DgErVHIJWOrW79tkFg=;
	b=jg93PUbK0FfHgexiEsPzT2Q+hq5tswAhy+Fgs3TOXjPC7mwHMP7vWBChqqmDHp9+83rD
	 nIuftvBvRGZHQNWboJsq0JOcj12gFtMxCpAjemkW+uK82O+8qqYV72qLW6OrJsH1rYhqb
	 d2wpJIl3D+6sAwZKdoncwVxS4BtLds9c571X684ag2ZePux2yQcDLEgbryPAgk6j9mfHy
	 BWFG2/cPCtXC2PPZXFr228c/RjsXqOXzu1MNcNgsvJ3Div5Ouii1rzfjbRE8e6Htdd531
	 pUwVDFm2MWAWlniOmQ8LuUGVCY/a6S9HcgClizmvyqrgDYy0EUdY4Ydzj+q8xy4b2yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXJn9Tym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 580A2606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eXJn9Tym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0E421F00936;
	Mon,  7 Dec 2026 08:43:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796633025;
	bh=0MkabzXEF2rlheWqVfcTjuen8DgErVHIJWOrW79tkFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eXJn9Tym9Go5WWHBwMH7dbGw0q7XC5B7vnb5Y+IrnQkXnjdHv32z+lEtS3HlcoWJw
	 Rmkts3EcFDGETCdcIIirNFPRmJ0A754Yb89/mvPCMJKpuovoNhk4lR/QPO/G3HIBWA
	 RBoswAWgnJf32VfcMVmQx5zOzHtbSw+xppw5vXz+4BHhMGv8ExPIeOsXSEDoZD+N1O
	 tb3EnslRzNQq0CiD9Tkp4rrc0tx4qB5J1T9PMXhGYGZg/BJ4bptdVHSkfTd/CrIWnq
	 Wr4p8HpTAkE1BvFv8GO05l3uCL3ksz0aN02S6tf+9ZmQQ8DpQ/eYMLrIVmAIvK3BSp
	 fTFQx1iDXMOqw==
Message-ID: <sashiko-outbox-253609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 7/7] thermal/drivers/loongson2: Add Loongson-2K0300
 support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Binbin Zhou" <zhoubinbin@loongson.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <4e13cd7dc7f0d4b3fdf3b146fdcb3f7d7e195376.1796630519.git.zhoubinbin@loongson.cn>
References: <cover.1796630519.git.zhoubinbin@loongson.cn>
 <4e13cd7dc7f0d4b3fdf3b146fdcb3f7d7e195376.1796630519.git.zhoubinbin@loongson.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 08:43:45 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] thermal: loongson2: missing PM ops to restore LS2K0300 sensor
  registers
- [Low] thermal: ls2k0300_thermal_hw_init() clears IRQ status before
  disabling trips
--

commit ae43e299f2b6e472b94e74c52c83c6163b0520cf
Author: Binbin Zhou <zhoubinbin@loongson.cn>

thermal/drivers/loongson2: Add Loongson-2K0300 support

This commit adds Loongson-2K0300 support to the loongson2 thermal driver,
reading calibration offsets from the chip ID syscon, initializing the sensor
configuration register, and falling back to an old-fuse formula when the
calibrated reading is out of range.

> diff --git a/drivers/thermal/loongson2_thermal.c b/drivers/thermal/loongs=
on2_thermal.c
> index fd00bda820f76..7e7d61f10cf95 100644
> --- a/drivers/thermal/loongson2_thermal.c
> +++ b/drivers/thermal/loongson2_thermal.c

[ ... ]

> +static int ls2k0300_thermal_hw_init(struct platform_device *pdev,
> +				    struct loongson2_thermal_data *data)
> +{

[ ... ]

> +	/* Clear pending interrupts and disable trip interrupts left by firmwar=
e */
> +	writeb(LOONGSON2_THSENS_INT_CLR, data->ctrl_reg + LOONGSON2_THSENS_STAT=
US_REG);
> +	writew(0, data->ctrl_reg + LOONGSON2_THSENS_CTRL_HI_REG);
> +	writew(0, data->ctrl_reg + LOONGSON2_THSENS_CTRL_LOW_REG);

[Severity: Low]
Should LOONGSON2_THSENS_CTRL_HI_REG and LOONGSON2_THSENS_CTRL_LOW_REG be
zeroed before clearing LOONGSON2_THSENS_STATUS_REG?

If firmware left trip interrupts enabled with an active threshold violation,
the hardware can re-latch the pending status bit before the control
registers are zeroed.  Because loongson2_thermal_probe() always requests the
IRQ, that re-latched bit would trigger a spurious interrupt on registration.

> +
> +	writel(LS2K0300_THSENS_INIT_MASK, data->ctrl_reg + LS2K0300_THSENS_CFG_=
REG);
> +
> +	/*
> +	 * Wait for the ADC to produce the first valid conversion before
> +	 * using OUT_REG for the old-fuse sanity check.
> +	 */
> +	usleep_range(1000, 2000);

[Severity: Medium]
Does LS2K0300_THSENS_CFG_REG need to be restored on system resume or
hibernation restore?

loongson2_thermal_driver registers no pm ops, so LS2K0300_THSENS_CFG_REG is
only written during probe.  After hibernation restore or suspend/resume
resets SoC peripheral registers, dpm_complete() calls thermal_pm_complete()
-> thermal_zone_device_resume() -> ls2k0300_thermal_get_temp().

Without a resume callback to reprogram LS2K0300_THSENS_CFG_REG (with the
conversion wait) and clear firmware-left trip interrupts, temperature reads
will come from an uninitialized ADC output register and firmware-enabled
trip interrupts can fire spuriously.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796630519.gi=
t.zhoubinbin@loongson.cn?part=3D7
