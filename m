Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997524;
	b=oUN69pbo2VfKuGYZGlAp0ZxaGSPUClbOumLGqVous5G/e6MUfd3IjbLTdCvAIINyvxcY
	 urSJSRDzX0q5047h1TJycOYuObQW3OILBYcsB5Tkpc77Bx8ptL6xd7u5QGxVuxCvQdGQV
	 XaIF5co3uMqNKcbRm2WaydlqjhOgmjvtSnb3B7UcKvp0vUj4WhvtvovTKwAZUuHUm0YdN
	 2jahBSVQhkAFTTx61D7h1nq3eqoSaeKdG9jEJF2n0aJNgAMD1tfSaLFBnwPiuq5fJ6J+h
	 xzm5XVXPyThN/MXpo2fFVBgsMOvQcNMLcjrRjY+NbIzrU3DxqPBdGnQL538nne7WEDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
	b=mdRNS9FijfcOZ595rYuZeUMF+IsA9IwFakELB7sBlIMAvS+NG/xdq1+ZABZ9wipe635V
	 MQ1IIoqNA8NBsNa/4AkuZ5nvNg9wdkki+K3ke9DMUnUt+UJti8SI4oc6+x8N3QnGzPc6S
	 8eUXfDPvw+8X2oeXq8IGg8hc7PSWXmh/UkBKv1licWFjq4g89muhxo+EtblvuCm9SjBKg
	 1WQ7YuRhlkzRayoJH77zJ8OIdCLmNKej61Ix12sU5EqDS3HJTL503Jr2NRDuG+FKAkhQx
	 t2BZuKOGsmwO4pquQGp+leK0zfkeDtBIHa1ort6GpOwTVMPr1d52a60NnqWnnDmfffQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SuAuoR5/";
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50F7E606A325
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50F7E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SuAuoR5/
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so8363545e9.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:58:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796997523; x=1797602323; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
        b=SuAuoR5/XuB3NtNi74Iq8q6q2YB2tVLlg28+2A7IxChDYAjaMADZwu06OlspjtM3eC
         QCM90JrMVcjNmt4DXgoABb82bNV35SIIxtuQ0kgSUgjOV2lrr8n3urluWnLaQeiuYj5O
         Td5/QgNxrtfoEJ3gq7EFT26Kr/7B6kwdtN/ICKK3j0umrCHbLBDoN5pS1oBM4/zbnf4r
         CJW7ZwCNDBRRqbnKTFJ5WQ+pMtlzAk/KIjf4CNTkOUtzuzVQGNuski4Qu3oQ6qHia3Au
         bZ4gaI5V+LRKlexjH5VzOgS/bukpStepZj6AXnI/h8MC9VH1RRbHG8vEzpjwgSSxJYoZ
         x5Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997523; x=1797602323;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FTz9g0K9rsVuG6Q6wNhHeGQwqXUzdYb3Q0NYNGAW8FI=;
        b=of7KXnLxzhl6bPZD/Qlmv2DV5w5Og5GJMHLpmi3yTOpahXxDyLjyXfrHSYLnw36T6C
         UtPONlGbjofitVrzAo/+Qfp8zAuLLfRvNx3D9UD0dQDN4UUfRmkN3+PjhABSDh/qCsSr
         CeiINB5zDQw2pDp4Cm99CltAynkjr08v4fyywBUAHVKxbzbETTLzOnlnW++UP0LTX6RE
         1K15TjkrxgWYG6kGiLj78umiEHoNBWkdqONDSLjbKX5lOury4TMgYY707c/dsKkrknWI
         r1dLVN4E3iwtMUbvsslpVcW/pnVZ3VEaW3lZn8TBK1KGiI29dCSHFU1NrpFqX2zFsfbO
         de4w==
X-Forwarded-Encrypted: i=1; AL+hErEjyCKyg8gWg002KQWD1xWhI4Mbpu28QswzF2jiQ4pKLLd7bKWimODehEWjc6ZednHWF98ZMacCVYjc@vger.kernel.org
X-Gm-Message-State: APuU4Z/jayyleUenT5qacSl6NNl76njjtpjyNf5GqNuSWYGfG5/R2Kdl
	aui0uEK1szllVpx8o5ycw30/AFO/KharMXEUSGka0Th2IB9C3LYAvNqv
