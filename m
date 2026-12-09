Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844822;
	b=C08xw8Byg0ja49pXo1R6OFDbbWAMwrGYVzr9uXNI5BFKLetsdax7hHb/IFLc1DbGgSNO
	 4+iDBKhIPSkSiDKdklWBoU4Xceo1aahGYjTAAgQVF8uQm1lFxUmPoaOtvIfEdIMjKSil9
	 Qn/KfmIqFuQ1sZiXO1i6zWBcq2ngBLV+CGO90D93ae5aaagi5mVzpBHXbEJqK8zZntiYH
	 fGchgnGliSrfzg2vfYgtbzDOezZfRnDE9NIzdcQDoE53ji2QpSx7nTng8O5Eq6cEdyTBa
	 fEFGDgo38C5oMs3XkoGiaNPndrrlaW1vVSi3+UePIQLe94Rvc229RNAQh0KvMHCjoxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844822;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=WA2QTn8cRZDrEIppcWYzp3nC9fRSLgwkNb+H2iC2t0Q=;
	b=V0v2WssJgACaXNZ8krqZ9wC6TtorgYE5ctSWej+B0/VRgkHlV4BVz9w0h8Mi5FXBNj21
	 b0hE4vILVY2gmYICxNNt/ut5nsbWYMu8Dqq1/xePaRAqgMVEh4BoLK85oALKITKe1KAJd
	 MoRLAJIaE9gvRIbXmWKl/keC9+V4bxpj73wrCqoG0DGN0B+7Pca4jM8DbGEBopVIpwmXR
	 EOqk9jYq2fXocBta/vCejFKUlL2+xWOaxcZZJwQGQp6YCwrO4gY6qH7aB6/HerDLmQO78
	 B8i1NeJMotNRjmiMqanEag8cIQJClgqSCSCsEGx4om18Px/fydbRJS9yZ1uxMn4sjWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5Ekszv8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58EF606A323
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:33:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A5Ekszv8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 248881F00936;
	Wed,  9 Dec 2026 19:33:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796844822;
	bh=WA2QTn8cRZDrEIppcWYzp3nC9fRSLgwkNb+H2iC2t0Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A5Ekszv8iwI/teyBaI3ho4cO5smbhDsbnXnBxn6iXY0nrX4ou7Vai7es4duBkg11m
	 nH/WurXZ7VvDiLr+WvmxRcF2Y3pusyofV4nWp+6iRNWmULtlwal8nWEnWqm0KGzmFl
	 1cYjqbzU+2QF3RsAlJpIMz03L562yyyg+g7rUtWhHHlHUD2sJCtUZWR/VLUW1Xs0O8
	 +naA0uhzuUSPXsdZsCVGylDdowZqYsWNFDTsbXxj/DU+GfGTxAVQAc40y+njeABebE
	 3wTn9uki5Lcib9MIntdH5tZQu1Hikp9b8foqbtaQYpOxI32Y24xjOFohYNYF9RPKNe
	 a5fYWyF58a0iA==
Message-ID: <sashiko-outbox-259487@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/2] riscv: dts: spacemit: k3-com260-tq: Enable PCIe
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jennifer Berringer" <jberring@redhat.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261209192408.2214327-3-jberring@redhat.com>
References: <20261209192408.2214327-1-jberring@redhat.com>
 <20261209192408.2214327-3-jberring@redhat.com>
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
Date: Wed, 09 Dec 2026 19:33:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] riscv: dts: spacemit: undefined pcie0_rc label breaks
  k3-com260-tq.dtb build
--

commit 9ab8256d85da16da6bbcb9541616e401c9f78810
Author: Jennifer Berringer <jberring@redhat.com>

riscv: dts: spacemit: k3-com260-tq: Enable PCIe

This commit enables the M.2 PCIe 3.0 x4 slot on the SpacemiT K3 CoM260 TQ
board by adding a 3.3V fixed regulator, enabling combophy, and configuring
the pcie0_rc node.

> diff --git a/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts b/arch/riscv/b=
oot/dts/spacemit/k3-com260-tq.dts
> index 758347f30b3c5..e2c4fedee9b7c 100644
> --- a/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
> +++ b/arch/riscv/boot/dts/spacemit/k3-com260-tq.dts
> @@ -17,6 +17,33 @@ aliases {

[ ... ]

> +&pcie0_rc {
> +	pinctrl-names =3D "default";
> +	pinctrl-0 =3D <&pcie0_1_cfg>;
> +	num-lanes =3D <4>;
> +	status =3D "okay";
> +
> +	pcie@0 {
> +		vpcie3v3-supply =3D <&reg_pci_3v3>;
> +		phys =3D <&combophy 0 PHY_TYPE_PCIE>,
> +		       <&combophy 1 PHY_TYPE_PCIE>;
> +	};
>  };

[Severity: High]
Does this reference to pcie0_rc break building k3-com260-tq.dtb?

Neither k3.dtsi nor any other included dtsi defines a pcie0_rc label or
PCIe host controller node.  Because k3-com260-tq.dtb is built whenever
CONFIG_ARCH_SPACEMIT is enabled, dtc fails to compile the device tree
with an undefined label error.

The SoC PCIe controller nodes need to be added to k3.dtsi before this
board device tree can enable pcie0_rc.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209192408.2214=
327-1-jberring@redhat.com?part=3D2
