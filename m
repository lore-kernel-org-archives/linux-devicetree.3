Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242578;
	b=TDQ5Mi2+vYf3bWuhAYQdCKF911Uhfqih/OfNz9ND9bQweoLrk1N5Smsu7hobo15eBgMQ
	 GETXIHYmtFvNv3UvmH5WUr76RqsrVBmtuLQ8ZfS2qOJWnfhLQ7GitLPmF1eEQhH61kdGK
	 YDSca5O7DsmWN0Og9/9np8I/iZI23aZXCGGBlIOhsAloeaSbNpgks7jX/HwusmafpPBjJ
	 VkIElWa5TjnORk/N8gPeaaUN+9tHHZT+LmJCy+t5921wm8gbrUec+1l6ZesLxDDl61NBD
	 wxbHGnSfcpNcUWY0qHh+VFWFf3HJj41NHrHgYZoahLzrlwyC1bB3r06ZNUHNWdWbyNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yIlFDFOCLlOt1ZkFsp4BTd0cM3qgVmPIY+YJA6U1sSQ=;
	b=UgaagmMp9Ygb+j6VIcGeVOcHs5QdfF8eNvuZD8f0x1WPLYNbccTR5op8SkBO0d4sM4we
	 wPk5RYMt46Gb1N9Kb9DTit92USejlqgs0XmAxq9IWI36qApUPTGhZecOHWVxg8a3ofjJ0
	 dO4379eFyVNsLhk0N4ASQhuKUS44ldlUl/pCDsbWh9eF1ab4wQe1wZRko6JAuILFa9x0X
	 UYbxlPwK6mudUFjGW5yKdyd9fThI2yx/fLxJEdDGNWErX8kM48QpIRnSmSf4Urtg0BY9v
	 FjoKiE9oTf7jN2wpkHA+8WUeuz0Wm+3vriNMWguU5wbMCMlt+Td3Hdk6lzQjJy8r91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwaKUlht;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BADB606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:02:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BADB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xwaKUlht
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso4769226eec.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:02:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242577; x=1797847377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIlFDFOCLlOt1ZkFsp4BTd0cM3qgVmPIY+YJA6U1sSQ=;
        b=xwaKUlhtwlzGuF4noGgSMlZDU5ZrjvNsYwropcMseNbV4ShsW+fphYK6kRg1exS1Ey
         Fs0ZL54KrEV9DFL6J2LyPVInSrufKGEwvew87pYDeRI0Vm6gD8+T1T3FYj/GbOZkpm3R
         /yoLfZF/6OdijV8p8E7Dahoj4PmcgR3KtKnc+fN9W8dd62zE+UvHrO5q6OFQLH5ziPA8
         dNLawIAV/niwSWA701dvt8RIMXTz0h9XC5YBxu1WSFsOfPynsGWfVwPOe7Jp0hQ8+Jjt
         GtQTlwkQfMyiBPYd6cjfPpJhnHioog4OfTuHHq8qDLvuMkJV9cV9mezN3CAyyVJLtv9P
         WI9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242577; x=1797847377;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIlFDFOCLlOt1ZkFsp4BTd0cM3qgVmPIY+YJA6U1sSQ=;
        b=2jvul6CwD4vjsdPos6jIL1U55PvFm974DRo9m2LLtIzUD6qcQIJg7wM4qMvSv+RAM3
         68TJY8QteD44ahp8c6E5mbd4IOQTmY5gO090hGL2e7gNXzD0Id5xPPYOl64YS+Wvbk6I
         SJWYoH/EmW531WyymVnUE9VriosZDdpBDVLG482+80OPGxRPmclK4GHJHLoBJiAlb6Es
         8OV8fDeF1UznUiFRYlTpUkzIEC32mPQBlwjRbc30FMbIHsvS3f0PjheGj70rto/GYaFi
         pu/wtc6HUR/3M2YytdRwgeXkJlUxt271PJjeFmD7xJu2NAv5g3IRmvdHkmtefLP100vs
         STMA==
X-Forwarded-Encrypted: i=1; AL+hErFj1/Ai6EDjwI1QnHxRlPYhLdqt4ekKh0/PBIYZTd+K+5m7S2jjZsSVagQnXDEclzIrpAg7gNPyKVrj@vger.kernel.org
X-Gm-Message-State: AB4q+uFmp6niUDuZShWS/PvVwVi/jkV2Z7YwT4klPpe2Zrk/0iUhKnCL
	xZC/HpphY/T0HIufEtMrvSnKdQbMpVGLT6mjrUZ950zcksRItIPhEne20xpAQ+w6lbc=
