Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635509;
	b=BE+UEwMRnYEfH4ci4RHZ6tOQNIMmqxB0V4rQilfuboJueG8l9Ddj5GgumqFqRUhE0zPP
	 vDgQiUNmen/Hpqhw59twcWcjO5pw1QNjsCeMEJaNvwwe3pbj1K67k1pX4NTOtOln/n+SK
	 YVpFFOA4DW2UK1d9sEns/nnjYHoPeCTiA8VEk3ba6+cQaDXfiDJ3PwYaq/GUpdVQFfdX8
	 hon8S7OXNYPjFlRmD1s5ixYDpvm/hb8KfrYJ1zHMAB0ZwjmFArYQfr5e571DLt915WFCQ
	 XiSNECe3DvQfY+vDot6FfQqn/bQ6xPMupEje00xO6p0WmLerFq+ZHdobB5LvZw846UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/yU9bps965ObDG3gGh2RbxqkIWsRhx/VX9pf6XAECCo=;
	b=a4P2Ny0uPnCNCbAmtX6ryqxWKfTF2Q5/PaRI8vXPdQ8USXzRI+GpnIh9QRLrqH0fEtC6
	 rygPV3AgJBIrDTB3I7WTWmnVKNY+Q76r0DTqUP1Yemt/PWV/3pDKDWV9ZCnHqRWcUXwUr
	 vRK2AO/hF6CxGCwf5pbDdMEWcniZZ1MdWgWEcE1rpMwQhRj6FiiI954obQTsMoDGXF+IZ
	 1ECIBnQZY12lR37GjnTyehOmc0DJQF4vmywYTDXdLI2Ok075N+fVaks4i+eJnDzjvOijb
	 rwsbS9ec/Q1+i3z8LNwT5mGMa+xB3sSKtf7neMwhXbvq/fqGHbQMkHWoO6AYTB3tsww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RPBC3klK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A509A606A69D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 09:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A509A606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=RPBC3klK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so22699145e9.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 01:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796635507; x=1797240307; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/yU9bps965ObDG3gGh2RbxqkIWsRhx/VX9pf6XAECCo=;
        b=RPBC3klKSatMQ87QG1Ql2Ux9t5dRFvsvwgOoa9sYo8j3fYb4jd7kNewx61fXjsomsM
         vmBBv9zrxUDGXZSzz40jbTu+Wi8F28Qv3ZASIPX6ZWWlmXtNAG3tYiy51zd7oeoRM6iu
         AQJEHflDCJBX4T9JaBy5+qC4Sq+pjr6IHet+iMOQdlIsGN2ub/18zMeL8rz1WYq7gIJc
         ZJ6ZuWyVcyUeK6Z+77+3eWfO7ZAzeJp+nY+qn8oacz1UiDvdvTlIQr3t322pcuXx9PwD
         JThP/ze/euSQY5zVg905+JBLuoMh4W3o+QbhRya/Yea8dMZyxDKqyVKu9opf6iacMYjw
         FCuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635507; x=1797240307;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yU9bps965ObDG3gGh2RbxqkIWsRhx/VX9pf6XAECCo=;
        b=bvKj0Wx77AvKuTVviFhrG8/10iSwz43xvOO2mdIV+qQBcpYuka2/C9w8vQcUw1MIxR
         IDq/HmdD0yt9bsURHNy9mojn+JQGrRO1NfjOMTNWMxFUydvGcxlT6FG6Y2jTvq+y+ac8
         rivowQXApDXUrbJcIvAdUYsFOVUYL1R6tJtP81UmXQvyPVIAi1CiXIetiegvtrhvQMbS
         5aVE2BVrx5eTkjJcyZcKrTlwv9nMFenQJz3eadJniJ2wX8oWIUg1bTKYWF3Yda/LcCdX
         0RZYV6xkiO/yY/miqcTIKtp1lCefFVJGeAKKH+uKvUIFJnaZ1o9ZRhw0Mzvm2XKgbj9s
         shNQ==
