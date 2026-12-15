Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374358;
	b=2B3q/KVKcZTUJaaYgIP7dN+2Mhkr5mnyF95LTXRJ7cFr43O01nm3D9n4iQyOTlYb6pmk
	 Ae1oXKbmkENSxOWmygY0STooJQjmY73dbblNK/xkbuDbeHCIXFKQNWjCWLrB1rKw3bbjz
	 13tLAZQqTJRYrY+XTXcDKiv/0f+7pihjJaaKkzOQBG+D6hf1XumVLD5i7G83oeWfoFeFh
	 jj28mZYVB546s6ZNwiqAAnVBYauGIxw1i35J0fSEjABE9SRkORlnGz8K2TICU4i3xGyOS
	 iTZSS+negkibMReAQLS0zI3ljxCY2eWbeoIRTmQqyBRESsfLmbImRduWYGfIjwTjOQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M2loynj6BsKB2/ykKzWeu2wcWD9YPDqtnMa+18Wjntk=;
	b=dfdduMi+FUf+BXOLeqOmjiBiF4WnSR/YkpJDKma5KRiOxTRI9MXSLGArgaRr30Td+KBH
	 aMVmkBMu1On9x/xpA0IIaf/xNCl+tw+/Z8+q3TpFOLPbxk7E21td7jyl2+Vt1peJTJuBA
	 ydyptKqYR9o6Hx2ib06jILLtcUfmLLggduiygA9cP0Lj6mk2FkZmbNIX3jL3Llakii9kY
	 1nMwRoZ50uC+1W2XCNJm8KJx0UJzCbpGsaypgsB/UrvVWotOQwngzjRvRCxfgxcaq/E9+
	 Hx6uFLqLa0GEKCEQ87Fbn65cCLVZFcAuggfveryMjXkFka81Y16S9UKZGc1ZDR5QNVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ka9gGOq9;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E3F606A693
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E3F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ka9gGOq9
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-491846221ffso943761f8f.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374356; x=1797979156; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M2loynj6BsKB2/ykKzWeu2wcWD9YPDqtnMa+18Wjntk=;
        b=ka9gGOq9QcADnCVQPhuTijHDJ0VHLV4MwI4DKyKxv7UYKSjnoCR15pd0NWyWhN+SIz
         G0j+N+S8Yz4qu3SwCsZMawkCTPExvFsENOOjK0aejNxUD6ilAKwUZPLUiPyQ6T1w764M
         4XGFE0YA8fgw3Ep5UfbJ7EvmXZVT9AhWPDNYQM80kF0PsNxL2HAAD1kVVyFE4FnnpkLM
         rrh1vgkt2kjTbmxzgt7KM26QntHfv8/AXeQBzs0fHvHiWp743Ok8DZLI9ZJYllDN/Flh
         QeHGOEduHdPMkrtMEy29mqIwmHL296Yi9k0JEEsI41ZuMdpx2ZG5WSUh/PsFvr2ET/Es
         3C8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374356; x=1797979156;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M2loynj6BsKB2/ykKzWeu2wcWD9YPDqtnMa+18Wjntk=;
        b=XKhvGPICu7xmQX2LiTViSl9hgySMsnZLkz8G3nA5OZVHkD9pyagkm/SyAvLCFdXgDV
         Iz1T2QnNr3ohR3QsFY+6LgoZRwBMv8BK0TCncM04lul908SVolmdMDPn2gV2m8tts9Ws
         +cYK9ymBt7ikctD7k64uU8cN8dgXTSDlvDvUZ9QV91sgOx7DhJoxbCeuWCsc8gvKC99y
         0tZety8CrRwmtl1VhmHWNgA/vOBFnP80ZN9HcCWNy1693HzMDr1X0LPJQLfuVCbQyilR
         rKeUb2WWlovmJvsa1E7y2qFyupe8+sVNx65sLRRU2jOCUKUrb4cHVu3tdhcn1REM4wA9
         8AlQ==
X-Forwarded-Encrypted: i=1; AL+hErGyIjxBhTlLa9Ldnsyuc5rxaS6NEXZtptfK9uWrgXCm23edLRJXJ5atvjKgGhvEjIEHBr+fUE84xkWr@vger.kernel.org
X-Gm-Message-State: AB4q+uFDd+PBn3vnzp77NK17LPBQyOZo7/mA+b39hLjAiSTsuOhQM5eF
	BTKR3RuLCZgF9J9dWHnq1WamLq+dsX/2wdc7cxTrxDsGSuwYANOSy/bR
