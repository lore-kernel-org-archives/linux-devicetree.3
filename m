Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942258;
	b=FW9vXPERwu6wW8yJrqnxr/7BX0zulpfZi+TaOffy3npQSyuaQcyMBN5xj/9lTn72+zZi
	 c0OBIhnTgvAObQtUiqymWRUR+wKs74HMmhN8wON0KQAAPpQqEcj5Hvb1+l/9QyM+SBuUv
	 PjPbzqXUafLioe3sQWCGLeyxGw7NU5BTgbnMJXo/iKfcso7VoJ60q4cJsoGNLhnm9TFPy
	 vvF0ztWk/FWSq6pibq4NuTXB001zcgj4hx2q+tOhj35V10PcuY+Pqnoy/Nf4nrcP4+TAM
	 PA+FeX3SeqKnUHWhtdoCt9Wo660lGffToO8AbzbcX1yz8V3IWJ3MKE/NAOv35hS8acw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
	b=dSzZdmuGGTvJeqTFzE5/ZGX6uK6c+eAUBpl5WWrDi7MPWN/V3wIfHOeE12OY2MseOwjJ
	 lmlk8D+S3BC0/j1OgBEgmzGYd00axvGzHwcbB7WzMB0Mc2A+svncbWAz0O5UwvdFgrdA9
	 /0E2g5ewiTgKi2HJ2OoFWZ3ZdfOiyZ4WbyTCWOOkvryd7qpZU1A6cEoN+h5NfgP0xvm1V
	 EyeqkBi2fvXLTA1sSVzD1c4zlNifN4b2RC7lnC2ubgNzNCLXtbpLn2MSouOqDWLDf2nHQ
	 /GlwbWx8kg0nA2E3/Tf2ZD9EF8XV/jGWitIHZx+yFcDxeyTHF9WDbwKOFl8p2kKFE1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=ZDb58rIS;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AD9606A33F
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 22:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AD9606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=ZDb58rIS
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so140402f8f.3
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:37:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796942256; x=1797547056; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=ZDb58rIS8odB4lSjt6/9fOJIt1NZC5FaN5UGIcXqetnhX6DkOQWmsTSY6+3VbxLjis
         rkl87+N9p7Jy7ZTMFX6U3a4VA2rbibe3GYFMD/YwgIXc58w3IJRS7dzvbhf5zuqJLe46
         fuNmyzufxf03qTs9V2P3cMJhgre2rGVl2mWLbPNXAs0qvi+dNp3+8v0p8Uo8r/W+kkbG
         WNpruHZh9NIGdi0oXyJWOFZ/S4vPNKjDIet8JqYj/M8bi1Zjerh2YTsg+q8gRgWi31Bh
         x62Tguj/c/4YK5cD/ZgwjigRMcnTKgbxtVDRQcgh9l4pe5lIXWTj0e7D++Yd7H7nVVA4
         jAGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942256; x=1797547056;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tZ0brOwME/9FQvFniu3UXnbKQM5ig4aBLO/kg03Naso=;
        b=Jp+wFQjwLyYRivSFEGWE55jFuJomwT3isqvzqj1ach4O6sc+173OsKopDJhdiUJKdn
         ymMzMfKwtEO4Kyi2kbrxe+AbNHnK5eTOjzdOmKYVtZYH0HNe30DzzZlS3xBSlt+jBvno
         QX9gcLg+cm1h2OKOSVoRbeCHvwP7RqN3KIzYtTzTJ+kpzx4wncwmYb+Q/iypjxRN9VKM
         JHySX1ZZM/IZj75QxOoaVXGCdHPZBsx3ItPj2HYb5PcfOMtf6PpsNkvsP383FbWCIFCN
         CrJXgfZTfmUE9+Lnt6zki81u20WgwAyjGtegYsJdca/n+gomqmsJg1AIIWvnqCgxPr0w
         ia/w==
X-Forwarded-Encrypted: i=1; AL+hErFjiej/RR7fE6qVvkTGxIuzn66hQExdYo+PCrggbJ6NKV7/BLrDYjKcyWvGDB5OyLqZR48WmdYNbuRu@vger.kernel.org
X-Gm-Message-State: AB4q+uExwU+9Kmxjk2noN81oAo5GDin3ggfjfaAkDFTeXlE72nfFMV+M
	Fs10uUmTzX6f8akVWzgmZ6er/MQBCPjJl+9Q+Ip+nEzOzApz7nm5u6GqlvtszHvmpw==
