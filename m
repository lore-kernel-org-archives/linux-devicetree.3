Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485066;
	b=pKQ89cqaujHoaVzTu87RShxNISofXEANKk6Bwkpsufq20IXzxHS9+YNinPPw3TWK92u8
	 rFwjqfXHwOZlzREQXLkaJWTJh2mC9oyic3iD7mRCAiv8ypkH3uWUq8UHRhTp/QLC/BEuB
	 DsWz8UqKrKkwqfbHhCLhHCuaRD42VkoBNuu5kVP8+BsRfdusUQfrwkJpmoaYxONWOJ98I
	 fNsyjgASmj1TGbW28J+LAsVbXpd+NlujkItpXAkXEldbn0WfXZ3CRg+AdMefi4eUBXQI8
	 /2ULE5c5cNR2liNL3ARWjPSHJ/ki0UJPrJ5v6p1ys1eo7obfU7nDQLxaOXxdgBPI1fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fuvtIt4mVzYIYFNq5c1iUdZp71XRzUpej+OLaJrFa/A=;
	b=KzWEuvkiRpfnhyy4DU6eidQmPyAXMGN2CWhSr7m2RjuEXc0MP15KzglD6/vqhVIIlNZK
	 zqNbYno0veP+cTvWhFkGqzvwUciQxI7tAI8uP3u1mkPYOKcwA6NTFjy099BqxoJMcDzDW
	 XuqPcrQDDGVDoEolbH6RXEORyu+pqZzGrU8HtrrhcOmWZfx9Mg8PwkP462A0nCs6hktVO
	 aLCR6TNm8vYW8J/AdgbPr9ZaFovOD/MO2kRT3SF3BvBaTKFEQK33krd3xal6vvunFZlNa
	 L8wQ/T9KE5wzzlrexCeWWp59Vy1tzU0cfHpm5AzlDorPcBfwtmaCzWPmYMdQMJJd5zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mgcrea.io;
	spf=pass smtp.mailfrom=mg-crea.com;
	dkim=pass header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=tVhy4aef;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB976606A697
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 15:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB976606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mgcrea.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mg-crea.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mgcrea.io header.i=@mgcrea.io header.a=rsa-sha256 header.s=google header.b=tVhy4aef
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso810244f8f.2
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 07:37:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mgcrea.io; s=google; t=1796485064; x=1797089864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fuvtIt4mVzYIYFNq5c1iUdZp71XRzUpej+OLaJrFa/A=;
        b=tVhy4aefhlxo6CQu7Bhy2BnBnJy312+jlyHKzSXV5gbzFg5oTpClfcqkdjmBt+eH7I
         FIKcGwR9lqX7PKpsuebhCJzHCDLcVjHj9Im6EfXFZuqokJfZPGdY4DNGJ9bdQPwCji6R
         zECGXcekdcDRtxd4bW051gZp+r+Vfbie6f62O0XcC7QtAsYOpM2A5CJHLXtOGGGyrV4M
         vXY48i6+1UwSJ+Xv03mHnQpJWWW/14Gga+vdTkC2ON+Dk1optKGbDns63eL6DFL1xSUZ
         aIcb0BKZFxGT8ykgKHjJeNHQNvuPVXuMjhSOJORGShC9XRetaV2NTr03Zx2LYFJpS0D9
         P6lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485064; x=1797089864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fuvtIt4mVzYIYFNq5c1iUdZp71XRzUpej+OLaJrFa/A=;
        b=2yTri7/swwCq6bmX+gLEL4myA7aY8Ez/MaCfAy7HCBon3+9C990dzdcJv00z64vINY
         uTfPyU56iRT8P612DrgVFdPwIahry8g0pJb1KpDu/HbPmjxR8+3y27ebkc84BLjMCFIh
         RvgnyPAWrjA3M8YcIOwRNrsiVOqZf2SIc4647gOoef6rrw6vCyr72Y+BsG6tj8K/iC00
         ZfFYjNoHsbVocD9FME17Xu3IeEZymnD7+qs0BU5cMvE6ORHx1yj1UL0RzVXLho8xxXwf
         fU/e23RNRbZZhjw3i51Lfc5cuknjj4R2QzcTiMbW4xxPMcjaxu7A6VBboMLJucUVrZrm
         sShQ==
