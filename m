Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392253;
	b=mxsr/lvz4UiQP7VbjFEw/o6zRNrQ1R5L/OQtaV9BvQL1BPEUZ/Vw152oai3XQmA6rbsf
	 s9YAmE88cW1yx+0UspAwVHQQNaKWFHMwufGbPbzIi1P2RWS2786ORvpIKXZ2DI9lxiYQs
	 NQ3fJV+mmdseiY7pZZLa/TgxTHGWflyjBZpWGzHLP+5ejjhfjfppB2aV1vSRhVt6B9n8e
	 89WV15t/PA7tA67fB3GB73743EMxPfieNEDsXPCULN2dZ4+y6cgdA+w4HeqVLdfdE/Yz2
	 ZSUhBcX3uaKb3q6L2u90eDBkVkpMsFaFdRnCdERG2WNPs9VOnPGtlXe9KCi/+Gg6mwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
	b=19AfAMB7GMMhtAJTCmhehzdyf/teOW496AWR/tE2uu7gHHE9r2P9kLRsOAwI2+AHQykx
	 iop2buAgw0dW16LY+EQr4tZstRSsuGRxjM1mSDLfpLjB+GhU0MRGRLYkL4ZPKmVSZgoNp
	 0nAPo04YznpOZH1oVw/AKm+DUnlJ+m/ja/xhD8RBDy66c8oKmXzmZKFaHlFO5U6ShKFtE
	 Ci2ExlZiqGMuMJ74RWy75V/j9wT8BeR96R5YW9gpTqemXDt5h2TMWSwktkQt+IcAeS7J8
	 mLcM2TkkAFlrvaVXg7OPbytkRe4g4t7Blci8CPLiHTRBBk0V9ErmBUt1+hdpOsX0h7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUXx3V5t;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D15606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:37:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D15606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dUXx3V5t
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8dfd285e3b9so702353b3a.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:37:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797392251; x=1797997051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
        b=dUXx3V5t3DgRldrlmtIMwtC3IVHKOOTzGjP+ivjCcnziGCUoGp2UbkTXfCAvQZ/cBA
         Ttf8zTYcwsL1touW6KHSlxo92UpT9DaFGU8wWBLx07j3PD03KSMbwRMW01do/43etANQ
         NCSEPdToTGbJPvU0xqRQ6K+WwIt7Nztw1wI8RL+acIsIAJspQlO/CafRjlKKBCRK96WL
         iKOrpw/tRZI7PJ8+4BizvZwU12H8KaJzAVaVmk47WbBjUmyS0FNFhuTuG8TqiXhtDtkk
         NgDZdjXptK9bwqT8fHxeAWAV2Glq1J2Mob+bK9A2apqB59jsi59dbUWT26MW0mSKExQU
         o30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797392251; x=1797997051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E76VliudYm41hxWw37RHujvd2dP5W3ltEZylV2KQNyM=;
        b=epKn7+nooqzW5vsgA7raY+9NmEq2fiytZA9GtxX7gxM9ApTyANgFZLVaUzzQkz2gTG
         Bw+rdgbTCA9gsQAvr/nN9ncVx/QSHN8/x9HTFiYftHDLlBvRyZRmt4d8Ay8/1EpW/AZa
         nPR9Hw5rHXn3yGlYCESiTwo+XxWEgUniuDgugF0vFjz1/F1Bmx5IuGXHJPCtnJ2f0kyW
         xLK0/MqdVzyWKo+j1PchnwO4+Em0ryy4dboZ/V/sZ551C5fntKyqSOwoEJk2z3KMnHEF
         aZFOXiPDOgF63deX6qgEqllBQtGzlclPTafyDfSjMZn5USp79WI1+XbNVtueVmLlOWfs
         L/FQ==
