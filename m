Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823624;
	b=dGuWI7MFj7eC6p4cTzY1OiMvp0wgK8rbwN40S60Xk3yMC68+dr/lQ482LUBb1tFo73Mo
	 Qo3xGaDqydrTByIRsYogoCq9AfpUX1PCJnv4X4WKPtznEvRcYEiBdHGvvgognb6N9QHBx
	 9rqxm32hIklN2wSBunjzlkWnlU9PfiL7A4Fx7KegCttbRNrYNV/k8LJZjtJ8F8BIc7wI9
	 MsIQf6oLGbjk9Hh6yK8vGi5NGD/+BgoSSPHyL4jd6FWO8DZID//h2/6ubc1BnLbtyyQgk
	 uk7i57K85Fo1uotG24v2nkaD0foTHf3yWbuAr4ki+I11hTtCjNqPVNCQ1i1zXPvnRuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
	b=CoRkdE/m4+JDxWTzw/xyPgoNMwSF7PkikN/3I+/Aa1tvnKYRBPkEQ8NRbsUAEhnJG/Xp
	 HHHfjwQ+JVbM3Y9MWE1Of20mFD/6AKDwx0mvJz8nMTB5RSSHOAXXMCAeeZbYr6h0Co6lm
	 vMSKB03OCotHlKoETQPh9zsJhuBtp1guzIE7kffGkMtXZQBie4yTT1EaWdvK+TzJPVtla
	 jUQuYodyK5vTQTumHeaKVYgC8aW67izUeS0gEzVN8/vhBwhYoV+JdY2YSSuiWNDY4JHpt
	 ESo6e2w/jcFcG4yCu32voEMUdib9/G7eUECzuxa38Yb1ryKi7/IYARLe8CNW9lf2B0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCFdn39J;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A35D2606A683
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 17:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A35D2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kCFdn39J
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-954564905e3so1075122985a.3
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 09:13:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823623; x=1799428423; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
        b=kCFdn39JqZA5HDTjf9Q2CM0pek6dbCaxxtoQv0Lb6ZZcsAi3s7iCYhwRbyQF2TaE6G
         iB6ZQL8Yd3KOxS0xlX6c6WJSNr3kCFl8Ip4gJwDT9iG8ef8igoPXMj8UWO6Dek2zqmFs
         9JPXZAapzeMU/YdWpGotIDzkH7/jt8QE3K4HTl7SZ4DPMyfD5fGM1hHSXSxOa3MGyW8T
         RURy58ut0A+WvRqdoADV5/E49F8C+d2B2rcXQP7ef9staUwCHnefTG4TbrbkSZ9WLz4+
         i4WApwS69qwovwuLFmriXyomS9ou4yJIPWRZp0u6XqxaQIs45j/zEH9bjAJuutupvjbS
         jd7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823623; x=1799428423;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sZk4AFx2UOH1nSr733yvGIA7BUjWGi1MP1Rxq6pLkYs=;
        b=phtMkZRr01tyawKhf5BepqPmlMSsBKjdBkyOHKlwJe4avppfuSlM61ljECryYxDK75
         9MaoCPVDmNVcETvif6SLuWBa3exFymDdllQibkdHspXg+EyQ6PJTp1KqX90skV0meXdx
         yXk7jz6bJGfVmBpY7O1yuX8V+RR9CZxNcut1PTBnw+rswb2iOsOvspHRLDsetZJpeUXy
         OrZoJkmYxcnxPIndcSRg0PjU+tgW1ecaQoBa7HJUkGrUBY4T6hvjA6DDl34L5ecMCxSg
         ckgcyx2ukH8gwvl2IgeWVdTtSlLMbfjn/NixcpSeia1x7dGgdoT8nEhp8n7RVbbfn8Ew
         KHqw==
X-Forwarded-Encrypted: i=1; AL+hErGoRjd7nZoWe7jxFCNGG+Puz3HG/2CWhsk1wtqrIZwO08S+DrB72O50CJaVOrInom13WYJ9V0cCATVL@vger.kernel.org
X-Gm-Message-State: AB4q+uFHaBIddLcybHydSoFBWq95U/IdCCPms8q0g1OGg9Wi8XCAmJWB
	RIopplocvpY8PJCOq/fhvUQwR30yGayY9LcWb1WwWXZ0dkJ2qETxqoPESIDTTQW/
