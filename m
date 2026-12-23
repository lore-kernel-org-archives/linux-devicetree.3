Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047576;
	b=p0IkqqT+QlVtMC0sJTZ75NAJDHymRICNuAEtnRLABmeLcOWlqBSAWwLCmbw1yLHjWq5o
	 HYR8nbRmQ9FA+TQ6oz65gkMA4eZd0Udt0NCgLMpIQNt9wPCOsVBHdd2fdDT8Cs/XfMZA4
	 fNmRRTmumNhjMJioW9EA4BeN2qrwwQCFVhkIV92jrGo3C2nEZmPyjg5H1IdBTXGTuKFyE
	 o5cwpo9zLam6XBi1pr+pYX8CBBsRMpjNLuCLbeCLqNRINDJz3JmY/GYred//2tpXU3kQz
	 avrG3hzjbH8Ad17gXhfjmze8+Ag7l4eSnmohUlxTM9bLCTXoMxhen554oaetplm+aqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047576;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qGePrG58XEbNmNERG1Sco4ClMauwhYCnD7lJ97twPBI=;
	b=hkK5pWsV7HIcmbw8c4wbxLiHgBoefCga1USyzvv7Rh4IPRfZPIc+5xnA6FYi2pG4NlIO
	 Ku2io6QbIAKkT2TrKfEwnZ8Pun5LGJFxsYBWOcsRc0kkH8Y3TsW5fZbIEX2KaYoVNRj7d
	 rz9lgkqM0SZrXV6AE8rkQhwy9RLSuiD6aE6xefaStwr8ILn98I+T796n/t03qEyEbIDOe
	 mD5/W+/zBBAQ9pzu+h8iXyfjJ6Rau3UT5I0+MeFsq0JDfbtCMnpvsZwE8Gc7/YfkMn4MY
	 EsKEbqfQcMOPdHQN4kevQ8v6HWgoTVfEouxVihnofA7PcbouS0Qmi7qmqyZdS4V7E8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmHFDxiT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F7DC606A31F
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 17:39:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kmHFDxiT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90B141F000D9;
	Wed, 23 Dec 2026 17:39:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798047575;
	bh=qGePrG58XEbNmNERG1Sco4ClMauwhYCnD7lJ97twPBI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kmHFDxiToFjLM7B5Nrh/x6nXRsZvhcxa5wSLbYAYjsJOEymFwrTl1mu3MyW7AiSOk
	 bnxECJ4d+BlzNqcZr8Tm82qwn/lHWTzJUd4fSJXiu/VHBtNcqzG8FNopEh0F124DnT
	 Lo+tTzL3PBCJAeNvWQO1d5F2UkyBlTk+Zbyfgc6jjqvwKBoPetXMZRxN0zDiVEbDLG
	 o9U4GDMEu5a+WscRJoVtxOxtwaUU8+ESuQZJLqGYHFtM8GnL+/nY3twnEl7KoDi63Y
	 Rv60sVeowZazDP3zh7PgDvxNZhK6N5Vxd6AnENGJVlyzxPuPI4u8KIiJ4CrcvLVf/4
	 MIW6DLgbWdRrA==
Message-ID: <sashiko-outbox-286501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: media: i2c: Add OmniVision OV12A10
Reply-To: sashiko-reviews@lists.linux.dev
To: "Franco Biasin" <franconbiasin@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261223173139.3673586-2-franconbiasin+kernel@gmail.com>
References: <20261223173139.3673586-1-franconbiasin+kernel@gmail.com>
 <20261223173139.3673586-2-franconbiasin+kernel@gmail.com>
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
Date: Wed, 23 Dec 2026 17:39:35 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] dt-bindings: media: i2c: Author and Signed-off-by email
  subaddress mismatch
- [Low] dt-bindings: media: i2c: ov12a10 example hardcodes numeric
  orientation value
- [Low] dt-bindings: media: i2c: ov12a10 dvdd-supply 1.2V text
  contradicts vreg_1p1
- [Low] dt-bindings: media: i2c: ov12a10 overly mandates reset-gpios in
  required
--

commit 7966a1d6eec72ee01b5f49f32342982924a00c5d
Author: Franco Biasin <franconbiasin@gmail.com>

> dt-bindings: media: i2c: Add OmniVision OV12A10
>
> Add a devicetree binding for the OmniVision OV12A10, a 12 megapixel
> 1/2.8" colour CMOS image sensor with a 4096x3072 active array. It is
> controlled over SCCB and outputs 10-bit RAW Bayer data over a 4-lane
> MIPI CSI-2 D-PHY interface. It is used as the rear camera of the Xiaomi
> Mi A2 Lite (daisy).
>
> The sensor needs an external clock, a reset (XSHUTDOWN) GPIO and three
> supplies: analogue (AVDD), digital I/O (DOVDD) and digital core (DVDD).
>
> Signed-off-by: Franco Biasin <franconbiasin+kernel@gmail.com>

[Severity: High]
Should the Author email match the Signed-off-by address?  Author uses
franconbiasin@gmail.com while Signed-off-by, MAINTAINERS, and the binding
maintainers entry use franconbiasin+kernel@gmail.com, triggering a checkpat=
ch
warning for the email subaddress mismatch.

> diff --git a/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yam=
l b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
> new file mode 100644
> index 0000000000000..834a7c7ef75b3
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
> @@ -0,0 +1,109 @@

[ ... ]

> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - reset-gpios
> +  - avdd-supply
> +  - dovdd-supply
> +  - dvdd-supply
> +  - port

[Severity: Low]
Does reset-gpios need to be listed under required?  Boards where the sensor
XSHUTDOWN pin is pulled high or driven by an external reset circuit rather
than a host GPIO would fail dtbs_check, and other OmniVision bindings (such
as ovti,ov2735.yaml) keep reset-gpios optional.

[ ... ]

> +examples:
> +  - |
> +    #include <dt-bindings/gpio/gpio.h>

[ ... ]

> +            avdd-supply =3D <&vreg_2p8>;
> +            dovdd-supply =3D <&vreg_1p8>;
> +            dvdd-supply =3D <&vreg_1p1>;

[Severity: Low]
Is vreg_1p1 consistent with the dvdd-supply description above, which
specifies 1.2 volts?  The other supply phandles match their documented
voltages, so using vreg_1p2 (or updating the description if 1.1 volts is
intended) would avoid misleading board integrators.

> +            orientation =3D <1>;

[Severity: Low]
Can this use MEDIA_ORIENTATION_BACK from
dt-bindings/media/video-interface-devices.h instead of a raw integer, match=
ing
the convention used in other camera sensor bindings?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223173139.3673=
586-1-franconbiasin+kernel@gmail.com?part=3D1
