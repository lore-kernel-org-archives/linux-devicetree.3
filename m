Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797979411;
	b=a85Epui2dTv5aABOegSPy2dMc+NoYDvxePbd3c4ian/SdJDosljQFmg52DDc0ecLx6bk
	 RK5kgNP//rfmjWsWmiJbVEVPsKfE9q9rs2JEqQKHLLQ5DU0RNo/mxCDaLkT9k6q4CnA5D
	 tAQCjnTTmt99qZYcZtVuJiUyH4B7JE2DuDx2ai06rFm9tHRVZh2gbPpUCbN2+SRpDNsUS
	 dysVY54AKjZmc9vOSlxtMAB7ebGTES14eQnS2I1qoJuAz1hK2V93nJA93QAqUv/okXIrD
	 gQcv/QxFidrtop/m05TDsYmj9ku3uNivZknhKev1Fd+DkWjuA38EcscXC+8kYZTTo6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797979411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H8sX+iS0jm6upAW1SALyqMqv8lXfCOxozeZ4C8ZNA2c=;
	b=Y27waeT8hgiZbk9ZI1gWq6Z8gkEE8dQUEdwfj+Nsxj3IWAk4oTEyf5p9d/e7sD9TAcYj
	 IDJV7HZsoU3ED8mXMYzPZ8VH6+congK31dQoPGdHYQpucxVc3ira/WxISy5eJbv4AFKv5
	 DBvDib4vAJU6cHSBobtFSpArPdvuA47dR9ccqTIR8CiIQ4KNNwneap0GmpXU6OIZHDRO8
	 r6e2Z2P1jstI+vSZ7Lg2zj32aYx8jEJiQixz7tggROe/NApgfdLaEMHsRVcHaRjtyDaf8
	 3d1v5lQhGogfva0bRAVZExE8h/lJiORyDG2gqO8HkiCV8ViWRgbxb8IKqma8CMKL2yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cg7mDpWD;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF22606A31A
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 22:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF22606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cg7mDpWD
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso1352720a12.3
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 14:43:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797979410; x=1798584210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H8sX+iS0jm6upAW1SALyqMqv8lXfCOxozeZ4C8ZNA2c=;
        b=cg7mDpWDMRqVWON0NuvhzbMwlE12WvUJyWS9isxtadCBy9YO0YvH6lzfxoMg7NocyL
         uiULZTf0MrRvsnK8niWA79GnKzGRB75y7lQnlTC2z1TB8LrDMaKcVYgENqOz5TI6Pk0I
         4zZojhttUohqjz7Nl7b8TLld2k2a+H/POqu0RP00XDi42HQUdkHUY9KiaT72kmV1hbyh
         nrhsUyiq+vuMsneI48CAguDGnN/kxpDiqX47tHan8JzYu0auLH+FgFTqD8FhC0lYWFRM
         5Vsvi1uhYzcsNTVIHCVkypFYiDlnwYDcuQScRItuwOzuvdfz3MxC8Uq/+xNTUCUIaUs1
         QEJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797979410; x=1798584210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H8sX+iS0jm6upAW1SALyqMqv8lXfCOxozeZ4C8ZNA2c=;
        b=lgvjgqdynTS+ObNtYqMkfkPjin0MFpAUclxmq+WyWeetIpU8H3Z5VLEBmzUCN9uetQ
         xjt0nA7N7vIK/LS1xHIdcIlyJu3nGzIdb6/A4MXzm4IhFzk+1Ii5vuOrrTcXgSecPp6j
         yVR8JUq8QUdMSrkpqZL7wMsFvztEpRoac1we2Ge6DJfTfEso7vw9gjsIwKq00TPwAQyM
         cnyJsYJba8LOh5a/m54qcok28bFw47obdezb/85lzYspsseXheJjhZOaUBKjQzLsMagR
         nzJGQ4faZssLDcFmL+ld9yP8gADlFDFYlvosAiq5kUhrE1KVGdzE1b7W9lKFzU4SlUrS
         6Pqw==
