Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798314679;
	b=gHW5X0Qh4CSjyv68eEz0lYFzXIElzJBckmGLhCIp0KZ2bkUHBoE60bKIciSlRn1x0oto
	 Di9HmjJGv6EgbPKfuNWow908PWO5jOFg7N954A+Tm09u+zDri9fvfKvH5rQcuhbRFdZzw
	 Ad/48U5j0htS3hjufVVwMG5rqD25fPLJMR6K1ft2JYmC99LjgWDhdc4WCxG1OYOj8sJuR
	 +bit+LqhsQgOxwUE7frL+JlThy1k8W8x0tPUf+FK0+alnsrrqTBtIWOBhlbBUzlBPBXR9
	 p0vcnFIdsUCaX/tUoE39uUB4DFAK1DyjH8ZEqtpMWgUztQDQCNqFZFfESFeFlfg/xhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798314679;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wZbka2SubEfHgD8CGFAvbuM8RwYyQgwzPj4ZbGaqhLM=;
	b=RVVTAl8wFKU4ii1330lGRu2+xaYubX9YILDCCcVrZbDefhj5pCCAhkjQlh85c01ybssr
	 2xaV9sIW31sFwpd93e1IBmy9dtZVlLxzSujDCvnpGo7x2Do7i5OYynxlA2pinNDnrY0+Q
	 9nduFKvIz3gWOl7lgBxvcmCxRUArbX0SeBUoezKxQw2x/qE57L6k23s9p3L4LSlNmt4gq
	 Zcn5IWaUbya+3ueRMYrgGs6Ul1bO5o2j+FeI6rdGvWQl4KsU9aLryL/4PTXkAYdLW/L7a
	 aa6vc9yHRxUpVinBZhGNa9CXb/ApSUqsWs+3uBaBB1ggeUSq1jqCYiUgT/wKqXDcomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3YhxXjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A761606A31A;
	Sat, 26 Dec 2026 19:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E3YhxXjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B06D1F000D9;
	Sat, 26 Dec 2026 19:51:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798314679;
	bh=wZbka2SubEfHgD8CGFAvbuM8RwYyQgwzPj4ZbGaqhLM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E3YhxXjddpcYRVq5ROfyQ5RRhtC31gPdzdp4y9R4K/BO2FC1n86umywdYolF/LjDR
	 38NwGGgAeYWfm/kfMhFCugRe55TLXTlTAXOEwrG0yEVmJmCqmZ5S/tSJi05I06Z0jx
	 HJiNRHVP6BQ/FP4IMkF/ope26ZB3oS/jb9JYAVdr8itwTtTfYrEgpSapIj58NJYM7R
	 Sp6C05EAZkwr1BhRtuO9OavvCwQ2mINirjsZzsbm2gilbpBTHZ2dPFanXWRogTHUpS
	 itGR1RD2r9oepGZkmaTsnNhTlDk48LHQ2dg3E3NhCbTQFvc5HWhtHJijXuYnybwIHp
	 ItZbb+48mSvgw==
Message-ID: <sashiko-outbox-289222@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/5] arm64: dts: qcom: qdu1000: Add sdhc dll-presets
Reply-To: sashiko-reviews@lists.linux.dev
To: "Monish Chunara" <monish.chunara@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
References: <20261227-sdhci_dll_presets-v7-0-d1dce62f3ddd@oss.qualcomm.com>
 <20261227-sdhci_dll_presets-v7-5-d1dce62f3ddd@oss.qualcomm.com>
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
Date: Sat, 26 Dec 2026 19:51:18 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] mmc: sdhci-msm: sleeping readl_relaxed_poll_timeout() under
  host->lock
- [High] arm64: dts: qcom: qdu1000: dll_config presets defeat
  sdhci_msm_dll_init() reset
- [Medium] arm64: dts: qcom: qdu1000: removing legacy DLL props breaks
  DT compatibility
- [Low] arm64: dts: qcom: qdu1000: unused 0x0 DLL_CONFIG_2 preset
  creates DT ABI hazard
- [Low] mmc: sdhci-msm: broken CORE_CLK_PWRSAVE restore check in
  sdhci_msm_dll_init()
--

commit 4cdc6633ecb41e8d21709cab7bbbf6059f813c41
Author: Ram Prakash Gupta <quic_rampraka@quicinc.com>

arm64: dts: qcom: qdu1000: Add sdhc dll-presets

This commit replaces the qcom,dll-config and qcom,ddr-config properties in
the QDU1000 SDHC node with qcom,dll-presets.

