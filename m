Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766505;
	b=fcyk48sn16dtgxCu6N+8JmWT7rsrgNpmmwEDvypc3naUfDtSPuJFAjPqPU/jiUxkEzLO
	 q1fqXgl8St8TlBmcvRXFu/5mDBOTEMrNi/Yao6SXIbJAVK7Ozcu/61aE2jfE3/tCqWONW
	 pFiAf0z/bIbzyU9pO/9+zVaQnWtZSewHbk3sXxEQZwANTLh1gE6MCDJYhOBy4TGPQ7vu3
	 2/McM/bh6DPWgtVkxgWqUPZcjQu/sSXK5cNEN75uWJmaIbuGhhaAoYOY4GHC5BblsF8T7
	 o2SBkMOE8SNncoS9m9Ym3DTo/YDxIy5kKwJbyT99ER/rkNQ3VrX8ykpuf1R1gb/9TxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766505;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=g2DQpmfp2QQH3ZoCA1HnnDH86R4eSifBYFwcgngdWbQ=;
	b=TMZNdXMSBWRJFVnlPItW5ihevWXKQplwRwKbiWyPbPfmbdU0NJ1qOgWBL0vjB4KLIGAT
	 9atZvuHmEFgY7FPTg8AA7VEVB0GchJSZ/pzSpKDZ0NXso65ClcNZWEjW/7KRwcgDzAXKH
	 YEB1yd6tRut5nwr81MY4TW5CbZfKh8hajKzHWqLe8piEtZPOyhgOoHzJNjtxwhHQJ5eAV
	 rOK1Um/FRyJ1VTzq6O2aj3G5EFnTb844tVuykvGfxy/P7rALFlduj1lwB2LVCqRC0PAwf
	 VaVYAbBYirHf/UsTwP5LqThVQPtSWlVLXJoNTUL0tpbzlRrPzsuiZzv091AIJvl28PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMyJPTgz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9459A606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 21:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMyJPTgz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06AA51F0092B;
	Tue,  8 Dec 2026 21:48:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766505;
	bh=g2DQpmfp2QQH3ZoCA1HnnDH86R4eSifBYFwcgngdWbQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RMyJPTgzmfETEtC6+21EroB8NTEzy1cos95o47ou8lpiknR07JVq34TVhUgne7dvX
	 OOHNzr28DwHvC44QOaDQKEwLWAOHNBRSP1/p9GPIeqyl0Tk15tNjrGiov9aSL5g5no
	 5Su0rh5/12OMklxSAuxiOcA05x1wc/yC0rXRqItABR519Fklpqf7jW8Qn4s5+dAgR7
	 BvmxYNIUg9KCAc5tWjKHJeumHOp8Nx1mCr9/mNmJtM5RSTDFBSQzW507ld4IXr7Fve
	 JWocDqQjxmTqAMuG0xIV2sl6o7a7XGSHp1iaS3L+TX2GVlrNpiQkReDTY24S3kFE1g
	 TnU5qaYljVD9A==
Message-ID: <sashiko-outbox-257551@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 16/27] media: mali-vpu: add single session scheduler
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-17-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-17-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 21:48:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] media: mali-vpu: use-after-free in mali_vpu_remove() with open
  video fds
- [Medium] media: mali-vpu: hw_ncores check overflows
  MALI_VPU_CTRL_MAXCORES
--

commit 2c72ff654c66ae13698ca8c607c757cfb984392c
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: add single session scheduler

This commit adds a single-session hardware scheduler for Mali VPU that maps=
 a
session to LSID 0 with all available cores and provides operations to switch
it in, signal firmware, flush its MMU, and terminate execution.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c b/drive=
rs/media/platform/arm/mali-vpu/mali-vpu-probe.c
> index f5766de68e2ff..c7ac84e403048 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c

[ ... ]

> @@ -257,6 +263,7 @@ static void mali_vpu_remove(struct platform_device *p=
dev)
>  	v4l2_m2m_release(vpu_dev->m2m_dev);
>  	v4l2_device_unregister(&vpu_dev->v4l2_dev);
> =20
> +	mali_vpu_sched_cleanup(&vpu_dev->sched);
>  	mali_vpu_assert_reset(vpu_dev);
>  	clk_bulk_disable_unprepare(vpu_dev->clk_count, vpu_dev->clk_list);

[Severity: High]
Can this cause a use-after-free on m2m_dev and vpu_dev if a /dev/video* file
descriptor stays open across device removal?

video_unregister_device() returns immediately without waiting for open file
handles to close, so mali_vpu_remove() frees m2m_dev, cleans up fw_cache and
sched, and allows devres to free vpu_dev while sessions are still open.

When an open file handle is later closed, mali_vpu_release() ->
mali_vpu_session_cleanup() -> v4l2_m2m_ctx_release() -> v4l2_m2m_cancel_job=
()
dereferences the freed m2m_ctx->m2m_dev and accesses torn-down vpu_dev stat=
e.

Deferring resource teardown until the last V4L2 file handle closes (for
example via v4l2_device::release) would keep these objects alive until all
sessions have closed.

[ ... ]

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.c b/d=
rivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.c
> new file mode 100644
> index 0000000000000..4f6edb9977b41
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.c

[ ... ]

> +int mali_vpu_sched_session_prepare(struct mali_vpu_sched_session *sched_=
sess,
> +				   struct mali_vpu_session *sess)
> +{
> +	u32 hw_ncores, ctrl =3D 0;
> +
> +	if (sched_sess->lsid)
> +		return -EBUSY;
> +
> +	if (!sess->mmu.root.cpu)
> +		return -EINVAL;
> +
> +	/* Simple scheduling policy - all cores for all sessions */
> +	hw_ncores =3D mali_vpu_read_reg(sess->vpu_dev, MALI_VPU_REG_NCORES);
> +	if (!hw_ncores ||
> +	    hw_ncores > BIT(MALI_VPU_JOBQUEUE_NCORES_BITS))
> +		return -EINVAL;
> +
> +	ctrl |=3D FIELD_PREP(MALI_VPU_CTRL_MAXCORES, hw_ncores);

[Severity: Medium]
Can hw_ncores overflow MALI_VPU_CTRL_MAXCORES here?

BIT(MALI_VPU_JOBQUEUE_NCORES_BITS) is 16, whereas MALI_VPU_CTRL_MAXCORES is
GENMASK(11, 8), a 4-bit field with maximum value 15.  If MALI_VPU_REG_NCORES
reports 16, FIELD_PREP(MALI_VPU_CTRL_MAXCORES, hw_ncores) silently truncates
it to 0 in sched_sess->pcb.ctrl.

In addition, mali_vpu_fw_construct() rejects ncores > MALI_VPU_FW_MAX_CORES
(8), so values in 9..16 pass this check and populate sess->sched_sess and
sess->ncores before firmware construction immediately fails with -EINVAL.

Bounding hw_ncores against MALI_VPU_FW_MAX_CORES and
FIELD_MAX(MALI_VPU_CTRL_MAXCORES) would avoid both the truncation and the
mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D16
