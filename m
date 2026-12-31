Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683359;
	b=tnRNtGzCSu6JVOKG6BHF0L+diTEpRNMalr6+o1w0cjd3odqcX6UNw4vTb3Hp/IITWN9+
	 EORtyot6d0NSDAEfI72f30FDmJhqjDJZv3ok/TM1dXNMYGiUOg2qRsRUQj4NE8XncFN3a
	 W0YoIAz/ylhNVVs1tQg5PlKAcPcE5guRLbVmzyel3F6ztphoikb2UyW8PYOragqrTJtyx
	 s3USKxSdLd150wMCw3s1YRll3Znmp+267Ael90ulRc6EIFq4ylEiVKH2PlTOYyRC1HFUk
	 H4OfJq8hAGIAQRjcV+e/1XHkLQhs+3JtC6DaLdg99kkyCmdiLHh+hnpA4IYYXdtepKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
	b=qSF549WC8vFEL2YissByGUGzHZ6Woo72C44SIZWpYItHofGnIhQx0DiEFi6VGPJMH5HB
	 ve7UktKgZDiUuEAmB29c5IUlAiUTcU2UQno9Yu2bfyX3ZsdHQnFDBpAeqmcpopJzK/Xpu
	 QFceEKWzvITO/+HGBdjtNQjnfU1wfJ/qvk0+wO9/vqHHMMIeszP8TGw//RcSgwT4qjSAT
	 y7tWBvHYCo7fAI5k1XNzG1ykgVueh7bbp3Z3zUacCqL9ZLw6PrMTNJHfk4pp+PwtNitio
	 m1aYIOBPBSG/utW1trJJU2QRuHFpMLczjdzsvxpH7eUXz72bkxkQQwkkYv8iYfxk3hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SOXsOI/L";
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86826606A68A
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:15:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86826606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOXsOI/L
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56074c14164so90030381cf.0
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 18:15:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683358; x=1799288158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
        b=SOXsOI/Ly4TODDQ4YZRaBaAWd3qi7uYFn3uNimGtU0ZE8cfW/Hm9Lsty2tgsoX/7WR
         azKsUpqs2sRsNmCrjteaV8i601ccfKXrrXyxfJF8+sm7TtAZ8qn14Hc1wAIFsr7uVIg3
         RMZPgOCj9V8WtnYo/PRdvaKWb8ayUOPc2+5qvgnOsZGW5hDo3cCGggGbzzmFNxCPIpYJ
         Rc+iosxKqm4uLEIz/BIz/MlZq+eD3kuCMlgKJe6Q+jADaJjq/MaHrs97N8qDneV/KkYY
         Ja8wdHV5lz+0Se28pdPuczzojVZ99pPjEbgCXbvYndLzaUQgjaUlzZ9t3ceqKpgmbtkZ
         RNJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683358; x=1799288158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o6fC23j9nu3jYiz/uQiY8a6Mqa6PC0hPozQLdOiRcxk=;
        b=1hz/15NPOa+08geDZUodd2p0zrfUhRGXraTLkGrMzMrbDzSHggEIsPltJ4/SXoFxij
         CP1oS87ktHhPvYqHKfXl5DzKRw6I5gnbXL3E6PQbfuTSr3iKhfnzQ7HOKcELUbUe7P/O
         CqZ2NGq3QI5ss8DSTO75DY8yGpD7L8xE3YstFvljJLb3JXFL7aiOfis5n3L7s3OPxer/
         n1ZY6lryRJIzW6DfNXTxeMp4CDJzICbVuKZ8tbkG2fz5JXuQFBnx7oos44dru0aFhzqd
         Hwl8afxPzQ87gwRCSK6Y4qZyEY2JFWBUiQpp6bPW553IfeJd107bbiBxUIOPKs3h9G6t
         LcbA==