X-Forwarded-Encrypted: i=1; AL+hErH84Iv2S5I6VBJW5UxiZ4y+mJvnV68s5/p/EC1RM+RUtzsirc9h4t4lq7iQPhU5LdKS9juZDYkR4pIj@vger.kernel.org
X-Gm-Message-State: APuU4Z+YM0mnITCkBPQRz/kKjOsaQlSt2BRwPg+8z99uC6wis8nlg1qK
	pKAgYclrtknJ87OOxYYswD64t8SxN/7sZcMVGV8bGOW/wb8y0B0H/5teLPanZC3tm7o=
X-Gm-Gg: AZFdTZcUF2zHk/yVhKk1hsud756RKM7ZFsFL4SDZs2exJPSod4lEG6N1wFGesf6Ufcv
	dM+Moy0vn4jiu9DDvy/WMc2o9yNd8KMq4c4bdwOC+3qtwVyTcNVlpcLFY0SVW5VQCmdrJv6WfeT
	S8EZv3FMPZQcXJI2Oy4cIcq74TDsuRjR6WmrPrae4teU6g/Z+vIfzI24HjHLX0j5P1VZSnR1yUK
	s0bs54/9iJAi2rfhDbLyBoJldZk24V3MnKW6o32lQVlwGoXkTWZEi+pJPRpPpqE835ZSEMA37uO
	+8uQlE8pcf9WgEgcANnppJjDtqCTbwpvZDkCSqm08o6Ss8OP1rqONu560x13ABQRi8UjDCf1DPr
	+2zy51k4sYlOkU+QeQ6DVtfOS3EgUyhKY3YeIYtuX7nbtWih5FboP8jYgLGj49oJNoOGftTLIlr
	+KkYQfaqIhupkAZLCPIfoLQW5stFKPvKoYXXcyXPuo6Z9QmsWk+HqtqTnTKli7EH00rnIsJsxYI
	TaxuYjtji7V8oqa9YG0zu3z9P2KdvJViCXlQ29ASkWnRHV+K0N69jWzg0Qf/RpxpEaTff4QdULO
	8i8iBATvY/asUvRrSIgOiMnX3jVMyeyj27B9/3efaXN54vTm6dfp0IQFcd2yvc1eOGxEYWAZm0s
	etVqHBIV0
X-Received: by 2002:a05:600d:101:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bbeb8eb4aemr113674945e9.28.1796635507089;
        Mon, 07 Dec 2026 01:25:07 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe06edeb7sm647058565e9.11.2026.12.07.01.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:25:06 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 07 Dec 2026 13:24:45 +0400
Subject: [PATCH v2 1/3] dt-bindings: power: supply: battery: Add a charging
 temperature range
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
Message-Id: <20261207-battery-charge-temp-range-v2-1-63894c48af54@flipper.net>
References: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
In-Reply-To: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
To: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5027; i=alchark@flipper.net;
 h=from:subject:message-id; bh=6hIG8Dhrk2VtKwexINMTuuskd2xJDGDqqOeiwWOUZwM=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWSLVRdJsrrfvKfN/d40tb0gYdX+27lsG+f1h877MyNkS
 ch05b/HOiayMIhxMViKKbLM/bbEdqoR36xdHh5fYeawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyMdYx0jBi5OAZjqt8qMDK0nTRpvpd9sY51psTly3pVvWeemWSqfl2nmvsK3voul+QPD/4qNJ8/
 r32oWZXJRvHvmToqLlEzA+k3Jr2dw7XmS+eHdZxYA
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Describe batteries rated for separate charging and discharging
temperature ranges, such as 0-45C for charging and -20-60C for
discharging, often with a reduced charge current near the ends of the
charging range: operating-range-celsius holds a single range, and
existing users read it both as the limit for any use of the battery and
as the limit for charging.

Add charge-range-celsius for the charging range, falling back to
operating-range-celsius when absent, and state that
operating-range-celsius covers discharging. Add the charge current and
voltage to use between alert-celsius and the charging range limits, to
describe a reduced charge rate near those limits and none beyond them.

