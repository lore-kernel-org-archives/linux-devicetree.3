Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028762;
	b=TPvuWgkmlcQ7f3E+SOLodmuM0iIC5KLqiEV/e4EAgLK+HYScFzQx80egpeKJRlbv8/ip
	 BuSw7/lGE76IYuKp7js87D60OXQydescD11w0o6mIQ9ifWrmqqErtcmID7a7WBogdkKzU
	 UFhMC0hRYY+Ks8ld6co3/U9V4iJnxCXrY9h34jAVU77OSfuEC8Bnjhr40THypvp2Zck3O
	 i3O/C6FAGWW9ww5hI1RdfWcvWk3CW45hCDVsShLvw1UD3g6RuROqMOJGqVlkcBk7XqviV
	 w6D6A8SKr2sB112YtRORWjkZj6I0BjeV/7FBo0LNsmcMLrmCkMIRX3KnUUSuOBP37aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028762;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
	b=xf+1dIJ+0+2Ag4kZ8qtOzyKTne5WKFWShBM6OphewmbHbX6RKBx9XQaggKDCYpNXVcNC
	 WMqokR1VIBBG3KZI07IGFOH2TcSe7t2LD1CBObGVQ8Pn2PJCdAb5W5Yqf5570YJERkciV
	 sp7niXutLHHtCAns95WiPVaCwVCwxmk1+0uSTCza0BXQg4x4TXx5a+1IeX762txPJndOH
	 RfNG0Wn1zy4/xFiYmJkjKmlDhmilWaDk10BK8fCLpvWla1p6wIW/+jElUo3nbQqFOSsxq
	 UhdBKXdCGP991a1sFr1neFIR89yzhqo4M241ogRRRZO7HcBncL8NROeKBaTfRRWBLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNbbBXnQ;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7F70606A681
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7F70606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UNbbBXnQ
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04bea9a93so12536095ad.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028761; x=1797633561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
        b=UNbbBXnQzo8nwgR1BY11DgGK+0tjVJx6I29djCOlXC3g/bk9dnJgQfq15Figzlm+UP
         IQfIefBnrlEaIZlNsC/s3aSBPAgHMPM2AcKzs16BhLCA86GEIZBclNk7NzijkH3uZL53
         O+Ah+zosdgZp2O0Wj3RFU8AHRnqaO4etD/hrYdFrr8DbGsWoRZQGiCwBip2lzHh2zVQK
         q3yKvXU4Q3Lub3YakdK40PprfFzQAt3dyyO12pNIfztBygsuHmQXdAf+0PxdQMslx3yS
         pULhDIBfOvSDijhJ6adTWXIh2bC4JyuPJN7i6WP9w1G99kRm8EAAichLWYaSajOHHN8j
         tTSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028761; x=1797633561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5KAp+jYu1hf9EvixZ0XvVv2oxsUAAfAyKWYBGqYylpg=;
        b=N989F9r7dTPn5CZIyXY0sSbV5LMIwdJvMn5fybKHnfoXeQp9ZtyA29Ezc8pMofgnqj
         1gtHCE26EAkzB0bUmdEplEliSaao1rgCNIWGFMAA6jPGe2oG+ow353QnWHH0Vct1aBe3
         Ou43OPVtHHjsOt1RqZN/HUXEkr/JnJTXFGcJTHZbsXi6FUL4UrWDr/nCt3uAQyK2/90r
         XxqFW+p01aGZEOb8iu7dHi/y53xDQ/GeOcdRrkm7DJncXLcE8BoNY5Iv/U5tNr9VZYFL
         Eum/65hCI16igEmeUq4LTalDixCX2AqFEQnFKV00m+N2qp3eECPBq9gP/3ovGc1EJjF0
         6Pwg==