X-Forwarded-Encrypted: i=1; AL+hErFWJtqBZi4kC0KRddCUDfN7OItQTUrd6J/+Z/6Na3Ojdb6g3PDjmeyb98EXNRxLI3goDSnGCury79KI@vger.kernel.org
X-Gm-Message-State: AB4q+uFBSoiuTT2wIVqeXknlKY0Ht7vjJ4n631qVL5digyAEAChWjU/R
	14s3lmjnr5EYhfZ9TRC2qMLxfDZexJosKCmLkjCYmd/qeHJ/u8f0YGAP
X-Gm-Gg: AZFdTZdeR1YjbrWR3eywhNTBsgiGJOT+/rPhQZoNob9WsA4XtoAnMeLOSNnn72jrWsd
	xZyGge8jfbmDW2GeD9Z172gRckBV5mbUdS/Ylhl2BHbqkT5fUdXMlDJyP/ob4YzMmiL3SaI+VVM
	5uFh1n7ReNKValZsO9I1c1ikS0KwGEYeoxWAW9jGlQrRDSDWBS03j+/3qLz9KY9IRx75P3HKbp7
	YD+ACGzKHwjHKrZqkNYCzojPDJ1zq34GoZtlfEcp7jLqe9WvW3C+MSuYmhNlnvRD9Jka+1sqz1g
	fwB4/F1gMThRZV0w+rQXDnOV1N97dpDdVMU3Q1/yffsufCToeSs1EcCSXLCjIR/5WNGykqMowMd
	RQbkTSMD8uEdOii79S5w6ugf8/MjNHmNtO9qf1la6+f0NHhEhdQQks6C30maxCt1ptnqrEXFPhf
	OzQzO22cVXX5ChnpksM4T0f9gbskjwWuLunMiJGPsTWOtqhHDI3jTvAQIkQ/rfCzKemGGngtNJ8
	WMxIetoBwWGMzMunGUms6DZ341Xw7FZNVv504tqMiQFhzJfGX+D1zvYKKMd+Spik3megO7O313h
	dCfOlWdjbHiNaLA7AMBiLxA5MJijlHmftTrH8wYg8TJPc4xAoVqrFw0HSa6ySId26uAn0dhmHEV
	LXqwZ9XGlWFxXNqBrUvdbUWKUDaxx2H7X/32TNkfTTcgI/JI/phyRpUGVYvrd
X-Received: by 2002:ac8:5d09:0:b0:560:7d48:a58b with SMTP id d75a77b69052e-5608f3d4bd3mr508545851cf.4.1798683358191;
        Wed, 30 Dec 2026 18:15:58 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:15:57 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] dt-bindings: clock: Describe the Samsung S5910 clock buffer
Date: Wed, 30 Dec 2026 21:15:47 -0500
Message-ID: <20261231021553.365721-2-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

The S5910 buffers the reference clock of the Exynos modem, and draws
power from the battery even when the modem is off. Describe it, so that
the host can put it into low power mode at shutdown and take it out of
this mode before the modem starts.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/clock/samsung,s5910.yaml         | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,s5910.yaml

diff --git a/Documentation/devicetree/bindings/clock/samsung,s5910.yaml b/Documentation/devicetree/bindings/clock/samsung,s5910.yaml
new file mode 100644
index 000000000000..48ecea5c54eb
--- /dev/null
+++ b/Documentation/devicetree/bindings/clock/samsung,s5910.yaml
@@ -0,0 +1,45 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/clock/samsung,s5910.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung S5910 clock buffer
+
+maintainers:
+  - Luka Gejak <luka.gejak@linux.dev>
+  - Trijal Saha <trijalsaha2012@gmail.com>
+
+description:
+  The S5910 is an SPMI device that buffers the reference clock of a Samsung
+  Exynos modem. The host configures the buffer while the modem is in reset. It
+  puts the buffer of a modem 5300 or 5400 into a low power mode at shutdown, and
+  that of a modem 5400 has to leave this mode before the resets of the modem
+  are released.
+
+properties:
+  compatible:
+    const: samsung,s5910
+
+  reg:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi {
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        clock-buffer@5 {
+            compatible = "samsung,s5910";
+            reg = <5 SPMI_USID>;
+        };
+    };
-- 
2.98.0