X-Forwarded-Encrypted: i=1; AL+hErHNHWIkDIuv9RBCvO4iXPXTWUs8b6xUA5/zsldPPRHi9z3CzQ6zLFCJgu0Kltet5Ti4PUUmj+fvaqCu@vger.kernel.org
X-Gm-Message-State: AB4q+uHS/9ckGc4OLoQwwiKAkZOI3r8AWj2fqcoaiZSYeiZIhhZIr0BJ
	5IlzD+Sggo/qe+qKO4r9tWrswiaPB0t+YO+Ej8Oe1gBSCPoARZ9KawxL
X-Gm-Gg: AZFdTZc5f1N2iE+Pe/O4PmyP/so0PctXoyhxzBOo194F8qESvUN753gNB679GgJQRaT
	bNON4QW+/Bb3kagCGPgjG9GKSKnJ+KG/uUMSSySFfGznJnc8WJ9xEBs8XqKO5HMGhJRdPbd6o0h
	yrfSH4jwUMBPL4i7KdiRqFJJZtmqAeLv+NVLxMzHhlD3OQFXN9IOOpY+CvT1R/AnlwFFlQVkd5R
	TgyS041z6GPW4bZojIzaq7UqbqkpqQragzMTGs6H552L4ctzixb0XjEad6GXd9GgmDYGQg0oRDe
	wok8bgxR/duRT6j1uaG8tiZLXf2uPE8sBKe/buSb7AyBvZkuP4ZCMx6e0eoRWItjshHTypFgxCn
	s0P5N5CyI5TD5saREZFA1LEVPhladW80dAjH9NtOF/CIv3EzUDl+U0gLKlqtygzw8yV1lC8Srdo
	X3VKDtls00Q7GodHlnAHGqbek73yGqI2wwGLH0m9qDyfvgJbezEGqYjnSCF2W3djXq3vorP50X9
	PcqQ+XoxllycMOG7NrXu+TKXg0Dhe6BNci97Ds0pTMS1TdiJ5w7xmJrvXRZL/JmWaMo7/e7kZ/O
	5N68AaBIYaneMCC55pyjeAZM4jUZwtUvJ5si1xS1L2WZGPhZ+vnRC4iHI9petQ==
X-Received: by 2002:a17:907:2d2a:b0:c55:47e4:686f with SMTP id a640c23a62f3a-c59ea7f87edmr243964766b.12.1797979409660;
        Tue, 22 Dec 2026 14:43:29 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:3c0f:a5ff:fe86:2946])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4bcsm279691866b.25.2026.12.22.14.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:43:28 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: Navid Ghahremani <ghahramani.navid@gmail.com>
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	han.junyang@zte.com.cn,
	stefandoesinger@gmail.com,
	nbd@nbd.name,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-wireless@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH net-next 0/5] net: ethernet: zte: zx279128s: offload flows to and from WLAN interfaces
Date: Tue, 22 Dec 2026 23:43:26 +0100
Message-Id: <20261222224326.1571798-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261222123018.594250-1-isasmendi.agus@gmail.com>
References: <20261111144426.1321237-1-isasmendi.agus@gmail.com> <20261215074111.741074-1-ghahramani.navid@gmail.com> <20261222123018.594250-1-isasmendi.agus@gmail.com>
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

Hi Navid,

While working on v2 I found a bug in the receive path of this RFC.  You
have the same code in your test tree, so here is the fix.

What happens: after some million frames through the WLAN ring, the
engine's count of pending RX frames stays one too high.  The driver
trusts that count, reads a descriptor that is still empty, drops it and
skips the slot.  This repeats on every burst, so transfers stall, and it
does not recover by itself.  rx_bad in wlan_state goes up when it
happens.

I saw it in three runs with the L2 cache on and the ring mapped as
coherent, after 3 to 17 million frames.  With the L2 cache off I did not
see it in one run of 26 million frames.  I don't know why the engine
miscounts.

