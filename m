Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795930122;
	b=Lmo/SYGJKWsJozWEdip7wy9M/rR9H81Zekn4DhmcDJXRVgu2Xfosd6S9eE2ZKZ+vu1sS
	 ej7jMZp/momVcxBtxgWyPnzahkiALi1YerAZP5TprkOSG1vNmzbCMyZE2CRBUpq7qqYSn
	 REfQ+WBNCgZpl4dtqgWhEpC5YL2cKvRmNPncIQ5E+0AitUho1ZVNeRpFogO//3G4gGNpE
	 IyvzvSnpLXaTvYP67B6+BQxw3vSu9Nz5cjmnlIM9xsTYagecdZ3FPhMAu5+26DgVmzgE1
	 /l+f3mCjMM2DBrRaPpkO+qWF+yA6SxZfU0on0VbM18+aWGuU/+MfIGZ1sqmXXGvonDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795930122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+0a1yub2+kpPE1mTFG2ek24pVTuYsnp3z0H+5C2u6tI=;
	b=hSOc9VG09IRAfM2UjhWbUGQVMGobHLPkortDA4eo1OuT51PkLDwRaPPt28O30rB5jKhs
	 knBx309i7UpTZaxR89SX991/Qo+48XwldC+QjewEASJGSY4mbWFgsb3MKjCDYhof3rZVp
	 lUzAOwZ49lDM0ZyW//x2XFEtW4ZgiW96aHJbFFy1NR6joi0NhecwqNf5uJn+i8vG3un7J
	 hgIHJxSn04+kgVB0x9Dblmd9aAUc5YcQD10kGFIqgqSakgB2tB2IzLLF67ET++yVwwgzO
	 fNbl8LdgXMTuHtIMDD7GGqWmr6XlrNENOKdDwrY8ZeqfjxXyOarzYMSDcvYMgZXwDAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P0fcB/pH";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E2C606A326
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 05:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E2C606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0fcB/pH
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4395d31228so1605900866b.1
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 21:28:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795930121; cv=none;
        d=google.com; s=arc-20260327;
        b=mi7J+gUYiFBzjJkKRdxblX6Dg74Y9BNNBxGBz6+bIt3Uc8SAcdtySLMcB+OT4gSH5I
         vvaLc9ht/BGrpgjCk/VIpdUWXY37h887Rdt7rSlNSQoPpPcMmoF/OQ05HYYXHfeyXARr
         1kfx9+JGpy9mbPL7+3+k/d7suhY+OHI8t2O0SzAJGEyUYyL3RBCetMLaOsOrKyyfi00D
         kCmGchYbVpuWxgdEACRArpvZKgsD+76H0zOQ8SaV3XzuUH6QutXdtJc2Au6Gc6JZNxdi
         ruYVmZkw4xHekDJitCdnP2p/RO/IxDmu47yafXbh1C7KWOuhvv+xaQHI23VBlNY02X1y
         HKQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+0a1yub2+kpPE1mTFG2ek24pVTuYsnp3z0H+5C2u6tI=;
        fh=Jf1mkleqTBMoZy+rdELucaTZzhwGn5ZMaVH4CLHa/I0=;
        b=rAGpb3psfZ4EqNhwNcMztNxKzaFKz3HmTBOdHCTCQ4zu0T8aYkrQc5/CkHTHw7nRj9
         2+5xfZ4k/8RiwDLkVRj+xdNPdAwPktL++qBJVMPvPln0gpEQwBd0sl7HfIB/CYcsoOdZ
         JcYGICM5F1zdq33AJP+EIdJpeF3XPOHg/j+GIR8dkCfhG/4HHLALjmFXU87ONQj6mzQe
         z51iARuhtpdrMhr0JuesdEAHlg7U6ANH1wkn2ufAkX5U5TLhgMEHU77ZgO3VPSsPcjam
         CmchIL9EgydyuF4CMbX0nYtFobTwTLw1j1n4CcIiw2nJ3jsX7qUHgxmeJ7YIEWsWn0MF
         ewcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795930121; x=1796534921; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0a1yub2+kpPE1mTFG2ek24pVTuYsnp3z0H+5C2u6tI=;
        b=P0fcB/pHOQDG9q5I5FnoNNYSiOgAyTjq2Z/tt0mJTLpPz4+vZyAgO1hiz2crjLQLDA
         O8Pjha5ZTPruSTo36xiPtZsHx2kkOGD47/+zj9vgaxsuf7N66ohpzQlrJOZV8IsJf6U3
         jDllA/yZfuY2go5MjIi8RdroEAf+77zcNq0ONk7Sxy2BlQ+bf5f2p/1QK5YWrA3sz/nU
         gWUA2FGHuZZtxkKOhirDVT8OUAPt8QKaCt+1JXQbkvJLLFyx9sxMnVmixH5oTm4Q6Zxt
         wYN5dJL14RfYwQqvaTu5ieCUbXZpq0LacCQVeW7WUkT37glg3jvmKpJITIwgF7W9YnyG
         TfOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795930121; x=1796534921;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+0a1yub2+kpPE1mTFG2ek24pVTuYsnp3z0H+5C2u6tI=;
        b=FmMRPBIGWJeJUwCspJgeq6NqSm6ODTwtCqBxuJWyGcj3odmWR816y9Whz0v9pYb/wZ
         lbkc81bS0oYaqwsLEFx715P9QArcy25LMw3y9Xli9fJZIWz6WZ6z7Kp4CgiqvFqLEGXL
         tdYCi4mIxsa6tcfnCy25SQ3sSZDZ79yP0xM2hGK4yZ8o1SBuLPk4pqViMNaekrtkyvms
         swSXKpwe1w+8CEVXm1KN6496/H4FRpr635/q58DxBC/sopWGJwADnuQEzH19B8RTDlNe
         j6g6W33SsbewUHBmeFb3N6s16OLLZzcfDHVx6oH4v3n+pAAG9vPSIKhTJy3UFvhlJy+X
         a1bw==
