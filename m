Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617352;
	b=2E2EdP2M2VIvUH3htytnd8rQAm6zYJrqbJziY8tTTZmrcGp7knvy7Mr+4MC2AjkwrAec
	 J2/UZnlDfNO7fRFLBGAmRfoYFGn4lczdjgdOyhjP7pXDVr9e3UhbcsObybTSyeetNFwLJ
	 kwfFma6S1NDF766boGXDArv9KKE4i3zZIFMTw8oUvXZYXbDE+wBsFlwvbLoL1qvNFbF/9
	 GyF642Tb2gUctEFkDYdiAk8SjdVZ40lGv9UfpBFqfMm/0ahSa3N19ehM4hGkyGm+nR3pM
	 oUFJhNBdfMuCxRq3QwGz7CUVloa5t9Gkhg3GWDSzi6JcBTVpBRO2PATVXxkPzQM8fsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617352;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WGGJh9OZwASt7eMU7UbXV2XfhY3ti3Fm/aDBM1qhJL8=;
	b=atUPg4bUQ7wwCerlNpFbynmNE7+kfUwy+l4dX7nm3uwcnnQarxSVxYalxC7AcXsir0To
	 Hvi450rFnt6G11Xqoc+STXOi4t2yo93l5GfkTuFYiwImxC/pvlG1yQ/nMApQMDlsVszD8
	 fs6iuEq6vFfttPPHjk4xHL6p4Uoe7mV/Jgndm/aS0zFuZmTQrevQFZ6ymLicoj4FF2HzN
	 Qd2Bl+wp75bnLQRL7wJ2wDcPVTA1mg6dcxHkOt81bMs0N1u6BPHR3JhxaFC8M8xceLTgn
	 ZVGEdJijWv7H6aso684IoOqPM9ZOLFHEiMOsn9bEwwXX9ZHWNAeu0JSDQy5gYc/P7rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzkvAWYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054A7606A31F
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 07:55:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nzkvAWYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 827B41F000D9;
	Wed, 30 Dec 2026 07:55:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617351;
	bh=WGGJh9OZwASt7eMU7UbXV2XfhY3ti3Fm/aDBM1qhJL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nzkvAWYTSpBybapJ9e6AYAen3hZAMuH3vahFzc0rUurM+bhUZt2aqz+kXbq27HiXU
	 bD4a9hR+Z0PldG6sjzjy6ISFpk5nMyESUoRdgljamlD5aaFAXCarzTKP/JpwAYhtED
	 ChGBN0wSJ7DNrQvKIeLWwe5dID8HAfgVWzD6BPEwqqq87vObC3vwZlsPHpKgDLbkuk
	 wmMjt2ey3ZQUg+krxLjLA8l6kiX4Bxu1QhOJensqBVE2cPBKG4Um69NKWCCB+qBkLf
	 yordj4C0SjS3dA0/q31OI0RGYpoagF4AoYMO5XkhQZFYrSmm+JJgEvRWO9aSoCDSXB
	 mvrn/vObWZK8Q==
Message-ID: <sashiko-outbox-292446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] EDAC/riscv-reri: Add RISC-V RERI error bank
 driver
Reply-To: sashiko-reviews@lists.linux.dev
To: lianfeng.ouyang <lianfeng.ouyang@starfivetech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230073909.3459-3-lianfeng.ouyang@starfivetech.com>
References: <20261230073909.3459-1-lianfeng.ouyang@starfivetech.com>
 <20261230073909.3459-3-lianfeng.ouyang@starfivetech.com>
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
Date: Wed, 30 Dec 2026 07:55:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] edac/riscv-reri: riscv_reri_probe() ignores DT clocks and
  resets
--

commit 133f715fabaa7543948855b44d43658049b9898a
Author: Lianfeng Ouyang <lianfeng.ouyang@starfivetech.com>

EDAC/riscv-reri: Add RISC-V RERI error bank driver

This commit adds an EDAC device driver for error banks implementing the
RISC-V RAS Error-record Register Interface (RERI), binding to the
"riscv,reri" compatible with optional interrupts and debugfs error
injection.

> diff --git a/drivers/edac/riscv_reri_edac.c b/drivers/edac/riscv_reri_eda=
c.c
> new file mode 100644
> index 0000000000000..30be686a190c9
> --- /dev/null
> +++ b/drivers/edac/riscv_reri_edac.c

[ ... ]

> +static int riscv_reri_probe(struct platform_device *pdev)
> +{
> +	struct device *dev =3D &pdev->dev;
> +	struct edac_device_ctl_info *edac_dev;
> +	char edac_name[EDAC_DEVICE_NAME_LEN];
> +	struct riscv_reri_device *reri;
> +	struct edac_device_block *block;
> +	const char *hi_name, *lo_name, *bank_name;
> +	int high_irq, low_irq, count, ret;
> +	void __iomem *base;
> +	unsigned int i;
> +
> +	base =3D devm_platform_ioremap_resource(pdev, 0);
> +	if (IS_ERR(base))
> +		return PTR_ERR(base);
> +
> +	ret =3D of_property_read_string(dev->of_node, "label", &bank_name);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to read label\n");
> +
> +	count =3D riscv_reri_count_records(dev, base);
> +	if (count < 0)
> +		return count;

[Severity: Medium]
Should riscv_reri_probe() enable optional DT clocks and deassert optional
resets before riscv_reri_count_records() reads RERI_BANK_INFO?

The driver binds to the generic "riscv,reri" compatible, whose binding
declares optional clocks and resets without requiring always-on clocks or
pre-deasserted resets.  If firmware leaves either inactive, reading
RERI_BANK_INFO during probe can bus-fault or hang.

Even if the clock is enabled at boot, clk_disable_unused() will gate it
whenever the provider does not set CLK_IS_CRITICAL or CLK_IGNORE_UNUSED,
leaving riscv_reri_check() polling an unclocked bank.

Using devm_clk_get_optional_enabled() and deasserting an optional reset
without re-asserting it on unbind preserves error recording across unbind:
on a CLK_IS_CRITICAL clock enable_count drops from 2 to 1 without gating
hardware, and an already-deasserted reset is left untouched.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230073909.3459=
-1-lianfeng.ouyang@starfivetech.com?part=3D2
