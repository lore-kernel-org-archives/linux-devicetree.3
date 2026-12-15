Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337494;
	b=qr7mqUrTPLb1dK+nOvYCqQE5L0EQZeB/5VibDIYsPPVdPu/rNCmkOBNFX7O3rptYu6SG
	 a3O5b8lgOaKOkujU86nW0F2ibU9dYVemp09Er3y/V/rSSH23MqOZbmf0jDAIyYOQ6b89D
	 Sd+LPHx4H45Ph4RZbJCOfMe68PcFQxXHukQKGpEpV21s5Vjm6QTNouJvqe4kAJaaXNC3z
	 qTwXZ8PlT+ZTRfT/M/YThCLYBw8RjrdUplOHtO6N/mT59BX4iewGYjy9b0hu+VQARIxkC
	 jCtz2fPUyzKpui9D4pHOkQo9DxTkUWz7bERaken5zCL9GityFicpYU98gQqyYdnKIrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337494;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HR4Yj7hhbmjWs0UJuQOoPW42Hom3i/Wu8X2HOaCQQ9A=;
	b=tDyGLQ7urohT0PxN+OiNmAqtuRec0/Wi8mh3Lvs6kUQgNTd4qoVaHypOlbgNJXLKZ6sV
	 jJZw1hedFLdMZNL0+IXaFZj8ijPjKmGCxQbf/1dLgmZxigKncB6ulU2RnRRSv+grjyHVd
	 vmNeDDFEgFKi5NYIFeH3kf28nwoYCSuf74UhnIkeGa6GQDcRAAekkZ1eM2BZNhcfSyEKi
	 gXF6+IHbZ7Cmc2WngWB23vxVNoKxvJ6E8BBfUHL7yHyaikTXKzssS1//VA5rvI44PucWy
	 42HD5fIPMeJMgnZ1RqZmAHUsVbPIIVviU15qfBHYWrMHT+S85CVf6+0w4BBw6BeXyLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hglfyG6Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB81606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:24:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hglfyG6Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A41A1F00936;
	Tue, 15 Dec 2026 12:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337493;
	bh=HR4Yj7hhbmjWs0UJuQOoPW42Hom3i/Wu8X2HOaCQQ9A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hglfyG6QFDJfZ7TsoISvcQ05nxz+tch8rHzsfeLIQxFQkm0EzttLu9DAhtOJg+YoJ
	 kg2p9K83qdwF7GeZ5KhPGQe9A+pntCBWibvJElr2GgZhYOI7wGSgMnr36X/xSpxSIt
	 NPQWA2IGrcHboHGSiD66cImY+qqwQicUwRO+m9b9xjjCf3YLyejPLxNbuWLyFbfaM2
	 DrC0yh2f/qF/6+OaGRpeicUmQQqvuoR1dzXB5UpE5KtinZUj7+sO7UUxQAPyl5KIWC
	 csnjYDMpWzCH/qsT6kruvUBoQmH/AZH66x/wunFe7UzK5zZqvXrH9GgDNgtrBBTlco
	 SVlx63js8mSDg==
Message-ID: <sashiko-outbox-270582@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] arm64: dts: qcom: maili-mtp: Enable S5KJN5 camera
 for Maili MTP
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nihal Kumar Gupta" <nihal.gupta@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-hawi-maili-camss-dts-v1-8-7ab989575adb@oss.qualcomm.com>
References: <20261215-hawi-maili-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com>
 <20261215-hawi-maili-camss-dts-v1-8-7ab989575adb@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 12:24:53 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] arm64: dts: qcom: maili-mtp: wrong CAM_CC_TITAN_TOP_GDSC
  domain on i2c9
- [Medium] arm64: dts: qcom: maili-mtp: overly wide voltage ranges on
  camera LDOs
- [Low] arm64: dts: qcom: maili-mtp: missing vddm-supply on camera@10
--

commit 6b421eacdcea52f8638b3a017a7bcaf40257ded7
Author: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>

arm64: dts: qcom: maili-mtp: Enable S5KJN5 camera for Maili MTP

This commit enables camss, csiphy2, and i2c9 on Maili MTP and adds the
Samsung S5KJN5 camera sensor node along with its reset pin configuration.

> diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts=
/qcom/maili-mtp.dts
> index a5d6f4107290b..428e801322e39 100644
> --- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
> +++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts

[ ... ]

> +&i2c9 {
> +	clock-frequency =3D <400000>;
> +	power-domains =3D <&camcc CAM_CC_TITAN_TOP_GDSC>;
> +	status =3D "okay";

[Severity: Medium]
Should i2c9 really be attached to CAM_CC_TITAN_TOP_GDSC?

In maili.dtsi, i2c9 is a GCC-clocked QUPv3 GENI I2C engine, not a Titan CCI
block.  Attaching CAM_CC_TITAN_TOP_GDSC defers i2c9 probe permanently if
camcc is unavailable, and forces every geni_i2c_xfer() runtime PM resume to
power up the camera GDSC hierarchy and vote on mmss_noc.

[ ... ]

> +		afvdd-supply =3D <&vreg_l5m_2p8>;
> +		vdda-supply =3D <&vreg_l7m_2p2>;
> +		vddd-supply =3D <&vreg_l1m_1p0>;
> +		vddio-supply =3D <&vreg_l4n_1p8>;
> +		vddio1p2-supply =3D <&vreg_l2n_1p2>;

[Severity: Medium]
Should the voltage ranges on these five PM8010 LDOs be tightened to match
the S5KJN5 operating voltages?

s5kjn5_power_on() only calls regulator_bulk_enable() and never sets
voltages.  These five LDOs still have wide constraints in maili-mtp.dts,
such as 1.08V-1.544V on vreg_l2n_1p2 and 1.792V-3.312V on vreg_l4n_1p8.

When a VRM rail is uninitialized, the regulator core programs it to the
lowest step at or above min_uV, under-volting the sensor.  Conversely, a
firmware-initialized rail up to 1.544V or 3.312V will not be clamped down
to the 1.2V or 1.8V I/O ratings.

[Severity: Low]
Is vddm-supply intentionally omitted here?

s5kjn5_probe() unconditionally requests vddm via devm_regulator_bulk_get(),
so omitting it triggers a dummy-regulator fallback warning at probe time
and leaves the 1.0V MIPI rail unpowered if Maili MTP wires it to a
separate LDO instead of sharing vreg_l1m_1p0 with vddd.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-hawi-maili=
-camss-dts-v1-0-7ab989575adb@oss.qualcomm.com?part=3D8
