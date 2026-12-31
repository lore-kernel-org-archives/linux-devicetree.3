Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706541;
	b=vOSE/J3OvfVBZlU8G5WQbEPojMhzkNoRb/ZhopDqTuOjdAPnei7Zfcu6AIqzqTCTjhJh
	 0MEQEGw4RD/QOSZ+ckTgPpBbyVUny30Bdcndm6LPGmH6xLJ6O1GzcqCxxmDP653ygk/Pb
	 3vYsg2+Mod7uIZCg66VXVjKEb1GcQgQSUGrne/g50qdDQ6VczuaCzQxbm+y/Li6h5gXDR
	 IAfG95zZhXT2PunOHEasRLPvrtupeaVaFrflC3PDMBBhbO1Vy2jQzLcRNdaT35K2AJFGV
	 3lpNcPSYrr5oJHoGv0EQGEBVAtOf/pb40DURsI7ydgNzwpgZc1o6CQFM6qrqKzs6x0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bsGSlt5WgFXC2HfUija/mkOwQSfZMP+DkHlmjQcXZkg=;
	b=A7OfZFqVWX4DoE1v5zwq5gAiE1DUXodkK7QDN3JEyfmIT2ey448PjcnTptDOlrshbneB
	 z3sRwp8GLT4yPz1CJNvHKm+SHmzoxToJMehxRx4g3hoHn4yf908/FnfPLFaCLyrYsiza/
	 Zvxm2knoNOQ659EnFZzpejJThIaJ+oWlaL6hr68pew/Mma+blzFTyHMMQyDD7dP5Yh71o
	 r0NnIlpKrU6aSTyE4HCsFrUsL8vL52bpMRuWT/we97Pk3xBAhgNtGu736RNMt01qd9dnh
	 YJvEwInxyij1nMWmWpa0jGF3pOHt2EvrRtJBChG0DeEkn95idEKOlSAMmYUs2XqLgWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzpF5282;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F75606A68B
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 08:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10F75606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzpF5282
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f7656669f6so46252375ad.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 00:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706540; x=1799311340; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bsGSlt5WgFXC2HfUija/mkOwQSfZMP+DkHlmjQcXZkg=;
        b=fzpF5282PZmOjqId4A2+j+YTx23efrxc9d8LT1LrwveN9rndXgnSse/8R55V5l+7UE
         d4a4JeCci9pxP1fpKSUtvNhJndteCsl1Iqpzl3JuRs9FSPlI8pTijuS0OhT1ZzrvYY2p
         tbbpVjQLQi0gJkJVB6f8xfDsFSG0YMyq7XkFPRvKRtuaOPyJ9LcDL4/QeX/vvCAygZs6
         Eu1AiWmXmqdAj2z+OHWyzHNkyhm1+YKS2sXVtJ6hGyGFTznlSFsGI9+6GkNF06QirNVY
         dda6lcE0PRSJaJ7jjwRzmblfwEXAxCU1+zxR4+K0DsRJaV8hekmi5keLJCt/rmprHxmY
         BPnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706540; x=1799311340;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bsGSlt5WgFXC2HfUija/mkOwQSfZMP+DkHlmjQcXZkg=;
        b=LYulxKb0fVJjkaAy2mgf8ex4eu3kEDqEOd5jEoOh5pitDti6pvCGafJU7ZGMRh4ZdU
         DBohbfIIijbw/s/7dPZKAuBXNC4JGYhV3mQprPTKZk1eqgCZY9IWxOfNsXihi8bRo3ul
         3NjFKbgfo7EB27DzGXKYSnoy2SuZ1Lu3ydGMEHHdj9TcbHCXP72wP2dHryB58zchhNcK
         vjdwbPN6DpAJPO78L3/2pO633HWnby2EbY1HxXM3LdjX1laOlzHQCz129I6R1ABzbON9
         UGywT+mbAQxOVacDqxts5mQzrDwXvktYR9yODckrIzAgk8n9aAMdJNJyoDNmufEOZis1
         KvrA==
