Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568942;
	b=e78yveCzGTwAnA+7EXMCInyLTPmw8FHRSUgtd1yldE5EWLjMzDgnEocKEWQOJWpP33ON
	 qbzKV6QfH8CMBqc1HFpllTZhPKkaMkN2HlLk9pyo2LN9AePcf7atmfvssnGm79IGQDOIR
	 5VJvzDyJCAtXr9ejCTcVw2iCIQar8gHcEQS8/zU4noL/X2ijTA30ayBZS2pw5JAsbYcun
	 /eqEiZxDHMW83JkAahh795xY7CoI7vRGTQC8Xiz/BXQpee5Vw4PZyQ0pehdGAoe4zzajU
	 40xKBkJnIAJ1NWLGHXP5TUCRkUXwg7keqFUYyVwNYUPJ1mtUBFmwVXo3/p5TV1dN/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=26Wr0J/gtBi1I1rtcWtjA4AZ2yV5rYc9PrBtmoQRTYI=;
	b=aXMHEeMtipItYNcP8vlCFHfqtzImmvlfPiVsw3v98POuiJ0knhEy7OIk7XGHm1uKyGSu
	 I9ZinXMQcg2q2CelVI1P16qTSaXrBmU0TfGh3of4vO7sRRWKZTPcF2oekN1picoVjNPEY
	 AL+i/XDbIL9VhDI25Xm9FApzmiBDZYr25LbNcuKXMkgY/1f6nH1aSmiVAEGyBld9f7IZZ
	 g3DP0AQG7dFRwShTSku+nvA2o0I++st3OvuhTSjQiuC5+8AkwO8nanoweHYo/EYK9hibG
	 CuN4Cx2z2SGnOPtnd1X9MGKWRgZbT6UXhOrj5SzBI9PlGG3j+9lL3HX/C4kLaaAnypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfPMdBU+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96528606A31D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfPMdBU+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32CAC1F000D9;
	Fri, 18 Dec 2026 04:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797568942;
	bh=26Wr0J/gtBi1I1rtcWtjA4AZ2yV5rYc9PrBtmoQRTYI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CfPMdBU+KWH4FKFv4nMSy9YzcXIEg2g3VQ41rngp2FLqBH8ScstGuVLFI8C7H7JL8
	 UsauFTFmaieh3mqC4RF9mkKdPRVkwBKzxMTo2xb7dC1gdYy77pbdsHULnYtPsGPJFG
	 TBmfyuEBHguTk2LZXotsIa43zb2A1Dlu0jk4o4IRDmY6FEnpaLRyZ3d1OXKZYeosVY
	 nyU/T0Bjl8nY7uP04redhfNahj0CQwILDhcKYNbzkz/+eQso0Wqtjmch7iOfI6/+7P
	 2wB2+5M/q/eIW2QMe784M3Fdoknkx/7pHHWD6GHZ/5lYzpxri6zCsaa3Z1pHx0dUob
	 Fm9OQk3Lo+BTw==
Message-ID: <sashiko-outbox-276707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/3] drm/msm/mdss: reset all block resets described
 in DT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>, dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218043240.1908744-3-xiaqinghuan@mail.ustc.edu.cn>
References: <20261218043240.1908744-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261218043240.1908744-3-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Fri, 18 Dec 2026 04:42:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/mdss: devm_reset_control_array_get() pins one-shot
  resets until unbind
--

commit 97d5613861f16980844b01f186c82c19826a36bc
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

drm/msm/mdss: reset all block resets described in DT

This commit switches msm_mdss_reset() from acquiring a single reset
control to devm_reset_control_array_get() so that all MDSS block resets
described in DT are asserted and deasserted together.

> diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mds=
s.c
> index 8097e8f9144e4..99a0e5d17f41a 100644
> --- a/drivers/gpu/drm/msm/msm_mdss.c
> +++ b/drivers/gpu/drm/msm/msm_mdss.c
> @@ -325,7 +325,7 @@ static int msm_mdss_reset(struct device *dev)
>  {
>  	struct reset_control *reset;
> =20
> -	reset =3D reset_control_get_optional_exclusive(dev, NULL);
> +	reset =3D devm_reset_control_array_get(dev, RESET_CONTROL_OPTIONAL_EXCL=
USIVE);
>  	if (!reset) {
>  		/* Optional reset not specified */
>  		return 0;
> @@ -342,8 +342,6 @@ static int msm_mdss_reset(struct device *dev)
>  	msleep(20);
>  	reset_control_deassert(reset);
> =20
> -	reset_control_put(reset);
> -
>  	return 0;
>  }

[Severity: Low]
Does switching to devm_reset_control_array_get() pin the one-shot reset
controls until device unbind?

msm_mdss_reset() only runs once during probe and never stores the reset
handle, so keeping it on devres retains the reset_control_array, per-reset
struct reset_control (including per-CPU SRCU state), controller references,
and exclusive reset ownership for the lifetime of the MDSS device.

Since reset_control_put() handles arrays directly, using
fwnode_reset_control_array_get(dev_fwnode(dev),
RESET_CONTROL_OPTIONAL_EXCLUSIVE) paired with reset_control_put(reset)
would keep the immediate-release behavior.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218043240.1908=
744-1-xiaqinghuan@mail.ustc.edu.cn?part=3D2
