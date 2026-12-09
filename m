Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843917;
	b=OCUvDn03Jrq952tDX7xUfLc9BsLk2rnqFCNX0GooMmNI/GtBY44XCrYR7ffp483+KBG4
	 0I2B2gI/vcuZXTjmjsklsO0PgOkOUbNTtUaCIY+7ot1OaH9Sl8bj/sS12bz3oKjxN5YmL
	 U9Gn5uO5+HmHAI6UO3GbhJQIDGk0HeR2gL27SWo640bIl738wqTTxD1H+/+uystf8dF0R
	 WJMnBxygjN2y8H0ejIBdKrpLBHoKaX9J9LTiY2qIAlyYbRSs2+E0L6KNeKUZzy4y7Rj29
	 n6hhz/6k29f4lSn5/l+2GpQptH7+jYP8vRedOgqDnbLEMWaiQkpp6u+dEfxyiTOvfTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
	b=W9ViaG09v83bg2kvR1glnxNnWMoNHRXvujXJK00SKDcYRuKx6DFWGW1Dte9IR4/+TnSP
	 PTUzmzl9d5N1ZEY2mcfN7rXmz4d8ZwRRDZfYC/yh8sdCJMIJW5jhDkkPjS+wElQ0tN/QE
	 kgIYGHmCm9tEAKHL95dtxbDSN9F9DxGf2iIOCyX1TvJtv+/OuzjQZdAexv1nxRmq03FWN
	 vWkE2AaioheQNsb+mqcnwEdZ72A4PYlu5dNut9cgYh15EEUuqLE+EnvsCztLGDib0Go18
	 X83bkAXjvD/hUBAJeuFATkQbqLhOZKyJLuEc3/czhkUskgENyMzvbNZm+ksrOkC4ReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+2f3GpU;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53A5606A338
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:18:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53A5606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+2f3GpU
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a2d841cdso1187127e87.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843915; x=1797448715; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
        b=t+2f3GpULJR5m8HXeMZ367jThIxFs5It54CGpW9JRhGq7CXKbeniRdzMlzUAzhbwH/
         RrMlyTNzk5KeDpGuHh8Z0NGfpNu3kU2oTY1fpXmHLCw5IOja1NbYIKyE03e7ZQozKIdF
         UmGUTmr5hk++uZeR+7VjAroddAWXoAlZsiYJUoRh7i+3JklFvmnmhCDOixM7HM3bq+Ob
         7/1gCp0RiS8rkN8W1RAkrbr+nmLjV057KO+fuF2g9OZDXOhAQHVDuXaggmEbcbiVzhqi
         hMpU7WbPSv3O8v8/IdfIkYwe3rPUboFwJ1Y0t98/iHqp1DelO/c8JcswqMhmIVdJ3Kww
         QU7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843915; x=1797448715;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zk1K2lkx5tORuO63oacd1BxKbcC4IfHml8yvrApAgXo=;
        b=sC9xXIlAFYozKssEBGQHVSOEXHmbrsnIeXp8slHdFaj/obs2io36ugErAUb7wmclNf
         b9RnM75qYVwUHW39zmk3SoKc22xPydXDrQdHxnQIUds0R60QgZpPNk8HQvfqLMW30xfZ
         NToHEB5BPTzw1ETsCMaffa2z1sj+By3armAywz9yMup2XarimRX/XFcXzYfUVtRkUqk7
         czkRjl/zqeyJz9BDmwL9enqf87N6HgNuV75lqZHQFDbo8Y0j0cxd704TUEQzEWtsMnZT
         yz3IHg8FaiRCycfnGZu5tZkTEjjk7PEdUj2qRnzrxOHHSMhRwSd34AGRVdyP0kkEsdbG
         r87g==
