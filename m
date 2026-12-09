Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843717;
	b=FMQED/j0fV9vRoWrSX1b11lYKVOLve7CNtseySwP8GTMpVBfHAf0bdTMNopm9fw0kH/7
	 mMH+IcxcWDu4r4ytay/xYyo8XsGQAmxCnBIYBwTSdm3DfffRJZFcLroKz4yb6DXYapd6P
	 CR8rGipm7oHjSEhJM1BdgUvYPFkMpSTNdk4ZsuUlVy23ZY+pKTzZONt9tVIc886mW7JGS
	 Kb4isgVg1OP03/3v+1a4ArYbgvhXB4DlLfQkqcD5GJ6HdpjoKoNuZngx2aGT6veN9PxJw
	 vZvGehQY9FPjxPJi+4Ea3FiLUEd6rwM6g39Qhg/DlUfmwr1TfSBo85ykkV/tYo8NUgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NsDRixjAiomZTkv8nWPZVntC5Px4iW3IArPUZv99uHo=;
	b=gTfVg88NQrXEaSuoIwlh+MKy4H0cC9gkQ7WkrO36qaaaxaj0AZy48jEP/8tV9agITjYn
	 3zD7ceqrQZ1zVqJJjuG2UpE9lEn/2uAnsKRYyCIiQPYH4GD2AltKvXcFIg/VjNVH1uBtR
	 h1ZR3si60NodavoOsT79V/J+ly6BpY6L//Bck8vzzU2pLgu4sTOoP7EohLlHlZtZSeP+z
	 LFyugTSCdqj3BnAp1ldkBHfbauz9BRYH/msl2uYf333+2sOVlUn0jpJ7kheSmW6LpMwPm
	 xtwQgJ5GzXKzH7dorIaFJ1zvFojHtnNCbQX+pL5PHSjaCNw74bbKpLRzmovVEzpVQ/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=QqMhv+sm;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012B7606A339
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:15:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012B7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=QqMhv+sm
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862a5b64755so684538a34.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:15:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796843716; x=1797448516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NsDRixjAiomZTkv8nWPZVntC5Px4iW3IArPUZv99uHo=;
        b=QqMhv+smkirjnUZ+n+g42yBVHERWGlzpwRyEv70Q0K+TpjVoFWdr9rolbXQvtL0+th
         J4lwzrhXZjjWE4XMujbh3ZhwS5SzV2CvPxyFqqTuTQCcarIS12GnAakNRuELKnczKfgt
         UBAbcAXJXMmhWMrtK3ZhmdFh2RR2Vvz6wGWp2ewFDyMjpr4/ETl2/OgqSX6CBIvTCt7w
         GBO7nBNydqMdmesGufOPmApPgT5TuzrKlhpYUVGf2Om3Hxzj4QiJgaFZz4+2szQ2oBf3
         smxmZ4XEBX/uhtByUUj0sFDZAg6OXsVDLqTIeFo3y5pPaTdbYSa5PTYsqMYd4Hv2/LxD
         i0Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843716; x=1797448516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NsDRixjAiomZTkv8nWPZVntC5Px4iW3IArPUZv99uHo=;
        b=cNIPSB54j7fzKy60X98N4VtmhBpKFKg0sJQS6Gr1YZDV1Y2ILMeZmD7oGxi7QKCRmh
         leiRHiz/lk0SEgpANdBqTo9ketph8eLfeKmrvgBUbZd0B8FfA+Qyc8OR7n5+7SJzpZvD
         MG+k3Bu1X38xPmh3Qk550VF4P+coV0H3lW+6fAZl9ulCK6DuTrqTu85EhfHUVcMKemU5
         J2xu7d60eUaVv5GZR2rCvWUtlcuv+3jUtEBCtwKGV/T11FJciWQMMoo6P2+qC3NSUtFG
         GBWem3mr2U4T3th+QsPBTNy/ijsZpOsUQwvzAYCT7beDG1KR++7CuwGSbuYdB92stO68
         xUhw==
X-Forwarded-Encrypted: i=1; AL+hErEX+cOXMgjC4ybavSMvP60ZL7E0sIgHzU7Jz6/kiuYD2t7yMQHRilBPd4gvswzZE/lDrBrvK6VN4uK8@vger.kernel.org
X-Gm-Message-State: APuU4Z+Hpw7C6wtTzcpMvfRzWEuqKQovUDP42cX9JXf28WGFjtTkJ5mk
	2kJ/KoanvHyT7wj9lUt95Rs5CZbLfKcRFMsyGoKevz2VW2SJmuabN1x3Z9X9E7rAV5M=
