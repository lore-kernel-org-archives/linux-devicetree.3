Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798727230;
	b=fXBC8c3eNgIFobX4KsyEpQgmiiRvkhhWz0104kTvEnda25U7eSKiOdO8LXlbV95ynltx
	 LI2sdLDR3Cn0vLzFDLolCA2pjiqP/A+aEPq1B/sQrMITTyTp7WhCfPGkRzTIzXmKS0l7T
	 OlZ8OaoOuCpnOohNW75w3j0nH2SChxmy/ynvdcYDU3D+oBQGT2k7NnU3lGy5VIJ47nAa3
	 oOyNcD0/6tg5AR9SjTNg3D3sdheiLPcOJHg0xnCMuTD+GuFdp3JBY9WAQQHOt1VY2SGE6
	 hPYSxMpoc1kZWXifbTCBzgpOTJwjW7G6bKTfOxGiSG075x2P7g5UY/C5dVdeWNzaYQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798727230;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gWPYFYrXf0Azz+sY41h8OVL9hAue7115yCy4ZN7+LFg=;
	b=S9rKq2uuqzzzVzvjmbHwa7B2vpw/TYK5q7pB4NKfRVZS1JXgCGja9E1xSrTCDlLZu7kp
	 iEER/bjc+o01TRIazJpyq5oAQDRcdLOYS1JhzuiktP0rRPJ+qqYA4b+JNVjF4qm0Xhlfu
	 /UgF2QHWjtKipudor5Teh4R9SiTsTgTqxUPcX+1oeyBdpiFVpWxUyw3r1WP6Z2j79ZGIz
	 X2OwYZw9EMDrMUo5G6/qiBRZsSbHetE8Ps6dS2k8FBGwsOjDe9Uto5EZ5ZZygo27jOtKM
	 zh5ss/WSWamRn+quQvRkdDYv1+rpr8bngKb1E+nzBZGKH4xCm4zp6143Oq26/DutGZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnTK8RBZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1555606A31F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:27:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QnTK8RBZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6E2E1F000DB;
	Thu, 31 Dec 2026 14:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798727229;
	bh=gWPYFYrXf0Azz+sY41h8OVL9hAue7115yCy4ZN7+LFg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QnTK8RBZtnafrKvqHI1QcQUEFzSZ1tqIYDGuINS7ufEV+MtUoovLkNGtVrs3+KYTf
	 NKXsXN4kSqnShxLz9pEXWeyQPNESLUCAuRFp0mpBceBosARm87jMJILoc4A82x5JJ9
	 pYILC1scNylTBeXlWsXQhcxMNrOmyV+aEov/2ywHiOJR66bZ19QCTJbJ//i+615qQI
	 TWUh4OokherHxXz9YD378wBE1uiDohwPBf8Lve/ai6KkP5L1q/6ADgSdpdpfRNJFW+
	 HdCv3LQuMyphqjyAJOzeBvi6GtEk9dY3ifxxRGU5NBJd06O+ARa9Q2eDBSiY8YUsR6
	 3ejV+QQXF9KIQ==
Message-ID: <sashiko-outbox-294009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: net: wireless: Add Amlogic W165X1
 Wi-Fi family
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yuanjiang Li" <yuanjiang.li@amlogic.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261231-amlogic-w165x1-v1-1-547e6d36a35c@amlogic.com>
References: <20261231-amlogic-w165x1-v1-0-547e6d36a35c@amlogic.com>
 <20261231-amlogic-w165x1-v1-1-547e6d36a35c@amlogic.com>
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
Date: Thu, 31 Dec 2026 14:27:09 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] dt-bindings: wireless: amlogic,w165u1-wifi conflicts with
  usb-device.yaml
- [Medium] dt-bindings: wireless: example mmc@70000 fails
  amlogic,meson-gx-mmc.yaml
- [Medium] dt-bindings: wireless: invalid maxItems on scalar string
  board-type
- [Low] dt-bindings: wireless: custom board-type property lacks vendor
  prefix
- [Low] dt-bindings: wireless: amlogic,w165s1-wifi redundantly requires
  firmware-name
--

commit 67bc7ecd3480f4439ed456aa3243e7b9caec399c
Author: Xianwei Zhao <xianwei.zhao@amlogic.com>

dt-bindings: net: wireless: Add Amlogic W165X1 Wi-Fi family

This commit adds a Devicetree binding schema for the Amlogic W165S1 (SDIO)
and W165U1 (USB) Wi-Fi devices.

> diff --git a/Documentation/devicetree/bindings/net/wireless/amlogic,w165s=
1-wifi.yaml b/Documentation/devicetree/bindings/net/wireless/amlogic,w165s1=
-wifi.yaml
> new file mode 100644
> index 0000000000000..6b8d10e6714f5
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/net/wireless/amlogic,w165s1-wifi.=
yaml
> @@ -0,0 +1,76 @@

[ ... ]

> +properties:
> +  compatible:
> +    enum:
> +      - amlogic,w165s1-wifi
> +      - amlogic,w165u1-wifi

[Severity: Medium]
Can a W165U1 node under a USB controller or hub pass dtbs_check with this
compatible list?

Both usb-hcd.yaml and usb-hub.yaml validate hard-wired USB child nodes
against /schemas/usb/usb-device.yaml, which requires compatible to contain a
usb<vid>,<pid> entry.  Restricting compatible to a single string from this
enum without referencing usb-device.yaml prevents any W165U1 node from
satisfying both schemas.

[ ... ]

> +  board-type:
> +    maxItems: 1
> +    $ref: /schemas/types.yaml#/definitions/string

[Severity: Medium]
Will maxItems: 1 fail dt_binding_check on a scalar string property?

/schemas/types.yaml#/definitions/string defines a single scalar string rath=
er
than an array, so array keywords like maxItems are invalid dtschema and
should be removed here.

> +    description: Different boards may have different configuration param=
eters,
> +      so separate configuration files are required for each board. The c=
onfiguration
> +      files will be stored in a separate directory for each board.

[Severity: Low]
Should board-type carry a vendor prefix such as amlogic,board-type?

Device-specific properties require a vendor prefix per
Documentation/devicetree/bindings/writing-bindings.rst, and no common
board-type property exists in the tree.

The description also frames the property around OS configuration file
directories rather than hardware or board identity.

> +
> +required:
> +  - compatible
> +  - reg
> +  - firmware-name

[Severity: Low]
Does firmware-name need to be in required when it is implied by compatible?

W165S1 and W165U1 already have distinct compatibles on discoverable SDIO and
USB buses, and commit "wifi: amlogic: Add Amlogic W165X1 driver" embeds the
default w165s1_wifi and w165u1_wifi stems.

Requiring firmware-name forces every board DTS node to repeat a default
deducible from compatible, contrary to writing-bindings.rst; if kept as an
override, it should be optional.

[ ... ]

> +examples:
> +  - |
> +    mmc@70000 {
> +        compatible =3D "amlogic,meson-gx-mmc";
> +        reg =3D <0x70000 0x2000>;
> +        #address-cells =3D <1>;
> +        #size-cells =3D <0>;

[Severity: Medium]
Does this example mmc@70000 node fail dt_binding_check against
amlogic,meson-gx-mmc.yaml?

That schema requires amlogic,meson-gx-mmc to be paired with the
amlogic,meson-gxbb-mmc fallback compatible, and also requires interrupts,
clocks, clock-names, and resets.  Using a generic mmc node with
#address-cells and #size-cells avoids pulling in the host-controller schema.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231-amlogic-w1=
65x1-v1-0-547e6d36a35c@amlogic.com?part=3D1
