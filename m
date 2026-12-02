Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796204056;
	b=jghD6ULsLAi5VgrThdKhau3U7HyprXpnSSkIaB2YYjTNZuUoI+aNlz9iWCoIgwjYJMYm
	 J9TFrHackweEUj8TZGg7CcNI1LtZ4IXC7URifGympAhnLHschKTDan4QzBKj34calYQxc
	 WjmHWm9vliPjoovVvV0kc87z4j5TWoaLayMmIBWyjiUFB6E8OAC8Pvo6Gea8I92jJhmAe
	 2kmyOW2CNMhbrXGdqAsu18E0AwQYycfU0HYwSqdDiBWgv00r+5VG+v+zrwQrbM8s1zEvz
	 rIWoKRCV4owYNDeVrPzG2JXP5m+1SOTufqv8YbjJCwvopry/hVzcrPc/Ckd/Rk42lug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796204056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=rxohATCYF4xHdORk1yWXcip1nWO5+8hgmJ0riylkRBM=;
	b=dRGIgpsK9wqKEpH84A2l87R80XDyCR/qCnvrYsg+FKI4lhxF/+J5Ve29d2pqEGJy3R8j
	 MyJkDCmJJOwGT8i5fXsGFkrCnORyXz69Zdcgsgop81ntAkIwvG2JgmVSbGPowCsKk8JgK
	 cCVIcvbn1J1416OafqHxAq5Dn5IeLJtHrxde8BG4MBxtWtikwB9jOiHe/CUeKtd3D1hkD
	 sJDH+2KepLau2B3gda9cALccdut3P+33Gc8wc9LfW9oEBF2VvjYwIB5Oz5s+wFPx4kKNs
	 /QYKiKv+C0JzC/y8/py6TcProXCbltZTye3fmTYVG3TQVAPLIEkV5sDBnMu2Qi/Whmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KK7JNYgL;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18975606A68C
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 09:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18975606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KK7JNYgL
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so161382015e9.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 01:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796204054; x=1796808854; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rxohATCYF4xHdORk1yWXcip1nWO5+8hgmJ0riylkRBM=;
        b=KK7JNYgLNngKPGiIE9k676QljVuuFCQeY9ikxNIWCYyl2RqEZNLX/LTqq1xWTS2UvD
         KW66KU9ckLuqE1JcsWqrLjFscdCqsp3fKSY32or0fHt0WI6eed2izjHD4WUKzaWHAUy4
         /dhpsDDCC+uxj8SXBAWvfZfkLQ93zjy6gck5Amsuh5EFze/MKhiMrN0ZO3OEiG9C8iDf
         Rn2IHfyDqnErvreUk3AjYON/x5DMVIUySw4qD3DJUuoi3yz9x4FavfZa73ThRpmYuiWp
         TxtVi4goXZWWRH2pARa54Ah3ooifBISnUoOArYJYZ2eJd9CwSwSfIBkY1h4k4L74bON7
         X0qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796204054; x=1796808854;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rxohATCYF4xHdORk1yWXcip1nWO5+8hgmJ0riylkRBM=;
        b=ckp98KHQk07uKcj/7OTvkkkzLCuASQiapRlY2KZB26GNxSB2NAnU9Vuf1UMrFoSxB6
         f/fAHg3+J7H0ymGt+Oup0VsCIjv/06otKWMdvKvsgUe3WtjMAbPJAAYIsGR6EgZXfpZj
         AoWpWpv0ofH0p7bAmqTGsNny/jAGQAv7rtO3AMSkIl321YFIdVNR5JveWnb6igaJlNfX
         DOK4zhH03VWtX/4cUECryyAw2TjwzTX1oUihYtQo2iqJoyfDk6oPNFBGatTOJDQr34zy
         bCbPge6jkh/9Fun0nFMl1wa8MacZDzuDOvKxCQE/PqOBnEw/AC9+RkqRj3mmS5nYptk+
         biQw==
X-Forwarded-Encrypted: i=1; AL+hErHbKnpVcW0JiJjbNyttA82+84XFmTtEKnQsinGlI0vYm+rGo1gGsKo5oog1sdi5vdVZTaUnzFpP6gSR@vger.kernel.org
X-Gm-Message-State: APuU4Z/bT0hqhvlkKZY1nWb9Pc6SgZfUswgZ3IFvV5uoHx7lqfpuz7Qn
	6ejdlFpcb8L36Wwmz5QwWXBsCvrBr+IxTv+SgvieuaeBIWtiyVLnKE5a
