Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110075;
	b=0Cry6hYUpzmUbkFLPCuCxVZAgioaLcRgtAp+vUMu8tFD8fOnJGA2kWl6Rz9aeFWIl55s
	 JHXftzVX8vH6p1pSd48wpiPyLFmkbLwlpseYk0eDnn70fhhUlc7kJLxEKOL0G+HUZHRST
	 QpZ271aGmBIj5/LW/FTfeLexBVhAW786SdNQCaGK+dw1e0gjGD4AqcLWM2W+rqpwOltrS
	 xxpT7+9nfazy7IFId0klxNJUZzVK/WjafYvdii4KpV3ankgC0UPJAc8THIWXOX/OQjepF
	 +R/pudoEZUzNDB/eV07xHwN41n4C482FX/kYMri8iuVbPqf/e0r1G2YJ8G+QHvUgCwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110075;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=tCzGvv4IbtmAmH6W6z4O3sukcN9PTCH5VhXWh+jZFB0=;
	b=du0OQjeU7qGTE3dFd+rd84+2vMvfJlOzhf1ah3PVnYRWRfDWlXFy7p8eDB8KeQtVvj1q
	 ns5VhrEhpPIGVveuGB0eHSCuPS1DO+o/WSxaKxXUWjVS+Mm9YPtThihjOkleh7eW0weg+
	 tvzK1ESZ2NlQuhfwEe/uo0VwgyZ1cFNF0kYJgY80DjXp/0WzQxd9NBXQA1C1pZ5zNymC0
	 r9tQMrR/Zx/Bss6H3QxV7wpAlX9KZR5c3iSGldh6qVqJBVLFX7qi822yNuZNDgnwGZiF6
	 nID+PkkrcgO3EArPq1gUBLGRCgFjicOOPTzbHB0XnKLgX7ozO1NhtLflxkicGvExDyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b="i4j/qc2Z";
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD1DC606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 11:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD1DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=i4j/qc2Z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=tCzGvv4IbtmAmH6W6z4O3sukcN9PTCH5VhXWh+jZFB0=; b=i4j/qc2ZgpcB1s2cHGDhtF1675
	mbb78qE2afleGhpoKSl6SuEB8qAi0f77MXUPma42Clzv3H+4SOPrhp7B/zTap3wRT5eHBwF/JEA5S
	FVZstqA22jSFaWITXG812Ep6Tf0sXujYcezvdOKCg+9xJqbcwgCSXhdihjyJOHPTZDIkZrWd/VMRw
	ClAj/rbyk9zyHYztZqX0td5iVaxf5CxjGmbHvwPZkYVJ93mVx8zWxEF99fpk/h4E+4z2N7jAgZRTJ
	XzdNmTMkfslfDHYm+INdwC5mbkCVy10ApfpYwVi5EH3FjWkS0sWBDtQ5cLUvjKwbDKm1WPxKI4mrh
	E+mUAJwg==;
From: Heiko =?UTF-8?B?U3TDvGJuZXI=?= <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Ruiqi Liu <Pnut@vip.qq.com>
Cc: Ruiqi Liu <Pnut@vip.qq.com>, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org
Subject:
 Re: [PATCH 1/2] dt-bindings: soc: rockchip: grf: add RK3588 PMU0 GRF and UMS
Date: Thu, 24 Dec 2026 12:01:02 +0100
Message-ID: <rM0231b_T_WPMuaO-FiSIQ@sntech.de>
In-Reply-To: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
References: <tencent_E35C5AB2C2C4E68E1A852560293A9DE6B509@qq.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi,

Am Mittwoch, 23. Dezember 2026, 18:27:58 Mitteleurop=C3=A4ische Normalzeit =
schrieb Ruiqi Liu:
> Add the "rockchip,rk3588-pmu0-grf" compatible for the RK3588 PMU0
> General Register File syscon, which hosts the persistent boot-mode
> scratch register (PMU0_GRF_OS_REG0 at offset 0x80) used across warm
> reboots by the BootROM and U-Boot.
>=20
> Also add BOOT_UMS (REBOOT_FLAG + 12, 0x5242c30c) to
> include/dt-bindings/soc/rockchip,boot-mode.h and allow "mode-ums" in
> grf.yaml's reboot-mode patternProperties.  Upstream U-Boot already
> defines BOOT_UMS with the same value in
> arch/arm/include/asm/arch-rockchip/boot_mode.h and handles it in
> arch/arm/mach-rockchip/boot_mode.c to enter USB Mass Storage recovery
> mode on "reboot ums".

Adding the mass-storage mode is a separate change from adding new
compatibles, so please split this.
(General rule of thumb is that when you have an "Also..." in your commit
message that indicates a split might make sense)

Also, please use --cover-letter when sending a patch-series so that we get
threading in mail clients.

Also please look into using the b4-proxy sending method [0] when sending
patches, because tencent/qq breaks Message-Ids and therefore threading.

Thanks
Heiko

[0] https://b4.docs.kernel.org/en/latest/contributor/send.html

>=20
> Testing:
> - Verified with "make ARCH=3Darm64 DT_SCHEMA_FILES=3Dsoc/rockchip/grf.yaml
>   dt_binding_check" (0 errors, 0 warnings).
> - Verified with "make ARCH=3Darm64 W=3D1 CHECK_DTBS=3Dy" and explicit
>   "dt-validate -m" on rk3588-coolpi-cm5-genbook.dtb and
>   rk3588-coolpi-cm5-evb.dtb together with patch 2/2 (0 new warnings).
>=20
> Tool-assisted development disclosure (per
> Documentation/process/generated-content.rst):
> - Research, binding/header drafting, and static schema validation:
>   Antigravity CLI.
> - Independent cross-vendor audit: completed via OpenAI Codex
>   (gpt-6.3-astra, medium; static & privacy review PASS, 2026-12-23).
>=20
> Signed-off-by: Ruiqi Liu <Pnut@vip.qq.com>



