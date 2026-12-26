Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273522;
	b=RKz6Z/h1ZFi/f02W+ynQSqdCEVUEhllK0nSNjSv2J5BE1+0hBail3LcvOwTkDqV5qmAf
	 UZKnSYKUOoAev+Emln7m1yAlo75fCcMwfG+laTddwzACKvxAlXq/kLBYxqf7p8lqGsq60
	 m6jaaX51cnVYptdceXI8uFpSGmsAaKKTIe/n4jUR09Vc7p/R9QVgmPgrxqcl0yAe7nHiw
	 H+NK52ZJJq6PsuToCV7CI7+Acn2KHdkAkl3cLZXhCnjkdXlm79se6Zcb6ET7lEpaUIQdn
	 367MArum0FO7QwmTfW4bGll34Wu8woW6PhfWNz0cBvNIk2QOc2+/BuLPT4BThQ8P9uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=CZV0zyJfgRJUqAcW85TQUZSrknu4mSgwblcAP9IedmQ=;
	b=kgwkvRX8lL/5uut6TKpuIM3J+VREIxgs8vPCaPUcKiVPKayi0fw9fVjUNzjjNOtz9gvp
	 L2fk1kNgxWJmkpNFPfcmqg3Ibcq9ByOaYeuLLatxENJJuLgnCf1gjevxqauKN+nM+r0Xi
	 qq2A1y/KSI/9Qgu4tOarHYGCC6c6mv1n2gVfIwGgWapDYONTyjlixl+n1I92k9Z9uGn32
	 OuzRZPXMqS/KOLDvtJYG5xKHIbSUAMn+0DxcJVF3KpRoDZjm2EWJROpQebPJDTVVreBmF
	 bZvDwKP9jR/+Dx6S9FlttCKbuEYZFxBRvhSAmL261TNJ0H0XLMTEiu+kXvIiQ+UFAXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WNUmkRcj;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5028606A320
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5028606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WNUmkRcj
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c4d28f75d62so538141866b.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 00:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273520; x=1798878320; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CZV0zyJfgRJUqAcW85TQUZSrknu4mSgwblcAP9IedmQ=;
        b=WNUmkRcjzDoKALYp+8bjf4Svoar6Gp2ja/qTHTkzygQsn5Wj6Vkj7FZIG9hnBgY32j
         PxeIg6MaaLUYVmciLTuGaR74k6veYC1ev3DmmJdEYkp1OH866M7ULSn15lQ0xG45okNq
         G1dzBazhdry01gz5AfxKYQv1PLcvxT1qUYDdZIxzt1rA8C4wXphbss2PN5TzwtH/IUjT
         gvVSUK8mcxdV9yLY16nTGTVoplCwUf4cviWDpvs06g+mKo/PaAUD3s0FiHkYpa3YT4XQ
         wL9fyn1OLHggkjZ2IdI4LQCuyck8zgxAwYDqunhZ9knqu3nFIeMzU+ortgx3CmOX/VHo
         UMhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273520; x=1798878320;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CZV0zyJfgRJUqAcW85TQUZSrknu4mSgwblcAP9IedmQ=;
        b=NYLs7imSa4VzurDxhtvicizxoFSw0Tcf4ar20MO9+utORxb1+91+GtypUfjPD/zdSh
         2AzINSllcuoXWi9rtPiuTI2mm0PaaOqWDjvtpD/zkKmejtcmI/sjGL4ds0e+yOor+aX8
         TbmlgYxdQ+Msuv3kk8+YWmCXtIXurDvpk/Cxk9KII61PX12XOTrLsERcxBwRX0b3vgWH
         gblaVvlh6l3asCPjn8vpBRbqBa8xF/cAVwKyyPmvbaYzz1CM9P2ZmhPYyRscP9tz5XZ/
         0CUOO1ZqCBXlFs/DkAmOY+aSXARzfVbzdcP+zUUayyQOqnM8f6N5xwsw4K82KPNzcAkX
         FdqQ==
