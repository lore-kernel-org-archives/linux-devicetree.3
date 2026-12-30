Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618132;
	b=Ei2pyvdyW9FNFuhnkTEiuUrRwag+alT4Fscq0i0ISaT4igcKoEeVGnDqZKz2yE6ZnIno
	 AIB5FI5ep+2El8I67lKvs350n65e8i10JmAUFmx8ibVbh5JWNeSvsQSaloMlV+/Me85jR
	 E36mmN50vKCmt5FOPrH8XPaaoLqP4JEALR8Y8EjYj0KzsNO9r4M930tANFWRWJn+17deK
	 yu/4ZBlQAV80dNJgh6Y/TEpZVfs/SGnuiF0sfLz5mXcqWY8Hl8vRGCAMfhMeG9NrkmjN+
	 NXqN6uMKht9QXpKFHof8G4bGZikY/erDVqtyUcKlAsqLU/1zrqHivcbcLsrqO7MYVug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618132;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=k+/ZpuWyB+BnZYAbqhvBpqj4ykAyu4nCbIeqzUrWZwk=;
	b=SsP9ZPd7fqbFpZ2yCFEnq3Di+ZAo5HEf0ulfqeSS/SORTHOtMof36J1Zw4IyNsWETgDN
	 g90L7UF9LOziY7eX8nYhV4UCVHDGPZyjhVHs6z2PBMugEfO0TQd1OKiFnOY6QsBYZHdjs
	 jlpZymfI7hJQnCX2DNT/gsqLI0lr3PZzHwxEL/2AxVU/rfJ9W962s9EC9yU6mzCI9zuhi
	 Tve/yvi02a8/DqbVcXrZlxBk1BwgpnAMVq+ub4y4Ur0WLsWFGl/whguL0+rx4sghQ2Peh
	 PDYzV4iWRLttJCkXDGNKVoi/zsdiDfVLAc84c7nhrnofvVXdwbFkn9kBRjXaNQp0bGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSB5eBsY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DBE6606A31F;
	Wed, 30 Dec 2026 08:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NSB5eBsY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82B2E1F000D9;
	Wed, 30 Dec 2026 08:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798618131;
	bh=k+/ZpuWyB+BnZYAbqhvBpqj4ykAyu4nCbIeqzUrWZwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NSB5eBsYESG+boYcxjVqUVzSQj+V14hX6JlKg+WRkw10KtAYuJNCX+lgWPgmM0DHi
	 T9m9X3ZGbTdKfizINxJMUUK0ovZ1woTFYZz4fl9MeKdMQhR0JE96ImRXmUu+Iyi5og
	 fHJS24vjXU1JziBtRNKDAGjW1VcAwMsuKAb8d9FePh+mhqROABSebWMPk7/LBeru7z
	 5nQ5vrXfw/iahs16pHqhMId52MPD3pdciun/fUMLkOybHZOHXFq45H5i9eTJflZftL
	 nEKxJObEdhmngul22qCrdrzPLygX6WtPDmOq1HzEMBu8nWzo7tG1uqb2F0cLHqf54j
	 5sCaEutkdZaSA==
Message-ID: <sashiko-outbox-292458@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sc8280xp: Describe PCIe PHY QREF
 supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xilin Wu" <sophon@radxa.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261230-sc8280xp-pcie-qref-v1-2-82fab6b9f286@radxa.com>
References: <20261230-sc8280xp-pcie-qref-v1-0-82fab6b9f286@radxa.com>
 <20261230-sc8280xp-pcie-qref-v1-2-82fab6b9f286@radxa.com>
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
Date: Wed, 30 Dec 2026 08:08:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: missing vdda-qref-supply on SA8295P and
  SA8540P PCIe PHYs
--

commit 666a8529f29fae6c941c7e4c1fe804897506fb9d
Author: Xilin Wu <sophon@radxa.com>

arm64: dts: qcom: sc8280xp: Describe PCIe PHY QREF supply

This commit adds vdda-qref-supply referencing vreg_l9d to the enabled PCIe
PHY nodes in the five SC8280XP board devicetrees.

> diff --git a/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts b/arch/arm64/boot/=
dts/qcom/sc8280xp-crd.dts
> index f0e19e3a2dfca..82d357ee5b3c3 100644
> --- a/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts
> +++ b/arch/arm64/boot/dts/qcom/sc8280xp-crd.dts
> @@ -644,6 +644,7 @@ &pcie2a {
>  &pcie2a_phy {
>  	vdda-phy-supply =3D <&vreg_l6d>;
>  	vdda-pll-supply =3D <&vreg_l4d>;
> +	vdda-qref-supply =3D <&vreg_l9d>;
> =20
>  	status =3D "okay";
>  };

[Severity: Medium]
Should sa8295p-adp.dts and sa8540p-ride.dts also describe vdda-qref-supply
for their PCIe PHYs?

sa8540p.dtsi includes sc8280xp.dtsi and inherits the pcie*_phy nodes with
their SC8280XP compatibles unchanged.  Commit "phy: qcom: qmp-pcie: Add
QREF supply for SC8280XP PHYs" added vdda-qref to the non-optional
regulator list requested by qmp_pcie_vreg_init() for those compatibles.

Without vdda-qref-supply in sa8295p-adp.dts and sa8540p-ride.dts, each
enabled PCIe PHY logs a dummy-regulator warning from _regulator_get() at
probe and leaves the QREF rail unvoted, keeping those boards exposed to
the same shutdown SError if their QREF rail is shared with USB0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-sc8280xp-p=
cie-qref-v1-0-82fab6b9f286@radxa.com?part=3D2
