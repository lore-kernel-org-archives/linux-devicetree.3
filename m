Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720067;
	b=xjb6Yjf4yz3lBhRxlpg4K9LxDGbl+JDfU48hsOoRrAnLC5iBUCndyRE0m4WWoubm2lv3
	 4M5UaXBL/UKEn2oFtCyVyVPwHP1v7B0BX/cedXjFWKzD31689bdY5i1K4VqW1wkQDOP7I
	 YFC7WqpVXyncXP+FZK3j76w7l4oUtIXFJ6NT7WqNrtX8L6je4zlH4hf7c4ToXsAx2GVSH
	 61YH+h51Qjrq+V5pYsCyxVhckPcVCdBY2I+KGqXfXnmMAO0IkQHlMC2EX/w3timNZXpvK
	 jp5ijz6WfqlNbvLZjbeyrJVsJKpT0vAvQiK67b3NJ96KyhmFHPWYEwzYaVel3qMl5SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720067;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oly0j8kMVXdqa95+wUNVanPG1NscomREATQbYPwT1TA=;
	b=Q0cxQ6WpDo5E+8R5iRjWfE+nXTkLaA3GZ/w2GtGswJaNJS7KFpBvvIH5qZGhTZtdqxlK
	 yZXl3pWdBDY4lCUr/8e5ulqUvXaBALpXWgFBD07mgo5Kqeai+fPrB3cdEinYzsN+2gMHG
	 o9JhQLrsHovd2gjseWnR+dI3/eMnUgE7zFyKqCSe2wGkW4/EJmilvfj3j6rkOwTzWsYLo
	 lKapeWS+9zFrMPJEZRpZuJugDSUUsl+pQJF2Yh+wItRwx/K+vZ+Yzjd3qBl/wdhSZh9YA
	 eZtpe1GTzVHg/v/hUkbYqfL8WqOp64SCghSH6kNcSUbt8cEj+dX1pxBNR4VR2VY+WWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5bHrvln;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6287D606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 22:41:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5bHrvln
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBF081F000D9;
	Sat, 19 Dec 2026 22:41:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797720066;
	bh=Oly0j8kMVXdqa95+wUNVanPG1NscomREATQbYPwT1TA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A5bHrvln35f6If40mKp9/hcK4TW3i3wG/jtbzbq+KOmfxTAGSUnaYkLVqXXQlVEcn
	 07NpWp1DvFrZ8PNCYWtSkkgx4wIOo38+71/P2JMI9Ar4XGJ99z+ueEH42zomV64OMu
	 M7Ngjq5MltKpW9F5c10AWrdj9p2/ChG50/9xPIK9XTjZGws4d0Lcps4GsC6bEtvdhJ
	 b+EnKh0c4jdsC9QPyYZ2Uc3guDsSZ0MMRSDKuTksmg/OHT7afYARSO5q2oge3qOZ5A
	 9fknRFlbbQj8s2bnmlMnKuVBIkExL1S6fJwdXYoEo0l28LJBS0vhvrWuotWvFCn2lX
	 r12ryx0lTm61A==
Message-ID: <sashiko-outbox-279877@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234:
 Enable Iris
Reply-To: sashiko-reviews@lists.linux.dev
To: takanashi-tetsuya <isenasakujp@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261219223238.1640076-4-isenasakujp@gmail.com>
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
 <20261219223238.1640076-4-isenasakujp@gmail.com>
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
Date: Sat, 19 Dec 2026 22:41:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: pdx234 iris firmware-name uses Sony/pdx234/
  not Sony/yodo/
--

commit 318920c24c306eedeb4e46851bcf19924df7bf54
Author: takanashi-tetsuya <isenasakujp@gmail.com>

arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234: Enable Iris

This commit enables the Iris video codec on the Sony Xperia 1 V and sets
its firmware-name property.

> diff --git a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts =
b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
> index 37747a72b3105..180f962c2ee38 100644
> --- a/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
> +++ b/arch/arm64/boot/dts/qcom/sm8550-sony-xperia-yodo-pdx234.dts
> @@ -591,6 +591,11 @@ cirrus,gpio-ctrl2 {
>  	};
>  };
> =20
> +&iris {
> +	firmware-name =3D "qcom/sm8550/Sony/pdx234/vpu30_4v.mbn";
> +	status =3D "okay";
> +};

[Severity: Medium]
Should firmware-name use "qcom/sm8550/Sony/yodo/vpu30_4v.mbn" instead of
"qcom/sm8550/Sony/pdx234/vpu30_4v.mbn"?

Every other firmware entry in this file (&gpu_zap_shader, &remoteproc_adsp,
&remoteproc_cdsp) and in the other Sony Xperia devicetrees uses the
Sony/<platform>/ directory rather than the pdxNNN device codename.

iris_load_firmware() passes firmware-name directly to request_firmware()
with no fallback, so setups using the existing qcom/sm8550/Sony/yodo/
layout will fail to load the firmware with -ENOENT, and merging
Sony/pdx234/ locks in a split firmware directory for this board.

Unless the Xperia 1 V video firmware is signed per device model rather than
per yodo platform, using Sony/yodo/ keeps the firmware path consistent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219223238.1640=
076-1-isenasakujp@gmail.com?part=3D3
