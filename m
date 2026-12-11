Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796986986;
	b=0ng+zvoyIjQHNPCXAHxwIbODwfG7zPbM3ZRsiEYtIR2gLJD2/KqsUbLQ2xC0Jcaj0ngh
	 ynpQvvAyyowToQHIOXZUsWKqoASKejWNYKHaJS6Whkk9YgqePVFMNspcL1sce0H83SBwo
	 dwb9qUYBxBqweVLcXmUtxqy5jkAgV+d6Jh9WpMSEwGSGSgRg+a4kHeYE3TSLFNfdJwkmd
	 qQbMPIYmnyZoYnKmRMM2npV4GQKd60CYLTrEDMaCqKJqpO3/2vSBPmsZ6+hA4UBh21h6c
	 CL2ElZJoGyGUlox9SDJYUp1qdM74/FwQ70+b/cUOyM3+3ABH7qxgvaM3mPqfdVKr+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796986986;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=apHBJt3IVjjAsAEo2l1jeGdGi5Rlvdo/Rz4Wpr8j2rE=;
	b=KZ85h2jM7N/Swx8Ku3pDyQzJc2Eh+TgKG7orFz3dyJbeW25HiSRVSgjf9KXdFNTmlodJ
	 rGjAFNO0VsZ53g5V5Gnv8ClogVVWZ6brPbp7mzwdPR4pM4s82LCJHEgPDgZO5A8KpBXLZ
	 oxUFeXHrjREbLF1R7ZDSBICX9Y3K34sgKPWqA8GnF06qa2pbx6JZzwSXMsCeBQaEZa7aK
	 52MGRsXGthyEa2WyuvY63zLB86cqZGFUUwv7SjgCJH3oUK9B8pNabRlXQK/OAEYVR7xuU
	 DqLc4omCyrG/iTeXHyK2GjI8W01XFnkdpNpGoCLxXBkHTmX9oeohJqSJWAmIzKzOz8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="W/yKUqRK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42290606A329
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:03:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W/yKUqRK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B297D1F0093B;
	Fri, 11 Dec 2026 11:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796986985;
	bh=apHBJt3IVjjAsAEo2l1jeGdGi5Rlvdo/Rz4Wpr8j2rE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=W/yKUqRKvsm++6QY/oZp7a2cgkU8HJtcPwdwp1LA91A/KiuDXyr47Pvdyn/Oy71gm
	 PZxiTkVzmXmSLAhFOBxoIAEZmFcNBQYJZ60HfKZQW/gClBOCEkTXY/gauE7JORwuk3
	 o4cAGPh9Qv2emS/I0sxkM9IkO+U5yNTqNM0QX+S4zhKCTdPIp918GqxS/ApF1mLSiI
	 mlSAS7oHsNYZ1cyagvs7yJXh88QPe8xFSkerZbmpLj8hX3ODHQBIDGn0ZJPNGnWKSj
	 RK86i7wAsp3HV1ltqvVADANGBjZIn838UdfV/5W3F7bQOxmmXSXVqNTU9OCJUcp9+q
	 +2Nn9W/IU7eng==
Message-ID: <sashiko-outbox-263203@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 3/3] arm64: dts: mediatek: add Genio 520-EVK board
Reply-To: sashiko-reviews@lists.linux.dev
To: "Louis-Alexis Eyraud" <louisalexis.eyraud@collabora.com>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261211-add-mediatek-genio-520-720-evk-v4-3-4f5a980f5f61@collabora.com>
References: <20261211-add-mediatek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com>
 <20261211-add-mediatek-genio-520-720-evk-v4-3-4f5a980f5f61@collabora.com>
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
Date: Fri, 11 Dec 2026 11:03:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] arm64: dts: mediatek: missing mt8189-pinfunc.h breaks DTB
  build
--

commit b58c22b99a8593f603fdd5e79cd0e4da5a420a24
Author: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>

arm64: dts: mediatek: add Genio 520-EVK board

This commit adds the devicetree for the MediaTek Genio 520-EVK board
based on the MT8371 SoC and hooks mt8371-genio-520-evk.dtb into the
arm64 MediaTek devicetree Makefile.

> diff --git a/arch/arm64/boot/dts/mediatek/mt8371-genio-520-evk.dts b/arch=
/arm64/boot/dts/mediatek/mt8371-genio-520-evk.dts
> new file mode 100644
> index 0000000000000..88ab8c385ac15
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt8371-genio-520-evk.dts
> @@ -0,0 +1,32 @@
> +// SPDX-License-Identifier: (GPL-2.0 OR MIT)
> +/*
> + * Copyright (c) 2025-2026 Collabora Ltd.
> + * Author: Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>
> + */
> +/dts-v1/;
> +
> +#include "mt8189.dtsi"
> +#include "mt8391-genio-common.dtsi"

[Severity: Medium]
Does this break make dtbs because mt8189-pinfunc.h is missing from the tree?

mt8391-genio-common.dtsi includes mt8189-pinfunc.h and references its
PINMUX_GPIO* macros, but that header is not present anywhere in the
repository.  Since arch/arm64/boot/dts/mediatek/Makefile adds
mt8371-genio-520-evk.dtb to dtb-$(CONFIG_ARCH_MEDIATEK), preprocessing
this file fails unconditionally when building arm64 devicetrees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-add-mediat=
ek-genio-520-720-evk-v4-0-4f5a980f5f61@collabora.com?part=3D3
