Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795911228;
	b=n75gL4H6YOIPjTGmp/8BVRBBGTdY2H1Hs8RY5cKpUODSXiDKbFDs4h1fq1XmRXzJq5is
	 oJzPo+RWiyvrgDiZqzgGscc00hlPYrIZcuPpsCiODdqM3/AVhQLIL7p4fDZ1RYl5rVX9Q
	 s2WTuUHDgj3L4RLwJs9HJdqT8OcsxQ99J80CvoDe+PI80beARO35gAFBxP1vxd3lVLzJG
	 KupVV6julhLVz1QSn0J/xwbDjRjh3lKQu9MPd9Mens0t09qkWuMOn7zcemrWMb4/opOVv
	 CZF/owHd6drMebC/ZesycEoAfr6fMW9oz1MxseIC9N5OyE2EVKR/xuPkiF4PnEipX6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795911228;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MCMtyEyd09oi0b4qtBUEGKU/yChTyTP/LUOPRQobgUQ=;
	b=dvDXCEQ8zJ7cGqDLHwAI1ft2N6WYgk5p6556dcD4cT7BnFn9LgFIzsdR69Ej312lbO1H
	 H4v+24r0u3gBlmq1pBjDpsjg1GU87G21HEEK5V2TUq9g2oBLUar41bTjSt2MA7Llltzxp
	 kaSdpbpfWB4acqB6UoOf9gXYmbBWbqx016tl/a/1re7/jrYoj1Rig4nGCB208uXNjrkuQ
	 KAiRimPZ5twyUnX8OHd2uqC5R5/c86jh/+oQ+d+CWla9gngZQOAPGyMmRBT2u4VcKUDPs
	 AXPOhuA6uCJvBixPAtT2h65dt6a4P+zZezuScmLlocRk/KnCXggpw+WqBr9dIZxcmwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xaxy4Mhq;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2DBB606A336
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 00:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2DBB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xaxy4Mhq
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so89735985e9.3
        for <devicetree@vger.kernel.org>; Sat, 28 Nov 2026 16:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795911226; x=1796516026; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MCMtyEyd09oi0b4qtBUEGKU/yChTyTP/LUOPRQobgUQ=;
        b=xaxy4MhqFPNYyKcJv34iUd8Q+SUmxeH+7aAk+e3ZwNoDD3l5PcZsG6qFdqkqjeQj6G
         Lt5jvZi2Uz01XksZDpT1/ChAIWpKqnI05wn+rfF6i4ptzFaDMaBpBQod96Qb0+cxCWyL
         kU0xgplCG0wGzVVVn5HFVKXRaSk4uZpj9obr87/XaQfocmr3uj6nyGExr5iUQJ0wYC1w
         qpC2rlwFyyFcy9ymQZN9HwG/iWDsnOK6PxaposWLCBy89PDPOI/NxDdwOfvmY5XnGCjO
         fgZQi6X9L8mo62yPcNm3snpOb9E4jPFhDu/xtU18GGqsQMois2Iuc3NcBj8XHbEPWq/v
         GP8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795911226; x=1796516026;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MCMtyEyd09oi0b4qtBUEGKU/yChTyTP/LUOPRQobgUQ=;
        b=FIqKYAm2KW34aNrW4jDkMO5clkjIWuIucFK5oo4XebifjpJuJcrRRN8B7QByiSHggI
         AsDOCwC/IdDpVFQyz/vzN8YBWXyBf/RpUBiPO1nnjgia+HOmd4eHvFBQkUYPaKhepDuw
         exwARgGXpLkdOMxH+cyowAyKNE0ZD8m4PQCZLOfEKCTv/C5snHncSZZiZhs06HsdTr67
         IHpn31uKs/FFq4kxIZULNftZpCPMcSN5Zv7mEJ9WprS71diOX8jIJi46s3z0+7/W5hBc
         WDXaykzHKi6uGz7XeEn73Mhgr2JdK69xm4r7DoFau04YGaqHHC5lbyBPRKm/RtHa4VuJ
         s0uw==
X-Forwarded-Encrypted: i=1; AL+hErFP4tFneWN0y8Twwnc5VCGHosG7TGQ3GA7JSCfSgS4Ho6Gv4/bxJVTyFJc9Qsy73Z7zlTpnptDTvxsS@vger.kernel.org
X-Gm-Message-State: APuU4Z/aG+f7Qz66Cfbb2/oye57O05/2tfkDMSItYSjwkIP2hWkeN05s
	NdUbx58QwnEQjjF3aOcsXu9ca6A1yqvkClQ4n9ecRxHeJw8XnkA7bMGP
