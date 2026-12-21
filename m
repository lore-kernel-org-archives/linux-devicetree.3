Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797884355;
	b=DGqKj12muMVfu+FLQMrGpIc2FUEDqx8w5s5yhEFTcykC13N7NltqkI3QuIjp8yMkw2ux
	 IURscaFjLWpk/8xfkt7ffQEs8bCaEBnBrI+8gAbdcYpPtuJMLNoss8Ft0lvIUjpaW8kwF
	 rCVT3yINc7AsRD4m6JopWjctEw4+P+JVT6wgwWesd9UvZt+xG422XEU0rNMVYCrcTTgqA
	 IL/U7cSHz9y/WUEwwzv5rQPJ+QZTVKJIxhjgIGKudTo04b16o/1nj0puz5nv60cwnRInI
	 5lzffpSqByYJw2GqwHX13/i3CVwrCbtuhKLbErCq3m5X2p6nxpWCv7yF/IvepReHVaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797884355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iNFyPeFTFfltdmK1bNNVeaqt/q7eft+cnMTD2aqB/+M=;
	b=gwoDYyt9FSgJl8yluiuQFI6ch1SamVJObPl8DoUmOnfDFEx3hEEy80KcbSENvam3WoFC
	 zktc+rCxh8LowUrFhQlA4DpWmllEHGh8Qbyw0bCJ/9/znL1CFH/QLe5M7iCTEziJb0NDK
	 JII+JC6bXw3QCRt1J+vGOSfUmMqwD2lep1XL37xi9le7MlYPoxUiHi7t4fgQE4vxuIQCS
	 yDgIWhCrcoD5Rm4Hs00a6v0elJgOc/89FArOO3W0HQ8clwq4i+Jz7kqDcWaWXalFCKZwd
	 EGIm0nQg24kyeyhTV5KkY+0fFqMF17k9iwH3Hbp5Q3ArBJlHioiVfIi5c4GinOLO6Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPVAnTZc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0299D606A337
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 20:19:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XPVAnTZc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A97A1F000D9;
	Mon, 21 Dec 2026 20:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797884354;
	bh=iNFyPeFTFfltdmK1bNNVeaqt/q7eft+cnMTD2aqB/+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XPVAnTZcDeXTE3oOAEsLHcZC+RG/ryCCxh4OA+h7bvwtzdFlWA83ndwIWZU3Wn5Wc
	 HAfH7pZteYpT0SiRN4H0e/RFN50Z26k5doQksm9+8XPTaXqoUTpfLFR/TgvI5nmbO6
	 /rcN3uf5DftrqWrCkInzXXoAdhtXChM70lbSvKl7g5mqz6mEKMYImuJo70u3qHEIyj
	 qrXcu6YCM6aS0/iUo5hWGNQj5Ln28eh4/oo+LSvdfY2774ZzFjtCftB0XwJx0Hk9Jr
	 MjEWMjFRxZqAfLvmorhdDxs++9dTUj0Z0dZRIZ7s1TWYfWSLZqfdAvC7Jeg6CQXxUn
	 nWI4IyqjGrk9g==
Message-ID: <sashiko-outbox-283220@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/4] dt-bindings: display: panel: Document LG
 LH500WX1-SD03 properly
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Hamamdjian" <azkali.limited@gmail.com>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-lg-lh500wx1-panel-v2-1-6d3c57df97a5@gmail.com>
References: <20261222-lg-lh500wx1-panel-v2-0-6d3c57df97a5@gmail.com>
 <20261222-lg-lh500wx1-panel-v2-1-6d3c57df97a5@gmail.com>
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
Date: Mon, 21 Dec 2026 20:19:13 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] dt-bindings: display: panel: incompatible power-supply change
  breaks DT ABI
- [Low] dt-bindings: display: panel: missing reg in required for
  lg,lh500wx1-sd03
--

commit 50afcc9c4fbfb081574d7db63ee02a0fb462b65c
Author: Alexandre Hamamdjian <azkali.limited@gmail.com>

dt-bindings: display: panel: Document LG LH500WX1-SD03 properly

This commit moves the lg,lh500wx1-sd03 compatible out of
panel-simple-dsi.yaml into a dedicated schema with vdd-supply,
vcc-supply, and reset-gpios properties.

> diff --git a/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-=
sd03.yaml b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd0=
3.yaml
> new file mode 100644
> index 0000000000000..ab56fbab63665
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/panel/lg,lh500wx1-sd03.ya=
ml
> @@ -0,0 +1,66 @@

[ ... ]

> +properties:
> +  compatible:
> +    items:
> +      - const: lg,lh500wx1-sd03
> +
> +  reg:
> +    maxItems: 1
> +
> +  vdd-supply:
> +    description: 2.8 V analog supply
> +
> +  vcc-supply:
> +    description: 1.8 V logic supply

[ ... ]

> +required:
> +  - compatible
> +  - vdd-supply
> +  - vcc-supply

[Severity: Low]
Should reg be listed under required, right after compatible?

panel-simple-dsi.yaml previously required reg for lg,lh500wx1-sd03, and
mipi_dsi_host_register() skips MIPI DSI child nodes that lack a reg
property.  Omitting it lets dtbs_check accept an unprobeable panel node.

> +
> +additionalProperties: false

[Severity: Medium]
Does replacing power-supply with required vdd-supply and vcc-supply on the
existing lg,lh500wx1-sd03 compatible break DT ABI backwards compatibility?

Existing tegra114-roth.dtb files pass power-supply =3D <&vdd_lcd> instead.
With commit "drm/panel: Add LG LH500WX1-SD03 panel driver" only requesting
vdd and vcc, an older DTB leaves vdd_lcd with no consumers, so
regulator_late_cleanup() disables the 1.8 V logic supply after boot.

Either backwards compatibility should be preserved (for example by allowing
power-supply as a fallback or using a new compatible), or the commit message
should justify breaking existing DTBs per
Documentation/devicetree/bindings/ABI.rst.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-lg-lh500wx=
1-panel-v2-0-6d3c57df97a5@gmail.com?part=3D1
