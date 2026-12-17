Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797528247;
	b=sc2uYlbb9Ea5OWfCbdayHQxAk956nsXkAGXYmnKcazcdX0hEh3/bO7gB0MXxjLbgHT60
	 2RXzYhIGBLDn3d7XUJtmBB/FzX/pw9LWU/6PtM3RsWmHzHMIfvtTt9tULpG+HvltXQfB7
	 MU/urtu/ER/+p5djPDAIR5f3Me6uQDPrQLeUmR7YtKVszV8C+jgFcuu3cvJCJhh1mfsqj
	 R+MD9fZ8vglE5OPkHhwaC8x7a5xc1GHGthnT4zLx5OkQIZpsEDnqFMrYY2pB4REgnTehb
	 NFinwIhNA9Q52hZ3glKuP0WHDexlnFrcvN95PDSGzR5A8WPjrTMZD2AMYYtYSLazzDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IMFdCe5KUFwcbMq+2r/UDZ6yoFY8EkHdgZ2lsD3umW8=;
	b=nwZKk48lupL+g1Nr8ed7xywhIYJO0nGD8o4/QsuKH3q4j5WWUHEC1YGo8/IRqv2HtFmc
	 uM7etORwFv11+HaUrXd213n91oUT0xwoqifHMlhZZEqjdi24baSFkBj0RygklowUxggDL
	 d+o97FglrC8gjRP9Onyhqy/IVH0JXcGmQEopntDybhLosBvV/u47IwBLX/yxhl+3SgW00
	 ZHvQX5F7fzLuCFZsF1Ts9b+IG+kelpu4LF5+zb41Hs0Ik2m7XDI9hlYTLU9Lic3Wml48c
	 I7ZMF19e1Hncmg/6Bfs6nBFaN2jYLzhe5MLIMvsUxO1AjP8KtNetms9PbZMYYSVZBdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Nublv0g9;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2785606A693
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 17:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2785606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=Nublv0g9
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so8424585e9.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:24:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797528243; x=1798133043; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IMFdCe5KUFwcbMq+2r/UDZ6yoFY8EkHdgZ2lsD3umW8=;
        b=Nublv0g9b8wg8lhoIZE1zkkD4mdRnHWvPT0dvZ6uJN9icTqQGybamT0uBuctkYZA3S
         DhSWi/AfmhJ8VIcFUMUBEjkYxIbgY94nykQpzr69z4I7lNaGsn+3twfukZ7JfetR37pb
         blLHns2RyrZKHtVeCo0CA/sW5gwmqfRN6isZKudhUdXpk0ZT31w4LRq8cnjHgPeYoj03
         +LD3ReSATEuCWIbcd1fyxtAgkpSYduuR0H6ZsuKjTLn8G8t46TOIYMb/766zH0KIqI0Z
         zWM5Uf8SPkvkoNjfZYaNcElkotGgaTIlrep1OBM+0KYeroSfYR0RkY5/P6UBG59gTGpl
         46aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528243; x=1798133043;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IMFdCe5KUFwcbMq+2r/UDZ6yoFY8EkHdgZ2lsD3umW8=;
        b=S5smiCelKQiTf3RxXP1JF0dhjRgkpaN1irRM5UxkWvrO4tayUOn0uAK9dd8dJDGQn+
         FoIv3qaFlNMgFxo4SkWSq40kf4PMkcpTPMpYJeZmPCblu1gf0pHteG89Hg3jbjjuYPnx
         mJYCOfr1/tEMUb01K1dIF7bH5PWimmguqkWW4uOsJ07goLt5ZX6fMjl9gRa8eMfDOuHs
         FzGZjqOnMIKHYXea5Py1h8P1qITu95EDnXWhrNCHV0zcS3cf+tMrqPQ4UgqPuR05k8t0
         WF/NlCSrAB627gTzbN7rtKIRsdG0nI8Y9w8uEc1sAcQs0okAEsvkOXVAtJr8o5RjgxXR
         0a6w==
X-Forwarded-Encrypted: i=1; AL+hErHeDpSdcK135yaullvsprQ4BGufXTMQNYh3lyTLj4x/RZ9j2Hx0OCOX9XXa9oY8dJInTi+drjyYHcPp@vger.kernel.org
X-Gm-Message-State: AB4q+uHSaXDgTpQ80kBC+wCGYDllNETAmyL/Awa49kwAYtAzKIWfpPRD
	7ulGthWyCRz1lzMts5TVuK0eWFHAmyjUA81hOFQ+k5DW1ECD19fmWkjSu/VN+Z6pGw==
