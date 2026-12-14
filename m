Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246463;
	b=1x0vktMibYmaBMcMnqsIO2eBpPOxB5/qh8oiaG88h0my6qPbuxw4g90iDNGWVpRQkC+D
	 e2Ike6CSEXbF/ko1Y84OTU/oHwEoq6U3+nhUHFBadqkR/F+hdZU7FBSK81uqo5OGPRILZ
	 1HmqE/aVLxT53bNmS02OFgGOcSV6ILmJkMuu1pxHMp57xzm7Fy8/CuGcTmxJAsk9FqLxr
	 /5ytcUOTOL1rFqHSVx5Z2yAbK4X8kuX/TNSXtdzcE5dgJ6vCcmvri5nyndUraChQpEsla
	 9ckAXTeOcWwpQnvJBRKCwqn2t6qq8g/1tf9k9XM2ZdrjpVRHISFkI6XrT28NRnuihcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/iQmPp8tXSGSUklUPzdF4i5R0MikRl5H0QnasN/KOTY=;
	b=NzeGZHIUj8bJDdcVkufy7RtmO3BxtVLs7ZYVqEx7JlwiZAxSd60zVbflyTX0RmXt3BZr
	 HAO63otML/HO/05z0JeJkJzlHhIvsGjzUP7gMFM5Vh0ZacbOFByZd+FQI5dIwRP5jTG+U
	 VHu9o4lmJ5DkSYc5HOoVMl1ooTunioZY1Apg0AnwNh780gI0fGVxVmPwS8LUlBN1JkE3p
	 aO9bXESUfoHMFHP/8ADPtzYNxlvKBZcQIS3Fq0/U+GVhawCB58GDdGloNj+AulTQtkEWf
	 yl92lNv1tliaHYLmeyHdIHm72pPMCTEPUtHrj+4kMMpjG1sPBhiEGI/QzzhqlfLxDCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKo2rgkO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8D3606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 11:07:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKo2rgkO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AAB11F00936;
	Mon, 14 Dec 2026 11:07:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246463;
	bh=/iQmPp8tXSGSUklUPzdF4i5R0MikRl5H0QnasN/KOTY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mKo2rgkOZTN0H2kuO3vu5+wk0TYJDG/Fp1uvjA++8DjkxKsCkv0ebGi/iUbnDDO5V
	 QWsvmsQuGGF9LZbQsGZz3fsjbr+19ibLrIcHYn7lrBpIYGbd12JOYwNi+UiDBH7ASM
	 +bFHddDSQmDX/ewInZcvL9FmH+cL/9iot21kNoZy7pjcJvdSr58BaLr/S1R99YiVqS
	 6B95M2MKRiNx/7hovnSOw1KUROLPYJXtzCEIakt1Wy2Ww+ks1sr06qkWCQNiCHQDK+
	 ryPNYM4fvUByKeU/vd2mKutaPZYF2NiDkXQhFOumc6N/QQQg5dRG7mDFFjx6Fqg8eU
	 DCHQJmIRjffSA==
Message-ID: <sashiko-outbox-268384@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v25 6/8] dt-bindings: arm: add an interrupt property for
 Coresight CTCU
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jie Gan" <jie.gan@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-6-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
 <20261214-enable-byte-cntr-for-ctcu-v25-6-3b2a3b132149@oss.qualcomm.com>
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
Date: Mon, 14 Dec 2026 11:07:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: arm: qcom,coresight-ctcu missing minItems: 1 on
  interrupts
--

commit a9c144ad3d219185c326463d2a4429fe572fef53
Author: Jie Gan <jie.gan@oss.qualcomm.com>

dt-bindings: arm: add an interrupt property for Coresight CTCU

This commit adds an optional interrupts property to the Qualcomm CoreSight
CTCU device tree binding for ETR byte-counter threshold interrupts.

> diff --git a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.ya=
ml b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
> index 335a8e1a5a9eb..decb404e2ab10 100644
> --- a/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
> +++ b/Documentation/devicetree/bindings/arm/qcom,coresight-ctcu.yaml
> @@ -49,6 +49,11 @@ properties:
>      items:
>        - const: apb
> =20
> +  interrupts:
> +    items:
> +      - description: Interrupt for the ETR device connected to in-port0.
> +      - description: Interrupt for the ETR device connected to in-port1.

[Severity: Low]
Should interrupts specify minItems: 1?

Without minItems: 1, dtschema requires exactly two entries whenever
interrupts is present, which will fail dtbs_check for single-ETR CTCU
nodes.  This binding supports single-port hardware such as
qcom,shikra-ctcu in arch/arm64/boot/dts/qcom/shikra.dtsi, which only
connects one ETR to in-ports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-enable-byt=
e-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com?part=3D6
