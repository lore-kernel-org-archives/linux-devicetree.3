Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725045;
	b=tAgfcexwqMQoBpXLR2C+JoK36MqOWZelouX3RLHCq3SAo6DIWHTplpTPPIeSqYeRExIU
	 bUAqv5D6n504i0jpiVO12XjwE8g3jIEZoFHCieHGpO+g1Sz+sWrQoq0+9SLvwIqHFP/jh
	 /fTcgytVXVCNEsUSGKnMOgu4NnBN2uR5AVlg5tu7NrB/anlstqKHZcOJSj+c2snV01tmR
	 nzOzkrFYZCpzlT0NCF74NMopi6ktShbiWW8ppggk079IBfKn/hdvkExKOtUhHBAzshGGN
	 4V44DLd1eeKkk8HLYT0fFu8OOPGX+ITMALNup4XOmLdXtxMAEevq3U2SXZCuv8NBHyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725045;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uxpL9gtEyqcB68cu9VGwsfU6F+hKqX3jFxX/Jm1/WkA=;
	b=mxmucB8u8TEaHYJpLsI6lVznUEF5N5dTH8M2ISQUv4uZcT2uj9c3qmmhgbUCTq6WPGuz
	 UZvdfI2v+U8W2FvE/17SOWrG//oIX3tTsdHFrhqjRMZ2qvt94DCSoGTYiPmajAn2G+Zhf
	 9+v0ANzO1vUjYw/9b/oVwv5QQVV8OpOSVdDzFO0Te4o7NDTxe0T1J7vEdX082JYWJ3DvA
	 4GxoOnOwJWX0NEESO5lIqCFPYfwgH/Ws64wOLsimV3jYDq7O73UfTXxLpEL1T7igSXeDN
	 xSuryO+4ZeN1tb8BjzAq62zXjrfXHQH2hVBnjqQv3xdjmip/TTpT6yBQJZ912xfMZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NF0YzXTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1E0606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 10:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NF0YzXTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 249FC1F0092B;
	Tue,  8 Dec 2026 10:17:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796725045;
	bh=uxpL9gtEyqcB68cu9VGwsfU6F+hKqX3jFxX/Jm1/WkA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NF0YzXTq58cm5TK1h9RLc2jxt9DTiud945nVMSkMr2fjZsx57SLbT8itwP3IA7f49
	 Y60u6DSlH8GNsso8LoNOIRECFRtVAAhds5u7cyM9ltQ2L1UXIietf6Zb3Xe78UwLxH
	 dHBJf5vccHwGGi/M3/Y+iap3/+0dx5wVzFjLNLC3bbxGQDSHvIt0VdudQy5ssIgAM2
	 o6sSmY3ucgByYddD1djtNuxddOxLbPQnkAMayvRLDv+hphhRKOWSy7ZrS6LrSoxlCI
	 pOgKj3qrtbsj+XiAolyzKMkg4xOX3cQIewDgIU+WMoGpLp3zmmiQtqDrxCyZSgvcNL
	 LodsrTPC1yb1w==
Message-ID: <sashiko-outbox-256155@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/6] drm/panthor: Add optional external reset support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunyuan Liu" <cunyuan.liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261208094420.1363742-3-cunyuan.liu@cixtech.com>
References: <20261208094420.1363742-1-cunyuan.liu@cixtech.com>
 <20261208094420.1363742-3-cunyuan.liu@cixtech.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 10:17:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/panthor: reset_control_reset() skipped after probe on PM
  resume
--

commit 82374d38c5294b0bcce8fccc0e439bf813690bb8
Author: Cunyuan Liu <cunyuan.liu@cixtech.com>

drm/panthor: Add optional external reset support

This commit acquires an optional exclusive reset control in
panthor_device_init() and pulses it in panthor_device_resume() after
enabling clocks during initial probe.

> diff --git a/drivers/gpu/drm/panthor/panthor_device.c b/drivers/gpu/drm/p=
anthor/panthor_device.c
> index 9687c59de3505..a3a32abec5f74 100644
> --- a/drivers/gpu/drm/panthor/panthor_device.c
> +++ b/drivers/gpu/drm/panthor/panthor_device.c

[ ... ]

> @@ -511,6 +516,12 @@ int panthor_device_resume(struct device *dev)
>  	if (ret)
>  		goto err_disable_stacks_clk;
> =20
> +	if (!panthor_device_is_initialized(ptdev)) {
> +		ret =3D reset_control_reset(ptdev->reset_control);
> +		if (ret)
> +			goto err_disable_coregroup_clk;
> +	}
> +
>  	panthor_devfreq_resume(ptdev);
> =20
>  	if (panthor_device_is_initialized(ptdev) &&

[Severity: Medium]
Should reset_control_reset() be skipped once the device is initialized?

panthor_device_is_initialized() returns !!ptdev->scheduler, which stays true
after probe.  Both runtime PM autosuspend and system sleep go through
panthor_device_suspend() and panthor_device_resume(), powering off the GPU
power domain without asserting ptdev->reset_control or resetting on resume.

On CIX Sky1, SKY1_GPU_RESET_N is an active-low S0-domain reset in
drivers/reset/reset-sky1.c with no PM save/restore, and sibling Sky1 drivers
using the same SCMI power domain and reset controller (such as
drivers/clk/cix/clk-sky1-audss.c) assert on suspend and deassert on resume.

If power-gating or S3 leaves the GPU needing another reset or re-asserts
SKY1_GPU_RESET_N, MMIO accesses in panthor_device_resume_hw_components()
will time out or hang on resume.  Asserting ptdev->reset_control on suspend
and deasserting or resetting it on every resume would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208094420.1363=
742-1-cunyuan.liu@cixtech.com?part=3D2
