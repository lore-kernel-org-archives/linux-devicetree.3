Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355294;
	b=SMGsyxfOroUb4KWEBI54t0+VEsfqhj/XOMx5kKm4nSwuu0tIWw9rRSTJzn1BY/0ocfBY
	 pR1oZdLSt7TZzhw1NnB8WZQYlEZkCnlXQ7uTb/rhE/9mJIws4M+NsaehZJ756eSmWgi4q
	 4bWbhrGxYdIYb4RupqwyfTu1/fGdaCKDSlVjM94wFyF5TZDEvhfCsHJCIyt2vgu4NbyOh
	 iX+yRHsXveXHYssCI2E2dCBp5jXzxOwUf36yaAy2+i/SpxPZ6HY7R0LNrVW4MRRidkJM4
	 Svi563hNWhSNuKPYh+5Hgc898Qkwlt4yB0V08StNuFrPTtphd8D1OEDLI0qmHf9e/Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZABxwvk76BoGciU8ILVF4kYVH2QVCECuKq6qXsbNVnA=;
	b=EWZDuEoLhj2BI2s94aDMTbBD/AP7lcnbekmhEkY42mgYtSjDHNj/YWM5LnXTbgrdwrVd
	 ON1sWbcuktnPk+Xk6Z/5e2v2xF8jhxPyor0zi8HkiqteDeIU/vARaoxms4EMH3xxpz8U9
	 xRvHNwZ5jTwdB+gEfeH/B/91lxXFT/cZ5yoGhinc/GRjfj65/6m4+o2fji8i5jJt3GaOK
	 Sd99tUxdhhJvjwBLEPe4LGKzRFC59DSFBHDEOBKRQS+MAPqkfhHZ14FK0eLCuK561gh/9
	 ecgJspJyHz4TltjYV6NR2M05HIF5hc6LH4T1SGr3xkDD5c97EFAcPNJNOmB+6xFKRUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SoPJy0gI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72C5A606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SoPJy0gI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7A591F00936;
	Tue, 15 Dec 2026 17:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355294;
	bh=ZABxwvk76BoGciU8ILVF4kYVH2QVCECuKq6qXsbNVnA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SoPJy0gIpWfWlDq+2cy449Fm3AfG/9mhSMT9uBGParua0AcqTqSD3vjFjjiDvsv9Y
	 k/rinkCGf/DNGrfQj7rW0t4YBFFkS4+kCNCZIkqNMhUQ8sNeAZxE5B8AafjcNM3F9s
	 SJ8RlSy9IURU19388FuC3thkkwkQQquzKEqPkEP/aXbtGxb7H6xkleBT3Ills0PiK+
	 KAFOESSxZl9gzv1l9VfRZ+kH0wfKljUS3ecx+oKWxoQtgVtB0NSwAbTyYTzS4tyiod
	 evxvNfFDCW1ONcTZxljPmLsyWUd2tRpb8qjeAp0QkDWaHqd6RQUH2nf6eLGJzfgL5u
	 0tKj7kMZ7sO+g==
Message-ID: <sashiko-outbox-271149@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/14] phy: qcom-ipq806x-usb: disable the clocks if
 SS PHY init fails
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 17:21:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: qcom-ipq806x-usb: err_phy_trans gates clocks without PHY
  power-down
--

commit 37998ef313821f391bfd56cce9b366cdb48d4159
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

phy: qcom-ipq806x-usb: disable the clocks if SS PHY init fails

This commit disables ref_clk and xo_clk on the err_phy_trans error path in
qcom_ipq806x_usb_ss_phy_init() when SS PHY control register access fails.

> diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qu=
alcomm/phy-qcom-ipq806x-usb.c
> index ede53e1de00b2..e90a1383d435c 100644
> --- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
> +++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
> @@ -422,7 +422,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *=
phy)
>  	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
>  			       PHY_PARAM_CTRL1_MASK, data);
> =20
> +	return 0;
> +
>  err_phy_trans:
> +	clk_disable_unprepare(phy_dwc3->ref_clk);
> +	clk_disable_unprepare(phy_dwc3->xo_clk);
> +
>  	return ret;
>  }

[Severity: Medium]
Should err_phy_trans put the SS PHY back into low-power retention before
disabling ref_clk and xo_clk?

Before any CR register access can jump to err_phy_trans,
qcom_ipq806x_usb_ss_phy_init() clears SSUSB_CTRL_TEST_POWERDOWN, sets
SSUSB_CTRL_REF_USE_PAD when xo_clk is present, and sets
SSUSB_CTRL_SS_PHY_EN in SSUSB_PHY_CTRL_REG.

Because phy_init() does not call phy->ops->exit() on error, gating both
clocks directly leaves the SS PHY enabled and out of retention, and any
later phy_init() retry will run the reset pulse and stabilization wait
with SSUSB_CTRL_SS_PHY_EN still asserted.

Calling qcom_ipq806x_usb_ss_phy_exit() on err_phy_trans would clear
SSUSB_CTRL_SS_PHY_EN and SSUSB_CTRL_REF_USE_PAD and set
SSUSB_CTRL_TEST_POWERDOWN before disabling the clocks.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-msm8974-us=
b3-v2-0-355309fd8af2@oss.qualcomm.com?part=3D7