X-Gm-Gg: AZFdTZdhMzusUwWHzaKDwU/fcMUGZZHDb6Ucf4AYUAYU7t1jWvK0VXWsJtdabDYZia3
	86nyWJPjdGo30uXPjDGiTxJY6Y1aW48xq3IVmoSRFs1xdzCYdQ0sanP3HG4/zNJixpmYJSwluKc
	C9ksXs5QFWDf5OwAlYjufVEDXj9gWuberCHNyLHAmxeSrMxhlvQiKey7nRnijxvgCnlc0G71D+a
	jxOwyYACdmh75E5hHonQ5CrS37bcAFHuL+4vR+714a6zXfHk5/DOIW2SmRJIMjlY/SZ1wmGWTvm
	dKY3+67EFR7kr4mH4B1KsP6DMw49LlYYXamaPhwfGA02xUEF20y0Epyylgq0b9pXhcTZd4WDGNv
	UboEyWHc/vAq9zsaqnJ/4JKbaC59wYL5PCYB4nkboshyyrSHTe5wCE7SidAZobyes47Q7RNRNI6
	dyrRZ6ZmQX3WgLRhKWds/0KByXmGI2fy0X5A7jS7t82P7qS/HT3WEL7VeblyPi9E5wqeLb2rHXk
	EuyE9hAgrIpnEHFZ4NGVgfH54ag9EFF7UXQXl7yZ4gI1mVVzxxkE8DPfXdkQbvhsY+RqwPRjBRn
	pJjgo0pxgYipPiuzM+V1/XzanDhfZtdK7upmINC1VpXXNKw3
X-Received: by 2002:a05:6000:240a:b0:487:27f9:844 with SMTP id ffacd0b85a97d-4ea5d283609mr1304279f8f.57.1797374356338;
        Tue, 15 Dec 2026 14:39:16 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c8e78cbsm1392834f8f.55.2026.12.15.14.39.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:16 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 04/10] bcma: Translate core addresses through the bus ranges
Date: Tue, 15 Dec 2026 23:39:01 +0100
Message-ID: <20261215223908.177979-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

On the BCM47622 WLAN bus the enumeration ROM gives addresses of the
internal bus (0x84000000), but the CPU sees the slice at 0x85000000 or
0x86000000. Read the first ranges entry for this bus and translate the
ROM, core and wrapper addresses before they are mapped. A core outside
of the window is skipped.

Other buses are not changed. Northstar also has ranges, but there the
ROM already gives CPU addresses.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/host_soc.c   | 36 ++++++++++++++++++++++++++++++
 drivers/bcma/main.c       |  7 +++++-
 drivers/bcma/scan.c       | 47 +++++++++++++++++++++++++++++++++++++++
 include/linux/bcma/bcma.h |  7 ++++++
 4 files changed, 96 insertions(+), 1 deletion(-)

diff --git a/drivers/bcma/host_soc.c b/drivers/bcma/host_soc.c
index c2562f177331..bfa533305588 100644
--- a/drivers/bcma/host_soc.c
+++ b/drivers/bcma/host_soc.c
@@ -205,6 +205,34 @@ int __init bcma_host_soc_init(struct bcma_soc *soc)
 }
 
 #ifdef CONFIG_OF
+static int bcma_host_soc_parse_ranges(struct bcma_bus *bus,
+				      struct device_node *np)
+{
+	struct of_range_parser parser;
+	struct of_range range;
+	int err;
+
+	err = of_range_parser_init(&parser, np);
+	if (err)
+		return err;
+
+	/* Only the first entry maps the bus window */
+	if (!of_pci_range_parser_one(&parser, &range))
+		return -EINVAL;
+
+	if (range.cpu_addr == OF_BAD_ADDR || !range.cpu_addr ||
+	    range.cpu_addr > U32_MAX || range.bus_addr > U32_MAX ||
+	    range.size < BCMA_CORE_SIZE || range.size > U32_MAX ||
+	    range.cpu_addr + range.size - 1 > U32_MAX)
+		return -EINVAL;
+
+	bus->range_bus = range.bus_addr;
+	bus->range_cpu = range.cpu_addr;
+	bus->range_size = range.size;
+
+	return 0;
+}
+
 static int bcma_host_soc_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -233,6 +261,14 @@ static int bcma_host_soc_probe(struct platform_device *pdev)
 	if (data)
 		bus->embedded_wlan = data->embedded_wlan;
 
+	if (bus->embedded_wlan) {
+		err = bcma_host_soc_parse_ranges(bus, np);
+		if (err) {
+			dev_err(dev, "invalid ranges: %d\n", err);
+			goto err_unmap_mmio;
+		}
+	}
+
 	/* Initialize struct, detect chip */
 	bcma_init_bus(bus);
 