X-Forwarded-Encrypted: i=1; AL+hErFhS1Rgh6+qKPjiZ1rhsWfafYRKdLmvdXpuw0lhxHdd17RWBPuJzL2KFq8gbIZlWEV+x8F1HEQITLfQ@vger.kernel.org
X-Gm-Message-State: AB4q+uE9BwCuOhulAQiPkpliFtosxAjIQl7ZUsji2BjIBZY3p9alOa2n
	7kRFXO9U6VzHhdN1Cza+oQ3hwO5UR+DzAzYz8siLEpprHCkoTrgki2vt
X-Gm-Gg: AZFdTZc8IWWbgAJ2XNwtPuSc4B1VPddmKHTTfzR1SJXYfSdrgLiGVjnGfXQ8HezgQEp
	4pd9BkOAjVjKpYYDoHTJvrTvGaVjGmjzfNJG4xFrekR8yJLBAbtGyOEVsI007BaxEgOTbqCM2xX
	LsxfA7jhDDcEj+Oo9p+i0owF98o50dbRp/2s3Coaud3yD3jmAkdr7ksEGFn/TRl66cbDMFNemGY
	l/S0ubVkdlQkttP3QVqRcoBoiNNwFr2QZZ+pWRM8F2DGCoUfNejm67Z5iDjbYKGC5/QTMKXrHRi
	a7m6JDitPbfDjOx9O5mvwns+Ogs/kx1R4gGl+KVcgvhE0FOAO96+uKZC6j8pFBhH2GckawpAs09
	3ejgffS2JehI8zjWGDpRiJZO06wexrsJZQS7+XpGU6idGZT7NtHdnrGQq/oV44gVwcFnU0gze1x
	HbOaeHRTk0WkPwV5LT2RT4+IeCeAW2OaUU1ZvjUY9/iZaU9cix7RHjYlYd/yS/F6NMWmiDPUl9a
	ZuC1Rx6JqoerQbwUrQQm8XJtJ3OLWY13BHxXidmEb0mXDysDqFuTdW6xParRV8R7fliBEmVlDEy
	+lFg/MM42Y6v1+xq2NzyE0Y2ecmNol1GWXjzLruclYgBS/qkX5awABTR
X-Received: by 2002:a17:90b:57eb:b0:3b4:d4a3:3a47 with SMTP id 98e67ed59e1d1-3b8ba695635mr3679152a91.13.1797028761100;
        Fri, 11 Dec 2026 14:39:21 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:20 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 1/4] dt-bindings: watchdog: hisilicon,hi3798cv200-wdt: Add HiSilicon STB watchdog
Date: Sat, 12 Dec 2026 06:38:44 +0800
Message-ID: <20261211223853.1543818-2-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

Add Device Tree binding schema for the watchdog controller found on
HiSilicon STB SoCs.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 .../watchdog/hisilicon,hi3798cv200-wdt.yaml   | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml

diff --git a/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml b/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
new file mode 100644
index 000000000000..189eeeff9328
--- /dev/null
+++ b/Documentation/devicetree/bindings/watchdog/hisilicon,hi3798cv200-wdt.yaml
@@ -0,0 +1,52 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/watchdog/hisilicon,hi3798cv200-wdt.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HiSilicon STB SoC Watchdog
+
+maintainers:
+  - David Yang <mmyangfl@gmail.com>
+
+description:
+  HiSilicon STB SoCs integrate a watchdog device, which triggers an interrupt
+  after a configurable time period. If that interrupt has not been serviced when
+  the next interrupt would be triggered, the reset signal is asserted.
+
+allOf:
+  - $ref: watchdog.yaml#
+
+properties:
+  compatible:
+    const: hisilicon,hi3798cv200-wdt
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  clock-frequency:
+    description: Frequency of clock in Hz
+
+  interrupts:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/histb-clock.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    watchdog@8a2c000 {
+        compatible = "hisilicon,hi3798cv200-wdt";
+        reg = <0x8a2c000 0x1000>;
+        clocks = <&crg HISTB_OSC_CLK>;
+        interrupts = <GIC_SPI 29 IRQ_TYPE_LEVEL_HIGH>;
+    };
-- 
2.53.0