X-Gm-Gg: AZFdTZeICkMd6IMhDWW/xfNlMhafLE+riNX2tImaY6cie8Q/5Yl5b5iReSemQT+Ikt2
	kJTmwdZfCSgPi7m9y9RByfqSW9AaTFbUZLoA8e7BqH35cK8Tt4//svEbTNfyNCBSU6sFCXD27oy
	yfvVD15SAm70I4rq5t7IAaE467I3DSJNLw6yC7iMjIhQLvb6O9l11y2byXTojvL5ibvjXQKHJx+
	l9UdCU7NLYHneZIEU0Cn8HZ/lnnOpfe4yf+5lzz7CLctUjRumpweyGJE2lLi0rv8ONduPdSgwvf
	S35/dU7ZQX66oHmEtnXSwRBnIhGusUvJOKBE0fMKBCxzLFW+Xseaxfq5r6N2CQqUg2pK/gXpmKG
	72o53WPxJ6vk1fVp4q9+Wt4rVvrcXWhnsvB5A8AlQj8Dhf726j4h+b8m2kh/XeDMbiHuNc1dGmm
	0FeERIEH17EDv6zasZgm/bAuUnOsNY4FvrK/47YXZlcN72NnjwxtaK47hB/8B/mGOmICfDzxKtx
	ekoUI6WKmFh5dIexf7STI5yzTCkrLkBFvn3iQtszUZ3OICu6NQsCEWl9hRoQlZK+Cv1BoSZzI50
	ywca/U03JA1/5yKQoSKjgZflbrcyRZW+xn/W
X-Received: by 2002:a05:6830:2b0c:b0:862:c9e8:5776 with SMTP id 46e09a7af769-8643c35c530mr2679579a34.9.1796843715700;
        Wed, 09 Dec 2026 11:15:15 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d997c2dsm2838692a34.24.2026.12.09.11.15.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:15:15 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: bhelgaas@google.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Andrea della Porta <andrea.porta@suse.com>,
	Alexander Stein <alexander.stein@ew.tq-group.com>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v5 1/2] PCI: of: create a helper for building a ranges property
Date: Wed,  9 Dec 2026 13:15:04 -0600
Message-ID: <20261209191511.2042230-2-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209191511.2042230-1-elder@riscstar.com>
References: <20261209191511.2042230-1-elder@riscstar.com>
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

Move the bulk of what happens inside of_pci_prop_ranges() into
a helper function that builds up the value to be passed to
of_changeset_add_prop_u32_array().

This helper, of_pci_build_prop_ranges(), will be used in the next
commit to build the ranges property for a statically-defined PCI
endpoint devicetree node when it has a "pci-ep-bus" sub-node.

Tested-by: Andrea della Porta <andrea.porta@suse.com>
Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 drivers/pci/of_property.c | 126 +++++++++++++++++++++++++-------------
 1 file changed, 83 insertions(+), 43 deletions(-)

diff --git a/drivers/pci/of_property.c b/drivers/pci/of_property.c
index bc0827e73871f..b6495e41d6684 100644
--- a/drivers/pci/of_property.c
+++ b/drivers/pci/of_property.c
@@ -8,6 +8,10 @@
 #include <linux/of_irq.h>
 #include <linux/bitfield.h>
 #include <linux/bits.h>
+#include <linux/ioport.h>
+#include <linux/slab.h>
+#include <linux/wordpart.h>
+
 #include "pci.h"
 
 #define OF_PCI_ADDRESS_CELLS		3
@@ -104,60 +108,96 @@ static int of_pci_prop_bus_range(struct pci_dev *pdev,
 					       ARRAY_SIZE(bus_range));
 }
 