X-Forwarded-Encrypted: i=1; AL+hErEpZX3TuvOEQgKYe/oLi1tBq3UFJLObnsvWYbCcTXRdq13gi4F0ZBDsOyuKHlVH9hHv5YGSerAEQG7i@vger.kernel.org
X-Gm-Message-State: AB4q+uFJl6NFzFc91OFGBO96axA+wwV1MLZRHnWMGT/KbkiSlKJdCNVg
	Vb8uhMgVScGb5HtY4jCGKrq+ZiWecLvO0X8I5qgFWR5e1bM4gAzki2Mp
X-Gm-Gg: AZFdTZcN6Sis9oFb34UT2i8O4iJHq20b/49cWdjqBg38pFIj4MLFvEnOmEVsHIuW8dN
	Bo57jaez1zrnXpxbVXZhMYM55pzUiPbQ7g3BLLkCt6ewmBYcL2NbIKoU6zNOpoc3wVCNp/QQK35
	rPhqJ1tvN4ivpjgxXDedoS90fXszLBAqVDXegRhHZgdt31oCmQRcEFqQwCTsdKdBpVR/3FODFK0
	IGLdEMudNjjEIXVL1OMjzBPH78v+9ke941h3QYFBEVsj5wfDWngqEgtRHvCYcY1wWL89JKSJ0kd
	NjaSw3pEmpVGMIS8HvEonjnYqPMnuAVpLJQihGa8/wPQEntO6eZvxhfFtf5scrFPrYJIKVpmm0h
	isTaiNVj8EogwhBtIOdUut/yBje9zbgeyQhmIXNClyB4Cf9pSbkksOFopEW5P+ej+IM8dQW38GY
	o1D4ar7lpmj+JYntcLATZ+DCIvCHTmX0Joz0k5i7k/OY6/tkChGB92qAL4XCJSIu8H+csBy48Z8
	nNQvkG0fUyTc+LF/WLCW+jERl0zcDKUU979312nAxRMxkBNjCW8OWooBgbfE6yeCawzLBNT0iS+
	B+v3qGPG17ylnBD8sywSkYmMl+UCi3Xm8LK9pN9woRc2qE6R+YJpJnyiACrSUb61zYauLUa3c2T
	DS1u2mDMwWs6O
X-Received: by 2002:a17:902:ef4e:b0:2f7:4ef2:966a with SMTP id d9443c01a7336-2f771b11d7bmr195828175ad.0.1798706540217;
        Thu, 31 Dec 2026 00:42:20 -0800 (PST)
Received: from SuWin11.localdomain ([171.248.118.245])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f74abc8134sm216706415ad.35.2026.12.31.00.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:42:19 -0800 (PST)
From: Duc Viet Le <levietduc0712@gmail.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Marek Vasut <marek.vasut@mailbox.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v1 2/2] soc: renesas: rcar-mfis: Serialize protected V4H doorbells
Date: Thu, 31 Dec 2026 15:41:55 +0700
Message-Id: <20261231084155.39401-3-levietduc0712@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261231084155.39401-1-levietduc0712@gmail.com>
References: <20261231084155.39401-1-levietduc0712@gmail.com>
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

The local raw spinlock around the two stores in mfis_write() cannot
keep a Cortex-R52 from selecting another target in MFISWACNTR.

Use the platform's MFIS lock for both directions of the AP0-RT0
doorbell pair. Limit protected mode to channel 0, the only route
covered by this firmware agreement. Without the new property, keep
the existing queued mailbox and hardware lock operations.

Use direct sleepable TX so a sender can wait for the hardware lock
without sleeping under the mailbox queue lock. Serialize senders
until the peer clears IIR, releasing the writer mutex and hardware
lock before polling. If IIR stays set for 100 ms, leave the posted
request for the peer and return -ETIME.

