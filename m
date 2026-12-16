Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415961;
	b=0GkQkU8Lz823nsYtDDv6Mzvht4Ne3QInujddlGtReQJvsAzkhcekUjsOl+IWnDiqaKc6
	 XghVX+xZcZE4z7U+2noFESpDF5hExPcOPKcyBKu23HicBqJMUzoVfbPgkUR19J7ldiGAL
	 AzeE1wLg28z2YXnGDNtX/NL7tBI6iTM3Wa6ozTzDCp1IFZAeIrVkf1rbFzvbQfoxx1Buz
	 AkH7FdirRTP1DChFWfUckYv5QBKKIHBn067BlcJXs4mcdyTHV49Q4XcWFegoC8svsrg5i
	 4K1tPPTIs89+Woln+qfeonaXHm3E7PDbv3UilNh1q0fHJLrnBZnvpSguhrj5O0xClEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415961;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wAiuM+sOZumX7j6cWDOpEH+TQJWp3sQohqcToT5J4LA=;
	b=KaBMHWJPXOaLgRFta4u98U7+jacur+um1e/SY+g1A+HnUi/9F/TGFMYDVC6G2lz0o4Hp
	 2YTfr4WrSX60OCm/k1l/tUhxSnIMIWGehDNgmEY1JlnyoOqfWyNptbc+fd+zwWyYA7PXH
	 36n+Do/YC2DTpryl6i44BCKDaqVwas/4DcXcp/W9D25bzqLCGvOS1bDEhUAfvC2qoKsvS
	 SyE68+cOJlxKv8kZiJp62zEnju6ttU14aiuCEFTc+Pd7qJykvSKHd5tn2dBenT025I23R
	 f3sR4DoTj5hTfN4yVyHPV40m9MZ0cQyCtFEBvaWSsLBtJm5WdoIh161me3Ae3pigkuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVGKLdVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 618BD606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JVGKLdVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA7761F01567;
	Wed, 16 Dec 2026 10:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797415961;
	bh=wAiuM+sOZumX7j6cWDOpEH+TQJWp3sQohqcToT5J4LA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JVGKLdVErytx2zXYCrBDa1m9M1pZ2afJEfzF+A47mI/Vg04Xis5NhxMIKNAkASeDv
	 Gv1qG4xQ21gertxj1rADr/bx6OApDxCZUyrMEZ7qFNvl0BjIvYjis15P2/gYBc0q99
	 rpokAHQi478EPcZYmsk211YZg3p54Jxpscz3BYhfBIvujsHYBijuOceKbuOIZmGdDc
	 hMdJTVAvC2w4J7mga1KOX4Nko1I67NOuL47ca3ksNpxiIwojFhCmLy0ABEsv1caAqn
	 FjRvqKEOXmHj33iBiXrKl4QFsEYOorC+YrNTwwS4nNQdOFI3IpH3dGb+jPQSliDQS7
	 W0XztAD+9Afzg==
Message-ID: <sashiko-outbox-272716@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/13] accel: rocket: Return the error when a job of a
 submit fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Midgy BALON" <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216095343.2504526-13-midgy971@gmail.com>
References: <20261216095343.2504526-13-midgy971@gmail.com>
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
Date: Wed, 16 Dec 2026 10:12:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: -EAGAIN remap in rocket_ioctl_submit() still
  replays jobs
--

commit c9299cb06e92821e3633e0c0291f9ae173ec4c87
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Return the error when a job of a submit fails

This commit checks the return value of rocket_ioctl_submit_job() in
rocket_ioctl_submit(), stops the submission loop on the first error, and
remaps -EINTR and -ERESTARTSYS to -EAGAIN before returning.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index d37a235e6a8d2..a594d50d44886 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -725,8 +725,21 @@ int rocket_ioctl_submit(struct drm_device *dev, void=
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
> +	 * -EINTR/-ERESTARTSYS on a pending signal.  The DRM core restarts
> +	 * ioctls returning those with unchanged parameters, which would
> +	 * replay the jobs already queued in this batch; report -EAGAIN
> +	 * instead so userspace does not restart the ioctl.
> +	 */
> +	if (ret =3D=3D -EINTR || ret =3D=3D -ERESTARTSYS)
> +		ret =3D -EAGAIN;

[Severity: Medium]
Does remapping -EINTR and -ERESTARTSYS to -EAGAIN actually stop userspace
from restarting the ioctl and replaying already-queued jobs?

libdrm's drmIoctl() retries ioctls with unchanged parameters on both EINTR
and EAGAIN, which rocket_ioctl_create_bo() itself relies on.  If a signal
interrupts drm_gem_lock_reservations() mid-batch, returning -EAGAIN still
replays earlier jobs on the NPU and can corrupt in-place buffers.

This remapping also runs when i =3D=3D 0 (including single-job submissions)
before any job has been queued, altering the standard DRM UAPI EINTR
restartability contract in Documentation/gpu/drm-uapi.rst.

The new comment and commit message are also inaccurate in stating that the
DRM core restarts ioctls returning -EINTR/-ERESTARTSYS; drm_ioctl() returns
the driver's error code directly, while syscall exit restarts -ERESTARTSYS
and userspace drmIoctl() retries both EINTR and EAGAIN.

Because DRM_IOCTL_ROCKET_SUBMIT is input-only (DRM_IOW), fixing this
properly requires completing all fallible job preparation and reservation
locking for the whole batch before arming and pushing any job, as in
panthor_ioctl_group_submit().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216095343.2504=
526-1-midgy971@gmail.com?part=3D12
