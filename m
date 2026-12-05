Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796501008;
	b=p5HzHifu7dV+I1QJwmG/VBNS7/69IIhXIpsxWA/aQrcEQhFtnEHFwyRez4668iD63z01
	 hfLgXBqHvPCLMYt6xZHqSCl0giD2WF8ht/WKUc9sNgaHluGhDP6zG0rKjreunczpfDNy5
	 t79TgDCMQy6Kv/seymAGQ+jtRlxL5eBJPtiai9HGcupGjPYi5C5R88APbUWN85bTeaCfU
	 Zc5eLLu7DVmSC031thVtv8dv4bT/xbDYfQpKMaUTq8d3k5Z574TVUCvsM7QOdyIzm05Wc
	 FdtY+HYJrqWpjJRS6QEN+pf7kxq+0dwKdiFCVBA+h3ladRQkHCPQ7P2tlBHFBm96kwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796501008;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=cya2eH28mukh63bjodsqW4FnOn8ai0tQviRoXgdYQ/k=;
	b=5FLtDm2p/XLSY0zgOKh3Aq/vXtyzUWpG9lEAEc2G0Hj630LuAmCPdWz/vSMxifjyRUT9
	 Euf11QebQEYkmzOikFi6C0Fmwz/pFxgObxYIrV1mMP3khHcQ0cAMIADS/KxBSo3ID3O8D
	 UqDzVTUMoTMZ0qoy9FWyiR5Szt1kg/BF/S4BZWAwLV6Yhwljv0iuabmQqKJfn2afVHZwy
	 PeRXmJ275ElGeFNLRtWSk6/kVPbLx2PW0/JZWtShodpnAoLI8w3Byy8DReY7l9G9v08mr
	 L/mzefO2S3vwUUG8OHRPnNws105FD9MhN+MRKj6ObdXcDsP/4eWxLqa6Vpff/h4qz/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfjjjPuP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06E9A606A31F
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 20:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JfjjjPuP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B05691F00936;
	Sat,  5 Dec 2026 20:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796501007;
	bh=cya2eH28mukh63bjodsqW4FnOn8ai0tQviRoXgdYQ/k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JfjjjPuPTLZTk2i4F5Ev4a6WYM9H4eR6UBw4cCQw/zj7Z9aFlJ6C1eW4+uuaG/6dw
	 3A50vZ7J+hpTFhIWop2iuvfh+u0/OQGYeG8CahK/aDRcwYmCTmxGG851wX5vRhT3KT
	 CEMnNw5t2jjCixEhY6JeVPd86ErfiPlLun1RwgZW3NLEAbPUtcUv0FPS0m10iMV02A
	 /o8Fp/Kzdh/o+uHKIx6a6ln+VUP6IhOUNwYCSUsdFA01f3bsb1s1hsTRY6rK4eaoVq
	 twIjVY4bf8AmlzH9j1TZNJnn2InGvzWHWsG5xEOqdY1KsLMF0+uDMVSCfgiRy4piq0
	 2MFSPQgK8x1sA==
Message-ID: <sashiko-outbox-251872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] ARM: multi_v7_defconfig: Enable CS7542 board
 peripherals
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261205-b4-cs7542-peripherals-dts-v4-3-f4e93d42533a@gmail.com>
References: <20261205-b4-cs7542-peripherals-dts-v4-0-f4e93d42533a@gmail.com>
 <20261205-b4-cs7542-peripherals-dts-v4-3-f4e93d42533a@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 20:03:27 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ARM: multi_v7_defconfig: ATH9K/ATH10K missing despite commit
  message claim
- [Medium] ARM: multi_v7_defconfig: missing QCA83XX_PHY for QCA8337
  switch PHYs
- [Low] ARM: multi_v7_defconfig: enables legacy NVMEM_U_BOOT_ENV over
  layout option
- [Low] ARM: multi_v7_defconfig: new CS7542 options out of savedefconfig
  order
--

commit a2858a63169a0e98fe4c32e2a75001994ff06cae
Author: Fil Dunsky <filipp.dunsky@gmail.com>

ARM: multi_v7_defconfig: Enable CS7542 board peripherals

