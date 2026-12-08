Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765636;
	b=LqFSBajZzRmCsTQyPfDhHTtY22cWHaaSYx6MuTvVo8+/jIV+sGwX9qndY6P+CJE3r7td
	 1hfb5UK8RR5m4fZHvj5JaTBb8bSq01l3jMDhU7AFA8JXlEzuFxF9EKU9slcl9NiYep6Vw
	 Zj9oP0QcpPQlXDybt3osYCNcN7X1HiIhHfaqgCCZmkPT8Ce0riQk7HxiY6FTWnp3uwLq5
	 rjKQOL0k9rCOBAJaLWmXO05QKdWRDGdQCylsg3WY/hIOso4wT+bYzrdpDelYcVQhgETwo
	 eKW5gOgQvsDCwr4qJMavwiI6lpf3KkAa7BCVrQtJM9Bdpk6uXdPzzceW3TmJCFUI36Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765636;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UhqJ43Fn0V9a8gmaeUoDVw71xHtudRDHJRbkwvHYPsw=;
	b=jQqTEdcToMQyaM6quGm9f/iH1yoE4cU41cgrdy7RAe14d9m2xBXkvnmRQBp6QsDzlwMH
	 IMeoDv94I2z5h/Nl5vFl2fr7wCyZ8a45aA6aRP0TU6N/H0vNTlI4rZnfQlEmRGP+J1HWC
	 1ZxsQafP7Eyac66jPWQKU9a97Qvi+IZe2zNgDWNOH8Il2PJRovsi2MDaAdnPSoHFf40sa
	 EZ0NBGa/ki6Uy8og4dThDVmqGilGe1VveiNy6OqDddz+CR2n3P2vbLeuuL68F/OluXXIj
	 uClBWkmeE6uKVVYjEsNmwe+3AVdryYEudauGlfcCbN8N7ncnSypL0Xe0MrrrlUpMCdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Llyzvddm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA151606A688
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 21:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Llyzvddm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CD7F1F00A06;
	Tue,  8 Dec 2026 21:33:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765636;
	bh=UhqJ43Fn0V9a8gmaeUoDVw71xHtudRDHJRbkwvHYPsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LlyzvddmvpZDukwUU+1nWIQKXiO9IPc9vq0Z2Y5uSe1GFA54kcsYsi/xE3rfXqaQa
	 BWOBgfzKX96IOEJCNCN05Kj8LTBaU8J/R+w/bFcAsXR1iolt0oUwKwZh4EBVjYytY0
	 vxIPcRIi+eji9qCKoozdhPAAEBYJ1xV4ZHveSq19azPh5qshrAkloQpeHM1p9SsZlG
	 /ostj+fGjT5fW4bFtdmpGfvey/1t2KlXG8qCzXGMB09AExkR4gywRzRbBnxB49Ox3y
	 OAK2/PhJVBM05N3DX2ibq3QjAoqAUh3ffFOlL1iFcUnbV7XTtI+uMY+OTg307g/F9i
	 SYvi8jfFWm6vA==
Message-ID: <sashiko-outbox-257518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 15/27] media: mali-vpu: add LSID hardware support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-16-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-16-charvi.mehta@arm.com>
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
Date: Tue, 08 Dec 2026 21:33:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] media: mali-vpu: 10 us hrtimer poll for 10 s in
  mali_vpu_lsid_terminate()
--

commit d173c04a96965fbca2d845f0a102738be7b214b0
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: add LSID hardware support

This commit adds low-level hardware support for managing Mali VPU local
session IDs (LSIDs), including per-LSID and job queue register
definitions and helpers to map, unmap, schedule, flush, and terminate
sessions.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-lsid.c b/driver=
s/media/platform/arm/mali-vpu/mali-vpu-lsid.c
> new file mode 100644
> index 0000000000000..2bf7ab2ee30a1
> --- /dev/null
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-lsid.c
> @@ -0,0 +1,275 @@

[ ... ]

> +#define MALI_VPU_TERMINATE_READ_TIMEOUT_US  10000000
> +#define MALI_VPU_TERMINATE_POLL_INTERVAL_US 10

[ ... ]

> +int mali_vpu_lsid_terminate(struct mali_vpu_lsid *lsid)
> +{
> +	struct mali_vpu_dev *vpu_dev =3D lsid->vpu_dev;
> +	u32 val;
> +
> +	mali_vpu_write_lsid(vpu_dev, lsid->id, MALI_VPU_REG_LSID_TERMINATE, 1);
> +
> +	return read_poll_timeout(mali_vpu_read_lsid, val, val =3D=3D 0,
> +				MALI_VPU_TERMINATE_POLL_INTERVAL_US,
> +				MALI_VPU_TERMINATE_READ_TIMEOUT_US, false,
> +				vpu_dev, lsid->id,
> +				MALI_VPU_REG_LSID_TERMINATE);
> +}

[Severity: Low]
Is a 10 us polling interval too aggressive for a 10 second timeout in
mali_vpu_lsid_terminate()?

read_poll_timeout() translates sleep_us =3D 10 into usleep_range(3, 10) on
each iteration, which is at the threshold where hrtimer overhead is
excessive (as noted for fsleep() in include/linux/delay.h).

When termination does not clear on the first read, such as during a slow
hardware drain or a hang timeout, this generates 100,000 to 333,333
hrtimer wakeups per second (over a million across 10 seconds), burning
CPU and timer interrupts.

Because sleep_before_read is false, a coarser interval (for example,
100 us to 1 ms) still completes without sleeping on the fast path while
avoiding the wakeup storm on slow or hung terminations.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D15
