Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605005;
	b=FEcrm0YT/Gdg42ClUg880GGsObmg2PXW7uWceqEeCqhnxk5GKDhx6jiJJyQAwQqTyMk4
	 W9QFsOe0SR8/daIvpur1Ld22CLmAjbWomnDqVjBf49hFgYp5N1C2+8pIPDNFpndSilXbx
	 36TJJC7YhKvaoKSG43ZY4A/w+xgyet2+rXCcAfEPwcoTx4z+JFZiMDmItzlGoC/DdnMPs
	 OtAI+C0zzBpkBZVSTtbb3d13q51zjzI4AHqsnwuLtc1kmdb8Qy2E6ft0uZON7bk7GrfmM
	 EYxtHOmpzchbrvrgsJBft0LJX4yM9jG8Y17ruvEwM4wbFYMnmALTxfUdmI7VeQUxQow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=icxR9oL2i1orLFoeGKWApTRLs7CfAUASbbSX9VN17Hk=;
	b=RKoyrgYdvjDNjwZMPADwIQNxcZbCexvzQC2ZliFekvrQBvAeKCzNFb1aIiYx3oGyzV6P
	 Ue0SUeFS4T02Gwkq95t0VHLQqhJDUacZ+JtIiP6B8L7clXiR6p0axCNFA0szwSLQw0djG
	 jdS/CfR0gNQdigmwMOkhp7zlH0GRWD3qB2nZt2t+KhtcPqSv2atvXACy7at1nKoXNRHxU
	 inQxEzH39+UNkiCb2+cr6t/Cj4J9c21EfCaznlPO93tAHHUH40A6pLq27HEaPAsM6wkGf
	 TaqMF7ySBW4nFnP27nn1m7bJULC+0B9UVZtTrWWX5y0gVjrbmu5k8n1NaNPea/J1dUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nf/pm5TA";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E631606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E631606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nf/pm5TA
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so2785959eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 06:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797605004; x=1798209804; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=icxR9oL2i1orLFoeGKWApTRLs7CfAUASbbSX9VN17Hk=;
        b=Nf/pm5TA9qOjzbYvBuj1z2YXMRMPUOTBb2pld9diUMUWfvB8NDZ87hhekO8PqWvy/m
         SrVJKvxmYZABCoHi5SCSMLpG5mB+SINUlUbAVki/++TRZqYgnGIeUApouA6LWodLeaH0
         aeK/CqYtdNSm605MA7IpffWW8UC58LYUcAxODT8Jhkst7jIRonUwiPRAaNDhUDvEER45
         HsxVFlKCBfGeNONkueu0pc9y0GlT5thGbfqE1bm1SabxhSs8Qrm8xnDmeo0kiLXy+IdY
         YX4xqq5QvcBhR+Y1FDIBw/6KQzL7ej4dbsjaHmmPbMsr3kKHn48MrWRusWBITMLGQ4ef
         Vu+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605004; x=1798209804;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=icxR9oL2i1orLFoeGKWApTRLs7CfAUASbbSX9VN17Hk=;
        b=ZRJ3nRx693ekZ4M6Ft8uziAAxUAy2RiNgAOgVOlvygoeD6GuvdR8K52tTvAOq9kePk
         QDq4kWCEph6V4NXUHf5mxR4uixg4UF6Y+Pn9e94ZqMsz5qzHERPLy5TLQLEmK0qfGOAi
         MlvvfMlpRcFmf7YYtvM5ieC7pZd574a/9828KoRELcNIyCeu4b1Gyuuep+pwWWGtnCjV
         mhcW19JjuArOR2YMPS7qbGCmxQWm1jqMFDQVmAa873sJ2jTZcafyTmhUoJ6g2k6l8q8/
         CMIhXtn2/UGHwmgqvyXoJ/3zht2gSSN65jVnfAZY5cbpkQcdAyxy/+VdW9mtdQEkO66G
         PlFQ==
X-Forwarded-Encrypted: i=1; AL+hErFUDxcJUTNv7reaUzq5ZYTUZmhb8zjN+1A2sJudqwMpMti2YOdoL6UEISpEo7v6TFX2wTIjMmZZFhEi@vger.kernel.org
X-Gm-Message-State: AB4q+uGJSSFv/i1t5uDhCyvD3eVlFZ4UTRRODeMY7x90dvt7OSZSoUTL
	W9iBQN+aiCfyJuRz0b1yq1/hXnE8o1iTQszKvo++ndfn6FgaXebEjHal