A missing half of an alert charge current and voltage pair falls back to
the matching constant-charge-* setting. alert-celsius is expected to fully
fall inside charge-range-celsius, but when it does not,
charge-range-celsius takes precedence to ensure no charge occurs outside
the allowed range.

Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 .../devicetree/bindings/power/supply/battery.yaml  | 44 +++++++++++++++++++++-
 1 file changed, 42 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/power/supply/battery.yaml b/Documentation/devicetree/bindings/power/supply/battery.yaml
index 9575ee1491bb..6c034609621f 100644
--- a/Documentation/devicetree/bindings/power/supply/battery.yaml
+++ b/Documentation/devicetree/bindings/power/supply/battery.yaml
@@ -111,11 +111,20 @@ properties:
       for each of the battery capacity lookup table.
 
   operating-range-celsius:
-    description: operating temperature range of a battery
+    description: operating temperature range of a battery, in which it can be
+      discharged. Charging may be further restricted by charge-range-celsius.
     items:
       - description: minimum temperature at which battery can operate
       - description: maximum temperature at which battery can operate
 
+  charge-range-celsius:
+    description: temperature range in which the battery can be charged, within
+      operating-range-celsius. If absent, the battery can be charged in all of
+      operating-range-celsius. Outside this range the battery is not charged.
+    items:
+      - description: minimum temperature at which battery can be charged
+      - description: maximum temperature at which battery can be charged
+
   ambient-celsius:
     description: safe range of ambient temperature
     items:
@@ -123,11 +132,39 @@ properties:
       - description: alert when ambient temperature is higher than this value
 
   alert-celsius:
-    description: safe range of battery temperature
+    description: safe range of battery temperature. Where a limit of this
+      range lies within charge-range-celsius, the battery is charged
+      between the two limits with the alert-low-temp-charge-* or
+      alert-high-temp-charge-* settings. Each of those that is absent falls
+      back to the corresponding constant-charge-* setting.
     items:
       - description: alert when battery temperature is lower than this value
       - description: alert when battery temperature is higher than this value
 
+  alert-low-temp-charge-current-microamp:
+    description: charge current in place of
+      constant-charge-current-max-microamp, while the battery temperature is
+      between the lower limits of charge-range-celsius and alert-celsius
+    minimum: 1
+
+  alert-low-temp-charge-voltage-microvolt:
+    description: charge voltage in place of
+      constant-charge-voltage-max-microvolt, while the battery temperature is
+      between the lower limits of charge-range-celsius and alert-celsius
+    minimum: 1
+
+  alert-high-temp-charge-current-microamp:
+    description: charge current in place of
+      constant-charge-current-max-microamp, while the battery temperature is
+      between the upper limits of alert-celsius and charge-range-celsius
+    minimum: 1
+
+  alert-high-temp-charge-voltage-microvolt:
+    description: charge voltage in place of
+      constant-charge-voltage-max-microvolt, while the battery temperature is
+      between the upper limits of alert-celsius and charge-range-celsius
+    minimum: 1
+
   # The volt-drop* -properties describe voltage-drop for a battery, described
   # as VDROP in:
   # https://patentimages.storage.googleapis.com/6c/f5/17/c1d901c220f6a9/US20150032394A1.pdf
@@ -200,8 +237,11 @@ examples:
         ocv-capacity-table-2 = <4250000 100>, <4200000 95>, <4185000 90>;
         resistance-temp-table = <20 100>, <10 90>, <0 80>, <(-10) 60>;
         operating-range-celsius = <(-30) 50>;
+        charge-range-celsius = <0 45>;
         ambient-celsius = <(-5) 50>;
         alert-celsius = <0 40>;
+        alert-high-temp-charge-current-microamp = <450000>;
+        alert-high-temp-charge-voltage-microvolt = <4100000>;
       };
 
       charger@11 {

-- 
2.56.1

