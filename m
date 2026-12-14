Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242597;
	b=nC96iUNerAcL+IlT96u/xslQFuEruM16Yma95UO5Av9MOMl536HHswF55ShHQPsuzOMi
	 fnygsVpTeumUkPg1mq67ihiyEAyOAzLCcBSYhpuJqMLnj/ihuQmZh2MOKGx1uAk9oSTrm
	 vlOfBqr3KdOWIzSD12PqqFmW12mPs6/39lZLeKX2465dSYFpxsHIQ5XwZ8nWkV1SzEfY0
	 tqi/FL0I/Aq4xgiwjGE9exm3mt7amQvVQXpIjxElILXtZL68eDn2q5g+o9FVpBfFOoQMX
	 uNPZbfK4OkClhuCIwPO4QeaJoKTo7LCDgf6YgHYTDhpwnmlIZpN+1RgSnWG4l2D2L1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Nq5H3D0euCZbOqXD7Z9fPhPXwWstdtaDfGJwD5+ZOc4=;
	b=VD+vuSiq7AxizRCgt+Vwo+RKHvl0s+EGWfpoWoIuG59mof4UC3Axvox/GwuOuTWDcs3A
	 Syy6QgVaZ6dyAJwx72UxySRlj6bc5Ghn9G5b3rFxL5Kil+nQVf0z8m8JW/naqNQaquc2Z
	 oCqIPGdd6vg49gzTBD30BpglmUJQNLp7xYjyHREz7qV5lIZaIAPdrSxLGlupFQE/TxGWI
	 GTPFuaDgxsnXU+SpmTU9QN4hHdxJL4cRmtZ0eqV92qy/axqjBl6SamVcgrfDRlsUC2SP9
	 bAcegWyuScrojckah1xMMI0GK8pekwYE3Q2c8AbolRuNCUsTwmQvQKVI9xCnhFW+S7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+vjhQ0H;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F71606A327
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:03:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F71606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d+vjhQ0H
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-15ea896ddc8so4135210c88.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:03:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242596; x=1797847396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nq5H3D0euCZbOqXD7Z9fPhPXwWstdtaDfGJwD5+ZOc4=;
        b=d+vjhQ0HqSA3uftcBwT8FOpiUtl1s1gPab6a/3Ruxt5AZNDJ4sVh9B7W0KGE3Xqg9e
         ym5YrczEvs3BQ3Mtt3MtXGmlaVODaawcvhmTGKWXs25o7oF1ok5l/vXSsdFghQsT++nG
         bGYBIWA61ZgoFOgxfSqi7CH9dHBelGzUYYXTFIXqV8fXH3srNbtc5DfZKRPrhaCx4nXc
         OrJC2kMDLxiBar/4eFvPu+y8eY4lpkSsVQuPgrJm1HYzjKQ+ce9bNDtIbg+GfWFYBY3b
         rNZ2Lk1Chf0j+Lvxomia6wjgo01iN5HBgkHXbe7rv0tRAYCNP6QFca7sW5Dd4205y6IO
         5FOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242596; x=1797847396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nq5H3D0euCZbOqXD7Z9fPhPXwWstdtaDfGJwD5+ZOc4=;
        b=iIOsbkQwv1mUoKHlQNkaxRp6iA+Va6zHWsZ+Rd5lTKd0ZQjHPrMC7GA109FRZ1vErM
         c9sCYgZLOkRlRImMNNtZNvXm2/MigNihXwppT0idysE5cOKA2Mg18CnwJoC4yfX2kjH2
         fWVSJ2ZfbQyGb7FRcjFCCAL2qP6l/nZfDvintPSvvy/Y+9fgW0e88w4+tf3AHzZEmYc3
         Y+5J0S8LhPHC9bl//9SUd88lEBjbbQQ+ZK6bglyGOT2whdXGNMVJM8eS/xl5FnTnBHWw
         dsEu9EBESVqojnYR3cShOtwUkqAlPNsui8ngj0sJIlNQfnUs+LAOeKgG7Oi6VZnZm3B5
         EJRA==
