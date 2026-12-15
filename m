Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336375;
	b=RRdH93M+P3BS8ml83h8qvIfB1p8vTwNgPuaDioG0AM8xOV0/TXZOelAd8z8KywRsC6n2
	 G3AnAbnr47bDFyYEIKn439xMgOXBQYJPcmupTVTJojFA8JwJ5Zx6UQyl73CbMYZ/MoQtO
	 lhJM1WRIXQ2SmqLVhtzNzreNcDSdPnsjGS0FrywTmf7zBD8bhH/81Erzy2rXZ8Ony07GL
	 JKxVGFsyrhDgbSbphu4k1QttVJRVamO39jx9NDeQKNPgYmIjObfpLuP0vqiioZBm1RF8i
	 gONLJzqFTMcrzw92TE/l7HDDc+5bbkDdGyzV1rqCTKRu8ysSAKu69OMg1WGyOGNdtQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wtcBLBeMLN6FJagJt88v/fLEhnLEGDabNfEffjNfviI=;
	b=wIm0J+q9ANq+EXf3lUYdEHBdYlzx9vvv2QcqpUcO+nj0tIfkosT43TAY/WaP9omf/Zi9
	 pc9DZrlNTmEZHfJTdLTOXv9akR2WCpF0perPm4p3dAHS/DGBdWE4poAHQlERGWbmbmxft
	 5Vykbp3wlBAzZRpxkkiPDAQOwWmqP7sndyqQrW2Fx7pAAkL4jFFoCJ48gEcZoCeUvE5Qd
	 u8v9svUk2EccxUXeULOcYXFRYDx91JUf1e60BvFfPlykUD7T7LOw9DG/1/t6lG1ivIYXl
	 ltsb2qrVzKmCTF40VgKa024jeXSuUKUBkb84ZXJofEbFQiqIoIYLnnMa3Nf+uhJISww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR1s+J8T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50831606A32C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:06:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aR1s+J8T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0CB31F00936;
	Tue, 15 Dec 2026 12:06:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336375;
	bh=wtcBLBeMLN6FJagJt88v/fLEhnLEGDabNfEffjNfviI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aR1s+J8T7yrjIHYYXQI4iCE+x27lwRQEekoak1QEYwUTFJgxb4DCwY1NzRd35UoqJ
	 29k8z1AGMmwBGba+40ur+02u8J8vHcEuKosDMoiYeVuVOtwFg8r7gEpJnXXGEsiz4a
	 X1xQ8BJxSVcCVMrRNObL/OPpd4X8KDTnoUys++hOrTFBnVIctfxkKqVmKftogW4n81
	 PxxaSLUtd70CFqpf27hnFDyRIrDeYRiwP6k1ACL0tVjBMSkRlVEcXJpkuadYPrGXYO
	 vkOeV3arWHqcwidHpLpPP7Hm6R4juyOlgPjLw2pZCwmc6Orgpn+EhHeBhk0ak/cE1c
	 3hHIRELbtH+mg==
Message-ID: <sashiko-outbox-270541@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: display/msm: Fix SC8180X DSI PHY
 selection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Roman Linev" <admin@mswin.me>
Cc: devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215115827.1302369-2-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
 <20261215115827.1302369-1-admin@mswin.me>
 <20261215115827.1302369-2-admin@mswin.me>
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
Date: Tue, 15 Dec 2026 12:06:14 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: display/msm: SC8180X MDSS binds bare SM8150 DSI PHY
  compatible
--

commit e65334ab156417b02e093f0b948abc9bf373bb67
Author: Roman Linev <admin@mswin.me>

dt-bindings: display/msm: Fix SC8180X DSI PHY selection

This commit updates the SC8180X MDSS binding to allow the SM8150 7 nm
DSI PHY compatible, marks the generic qcom,dsi-phy-7nm compatible as
deprecated, and updates both examples to use qcom,dsi-phy-7nm-8150.

Link: https://github.com/yhnu/op7t/blob/611f5f8640441eb3a9da8409017f96d5b84=
443bb/blu7t/op7-r70/arch/arm64/boot/dts/qcom/sdmshrike-sde.dtsi#L545-L583

> diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-m=
dss.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.=
yaml
> index 00e82bdbbcc7e..3897fef43ec04 100644
> --- a/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/qcom,sc8180x-mdss.yaml
> @@ -78,7 +78,10 @@ patternProperties:
> =20
>      properties:
>        compatible:
> -        const: qcom,dsi-phy-7nm
> +        oneOf:
> +          - const: qcom,dsi-phy-7nm-8150
> +          - const: qcom,dsi-phy-7nm
> +            deprecated: true

[Severity: Low]
Should this allow an SC8180X-specific compatible such as
qcom,sc8180x-dsi-phy-7nm with qcom,dsi-phy-7nm-8150 as a fallback, rather
than requiring a bare SM8150 compatible?

Locking SC8180X device trees to bare qcom,dsi-phy-7nm-8150 leaves the kernel
unable to distinguish SC8180X from SM8150 if a platform-specific DSI PHY
quirk or vdds regulator load difference is needed later, which would force
another DT ABI deprecation.

Other SoCs in Documentation/devicetree/bindings/phy/qcom,dsi-phy-7nm.yaml
(such as qcom,sc8280xp-dsi-phy-5nm falling back to qcom,sa8775p-dsi-phy-5nm)
follow the SoC-specific plus fallback pattern recommended by
Documentation/devicetree/bindings/writing-bindings.rst.

Adding qcom,sc8180x-dsi-phy-7nm with qcom,dsi-phy-7nm-8150 as fallback in
qcom,dsi-phy-7nm.yaml and matching it here requires no driver changes since
dsi_phy_dt_match already matches qcom,dsi-phy-7nm-8150.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215115827.1302=
369-1-admin@mswin.me?part=3D1
