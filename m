Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331709;
	b=xScfTsn2UpH9unI/uVgrH9/cVuLsa5AP23mR/REwv18M9tth17CVFxH+V4ozKeD13Qov
	 cJwSXsN5xcYPrWpwFVae8CoYGqhlWtegu5oE8y4zRXJ8TYxBVe/cTUmBzRz1UBCQjUHQl
	 Owy4jyeQBAiL9Og79rUIxtZ4nJehhVL1bT0u61NZkYBxz8L3yy43vH1az5f+S3ihz6htY
	 Kbr0s9WgpJx/3yKIvP6Flg0JMldFSpUTMpVResdneHXNXHbukRR0BO8IX1m9aASnmL6iq
	 A3ivzKokFs0/3eYsrDSguyyo3bYUdUhrC6dmXs+NFJG95wFXU6yPYGlt+vR6Jn4qahQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331709;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=huRrg2WiBjJj5GcYAdU82fLaUXhKxypreyZ9C5jZqdA=;
	b=or0c50HV6T/7lfYH3RlpQzsTbpjOXvIwNb26EK4IawuUwVkUJRkCZJVfZQFsXrMXXTL6
	 B2Z451ZKLfFQf0gTRAn3vvOVZ+34AagWSegKmWgn5Sdw6BweaEwG9r/vUfriNdONLj1dM
	 /f9chPvYnr4E01rHU1R1DkTwPW/HFd9WTiWzwEEDVskdpjpoIxakqWIGOZyXRD6wvOokz
	 UMGuE6B04dXgpRUVDNfeYG/Qxr+4kaWuD8OJp01QCeqDza6cEX0e940jbjDN26+Yy/GJC
	 OnI2e/Ob5ldt0W4OEjPCHAMj8AeCh2RimfYIkUSV5yz5cXgCyD4OJ3WiYaPfMWQrGrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="J+NzOrf/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5265C606A31D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J+NzOrf/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0486F1F01564;
	Tue, 15 Dec 2026 10:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797331709;
	bh=huRrg2WiBjJj5GcYAdU82fLaUXhKxypreyZ9C5jZqdA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=J+NzOrf/bxY4Ban0WKDxL1FBGNbSgXhTBMSyzs3IPmyB7GFvqKU0xQGC/4Or0VLdU
	 eyfupMA9WGfXWR/jth0lmepFcFWft5M6SnnrxvdA4ODpKXHjS/ErzlumWl8BPbxAKB
	 TPETorbe8jPBejKAB21V+YgxOPFV5voBTVb2pCcQmdUHqF10p56aJNFl9bUtXf412S
	 +zwvnrlx1EaERRFGaVf7mh2NRShDDEvB/pwu15nTU2YCoUk32umE5Sir/tVUpFpDgX
	 1sVpk/g9kAXKvoMlGietUaHvteJz2RdRX324b1hsw0ly/QSKZUsMpJGygP1Sa/7MQz
	 WllzkmINzwXaw==
Message-ID: <sashiko-outbox-270421@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: glymur: Fix PDC extended SPI mapping
Reply-To: sashiko-reviews@lists.linux.dev
To: "Troels Vognbjerg" <hekatombe@gmail.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
References: <20261215-glymur-espi-fix-v1-1-a2681f511ba4@gmail.com>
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
Date: Tue, 15 Dec 2026 10:48:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] arm64: dts: qcom: glymur: shifting PDC ESPI base breaks DT ABI
  compatibility
--

commit 1c5b08f7e6578f9a83b67ef121234091b74f792b
Author: Troels Vognbjerg <hekatombe@gmail.com>

arm64: dts: qcom: glymur: Fix PDC extended SPI mapping

This commit updates the extended SPI base in glymur.dtsi's qcom,pdc-ranges
from 4104 to 4136.

> diff --git a/arch/arm64/boot/dts/qcom/glymur.dtsi b/arch/arm64/boot/dts/q=
com/glymur.dtsi
> index 2e347c7e8f432..6e19447ea5763 100644
> --- a/arch/arm64/boot/dts/qcom/glymur.dtsi
> +++ b/arch/arm64/boot/dts/qcom/glymur.dtsi
> @@ -6099,7 +6099,7 @@ pdc: interrupt-controller@b220000 {
>  					  <130 717 12>,
>  					  <142 251 5>,
>  					  <147 796 16>,
> -					  <171 4104 36>;
> +					  <171 4136 36>;
>  			#interrupt-cells =3D <2>;
>  			interrupt-parent =3D <&intc>;
>  			interrupt-controller;

[Severity: High]
Does changing the ESPI base from 4104 to 4136 in qcom,pdc-ranges break
Devicetree ABI compatibility in both directions?

Qualcomm DTS files encode qcom,pdc-ranges as INTID - 32 because
qcom_pdc_alloc() passed GIC_SPI and gic_irq_domain_translate() added 32.
Commit d793f5346645 ("irqchip/qcom-pdc: Handle ESPIs in qcom,pdc-ranges")
dropped that +32 offset for GIC_ESPI, shifting ESPI PDC pins down by 32.

Compensating in glymur.dtsi leaves existing DTBs with 4104 broken on
newer kernels.  Booting a DTB with 4136 on a kernel predating that commit
shifts all 36 ESPI-backed PDC pins up by 32 into INTIDs 4168..4203,
colliding with gpi_dma0 (GIC_ESPI 76..91).

It also mixes INTID - 32 for SPI entries with raw INTID for ESPI entries
in qcom,pdc-ranges, and leaves kalambo.dtsi broken.  Fixing the offset in
drivers/irqchip/qcom-pdc.c:qcom_pdc_alloc() instead, by adding 32 before
comparing against 4096, would preserve DT ABI compatibility for all boards.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-glymur-esp=
i-fix-v1-1-a2681f511ba4@gmail.com?part=3D1