X-Gm-Gg: AZFdTZfMR/Gxf3ofim1RzMy0HtY4TS08k1WSHSQp7WNmdnI9kP93RsDcvSHoV6vt0uA
	rFQvNx6N1k+rzKhQGPxE9jbXQxikHDrKGtJhCbymuGRTY/BlhAV/r+5AQQ2qWP6G52b6OrzOPyO
	mX/izKDcldTqkPoR3Xcl/tb7BqbdQGAPWCqxkZZTuJ2JIUOs8s2Ty/OAF98ovZpbVDROcWGQ9dt
	WPNV2t3KAIxt0noHx21Xr6rEPO3BpfkQgFNrOww/NzHSHXP3pZNKH2BdINYMw7K7lRYOgVOiA26
	/HrAZCMTt5iZEAXzabMOD0w79qZ2i426ajALy/aQ3tSgGk9DKZqb7em0DU1YQkch0x/agfyiKob
	Nh9yk9N2Fo9xBLOxuDbr/Nb/8bw6OwcxsCLazIE4KN7Ei6rc/9Nor0BeyNP9Ff3VfcDZVq6zRLy
	6jpX1b1YLaGOHP93jB3aZdodl77nk3XUQUImSX/r+fGRmAD4mpgnR8uVSbhy+KVx5tMa2p9OcCD
	oWwmRMWDcRpWTDKfUS9lEvNKsH9UB7qX9LnsMx/3z5Uwh3lXGIrsVf5ZKv1De8WCRoy8PUoTTsZ
	mCZIuAwv244JHY8CpcwxlMp0E5eSjCYBlFXeQkUcttkUMCixaDJNhrl2QBBI
X-Received: by 2002:a05:600c:5397:b0:4bd:980f:53c0 with SMTP id 5b1f17b1804b1-4bd9e0d589fmr42681735e9.26.1797528243335;
        Thu, 17 Dec 2026 09:24:03 -0800 (PST)
Received: from [127.0.0.2] ([151.241.171.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3712e39sm3531625e9.5.2026.12.17.09.24.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:24:03 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Thu, 17 Dec 2026 18:23:36 +0100
Subject: [PATCH net-next v4 1/6] dt-bindings: reset: add HPE GXP reset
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
Message-Id: <20261217-umac-v4-1-5b09ed224277@9elements.com>
References: <20261217-umac-v4-0-5b09ed224277@9elements.com>
In-Reply-To: <20261217-umac-v4-0-5b09ed224277@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Po-Yu Chuang <ratbert@faraday-tech.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1617;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=2vymrweYYqssmaWrZsZxGrsTkR13twRcRwSpxxa1oHQ=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrJBqkeLE1xjFB1kd2tYZZSShFWTx1vkeZdQCSx
 UB8U6D61KGJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayQapAAKCRBimpLMgN6T
 yzWbD/4+dRW8dlAIIZgFZQqeDJ/v4+QlCwfrh8cevPNgGQcyP97oIjFcxZJSLX/Qa2vCA/hM27a
 XB8XLcUbfgoDq9wwECx6DKM+eGh5HsnH+9QeaauOv0s4irBtl22CgNwic4BxnN2Uy0INuaRvG0d
 7ioWS1BKnt5tYnjhcQdOpbH4oKli0ezPNdL7dDwi9gmOFZV2FGDQnoZNLJ5PDBC9BWhaj8xOC11
 smDZsFrWZRB/0YkuP112gn2I5DEeBdVojBkDOkKmmhSqohzXUloM6kGmMbc9a1GySM/RTNbYX4v
 ATs38whu6m3dESD3rANbUEgzQFVsZ1STr3Z1n1Ojooz+5Croa4XQlAwHa1rubG50wlOmJFVsaGE
 Jfr4Pf70PcgOjIj0eP2yABK8+MY6jwMX3nkWYWGHaerYARagbVeNQA+h/X6MXiDbC1NTC/1kfJU
 nuBvi/NSZKzonmJxXsLNIyG/fRBdKKuOLFwtOyzzN5hrpcRtvQ4pMgh1bNhl8QCm1vpoWFR4GKi
 ocJ0YzBtGYwMZeiI0LN8ZhLOi/KfIwP+0VygEs19kBz5MW5r4cOFLlOK5XxFObxA1/Fb0YxfYqP
 s5VwSQSrrcpNFdQfzzAR1AzWG+cZnCUlzDoKFvXNpi4lhH87pyPgFqyEnmSZro8mzNaZsztg13E
 rvf0HtnqODtdgHQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Add bindings for the HPE GXP SoC reset controller. Consists
of a single register which holds one reset line per bit. A
line is asserted while its bit is set. The reset controller
is a standalone device on AHB bus of the GXP SoC.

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
2.56.1

