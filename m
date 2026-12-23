Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798057898;
	b=IeWWdqpWdXRwCaJqVWa6DVJD8PHUL1iS5I/xz1DnpAyVIornp+1YOlg/+2KnGwCCa5pw
	 sJI4dyzvOauLa1OhZMDAdh3K3MpvT26Y/5yRu8oP79o4CTnDL9M3G8leJBMlf3pb6GGyd
	 eT34nr1QgqoK4v/CXO+xE4blLDZP5YL6QRAbjgqzsTvpOvmlRoCvYr14rrJCOOe3Hikmp
	 2w//n5Cvkk1/D3yyjmGJ46peaNkje9+30Nj86yLY3lqib0D8nXtOaE4ZF1HZi57EgLcLM
	 2//8AvZcLvKZXtJREG4MO7kOi+h9yzWFXAnO6DdLGH7Kef1SVXkdP+KT260kbBb8Adg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798057898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
	b=G34XxJ5M5eR8kG6sC8O7ZXf4BxNEmTynQ/VYFyH6T4EwmuzpiFkdOoIuDlsUy5D7m8Hv
	 H4wICvhvDMEUMPJJpnDDW9xpUB+pWy9v5gSSmwUvbl55CeySoydzxmjqqr/aGXCbv131N
	 Nz+VYtMk4LIZqsvM/Zq7xkp/IMBmhV2uP+CN69uRz/f5ysHuMS6hITOYRhB9/NvlVfQjT
	 m6kJcP8QO/aLgNDi48v7mDJ+cr2N0m2976eXXbKMfUjSakQHCE7QMmq3QTOQTOzKcrhRb
	 BSygg34KX811iN749ypepofUcpHsVEAeEnuJEc8wBZzXDmoX5GdYKBa3jdSJhVa6vyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feQa3cg2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A71A60A262E
	for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 20:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A71A60A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=feQa3cg2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so15462055e9.3
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 12:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798057897; x=1798662697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=feQa3cg24nt56oZCGtC8s3Snw1mT5PrUuA9QZvpnGbyEdiQw4HrR/o/UB/cEJuIkqS
         C40BUX+gmMuV10nB+PzFqvyAZKuj8vGOMI2b4aWqaq2htdY10qA4+aqfelj3JxZxM+/b
         oB5nBZBsAf802D2bdejEe11chrO89sQXJVYtbRHfjv3WG+4XJR0ppn4vyLtumy0ChwFs
         pQLd1zshITPv7CPedI8COexvT2RbaYXWRXEdbYDHLkXYP9W/6tYwtHIutw9xWPq/mY4B
         2y+6A5q1nbHRBt3YvzGfCOF4cAAgsJdwgM4dc90jy0pKOVS+BfevJQqSHncOxNr2aLNv
         U2MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798057897; x=1798662697;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cV63b7VDABegvMogcha3N98iQxABQMaK3L5UjED3kI=;
        b=M7IkaSyzAPngQcdIKNOamNpBLe53kNNIwxWSuH5VUaKsbXySbkLRS6FCHLscm0xryJ
         dK09B7JrNOk9zMog0Tha+wLkButm7oWdfbYt80mILB1B9RkPEOd7IhnDSXhz33za9LVY
         OX1VUtm08LIOiUdkqR3ZiaJIXdXjux0hUDyC1lC0yFMyFcS1elWpZ1lWVWNurCf9Jifl
         gAVkUUbU+N0Hey6Uucm1Kgfoe7+CnTwRxzdoRxkOKNHDlmBVIIw+tJeAatpmAXqy0tfq
         wbsBNU9lt4bxv7HjSK4SWpJDbOHhlYbmTGoaUwkTkq98Nie5SoDIXDFDBXh868nCQXcr
         w7Rg==
X-Forwarded-Encrypted: i=1; AL+hErG/LOKQ7DyUPO2joy1l1VdKSmOHkUQKa3xouuneXBSksButmHjW3Y2idYtNtNUGvZI/QeajeESX0SBF@vger.kernel.org
X-Gm-Message-State: AB4q+uGLAGxhnTJ8U8YpS0BO3rVxrnCURbfbf6YMU50TYrx/OG5Lhg0b
	iicCxoT1AWaY1qrOyUxn9wdg0IvNlthpttuRAyYXK3ZStfRozrZilDsH
X-Gm-Gg: AZFdTZcDiR2wp7RU5TRL9cAmRoQrmM5VNm5UwwEBXE3Uk26fXB0alO2rB2Q9yfYklsO
	HS6iu/XvEV75/PRgLrktXUKhhxsAkQ1O16NF4oUPFjmiohdL4xEQwqIIj2hH9ZYDIs+6Qc8YWDc
	YsxgCoklquX4lDujJ5z+LElq0dZGrUdID+hA2+S8mk1ByPCRdT3XNgccroyuFYArEaRM5WHklNY
	1pqTLdJajQrXEjQb1auESM6XuF4hEX7SysMQ48ThMPl1Jwqcph403K7QFX4zpRDLS/ZESdqVQWC
	4BdC/Qw/OIydGpSdJkxbCSC+lFvEJnDqwkV5YbEp4fZsYhUvREL1GUCs0uETHM03+jRy82c5QyY
	eS03MOnkDixWbWUBJXdKTcIfCOQU30nbVqF6fXKyE2f/gcyJDM5xKIfomur3+TPZTYke4zJy/bZ
	VJHp+hRdtjBYJmn9DtRCitvn9sFNUo4kZ7jWfG2cRL7ieqYrG89cOfwNovZR/z7PQ1a0xH3Gj5W
	gAYcZfzVxo3uKLXH2y7Fn3OlmgJJIzoQ1Cq6kWXcH9TEnRKQWO5qD7S/FgsRB3WMcFwxrXut+bm
	Y/Xo4iFQear6Us5SY3PLgeRO53Q4Syjyulo3ktHg0TtETm0QZclOfhaA0NebO+pkxWCzmUzeRDr
	fbAoLs/DshvcLm4uUStQqs/AM4B/L0nj8yd4Rn4PYEdFPj1EBFDuGCPX2g+zIP2LsLTOpUpppxe
	2aMx4T6S8iv1a9KNQfIEhx6pspD16JOrwvWgr7cdPrg8mNAn7pACBdCw7syVURJiQflt79ximIa
	DTU
X-Received: by 2002:a05:600d:82c5:b0:4bd:afed:266f with SMTP id 5b1f17b1804b1-4bdcf896660mr114342355e9.15.1798057896831;
        Wed, 23 Dec 2026 12:31:36 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-82-196.zg3.cable.xnet.hr. [109.60.82.196])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635cfsm6354836f8f.29.2026.12.23.12.31.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 12:31:35 -0800 (PST)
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
Subject: [PATCH v3 6/7] arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC
Date: Wed, 23 Dec 2026 21:29:57 +0100
Message-ID: <20261223203117.1652562-7-robimarko@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223203117.1652562-1-robimarko@gmail.com>
References: <20261223203117.1652562-1-robimarko@gmail.com>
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

Include the PMP8074 companion PMIC description on HK10 boards. This
provides the S3 regulator referenced by the APSS CPRv4 controller and
allows the HK10-C1 and HK10-C2 device trees to compile.

Signed-off-by: Robert Marko <robimarko@gmail.com>
---
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
index f5c125e20ada..2d8d773216b0 100644
--- a/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
+++ b/arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi
@@ -5,6 +5,7 @@
 /dts-v1/;
 
 #include "ipq8074.dtsi"
+#include "pmp8074.dtsi"
 #include <dt-bindings/gpio/gpio.h>
 
 / {
-- 
2.56.1