X-Forwarded-Encrypted: i=1; AL+hErHRqmEVNrqr5WQBzQB0CE57YVtvvWR1b9jOz9EYyLrPq1JL/nwR00Yj7AZSzXt4lOt17OXSywsldZpd@vger.kernel.org
X-Gm-Message-State: AB4q+uGKbBroEXI6WGiVDNLaivZNbaYGUkHUXumVrAsYPMXKiBKJYBo/
	udV/U6RU62czHdZJL+So2feplcf5WzT+E1nOHl9bX5Jc61EpCuAau4HA
X-Gm-Gg: AZFdTZdwwpVa6DJjU7Z2L7tpjiFFvg4HeskkVINGFEzf4AwY+NxIHr/bf+zHYVR2G7L
	eL9KCRBcGgHgNDcYf3mdp5n2ePVTIAinkwlRwGx3XEVfW1nDUUSus5akuotdqrn0LcZgmU7/EJ1
	6VlldntQ85daTOUv5snT8F5SvD6J3AzEjo9N3JJ/mI5JOyAXDVj2CnMzBgMEU4KkH7C4hJg1rsa
	njJscnAVsfVO3zq1wUpIYTWyqfeU3eEzOayuKYSXUhLRiUA0h3eJo4n7JxGI/P+dOSoFLfY5PXl
	KgEUFyrExodQI7csCfH6UGIfx8bkRdV2KIHQ26N3G6K8XM2PbyGg5BVSVXgBjrV4pB3ZA+JQRY+
	R29AO3rVKxNMlbKsdMLh6rs5awohq1CmebsrIeeZTYgicTyxt9igBzDXMOvnGVp7RMSaEjyGa/E
	E6/wDYu0jXsR0lZO1VdrheM0+XGxypQo34ALGxqpRpr3KkDBo0Pff69s5ZkJCbtTa6Q4etv48XR
	PSuELuhWizGYBUpn2SFNpqmAKXAopCY1sHYO0l/uIjhSuhNOiuooyJsX4us2mzeSQCVY2d3NWcV
	gKgK8R8OUNHIF8zENZdC58grafy8cpL0ysWwV/zXVeE0Y0pWo4nV2AmrMjRz2SAB6OXa
X-Received: by 2002:a05:6a00:1390:b0:8e2:80ca:532f with SMTP id d2e1a72fcca58-8f08c54769amr984408b3a.32.1797392251380;
        Tue, 15 Dec 2026 19:37:31 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b0a8bsm3671472b3a.39.2026.12.15.19.37.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:37:31 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>
Cc: Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
Subject: [RFC PATCH v2 2/3] remoteproc: Add ASPEED AST2600 SSP driver
Date: Wed, 16 Dec 2026 09:06:58 +0530
Message-ID: <20261216033659.46486-3-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
References: <20261216033659.46486-1-prasanth.padarthi10@gmail.com>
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

The AST2600 SSP shares DDR with the application processor. Its firmware
window maps device address zero to a base selected by the SCU, which
also owns the CM3 enable and reset controls. An existing configuration
may belong to an earlier boot stage, so Linux must establish ownership
before replacing firmware.

An asserted reset does not establish from the available specification
that previously issued DDR transactions have drained. Register the
processor for bring-up, with firmware writes and start gated until
that prerequisite can be established.

Link: https://github.com/AspeedTech-BMC/linux/commit/e2eb082ff25be4e8f0728ff06f9c7fe78953a7c9
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 drivers/remoteproc/Kconfig              |  14 +++
 drivers/remoteproc/Makefile             |   1 +
 drivers/remoteproc/aspeed_ast2600_ssp.c | 146 ++++++++++++++++++++++++
 3 files changed, 161 insertions(+)
 create mode 100644 drivers/remoteproc/aspeed_ast2600_ssp.c

diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
index 70dec8c3fe4e..d739094da58b 100644
--- a/drivers/remoteproc/Kconfig
+++ b/drivers/remoteproc/Kconfig
@@ -32,6 +32,20 @@ config AMD_MBV_BRAM_REMOTEPROC
 
 	  If unsure, say N.
 
