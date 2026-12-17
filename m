Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525865;
	b=XwFf2AYCBetE1a7mo5vcFGaOFJeX2kWzQfsG9LK+XL1RvqGuvmlWY9BF7Zh+7u+anYzN
	 jEzsutUifhEHnmPsrirnSjWLxA29EN+EMbPL1Ka2oz9l/i6CJMe2hq+hhzVL08JNzA2Zy
	 xGf4p9u2OIYMVGcDWTa42/RhR7BJLU8zJGg5KW+BUYCiSCh7Yf8zdzDN4SzBLohZD6YSR
	 x6fWqqFBVw3BjztKnE5ZnBLXE+YbQgIcd9/1AoQVHVlHeaqE3k/ThTOutB1lVzDvLi//t
	 IgEZ6OWAtj4ik+iF62NJ8QtL2QKuWFkJR0aXeQB7QCYP0yrqst4NPo9f2RNQyUerZ7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525865;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UkqNlt3eELKPsIrl9gfVCIZB2VVvWFEbT8sfvMcTXTk=;
	b=3MqYGYUcQpesNwIJql7fg+8IPBoXQFsLWVMSX/RaTEnDtpr+t/JqTNDdcT2TyYzyIbvQ
	 9YKexhrq7RiQQ8R+cv5FZFdY1auQGrwuV6vcqbdP7h/rDa/8QSuHXXWcScVV8uZvGhzCe
	 HMoYeNawfS77LzRcHnrKpBnridtFSEyPZZDTBJOH0/PIQgxI1E1xJ4RYPqqsIbT81IV6y
	 eDr5JK6EISgyCP81iCCD65YU3OvEPz8fqm1cfhMpMvFbh48KXjlnos6TDE5U9sCzQ7Qm4
	 UwVu99urt4B0HqF068Vh4jYEI0Oc7/09gPqyhpWfyUP6GbNyWNeiH/4ou/pWHJ4YZ8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewmOpE84;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171B9606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 16:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ewmOpE84
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F641F000DA;
	Thu, 17 Dec 2026 16:44:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525864;
	bh=UkqNlt3eELKPsIrl9gfVCIZB2VVvWFEbT8sfvMcTXTk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ewmOpE84cfOVsXHqETIwNDTwK3onDwWDHX4/PIE9U/BvWzL3n4kCQ2afRTZ2RlIJs
	 XZ31KfEqsTxYbPZgLD6h61hKfZWcfbpjCKas+jheq6/6Dq/ROVuBZtd2jUDsPh2N7u
	 Ssh0WUPfH8CglDWHtApbryQdKmM+G81TWkqLzOzjp1A93G1Zsuq4wxVngwBZ2HsXmx
	 Rvw2364ShWG7yEJA7VfadDjKl+Kj8GQvIOw5MIpgoQ+6lpV39JeFoS/Oj5HAKnd3ix
	 a3BurQ9jPwYq7X1l1tzkFCJw4rB09lZDCcgqX5L3+0ERAe+MP8eLG7UDBlP75FZ6gh
	 h6joYgAoeZ9SA==
Message-ID: <sashiko-outbox-275685@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/5] arm64: dts: qcom: shikra: Add soundwire and
 macro nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mohammad Rafi Shaik" <mohammad.rafi.shaik@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217-shikra_audio_dts-v6-1-d316a60a2e4e@oss.qualcomm.com>
References: <20261217-shikra_audio_dts-v6-0-d316a60a2e4e@oss.qualcomm.com>
 <20261217-shikra_audio_dts-v6-1-d316a60a2e4e@oss.qualcomm.com>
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
Date: Thu, 17 Dec 2026 16:44:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: qcom: shikra: swr0 and swr1 use deprecated
  din/dout-ports
--

commit 85ab2b5c9fdb01316aebeb956169ee456e3f1f9a
Author: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>

arm64: dts: qcom: shikra: Add soundwire and macro nodes

This commit adds the SoC-level SoundWire master (swr0, swr1) and LPASS
RX/VA macro nodes to shikra.dtsi, along with DMIC and SoundWire pinctrl
states.

> diff --git a/arch/arm64/boot/dts/qcom/shikra.dtsi b/arch/arm64/boot/dts/q=
com/shikra.dtsi
> index 6860db1756982..3e2d5467f4dee 100644
> --- a/arch/arm64/boot/dts/qcom/shikra.dtsi
> +++ b/arch/arm64/boot/dts/qcom/shikra.dtsi

[ ... ]

> @@ -4192,6 +4256,114 @@ qaif_cpu: audio@a000000 {

[ ... ]

> +		swr0: soundwire@a060000 {
> +			compatible =3D "qcom,shikra-soundwire";

[ ... ]

> +			qcom,din-ports =3D <0>;
> +			qcom,dout-ports =3D <5>;

[ ... ]

> +		swr1: soundwire@a080000 {
> +			compatible =3D "qcom,shikra-soundwire";

[ ... ]

> +			qcom,din-ports =3D <4>;
> +			qcom,dout-ports =3D <0>;

[Severity: Low]
Should qcom,din-ports and qcom,dout-ports be dropped from swr0 and swr1?

Both properties are marked deprecated in
Documentation/devicetree/bindings/soundwire/qcom,soundwire.yaml.
qcom_swrm_get_port_config() reads the port counts from SWRM_COMP_PARAMS
and only checks these properties for legacy DTBs, overriding the
hardware-reported values and logging an error if they differ.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-shikra_aud=
io_dts-v6-0-d316a60a2e4e@oss.qualcomm.com?part=3D1
