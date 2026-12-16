Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416211;
	b=u9wR83eeTRrMAWjlT2KS+/nqAH813ho/3ZFc5fBzWHBqtH1OprFnG4B68ocX2s2c4RQO
	 oUd72cT3N9uJcu9vcxNyb9q/GHAa3lOYrglCKa8upfxv3+jp6aKF9G0GcVGT00yDPaKwd
	 TnlGcBCwZZuBfMAj7S6J3JJK475Fx8RUwY7CzRqSoqPl37H/ohCsnj+y4seZ1UIrAwV/d
	 MlujJPRYU9FBvnGkgUgpWAw5zftyvnGe+ttg/L6Kr23ehE5lQxzkZOH0DO7NzXtrVMnu8
	 cqNnIH+67UXUUmtDfe9EF6mAFe99kqEsSzrrQMmmuLmnvY0vu0oP67DkOmFg012qChw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w55rU/xsUZfOtEBDfyLJRXRx5beEAQa4XkU6btAleSM=;
	b=1uQZGanZwaPuYzkOjw7ScFa+rrGoRuHg3tIKxBn85/cGN9XMTvMFOIJpB2K/cv8NbQNa
	 eHF0gHTVcjevPcc7VAxdeBDIt4zsj0hGAETlJhAujmE8TU6qyKO/npm7GMqANR28PQ05w
	 2t2IiGTqDQg7P5/G6fp4DjA+5S3p0/gr7rpfY8iXg/rCQjD8Z8WE3BfigC+jNaXr1jKxI
	 BlzO8a7NSd/FuQldA8DRXKjejN+GqYc2gKidOG2+lAUz9oZWfWHgnxX+urXHAaJzMn95o
	 WJN3YYDWRjbI20yT/laiTMPzlEeXRbWHwXMEC14yznJESLHF/RAgCr4YEMNcuwTXlvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghswkXdb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46778606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 10:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ghswkXdb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B913D1F01562;
	Wed, 16 Dec 2026 10:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416210;
	bh=w55rU/xsUZfOtEBDfyLJRXRx5beEAQa4XkU6btAleSM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ghswkXdbUd9gbQEq10Mx8LWx06toYW1Rer+nWcBXehOmEMylUZ9KsMYQvbLHlgf3u
	 uZSV2Nuo459LwKIflcrZBZK9eFZZbnbSi4li8QsPbi9wW2BXmTeKqgx8InubG+JgnN
	 NOtjw8Id0WzM+Wbk+jsXnDp0RqFL2nQuDYYN5v6dZWhJmPNCxZj//GmmzihDkEnPD+
	 /rQNmiUU5/PY+cL7K1qKWWyFsQcVVCTIabHWyqCgj0E4w7DW72wcmc9Ni1TnUkFuZe
	 UVz1sisEx+Mse+LCGm8RVhuLXBUIclwlOwPmIvgw5e/gRbz6jbpvFX0pq+39IJ2jS3
	 15/rmLL+2MNMQ==
Message-ID: <sashiko-outbox-272725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2 2/2] net: mdio: Add AHB MDIO driver for
 IPQ5210 SoC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Luo Jie" <jie.luo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-qcom_ipq5210_ahb_mdio-v2-2-3f94c718e1d1@oss.qualcomm.com>
References: <20261215-qcom_ipq5210_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com>
 <20261215-qcom_ipq5210_ahb_mdio-v2-2-3f94c718e1d1@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 10:16:50 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] net: mdio: ipq5210-ahb enables CBCR clocks before deasserting
  ARES resets
--

commit c4712b730102e2473c5753ab9dea0d4061d5a086
Author: Luo Jie <jie.luo@oss.qualcomm.com>

net: mdio: Add AHB MDIO driver for IPQ5210 SoC

This commit adds a Clause 45 MDIO bus driver for the integrated Ethernet PHY
on the Qualcomm IPQ5210 SoC, translating accesses into offsets within an AHB
register window.

> diff --git a/drivers/net/mdio/mdio-ipq5210-ahb.c b/drivers/net/mdio/mdio-=
ipq5210-ahb.c
> new file mode 100644
> index 0000000000000..340c0081e35b9
> --- /dev/null
> +++ b/drivers/net/mdio/mdio-ipq5210-ahb.c

[ ... ]

> +	clk =3D devm_clk_get_enabled(dev, "ahb");
> +	if (IS_ERR(clk))
> +		return dev_err_probe(dev, PTR_ERR(clk),
> +				     "failed to get AHB clock\n");
> +
> +	rst =3D devm_reset_control_get_exclusive_deasserted(dev, "ahb");
> +	if (IS_ERR(rst))
> +		return dev_err_probe(dev, PTR_ERR(rst),
> +				     "failed to get AHB reset\n");
> +
> +	/* The register window is not accessible until the sys clock is
> +	 * enabled and the sys reset is deasserted, so bring them up before
> +	 * the bus is registered.
> +	 */
> +	clk =3D devm_clk_get_enabled(dev, "sys");
> +	if (IS_ERR(clk))
> +		return dev_err_probe(dev, PTR_ERR(clk),
> +				     "failed to get sys clock\n");
> +
> +	rst =3D devm_reset_control_get_exclusive(dev, "sys");
> +	if (IS_ERR(rst))
> +		return dev_err_probe(dev, PTR_ERR(rst),
> +				     "failed to get sys reset\n");
> +
> +	ret =3D reset_control_reset(rst);
> +	if (ret)
> +		return dev_err_probe(dev, ret, "failed to reset sys\n");
> +
> +	ret =3D devm_add_action_or_reset(dev, ipq5210_ahb_mdio_assert_reset, rs=
t);
> +	if (ret)
> +		return ret;

[Severity: Medium]
Should the ahb and sys resets be deasserted before enabling the ahb and sys
clocks?

In drivers/clk/qcom/gcc-ipq5210.c, gcc_mdio_gephy_ahb_clk and
gcc_gephy_sys_clk are BRANCH_HALT clocks sharing their CBCR registers
(0x17098 and 0x2a004) with bit 2 of GCC_MDIO_GEPHY_AHB_ARES and
GCC_GEPHY_SYS_ARES.

Because devm unwinds in LIFO order, a deferred probe or driver unbind leaves
both resets asserted.  On the next probe, enabling either clock while its
ARES bit is set can cause clk_branch_wait() to time out with a WARN and fail
probe with -EBUSY, leaving the PHY inaccessible.

Acquiring and deasserting or pulsing the resets before calling
devm_clk_get_enabled() would fix both the bring-up order and the devm
teardown order.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-qcom_ipq52=
10_ahb_mdio-v2-0-3f94c718e1d1@oss.qualcomm.com?part=3D2