X-Gm-Gg: AZFdTZceGFXoF14gzKfCO/LtfW983Dfoog0W4hTkynzLnbBzNcP6Fn5eahaLjdE+vS6
	l0nZTmlwA2NpYdx6smjeY8qy6V1TEB5epy8Sp9eeZJ9OjG/gEMMb3+NtioBtWfmAOdD1Mb4HACb
	q9cR2mGimci8HhPP+57+X74d1zwtu5iHRap9ti8tjz+KYUAAdNC9fTWHIqLf1uO7lkOBkvHcdsK
	HRTy1iN3a8klplYrMyivxDnoelZuHKneNB9qsEnOOx1WwnytoNaes9bv+8JUqGtOqetVd0AIMkf
	+4jlRaVg4s76kMBaiEEaVMprXOj4ZNLSoLEuxhnTQMMRaMKWbbKUTbm8OfYReq6LcUVgHbrnehr
	od3WGrNr8NNx8naUOhfFLXHFHPJOtuXy0AvFdkWIrphx/kTIA60MwUKXTtodsmFYIPkGONKeqXe
	AwPRotMd22ACo/ZKDG93VArcwQgWTMaYvTuGMlx6IHuzOdSVx+6ybgDWRazxy7kT+i1zSntHKg5
	YEgjDQi1rAHbO9lbyjllcEpk/EAKG/4rN0d+4oiMYhi6iQjukp4wbEygpNxhAYEqi9E1G5oOq+O
	QIqs2N8u6Fm8gAMsE7y7NA9RgA3hmkHDSQmmCb0=
X-Received: by 2002:a05:6000:2ad2:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e3404755a7mr562317f8f.49.1796942256108;
        Thu, 10 Dec 2026 14:37:36 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342348818sm1178027f8f.33.2026.12.10.14.37.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:37:35 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 10 Dec 2026 23:36:17 +0100
Subject: [PATCH net-next v2 1/5] dt-bindings: reset: add HPE GXP reset
 controller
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-umac-v2-1-a046cb62323c@9elements.com>
References: <20261210-umac-v2-0-a046cb62323c@9elements.com>
In-Reply-To: <20261210-umac-v2-0-a046cb62323c@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1545;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=VFaa/Xy8B8aRmXvyNvBJnj+osyfLKgrRHbfYJguuQqU=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrGymjbkWTRmnrUsyrOVEgEALw9qnInlLvS6st/
 QuzE+O3PkOJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxspowAKCRBimpLMgN6T
 y7gKD/9iLbQavEEg6Nv7V62W/O3wCiS4VrjUZtjY6Zxvp9APnsbV3Bwp6kRRxHpHnSxU106rjft
 8YeWHGRJvP1l8ciKYiNNlKnJkfQrlajds2ZnEvl6KjFfW/yRp1XaVgDJSm6FVRcd1K6hP+R1Eds
 Nuz1nU9xqy9spOG+j3iL0pWBR2yqG/dHrI01HyG/w0sTiHiOHA9+S/dvsFQZ0DrGDfx3aaB0Ih6
 JrI5GBOX8iPJbH9SdP+Rq8kl7pPCalMTcQerGcYNyj8XlMJr43JlBlqd5NWIcKm5n5YrwPD4GEQ
 ANQq/v3nUSEWX9USbdBPR/6ASJAVb4iMUJ0uYOTQyEZcsnjejpOec7N3nd/vsTbS/flL9Ie0K93
 PqB5NOTMgjdLan0zCyjHryDmepN8elPQFD5qEPrJCObZMRv/1t9S4EdNmDa8zH9wS22s3Km5KeR
 87PWl1COaaezK+QKSJbTPKPJ8g9m6IWkCdSbqtXg6Eqaz95zkrWbv8litiNuwnl24j+CjgIl+fW
 +p0RDDF4UtQ4+ixH0842OrCLnoRfXF+NlZKHL/R6ju0r/BDWc5M1WdkGJOvJERp6odH6M/e6qR3
 rcfGhFKMd8ua/8EilFUsDbAbWG9kMMi8md/4BkcpQtbRjxkgV2//D+jhnU9TWthqIp8PPG+XxsS
 sa4s2vEOg5ipoiA==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add bindings for the HPE GXP SoC reset controller. Consists
of a single register which holds one reset line per bit. A
line is asserted while its bit is set.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 .../devicetree/bindings/reset/hpe,gxp-reset.yaml   | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
new file mode 100644
index 000000000000..715e26f8fe41
--- /dev/null
+++ b/Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
@@ -0,0 +1,40 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/reset/hpe,gxp-reset.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: HPE GXP Reset controller
+
+maintainers:
+  - Michal Gorlas <michal.gorlas@9elements.com>
+
+description: |
+  Reset controller of the HPE GXP SoC. The register holds one reset
+  line per bit. A line is asserted while the bit is set.
+
+properties:
+  compatible:
+    const: hpe,gxp-reset
+
+  reg:
+    maxItems: 1
+
+  '#reset-cells':
+    const: 1
+    description: Bit number of the reset line.
+
+required:
+  - compatible
+  - reg
+  - '#reset-cells'
+
+additionalProperties: false
+
+examples:
+  - |
+    reset-controller@c00000c0 {
+        compatible = "hpe,gxp-reset";
+        reg = <0xc00000c0 0x4>;
+        #reset-cells = <1>;
+    };

-- 
2.56.0

