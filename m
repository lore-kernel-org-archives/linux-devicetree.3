Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798468518;
	b=ZxQUgPuOtaIstKKctq25XpJFFccZNbpQkcKDNFqjx2DsLrmNhd4tFxuerDYmp5906XN0
	 LMvCWpHBf7p3JAda3Kih0BRnw9imPFzERWX6HRVaylmAB73u27HKwEoyXpUOeDjl/05OG
	 +uMIOtezV3Rih/HpU3ZgEqVFr2hRqSzQA55iBdeRc+KyPtTK4JBcSNO6moM3aPJ+Uu1at
	 g5Foqb6a6mZ7Pqw3QiKHBSgh/je7S3Pct4Mr0GHjleH8Tro+x6Rjs9Zjm2U3jjay8HZjB
	 0L+AQyd1+pZwuDAzPRxTGl/wacMXGyYzFqKVEb3/HbZztA6LbFUllSmQfMaDLH64XSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798468518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CK8U/VpLqg8ylk1gfrzhwb4Dp88o6zttnNEf/O0pr6g=;
	b=WaSsdTtTSZIAhR44PfwlrOoPsOMiAco3ClzH248zVkCZdvEj5UJ0QXSvHONtFYPYh5gV
	 HP63fex+VjK4iqMB7TB6MVRswj9V/piIWkgEHlrC+Oefk/2PHI921LUvfoCZXsZnjykHL
	 pEmbuf7HlWLt5RL4a8GQcPAI1sb+RMwpZzGDx6X4X8DIw6H0iC7R/cwKM1fpgTWNgyyHy
	 ZODky7bCEhMYrSGl8qvuqZqOA1JrswH4FMBBB/13lKwPgSN9UIyyT127nUklr3WuWq9Kb
	 1hSbC+h2XHrIbI1aELX0pZOcvXFK162MMp910/hLP6wVvrF1mYu5dlvEMGUrUyh/3rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qr9zMZhY;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D6B606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38D6B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=Qr9zMZhY
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59f95a796eso625158566b.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798468516; x=1799073316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CK8U/VpLqg8ylk1gfrzhwb4Dp88o6zttnNEf/O0pr6g=;
        b=Qr9zMZhYV0UDaTRCiuveWL72IeVU9v5uQETI5cSErqy0QOrU9m0knxeGHIyjrlPptW
         tI6rvR6GEDFX9H8gwKt6BYBKTKcZabg8upKjH/cC3M/7iIs3oCi+tvjVs439ORgM/G+r
         cFvw4k0FxO169eVwBQnTNERnomBQXjam9AKLPcCEi2LbrSbPWC45nk+MAZ7gCHLaD9jE
         szi/ThV7bcpI7kXpzZvKoNqZFf8K1MsHUKeYQCc4UHznoU+4J7RBxk6T25dbViS1m9s4
         TF14+0SkvMFEf9i2fT4NMnju2tjh5+evvYTQZg0sWK79cGMUZGs7KAmUA2vw51/3aQRL
         WMJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798468516; x=1799073316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CK8U/VpLqg8ylk1gfrzhwb4Dp88o6zttnNEf/O0pr6g=;
        b=oomD8zwfjg1+1LnPhrIUWsanhGGbI1yqh4hR2ahSzX80afAwFEdX/thcCCjKBjr+mo
         7M4lNeRIrjI4C7wUbn/QGmaLfOpr/UnG0MVwFj+Da5uDqdAufl9Ezl1zQb49lFCWrlLE
         jCv4Fhtm0bCiRhJuAhColfGiQxTj6AbO3AXeQOId0FBXoUUdNWYvLlm43QLxtGKCNml9
         +cAFdk2bw++Pbp7JgeZF451oTLCPkAblqbUFiiZpL35CAybkVXQ8NE7xD/E/mWsmal9h
         JsKOeOiR+buOedHSP9Fb00hGjhX/hoXlVDfoK8RaEKN7UI8ymiK3iq5x9MMJIBS+y5uA
         s+zA==
X-Forwarded-Encrypted: i=1; AL+hErFD0KyN7j9lWKfVoOjGEWmkMG2mV/HNPrhwHRqe7zxL5szQO/ErqjSLeaGs5B2EP/TKDVvzYCeO5ILo@vger.kernel.org
X-Gm-Message-State: AB4q+uGpEjyJpcBpN8RPwys7kVqbhasuNvHwLnj48631HR2xLejpsa+M
	6IBCKImazi4DGF8nM0tPQRObSNBbAQuNLxzY37UxRwLm1jVvF3exSi2/fcrYNRywaA==