X-Forwarded-Encrypted: i=1; AL+hErFU5OKnT3ZdVr8GcCofUVXc1AwmvxmIGmrXMeLgVYRcqz/q05aihkn3zX7QmixKj6kE3Ja5fT7rfVSt@vger.kernel.org
X-Gm-Message-State: AB4q+uEnmr9utVM8cT2RvHMrYeOZ7bnGmOiMUaF+3vrDowDKsCGFHNWh
	tvatmbSuwOSQuxdYjXJzsqXWnWz7ks7FdKvKXMr9peZPyr9JNLXPACg1
X-Gm-Gg: AZFdTZfcj6XjsSuBFuG7qw7OhvLLWFpYGLIGxFKZVpDneGUuoFLWbY0UlGlGNWOmYog
	KXnOqCKGy1IGmgEs/b90wL35qm9xUq0yXLPFRorbCRefOaYwpdLWoHl5QJwhRdrHSBGitqSLbBm
	ilXpVWocGJ/bdu4+usKmPMXbLnpDO2lbwoFHy+xHMy1lrBOmA/jLk4wc8/q5jGjIzF7+KTHHv98
	Zc7flWBAhhbMr4YGX94FSP4B95r5rGNmcGGs6GGF8Qyd/uQV5GMo4UFlg45fyrNRa+CJrECN2U8
	8QiBNGXVGJO61y7is6wBObDnbn4IqC6xPfzbzvvKY8oC/zH1XanSwRvg8l8/uMW1VdtMdWAbnGb
	rY93lDwvSnCjLvzu9SPjBGZGb+pViIRY2IdMGB7dQSLq9rvVQAP11xtzatPL+Zk/QFOiNbPzFHb
	LyLGjfgytlCaYoA2Zl2+XzjzIOwBMMxYhVDEIJso1LOFBJiTknkxf58g84s1vjDqMwMR1TGfvw8
	QxHsgUiqmT9OPRTBqooM5YMSm9jUG8LRWYcOTxEZqnxrQ0a4fMeRZHDc/sstSN6moItPQ8u5aWs
	3nHpJ1NL6ezqZM890qpBTkYlMwUBTv/FcYQsv2yA1yYGpHyfZXwa2w3R
X-Received: by 2002:a05:6512:1112:b0:5c1:4beb:c7df with SMTP id 2adb3069b0e04-5c3b4c99d8fmr959573e87.62.1796843914965;
        Wed, 09 Dec 2026 11:18:34 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b462c46bsm708430e87.82.2026.12.09.11.18.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:34 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 02/10] dt-bindings: arm: Add Cortina Systems CS7542 and
 Securifi Almond+
Message-ID: <20261209-cs75xx-platform-v10-2-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Add the top-level binding for boards built around the Cortina Systems
CS7542 ("Goldengate G2") network processor, a dual Cortex-A9 SoC, and
the first such board, the Securifi Almond+ touchscreen router.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 .../devicetree/bindings/arm/cortina.yaml      | 31 +++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/arm/cortina.yaml

diff --git a/Documentation/devicetree/bindings/arm/cortina.yaml b/Documentation/devicetree/bindings/arm/cortina.yaml
new file mode 100644
index 000000000000..1c04b1781592
--- /dev/null
+++ b/Documentation/devicetree/bindings/arm/cortina.yaml
@@ -0,0 +1,31 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/arm/cortina.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Cortina Systems CS75xx platforms
+
+maintainers:
+  - Fil Dunsky <filipp.dunsky@gmail.com>
+
+description:
+  The CS75xx ("Goldengate G2") family are network processors from Cortina
+  Systems. The CS7542 has two Cortex-A9 cores with an SCU, GIC, private
+  timers and a PL310 L2 cache controller, a packet processing engine, three
+  PCIe root ports, a NAND flash controller and low speed peripherals.
+
+properties:
+  $nodename:
+    const: '/'
+  compatible:
+    oneOf:
+      - description: CS7542 based boards
+        items:
+          - enum:
+              - securifi,almondplus
+          - const: cortina,cs7542
+
+additionalProperties: true
+
+...
