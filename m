Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797381589;
	b=QrP6X9L8pkV7Nw6e166J+xCzqwE6brP3dvGbV5w/inmlqMXyAL0nVkcXsRVDxa+NAoPM
	 /XHg+U6cqZNQhqGPCR83F+tMr2J/cQIyjnH1rRoNDugrORi7OCp+nTnGQ7m5BMV40mNUM
	 Dg94jEHSPmAlF/29R64deVYy2GDNHZhgl17BxPC6pNQ4rzO1fDbgo8KSoiNfrfYuhD4fd
	 7r/aZJoHxGGGPCkgbfhGnEWJb94GZL0uZhL4KQLg8Q3Y4pw4wIsCYVbylB9qb/c8TRyvY
	 x4TmxNZDEmaEbISUygiakr8lH2zKRT60U9bXEu+m/0sNxjzE7nEJhgKQlSKJ8FIJqWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797381589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lvb260tiuPuMCf1jcttIEf1eFvSdJisYVxzFnvFDagg=;
	b=18i9O02JUqerydDKoQfumS9yjKtB8lrzyOV0YluUfscCb9fscvcYWErrBdUXW2nNxBWl
	 KpBuz42is9lwuEQMWl4NSus9aqhs54ap9CL0w4W/TBeemncBJUNX4m2heN8wRuUdKni4L
	 /8sj11m2d3DLfALIiQVO+wYacfKADQnZYJVWHWbhD7+zDnY4sk0/nFfnLcNAerTpbkOxp
	 ad7GA15L286z/ima2NAWQckwkykT98Hc49SxtWkVMND7hRGKEMb9/byAH4R4mx8OXsUkP
	 7NWqzQjXbnmSVh94MjT8vrkkbEnow6spg5/mKTlmUdmp8el4QfWpDsQHSa5rP8adjZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbWmchzM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ACD4606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbWmchzM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 519A21F00936;
	Wed, 16 Dec 2026 00:39:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797381588;
	bh=lvb260tiuPuMCf1jcttIEf1eFvSdJisYVxzFnvFDagg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LbWmchzMmZzctcJHGsljzx3JozDCE4vyqePAn31HX99XcMXOTTBijZlhV8BZ+gW4M
	 lEg7YvUfmtb48iH88WKM2inf6DqLJkQ4myz0M6gsFF7R14rZReqkcm5xL+KVv1YEvZ
	 hXZNkZmBwKBJG7+q2SiwbAgI06gfGCe2ziJocvtqGzYaDrotZP/6EJemuIFz+I3/48
	 ywgeYjjdD31H+z/QEJ/HijPYvWONyHJGTCS9dt7buz8aRsjUbKhMpie+Jja4vl+D1B
	 3m2XQVqrkFeJtE6zFQCwQW7wNnFAOEIq26BuKTbQBWiIGkvZ4+uax73sYaYkQwgA4E
	 UxWaz1n9LP+RQ==
Message-ID: <sashiko-outbox-271721@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 04/18] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 the MSM8974 reset and supply
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
 <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>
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
Date: Wed, 16 Dec 2026 00:39:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: forbids resets on
  IPQ806x
--

commit 9b81341bcfdd5585298dfdcf7b161f6dd438abb5
Author: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add the MSM8974 reset and supply

This commit adds the resets and vdda1p8-supply properties to the
qcom,ipq806x-usb-phy-ss binding, making them required for
qcom,msm8974-usb-phy-ss and disallowed for qcom,ipq806x-usb-phy-ss.

> diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-s=
s.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
> index 67f86521c5806..d535f36010ab5 100644
> --- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
> +++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml

[ ... ]

> @@ -61,6 +67,20 @@ required:
>    - clocks
>    - clock-names
> =20
> +allOf:
> +  - if:
> +      properties:
> +        compatible:
> +          const: qcom,msm8974-usb-phy-ss
> +    then:
> +      required:
> +        - resets
> +        - vdda1p8-supply
> +    else:
> +      properties:
> +        resets: false
> +        vdda1p8-supply: false

[Severity: Low]
Should resets really be disallowed for qcom,ipq806x-usb-phy-ss?

The IPQ806x GCC exposes dedicated USB30 PHY reset lines (USB30_0_PHY_RESET
and USB30_1_PHY_RESET in drivers/clk/qcom/gcc-ipq806x.c and
include/dt-bindings/reset/qcom,gcc-ipq806x.h).  Forbidding resets here
rejects any IPQ806x DT node that describes its PHY reset line.

Dropping resets: false from the else branch leaves resets optional for
qcom,ipq806x-usb-phy-ss, preserving backwards compatibility with existing
DTBs while allowing IPQ806x DTS files to describe the reset.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-msm8974-us=
b3-v3-0-22f424155c58@oss.qualcomm.com?part=3D4