X-Forwarded-Encrypted: i=1; AL+hErHsugPwlyUDnshr1J0ZkeXTVeQhDM4PxojXuCVzVHxjXzTUYne0/s4itEGYC33qAQ5fEE/qLbQQ7I8T@vger.kernel.org
X-Gm-Message-State: AB4q+uGxFqUxs6wFlTIs3qsNAbw8OeZFQDsr0pEf7bcEoOWR9jwuUBe1
	R8J/aC6lU5HSiYIEjdUNDvNltsChSxG48UE7Yws6Sj+tIBDMfne60lxvdYNWyggYBkY=
X-Gm-Gg: AZFdTZf9wnkqPn6yAxsr49L64I+BBRdRXAhc9xVjXkUgC6zImaOYV/yFrLDwSpqQtcE
	wW4Hv0QuwcC+MCoZq1jnd/MGJBSEuo7wjuiYT7wmtVjIOUOoawLZYMAjz01/DSavP8dG4/GbgGQ
	XlY9EUAWQrZcsfDdbFHlWWnck9jDL+CFfR4RqLZecM4G/Uwu76BqaMbtL7L1QFj4DEm1xQj3A32
	xPTgJD3dVZSFFVko5dMg6Tx33ikEL8uVjvd56UIRc0A6VVOhnDj3BcNIS4zceTlz00rb32heba9
	2O028q8tfSAsP+PZupcBhNnFLMkb3sGufDnZccPUYQMloYM8xMOdipKg6aprRxrmZl2JaEAdOJ1
	JaZaSIJXdRszDF83SEUkBR27Pte7M++scRF+bW7FT7gyAgxIMeqkn0so5jFRkA5FJRMAAJQHGt3
	fyqBGAIHoMIh8LLx438IWjmTZl50Cjrcb06lZ/rq0NZ2cEX0v6OH2AiMJJ2U+xz8Iquwjq8+VL7
	GstnoCtVdlzltibaHsprLauYKapWm6hdVwbXILKhvCTmQ1W8OM2/jq+D8ab9JS2EssGOPB13kK7
	p/S2F535tachl6OepkFdTT+hPHdFU7OP4h6glc7Ix2YXFQXbQfb5vQNYuvHvKnOpsc2L5L4GNG/
	TInRoA5EacDZlNWsqiobm2Jyb6KofoVPoXwswG90=
X-Received: by 2002:a17:907:72d6:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c59ea5e3040mr895327466b.1.1798273520040;
        Sat, 26 Dec 2026 00:25:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v9 0/3] dt-bindings: soc: google: add GS101 DTZPC and PMU
 power-domain bindings
Date: Sat, 26 Dec 2026 08:25:09 +0000
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOV5L2sC/2XPy2rDMBAF0F8JWldlRm9l1f8oXehlR6W1g5SYl
 pB/r5wSouDlhTn3MhdSU8mpkv3uQkpacs3z1IJ92ZFwcNOYaI4tEwZMIWOcekHHioD0+H2mPk8
 xT2OllhtrpEkmgiHNHksa8s+t9/3jP9ez/0zhtJatF4dcT3P5vQ0vuN6tGxIB1H0g0gUp0AGCh
 wCYnPZvX3lyZX6dy0jW3oX10naSNckH4VT0zA3cbiTvJPabvEntOWiruVVJb6S4SwXITCdFk8E
 n7aN0AhRspHxIBrKTsskUk7Aheqmd2kj1kPxJqiZN8FbygE4zvpG6l/2fuknggw7aKumd3EjTS
 ez/NE0ygZJxocDj85/X6/UP1YyqOlYCAAA=
X-Change-ID: 20261223-b4-gs101-pmu-bindings-9389858e8d08
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Hi,

This series prepares the Google GS101 SoC DT bindings for power domain
support:
* add the Distributed TrustZone Protection Control (google,gs101-dtzpc)
  binding,
* split google,gs101-pmu out of samsung/exynos-pmu.yaml into its own
  binding file, and
* allow power-domain@ child nodes under google,gs101-pmu.

Dual-licensing request (patch 2):
Patch 2 splits google,gs101-pmu out of GPL-2.0 exynos-pmu.yaml into a
new google,gs101-pmu.yaml licensed under (GPL-2.0-only OR BSD-2-Clause)
per DT binding guidelines. Krzysztof Kozlowski and Peter Griffin, please
provide your Acked-by for dual-licensing the copied and moved lines
(reboot-mode, syscon-poweroff, syscon-reboot,
google,pmu-intr-gen-syscon, the reboot-mode pattern, and
unevaluatedProperties).

