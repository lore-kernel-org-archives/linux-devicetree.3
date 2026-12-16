Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424890;
	b=PhixY2I6Jj8X9xRnxXYuDInE45843yXbZ4Ildqy4Q3PPACqCI+KrJV2sebox7u/ng1PV
	 KqOgU1dHmXMM/m65cCKHSffCqESKknRNcRox8VgomU37QR+ZK+62iwaQPaJrqoW1YuPjk
	 8gMKlqPC6P5F0/5Q0cg76fWUNBCtXYbxvWr3xOkrKUySE9MYKYkxXZ3llV7+7uh6WgeGx
	 1uX8xgn0QTStFyRtdwo2BI3oKE8WSrp/PHRNZaIhwXPds83X0t/nul5ZsSb5jFSfiL40A
	 tRcdHzxjvD8ShRRO08XKupyBU+jZUdBcO4LSBVSqte4K30YWShPBc+DuPXnExij3viw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YP6dE8UCgCkBpeton9naCSHjsb8IQtfhDUTzdKrfqG4=;
	b=iVZroxtdD/OO62gzKNr+m34rw00WLv15ByedAFXou+TwSZgCi1SghzmC1FPYYSArqIST
	 3NGrcO0d+RB6rXLSz7FSX4r3kWKLfx1fpuFkNKtJ4DThYWV+bMlq9mtTIWawnAHFmUHf7
	 dggEClh01KoMhW3FU0R9CjAipFHEt+Wr2AykyPiyOvTLolvZErfjpl67dQAf13ppGI3wR
	 lS/E7rHQY0WGrq40C8Ovi7wE8j3dqJd7Q8Z/YvNJk215QqY67RQ1j+af1RBJJeRC7+KZ3
	 yV+PbhenXabFHH+R/V87FsbxAVn6xqO9OUc767OoCm2vz1jlfZLeKpMblx8OZqUxGdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9zi7bFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B5C6606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:41:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m9zi7bFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 020401F00936;
	Wed, 16 Dec 2026 12:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424890;
	bh=YP6dE8UCgCkBpeton9naCSHjsb8IQtfhDUTzdKrfqG4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m9zi7bFEguBKVM/vpkffivp5YU9JKI1dlRK5fa4pwo44UeHqAwGacWTkRWnVo9puk
	 1z2RrLNjEJFBzaA4o2b+QLJo6OtSxnmCtLyI+nn/3gUp3A6Oi0B1mfHDijFUsmD0YY
	 fHL1n3aX3QtKtbkZ8ipZ1ThEJS+/neKJOspbpcuUt6PT0PsRI2ZCSjoMek15u0gXr+
	 pzvUej4Br2tOZ2t8haU4VLUzvdR0m1gkB+QvUjEgM7PibPaMRzZRot7F9JmVYAY4Bk
	 nOqAlaScfE7AuGVmvYrHxcE2IwotLKuxu6hEvtQ3kHh5CIs0A9sSqKHtFQAi4e5flL
	 Zi0KZm6sZ4AsQ==
Message-ID: <sashiko-outbox-273027@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 2/5] drm/panthor: Support disabling system cache
 allocation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunyuan Liu" <cunyuan.liu@cixtech.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, ojeda@kernel.org, gary@garyguo.net
In-Reply-To: <20261216123226.1848422-3-cunyuan.liu@cixtech.com>
References: <20261216123226.1848422-1-cunyuan.liu@cixtech.com>
 <20261216123226.1848422-3-cunyuan.liu@cixtech.com>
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
Date: Wed, 16 Dec 2026 12:41:29 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/panthor: unreachable arch >=3D 14 guard in
  panthor_hw_sysc_alloc_disabled()
--

commit a0de7700a6058c6730cb23ecc8a751f1f3a57779
Author: Cunyuan Liu <cunyuan.liu@cixtech.com>

drm/panthor: Support disabling system cache allocation

This commit adds a sysc_alloc_disabled flag to struct panthor_soc_data
and programs all GPU_SYSC_ALLOC registers to NEVER_ALLOC before L2
power-on on GPU architectures 11.0.3 to 13.x.

> diff --git a/drivers/gpu/drm/panthor/panthor_hw.h b/drivers/gpu/drm/panth=
or/panthor_hw.h
> index 8d61a1099aa5e..ae4b3d1d53c64 100644
> --- a/drivers/gpu/drm/panthor/panthor_hw.h
> +++ b/drivers/gpu/drm/panthor/panthor_hw.h

[ ... ]

> @@ -105,6 +107,35 @@ static inline bool panthor_hw_is_devfreq_disabled(st=
ruct panthor_device *ptdev)
>  	return data->devfreq_disabled;
>  }
> =20
> +static inline bool panthor_hw_has_sysc_alloc(struct panthor_device *ptde=
v)
> +{
> +	const struct panthor_gpu_id *gpu_id =3D &ptdev->gpu_id;
> +
> +	/*
> +	 * SYSC_ALLOC is available from arch 11.0.3 onwards, and is currently
> +	 * only programmed by panthor_gpu_l2_power_on() (arch < 14).
> +	 */
> +	return (gpu_id->arch_major >=3D 12 && gpu_id->arch_major < 14) ||
> +	       (gpu_id->arch_major =3D=3D 11 &&
> +		(gpu_id->arch_minor > 0 || gpu_id->arch_rev >=3D 3));
> +}
> +
> +static inline bool panthor_hw_sysc_alloc_disabled(struct panthor_device =
*ptdev)
> +{
> +	const struct panthor_soc_data *data =3D ptdev->soc_data;
> +
> +	if (!data || !data->sysc_alloc_disabled)
> +		return false;
> +
> +	if (!panthor_hw_has_sysc_alloc(ptdev)) {
> +		drm_err_once(&ptdev->base,
> +			     "sysc_alloc_disabled is only supported on GPU architecture 11.0.=
3 to 13.x\n");
> +		return false;
> +	}
> +
> +	return true;
> +}

[Severity: Low]
Can the arch_major < 14 check in panthor_hw_has_sysc_alloc() ever fail?

panthor_hw_sysc_alloc_disabled() is only called via
panthor_gpu_l2_power_on(), which panthor_hw_match[] binds strictly to
architectures 10 through 13.  Architectures 14 and 15 use
panthor_pwr_l2_power_on() instead and never reach this check.

If sysc_alloc_disabled is set on an architecture 14+ GPU, system-level
cache allocation is silently left enabled without emitting the intended
drm_err_once() message.  Validating soc_data->sysc_alloc_disabled in
panthor_hw_init() or panthor_pwr_l2_power_on() would make it reachable.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216123226.1848=
422-1-cunyuan.liu@cixtech.com?part=3D2