X-Forwarded-Encrypted: i=1; AL+hErEg3eoWjMlXuLnIY3/cLiHpG7SZv5RwrVPi7CUywfYGHuXWYWJNW0zzfULB/e97F2ELruJKdAlXwLTs@vger.kernel.org
X-Gm-Message-State: AB4q+uGiluTA9dZFEl2zTK2yPWpc3nUmZK27ksFUX/QUJDe5bJ+ocgPP
	Gv88RYaoc5PuWYGUOzdMN5SsoyJHZrhCN61vOf6QzmxK2+h1qghFyHNpdjsCMeUKvUQ=
X-Gm-Gg: AZFdTZcmwqWP3IMegErf9zF+M24sr8Obyfp54WUMLj9chGKnhVo2z1d9IKFbiqfi/y/
	yKucgCJX8nmJ0CD55UDGt1+9jQL19RFtcw9cUh5Oem7fdqA5ykpTqZsAQqUwsQrpA/RPatcY2K9
	cUvCULFw0ge8LB7+WewO5lIgWe+Z0vdNuI5YVotgFs5ROoN+ti4bS0HelJPO9B6e8g7ljNFl67y
	Se6Ksa+bPVxe2ZwmONb1bpRuQCt0lWyEcs4DlrEF+8nT4XYB2MxNXc7RuLeziGI1KDYv/U6+iNG
	PBwnA+dRvrwPJjIyReGr8nWFUgLq1X8Us4IJlgDUQlKttKN0qW5fv2vx2rgEmEWUL5yQ3orLNGd
	vIdd9hW+vpnOhwyX1BTMEouY8TP4Ay+C2IvG2y2ZBeRk5MZa1j9V8vfb2zq1rMDBF5JxIDN3tx1
	dFy+N5/kUGIkdPT7NFHVX8RqbC4eqELfBWFbs7W0Ps44Tghkkv+ocqO4AAXd6lMWqSawoQ8DpJN
	tRxY1nMGbE7pWIbxtqTvI2K0jrvZcemcNhd2N/e80G3P+h0U9Dn75zDaKHPq7cTt23n2e75oWAT
	+ec3NluMWuiAVWrMRipZrb/OGzdl11GBgw2FzlW2OAkx4YBxHH0br9UTkq6B76Q=
X-Received: by 2002:a05:6000:2907:b0:491:fd47:5df3 with SMTP id ffacd0b85a97d-4d1e291c0ebmr10517996f8f.7.1796485064500;
        Sat, 05 Dec 2026 07:37:44 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:9d2:5a71:51b0:ac1f:5c10:21da])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174ef2372sm12196506f8f.59.2026.12.05.07.37.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 07:37:44 -0800 (PST)
From: Olivier Louvignes <olivier@mgcrea.io>
To: Lee Jones <lee@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>
Cc: Olivier Louvignes <olivier@mgcrea.io>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Sebastian Reichel <sre@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 4/7] dt-bindings: power: supply: axp20x-usb-power: Add the AXP2101
Date: Sat,  5 Dec 2026 16:36:21 +0100
Message-ID: <20261205153625.21329-5-olivier@mgcrea.io>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261205153625.21329-1-olivier@mgcrea.io>
References: <20261205153625.21329-1-olivier@mgcrea.io>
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

The AXP2101's USB power supply reports whether VBUS is present and the
input current limit, like the AXP717's; its registers differ, so it gets
its own compatible.

Signed-off-by: Olivier Louvignes <olivier@mgcrea.io>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Sebastian Reichel <sebastian.reichel@collabora.com>
---
 .../supply/x-powers,axp20x-usb-power-supply.yaml     | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml
index 2ec036405..439b3ea6a 100644
--- a/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml
+++ b/Documentation/devicetree/bindings/power/supply/x-powers,axp20x-usb-power-supply.yaml
@@ -25,6 +25,7 @@ properties:
           - x-powers,axp223-usb-power-supply
           - x-powers,axp717-usb-power-supply
           - x-powers,axp813-usb-power-supply
+          - x-powers,axp2101-usb-power-supply
       - items:
           - const: x-powers,axp803-usb-power-supply
           - const: x-powers,axp813-usb-power-supply
@@ -101,4 +102,15 @@ allOf:
           enum: [100000, 500000, 900000, 1500000, 2000000, 2500000,
                  3000000, 3500000, 4000000]
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - x-powers,axp2101-usb-power-supply
+    then:
+      properties:
+        input-current-limit-microamp:
+          enum: [100000, 500000, 900000, 1000000, 1500000, 2000000]
+
 additionalProperties: false
-- 
2.39.5

