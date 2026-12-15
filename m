Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331421;
	b=rTyhdRfEZK/vSO2GgvaMAW/RobE0c4Xn0RQcKzhPKJue4Y2Cz/TxLObcXjIxNdPyGwQb
	 Ev9ooEc8DX+2/QWL6HwOBjhLJLTcmAPZtbo7hJ0iynd30PbjQ8ux/2ZyDQAlyB9TcozMz
	 ZkIJ14VcV2e+JqF8SUwTiGNJ51Wme2hkHXkz0BlcbibrnytPYrx0MUmkGa3z7qs7XLhEe
	 Nw/7+/bVgNb6iZ+CV6/I8frnWLaBtCi/hg4nxWrvhOoOJmuWUCfADz1gSNHrUKaQwRpd8
	 yGNIXi9UtJVY5nCo3bGclt9DArw32YxlB73fBcdQbUZz5DwihzJ/JhNyNL0Xli2ZTXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331421;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
	b=Qahgw/8rySrdSqYHXaFvXlyGOaSry1O8mthmnDh3jJNmd8slf1dbiRC2hm+1TZkJ467J
	 pKf/rgSwsTrS2nQYG1RaNM0u/C3o7cVGSTKw4OdcXK0jtmlckxGrxtWU56k3swutSengC
	 rn0xiBJfUmlUG7sXQ5JAy3/PH25N/U4cCOmGYclLUYl2wPb7RLWa3UBOOlg0XdFUeAK4Y
	 7Iooe48qd5hHF5s2lLS8CEAYIg060UFwx42+aq0bJqi/F/5HF2jpa5nb3CiRTr14ZQgTA
	 8idufs7WvuKf4e79JLIEAp1oKiFeEMMjoOaToWfxl4Lk18tmlrJg5MRnYdru/+Nu+Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHIB2PNB;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F30B606A684
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F30B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cHIB2PNB
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-49412eb1474so339826f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331416; x=1797936216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
        b=cHIB2PNBwGlW9NWf+0xHXinKIfmpdAskjsFeF5ZVG6Tljy6DZ/Wh86cc87+i6J6sKa
         xLyX8WePT2QeXKrDuiVRuyIEHj8WczUbXPhGICH5qvCmeB9rkA3o7lzRqD8bTFPZ7ita
         MR38jXTMbrdunIqChG98jXUaR6dEOzVh5wBH5eMga8HNDJdad2Tv2wtmcduhocZ8mY3T
         PruYupeYnTqAVPqfOD66Zx0QfeGZ9EiiM9tpa3JK533yAtG1kbbRk7iDackFwrAUdqL6
         YqlSsRxb3CSw/dzylc7xT4HVDwD5LqfU4x8oWweNZ4wPmLDglEtTOWNTmV1sbhsPOCiB
         0Q7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331416; x=1797936216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2YOFBrWYYEdSIo4WqrVIyq5vRPwCFclD54Yi8MRjAM8=;
        b=Q6YFYvzE59gTtGZdVq3CyZnKU9Ch/F7ElIBoPYV8b5TmBZFMIr2f9ieaBNW999/82+
         Zg+MPkhmeGr945T/U6Bndky0hABrf/3vvC6xzhKVhxJaht+TXQ8NRytdBmDCM4kM5JL8
         nnHGFzcUDE6ZSm0ATXl0wDhPCAA6d2SNnKKPTIxchCZ9I39MWzqyDRvXe26Ni/QUXgyS
         1zEO6JMni7laZ69OV3UpkVTiw6jlNFWJGjO3QRULA2Pj0O2RwERh+C3TAHhYCK64zCfl
         DGsRynQw5O0MO4DNZGXvV/TjmJUwRNLZvObgPbWfMAjHS0wgqz07CT/KcIhvKn2UziQb
         J9jg==
X-Forwarded-Encrypted: i=1; AL+hErFA8dYyhNmYkOp/jB3NjnlKdPzh5AILYPEa8AGymS2iqssFJOmfHlk/nP6JBINgJh437MfOwpeo8yp0@vger.kernel.org
X-Gm-Message-State: AB4q+uEfufIc6uf3WbpOXCl/wM12MzoayOZglQ7B+L7VKHQT6JZ4hrWz
	u+WmhWB+f0UMCpMFK1Lrne9+If9KKjlswAG5uc5YpkECWfnXeyv8bhXU
X-Gm-Gg: AZFdTZfGG9dIAxv+sXq8Wgq3CY2mlvHpZYsLcW2YZGPVVGXUkQi9nFn76mL/S4wtQ5i
	69oEbAmMcUy/tkjClw5tLgkl4z+iBoRInmLdUjZsV3VaSgI5t564j1dRySuKYWLIOz/KWi9X3R5
	27fSO1NTf/RSwaS1rhznRsXIcz1bXBMoXkHWYHSEyvKDuNmSVC8x/JhQOIY7mGHxOoY9C6xaNXv
	i+uVZZU0+pC3os8X/h5h5LkBnIF0HTPHQuzN3oAkXwEiGRE8oUayTIpOj+JQUu8Py873oMVneH/
	CAoKXXH5vfQpVqDTPDgb6lQUDvrknoIGo0RX6T1HVfCpc4JD1k1MMb3trwf1ZAtxRsi9E0ioL1d
	VHq5AFh9+Rv4gPrPjKSlhCJoazmFxYGVfUOzVWBglv/zRXV7qBf9DYVH/8LN3AAA+ivbRJO+ZBy
	rIAc1Qk0FErgWwKzLC6PpSWKGXP2dUw/iud4M9msId/0aJtDli8YgsAIvkcS4I1AFeHlH0JIBnL
	PXoogEChngPng2y2rYoWh72jC/4e3G86Kp2cdsgBr8FpDY1mVhDTvMVTm327rxT//ce5PZyq+Qm
	xdJ1nrfn76/23LbK4Xs7P3oDRGO1qtlOBSkk8GbvTqV2uGeijovROqidIVtsgnMu56xkPXj+FDA
	=
