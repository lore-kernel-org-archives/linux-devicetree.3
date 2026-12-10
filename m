Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915489;
	b=3p13+z0/2360bESgnubqTEstjs6amUd8p7DIr8RF0JvR6rzAlCvinmFdfqwhHXeh+BOj
	 uMYH5Zc/LMhbyxIkX6kup8zjjZqqGgw4C9cAQ9OU/aDKCY/XiIgE3Dw8/rbJ2OyIH7E4T
	 LXKb1xkNavWrN4nHwjtmMkuzzP+RAgPjCZ6ukcZfwEHpB7iHuc8KPOQFJc2frvO9cmFlF
	 nTgf9GaTLcfXR2D56lKWF02yOqlAqNoM0aQYSEz5YgrbmPANADaVs+cSyXGXnTyTgJ/6O
	 sQbv4bXdBbZN1uyHyi8xTKKF4grGSZVqzsqbYLRyLCTavD2j42FGzo8Fa1edS098sCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GrXtvqvfUsvNOIRbLUSgL243AFHB4mRZqckOz7D7xM8=;
	b=V5DFmwxgr4rsew5c5GwwHykRTMt/IBiU7Z82Pexs1adXGCdymYSyq20iVUzz/4QEIa5H
	 YpreZvYZo6QglJQ4zzDmgjxAFLPIlQbzBfeXFf/xd358URfRWwzfsANmSS+u3m+9ZhmMn
	 WseR57Z0zs9YzisdpJ80sQ2WVTrExPl4d/ByzBN3aP1heyyyjUJ2E0OM9V9nDE7BbCdjb
	 8fhe/sGjMjSlbq47w4kc8R+ueFG7nvOO8+F5gYUix2eiW7mmjWjqdN+CZhTxUWky5BDqK
	 9o0b5k/d3T57tEOHv/fpdaXCBNbLZKqs470wuBz+FgAVdnZuLCcJNf/gu4Bx81cbqfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yg7UsZ4R;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E04C606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 15:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E04C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yg7UsZ4R
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38190551625so3498741eec.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 07:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796915488; x=1797520288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GrXtvqvfUsvNOIRbLUSgL243AFHB4mRZqckOz7D7xM8=;
        b=yg7UsZ4Ru1IHsoL85Fl6za7JBS1DPB4dvrcw1n4O2p/8bsLZgdoPKMILVoiCI7TPJF
         TkEFJvCpeQ5LMdPTsHMNcweD99AfVgrbpF9k09eIYOqFQl51nBRIzNDN+7v+dU0mCOIG
         Nb2Yb1vqaecnFR7ocm6uEBhIJNWzxVLnp8/rpQG1Dpd1fAOEC1r860pBRIG55tXTI/Ys
         bFNaVf5JotQclpwryRzKoaBk/MvO52d4+g8nWoltqnUUty84UsZvnzPS9ISYBsPaF48g
         RhDa++oXoCmqyMyXu7wwPt9Hzgkp9eYQWkMITPzcLR7l8YLwsKCpGth89f7jLdKgwGOi
         DoNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915488; x=1797520288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GrXtvqvfUsvNOIRbLUSgL243AFHB4mRZqckOz7D7xM8=;
        b=kyysg2E8IKhar+kRlavm3yOzalM44eNH/CkWMs+//Pi+KBwnHc87SQLEdtWuZo5STy
         St8AsSfbG3eIJjut0BUnUr2WAKjVNQT++r+9uaoCclk0XPiqyfgKdS6LJ0H3EmjBmIic
         6f2Qeht7T3CzvMhyS6Pr1Bgn4zGb/yvogyF8yaLG7cTvgSBNRFAyb/WCeyFsoHyYCooR
         8L2mUZ4RcMtYWGDNDi0n4sCwOgFRvt5TLRAcSl0IAvlwzevUdgrCAXuDT6v+ZMnbZRO5
         Rq/v8EJlAV5H024b8R3k3UYXDY5AAqogwm6Zt1ha86yWpUIwN15QLXbpWpzH4Qi6iZCP
         QsQQ==
X-Forwarded-Encrypted: i=1; AL+hErGcB/ODhWkY27WJKPA7MzBey43rIQ/6/l9Zu1nb79YCZURnVq32F0p0pARdeGdAFbQJIqqRfuhk7YVi@vger.kernel.org
X-Gm-Message-State: AB4q+uHzWNn+pRch7U4XJRARk7z2Cj4XCrvGbtlDXMkcorWtOHba/hsC
	fzrqIoC0JtfqJbYGk8pU5ZyM7pyQjuvLEcN9Bdeqjt3PKFQ4wfQB27O/