X-Forwarded-Encrypted: i=1; AL+hErGLxpk33XqOeE+DPhcN33CLx9iiYCHVgjn2ti2WuaiT9U3MeJn9sVvwTwMN6eJfZtoIYblnzhExLRI3@vger.kernel.org
X-Gm-Message-State: APuU4Z8P68OFgUk8FJ2DJzpMR1M0wdq92JP29Y6c8f/qPKTwFkj91DLQ
	F6pL8hmlarOYT57cay7iDtWhUGQ5XNHsAzf4H8LVFfXyCl+GNxLifY3DeE6HAByjoM0gL5d2ymK
	jHcJVHDTAXG0qm2sqKAY2d1ai4QFZZq4=
X-Gm-Gg: AZFdTZc6QMRyJ/BzvExOgGUGU1zhr8YIOv7sraeTSxJJ5/mJQH+fMnWcPiuEtarG05m
	2WAEIewrIVFoKaDTdWoIJ3W3Id7ISzNH6YPyFrFLc+InmEdGOYEUE8q93ip8wtPqDbk4oH4zWAw
	Ag2ipYy92WzhdosMKoAQORflArTMzsKC47uvbPRv9+GIlw/c2ugrNLT5Wl6kDtkq7xTkR9vfdma
	TWS43txNXvA8enA/rUrAAbaR9JtYkwD2qdmD2SiFK3ioMuvQVMslNlZ6hiZU8BP4b1WJf2tIbK8
	T9WCRFAE6lnh3o+cR7j1tP5KCoK9uCnEpS38EqEjTJxz1HuKdU4wKk9FLfyQfOJuIU4Rjc36cha
	P6tSYXCh4hwxHKwhKG4w1i3yCi1RWVpq8tglEFOswP0pNQ8+LFuIslyrCqq5Kup0B0T6JRrY07b
	Xud2t9huTE+vx/XPdKU0v525rY4KMu3LZL9Q3tRUUqKhNfSg==
X-Received: by 2002:a17:906:d54d:b0:c51:cbde:cbd7 with SMTP id
 a640c23a62f3a-c51cbded0bbmr812746666b.17.1795930120492; Sat, 28 Nov 2026
 21:28:40 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-sm7250-v15-0-492014ec0a52@gmail.com>
