Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808401;
	b=v4QisWHEx3RHcqnBwiKipl/8mj/a9RUCjd28Qnb7tIRl1H+8iPdk5kRtAuIqmOIFEzsG
	 mnKu41tgQK7xiVWM/wHb93o7Qs5j0Wg6u5z+IaQ7Ool4FNs5E0dp8IFMNJoDpR90Lb23i
	 EaCp+KKk8iO3XFuiMbDh7fcpBIGYVcIARN360m/oDl/3O2rcuzprRzdG2VOQ4ThIqi7pf
	 k/J3wxg8mqN07rrsY+ysfaOOt871axxNmXNYqNjxtnUetjdesrhS/TlCDMPz9YRlO9F80
	 1nv78Y9GzLMtsLjmCcNgK0AMoChXDgMJ5sphSnX7lg75OtLoC7kIprgT1JfDFEsJCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
	b=gRcD5oa/u+HEWU65eEHVkVGiXLKSpJ9vHdkkBPP5qvzLMy5AFlooETr4zUBi4XfhUhP7
	 vYvjIixuvo0fX3ubLGFeHt3pt9Tkut9CORFa3bbaIeDiBbeOXKCoEceSvkDueX1q//9cD
	 APSkSutUjI2eVA1bApjtKk/OwhgMEKNAnaHUpF58S354xXkTW/uhXSh3/qs7wAmFdHI+E
	 R52RDGPsNitZNf0Kdis3Lr0UWPXPTbxcLdb4qMuTLL6A1n7oGLhii8lBjX35Juhi/xDVA
	 nCYNE0JaCKnL35aoMYQ2oBnGDdG2xxOkrof8BPJLgsJJAN5VMzVOa1+eea+nHvPiReQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTQgMutP;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B69B60A262D
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 23:13:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B69B60A262D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sTQgMutP
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1567217f8f.1
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 15:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797808398; x=1798413198; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=sTQgMutPAn2IT6SrsNYP7lrUkrOZpLdLdMGyBcLakYaExP5bkvWYtUMeTMcB1tvF67
         z9msBBQDfXX+mgE1g2dQVWuNxdbNg1HDgkglnOjz0i0/HwEEcgLHJn9xap20UpnhFbzQ
         kpTizJ6PKnaw0qcO1EvP8Ev48JJpY/+EpOn9j0z2JkyuZJ7wfH62RdY54lme09fWe2nm
         g1/TzlezmVOhlzN7kJ1gEptGFg1g+kICaVygWnYusvkL9O6t1uOHGlkFo5NLWKm9jNqa
         TZmNJVqzL6D0XESvbZ8s7aDi4/O/8vvSkRQKgT9mBEoERdFUhb4r7JlMuFFiL8a03PZh
         22ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808398; x=1798413198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ay8f3jcny4VBQNuEebSZIi8FOnDUb4YAsdFI2tElWs=;
        b=eOcesm+fm+cqgAvmmpKqT2v6+0kRKJu94whELZy8XjLDOjRJ6YhCIFdnPNwHighJhg
         Npr6Ntf24VN3KpiwPfWidB+sxE/twqL9/paLVwlpbPhWvz+9fO4C4bR0YPY+Qh3pijsi
         RU3nDhULNqTF3oc4zPTkg+uUTqTTIpz0bWlWqvTLf7a1wZUylr44lfXSsLr51bRhlyHv
         VaG9uUm08Q9Ez7LartOIeVivHE4EtLbFw9GTc28k2XJrRMtnjvr4ymVTz/+UJ7KW7kfW
         NJ7vSauxtZe94Jp3QlDaxhtdRSzxbe+eq0xCdvXUGwQCxsGtctappi4SsAVIX0yLh3Ua
         wbDQ==
X-Forwarded-Encrypted: i=1; AL+hErE1F5DYjTO4uR0pESSmEaGcdZrGXo06T+iCpLgvX64lTLVxiCEVmUxpbbdu2MU7GDSTKdFMOpGliQSn@vger.kernel.org
X-Gm-Message-State: AB4q+uEeBtKqE0m/kfDygNhRNsIT8PbQmnt8dVNiG68oQtAm6wMisD3f
	h+SirHlnijHSjg1JKDzsFo2mlN79fNwZDYLvinM6wofvBwJx2XIUrH3QRX1r+hjn
X-Gm-Gg: AZFdTZdHzK6eDU6JjcbxgNwUvBD3TU1TCksmoKDbAPte2tflPPg7TCLrIsGNnHRLI3e
	GT8U0kswDPff+EmvRH4rYCTS695U6Wz0Ecx7tFs4SaNnfYBcw3L8D7x7KXTxiFjAp2VrSkiA0ob
	T+WzBqyRdxaPf4rwNRKVQ4OvB33UWzin1dc/xz4Fy5aW8GJLPFnAX1orIk2TqUrErM9O6xBCA1e
	jL6xkIdaF18AOL4DeLDwvVkyI8A01lkrZBPIyonYvIb5hnhsalW5eQ/ggpIzJu2w0j8SExNmL/s
	dbFbp5ulQVrMp1P24RZHawVGXxqR7PcZzgeexiMRVaU5WkSzqpXqKpetvK+yRM2sW+w3KKqCqFT
	XY812TBZEXy9UHFzVqviue0RVd0oyqZmafwhdqfaO89v3ymAofDuuI+IBBYTKwmSEW42CaA9dlQ
	dlmyooGEMe1JjOS5wErBMliAwYFcNEC/n8KDhn97F27jVxonWHjsLz3jHMhN7RfTSUBGkkBaIPG
	TmLjXjqv5JByRPTbzGgOE0Cw5KUbfGnc3xvBxem2DpyYFii/3sbEWIrvG1ZMWfTyqYVa9xoPyOP
	qGml7bud0uVaNkZ8SUXfuOGS9MNJw7CzAf4w7UCTPOBGWRpz1Gfl4zN6RlEeavjCydeND+plZ8B
	hWOXlStz6WidITRMa4HAixRKq
X-Received: by 2002:a05:6000:228a:b0:4eb:79c2:7d8c with SMTP id ffacd0b85a97d-4eef68e2481mr8586834f8f.22.1797808398544;
        Sun, 20 Dec 2026 15:13:18 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm13629084f8f.57.2026.12.20.15.13.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:13:18 -0800 (PST)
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
Subject: [PATCH v9 10/13] accel: rocket: Count the RK3568 command stream in single entries
Date: Mon, 21 Dec 2026 00:13:05 +0100
Message-Id: <20261220231308.40951-11-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261220231308.40951-1-midgy971@gmail.com>
References: <20261217001735.3242899-1-midgy971@gmail.com>
 <20261220231308.40951-1-midgy971@gmail.com>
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
index 39c5f43d8..64efd74a5 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -287,11 +287,13 @@ static void rocket_remove(struct platform_device *pdev)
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
index 83b74aff2..851166af4 100644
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

