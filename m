Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796067227;
	b=GF2K8k2UevrkjHHhDd4LwDlt53hZzXlQ5xxA/CBBGmWuIzSZGEutDF6GNbzV7TomAojP
	 PEwDg4Hg1FLGzB02pF7Lz/AFiMhNamsMXPpudzjLVn7x6OwPFk5JT3gzKNZ5byTgIHPIg
	 JIR1BvQZ017cuZoP9v5SPZSbA2i52MbPS6JJvn1MlMFXlM5l40iBrGNEFj4vajQlHil0D
	 Hiv5QNos6t1Ht+EmmfNTlXbl2OpE8ayJJGmPtklhnzdcWLeayRJxIok4Hh3B3HMTfiI31
	 tAk+zG2pJSxxQqf+NMEQbHxs/FbHr/m/V25HPbFFhFNws7loqyI3EzKVDI9XsrXAm5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796067227;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=F5Opa8dBUh1XyV5QuMLPjWtmjklBFEs46DcbIsmLl1g=;
	b=bdPzqOGkwgumuL75qlqvJsDKm0N5r+aDa+Zjr4Kq3oPY4uMtrkZwkFkqlBAbh1KPnWWu
	 zkccpoHnKSYCNctzhSXk4VnMc0zVo1lPaiEz/2kMlIcNpwVJl1E7RvQchnClFN+qSk6m3
	 twO7GM4Q4BsMvXojxzskOKwV2CW8yZ1zz7n7xENIeJmIf6ObSpqRruJH5cigkVVCkN3ht
	 cfJg6Fdlt/XKfTKJ4R5rMLmqiCZzJtmAxYl8rBVVHV3s7jCHZh6mkRpPRHZNe9yBtwK7g
	 jS8zstWMJftRknMRIJId5gxwfl3y3f0rttA7HiPghTQTBKx0fVl1Lu0TAOBDBq6fTjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcvWFtai;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D27606A320
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 19:33:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcvWFtai
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 195D41F000C1;
	Mon, 30 Nov 2026 19:33:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796067227;
	bh=F5Opa8dBUh1XyV5QuMLPjWtmjklBFEs46DcbIsmLl1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bcvWFtaixq/7JdLzSb0vSgef0QSXoWW1XE+d20+pfmDfqcnlVALFpe9Lpm5fmuhVA
	 F0ER097JxSuV3ujA2qBBTyxoCAxKOE+b9hw0355v3oqL7TjPppFdmYVMDJzeJgomVf
	 vzyYFwNp05tP9IjZjAwjPdBqsNGBdrCgKj75OOJTETtoYdGRXMNTF8KXp4DR8OxC9C
	 WiMgHIKzRCFsiJDnw4Ena1L9weOzZkrQxiZ3PGQb1nUWicLgQGllJOedmiXDFtFUAn
	 dn0rUVqwEvMbGqxe6V5jycIjT8bhMqDjkRw56nUPiGBArpWjt58rYSndVqzERfiNOj
	 QSLRT4cwozjwg==
Message-ID: <sashiko-outbox-241912@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCHv5 4/4] arm64: dts: socfpga: agilex5: add support for the
 ECC manager
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dinh Nguyen" <dinguyen@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261130191754.3570042-5-dinguyen@kernel.org>
References: <20261130191754.3570042-1-dinguyen@kernel.org>
 <20261130191754.3570042-5-dinguyen@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 19:33:46 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: socfpga: eccmgr node violates
  altr,socfpga-ecc-manager binding
--

commit 5204f1fe3258f6874976b74611e04bd59399f60d
Author: Dinh Nguyen <dinguyen@kernel.org>

arm64: dts: socfpga: agilex5: add support for the ECC manager

This commit adds the eccmgr node to the Agilex5 base dtsi, along with child
nodes for OCRAM ECC and RX/TX ECC for EMAC0, EMAC1, and EMAC2.

> diff --git a/arch/arm64/boot/dts/intel/socfpga_agilex5.dtsi b/arch/arm64/=
boot/dts/intel/socfpga_agilex5.dtsi
> index f54767d1526e1..c2d1dbf93e6f1 100644
> --- a/arch/arm64/boot/dts/intel/socfpga_agilex5.dtsi
> +++ b/arch/arm64/boot/dts/intel/socfpga_agilex5.dtsi
> @@ -149,6 +149,75 @@ qspi_clk: qspi-clk {
>  		};
>  	};
> =20
> +	eccmgr {
> +		compatible =3D "altr,socfpga-agilex5-ecc-manager",
> +			     "altr,socfpga-a10-ecc-manager";
> +		altr,sysmgr-syscon =3D <&sysmgr>;
> +		#address-cells =3D <1>;
> +		#size-cells =3D <1>;
> +		interrupt-parent =3D <&intc>;
> +		interrupts =3D <GIC_SPI 15 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 95 IRQ_TYPE_EDGE_RISING>,
> +			     <GIC_SPI 120 IRQ_TYPE_EDGE_RISING>,
> +			     <GIC_SPI 8 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 9 IRQ_TYPE_LEVEL_HIGH>,
> +			     <GIC_SPI 7 IRQ_TYPE_LEVEL_HIGH>;
> +		interrupt-names =3D "global_sbe", "global_dbe", "io96b0" , "io96b1",
> +				  "sdm_qspi_sbe", "sdm_qspi_dbe", "sdm_seu";

[Severity: Medium]
Does this eccmgr node pass dtbs_check against
Documentation/devicetree/bindings/edac/altr,socfpga-ecc-manager.yaml?

Matching on "altr,socfpga-a10-ecc-manager" pulls in that binding, which does
not document "altr,socfpga-agilex5-ecc-manager", limits interrupts to
maxItems: 2 (whereas seven are listed here), and does not define
interrupt-names under additionalProperties: false.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130191754.3570=
042-5-dinguyen@kernel.org?part=3D1