X-Gm-Gg: AZFdTZd5AQi85HORDOVm0BbpJ2vcX/3CvIjMo/5MXvGfOF9EY+QgrdbgJGpY6KW7HZM
	ZxAPqnEul+aPTzgRcy8zzFiBq/ZwuNckm2HZSAnPsKZIMvXe7Phc/TC25hwD4225wrT1PMQgnhW
	JUJ7cT/YXmTkOMJa5MDqZvx9gBoSO4rdg6orkAdqSxnr3j3KKNKoJc0mqUfxgBkTLn9ryqwGyRs
	PFL/6LwkerTUIGiP3+W0IHskGsHFyjv/i8EXnFcu+ZEPiYjOD6KqCXciuo1dn8JeCBh3H2z2cy0
	tn7E032MxrVpfolIRPRK/AxL4ezOVCe0h96vYzHALCBoB3y2QjDUhmVp2m13oQrFS4uvuxx+iGo
	kaBUc+5q/okOiUb1nPXCjS1IgKWEMJyGkshG97O9XI4qdSWm8ZoMo25TMS3MefZpu2mp96TNyDY
	2bKhAK14vZ1x/kqb2q1rCvxui+xYVQD6x+3LZyawK3I/Uv1ErxwQ0ph1CzgK9GdK/y9tvDhZNxe
	rHLjMZvz19CrZHGZGhjaYmkl33ta1gkKGoBMSVlzHoVCB6cMTbiFTYp0bstZo1bxzxMublb1np/
	+LQdAWZKTRMUxEER9pXW5FAj66d7RrMJgJ7R02Sw1GXDLy/LcUgY6CST/nJytz2GMP9zG/N/11Y
	KRF6Ia4VHz1aY72QwirPPrYv78eH4KXgw3T/x2VTDOMQyHJICwLc6QN5gaVsE/i7IGhFz0jfCXw
	o=
X-Received: by 2002:a05:600c:37c6:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bb88812a84mr805903405e9.13.1796204054408;
        Wed, 02 Dec 2026 01:34:14 -0800 (PST)
Received: from iku.lan ([2a00:23c8:254f:fd01:46f2:a7e1:88ba:8a31])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm76203121f8f.42.2026.12.02.01.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:34:14 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: =?UTF-8?q?Cl=C3=A9ment=20L=C3=A9ger?= <clement.leger@linux.dev>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: linux-renesas-soc@vger.kernel.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH net-next v6 07/15] dt-bindings: net: dsa: renesas,rzn1-a5psw: Add RZ/T2H and RZ/N2H ETHSW support
Date: Wed,  2 Dec 2026 09:33:48 +0000
Message-ID: <20261202093357.15693-8-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
References: <20261202093357.15693-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Extend the A5PSW DSA binding to cover the ETHSW variant used on newer
Renesas RZ/T2H and RZ/N2H SoCs. ETHSW is derived from the A5PSW switch
found on RZ/N1 but differs in register layout, clocking and interrupt
topology, and exposes four ports in total (including the CPU/management
port) instead of five.

Update the schema to describe these differences by adding dedicated
compatible strings for RZ/T2H and RZ/N2H.

Use the RZ/T2H compatible string as the fallback for RZ/N2H, reflecting
that both SoCs integrate the same ETHSW IP.

Add myself as a co-maintainer of the binding to support ongoing work on
the ETHSW family across RZ/T2H and RZ/N2H devices.

Signed-off-by: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
---
v6:
  - No change
v5: https://lore.kernel.org/all/20261120002549.1908299-8-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Rebased the patch due to previous changes in the binding
  - Replaced the patternProperties expression for ethernet-ports
  - Set the maximum constraint for reg values on ethernet-ports
  - Restored the RB tag from Rob
v4: https://lore.kernel.org/all/20261104182105.1102555-7-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Restricted the reg property for ethernet-ports to maximum 3 for RZ/T2H
  - Added RB tag from Rob
v3: https://lore.kernel.org/all/20261014131906.990077-6-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added a restriction to disallow port@4
  - Updated commit message
v2: https://lore.kernel.org/all/20261001154326.754314-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
  - Added full names for SoCs
v1: https://lore.kernel.org/all/20251121113553.2955854-5-prabhakar.mahadev-lad.rj@bp.renesas.com/
---
 .../bindings/net/dsa/renesas,rzn1-a5psw.yaml  | 156 +++++++++++++++---
 1 file changed, 134 insertions(+), 22 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
index 30f25b06d62c..c08729136176 100644
--- a/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
+++ b/Documentation/devicetree/bindings/net/dsa/renesas,rzn1-a5psw.yaml
@@ -4,43 +4,108 @@
 $id: http://devicetree.org/schemas/net/dsa/renesas,rzn1-a5psw.yaml#
 $schema: http://devicetree.org/meta-schemas/core.yaml#
 
-title: Renesas RZ/N1 Advanced 5 ports ethernet switch
+title: Renesas RZ/N1 A5PSW and RZ/T2H, RZ/N2H ETHSW Ethernet Switch
 
 maintainers:
   - Clément Léger <clement.leger@bootlin.com>
+  - Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
 
-description: |
-  The advanced 5 ports switch is present on the Renesas RZ/N1 SoC family and
-  handles 4 ports + 1 CPU management port.
+description: >
+  This binding describes the Ethernet switch IPs used on Renesas SoCs:
 
