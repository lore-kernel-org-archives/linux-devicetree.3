Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100764;
	b=yb0y8yv8Goxy/DonLgL1O0ybAewVL0e/euYTMRm+QPH4wI3xKPPv6TsiG66gGkKngZWT
	 nNrvQMIcq6wNDAiByui5ycqVYErtNO3rJ/JmwYsYkn+fYpTmzurrwnpcuCIsI7MFi+OpH
	 aBHmkO0SXYhw5dwLeqVcWf60zoXJcd1fvwXjUg5l+mhAdx5FeUFxsegyEA0RPJXpv4ehD
	 rE0p/Ytea/bPOmLt2ASSdTIJLR+OsP0VUzZtFJDxXPU+EWi3/3dpJGGCT+DUR4e+NbOyL
	 RQaXJuD6SyxiBkk6bazkVB5uVa96xRraQhKeSbTqQrgTuEb00G6jxbh1gt5TfS1dz8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wYqvSIfavCWJJGtxVDYdKDJou1qdyQBTJPnt6lvkvJY=;
	b=TQQZQ9thpBSOEh3Gu8O/6hR8ZpcwEEJV+sCvQI+y2ZVhIcr7CiMuiqBLfJrSdI+XvUle
	 ppGU2yLE3nRzjATMWYPdJtMe1SlTj+Ch26iQMZBls5R8fgYYAG73OSKuczbhKwulRJGSO
	 O19eKU+ackMxwh4qSt5zbWt4akO1s8UAM/l1v52Bd0/mQFYNbRL6r7D7IIlZs6lTXPQEF
	 aCR2D41dbvA1LTuqRBPJmkofGjj/fsvVw4DBQKTdFwTAiqk48nXJPM+DZ0I5SB8i8MbCa
	 FFF5GqUaCnIGwzfjUGGEvweu1WhUKSLH4poUJ2YBPBBLJagyfeOQhlL00PMJW/fj7xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRdoF06O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38FC0606A31A;
	Thu, 24 Dec 2026 08:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DRdoF06O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C8951F000D9;
	Thu, 24 Dec 2026 08:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798100763;
	bh=wYqvSIfavCWJJGtxVDYdKDJou1qdyQBTJPnt6lvkvJY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DRdoF06OQj9dM+a3d8+E8QmHH64Ez6UpTvnjkTm452jGw3aNJf7uWph4bmErIDFW4
	 /ErgS3ZV1CQpkGCc1+zAafFjgl/ZW85uNSM7RAZaFW2g1agjJJf16IiR/n65NVcxJf
	 ph5spwb+oxMd43N6bZGtgRlPjxpfChWSLhG+5jW1a0RKm5YKix5dORxm9c36LlRIrW
	 XrOieX3ISQYwNXqXEt1PSopgw0ipsTJezkVQxpoThH89ESYJQETYfAyoNb+H+yHL3Z
	 bNJfOawEdyCaF6iYwueQnCgSgCyqpyqrI7K8dRODvqUlf6Qk5K4b9FkqVNxxZmSeRW
	 hFmtZZQh8YSYw==
Message-ID: <sashiko-outbox-287061@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-qca6595-bt-support-v3-1-49834b21deec@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v3-0-49834b21deec@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v3-1-49834b21deec@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 08:26:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: bluetooth: qcom,qca6595-bt omits chip supplies,
  clocks, and GPIOs
--

commit 714b81e45dbfb98e241e3569345612666b611053
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

dt-bindings: bluetooth: add qcom,qca6595-bt

This commit adds the Device Tree binding schema for the Qualcomm QCA6595
(Genoa) UART-based Bluetooth controller.

> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595=
-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.=
yaml
> new file mode 100644
> index 0000000000000..ee06a53ea26ee
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml

[ ... ]

> +description:
> +  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
> +  Key-E form factor. Power sequencing is managed by the M.2 connector;
> +  no regulator supplies or enable GPIOs are needed in the Device Tree.
> +
> +properties:
> +  compatible:
> +    enum:
> +      - qcom,qca6595-bt
> +
> +required:
> +  - compatible
> +
> +allOf:
> +  - $ref: bluetooth-controller.yaml#
> +  - $ref: qcom,bluetooth-common.yaml
> +  - $ref: /schemas/serial/serial-peripheral-props.yaml#
> +
> +unevaluatedProperties: false

[Severity: Medium]
Should this binding describe the QCA6595 chip-level supplies, clocks, and
enable GPIOs instead of tying the schema to an M.2 Key-E connector?

With unevaluatedProperties set to false and only compatible listed, any boa=
rd
integrating QCA6595 outside an M.2 Key-E slot cannot describe its regulator=
s,
sleep clock, or enable GPIO without failing dtbs_check, and required hardwa=
re
properties cannot be added later without breaking DT ABI compatibility.

Sibling Qualcomm chips enumerated via pwrseq-pcie-m2 (qcom,qca2066-bt,
qcom,wcn6855-bt, and qcom,wcn7850-bt) still document their chip-level
supplies, clocks, or GPIOs in their schemas.

In commit "Bluetooth: qca: add QCA6595 support", qca_serdev_probe() also
falls into the default branch when probed without an M.2 pwrseq handle and
looks up enable-gpios and clocks, both of which this schema rejects.

Documenting the chip's supplies, clocks, and GPIOs while keeping only
compatible in required (as nxp,88w8987-bt.yaml does) allows both M.2-managed
and directly wired boards to validate.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-bt=
-support-v3-0-49834b21deec@oss.qualcomm.com?part=3D1