X-Gm-Gg: AZFdTZeGFel+wcSDKP0K83vJrJLIv+MviGDKMEUHXB5LtVzCQHWTCMPCqREkbTIkkMi
	XjwvGhX6YknoivmUOLgv739LmuZu57EaEU3S0BBSS7KahkQvs56T/jpDtpsDvRLOG7peStQoZ6x
	vi80+rVbIc7++tDwNdOeRc2dX9Vi+ah9YilWUUKM+iqFA000jC4q8ZWNhMeLT3ZQcSNkiuVlBT6
	mZax+fCHaEpdnV4413HL0hcWX7msdmJ3NL4rWknxVEVymgPds3sfYY3WCvN7PFfrexI0jxuwid2
	2l/Ns42sE0Zv5/5j5h5AxgyLU806zI9FMwr8rqJjJ+JVW1458e1F9lGlz2UJKpfzh7/eS0yK43q
	K0u1xjMgjzV+5CJSZj3jJMNXlTNJZhU45F0u5YIUmBGSH7sCx3QNapv4WPVG2DLTYnRlalDNeIY
	fq24BXZl7cO5p1PtTSDAyE22SAtKUDuqRfR5nR5QX4NEb8e29mSa9sJKUdIp3VtyUcm9lQm1HFf
	+f/hlO5Ae5OhgIxBDpZ6XQNzbFzjKFTqBZqQp7n3zOsBKRcUxsMwa93B9tJYDmXYaeatUO5fpo0
	jM04a5b56npXWJ/FrrAUVKJfHbllGJI/ozZqdR8dZW1/Q6uAinuzR0dW+AZXSdUGR+/WSzJsWw=
	=
X-Received: by 2002:a05:7300:6ca8:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-38a725efdd7mr6720996eec.18.1797605004122;
        Fri, 18 Dec 2026 06:43:24 -0800 (PST)
Received: from Black-Pearl.localdomain ([106.200.31.113])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a4d8e370csm36788756eec.24.2026.12.18.06.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:43:23 -0800 (PST)
From: Charan Pedumuru <charan.pedumuru@gmail.com>
Date: Fri, 18 Dec 2026 14:41:07 +0000
Subject: [PATCH v6] dt-bindings: pwm: st,sti-pwm: convert to DT schema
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
Message-Id: <20261218-st-pwm-v6-1-59852fded6cf@gmail.com>
X-B4-Tracking: v=1; b=H4sIAANGJWsC/23NQW7CMBAF0Ksgr+sqHseOzYp7IBbOeAyuGoLik
 Bah3B2bSlEEXY2+9N+fO0s0REpsu7mzgaaYYn/OQX9sGJ7c+Ug8+pwZVKArLSRPI7/8dFwEcp4
 05iNZLl8GCvH3ObQ//OV0bb8Ix6JL4xTT2A+356dJlN7b6CS44LUyCGhsU1m3O3Yufn9i37EyO
 sGamYVBZthY8KqxCglemVwxUAuTmTkk24ZgjAL7yur/WZ2ZVcY3Xrc+yDem1swuTJVvVgZoA6E
 0uGbzPD8Ag0bsD4oBAAA=
X-Change-ID: 20260613-st-pwm-1feade6cfea3
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>
Cc: linux-pwm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Charan Pedumuru <charan.pedumuru@gmail.com>
X-Mailer: b4 0.16.0

Convert STMicroelectronics STiH41x PWM/Capture controller binding
to DT schema.
Changes during conversion:
- Fix compatible string from "st,pwm" to "st,sti-pwm" to match the
  actual hardware variant naming convention used across STi bindings.
- Drop pinctrl-names from the required list as pinctrl properties are
  inherited and validated by the pinctrl schema.

Signed-off-by: Charan Pedumuru <charan.pedumuru@gmail.com>
---
Changes in v6:
- Change maintainer to "Uwe Kleine-König <ukleinek@kernel.org>"
- Update "clock-names" binding to support both single and dual clock configurations.
- Add "maxItems: 2" and use enum-based validation for "pwm" and "capture" clock names.
- Link to v5: https://patch.msgid.link/20260629-st-pwm-v5-1-a93f2bfec38c@gmail.com

Changes in v5:
- Enforce stricter validation of the clock-names property.
- Link to v4: https://patch.msgid.link/20260625-st-pwm-v4-1-958d7d6bdf39@gmail.com

Changes in v4:
- Fix compatible to "st,sti-pwm" in examples.
- Modify subject line to point to the correct YAML file.
- Link to v3: https://patch.msgid.link/20260625-st-pwm-v3-1-ace9bff88529@gmail.com

Changes in v3:
- Fix compatible to "st,sti-pwm".
- Drop pinctrl-names from required.
- Modify the commit message to explain the changes made.
- Change maintainer to "Lee Jones <lee.jones@linaro.org>".
- Link to v2: https://patch.msgid.link/20260618-st-pwm-v2-1-c792d5795ce2@gmail.com

Changes in v2:
- Add the missing interrupts to the required following the old binding.
- Modify the commit message to explain the changes made.
- Link to v1: https://patch.msgid.link/20260613-st-pwm-v1-1-458c2c89709a@gmail.com
---
 Documentation/devicetree/bindings/pwm/pwm-st.txt   | 43 ----------
 .../devicetree/bindings/pwm/st,sti-pwm.yaml        | 92 ++++++++++++++++++++++
 2 files changed, 92 insertions(+), 43 deletions(-)

