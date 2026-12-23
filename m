Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057887;
	b=IuEGmZ5DruzHML+Da+M2tbnmqbH1GHO9ndsHID+AvsSeVKOo/6Lo0amq6LMnBXVNLpSX
	 MGq2m3H+BB3odhtl04JxdyZeel7vD4j2Hk1xaY2xecVE3QYO3UXOiNm4upHJKh8EJrXhe
	 zuUU7slNFcrVj9pk/Qw9b57CP30rFxiuxNIzUZqgPxYS9IdEgC9N7Nddc8C+m+XUs09bs
	 dWk8sVlhGT61XDcY28E8fkjwpgskgv8cLn2VXipCt1WLvTl4AUd8H/vEEuoKM0evYXaob
	 YyhZ1uZ05plm0+65lVaxhYO+s4Kk8xqroCBI48ztUZ/M9ThSQLfBLQSc1nNVECba98w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UG/mX+0hz7yD2AG3UP+0Viz6OuwELPQZjPuC83PpaE0=;
	b=exo3yZda8tNDzXOyNJaarTtuQsKB10Zcwz5VrClrcXdpmNozdkYVU+uO8559FmxHmHyK
	 TetMY990nEhSsQFb7cmWHLrHhb67ypOI2DA+bXKJSyQhbDTJWi7bJRjyCqrG6dW4Ya2Io
	 6r49C+n0UWbFjXo3UX3rP39CRWIAcDsQljH0LWXSC4pGggbws8e6MdEKB38v4Zqb4OU9Q
	 H3Znjwl277sxS/GX/J8fX7HPy+TynI1M9lWTvPh0qOqHRAerWDhQOAtlPCQvOu2BGl/2U
	 Wq9jR8wpKdx+uLTEylKjwOZt2t6f2Yi/TuEva2hx9dJF5Z4LtATmhD4GJFOvv/rcEDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aso5Q5AT;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77387606A31F
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 20:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77387606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Aso5Q5AT
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f14f9d6c29so28626f8f.2
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057886; x=1798662686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UG/mX+0hz7yD2AG3UP+0Viz6OuwELPQZjPuC83PpaE0=;
        b=Aso5Q5ATZWom1KLfkj0GZjbpaVcycrIK2kSscxRGY7ZPikt/IWhSDHnc61Zd/B+hFP
         eD8PeZygPpBWtz0KdEeyS6WwQyoghmY6BAsxc5xHeMqpXHM9H6OiQiYi3oESpVFO1kLg
         X+5RTxTYON/rzMqiMC6mINrA4TqUcVK2vYlZupyJL/Z9sb4DziuhadiEZVLTAp1W+sep
         TGkm1KClH2lrGpvQF+QmVPY3itXKbhjg/+DubgxvC9KV0eSk58qYWCY1K0N8EjOn/rUA
         wV8aH2mI3Ockb7A11GGE5MMyAGfBEZ0ey342Wbu9F4VSJubAp6emqOR+lcZfXaCACvsH
         SDjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057886; x=1798662686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UG/mX+0hz7yD2AG3UP+0Viz6OuwELPQZjPuC83PpaE0=;
        b=rJ7NyzogS/VpgSyPlT5ESof87naRT9yRZ6fCGtMgplJ7dKDQSWcTH/IvrDbFUJy9w3
         rTSqrwUpRKZurVE3Wp1fFYo7mBuGhnGY7IAWSNVnnHog6hDI3VLr9nJWLSwVfjWJvx3f
         5H9VrHEm+Wyl8+Sc8bNLG80MX6VEXGiR1IlpPlcftkfQMJQ2WqoFf3GqxEOYCwub4ADx
         xU7v44joakpKMOnP6CoWqhkywSfSwZAeQFr2xWHtarvv8Par7P4p/JKcoFkEb21B8o7A
         scd1JgdkYwWXN0+BjLtE24747fHyHYgvG74b6PUcgnVvz4ZZovTzNSUWe3lHi01i7OB9
         641Q==
X-Forwarded-Encrypted: i=1; AL+hErHoSQnIYBSFj+PBGIvGTFR4WuesSAJ6j7jHJoH+jlP5X3+h7+V3AVWOrSWFHNhQRyfzsexv0rvNXjmS@vger.kernel.org
X-Gm-Message-State: AB4q+uGw3IkW+3KLaNxgKLAIa6b6G71Nu1eiS49+MwJau2E9+sc1oJwF
	joYHaX39auV+0W3fQTGFl0b8Rw0QWYbvcR8aUdQyh45UL4NNH6BYIEkn
