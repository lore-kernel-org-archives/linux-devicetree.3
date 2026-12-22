Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918890;
	b=Qh4VvDI8kZ+DR5KwungC16gigI141FjClGSEYpamvcO8D9WO+YNDkWc/HvrgaNn8sBQa
	 pqXdSORSQHg36c2uNvHeW2tTA91WZLkABTyaeVNNzXer5OrTzA0RNpOgcICE9Z3/MadMZ
	 dTukjYhoAg4yNecqo6DH7wWbvwbbT+XrpnG4msdyuff+QNl4xbJMQURJSjOx2GXGWI5ss
	 3LaLSNYDFzLKstETzAljad4XUxG0cpP9B5mnnknd0qro9E/ymisfQIqn6DgTMsMmUOEjn
	 WoaddJhHdBjaUYF6jGws5y1DgFwXfqXmMZuL46Fe8o3sb3SUoYMQ37IGClc7UufBQcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=29ZJOVdB+SIM88GkOOo63Y+vLqPWj4WaldbDpGXgsJs=;
	b=w1nro0/X8os2QuNipip6pmb7znN/VUuu5q8Yy8E8xh6OT2zdUvO3orGNNnKulCrsnD1l
	 U/88rY7xmG8t+HJW8kxcqwbjxtHqVkfMZSTBC5qmohE2bzcBoF7pUF2ZlzQ75nXunW9bZ
	 gxztrZgx98zFPsYTrRW747ANEwYbAh9N9fd4MF1wc3+j3OjUn/govrZCKrCtiIwzPT/yX
	 Je8fMzFhz+ChFdBZcPAqORmcfPz4t+q4jA0K4lotaNq3ZI724FUukCFHekXxh7RefMLBt
	 rHtoFZ87aCaleCDcKJsOY2C7TXQwYakj270uNtraf6gmODhyrSCm2pIumQAsf8PNBzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hO9LlcKO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 323F2606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 05:54:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hO9LlcKO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FC311F000D9;
	Tue, 22 Dec 2026 05:54:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797918889;
	bh=29ZJOVdB+SIM88GkOOo63Y+vLqPWj4WaldbDpGXgsJs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hO9LlcKOg4N/+c+eIQt/MZ0YEr5rSoqZnKNX7Gsp2waJ2zvOtMS7eEYk9fsYjBtg4
	 Kfrvnp8gW5e7HUDu26Rfj61c5IC2DSOzSbnaL+ftE531wKyS53Y7B0kJvp2znG7cxc
	 eG2VAWDw1vLwMPhYECc+6jYRtzMFjML8U+1XRXHcYWDdrNJo6umJG89kTj6AgeijTo
	 uwd1YNb28JFufLm3I5qreMooljahhKMOHwLylrMRrv3q1c1QeWYajHiVypVKIDhEVI
	 sg/iD0BnY2XaRsC9OH+uZbK0tp/RJCcpWslAgqWd8SFiZokTvmHLYim2JKR/9CdBvY
	 y/mFM5Y4+DD5A==
Message-ID: <sashiko-outbox-283822@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/2] dt-bindings: display: Add ITE IT61620 MIPI DSI
 to HDMI bridge
Reply-To: sashiko-reviews@lists.linux.dev
To: "Pet Weng" <pet.weng@ite.com.tw>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261222-it61620-0714-v11-1-99bf1cb8d366@ite.com.tw>
References: <20261222-it61620-0714-v11-0-99bf1cb8d366@ite.com.tw>
 <20261222-it61620-0714-v11-1-99bf1cb8d366@ite.com.tw>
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
Date: Tue, 22 Dec 2026 05:54:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dt-bindings: display: raw register dump blobs in
  ite,hdmi-afe-* properties
- [Low] dt-bindings: display: uint32-array bytes and count text in
  ite,hdmi-afe-*
- [Low] dt-bindings: display: #sound-dai-cells ordered after vendor
  properties
--

commit 9c5852cdc3d38abdbe9d895e8d7e2c0a1fd74d60
Author: Pet Weng <pet.weng@ite.com.tw>

dt-bindings: display: Add ITE IT61620 MIPI DSI to HDMI bridge

This commit adds a Devicetree binding schema for the ITE IT61620 MIPI DSI
to HDMI bridge.

> diff --git a/Documentation/devicetree/bindings/display/bridge/ite,it61620=
.yaml b/Documentation/devicetree/bindings/display/bridge/ite,it61620.yaml
> new file mode 100644
> index 0000000000000..49233fb085af3
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/display/bridge/ite,it61620.yaml

[ ... ]

> +  ite,hdmi-afe-mid:
> +    description: |
> +      HDMI TX AFE programming bytes when TMDS clock is above 150 MHz.
> +      Twenty-four values written in order to registers 0x280-0x297.
> +      Boards may need a different AFE profile for layout, connector,
> +      or cable. If omitted, the built-in mid-rate profile is used.
> +    $ref: /schemas/types.yaml#/definitions/uint32-array
> +    minItems: 24
> +    maxItems: 24
> +    items:
> +      minimum: 0
> +      maximum: 255
> +
> +  ite,hdmi-afe-low:
> +    description: |
> +      HDMI TX AFE programming bytes when TMDS clock is up to 150 MHz.
> +      Twenty-four values written in order to registers 0x280-0x297.
> +      Boards may need a different AFE profile for layout, connector,
> +      or cable. If omitted, the built-in low-rate profile is used.
> +    $ref: /schemas/types.yaml#/definitions/uint32-array
> +    minItems: 24
> +    maxItems: 24
> +    items:
> +      minimum: 0
> +      maximum: 255

[Severity: Medium]
Should ite,hdmi-afe-mid and ite,hdmi-afe-low describe physical electrical
parameters instead of raw register dumps?

Exposing 24 raw bytes for registers 0x280-0x297 and a 150 MHz threshold
locks an opaque internal register layout into the Devicetree ABI.  Any 24
values from 0 to 255 pass validation, risking clobbering reserved or
unrelated control bits and preventing future driver AFE sequence updates.

Describing board-level electrical characteristics such as voltage swing,
termination impedance, or pre-emphasis would avoid embedding register dumps
in DT.

[Severity: Low]
If byte arrays are kept for ite,hdmi-afe-mid and ite,hdmi-afe-low, should
they use /schemas/types.yaml#/definitions/uint8-array instead of
uint32-array?  uint32-array stores 24 bytes in 96 bytes of DTB cells, and
minimum: 0 is redundant on an unsigned array.

Also, the "Twenty-four values" text in both descriptions restates the
minItems and maxItems schema constraints.

> +
> +  "#sound-dai-cells":
> +    const: 0

[Severity: Low]
Should "#sound-dai-cells" be placed before the vendor-specific
ite,hdmi-afe-* properties?  dts-coding-style.rst orders standard properties
without vendor prefixes before vendor properties, matching the examples node
below.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-it61620-07=
14-v11-0-99bf1cb8d366@ite.com.tw?part=3D1
