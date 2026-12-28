Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479714;
	b=zshkWikjxYKdDoZ3vZ8qHRQZzKh3IOE7Fjz214N6uH6eBbcKrHpcvw2yDcHaRycVyAEX
	 +cngPt0oWADlKZ3wt/98k7wYncV+n1RUa1IT6G4bVeUaMXadi/7tuIgXyp8f2JHbi6Pjy
	 D5KSci7ZSfTmxQ6K2L9QzvjARRpWmaURXY21oOEIxjiuX12V05Rx1VxxLhAXwS0SstTZB
	 yEPgoFpCa9eJSpFZJ1GOJk6wIAplK/tmGaOD8vAgFWbv6Flk9iSoi4wLhjK7oYxzSgLMg
	 oR7T3UwkwVVqCI86k311S1yr9OJjB/kQbZK4wEKzaCzoRscX/YNeu3DjkGpoGctYVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479714;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GxLcoo1NnjUVBN3BLut74KaLauCRUFhF5n8pGGqlaQo=;
	b=MNzYFLi1F/TBXGAQ7T8XpvYeoPwQ14XHfOAgRIUGnHHeSuLO81lR+GCAyS5D09Y71Dta
	 ju6DqFeZDK7iGbxj/xmQD5ztu0TKTU9p/W+H+GQIyqfEz4Pa4wiCsLH3KyLAgSpA53ITU
	 62Gyi9ycvRR3utueCjUGg+xGAbkZdaufxAYcppXjVe812B2RZB68uqjrYs7zA3xTCW+yU
	 38GP8iUAOeyQuBbL+p/+H+wFydQSjoBA0lcb8YJRaziKOnsOCTgg8JwDsrhZtZnAn14ql
	 bkJb+sbZlmZD4Uc3VXyoa7jSwNiSH5onPt6YyQpqOw7uObmG/Z3EXl4tFlPtTR6WxzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C26dL0oV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63D3606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:41:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C26dL0oV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47BB1F000D9;
	Mon, 28 Dec 2026 17:41:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798479714;
	bh=GxLcoo1NnjUVBN3BLut74KaLauCRUFhF5n8pGGqlaQo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=C26dL0oVNgk6LZ8r8asrAgC+N7Gb5ymO9sZY4WuGQs0CgDJTXeRwirw6uIQ64UHZp
	 alDRcPSTXzyk9VGHof2zUQBhMIdgxt0IN8Lx11+ETracOgR1ScNoTTTPa+Qbmv6BXr
	 rv6opXWpG4tR8tg2mhwC7KC8ZvOu2/haJI9iBrhXPDtbB9lv6xpUrkvBftVn6ufTP4
	 4SMlBEpxYHhJUhxVqbQZtKUOsem5F4a5OIS0tSTJ+XIlsW3g3XUIBGHrP8XqoB3IU5
	 jm0T7At9DBLegxhceG1PSQo1p6ZpO42bi3sjVX8zauHM9BCtapD3QaTceh77Qzw6Fc
	 rFElZKhfF10aQ==
Message-ID: <sashiko-outbox-290684@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 04/11] phy: amlogic: rename Meson8 HDMI TX PHY driver
 to be SoC-generic
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ronald Claveau" <linux-kernel-dev@aliel.fr>
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org, olteanv@gmail.com
In-Reply-To: <20261228-meson-drm-create-hdmitx-phy-v7-4-69cab331c28c@aliel.fr>
References: <20261228-meson-drm-create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr>
 <20261228-meson-drm-create-hdmitx-phy-v7-4-69cab331c28c@aliel.fr>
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
Date: Mon, 28 Dec 2026 17:41:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] phy: amlogic: renaming Kconfig, module, and driver breaks
  compatibility
--

commit fc56b2383b8ca66c2c93595acab522580f53357f
Author: Ronald Claveau <linux-kernel-dev@aliel.fr>

phy: amlogic: rename Meson8 HDMI TX PHY driver to be SoC-generic

This commit renames the Meson8 HDMI TX PHY driver file, Kconfig symbol,
module name, and internal symbols to be SoC-generic in preparation for
supporting GXBB, GXL, GXM, and G12A SoCs.

