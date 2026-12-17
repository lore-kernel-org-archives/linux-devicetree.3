Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468908;
	b=SZP32Jr8TS6xuOA9gg+w3aJAgUjbqTR6kFmG3PL/R99vMOLK4NQy5ykAo9JTdHDyke57
	 G2zqhvODBD6+9rcdHxXZdWNCT/jLJzEq8Dyx1xcx0V4ZUlg2DWCsY6BaSddXd3N/QOqRw
	 PCGmLN4U5JvhQfHkfZEBTm8PonkGxiH5TiEKR50wvtvLQQyLKu2n1DnsJvC0ufJ5oTA5h
	 oKOyd3++Ey0bUis1pOneaDWoakXygIeGRG8oZanxwRFCwnWmVSFlEUrkRvCk5mzQis5Bk
	 bR/F9ZqmNqX+Y/YO+/Xyfsg/uGFZGyCMn8LG3RkQ9dJuwUM+r1ImPlB5Z1pJ57CBRIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468908;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+aqYHCLxuVtNCWtoqQ/cwLl34P0I5z1NV4pvLnRxg8g=;
	b=sbZ1D2SR3gHPheEtAXpgYRU8K7+7VTd05XRFkuhc9aEcmtUtXyo35H3YUwQU5lIIYQ+I
	 bDPKC39+HjufsCq5zik89X0GwQmYU8k87h1DL/lrU2/+07BAZIKE2UmiBoO+CAXLN6QFT
	 cviqbgLGsdtXbkmvmlDARFb7ddzSs0rFUEVFepQlscf9SSWx2GoltbD1YpiCrHzv3q76P
	 W6Urwg1VmNXBMs6f4QrgXXqZ98KrDBI1Xfgm1+6x0eSRr6FGnUHSGYVDUc1VnlBe1QN18
	 PztxHbmA3rPC7DWufn/9Gx7M+wSzjPfCYrwnEUimcKFYJyrquqH/vGTIfBEkKnYTHcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Amd9peW4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EEAA606A31D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:55:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Amd9peW4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81FCF1F00936;
	Thu, 17 Dec 2026 00:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468907;
	bh=+aqYHCLxuVtNCWtoqQ/cwLl34P0I5z1NV4pvLnRxg8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Amd9peW4Gjzejv2mavnGHy7afye2pnxs2KEOmJ9vvbQSfCrAc+tWi43koBUU0drDE
	 q/wsAsCqL/NbP1KjA45lnjzj74sUop9SpgD2whVI2pChv6Zgb8YMXBOLulduvv+p8w
	 Q07TjuS8t1RRMHwvHuIZoXLiwOd87MdUfm7o12+7Bac6fCpxcb/rfB8v4oN0Nlqh1W
	 MstDVn+Kg0OivjbJd804VFT5S5ZojloDaHUeIZJxkeEA/YZsVpmt1IOiyu3pIaDFXB
	 VSFJSPM6IBfx6vu+QpUDLC6Niy4BdbHxCSUGDmWa5PZeFOMrkl1FL7nee9iyg0Fbt6
	 yczR4dfIhZVQw==
Message-ID: <sashiko-outbox-274290@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861
 fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261217004529.1011194-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261217004529.1011194-1-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Thu, 17 Dec 2026 00:55:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] dt-bindings: qcom,wcn7850-bt: fake fallback with mandatory
  firmware-name
--

commit b17272258a44f586ddd6d057915e6009c7ce6798
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

Bluetooth: dt-bindings: qcom,wcn7850-bt: add WCN7861 fallback

This commit adds qcom,wcn7861-bt to the qcom,wcn7850-bt binding using
qcom,wcn7850-bt as a fallback compatible and requires a two-entry
firmware-name property whenever qcom,wcn7861-bt is present.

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
> =20
>    enable-gpios:
>      maxItems: 1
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
> =20
>  unevaluatedProperties: false

[Severity: Medium]
Should qcom,wcn7861-bt really declare qcom,wcn7850-bt as a fallback
compatible and mandate a two-entry firmware-name?

Documentation/devicetree/bindings/writing-bindings.rst advises against
adding a fallback compatible when software binding to the fallback cannot
operate the device properly, and against adding properties to avoid
matching a specific compatible.

This fallback also breaks older qcom,wcn7850-bt consumers.  qcom,wcn7850-bt
was added in e0c1278ac89b ("Bluetooth: qca: add support for WCN7850"),
while two-entry firmware-name parsing arrived in 30209aeff75f ("Bluetooth:
qca: Expand firmware-name to load specific rampatch").

Kernels without that change match the fallback, ignore the second
firmware-name entry, and download the incompatible WCN7850 rampatch onto
WCN7861 hardware.

Requiring static firmware-name entries also bypasses runtime selection in
drivers/bluetooth/btqca.c:qca_uart_setup(), which formats rampatch_name
verbatim without rom_ver and passes 0 for rom_ver on NVM (or skips boardid
lookup when an extension is given), breaking multi-revision WCN7861 DTS.

Declaring qcom,wcn7861-bt as a standalone compatible without the
qcom,wcn7850-bt fallback or a required firmware-name lets the driver
derive default firmware from compatible, rom_ver, and boardid while
keeping firmware-name optional for board-specific overrides.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217004529.1011=
194-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
