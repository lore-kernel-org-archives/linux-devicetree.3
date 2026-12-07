Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658393;
	b=3G1so8HH5Gc4pqEM1vOOX0lyahpvm0RMZ0TgqfhFfFcGnWsZ8Tpa+ywYPElAllNqKK2o
	 6/O1mnNBqW5n9yGK5nuDw4QToRExYkmFrDpY4tRwdkDSKMUF9yg/nb6pEoNu7I4L019aq
	 kwwx4EVrh0Fz9LUoW4QibIyTqhep4vF1qruHHBgn4WKkjl7I72zpDBRbX1/Jg2Ry1XELe
	 xwnwvIzBXasgQh3f3/6AmKds89H46U9DDNmbGH5kO+DYybgZmv8ESikH9RBbMg4IvQGBS
	 YM/wU1AI5yBybnu3idhBs1IembjykTQIdtqnmSTidx+yezf4dOZneHqee7IjWqhYCQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
	b=KzHKAjXxErdBWNmYUJSbT3FJjjwq0J8V0bTO1lZMKK/7LsjzGbJjHopEpO6luQMkML0h
	 WF5BMaoSA9nAIasqipQG8V1bXH7XJUAZBZSA9pMSncJdh0dSanTezWlL+ze3AP//iebc8
	 0sCr9VdzABFqQoYb4aVdwaK36P6bJdvUx5nLfDKEL6gDXa53GRwj1HTsg0Yfdjnb36m9m
	 pyw/3eP6Zm22ijn9o3SuZPw/wwI0TGezx6Ol74i/K1Q7OnUtx4cZZ3xO8aVHWcw7V1JNJ
	 VKwGTXf2UREOoYj+mNb/n7LJSb2Yh7U5uwDsqMG0ykIFjrfeVnoiJOczLc1MP0MYTiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mQxM+R0R;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6BE2606A32F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 15:46:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6BE2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mQxM+R0R
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so27608325e9.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 07:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796658391; x=1797263191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=mQxM+R0RTFLUXXEoAUHlxaIkD6skvUMBuBLc+sTXNoJB+2wizoc1pv3L4tIrmn3A/f
         hGxJ6yNwKKwMJnKOofRJapto/K/5GebvZes425dhuc5srxbZMJgaVueWa7zQPJWzeWnY
         uUm/qv2X4K3QDgIRsBvTEMrCPw06G9cG0G0db+142rPnXOdmyZ6TdtjzuSnvYXviuaMe
         ysA5UpQOMDYTPayhbDP2dhWHc18cF6XjNT+x0/i3RbhBbcM2LTq5SM3IU1qbuW+0sVhi
         msf1dAayv7AmmJX606ouzkpIOZ+EZxJMb8/2XLCT070TCBvbcZhWwTMPzMsS9GQsjtKu
         CQxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658391; x=1797263191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=nykaWvBOGx8xVZfbnYDcZ7lpRFbJ4URptsAQ2/XrQKioGCDKPUVZ+zu1bKVtupfiJg
         rUScov7rz/CQO5TaY1hJDYUHMa3dganaooqyloS/aDLgb2EKKHGlh09iUzRAEGqMZz5a
         FvgH3j4t8B25b5X5NgDi8lPMyUstyvYLoOhws4q8nLf2/RKxqnaQar4tHR1WHBpQ5INF
         DnzsBZCNj+zO/MorXRhaKuZNHa4yaEtvR0Whd0vucQX8HsaCRM60A/LQ60vxwbcV9WJS
         nwOCcn/zaGQq0ijik32YSbsPS+SXPE7HHo8D6ddKlOoXlOke8Le0N3qlz6Lg6XLe3xVe
         JPBA==
X-Gm-Message-State: APuU4Z9ixEfXeBFVB6HgYSLcBsZ9zSMK4ZUPxUlAHvF+pDLdlv2fkcSn
	WVtQEGW+mFeifjwPTbsqhccQzvm1rZRIEZAsnB40vzFrLbepegnF3OW6AaZ8672/Dojs0eJJPHn
	2U2XckB4=
X-Gm-Gg: AZFdTZe8wdJ4+dJZzlUFb/4HWZFLOa11I5mGRL0wp3JR/gJ4b23VRvlSzMKqHjg2H1l
	AozXOFhmHNmcDpbNkfka9O6AEjg53bXWFDMuemvdOi9EGte6b3RMmUMMP1Dh4cQDbV5MU0ZsB59
	KhvFIMdYT9tLUkBP7VNYV5q0SdjmvIqohUUGk+y9b+XK2cYAAmKfuWgpYYDqA3ZrAe9hUEqsO7O
	XDt8Or1jV0ClTExWpFKgiKcqhYPC/DRf+Rjw3gXI6ewDVzc50pfSjot7OgUzvjTp69wGX6ZQ6Om
	JZdZuteeA3SKPdfky8QF4Hr53ucXO8jIaVjrxXU++b8mQZwNwseFFEj0+GSSIUn1eYrkvKm3+aI
	duTsG8iNYB/HedEomgrjwGVJzQyPG9k4hOAnrUk5CyW3PUqouWyirkSLQ90WcvFLesF9lFsrVWt
	oFnVXy0BKoKlUrsTh7SvOqRDJvy5JQPyEZXFqKLgesEGpFIsYhxSoUo05ak4TIvifm1rLSE8jPj
	gyF9j21CGcZVgDC/EHvTEnrXIaVWnVd1ShQDzwZkzDE00jqKaaybqQ7YseMKhGrMw/wTsifv0KP
	dRsgmaDfZjU9L9+rs1756jGliwUiaMEUl48GfZrzkArEFMl5uUVan/ELF/qO1083SJ9rf8h8M4x
	PEg==
X-Received: by 2002:a05:600c:c08b:b0:4ab:cc03:7f60 with SMTP id 5b1f17b1804b1-4bbeb8d1104mr160174325e9.18.1796658391155;
        Mon, 07 Dec 2026 07:46:31 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm306915845e9.11.2026.12.07.07.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:46:30 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 07 Dec 2026 15:46:20 +0000
Subject: [PATCH v2 1/3] dt-bindings: power: mt8196-gpufreq: Add
 #thermal-sensor-cells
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
Message-Id: <20261207-mtk-mfg-thermal-v2-1-794816882aa8@baylibre.com>
References: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
In-Reply-To: <20261207-mtk-mfg-thermal-v2-0-794816882aa8@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, Alexandre Mergnat <amergnat@baylibre.com>, 
 Moudy Ho <moudy.ho@mediatek.com>
X-Mailer: b4 0.16.0

From: Moudy Ho <moudy.ho@mediatek.com>

The gpufreq binding does not allow #thermal-sensor-cells, which a
thermal zone requires in the node it names as its sensor. A device
tree therefore cannot use the GPU temperature that the GPUEB reports
in a thermal zone without failing the schema check.

Allow the property, with no cells since the node provides one sensor.

Signed-off-by: Moudy Ho <moudy.ho@mediatek.com>
Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
 Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
index ba7f506dee9e..173a5a72ecfd 100644
--- a/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
+++ b/Documentation/devicetree/bindings/power/mediatek,mt8196-gpufreq.yaml
@@ -89,6 +89,9 @@ properties:
   "#power-domain-cells":
     const: 0
 
+  "#thermal-sensor-cells":
+    const: 0
+
   shader-present:
     type: object
 
@@ -133,6 +136,7 @@ examples:
         #clock-cells = <1>;
         #nvmem-cell-cells = <0>;
         #power-domain-cells = <0>;
+        #thermal-sensor-cells = <0>;
 
         shader-present {
         };

-- 
2.43.0

