Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796716497;
	b=5rIj1Hxz2CNqJCRL0KeYrBNArJtCif1BK2ioZqwuagfI2/FVxoqWs1XxlYY8XapUZ6Kx
	 slhGkv0KTns88bBDlda1ySxsADD24i6FQU9IMozcIq/H6I4EX61GmQ4rE2N6R+HWUk/pc
	 dpYegnntimFiAdssWER/y158tnW3Mkveztm4RGnRu875Uw1CbrGBZ95RU8R3ERa7FYXx5
	 7No1hnqBrkq4xKKzuoB5WCPCRcene6Vgt6c54qf2r7+IXiYC+FWiIpNmeuov27CB52ODZ
	 vujsOSmLQs3IHg0v/g93SiX61omqnKMD+WAAPDHr7XoVim8CGXxLWyFukTjsVvZf3Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716497;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=NVBz0qEVhBcZWOmN3KHc9z4oBIaupr+NeeKFdu8G4NA=;
	b=W1K2i7akSD+W/C/trPEHEYibTG7MkG926wSPyX2y5F0l4neovXH8/XPYfQYpPZtXDbXK
	 Wk9Ebg5t7gwhTzfG9KSh2JxCQ/IcnOCs0Nkc3Pw38RLe3W7lxe7mNXuEGdJXEfEupBVPK
	 /5r4j3cec6WDUiG4HosQtcVp3GadCBzAgXmHI/jycpeSVmMQ1weGYx+0Z9ca9XS3qygXV
	 cdaTGwT9BqrUOvTJq8Tj5HSU3XHpFUv2MwyTBbWP8pyn9l+dq/2DTZolM2NQoCAlwlP0i
	 hBW28HNca/uJbszMA7MmIQrpcrNwSGRb2JJGxASriqY9p78RABxHcEWJRG4V0o9AdIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyoEoLlT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF0E606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 07:54:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nyoEoLlT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C0EF1F0092B;
	Tue,  8 Dec 2026 07:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796716497;
	bh=NVBz0qEVhBcZWOmN3KHc9z4oBIaupr+NeeKFdu8G4NA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nyoEoLlTp/3sPa+lGamOn2KAvq56qKy/Fy8AfrdXhMPrm4XPMOE77EefmQfe7Ozh9
	 pldmKvxwo8wsY0NdBZ5xIUfHtY0qFCiieyiLqK+CyAR/x+dAhUW2zcK9K5+SwihDsh
	 tsRShvvbllKCRBE8Mms722xz4AUHJWN8g24DUPk3ltqZg5S4wR5X7xe8rlVT0SAhBF
	 AnsDaW6Ib+GNuBCKMND7zSmhtVUgNPmSApd71x7edB6X0/kwveW+pWho2Gr0m1kYJU
	 6h9rI6KCCZBD9YOL8J/lkmlibWypsb6GmWilcAQxbSi7zVU9vGKc9RST50L3F3ttCb
	 H2LTOFj2Y2ysA==
Message-ID: <sashiko-outbox-255959@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v7 1/3] dt-bindings: net: Add Cortina CS7542
 MDIO controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fil Dunsky" <filipp.dunsky@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-b4-cs7542-mdio-v7-1-6c0301b27eaf@gmail.com>
References: <20261207-b4-cs7542-mdio-v7-0-6c0301b27eaf@gmail.com>
 <20261207-b4-cs7542-mdio-v7-1-6c0301b27eaf@gmail.com>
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
Date: Tue, 08 Dec 2026 07:54:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: net: cs7542-mdio forbids clock-frequency due to
  driver policy
--

commit 86d7029b167e08066aecaefb7b54f07a9d3408e6
Author: Fil Dunsky <filipp.dunsky@gmail.com>

dt-bindings: net: Add Cortina CS7542 MDIO controller

This commit adds the Device Tree binding schema for the Cortina Systems
CS7542 Clause 22 MDIO controller.

> diff --git a/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.ya=
ml b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
> new file mode 100644
> index 0000000000000..9993c45857318
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/cortina,cs7542-mdio.yaml
> @@ -0,0 +1,55 @@

[ ... ]

> +description:
> +  Clause 22 MDIO controller with a programmable 16-bit MDC prescaler.
> +  The MDIO register interface does not provide a preamble suppression se=
tting.
> +
> +allOf:
> +  - $ref: mdio.yaml#
> +
> +properties:
> +  compatible:
> +    const: cortina,cs7542-mdio
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    maxItems: 1
> +    description: APB input clock
> +
> +  clock-frequency: false

[Severity: Medium]
Should clock-frequency really be forbidden here?

The hardware has a programmable 16-bit MDC prescaler, and clock-frequency
is excluded only because the current driver preserves the firmware-assigned
MDC.  Per Documentation/devicetree/bindings/writing-bindings.rst, bindings
should describe the hardware rather than what the driver currently supports.

Setting clock-frequency: false causes dtbs_check to reject valid board
Device Trees that specify an MDC frequency, and forces a binding ABI change
if prescaler programming is added later or used by another OS.

Since clock-frequency is already optional in mdio.yaml#, dropping
clock-frequency: false still allows Device Trees to omit it when relying on
firmware setup.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-cs7542-=
mdio-v7-0-6c0301b27eaf@gmail.com?part=3D1
