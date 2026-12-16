Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428385;
	b=usHS81dl5sEiTv2m1ck6G1y71vVjHj+R9d83DklKbNTCEXqiaG2GEOAbH+cZUiIkWPGU
	 Ix0IOAIATbl1skwPBAYR8NQ/NcoJoyW71enlFx/ADd9/dI1+I03Cs454ueUMOTGehgovU
	 E/aTb3HNR0y6kQMWNR6p+p/Q7TRmiw+P/CZrXllSYMNQ8KN/hflcedpXXj0+h4LvJiw+h
	 JGRcWuIYXIB9MVCtQDgsEFTue1GRKyXpGeGAvlH0OksI+t83JVJFAl9q7Ncqr3dvf46xt
	 v0aIEf9ZFTPTM1YjRHPeRPOiLBgt53LqzhHCCAlj50r6+Rj9Mt+wDw+Y6TOP6YP6S0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428385;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=srkTiHRnYzsIOtxldCcJplt6UASwiXv7MeDIi/wcZPc=;
	b=K6ItZQ9niuZba9OZGEvo9W4JXhnng82LeVAmQoKzq7s+1HWM88m6L3hh5HmegUmRwx8y
	 fJAijgUGz+VINMy7+2IZrV4MLTIclNQqWQ4CV5qCgeKvSN/tHk3WOiFTfjFczh8AIJadm
	 KaPOs1YQUMB2vvC+wsBixQu9UJFCkhtEMeKSXMQYdaiT/r/8mWVLrMsEhKAutQdCgzavx
	 /94E3s0oTP6VWDG2yfIOQhYJp5oZTq5UcyWhiTv7InSFdyHuzIKfW/ez0uVuR4Wl/1lTm
	 GovmGWQjlnxz6tqbKEvBzp6ONi1Zc/iEnbTbUi7lVYicy6uoRGY2Mrfounson/99yTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIq0qfSC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97713606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IIq0qfSC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F41321F00936;
	Wed, 16 Dec 2026 13:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797428385;
	bh=srkTiHRnYzsIOtxldCcJplt6UASwiXv7MeDIi/wcZPc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IIq0qfSCQ38YUtpCjMttIPe5hI7cdPtv0kgv1HwaXOoLdraNvMlwrpGG6FZNRQoEY
	 NJBxPm8Dc0Mxiie8wF7RMVRVwgtLCq2BD8O2vb0wrBjB//ehStJvOhYgmG+yWedg5k
	 O5AqMr7RQsQKuIuP/S9EKhPCm/yb+/Jtx55L4kdqTRXC6iJDnno9rsM/eyuE6MQpZg
	 yC1mZo8P4NvoiSdtgaQkDZHZ1nBNp8hGcWivKQk0hkH3DoxRgapClSPQ1P5eK5eEeI
	 jbfQUo+52p1275EPzbqnF0GaJ/1zLOe+Abtb2ed9qyglB2mv4d8usRWdiFeVLmtHAB
	 jq9nyi67uckWA==
Message-ID: <sashiko-outbox-273080@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] arm64: dts: qcom: glymur: Add SPEL node
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manaf Meethalavalappu Pallikunhi" <manaf.pallikunhi@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261216-qcom_spel_driver_upstream-v7-3-f278b31eb4ef@oss.qualcomm.com>
References: <20261216-qcom_spel_driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com>
 <20261216-qcom_spel_driver_upstream-v7-3-f278b31eb4ef@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 13:39:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: qcom: Mahua and Kalambo inherit 3-cluster Glymur
  SPEL node
--

commit d3fd4ee37cc6bf0b1b2674e07dd578f96f020955
Author: Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>

arm64: dts: qcom: glymur: Add SPEL node

This commit adds the power-limits@ef3b000 node with the qcom,glymur-spel
compatible to glymur.dtsi for the Qualcomm SPEL power monitoring and
limiting hardware.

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
Should power-limits@ef3b000 be exposed unchanged to Mahua and Kalambo?

mahua.dtsi includes glymur.dtsi via glymur-cob.dtsi and deletes CPU
cluster 2.  kalambo.dtsi includes mahua.dtsi, deletes CPU cluster 0, and
remaps cpu6-cpu11 to cluster0 in cpu-map.

spel_probe() registers all three Glymur cluster zones (cl0, cl1, cl2) for
qcom,glymur-spel, so Mahua exposes a nonexistent cl2 powercap zone.
Kalambo exposes nonexistent cl0 and cl2 zones and reports its only active
cluster under cl1 instead of cl0.

Adding a label to power-limits@ef3b000 in glymur.dtsi and either
disabling it on Mahua and Kalambo or overriding it with SoC-specific
compatibles matching their cluster topologies would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-qcom_spel_=
driver_upstream-v7-0-f278b31eb4ef@oss.qualcomm.com?part=3D3
