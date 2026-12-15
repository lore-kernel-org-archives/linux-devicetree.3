Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340959;
	b=oroy9K6kHC2s7fpa/Y0Yuhp+4xkaxsS1x80dpnTaI3jC7L/wDDxREYX16jBt7ueB5g5b
	 Ox8zj5ojEO9MOSzy7BMJ/AtAQB0Ufw8VupMl6DlbIfoVAkKerkqqGoYnGXd9y5drizmKd
	 6TTJ8jvwdlv9/6LjoAkbEQ4FP6uPdzyAnbDmoR0U9IVD9nXdb1TGUJ6IiB/Upy/TgBFU3
	 U/XIXhj0YCgJVeq97bYUt6DtkPDswzqpDG/1pD+Ko18E+j6IhLgULnZx+usUAGzzPSIQP
	 AoLUMXSoRTukEHtLemCbj4JQcujqOLIfZe4FC2Q1uiicaSH/13XRzqJUAdQroXgjJWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340959;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=YZvmUllYQDwZALkdVQeuyxHPQkzEVkjQDztnm1GVbdw=;
	b=4LQ/CnLO2E1fG9vJzkxUWnFS++yfu+O1VT2JVPz6subvXbnLcahdAYuQr/d66YeK/xmO
	 cZT0hx7Dczye3Sci8hNGPSDA4uN3uI/6xXfWu7sjEnPz8U00XrOT4oV9Aq0HWWLVmAtRC
	 BdJ+CkTELnzRTUXbtiW9dyK/sXw9Mldxjj+W0bx3xFypamIPWC1R7Wdai3bBqWIJH6hZq
	 wgR7tuiyuoLnGHqlw8ptqXwbRmS38rbbjIbFNrmTnJB6pXqXVxLcbRrW+jIy1+8atHm51
	 thXlVG2chCh5rPVKBXkay+2JrOUJuNtw5v0Wq2O8Non+1zHzXDa/58BfbdnV9hRqXhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Kr6V/q2S";
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127E2606A33F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127E2606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ericchancf.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Kr6V/q2S
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so1029511a91.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797340958; x=1797945758; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZvmUllYQDwZALkdVQeuyxHPQkzEVkjQDztnm1GVbdw=;
        b=Kr6V/q2SBzgmJBxktyQhDeqH6tAvJto487vIcpu7uy7uyzaQev6RBQav6V5uHzeDp8
         0K970MEytLD+0WrUJ+lAnZbzu9xM7pYTpFZb3lN1dv3c9oZE5HIqmzesc5TvhHcPKX2B
         lEKTxF39KpU+q2Wi2sA86CglG5/KK+UpaMvzCc8/gb/lD6dil9wkqIz6f/HmxG9z6DWi
         EYN9EpZH3EwFSoho7Nn+Li5x612rAMUAyyEOy2BVmvEpThnPXKhW7TZPDYpnXbYXePWD
         9G8G5vCNySVYbaC28N5CRX89SXjCkcLKNWubB0eS8G/FqBDxd1zLTu6wpTWluPsKuNIX
         mkgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797340958; x=1797945758;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZvmUllYQDwZALkdVQeuyxHPQkzEVkjQDztnm1GVbdw=;
        b=z/5GmEgjLBtTEZMxoYgg7ilr0Mwi3RjWkKKrt3LqK83eV94pdDxI/yuNKmi+fTB/UI
         XLk48NWblSSglLyT5gfYywuU7EHGkZrKYDGKzSrVp3Wt8xC2AcQYsHBH5B8lF6Bdxli4
         9WcTLiJD0++aVw8sImhL/mBTUUjCkog+dLQHnA3rcNOZIE1tLmmOeSr82ZixLyw4poxD
         YJBkCzIPoFzI/rkvcrWkw6vhGgxPj+S5LCeU4NAgroPN3GNNJnoDfSuriodWvDbXYlSi
         eYONKZbieJqsj8LZafoF4q9kmwASqw3KSfcTMDmxm9i3QVAmh4hW8819demi0mk6uoYP
         V+Rw==
X-Forwarded-Encrypted: i=1; AL+hErG7sLXIJhAJ1T1OiUDP3tcxxQz4fgnKRAvbeV2giqcKGIAiiPiP1PV6Ol5/93zsMvjc5i6+VKjwWjsj@vger.kernel.org
X-Gm-Message-State: AB4q+uGwL69edp4aLJjubNK3s2rM0H3vBlezG/Fi6GDHWxXnhwrjfEPo
	3hvWSTOL7EAT5B3O2OKBvmrutBwYi1eDt5jS2jwUg/9aFMHVXDwewU62vnsoIno6skRreE2tBCH
	U3MtFNVYlcbZHN9mru7r5sw==