-allOf:
-  - $ref: dsa.yaml#/$defs/ethernet-ports
+  - The A5PSW (Advanced 5-Port Switch) found on the RZ/N1 family, which
+    provides 4 external ports and 1 CPU/management port.
+  - The ETHSW (Ethernet Switch) found on the RZ/T2H and RZ/N2H families,
+    which is derived from the A5PSW IP with some register layout
+    differences, additional timestamping support, and a total of 4 ports
+    including the CPU/management port.
 
 properties:
   compatible:
-    items:
-      - enum:
-          - renesas,r9a06g032-a5psw
-      - const: renesas,rzn1-a5psw
+    oneOf:
+      - items:
+          - enum:
+              - renesas,r9a06g032-a5psw
+          - const: renesas,rzn1-a5psw
+
+      - const: renesas,r9a09g077-ethsw
+
+      - items:
+          - const: renesas,r9a09g087-ethsw
+          - const: renesas,r9a09g077-ethsw
 
   reg:
     maxItems: 1
 
   interrupts:
-    items:
-      - description: Device Level Ring (DLR) interrupt
-      - description: Switch interrupt
-      - description: Parallel Redundancy Protocol (PRP) interrupt
-      - description: Integrated HUB module interrupt
-      - description: Receive Pattern Match interrupt
+    oneOf:
+      - items:
+          - description: Device Level Ring (DLR) interrupt
+          - description: Switch interrupt
+          - description: Parallel Redundancy Protocol (PRP) interrupt
+          - description: Integrated HUB module interrupt
+          - description: Receive Pattern Match interrupt
+
+      - items:
+          - description: Switch interrupt
+          - description: Device Level Ring (DLR) interrupt
+          - description: Parallel Redundancy Protocol (PRP) interrupt
+          - description: Integrated HUB module interrupt
+          - description: Receive Pattern Match interrupt 0
+          - description: Receive Pattern Match interrupt 1
+          - description: Receive Pattern Match interrupt 2
+          - description: Receive Pattern Match interrupt 3
+          - description: Receive Pattern Match interrupt 4
+          - description: Receive Pattern Match interrupt 5
+          - description: Receive Pattern Match interrupt 6
+          - description: Receive Pattern Match interrupt 7
+          - description: Receive Pattern Match interrupt 8
+          - description: Receive Pattern Match interrupt 9
+          - description: Receive Pattern Match interrupt 10
+          - description: Receive Pattern Match interrupt 11
+          - description: Switch timer pulse output interrupt 0
+          - description: Switch timer pulse output interrupt 1
+          - description: Switch timer pulse output interrupt 2
+          - description: Switch timer pulse output interrupt 3
+          - description: Switch TDMA timer output interrupt 0
+          - description: Switch TDMA timer output interrupt 1
+          - description: Switch TDMA timer output interrupt 2
+          - description: Switch TDMA timer output interrupt 3
 
   interrupt-names:
-    items:
-      - const: dlr
-      - const: switch
-      - const: prp
-      - const: hub
-      - const: ptrn
+    oneOf:
+      - items:
+          - const: dlr
+          - const: switch
+          - const: prp
+          - const: hub
+          - const: ptrn
+
+      - items:
+          - const: switch
+          - const: dlr
+          - const: prp
+          - const: hub
+          - const: ptrn0
+          - const: ptrn1
+          - const: ptrn2
+          - const: ptrn3
+          - const: ptrn4
+          - const: ptrn5
+          - const: ptrn6
+          - const: ptrn7
+          - const: ptrn8
+          - const: ptrn9
+          - const: ptrn10
+          - const: ptrn11
+          - const: tp0
+          - const: tp1
+          - const: tp2
+          - const: tp3
+          - const: tdma0
+          - const: tdma1
+          - const: tdma2
+          - const: tdma3
 
   power-domains:
     maxItems: 1
@@ -52,14 +117,21 @@ properties:
     unevaluatedProperties: false
 
   clocks:
+    minItems: 2
     items:
       - description: AHB clock used for the switch register interface
       - description: Switch system clock
+      - description: Timestamp clock
 
   clock-names:
+    minItems: 2
     items:
       - const: hclk
       - const: clk
+      - const: ts
+
+  resets:
+    maxItems: 1
 
   ethernet-ports:
     type: object
@@ -86,6 +158,46 @@ required:
   - clock-names
   - power-domains
   - ethernet-ports
+  - interrupts
+  - interrupt-names
+
+allOf:
+  - $ref: dsa.yaml#/$defs/ethernet-ports
+
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: renesas,r9a09g077-ethsw
+    then:
+      properties:
+        interrupts:
+          minItems: 24
+        interrupt-names:
+          minItems: 24
+        clocks:
+          minItems: 3
+        clock-names:
+          minItems: 3
+        ethernet-ports:
+          patternProperties:
+            "^(ethernet-)?port@":
+              properties:
+                reg:
+                  maximum: 3
+      required:
+        - resets
+    else:
+      properties:
+        interrupts:
+          maxItems: 5
+        interrupt-names:
+          maxItems: 5
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+        resets: false
 
 examples:
   - |
-- 
2.56.1