In-Reply-To: <20261126-sm7250-v15-0-492014ec0a52@gmail.com>
From: Sreeshankar K <sreeshankar0910@gmail.com>
Date: Sun, 29 Nov 2026 10:58:28 +0530
X-Gm-Features: Aa3M54pF6q18yQUobQnwaUX3n4srkMhXTg5xU4Ly8dj3Ez0n20mPez2oCohWU9M
Message-ID: <CAA-+ukL0g9_ODtW3Ww-nmMAkziCZktxj6W1FCib14Jc1QOPteg@mail.gmail.com>
Subject: Re: [PATCH RESEND v15 0/8] Add initial support for Qualcomm SM7250 SoC
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Amit Kucheria <amitk@kernel.org>, 
	Thara Gopinath <thara.gopinath@gmail.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
	Lukasz Luba <lukasz.luba@arm.com>, Konrad Dybcio <konradybcio@kernel.org>, 
	Robert Marko <robimarko@gmail.com>, Guru Das Srinagesh <linux@gurudas.dev>, 
	Viresh Kumar <viresh.kumar@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-pm@vger.kernel.org, 
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"

On Thu, 26 Nov 2026 at 10:28, Sreeshankar K <sreeshankar0910@gmail.com> wrote:
>
> This patchset introduces foundational upstream support for the Qualcomm SM7250
> SoC (internally codenamed Lito).
>
> SM7250 is an ARMv8.2-A platform manufactured on a 7nm process, featuring an
> octa-core Kryo 475 CPU configuration (1x Prime Cortex-A76, 1x Gold Cortex-A76,
> and 6x Silver Cortex-A55) and Adreno 620 GPU.
>
> This patchset is organized as follows:
> > Document relevant device tree bindings (SoC ID, Kryo 475 CPUs, SCM, PDC,
> RPMh clocks/power domains, GCC and cpufreq hardware).
> > Add driver support for SM7250 in socinfo, rpmh-clk, rpmhpd, and GCC.
> > Add the base SoC DTSI (sm7250.dtsi) defining the cpus, PSCI,
> interrupt controllers, clock providers, power domains, and reserved memory.
>
> >-----------------------------------------------------------------------------<
> Merged patches:
> dt-bindings: arm: qcom,ids: Add SoC ID for SM7250
> soc: qcom: socinfo: Add SM7250 SoC ID
> dt-bindings: clock: qcom,rpmhcc: Document RPMHCC compatible
> clk: qcom: rpmh: Add SM7250 rpmh clocks
> dt-bindings: power: qcom,rpmhpd: Document RPMh power domain for SM7250
> pmdomain: qcom: rpmhpd: Add RPMh power domains
> dt-bindings: arm: cpus: Document Kryo 475 CPUs
> dt-bindings: interrupt-controller: qcom,pdc: Document SM7250 PDC
>
> Pending patches:
> dt-bindings: clock: Add SM7250 global clock controller
> clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> dt-bindings: thermal: lmh: Document SM7250 LMh
> thermal/qcom/lmh: Add support for Qualcomm SM7250
> dt-bindings: firmware: qcom,scm: Document SM7250 SCM
> dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
> arm64: dts: qcom: Add SM7250 devicetree file
> >------------------------------------------------------------------------------<
>
> Changelog [v15]:
> [PATCH v15 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> > Update the patch to fix apply conflicts with Linux 7.4-rc3
>
> Link [v14]: https://lore.kernel.org/linux-arm-msm/20261106-sm7250-v14-0-7d167e993f9c@gmail.com/t/#t
> Changelog [v14]:
> Fixed various issue found from Sashiko's review, Link: https://sashiko.dev/#/patchset/20261104-master-v13-0-355b65c6f764%40gmail.com
>
> Link [v13]: https://lore.kernel.org/linux-arm-msm/20261104-master-v13-0-355b65c6f764@gmail.com/t/#t
> Changelog [v13]:
> Fixed various issue found from Sashiko's review, Link: https://sashiko.dev/#/patchset/20261104-master-v12-0-57fbe9eef978%40gmail.com
> [PATCH v13 3/8] thermal/qcom/lmh: Switch to match data for SoC CPU-to-node mappings
> > Switch to match data mapping instead of hardcoded 4-4 cpu configuration.
> [PATCH v13 5/8] thermal/qcom/lmh: Add support for Qualcomm SM7250
> > Add 6-2 cpu configuration LMh support for SM7250 SoC.
> [PATCH v13 8/8] arm64: dts: qcom: Add SM7250 devicetree file
> > Place the nodes in acesending order.
>
> Link [v12]: https://lore.kernel.org/linux-arm-msm/20261104-master-v12-0-57fbe9eef978@gmail.com/T/#t
> Changelog [v12]:
> [PATCH v12 1/6] dt-bindings: clock: Add SM7250 global clock controller
> > Move dt-binding definition to qcom,gcc-sm8250.yaml. The device tree
> schema of SM7250 matches with SM8250 for clock-controller node.
> [PATCH v12 5/6] dt-bindings: thermal: lmh: Document SM7250 LMh
> > Add LMh compatible.
> [PATCH v12 6/6] arm64: dts: qcom: Add SM7250 devicetree file
> > Remove cluster wise sorting of cpus.
> > Add LMh node.
>
> Link [RESEND v11]: https://lore.kernel.org/linux-arm-msm/20261029-master-v11-0-2c29e382162c@gmail.com/T/#t
> Link [v11]: https://lore.kernel.org/linux-arm-msm/20261016042432.824-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v11]:
> [PATCH v11 2/5] clk: qcom: Add Global Clock Controller (GCC) driver
> > Drop hw_ctl clock branches
> > Populate default values for GDSCs
>
> Link [v10]: https://lore.kernel.org/linux-arm-msm/20261015051926.13752-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v10]:
> [PATCH v10 2/6] clk: qcom: Add Global Clock Controller (GCC) driver
> > Update .halt_check and .ops are per the review.
>
> Link [v9]: https://lore.kernel.org/linux-arm-msm/20260901092447.3028-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v9]:
> [PATCH v9 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> > Make all clk_init_data instances const across the driver.
>
> Link [v8]: https://lore.kernel.org/linux-arm-msm/20260901070717.20513-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v8]:
> Same as v7. Resending the full patchset as v8 due to a transmission interruption during v7.
>
> Link [v7]: https://lore.kernel.org/linux-arm-msm/20260901064357.20055-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v7]:
> [PATCH v7 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> > Fixed missing (struct device *dev) in gcc_sm7250_clk_regs_configure
>
> Link [v6]: https://lore.kernel.org/linux-arm-msm/20260824150156.1310-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v6]:
> [PATCH v6 04/13]: clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> > Make all clk_init_data instances const across the driver.
>
> Link [v5]: https://lore.kernel.org/linux-arm-msm/20260824130437.2771-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v5]:
> [PATCH v5 13/13]: arm64: dts: qcom: Add SM7250 devicetree file
> > Reformat multi-entry phandle lists (domain-idle-states) to '<&a>, <&b>'.
> > Reformat multi-entry tuples and string lists (qcom,pdc-ranges, qcom,tcs-config, reg-names)
>   to one item per line.
> > Enable QUPv3 wrapper globally by dropping 'status = "disabled"'.
> > Move compatible property to first.
> > Remove clock-frequency property for timer.
>
> Link [v4]: https://lore.kernel.org/linux-arm-msm/20260821154030.2514-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v4]:
> [PATCH v4 04/13] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> > Update .fw_name with .index
> [PATCH v4 13/13] arm64: dts: qcom: Add SM7250 devicetree file
> > Added missing capacity-dmips-mhz and dynamic-power-coefficient for cpu@300
> > Added power-domains for cpus and apps_rsc
>
> Link [v3]: https://lore.kernel.org/linux-arm-msm/20260821081125.4522-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v3]:
> [PATCH v3 04/13] clk: qcom: Add Global Clock Controller (GCC) driver for SM7250
> > Updated the way of registering critical clocks.
> > Made some more clock critical.
>         GCC_VIDEO_XO_CLK
>         GCC_CAMERA_XO_CLK
>         GCC_DISP_XO_CLK
>         GCC_NPU_CFG_AHB_CLK
>         GCC_CPUSS_AHB_CLK
>         GCC_NPU_BWMON_CFG_AHB_CLK
>   These clocks are flagged as critical in gcc-lito.c
>
> Link [v2]: https://lore.kernel.org/linux-arm-msm/20260819152545.3934-1-sreeshankar0910@gmail.com/T/#t
> Changelog [v2]:
> [PATCH v2 12/13] dt-bindings: cpufreq: qcom-hw: Document SM7250 cpufreq hardware
> [PATCH v2 13/13] arm64: dts: qcom: Add SM7250 devicetree file
> > Added SM7250 cpufreq hardware
>
> Link [v1]: https://lore.kernel.org/linux-arm-msm/20260818080754.4362-1-sreeshankar0910@gmail.com/T/#t
>
> Signed-off-by: Sreeshankar K <sreeshankar0910@gmail.com>
> ---
Hello everyone, kindly review this patchset. I didn't get any
review for v15 after 2weeks of waiting. This is the RESEND patch of v15.

Regards,
Sreeshankar K