X-Gm-Gg: AZFdTZcds90H9vghhG+M1ndVUmc6//iJ0e1+5+sow9nPHkijXSl65W+j7TAQtVpAYMn
	cxTo3bs1/BeltEv899mAPLal+dWwgWjHz0JM/psjtP35MAw2h7HT+lPZBHc8O9vZvNuIf69my5M
	jU8tpiHnUg1MrTOtfy6h3EJzUVHV5+Nvw2zzUabHbARAnQpO9NdBARkKM+vV5ST+wiLCGaCVFYJ
	liFBwmtQYfqgrYGuQk0c5bJUL3aMl1G/ZLCwm8YrfEmQslMnyxQbZNSx7jql07YKJwEYB9x/2Vd
	ry9NkMVKSSkeAuAfVfaQ9BwXbOqNjWJ4BYPI2tpKCQ0Mbr9myunVx14HDb3Cw4X1CjuNBwTNBj8
	rYkcOFZ7F0UDac5ss3hqgRTSc2SJCJaRsARwnJFFTN4jaRZAOWvtENeyNgxmCV/8A5U0vZPY6rx
	GofrFttCkkmPmfFZYHa/YorsnwqfUEGepIvKHT67pdMJrP8+RLJ3/GKAFMEbMdWyGOdWkTyS4eS
	+mFAeECiarZk0TbI/fIdqexPKB/zjoJcIh8RcivX0umVOBrGZrK/nWfxdhO+GN37BK7W5Sspj7e
	/tDyENyxfFC4zcP3wL71EcnH2TN9apOo6EKx2sVpzVarj2X4f3JK5BFiTlXU6c+MXLM/PcOXcLB
	ILyBpI3BEAwoQvQYfN6gkIsU05iw=
X-Received: by 2002:a05:7300:2215:b0:386:d2a2:135b with SMTP id 5a478bee46e88-389fc991ccbmr7361077eec.39.1797242577110;
        Mon, 14 Dec 2026 02:02:57 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.02.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:02:56 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>,
	KancyJoe <kancy2333@outlook.com>
Subject: [PATCH RESEND v3 1/6] arm64: dts: qcom: sm8250-hdk: Enable the sdhc_2 port
Date: Mon, 14 Dec 2026 18:02:20 +0800
Message-ID: <20261214100225.2115624-2-dc_redstone@outlook.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214100225.2115624-1-dc_redstone@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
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

The sm8250-hdk has an on-board SD/UFS card slot,
but the SDHCI port hasn't been enabled in the dts,
so we can't use it after booting.

Enable the dts node of SDHCI for the on-board SD card slot.
Add the pinctrl node of the SD card pins.

Co-developed-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 39 +++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index c1c673086..ad60be5d5 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -396,8 +396,47 @@ &qupv3_id_1 {
 	status = "okay";
 };
 
+&sdhc_2 {
+	cd-gpios = <&tlmm 77 GPIO_ACTIVE_LOW>;
+
+	vmmc-supply = <&vreg_l9c_2p96>;
+	vqmmc-supply = <&vreg_l6c_2p96>;
+
+	pinctrl-names = "default", "sleep";
+	pinctrl-0 = <&sdc2_default>, <&sd_ufs_cd_pins>;
+	pinctrl-1 = <&sdc2_sleep_state>, <&sd_ufs_cd_pins>;
+
+	status = "okay";
+};
+
 &tlmm {
 	gpio-reserved-ranges = <28 4>, <40 4>;
+
+	sd_ufs_cd_pins: sd-ufs-cd-default-state {
+		pins = "gpio77";
+		function = "gpio";
+		bias-pull-up;
+	};
+
+	sdc2_default: sdc2-default-state {
+		cmd-pins {
+			pins = "sdc2_cmd";
+			bias-pull-up;
+			drive-strength = <10>;
+		};
+
+		data-pins {
+			pins = "sdc2_data";
+			bias-pull-up;
+			drive-strength = <10>;
+		};
+
+		clk-pins {
+			pins = "sdc2_clk";
+			bias-disable;
+			drive-strength = <16>;
+		};
+	};
 };
 
 &uart12 {
-- 
2.47.3

