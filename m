Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466669;
	b=2Z9Mb9m7+Y5tfVRQhcf54PsP03Udkhcqfs1SccS1DvOywIuAIHS9VxpQEUVj8NkgRNw8
	 BkiW9VWDiNLQrFW/JAKjA2KCvpiFYQzRdhKchlUGgssr/S0mWXX3TzlT+b528fLkkaExA
	 MEQSyzGL4XQwaKkLTbWkXrE6b3iOhAsWisxYoE+KfYEx/7n9Ia6Y/WhZHiVqJzISlXaCX
	 F48jo8Uhlo6zfcTtPbk3z8nlGmB/7DR6Sbu/R9m9Dh6waRKaoz+S6EXT70yMg2zHU/234
	 /pU2GDt9hm1Iu4PBuVkWaDgUfWjIf8H6q2gdz/aqMseOHXAt+xauBTaz+1UHoSlh30A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466669;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1SkUQe+qalNyRxO3/ytmhZELs83uyA2Z6283AwrGrsA=;
	b=pB0NWmKj1/bk+zhwYHeYLwz2f4Ebz54jYzuP7EO+f/no/cHDt+mGd+gHTm6juPaS5yAh
	 cAoGwSGUclcaFTGinxYnj7atx3sI11t3GiTUjREfF6WWB7pn2CEtWDacFIw6woDk7FFqY
	 g+pePbrgL57BTaV7HNcBJGH37NlWdWpUA/iZ3ioHmZ7z/U7n8A/3afBTWUj2aYc7gtZJG
	 ed8GqHvVqMLbf2qrpx5Eu/vgA0/3Dpgb9j+yEYt7E1oQYs6OI+FsE7JG2NLEPIezT2EnM
	 cXgsd4v2EXY7sgr2gHpYevzrWVy2V9A/m7BMb/zaCFKp3uT1Bhzx1ahT2Gbnli7MsQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0ZlVO4w;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14A760A2625
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E14A760A2625
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0ZlVO4w
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so83442f8f.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 16:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466667; x=1798071467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1SkUQe+qalNyRxO3/ytmhZELs83uyA2Z6283AwrGrsA=;
        b=k0ZlVO4w2kGUNAtjiWYxnZgrU4aGM0iDRx7F9aZcsv7MeiY9D7s7M5PL39Fkc0rAjz
         7ZsHs+Q99C68IsrEcr28F3f7CU9u5wyPwH3BzgT5qMhlrBUrIFJ8l62/ALPUZqQ6uJxX
         rz1nJ/KtLLfkpfwQ7FoOQG4Vh5IXOT12zMVQ8MVJd5ifmO789PfybJSWKuGnye2DNKcU
         6ysovP38pW90bAVH1GiYBGzj3cL99a85IRN+0h4d7dehwDfNn7rOFpaja+ejIldH8PFy
         GtzartqBaKoUDrez4jkjW0N3nUWcnyMW2l1eOkJj2CyeXutot2v/if+O7EmnuWyMdAGS
         E2LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466667; x=1798071467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1SkUQe+qalNyRxO3/ytmhZELs83uyA2Z6283AwrGrsA=;
        b=zoxWLrNUJv90UydYHWm5di3/ycN+RK2vs8rfalbEkyeb6VQXt+ZNQN2wzIl6bTIXtG
         YkH8OlVlSN8HDkvLNnC8scLh+qjGMLyxNuK9zkBYeteRFJWxvwBShWQsd2GfBb2o0WRo
         gkot8XSxbvl6jqW82txMv1gMLJPX23FVLDUOBaa3a9WAvzfHOYLauzDQL+2E7WSzaN4v
         sbOBDdFWTxcjKJUSPCnrjFNiBQR/+Jn4+cK7JJpZqBpVWtd+5tiPZc/3OlhP2BSdlyLZ
         YqmAn/Sccczp0uTo3HicOLNSzuilK/Zq9Y00C9QNvUZEwJpf6DRvXPTBwy6CsDMI9Wws
         UykA==
X-Forwarded-Encrypted: i=1; AL+hErEzPHQe0aZLPjT+StlBL78pTA+Ac0SUjjqGn0g/quKPh6Ys+9kWf6omWn1J1hsMLCv3x4uH71oqpF9W@vger.kernel.org
X-Gm-Message-State: AB4q+uFtExQq9DH6jhTEDyMZQeS6ylwgCdgJkADdUfE7gUtv0Cv196u1
	FbkPpqQQNtZqFhOG3Km69uT7n3RtLdYL85ZuH3O7iQd/Cmyr1uR+j1d1
X-Gm-Gg: AZFdTZd1PzTbcxw1hc6eIxhgoTdZ0vtY0A6BQDgHa0y5e5xdz2jkAm7PBOHzjD01Nem
	ITDI0eB5LXzCLe5RSTOrdUqwsvFPTFKkFydEO/DD3EUPo/X9mSUR7+wjmKXYiFW+lqZIDeAy40z
	Ln892zeuosheSKr89kNQCuyXkZSt+FYwRp4mRuqPXR1/eFvdQTBkqFjl1rDcnVoXEOzgXjWj8hP
	9qnBULIgwhOxKkwH8bNz2nduEdJK5n6wHo4nj7JsKtQ36BW0cSPTnhtyyrTO1QBh2RtBD68NkLu
	Y0PLd9ZaMDbKLfEOHKN04u1BggCVcinOOA5VmSPFtlrb3aNuKOak1oHATZb/J48Ng8vHkgiffJs
	pAMU5APC8Tr4KLBqg2XknYfQzRs29cXk/8nAe9C/uowHshkNiSU9XUlDk6j2sUCoGUHoezbJ/Ya
	kjgubuMOhYcas0Pp9AirGYfjisWL7YVtsJvoNhYYpAzlUH8/l8V7pCEexSybVzvCSnoBAbZdBtN
	zhv4bIGs/m7LPXEyF3oOErnEDCWYc1aMKVHxbkvR0P6aRVuQbI/qAQkKpGWJuPKP+jnRlzzxxRa
	ty1oClDs1C2kIPLJbN680sIqqMCzGxxlBtaQ3zGMp7r9yMMbVB/bfrtR2Z2Ny64uTiK+Whzrmi4
	ap/EN666dafCHiKNDGtEFVEKEIA==
X-Received: by 2002:a5d:5946:0:b0:48e:5550:c64c with SMTP id ffacd0b85a97d-4ec1f58441dmr126170f8f.14.1797466667338;
        Wed, 16 Dec 2026 16:17:47 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm9327172f8f.10.2026.12.16.16.17.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:17:46 -0800 (PST)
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
Subject: [PATCH v8 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Thu, 17 Dec 2026 01:17:32 +0100
Message-Id: <20261217001735.3242899-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217001735.3242899-1-midgy971@gmail.com>
References: <20261216095343.2504526-1-midgy971@gmail.com>
 <20261217001735.3242899-1-midgy971@gmail.com>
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
index 6ab62b08d..c0ac7afc6 100644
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
index a90342fec..5a20b166c 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -279,11 +279,13 @@ static void rocket_remove(struct platform_device *pdev)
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
index 6a4cc1f58..570e536f8 100644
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

