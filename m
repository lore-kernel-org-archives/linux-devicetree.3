Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797469066;
	b=GNcfG4D9kIvmKyLAiUAq+vV7Xdg69c0kOZnn8rkxftF9He67yZGuJVs09HDMS/YbD/cM
	 CFNhtveiNmd2zi9jIgD4TayeCpY0ncgXmhgddk3oLQSUxKDvZkLkTXBE6bT2Ilh6NJkyQ
	 R12X4uJV4IsnRSW/seFhJ5u5NoEILKmXBcGe4R/XwfWY+CK+/CkzsA4plM79vKzBAZJ/5
	 +p08bNo8OspLhVqZFWhtNh2Xk1k5S1FukTtxLx4NLwxcQJPw2BF4yb1E+bpF5puRm4Kap
	 DfLeVkAsxjp2Emtm9UyXI7yEfpSEb06JORNL9LcEQCDwEAwDSa+ngBY7uZ8Yemd95Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797469066;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7HVKmr4Fxkw9dK9etY04Gz8Tw2dJup4Rif0AocFpBGE=;
	b=UWcJ1zjsCIarHM3p5pqU7zDtFOAZBXhb+5FfxRvR2tIstrog1ikaZONlKNDKwcqxQeVA
	 PLtphDgSWR4KCdUoQ8KaVcuiAeYeP10LRGeS35j+zYV7DbKnMhYo3RHUZ9vsn8k00V6Ul
	 91KRMPeDWIBcACrza4/T4G86yJ3PwnUuDJu3UTvl/JJ/88dgZQWiXWWwp6RcFv0B9Tku+
	 rBFMshh5cHdlgBCFvRVv+9cL7S+zrSqBw9XiKPnlmPOZtg+0eahw70TxDuflSqn4nbRxQ
	 qFKqKQaSwDtmvT9gEixvYOfS9DFe8MryKitmTUh89vkHkKRLNqdCSiDmx3sXnquSMog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxkCdvGo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B280606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:57:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WxkCdvGo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A83EA1F01566;
	Thu, 17 Dec 2026 00:57:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797469065;
	bh=7HVKmr4Fxkw9dK9etY04Gz8Tw2dJup4Rif0AocFpBGE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WxkCdvGokINbB6zOyxCRvW0ZZfZGXReMt7BNrXGhjqgdqqBRO+NI2BsTet86z0iJk
	 dyJ9kTI0ZFh6M5hxu9qOiC5eTvrFnE0ei0L7mVbQvFxbfdsFvpyLgHi8N0BMBauXtE
	 7UI1jLjZKnF7+d3Fr++X+ENW0z8Pqte9vbriQBws00ZTMI0Vs7Tpb3L42Y/w2Qx7V0
	 t0JrZQKVAhbd9dvBRX/AKdyZE1JrOk9Q0UIgOIW2mKz4ssOBIDZzAh8DQem+CNkcHA
	 Ml1LZ/W+aj/Ti29EHllgNeYEZLC+VcI2uCBEuHhhbLYazBGLEVpQgneHrNLrlFBorJ
	 C0tJC2QvtwGjQ==
Message-ID: <sashiko-outbox-274291@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 12/13] accel: rocket: Return the error when a job of
 a submit fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217001735.3242899-13-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
 <20261217001735.3242899-13-midgy971@gmail.com>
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
Date: Thu, 17 Dec 2026 00:57:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: dead -ERESTARTSYS check and replay in
  rocket_ioctl_submit()
--

commit b34e0ce0e419732023ba04991eeb9e716e09b419
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Return the error when a job of a submit fails

This commit checks the return value of rocket_ioctl_submit_job() in
rocket_ioctl_submit(), stops the submission loop on the first error, and
remaps -ERESTARTSYS to -EAGAIN before returning.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 570e536f80c99..5128efe9ab7f7 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -733,8 +733,22 @@ int rocket_ioctl_submit(struct drm_device *dev, void=
 *data, struct drm_file *fil
>  	}
> =20
> =20
> -	for (i =3D 0; i < args->job_count; i++)
> -		rocket_ioctl_submit_job(dev, file, &jobs[i]);
> +	for (i =3D 0; i < args->job_count; i++) {
> +		ret =3D rocket_ioctl_submit_job(dev, file, &jobs[i]);
> +		if (ret)
> +			break;
> +	}
> +
> +	/*
> +	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
> +	 * -ERESTARTSYS on a pending signal; the syscall layer then restarts
> +	 * the ioctl with unchanged parameters, which would replay the jobs
> +	 * already queued in this batch.  Report -EAGAIN instead so the error
> +	 * reaches userspace.  -EINTR is left as-is: it is the standard
> +	 * "retry me" contract and is not auto-restarted by the kernel.
> +	 */
> +	if (ret =3D=3D -ERESTARTSYS)
> +		ret =3D -EAGAIN;

[Severity: Medium]
Can drm_gem_lock_reservations() actually return -ERESTARTSYS here, and does
leaving -EINTR unchanged still replay already-queued jobs?

drm_gem_lock_reservations() calls dma_resv_lock_interruptible() ->
ww_mutex_lock_interruptible(), which returns -EINTR on a pending signal, not
-ERESTARTSYS.  Nothing else in rocket_ioctl_submit_job() returns -ERESTARTS=
YS
either, making the remapping dead code and the comment inaccurate.

When a signal interrupts locking for a later job in a multi-job batch,
earlier jobs are already queued, yet rocket_ioctl_submit() returns -EINTR
with no partial-progress output (DRM_IOCTL_ROCKET_SUBMIT is DRM_IOW).

Under the DRM UAPI contract (and libdrm's drmIoctl(), which retries on both
-EINTR and -EAGAIN), userspace restarts the ioctl with unchanged parameters
and replays those jobs on the NPU, which can corrupt in-place buffers.

Avoiding partial-batch replay requires preparing and locking all jobs in the
batch before pushing any of them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217001735.3242=
899-1-midgy971@gmail.com?part=3D12
