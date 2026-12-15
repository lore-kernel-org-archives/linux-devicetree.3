Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330757;
	b=XHMk/aZjmE7epoPLKSl+a0hGfOPVRUkisZcOvQJAzxhDclDq2TDjEUX/SoohAl4JHq3u
	 mncpCVZ86Mz1clWX7gfN8iP6qcYU4rWi5y6h30J0HU3PacCi5iKXfzOjqEQpz7R3MA7VR
	 od4QA9a/oU6iGuXlCX5WBJj337yivCzlpg9hCxh8DlSBMqj20xh01m833CKdzPziDdAgP
	 D/WxwVZXR9mn5msJlepMtL8ozLpAKYN8C/7x6WmCPGev1kR3bvlkaWBej5LIETbDCobct
	 0yLV5e1wCNGHndh/XbnjH1F4rNtCqpvJc+eKNCHuqiax5p62RO2OVR3MljkDMjytyIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330757;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1FrMvznTWGXwLxF+UTLETl2JcnNHTxCsdhwjcfvfgsw=;
	b=n6HITvSS2RV4e7LurA/zWNAEqrGXEYiWrlHQPVtjj+tXniu1IASb376WbpyJRTmMmw3Q
	 iEb+oUYMf+vTvKGoT8Ijnbie3NESKexv2mYWrKMz9sj07p6rKUEavWbawv/PF6i7EKOcU
	 cd/pvf7XJoz3a/Ik95s/AhNUSxsQvfGvycxOBM5rEFYXHz+IgJwuDLhMp6QgitCQ+iTj/
	 Og80BaME2VRIWXaHMW8PqWlCsLhAgWc3twDaGUx5ENOMadh0Jd9BwZfZ81h3SrjYj1Jce
	 wNPRvaZ9TWwsGJ2DJVjpxDOzjMlAFL3hRtXdvSKkSoPAT6/hceCnaFP2yr8MbAzN0CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTN3zCgK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAED606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTN3zCgK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5B671F00936;
	Tue, 15 Dec 2026 10:32:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330757;
	bh=1FrMvznTWGXwLxF+UTLETl2JcnNHTxCsdhwjcfvfgsw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TTN3zCgK+dQAIReqrILb4YD9YPJA7lrox5UOHduvg6XHTqmHN3tz2S+knpalhF108
	 j7rISqOVS5du3ttG5UiXk0ViWg1NkWgoj87gi6igA7UCQXpUP5Md3ARXOT4mLVJc9v
	 FsnotHPK6/llraaNaFVtJz86bIvfQdlsxjhfSz3nBWYlyRJ/yB+AgMoMeEmAc0FZH9
	 G6SVheXmqKPJwwy4Ugy2Du+0f4poFepTkeL3Me9vojqzHLwaKGASTYLWgU1qIf75qb
	 8L13TAOYCb0EFZBYIUEjbDwwXHjwrbAwn2Z7e24vLOsu7snhcZhCcCbdh5FHHO6RAn
	 isYlJcYuOjvMw==
Message-ID: <sashiko-outbox-270385@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] arm64: dts: qcom: Add Microsoft Surface Laptop 8th
 Edition
Reply-To: sashiko-reviews@lists.linux.dev
To: "Gopikrishna Garmidi" <gopikrishna.garmidi@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-mahua-surface-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com>
References: <20261215-mahua-surface-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com>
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
Date: Tue, 15 Dec 2026 10:32:36 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] arm64: dts: qcom: touchscreen reset gpio48 left undriven
  without output-high
- [Medium] arm64: dts: qcom: missing qcom,uefi-rtc-info on pmk8850_rtc
  breaks UEFI RTC
--

commit c31dfb58d65f5120601740a9bba6b752d93e8d7c
Author: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

arm64: dts: qcom: Add Microsoft Surface Laptop 8th Edition

This commit adds the device tree for the Mahua-based Microsoft Surface
Laptop 8th Edition (13.8 inch) and adds it to the Qualcomm arm64
devicetree Makefile.

> diff --git a/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13=
p8.dts b/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts
> new file mode 100644
> index 0000000000000..635b99f5909ee
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/mahua-microsoft-surface-laptop-8-13p8.dts

[ ... ]

> +&pmk8850_rtc {
> +	qcom,no-alarm;
> +};

[Severity: Medium]
Should pmk8850_rtc also set qcom,uefi-rtc-info?

Commit d3daf22e99cd ("firmware: qcom: scm: Allow QSEECOM on Surface Laptop
8th Edition") allowlisted this board for QSEECOM so Linux can access the
UEFI RTC offset, and pmk8850.dtsi sets neither nvmem-cells nor
qcom,uefi-rtc-info.

Without qcom,uefi-rtc-info, pm8xxx_rtc_probe_offset() leaves
rtc_dd->use_uefi false and rtc_dd->offset at 0, so pm8xxx_rtc_read_time()
returns the unadjusted PMIC counter and pm8xxx_rtc_set_time() fails with
-ENODEV.

[ ... ]

> +	ts_default: ts-default-state {
> +		int-n-pins {
> +			pins =3D "gpio43";
> +			function =3D "gpio";
> +			bias-disable;
> +		};
> +
> +		reset-n-pins {
> +			pins =3D "gpio48";
> +			function =3D "gpio";
> +			drive-strength =3D <2>;
> +			bias-disable;
> +		};
> +	};

[Severity: Medium]
Does omitting output-high on reset-n-pins leave the active-low touchscreen
reset line (gpio48) undriven?

touchscreen@41 has no reset-gpios property, so i2c_hid_of_probe() gets
NULL from devm_gpiod_get_optional() and never touches gpio48.  Without
output-high, msm_config_group_set() clears any pull via bias-disable
without enabling output, while vreg_ts power-cycles the touchscreen rail.

Unless boot firmware preserves gpio48 high across that power cycle, the
touchscreen can float or stay held in reset and fail to probe.  Since the
generic hid-over-i2c binding forbids reset-gpios, either retain
output-high here or use a device-specific compatible with reset-gpios.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-mahua-surf=
ace-laptop-v6-1-5bf094f9e0df@oss.qualcomm.com?part=3D1
