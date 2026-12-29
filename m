Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536632;
	b=z0kSpe4DxQ0Iuj9snh25yUosxT88hmKwYfKaGlIr9QdhCya0Cu/PxKdM7O0PWa9KZRiq
	 pCA+KDfFORZXtOF8EKzrJMqVb4h/V6VB5M0hCobkTSrkFTsRvr2nC2XfzzUk0pEyXUXIV
	 /a2TaR1Y1LmcHX8gtoqShVl31DUkQTdL+U5fVoxlij7UnFT1TEKDjc9SC+Z4asJSnBosa
	 3vUc9KEakio096UMmcFpeu/dk3fhJ7HY5QwCTghg9gy5AwSWzhUtcdZ5XlZwdoDoiVYRn
	 K23Fuc/EMI75L/fj4t+DMUlTpOtFjq29qC4zhdJGeJoarpmyrJ6ZCdq0FMOOr3s45sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536632;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vq/XWV9TZqpeDgjXvAKH/T0oAOOpjNFmiGh29H3MNLs=;
	b=qAoPxTvp0Y9y7gIu4VC2+UpzAESJOh2boHO0t0yzDkVz7PDK7w4TNSnFDB5VKhmXSH3I
	 F47wb6hymB/jWPFVKoEOk0Taq+CepuZVY56stzX/1oBmUPLnO1qEt8VV4uzC011frAOSP
	 c76XzlnwBFGVMNedUi9JKrUMQVNHM1LHgOcb1FnUB1Ao0gaZvrKQv5IhzDbHYSFW0TIfX
	 VG5g9AXO9a88/TnHJ9wX4JBilqK8alpMMoRg8RLd3r/RRurPVJNPERqYJRGMIV5qzr2dl
	 ov8GGVXP89aRQBWjr/IP/r2+ZBFlJvB3d+K5bIWNLJmz6YZzv/ji6TarRNQb9ebiBgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlPY9aGx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E57E606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlPY9aGx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ADE71F000DA;
	Tue, 29 Dec 2026 09:30:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798536631;
	bh=vq/XWV9TZqpeDgjXvAKH/T0oAOOpjNFmiGh29H3MNLs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UlPY9aGxi2SLFMqM8DfGTT9UyL+KeB8ybYQrIxSxoLB9gQuWnTM9/4RkGaKrncZ+N
	 +hpkCsHp85utngUijNFQ6glIisaNPeo1WNHnXruEHNXvieJL+gwnrW1+csWMGqqJq2
	 44gPTdo86WiJGLuAOp5ipMf3pjdJvAkXj87wOdHPsy3Nr/uUfsnniIdDnTXDk2WVHT
	 S2jA7SWpdoMspmJkzWHRSN/XNvD6tZQNqC+qgEByhQa+jnf10y0szazjzTUAuUplyN
	 UMbavVxBVSalUj5vjIr0K0VBGoED+VAGpT+w6sUgbYZssWAK9b1ZNYgilyB2FyYtp7
	 IiPT/XP0FsoxQ==
Message-ID: <sashiko-outbox-291324@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/6] media: i2c: dw9719: Add support for DW9800W
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mathesh Velayudan" <123v.mathesh@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261229091725.345469-2-123v.mathesh@gmail.com>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229091725.345469-2-123v.mathesh@gmail.com>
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
Date: Tue, 29 Dec 2026 09:30:31 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] media: dw9719: unvalidated dongwoon,sac-mode truncates in
  dw9719_power_up()
- [Low] media: dw9719: DW9800W INFO register comment contradicts
  dw9719_power_up()
- [Low] media: dw9719: bi-directional DW9800W claim contradicts
  ramp-to-0 driver
--

commit c506ef5cd6e4f72d182ef237f5e9761f82c8573f
Author: Mathesh Velayudan <123v.mathesh@gmail.com>

media: i2c: dw9719: Add support for DW9800W

This commit adds support for the Dongwoon DW9800W VCM driver to dw9719,
reusing the DW9800K register setup with a default VCM switching frequency of
0x60.

> Add support for the Dongwoon DW9800W bi-directional VCM driver, which
> is register-compatible with DW9800K and uses a default VCM switching
> frequency of 0x60.

[Severity: Low]
Is the DW9800W actually a bi-directional VCM driver?

dw9719_init_controls() registers V4L2_CID_FOCUS_ABSOLUTE as 0..1023 with
default 0, and dw9719_suspend() ramps the DAC to 0 before shutdown.

That assumes a unidirectional current-sink DAC.  If the DW9800W is truly
bi-directional with zero current at the midpoint, ramping to 0 would drive
full reverse current and snap the lens; otherwise the commit message and DT
binding description are inaccurate.

> diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
> index 3b7ba88fd67c0..a2cb94d8d8007 100644
> --- a/drivers/media/i2c/dw9719.c
> +++ b/drivers/media/i2c/dw9719.c
> @@ -72,6 +72,13 @@
>  #define DW9800K_MODE_SAC_SHIFT		6
>  #define DW9800K_DEFAULT_VCM_FREQ		0x10
> =20
> +/*
> + * The DW9800W is register-compatible with the DW9800K (same INFO/CONTRO=
L/
> + * VCM_CURRENT/STATUS/MODE/VCM_FREQ layout and SAC handling) and differs=
 in
> + * its default VCM switching frequency.
> + */
> +#define DW9800W_DEFAULT_VCM_FREQ		0x60

[Severity: Low]
Does the DW9800W have an INFO register?

This comment claims DW9800W and DW9800K share an INFO/STATUS register layou=
t,
but dw9719_power_up() places DW9800W under the "These models do not have an
INFO register" switch and skips reading DW9719_INFO.

If the part has an INFO register, probe-time identification is being skippe=
d;
otherwise the comment should drop INFO (and STATUS, which is unused).

[ ... ]

> @@ -189,6 +201,7 @@ static int dw9719_power_up(struct dw9719_device *dw97=
19, bool detect)
> =20
>  	switch (dw9719->model) {
>  	case DW9800K:
> +	case DW9800W:
>  		cci_write(dw9719->regmap, DW9719_CONTROL, DW9719_ENABLE_RINGING, &ret);
>  		cci_write(dw9719->regmap, DW9719_MODE,
>  			  dw9719->sac_mode << DW9800K_MODE_SAC_SHIFT, &ret);

[Severity: Medium]
Can dongwoon,sac-mode silently overflow DW9719_MODE and program the wrong S=
AC
mode?

The DT binding in
Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml allows
dongwoon,sac-mode values 0 through 7 with a default of 4, and
dw9719_power_up() reads it into dw9719->sac_mode without validation.

Because DW9719_MODE is an 8-bit register and DW9800K_MODE_SAC_SHIFT is 6,
values 4 through 7 shift to 0x100..0x1c0 and cci_write() silently truncates
them to 0x00..0xc0, wrapping modulo 4.  When dongwoon,sac-mode is omitted,
DW9800W also defaults to 1 rather than the binding default of 4.

Should dw9719_power_up() validate dongwoon,sac-mode against the 2-bit range
(or should the DT binding restrict it for DW9800K and DW9800W)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229091725.3454=
69-1-123v.mathesh@gmail.com?part=3D2
