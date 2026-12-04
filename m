Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365804;
	b=We9zI4WnqnioobgWaIN1R/wrHVpKodoAzt7dt+ojPCtNRwQLa2mPSRUQjcsGl2CKQvoZ
	 0idpOAY4f++7llexuT8Hr0Kt/U0IJ8B6uiYmbJhkqgWvmkxG2ABGKfBUZERA1yWN5qYKr
	 wkONDOxUAZgJwWzJ2FzdjbGCINT/7yz61W7YQ/BINx+NPk7IcWzODkXBrbqtqbR0rDG8D
	 ZbT65Oue1FqYe9A6248Wp2swW//a2N0tOslIw+5zbAz0zHbs6MjaAloA8O6DyVq5EIQli
	 HxzXqCe2dzX03kiOS1crRYSotJ3ReglfkRxQXHWxIk0rm58U2C7bKjjzAZ6udpgS5eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=KUHgQdNiiv33QLT+thjDbONt3EIVbeRPmNdiJ9OXII4=;
	b=QkBydPSqm2qABIDmx8Gn4mnCLvaIevqcHFTVmrWzahsvYj8XG/YdvPER7yX7p/EU4AOG
	 8LxCJ6TTKDe4jSQR62ls9fxhcr/FzAjtanHJtiyzJkrxyyYpXizxSitylEu4YWNuOX3x7
	 RcKL5TYgmYpLLYFV48+bSExkXDeh2RX5BxHhky0bPiqdTTfVde9PBU6rAGU7t37BfMwPD
	 gkPwu0OU8zcSDC8OuP11QRACxDXTzEQdAUpKoZMgYlNWhNQ4Zg5noStFCARUhAB9oY5mj
	 fIv6hiBVDyK4WijGNiMY2PcjwSn5Uj96uz3uYDi2Lfuyxy2//jk7OAERCVYDGODHTOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMX98mLS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C2B606A32D
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 06:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMX98mLS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A749F1F000C2;
	Fri,  4 Dec 2026 06:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796365803;
	bh=KUHgQdNiiv33QLT+thjDbONt3EIVbeRPmNdiJ9OXII4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gMX98mLSyo+4gae7eCiQBnO+euD83/xJ+NVBVUyK3O/bAOb3vUhqLpkL4vx8GQ7NZ
	 VarCPwGRzCc8YKl9ZpTMUTWK8Jb+q3esrHW2H/E1sFspYE8goC/FNXnNyD0skbN1Py
	 27ff6jQRCOoei5ZjB7VdhKk3aQJLktnpnJZsuQWrelQ3JDtu/EoPwMurqKdvOKhXm1
	 yfjZmpNFjPRxEBi+/sIioc9HVGU/XPz69XMPP4tdyvQKYb/SPUzaWVKEvItsKm09vA
	 gN9GtXj6H3hvXk4Mg+htXkf0W8JGixrcCQ1oEo3L2l/e+vfRB+JBff9sv3UrUHOJ0k
	 /aea+jHsEzeKg==
Message-ID: <sashiko-outbox-249228@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 4/5] arm64: defconfig: enable
 NVMEM_LAYOUT_QCOM_ETH_MAC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongmei Xu" <hongmei.xu@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261204-nvmem-byte-mask-for-split-macaddr-v5-4-13c12a99383f@oss.qualcomm.com>
References: <20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com>
 <20261204-nvmem-byte-mask-for-split-macaddr-v5-4-13c12a99383f@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 06:30:03 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC as module
  instead of y
- [Low] arm64: defconfig: NVMEM_LAYOUT_QCOM_ETH_MAC out of savedefconfig
  order
--

commit 95a7c71fcd811c52dbc5f369086db485010b7e63
Author: Hongmei Xu <hongmei.xu@oss.qualcomm.com>

arm64: defconfig: enable NVMEM_LAYOUT_QCOM_ETH_MAC

This commit enables CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC as built-in in the
arm64 defconfig.

> diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
> index 7b4985b29b21c..f7355450f22e8 100644
> --- a/arch/arm64/configs/defconfig
> +++ b/arch/arm64/configs/defconfig
> @@ -1728,6 +1728,7 @@ CONFIG_NVMEM_IMX_OCOTP=3Dy
>  CONFIG_NVMEM_IMX_OCOTP_ELE=3Dm
>  CONFIG_NVMEM_IMX_OCOTP_SCU=3Dy
>  CONFIG_NVMEM_LAYERSCAPE_SFP=3Dm
> +CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC=3Dy
>  CONFIG_NVMEM_MESON_EFUSE=3Dm
>  CONFIG_NVMEM_MTK_EFUSE=3Dy
>  CONFIG_NVMEM_QCOM_QFPROM=3Dy

[Severity: Low]
Should CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC be enabled as a module (=3Dm) inste=
ad
of built-in (=3Dy)?

The driver is tristate, its Qualcomm Ethernet consumers (CONFIG_QCOM_EMAC=
=3Dm
and CONFIG_STMMAC_ETH=3Dm) and CONFIG_NVMEM_LAYOUT_SL28_VPD=3Dm are modules=
, and
the NVMEM core supports modular layouts via autoloading and probe deferral.
Building it in unnecessarily increases the arm64 kernel image size.

[Severity: Low]
Is CONFIG_NVMEM_LAYOUT_QCOM_ETH_MAC in savedefconfig order here?

drivers/nvmem/Kconfig sources drivers/nvmem/layouts/Kconfig before the NVMEM
device drivers, so make ARCH=3Darm64 savedefconfig will move this entry
directly after CONFIG_NVMEM_LAYOUT_SL28_VPD=3Dm (before
CONFIG_NVMEM_APPLE_EFUSES=3Dm), causing churn on future defconfig updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-nvmem-byte=
-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com?part=3D4
