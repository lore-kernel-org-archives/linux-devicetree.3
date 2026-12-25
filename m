Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212439;
	b=cBi1Uu5X33vLmtx1WuNXsN8FHTyl24GP63Py8hBP+PAwlfo5lZxvki0Oe5dWhUq00Lf3
	 F940rO55NaX8WcmtJuXrHcAL6zpR0Veevp3MY+vwutmbiypvfdr/O7+BwuBf/R5uoLMw6
	 RglnLqNAyzzqOxBJsHnsbFfLkxMY2gI93cfAGJn38AxmPS5crF184zCl13lx/mU8mgiGh
	 mxwAkCqruRjXcDDxUk+OWmfGSGLClRpEWYoa5PvkBwiTU0YeacEaPcyU64gRH5we3YNNJ
	 G4X97RkHYjqEVsztlH7n/MpjdbltH7Mb5AA/UxYsrB2mCy20NuOUTsU0nlpUteOEqRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212439;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ook9v5m2DXTc7sU4MZT3o8j29Gh+1x5Ld6BzTVvA9a8=;
	b=TeAJ1G8UcGEkI/QBow/+VYZgrmkjjDa0lWvGWrgaKRVdUtKXYdGyxIsnpSKaQlwRI2tO
	 oOKbCgMFfXNjdqJAQS3W/9BX8KjgwyI+UAA2y/ixaO14O18o1AilmSvfvNdDhAZGqT3Kc
	 0rSmdBrWjasH7Y61CwobzVv/ceQGIBRAILtjAqSchdmjcNZRiqVEX1CPb6p+ikOuJw/Sr
	 FFhE7EA8bvWL4QM0HRXwC2pkuz8yuCLAI6dG3rEC4i80NIBYd2+d5HDw3AvHBboY6UmKg
	 TC59CtCFHv71GB/86QGO2IjgeXHpyYWzBEPy9YlIZUgAwTkDWZpgMDhhnuhwv2oOcxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="cZv/MoZO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7251D606A31A;
	Fri, 25 Dec 2026 15:27:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZv/MoZO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE4241F000D9;
	Fri, 25 Dec 2026 15:27:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798212439;
	bh=Ook9v5m2DXTc7sU4MZT3o8j29Gh+1x5Ld6BzTVvA9a8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cZv/MoZOapmNV04SVhhYKhgO4RzuHEpyb3inGIV8ZBuB8ZvV+BnQnMz0XpxrBETk1
	 Ph7Bpo9bTGSBuwuc1eSRk7zDIbWstnmHKahmf+8eIbffBthRMgSR6dAhJRKIRV8wUe
	 cAWs2jx1B7EgLCCkURRhEXe/yM1bgbc8m65lwl0tW5aUD6RI+esN5C7tPYo0ovkGqR
	 h7dMjcsLW0Rcr4LhwoTM2zlcED2YYq71OQp/uNC4hvic2kf5iZegEKXk902VAnsTeH
	 QJn7djlGJpmnYMU6xLHpoJiudtB56mRw/EsGXQYyB3raZZzO8Ic/Moy1iTzMmI64xt
	 R1lFPs+MgrI5A==
Message-ID: <sashiko-outbox-288327@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261225-qca6595-bt-support-v6-1-873611105267@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v6-0-873611105267@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v6-1-873611105267@oss.qualcomm.com>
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
Date: Fri, 25 Dec 2026 15:27:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: bluetooth: qcom,qca6595-bt omits chip power,
  clocks, and GPIOs
--

commit dea1ea606e92f1f5a5917c64198c74eb3f4e274b
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

Bluetooth: dt-bindings: add qcom,qca6595-bt

This commit adds a Device Tree binding schema for the Qualcomm QCA6595
Bluetooth controller, defining only the qcom,qca6595-bt compatible string
with an example static serial child node.

> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595=
-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.=
yaml
> new file mode 100644
> index 0000000000000..c301afa7f0d83
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
> @@ -0,0 +1,41 @@

[ ... ]

> +description:
> +  Qualcomm QCA6595 (Genoa) is a UART-based Bluetooth controller in M.2
> +  Key-E form factor. The module draws power from the M.2 Key-E connector
> +  and contains all necessary voltage regulators on-board, requiring no
> +  regulator supplies or enable GPIOs in the Device Tree.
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
> +
> +examples:
> +  - |
> +    serial {
> +        bluetooth {
> +            compatible =3D "qcom,qca6595-bt";
> +            max-speed =3D <3000000>;
> +        };
> +    };

[Severity: Medium]
As reported by Krzysztof Kozlowski on v5 [1], should this binding describe
the QCA6595 chip's regulator supplies, clocks, and enable GPIOs instead of
assuming an M.2 Key-E module?

With only compatible in properties and required and unevaluatedProperties
set to false, any board DTS wiring QCA6595 outside an M.2 slot cannot
specify its regulators, clock, or enable-gpios without failing dtbs_check.
Required properties also cannot be added later without breaking DT ABI.

Sibling Qualcomm Bluetooth chips instantiated by pwrseq-pcie-m2
(qcom,qca2066-bt, qcom,wcn6855-bt, and qcom,wcn7850-bt) all document their
chip-level supplies, clocks, or enable GPIOs in their schemas.

In addition, the static bluetooth child node under serial in examples
conflicts with an M.2 Key-E setup, where an existing serdev child causes
pwrseq_pcie_m2_create_serdev_one() to skip dynamic serdev creation.

On a non-M.2 path, commit "Bluetooth: qca: add QCA6595 support" probes a
static qcom,qca6595-bt node via the default branch of qca_serdev_probe()
and looks up enable-gpios and clocks, both of which this schema rejects.

[1] https://lore.kernel.org/r/20261225-sweet-therapeutic-dove-2edac7@quoll

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-qca6595-bt=
-support-v6-0-873611105267@oss.qualcomm.com?part=3D1
