Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798277706;
	b=LUVvPkfWS3juRaPTXy5Lkw7okh79mkgUeDyFL6czkbHR7UBEhst7qga+4Hu2ikqoDDda
	 JSBINgqK7N3JpvIdsTy7jkWVO6F7DPUt9Y/P1VMqQWwJySBuY0nctT5ypp3HMtYTbXgEL
	 4Vn1IJf7i/Ha33xlkv2tfj159E96GWZYR5IOx7mgQmAMBv8SzWa4xWN9MF3QlN7+eT/Hw
	 1b/77L7PXaFDFui1bTbCItlKMu9yXvyF0G1UyT6p8ymRxihvSlDynmLO9yPQ07J6Tp6AD
	 YjjkYZYyL3w0n0EHrZMYc28BGTxdZY1Ff9vL3Wc01kAisCeSdfPiZOAWxfDnO00Z1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798277706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
	b=NZeUxj58TuT6XYXYqmpiWkbuSPfxRanrVqcw1DDTeR+s22C09DMUq5qDRXcizxsmvgJn
	 ch+wZbWHY/JF9Y1xu2e82MOuwPFQJfgzJFfmFYhwSidCM+ULM5Eca7qAFF+URGNYRlCwr
	 34EQtGbGGeD69ZMPG9p3vbSUdnR/x4gM5SJgsvJ0iZ76LpmRwyYEK+6qZRAVHqZ8ihK/n
	 HiBZiIj6xiNYMb/ZEECEPakhQqUyPYy6vmgz0P3QxnooxscyOX2D6YYIjfYIoW49DCV2z
	 TyZct64DtrvYcXg/Q8cdZqmj3sWlDa4B6FjAPra+Oibg17r4tzBfv/2C5iljwKiIPhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ExfDW5yc;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFE1606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 09:35:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AFE1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ExfDW5yc
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso5580183a12.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 01:35:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1798277703; x=1798882503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
        b=ExfDW5ycSCkpnRikmFE4AU/1uw2XrRotcrQKhSkcQhFVAUcPNDVGD4OT2SuKF7+OSK
         VSZAIy2+37UKsICl9lXQmEtGJf+eQ5jEGjLke6IfJ8kTlqzqtMLAZG7wxm7bTo8vDjvz
         sJajJmGzLDttlOLFwPKH/w1yTpcZdNtkIT+Rze71wxV0jw/cGyWk9VrnNiFZB0orckvx
         jL1b8wzZ5p6Tno0owGjuOIom22nGPzc42iml/0DzENkyKbb3s1pIR8jQkoWKoLTIAYO/
         oK/ksKwYP38gFqkIxzk60p3K+wDCD6Gh8RbELAYDfpHIftqU9s3Bf2G1OeaskVgIUjLX
         fPqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798277703; x=1798882503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QEUIo9BRqNZvDr+BjapGYTOQ593EFgMxfanuhJq69rQ=;
        b=irAEBZzZ1BYEGKXF+1Hx+dbiOdRe6Ad22bH6OShhCQ5+fp8HPHmwlp/hBK76tULNR9
         Zsn78ybAcrvZ3WvN0Z2J+d32moIvZCPA9EY+f8F/maY3ouizn0V6v/P2xZZidtsa4Blj
         9dhfXoM7Q+d6GfxlhCllpiLrrwzwPD+lF495GJm47C/y+n4webizxLZn/3Aic0R+AZHN
         H1T0H3Sb/7zEZV5n0rmmfUTKeUuiJEYQDG3UrP1roUjMyKF7QggSZcsACqQ+aCswCU8M
         pC5+ktY9ZCm+GgXTNPSV+cZgX4hWOK1DuZ0EI5iW6TW8i+2pqALShjc0d+3cM+cJba7T
         BhXg==
X-Forwarded-Encrypted: i=1; AL+hErH0AiDD1S34fRTl+++swN2TQsxOVt7P6UuSIR9mVVPUEjMf9LBf3gMJgDvCrpxB0M4OAcoWrRWS69JG@vger.kernel.org
X-Gm-Message-State: AB4q+uHbYV54sIE76/fQdZDbfFK9gYGBIwLcjeJ/nCzHhn4eTUGE4GNj
	64ZNy13ApN3d5LGG+zMiGCs2923XBMXcYTrrGxiXhU8kJuMjeFtGQOS9CoYaMfLAVss=
