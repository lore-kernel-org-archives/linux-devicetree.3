Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798711150;
	b=AcX5bD+6Th+NxylzWZVrEc7/p8xK0cCj6zkZn92+RbqnfiS0cqzVvxbzEbUUh5RefHva
	 r3Lri+sEIiYGS0vVdVxqNYT9E++HReRi8DOYqwHqJzpJrfzYzGW+KN9os0ObvTDsqFImf
	 cvKn9fut7//ktr2PCEzg530Z/ajN2Rw0YyJvHNnsUnq3GnX3pqb2cpUQTJZewvqdu8qmk
	 7r373W7ciIg+kUkXf1ow6nTzO/XRtmNvFxZOEk7XD8se+1pTDd5n8038Rmk+Jcr556yZB
	 VqZcPXc+ZjtQIk/HkhK2Y8jJZIV1qFcExml3yE0qcTXaP66aCcmmEDOmHi9xD8OF1MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b519+Oo1bssDzdWnYB8HSpxzRXmepRlfA5zrC3O1ou8=;
	b=kF6CGteUvksZCnxJ+mZQ7SR0OO+Aq7DGtZrlNrvblz5hc5Wol6CByochpmROemKYbhDS
	 5RvgZTGAVXMxiJUBCNvoUFS69haQLpfeWupTSnq0sC+LJNBFhF5EeXDVecu+UT/SMx2hV
	 yoE5lnzU55xfk+hSbnGa8k4tLnuWVdVIXV9hjDVvJL7yE23DtniXBm3I2vWOGmRNrj0Y2
	 GOCXIu2FKs2N7HYIaqF2Ts+iXbmgRAebo5nQ3m1cPqgfZ8Ow6JXwrREP9e49XqQjykQVv
	 LjMe9++7qvUBg06dRgG9QfBMcswF4C9U5gBXDSlAiQEEEQgZhWD7sMj88xjselwoDUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfqS6Ntq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD903606A31F;
	Thu, 31 Dec 2026 09:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lfqS6Ntq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1854A1F000DA;
	Thu, 31 Dec 2026 09:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798711150;
	bh=b519+Oo1bssDzdWnYB8HSpxzRXmepRlfA5zrC3O1ou8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lfqS6Ntqmy4sheMQ+3JqxkLk4qMy237ZUxh8pswWBRkfevfsNlywm8TaXUu0yNwcI
	 rO8gZZLZl8AmgZEtkMu0M4lTrwwnPPYAdl9LOqXnKH493ANzEbMSa7mioxSHOqHzF8
	 fhpN6lfYntTBZsbQXjk/9bssw2iSry9voaTpCmHbrjE7tEG5AvieVP0Ysn+nddScVW
	 ddDsB7DdWKQVun/SnTqaXuIkk5Loemecq89dDNWLGUgxlyuksiR5LDtOOIPGLJ6i9d
	 rq2WBDmymmkRJkUsoH5L9sdPwR45v7J/37U9Zi40BZi8sbCxmR/iRm+nw1lCSPZ8cp
	 cRzPEAp0rRRTg==
Message-ID: <sashiko-outbox-293829@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/7] arm64: dts: qcom: pmk8850: Add ADC5 Gen4 peripheral
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jishnu Prakash" <jishnu.prakash@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-gen4_adc_dt-v1-2-0e0a9903e8cd@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
 <20261231-gen4_adc_dt-v1-2-0e0a9903e8cd@oss.qualcomm.com>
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
Date: Thu, 31 Dec 2026 09:59:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: undocumented qcom,spmi-adc5-gen4 compatible
  on pmk8850_vadc
--

commit bb4fc51bfac93d83ad867d8126fffbcc9291c2e0
Author: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>

arm64: dts: qcom: pmk8850: Add ADC5 Gen4 peripheral

This commit adds the ADC5 Gen4 peripheral node and four common channel
nodes to the PMK8850 devicetree source.

> diff --git a/arch/arm64/boot/dts/qcom/pmk8850.dtsi b/arch/arm64/boot/dts/=
qcom/pmk8850.dtsi
> index c7ba72fd48bc8..8e605c6028fd3 100644
> --- a/arch/arm64/boot/dts/qcom/pmk8850.dtsi
> +++ b/arch/arm64/boot/dts/qcom/pmk8850.dtsi

[ ... ]

> @@ -45,6 +46,41 @@ pmk8850_gpios: gpio@b800 {
>  			#interrupt-cells =3D <2>;
>  		};
> =20
> +		pmk8850_vadc: adc@9000 {
> +			compatible =3D "qcom,spmi-adc5-gen4";

[Severity: Medium]
Is the binding for "qcom,spmi-adc5-gen4" missing from this tree?

Documentation/devicetree/bindings/mfd/qcom,spmi-pmic.yaml only allows
qcom,spmi-adc5-gen3.yaml and the older ADC schemas for adc@ child nodes,
and no schema documents qcom,spmi-adc5-gen4.  This causes make dtbs_check
to fail for PMK8850-based boards.

There is also no driver matching qcom,spmi-adc5-gen4 in the tree
(drivers/iio/adc/qcom-spmi-adc5-gen3.c only matches qcom,spmi-adc5-gen3),
so pmk8850_vadc cannot probe.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-gen4_adc_d=
t-v1-0-0e0a9903e8cd@oss.qualcomm.com?part=3D2