+config ASPEED_AST2600_SSP_REMOTEPROC
+	tristate "ASPEED AST2600 SSP remoteproc support"
+	depends on ARCH_ASPEED || COMPILE_TEST
+	depends on OF && HAS_IOMEM && !CPU_BIG_ENDIAN
+	select MFD_SYSCON
+	help
+	  Expose the AST2600 Cortex-M3 Secondary Service Processor through
+	  remoteproc. Starting the processor is gated until its DDR stop
+	  and reset requirements are established.
+
+	  This driver can also be built as a module, called aspeed_ast2600_ssp.
+
+	  If unsure, say N.
+
 config IMX_REMOTEPROC
 	tristate "i.MX remoteproc support"
 	depends on ARCH_MXC
diff --git a/drivers/remoteproc/Makefile b/drivers/remoteproc/Makefile
index 689686de0d41..019e3d068fc1 100644
--- a/drivers/remoteproc/Makefile
+++ b/drivers/remoteproc/Makefile
@@ -12,6 +12,7 @@ remoteproc-y				+= remoteproc_virtio.o
 remoteproc-y				+= remoteproc_elf_loader.o
 obj-$(CONFIG_REMOTEPROC_CDEV)		+= remoteproc_cdev.o
 obj-$(CONFIG_AMD_MBV_BRAM_REMOTEPROC)	+= amd_mbv_bram_rproc.o
+obj-$(CONFIG_ASPEED_AST2600_SSP_REMOTEPROC) += aspeed_ast2600_ssp.o
 obj-$(CONFIG_IMX_REMOTEPROC)		+= imx_rproc.o
 obj-$(CONFIG_IMX_DSP_REMOTEPROC)	+= imx_dsp_rproc.o
 obj-$(CONFIG_INGENIC_VPU_RPROC)		+= ingenic_rproc.o
