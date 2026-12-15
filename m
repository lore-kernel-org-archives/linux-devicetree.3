Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797375649;
	b=W5nnfUm5uAAgXHixAPpAhKdXl76tzE6lUer22LmNRciIkMAs/5frpDWkkTu9JHCMKSow
	 tJO9D/FyZxszto6CW/hRmOOd+fMU+mzipRVVCYl7QzjmROXEwJJIQjF09U/OnkMCjNn8+
	 L974UveUfqg2nY1LQDhfXdHL/DiB1C7W9BLJul7Alrgyf7sdwoVdUg1D+gEERyvPIAl2I
	 7M8C8dj0SqxDVZowGflUsPtszR2nHpODV2n75w3dOyulQvl2qQdKU/hPCsBUcvXZPRbzI
	 LBkOtINuhVH34ddC4QTLyW9PMfBBoJ+x631gjhtl+N1V9ZeTtlnuQiDUtslpl+rCH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797375649;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=47qeDH69pSG1MWw2GdhMIwzMPgE3ResUhRjW/a9ZJxc=;
	b=Glm6Ul7coiSgnB0IIny4v+yQmK4o9Xqvdqypqe2HgcvD9eDQp38VbKG+O3RE/S6RcD2+
	 ApQl1iF3kGeZkN5hhLUad3l+0euIGxfmvr3vrstAKHIiQAZn3byXpy5WUHjqONfzeNV6N
	 wmLj3NJd7XbX2654skzZXM0ANI8mmAjWQVUNpMMAOM30ZhFQ5sMcdZ8/NEQDKfUGGIxIv
	 988cff31qCnpSasX8B14BKgAeKtUKWI2YOURYac88VoJ8/SKM161MvR55O8dQ2PkGAGWt
	 f7cCMKgc/l/AWicO9KvWh0GKbM8Ilpgi7ydlIaTSl4EXMqninA7qAvoA6egkQNQJ0MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA57606A33B
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:00:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EA57606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so7632015e9.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 15:00:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375647; x=1797980447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47qeDH69pSG1MWw2GdhMIwzMPgE3ResUhRjW/a9ZJxc=;
        b=rKuciaXZoDLkDDtbCktVy9H0UyZtfdvgrchBgW8flQ94BjZRVBOkqUK5piQiOT1suS
         lAd+7XVvph/Vn36h7e0sMhkI2ffbeQHNbEPM4i5dsl/tBQcSQw4JVps/FrYMYHvsG8hv
         KvhBdFfB0ogEZpyw8saJNpFQIUbErgmLMg9n2DedJ76oXv/OWwjXPn2MfZAwTrv9cpCc
         tkM1YtGxNpnQbNYxOz5EJjR9a4uryKhEIiZcbJ6Eb2GyWdNjjA1Uuk7ZpqOw186DT+Pz
         Y+VVHfOcahPuqvtGpNL4u1BLh1QNKfppGq2D9ZxSxC+VmtGoxEvKWcQ/YQBKRkksWduR
         42Nw==
X-Forwarded-Encrypted: i=1; AL+hErGsI4nX7cm1/X5oLRNG9cJzyT7HOy0jqPr6lnnsJ1TYO212tDURefZS8/WmcjZASHeOQDBuw1CbsASX@vger.kernel.org
X-Gm-Message-State: AB4q+uEZHf6iwKsq5Yn4f45+Beap3b28zBZLfu4uDj6Y5KjxgD8rpzyh
	Nq4nwB6leBdCangWB9XBQK4ms0xe3ARaC1ptwiXGKcAlz+XGWQ7pqsmh
X-Gm-Gg: AZFdTZd5Lww/65hfuGbyla4YxtN91TgocjWCf7YgD7fVZymEnQRpGc+VU1dHp4KDlcm
	haWixXDwY7pEXF508/Ki6WXXE/EWC4+IbICfCVGqZb+AxFvN6hb6N7DmpPPYubAfLFJUiz17dlJ
	nNnXKXXhea3QV2ZBRorqwkyJFCdmeSmj+woWCVqnQHZSuN6wL+tOzokuH9tF2gg9eSAy/7N6bYd
	Tup5nBiodAhY5A05LkzVXrL/3Tz9xfL98ogoMW3OAAq6K3inHvFsNxT0QOBdVUTNAvTFtXR3ECU
	UfvlWnpSW0S42ZaVfzjvNaA604Xii6RG2MufwiVnQvQoV35KDpQSd1JFLyiKi5X6qWV2nrSNfXE
	uijiXcGsdnCCd6ohJ7BL/XeqU3MbYEYUevEYfYer2M2apD/g1neyv9kV5WhL53VGClAOF9OZCNg
	YfekyNMAku5HPvwIT5uHA6+fY/E/WNSxnuYRnoNWPwymu4C5X09P3uB4yWHFZ5TyUi53eqfxx2J
	a+Zj3rgXr1US7fN+B1tpRx5QUav5AKAh7QQa4FgEmU7e8cgvwJT8jqV7m6WQu7IGKUUNcr0L/Ok
	TZtI1rxb/sRzPFgZEyMpCKaZpgoLW0UX9qmiuBo7oXVE/PeVWTApJzIiq6sI146khy088dlQgiq
	wqRz8wLRhxTLF1Q3w5JNy1TUMn9dYovnFlh/rOWxHbAI9DA==
