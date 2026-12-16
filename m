Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414832;
	b=kv/TJzq3l+gfZSISSQ9f0JiXcRpvaJM2Yls25J1gd0BM2ETzPqDn7QfzfIGrRgz4gvpZ
	 Sd0PqJE1fkNEv0mmSEJTOvQRAAiJU7A8dppTsRLs1DsRA1lib5XlJgIQOidjoGARGxOg+
	 +SKuqii8n2gzeGmd5d5cpKXG4xzuiyZi8D+mmT6gI180CiJIKXvorg/Lw4kpsnoy03/YM
	 moQ8FcOT2EFVUY2wI9/ahorECVRCC50siL7yU0plVK0yOY6rQ/Ivz6UCDgDZDaLqM39Gh
	 pv9tTMnBTKlw9uHQBIyPkjaed4Nj/B14KUdJUq504y7OoZ6xpDI6ddcEffv9CXOaoXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yec566VkzuacjpDoKIjB74XXutoqbJ+QctFiTIIm8pc=;
	b=kkj+trvEyfOFSdSOobhdWB/kG2AkYPHY7lUJ4IuZa19eXI2iL7LfDlG7XTLCxuJlSGaJ
	 RX5uegZQJMBDxFJQq5XXCNfzYgQFZ52mb06QLMg2bT3tZ9YqxOe6LyzwsAfXo+DFUgvQR
	 jVEloWDhvzTDJX7s0LE3z3ILtxjERED0wF404Yy428nbUN8G2LxoYd5KOJWqv1rK0AGRf
	 osvLuYjiOKC6Jod+5P/e4MXc9o7ghxUWIoyj4QuYSEZ4ug1TVz6Vr9eazdNMqZNkPcVXm
	 7mw3f5VTWys8IwbPIakj3zS0lXREyprCXRGDygLWX28/qhoX44oQzWYow4fTRnOOrYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kplB4oIu;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A2060A2621
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A2060A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kplB4oIu
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so14587615e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414831; x=1798019631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yec566VkzuacjpDoKIjB74XXutoqbJ+QctFiTIIm8pc=;
        b=kplB4oIuy5PubcDqBotLM5cxX1HlBNawW3S+gA4LyojaXAv5VydLN6KQE5CtuGwQ5N
         CwDaT72s9WzDCnOn8nDVJwLTSutbgETMzjfMs2H0oofiatxkXmreIE3F9EZA7IbWVjzf
         jRbYbhdtnUqAM11BO3afKnGEp+hqkY/+AEIX8i9XnmR/9YrHhCAWkN5DvYci5h403wAA
         eyjsB0xphREqUCuv6TozXPmNmCmh4Q4BRHPpxOBFy58wWpcmkbQKmPAjqttDR4CkcWaU
         AVe4hYGXanbCeNNZRBH+z7x39aAZpyTIsDedTTQZOYZbJ5MlvyfkuzvjXtmDY+8EIY7w
         2DRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414831; x=1798019631;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yec566VkzuacjpDoKIjB74XXutoqbJ+QctFiTIIm8pc=;
        b=X6xSqdx7edggO0fINb7wVHwCDMUw/m8Mui4SIo9YSWBk1zTSZheR+9Mqmk5jtAkAuT
         wcO/lSouol/mIVUv/RD6bU8weIwRs0xnOvm4hYPTrpc5RIiyrCJALtoIDSnJo4hlHI/n
         PubggB534D2UpleKtc9BKh/311XGfGb0mYZqLfN9iHXyz9YlKPaO3H89HqeeMs50Uhwk
         NEEGZQMw1yKTDx3LGXcuuhIAXYuNqp1ddUgtdqnX2k2K9gPqJn/bdwEbKwJp5xYUmzGM
         bX+l4p7U8nYRmUcTpdpbBIjOpRJo3rP6cOBoC58T4uOhthdz3v0MJp14um7nqbPfhZ44
         yNLw==
X-Forwarded-Encrypted: i=1; AL+hErHI/4hgCrtxD0A+KEdoWLzFFOCt1OiQZx/6i1EWMnB0RQDd8UmD2u9Hu6kDzKmh4AUIPOKR7RevCgFg@vger.kernel.org
X-Gm-Message-State: AB4q+uH6iRI9R+rem7TJ24hOYKtBUgYQ23dtRcjqGHLisICn416D6xBu
	iAkyxJxlZc/DepGSyXJqiFklSL4YzK+7jy8tooGl92f9merMYJv2/qzX
X-Gm-Gg: AZFdTZeeKPQt/ciPfVYsqudiR4u1AkwTVnrbLGE59kGf219iyenZaebypafnFSmvGGW
	SPZmfthoiJoocdWmRrLa4iclLFPjqnIBrF5MPS0uZ8Xvm89avKHomOaOqACGoU3PECUt7CQaSBX
	uxVsQtbfxI1LiWKlOGgCfJeARlpxNcFln/SBcE/XvAVkkVNH+pHhJLDJwhsNX+nuGsk1BONVF6P
	o2nqubMAgzlxoQnkyROmnwWbJ5Re+h3HZORWEEhfdrh4wPt6IJIBOYwfFizmUy2XK9WG9GaM17t
	rZpDHKf5OfUZ0WYWjLXGhAKMilOPa0p6mu4sDxxYO7EbP4a9UYwTjRRwfqSrSIwy341JM7wXfQf
	Ur8OpODMYcJbIpK7nSnYPAwl48h0N+Q/eO0jysKfMUVX8pCHIITqoejTKPt14wBY7Yix6wGboBV
	T4hgCTGY3XYsZgtMwQCqywzomye7BTDnze7aswXs/jkzP5SPAYIq7MLJqy8q2XiriZcG3n31Bg6
	LHrSuGxPPXgFExFmdainfwpa3P/u249NBFHN2hZWSPLRqpCmfXzQnac8XnIskiDuyIH/e66cKcz
	7jVyqtzLWX0GYu1fSBgeFbNNG3Atyi6ol3YI5XmiNP3nwvKfk7AbRTU1mxBAOYsaxo2+iqPG0uJ
	VDIN1KUwbTAC+DMPR2ZvX