> diff --git a/arch/arm64/boot/dts/qcom/qdu1000.dtsi b/arch/arm64/boot/dts/=
qcom/qdu1000.dtsi
> index 30a18360ef2a2..38c557bd27542 100644
> --- a/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> +++ b/arch/arm64/boot/dts/qcom/qdu1000.dtsi
> @@ -913,8 +913,8 @@ sdhc: mmc@8804000 {
> =20
>  			bus-width =3D <8>;
> =20
> -			qcom,dll-config =3D <0x0007642c>;
> -			qcom,ddr-config =3D <0x80040868>;

[Severity: Medium]
Does removing qcom,dll-config and qcom,ddr-config break backward
compatibility with older kernels?

Older kernels without qcom,dll-presets support read these properties in
sdhci_msm_get_of_property() and will fall back to DDR_CONFIG_POR_VAL
(0x80040873 instead of 0x80040868) and dll_config =3D 0 when booted with
this DTB.

The binding allows qcom,dll-presets to coexist with the legacy properties,
and newer kernels ignore them when artanis_dll is set.  Keeping both
preserves compatibility, and their removal is also not mentioned in the
commit message.

> +			qcom,dll-presets =3D <0x000f64ec 0x0 0x01 0x2c010800 0x80040868>,
> +					   <0x0007642c 0x0 0x10 0x2c010800 0x80040868>;

[Severity: High]
Can enabling qcom,dll-presets trigger a sleep-in-atomic bug in
sdhci_msm_dll_init()?

This property sets msm_host->artanis_dll =3D true on QDU1000, making
sdhci_msm_dll_init() (from commit "mmc: sdhci-msm: Rectify DLL programming
sequence for SDCC") reachable during HS200 tuning and HS400 calibration.
That function calls the sleeping readl_relaxed_poll_timeout() while holding
host->lock with IRQs disabled:

drivers/mmc/host/sdhci-msm.c:sdhci_msm_dll_init() {
	...
	spin_lock_irqsave(&host->lock, flags);

	/* Set CK_OUT_EN bit to 1. */
	config |=3D CORE_CK_OUT_EN;
	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);
	...
	rc =3D readl_relaxed_poll_timeout(ioaddr +
					msm_offset->core_dll_status,
					dll_lock,
					dll_lock & CORE_DLL_LOCK,
					10,
					100);
	...
}

Because sleep_us is non-zero, readl_relaxed_poll_timeout() runs
might_sleep_if() and sleeps via usleep_range() in atomic context, risking
an oops or deadlock.  Should sdhci_msm_dll_init() use
readl_relaxed_poll_timeout_atomic() or release host->lock around the poll?

[Severity: High]
Do the dll_config preset values (0x000f64ec and 0x0007642c) defeat the DLL
reset and enable sequence in sdhci_msm_dll_init()?

Both values have CORE_DLL_EN (BIT(16)) and CORE_CK_OUT_EN (BIT(18)) set
and CORE_DLL_RST (BIT(30)) and CORE_DLL_PDN (BIT(29)) cleared.  Right
before the 52 us hold in sdhci_msm_dll_init(), the driver writes
msm_host->dll[index].dll_config verbatim to core_dll_config:

drivers/mmc/host/sdhci-msm.c:sdhci_msm_dll_init() {
	...
	config =3D msm_host->dll[index].dll_config;
	writel_relaxed(config, ioaddr + msm_offset->core_dll_config);

	/* Wait for 52us */
	spin_unlock_irqrestore(&host->lock, flags);
	usleep_range(60, 70);
	...
}

That immediately deasserts CORE_DLL_RST and CORE_DLL_PDN before the 52 us
wait and enables CORE_DLL_EN and CORE_CK_OUT_EN while
CORE_DLL_CLOCK_DISABLE is still set, turning the subsequent reset-release
and enable writes into no-ops and risking DLL lock failures or CRC errors.

Should sdhci_msm_dll_init() preserve CORE_DLL_RST | CORE_DLL_PDN and mask
CORE_DLL_EN | CORE_CK_OUT_EN when loading the preset (or write it before
asserting reset, like msm_init_cm_dll())?

[Severity: Low]
Is putting 0x0 in the DLL_CONFIG_2 column safe for the DT ABI?

sdhci_msm_dt_parse_dll_info() parses that cell into dll_config_2, but
sdhci_msm_dll_init() never reads it and instead read-modify-writes
core_dll_config_2 using hardware POR bits such as CORE_FLL_CYCLE_CNT.

The binding defines this cell as the DLL_CONFIG_2 register value without
documenting 0x0 as a "leave unchanged" sentinel, so any consumer that
honors it would clobber core_dll_config_2.  Should DLL_CONFIG_2 be dropped
from the property, documented with 0x0 semantics, or given real values?

[Severity: Low]
Will the CORE_CLK_PWRSAVE restore path in sdhci_msm_dll_init() ever run?

sdhci_msm_dll_init() clears CORE_CLK_PWRSAVE in place on the saved
core_vendor_spec value before writing it, so the check at the out: label
is always false:

drivers/mmc/host/sdhci-msm.c:sdhci_msm_dll_init() {
	...
	core_vendor_spec =3D readl_relaxed(ioaddr + msm_offset->core_vendor_spec);
	...
	core_vendor_spec &=3D ~CORE_CLK_PWRSAVE;
	writel_relaxed(core_vendor_spec, ioaddr + msm_offset->core_vendor_spec);
	...
out:
	if (core_vendor_spec & CORE_CLK_PWRSAVE) {
		/* Reenable PWRSAVE as needed */
	...
}

Writing (core_vendor_spec & ~CORE_CLK_PWRSAVE) without modifying the saved
value would preserve the original bit for the restore check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-sdhci_dll_=
presets-v7-0-d1dce62f3ddd@oss.qualcomm.com?part=3D5