X-Received: by 2002:a05:600c:8284:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bd92d3c0e5mr13894195e9.24.1797375647263;
        Tue, 15 Dec 2026 15:00:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 5/7] PCI: meson: add T7 support
Date: Tue, 15 Dec 2026 23:00:35 +0000
Message-ID: <20261215230037.460215-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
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

On T7 the memory controller drops all DMA from PCIe devices by default.
An NVMe drive enumerates, but its first command times out because the
data it writes to memory never arrives.

The secure firmware can open a window for PCIe DMA over one region
below 4 GiB. Open it over the restricted DMA pool from the device tree
at probe, and close it again on remove.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pci/controller/dwc/pci-meson.c | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index edf967078389..eb0fbc9f66ac 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -6,11 +6,14 @@
  * Author: Yue Wang <yue.wang@amlogic.com>
  */
 
+#include <linux/arm-smccc.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/of_reserved_mem.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/resource.h>
 #include <linux/types.h>
@@ -36,6 +39,10 @@
 #define PCIE_CFG_STATUS17		0x44
 #define PM_CURRENT_STATE(x)		(((x) >> 7) & 0x1)
 
+#define MESON_T7_SMC_PROTECT_MEM_BY_TYPE	0xb200e023
+#define MESON_T7_SMC_UNPROTECT_MEM		0xb200e024
+#define MESON_T7_MEM_TYPE_PCIE			0xc
+
 #define PORT_CLK_RATE			100000000UL
 #define MAX_PAYLOAD_SIZE		256
 #define MAX_READ_REQ_SIZE		256
@@ -378,6 +385,39 @@ static const struct dw_pcie_ops dw_pcie_ops = {
 	.start_link = meson_pcie_start_link,
 };
 
+static void meson_pcie_t7_close_dma_window(void *data)
+{
+	struct arm_smccc_res smc;
+
+	arm_smccc_smc(MESON_T7_SMC_UNPROTECT_MEM, (unsigned long)data,
+		      0, 0, 0, 0, 0, 0, &smc);
+}
+
+static int meson_pcie_t7_open_dma_window(struct device *dev)
+{
+	struct arm_smccc_res smc;
+	struct resource res;
+	int ret;
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
+	if (ret)
+		return dev_err_probe(dev, ret, "no DMA memory-region\n");
+
+	if (upper_32_bits(res.end))
+		return dev_err_probe(dev, -EINVAL,
+				     "DMA window %pR above 4 GiB\n", &res);
+
+	arm_smccc_smc(MESON_T7_SMC_PROTECT_MEM_BY_TYPE, MESON_T7_MEM_TYPE_PCIE,
+		      res.start, resource_size(&res), 0, 0, 0, 0, &smc);
+	if (smc.a0)
+		return dev_err_probe(dev, -EIO,
+				     "firmware refused DMA window %pR: 0x%lx\n",
+				     &res, smc.a0);
+
+	return devm_add_action_or_reset(dev, meson_pcie_t7_close_dma_window,
+					(void *)smc.a1);
+}
+
 static int meson_pcie_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -437,6 +477,12 @@ static int meson_pcie_probe(struct platform_device *pdev)
 		goto err_phy;
 	}
 
+	if (device_get_match_data(dev)) {
+		ret = meson_pcie_t7_open_dma_window(dev);
+		if (ret)
+			goto err_phy;
+	}
+
 	platform_set_drvdata(pdev, mp);
 
 	ret = dw_pcie_host_init(&pci->pp);
@@ -467,6 +513,10 @@ static const struct of_device_id meson_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,g12a-pcie",
 	},
+	{
+		.compatible = "amlogic,t7-pcie",
+		.data = (void *)true,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_pcie_of_match);
-- 
2.56.1

