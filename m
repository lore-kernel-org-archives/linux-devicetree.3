Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645432;
	b=BZrn+JZtESTdyXEFSI6QXwc+aISdfbeEXFCjLfuF0nyafCSX3sR4idzzmtudtrciCoj1
	 vc2e8V3XbU2vdDJdufh/z9ui9AktqgIDT3hjJCApKzG6DSFdHJBY3Eh/OwlzJPlYMGu4a
	 ZDb8j1HDlfkZCoTPvZcQc8XJgIv0PlZP0F2erMqys3tqrEoiU5lJpM67yvl0IqZimaB/c
	 NP3g+s+pGm1dg82RPJNrf8EeLL1kJaFTLlFCCkkPcJnwR4rCgMHQu/gs8Cnl8ghJWwE1B
	 PQRsJCtMFPwaN/KaRewY0ErzzxbY4U07CgEGNqzM7fgnclv49KeUkC8rc0netcw4sFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645432;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=His/WbEvht1icfSI+8Mz6WBP0FHhbvRzjFHrRuzarPc=;
	b=hy3ZcL4/3v5XQ8Rz5T3U/jv74zLKLrMCHzGaJ8j0oENSaCFBi8jl/jOeZ230bZaUDCjR
	 2e8o+4albwEldYMTOoHjR5GU3WOUaqq48EPLtmOnSIPtjClSA8qGWi/Jx2sUtM7C5DDb0
	 6AbzUIbSWJjB97tHqlklNloDGsgyNWaEUHhWPwo143b6k8qFsMvANWWqBBEoKy86Yimmm
	 xJyOp0T9fJNqMjaPPPFhX63zBZxL5t8BKXEK3N+Hc7kE5vNQlHfNVGDp7HFMiOOCLRI7e
	 pR85tWXHV3w5Sz8HVGOfww6OeDdeQwNDhd5TZqAa9yVTfWcadEZsUiL/kD+8u7Nxt+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBbPnrSR;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB137606A31F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 12:10:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB137606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jBbPnrSR
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38431138772so4614426eec.1
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 04:10:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796645431; x=1797250231; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=His/WbEvht1icfSI+8Mz6WBP0FHhbvRzjFHrRuzarPc=;
        b=jBbPnrSRT6T4WBGtECo5FaGUYQh6dbFCV9D4hnZov5MtucIQEZtWAVzAu+Tk7fsFqP
         rbJBJMDuT9Tz2F+ZHF6Dqvow1yTzvpjgVszbpeC3+5pepExci4F5d2hGC62li6D/9iER
         yE78F1vYQmUHBNeM4ZVub6cVk9Yl6dfNjGB68torJ+TQSmuI7h8d3JLkGQ3dY+HKXYe+
         i5V74HuGOODH4IciTzPAfKx7sScXl1YrBvxDe5dbxo5O45LcP4i1Ij2ZpTC8jv13jwAC
         hs8nsH3uCxYE2sV9ss4oJxbBxmrb4yXfBMZ22C/CGSurXs1iJnI7IJVNVysbZsK43yvF
         X0Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645431; x=1797250231;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=His/WbEvht1icfSI+8Mz6WBP0FHhbvRzjFHrRuzarPc=;
        b=BbqQqn73Y4QyZtwpvXgOMdyQJxeVbshdDIJtHP3miNBdwyK6OHxnNcImjxYN8P7R3K
         8//qFM/NUX6N98gfapzObINFRIq2FEqdQcLgHi0CVUZfqoy/CYMVNO1D2IXUqRUDgL3k
         09geDZ5tPTkwO2nZU0DPqfSOZW69hJMw7BBQI47qnRMwia0hseqnlHzzA5wAvqt4hlWM
         rtaa1rVOGmU6r/Er4pfscRSU8lUWFg9cj57KpCUzQU8tdmwmD0StEiRyxwy85eU5GAeM
         bHWOV7IwqOursCT/xZBz9+bnI0ULjmmxYBZzOsFvUhie6OV4UBUVAT/VguOvFhyqKXDI
         ssxw==
X-Forwarded-Encrypted: i=1; AL+hErHMs0NRnFa5cNSsGqBhlbut8XHzxAgT3dBEbqmmqMJAahXRrxBxlxi7upWOkBFv6eSP5nHJlhZhMMrF@vger.kernel.org
X-Gm-Message-State: AB4q+uHg8j3w9ibvE5kt6H9hrgTry911NKDviqYarloLc51GJDdkePnA
	MiBgMOuybUdx1+97NZwC8WT/2NcQ3HjoyzNx9Q3zwVKEUqQq1Ok3MBPb
