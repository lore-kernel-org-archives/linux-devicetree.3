Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582917;
	b=JRGD3R/Vq68Iic9/t03feCBFcZqQtQv02J714z4/Rc5Sy4Tcb/0IlY2rPUO+hMPlyUoJ
	 1vMJts7Icd/E1tAWAtZ1XfS1Pm+ysfhMn17Y1EDA0dywvjETh/aNf0IoJ4VS5jaLijAku
	 7K6SWFdRBuRxuI84ku5PXxxSPx9HbRnMY7YYdXlczG0Bh0579f8TzmPF1zil7L7GCKZXa
	 UslitAhSyNhk2VCkTVhXzPYuoU2hkpmfqU+4hTrlKT9EIqHZo/54QLowAJ2fnmyCikU5+
	 rDsGAmfNr5BnVDktbMXLV2++cDdIL/eDX0J467EJktS9YYDmXVLk4R+mkDLF92LVAnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582917;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=n2lrqK97ghmNvNklxoOCx0XlLNmv/670Bu8COsJgI5E=;
	b=GqiTBQW4nb5eenCfDIsZOO9g0zjkPZ8OSu3ivKfw7aJOXJeISzCcj4WjiwpKIGdgZ9Fa
	 EPnw2ApAiLqY3fT7ZuPtUd5c8w7NnpL1Zw3Qephj/isEcL72frwWouJ7K7WbNIvsi6enD
	 hYaaPWCK77790T8HgyU7dT6Of+S+V233vEssoQZEL4RJSZa47tf4mAdv1xdVgGhaNuh02
	 CljR9tALxJiqboRDCWxVZOP4jGlGlwAcdeNVCvujes+E7xAgNzrJv4t0Ap5s3mY0qSt3v
	 YBDsQUXkutGuOTunDi53kRsL6ayCFw0P5EzKM0YTgSh5jMcTPSU+RrmKrh9NtwIcQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsuCL0Vu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8244A606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WsuCL0Vu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E65801F000D9;
	Fri, 18 Dec 2026 08:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797582917;
	bh=n2lrqK97ghmNvNklxoOCx0XlLNmv/670Bu8COsJgI5E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WsuCL0VumKdOKOf5/uxNjCzH6D/65sh63SS8scXAJPBE+VCeaazWTPzXGJtv26yan
	 0ax2tvQxR5ePqzqY+NKzcXqNhAmHb5X2FcY8Jm8pKDd68x22wYObXTd+NMQrPdCviK
	 CJfWYh9AX5Ldly8+WM3GdpPulqtX4iO+BuKAB0uwelOdcSMQ+KIHj5BEum/kMfP89X
	 mY9Wy4eLCgotckNS5B9Y4AsL3XSnwTfgvsegCpDy4CR8vnmAj6y8K9Jy6ZqDI6mTRX
	 EaUVygamMBIbMz8ODwdV2uL3gNi4OM6/6h3hnjslKvdOygVEiSga5CaL6FCfSZwFRq
	 yvKPC24cmqg5g==
Message-ID: <sashiko-outbox-277008@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 2/2] arm64: dts: qcom: nord: add CoreSight debug
 nodes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Guo" <shengchao.guo@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261218082531.536405-3-shengchao.guo@oss.qualcomm.com>
References: <20261218082531.536405-1-shengchao.guo@oss.qualcomm.com>
 <20261218082531.536405-3-shengchao.guo@oss.qualcomm.com>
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
Date: Fri, 18 Dec 2026 08:35:16 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] arm64: dts: qcom: nord: undefined aoss_qmp phandle breaks DTB
  build
- [Low] arm64: dts: qcom: nord: arm,primecell-periphid on tn_ag fails
  schema
--

commit 628e627519e4d4a1947add0323e9e342d1800e47
Author: Jie Gan <jie.gan@oss.qualcomm.com>

arm64: dts: qcom: nord: add CoreSight debug nodes

This commit adds the CoreSight debug and trace topology nodes (CTCU,
STM, TPDM/TPDA, funnels, replicators, TMC sinks, TNoC/ITNoC, and CTIs)
to the Qualcomm Nord SoC device tree.

> diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qco=
m/nord.dtsi
> index fdbe290350ddd..f34e0d097ba54 100644
> --- a/arch/arm64/boot/dts/qcom/nord.dtsi
> +++ b/arch/arm64/boot/dts/qcom/nord.dtsi

[ ... ]

> +		ctcu@10001000 {
> +			compatible =3D "qcom,nord-ctcu", "qcom,sa8775p-ctcu";
> +			reg =3D <0x0 0x10001000 0x0 0x1000>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb";

[Severity: High]
Does this break building the Nord DTBs because aoss_qmp is undefined?

All 104 newly added memory-mapped CoreSight nodes in nord.dtsi reference
clocks =3D <&aoss_qmp>, but no aoss_qmp label is defined anywhere in the
Nord devicetree files, so dtc fails to build both nord-ride.dtb and
nord-rrd.dtb.

Since nord.dtsi is shared between nord-embedded.dtsi and
nord-gearvm.dtsi (which uses SCMI-managed resources), either aoss_qmp
needs to be defined where applicable or the CoreSight clock references
need to be scoped per variant.

[ ... ]

> +		tn_ag: tn@115bc000 {
> +			compatible =3D "qcom,coresight-tnoc", "arm,primecell";
> +			reg =3D <0x0 0x115bc000 0x0 0x3c00>;
> +
> +			clocks =3D <&aoss_qmp>;
> +			clock-names =3D "apb_pclk";
> +
> +			arm,primecell-periphid =3D <0x000f0c00>;

[Severity: Low]
Will arm,primecell-periphid on tn_ag fail dtbs_check?

Documentation/devicetree/bindings/arm/qcom,coresight-tnoc.yaml sets
additionalProperties: false without referencing
/schemas/arm/primecell.yaml# or declaring arm,primecell-periphid, so
schema validation rejects tn@115bc000.

If Nord hardware requires this override, the binding should reference
/schemas/arm/primecell.yaml# with unevaluatedProperties: false;
otherwise this property can be dropped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218082531.5364=
05-1-shengchao.guo@oss.qualcomm.com?part=3D2
