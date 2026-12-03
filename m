Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796328600;
	b=YK6PW+kXK8aLO415DbbiBa+kOmiAgOjXP9yCkz3/gmLfc6/3DZYdX6QlSFq3aoUI2TmY
	 ZxsTeT21JdohsPBkpZL2KW7JJAtQvbRROjaJvNVoLkPq6fZqkbPH9qC672xsBdISxHsIL
	 Vocs9SgIVeKlpdRKlKwhBDKa55HFIgsuYf9AhdHEUhv65qTJQQzWx9fuanjQfk39hjOKy
	 Lt6GJ/liCLlEE1YoZOkQuzhXOlh2YZvmXQJ+SlS2cwy1qOPH04fUCfrPIvZ8A+lByEpDR
	 JZNz0UYPVryt/GOFD1UhOdrFyhrL0PHh0MEGi58I3HNh/z66NHSHL0JozClS7sMCGpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796328600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
	b=fgCxJlHXHBfC0PqQydRQYP+Zc/mCBHT/bUzReRrotm5mgFnWZ6lHDBDfBRdNs4pz38yt
	 RinVpNYycDP+v7hnRHql0jW8WKq5/oZXLuKP9zYyGDRs+7sWR87ruvv+LPQC6HKWYxcD5
	 V8ZDfRSBsAYvOiU3iWizaZQtTC+swY9YI+tgSpRoWT3Wq3hrTaq6F4bUS/ScNJytggc2I
	 XuGkHgHQNI5ud+AzdTSCZq63sHCwarttYz47Eg9AVJhCSmlB2VZR3FYQNn6w4kDXBbDcL
	 AmViMuKp7dIK7HpiJxU6tyW12i9G3L23Lsf8cn/KkguuE6oEFo0LK/sDoFPAn7mz+rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=BagrEJhW;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95CBC60A2617
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 20:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95CBC60A2617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=BagrEJhW
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4b8587b395aso147381fac.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 12:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796328598; x=1796933398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
        b=BagrEJhWN3Cu1x3kuN2gqf1egJN5xLXhumBEzsZ+ORFNWNqy8SRI/7uaS87W1G2yls
         IWiS2HGREUfGkHvGO2MDsdQhyi3aBgqwFuIKo6t6/UpwZULRvMaIN81BtlIbhZhIfHc8
         VunST4LjtSL8CnCQTG9DkN27QuOPvjv7l/xCfgfszN507X1fDu9HDDrEAT4qX/UZfaV+
         tCGON+CcmWBCGmzAcLKLTtfFREi7jWVa5TAnHo/UmjNQD0XoORmZDIZIo4WETuzsnXWy
         /WrqGW2Np30NkxRsqKRatta2LNpDb8HKfXVMKSontu5tI4NrII54frKDlisjadu80cNI
         MrKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796328598; x=1796933398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wG0eZqQEr/nBmAHo5g0y3dMs4K78fu8/M7/447Q1aZc=;
        b=xFtdEszPEzDyu099NN21JIg3uUwWEKcfhV7ZVexIrNH+ml5AsXAm/Dq7MsZLuu8bV9
         tql4mMVRbp8nPlmUh51zfnqMvBvCCVEDYq0yBjsZtj8CP0LOhXjALwtZsoqk0Xp4lgq9
         7LUf+HjirsOdThvvsJGXOGRs6Esun+R6f4h0CK1rUyJOZ4AoEohfvGvM0w4X2VwMTe2u
         TosKcK9BqRQZA4LcSowxviw4UdaTc7ndum6eKk15y3rHQSupXrs/t/7hYK6ZlOl76PKk
         INwPx86PO1xQPD2SF52MnQW8Hzp7YFDRt+L+XRW+s/BbK/Nmyc0L2aRSqLyhVgg1RQlZ
         vSbg==
X-Forwarded-Encrypted: i=1; AL+hErGk+MUc4U9VJ6Qo/pTYctZACH19GOZ1AG6mPuUd45seI2fyz4nZhCfeacPS0ef4zXYDi9D4p+hwi1yQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+hCZk01aAb1sleBL+Ge1S9Q/evsCHWWPgxd5XBUAidgYGcXQW7
	ZeWHjSQmoQnlL7eDNYEA8IocZBr1Mfa+8iOmfULH/NMRXOXiq3lp2D0UKVX15/7iiMg=