The fix goes by the descriptor instead of the count, and corrects the
count when it is wrong.  With it the count went wrong again with the L2
cache on, the driver corrected it, and the 166 transfers of 64 MiB after
that had matching checksums.  I also made the count wrong on purpose
during traffic, and it recovered each time.  I tested the fix on my v2
tree on v7.4-rc1; the patch below is the same change for this RFC, only
build-tested.  It applies with or without your AP address fix.

About the TCP retransmissions from the client: here I get them with the
CPU path, the software flowtable and the hardware path alike.  In
captures on the server nothing was duplicated or reordered, and the
missing segments were already missing in the AP interface's RX counter.
So on my setup they do not come from the offload.  tx_busy stayed at 0.

I counted the two offsets for the frames that come back from the fabric:
all 93000 started at offset 0, so I dropped the second one in v2.

Agustin

Assisted-by: LLM

diff --git a/drivers/net/ethernet/zte/zx279128s-eth.h b/drivers/net/ethernet/zte/zx279128s-eth.h
index a5c8df1c60c3..e11eeab4f5c1 100644
--- a/drivers/net/ethernet/zte/zx279128s-eth.h
+++ b/drivers/net/ethernet/zte/zx279128s-eth.h
@@ -181,6 +181,7 @@
 #define ZX_WLAN_TX_DESC		1024
 #define ZX_WLAN_RX_BUF		1732	/* vendor buffer size */
 #define ZX_WLAN_RX_HEADROOM	32
+#define ZX_WLAN_RX_WAIT_US	20	/* for a counted descriptor */
 #define ZX_WLAN_TX_LIMIT	512
 #define ZX_WLAN_TX_RECLAIM	256	/* per reclaim, as the vendor code */
 /* Descriptor word 1 */
@@ -377,6 +378,7 @@ struct zx_wlan {
 	u32			rx_nossid;	/* no station id: dropped */
 	u32			rx_nobind;	/* no interface bound: dropped */
 	u32			rx_bad;
+	u32			rx_resync;	/* corrections of the engine's count */
 	u32			tx_busy;
 	u32			tx_count;
 	u32			trap_count;
diff --git a/drivers/net/ethernet/zte/zx279128s-wlan.c b/drivers/net/ethernet/zte/zx279128s-wlan.c
index 29970db47a41..527e875670bd 100644
--- a/drivers/net/ethernet/zte/zx279128s-wlan.c
+++ b/drivers/net/ethernet/zte/zx279128s-wlan.c
@@ -7,6 +7,7 @@
 
 #include <linux/bitfield.h>
 #include <linux/debugfs.h>
+#include <linux/delay.h>
 #include <linux/dma-mapping.h>
 #include <linux/etherdevice.h>
 #include <linux/if_bridge.h>
@@ -296,6 +297,46 @@ static void zx_wlan_rx_deliver(struct zx_wlan *w, int slot, struct sk_buff *skb)
 	dev_queue_xmit(skb);
 }
 
