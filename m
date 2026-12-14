Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242589;
	b=3uXiYtLmWV1ECCWb9dtluX2cnXZ4iRwEfJsmli8D0DpmAxotS9L8748ZtftCjjBKdXX4
	 o5tLpqbpqfR/gETjZ6d9DfUcs1gRr/cXQ0txV5Owk8gUVCKa2/Of7b5G7/qUk64Ziu4Oo
	 pOINOY/Cj6Cs7OljzHQufZbVdBcHlm7zhmqbW1IWhqCmtSWUlw61I9zxxEDQLqoHPr72k
	 wW9ujbUS+F7k5F+quSMLO62KRczZUprTPvOkUfIMJWSNE+yBSQ2nmWqq3aAICERct5Z9t
	 Cx1upFWszSw5rMcXclZvpHl+U8RGvS3wkeq4ubwqZvKHjwdFZfOOd1paKljjtMDibeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bLVb6wA6hpXv4ng1CXTKPHF6TirtWtpxB3LCEmyOUF8=;
	b=tf6zgggM4p2GSq4cdYf66u6c7HnzFurDtBl0+sROuJ9BugiUIl6OkfAm+LM1Ux6AGwfa
	 fRtJt2RYeagsg879MrVXAYd81yWPYvqkgQkhIkLjxFsOoPIXomsxVQ2QNxrfN5fg7Ahjh
	 84CihCrHooCSGL8xsTgF5y8s4cjGcH4C9p07fQOeB6HUyVVO9BKI5SsRzAg6mbPQPsB46
	 LU6BbrLE5A0s1ead1gIBfdPu0bro9pfIcoG7PR8D/us5WYzn6cy6zMg9P/6HkUeERDebO
	 XrVyg38YiUfhjooIPVYg05ltjCxb7Gb+wDPM7JvuTZ/AM4gLKkLaQGfrvNVs3yGAZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S8/GpdWe";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B8F606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9B8F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8/GpdWe
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385c497bf94so7653371eec.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242588; x=1797847388; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLVb6wA6hpXv4ng1CXTKPHF6TirtWtpxB3LCEmyOUF8=;
        b=S8/GpdWe/y5/2TnQ5GJhVDG2OvJQHz1xk45toCjOSuBE9eKBOGpnKJ/k4MofrvHSeD
         g6uhjALXBVhRIoIwrYV4JGsCtIfFqd4uQvOWlRNUbhLuEpHpTRD9SAsNPqG8bAUPZR+N
         K/giyDZLWGwMqwcIFhNUwp3raFh4/XKSlBhG7RTZohCwt9cmTiaPNbE6Rcp8idwdR9d1
         agsXD/X9giq5EedOly27qFfbNrRGABiYi67WOF3UgZMw4FjBpAru5SaGDolFNqvpFr91
         rHm6rIxSap6zccwsmTRRjGB+7wMXGOduqzBXMokn7mfVhNB+IZUMmooEwnKLB++jCZxY
         3Nzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242588; x=1797847388;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLVb6wA6hpXv4ng1CXTKPHF6TirtWtpxB3LCEmyOUF8=;
        b=GybkOIjPtPqdwBLScsG3uQms6lZZLgoyoQIzQRRQCHMxwmHqzwBc+zMs/566RSYp/k
         zZaBbdlKnBDnzsMHOMRIxWrsN7sz0pqxCaoZoe4kiOuCUczZsOgVIolkObm6cHHY3+qt
         wHHVhQ4BrZ1jUD1Iql+VPsHs4KcwBYIvTK01AsVVA7BJUuctmGv1VH1GyrUJYH42i0Eh
         Y/Dq5i+NixOtm23ZML2sSFiuzncxLV4JKIph2CnEiqEhxP1L0r6OkQukHtGnVDFrMYEe
         8kBC27hqSkqxaFrheTtkFch66Jr6IUCBZ6J2ZP+EIeU8Q9saa+f32vf+IiZsIkoErcbw
         DM4w==
