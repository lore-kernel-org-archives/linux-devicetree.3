Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886744;
	b=XowvRE8rLVVfjv1TXv1885UoWNQGJPmTu7eyLUw7teXMXqQ3Pnh9hWXc00KeFk3ipEXI
	 xOhEUgwzevANOOJPOHMecDc2NTOfaV7rGRXkTwYpJE0FKQ3wC0kJObUVoiGAOFn/U6oBN
	 TeAcXRsBeovyXdMFnAuNKN9mDneZvsyfwuLzv+BBHWjigNezpAykugdtjWJUyA0sPt/rO
	 jO0xJXNEFcMNPrfxky2NZqP/xLshKrknvFuQNhSdAhgFNyUVIfix2Wwf0OemPwHQZdgtB
	 vluH5ZeQbvRLwQpFf5LLq54+FuYvpy5D84TnoD/Ecba3bU8zQpW5kSUYaLcsZNcu7dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X+fuQEsSRIRNzR75RUTkGPebMPAEjqiJIbnKbK9fq5k=;
	b=JB2DtaHM+OVzqjOPX3ZUbZQ10wkru1hGjNUgh6vUFmGSFBP/NTg8RFedmg+W+/0NpRWT
	 3XlBCuLQBtBifNxBEBGeJHySdw86oJ73QXVU3iBKbXUX3TS1+gh0QN5cHkEWIJRYFpJxD
	 33y4oAIrgongNvrZ0iyeF+WvPUv5MWvu+NJrj5BoXbtrQgKko93hlzTsQTg9WxZdt2j5m
	 TfFBGIYRWYEr4+THHhz4o9p6kO9YP/f+ysQxiBmWPY7s6wKVe7kM4dx7oOLwhSBijvpOu
	 gG2fTOrX9TnsJxNFzU56HG2ccNHnbgGJ4PFNnRIcCE92c5EqDgFdG1JRezENYfyCWoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhRC9xMV;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EA5606A32E
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58EA5606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhRC9xMV
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so12713325e9.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 23:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796886743; x=1797491543; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X+fuQEsSRIRNzR75RUTkGPebMPAEjqiJIbnKbK9fq5k=;
        b=KhRC9xMVOVP8+uH4k8Jlkxgir4xMPrMskwmA9cVv1GcDy/Nz4PweoEh1sQxVujs338
         2IAlgutao72xi5LnOmAM+XylqlZtoHMEsRfBGWMIiPGbK7tye733hgtxaOJwIRh6n/Er
         CFEb6yWowEz+Ip42nqXup6A3lT4WFdt5fS/CRpaPkY4IHsXf/f7ut03VjyfSNXvWMWpz
         ATVnxToMzy+hk0grPOnpYAR3JjVurbOKvAgqxv0a/Yj27Jd6xv8ozcDB0mzUQXdPD7uL
         D3EsTyDOrWZHWVGcYqdPwFq0CNg7quYq69PGCJ2Q4Dv1G3Nwu5N2MJa+ro+qHrMhX0Jt
         FGVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796886743; x=1797491543;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X+fuQEsSRIRNzR75RUTkGPebMPAEjqiJIbnKbK9fq5k=;
        b=b7d4gH6smwCXyR7tKslL/yd2FnUHuR68dVmCGbRSaDued44idBdGVx61HBOnVweOvs
         gAKwvbJZZ+Y7Oj+TFHJokpELpwWB5yoKzsXTEXkfxlc25Ht1Lufmqg3zv3uuV1vfUWs3
         sYP2TPq3mU63r5WcYtHdOGyk1zgDdIUrih01DR+lW/I+U43KK7c0qO3MKcY/+ui7CGsC
         T/xHQlwLYuOTeCzYYIgLUsT2lHQDqbT4Dl+5utRrQnpZctU8kDmcaHgC44KGMR/fL7R1
         MqoU6MHHk1IhVi531T5R7Cv0NxO7Wj8LGOP9QrXCOJbqn+pu4uAHqJhKPKw/GEqnxaZf
         WP6w==