X-Gm-Gg: AZFdTZcVicbtnrPuyfgbG0Ssj5+arTCATAuvWQ3RLiuBoOww8+w/qJFHhzG/NVn7K3d
	/UPeWaLOdAHzAbuM5P9ROEHwnicq3pVOhI7Q5VyFrKNopKPrzCaJ/S7ZLiwKCk/YOHouLlSOQ32
	QEDxFmjj45D3tc/f9DuLWAIeIWlFK8XG8I2MQYzjb7LQ4r7ald8ptsMtlVDWFTGNR2U84tkIaCa
	aolNl4pZ6pivyDETVIwrXIhuUgfHEBjQniK772BWd7P/6o1P/0PIwItAnU8UDeatHtY4y38fjTE
	KzHezQI449/pVLRH/4/+2JfwafKMlCWC1RTEpLVzozMDH0eoC9o0zEGrb42dMVuc7n8TsgNoX+4
	M0RXqmsz1kqwwvxr1Exk3bp+77jtM1CsWKUBWmJdJrYtPtYzMY4rUQ/lV5aUbl+8sXhrjMDJeid
	W9OxEllh4XkOcBXVpdCMTqBkxebk0hPOO5vmTnrA+CG5y9iVZYneml4JpAn7PA2j4oxLU0WmD1k
	0r756uYhYRcSrZgwC3AA6O6umU7/mN7SMmFwcVZuJpcaJXkG+x/rvJBoWBAcNiiyyNL16r7WiBD
	4kjnx/73z/woeDYfy3WYq7Ju+Nj4S5T+0DrrjErdj2I3RPgUAWOyXalTTJEgqDioDzocwrIHKpM
	=
X-Received: by 2002:a05:600c:46cc:b0:4bb:69b3:2b42 with SMTP id 5b1f17b1804b1-4bb888277b3mr619937565e9.16.1795911226265;
        Sat, 28 Nov 2026 16:13:46 -0800 (PST)
Received: from vlw-PC.. (static.18.103.245.188.clients.your-server.de. [188.245.103.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm57854451f8f.8.2026.11.28.16.13.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:13:45 -0800 (PST)
From: Vladimir Bely <vlwwwwww@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vladimir Bely <vlwwwwww@gmail.com>
Subject: [PATCH 3/3] arm64: dts: qcom: Add Samsung Galaxy A3 (SM-A300F)
Date: Sun, 29 Nov 2026 03:13:34 +0300
Message-ID: <20261129001334.988276-4-vlwwwwww@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129001334.988276-1-vlwwwwww@gmail.com>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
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

Add devicetree for the Samsung Galaxy A3 (2015) SM-A300F (a3lte). It is
hardware-identical to the SM-A300FU (msm8916-samsung-a3u-eur.dts) except
that its modem firmware uses a smaller reserved memory region
(0x5100000 vs 0x5400000, freeing 3 MiB of RAM on a 1 GiB device).

Include msm8916-samsung-a3u-eur.dts and override model, compatible, and
&mpss_mem. Tested on SM-A300F (display, Wi-Fi, audio, modem).

Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
---
 arch/arm64/boot/dts/qcom/Makefile                 |  1 +
 .../arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts | 15 +++++++++++++++
 2 files changed, 16 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 193108793..c48c4463c 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -118,6 +118,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-harpia.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-osprey.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-motorola-surnia.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-mtp.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a3lte.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a3u-eur.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-a5u-eur.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= msm8916-samsung-coreprimeltevzw.dtb
diff --git a/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts
new file mode 100644
index 000000000..7d402948d
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/msm8916-samsung-a3lte.dts
@@ -0,0 +1,15 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+/dts-v1/;
+
+#include "msm8916-samsung-a3u-eur.dts"
+
+/ {
+	model = "Samsung Galaxy A3 (SM-A300F)";
+	compatible = "samsung,a3lte", "samsung,a3u-eur", "qcom,msm8916";
+};
+
+/* The SM-A300F modem firmware uses a smaller region than SM-A300FU */
+&mpss_mem {
+	reg = <0x0 0x86800000 0x0 0x5100000>;
+};
-- 
2.43.0