Merge plan:
These patches were previously part of the v8 pmdomain series [1] and
have been split out here for the Samsung SoC tree alongside the
companion series "pmdomain: samsung: add support for Google GS101" for
the pmdomain tree. Both series can be merged independently in any order
without an immutable branch. Applying only this series introduces no
build, dt_binding_check, or dtbs_check warnings and leaves existing
GS101 behavior unchanged. Only the follow-up GS101 DTS update adding
the DTZPC and power-domain nodes depends on both series having landed.

Link: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org [1]

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v9:
- split out from the pmdomain series (Krzysztof)
- patch 1: fix TruztZone typo and trailing period in title (Sashiko),
  update SPDX identifier, order reg before clocks, use 4-space example
  indent without unused label, and collect Peter's v7 Reviewed-by
- patch 2: carry over upstream exynos-pmu.yaml updates, drop redundant
  "binding" from subject, list omitted properties in commit message and
  add syscon-poweroff/syscon-reboot to example (Krzysztof), add trailing
  '#' to syscon-reboot-mode $ref, and collect Peter's v7 Reviewed-by
- patch 3: require #address-cells, #size-cells, and ranges only when
  power-domain@ children exist (Krzysztof, Sashiko), require compatible
  on power-domain@ children, order ranges before #address-cells and
  #size-cells, fix self-referential samsung,dtzpc phandle (Sashiko), and
  drop Rob's v8 Reviewed-by and Peter's v7 Reviewed-by due to schema
  rework
- Link to v8: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org

Changes in v8:
- correct use of ranges in google,gs101-pmu (Rob)
- Link to v7: https://lore.kernel.org/r/20260306-gs101-pd-v7-0-03f7c7965ba5@linaro.org

Changes in v7:
- really be consistent with quoting in google,gs101-pmu (Krzysztof)
- drop invalid tested-by tag on google,gs101-pmu patches (Krzysztof)
- Link to v6: https://lore.kernel.org/r/20260305-gs101-pd-v6-0-8cb953c1a723@linaro.org

Changes in v6:
- collect tags
- google,gs101-pmu: update commit message footer to clarify that while
  old/existing DT are now incomplete, they'll be updated once binding
  is accepted.
- Link to v5: https://lore.kernel.org/r/20260205-gs101-pd-v5-0-ede49cdb57a6@linaro.org

Changes in v5:
- no changes to these bindings
- Link to v4: https://lore.kernel.org/r/20260128-gs101-pd-v4-0-cbe7bd5a4060@linaro.org

Changes in v4:
- rebase
- DTZPC related changes
- Link to v3: https://lore.kernel.org/r/20251016-gs101-pd-v3-0-7b30797396e7@linaro.org

Changes in v3:
- use additionalProperties, not unevaluatedProperties in patch 2
- fix path in $id in patch 2 (Rob)
- drop comment around 'select' in patch 2 (Rob)
- collect tags
- Link to v2: https://lore.kernel.org/r/20251009-gs101-pd-v2-0-3f4a6db2af39@linaro.org

Changes in v2:
- move google,gs101-pmu binding into separate file (Krzysztof)
- collect tags
- Link to v1: https://lore.kernel.org/r/20251006-gs101-pd-v1-0-f0cb0c01ea7b@linaro.org

---
André Draszik (3):
      dt-bindings: soc: google: add google,gs101-dtzpc
      dt-bindings: soc: samsung: exynos-pmu: split out google,gs101-pmu
      dt-bindings: soc: google: gs101-pmu: allow power domains as children

 .../bindings/soc/google/google,gs101-dtzpc.yaml    |  42 +++++++
 .../bindings/soc/google/google,gs101-pmu.yaml      | 136 +++++++++++++++++++++
 .../bindings/soc/samsung/exynos-pmu.yaml           |  27 ----
 MAINTAINERS                                        |   2 +
 4 files changed, 180 insertions(+), 27 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-gs101-pmu-bindings-9389858e8d08

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

