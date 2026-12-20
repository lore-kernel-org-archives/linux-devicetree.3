Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.236
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797741237;
	b=YKvq7ixXMZA87w+hGsQ11r0lnDNkOW1n8//bnwrIZrhF+2ptl46fw02d4L34pP/vYswi
	 y3hd+oitX3WNP7f5ywL3HTd93wY1/1keGZ/kpygBTyR4tUTl9VLSRvEl81t71DRcPRegY
	 zvCNnrpG9Zto4ipJz/GhK5jWbpmzo0Yez9luJ9fmGVoOwUL5GOPuRGLO1vU9syJM2ebuD
	 gVWrasD88QrmD0ZhWQiIpsc5uRBT+hX372ti31XFANTdZfbU1u0jRRtiq1zRf06ErGGoy
	 VDBD6kkm5jSeW4Hp8vrqPHf3aqBN1mHLdb23n388O2tnoO3WO3FtKDbUv+Ws9fFcnEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797741237;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wHfBYVuWJP3nXBmJDKrJ88dwj4UwEDOM1nDgfcMPVoY=;
	b=RiT80+eDmhF7UcRMWTFbKgvzGEn0kN54dOhcH6Bj2MiBUPAS9Jor60NbMAkE412OyFnv
	 aswZVBs+ytcbjY9khSdrf653bOAyUho9CRRGdk3woOfxE0T+77srPNQ4oT7FFJ4VhPAgi
	 6pA2PXFe8ze8xPcHg0FGdXkPRf4BLIV01VVIMEMfutnQsD9TjGs0TISilzDTVQAK+bV7v
	 x/jg1bwe5PKfRHcqQ7Eo8Cd+zAn703lguCOjEIaa6ZDK8WhSgbIvIcDLjhv4aI0BxlFwq
	 MEcE0GW7t+KiDdAKC/8EXRy8X1zeeEjo3obn6uimVQJ+rTsCujc4lse/gcG4jLM4Shw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=St2fsyOF;
	arc=none smtp.remote-ip=203.205.221.236
Received: from out203-205-221-236.mail.qq.com (out203-205-221-236.mail.qq.com [203.205.221.236])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228D5606A333;
	Sun, 20 Dec 2026 04:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 228D5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=St2fsyOF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797741228; bh=wHfBYVuWJP3nXBmJDKrJ88dwj4UwEDOM1nDgfcMPVoY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=St2fsyOF1VXF5fniDoFron/XqDzNw6raAjIoLrsaYnIPl27inkyocQ9y35JTRdmzg
	 MjTh8b5p8bh2P68Z2xD9BRPwNE302KWI2iOGvODhI2ojtDHrFwj/fELvzJJgbvc65c
	 2Ue2w/fUJZG4McrQBDMdZ+az0KmQForqNfoXqokE=
Received: from MYJGMC.localdomain ([180.165.34.178])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id 86301079; Sun, 20 Dec 2026 12:33:35 +0800
X-QQ-mid: xmsmtpt1797741216t2jdssslg
Message-ID: <tencent_C2FDB5264D08F0539574D6EC8221F56C1A05@qq.com>
X-QQ-XMAILINFO: MDbayGdXPuoeTHdICOAmc4STBpudd3P4sAP6r/3kDEGAUJMLQGi9/yMVld/9bA
	 mAKlLHhOCw3ffOUahyPUWpeA9xI02swEdjIMvf22Bvc67G4C4Vo1DoKazX8FUbEzlUJAQcJ/d1m3
	 PWjmiy2Z0zgcQR5zDGQpOrNK9rtfL1z6IcGed9xRrXVqOP9ZeSFtv4yFTW0hvmChTShLzNDxsXLl
	 dMl4U1f6ZvpZA/uc+BGP6ZKZzIanLRpUVThrHCrDP2IkFqU60QRAWI820R9v8oZVoMNPT+qg81Vx
	 yf25CY8Y6Oytkba16tUP8GJ2wSsVY3BXKVxWS8EeBSFAeEPwsLLkrcMEzZ3JbUgrhsfm1NJLsJ8i
	 L8G7X9k7jCeffgzvmf+g7O/wYIlUG72/1G66Ag/ABKXeHAl/mV1XEo77mHCYzl9abMg2f8zhdzdF
	 eOW7/SOZXY39E2KCtSz/BYtTTWGPGUpCc4JTU3EGhieIOl8bfsa7xPcerwkBupxvH76gnb71UfLr
	 fv/rAfnZIMHpRT4f4IqdFEW+XHkPiUFojwlrs/pr8cFSkvdxPbBmcBDhlUZf0aNQGwTBT7CqwTiZ
	 L0Ale93HLLecOd/ACeySqG0gU1knS8g3EQ0jpDN0sZ2oqMShPzcjFvF3Qvdhw4hrJlHP+rkoysxo
	 lpubqDafctZ6TClhvNBpNkxwFa+PZZksFHUJDChrLuvjZbYl9gcfzFe5w/MHf2MYfjvKHSq7I7hD
	 B9jijW25PdUDfUe923O0JKdX5WLWCdC+CTzWpX8U8yTzSqho5yTTLJ1sL3+2ZTuMU9TPrbz0Q5PA
	 pTNGa2oDxi1/GF44uLRd2pGGuRuVveZkCx1RBBvDwO6yKkyKaTsBIxG0dc00NDS0Vvz4+iWFo9Tt
	 NQQyZi1WmGvRH2r8e+sXG78LCDadWz3jF2FX2xsYlBbgjwB/Kmy0iGs2LILBtTHwezlwqwOISdyY
	 aqeI9YOs8xgKlQG7XyKzPxzW3h5y7pS8wJh4bXkGTSoCOjvV9IpcuCawN8bxIOkCPAMwzwpG31jW
	 nuRTYP9bYaAX07MEPt5agE+xFQSRN+4IdCBVwqJR0Pv6RRHKTtLTQu0d+ay8HvlMmxei1ePfEd2l
	 JxX07V0ZeVyz8bb929gHipSScNiw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: Pengji Li <wjjsn@qq.com>
To: linux-wireless@vger.kernel.org
Cc: Pengji Li <wjjsn@qq.com>,
	pkshih@realtek.com,
	johannes@sipsolutions.net,
	devicetree@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Subject: [PATCH wireless-next 1/3] dt-bindings: net: wireless: Add Realtek RTL8852A PCIe devices
Date: Sun, 20 Dec 2026 12:31:51 +0800
X-OQ-MSGID: <20261220043304.208383-2-wjjsn@qq.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220043304.208383-1-wjjsn@qq.com>
References: <20261220043304.208383-1-wjjsn@qq.com>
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