-static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
-			      struct device_node *np)
+/*
+ * Build a "ranges" property value that defines the mapping between
+ * child and parent PCI address space for each of the given PCI
+ * device's resources.
+ *
+ * Returns a dynamically allocated array of u32 devicetree cells, or
+ * a null pointer if allocation fails. The cell array is built as a
+ * of_pci_prop_ranges structure consisting of 8 32-bit cells in host
+ * byte order. It is suitable for use as the value of a PCI device
+ * node "ranges" property passed to of_changeset_add_prop_u32_array().
+ * The total number of cells in the array is returned in *count.
+ *
+ * Caller is responsible for ensuring the returned pointer gets freed.
+ */
+static u32 *of_pci_build_prop_ranges(struct pci_dev *pdev, u32 *count)
 {
-	struct of_pci_range_entry *rp;
+	bool bridge_device = pci_is_bridge(pdev);
+	struct of_pci_range_entry *entries;
+	struct of_pci_range_entry *ep;
+	u32 resource_count = 0;
 	struct resource *res;
-	int i, j, ret;
 	u32 flags, num;
-	u64 val64;
+	u32 first;
+	u32 i;
 
-	if (pci_is_bridge(pdev)) {
+	if (bridge_device) {
+		first = PCI_BRIDGE_RESOURCES;
 		num = PCI_BRIDGE_RESOURCE_NUM;
-		res = &pdev->resource[PCI_BRIDGE_RESOURCES];
 	} else {
+		first = PCI_STD_RESOURCES;
 		num = PCI_STD_NUM_BARS;
-		res = &pdev->resource[PCI_STD_RESOURCES];
 	}
 
-	rp = kzalloc_objs(*rp, num);
-	if (!rp)
+	/* First count how many resources will get a range property */
+	res = pci_resource_n(pdev, first);
+	for (i = 0; i < num; i++, res++)
+		if (resource_size(res) && !of_pci_get_addr_flags(res, &flags))
+			resource_count++;
+
+	entries = kzalloc_objs(*entries, resource_count);
+	if (!entries)
+		return NULL;
+
+	ep = entries;
+	res = pci_resource_n(pdev, first);
+	for (i = 0; i < num; i++, res++) {
+		u64 size = resource_size(res);
+
+		if (!size || of_pci_get_addr_flags(res, &flags))
+			continue;
+
+		/* Record the size in the range entry */
+		ep->size[0] = upper_32_bits(size);
+		ep->size[1] = lower_32_bits(size);
+
+		/* Record the parent bus address from the resource */
+		of_pci_set_address(pdev, ep->parent_addr,
+				   pci_bus_address(pdev, first + i),
+				   flags, false);
+
+		/*
+		 * For a bridge device, the child address matches the
+		 * parent address (including its flags cell). For an
+		 * endpoint device, the (flags) cell contains the BAR
+		 * number, and the two address cells are zero.
+		 */
+		if (bridge_device)
+			memcpy(ep->child_addr, ep->parent_addr,
+			       sizeof(ep->child_addr));
+		else
+			ep->child_addr[0] = i;
+
+		ep++;
+	}
+	*count = resource_count * sizeof(*ep) / sizeof(u32);
+
+	return (u32 *)entries;
+}
+
+static int of_pci_prop_ranges(struct pci_dev *pdev, struct of_changeset *ocs,
+			      struct device_node *np)
+{
+	u32 *value;
+	u32 count;
+
+	value = of_pci_build_prop_ranges(pdev, &count);
+	if (!value)
 		return -ENOMEM;
 
-	for (i = 0, j = 0; j < num; j++) {
-		if (!resource_size(&res[j]))
-			continue;
-
-		if (of_pci_get_addr_flags(&res[j], &flags))
-			continue;
-
-		val64 = pci_bus_address(pdev, &res[j] - pdev->resource);
-		of_pci_set_address(pdev, rp[i].parent_addr, val64, flags,
-				   false);
-		if (pci_is_bridge(pdev)) {
-			memcpy(rp[i].child_addr, rp[i].parent_addr,
-			       sizeof(rp[i].child_addr));
-		} else {
-			/*
-			 * For endpoint device, the lower 64-bits of child
-			 * address is always zero.
-			 */
-			rp[i].child_addr[0] = j;
-		}
-
-		val64 = resource_size(&res[j]);
-		rp[i].size[0] = upper_32_bits(val64);
-		rp[i].size[1] = lower_32_bits(val64);
-
-		i++;
-	}
-
-	ret = of_changeset_add_prop_u32_array(ocs, np, "ranges", (u32 *)rp,
-					      i * sizeof(*rp) / sizeof(u32));
-	kfree(rp);
-
-	return ret;
+	return of_changeset_add_prop_u32_array(ocs, np, "ranges", value, count);
 }
 
 static int of_pci_prop_reg(struct pci_dev *pdev, struct of_changeset *ocs,
-- 
2.53.0

