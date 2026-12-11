Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999227;
	b=XBP6FCxCZ6zxJ/u6Pb3tf3NRSRfMSpU6o/PnZQT3dOufkLf3mQ1ikp4Q1Eu8BvmI9800
	 De0x2Aqk30O0tDabUhjJredCrCUkq//sGUN4i3Erjknht5joXlW4TAZIhsyKC/9HjGbpK
	 1V87HtSj951uOtr9VGmed45uUzX5ZEYB9KkO8nevxxQV6EEoQ6iaBGIhXCynrqxyKQrAY
	 NpKM6c1Ey/hq9JAmaMXtKpZ4RzKSwV2XGKmT687cPVHzZzRFYvpAaKpBfvrWF2ps4llVJ
	 bBxdVSMKruNobRzwSMKJkrik5Hax2r5D7Y9zJsbBCeYrOVywyCaG/WLJzhzM6RbGpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aLBZ8lHvEMu5HjaZ7gSPOXElyTS6GbJGXsYQVdNB4Ls=;
	b=2/ud6vhzcF1q0W6PUhdEA6MP0kMEFLsc/xkyehSLMosO8pvQjAs5g/0T2x1Wkr75qCHl
	 bhc1kHFurBng/DVaai8aHjvd41bc1dC7zyGZ3COVKb+3+Rc03DLySaFP4fbAlcRqPHYsA
	 d6wLStTsAQWN3JeQDLxBdNQhXbuGF33UsuqBJijgmK5/THSgIVWsqn97APe/1PSqPvMOY
	 QR6WV0U2Fv7Nwp1YS3+i2StJJn5hcwiNP0ggSSY1w3lFqi6c47EqK8xdqGoQZfH5PX0rj
	 ElY9ZHfnjGweI5Qa/9YGMwfT1GvKeUR/WyRFR+fd4q/+sjYgGZ9/9rJZtrz2kAguk0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Aita/ZRQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BAB606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aita/ZRQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A621F01563;
	Fri, 11 Dec 2026 14:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796999227;
	bh=aLBZ8lHvEMu5HjaZ7gSPOXElyTS6GbJGXsYQVdNB4Ls=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aita/ZRQEDVnszQki1O5yS63d1ykmkkhfNuDTYCYZgFAM5WdPRMURImAkusmSl44O
	 q3HZ1AR60YxKfazROgGmIumcS6nV/ZQoVqxR4IWlGhxoZHtqSpvaPYJaypEdPOn4eg
	 Vk22Ri8D6/CHSMci/x7DH044bxm3VBjwfitmcfAZE66MCt4MqiLwjkukdfK7twqR2Z
	 bJ2EQkSHjIszhnE48cuAjltujqTtFtX7ZbTMZOgZUTS6jYAHzU4RIJZxPnCyOW8qy/
	 MwLQsAkeMzArVyMB9dt0OmmIb6wHgpC5yXcWl7BUJvZpeHE0bHz68BieQn2tNeXg70
	 wM9S6p/mHGxXg==
Message-ID: <sashiko-outbox-263678@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: glymur: Add SPEL node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manaf Meethalavalappu Pallikunhi" <manaf.pallikunhi@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
References: <20261211-qcom_spel_driver_upstream-v5-0-0224cd457550@oss.qualcomm.com>
 <20261211-qcom_spel_driver_upstream-v5-3-0224cd457550@oss.qualcomm.com>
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
Date: Fri, 11 Dec 2026 14:27:04 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: Mahua and Kalambo inherit Glymur 3-cluster
  SPEL node
--

commit 8dd95c1322ba2ad26ae5324fb4c2c608447a4176
Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

arm64: dts: qcom: glymur: Add SPEL node

This commit adds the power-limits@ef3b000 device tree node for Qualcomm
SoC Power and Electrical Limits (SPEL) to glymur.dtsi so the qcom_spel
driver can bind to it.

> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/q=
com/glymur.dtsi
> index 9cb7506656fba..a4dfa01e55f0f 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -6302,6 +6302,16 @@ spmi_bus2: spmi@c448000 {
>  			};
>  		};
> =20
> +		power-limits@ef3b000 {
> +			compatible =3D "qcom,glymur-spel";
> +			reg =3D <0x0 0x0ef3b000 0x0 0x1000>,
> +			      <0x0 0x0ef3d000 0x0 0x1000>,
> +			      <0x0 0x0ef3e000 0x0 0x1000>;
> +			reg-names =3D "config",
> +				    "constraints",
> +				    "nodes";
> +		};

[Severity: Medium]
Does adding this enabled qcom,glymur-spel node expose nonexistent CPU
cluster powercap zones on Mahua and Kalambo?

mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and removes CPU
cluster 2, while kalambo.dtsi includes mahua.dtsi, removes CPU cluster 0,
and remaps cpu6-cpu11 to cluster0.  Neither deletes, disables, or
overrides power-limits@ef3b000.

In drivers/powercap/qcom/spel.c, spel_probe() binds qcom,glymur-spel and
unconditionally registers cl0, cl1, and cl2 from
glymur_spel_hierarchy_nodes[].  On Mahua and Kalambo this exposes zones
for absent clusters and risks invalid MMIO accesses if SPEL differs.

Adding a label to this node and disabling or deleting it in mahua.dtsi
(which also covers kalambo.dtsi) until SoC-specific compatibles and
hierarchies are defined would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-qcom_spel_=
driver_upstream-v5-0-0224cd457550@oss.qualcomm.com?part=3D3