diff --git a/drivers/remoteproc/aspeed_ast2600_ssp.c b/drivers/remoteproc/aspeed_ast2600_ssp.c
new file mode 100644
index 000000000000..ba879b0ead97
--- /dev/null
+++ b/drivers/remoteproc/aspeed_ast2600_ssp.c
@@ -0,0 +1,146 @@
+// SPDX-License-Identifier: GPL-2.0-only
+#include <linux/align.h>
+#include <linux/bits.h>
+#include <linux/err.h>
+#include <linux/ioport.h>
+#include <linux/limits.h>
+#include <linux/mfd/syscon.h>
+#include <linux/module.h>
+#include <linux/of.h>
+#include <linux/of_reserved_mem.h>
+#include <linux/platform_device.h>
+#include <linux/regmap.h>
+#include <linux/remoteproc.h>
+#include <linux/sizes.h>
+
+#include "remoteproc_internal.h"
+
+#define SSP_CTRL_REG		0xa00
+#define  SSP_CTRL_EN		BIT(0)
+#define SSP_MEM_BASE_REG	0xa04
+
+struct ast2600_ssp {
+	struct regmap *scu;
+};
+
+static int ast2600_ssp_prepare(struct rproc *rproc)
+{
+	struct ast2600_ssp *ssp = rproc->priv;
+	unsigned int ctrl, base;
+	int ret;
+
+	ret = regmap_read(ssp->scu, SSP_CTRL_REG, &ctrl);
+	if (ret) {
+		dev_err(&rproc->dev, "could not read SSP control: %pe\n", ERR_PTR(ret));
+		return ret;
+	}
+
+	ret = regmap_read(ssp->scu, SSP_MEM_BASE_REG, &base);
+	if (ret) {
+		dev_err(&rproc->dev, "could not read SSP DDR base: %pe\n", ERR_PTR(ret));
+		return ret;
+	}
+
+	if ((ctrl & SSP_CTRL_EN) || base)
+		return -EBUSY;
+
+	/*
+	 * The SCU reset state does not establish completion or cancellation
+	 * of outstanding DDR transactions. Refuse to overwrite the window
+	 * while that condition remains unknown.
+	 */
+	dev_err(&rproc->dev, "SSP DDR quiescence is unverified\n");
+	return -EOPNOTSUPP;
+}
+
+static int ast2600_ssp_load(struct rproc *rproc, const struct firmware *fw)
+{
+	return -EOPNOTSUPP;
+}
+
+static int ast2600_ssp_start(struct rproc *rproc)
+{
+	return -EOPNOTSUPP;
+}
+
+static const struct rproc_ops ast2600_ssp_ops = {
+	.prepare = ast2600_ssp_prepare,
+	.sanity_check = rproc_elf_sanity_check,
+	.get_boot_addr = rproc_elf_get_boot_addr,
+	.load = ast2600_ssp_load,
+	.start = ast2600_ssp_start,
+};
+
+static int ast2600_ssp_probe(struct platform_device *pdev)
+{
+	struct device *dev = &pdev->dev;
+	const char *firmware = "aspeed-ast2600-ssp.elf";
+	struct ast2600_ssp *ssp;
+	struct resource memory;
+	struct rproc *rproc;
+	int ret;
+	struct device_node *scu __free(device_node) =
+		of_parse_phandle(dev->of_node, "aspeed,scu", 0);
+	struct device_node *region __free(device_node) =
+		of_parse_phandle(dev->of_node, "memory-region", 0);
+
+	if (!scu || !of_device_is_available(scu) ||
+	    !of_device_is_compatible(scu, "aspeed,ast2600-scu"))
+		return dev_err_probe(dev, -EINVAL, "expected an AST2600 SCU phandle\n");
+
+	if (!region || !of_property_read_bool(region, "no-map") ||
+	    of_property_read_bool(region, "reusable"))
+		return dev_err_probe(dev, -EINVAL, "expected a dedicated no-map memory region\n");
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &memory);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not resolve SSP memory region\n");
+
+	/* The exclusive DDR limit must fit in a 32-bit SCU register. */
+	if (memory.end < memory.start || memory.end >= U32_MAX ||
+	    !IS_ALIGNED(memory.start, SZ_1M) || !IS_ALIGNED(memory.end + 1, SZ_1M) ||
+	    resource_size(&memory) > SZ_512M)
+		return dev_err_probe(dev, -EINVAL, "invalid SSP DDR window %pR\n", &memory);
+
+	if (of_property_present(dev->of_node, "firmware-name")) {
+		ret = rproc_of_parse_firmware(dev, 0, &firmware);
+		if (ret)
+			return dev_err_probe(dev, ret, "invalid firmware-name\n");
+	}
+
+	rproc = devm_rproc_alloc(dev, dev_name(dev), &ast2600_ssp_ops,
+				 firmware, sizeof(*ssp));
+	if (!rproc)
+		return -ENOMEM;
+
+	ssp = rproc->priv;
+	ssp->scu = syscon_regmap_lookup_by_phandle(dev->of_node, "aspeed,scu");
+	if (IS_ERR(ssp->scu))
+		return dev_err_probe(dev, PTR_ERR(ssp->scu), "could not resolve SSP SCU\n");
+
+	rproc->auto_boot = false;
+	rproc->recovery_disabled = true;
+	ret = devm_rproc_add(dev, rproc);
+	if (ret)
+		return dev_err_probe(dev, ret, "could not register SSP remoteproc\n");
+
+	return 0;
+}
+
+static const struct of_device_id ast2600_ssp_of_match[] = {
+	{ .compatible = "aspeed,ast2600-ssp" },
+	{}
+};
+MODULE_DEVICE_TABLE(of, ast2600_ssp_of_match);
+
+static struct platform_driver ast2600_ssp_driver = {
+	.probe = ast2600_ssp_probe,
+	.driver = {
+		.name = "aspeed-ast2600-ssp",
+		.of_match_table = ast2600_ssp_of_match,
+	},
+};
+module_platform_driver(ast2600_ssp_driver);
+
+MODULE_DESCRIPTION("ASPEED AST2600 SSP remoteproc driver");
+MODULE_LICENSE("GPL");
-- 
2.47.3

