Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105211;
	b=V/WExZPokduOt3yg45GMl0b7axtthBPf1GBWnzlybfJzvj6O6tQCEA6+VeoyR/Sa45Gx
	 eVAYuRG5IPraUbf6HruD5tY0Hu6fS8Jihq6RMJvD9kOV9pYhCbCl2+ycOm2qPdbw6rV0m
	 G5CKYhoy+UZgLgMpQdQZp6smDQupq3/eJfIFV/DnahhqZ6l0Z9vL5q8rD1ZfIjDVUDuvH
	 abus19W+Wa3ywzWIuL+2Ie/dLM5s7A/rV8XnR58Q43bdj2djtTauSUH4TALc+gO0GwBwX
	 y9D4oOhveCvCtA4bFX2hE8qMrgu0I/hRUehTPBkhOousYxbtT5vCPjEESDrpZ44KKOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105211;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=N1G7ozDEIwPQaHzL8j5+wL7I5wTWfdQI6poFIcThFAM=;
	b=X2cNslHvX3iwZfKjej0pR4LTmsEOCuH6M3MAnruy6Hw5eHeFolks/eVyg/aCtw8z59G+
	 AFrw6TgpJWSpq9gcqzg9NNRGOcdXs5zsjVqnQmnLrRxsL0tHnDI/4w3W6Oqb8TKQ6hkdW
	 X5kBVeIaxhm2ZQ9ozSnby1dJLO4xhAg1tq8TxNvEvN4wOuWwqDuGhA9Rfdc0F7vbauuKo
	 w5c+2FdLbe3AX7Yd4jKVeJhF6f1vM88s+7bXi+tQwVsWxthpZg0E7yQHYfLDz/f4mhlyX
	 an5AktuVCPP2etUhYyrq+oZUNJTV2pTUN1g/Os4EUjBsn8fNQ85Cd6tci1ir4cKrqPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9+B0Fsj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B273A606A31A;
	Thu, 24 Dec 2026 09:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S9+B0Fsj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F0201F000D9;
	Thu, 24 Dec 2026 09:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798105211;
	bh=N1G7ozDEIwPQaHzL8j5+wL7I5wTWfdQI6poFIcThFAM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S9+B0FsjZLoLj18HU1OeZtHGebRarHS4Kmhja30JGFrg+DoIpr7a5Pwblmzvjz2Nz
	 BsmfMIFgQYn8pyF7Qg6YS1j+LuZNX6iCiul3VPg9f/qPkL5tnc1oFMRIUg/E4ECkVH
	 YVg3fO1NiwSosivUb37l292EfLDNMfjTm//mHcfjHfsDVPdDLVYVpj/2rtStufe2J1
	 OTz1LD/4PhFHYyi8UwZl69drm6Nypo71LUaZRHtEz+IrVekmdFytHARm8YEDXNjEFu
	 YRQ80AHp7HL4UxnYy0ElHuXhHvrKoPiKxezfMrtpEdIx4LH5QGCNGnEZTs+Klk+6Yt
	 cgqcgcbZAnO8A==
Message-ID: <sashiko-outbox-287146@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] dt-bindings: bluetooth: add qcom,qca6595-bt
Reply-To: sashiko-reviews@lists.linux.dev
To: "Junlin Zhang" <junlin.zhang@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261224-qca6595-bt-support-v4-1-a83e8662037d@oss.qualcomm.com>
References: <20261224-qca6595-bt-support-v4-0-a83e8662037d@oss.qualcomm.com>
 <20261224-qca6595-bt-support-v4-1-a83e8662037d@oss.qualcomm.com>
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
Date: Thu, 24 Dec 2026 09:40:11 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: bluetooth: qcom,qca6595-bt omits chip supplies,
  clocks, and GPIOs
--

commit 77601b5c1cccaf8b2991d3646a64df23bc2636a6
Author: Junlin Zhang <junlin.zhang@oss.qualcomm.com>

dt-bindings: bluetooth: add qcom,qca6595-bt

This commit adds the Device Tree binding schema for the Qualcomm QCA6595
Bluetooth controller, defining only the compatible property and
referencing the common Bluetooth and serial peripheral schemas.

> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595=
-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.=
yaml
> new file mode 100644
> index 0000000000000..67b0f247a7ab8
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,qca6595-bt.yaml
> @@ -0,0 +1,40 @@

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
Should this binding describe QCA6595's chip-level supplies, clocks, and
enable GPIOs rather than assuming an M.2 Key-E connector?

Because the schema omits those properties and sets
unevaluatedProperties: false, a board DTS wiring QCA6595 directly cannot
describe its rails, sleep clock, or enable GPIO without failing
dtbs_check, and adding required properties later would break DT ABI.

On M.2 Key-E boards, the static DTS only links the UART via an OF graph
endpoint while pwrseq_pcie_m2_create_bt_node() creates the bluetooth node
at runtime.  Sibling chips handled by pwrseq-pcie-m2 (qcom,qca2066-bt,
qcom,wcn6855-bt, qcom,wcn7850-bt) still document their chip resources.

The example shows a static bluetooth child under serial, matching neither
an M.2 OF graph nor a complete directly-wired QCA6595.  In commit
"Bluetooth: qca: add QCA6595 support", probing such a node without M.2
pwrseq requests enable-gpios and clocks in qca_serdev_probe().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-qca6595-bt=
-support-v4-0-a83e8662037d@oss.qualcomm.com?part=3D1