X-Gm-Gg: AZFdTZfP7XkaLOd0Q4/E55fthx8pADtrGp85F1mpYW/SavIrv65jqtIdfSymJ50QMia
	JrKv7lWPugxIJ44H2brtkR3SjrEE7LcKKyj4qqydZbVVTRCwVvHMCFTKxxhSZjcASvm9gmq6aWT
	a1pejHw6J09L48FaW3gpX9ltWSspQMZ8v5l4LP/tg4iR8j6pY6i5wso5f3RwkpPMmhRX6iLrEWV
	MBkM+1oiUlY5VpVkc193o2nYfhMX5H8a5QdDrDt1B26itXkbi/QqDIaRccQPleIuKcxRcyataH9
	6Jt+Cy4DfDXVQHTaTp6gPKMnoEyCXdUCUYmRolP4eIxURMUG6fO7tFyeptjUo3HMIebv1iBnfGp
	EqrZgnwnYqSIVn8lfTQAuAY280b9eU+QX7q0LHIYSHuUsZPfKychRDsx2qcmT+SdJE+awmGHZH9
	OUUU0Ao+P/RgXdHxQ9Z8G2IY9KYpZiAu2ff5zv6XSgDDGsZp4MobZapjYV18ofxYiJu0oxqWrzs
	+Uuzpkx4K9/bZtu/OzzGYixbW7j1BlMXGAiq2JP81rrlX+ObOmSD8WTLGz4oSvMmf3r/hEPSst+
	X1QweNQBJnsLXK64OQSvZt1/WQyTUlnZHZ6pGk38TZBQq/OIdj00ix0lq2gM0vk2YYQDdctifk7
	Uppx9NXTkxCj0B19iNNB9nK3sfm/kNWkhONcNCCF9LHktk4c+UPctfiIkMxtELHgYVXjjRS0f3e
	+yh370aXMVraEvLJnTmBRaRbvT/jnqi4V1cOjmYq54n8n9awdLdbfKkvD67POqWhUVlGBWCEYOc
	QxJ+iib3Fi4lU6WL7FTEokxPHg5b9YxSKO/TyzAjusf+WtzbDsr8pdY4hr0ZkFOT2NN3OzbNisc
	3Xc2sd5d0/kyTqNQEQ788bghRcZ06CMz/BG9N4rc/ekHnK9hwANVuz/UpvMUN7w=
X-Received: by 2002:a17:907:b40c:b0:c50:4a70:b7f5 with SMTP id a640c23a62f3a-c59ea801c67mr1302592566b.17.1798468516505;
        Mon, 28 Dec 2026 06:35:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376e8sm790879266b.58.2026.12.28.06.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:35:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Luiz Angelo Daros de Luca <luizluca@gmail.com>,
	=?UTF-8?q?Alvin=20=C5=A0ipraga?= <alvin.sipraga@analog.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] dt-bindings: net: dsa: realtek: require the mdio node on MDIO switches
Date: Mon, 28 Dec 2026 15:35:14 +0100
Message-ID: <4f7a5e450a6191302547c1118cf10e5a645cb217.1798035621.git.julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The driver registers the bus of the internal PHYs from the mdio node of the
switch and fails to probe without it ("no MDIO bus node"). Since the commit
below it does this for a switch behind MDIO too, but the binding still
forbids the node there. dtbs_check rejects the Radxa E54C for having it:

  rk3582-radxa-e54c.dtb: ethernet-switch@29 (realtek,rtl8365mb): False
  schema does not allow {'#address-cells': 1, '#size-cells': 0,
  'ethernet-phy@0': [...]

Require the node on both interfaces and add it to the MDIO example.

I found this with dtbs_check on OpenWrt's boards with such a switch. With
the change dtbs_check of the E54C is clean and dt_binding_check passes.

Fixes: bba140a566ed ("net: dsa: realtek: use the same mii bus driver for both interfaces")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    I used Claude (Anthropic) to help write these patches.

 .../devicetree/bindings/net/dsa/realtek.yaml  | 45 +++++++++++++++++--
 1 file changed, 41 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/realtek.yaml b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
index b7bb60af623ca..70f5d9f051071 100644
--- a/Documentation/devicetree/bindings/net/dsa/realtek.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/realtek.yaml
@@ -150,26 +150,23 @@ then:
     required:
       - mdc-gpios
       - mdio-gpios
-      - mdio
 
   properties:
     mdc-gpios: false
     mdio-gpios: false
-    mdio: false
 
 else:
   required:
     - mdc-gpios
     - mdio-gpios
-    - mdio
 
 required:
   - compatible
+  - mdio
 
     #  - mdc-gpios
     #  - mdio-gpios
     #  - reset-gpios
-    #  - mdio
 
 unevaluatedProperties: false
 
@@ -384,26 +381,31 @@ examples:
                             ethernet-port@0 {
                                     reg = <0>;
                                     label = "lan4";
+                                    phy-handle = <&swphy0>;
                             };
 
                             ethernet-port@1 {
                                     reg = <1>;
                                     label = "lan3";
+                                    phy-handle = <&swphy1>;
                             };
 
                             ethernet-port@2 {
                                     reg = <2>;
                                     label = "lan2";
+                                    phy-handle = <&swphy2>;
                             };
 
                             ethernet-port@3 {
                                     reg = <3>;
                                     label = "lan1";
+                                    phy-handle = <&swphy3>;
                             };
 
                             ethernet-port@4 {
                                     reg = <4>;
                                     label = "wan";
+                                    phy-handle = <&swphy4>;
                             };
 
                             ethernet-port@7 {
@@ -419,5 +421,40 @@ examples:
                                     };
                             };
                     };
+
+                    mdio {
+                            #address-cells = <1>;
+                            #size-cells = <0>;
+
+                            swphy0: ethernet-phy@0 {
+                                    reg = <0>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <0>;
+                            };
+
+                            swphy1: ethernet-phy@1 {
+                                    reg = <1>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <1>;
+                            };
+
+                            swphy2: ethernet-phy@2 {
+                                    reg = <2>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <2>;
+                            };
+
+                            swphy3: ethernet-phy@3 {
+                                    reg = <3>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <3>;
+                            };
+
+                            swphy4: ethernet-phy@4 {
+                                    reg = <4>;
+                                    interrupt-parent = <&switch_intc3>;
+                                    interrupts = <4>;
+                            };
+                    };
             };
       };

base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.53.0