+static u32 zx_wlan_rx_len(struct zx_wlan *w, u32 idx)
+{
+	__le32 *d = zx_wlan_rx_desc(w, idx % ZX_WLAN_RX_DESC);
+
+	return FIELD_GET(ZX_WLAN_RX_LEN, le32_to_cpu(READ_ONCE(d[1])));
+}
+
+/*
+ * The engine counts a frame, but its descriptor is empty.  Either it is still
+ * on its way to memory, or the count is wrong: after some million frames at
+ * full speed it can stay one too high for good.  Taking the count's word for
+ * it would then skip the slot of the next frame, every time.  When nothing
+ * moves for a while, take the excess off the count and stay at this slot, or
+ * skip the slot if the engine has gone past it.
+ */
+static void zx_wlan_rx_resync(struct zx_wlan *w)
+{
+	void __iomem *base = w->adapter->base;
+	u32 pending = readl(base + ZX_WLAN_RX_PENDING) & 0xffff;
+	u32 idx = w->rx_idx;
+	int i;
+
+	for (i = 0; i < ZX_WLAN_RX_WAIT_US; i++) {
+		if (zx_wlan_rx_len(w, idx))
+			return;
+		udelay(1);
+	}
+	if (zx_wlan_rx_len(w, idx + 1)) {
+		w->rx_bad++;
+		w->rx_idx = (idx + 1) % ZX_WLAN_RX_DESC;
+		pending = 1;
+	} else if ((readl(base + ZX_WLAN_RX_PENDING) & 0xffff) != pending ||
+		   zx_wlan_rx_len(w, idx)) {
+		return;
+	}
+	w->rx_resync++;
+	writel(FIELD_PREP(ZX_WLAN_KICK_NEW, pending) |
+	       FIELD_PREP(ZX_WLAN_KICK_DONE, pending), base + ZX_WLAN_RX_KICK);
+}
+
 static int zx_wlan_rx(struct zx_wlan *w, int budget)
 {
 	void __iomem *base = w->adapter->base;
@@ -312,13 +353,16 @@ static int zx_wlan_rx(struct zx_wlan *w, int budget)
 			u32 idx = w->rx_idx;
 			__le32 *d = zx_wlan_rx_desc(w, idx);
 			struct sk_buff *skb = w->rx_skb[idx], *new_skb;
-			u32 word1 = le32_to_cpu(d[1]);
+			u32 word1 = le32_to_cpu(READ_ONCE(d[1]));
 			u32 len = FIELD_GET(ZX_WLAN_RX_LEN, word1);
 			dma_addr_t new_dma;
 			int slot;
 
+			if (!len)
+				break;
+			dma_rmb();
 			w->rx_count++;
-			if (!len || len > ZX_WLAN_RX_BUF - ZX_WLAN_RX_HEADROOM) {
+			if (len > ZX_WLAN_RX_BUF - ZX_WLAN_RX_HEADROOM) {
 				w->rx_bad++;
 				d[1] = 0;
 				goto next;
@@ -352,8 +396,14 @@ static int zx_wlan_rx(struct zx_wlan *w, int budget)
 			done++;
 		}
 		/* consumed and refilled: the same count */
-		writel(FIELD_PREP(ZX_WLAN_KICK_NEW, n) | FIELD_PREP(ZX_WLAN_KICK_DONE, n),
-		       base + ZX_WLAN_RX_KICK);
+		if (n)
+			writel(FIELD_PREP(ZX_WLAN_KICK_NEW, n) |
+			       FIELD_PREP(ZX_WLAN_KICK_DONE, n),
+			       base + ZX_WLAN_RX_KICK);
+		if (n < take) {
+			zx_wlan_rx_resync(w);
+			done++;
+		}
 	}
 	return done;
 }
@@ -728,9 +778,9 @@ static int zx_wlan_state_show(struct seq_file *s, void *data)
 
 	if (!w)
 		return 0;
-	seq_printf(s, "rx=%u rx_nossid=%u rx_nobind=%u rx_bad=%u tx=%u tx_busy=%u tx_pending=%u\n",
+	seq_printf(s, "rx=%u rx_nossid=%u rx_nobind=%u rx_bad=%u rx_resync=%u tx=%u tx_busy=%u tx_pending=%u\n",
 		   w->rx_count, w->rx_nossid, w->rx_nobind, w->rx_bad,
-		   w->tx_count, w->tx_busy, w->tx_pending);
+		   w->rx_resync, w->tx_count, w->tx_busy, w->tx_pending);
 	seq_printf(s, "trap=%u trap_nobind=%u trap_noparse=%u gso=%u gso_fail=%u flows=%u inject_all=%u\n",
 		   w->trap_count, w->trap_nobind, w->trap_noparse, w->inj_gso,
 		   w->inj_gso_fail, w->flow_count, w->inject_all);