X-Received: by 2002:a05:600c:468d:b0:4bc:307f:e98e with SMTP id 5b1f17b1804b1-4bd936afb35mr32991765e9.10.1797414830805;
        Wed, 16 Dec 2026 01:53:50 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Wed, 16 Dec 2026 10:53:40 +0100
Message-Id: <20261216095343.2504526-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
which keeps the existing SoCs unchanged, and use it for the regcmd_count
sanity check as well: the PC_DATA_AMOUNT field holds
(regcmd_count + scale - 1) / scale - 1, so on RK3568 (scale 1) the
count is limited to 16 bits rather than 17.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  |  2 ++
 drivers/accel/rocket/rocket_job.c  | 22 +++++++++++++++-------
 3 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index 3754cb30c..c4d1e815f 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,10 +18,13 @@ struct rocket_vm;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @pc_data_amount_scale: Number of 64-bit register commands per PC_DATA_AMOUNT
+ *                       unit: 2 on RK3588/RK3576, 1 on RK3568.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	unsigned int pc_data_amount_scale;
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 76d7c7d75..0e818ba14 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -268,11 +268,13 @@ static void rocket_remove(struct platform_device *pdev)
 static const struct rocket_soc_data rk3568_soc_data = {
 	.num_cores = 1,
 	.dma_bits = 32,
+	.pc_data_amount_scale = 1,
 };
 
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 79570bdac..d37a235e6 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -24,10 +24,13 @@
 #define JOB_TIMEOUT_MS 500
 
 /*
- * The PC unit fetches two 64-bit register commands per pc_data_amount unit,
- * and the field holds (regcmd_count + 1) / 2 - 1.
+ * The PC unit fetches pc_data_amount_scale 64-bit register commands per
+ * PC_DATA_AMOUNT unit, and the field holds
+ * (regcmd_count + scale - 1) / scale - 1, so regcmd_count may be at most
+ * (PC_DATA_AMOUNT field size) * scale.
  */
-#define ROCKET_MAX_REGCMDS	((PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT__MASK + 1) * 2U)
+#define ROCKET_MAX_REGCMDS(scale) \
+	((PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT__MASK + 1) * (scale))
 
 /* Bits 3:0 of PC_BASE_ADDRESS hold the mode selection bit and reserved bits */
 #define ROCKET_REGCMD_ALIGN	16
@@ -73,6 +76,8 @@ rocket_copy_tasks(struct drm_device *dev,
 		  struct drm_rocket_job *job,
 		  struct rocket_job *rjob)
 {
+	const struct rocket_soc_data *soc_data = to_rocket_device(dev)->soc_data;
+	unsigned int max_regcmds;
 	int ret = 0;
 
 	if (job->task_struct_size < sizeof(struct drm_rocket_task))
@@ -106,9 +111,10 @@ rocket_copy_tasks(struct drm_device *dev,
 			goto fail;
 		}
 
-		if (task.regcmd_count > ROCKET_MAX_REGCMDS) {
+		max_regcmds = ROCKET_MAX_REGCMDS(soc_data->pc_data_amount_scale);
+		if (task.regcmd_count > max_regcmds) {
 			drm_dbg(dev, "regcmd_count field in drm_rocket_task should be <= %u.\n",
-				ROCKET_MAX_REGCMDS);
+				max_regcmds);
 			ret = -EINVAL;
 			goto fail;
 		}
@@ -135,7 +141,7 @@ rocket_copy_tasks(struct drm_device *dev,
 static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *job)
 {
 	struct rocket_task *task;
-	unsigned int extra_bit;
+	unsigned int extra_bit, scale;
 
 	/* Don't queue the job if a reset is in progress */
 	if (atomic_read(&core->reset.pending))
@@ -161,8 +167,10 @@ static void rocket_job_hw_submit(struct rocket_core *core, struct rocket_job *jo
 					    extra_bit);
 
 	rocket_pc_writel(core, BASE_ADDRESS, task->regcmd);
+	scale = core->soc_data->pc_data_amount_scale;
 	rocket_pc_writel(core, REGISTER_AMOUNTS,
-			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + 1) / 2 - 1));
+			 PC_REGISTER_AMOUNTS_PC_DATA_AMOUNT((task->regcmd_count + scale - 1) /
+							    scale - 1));
 
 	rocket_pc_writel(core, INTERRUPT_MASK, PC_INTERRUPT_MASK_DPU_0 | PC_INTERRUPT_MASK_DPU_1);
 	rocket_pc_writel(core, INTERRUPT_CLEAR, PC_INTERRUPT_CLEAR_DPU_0 | PC_INTERRUPT_CLEAR_DPU_1);
-- 
2.39.5