X-Forwarded-Encrypted: i=1; AL+hErFZERi6o2AOgAfsdCmkBVQapwuiKc1+rirxP0EQocLXi1/sI3W9RiqexKOXyTSyA3EieNHbLMMcqMfh@vger.kernel.org
X-Gm-Message-State: AB4q+uFEMiwrKZ/99LmjgeIjxo6A+neMw1hirkhi+bguc7CFXSIF3tGv
	/za97K60hefu7ZyiSqUJhLh/qGEqEbbmwb8m0Gksm4GRLsUMXe90PS0n
X-Gm-Gg: AZFdTZecU8diS+sSYuRmRcZC/w0Da3UQk1x7gcn2IPWwJeqGd8RnOQLcAqQ+XheDkmz
	vhQzxw/bsM8SnHMB0T9Ce8WcaTrjwyOaP/QRdvjxpK+8po9E+6u8fxG83mmOnhOOvaIY1gf8WzV
	rFVzswVfyDluZBy617nAe/LOFHMK6QdwUEQ4VzzN8yPY7yes3OKhUzlD4SDKTMmFQcccRnnPqkV
	JqTiFStot8JZUjCLTA6V4cu/DRZqXfx6LCO4e0tfWgWjuA6aFYWtwQUoeqS/OPTWVLDdr544EQO
	sYQsFZYPEsYWpcq6sRtrXHvDCZPLOyriH37DXjwhQ39SmNRO6dq8VWN6AVmSBDHAAk0QrbNKsnK
	fjYX1LTG/ENsTEwGYrrVpuiG7Ad0W+TUL2Vcr4yXp3ZFb+lk/6HKT828pJTiQSQeUb4fIubRBw/
	MRHMAY6b7un0gNMcjyEPashtUTTgkotstpVnEtIcK3m1N6oB7rg1grTRrV/rNhOihxS08pjL32w
	DpZbW7L/hcfbowDfLl88KbLQQ6DTx9dU7Q49gxSPuZJEtT9dJ+wsGyW3hQHj33vhEg+YwNfIJaR
	EafBSM5V5g49WE5VL4T0rwYF+kRL7dhsbxgyWgucrr6zpuipkgCqv7foYQHr3PgrYoM+NuhRpEc
	IZpVB
X-Received: by 2002:a05:7301:3f18:b0:385:774:fb23 with SMTP id 5a478bee46e88-389f63128b3mr7583877eec.6.1797242587788;
        Mon, 14 Dec 2026 02:03:07 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.03.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:03:07 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>,
	KancyJoe <kancy2333@outlook.com>
Subject: [PATCH RESEND v3 4/6] arm64: dts: qcom: sm8250-hdk: Enable the PCIe ports
Date: Mon, 14 Dec 2026 18:02:23 +0800
Message-ID: <20261214100225.2115624-5-dc_redstone@outlook.com>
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

The sm8250-hdk has 2 PCIe ports which are not enabled in the dts.
The pcie0 is for the on-board ath11k WiFi/BT module;
while the pcie2 is for the M.2 connector.

Add the 3V3 regulator node for pcie2.
Enable the 2 pcie controllers and phys.

Co-developed-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: KancyJoe <kancy2333@outlook.com>
Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
index 1efa9d53e..fe89af067 100644
--- a/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
+++ b/arch/arm64/boot/dts/qcom/sm8250-hdk.dts
@@ -55,6 +55,15 @@ vph_pwr: vph-pwr-regulator {
 		regulator-max-microvolt = <3700000>;
 	};
 
+	vreg_3p3: vreg-3p3-regulator {
+		compatible = "regulator-fixed";
+		regulator-name = "vreg_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vreg_s4a_1p8: pm8150-s4 {
 		compatible = "regulator-fixed";
 		regulator-name = "vreg_s4a_1p8";
@@ -499,6 +508,30 @@ &mdss_dsi0_phy {
 	status = "okay";
 };
 
+&pcie0 {
+	status = "okay";
+};
+
+&pcie0_phy {
+	vdda-phy-supply = <&vreg_l5a_0p88>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+
+	status = "okay";
+};
+
+&pcie2 {
+	vddpe-3v3-supply = <&vreg_3p3>;
+
+	status = "okay";
+};
+
+&pcie2_phy {
+	vdda-phy-supply = <&vreg_l5a_0p88>;
+	vdda-pll-supply = <&vreg_l9a_1p2>;
+
+	status = "okay";
+};
+
 &pm8150b_typec {
 	status = "okay";
 
-- 
2.47.3

