Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993268;
	b=DYY0ZISZj8dkF6hACvaTAzEfscChCb2mJIOMGJfmQtdOeHuU9Qi0cFS8u8m9jjzJHAVn
	 Y5ogDGP8xMsRrPeYqpy3SZMXp1ktGCSadF023uarNHnA2Jt/egNxAWXbrbPoCrmk2/e0Z
	 cQt1MPbunet5dgCrs1Dgn62YVGnIESaUgHUErUrO4ndMSPvcaEsmbsgRK6YqUOgSQBCDO
	 SF9U7nskytRh7Eqg+hks7GLj9MPMCqSTjZujs6NU48pEELzGIjjCFQnijx8G9wgXxkBIz
	 vLe/A3Ihv51koJJWtJVW50sbPTDEu/rv+1mi/LatTY0j+P+5+iNtdrr1HSwtS32RRhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993268;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YfMfosnHAalZfqbM5KuZZKD/Ni0gwUgZUqGBTRtYf6s=;
	b=A8GjgkiXEYx5XOK0otYU4a4bFR96sZ0/beFBJBqwIkCDdJyuYGzND6t//fbk3HSn6oLC
	 zPS91M8LhFBLG58l5Nj0616e0kPRcKWDxDx3BPeOg9g7NdQYQr8ZCfcpCqwW2UDRIGwQk
	 yuwbjQRN4cB/uo9YnMc2r6DZEiKKSV0+XNuJz1qBZZDLPVcErf5TF0dnp7lGiuAYEmgGj
	 xl8u1++ADxuFUz3IiCP3BT0fJOAqM+XYqQCjqihhGWIxDN0z0WTFSOA+HmmzXmhTOUona
	 0h3PG81kRdJPFXQ0N4MpV2lDkHnpX0xUhwJKBYtJQELoHaY3y5WhoYsKx0Ne29WxLmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFjkDaJY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B55606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gFjkDaJY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D7B1F0092B;
	Fri, 11 Dec 2026 12:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796993267;
	bh=YfMfosnHAalZfqbM5KuZZKD/Ni0gwUgZUqGBTRtYf6s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gFjkDaJYTBEb7zAmFvysVgC++5aXgxiF5rqZvWI0ykhw+5k/zNXGQXANa6V0TgczG
	 nPHsUhC0lXzTfafO8l/uz06NvU6hRY3tZYE9ZqQXNNZSOsFnwMPPrwBM/IWk7Y9BDT
	 ARHVPG70LW0w+HZM4llChhEezJkQFXqfl1ZbRJCqJUSnA0VBU9OJFkCoo0ZteQuCJd
	 b+HgK606oIzICUFvdIUBzgjjh/5/Ckr0JJEO1/SIfu14FS+kmQOzuaY+w4uC633Bzo
	 oT2IGJzp2pnULJ98x5sjMhsguYl+4VLdJ2cGenrzYRC5teJft4AF2Uu7C1ycCl2Qk4
	 sHqp7f878PBpQ==
Message-ID: <sashiko-outbox-263432@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] phy: qcom-mipi-csi2: Add Hawi support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261211-hawi-maili-camss-v7-3-708d817d7e59@oss.qualcomm.com>
References: <20261211-hawi-maili-camss-v7-0-708d817d7e59@oss.qualcomm.com>
 <20261211-hawi-maili-camss-v7-3-708d817d7e59@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 12:47:46 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] phy: qcom-mipi-csi2: common_status_offset unused in
  hw_version_read()
- [Low] phy: qcom-mipi-csi2: commit message contradicts diff on lane
  table
--

commit e67a1b862a269ebe1e0e9adf8ef9b5a3a1778d85
Author: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

phy: qcom-mipi-csi2: Add Hawi support

This commit adds Qualcomm Hawi 2nm MIPI CSI-2 D-PHY support with a new
lane register table, SoC configuration, and compatible string.

> Reuse the Kaanapali lane table and adjust the data-lane CTRL0 value
> from 0x8e to 0x8c for Hawi-specific tuning.

[Severity: Low]
Is this commit message accurate?

There is no Kaanapali CSI-2 lane table in the tree; the patch duplicates
lane_regs_x1e80100 into a new lane_regs_hawi_dphy table rather than
reusing an existing one.  It also adds common_status_offset to struct
mipi_csi2phy_device_regs without mentioning it.

> diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c b/drivers=
/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c
> index 966d79c98f9b2..50803abb6b354 100644
> --- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c
> +++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-3ph-dphy.c

[ ... ]

> @@ -369,6 +488,22 @@ static struct mipi_csi2_genpd x1e_genpds[] =3D {
>  	{ .name =3D "mx", .scaled =3D true },
>  };
> =20
> +const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_2nm_hawi =3D {
> +	.ops =3D &phy_qcom_mipi_csi2_ops_3ph_1_0,
> +	.reg_info =3D {
> +		.init_seq =3D lane_regs_hawi_dphy,
> +		.lane_array_size =3D ARRAY_SIZE(lane_regs_hawi_dphy),
> +		.common_regs_offset =3D 0x1000,
> +		.common_status_offset =3D 0x138,
> +	},

[Severity: Medium]
Is common_status_offset ever used?

CSIPHY_3PH_CMN_CSI_COMMON_STATUSn() still hardcodes 0xb0, and
phy_qcom_mipi_csi2_hw_version_read() never passes
regs->common_status_offset.  On Hawi, every PHY power-on reads
0x10e0..0x10ec instead of 0x1168..0x1174, logging a bogus hw_version.

Once CSIPHY_3PH_CMN_CSI_COMMON_STATUSn() takes
regs->common_status_offset, mipi_csi2_dphy_4nm_x1e will also need
.common_status_offset =3D 0xb0 so x1e80100 does not regress to offset 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-hawi-maili=
-camss-v7-0-708d817d7e59@oss.qualcomm.com?part=3D3
