Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761922;
	b=jbzoRgoYe5n6fiN36HLz/lUUp+QdTSvmmPeNj9MLpHQXedtN5ot8F075mPlEBs7BHTPE
	 eEKbgZG71qfUZEBc5DIuDcWj+KMq6/U+ccD4U6F9TMPBZzUki0cQ7emshrRKvAJzK0Eky
	 P644HgjBIcQluz3+MXB9Cga3R5HE5xWTH1K0M2LHNw2I0tgyVDf/g/WvluNi6EVSebRAC
	 j4NMadjRXRNyP/wOH4kt3bVytpntMoKWcb0W+rWuIXlbbo+xT/h9EVTtqqKHnaaRKThR3
	 A0gGOLfdUaizdsNhJp8J6wiKZOnYx2bjqWKFBCCJmLhMXRhh57Ejc+UAi9YKzpHqtZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761922;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AfKeBQLFk+qDq3IOZE1Wuf0xJd/oL4W6ZpLwJDOexTE=;
	b=AXZ/n0NjrnEWe+Lyprsod3kj4PM4eN7JsvRavcnqjku4wWSFMacUEL5e3JV3H9K/Idrv
	 ld1w24Kn6W9a/4oVZgLfYnmWlXgtiHLSGBphCDLxlWhEEKVCQRJRkxpuSfE0G+8OAtAY2
	 9XqGxjeMkyoyVArptCDCrcQe2bNGZVu0oKJKr/Y+/bm1vSt57m1w2/YAbJQ3vyXLl2ZBk
	 pbesg6RxR3aBDQe9G54uWEV92rdujMC10uElrAG6fqAh6J1L2EqZN9lkpOaFGmzmftpkM
	 Q5Gs7ObMgWbVB75/tzVb9TyJdkCBaMkqVfRQ/eYXTXgn9kLL5Umrwi86h3TxuZKK7PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=h9ygw1o3;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19B58606A31A;
	Sun, 20 Dec 2026 10:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19B58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=h9ygw1o3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797761913; bh=AfKeBQLFk+qDq3IOZE1Wuf0xJd/oL4W6ZpLwJDOexTE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9ygw1o3Xa7idXtoWs1LQSHT920qcZN+qNFh6D1TStnR5xZvz30Um2waAnxxZlQez
	 zh/WKsrRMNDpnjWdMLdwLh6/eYV8sp640BU6B/muOZR6ZT5KsPbsVXtjFikew00hWX
	 CE3RI4DFNi0CrCUrlOakW7oGn7cKApJhEmT6kaY8=
