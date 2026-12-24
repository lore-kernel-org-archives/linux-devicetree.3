Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130767;
	b=368ZIJj3wix2BldefPdriuBbPlrECK+RT/nZ5GTXR7S9a8aQ5BYIPGit/nJ2V/1JB/eT
	 cT6qsCkAXcqnOe8nSA1A7V/EO3M/38Uo5Ax6D8fP9z7z3xSXtX55+XMsTc3doK6sXDCcv
	 Zxq1t+r5RE3wVAwETUkKS78Y/zL+ebb4mIZg2gv9huZ8WRu1lrjCHgLinqAErGJm7tXKR
	 i3xKW83dmvS3qaiCM9oL5AB5ruZkZPDbcFfMU/TgHt9FDqDDPfnC5DgN6hqheZtcRpazy
	 BaN9trY96VNMBYjHLsFQUkQQtccyMRAMYp9jFczQv/5j1ofbKSUWje7HDp6h++V56UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
	b=dkEKSfMadFzG+sUz4S6zfRhD0K2SyxIJ+GqqQBucuNHtZ0zte9+eAfi27C8pDtmQI5kZ
	 0zrXBBo1u9vWtQMBWacd1TalnHn/TFcqdopKFRMyTJ0OesvpmM7qvgivDK8thi8LmSNLG
	 FCV5P6F2VajjLYJKHgPvNoxL1ynQi2lr3XrjhReaViF2RXV/YN5oTkUjU1UbCPt4stYIV
	 WCFMWNjpjnvmQNfG83kFUM6VZhFRF9/mT3CB6kvvdA+09lPgjG9Zhs42Zvmshxg/jib4C
	 9J3p8D8+frmszU25UheBRHVOfX3wFXAReJkDad5Dm/o3EfR+Dg9F7pJfQhwfAiDLGGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="p3/xRZqU";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 020BC606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 16:46:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 020BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p3/xRZqU
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so21938405e9.0
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 08:46:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798130765; x=1798735565; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
        b=p3/xRZqUAdDEQMGF89KrokCPtlnxMZitAVjeOtUVcIZBmGcJJqGj/FtUIaHuAudBLS
         09co19lzArikhnUs4fZRhpxpmbJV5Nglbe/IhklKHNQP8x5EZ+rdV5Y18dvmhfIP7MpA
         odY/O0teahonTUjCiHGtbDsWptyfAxeLgq0vCHdsxIl6crKC2isLDFBRtTIJoTY1kQXt
         gYcUKDBkKSAxbOWd9omk5yW+ngsFwIYhyGpdOl2kSfjQCAQyITUeN9ABMOIpR4urlObY
         GcJAQNlOgAOaLXHlHVOnO97u1Q4DAGiP+i7/UvN0/r9wYP9/B/KFAPEPAj8thaggM7kR
         HxeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798130765; x=1798735565;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKKqcUO16eX8hFM5kD6ZtLGSmCLfdccorxQcMB4mm/o=;
        b=j6wQ0bw5r9XkddRWRCfURmCpM6fn0jn5K1wuB6K3SrVo3w+U9+v9iIz4/gW2z0LOOI
         NRao/ilgFLLcOuTkocaORicTdypFVBCEnTDRkOqBbviiiUv38655TRMubvelXJTKO9qu
         2MlEw4D7uZn6eK8hDc5U19EpRDVHmfMth9eUFI2+eApyMxqBs9MUZYePiFePhHqM65tD
         35FMNLQwiMwOVgdBvU8XZxgrgH/koMAz5ICVd4Xk3Vpui19HAcv4Ipn3DMr6212u8xJR
         rK7d4G57DratxJIbiMSP4Ctu8htxx0uAX0V73uGhxe5CAOVRfj8tRZyBHXc1Y9HprEIq
         l68A==
X-Forwarded-Encrypted: i=1; AL+hErGpSF3HzHfUxTFW59L8WPFhA/J5PTb1uTgIO/QOHdeq8VVS3mifcq44ABc5FfV37j81tCpKpcF0Npdc@vger.kernel.org
X-Gm-Message-State: AB4q+uEdVwYuebBlcwgKPi75R/vq60jm4RfZ4Z+c+lsfj8CUhl3FVons
	F86U4cSh62AsPZVnz2jKMCAG44Wy5gk2mO6EKp0bsAiCOu9KfmAb9YdM
