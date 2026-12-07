Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656950;
	b=eDwW2AyE0MHiYvux5UzVSJq3kiqj7yNhcwlQO62Zh7fP5Oxnn1i6QmC20cXEEvlYenmy
	 uUVw6TNYVXUCuGHG4ES+Yt2mSTCmPW6j7WwBkSXrSVG2omjR7pvbpe6xmZ6rzu8GndxRz
	 QUgaf0S5OaI9aLZdlSCrWowGqDUbQo2GfIdb9L6+zVzeaFsEKkX6pi9QHwsn4ViMkF+sE
	 tkY5infCXDp8KVAJ157IV9Hjq3eikKGriXLDZ/MraBSCeLYDR5YAr+BxC7i5Actby/7v7
	 O8o+DrPasIKgnHM26jHf+q1IxhqaeR/q/2yVluK+SDRVxB61KaFMeWIfBXaVXyUxm8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656950;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=XsVDNUBTrqr3EPRNBrR0mEqhl1NzfhtpvakzWsSBxpY=;
	b=PZc0Jekh8VZwl5hqhzix3gQhW9NhMTbR8VJkEThwtnIkkyC61yaVcrqgPtsIaAW+FtJu
	 GOcZL6/VrMPH+ujJ9aZF+T83e42HMf+/y8n22JDM7RiG5bLsAdAmz+x4z7+OeMpVh9XjQ
	 bIGV1yTNhDOBZWKz6Ctf1z2S1QsJX60vPXTHvw7OKw+mv9Q/Gxh6bLJBzwRiMsGycXoJ8
	 wawn6BvXgBpU7FYe/JFolwtytm88THn+OVQHjxC6tXRf9y6r9sK59uIcctkJ/YADrJcci
	 QL8qDIvgAJ8Pc3DCrDSOngxX5vNijP28rjTDpNRA2AsmITYA364gGX6610aKw3/+1kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgWCvrB4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81137606A68D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DgWCvrB4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B1E51F0093B;
	Mon,  7 Dec 2026 15:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656950;
	bh=XsVDNUBTrqr3EPRNBrR0mEqhl1NzfhtpvakzWsSBxpY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DgWCvrB4oHfc4pRCWwo0ELcIHwkH/J43bFp9OMvRVqw/CKjAbYQ8GbSFhZsoMb5PL
	 A0usRFdb8vwUrN7ui/lgWYZGmYk8CtVM9K/B2wXDQpvU8MgEu/ZUUm5g8eCRxgiY9W
	 1T8ZqqqFQkyHQk/xlKcNtv8P3GH3wYFAaSspR/Z6cRE1NbRy5baEt/CWXPLkgabHsT
	 /nze3BQwNOOnN7FCMdU6Mu/dx1uGedqaHUiYzbEulAuaWMykjwm4BGMwtwq6czRS6D
	 +Tr02aohmYFVyvGK2Ex/tV9hygRxj17LJE0JqkMrqmecPDMSHqZNnTxTQXYcRYJZh4
	 qvqpukqOGwgXw==
Message-ID: <sashiko-outbox-254345@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
Reply-To: sashiko-reviews@lists.linux.dev
To: "Manivannan Sadhasivam" <manivannan.sadhasivam@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 15:22:29 +0000
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] arm64: dts: qcom: moving vreg_nvme breaks NVMe boot without
  pwrseq-pcie-m2
- [Low] arm64: dts: qcom: pciclass,0604 for pcie6a_port0 belongs in
  hamoa.dtsi
- [Low] arm64: dts: qcom: commit message omits vddpe-3v3 removal and
  pwrseq dependency
--

commit f7042c9bc215176ac011269b7d3de5c0ca14c97b
Author: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>

> arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s: Describe the PCIe M.2 Ke=
y M connector
>
> This platform has the PCIe M.2 Mechanical Key M connector to connect the
> SSDs over the PCIe interface. Hence, describe the connector node and link
> it with the PCIe 6 Root Port node.
>
> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.=
com>

[Severity: Low]
Should the commit message mention removing vddpe-3v3-supply from &pcie6a,
adding compatible =3D "pciclass,0604" to &pcie6a_port0, and that NVMe 3.3V
power control is moving to pci-pwrctrl-generic and pwrseq-pcie-m2?  It also
refers to the PCIe 6 Root Port rather than PCIe 6A.

> diff --git a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi =
b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> index 9964b377f7e38..00b69124f35b6 100644
> --- a/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi
> +++ b/arch/arm64/boot/dts/qcom/x1e78100-lenovo-thinkpad-t14s.dtsi

[ ... ]

> @@ -1283,8 +1305,6 @@ &pcie5_port0 {
>  };
>
>  &pcie6a {
> -	vddpe-3v3-supply =3D <&vreg_nvme>;
> -
>  	pinctrl-0 =3D <&pcie6a_default>;
>  	pinctrl-names =3D "default";

[Severity: High]
Does removing vddpe-3v3-supply from &pcie6a break NVMe boot when
pwrseq-pcie-m2 is not built in or present in the initramfs?

With the OF graph port on &pcie6a_port0 and vpcie3v3-supply on
nvme-connector, pci_pwrctrl_is_required() returns true and
slot_pwrctrl_probe() calls devm_pwrseq_get(dev, "pcie").

CONFIG_PCIE_QCOM selects PCI_PWRCTRL_GENERIC, not
CONFIG_POWER_SEQUENCING_PCIE_M2, which has no default, depends on
CONFIG_SERIAL_DEV_BUS, and is =3Dm in arm64 defconfig.

Without pwrseq-pcie-m2 available before rootfs mount,
pci_pwrctrl_power_on_device() defers indefinitely and blocks pcie6a and
NVMe rootfs enumeration.

Separately, on older kernels without pcie-m2-m-connector support booted with
this DTB, vreg_nvme only sets regulator-boot-on, so regulator_late_cleanup()
disables it and cuts 3.3V power to the live NVMe SSD mid-boot.

[ ... ]

> @@ -1299,8 +1319,16 @@ &pcie6a_phy {
>  };
>
>  &pcie6a_port0 {
> +	compatible =3D "pciclass,0604";

[Severity: Low]
Should compatible =3D "pciclass,0604" for pcie6a_port0 live in hamoa.dtsi
instead of this board dtsi?

PCI class 0604 is a fixed property of the Hamoa SoC Root Port, and
hamoa.dtsi already sets it on pcie3_port0 and pcie4_port0 as in commit
3991b7a78c8b ("arm64: dts: qcom: hamoa: Add compatible to the PCIe Root
Port").  Moving it there avoids duplicating it across other Hamoa boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-pci-m2-gly=
mur-dts-v1-0-adf125da736d@oss.qualcomm.com?part=3D1
