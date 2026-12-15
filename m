Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332186;
	b=1bLeyOUAiOCqE3w6RyRvIsR8XEkcQhYXsUcLZvqXY2gD096Q9PKcYNGhWaDxxvS4YbNP
	 uomvj3nwXzmNwrPbEbeRGh4i9c9FBK+BlpE5/dqcLEK3/mX2NKUgVftPWxWIUBf9DL6iD
	 yM+PI1AKKQ2u/Zc6FPthLEQiCWFdueE0eINieKLDCjosKCRi01yk+DRWUvrbs3X7JChaF
	 zk4+YQKkCN7ekIMB3gzRBE5VqYv+QGhjsAgSHAve1tIXv7MNnqICEewCSzasw77uFnCqf
	 2MefZ0Fbg/l7emnPhAkkNUMvPDxWQ/LqS3ZgW716LZRXKWapJfHw90uvUn5a0o//CQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332186;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lGheshr9wbd5InDxYiI4xR9L2/e48DMdpTi6tZrmcTU=;
	b=4fspOYwPwjVWfdnfy7Ri26bMu91tq3F/c0KNMk48o9VvW2q2RIa+6jVtaANJaAZ5h4B3
	 Gxv4OQ3A/1sZCI2OAB3nJrPlaRLpZq0sF3BYL2Whv3BBeYvvKbGzjxJ5Sjp4Y3PVri4/U
	 aRLlK563qmoOY2sBbtT0oT6P4rgogvF1F2JRj4o7CrDW7DBfdjvQyHEqM6+IS86iw6ZDL
	 g5/6Crj9JV2xvKGgT84HslI8LIy4y5lqunk5CRI9j7K1ApuNsEdOCTSUsOuwUf985JiEv
	 u6JP/WQcaXp5o8cQQcBNvr0q5pDvCOtXDBcxv+5dffhRIgE82+gyGx8IdFMA6Xen43A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzqcpVwn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D12C606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzqcpVwn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71CD11F01564;
	Tue, 15 Dec 2026 10:56:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797332185;
	bh=lGheshr9wbd5InDxYiI4xR9L2/e48DMdpTi6tZrmcTU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TzqcpVwnVSTouCsgT8kRipei/qkr11sXXqMpQrNoA4XkcPtnyw3b1Y3hNexMNhsk7
	 QgJVwEwrmLe0R9fKKG114SMm8rvL9li+IZn/5XTFqNJWtpZkvGeR6CiNjcFB+46Gb/
	 /sfxpyFlCidbpBVTqEskM3PbjAxiClh9D0le1s7BxZA/NTLxQlfAXvie6KDPLmHR51
	 mqJTEtzA79suyz7G+hXAz8xCkKP5JTUpN2qP9k0BotaMKd3MSI74w4ERrCAEqSNdZN
	 HFY/KuOMhKQdPh2prTNRZQXWnowXKvdv917TVJlSlraktxtQO/S2cQBf52VqI1wyEF
	 YRSCi36c4nTBw==
Message-ID: <sashiko-outbox-270436@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 03/15] accel: rocket: Add RK3568 SoC support
Reply-To: sashiko-reviews@lists.linux.dev
To: MidG971 <midgy971@gmail.com>, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215104332.1959585-4-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
 <20261215104332.1959585-4-midgy971@gmail.com>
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
Date: Tue, 15 Dec 2026 10:56:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] accel/rocket: OOB write to rdev->cores[] in rocket_probe()
- [Low] accel/rocket: unused linux/of_clk.h include added in
  rocket_drv.c
--

commit de648d2d279538856e18ad36e643de217c337e94
Author: Midgy BALON <midgy971@gmail.com>

accel: rocket: Add RK3568 SoC support

This commit adds RK3568 support to the rocket driver by introducing
rk3568_soc_data, its device tree compatible entry, and an optional
noc_init callback to start the RK3568 NPU clock via SCMI.

> diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/roc=
ket_drv.c
> index 62ca2b2092193..cb1e16bc99edb 100644
> --- a/drivers/accel/rocket/rocket_drv.c
> +++ b/drivers/accel/rocket/rocket_drv.c
> @@ -10,6 +10,7 @@
>  #include <linux/err.h>
>  #include <linux/iommu.h>
>  #include <linux/of.h>
> +#include <linux/of_clk.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>

[Severity: Low]
Is linux/of_clk.h needed here?  of_clk_get_by_name() is declared in
linux/clk.h, which rocket_drv.c already includes, and nothing in this
file uses any declaration from linux/of_clk.h.

[ ... ]

> +static const struct rocket_soc_data rk3568_soc_data =3D {
> +	.num_cores =3D 1,
> +	.dma_bits =3D 32,
> +	.noc_init =3D rk3568_noc_init,
> +};
> +
>  static const struct rocket_soc_data rk3588_soc_data =3D {
>  	.num_cores =3D 3,
>  	.dma_bits =3D 40,
>  };
> =20
>  static const struct of_device_id dt_match[] =3D {
> +	{ .compatible =3D "rockchip,rk3568-rknn-core", .data =3D &rk3568_soc_da=
ta },
>  	{ .compatible =3D "rockchip,rk3588-rknn-core", .data =3D &rk3588_soc_da=
ta },
>  	{}
>  };

[Severity: Medium]
Can adding a second compatible with a different num_cores cause an
out-of-bounds write to rdev->cores[] in rocket_probe()?

rocket_device_init() sizes rdev->cores[] from the first probing node's
soc_data->num_cores and saves that capacity in rdev->max_cores, while
rocket_probe() bounds-checks against the current node's soc_data:

drivers/accel/rocket/rocket_drv.c:rocket_probe() {
	...
	if (core >=3D soc_data->num_cores) {
		dev_err(&pdev->dev, "too many NPU core nodes (max %u)\n",
			soc_data->num_cores);
		return -EINVAL;
	}
	...
	rdev->cores[core].rdev =3D rdev;
}

If a malformed device tree probes an rk3568 node (num_cores =3D 1) before
an rk3588 node (num_cores =3D 3), the second probe passes the check and
writes past the 1-element rdev->cores[] allocation.  Checking against
rdev->max_cores instead of soc_data->num_cores would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215104332.1959=
585-1-midgy971@gmail.com?part=3D3
