Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739739;
	b=Ud21LZ2cp6HaHXFQyLXR+NflYsGwZNscXogXM0ewwNYjVzBfbWA85ugoqErHviXgJ1F9
	 BpOZbpgEi/5ZZcdd9LF8T6Hilwi4Aq/y9nV2brMa41XCUAfnsu5STMNCuEF8LBaxvNRIC
	 8dkuKrEd/JCWCGR4Gw2RvKGw/jCQZ+OpzPMvL1wx8qp8Ta8ajmaU896kYiyZA6ujokXP+
	 tF4x0s448DIVy6mA8bAmTLOUTQE0F+rr8DZ/VKO8gTPavNLRUuUsM3Tm6nbRCBfze/DDO
	 QrbuL2wcne5kbYa2Q33mpcASztx7xeacVMa1a3JCVC1u9vRtSVtHNV+Fqtknezr0OfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739739;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=1OwJ82ZIVKZQPc+2Cg3peBhs2Kom/4/nak5jI9oH2c0=;
	b=kdm+hs3IIeI2W/0P0vWPyqIM3YgSOn7CvM2EHP3GDL8gb3oZYka022BTgjM41LmUXxTg
	 5OR/7Qhz20mCIMUJImYGPaH+Wn13Lq1qJxjDJ+cJkIYhJ8DX65lFCOoWaXHKhI5O/JFga
	 J9K1Nca24kQjLwVBp8rS3Erraeuwh03yM7hafvqQtHR4q7fJr6tQ2/8lFxlS6tFB+ymvb
	 nc2UP6iwYV96kADmPCDHuSwWh4JmOuy3gg57G2Uai5Dud8JIv755gGLu5gQl1PE1WMmFl
	 76Rxp3ctSoPzn4EmpO28TlhXBRakt/w4FukIpQL9/LnG0+M0Zkvwpb12tQnAYFaDyfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzmyFFLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F35D606A31D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 14:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzmyFFLH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6C5B1F0092B;
	Tue,  8 Dec 2026 14:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796739739;
	bh=1OwJ82ZIVKZQPc+2Cg3peBhs2Kom/4/nak5jI9oH2c0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XzmyFFLHwwLAPxMnis/AVfRt5xDKuxvHAVSbr/EcM6PfGWvqgek2u3FDEsccJScWA
	 WMfpEGEaaGw/vDWVEUqHWPr3J1M3uIJPCujOinJ7SIOQaOphJoU5jToXAaew0PigFh
	 QM26MZfPgOp9a14gMUO9OMg7831ymFUM7Gsj/ygs2887/NdroHJltyN6GVmQhSGLQP
	 XYWi/VAynNTdC/Vi0F5ROMlj9+MKet2wqDzAUwB+8DFCxybkL4uZAHBWwHecncWIX8
	 P/j6fAOBqNnk49uG4WYOtQitVu+66FCAckdnqTK7Gqu7EdjgV7d1ZoIBDuDdS8oRLT
	 rJpsSwF4VVCLw==
Message-ID: <sashiko-outbox-256737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 06/10] arm64: dts: st: add TAMP backup register in
 stm32mp211.dtsi
Reply-To: sashiko-reviews@lists.linux.dev
To: "Patrice Chotard" <patrice.chotard@foss.st.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261208-upstream_nvram_reworked-v7-6-d525bdd0b66b@foss.st.com>
References: <20261208-upstream_nvram_reworked-v7-0-d525bdd0b66b@foss.st.com>
 <20261208-upstream_nvram_reworked-v7-6-d525bdd0b66b@foss.st.com>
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
Date: Tue, 08 Dec 2026 14:22:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] arm64: dts: st: use generic syscon node name instead of
  tamp@46010000
--

commit 350e0fb5dfea502684783029de2ae86f1cca7023
Author: Patrice Chotard <patrice.chotard@foss.st.com>

arm64: dts: st: add TAMP backup register in stm32mp211.dtsi

This commit adds the tamp node and its nvram backup register nvmem cells
to stm32mp211.dtsi.

> diff --git a/arch/arm64/boot/dts/st/stm32mp211.dtsi b/arch/arm64/boot/dts=
/st/stm32mp211.dtsi
> index 4bfd58b26b51b..f9fe99dc90a38 100644
> --- a/arch/arm64/boot/dts/st/stm32mp211.dtsi
> +++ b/arch/arm64/boot/dts/st/stm32mp211.dtsi
> @@ -133,6 +133,37 @@ syscfg: syscon@44230000 {
>  			reg =3D <0x44230000 0x0 0x10000>;
>  		};
> =20
> +		tamp: tamp@46010000 {
> +			compatible =3D "st,stm32-tamp", "syscon", "simple-mfd";

[Severity: Low]
Should this node use the generic syscon@46010000 name instead of
tamp@46010000?

Devicetree guidelines expect generic node names such as syscon, matching
syscfg: syscon@44230000 above and st,stm32-syscon.yaml.  Neither the
binding nor stm32-tamp-nvram.c depends on the parent node name, so
tamp: syscon@46010000 keeps compatibility with phandle users.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-upstream_n=
vram_reworked-v7-0-d525bdd0b66b@foss.st.com?part=3D6
