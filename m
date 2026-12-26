Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798317507;
	b=JRAKWDl8wsrTnvhp9FFGcacX1YOp5nyTRr32VwJfgzcBBGBldLmYswcbxSbwywtDm7Zy
	 dXt4a7tuJF2W/OmbAkhMYu/x/gmRmVuGLJfOuy3mofsOIZ0TJ31irQlsIl5D0COHIsFQW
	 Bzb5+LJi0smpce8Wp9RJRBNsJ7HmNIRBj+jFQat99tScKjeDxLi6RFEak9yCekrMRA7uu
	 OymNG446Bnyy6vMPQ5OXnha+pDzge7Pc2QxCJiflUSZdlgE5o5166YgFGa4Y6nucOjISY
	 vF+EfwdQgo9Hu8Jv/RtYwaQYwDN36XlgS+BI+9b17adP0qqVhC+ZsnemiQSBaT2Yz6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798317507;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/3WaKynM8uiDweoMsBmYDglJ078D4TolzmOL1v1rgl4=;
	b=rIrjTPROuyTnRjiSFpYSdlfQP1fh+q0wvxzyXWvyI6Wciz+zIMi2m4+aL5vUPsmkBW+o
	 AbUIvASFMEx6eJae2LpKDLQAzlVBViPZAKASYjxfiKtWg0BoazOrFd2NHybJAbAdPoRtH
	 eTrfkvPQvmVptwgFL38VmbvIEPrReryeDrau8fER2x91af/ha6O9LVLZ1R+Cq3GYFXYL3
	 DzuLwSlOJDstEAg5srnvwC55R7r9srqKQ86kOis+qTDVDvtfV0a0Y8iHWweCJCaP7bVNT
	 aXVzv0pKrvDmhw8oLamZ8CmyR37lIQY5Z9eMS9psC0UTeDNToD2KVCAWj0+AJzeu0Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcJ7DplB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C76606A323;
	Sat, 26 Dec 2026 20:38:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VcJ7DplB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2921F000D9;
	Sat, 26 Dec 2026 20:38:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798317507;
	bh=/3WaKynM8uiDweoMsBmYDglJ078D4TolzmOL1v1rgl4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VcJ7DplBxBoDK38SErsqbZfvhRezoOs+xLaaO6byVB82weckH9iv+4uqkHFbZQPxQ
	 UUUbnbpk41hhBIePTYqKTZE/9Jx7pSQ6dad5+cMmlnnjcZ8qKOnlKwf36SAltT5FHV
	 h3s7HYd2Zq0/1MFIwegE4EDn39Z0xxWJsU3SF++/Y50iL8JKzc3BgOEbqYUiswGyxW
	 8E06NUIw535PqVnHxrxSH1/7UvFrgiXQ5CqscaYYLh3yKG77zjK025KrphoahCZmUH
	 bYEMWddUNf1Uw9j92/OJ3d+Yl0I1F9uan+2VCZibQ4VJv6pI38y5UaBkaX33XN5RRk
	 CSDuIOFyFpilw==
Message-ID: <sashiko-outbox-289236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] arm64: dts: qcom: msm8996-oneplus-common: Disable
 USB2 LPM in gadget mode
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vladlen Grachev" <webholt@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261226-op3t-boot-usb-v1-3-e1592444dcf2@gmail.com>
References: <20261226-op3t-boot-usb-v1-0-e1592444dcf2@gmail.com>
 <20261226-op3t-boot-usb-v1-3-e1592444dcf2@gmail.com>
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
Date: Sat, 26 Dec 2026 20:38:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: SoC DWC3 LPM quirk placed in OnePlus board
  dtsi
--

commit 045ab4a52cef88ca3356f9db8e592de60af25109
Author: Vladlen Grachev <webholt@gmail.com>

arm64: dts: qcom: msm8996-oneplus-common: Disable USB2 LPM in gadget mode

This commit adds snps,usb2-gadget-lpm-disable to the usb3_dwc3 node in
msm8996-oneplus-common.dtsi to avoid high latency when using USB
networking in peripheral mode.

> diff --git a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi b/arch/=
arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
> index d6613cce5a502..81da8c0de1627 100644
> --- a/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
> +++ b/arch/arm64/boot/dts/qcom/msm8996-oneplus-common.dtsi
> @@ -796,4 +796,5 @@ &usb3_dwc3 {
>  	phy-names =3D "usb2-phy";
> =20
>  	maximum-speed =3D "high-speed";
> +	snps,usb2-gadget-lpm-disable;
>  };

[Severity: Low]
Should snps,usb2-gadget-lpm-disable live in the base usb3_dwc3 node in
arch/arm64/boot/dts/qcom/msm8996.dtsi instead of in board dtsi files?

The other MSM8996 DWC3 controller quirks already live in msm8996.dtsi,
and other Qualcomm SoCs set this property in their SoC dtsi.  Duplicating
it per board leaves sibling MSM8996 boards such as
msm8996-sony-xperia-tone.dtsi and apq8096-db820c.dtsi without the fix.

Moving snps,usb2-gadget-lpm-disable to usb3_dwc3 in msm8996.dtsi and
dropping the duplicate from msm8996-xiaomi-common.dtsi would cover all
MSM8996 boards in one place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226-op3t-boot-=
usb-v1-0-e1592444dcf2@gmail.com?part=3D3
