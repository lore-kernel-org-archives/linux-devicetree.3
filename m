Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576592;
	b=WOdDpVmbDeRw5ImszyxQjTOkdXQOMBJD02/Lgx53BwHV4Hulvmkolbeazjk+z41dr4xT
	 uHO5xkEh3unRkzd/xvFGS0uwmPCiu9+etrgu67OlFXEoNtzmBAEp8kYabbHLhFhgKcIBx
	 FatCbq1gxZaI492k6rg4mCAjXF7Uo17LcBODJWr/AcX8ZoqJJdsHdfQAAc+gpf3QxK1xd
	 6JuwduhxLNWtoOzoG3zPPmaPKTvBuHwrgp8NS75gJfpanxwkaCd3fzJgV33dsbSo/Pxko
	 PVTRsY0pm5CdOOyjBSG4o/wSFmZxBvFxH5mq5dRK92/2XuQ5WgFSWnWJT/FswfCsDZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576592;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=Jk0bLNgl1+yZdyD14VWlt6lQVq/C/AvudRR3WiUfQ58=;
	b=E7JCveF5vE3L1FVAWq4tKsJpwcr8oC8SIqINkqqbviERgcXnlh2IFjJvfHJ0/USPuPfa
	 QxC/vocLeG/QIH9atRw0qKt8PMJXDKR6oVd/bJr5elCQ1VaC88M+aolmtOLk19DUr8KJ4
	 BQLc1PT/YPb0E6MCLDmIXBCJGkdlq9z2hZXgL8BwtgwtCbrE4ch9NVPqDp6HY/lsHxj8P
	 PxvTTTMZ9GXhhdWvXWVjT3qvV7J4wDE1pH80feAdhQdc+ivZ/WS/S34XPwXWDoLq9Z+Gf
	 6VPD+mJHDEDM5mIIjKqsST35brrV6cXL87YCmd6SpiVHDKD+V+t3y+Ui5vShqK106fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwc5i13W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34354606A31F
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 17:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kwc5i13W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 844581F0092B;
	Sun,  6 Dec 2026 17:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796576591;
	bh=Jk0bLNgl1+yZdyD14VWlt6lQVq/C/AvudRR3WiUfQ58=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Kwc5i13WmNlK8w0Wfg2GZRBA5WFn1fX50oxjU/Jxuh+mu049ImdAKKswP3GBHFwO2
	 P7O6Y59I8PvvQp0w75cXV7d0UHSAsB8oNqguSSCIUJbiPsDqIaD351BSe4ORo8iK8D
	 XbI2kLRaWt7LIwKuEAtkx1UOfZ1oi53ZOpVPpJRMu776b9L4maPTuxK5HXxY3r8emV
	 ueXdiP7l8/xznHCs94V7/peBTM45vxFHBHTUS6Qh0kkBLPDV645z2EwC3pECg528bv
	 R9pJrgtOnZTyifUkccidwjbDB35tGLSZjCHWxD3Q/iZoIjmJRBcupr23l3mtG8ZUlW
	 R7Wh4JfBh83yg==
Message-ID: <sashiko-outbox-252599@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] riscv: dts: thead: th1520: describe the CLINT as
 ACLINT devices
Reply-To: sashiko-reviews@lists.linux.dev
To: "Han Gao" <gaohan@iscas.ac.cn>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-th1520-aclint-v1-4-44c738580a61@iscas.ac.cn>
References: <20261207-th1520-aclint-v1-0-44c738580a61@iscas.ac.cn>
 <20261207-th1520-aclint-v1-4-44c738580a61@iscas.ac.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 17:03:11 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] riscv: th1520 aclint_sswi bypasses CLINTEE check in
  thead_aclint_sswi_probe()
- [Medium] riscv: dts: th1520: removing clint node breaks older firmware
  DT ABI
--

commit f348fc91c1df1ee5ad26eca5980edbdf5ec1e47a
Author: Han Gao <gaohan@iscas.ac.cn>

riscv: dts: thead: th1520: describe the CLINT as ACLINT devices

This patch replaces the TH1520 CLINT node in th1520.dtsi with separate
ACLINT MSWI, MTIMER, and SSWI nodes so Linux can send IPIs through SSWI.