X-Gm-Gg: AZFdTZeOXZJqoo0rgA6yjTvu9VDtUZ5CzUJUL0Al2FEyRn5PptWsS+VA/oXh9OZecjb
	TB6T5Sr8VQqn8PHVxG7EuFrZgIMNqzyYs8dvindACDvDlGMehUMJGfow90T70+JtDBxR/UDGnHL
	ikkbr/l8khhFPrt6B64Co6ytGaFpjBFNEa18CUSiP9nTDldDKE3mP8bZpr/lZA4RBN/bJAXaZWh
	FRrnMs/IYfrP8W2QVQ8vYJIiENEriSvPqlTPkWFAmvL+4IIrfzM76va3Ri/VUq9JOlv6dI/FxBz
	qu9zRKPTUmnTAfsRP51akuYf48stRXLDPSARLsDtE2/Vp4mfz6F+Own0aKGzqKK3/gYuTAytVci
	E0DUiLjhgaDdEoSfZ2UtDvAhifmta5s/F1vCXILzQtv4yfAw7tIa3YeJk+2gy5wScF9IgchzMss
	b+mA8fTSeWNPlXsUN+Xift1L3aKG/XGIoPwEmpQ0R+jJG2RogSkrBrosU4KpQn6rI8DUcZqiraH
	b+l6AScEpaXJqhWcePooMfsk55r9bFZTMSWdeQ9Ep+oeYDhmOm7Q1Gkycav+XEr5OEJfWgXP7yA
	LPVI5a0usXTgUXi0ABC0fjiKA2rINn/Kq50eRgtxxx44T8+5ODY=
X-Received: by 2002:a05:600c:6d05:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bc27b5187bmr34999675e9.33.1796997522620;
        Fri, 11 Dec 2026 05:58:42 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm42448275e9.4.2026.12.11.05.58.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:58:42 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>,
	Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v3 1/9] dt-bindings: clock: mstar,msc313-cpupll: Fix #clock-cells
Date: Fri, 11 Dec 2026 14:58:29 +0100
Message-ID: <20261211135837.1216279-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com>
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

From: Daniel Palmer <daniel@0x0f.com>

The CPU PLL has a single output, so #clock-cells should be 0.

The driver registers the output with of_clk_hw_simple_get(), which
ignores the clock specifier. The cpupll node in mstar-v7.dtsi has used
the value 0 since commit 6979b5fedb92 ("ARM: mstar: Add cpupll to base
dtsi"), and its consumers reference it as <&cpupll>. Only the binding
says 1, so dtbs_check warns on every MStar Armv7 board.

Changing the value breaks the binding but not any user of it:
- every in-tree DT already uses 0;
- a DT that followed the binding and used 1 still works, because the
  driver ignores the cell.

Fixes: c952e5075de1 ("dt-bindings: clk: mstar msc313 cpupll binding description")
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---

Notes:
    v3:
    - Explain why #clock-cells is 0 and what the change breaks
      [Krzysztof Kozlowski]
    - Keep the include that the example needs (dt_binding_check failure)
      [Rob Herring]
    - Add a Fixes: tag, use the "dt-bindings: clock:" subject prefix

 .../devicetree/bindings/clock/mstar,msc313-cpupll.yaml        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml b/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
index a9ad7ab5230c0..21f3f9a5ff923 100644
--- a/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
+++ b/Documentation/devicetree/bindings/clock/mstar,msc313-cpupll.yaml
@@ -18,7 +18,7 @@ properties:
     const: mstar,msc313-cpupll
 
   "#clock-cells":
-    const: 1
+    const: 0
 
   clocks:
     maxItems: 1
@@ -40,6 +40,6 @@ examples:
     cpupll: cpupll@206400 {
         compatible = "mstar,msc313-cpupll";
         reg = <0x206400 0x200>;
-        #clock-cells = <1>;
+        #clock-cells = <0>;
         clocks = <&mpll MSTAR_MSC313_MPLL_DIV2>;
     };
-- 
2.53.0

