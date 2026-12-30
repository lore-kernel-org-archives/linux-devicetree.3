Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798670221;
	b=EOZQ1oB8PECt+98FlNrVvpCUiw0m8nPnJZow7hyA4tsHlAdt5L5XzWc0kEKG7UZAX3uD
	 7CCUiauPZoMiDrtHwdCrN6QP9Se+BvoXqEJVWjWv/kPzuSlgK7/Zq+CIbIBVfkueeBZol
	 0idSsF8/f98w5lRtjOushB239cY0C/WbVHQl0vqcIAtjknMiHy6FhkmdKiBMlUeuOt7Qa
	 pu4gHhK9Zg1H7GgHb0cP1e/QRbnrvIu4Mo+BfPQVtCQ7oQshHUEXdS3jJu3moosr6AJhl
	 Q9M9HwPzxqoVL3s+m+RjDJFvks20UVrBY+YrI4nWfdJxBo0raHiHZmbrFNT2cmY7KGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798670221;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sfpu1MP6/5rzbZ1TGdOCUsahrili3+fcFTQaHXdrEp4=;
	b=VTlCtoZsTAp1kkfrE0qapLutDs1OCcuqVtDm9MCBjmkxIBBUAtX5c53yMsWlqNI8HlU5
	 A6NXrHLGvjOtzVCKCEUKoAjXbSUZXzT8kXEQI9i74gcKt/q7FJFlDnxUxJCqgg5CrFo8W
	 Yd3og3j0pJA18BMRkJ7HqyN9408e78u06ASLQtIjbHUsHJTZ1E1glO0r+528sYACHPWan
	 zTV4SdTvhqPgfuHtKU6/EKZl+9LnePHDXH3NU+QqMxSENb5D1fdp91TOkvtbzxYPkQ/2I
	 IwU0Tpopj6/gEwrRSEGUaR0zlFO0M/P+LLU8KKx0UeOM1YVYKxjUK8aZDpP0J19Oyrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFN6nj8J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0797C606A31F;
	Wed, 30 Dec 2026 22:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFN6nj8J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E9631F000DA;
	Wed, 30 Dec 2026 22:37:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798670220;
	bh=sfpu1MP6/5rzbZ1TGdOCUsahrili3+fcFTQaHXdrEp4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bFN6nj8JXgf2tgPA1GBWVGHcA2WpN4PuELOnC3WSrva90GUUm5BZGyOqiEisZtt5z
	 QVzUrwofPGDP5yl7jetf7mqpZvoWPdiXDG2RrS+Y59b06T3kiqL/N9y8IqHtxl1RqU
	 Gjin2m1cuXKpVJOtPhBE6Hziqv5io4vJTObUVudjeRRwIbQyazxH0b7Sg5hJ6Lfwlb
	 JFIys1UYJTyfJBC5u+hwGuLy8fNjwXmeBNvJEQTzCz3pyHVqljyfER8TXjLSMDNsFa
	 DsoTBTq8lG4wzgiLHZQzSzd0GDyp5UFEbZ1T1CbgoIggWGCu5joGxwzdwmFj6wjYEL
	 6i3p6zBxfI4Iw==
Message-ID: <sashiko-outbox-293368@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/4] arm64: dts: qcom: hawi: add LPASS audio
 subsystem nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Prasad Kumpatla" <prasad.kumpatla@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261230222450.4076164-2-prasad.kumpatla@oss.qualcomm.com>
References: <20261230222450.4076164-1-prasad.kumpatla@oss.qualcomm.com>
 <20261230222450.4076164-2-prasad.kumpatla@oss.qualcomm.com>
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
Date: Wed, 30 Dec 2026 22:36:59 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: hawi: drop deprecated din/dout-ports on swr1
  and swr2
--

commit 504c1ab75e5097f1e72a9b3ab338d59a55bed382
Author: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

arm64: dts: qcom: hawi: add LPASS audio subsystem nodes

This commit adds the LPASS audio subsystem device tree nodes for the Hawi
SoC, including the ADSP GPR audio services, RX/TX/VA macro codecs, SoundWire
controllers, VA CSR clock provider, and LPI TLMM pinctrl.

> diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qco=
m/hawi.dtsi
> index 77d704fa6cf74..0ce9f9531e4bb 100644
> --- a/arch/arm64/boot/dts/qcom/hawi.dtsi
> +++ b/arch/arm64/boot/dts/qcom/hawi.dtsi

[ ... ]

> +		swr1: soundwire@72d0000 {
> +			compatible =3D "qcom,soundwire-v3.1.0";

[ ... ]

> +			qcom,din-ports =3D <1>;
> +			qcom,dout-ports =3D <11>;

[ ... ]

> +		swr2: soundwire@7e90000 {
> +			compatible =3D "qcom,soundwire-v3.1.0";

[ ... ]

> +			qcom,din-ports =3D <4>;
> +			qcom,dout-ports =3D <0>;

[Severity: Low]
Should qcom,din-ports and qcom,dout-ports be dropped from swr1 and swr2?

Both properties are marked deprecated in
Documentation/devicetree/bindings/soundwire/qcom,soundwire.yaml.  In
qcom_swrm_get_port_config(), the driver reads the port counts from
SWRM_COMP_PARAMS and overrides them with a dev_err() mismatch if DT differs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230222450.4076=
164-1-prasad.kumpatla@oss.qualcomm.com?part=3D1