X-Forwarded-Encrypted: i=1; AL+hErHBn/3n07X/eqBmZRaf6ep1AMPILyPN4CuBRimJ6OeUfxOlWLM4cdKRgb1PD1kiitdU5D8mupJ3+hIe@vger.kernel.org
X-Gm-Message-State: APuU4Z/IBhKf5cdZEo11oHi+iJDyRzfeZClV3xN31IWY3UXvtZAJOm5j
	t4wyaj9/SKEL8QYEdi+tn7WqIKQl+rbS3Pe3IH5sgeBzx0g/UuO5jDoT
X-Gm-Gg: AZFdTZfkY7uMZji8tFXf4Dr3Lq5UQm7D+15mnV2kTeJGdreU4YM9Y2zCvolNm7QL0+P
	VScS0BUJmPCj5EvP3z7krbozJx7jKHw/hZqv3H+69W7OyqAGm7r4KIU2vtSZgvC1ffVNzfg1jN/
	u2Lm8l769yp3RvKIL3YrpiU44XP3XT1dTuXk7BUC1hZuOEw8YwmP9kefNZXu1umcs16yJXAd08G
	MUrv5HwOp2+lHxtjJ+S8RDkBsyJp79w6CDZko3eUS39r4usA92BebzKfDhLEas1N4KbkbGnJiI9
	gptZU5kQXzzXBMDsc03WJkHX1P+nl3Ct6MDKt+LFaWKrzldrAmSBmHsTqnvJ0Z90AgVvXK4C+Np
	9d73Doax4QmaworAgRpw3WbIw48KX3Tp0ggUrri5Hxes+A06sLUcdtjG4ae8dNtMGW1LfT1TkrT
	zkNwlDcY1Dfi4ZcIPUhWJqR/kBzcxw2cP+sn3VR3A5OT4xqFpoPM2SH5S0aZAGripKgI9ps5Lk2
	LTi11ua3++npPeOSNrLCZHC7Qer/kzJ7ot2xPPZmd77i0vWrWGp2dTR1S1G/dPRjdyG13AvLFYN
	hHdhtk+60vttw2CP2ZftFyBf5oBlzBeuG2Pca5XX/9SrT3ynQjRIsbiH+JVrV+SDbA==
X-Received: by 2002:a05:600c:8b28:b0:4bb:6752:8400 with SMTP id 5b1f17b1804b1-4bc0ed484afmr85712225e9.17.1796886742682;
        Wed, 09 Dec 2026 23:12:22 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:437b:4096:be3d:538])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4d5569sm31149915e9.13.2026.12.09.23.12.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:12:22 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Thu, 10 Dec 2026 07:12:20 +0000
Subject: [PATCH 1/4] dt-bindings: clock: renesas,r9a07g076: Add Ethernet
 clock IDs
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
Message-Id: <20261210-eth_t2n-v1-1-9ff9eaf34098@bp.renesas.com>
References: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
In-Reply-To: <20261210-eth_t2n-v1-0-9ff9eaf34098@bp.renesas.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>
Cc: linux-clk@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796886740; l=947;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=0BKta2gx8Aj+DdNape7kZ9L8a9hpQnIeeX1NuWDvTbs=;
 b=ZyH9oxqySZolQ5kyjZdxu3GzMUxkQ6D410aK8tgi7tAbMFqKnPKRKmJ8Y0F0jKA6T41qAAeXw
 NqPF9y+yvkbC/PkhFCpqJ/i3fWiAlNN0eVAqF/ssjQJbGCd9PQnQTSX
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add clock definitions for Ethernet (ETCLK A-E) to R9A07G076 SoC. These
definitions are required for describing Ethernet devices in DT.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
index d554106dec23..ce8dccb247fa 100644
--- a/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
+++ b/include/dt-bindings/clock/renesas,r9a07g076-cpg-mssr.h
@@ -20,5 +20,10 @@
 #define R9A07G076_CLK_PCLKAL		8
 #define R9A07G076_CLK_PCLKH		9
 #define R9A07G076_CLK_PCLKM		10
+#define R9A07G076_ETCLKA		11
+#define R9A07G076_ETCLKB		12
+#define R9A07G076_ETCLKC		13
+#define R9A07G076_ETCLKD		14
+#define R9A07G076_ETCLKE		15
 
 #endif /* __DT_BINDINGS_CLOCK_RENESAS_R9A07G076_CPG_H__ */

-- 
2.43.0