diff --git a/drivers/bcma/main.c b/drivers/bcma/main.c
index 4b35604260b7..98a3a01762ae 100644
--- a/drivers/bcma/main.c
+++ b/drivers/bcma/main.c
@@ -161,7 +161,9 @@ static int bcma_of_irq_parse(struct device *parent,
 			     struct bcma_device *core,
 			     struct of_phandle_args *out_irq, int num)
 {
+	struct bcma_bus *bus = core->bus;
 	__be32 laddr[1];
+	u32 addr = core->addr;
 	int rc;
 
 	if (core->dev.of_node) {
@@ -174,7 +176,10 @@ static int bcma_of_irq_parse(struct device *parent,
 	out_irq->args_count = 1;
 	out_irq->args[0] = num;
 
-	laddr[0] = cpu_to_be32(core->addr);
+	/* interrupt-map uses the bus address, like ranges */
+	if (bus->range_size)
+		addr = addr - bus->range_cpu + bus->range_bus;
+	laddr[0] = cpu_to_be32(addr);
 	return of_irq_parse_raw(laddr, out_irq);
 }
 
diff --git a/drivers/bcma/scan.c b/drivers/bcma/scan.c
index 84742408a59c..5bbc70dbdc47 100644
--- a/drivers/bcma/scan.c
+++ b/drivers/bcma/scan.c
@@ -153,6 +153,43 @@ static void bcma_scan_switch_core(struct bcma_bus *bus, u32 addr)
 				       addr);
 }
 
+/* Returns the CPU address, or 0 if addr is outside the bus window */
+static u32 bcma_scan_xlate(struct bcma_bus *bus, u32 addr)
+{
+	if (!bus->range_size)
+		return addr;
+	if (addr < bus->range_bus ||
+	    addr - bus->range_bus > bus->range_size - BCMA_CORE_SIZE)
+		return 0;
+	return addr - bus->range_bus + bus->range_cpu;
+}
+
+static int bcma_scan_xlate_core(struct bcma_bus *bus, struct bcma_device *core)
+{
+	int i;
+
+	core->addr = bcma_scan_xlate(bus, core->addr);
+	if (!core->addr)
+		goto out;
+
+	/* Extra slave ports outside the window are not used, just drop them */
+	for (i = 0; i < ARRAY_SIZE(core->addr_s); i++)
+		if (core->addr_s[i])
+			core->addr_s[i] = bcma_scan_xlate(bus, core->addr_s[i]);
+
+	if (core->wrap) {
+		core->wrap = bcma_scan_xlate(bus, core->wrap);
+		if (!core->wrap)
+			goto out;
+	}
+
+	return 0;
+out:
+	bcma_warn(bus, "Core 0x%03X is outside of the bus window, skipping\n",
+		  core->id.id);
+	return -ENXIO;
+}
+
 static u32 bcma_erom_get_ent(struct bcma_bus *bus, u32 __iomem **eromptr)
 {
 	u32 ent = readl(*eromptr);
@@ -419,6 +456,11 @@ static int bcma_get_next_core(struct bcma_bus *bus, u32 __iomem **eromptr,
 		}
 	}
 	if (bus->hosttype == BCMA_HOSTTYPE_SOC) {
+		int err = bcma_scan_xlate_core(bus, core);
+
+		if (err)
+			return err;
+
 		core->io_addr = ioremap(core->addr, BCMA_CORE_SIZE);
 		if (!core->io_addr)
 			return -ENOMEM;
@@ -466,6 +508,11 @@ int bcma_bus_scan(struct bcma_bus *bus)
 
 	erombase = bcma_scan_read32(bus, BCMA_CC_EROM);
 	if (bus->hosttype == BCMA_HOSTTYPE_SOC) {
+		if (!erombase)
+			return -EINVAL;
+		erombase = bcma_scan_xlate(bus, erombase);
+		if (!erombase)
+			return -EINVAL;
 		eromptr = ioremap(erombase, BCMA_CORE_SIZE);
 		if (!eromptr)
 			return -ENOMEM;
diff --git a/include/linux/bcma/bcma.h b/include/linux/bcma/bcma.h
index f71e96b53121..b7e79176dd3b 100644
--- a/include/linux/bcma/bcma.h
+++ b/include/linux/bcma/bcma.h
@@ -348,6 +348,13 @@ struct bcma_bus {
 	 */
 	bool embedded_wlan;
 
+	/* BCMA_HOSTTYPE_SOC only: window to map EROM addresses to CPU
+	 * addresses, unused if range_size is 0.
+	 */
+	u32 range_bus;
+	u32 range_cpu;
+	u32 range_size;
+
 	struct bcma_chipinfo chipinfo;
 
 	struct bcma_boardinfo boardinfo;
-- 
2.56.1