The lock covers only register accesses. Give lock acquisition a
2 ms retry budget, separate from the peer response time. A busy
lock on TX returns -ETIMEDOUT without posting a request. Allow a
later send but never replay the client's grant. On RX the interrupt
remains asserted, so mask it and stop the writer on timeout.

Both peers use bit 0 only. Check the full register before and after
acquisition. If the state changed before the target store, release
the acquired lock while protection is still valid. Stop the writer
on a protocol error. Retain the lock if protection is lost or a
target write cannot be verified.

The peer may reply only once per client grant. Verify the protected
EIR clear in the IRQ thread before notifying the client. A failed
clear must not wake the client as if it could issue another grant.

ChatGPT and Codex were used as development assistants for technical
research, implementation refinement, and code review.

Signed-off-by: Duc Viet Le <levietduc0712@gmail.com>
---
 drivers/soc/renesas/rcar-mfis.c | 213 +++++++++++++++++++++++++++++++-
 1 file changed, 210 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/renesas/rcar-mfis.c b/drivers/soc/renesas/rcar-mfis.c
index 821032d14..f8af9324a 100644
--- a/drivers/soc/renesas/rcar-mfis.c
+++ b/drivers/soc/renesas/rcar-mfis.c
@@ -7,13 +7,17 @@
  * Wolfram Sang <wsa+renesas@sang-engineering.com>
  */
 #include <dt-bindings/soc/renesas,r8a78000-mfis.h>
+#include <linux/delay.h>
 #include <linux/device.h>
 #include <linux/hwspinlock.h>
 #include <linux/interrupt.h>
 #include <linux/io.h>
+#include <linux/iopoll.h>
 #include <linux/kernel.h>
+#include <linux/ktime.h>
 #include <linux/mailbox_controller.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/of_irq.h>
 #include <linux/of_platform.h>
@@ -31,6 +35,9 @@
 #define MFIS_X5H_IICR(i) ((i) * 0x1000 + 0x00)
 #define MFIS_X5H_EICR(i) ((i) * 0x1000 + 0x04)
 
+#define MFIS_V4H_LOCK_TIMEOUT_MS	2
+#define MFIS_V4H_TX_TIMEOUT_US		100000
+
 #define MFIS_NUM_LOCKS 64
 #define MFIS_UNPROTECT_KEY 0xACCE0000
 
@@ -39,6 +46,7 @@ struct mfis_priv;
 struct mfis_reg {
 	void __iomem *base;
 	resource_size_t start;
+	resource_size_t size;
 	struct mfis_priv *priv;
 };
 
@@ -58,6 +66,10 @@ struct mfis_chan_priv {
 };
 
 struct mfis_priv {
+	struct mutex tx_lock; /* One outstanding protected doorbell. */
+	struct mutex writer; /* Serialize local users of the shared authorizer. */
+	u32 wp_lock; /* MFISLCKR offset, or zero for local serialization. */
+	bool failed;
 	raw_spinlock_t unprotect_lock; /* guards access to unprotection reg */
 	struct device *dev;
 	struct mfis_reg common_reg;
@@ -103,13 +115,18 @@ static void mfis_write(struct mfis_reg *mreg, u32 reg, u32 val)
 
 #define MFISLCKR8_CH_OFS (MFISLCKR8 - 8 * sizeof(u32))
 
+static u32 mfis_lock_reg(unsigned int id)
+{
+	return id * sizeof(u32) + (id < 8 ? MFISLCKR0 : MFISLCKR8_CH_OFS);
+}
+
 static int rcar_mfis_hwsp_trylock(struct hwspinlock *lock)
 {
 	struct mfis_priv *priv = lock->priv;
 	int id = hwlock_to_id(lock) - lock->bank->base_id;
 	u32 val, reg;
 
-	reg = id * sizeof(u32) + (id < 8 ? MFISLCKR0 : MFISLCKR8_CH_OFS);
+	reg = mfis_lock_reg(id);
 	val = mfis_read(&priv->common_reg, reg);
 	return !val;
 }
@@ -120,7 +137,7 @@ static void rcar_mfis_hwsp_unlock(struct hwspinlock *lock)
 	int id = hwlock_to_id(lock) - lock->bank->base_id;
 	u32 reg;
 
-	reg = id * sizeof(u32) + (id < 8 ? MFISLCKR0 : MFISLCKR8_CH_OFS);
+	reg = mfis_lock_reg(id);
 	mfis_write(&priv->common_reg, reg, 0);
 }
 