X-Gm-Gg: AZFdTZdTakE0HCke11T9ziChjV2jD2od/P41mgRDySsHLZqDLfiOqg57dSsjxeUjO2z
	GAzRrG600aEgthMdOSyk23xTFthl743H5KsslkkLQ7YCzGj4wajcfmIznTacScSbzQ3se8ePkCe
	gcOKAadZ9SvM67RmDb+B8I/I+3sNj18XyrLN7msw8ePvrNvsk493oJhi81Z7Vs+w9HpZwMyPI7s
	U+0+U1aMuAJLvVasWz0Kyn88NXbW1SZ9nwjTvgHfB8UgOf4kUQHH4gq1TI+Q8nOOmGvyRC0Khxo
	ERCEmAjTMWPgtVGHz8e8RXA2SPBeCgHrXM9n+tVcZX28O5/yNMxdWAuLtsvysc5TJpHMv9bsRL3
	olL4QFP+c++niiGEPTymjz+u59aVyi6IQwGnw7Mq8CgyuQNjPlknLNei+ONTe0f2UwuSCiiMr0a
	7NS+saVlJvqyrudkGmvB/urTz/aP6H+ERe+V8cjlqSqynPzcRBFQEIhWtpA0OVkelh7lqgidM49
	va/YPXXWEgzYS/aETPctxGPIs+M7eBV3baMamaGKVrYY1F0Kb36evmkWA3BtNe39oAluQxBKi1N
	B5lWuRehOFg=
X-Received: by 2002:a05:693c:2113:b0:386:a193:9afa with SMTP id 5a478bee46e88-387521540f3mr10510934eec.11.1796645430661;
        Mon, 07 Dec 2026 04:10:30 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e1c55sm38093781eec.16.2026.12.07.04.10.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:10:30 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: lorenzo@kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com,
	Chris Scott <gilroyscott1970@gmail.com>
Subject: [PATCH net-next 2/3] net: airoha: npu: attach a coherent pool in the NPU window
Date: Mon,  7 Dec 2026 22:09:54 +1000
Message-ID: <20261207120955.88611-3-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207120955.88611-1-gilroyscott1970@gmail.com>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com>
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

The EN7581 NPU can only address host DRAM at 0x80000000-0xbfffffff;
higher addresses alias the lower 1 GiB. The coherent buffers allocated
on the NPU device are all shared with the NPU: since mt76 uses the NPU
device as dma_dev, these are the NPU TX/RX descriptor rings, the HW-RRO
ba_bitmap/addr_elem/msdu_pg/session buffers and the NPU TXD buffers.
On a 2 GiB board nothing keeps them below 0xc0000000; they normally
land there only because of early-boot allocation order. With low DRAM
reserved away on W1700K the SoC hangs right after mt7996 firmware load.

If the NPU node has an optional "dma" reserved-memory region, attach it
as the device coherent pool so all of these come from the window. The
next patch moves the mailbox buffers to coherent memory as well.

Unlike a restricted-dma-pool this leaves streaming mappings alone.
Packet buffers are passed through to the WiFi DMA engine: on W1700K
with 96% of TX skbs and ~20% of RX page_pool buffers above 0xc0000000,
host-path traffic and sha256 file round-trips stay intact, at the same
throughput as without a pool, whereas a restricted-dma-pool (swiotlb
bouncing) costs ~22% of host-path TX.

A device coherent pool has no fallback once full; mt76 and the mailbox
use ~10.7 MiB with MT7996, so the DT region should be 16 MiB.

This patch was written with the help of Claude (Anthropic, claude-
opus-5-5).

Link: https://lore.kernel.org/r/atCRsquzA1UxSpCc@mediatek.com
Tested-by: Daniel Pawlik <pawlik.dan@gmail.com>
Signed-off-by: Chris Scott <gilroyscott1970@gmail.com>
---
 drivers/net/ethernet/airoha/airoha_npu.c | 27 +++++++++++++++++++++++-
 1 file changed, 26 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/airoha/airoha_npu.c b/drivers/net/ethernet/airoha/airoha_npu.c
index edec6b1118..00f4e30550 100644
--- a/drivers/net/ethernet/airoha/airoha_npu.c
+++ b/drivers/net/ethernet/airoha/airoha_npu.c
@@ -693,6 +693,31 @@ static const struct regmap_config regmap_config = {
 	.disable_locking	= true,
 };
 
+static void airoha_npu_rmem_release(void *data)
+{
+	of_reserved_mem_device_release(data);
+}
+
+static int airoha_npu_reserve_mem_region(struct device *dev,
+					 struct resource *res)
+{
+	int err;
+
+	err = of_reserved_mem_region_to_resource(dev->of_node, 0, res);
+	if (err)
+		return err;
+
+	if (of_property_match_string(dev->of_node, "memory-region-names",
+				     "dma") < 0)
+		return 0;
+
+	err = of_reserved_mem_device_init_by_name(dev, dev->of_node, "dma");
+	if (err)
+		return err;
+
+	return devm_add_action_or_reset(dev, airoha_npu_rmem_release, dev);
+}
+
 static int airoha_npu_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -729,7 +754,7 @@ static int airoha_npu_probe(struct platform_device *pdev)
 	if (IS_ERR(npu->regmap))
 		return PTR_ERR(npu->regmap);
 
-	err = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
+	err = airoha_npu_reserve_mem_region(dev, &res);
 	if (err)
 		return err;
 
-- 
2.53.0

