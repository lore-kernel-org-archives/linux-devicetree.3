Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645425;
	b=iEm59BxYh1Gw4V60IGbU9pIxjr49gXgzeb0RSGzLgbFMK4UO+WE/pWRZ+rHUNWfn2Pbj
	 JKYi654PsXMaOIBk4GaD6H6gerBRIc9hrpApsGiM6ARUf+T4C1qA6t13qN37hyVdQvDIc
	 tRxkI5u+2m5gwCgNGf0MT1d4hYo1gPFiBHbU7wnVXlMZKagGzA+v2dxYcpklYXuZ6lbhr
	 R2YVwjqauDBFOdhXMaTD9plczcSfPso+NVXMvIgiwy27EA5C63iQOypnMxDcGmziTDpGP
	 sgU7Iiz9SjQ8RpKbjYm85bm3tE8Xnr1PfIOOTXzpHRrzBfZnUevbigXJ2Y4KbzpaoqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
	b=XtP7hPLPuHfOZvOaDOnLTM0rFKrNxR/E3qgKojTh1OOQ9bOYEVjIAGm43tifhJRTUSSx
	 7OumLQ/b2a1NaVgLU80/oxsQnndJPxAo0ujmx3zwFVElMwBh07yjpotwFTJZ1tRoSbyoD
	 jbEADhHBe5xIy3uCKXJJ648mZdC2c4olIjOaLxLW9gk/pMl5wurnw7YZPQdImkjXJySft
	 dJ73tI+ms8/SBUDJqQeFZJq3RX4wPc5TDNY2rORNXNOovXMHxEwzn/AWJGpE2Pm/zTWI+
	 Mg7v28IFKz/mCjgXl0xsTWo07ZOsTrrMUttPUNZ7UtgGR0eTSAcIn9CIn3hvP8TeWvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjt4iUMl;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716CD606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:10:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716CD606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tjt4iUMl
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38699cf08dfso4975985eec.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:10:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645424; x=1797250224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
        b=tjt4iUMl/iNSSneB40Qgp8/BS6kLj/mFdMkQKTJw1oJ+XQqRllDAL5kNKrodXynFgu
         FPs0soIGYy7Ui0iBPc+8xBULoUem/liu0BLByMWuLxP/G6nbbBFh3tLIlEz2rE29Pqek
         Emo2Ios4KMFu4H+IL0opEpz8dSQh81OK5H4EaAwoPOj77mtCQSydJCIXX+xMRse57+NH
         UFVIYv0xPW0juLnSY7JtAVLAK2JDBTp6+R/n5/cbhv+VxFdB06bkjykL2Upl8i0rl7Q9
         pt34UPpRAkagnvFZoDS7rNxp/cKbZY5J1BMjsupQQjCdg34T2B2pEKqg9IyUU/FkLWPi
         33Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645424; x=1797250224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ne3pw+nNIDgriSlKbz43eDs6EoH04/TZe+IyDgcMSic=;
        b=s8IHHiTlNNuYY85fQStB3teL7Q/79B9e+5ETuu4wmKZfr87OenG2ws0IKTZuLjLRjx
         GPl3Z1rhzxUTqSBmmrhNebgO08eAgXpE/oMpezIgKw8YS0t/Pu0BfzdmelL67zuv5zwp
         rH9SVa6xQ0TPOAK3TtMwXC5X3bKkxgxSB5vFzJOU3yqKHbSsj2u5q9F7HM9zGKzFTJTB
         D74jXd12o385dIzXWMPAhqUu+Q8K8ZBZQ90ipWLEo3A43OwIviDju9WxeCEsgO9g/lBW
         /VLkyzRJt5/rAVI0/pAzI0m9J5LQ4UJiH/svNgq654BYM9AqEHJWsbPNwc/bDtE7INZ5
         3fcA==
X-Forwarded-Encrypted: i=1; AL+hErHHdPqhVCDGjVJSp+u20Ah0V660oxV9OWBuVXp/x2qSn4Nhopf3wmBYKiv6olf0un6KtNCBJeNH9FnB@vger.kernel.org
X-Gm-Message-State: AB4q+uHqxUqUHFWpbVhQ0rNvP8J7O7vtJLhBZA0XqTMGiqFa+1BziOxc
	iD4H3zZ/t4ADbcvSprdU4nCpo2JUTpS0ofQzVhG3jYS9Bz/N4Dcw6KT9