diff --git a/Documentation/devicetree/bindings/pwm/pwm-st.txt b/Documentation/devicetree/bindings/pwm/pwm-st.txt
deleted file mode 100644
index 19fce774cafa..000000000000
--- a/Documentation/devicetree/bindings/pwm/pwm-st.txt
+++ /dev/null
@@ -1,43 +0,0 @@
-STMicroelectronics PWM driver bindings
---------------------------------------
-
-Required parameters:
-- compatible :		"st,pwm"
-- #pwm-cells : 		Number of cells used to specify a PWM. First cell
-			specifies the per-chip index of the PWM to use and the
-			second cell is the period in nanoseconds - fixed to 2
-			for STiH41x.
-- reg :			Physical base address and length of the controller's
-			registers.
-- pinctrl-names: 	Set to "default".
-- pinctrl-0: 		List of phandles pointing to pin configuration nodes
-			for PWM module.
-			For Pinctrl properties, please refer to [1].
-- clock-names: 		Valid entries are "pwm" and/or "capture".
-- clocks: 		phandle of the clock used by the PWM module.
-			For Clk properties, please refer to [2].
-- interrupts:		IRQ for the Capture device
-
-Optional properties:
-- st,pwm-num-chan:	Number of available PWM channels.  Default is 0.
-- st,capture-num-chan:	Number of available Capture channels.  Default is 0.
-
-[1] Documentation/devicetree/bindings/pinctrl/pinctrl-bindings.txt
-[2] Documentation/devicetree/bindings/clock/clock-bindings.txt
-
-Example:
-
-pwm1: pwm@fe510000 {
-	compatible = "st,pwm";
-	reg = <0xfe510000 0x68>;
-	#pwm-cells = <2>;
-	pinctrl-names = "default";
-	pinctrl-0 = <&pinctrl_pwm1_chan0_default
-		     &pinctrl_pwm1_chan1_default
-		     &pinctrl_pwm1_chan2_default
-		     &pinctrl_pwm1_chan3_default>;
-	clocks = <&clk_sysin>;
-	clock-names = "pwm";
-	st,pwm-num-chan = <4>;
-	st,capture-num-chan = <2>;
-};
diff --git a/Documentation/devicetree/bindings/pwm/st,sti-pwm.yaml b/Documentation/devicetree/bindings/pwm/st,sti-pwm.yaml
new file mode 100644
index 000000000000..3ca999f0d5d5
--- /dev/null
+++ b/Documentation/devicetree/bindings/pwm/st,sti-pwm.yaml
@@ -0,0 +1,92 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/pwm/st,sti-pwm.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: STMicroelectronics STiH41x PWM/Capture controller
+
+maintainers:
+  - Uwe Kleine-König <ukleinek@kernel.org>
+
+description:
+  The STiH41x PWM controller supports both PWM output and input capture
+  functionality. It provides multiple PWM output channels for generating
+  variable duty-cycle waveforms, and multiple input capture channels for
+  measuring external signal periods and pulse widths. PWM output channels
+  and input capture channels are configured independently via
+  st,pwm-num-chan and st,capture-num-chan respectively.
+
+allOf:
+  - $ref: pwm.yaml#
+
+properties:
+  compatible:
+    const: st,sti-pwm
+
+  reg:
+    maxItems: 1
+
+  "#pwm-cells":
+    const: 2
+
+  pinctrl-names:
+    const: default
+
+  clock-names:
+    items:
+      enum: [pwm, capture]
+    minItems: 1
+    maxItems: 2
+
+  clocks:
+    minItems: 1
+    maxItems: 2
+
+  interrupts:
+    description: IRQ line for the capture device.
+    maxItems: 1
+
+  st,pwm-num-chan:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Number of available PWM output channels.
+    minimum: 0
+    maximum: 4
+    default: 0
+
+  st,capture-num-chan:
+    $ref: /schemas/types.yaml#/definitions/uint32
+    description: Number of available input capture channels.
+    minimum: 0
+    maximum: 4
+    default: 0
+
+required:
+  - reg
+  - compatible
+  - "#pwm-cells"
+  - clock-names
+  - clocks
+  - interrupts
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    pwm@fe510000 {
+        compatible = "st,sti-pwm";
+        reg = <0xfe510000 0x68>;
+        interrupts = <GIC_SPI 128 IRQ_TYPE_LEVEL_HIGH>;
+        #pwm-cells = <2>;
+        pinctrl-names = "default";
+        pinctrl-0 = <&pinctrl_pwm1_chan0_default
+                     &pinctrl_pwm1_chan1_default
+                     &pinctrl_pwm1_chan2_default
+                     &pinctrl_pwm1_chan3_default>;
+        clocks = <&clk_sysin>;
+        clock-names = "pwm";
+        st,pwm-num-chan = <4>;
+        st,capture-num-chan = <2>;
+    };
+...

---
base-commit: c425609d6ac4012c8bbf01ec2e10e801b1923a7b
change-id: 20260613-st-pwm-1feade6cfea3

Best regards,
--  
Charan Pedumuru <charan.pedumuru@gmail.com>

