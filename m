Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797663294;
	b=nf/9vTMaQ8GQrr+HGLxGfRDR9T2NJqoQL/2+aE3DmdiEIvrwsgojRufxMoU+GlGwnc/r
	 1CIGWq3iFN8dqg0jRh2tShY5Um5zP7XAhaxrsUu9b0yj+Tnuz4QqH7byNPKrFk+zlxKZE
	 hORQxt8U/cHBrJ2FVa6OdhwjH/tOv4ehTJgslqsLwAuVRSnFTHj7kU4Lk6Hu2uTfbFQoZ
	 XPiKH0GZY3O2JNROpBztuEBjPByAXxUjVDCg2tXf5SWx/bpdXnpvgBA5Bx3r0UhzFadaL
	 aDInTGzuGrePjesYnKH6yjg4Kyh+fmKab1lMrBNqjMgnVwjvQwC4i+NMuzO0Ss3e81g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797663294;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1NZHkJ13s3xNRBZdxmV5QApN0gI5IZwz3MzPNvgqDJ4=;
	b=4TchvuCt+tjDGJJ384qYT9a1slfQToS9RVKapp5ptcC2lMV5IgvPdhpXQmnz8t+0SWFh
	 yQAttZ96ZdfvVfnAJzDF1/8fWx69qL4LKDhYvPsCROYroY50jH65RMngytECrbgC1JaVQ
	 OYOWz2aNOSHs3EDSUqzLoV7hswz3RsA69+L//EQPAnN5a+5Bn8umK2nrpoXRTnwkp8b6+
	 rOiky1EFpz0kPbVkDFG3G1V7G25fGXJwDWvnqLX/RnnYk+KfBa0nC+V7Sp14hcwFoczRu
	 p3CWEeY8v+z+6nuvvYGN23DHCm8T3LQrwePaLhJ4o4PX7RdAkhvpcKCaEJWLpYxqCcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hq+aM5VC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60E8606A32D
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 06:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hq+aM5VC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5770A1F000D9;
	Sat, 19 Dec 2026 06:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797663294;
	bh=1NZHkJ13s3xNRBZdxmV5QApN0gI5IZwz3MzPNvgqDJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hq+aM5VCOtYQ4OolWxd0NAPcNKwWVky2HiohxyguqCmYl0yt1lUs4Bi2x1lRrRrm/
	 K4JnJNfQdLGwiQrVeeVucrUZ/b2DyMEzGQ1q5n2VQg2LOdar64sgaGPW3Svg03pjjE
	 boan8p3cTrx3+XdCdsinQvl9/maTpeAf7O2mMVvfrNbQH2MvXeUIHNMvSk/SU3L160
	 TDYkJ4JtG8PAyC/P2avwXkoSr+xKPuLLvXUE5I0rOa2Jta9pv5Mi+3vzo6UXykTQ51
	 PPJEZB7uPCONQeww/zHG8Z69n4IbhLAXth+ALEMSzsfhxbgKiDp1Ir9sAW4DTQxL9b
	 SNo55wHleTuRg==
Message-ID: <sashiko-outbox-279151@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: rockchip: rk3568: specify PCIe3 PHY
 firmware
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Lin" <shawn.lin@rock-chips.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219064835.907584-1-shawn.lin@rock-chips.com>
References: <20261219064835.907584-1-shawn.lin@rock-chips.com>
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
Date: Sat, 19 Dec 2026 06:54:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: rockchip: hardcoded SoC firmware-name violates DT
  ABI design
- [Medium] arm64: dts: rockchip: undocumented firmware-name breaks
  dtbs_check validation
- [Medium] arm64: dts: rockchip: firmware-name is unread by
  phy-rockchip-snps-pcie3.c
--

commit bf6035a96102a31ae265db0e7dfd225382c1413c
Author: Shawn Lin <shawn.lin@rock-chips.com>

arm64: dts: rockchip: rk3568: specify PCIe3 PHY firmware

This commit adds a firmware-name property to the RK3568 pcie30phy node in
rk3568.dtsi so the PHY driver can load firmware into its SRAM during
initialization.

> diff --git a/arch/arm64/boot/dts/rockchip/rk3568.dtsi b/arch/arm64/boot/d=
ts/rockchip/rk3568.dtsi
> index 2f42bf26fd9bf..400c8b1dc0491 100644
> --- a/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> +++ b/arch/arm64/boot/dts/rockchip/rk3568.dtsi
> @@ -142,6 +142,7 @@ pcie30phy: phy@fe8c0000 {
>  		clocks =3D <&pmucru CLK_PCIE30PHY_REF_M>, <&pmucru CLK_PCIE30PHY_REF_N=
>,
>  			 <&cru PCLK_PCIE30PHY>;
>  		clock-names =3D "refclk_m", "refclk_n", "pclk";
> +		firmware-name =3D "rockchip/pcie3-t22-c8g2-1.6.3-202a-p7.fw";

[Severity: Medium]
Should this version-pinned firmware-name be hardcoded in rk3568.dtsi?

The pcie30phy node already identifies the SoC via compatible =3D
"rockchip,rk3568-pcie3-phy" in the shared rk3568.dtsi.  Baking a
release-pinned filename into the DTB ABI prevents future firmware updates
on deployed DTBs and leaves existing DTBs unable to load it.

The driver already has per-SoC match data in rockchip_p3phy_of_match
(rk3568_ops in drivers/phy/rockchip/phy-rockchip-snps-pcie3.c), so it can
derive the SoC default firmware path there instead.

[Severity: Medium]
Does this break make dtbs_check for all RK3568 board DTBs?

Documentation/devicetree/bindings/phy/rockchip,pcie3-phy.yaml does not list
firmware-name and enforces additionalProperties: false, so every DTB
including rk3568.dtsi will fail schema validation.

[Severity: Medium]
Does any driver actually read firmware-name for this PHY?

The commit message says setting firmware-name makes the PHY driver load the
firmware during init, but drivers/phy/rockchip/phy-rockchip-snps-pcie3.c
never reads firmware-name or calls request_firmware() in probe or
rockchip_p3phy_rk3568_init(), so this property is ignored at runtime.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219064835.9075=
84-1-shawn.lin@rock-chips.com?part=3D1