X-Gm-Gg: AZFdTZfNvbv2qsPdECtO8Tpqo7lH4lB4SBNxzQHhEDQC2azO1IrRmjo7ugucyod1LrD
	rJHuPMIQQWc8a3hs5xHVko42UYWc3DtNRdJpO/RdEOY93hrZBIKT9f991Kp16uRjGkOYVaM68hy
	Kv8llN634No9LJ5Jg0uqq93EmxkwvBsadeCaJe/PFahEXQ7KwzY7isgY0IC9fXQ9ZU2uyPRx4i/
	JQYJfg7ZSYfo3Sozf3+Mlz1t27zATef6qL9gRrkAJuFUj7wcgGOxbWoJ6NhYYztdtC8hMoAT/Zy
	yJctuY5Ek4pXpMpVTGDFKwkPDiTkad7EKP0RSpeyjL0wJlBhmJ93Gt8vcsOgPKUwJqnY+0UsOlA
	JEtHllzAoqtttG2zlaFHK9ES0Y/4uT+3KlYJfwpbAOOa9dEN880aTvAal28v4mA+NORnBMHKF7R
	fCiwWzZepZdP0q/sSTbFrp1pS8kt1YzPNlhdCg8TM8NSNuzlkmbL+hDIEJshj7t5GdX0NKBTEgM
	iBcl2jd396q3aSberXc3sFDxIAQ10hpK2T5BZgppI0fqJt/utqCRjaCdL7QKv0ImDzaiaKEbU5z
	haJL1J6FooY=
X-Received: by 2002:a05:693c:8959:20b0:386:a193:7eeb with SMTP id 5a478bee46e88-3875217eccamr8834685eec.30.1796645423531;
        Mon, 07 Dec 2026 04:10:23 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:23 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool memory region
Date: Mon,  7 Dec 2026 22:09:53 +1000
Message-ID: <20261207120955.88611-2-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207120955.88611-1-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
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

From: Daniel Pawlik <pawlik.dan@gmail.com>

The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
higher addresses alias the lower 1 GiB. Allow an optional shared DMA
pool, after the firmware region or after the WLAN regions, so coherent
buffers shared with the NPU can be kept inside that window. The
firmware region stays first for existing users.

The original version of this patch was written with Codex; it was
rebased onto net-next and its commit message rewritten with Claude
(Anthropic).

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
Signed-off-by: Daniel Pawlik <pawlik.dan@gmail.com>
[chris: allow the dma region without the optional ba region in the
 WLAN layout]
Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>
---
 .../bindings/net/airoha,en7581-npu.yaml       | 41 ++++++++++++-------
 1 file changed, 27 insertions(+), 14 deletions(-)

diff --git a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
index aefa19c5b4..85d1b2b58d 100644
--- a/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
+++ b/Documentation/devicetree/bindings/net/airoha,en7581-npu.yaml
@@ -42,22 +42,35 @@ properties:
       - description: wlan irq line5
 
   memory-region:
-    items:
-      - description: NPU firmware binary region
-      - description: NPU wlan offload RX buffers region
-      - description: NPU wlan offload TX buffers region
-      - description: NPU wlan offload TX packet identifiers region
-      - description: NPU wlan Block Ack buffers region
-    minItems: 1
+    oneOf:
+      - items:
+          - description: NPU firmware binary region
+          - description: Coherent DMA pool for buffers shared with the NPU
+        minItems: 1
+      - items:
+          - description: NPU firmware binary region
+          - description: NPU wlan offload RX buffers region
+          - description: NPU wlan offload TX buffers region
+          - description: NPU wlan offload TX packet identifiers region
+          - description: NPU wlan Block Ack buffers region or coherent DMA
+              pool for buffers shared with the NPU
+          - description: Coherent DMA pool for buffers shared with the NPU
+        minItems: 4
 
   memory-region-names:
-    items:
-      - const: firmware
-      - const: pkt
-      - const: tx-pkt
-      - const: tx-bufid
-      - const: ba
-    minItems: 1
+    oneOf:
+      - items:
+          - const: firmware
+          - const: dma
+        minItems: 1
+      - items:
+          - const: firmware
+          - const: pkt
+          - const: tx-pkt
+          - const: tx-bufid
+          - enum: [ ba, dma ]
+          - const: dma
+        minItems: 4
 
   firmware-name:
     items:
-- 
2.53.0

