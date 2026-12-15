Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295986;
	b=KnD0ClDX2CfyTrNBtAhaWRtc6vTI/0j8lFkrei1xseWvKpSLNIXkIlInt5Xr0HAtPT6h
	 bCjs7W0KFKTxBtTcNrmG5VfRBQXDQORHNVyirnkwNF9VtzGNOOaaaLkrl/MGlqJQEUlm0
	 xxoi1Swd9EoBekeO3GfVBpQOzza81Gtz5zRkdkens9dEiG/b0pvV99ZIWrrG5+AyJZOND
	 eZRVECsJbI5tjzlNWEYGqKI88HDiYkSyLHWuhI+hW/CokHUXp17aL9z4mS5FV0ppIHoVB
	 LLFcW5RLFycgbmuZXC3BygBYQVXAes//9hEkaN9M8Hp4aDAR9SPtH9l3LNAgnE4RpYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295986;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/TKs4Z33zQD59KQrjCVXZlxNaYlLW53+rHMVedlfRZs=;
	b=LEK68oLZL9qTpCJDZu+MsIIcWtRaTGwmDCxRCkwRv97CuoaxD1GQtUi4hs1oDA3HMzU3
	 TnowHdzguLvmh5FkeqgptY44jOfjh/D4B9seusSRDqOdQReb63iJhHgUWnn0sNKbfjH5F
	 JMlMYYl6x/9aGBxyy19qTlgtIxARDdLEfygrIwWXMn+57J0+HZz6/3DoemcqjyJNvSWNE
	 SIJVHffaiJ/gRnzp3Q4XdsCWr9VxTX8xJTwq2RnbB1GlBfVFIwY7oapieTQ3pkYiK7nXz
	 HJAUt5VZ7oqYnN7zAUTuAlASFLDIi0YD+DInUEV0xwHa+MY4QEwhoTonQgQlAYVcXHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsoN4jId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A68CE606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:53:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XsoN4jId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB2C1F01564;
	Tue, 15 Dec 2026 00:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295986;
	bh=/TKs4Z33zQD59KQrjCVXZlxNaYlLW53+rHMVedlfRZs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XsoN4jId1NKegRoKuoSc59TS3HHKClkSm0UT3GTOnFbqxkExzFUllq2odOBR4NiBO
	 RnF6HOwoludapf2FuW0DDHAoJnb57YqNhbKOIfvALcmx5QJ4z3bxX5gZ41J5NLawL7
	 fEZvHVt3H7s/G5K1bItmEgP9LVRBZj/4Lnb1KLojTT2wEYvZA4+HPyLuyMITGdGLwT
	 nmxwANTjvUARxVrxLIM6R0Z/36HqyGSZaHTh7sSZ4WBqole7eEcyhc+u8mgvqffVVZ
	 MouuTa+Y1MUS8h13ob8VHIqvndqmC3czPSIEiFxW/Y0Jx+9fQYn8rp78i/3UxT8XSP
	 weFmTBcKQk0Eg==
Message-ID: <sashiko-outbox-269725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861
 fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215004321.1557673-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261215004321.1557673-1-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Tue, 15 Dec 2026 00:53:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: qcom,wcn7850-bt: fake fallback with mandatory
  firmware-name
--

commit ff76f9dbcdcf23232f4a8cd00e1b7c25e1325aae
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback

This commit adds qcom,wcn7861-bt as a compatible with qcom,wcn7850-bt as
a fallback and requires a two-entry firmware-name property for WCN7861.

> diff --git a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850=
-bt.yaml b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.=
yaml
> index 8108ef83e99b9..ad811ed28c4f4 100644
> --- a/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml
> +++ b/Documentation/devicetree/bindings/net/bluetooth/qcom,wcn7850-bt.yaml

[ ... ]

> @@ -13,8 +13,14 @@ maintainers:
> =20
>  properties:
>    compatible:
> -    enum:
> -      - qcom,wcn7850-bt
> +    oneOf:
> +      - items:
> +          - enum:
> +              - qcom,wcn7861-bt
> +          - const: qcom,wcn7850-bt
> +
> +      - enum:
> +          - qcom,wcn7850-bt

[ ... ]

> @@ -73,6 +79,17 @@ allOf:
>    - $ref: bluetooth-controller.yaml#
>    - $ref: qcom,bluetooth-common.yaml
>    - $ref: /schemas/serial/serial-peripheral-props.yaml#
> +  - if:
> +      properties:
> +        compatible:
> +          contains:
> +            const: qcom,wcn7861-bt
> +    then:
> +      properties:
> +        firmware-name:
> +          minItems: 2
> +      required:
> +        - firmware-name

[Severity: Medium]
Should qcom,wcn7861-bt be a standalone compatible instead of using
qcom,wcn7850-bt as a fallback with a mandatory firmware-name?

WCN7861 cannot run with the WCN7850 default firmware, so pairing it with
qcom,wcn7850-bt and requiring firmware-name to avoid a driver match entry
goes against Documentation/devicetree/bindings/writing-bindings.rst.

Existing qcom,wcn7850-bt drivers prior to commit 30209aeff75f ("Bluetooth:
qca: Expand firmware-name to load specific rampatch") will bind to the
fallback, ignore the second firmware-name entry, and try to load the
incompatible WCN7850 rampatch (qca/hmtbtfw%02x.tlv).

Requiring hardcoded firmware-name strings in DT also bypasses runtime
rom_ver selection in qca_uart_setup() (and boardid selection when an
extension is included), locking that workaround into the DT ABI.

Listing qcom,wcn7861-bt as a standalone compatible and keeping
firmware-name optional would let the driver select chip defaults from the
compatible.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215004321.1557=
673-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
