Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796048384;
	b=3Y/178F+VlaB4DF1N6SqhXAtJmGYLEahwrG3G/ltfdZJis25uOTxeYk0DFWSsAzLjdhB
	 KfATKzPzDCqcYUv1YHlB9tIRi2BwgGxUcrg9u068eeTQ+mxUj1uWWfOhQN4+/3ZXjO0yU
	 vDEffW0zznT05ruf/30SPcReGV5FKAs9QrpYR1qL9ogOC2XZgOdpzBF0xupDwGfGfwdu2
	 dmg63mVDuNWlj6gQ9eNFFIAdoN2s/hc9b37xKlGD//cF0B4SZpVMtyOGkWQiZyjt4fj7X
	 jjoKqCMKcVZSXkBrn3zO8y9JHAv9To5O+vchr3MT/yzhdXaVADqwWMWFTJGRR+qe7ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048384;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
	b=XY39OyyH2ERweGHevoMCe649HVEKtYe/wXVdINRQuHGDFvU1KqEEQXlcBB6IDDOQTXuu
	 ZIArPTERxD5YfH3N43DsiQbQjco4VaOIc/TQ89ePOsktKOgp2kJsPVuGt+jNU4E70DgvM
	 nouslGVn+7+FnSmn3Sbshi4b1AgNjEtOrZ6bgeJzAQNIwGXmJHNfY2HtsSdX1BAzKUmOh
	 tdBmVxHGqXYIZtId9BwFWdsF82APSH8x6KvKseiAKLXelcC2VlozJg33iKC3qGG3xOt9t
	 qqKkC0pWZJ/cHIO+jSk9NYf/aae3J86Lobh5TANJYcvsytvEjWJx4JO9yIgh0OqSkYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZjFqkSzL;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D72E1606A691
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 14:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D72E1606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZjFqkSzL
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so72986845e9.0
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 06:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796048382; x=1796653182; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=ZjFqkSzLh/L0A8iX4Gdr4GwdFGLQb1pzoMH+3hKZB09UC9J7IEGTa/MPrJBxeIlHDc
         iV8O+wybdH04L+HrYI9BBQxJtsCDNkCKVCny8j1dI5q/9VmCsGqc43YTEcNn5f/O91iw
         WRX+Hb6oJECbKfqS5yFCqhxOgpRwtQ21Vk1bBw1S1QinW2NF1zTlpKrpdRlShlT8l5An
         WbOgLg+QF3mxbreEUmNt+MY+gCfmFrbsSJSvJfgXAVqCbjnjnQd6DYlk4R52r4KU4+N1
         +gR/Co1qnrpz7tlFZtg11g+fzmWPgJelcGALe6q4Mneoyc9IZMOoAqhML2GDSmVC1Lff
         gy3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048382; x=1796653182;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IndhvY8NiqxY3OjxGoSWdeyeGTSo9h0V8eDI3VvYU9w=;
        b=KwQ8grJmW944HgvKFFdKTPSGobVwY4GEMl3pqsv6saTfaZJI+3guNfj1nW4WcKoL4C
         hBsuaaRJ7jMqEwWkIKrX8dk2F2nshyfiMrmU+jkOHk9eEfKfJfX+qsUUl89etEM3KTiO
         jEeOh3TrHVPuXci8yR50eovGpXqFUOf5qSyAg/bBMCRzrJf7bFUapEhIlbewVUb1qI9P
         BL+ITEqRMlRT7smNldLaxkkHozZvgZccxesc+kO57nGNFqAkg/pbfCZKzW3+zBX9XAt/
         Ztouy61AxK2HkpOEZV9vMu8Sd+sJAS2sPUhDZZVwOPCLQnKG8pkW2wBTF8IoRWbFuCka
         aEeQ==
X-Gm-Message-State: APuU4Z9favKece+JO3BUxsheXYT9ji3WaPpz60KPjLGJniIS67Gsl1aV
	Yy8ctaGyK6EvLeaUtP2HQCqNqWTFQP5XWfPZrTbxDPGRdzBjhucFROkRaUg9rvVTOQw=
X-Gm-Gg: AZFdTZf26H3ARpMTEb72jnXX7zgucJ53rCHuKK5rDHK0EtJnl9srALz3k3BSYC/6Th7
	GOnM9BVKnIWJdW+riLZubW8864q4IEQLM+YJf52tl8AZnY+IrwPk6TDUJBNX+UqXFZuJ3rqxSla
	g2nweBKvsK6BvNN9ne/stQhUZN7w7Z8WAErKer8C8O2rrdydVeE8/6GObPnzMsq2o9AOOgBw7wa
	xfciCrEhlXez3RgZFPRVkM7N09I/XX9WbkMgzC2Dpy7F/cb30jW7ksEUt/RbYAq1I6vEJRSXj6O
	Vx1NI4k3QYcvMrB9g4ViiEiVh9z9LMJ5fYShAILrJYgv7tq8Sfb/hy9d3dR/8kqY10Zp1vCVuNO
	HMbiPMJS9nwQTdgD6vgycz/wYM1lbDgNQHCgZIMASRFRDOQySuvYHZtb8H5VMTs+fOMzMdLulmQ
	y4ioYEmtEBCZNDPOu3m8pR0U0bt8P93wCCIpPxFUoMhxdhH2XHHugmhoTMg90bb9wqEqDby9eKS
	p3fodwots7kFjmYh3t3dx6exaQopo/TuK2ZksJO5cfoSuxAw1GT9B3dGfV5s3cO3pHDkil9kUbA
	25hD+qY6lLLOa1Qf2BDhT/TGC2zSkG6VHbmW7TOEjGRlQloSG3QZTC92
X-Received: by 2002:a05:600d:1c:b0:4bb:9dbd:feb7 with SMTP id 5b1f17b1804b1-4bb9dbdff35mr396998435e9.9.1796048382128;
        Mon, 30 Nov 2026 06:19:42 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm624295435e9.2.2026.11.30.06.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 06:19:41 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Mon, 30 Nov 2026 14:19:31 +0000
Subject: [PATCH 1/3] dt-bindings: power: mt8196-gpufreq: Add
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
Message-Id: <20261130-mtk-mfg-thermal-v1-1-e0617e26f902@baylibre.com>
References: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
In-Reply-To: <20261130-mtk-mfg-thermal-v1-0-e0617e26f902@baylibre.com>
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