X-Gm-Gg: AZFdTZdsjr9gaIMMo9Edhkwx8fMoSYMwOqAirIj59grut50Dxslc+BF4FUY4eXf9SD3
	Wxh2O9Lj27Nzb+nWnY4+PKMEkAxguJ51Ms3Q1HBtGxNRvkP60euw+Bg6gjIsQ/l8Hi0wIxLehT1
	lbd695m3dDk8lJ5iu4FS4hSO/7dxcA7jCaOs3DMjxRQiPpG30jY1A7hXyJm06tdKt67TozDNv4B
	KpeohrOkYpV2jX4nFORK4DNTkO5pO53gytk79nyDcUf6lWrBHg+C7h3nCxQJjFzlbGDKxGiTNrQ
	t2p11WwqPWkReQO8Q/Ha5CSOQHcVVDrQBLiJ/SRKr91cKvX5jM/2mIudIOgBkrZGf+5/p8usyMF
	Y3HQEmZ0CEqMTrAxivcU0PFnfz4BL7ePnSKYA+47OMOhV5fdBfQqCeIACrDv+SiHnNr7RQ0a5jy
	qQEUWg24XCoLTrph77efiO9YaRLVR0CgA2lh9CUx61eq3Wgk/sHtL+Zne7XTz3cOrIciKTMQ5cQ
	Yuv+69D/JO+HKxteWY9IYIW1b4u2LCSia79XPL248snMXruwyh/TLk4g6Djb/7aSYMV6gbOdCsA
	a01Y5iXexEaEzSc27kVUYPsH6mxhjhsk48YfLRzwbXwq3aGzqGkXMwQpycU95Hv35FGp8aH7BpY
	VflCtru0+zaoF8JsMnnFMFMGH2KUyDQfPQRbDP1UJps3wHcb5mMTpFyY6RLXuZ9SWB9EiJiNgQ+
	Ha0S+RJ9KBXSjSZqUthilpoUC9sHE4Zn6tD3n/KmP/3mNXxcSEhD/3prc=
X-Received: by 2002:a05:6000:40dc:b0:4ef:e4e8:324f with SMTP id ffacd0b85a97d-4f00dbfc82dmr11995512f8f.22.1798057885560;
        Wed, 23 Dec 2026 12:31:25 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:25 -0800 (PST)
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
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH v3 0/7] Add APSS CPRv4 support for IPQ8074
Date: Wed, 23 Dec 2026 21:29:51 +0100
Message-ID: <20261223203117.1652562-1-robimarko@gmail.com>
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

Add APSS Core Power Reduction v4 (CPRv4) support for IPQ8074.
This series enables CPU frequency scaling on IPQ8074 by connecting
the four Cortex-A53 CPUs to the APSS clock and CPRv4 power domain.
The SoC ID selects the Acorn or Hawkeye OPPs.

CPR uses the calibration fuses and ring oscillator measurements to adjust
the CPU supply within the voltage limits for each performance level.

Dmitry Baryshkov's parallel CPR series[1], provides also CPRv3, CPRh as well
as GPU support as well, those are not provided by this series.

Tested on a QNAP 301W (IPQ8072A) with linux-next, and in OpenWrt with
multiple boards using Hawkeye or Acorn SoC models. These tests used
the earlier one-cell power domain specifier.

Changes in v3

- Link CPR to the APCS mailbox device before accessing its regmap.
  On removal, unregister the domain provider, remove debugfs entries,
  stop the loop, balance the regulator enable and release the IRQ.
- Add a separate cpufreq patch to detach the CPUs before CPR goes
  away and reprobe cpufreq when CPR returns. Keep Viresh Kumar's
  Acked-by on the unchanged domain attachment patch.
- Track voltage and array power mux changes during a transition.
  Restore the previous corner on failure and the initial supply if
  CPU attachment fails. Save IRQ voltage votes only on success.
- Keep fuse adjustments per instance, validate oscillator indices and
  register fields, and widen timer and quotient calculations.
- Report the actual loop state in debugfs and propagate errors from
  regulator and clock lookups.
- Use #power-domain-cells = <0> for the single APSS domain and
  register it with of_genpd_add_provider_simple().
- Distinguish QFPROM cells sharing a byte and correct the size of the
  third oscillator selector.

Changes in v2

- Include IPQ8074 support in the initial driver patch.
- Move the fixed fuse corner mapping into the driver and use a
  standard OPP table for CPR performance levels.
- Apply fuse revision adjustments, interpolate corner voltages and
  honor the CPR mode selected by firmware.
- Handle dropped performance votes and release resources on detach
  and probe failure. Register the shared IRQ after controller setup.
- Include the PMP8074 PMIC on HK10 before referencing its S3 supply.

Previous versions

v2 https://lore.kernel.org/r/20261222191825.1086039-1-robimarko@gmail.com
v1 https://lore.kernel.org/r/20261201213534.343361-1-robimarko@gmail.com

[1] https://lore.kernel.org/r/20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com

Sashiko flagged issues in v2. I used Codex to help review and implement
the fixes, check error paths and prepare the patches.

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
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |   48 +
 drivers/pmdomain/qcom/Kconfig                 |   20 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2383 +++++++++++++++++
 7 files changed, 2823 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c


base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.56.1