X-Gm-Gg: AZFdTZfbZdFbQcT9NWhye7Obp+dm4e4ApyrxsE+gwmrmhaMBYy4NKP+x38Uf4Cbr3d8
	Gh/+y5FhgfuTwDf/JT25+31WtaeVRD5xK4BAJhXhQ6NZxmDKaLNsLNXIc21KXIEKnMWx6Cdv6BH
	P0cBXo8logDxi4iMgHQTs8J40LZhpNL+QF+sgs6TSyyAjFlV48rQglHuA3UOYJscJ3lY2K+uDv2
	OTzjn2kset1c+vcJJKCg0wiEsDu8bpNLmfyFhB72F+hFB+9V9eOne7se8hgXxqg8DuB2LVYn5tr
	wXKOc7W+0w6dr8hTOf2WBYsUoUrZnDidZYyoWiNigWb8haC/Dnu2vSW6Z8WwMpMgAneFWr8/dYI
	2+VzifJWFoyTPeayQjhlys6ijnr1DF0vmLrXqhYp2sAeAaNfjtl4UpCco9pNQhMq2HYxCtSJfDJ
	4YXw9xYAEPi9dCfqNlpdt9Zu0WHwoGgIrbZpuOeXUDUPh322oqJIQDMRfbKn54AmOJnOu9ADsfL
	fNluRIw0p0P/5tB2+ReaGlfZzTgaMsmqDxx50mtc1Naut8tRZKqbwk3ol/mklEc6buSJEQa1uCT
	LRi/fNJic4JHsLI4llPSiFI5tOTJv7RxIlBXJ2jxtFxOIQjNy8lO4Wo52XS6vuRBTzuOnPsdGBx
	LiShTbv0aBupRXLs2DUaMXQV506eCNXvGoKvtFgW+sbTiZ4hFivG6sPmn5HFjixu+d2UuZ+AJNS
	fHr2y4aOZgkK5hrgsyH833B8WgGPf4P0qtymQ80LwHlKV+B2WDsiBV6U8=
X-Received: by 2002:a05:600c:1d01:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bdcf8ba139mr162381285e9.7.1798130765242;
        Thu, 24 Dec 2026 08:46:05 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm268156125e9.1.2026.12.24.08.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 08:46:04 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	zhongqiu.han@oss.qualcomm.com,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v4 0/7] Add APSS CPRv4 support for IPQ8074
Date: Thu, 24 Dec 2026 17:44:31 +0100
Message-ID: <20261224164554.970498-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series enables CPU frequency scaling on IPQ8074. The four
Cortex-A53 CPUs share a clock and a single APSS Core Power Reduction
v4 (CPRv4) power domain. Each CPU OPP requests a voltage corner.
The SoC ID selects the Acorn or Hawkeye OPPs, with maximum frequencies
of 1.3824 GHz and 2.208 GHz respectively.

The driver derives voltage limits and ring oscillator targets from
the calibration fuses. In closed-loop mode it uses the oscillator
measurements to adjust the CPU supply within those limits.

Dmitry Baryshkov's parallel CPR series[1], provides also CPRv3, CPRh as
well as GPU support, those are not provided by this series.

Tested on a QNAP 301W (IPQ8072A) with linux-next, and in OpenWrt with
multiple boards using Hawkeye or Acorn SoC models.

Changes in v4

- Mask interrupts and stop the loop before clearing IRQ status.
  Clear stale results again before unmasking at the new corner.
- Limit voltage interpolation to the fuse frequency range and use
  a 64-bit divisor on 32-bit builds.
- Track regulator votes separately from thread state. Restore the
  IRQ mask and loop state if power-off fails.
- Look up the APCS regmap before adding the device link, keeping
  the supplier locked across both operations.
- Return -EOPNOTSUPP when CPR is required but CONFIG_PM is disabled
  to avoid deferring the CPUFreq probe indefinitely.
- List clocks before interrupts in the binding example and DTS.

Changes in v3

- Use a zero-cell specifier for the single APSS power domain.
- Order CPR and CPUFreq removal using device links. Keep the CPUFreq
  domain attachment separate and retain Viresh Kumar's Acked-by.
- Restore supply and mux state on failed transitions and track
  closed-loop voltage changes only after successful regulator votes.
- Validate fuse data and register fields, widen timer and quotient
  calculations and report the loop state in debugfs.
- Distinguish QFPROM cells sharing a byte and correct the size of
  the third oscillator selector.

Changes in v2

- Include IPQ8074 support in the initial driver patch.
- Move the fuse corner mapping into the driver and use a standard
  OPP table for CPR performance levels.
- Apply fuse revision adjustments, interpolate corner voltages and
  honor the CPR mode selected by firmware.
- Handle dropped performance votes and release resources on detach
  and probe failure. Register the shared IRQ after controller setup.
- Include the PMP8074 PMIC on HK10 before referencing its S3 supply.

Previous versions

v3 https://lore.kernel.org/r/20261223203117.1652562-1-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-1-robimarko@gmail.com
v1 https://lore.kernel.org/r/20261201213534.343361-1-robimarko@gmail.com

[1] https://lore.kernel.org/r/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com

Sashiko flagged issues in v2 and v3. I used Codex to help review and
implement the fixes, test failure paths with mocks and prepare the
patches.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |   52 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2392 +++++++++++++++++
 7 files changed, 2836 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