X-Gm-Gg: AZFdTZf9GxYkZWcfDfBjiVWNm2+H/svaxvBPu3sIzEZzJkKrsdfA+HtACxv+SsCaHk8
	Nz0pdRm51WphpQZvyCv+p7WiQIP5/7l34JgN2TcJAGUBRhqtvVRYYpj1MywcDssEkMC24OuEAgk
	+5SBmMciZtg7FKU+QhoEl0t39p1N0HTCIvygHWseXt9kTi7JbF3xspXcu7Td9phNtvrTG5TjTT5
	TxNq9ehZMJklD/vCYUrTMjBnN6NWEX8ZWtgmH9X2Bj+SJalSxSNbPIFl3ZG93iUVoFlaZGJhWN+
	O/o41UXU6Mw/AznbMG5A3JPn0iyLLRWS14sihXNwnibz+npGtEfWsasHyPDm0NH0Aeclgq3YU7U
	XF4Hhv8ZsGr2GAZ7osN2V9YNh/GVxSF3/8Nu4V8iMso/t45oUjmnoR0KTX2Yoof7X88JFVvCuIw
	Fvg4cQMm+JhmuMxMK+rx6QtOSp8wpUzgCsZDitGG0jd1yfBZfk2c7zD8z6Mpgx3Bb5/NzeRHpIi
	hoSnPSxoL0JfuuY7DTOf97l0V3708/FZoaP1tYHTGl93XbGwWD19MIu97WSl672qIcjKF04a0km
	FCD3wVlbZPdrNjqaWwysRZNsoYKXUeiHpWMpPmdMgqEH/w==
X-Received: by 2002:a17:907:d0b:b0:c56:387:ad01 with SMTP id a640c23a62f3a-c59e12bf5e1mr888886666b.12.1798277703262;
        Sat, 26 Dec 2026 01:35:03 -0800 (PST)
Received: from zephyr.int.serkovo.ru ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d0b9893065sm5050568a12.34.2026.12.26.01.35.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:35:02 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: amitk@kernel.org,
	thara.gopinath@gmail.com,
	andersson@kernel.org,
	konradybcio@kernel.org
Cc: rafael@kernel.org,
	daniel.lezcano@kernel.org,
	rui.zhang@intel.com,
	lukasz.luba@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	abelvesa@kernel.org,
	majidhhdri@gmail.com,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] arm64: dts: qcom: sm6125: Add TSENS die temperature sensing
Date: Sat, 26 Dec 2026 12:34:57 +0300
Message-ID: <20261226093459.3957913-1-admin@mswin.me>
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

SM6125 has a TSENS v2 controller, but its device tree describes no
on-die temperature sensors. Add the SoC compatible and expose 15
thermal zones using the existing qcom,tsens-v2 driver support.

This is a standalone series. I previously sent both v2 patches inline
in a reply to the v1 cover letter. Please use this series instead.

The CPU4-CPU7 cooling maps need a registered CPU cooling device to
throttle the CPUs. Temperature reporting does not depend on Majid
Hajiheidari's separate cpufreq-hw and idle series [1].

Earlier tests on a Xiaomi Mi A3 added 15 die temperature readings.
At idle they ranged from 37.7 to 39.6 degrees C. The highest reading
during a 660-second GPU workload was 52.2 degrees C. These tests did
not exercise throttling or critical trips.

For v3, dt_binding_check passed for qcom-tsens.yaml. All four SM6125
DTBs (laurel-sprout, ginkgo, willow and Sony pdx201) built with W=1
and CHECK_DTBS=y with no new diagnostics. I also checked the sensor
IDs and cooling maps in all four DTBs both with this series alone
and with [1] applied first using a three-way merge. I have not booted
this revision.

An OpenAI coding assistant recovered the posted v2, compared the
sensor map with the downstream tree, prepared the standalone series
and messages from the review discussion, and ran the host checks.

Changes in v3:
- Rebase on mainline and send each patch as a separate mail.
- Sort the zones by name, move the vendor property after the common
  properties and separate the L2 cache nodes from the CPU properties.
  No changes to sensor IDs, trips or cooling maps.
- Cite the downstream sensor map and clarify the test coverage.

Changes in v2:
- Use 4 KiB register ranges and move the mapping explanation to the
  commit message, as requested by Konrad Dybcio.
- Add cooling cells to all CPUs and passive maps for CPUs 4-7.
- Keep Krzysztof Kozlowski's Acked-by for the unchanged binding.
  Drop Abel Vesa's Reviewed-by for the reworked DTS patch.

v2: https://lore.kernel.org/r/a3f071d3-6082-47a1-bb00-9d8e72fa3cdd@mswin.me/
v1: https://lore.kernel.org/r/20260821030325.1823829-1-admin@mswin.me/
[1] https://lore.kernel.org/r/20261125215550.1834075-1-majidhhdri@gmail.com/

Roman Linev (2):
  dt-bindings: thermal: qcom-tsens: add qcom,sm6125-tsens
  arm64: dts: qcom: sm6125: Add TSENS and thermal zones

 .../bindings/thermal/qcom-tsens.yaml          |   1 +
 arch/arm64/boot/dts/qcom/sm6125.dtsi         | 338 ++++++++++++++++++
 2 files changed, 339 insertions(+)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