Received: from MYJGMC.localdomain ([180.165.34.178])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 49F1C21D; Sun, 20 Dec 2026 18:18:31 +0800
X-QQ-mid: xmsmtpt1797761911t77phv93h
Message-ID: <tencent_FA67B92F98520FA67F5F5FD2EC00D1543509@qq.com>
X-QQ-XMAILINFO: N/WmRbclY25G28RyA920MLUds5vFzVcK5H82Yyu/L2tJd3BblwExjtVYkfgrJ4
	 iIyqM6mjXEJhCb9J0yx1i5DcStIlsU42tf9z/UGfmizS63rtQp4Ej4G6QgiuqTxm24h6HaimHA5p
	 nF8RVsxW5qrwmQgLRzhYbp3mGSh05nzE/P01Tj//geCPldHxRFuwk+u86GKUuBeWKn0/uS7EpnbF
	 7lYSr69iH3JDV+9QfOjaHZJDcRZ3Q9DPa/c4+XXfORgE3jhyPK68pQ5nAmYtYZvDvM3EL/YHf0c/
	 CN/o9ij2ZDHtq/g08LhqfQkUjJajKf+ixYDkmTLLD04tdEQhbWyuH06EDwoa8zaNmolTyQ0AS5/Z
	 w0NLgal2ox2tt3jVOJ9aA5JQOJJIkpxbH/tbCYldB3KrDvufkTBAENbpYONn3h2T1Wchh+OusEPl
	 JjnkZ+CbuHSBTjJjlLDVtFvga2395i1LX4q+3PCnWgQV/wUkbpqEF8AAUAGxw7p0ePhmTGPOzUZp
	 d5mRbvpHfzEEIDBuMOGaYbkYdR5Vt7YWLCes8/Miiup9O2nhGhrqbkUAgYnjdiBvkSatV43a96r7
	 Jd0TRM7CxRTXO8iDZoK3VSYZGpTFYvm7Fj1lG/D8nu1og4xufSbhD+f7zj1ZIlwo4dbydQbffrQV
	 u6xswQa/hEocIYQMmgaSQoOjV87cvFzN00Wi6qC9JMkb9h+f/vB30g6YMJgtPVatIWVblZysI/kv
	 F3QwPNOiQV8fJ14vpdzbfmjYeDmuzhDUIAA0Dmlbz6+J6WEnc932nFvrGf+UWUSPrWnOIn7oqPm1
	 3s/8bWZoV0mKJz45Zy9OoeYp8P2bzQXH6iIwC42wu7PcdHCy8WsjFp3BPZioWW+RAtC05YBjP+8G
	 mj0Yu41S4rzG4IloDWOXuzbxcuncxrfWhBlYioamNSN06zmcrP3KrdTmpJa1/FFxc8pCBBeSyeii
	 wRGeRpElf+q3ZXLTNpyLQOBYxG4ZCecAn1V/qX5VpJjAe8dKzaIdlrHp+aCyVWkjmOLLf9Hs+yhI
	 yv4tuEM1KOpYbJDuPOPbSalRcCt7Fluip+RtfrxtiasQ62xT3a8tnoOAFkDVdUQ+X8F5OlLTzQn5
	 0RA5evKHjNc72TrbQ0DhekzReztDvJQFa6Zkud
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Pengji Li <wjjsn@qq.com>
To: linux-wireless@vger.kernel.org
Cc: Pengji Li <wjjsn@qq.com>,
	pkshih@realtek.com,
	johannes@sipsolutions.net,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Subject: [PATCH wireless-next v2 1/3] dt-bindings: net: wireless: Add Realtek RTL8852A PCIe devices
Date: Sun, 20 Dec 2026 18:18:29 +0800
X-OQ-MSGID: <20261220101829.347004-1-wjjsn@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>
References: <tencent_A65A405ED59C59E58BA9D4BAE98857D3B407@qq.com>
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

The RTL8832AR and RTL8192XAR on the TCL T20 Pro both identify as PCI
10ec:8852. Only one band is wired on each radio. Describe the PCI
function and the common ieee80211-freq-limit property so boards can
specify the frequencies supported by each RF path.

Signed-off-by: Pengji Li <wjjsn@qq.com>
---
 .../net/wireless/realtek,rtl8852a-pci.yaml    | 47 +++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/wireless/realtek,rtl8852a-pci.yaml

diff --git a/Documentation/devicetree/bindings/net/wireless/realtek,rtl8852a-pci.yaml b/Documentation/devicetree/bindings/net/wireless/realtek,rtl8852a-pci.yaml
new file mode 100644
index 000000000..3c9c2f0df
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/wireless/realtek,rtl8852a-pci.yaml
@@ -0,0 +1,47 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/wireless/realtek,rtl8852a-pci.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Realtek PCIe wireless controllers with device ID 0x8852
+
+description: |
+  Realtek PCIe wireless controllers with vendor ID 0x10ec and device ID
+  0x8852. This PCI identity is also used by the RTL8192XAR and RTL8832AR
+  devices found on the TCL T20 Pro.
+
+maintainers:
+  - wjjsn <wjjsn@qq.com>
+
+allOf:
+  - $ref: /schemas/pci/pci-device.yaml#
+
+properties:
+  compatible:
+    const: pci10ec,8852
+
+  reg:
+    maxItems: 1
+
+  ieee80211-freq-limit:
+    $ref: ieee80211.yaml#/properties/ieee80211-freq-limit
+
+required:
+  - compatible
+  - reg
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    pcie {
+        #address-cells = <3>;
+        #size-cells = <2>;
+
+        wifi@1,0 {
+            compatible = "pci10ec,8852";
+            reg = <0x800 0 0 0 0>;
+            ieee80211-freq-limit = <4900000 5925000>;
+        };
+    };
-- 
2.56.1

