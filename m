Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798462538;
	b=13yvfpXBOU5NZdOjuDRustNP8Nj+Q6efKXZCU6qCjx10y9GMcY1+Z2vrWvhQ1Vy+NZZQ
	 1JsDUS6HYyk3OQSJQUXlF1AxHDofPNNwBTtm0zVTjggk3BsWO46DmtabQnygnb2dyvPkT
	 IFWEQ+E3vZEi1crJGcjZ+meAe9YOpBAJP+xgKKVxmeLCctzK9vYbH2tLNIDjw5L7I9ivg
	 HuwPDF8t3uq8qOvTPvPu178H2BY4qiI0yEOBKIP6/knAXL9S7B/qhaCd/0yO/1rH2CNcq
	 oxi7Hhb4Xu7oHBXTy3G3s7dwlXuVp87x2KEMA25GLGlRFtLcXS5QW0/jL8OxIwx6PjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AR/V96Z4KGSct5MAelcOD8lLd8NEj6utkMSlgs6Gj14=;
	b=1rqRJoBd2BKACNcnN0pDsH8Y3egG85wJyx+BhfKXIlW9/Gg6ZnYRXgRGacwYVun0Hqng
	 kF83OPP7EOPcsLdNvDEMZxLENJkENB4ve6MTIw2mS5Ce5QlZ5lalAZhZE9f9j/RVe1Zbx
	 36IPvI+HZV2osp39Bxbu/e0Qt7hkMGnB8ru3KNkzcZ8SpV2GLGBH6J6iY+Q/C2lkqA1li
	 4Yz2WWpsjut0PPWN1Iek5DDHfrYXJRjtjz0BSt3MJA7vh/TkWwUIXJbPo7obKirgKlKQ2
	 ymiWllRPgsfqOV+fwgpkW4HBjG87hnjhDh1xctdAtv8gGKoXSCPNK/N6JP7/GVHN6KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUIw5LDi;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81577606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 12:55:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81577606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUIw5LDi
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so37042855e9.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 04:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462536; x=1799067336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=AR/V96Z4KGSct5MAelcOD8lLd8NEj6utkMSlgs6Gj14=;
        b=xUIw5LDiDNOh3ZN0oawerA/T24df7J7rO5tw1XPup0FSiVgQuEPr6lfEJ4geB4qFI6
         +meVwYGKizOju49ubIERbCuMWgG6jL7tQz63L0YsAeK5G+bFl1OXsoMo24kzPQ1617Px
         0XFDqkDOSDt+fwFNKqNIxG1J7jUx+NvvLy9B+7x0GpiLHi1o9CcS8BmUM+hMTgEYYAbM
         C6znYjkwYmTze6LYb41OcHkhrPLgBavlzHgWf0Q+5lWSWvnPiBIS+sP5zst7klv6fj0H
         fuDf4Rf4gqAomI22sBjyxRQOvXBjfZEaHkjDqI44eRj6ADxA95NVFL5vjraqJOlZMJBX
         CYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462536; x=1799067336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AR/V96Z4KGSct5MAelcOD8lLd8NEj6utkMSlgs6Gj14=;
        b=vYdVKyhlksTLXwE+Rg9w4FoUpigBfV7I6+q3elQbKjeuQyXmx5ySbvmw6Mql6gZkT6
         GMfE5gk0apNK19BQywn7QEiEp96ZNs9NKmwFOU43Z5cmFXQy/AxDfVLX9u0pRIqVArac
         yZTxFrF+Xv6VkI36q9t2sRhI6qKVWu3C6uxlyPcogWGW6KlNURgHWCtOcUyCxRYhdFJf
         njZH/qDVQfAwx3EHmsR4J0B1mkyPu6QQ368TqBRjniWw8khSOaCXbrs6dB4Q8h9KLqre
         8Uy81c1zBnNotE3sUWjX9Hb3SzSO5GUy04mT5vnVdCRAg3w/CIGPvlnuAQvkFxEXVOz/
         vapA==
X-Forwarded-Encrypted: i=1; AL+hErEMYJV/1XdSdcImCE4dYWn6AIdpQJpiq8pWG3sTzGWSA1AaYmw+3jkj6+YKR4Ci3VYFnLLdzFArxC3t@vger.kernel.org
X-Gm-Message-State: AB4q+uGfs8LbSS2Qpf3WDV0/21w1B9DLq8yaTy9vckpvINUPxEwK2c1s
	lwxiwoc3M/nbYQu2Yj/jN6hG4YcSvGFQyJcIVwHhXJ0eEqo7mEq6r/Em