X-Received: from pgum13.prod.google.com ([2002:a65:6a0d:0:b0:ce1:ca72:f24c])
 (user=ericchancf job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:5583:b0:3ac:6fcf:91d2 with SMTP id 98e67ed59e1d1-3b8e9fdd183mr7775867a91.19.1797340958274;
 Tue, 15 Dec 2026 05:22:38 -0800 (PST)
Date: Tue, 15 Dec 2026 13:22:32 +0000
In-Reply-To: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261215132233.3017967-1-ericchancf@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261215132233.3017967-3-ericchancf@google.com>
Subject: [PATCH v2 2/3] coresight: tmc: Extract common sink enable helper
From: Eric Chan <ericchancf@google.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>, 
	James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, coresight@lists.linaro.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Eric Chan <ericchancf@google.com>
Content-Type: text/plain; charset="UTF-8"

Both __tmc_etb_enable_hw() and __tmc_etr_enable_hw() end with the same
sequence configuring TMC_FFCR (including optional stop_on_flush),
programming TMC_TRG, and calling tmc_enable_hw().

Extract this sequence into tmc_enable_hw_sink() in coresight-tmc-core.c
so existing sink enable paths and the upcoming ETS sink can share it.

No functional change.

Signed-off-by: Eric Chan <ericchancf@google.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 14 ++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc-etf.c  | 10 +---------
 drivers/hwtracing/coresight/coresight-tmc-etr.c  | 11 ++---------
 drivers/hwtracing/coresight/coresight-tmc.h      |  1 +
 4 files changed, 18 insertions(+), 18 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 2e67e4a6d963..585a0aaffa9a 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -71,6 +71,20 @@ void tmc_enable_hw(struct tmc_drvdata *drvdata)
 	writel_relaxed(TMC_CTL_CAPT_EN, drvdata->base + TMC_CTL);
 }
 
+void tmc_enable_hw_sink(struct tmc_drvdata *drvdata)
+{
+	u32 ffcr;
+
+	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
+	       TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
+	if (drvdata->stop_on_flush)
+		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
+	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
+
+	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
+	tmc_enable_hw(drvdata);
+}
+
 void tmc_disable_hw(struct tmc_drvdata *drvdata)
 {
 	writel_relaxed(0x0, drvdata->base + TMC_CTL);
diff --git a/drivers/hwtracing/coresight/coresight-tmc-etf.c b/drivers/hwtracing/coresight/coresight-tmc-etf.c
index 8882b1c4cdc0..932f26fa7838 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etf.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etf.c
@@ -19,7 +19,6 @@ static int tmc_set_etf_buffer(struct coresight_device *csdev,
 static int __tmc_etb_enable_hw(struct tmc_drvdata *drvdata)
 {
 	int rc = 0;
-	u32 ffcr;
 
 	CS_UNLOCK(drvdata->base);
 
@@ -34,14 +33,7 @@ static int __tmc_etb_enable_hw(struct tmc_drvdata *drvdata)
 
 	writel_relaxed(TMC_MODE_CIRCULAR_BUFFER, drvdata->base + TMC_MODE);
 
-	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
-		TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
-	if (drvdata->stop_on_flush)
-		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
-	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
-
-	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
-	tmc_enable_hw(drvdata);
+	tmc_enable_hw_sink(drvdata);
 
 	CS_LOCK(drvdata->base);
 	return rc;
diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 361a433e6f0c..9a2206ae5c1f 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1056,7 +1056,7 @@ static void tmc_sync_etr_buf(struct tmc_drvdata *drvdata)
 
 static int __tmc_etr_enable_hw(struct tmc_drvdata *drvdata)
 {
-	u32 axictl, sts, ffcr;
+	u32 axictl, sts;
 	struct etr_buf *etr_buf = drvdata->etr_buf;
 	int rc = 0;
 
@@ -1102,14 +1102,7 @@ static int __tmc_etr_enable_hw(struct tmc_drvdata *drvdata)
 		writel_relaxed(sts, drvdata->base + TMC_STS);
 	}
 
-	ffcr = TMC_FFCR_EN_FMT | TMC_FFCR_EN_TI | TMC_FFCR_FON_FLIN |
-		TMC_FFCR_FON_TRIG_EVT | TMC_FFCR_TRIGON_TRIGIN;
-	if (drvdata->stop_on_flush)
-		ffcr |= TMC_FFCR_STOP_ON_FLUSH;
-	writel_relaxed(ffcr, drvdata->base + TMC_FFCR);
-
-	writel_relaxed(drvdata->trigger_cntr, drvdata->base + TMC_TRG);
-	tmc_enable_hw(drvdata);
+	tmc_enable_hw_sink(drvdata);
 
 	CS_LOCK(drvdata->base);
 	return rc;
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 319a354ede9f..1dfed64c92a6 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -323,6 +323,7 @@ int tmc_wait_for_tmcready(struct tmc_drvdata *drvdata);
 void tmc_flush_and_stop(struct tmc_drvdata *drvdata);
 void tmc_enable_hw(struct tmc_drvdata *drvdata);
 void tmc_disable_hw(struct tmc_drvdata *drvdata);
+void tmc_enable_hw_sink(struct tmc_drvdata *drvdata);
 u32 tmc_get_memwidth_mask(struct tmc_drvdata *drvdata);
 int tmc_read_prepare_crashdata(struct tmc_drvdata *drvdata);
 
-- 
2.56.1.987.g2ec0ab4260-goog

