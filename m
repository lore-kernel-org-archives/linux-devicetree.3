Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550332;
	b=vVxTnaGbKfHX0F8ViiEQLBb8txf3UbzxhhY3WDV3J+/Di+j0nLxtj7cEx4wq5FJR8S4S
	 A0zmpz4x3c+mGW3KJuTZxXkKjCMuoiyqhfzzhG/rZJsuK0QED/8zNhb3NvAcTAkpc6DCB
	 xlKGPYnhMBI+W5GEktKm81exBW+b0zAUHbinBS/X5v01itc2C+1qGPXJzwMwgUtCsBxZ2
	 j5e6JnsBgaepArAcL7crZuRsrD01PfpOCZqntfHXM+dSPyaCXQqHlCHgMG/SqAxtcc9wS
	 JuAIByrTZ0apHisWQ8gbDUoNZt39DIxBte8RKrtqOG6fVg6LNhcGhiR7U4gloh+sZXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=SFun55GIne0Xv+09vL/G9MkicTKH9TVJc3KCgKWJEyc=;
	b=0tuJIf5GvYGVHyqvraEWP0hKKSb6MDzHST/KIEdvGnH2d6pol9bBN3phPe/t+ghpVUL7
	 7pkRRh2ZIYCqwy3m1aSAMQc6mL+DKW+f7CoX21L/1LDd9RNBaG5gOl098sqO7f/IJI742
	 ZPDF475JxUVuLLvUOaAxLaYowpEF9HFaENd7P+n95UpoKN44N5njQP95x5NS68aXqYtBq
	 ftzJcrCxI0SYzUpeqREyL7proxgiQpYtlDbAg77fwAe6xzUTT/bUH3+wIhj8G+FmNey+o
	 8AH5BFNKcZs+rPj6OYJ2TnxegSyYLK29IToo7wgJltf1KjyfNZUbMyUqd6qYfDpRr9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZXSoeMAA;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8B3606A329
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 23:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E8B3606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=ZXSoeMAA
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a9be758734so796578f8f.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 15:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797550330; x=1798155130; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SFun55GIne0Xv+09vL/G9MkicTKH9TVJc3KCgKWJEyc=;
        b=ZXSoeMAA2ULceDoVQP7dWGhzmfTJJ/izjX5lxqQBrWLpXfBMTcUciTXhCqk7IVmvCy
         G/9wjCnLgJvDtTZEX7pjdC8My8zb/TrfuTDiaPqqewB21aBWNkQGVkGugi04l68ta8Fg
         hhZPOy+ulgBwBtRWmAiRwrhqAjhweJc84CGaGAwUN3bScRH9VI7koDbT0ngHEZFm+u0t
         0LJGqPD3O2pq3QcO/JNGxxB3Td/TIMGNaxQw0e/DYholrSHrtdEPjoFzBfsiIjPEPj7N
         RkiBJk6jX2N0C7xPw09zK+G66pChWrCF7+X9FV306axM8Cbigk6ylzy0nu9dryrczudN
         Cusg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797550330; x=1798155130;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SFun55GIne0Xv+09vL/G9MkicTKH9TVJc3KCgKWJEyc=;
        b=Ara3tkKVjcK9DMjA3hpLfXJc6WknEAPpHppT1rRtDxwyVa2qS2A/SDzzIOtESQiohw
         BFK/FGaSSYfRZSBwprpTTcKA1NYiVVekD8c14T3IuTH2apLzEBT30vMWfyXmdprYW0MT
         suSs2VuqIwFWGwOtLZ/S113by6PAWpwhp56yqNHSVGviKkq92mH8wYRkmeonjZYb3s2O
         b9NsZnHaaEESFQkEyOMhf7++wqECEcf910MzoIlo2ydg4T2ODCjxowDOHLVcgTUaK5R0
         M7hRbhWdlcI5G2DOqWeFYaSXRCckb0mwJBMKNZYUE7zNugxbrhu30bD8qmcYnXVUBVou
         B6hQ==
X-Forwarded-Encrypted: i=1; AL+hErEytz02SZVBDHOu2R+hHVoAlkv3UysTmYgQN8+QpJMgyZkZQb7wAGUTReEdD7G6eD0zJugOSbeg2CO1@vger.kernel.org
X-Gm-Message-State: AB4q+uHm73FOaV6uQjYYCqohQqs+tE6slzrKSJXEuzcNiDmzmb3fZnq1
	N1uYpmo6rvk4UI3jdqHT1AgAOgnweeAh9cSHvA8+bOIIu4RCXM52XnW3QJYzZ2A8KJo=
