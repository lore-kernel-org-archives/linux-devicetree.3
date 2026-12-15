Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332614;
	b=12LKhNJSEzTrBcKOV6us7TrOjrPtuvMzeoE5Tc4UdQMPOSlSix+82xUEtM9y9jGlSdqE
	 UqRuXKVpqU5h3W8H/1Enfn5UK8cd60iNv+Ji3WJbqkE/3nCvijYwXZB+Fjycpv5fFQkDe
	 msSs54GSrIny5cbXLL3IJnE2Y+C5zA30IOjF677RKhB/kGmUhqIWMkFxM5r1LZ2viRTRs
	 y14Mhi26zTmG7QMYoelKECfb8C1Zf4glsi/XtvWbeGb1BGVthYgqo5ePpSMUlHhuFuUm9
	 KohnvxfqHw2Kld+Si9sQN5TZjXsYFWIZea38IPSn9e7TrMAPvTNg/0Z6bLhGzhwhbMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332614;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qy9RWIEv50kFpscaSL4eDe3QylbYCC7lvObi1awJdq4=;
	b=S5biFUke/V247dGX2Jz7MKOaO1T/mVEkdflsT1c4xa6dOVxebm75y2McnYb6tx+rYthi
	 DCrip4s5epejKQIwRkogEyRQGSy65Qw5/rRIkfsAYmr7KrusJgR8/q7MDQel1n2DFvkw5
	 0Bu+exn5YwZLAo9ZSroOtEm4yww2IsGvAZFNZe+nxMMCLZtNL4Vp5otaoIv3BCNLb2TTg
	 P+MYYTBe8UchCLJOtoOoSShtUilRen00Pj+A05Y+Z/D2tLmrnikAZO9/vRdJg8zUDlZhm
	 9g351F9RgAH83aDTPc31fr/IWPdbEyxmmC0altw5kg4GRfQ+LA77CKw+Eg3ZZZ/qkKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxZ3o0nO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEFA606A322
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OxZ3o0nO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAC7C1F01564;
	Tue, 15 Dec 2026 11:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332614;
	bh=qy9RWIEv50kFpscaSL4eDe3QylbYCC7lvObi1awJdq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OxZ3o0nOc2e3Houd5V/dc9Fl80iMhsfc/eln7Nw9yL+BBH3PYIgQlPR03EVewDtNQ
	 vwaTtKuFrKhxHONm/G4Pvv/TtbgF9moNtW3bPB7FoooC6lKEtFXaQJvG+y7uOlt2lC
	 z1PUPUXbK0McZkgyIizFgQuN+WDBfdPsWC1Qopr/DkdxpvjDBx4LGEwIlY9UP/EA0U
	 t5Sz6scW9a67dJ8BQiOLZch0VywNP1PGEWDXxAiGEyckeJhs06MpGFgdn+inGCi9Oq
	 0+UN7i1kguZHuPjCRooKbqx2aDAJK2+FEh63MmSzRB7fvxvozZmNlEKgDAq6LQtbLd
	 dRdpFixACY3GA==
Message-ID: <sashiko-outbox-270449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 15/15] accel: rocket: Return the error when a job of a
 submit fails
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-16-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-16-midgy971@gmail.com>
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
Date: Tue, 15 Dec 2026 11:03:33 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/rocket: mid-batch -EINTR in rocket_ioctl_submit()
  breaks ioctl restart
- [Low] accel/rocket: missing Fixes trailer for rocket_ioctl_submit()
  bug fix
--

commit 2d53881a113b251975fef8535c501bad2d8c396b
Author: Jiaxing Hu <gahing@gahingwoo.com>

> accel: rocket: Return the error when a job of a submit fails
>
> rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
> so a job that could not be set up (a bad BO handle, a BO on both the in
> and the out list, an allocation failure) was dropped while the ioctl
> reported success, and userspace read back buffers the NPU never wrote.
> Stop at the first job that fails and return its error. Jobs before it
> have been queued already, as before.
>
> Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
> Signed-off-by: Midgy BALON <midgy971@gmail.com>

[Severity: Low]
This fixes a bug where rocket_ioctl_submit() silently dropped failed
jobs.  Should this include:

  Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 8c4d048806b01..40121f29ec60d 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -719,8 +719,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void=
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
> =20
>  exit:
>  	kvfree(jobs);

[Severity: Medium]
Can breaking out of the loop mid-batch return -EINTR after earlier jobs
have already been queued, breaking ioctl restart?

On a multi-job submit, jobs 0..i-1 are already pushed to the scheduler
when job i runs rocket_job_push() -> drm_gem_lock_reservations() ->
dma_resv_lock_interruptible().  If a signal arrives during lock
contention, -EINTR is now propagated to userspace.

Per Documentation/gpu/drm-uapi.rst, userspace restarts any DRM ioctl
returning -EINTR with unchanged arguments.  Because
DRM_IOCTL_ROCKET_SUBMIT is DRM_IOW with no output cursor, restarting it
queues jobs 0..i-1 again and can corrupt in-place output buffers.

Preparing and locking reservations for the whole batch before arming and
pushing any job would avoid partial submission on -EINTR.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D15