X-Received: by 2002:a05:6000:248a:b0:4bf:4439:a67c with SMTP id ffacd0b85a97d-4e92363410bmr3106204f8f.15.1797331415681;
        Tue, 15 Dec 2026 02:43:35 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:35 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 03/15] accel: rocket: Add RK3568 SoC support
Date: Tue, 15 Dec 2026 11:43:20 +0100
Message-Id: <20261215104332.1959585-4-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

The RK3568 has a single core of the same NVDLA-derived NPU IP as the
RK3588, with a 32-bit AXI master.  Add rk3568_soc_data and its
compatible.

Unlike the RK3588, the RK3568 NPU's compute clock is a PVTPLL managed by
TF-A via SCMI; start it from an noc_init callback with a real rate change
(an intermediate rate defeats the clock framework's unchanged-rate
shortcut).  Powering on and de-idling the NPU NoC are left to the power
domain (genpd), which performs them when the IOMMU supplier is resumed,
so the driver does not poke the PMU directly.

If noc_init fails, unwind through rocket_core_fini() so the core is torn
down completely rather than leaking the runtime-PM and IOMMU state.

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_core.c |  9 +++++++++
 drivers/accel/rocket/rocket_core.h |  3 +++
 drivers/accel/rocket/rocket_drv.c  | 30 ++++++++++++++++++++++++++++++
 3 files changed, 42 insertions(+)

diff --git a/drivers/accel/rocket/rocket_core.c b/drivers/accel/rocket/rocket_core.c
index bacd4456d..336354524 100644
--- a/drivers/accel/rocket/rocket_core.c
+++ b/drivers/accel/rocket/rocket_core.c
@@ -92,6 +92,15 @@ int rocket_core_init(struct rocket_core *core)
 		return err;
 	}
 
+	if (core->soc_data->noc_init) {
+		err = core->soc_data->noc_init(core);
+		if (err) {
+			pm_runtime_put_sync(dev);
+			rocket_core_fini(core);
+			return err;
+		}
+	}
+
 	version = rocket_pc_readl(core, VERSION);
 	version += rocket_pc_readl(core, VERSION_NUM) & 0xffff;
 
diff --git a/drivers/accel/rocket/rocket_core.h b/drivers/accel/rocket/rocket_core.h
index de71749db..db5f9a8a0 100644
--- a/drivers/accel/rocket/rocket_core.h
+++ b/drivers/accel/rocket/rocket_core.h
@@ -18,10 +18,13 @@ struct rocket_core;
  * struct rocket_soc_data - per-SoC configuration data
  * @num_cores: Number of NPU cores in this SoC.
  * @dma_bits: Physical address width reachable by the NPU's AXI master.
+ * @noc_init: Optional callback to bring up the NPU before it is reachable.
+ *            Used on RK3568 to start the PVTPLL compute clock via SCMI.
  */
 struct rocket_soc_data {
 	unsigned int num_cores;
 	unsigned int dma_bits;
+	int (*noc_init)(struct rocket_core *core);
 };
 
 #define rocket_pc_readl(core, reg) \
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 62ca2b209..cb1e16bc9 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -10,6 +10,7 @@
 #include <linux/err.h>
 #include <linux/iommu.h>
 #include <linux/of.h>
+#include <linux/of_clk.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
 
@@ -252,12 +253,41 @@ static void rocket_remove(struct platform_device *pdev)
 	}
 }
 
+/*
+ * The NPU compute clock is a PVTPLL managed by TF-A via SCMI; spin it up
+ * with a real rate change (an intermediate rate defeats the clock
+ * framework's unchanged-rate shortcut).  Powering on and de-idling the NPU
+ * NoC are handled by the power domain (genpd) before the NPU is accessed.
+ */
+static int rk3568_noc_init(struct rocket_core *core)
+{
+	struct clk *npu_clk;
+
+	npu_clk = of_clk_get_by_name(core->dev->of_node, "npu");
+	if (IS_ERR(npu_clk))
+		return dev_err_probe(core->dev, PTR_ERR(npu_clk),
+				     "failed to get the NPU SCMI clock\n");
+
+	clk_set_rate(npu_clk, 600000000UL);
+	clk_set_rate(npu_clk, 1000000000UL);
+	clk_put(npu_clk);
+
+	return 0;
+}
+
+static const struct rocket_soc_data rk3568_soc_data = {
+	.num_cores = 1,
+	.dma_bits = 32,
+	.noc_init = rk3568_noc_init,
+};
+
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
 };
 
 static const struct of_device_id dt_match[] = {
+	{ .compatible = "rockchip,rk3568-rknn-core", .data = &rk3568_soc_data },
 	{ .compatible = "rockchip,rk3588-rknn-core", .data = &rk3588_soc_data },
 	{}
 };
-- 
2.39.5

