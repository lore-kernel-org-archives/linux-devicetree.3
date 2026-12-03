Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796295267;
	b=JBKyS/Ai8tXvS245vFixq5sa140jui1NZVoe4TRsj7eN9yexiQyA68LDVqi2Iq32ai1N
	 AFn+pQyay0wwnGDRRb1K7ROiX2qW8+Bs5pJATgN7mzdJfH9nTHqnPY5DmnblIjTrsQq+s
	 djWBxU8vp9mXxNawOGBMJ/zQMonOVR2uFemtS91ctL5+8qGWyosUqIDqkH6dHoSREsHVf
	 Pp/hpsm6szWuTsHM7it1H1RTVmMALyKYVJqJF88pFF+yGDdgSmcuGiWN4ZAIoakniyiu7
	 IkMMp4vrkLk42GEOSjpPy/f9Ee5v0rl1hxdIVYZZzEXzKmF+Fh9zj0FWGy03exadqVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796295267;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=oHPJenRtBptQB49ZQ9KvPGyVsvZwt6BQjSXnJchkCUQ=;
	b=OvQI9yYeOvGeugjxaSSgoQeMevjVq52qIhUHP05M3nqOLDhIpFek4ZgEZpQJ8s+fztaJ
	 cgnobbcu1DYUzUXi4WypdMkQRtZEGyMaQckyWCdxvFQ34FRE/4k6PmtOIrqZFhjOKybJI
	 eB3uvU53Lh0YRgCjy3gKLjLz3PSw6O0fIdmQUXGr2C9rXOMH0aAYzf9H9GmVpqHH9MCjX
	 zf2IsHbDXYsi2+RaTnTN6KA73cb6b/3mhp9FOncdstorVeo8zAisJIS8hjt6YLgAn0tsv
	 IJHfOtWkvDzR/lUtPhkWGUh4l91XrT9XsxXoQPw8NkMXaSv3evB7YTlj1v/9HeU0TkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAKe1MN8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA37606A322
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 10:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CAKe1MN8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4664D1F000C1;
	Thu,  3 Dec 2026 10:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796295267;
	bh=oHPJenRtBptQB49ZQ9KvPGyVsvZwt6BQjSXnJchkCUQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CAKe1MN8si8/V/b2dXRko2LqVAIgxReBDsMDc/G1GQASkF4ASzkD8aluNweg8w4ii
	 qpDauqoYGlE3IVRqzDoX6R7eralW0T0lvu2TtGkKUTazvA2/VtKimLgs0E1FIN0+gj
	 d/K4w/tHyGLq9xS4amto00rfOtHdM+VbPsFTzflvUbF/ihHmkgLJ2XK6Evgop3uFLJ
	 KL5pVTFGYUV9mDp2u9fo6jHZZ2AkNHwdMoEyd+9+bl0EQaI00TK1Sr/+MyTqxh6XuE
	 zX2I/4yoia+V0fPiLJwnvGa8iul17B2swZluDGv1lGmUDdIYGjA0KwPTSdEuDrR5z/
	 XDcSzJhJ3vs3A==
Message-ID: <sashiko-outbox-247622@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-8-a899d23af07a@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 10:54:26 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] drm/msm/dp: Nord MDSS1 DP addresses conflated into
  msm_dp_desc_sa8775p
--

commit 6b66b87c7c0f8126edbb2e4884fc52558e35dbef
Author: Mahadevan P <mahadevan.p@oss.qualcomm.com>

drm/msm/dp: Add support for DP controllers on Nord

This commit appends the two Nord MDSS1 DisplayPort controller IO start
addresses (0x08d54000 and 0x08d5c000) to the existing msm_dp_desc_sa8775p
descriptor table.

> diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp=
/dp_display.c
> index c0c150e2c5758..eda3175b0406d 100644
> --- a/drivers/gpu/drm/msm/dp/dp_display.c
> +++ b/drivers/gpu/drm/msm/dp/dp_display.c
> @@ -115,6 +115,8 @@ static const struct msm_dp_desc msm_dp_desc_sa8775p[]=
 =3D {
>  	{ .io_start =3D 0x0af5c000, .id =3D MSM_DP_CONTROLLER_1, .wide_bus_supp=
orted =3D true },
>  	{ .io_start =3D 0x22154000, .id =3D MSM_DP_CONTROLLER_0, .wide_bus_supp=
orted =3D true },
>  	{ .io_start =3D 0x2215c000, .id =3D MSM_DP_CONTROLLER_1, .wide_bus_supp=
orted =3D true },
> +	{ .io_start =3D 0x08d54000, .id =3D MSM_DP_CONTROLLER_0, .wide_bus_supp=
orted =3D true },
> +	{ .io_start =3D 0x08d5c000, .id =3D MSM_DP_CONTROLLER_1, .wide_bus_supp=
orted =3D true },
>  	{}
>  };

[Severity: Low]
Should Nord have its own msm_dp_desc_nord table and qcom,nord-dp entry in
msm_dp_dt_match instead of appending its MDSS1 addresses to
msm_dp_desc_sa8775p?

Every other table in dp_display.c covers a single SoC memory map, even when
SoCs share base addresses.  Since msm_dp_display_get_desc() matches strictly
on absolute res->start, an unmodified qcom,sa8775p-dp driver cannot probe
Nord MDSS1 anyway, so there is no compatibility gain from sharing the table.

Conflating the two SoCs leaves msm_dp_desc_sa8775p with non-SA8775P address=
es
and risks regressions if per-SoC capabilities or address maps diverge later.
The DT binding already defines qcom,nord-dp ahead of qcom,sa8775p-dp.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203-nord-drv-d=
t-v4-0-a899d23af07a@oss.qualcomm.com?part=3D8
