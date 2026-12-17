Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504781;
	b=2gf+dV+pCtJa3hxqhv23rg7tmXQ0TDe1yCTBf2ddUyP5TKDFBruvC5k/lNrsil3Whdbo
	 6YHoIzs2amt9RqMxZFER9PcgdaThaswCP6ye9fgtNU2yDz605PRzR14y2Se6dvjLHtDML
	 VjtjTzux4gLkg4m09m/S5FtI0vIyslRBtBhp9/gsR5lEtTtoTaa8DIlq6/TziF7RCy4wa
	 KK+Y/AmxgAZG6CryJ+SiUFRNHLehGmuinTMTXq5Q4WQSfwOIlsG5UPHBkgdtSWCU3IJzB
	 V8+Mp/19NelZp9+WCQSBHZOWE1sMsnmvZlTT2+v+5WTEFuILDI3tWp4Ovfxt7IvnHOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mIsDHWqixjmcx51NVF6vjoq75Np/WfFKvQHT1hBbdyY=;
	b=2iPGxzEpHTWV/yUsDyvINKaZUbJcPq769pTm2/CJa3HAtSGZMWZuSZ/51JKO1MAsHphn
	 Ri/gW/4/WAcNUYxaZXK6EbSJ4skMVc+sRUdiv10gwWVztE21bfyR6NGVoAYZYAAAMReFj
	 KtUevZumRTs73Y7uFIOmm7CO5ZMkfiR/v8cykmUizlzInuVwIaLnRPMfPhb9p6vssRO3c
	 MaUUqrqnfKD7UYsabQuShrKn4q5FTKyTxqctAUGwihWRk2iLIELY9ElYoGyVsEXa2ho4A
	 A3hNJYfJ4QqMuG92egtbR/gQDLE4/hioJ8w8VmWQJW4HN5sopCdiYx337jbBWBLro1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V/fIIJHT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3622D606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:53:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V/fIIJHT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 912461F01566;
	Thu, 17 Dec 2026 10:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797504780;
	bh=mIsDHWqixjmcx51NVF6vjoq75Np/WfFKvQHT1hBbdyY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=V/fIIJHTQUn7GbDdXIy7pDvwp1KpbuFGRhW6aKUHSNXLFtcAfDrP6FOG9F73WLIWm
	 NYWWsV2t+bwyQ9LK3ewJTodCGSfeosuJKGRIVSBe9/q35AR9W+ndnJHUkB56KOWmI0
	 IFLJouQO05C+aUryDauLlVR/b/i5j8P0Np3FHx7p2MTaFF5pHKBHa/iW/w307iDz7O
	 uanklPoyy/Oaen3Gu86WV9Mk8nZQ6cNZWmfAPSkX172rdyTt5Vzw+GVydwH/8uZeic
	 XHxCo7QMQ8QOSquXDsO1e6FaV/f86c+YwIXtsvmIO7JtsaICAV2FlzyEITR3md9jDB
	 dDyTw1NkuUoKw==
Message-ID: <sashiko-outbox-275084@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: sm8350: Add SoundWire and LPASS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Demeter Barna" <me@fromdisposition.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-b4-sm8350-sound-v2-1-06b464cfa067@fromdisposition.org>
References: <20261217-b4-sm8350-sound-v2-1-06b464cfa067@fromdisposition.org>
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
Date: Thu, 17 Dec 2026 10:53:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: sm8350: swr2 wakeup uses PDC 130 instead of
  PDC 70
--

commit 9d28afce3ae133fab74eb6b59b56d58c3fa4b3dd
Author: Demeter Barna <me@fromdisposition.org>

arm64: dts: qcom: sm8350: Add SoundWire and LPASS

This commit adds the LPASS RX, TX, and VA codec macros, the RX and TX
SoundWire controllers with audio CSR resets, and LPI pin states for
SoundWire and DMICs to sm8350.dtsi.

> diff --git a/arch/arm64/boot/dts/qcom/sm8350.dtsi b/arch/arm64/boot/dts/q=
com/sm8350.dtsi
> index a4ef0cd7f6641..cb83645feea95 100644
> --- a/arch/arm64/boot/dts/qcom/sm8350.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8350.dtsi

[ ... ]

> +		swr2: soundwire@3230000 {
> +			compatible =3D "qcom,soundwire-v1.6.0";
> +			reg =3D <0 0x03230000 0 0x2000>;
> +			interrupts-extended =3D <&intc GIC_SPI 166 IRQ_TYPE_LEVEL_HIGH>,
> +					      <&pdc 130 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names =3D "core",
> +					  "wakeup";

[Severity: Medium]
Should the swr2 wakeup interrupt use PDC pin 70 instead of PDC pin 130?

On SM8350, WCD_SWR_TX_DATA0 is TLMM GPIO 169, which sm8350_pdc_map in
drivers/pinctrl/qcom/pinctrl-sm8350.c maps to PDC pin 70 ({ 169, 70 })
with no entry for pin 130.  In sm8350.dtsi, qcom,pdc-ranges maps PDC pin
70 to GIC_SPI 520, whereas pin 130 maps to GIC_SPI 615 (the SC7280 pin).

When swrm_runtime_suspend() enters clock-stop suspend and enables
wake_irq, in-band SoundWire wakeups on WCD_SWR_TX_DATA0 (such as headset
jack detection) will not fire if the wakeup interrupt is wired to an
unmapped PDC pin.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-b4-sm8350-=
sound-v2-1-06b464cfa067@fromdisposition.org?part=3D1
