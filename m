Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408715;
	b=SuCspsq4+FdmeGX1wQy9ZCbBCegZB/T8yoCh6eZwCftxdQ+/1glTYWUMeJ2ZkIiyr5rM
	 M9oC6yfoWlau2kc5mPvVUOvNj23IYD4w2mQ7lLwwsqI5h6Eshz48raQw5ZBtxkiTvDKcg
	 cM1YL/2IiEo/73+BxWi4HFursZApikIOEYI/YEyYzuHWL/L9VunAHkx5p1ujKd1yLet3v
	 hVZ2Zkv6vwVuKEN/NXvzsVJfHc88ORsHAHrhGRPDxgklEvsMHZQwI5KOsFHNUHKdjS1Hi
	 8/ZzrjhHCQ6k/EXvrZZf69GGVTFXlwnCat/6j5uZthtkBwaF8pvgGW9SQEGQpcg/9iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408715;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4UQUkU2oDQLTifJoufQG9ya43Wyh2RMsqtS8eJUQvWk=;
	b=jD5q0dyklrvj5Wd63MW70ge3FoikiGGuH8gWnN52r5APB2al7wVtQCN9jG7SBlgGQfjT
	 Xb0JuvKhlgBIl8e8Ni9XUUhzfB1SqkYVzzgFI0E7LYwdbecQwQJyDR7b3keY+/2RI/hwH
	 SM+7q5PhJ5QZNHh3vLhdefyD2oczWksMbzM76QbvM6TbsAqlIqT/ug5HypBGEtmiyZWLL
	 mVxYGBrl8a+35LEB9K+dWpJ6N6+JqgAwp7+OrHo7XRa1wrohXuQF+Z2Cm+jl3lKOKAAZT
	 JAvteulkNqC283cHB3Ij+Vn0OxPpxTmnxe/7uBWqFfM9Sq5JZHGK6azpQI6vLELNWoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="R/8CMNMn";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA8A60A381B
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA8A60A381B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R/8CMNMn
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1231817f8f.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408714; x=1798013514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UQUkU2oDQLTifJoufQG9ya43Wyh2RMsqtS8eJUQvWk=;
        b=R/8CMNMnoxxT+/Ch4geyOW++JvPFEi64G+IuXm2sE5hHuQtDnGIBQ5CzANwJZrAAwA
         fop+GxFID2kB9umw7Gd2SsN3uP/X5Ad/qBlsAUGSwY3zEkyUUiw0OKSydG69fPZ4GtUM
         TujvB5oEeRNKNs5jKDXLVsICzl1ryoujXb1hp88Yeh6/aNyy65iOPXAxTeuEOkcnP81R
         fttU5V8IT07Y8uWY0onD02IOqXPIIb4MF35y0P9iCUD/mLMGpbzCIKBSbadMJVp377D7
         cIcw/Q3ofmYStXsSmm3dEBQ9MhP97IzZoYIY0KSBan65j5qnNOp6Df1wkUfrMIVpy7E9
         NCBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408714; x=1798013514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4UQUkU2oDQLTifJoufQG9ya43Wyh2RMsqtS8eJUQvWk=;
        b=Xwegh9iFnp4aokOLR/Zl2gj+2saCsdPOP1brvPvmzas0aNqfu5XI3HfxZ7Y4xOEJaP
         8rqbFBR8d96zJHnVJpPHIyfRqN45bYRkIUP//VCCaSp6cRY52Jzw/9PrYlBx7OEjPEm8
         d9DdoYnuoNNtAZZz58DYGVQwt7AZsAVMiy6vkqK4Jw83Uu1WRBoExMSGBHwSOew0piZC
         C4V+NvbyUpa6zYMkaYlNNjLUyj4dW+otPwegoPnSQ5l0+3Bip019WdQWm1Z0ICzqaGYJ
         rJ99DGlnBIjlzaZs/TrM2L03ntXqOKz+aQ2naR1zAYPsdqqftdS4AqNpF7YyaRijXYd7
         UIng==
X-Forwarded-Encrypted: i=1; AL+hErGfg0bPIvdj0c7WnmmBeMVAS0+WPnjA/WjEPJSv5prpgM5U7f0A4J6aakJ7LOeBc3nS6/T8EaNZ0gsN@vger.kernel.org
X-Gm-Message-State: AB4q+uFSB7WzDzKNm5bwQu+LRK2kU4Zp7RhztBRvo2bd6DuUvITtyrBh
	PwIGgiWcQnI/qZ868tn5+NTdHT+wdGzzM1Ggtmn5gYc6vMNVROxgUKMm
X-Gm-Gg: AZFdTZeKxVMzEaCgXVKbyJpnztHxqHjrkWJWEZdMckSRHEFLxrCW9wRic1iBy4pBLyP
	dV4sy/RbXHhtPFAUn2xg2XEX8MrJO9dUNOgsEuyr+EV+OH//xoYRGZvLzvR479wuWg4ktN60yrC
	k3O6/usnbDdjuiCE3wLXSPVQwGS0bG4ZYZD9Lm7YUu+vn9g1QbLXcUOiVIyoHaWDzmPz7Wp8CEP
	v1JqfVEgb5KKVwg5ltp6wvHGf9fhohN7Y4hGflhWDMRZHWSHQtsMu0lGoT8fitHgm1jIM3N8BQF
	fM9oVIqVhhA6ClWyB1C5YlbLNhVPxj4LrXRqb4KMpZDLWyvNwbtkHg/HIrjv4kdTI7ke5cR4bBM
	Ccp2PvG0wPSW4A7uhxnJRroIW/SwrIDL+R104gtMRSSb8O3yHwMFux/LM2QMnhEei1GhJDjuAox
	E3QmyAiAlvuOjLhoUzAFSV4ZHeu/gh2PkrD/ZUWJUGmo4SxFy9+tAKKQu5+RIUxOPC+8XTiBlXX
	tOwEO23E9PFkEKb9FH20kJPWMKwv5LnMqg902bhpGjRDMzSw2u4cXO83eneaysBy7AV4JyjUXQl
	LlnKTkQlfxToOrDjHbS0oSHIDG8P1V1V4pg/wkxFTCs8iNec5i8omvQCxePi8QjAu+5nChNuNhz
	Wnizws6XR/4nzF760i0qz
X-Received: by 2002:a05:6000:2886:b0:4b7:66fb:b098 with SMTP id ffacd0b85a97d-4ea7e41f07fmr2410425f8f.20.1797408713653;
        Wed, 16 Dec 2026 00:11:53 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:53 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Wed, 16 Dec 2026 09:11:40 +0100
Message-Id: <20261216081143.2332759-12-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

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
index f950af2e6..88b6b0ee4 100644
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
index ac38dcde7..d07bc9c37 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -256,11 +256,13 @@ static void rocket_remove(struct platform_device *pdev)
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
index 41c4065c4..464c5768f 100644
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