X-Gm-Gg: AZFdTZdJWslf3nPvvvAnmYTD6zNZ2FAqeZhPChstafEJF05hnJFM9o+Xxjyno+13YBi
	adSNFNKofpUdutof5cADv0fmpjrhh/qGdJQH4R0N0Y90gQSoo1ERpYKme/NG0USIowpJXQl9z5m
	o7oClL7XTLZtdmokW8aQV7ebewRzozVFX4TnhyjooNlWmlN7j0Ar4XztLktbLgBrTzcwXmMgYQE
	UVOHQY2eqkOq4Jv4u09ShnfPedqyS0AK/qiQ7975Cgo4mCk1U0NzPTDHWCHuQuWLtksAZbwltWX
	DnVKzBK1FUAjEGwBHsshkkPeB+kSKG3vsxgH1Rl9ASeHm2Fjs9CryGRFJeS5BGtHMjz7ViWSNHY
	vv7E8Ug+iXgXMW9TV9FbW8KrCirw4KQiGqgPRI2NrzVJ0L79qeloy62YwpirHSTY9N4bcymF3A1
	6vPBHgd+Y9OXS1RiSWF6/GO+Qe1KqiMpwxhdmKAM0FrvJPNf3ki/IyrophtmfRwAOvA5tUlDliL
	gf7N22nnqiwWRjU8hPlWSsR3qK/yX+/kqrrwNPmuoiO9k5tsrHOx+ifunoEUFEg7FIjrRRTumGw
	gLINo5v9+E4erm2hdXRi8CGf0GoVlb50e9jrdMtxgDdk0aedMwMusPCRVSAvuN6jlftary+PHw6
	Lcg==
X-Received: by 2002:a05:600c:828f:b0:4bd:a234:fc32 with SMTP id 5b1f17b1804b1-4bda234fd19mr34363255e9.6.1797550329903;
        Thu, 17 Dec 2026 15:32:09 -0800 (PST)
Received: from [127.0.1.1] (82-230-44-19.subs.proxad.net. [82.230.44.19])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283e2sm16111036f8f.40.2026.12.17.15.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:32:08 -0800 (PST)
From: Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH v2 0/2] Add MediaTek MT8196 SMMU wrapper interrupt
 controller
Date: Thu, 17 Dec 2026 23:31:57 +0000
Message-Id: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAO1wJGsC/32PzY7CIBSFX6VhLYYLLS2u5j0mLvi5jEzEVqBVY
 /ruYp31LL/k3O+c+yQZU8BMDs2TJFxCDuOlAt81xJ705QdpcJUJZ1wCQE9jGUBJmmOc6S3pacJ
 EB8dZC56j7Cypl1NCH+6b9fv44TybX7TlrfpLJLzOta58YsTojNSOMYZyaDoGIGUPaFuhehQOr
 JVGsU4pI7j2drDcoRDkbT+FXMb02F5YYJP9u3YByijnyrPWKS+V+DL6cQ4m4b72k+O6ri+SUuM
 YFwEAAA==
X-Change-ID: 20261117-mt8196-smmu-wrapper-8d2041f2e65c
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 Alexandre Mergnat <amergnat@baylibre.com>
X-Mailer: b4 0.16.0

On MT8196, the multimedia SMMUv3 comes with a MediaTek wrapper that
merges its interrupts into one GIC line, which stays asserted until
each of them is acknowledged in the wrapper.

This series describes the wrapper as an interrupt controller next to the
SMMU node and adds its driver. System suspend is not handled: the
wrapper and the SMMU lose their configuration if their power domain is
turned off. This is to be revisited once arm-smmu-v3 supports runtime
and system sleep [1].

[1] https://lore.kernel.org/all/20260929034510.2023173-1-praan@google.com/

Signed-off-by: Alexandre Mergnat <amergnat@baylibre.com>
---
Changes in v2:
- Rebase on tip irq/drivers.
- Binding: add Rob's Reviewed-by.
- Driver: move the Kconfig entry next to MTK_IRQ and use
  guard_chained_irq() in the chained handler.
- Driver: add irq_mask() and irq_unmask() with the IRQ_DIS register of
  the wrapper, and mask every source at probe.
- Drop the MAINTAINERS entry.
- Link to v1: https://patch.msgid.link/20261117-mt8196-smmu-wrapper-v1-0-229f04d9f693@baylibre.com

To: Thomas Gleixner <tglx@kernel.org>
To: Radu Rendec <radu@rendec.net>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Matthias Brugger <matthias.bgg@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
To: Alexandre Mergnat <amergnat@baylibre.com>
Cc: linux-kernel@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-mediatek@lists.infradead.org

---
Alexandre Mergnat (2):
      dt-bindings: interrupt-controller: Add MT8196 SMMU wrapper
      irqchip: Add MediaTek SMMU wrapper driver

 .../mediatek,mt8196-smmu-wp.yaml                   |  70 +++++++++
 drivers/irqchip/Kconfig                            |  11 ++
 drivers/irqchip/Makefile                           |   1 +
 drivers/irqchip/irq-mtk-smmu-wp.c                  | 175 +++++++++++++++++++++
 4 files changed, 257 insertions(+)
---
base-commit: 50116671ec4397e3d1cc6b90599b32afc8c2de33
change-id: 20261117-mt8196-smmu-wrapper-8d2041f2e65c

Best regards,
--  
Alexandre Mergnat <amergnat@baylibre.com>