X-Gm-Gg: AZFdTZenzFf2wN22ksFy1dHPncZVjAo8UETXTXMxT60W9x6pB38FztR68bTRZpKWEdA
	4+GQMFGiRuLRC0QUnnvd6rZIE/OSw4TMVPOj/zLp9qhvnCP93dejP2g0pgpCmgQK1yJV4uIJRdO
	/JTlU+T5L3L43wDRyb9XyXqW7nq8dJeNr31uUUM2l6doFxf0rrzc6RWcOFS/5vK4ypzVh4eFovh
	l7OoKzE352+PrA9v434GMnSr2vthCQaeoWMDs3FYRWikN6XqwfIDOxesic79SwoIC2joe3nrEiY
	lVGqp99NByKL+QojutyH25BjLoIWEVVdbZ3B8o4dYpqchY4I6pLhJk1y7LX0BMv6ucZ3hZGndcu
	8Mhqw1g9B9wF91jaQUTrVEsT5hPFE4S1HHMHng0sEvAoz6ZVDTic22I0W7GSNGtDuv1DqPb4DTz
	4E40ydNfJ/8mFelMhg8VB3NHD0o4eO6jiBhaVFX9dmC3RyeTA0tneFzHuMzvH8gYY/EdtXZCuye
	s9QVMPEQsWnGqVaqrZw/4Huh2vLVY5wQMYYIcmN0tyJQuyAZnvTvJ6FZjNyPUnS/318xDzO6fJk
	NBomZNG3dKiAGqmZndf9yBR18k+bQrCsKj5fgZOFkMTrNefu/tvvrOg8wFG3Castv8PxQr/QNJ5
	vY/esoJctlhJ69CYoHGsVRqASBC+cWw8MquXGL/xJkZHJSHmHRz0Zt7Etew7MkXWhQk1WMmZS2R
	eihVomYDlckvB7F8u8cJEpYbBDt18EDU3yA0D1SIjL6oMtE5tfsJ06kPM=
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr327204845e9.17.1798462535739;
        Mon, 28 Dec 2026 04:55:35 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-144.zg3.cable.xnet.hr. [109.60.82.144])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm503337965e9.13.2026.12.28.04.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:55:35 -0800 (PST)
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
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v5 0/7] Add APSS CPRv4 support for IPQ8074
Date: Mon, 28 Dec 2026 13:53:51 +0100
Message-ID: <20261228125528.482525-1-robimarko@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Changes in v5

- Leave CPR disabled in the SoC DTSI. Connect PMP8074 S3 and enable
  the controller on HK01 and both HK10 variants in the last patch.
- Fail CPUFreq probe when CPRv4 is missing from the kernel or the
  provider is disabled in DT. Use the driver core's deferred probe
  timeout when the provider has yet to bind.
- Explain the supplier state checks in CPR and CPUFreq and remove
  a redundant count_repeat range check that triggered a Clang warning.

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

v4 https://lore.kernel.org/r/20261224164554.970498-1-robimarko@gmail.com
v3 https://lore.kernel.org/r/20261223203117.1652562-1-robimarko@gmail.com
v2 https://lore.kernel.org/r/20261222191825.1086039-1-robimarko@gmail.com
v1 https://lore.kernel.org/r/20261201213534.343361-1-robimarko@gmail.com

[1] https://lore.kernel.org/r/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com

Sashiko flagged issues in v2 through v4. I used Codex to help review
the reports, implement fixes, test failure paths with mocks, build
the drivers and DTBs, and prepare the patches and changelogs.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver for IPQ8074

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  cpufreq: qcom: detach IPQ CPUs before CPRv4 removal
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
  arm64: dts: qcom: ipq8074: enable APSS CPRv4 on HK01 and HK10

 .../bindings/power/avs/qcom,cpr4.yaml         |  148 +
 arch/arm64/boot/dts/qcom/ipq8074-hk01.dts     |    6 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    7 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  222 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |   60 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2395 +++++++++++++++++
 8 files changed, 2859 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.98.0