X-Gm-Gg: AZFdTZcMMoXuG0/P6Og/C+tCt/iMCNKlj6YhrMYhgnMedkajHIunqbbdO/rfOIFCiCr
	KZdrifQ6dFywr460P0cF/MKt0m7HTmzAL2Gw9+YNy7Uy4p6d+TSzasBVLwF67kpzCtdfKR5QdIS
	VqGE18FCqI1wt0MhqHr9UOXZ1u3Ol9tK9chsaf+H5Vg7lA8qgsq0SekUKzTdvVl8JVtfdAXhiff
	07vRXqpdUXNSLjOsLaProldjpMTK4oPo3VzveeQw+UIgHlvut8EnB4yfkl/CqjboD/NiQU+qBIv
	oqVrpVRv2QLVcIhDVPpGOg74pJoSIDi4AaDP6sG3V2Vv000iTC/CipDtj1yonDK9Gg3sHvcn04h
	Du4II/fWX8P9RmcW27AF6A2zGtj0tELR+CK9Un3ayFAvepQpdDzm+LFmpTUixgAncMhkKtxqS3+
	FzI9sES2eXaoWg4Z29R0kOOzgdfT4abcRIq574mQ5jxqCCYqUGBVasBQR0uw+Xgxg3VZSMW1Phm
	FLfdA6TbFFkF6mKASz70uPs74Aw5e1Vzk37J9PEB2krodRDQ14L/VuPdteo/MPjMn5QLQQeMRap
	ARzet76+zFTgURv3MawkFmjVFNi9wopk68XWHJXZAyWCNaeJ9eOZiHk=
X-Received: by 2002:a05:620a:a7dc:10b0:95b:d226:2acc with SMTP id af79cd13be357-95bd2262b99mr2899110585a.13.1798823622622;
        Fri, 01 Jan 2027 09:13:42 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350376sm3015286385a.3.2027.01.01.09.13.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:42 -0800 (PST)
Message-ID: <78e28421f5739e623438884bf1df8311.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 16:58:22 +0000
Subject: [PATCH v2 1/2] dt-bindings: backlight: qcom-wled: add PM7325B compatible
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The PM7325B/PM8350B PMIC integrates a WLED backlight controller that
shares the WLED5 programming interface of the PM8150L (same register
layout, 15-bit brightness). Document the new qcom,pm7325b-wled
compatible and group it with qcom,pm8150l-wled in the WLED5 brightness
constraint block so dtbs_check applies the 0..32767 limits.

The compatible is intentionally not made a fallback of qcom,pm8150l-wled
even though the programming interface is shared: the WLED block sits at
a different offset within the PMIC peripheral space (control/sink bases
0xfb00/0xfc00 versus 0xd800/0xd900 for PM8150L) and uses a different
interrupt, so a device node describing the PM7325B block cannot be
correctly matched and operated by the qcom,pm8150l-wled compatible
alone. Per Documentation/devicetree/bindings/writing-bindings.rst, a
fallback compatible should not be added when software cannot use it to
match and bind to a device and still operate correctly.

Used by the Motorola Edge 2021 (berlna) panel backlight.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
 Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
index bca00b774bb0..18110766e292 100644
--- a/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
+++ b/Documentation/devicetree/bindings/leds/backlight/qcom-wled.yaml
@@ -25,6 +25,7 @@ properties:
       - qcom,pm660l-wled
       - qcom,pm6150l-wled
       - qcom,pm8150l-wled
+      - qcom,pm7325b-wled
 
   reg:
     minItems: 1
@@ -217,6 +218,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,pm7325b-wled
               - qcom,pm8150l-wled
 
     then:
--
v2: split the DT binding change into a separate patch ahead of the driver
change, per Documentation/devicetree/bindings/submitting-patches.rst.
Commit message now explains why qcom,pm7325b-wled is not a fallback of
qcom,pm8150l-wled (different peripheral offsets and interrupt).
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/

base-commit: 4282ca8931bba4e3ad7c7ff52be8daca1482aa15
-- 
2.47.3

