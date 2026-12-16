Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410779;
	b=r6OBWIGMd3ZXnXbEYk/V52qkU2y1YgJ87CkGk6vZioUPs/P2jtEYlVyuDpnARfLyqz+n
	 BcnWw/8rfXHus82EK1ADxbvIsBNf6C3Md2KgkCxtuTQ+223u+pZEntw75qrwh6US9g5gB
	 BtAutAY7lVC52O6LgEAat055/LjhD/llHLwFAQoznianGcCWAp79JPI/y80pQ3z1Hvtas
	 L2WJXTqCZZ9LQN1E7iX732oDKOkz9UUiW+j9lCmPmGf+gcHP3k0LswwOrRk6dDq9It+j+
	 +fqTKIq/Zm7F0xfgrn8XeyKNdZEh0HG8PF+4DTMgKS0I3g2FTtA9dNJB9OvN4B4QrLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zC6VUDsTIg1MEdVWnWoLaMCUw2ocY9cuamh+bWQNVZg=;
	b=OmSHd3idHWhXUD+WYqbkp4dxGfyNcDBHtkB5dAbkQvMIxIj7NaT5beiXinqlenktlsKq
	 uA5sJWNgYZkECwDezvxiwnucIKG1fSaOM1s0NfHglgqNp4slj9MGDT1eiOE3jlyW1u9A1
	 p3pchxGPaCu0E3GtoP89QFz7hh4ynua4VWHKid8oOGjXvqDdMFliWaaP7GNIKrN68BkJD
	 48beJ7p7S/OGzGixhAF7nFwGIn3TFYHbBhPcORzaNPKdGtOUuHNknil9iAHQOaeZXoYsd
	 T+Ihwh+d8x3kjKb90EA39j421mZCKhgGx5ll+o0PMUe6+BuBTNa17cLaToRE4Go0yow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrh9UUA4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6396E606A31F
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:46:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nrh9UUA4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C99F01F00936;
	Wed, 16 Dec 2026 08:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410779;
	bh=zC6VUDsTIg1MEdVWnWoLaMCUw2ocY9cuamh+bWQNVZg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nrh9UUA4JywShMvBHMIO+2JJhbguqdOnW7VlwW2ATeA2Se6fRxJnUchJ8JcCjBb/x
	 d9OWxsABTBNi8SZlV34CR/Sgg0XZUuxxrzPzlAiO9iolzZ01EyphjjSldC7fIjkbnJ
	 nBGKWl63CrWe6aq3kXoHo0uGmhwwY3d6cUhR79xoKc8uOVpRt5ydnzRu1FermVbMWZ
	 F+NNsq11ZvMeS/lBhOhC7LwIcfKCN58CUSMaEgpL/VMzAjrN02xQANqhMcA9teb1/G
	 Gu569wlq4o3l9zwetoe5oUMp47bjsIp9Z0+GpyDqxwNMXph3xldvomzarVySCRRVGF
	 SNvRRFS8/EVtw==
Message-ID: <sashiko-outbox-272559@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 12/13] accel: rocket: Return the error when a job of a
 submit fails
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216081143.2332759-14-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
 <20261216081143.2332759-14-midgy971@gmail.com>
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
Date: Wed, 16 Dec 2026 08:46:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] accel/rocket: returning -EINTR mid-batch replays jobs in
  rocket_ioctl_submit()
--

commit 382ffc4f752ad5b9b4de11f953c1435203e4dbe3
Author: Jiaxing Hu <gahing@gahingwoo.com>

accel: rocket: Return the error when a job of a submit fails

This commit checks the return value of rocket_ioctl_submit_job() in
rocket_ioctl_submit(), stopping the loop at the first failing job and
returning its error to userspace.

> diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/roc=
ket_job.c
> index 464c5768f935c..8e2fd94529c2a 100644
> --- a/drivers/accel/rocket/rocket_job.c
> +++ b/drivers/accel/rocket/rocket_job.c
> @@ -728,8 +728,11 @@ int rocket_ioctl_submit(struct drm_device *dev, void=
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

[Severity: Medium]
Can returning -EINTR mid-batch here cause userspace to replay already-queued
jobs?

Each successful rocket_ioctl_submit_job() pushes its job to the scheduler v=
ia
rocket_job_push() -> drm_sched_entity_push_job().  On a later job in the sa=
me
batch, rocket_job_push() -> drm_gem_lock_reservations() calls
dma_resv_lock_interruptible(), returning -EINTR on a pending signal.

Per Documentation/gpu/drm-uapi.rst, DRM userspace restarts ioctls returning
-EINTR with unchanged parameters, contradicting the commit message.  Since
DRM_IOCTL_ROCKET_SUBMIT has no output field for partial progress, restarting
replays earlier jobs on the NPU and can corrupt in-place buffers.

For other errors too, earlier jobs remain queued without reporting partial
progress.  Preparing and locking all jobs in the batch before arming and
pushing any of them would avoid partial submission.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216081143.2332=
759-1-midgy971@gmail.com?part=3D12