@@ -135,12 +152,172 @@ static const struct hwspinlock_ops rcar_mfis_hwsp_ops = {
 
 #define mfis_mb_mbox_to_priv(_m) container_of((_m), struct mfis_priv, mbox)
 
+static bool mfis_writer_ready(struct mfis_priv *priv)
+{
+	return !READ_ONCE(priv->failed) &&
+	       !(mfis_read(&priv->common_reg, MFISWPCNTR) & BIT(0));
+}
+
+/*
+ * Read-to-acquire. Only a busy result permits another read. Never probe
+ * MFISLCKR for availability at startup or for completion after release.
+ */
+static int mfis_try_doorbell(struct mfis_priv *priv, u32 reg, u32 value)
+{
+	struct mfis_reg *common = &priv->common_reg;
+	u32 expected = value ^ BIT(0);
+	int ret = 0;
+	u32 lock;
+
+	if (!mfis_writer_ready(priv))
+		return -EIO;
+
+	/* The peers use bit 0 only. Never discard an IIC or EIC source. */
+	if (mfis_read(&priv->mbox_reg, reg) != expected)
+		return -EPROTO;
+
+	/* Keep the read-to-acquire through unlock sequence short. */
+	guard(irqsave)();
+	lock = mfis_read(common, priv->wp_lock);
+	if (lock == 1)
+		return -EAGAIN;
+	if (lock || !mfis_writer_ready(priv))
+		return -EIO;
+
+	if (mfis_read(&priv->mbox_reg, reg) != expected) {
+		/* The state changed before acquisition. Only unlock below. */
+		ret = -EPROTO;
+	} else {
+		mfis_write(&priv->mbox_reg, reg, value);
+		/* A disputed store must retain the lock for recovery. */
+		if (mfis_read(&priv->mbox_reg, reg) != value)
+			return -EIO;
+	}
+
+	/* Unlock is itself a protected write. Never read the lock back. */
+	if (!mfis_writer_ready(priv))
+		return -EIO;
+
+	mfis_write(common, priv->wp_lock, 0);
+	return ret;
+}
+
+static int mfis_doorbell(struct mfis_priv *priv, struct mfis_chan_priv *cp, u32 value)
+{
+	ktime_t deadline;
+	int ret;
+
+	guard(mutex)(&priv->writer);
+	deadline = ktime_add_ms(ktime_get(), MFIS_V4H_LOCK_TIMEOUT_MS);
+	do {
+		ret = mfis_try_doorbell(priv, cp->reg, value);
+		if (ret != -EAGAIN)
+			break;
+		usleep_range(10, 20);
+	} while (ktime_compare(ktime_get(), deadline) < 0);
+
+	if (ret == -EAGAIN) {
+		/* TX posted nothing. RX still owes the peer an ACK. */
+		if (value)
+			return -ETIMEDOUT;
+		ret = -ETIMEDOUT;
+	}
+
+	if (ret) {
+		WRITE_ONCE(priv->failed, true);
+		dev_err(priv->dev, "MFIS protected write failed at %#x (%d)\n",
+			cp->reg, ret);
+	}
+	return ret;
+}
+
+/*
+ * Direct calls have no mailbox queue or completion timer. A second sender
+ * must not mistake the first sender's acknowledgment for its own.
+ */
+static int mfis_mb_send_sync_sleepable(struct mbox_chan *chan, void *data)
+{
+	struct mfis_priv *priv = mfis_mb_mbox_to_priv(chan->mbox);
+	struct mfis_chan_priv *cp = chan->con_priv;
+	u32 val;
+	int ret;
+
+	if (!priv->wp_lock || cp->irq)
+		return -EOPNOTSUPP;
+
+	scoped_guard(mutex_try, &priv->tx_lock) {
+		if (!mfis_writer_ready(priv))
+			return -EIO;
+		if (mfis_read(&priv->mbox_reg, cp->reg) & BIT(0))
+			return -EBUSY;
+
+		ret = mfis_doorbell(priv, cp, BIT(0));
+		if (ret)
+			return ret;
+
+		/*
+		 * Only the peer clears IIR. Leave both writer locks available
+		 * to the RX thread and the peer while waiting for that clear.
+		 * A timeout must never withdraw an already posted doorbell.
+		 */
+		ret = read_poll_timeout(mfis_read, val,
+					!(val & BIT(0)) || !mfis_writer_ready(priv),
+					1000, MFIS_V4H_TX_TIMEOUT_US, false,
+					&priv->mbox_reg, cp->reg);
+		if (!mfis_writer_ready(priv))
+			return -EIO;
+
+		return ret ? -ETIME : 0;
+	}
+
+	return -EBUSY;
+}
+
+static int mfis_wp_lock_init(struct mfis_priv *priv)
+{
+	struct device_node *np = priv->dev->of_node;
+	u32 id;
+
+	if (!of_device_is_compatible(np, "renesas,r8a779g0-mfis") ||
+	    of_property_present(np, "#hwlock-cells") ||
+	    priv->mbox_reg.base != priv->common_reg.base ||
+	    priv->common_reg.size < priv->info->mb_calc_reg(0, false, true) + sizeof(u32))
+		return -EOPNOTSUPP;
+
+	if (of_property_count_u32_elems(np, "renesas,write-protect-lock") != 1 ||
+	    of_property_read_u32(np, "renesas,write-protect-lock", &id) ||
+	    id >= MFIS_NUM_LOCKS)
+		return -EINVAL;
+
+	mutex_init(&priv->tx_lock);
+	mutex_init(&priv->writer);
+	priv->wp_lock = mfis_lock_reg(id);
+	return mfis_writer_ready(priv) ? 0 : -EBUSY;
+}
+
 static irqreturn_t mfis_mb_iicr_interrupt(int irq, void *data)
 {
 	struct mbox_chan *chan = data;
 	struct mfis_priv *priv = mfis_mb_mbox_to_priv(chan->mbox);
 	struct mfis_chan_priv *chan_priv = chan->con_priv;
 
+	if (priv->wp_lock) {
+		if (!(mfis_read(&priv->mbox_reg, chan_priv->reg) & BIT(0)))
+			return IRQ_NONE;
+		if (mfis_doorbell(priv, chan_priv, 0)) {
+			/* Keep the uncleared level masked until a fenced recovery. */
+			disable_irq_nosync(irq);
+		} else {
+			/*
+			 * EIR carries no payload. Only the client can grant
+			 * the next reply. Verify the clear before waking it
+			 * so a failed ACK cannot signal a completed turn.
+			 */
+			mbox_chan_received_data(chan, NULL);
+		}
+		return IRQ_HANDLED;
+	}
+
 	mbox_chan_received_data(chan, NULL);
 	/* Stop remote(!) doorbell */
 	mfis_write(&priv->mbox_reg, chan_priv->reg, 0);
@@ -151,7 +328,17 @@ static irqreturn_t mfis_mb_iicr_interrupt(int irq, void *data)
 static int mfis_mb_startup(struct mbox_chan *chan)
 {
 	struct mfis_chan_priv *chan_priv = chan->con_priv;
+	struct mfis_priv *priv = mfis_mb_mbox_to_priv(chan->mbox);
 
+	if (priv->wp_lock) {
+		if (!mfis_writer_ready(priv) ||
+		    mfis_read(&priv->mbox_reg, chan_priv->reg))
+			return -EBUSY;
+		if (chan_priv->irq)
+			return request_threaded_irq(chan_priv->irq, NULL,
+						    mfis_mb_iicr_interrupt, IRQF_ONESHOT,
+						    dev_name(chan->mbox->dev), chan);
+	}
 	if (!chan_priv->irq)
 		return 0;
 
@@ -172,6 +359,10 @@ static int mfis_mb_iicr_send_data(struct mbox_chan *chan, void *data)
 	struct mfis_priv *priv = mfis_mb_mbox_to_priv(chan->mbox);
 	struct mfis_chan_priv *chan_priv = chan->con_priv;
 
+	/* The protected TX channel only accepts direct sends. */
+	if (priv->wp_lock)
+		return -EOPNOTSUPP;
+
 	/* Our doorbell still active? */
 	if (mfis_read(&priv->mbox_reg, chan_priv->reg) & BIT(0))
 		return -EBUSY;
@@ -197,6 +388,7 @@ static const struct mbox_chan_ops mfis_iicr_ops = {
 	.shutdown = mfis_mb_shutdown,
 	.send_data = mfis_mb_iicr_send_data,
 	.last_tx_done = mfis_mb_iicr_last_tx_done,
+	.send_data_sync_sleepable = mfis_mb_send_sync_sleepable,
 };
 
 static u32 mfis_mb_r8a779g0_calc_reg(u32 chan_num, bool tx_uses_eicr, bool is_only_rx)
@@ -243,6 +435,8 @@ static struct mbox_chan *mfis_mb_of_xlate(struct mbox_controller *mbox,
 	chan_num = sp->args[0];
 	chan_flags = sp->args[1];
 
+	if (priv->wp_lock && (chan_num || chan_flags > MFIS_CHANNEL_RX))
+		return ERR_PTR(-EINVAL);
 	if (chan_num >= priv->info->mb_num_channels)
 		return ERR_PTR(-EINVAL);
 
@@ -313,9 +507,13 @@ static int mfis_mb_probe(struct mfis_priv *priv)
 	for (unsigned int i = 0; i < num_chan; i++)
 		chan[i].con_priv = &priv->chan_privs[i];
 
+	/* Protected mode admits only AP0 to RT0 TX and its RX partner. */
+	if (priv->wp_lock)
+		chan[0].sync_caps = MBOX_CHAN_CAP_SYNC_SLEEPABLE;
+
 	mbox->chans = chan;
 	mbox->num_chans = num_chan;
-	mbox->txdone_poll = true;
+	mbox->txdone_poll = !priv->wp_lock;
 	mbox->ops = &mfis_iicr_ops;
 	mbox->dev = dev;
 	mbox->of_xlate = mfis_mb_of_xlate;
@@ -344,6 +542,7 @@ static int mfis_reg_probe(struct platform_device *pdev, struct mfis_priv *priv,
 
 		mreg->base = base;
 		mreg->start = res->start;
+		mreg->size = resource_size(res);
 		mreg->priv = priv;
 	}
 
@@ -375,6 +574,14 @@ static int mfis_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	if (of_property_present(dev->of_node, "renesas,write-protect-lock")) {
+		ret = mfis_wp_lock_init(priv);
+		if (ret)
+			return ret;
+		/* Generic unlock would be a second, uncoordinated writer. */
+		return mfis_mb_probe(priv);
+	}
+
 	for (unsigned int ch = 0; ch < MFIS_NUM_LOCKS; ch++)
 		priv->bank.lock[ch].priv = priv;
 
-- 
2.34.1

