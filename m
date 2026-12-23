Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019371;
	b=PG6GKF0HGLRV/WlVRgJpAMND19LgmNjrHg9ySxBHpypuix4N45kphJ46D6Vr5dSeZPBd
	 DrigJeIXeFWXQyZlopzKmbtUm2lYaZAMg1N8OZCBup0PVVh1y57cdWxXsNc8fI6fg4SFc
	 SYdFu4iUxbJk2gVx1Xnm6GMOj2ml5miF4elcYpU86GQHN1YCng0AlxkIbaOwFb2WagAr+
	 UGEqlUgzAIJBv0Xp9LZMp9/G4buFqXgJVgYEgEtSXTZejy8pldWTkSm4jyhywEILsdaHz
	 a79P8QV/IKx0uhj857G6EScBrQPcyNjmKdC+Xd654YQWL4vDJCKeYmZesMbSuTmdn+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019371;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PNc06vK8jNz/rwopHuXLzur6/Gq2nJ72jSfGjgX8Mjk=;
	b=2NGSqmlXMmbrtUBHlNOBu4Ud1filnNWGqQSeePQZ96HFmd8/Lg98SFbrxuAYGbbjjDT7
	 PTq/cu8ePa5sxh9Cz96E+0imYnUeLg/Mm6/5iJoIk/9IkVYFEX2Y1jJ784DH+hMxM9peN
	 1njYk+LkzDi4CPR0HU9ZQY842iZU/LUV4/MmwSRrYL1JIWFjagn62GgBFlI+Q1XPmM/EO
	 18pWtQhz5q0IZMk0idqnf6kMJo1nZFKSlZTX3Kx5OIc4Lb6ZJms9u9Q3G0ek4nFE4SPwf
	 i1wZ1qFRGOn+D4wRSnxfwYYWuq/zuRnI8CPaHsTbD5NKrOs+n+BNzc0F5EXNS7rKvkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDjhyQQq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DEF2606A31A;
	Wed, 23 Dec 2026 09:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDjhyQQq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D30A71F000D9;
	Wed, 23 Dec 2026 09:49:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798019371;
	bh=PNc06vK8jNz/rwopHuXLzur6/Gq2nJ72jSfGjgX8Mjk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VDjhyQQqrSAlz/jvMef0jC7VQ/ac4hWTZRKQZggjFF/PX7vicyNF7vy7SVOa2oj8k
	 j7VP3DwxBoqeGU8938vyMIbcGVYLo/0WcJGc/xu1w9I/fj/W7BjU0+jfzYQBDoz21G
	 hrGK/TWfEMGbxqXCjTQ3lHmwERkCoGmA3OBgggzJFQpV82g/MJ438AGReSTx5eZsRI
	 QsTsr6sFL4t1BqCYP/d9cicFqyl5hyyg4PkoWfvyCwiizfDZ+RovKGtqBWCmuKJoIR
	 Ropoh2z+iv0RyGgnfvUOde8RhG4zMdBDrahEQ9W/VCjMjaPPnIECpxkgF5saxpSjGx
	 bFKM4D7t7Vu1w==
Message-ID: <sashiko-outbox-285879@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC v2 2/3] arm64: dts: qcom: nord-ride-embedded: Enable
 Ethernet
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261223093742.1029267-3-shengchao.guo@oss.qualcomm.com>
References: <20261223093742.1029267-1-shengchao.guo@oss.qualcomm.com>
 <20261223093742.1029267-3-shengchao.guo@oss.qualcomm.com>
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
Date: Wed, 23 Dec 2026 09:49:30 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: missing reset-names causes ignored EMAC BCR
  resets
- [Low] arm64: dts: qcom: nord-ride-embedded: ethernet0/1 nodes out of
  order
--

commit baa109692c9b8ef5b27d37f7d738a4ef7b544407
Author: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

arm64: dts: qcom: nord-ride-embedded: Enable Ethernet

This commit enables both Ethernet controllers and their SerDes PHYs on
the Nord Ride Embedded board in fixed-link 10-Gbps USXGMII mode.

> diff --git a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts b/arch/arm64=
/boot/dts/qcom/nord-ride-embedded.dts
> index cc1c39a1680a5..e4a41c5d29b1d 100644
> --- a/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
> +++ b/arch/arm64/boot/dts/qcom/nord-ride-embedded.dts
> @@ -778,6 +778,28 @@ dai@196 {
>  	};
>  };
> =20
> +&ethernet0 {
> +	phy-mode =3D "usxgmii";
> +
> +	status =3D "okay";
> +
> +	fixed-link {
> +		speed =3D <10000>;
> +		full-duplex;
> +	};
> +};
> +
> +&ethernet1 {
> +	phy-mode =3D "usxgmii";
> +
> +	status =3D "okay";
> +
> +	fixed-link {
> +		speed =3D <10000>;
> +		full-duplex;
> +	};
> +};

[Severity: Medium]
Will the EMAC0 and EMAC1 BCR resets be ignored when these controllers
probe?

Commit "arm64: dts: qcom: nord: Add Ethernet support" adds
SE_GCC_EMAC0_BCR and SE_GCC_EMAC1_BCR to ethernet0 and ethernet1 in
nord-embedded.dtsi without reset-names.

devm_stmmac_probe_config_dt() looks up the optional reset by name
("stmmaceth"), so without reset-names __fwnode_reset_control_get()
returns NULL and stmmac never toggles the BCR resets during probe,
remove, or suspend/resume.

Adding reset-names =3D "stmmaceth"; to both nodes in nord-embedded.dtsi
would let the driver acquire them.

> +
>  &qupv3_0 {

[Severity: Low]
Should &ethernet0 and &ethernet1 be placed alphabetically after
&apps_rsc and before &pcie_phy?  The phandle overrides in this file
follow alphabetical order per dts-coding-style.rst, rather than sitting
between &q6apmbedai and &qupv3_0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223093742.1029=
267-1-shengchao.guo@oss.qualcomm.com?part=3D2