> diff --git a/arch/riscv/boot/dts/thead/th1520.dtsi b/arch/riscv/boot/dts/=
thead/th1520.dtsi
> index b01a94785d870..7ef083909442d 100644
> --- a/arch/riscv/boot/dts/thead/th1520.dtsi
> +++ b/arch/riscv/boot/dts/thead/th1520.dtsi
> @@ -280,13 +280,28 @@ plic: interrupt-controller@ffd8000000 {
>  			riscv,ndev =3D <240>;
>  		};
> =20
> -		clint: timer@ffdc000000 {
> -			compatible =3D "thead,th1520-clint", "thead,c900-clint";
> -			reg =3D <0xff 0xdc000000 0x0 0x00010000>;
> -			interrupts-extended =3D <&cpu0_intc 3>, <&cpu0_intc 7>,
> -					      <&cpu1_intc 3>, <&cpu1_intc 7>,
> -					      <&cpu2_intc 3>, <&cpu2_intc 7>,
> -					      <&cpu3_intc 3>, <&cpu3_intc 7>;
> +		aclint_mswi: interrupt-controller@ffdc000000 {
> +			compatible =3D "thead,th1520-aclint-mswi", "thead,c900-aclint-mswi";
> +			reg =3D <0xff 0xdc000000 0x0 0x4000>;
> +			interrupts-extended =3D <&cpu0_intc 3>, <&cpu1_intc 3>,
> +					      <&cpu2_intc 3>, <&cpu3_intc 3>;
> +		};
> +
> +		aclint_mtimer: timer@ffdc004000 {
> +			compatible =3D "thead,th1520-aclint-mtimer", "thead,c900-aclint-mtime=
r";
> +			reg =3D <0xff 0xdc004000 0x0 0x8000>;
> +			reg-names =3D "mtimecmp";
> +			interrupts-extended =3D <&cpu0_intc 7>, <&cpu1_intc 7>,
> +					      <&cpu2_intc 7>, <&cpu3_intc 7>;
> +		};

[Severity: Medium]
Does removing the existing clint node break DT backwards compatibility
for older M-mode firmware?

th1520.dtsi has shipped thead,th1520-clint / thead,c900-clint since
commit 8e396880a864 ("riscv: dts: add initial T-HEAD TH1520 SoC device
tree").  Older firmware such as OpenSBI before v1.4 cannot match the new
ACLINT nodes and will fail to discover the M-mode timer and IPIs.

The Linux SSWI driver only needs aclint_sswi, so the commit message
should justify replacing clint and breaking older firmware consumers if
this ABI change is intended.

> +
> +		aclint_sswi: interrupt-controller@ffdc00c000 {
> +			compatible =3D "thead,th1520-aclint-sswi", "thead,c900-aclint-sswi";
> +			reg =3D <0xff 0xdc00c000 0x0 0x1000>;
> +			#interrupt-cells =3D <0>;
> +			interrupt-controller;
> +			interrupts-extended =3D <&cpu0_intc 1>, <&cpu1_intc 1>,
> +					      <&cpu2_intc 1>, <&cpu3_intc 1>;
>  		};

[Severity: High]
Can enabling aclint_sswi here bypass the CLINTEE check in
thead_aclint_sswi_probe() and break boot on firmware that has not set
MXSTATUS.CLINTEE?

drivers/irqchip/irq-aclint-sswi.c:thead_aclint_sswi_probe() {
    ...
	if (riscv_cached_mvendorid(0) =3D=3D THEAD_VENDOR_ID &&
	    !(csr_read(THEAD_C9XX_CSR_SXSTATUS) & THEAD_C9XX_SXSTATUS_CLINTEE))
		return -ENOTSUPP;
    ...
}

Because TH1520 CPU nodes define riscv,isa-extensions, riscv_fill_hwcap()
returns from riscv_fill_hwcap_from_ext_list() and skips
riscv_fill_hwcap_from_isa_string(), the only pre-init_IRQ() caller of
riscv_get_mvendorid().

riscv_cpuinfo_init() does not populate mvendorid until arch_initcall,
long after init_IRQ() runs thead_aclint_sswi_early_probe().  So
riscv_cached_mvendorid(0) is still 0, the CLINTEE check is skipped, and
aclint_sswi_probe() claims the IPI virq range.

When init_IRQ() then calls sbi_ipi_init(), riscv_ipi_have_virq_range()
is already true and SBI IPI fallback is skipped, causing S-mode MMIO
faults or broken IPI delivery on firmware without MXSTATUS.CLINTEE.

Before enabling aclint_sswi on TH1520, thead_aclint_sswi_probe() should
query mvendorid directly or boot CPU riscv_cpuinfo should be populated
before init_IRQ().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-th1520-acl=
int-v1-0-44c738580a61@iscas.ac.cn?part=3D4
