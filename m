Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872085;
	b=R4pxKMzOE38Oag74XraXO2Wg/RtFaKydomMx6CHsHaX7tNc4b/aVdtAeW3sOGPSBjL9e
	 T3s8RAC2bqvfOsz8wCBw3dAb1U2MOnmj8DTHIo5rAwLfEmlaVSTHfNq/Fa4KlGG/2VVj0
	 cIFttiU+DLj5fUhzks7/bd/wuz9GhsDnNEP30GICvIlIgy9tqlWp7PTDX5VgZegBuYdn+
	 hBxMB/J+5FW+ArOBa0NhNi6xl5kVvXAYMWUbT1NN9YM6q9hNxOG8QXTbZv71PU0/fuNrG
	 AXYuQqWi8JFjJ0CTaCdIexaAHPhhABC9HqOhh+EyONeYbE1CKr/lMLF+NFdK7ioqAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RcNPEWEsF3ubWj7SoAAvtTwncOxYuBoLtG7LFd5powM=;
	b=Pz30qaNwZCaKR8UotzTcfE9fD7AsR4ZgYrPE1fYta3/C9cZEg0cEhExeUSgPpbWwOe5H
	 uLY5PHySy+aUnB5e8pXqpF/V+73FnfNZMuBIGZ7LQWF0TIWXhXq9sfHueBFILt2Vmm6/Y
	 pA2uM2RsMTLwKfHFnVzTSydhjbd1AOifi45AeYOHN8pANRqs0W2qiYiKgsJF23FwpCfWv
	 snWW1a0BUtBYw63dkm8Ec3O6JMYXHBQ2Fjxd4x+Ei2gLqC0W2fr6rKH65jsSIq26ibIDw
	 cDStfPr9Ro0u42Krmu0Jb6m/h3k/LY6M9wADs4Ka6oxvd+yDxubD/H9ZN+712F2W84g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="dCNn7p/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B643B606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:08:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dCNn7p/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 321231F0092B;
	Thu, 10 Dec 2026 03:08:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872085;
	bh=RcNPEWEsF3ubWj7SoAAvtTwncOxYuBoLtG7LFd5powM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dCNn7p/TlT22SBDWZDJRPykb7oo7Mtkhz7QYKTPoBrcrl+cV2PzVTh1xDyOjeCtzB
	 VYtuqCrq6u/5O8+LbBE2VY4Drd9pg5qwcABZtegrqUNxfY9AQHR3ADmMV4gFRMV7l8
	 U1MOyNL9vTWcinGHxAQka/4GILFqz8SZ+DkL//tRMKZOokqaEV4TAOW5tN0HQkDVr7
	 rUFEt7UkJD0cNJVrucHIx5L5yXXMtb1Pf8YlRQoNeE+1aONGfXXUOs1L+sbBGvKb81
	 9hH4RYOx35a4X/HT4+3Tbf4zXErXt+adYJdnFiiD/ho5PljrtyGardBA9an6v+wzhb
	 OmXzWxX8Vzi9g==
Message-ID: <sashiko-outbox-260045@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Devon Openheim" <devopenm@proton.me>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261210-b4-montana-dts-v1-2-8a6069e1070b@proton.me>
References: <20261210-b4-montana-dts-v1-0-8a6069e1070b@proton.me>
 <20261210-b4-montana-dts-v1-2-8a6069e1070b@proton.me>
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
Date: Thu, 10 Dec 2026 03:08:04 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] arm64: dts: qcom: unresolvable stdout-path framebuffer0 in
  chosen node
- [Low] arm64: dts: qcom: deprecated non-generic node name
  vph-pwr-regulator
--

commit d641b2060bf0e99811ef4778b9ee438b111627c7
Author: Devon Openheim <devopenm@proton.me>

arm64: dts: qcom: Add Motorola Moto G5S (montana)

This commit adds a minimal devicetree for the Motorola Moto G5S (montana)
based on MSM8937, enabling PM8937 regulators, eMMC, microSD, USB, WCNSS,
NFC, touchscreen, proximity/light sensor and volume keys.

> diff --git a/arch/arm64/boot/dts/qcom/msm8937-motorola-montana.dts b/arch=
/arm64/boot/dts/qcom/msm8937-motorola-montana.dts
> new file mode 100644
> index 0000000000000..92bbf32fb94ce
> --- /dev/null
> +++ b/arch/arm64/boot/dts/qcom/msm8937-motorola-montana.dts

[ ... ]

> +	aliases {
> +		mmc0 =3D &sdhc_1;
> +		mmc1 =3D &sdhc_2;
> +	};
> +
> +	chosen {
> +		#address-cells =3D <2>;
> +		#size-cells =3D <2>;
> +		ranges;
> +
> +		stdout-path =3D "framebuffer0";
> +
> +		framebuffer0: framebuffer@90001000 {

[Severity: Low]
Can stdout-path =3D "framebuffer0" resolve at boot?

Since it does not start with '/', of_find_node_opts_by_path() looks it up
in /aliases, where framebuffer0 is not defined (it is only a DTS label).
of_stdout remains NULL and earlycon logs a not-found warning when enabled
without explicit parameters.

Using stdout-path =3D &framebuffer0; lets dtc expand it to the full node
path, or stdout-path can be omitted if it is not needed.

[ ... ]

> +	vph_pwr: vph-pwr-regulator {
> +		compatible =3D "regulator-fixed";

[Severity: Low]
Should vph-pwr-regulator be renamed to regulator-vph-pwr?

Documentation/devicetree/bindings/regulator/fixed-regulator.yaml marks
node names outside the generic regulator-* pattern as deprecated, and
vdda_touch_vreg above already uses the preferred regulator-vdda-touch
naming.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210-b4-montana=
-dts-v1-0-8a6069e1070b@proton.me?part=3D2
