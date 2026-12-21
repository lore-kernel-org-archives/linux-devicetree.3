Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831437;
	b=PV2Sc8z83TyZg7AATHMaMlBYlyzbDPb1RuIEu8KpdC85brtrl6+2iOtT2U/7RWZ1OphF
	 JfyM+tlBQVI5+m8BTYYkyiUqZS7r7GoCvFOfvB6og7iaFpCQ9HyOELlAcUC9DlBkBqhjV
	 b1PlGhS3PCUbJXr/gfCneg30LXq9brXsmgHiiHCpsoVfZqxxat7gV+F6KRCxl7hLt4ZbG
	 f0aHym9fx5UWwmnMf+2k4IHSlLVUlqwOy5fgzP40ifF9dNvu9tyJKj5AMfgDiEnBDxw7L
	 nq0horvcpIxf/BireeQySjFlxuf7lI/mQaLH4pWWpQLXe0+s4IejlIJ5d0YQd66lVJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831437;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wB/RO1ZxMQyKQhCS/OmDRuDPyFGG9fAfnaRnPIUQCus=;
	b=MzeKi5+zPLrtKIfU/GAsDbniUi73UPf8oteChZLfIEv2zVMRVnI3g7fSbFSejIQTHZm6
	 EQohKujn+Bv0HX8GhG+cRYxrZpElso0JGyqredSymw1ZAX8RSc9M81vlsaR71b5xfX2w+
	 xXluc6aiQBDDL/gI/Ix6rEi5FI94bXYvidfIHeF6ZY1ZyHLQ7+gHruH+dcgbiG8dl+HxP
	 iMcjp34TywybLptlHMzQrT1BaWEThYNAFFrwvZSNxILvhxgKIBEHtdqLuunzFnxUk5alZ
	 UyKXp//LMImMu2i5T2sEsA+pxv/kx8gqjbAx2PK6q6LG0AQ5ONPMM9GfGDv38fYCcfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcSPm9AG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7470E606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 05:37:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QcSPm9AG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF1B41F000D9;
	Mon, 21 Dec 2026 05:37:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831437;
	bh=wB/RO1ZxMQyKQhCS/OmDRuDPyFGG9fAfnaRnPIUQCus=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QcSPm9AG0O7wUNtmlKT+tdduCFA50tNDbQVMRX/fNQl+4fiqvazaCrakS+kh0k7Ud
	 q+If/3/vvhJSuWeSd9uiFN2O20Rva7N8a8GFNvbo3tO6U/29KI7HqSWOwfjdMecnpj
	 Vos4k4UR/w/XlU2scwxqpPTIfOkaIw6sYoamDQJ3PFrgjc58QTWRPaYoRaCdEV+5b3
	 FYbfcGJ3QZ/EB6fMYsyp9rzIgwQmjMLHYt+31/mtLDhuHnOdOzhLYgETp6TP2JWmJp
	 EWnNNWxTMasiWF48+tQvlLrVl+UmWKayhjCYEdvBHESKPTu8vBdw3g7JIONHc51zoW
	 ZRw0a9Rwf3RYg==
Message-ID: <sashiko-outbox-280981@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] ARM: dts: aspeed: ast2600: Drop redundant
 faraday,ftgmac100 fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jacky Chou" <jacky_chou@aspeedtech.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261221-b4-fix-ftgmac100-compat-v1-3-a29287f9f764@aspeedtech.com>
References: <20261221-b4-fix-ftgmac100-compat-v1-0-a29287f9f764@aspeedtech.com>
 <20261221-b4-fix-ftgmac100-compat-v1-3-a29287f9f764@aspeedtech.com>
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
Date: Mon, 21 Dec 2026 05:37:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ARM: dts: aspeed: dropping faraday,ftgmac100 fallback breaks DT
  ABI
- [Medium] ARM: dts: aspeed: standalone ast2600-mac compatible fails
  dtbs_check
--

commit e9a7a0da463efb6bc65c21f1f44d12c5e4371c86
Author: Jacky Chou <jacky_chou@aspeedtech.com>

ARM: dts: aspeed: ast2600: Drop redundant faraday,ftgmac100 fallback

This patch removes the "faraday,ftgmac100" fallback compatible string from
the four AST2600 MAC nodes (mac0 through mac3) in aspeed-g6.dtsi.

Link: https://lore.kernel.org/r/20261208135455.GA3751271-robh@kernel.org

> diff --git a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi b/arch/arm/boot/dts/=
aspeed/aspeed-g6.dtsi
> index edf4b74f5aba4..0deb5f3796043 100644
> --- a/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
> +++ b/arch/arm/boot/dts/aspeed/aspeed-g6.dtsi
> @@ -240,7 +240,7 @@ mdio3: mdio@1e650018 {
>  		};
> =20
>  		mac0: ethernet@1e660000 {
> -			compatible =3D "aspeed,ast2600-mac", "faraday,ftgmac100";
> +			compatible =3D "aspeed,ast2600-mac";
>  			reg =3D <0x1e660000 0x180>;
>  			interrupts =3D <GIC_SPI 2 IRQ_TYPE_LEVEL_HIGH>;
>  			clocks =3D <&syscon ASPEED_CLK_GATE_MAC1CLK>;

[Severity: High]
Does dropping the "faraday,ftgmac100" fallback from mac0 through mac3 break
devicetree ABI backwards compatibility?

Dedicated "aspeed,ast2600-mac" matching was only added in 03a2aba50b2c
("net: ftgmac100: List all compatibles") in Feb 2026.  Booting a DTB from
this file on older kernels (including active LTS branches) or bootloaders
matching "faraday,ftgmac100" leaves all four Ethernet controllers unbound.

Also, Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml already
expresses per-compatible constraints (resets for "aspeed,ast2600-mac") using
compatible: contains, so dropping the fallback is not required to add
per-compatible clock constraints.

[Severity: Medium]
Does this break make dtbs_check against the current faraday,ftgmac100
binding?

Documentation/devicetree/bindings/net/faraday,ftgmac100.yaml still requires
"aspeed,ast2600-mac" to be paired with "faraday,ftgmac100".  Applying this
DTS change before any binding update causes make dtbs_check to fail across
all AST2600 board DTS files and leaves the tree non-bisectable against it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-b4-fix-ftg=
mac100-compat-v1-0-a29287f9f764@aspeedtech.com?part=3D3