X-Gm-Gg: AZFdTZdsJEQrrnH28F6kIRQ1Y/8LfOV3blhvN47skOdRNtXX0VAdE/tVTPC/re9Cyvp
	SiII0hvPfoouRkIJNRP+NqLDeIgyDuuZQniPVanhIBfyexaOVnMMLJAccfffbknK0O9olh7BTFR
	/DOfFHdXBXh1mTmaJ4US2ymU9Bx7FgybymRW2kGD35hyZZQppda7sncaoB4No6Bz1x5BeOmw7Q8
	R5sUZiwwfMt7RbeXdCMFGlHlvIn4t65OBZu83QQa7A+g18IgFHMt5Ju1UuHw9ckqJiCe2GZm+0V
	DhFw2ZwKUHo8KcG8yXrRRvxoBfsmTcin8hUvz6ivq72SVedIqx2XsGDFQWg0P+cclWl0ytRllAF
	F1TdRQggRvyW3ck6SHefxuPL1edpfYWTGJZRwDnuCS6XSKWfjeR+Our9kATfuBnqfG6IfTfO7CL
	0YYkgHGU5BTnWN2+elCr+vB/duaIZLlKKZlHR60nOaExqZmauhGSPfaxh1vffC23XgcMBqFaYnr
	YwkKJ+i7DUv7uBkU4jAUH8OCmeMMEXf8N8jsImf7n39hE+UCWKay1FyYRmdKUhvf+dUJ4Sb026D
	98tk4kt2WcRpyDApn4S4zbWvLkyPEJV8keKj
X-Received: by 2002:a05:687c:41db:10b0:4cd:bcc8:97af with SMTP id 586e51a60fabf-4cdbcc8981emr17696269fac.7.1796328598624;
        Thu, 03 Dec 2026 12:09:58 -0800 (PST)
Received: from zippy.localdomain ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bd3008160dsm42590227fac.16.2026.12.03.12.09.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 12:09:58 -0800 (PST)
From: Alex Elder <elder@riscstar.com>
To: sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	arnd@arndb.de,
	gregkh@linuxfoundation.org
Cc: daniel@riscstar.com,
	mohd.anwar@oss.qualcomm.com,
	lorenzo.bianconi@oss.qualcomm.com,
	fabrice.gasnier@foss.st.com,
	alexandre.torgue@foss.st.com,
	marex@nabladev.com,
	changhuang.liang@starfivetech.com,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 4/4] arm64: dts: qcom: qcs6490-rb3gen2: add TC9564 clock node
Date: Thu,  3 Dec 2026 14:09:47 -0600
Message-ID: <20261203200948.1595470-5-elder@riscstar.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203200948.1595470-1-elder@riscstar.com>
References: <20261203200948.1595470-1-elder@riscstar.com>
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

Add a node for the clock and reset controller found within the
Toshiba TC9564 SoC.  Also add a node representing the fixed
rate 25 MHz crystal that supplies the chip.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Co-developed-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Daniel Thompson <daniel@riscstar.com>
Signed-off-by: Alex Elder <elder@riscstar.com>
---
 arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
index 682bcbc0b466b..87035745b6720 100644
--- a/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
+++ b/arch/arm64/boot/dts/qcom/qcs6490-rb3gen2.dts
@@ -49,6 +49,13 @@ mcp2518fd_osc: can-clk {
 			clock-frequency = <40000000>;
 			#clock-cells = <0>;
 		};
+
+		tc9564_xo_board: clock-25000000 {
+			compatible = "fixed-clock";
+			#clock-cells = <0>;
+			clock-frequency = <25000000>;
+			clock-output-names = "tc9564_xo_board";
+		};
 	};
 
 	dp-connector {
@@ -969,6 +976,14 @@ pci-ep-bus@4 {
 					#size-cells = <1>;
 					/* Map 0x0-0x1fffff to BAR 4 */
 					ranges = <0x0  0x4 0x0 0x0  0x200000>;
+
+					clock-controller@1004 {
+						compatible = "toshiba,tc9564-clock";
+						reg = <0x1004 0x10>;
+						clocks = <&tc9564_xo_board>;
+						#clock-cells = <1>;
+						#reset-cells = <1>;
+					};
 				};
 			};
 
-- 
2.53.0

