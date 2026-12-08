Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796762670;
	b=KULfEq5GYc325jHCJbn8deCFQOiJp+Wc6wzg/Mz2EnbkV+M9FiF4hMTJU1hJeOeTIKJp
	 G0snuRarSFAOqa3LV8/HsLDFC/PIEugeKAR2NBbYIpE7R8/XpXSla5trpNliWEclu3Y8o
	 I9m4Lm+9qcMz3+KsQaSfUJNpB5Y2COuMihTX0ugsBzvk4kVg935XPCQVN523b8zlzvQIo
	 IC4AJgupUnrHR5IEFUPJtFt9mTPK7bSArjjePSQ0RxtTADffwaqc5PnQ9K4aW3pnpiRJm
	 uoB4BoJsgaNxELB0kkEyLROUzf1W9/vA6Sr5Kty8nViScHRcL9s+tmv2oOnzpN5XOMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762670;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=M+0Ly3hRY0Yhhj1L2pUNqqC4oozrz4U6JuRB97BcSlU=;
	b=kGDVsZLwccbpddeBSs/ftpsuUEEliI9BS/3LKJD+/1gxWOftX4mAbVkIMNzPUYvysS6O
	 oOmOTIeBDFtFcsQfUu85C7PCV+yV4yEdFwYDJZ+XgHDj+y3do99o6/5Q3QMQ7TzEwL7yM
	 HNmKc2EYB3oT4FkJwpFOApd17HDoeXZj4m1Rr02erzYYCXgnd0lvaoRNdFeRBwar80Iws
	 UUom4leJtECtkyydiyFmZnfQXo4bFtBfRg/2QUa5I+jCWhFM5xjMzCl9ZTubbUEznF5Es
	 jKTqhkcfvf7LeDibqU62Np7TH7xW/d5f6Xud5/I+wf+l/ytzH1grx8Br/0MTXpDtd/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRbMEdgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFCE606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 20:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SRbMEdgY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4490C1F00936;
	Tue,  8 Dec 2026 20:44:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796762670;
	bh=M+0Ly3hRY0Yhhj1L2pUNqqC4oozrz4U6JuRB97BcSlU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SRbMEdgYEYTHhRpk7QYJb+xerpR2ACRIEwNEtQBRSrCPKHlAIH4VAwAp5j5zxOMhJ
	 Ryk7vZB0WP1yoj0NkJwx70XJVxSaPAecNTRWP0wQsVf10htm0szcEMwtu6Ha0vd35H
	 LQK0nZ7/0P3GkjX/nkERe0sIgtlCA/78nO8SWZupTHojrvjGr4Xog1Z+AGrGlcAMWM
	 9dD5RDtzaU/zBMrhPD+gjXvE30SYRdggYIO5UQzbT43CV5HUV2uay7pxxy9Nerez+S
	 XvFyHk6fRaivWle1Ji8Zb15q9LrKMohNFoi40ZWCczB2So0TEVVdPa6y2AouYysZSi
	 QqK60gO673/Hg==
Message-ID: <sashiko-outbox-257446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 12/27] media: mali-vpu: prepare firmware address
 space
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-13-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-13-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 20:44:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] media: mali-vpu: UAF and unmapped MMIO access on unbind in
  mali_vpu_remove()
--

commit 6ac282d3443255f3a5ada57436501663df0c3a9a
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: prepare firmware address space

This commit adds per-session firmware address space construction, mapping
the communication pages and per-core text and BSS segments when the
firmware binary finishes loading.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c b/dri=
vers/media/platform/arm/mali-vpu/mali-vpu-session.c
> index 7676723f22f93..451f2232dbcdb 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-session.c

[ ... ]

> @@ -250,6 +255,21 @@ static void mali_vpu_session_fw_bin_ready(struct mal=
i_vpu_fw_bin *vpu_fw_bin,
> =20
>  	sess->fw_bin =3D vpu_fw_bin;
> =20
> +	/*
> +	 * Get total number of cores on VPU element.
> +	 * This will be scheduler decision in subsequent patches.
> +	 */
> +	ncores =3D mali_vpu_read_reg(sess->vpu_dev, MALI_VPU_REG_NCORES);
> +
> +	ret =3D mali_vpu_fw_construct(&sess->fw, sess->fw_bin, sess->vpu_dev->d=
ev,
> +				    &sess->mmu, ncores);
> +	if (ret) {
> +		dev_err(sess->vpu_dev->dev,
> +			"failed to initialise firmware: %d\n", ret);
> +		sess->fw_bin_state =3D MALI_VPU_SESSION_FW_BIN_FAILED;
> +		goto err_cache_put;
> +	}
> +
>  	sess->fw_bin_state =3D MALI_VPU_SESSION_FW_BIN_READY;
> =20
>  	goto out_complete;

[Severity: High]
Can this read MALI_VPU_REG_NCORES and construct the firmware address space
after mali_vpu_remove() has torn down the device?

video_unregister_device() does not wait for open file handles or in-flight
ioctls, and mali_vpu_fw_cache_cleanup() only drains asynchronous loads
tracked by cache->pending_loads.  On a synchronous cache hit in
mali_vpu_fw_cache_get(), event->fw_bin_ready() runs after cache->lock is
unlocked without holding a pending_loads reference.

CPU0                              CPU1
mali_vpu_fw_cache_get()
  mutex_unlock(&cache->lock)
                                  mali_vpu_remove()
                                    video_unregister_device(...)
                                    mali_vpu_fw_cache_cleanup(...)
                                    v4l2_m2m_release(...)
                                    mali_vpu_assert_reset(...)
                                    clk_bulk_disable_unprepare(...)
                                    /* devres unmaps regs_base,
                                     * frees vpu_dev */
  mali_vpu_session_fw_bin_ready()
    mali_vpu_read_reg(...)  <-- use-after-free / unmapped MMIO

Unbinding the platform device during an active stream request therefore
races with this path, causing a use-after-free of vpu_dev and a live MMIO
read while the VPU is in reset, clocks are gated, and regs_base is
unmapped.

Separately, closing any open /dev/videoX handle after unbind hits a
deterministic use-after-free in mali_vpu_session_cleanup(), which
dereferences freed sess->vpu_dev and calls v4l2_m2m_ctx_release() on the
already freed m2m_dev.

Tying vpu_dev and m2m_dev teardown to a v4l2_device.release callback, and
synchronizing MMIO access against device removal, would keep these
resources valid until all open sessions close.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D12