X-Forwarded-Encrypted: i=1; AL+hErHMkTMtI8/bFtRXaPeEkFoNOtqHWte0Dfo2AhPJ4/U5wYjpjtz9S9w6cxxGRgBPCvXc149Q6zUITy30@vger.kernel.org
X-Gm-Message-State: AB4q+uGhOQp8a7c6zWxjc46VQYTT6cEKgn8yVmE5CloDrTIJEvedgN19
	D6zkxhAWHvzbaOn6Lkvqy825OA20fJvq0SN3brpGXtxAcSOSxwz9i6vf
X-Gm-Gg: AZFdTZerXbjcub41As+WSroWyhCF2waabKzZmaNtXLZMBwqae6qI+VVxKWnXXkNIs5j
	IVkqKriWWwo3t68w5R6Tl1xD9WF/3lbeGF6cw5APjMAD1Gae2+hmr8geRsX0llt6R2RnpA4s1wZ
	qO3TzVXwzydm3gGhpDJjfhWs6evBUeYo+6ILT5+nhH+zKukGoPrCjtVggVt5xAhmQPji/p6A+RK
	TZ2+ImwtEr1YdigX4U1XYDV4RYlT4sHwTvvQJS5Q6z0/vQnxEjI37AUN7QsvLON4WyaEUyQbNG/
	2DUdkK3alFkLq9lEJVa8laB1/6AF/yODi5+cMnxIw1LClCSIOoyBaGWCXmUl4XWoZq+wzQpn8Bq
	Lkvxo5rRPccriyAWswaJ5S14Tnxvddaua+7E/0ajrCkennyooeaWZ0zbF1PmGDKwcTulSd7zjNA
	DcZ5AZ6Jxiie4sQmPVkJ6DDvpzsVmsC/IZ87DceGn/XRtFpVimRmO6xdcjn767tCgxxODuOTDNT
	ujRovg1s6BwGUK3sUbZk0LnFrqDw8XJZbcF27q2McAAeSI8aeNy12Jq0bYx8af060z2OaN2voU6
	IdFXAkGaNjA7btVkH8PJ5g9NIOA1KLvD3kntFzTNfIFmVwHRQTBn3zzKAL3iXLXr8tP6Dt2CFEG
	/0cf0
X-Received: by 2002:a05:7300:231c:b0:385:3595:5e87 with SMTP id 5a478bee46e88-389fc944554mr6790068eec.16.1797242595652;
        Mon, 14 Dec 2026 02:03:15 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:03:15 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>
Subject: [PATCH RESEND v3 6/6] arm64: dts: qcom: sm8250-hdk: Add PM8150b LEDs
Date: Mon, 14 Dec 2026 18:02:25 +0800
Message-ID: <20261214100225.2115624-7-dc_redstone@outlook.com>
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

There are 2 LEDs controlled by PM8150b on sm8250-hdk
which are not added in the dts file.
The LED1 is for heartbeat indicator,
the LED2 is for wifi activity.

Enable the LED controller of PM8150b,
add the LED nodes with proper triggers into it.

Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index f25447f1d..58b58fca4 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -7,6 +7,7 @@
 
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include <dt-bindings/usb/pd.h>
+#include <dt-bindings/leds/common.h>
 #include "sm8250.dtsi"
 #include "pm8150.dtsi"
 #include "pm8150b.dtsi"
@@ -618,6 +619,24 @@ &pcie2_phy {
 	status = "okay";
 };
 
+&pm8150b_lpg {
+	status = "okay";
+
+	led@1 {
+		reg = <1>;
+		function = LED_FUNCTION_HEARTBEAT;
+		color = <LED_COLOR_ID_GREEN>;
+		linux,default-trigger = "heartbeat";
+	};
+
+	led@2 {
+		reg = <2>;
+		function = LED_FUNCTION_WLAN;
+		color = <LED_COLOR_ID_RED>;
+		linux,default-trigger = "phy0tx";
+	};
+};
+
 &pm8150b_typec {
 	status = "okay";
 
-- 
2.47.3

