Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814009;
	b=d8ewYb9MItXIOqqNieRM0cKaJAbYrNAw2b7yNTubnbQszu9RSBlH26S/+rng2lPB/4DM
	 nbw56ZQ08rfEtvybYRazNd8tVL/ZnO1vk/z/O8qtQNs2CHQ9PRwf6Qkh8ez3lh/L2ZD+d
	 N5Ptg+X7iszDVlfSbKky2nB4Ru7I8UK5rj8uANs3cs8hMUNDhMA3MDBcDJWgQW94YvFQN
	 ks+kwWqNjusTjInvL/0lEXkKZUJ46kIwzdRJpPZN3lI92HFg6nvA6LzAiaS9t2vRYL/Op
	 +AP4HlUQWkZ9FbMJSCsObq7XOJyZZzmPEwF2kKbKXB7g5QAgsdTjuGccaw5IUD9m2jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814009;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BG6BKElwJpje7JBWhLONDBBhKr1SEl1YuGlOg2KlAzg=;
	b=HZqoirYi8+C45MqzNj9mAPS+wPshn2DeaS79StRcLfCwKaXKXPm2Udvl//S5hSBJmwON
	 Iaf3S7Hts+jIUYEea9BWU7AjV47XNOGmugCxeFuiB/BO3t8387CuyuE/OjxTIp1MAaYH5
	 o7pY+AvnAI5+oKpUvkIbszPD+5L04C8aYSKdf4zlLxyMK4ykrdyqqmdB6yq5Y2bGO3keW
	 iy21Ehi+oWgUI0HRpYfxnmpgTrtRT2tM/2GBipYRAC7JFe97Qbt1IXYLuHjJa1wrj/4FI
	 X78XciSLTWLxjb8Z7JoDLEsf9+HrYlN9s8uItAngAWjdtZfGXo/9iSUE/x8xzFrMVyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwVXWrrS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A536606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:46:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GwVXWrrS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A9F71F000D9;
	Mon, 21 Dec 2026 00:46:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814008;
	bh=BG6BKElwJpje7JBWhLONDBBhKr1SEl1YuGlOg2KlAzg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GwVXWrrSItFqrvnBrlRHPDjuyMsReoBEVyg+QGNmlceXOtxNDLQQWHhIr5F0f7NqT
	 r+NaXnOxMDyj5nonHPuFjPM8mMBR6UJaSXFcMR4mFHPCiPvzhG9BOvtYKxz8sKaBt6
	 3Y4bjmXWmb6zIHZXSNMIB3dhKsbdsQbf109anhD4mmRPv6txISPiexmwVFrG7FmuGX
	 /qw2sl1eHfihZtVn3Ckr0HbxLTWsenGK0EqK1+hQMZC7QzDO6tsTxGkDuJ2qQecBue
	 eYEke/CdDIsxm5xkuElhGu+w1h44VknwR/wS65dd0H0ZIEZ2nEf73SRYovXxWr40HU
	 rCDJEGVhrzWjQ==
Message-ID: <sashiko-outbox-280778@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/2] phy: samsung-usb2: Add Exynos7420 HSIC support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiang Tianyou" <jiangtianyou189@gmail.com>
Cc: devicetree@vger.kernel.org, linux-phy@lists.infradead.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
 <20261221-phy-samsung-usb2-exynos7420-hsic-v3-2-e13d378aa7ba@gmail.com>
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
Date: Mon, 21 Dec 2026 00:46:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] phy: samsung-usb2: incomplete HSIC reset in
  exynos7420_hsic_power_on()
--

commit 9229c5d53ba83e1a1c5aa24b4a5c6fcc277c09b5
Author: Jiang Tianyou <jiangtianyou189@gmail.com>

phy: samsung-usb2: Add Exynos7420 HSIC support

This commit adds Exynos7420 HSIC PHY support to the shared Samsung USB2
PHY driver, including extra clock configuration, mutex serialization of
register sequences, and optional VBUS skipping.

> diff --git a/drivers/phy/samsung/phy-exynos7420-usb2.c b/drivers/phy/sams=
ung/phy-exynos7420-usb2.c
> new file mode 100644
> index 0000000000000..e6e027a858c59
> --- /dev/null
> +++ b/drivers/phy/samsung/phy-exynos7420-usb2.c
> @@ -0,0 +1,158 @@

[ ... ]

> +static int exynos7420_hsic_power_on(struct samsung_usb2_phy_instance *in=
st)
> +{

[ ... ]

> +	/*
> +	 * Follow the Exynos7420 CAL sequence. Release the host reset
> +	 * before configuring HSIC without a separate PHY reset pulse.
> +	 */
> +	val =3D readl(drv->reg_phy + EXYNOS_7420_HOSTPHYCTRL0);
> +	val &=3D ~EXYNOS_7420_HOSTPHYCTRL0_PHYSWRSTALL;
> +	writel(val, drv->reg_phy + EXYNOS_7420_HOSTPHYCTRL0);
> +
> +	val =3D readl(drv->reg_phy + EXYNOS_7420_HSICPHYCTRL1);
> +	val &=3D ~(EXYNOS_7420_HSICPHYCTRL1_REFCLKSEL_MASK |
> +		 EXYNOS_7420_HSICPHYCTRL1_REFCLKDIV_MASK |
> +		 EXYNOS_7420_HSICPHYCTRL1_SIDDQ |
> +		 EXYNOS_7420_HSICPHYCTRL1_FORCESLEEP |
> +		 EXYNOS_7420_HSICPHYCTRL1_FORCESUSPEND |
> +		 EXYNOS_7420_HSICPHYCTRL1_PHYSWRST);
> +	val |=3D EXYNOS_7420_HSICPHYCTRL1_REFCLKSEL_DEFAULT |
> +	       EXYNOS_7420_HSICPHYCTRL1_REFCLKDIV_12;
> +	writel(val, drv->reg_phy + EXYNOS_7420_HSICPHYCTRL1);

[Severity: Medium]
Does exynos7420_hsic_power_on() leave the HSIC PHY incompletely reset?

Across an EHCI suspend/resume cycle, exynos7420_hsic_power_off() sets
HOSTPHYCTRL0_PHYSWRSTALL and the HSICPHYCTRL1 power-down bits without
asserting PHYSWRST.  On resume, PHYSWRSTALL is cleared while those
bits are still set, with no PHYSWRST pulse after refclk setup.

In phy-exynos5250-usb2.c, exynos5250_power_on() overwrites HSICPHYCTRL1
with PHYSWRST set, waits 10 us, then clears PHYSWRST and waits 80 us.
Without a similar reset pulse here, the HSIC PHY can fail to initialize
or recover after suspend.

Also, this read-modify-write on HSICPHYCTRL1 does not clear BIT(2)
(EXYNOS_5250_HSICPHYCTRLX_UTMISWRST in the Exynos5250 layout), which
would leave the PHY in UTMI reset if that bit was previously asserted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-phy-samsun=
g-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com?part=3D2