This commit enables the platform, storage, network, watchdog, and NVMEM
options for the CS7542-based Almond+ board in multi_v7_defconfig.

> Existing generic ath9k/ath10k and xHCI support supplies the PCIe endpoint
> drivers.

[Severity: Medium]
Are CONFIG_ATH9K, CONFIG_ATH10K, and CONFIG_ATH10K_PCI missing here?

None of those options are enabled in multi_v7_defconfig or selected
elsewhere, so a multi_v7_defconfig kernel will not build drivers for
Almond+'s two PCIe Wi-Fi radios (ath10k_pci and ath9k).  Either enable them
as modules or update the commit message.

> diff --git a/arch/arm/configs/multi_v7_defconfig b/arch/arm/configs/multi=
_v7_defconfig
> index 23f14435998c4..dde9393bad77a 100644
> --- a/arch/arm/configs/multi_v7_defconfig
> +++ b/arch/arm/configs/multi_v7_defconfig
> @@ -177,6 +177,7 @@ CONFIG_NFC_S3FWRN5_I2C=3Dm
>  CONFIG_PCIEPORTBUS=3Dy
>  CONFIG_PCI_MVEBU=3Dy
>  CONFIG_PCI_TEGRA=3Dy
> +CONFIG_PCIE_CS7542=3Dy
>  CONFIG_PCIE_RCAR_HOST=3Dy
>  CONFIG_PCI_RCAR_GEN2=3Dy
>  CONFIG_PCI_LAYERSCAPE=3Dy

[Severity: Low]
Can the new options be placed in savedefconfig order?

CONFIG_PCIE_CS7542, CONFIG_CS7542_ETHERNET, CONFIG_HW_RANDOM_CS75XX,
CONFIG_RTC_DRV_CS75XX, CONFIG_RESET_CS7542, and CONFIG_PHY_CS7542_PCIE are
out of Kconfig order, which causes churn on future savedefconfig refreshes.

Running make ARCH=3Darm multi_v7_defconfig && make ARCH=3Darm savedefconfig
will put them in canonical order.

[ ... ]

> @@ -252,12 +254,14 @@ CONFIG_B53_SPI_DRIVER=3Dm
>  CONFIG_B53_MDIO_DRIVER=3Dm
>  CONFIG_B53_MMAP_DRIVER=3Dm
>  CONFIG_NET_DSA_BCM_SF2=3Dm
> +CONFIG_NET_DSA_QCA8K=3Dm
>  CONFIG_NET_DSA_RZN1_A5PSW=3Dm

[Severity: Medium]
Should CONFIG_QCA83XX_PHY also be enabled alongside CONFIG_NET_DSA_QCA8K?

NET_DSA_QCA8K does not select QCA83XX_PHY, and CONFIG_AT803X_PHY no longer
binds to QCA8337 internal PHYs.  Without CONFIG_QCA83XX_PHY, the five
internal PHYs on Almond+'s QCA8337 switch fall back to genphy, skipping the
errata workarounds in qca83xx_config_init() and suspend/resume callbacks.

[ ... ]

> @@ -1264,6 +1279,7 @@ CONFIG_NVMEM_RMEM=3Dm
>  CONFIG_NVMEM_ROCKCHIP_EFUSE=3Dm
>  CONFIG_NVMEM_STM32_ROMEM=3Dm
>  CONFIG_NVMEM_SUNXI_SID=3Dy
> +CONFIG_NVMEM_U_BOOT_ENV=3Dy
>  CONFIG_NVMEM_VF610_OCOTP=3Dy

[Severity: Low]
Should this be CONFIG_NVMEM_LAYOUT_U_BOOT_ENV=3Dy instead?

Almond+'s device tree uses the nvmem-layout binding handled by
drivers/nvmem/layouts/u-boot-env.c.  Enabling CONFIG_NVMEM_U_BOOT_ENV=3Dy
selects that layout indirectly, but also builds the unused legacy MTD
platform driver (drivers/nvmem/u-boot-env.c) into every multi_v7 kernel.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-b4-cs7542-=
peripherals-dts-v4-0-f4e93d42533a@gmail.com?part=3D3