X-Gm-Gg: AZFdTZesN2XqmRGzhwOpyzDuWGQyYqsj3x4z+ysco+zL1erwohIDkR3uSGD1jpomp7Y
	TxMPNF/79j/PyQ8Evh1oB0fSYZ0QVaIQQsdGTtWStV6IrFLi9DTR+1RelXjVulw/qiXb1Ly+liZ
	QdtI48bQixStTVm0RMiF4U9M20oKtMEB6gJ3M1LnUyxu/VUY0OYkPEgjO/7+JoF7XhQ4d1emRAv
	LhpJ1AugMPQIWtZ7EF27AMBeNl2tj0oyoM++kiv9yr7GCX7TzFvcxFvBMFf5zWuioICnLb/pvlm
	mn+0NKgTr16USvO1E3FsxkzZ4rXud2LXMtHEoMN1ZDuD9NrVoHkX1gPLRK14/J0br8I7+592PWm
	9xqoTK5RKfy81nm5Kt5Ek9dOZ5RJ2FBh7w8lAhPYuKOFvslsaJ+jxved2GhNpaAvLTkP9/qVEHR
	IMk1TLsGRTluwDRx3WrmmxNylVjIp3zIUU+KG6pK4rxE3aiKRCjxyURiZVBQEPfl+3cSehWfSDQ
	LaK2arKCHEZZGR/hyIwwBS04XLKEFwclIsxQtcj8wF121bvChXs6eB6qzMUG0lxtcJH0sf0A4GN
	eXYFDdzDMCj9ySQyYlvLgJ29mYLwuHnQbVUKWcYVv6BV41ff+P6436w+2bIhUdqOrNR1zAKYmOU
	=
X-Received: by 2002:a05:7301:7a06:b0:383:71a:2b14 with SMTP id 5a478bee46e88-389bc5628e5mr5568260eec.10.1796915487493;
        Thu, 10 Dec 2026 07:11:27 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef2620dsm20433686eec.6.2026.12.10.07.11.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:11:26 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ondrej Jirman <megi@xff.cz>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH v2] dt-bindings: nvmem: rockchip,otp: Add RV1106
Date: Thu, 10 Dec 2026 15:11:20 +0000
Message-ID: <20261210151123.1486581-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The RV1106 OTP controller works like the RK3528's: 0x80 bytes, read as
16-bit words. Its CRU has the same OTP clocks: user, SBPI and APB clocks
for the non-secure and the secure controller, an arbiter, a mask and a
PMC clock. Like the RK3528, it needs only the non-secure controller's
user, APB and SBPI clocks, each with its soft reset in the CRU.
Rockchip's own RV1106 device tree also lists the arbiter, mask and PMC
clocks; the OTP reads correctly with them gated. The RV1103 has the same
block.

Add the compatible with rockchip,rk3528-otp as its fallback, which
brings the RK3528's clocks and resets.

Assisted-by: Claude:claude-opus-5.5
Signed-off-by: Weihong Guan <weihong.guan@gmail.com>
---

Notes:
    Changes in v2:
    - rockchip,rk3528-otp as the fallback, with its three clocks and resets,
      in place of a six-clock entry of its own; the driver patch is dropped,
      the RK3528's data drives it. Prompted by Sashiko's review of v1 [1],
      which asked whether the clock named "phy" really was an OTP PHY clock.
    - Krzysztof's Reviewed-by on v1 not carried over: the binding changed.
    - Tested on a Luckfox Pico Plus (RV1103, the RV1106's smaller sibling),
      7.3.7 with an out-of-tree RV1103 device tree carrying this node
      ("rockchip,rv1106-otp", "rockchip,rk3528-otp"), after a reboot and
      after a cold power-on: the driver binds by the fallback, the 0x80 bytes
      read the same as with v1's six clocks while the arbiter, mask and PMC
      clocks are gated, and the Ethernet glue takes its PHY trim from the OTP
      as before. Not run on an RV1106 board.
    - The node can come with the RV1106/RV1103 dtsi under review (Simon
      Glass's series). Applies to nvmem's for-next as well.
    - v1: https://lore.kernel.org/r/20261203122416.682071-1-weihong.guan@gmail.com
    
    [1] https://sashiko.dev/#/patchset/20261203122416.682071-1-weihong.guan@gmail.com

 .../bindings/nvmem/rockchip,otp.yaml          | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
index 7e4d5e1c4c..100aaffd8f 100644
--- a/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
+++ b/Documentation/devicetree/bindings/nvmem/rockchip,otp.yaml
@@ -11,14 +11,18 @@ maintainers:
 
 properties:
   compatible:
-    enum:
-      - rockchip,px30-otp
-      - rockchip,rk3308-otp
-      - rockchip,rk3528-otp
-      - rockchip,rk3562-otp
-      - rockchip,rk3568-otp
-      - rockchip,rk3576-otp
-      - rockchip,rk3588-otp
+    oneOf:
+      - enum:
+          - rockchip,px30-otp
+          - rockchip,rk3308-otp
+          - rockchip,rk3528-otp
+          - rockchip,rk3562-otp
+          - rockchip,rk3568-otp
+          - rockchip,rk3576-otp
+          - rockchip,rk3588-otp
+      - items:
+          - const: rockchip,rv1106-otp
+          - const: rockchip,rk3528-otp
 
   reg:
     maxItems: 1

base-commit: ca20d5a011d35fc25e328fe31ac47f7aae557c5a
-- 
2.47.3