> diff --git a/drivers/phy/amlogic/Kconfig b/drivers/phy/amlogic/Kconfig
> index ce7ba3eb2a8e5..294996869e832 100644
> --- a/drivers/phy/amlogic/Kconfig
> +++ b/drivers/phy/amlogic/Kconfig
> @@ -2,14 +2,15 @@
>  #
>  # Phy drivers for Amlogic platforms
>  #
> -config PHY_MESON8_HDMI_TX
> -	tristate "Meson8, Meson8b and Meson8m2 HDMI TX PHY driver"
> -	depends on (ARCH_MESON && ARM) || COMPILE_TEST
> +config PHY_MESON_HDMI_TX
> +	tristate "Meson HDMI TX PHY driver"
> +	depends on ARCH_MESON || COMPILE_TEST
>  	depends on OF
> +	select GENERIC_PHY
>  	select MFD_SYSCON
>  	help
>  	  Enable this to support the HDMI TX PHYs found in Meson8,
> -	  Meson8b and Meson8m2 SoCs.
> +	  Meson8b, Meson8m2, GXBB, GXL, GXM and G12A SoCs.
>  	  If unsure, say N.
> =20
>  config PHY_MESON8B_USB2
> diff --git a/drivers/phy/amlogic/Makefile b/drivers/phy/amlogic/Makefile
> index 91e3b9790c03e..2611ec8a056db 100644
> --- a/drivers/phy/amlogic/Makefile
> +++ b/drivers/phy/amlogic/Makefile
> @@ -1,5 +1,5 @@
>  # SPDX-License-Identifier: GPL-2.0-only
> -obj-$(CONFIG_PHY_MESON8_HDMI_TX)		+=3D phy-meson8-hdmi-tx.o
> +obj-$(CONFIG_PHY_MESON_HDMI_TX)			+=3D phy-meson-hdmi-tx.o
>  obj-$(CONFIG_PHY_MESON8B_USB2)			+=3D phy-meson8b-usb2.o
>  obj-$(CONFIG_PHY_MESON_GXL_USB2)		+=3D phy-meson-gxl-usb2.o
>  obj-$(CONFIG_PHY_MESON_G12A_USB2)		+=3D phy-meson-g12a-usb2.o
> diff --git a/drivers/phy/amlogic/phy-meson8-hdmi-tx.c b/drivers/phy/amlog=
ic/phy-meson-hdmi-tx.c
> similarity index 68%
> rename from drivers/phy/amlogic/phy-meson8-hdmi-tx.c
> rename to drivers/phy/amlogic/phy-meson-hdmi-tx.c
> index f6b5df74a58f5..e4e606ab4eefa 100644
> --- a/drivers/phy/amlogic/phy-meson8-hdmi-tx.c
> +++ b/drivers/phy/amlogic/phy-meson-hdmi-tx.c

[ ... ]

> @@ -140,21 +140,21 @@ static int phy_meson8_hdmi_tx_probe(struct platform=
_device *pdev)
>  	return PTR_ERR_OR_ZERO(phy_provider);
>  }
> =20
> -static const struct of_device_id phy_meson8_hdmi_tx_of_match[] =3D {
> +static const struct of_device_id meson_hdmi_phy_of_match[] =3D {
>  	{ .compatible =3D "amlogic,meson8-hdmi-tx-phy" },
>  	{ /* sentinel */ }
>  };
> -MODULE_DEVICE_TABLE(of, phy_meson8_hdmi_tx_of_match);
> +MODULE_DEVICE_TABLE(of, meson_hdmi_phy_of_match);
> =20
> -static struct platform_driver phy_meson8_hdmi_tx_driver =3D {
> -	.probe	=3D phy_meson8_hdmi_tx_probe,
> +static struct platform_driver meson_hdmi_phy_driver =3D {
> +	.probe	=3D meson_hdmi_phy_probe,
>  	.driver	=3D {
> -		.name		=3D "phy-meson8-hdmi-tx",
> -		.of_match_table	=3D phy_meson8_hdmi_tx_of_match,
> +		.name		=3D "meson-hdmi-tx-phy",
> +		.of_match_table	=3D meson_hdmi_phy_of_match,
>  	},
>  };

[Severity: Low]
Does renaming PHY_MESON8_HDMI_TX to PHY_MESON_HDMI_TX without a default
clause break existing kernel configurations?  Running make olddefconfig on
a .config with CONFIG_PHY_MESON8_HDMI_TX enabled will silently drop the
symbol and leave the driver disabled.

Renaming the module from phy-meson8-hdmi-tx to phy-meson-hdmi-tx without a
MODULE_ALIAS also breaks explicit modprobe or initramfs references.
Changing platform_driver.driver.name from phy-meson8-hdmi-tx to
meson-hdmi-tx-phy similarly changes the /sys/bus/platform/drivers/ path.

Keeping the existing Kconfig, module, and driver names (as
PHY_MESON8B_USB2 does when supporting newer SoCs) avoids these regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-meson-drm-=
create-hdmitx-phy-v7-0-69cab331c28c@aliel.fr?part=3D4
