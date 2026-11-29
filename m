Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975202;
	b=TdB87e6rVbjHMZE1LT19aGr+oM7unmKBpj85WaSnOH59Y9/gMPSQsSTZ9Z3dSGOgaJMc
	 V/1lnZQ3+aupe7F5j2yTa06KoRaySkbu7RMD1DwnChR6MiPp5HHyULsw/NhNsDra+aDID
	 gsiGDk/qCXSIgTDOAUHvNMK4waM7qMHbN4v83Z5i973ylYfW6o+oG4hPIvlZ7G/s5BBAO
	 yZEw5oiMMPpITymwm8Wcg0G3eufLSBTR2ZlV/Astppp4210JwCQYn7CKB0MVsXPauqlt3
	 OOCu+bLNdhvC2YDqXqb6hi4D3JZzErPM88CwP9oFPf11vgZBE7LwN1/1h6tIREhvmBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0CHFRuafUynGS8cX+0bs7p+Kn/sWqcssTifWJQgjZv4=;
	b=lrCV0rQ2RM6u0Sio45JOaWb5Yls+Wl1QFadcLldEHF/4b22jMBmz7sLAdnqyI59FlBF3
	 uWBrlM+AyueAJJQ0JcAXBpP2vlGzbQ0KRZ4ugHydaaDCFkMX6x8Giu6dFLy/xsOAX3C/r
	 GODldob0dqEwO93vKjnmSTRYLKqKijLRtTMEDZdgtUIOTyfo27wSbkGD2oqHEVxj3Lc8K
	 IWbrSkeAqeaK23wAUA0Y/wvhojlNJUahSd/KEb1of7Kp+eRp2x628Yk96TVGb/KALMtOm
	 ih2zC+Ge5pAXxpW114LIKgoHDMPDJJfKDOuOqzb68WZHW+IRa74V8JT0W2rvpc0NnhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sr+rNubm;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E5B3606A689
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 18:00:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E5B3606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sr+rNubm
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1587285866b.0
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 10:00:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795975199; x=1796579999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CHFRuafUynGS8cX+0bs7p+Kn/sWqcssTifWJQgjZv4=;
        b=sr+rNubmHYjm4Qr0oprJyQo458+tIVM2mrq4cD0+l5WaH7e0yEeVVqizdwPFQHX5AU
         /SOLw83wu2g7QhaFUT/stNKcF0b3YFXEatsvSFvai9IACtzvMstst7v1Imag+1sHLYXv
         i/L95x1yxGRSbxHDrROuVAnpAuxFVxBoddybgSwIPpd2GcK9XJZcQb6dR0BGMcK/fVAC
         KXjYwbIf4w4eVbKGD6i0DRUt4QDI0ngR8XPBp0oPHvnmmIG30Sti0FQRXCy+8BM5/NNk
         w4Rfx7n97SmkMV3BLG1vxmwPh9kQjwOMNwUAihn6xu2nw/I4YqHSgs6nfT8YbSYBxrLm
         N5Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975199; x=1796579999;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CHFRuafUynGS8cX+0bs7p+Kn/sWqcssTifWJQgjZv4=;
        b=Na1He7eyG/vQCaVOVIc93Htw5m9nVf+hEdJG8MVTK7JrkvM83f+edmyLhVzSWBB3pt
         /8cbp9Btg3qdMTxEXwuokYFFB4qVJIjurT0BObZ6zfmlccGUxJDsGlxk933V2iiV+6p0
         YWGbINZ9mdrwRec1m9GGxqRN38m5bbdIXjOnrJGDFNKY/TytYlq22gx2mueZoH1/s3pM
         ecehCCSuVe8enJwsao5lYHR7g+5t/JgZdCzynPuT6LtQmPJURf22yCFnqy+McSW0TMF8
         knWLddfeD4gsAPNRc7obF/jCeq2VfM+b+SRZ0sikThaf0e7vhVLVbf9nruTAmrGrLbdZ
         ciMw==
X-Forwarded-Encrypted: i=1; AL+hErEshpYzbVDTVt3ekvdwS5cMjTDTFbtHgCCC/JZEFz2+XFn57RYlwJK2YbuwJYvjxOjc3gFxLhrpy/1/@vger.kernel.org
X-Gm-Message-State: APuU4Z+P4g5nTwG6Vl7+vOcI0rSsHlbmNcMptcaQbKhQAa/KVg/iok1n
	54N5zICgsTjvhHrZ6kbGMq+U8jf7uiSkrB7xPjCwFGdt9HK7DTw2S7tOCiRcfHlwnw==
X-Gm-Gg: AZFdTZepWOetPJzioPYPr4dW29F5IuinWrQumB6hF1OTM79Npeeco8b41Rj1ii/axgo
	3PVmuvMwFqDCyI7ZK8+fFpk2V/kX3e4b+KYdtl246VZflWLktrGq/Dt9U1A6TnkC+pP6KsACRuU
	08MrKR12UP8SbwuhmcmGIKfo0qZKFIwFuxJj5Ql5a2MNakz/H54lbzZNZbiEHdBx2kQuqY0oVPd
	eGP6saEf0dyS8SEoWLeNELbSZBRYjE1VS7daSDLDXyKJPE7CN3RcZbp9gm/EFVvXGDqonhuGcCe
	xvXTjRQ88FnqjviCbADKFjs33X7DRJOPWkAp64UrDfL7DZuq/XyG5pMSezRf1NschJJLGbV0OLj
	F8rwcmTlBGXOttcIGxeA7bwGc52oE4khLrCSmkPTS2oy6uSGi8GBdJHzZFQAP+9RqQFMK/kNzbp
	bW03FDh1U4g8dDG7HZZ5pF/sSTBu444OojIDXsGiY/KMA/gQx9NE7tCpMGg1nQMFYmAAYg+Fklk
	ezglaqXaMoSniGFyT2E0M8Ji18FyE1bFKL68DBajZrRtQZKOVlEZBkwE040aGJwZlXB/TbO4q0w
	drGQA5svtUbueB5+kjeEk75bwvE5rzzlwyFXYSu1T3TOr5tNTwKJHsnyTpyVrkLqPvGOtEXQtV5
	CRGAW7pM+VcQXkpewQYQamtrzG3paZpkCvTCLKrjuCGTAXLWEsf9uVNxbY3f95Y10jZoMbsO79f
	VZdxIthZ6h3qyoXuwxXnsHgnUSbB2FYnluXL3vCLQ01lAK+OZSU3vBF8IcZw6Hvhgz1OiVJoGat
	yAiU8A4xVnqXy1izaqOT5GZ/oPyjaSpAuBu7F+qMf8a1C9yDGPEQEFrs5LoNmjxkHxxnFVqaDjW
	+AC/x0N1CR1E
X-Received: by 2002:a17:907:7fa1:b0:c45:c030:732a with SMTP id a640c23a62f3a-c513ac6169emr2489441866b.35.1795975199451;
        Sun, 29 Nov 2026 09:59:59 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef93c3sm436450166b.18.2026.11.29.09.59.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 09:59:58 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Bartosz Golaszewski <brgl@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dt-bindings: pinctrl: qcom,ipq6018: correct the function list
Date: Sun, 29 Nov 2026 18:59:57 +0100
Message-ID: <20261129175957.2591505-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The function enum of the IPQ6018 TLMM does not match the functions of
pinctrl-ipq6018.c, which have not changed since the driver was added.
83 of the driver's 122 functions are missing, among them mdc, mdio, the
pwm, mac, pcie0 and audio functions and blsp3_uart to blsp5_uart, the
eight qdss_cti_trig_* functions are spelled qdss_ctitrig_*, and 91 of
the listed names, such as cam_mclk0 and gsm0_tx0, are not functions of
the driver. A board that muxes its MDIO, PWM or PCIe wake pins fails
dtbs_check although the driver accepts the node.

Replace the enum with the functions of the driver.

Fixes: eed1015c4c42 ("dt-bindings: pinctrl: qcom: Add ipq6018 pinctrl bindings")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---

Notes:
    Found with dtbs_check on OpenWrt's IPQ6018 board files while porting
    OpenWrt to v7.4. The in-tree ipq6018-cp01-c1 uses only blsp0_spi,
    blsp2_i2c, blsp2_uart and qpic_pad, which are in both lists, and checks
    clean before and after the change. dt_binding_check of this schema
    passes, and dtbs_check of a test board file that muxes mdc, mdio,
    pwm00, pcie0_wake and blsp3_uart reports all four states before the
    change and none after it.
    I used Claude (Anthropic) to help write these patches.

 .../pinctrl/qcom,ipq6018-pinctrl.yaml         | 48 +++++++++----------
 1 file changed, 22 insertions(+), 26 deletions(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml
index ed00fbaec1..12a1dc9a30 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,ipq6018-pinctrl.yaml
@@ -57,32 +57,28 @@ $defs:
         description:
           Specify the alternative function to be configured for the specified
           pins.
-        enum: [ adsp_ext, alsp_int, atest_bbrx0, atest_bbrx1, atest_char,
-                atest_char0, atest_char1, atest_char2, atest_char3, atest_combodac,
-                atest_gpsadc0, atest_gpsadc1, atest_tsens, atest_wlan0,
-                atest_wlan1, backlight_en, bimc_dte0, bimc_dte1, blsp0_i2c, blsp1_i2c,
-                blsp2_i2c, blsp3_i2c, blsp4_i2c, blsp5_i2c, blsp0_spi, blsp1_spi,
-                blsp1_spi_cs1, blsp1_spi_cs2, blsp1_spi_cs3, blsp2_spi,
-                blsp2_spi_cs1, blsp2_spi_cs2, blsp2_spi_cs3, blsp3_spi,
-                blsp3_spi_cs1, blsp3_spi_cs2, blsp3_spi_cs3, blsp4_spi, blsp5_spi,
-                blsp0_uart, blsp1_uart, blsp2_uart, blsp1_uim, blsp2_uim, cam1_rst,
-                cam1_standby, cam_mclk0, cam_mclk1, cci_async, cci_i2c, cci_timer0,
-                cci_timer1, cci_timer2, cdc_pdm0, codec_mad, dbg_out, display_5v,
-                dmic0_clk, dmic0_data, dsi_rst, ebi0_wrcdc, euro_us, ext_lpass,
-                flash_strobe, gcc_gp1_clk_a, gcc_gp1_clk_b, gcc_gp2_clk_a,
-                gcc_gp2_clk_b, gcc_gp3_clk_a, gcc_gp3_clk_b, gpio, gsm0_tx0,
-                gsm0_tx1, gsm1_tx0, gsm1_tx1, gyro_accl, kpsns0, kpsns1, kpsns2,
-                ldo_en, ldo_update, mag_int, mdp_vsync, modem_tsync, m_voc,
-                nav_pps, nav_tsync, pa_indicator, pbs0, pbs1, pbs2, pri_mi2s,
-                pri_mi2s_ws, prng_rosc, pwr_crypto_enabled_a, pwr_crypto_enabled_b,
-                pwr_modem_enabled_a, pwr_modem_enabled_b, pwr_nav_enabled_a,
-                pwr_nav_enabled_b, qdss_ctitrig_in_a0, qdss_ctitrig_in_a1,
-                qdss_ctitrig_in_b0, qdss_ctitrig_in_b1, qdss_ctitrig_out_a0,
-                qdss_ctitrig_out_a1, qdss_ctitrig_out_b0, qdss_ctitrig_out_b1,
-                qdss_traceclk_a, qdss_traceclk_b, qdss_tracectl_a, qdss_tracectl_b,
-                qdss_tracedata_a, qdss_tracedata_b, qpic_pad, reset_n, sd_card,
-                sd_write, sec_mi2s, smb_int, ssbi_wtr0, ssbi_wtr1, uim1, uim2,
-                uim3, uim_batt, wcss_bt, wcss_fm, wcss_wlan, webcam1_rst ]
+        enum: [ atest_char, atest_char0, atest_char1, atest_char2, atest_char3,
+                audio0, audio1, audio2, audio3, audio_rxbclk, audio_rxfsync,
+                audio_rxmclk, audio_rxmclkin, audio_txbclk, audio_txfsync,
+                audio_txmclk, audio_txmclkin, blsp0_i2c, blsp0_spi, blsp0_uart,
+                blsp1_i2c, blsp1_spi, blsp1_uart, blsp2_i2c, blsp2_spi,
+                blsp2_uart, blsp3_i2c, blsp3_spi, blsp3_uart, blsp4_i2c,
+                blsp4_spi, blsp4_uart, blsp5_i2c, blsp5_uart, burn0, burn1,
+                cri_trng, cri_trng0, cri_trng1, cxc0, cxc1, dbg_out,
+                gcc_plltest, gcc_tlmm, gpio, lpass_aud, lpass_aud0, lpass_aud1,
+                lpass_aud2, lpass_pcm, lpass_pdm, mac00, mac01, mac10, mac11,
+                mac12, mac13, mac20, mac21, mdc, mdio, pcie0_clk, pcie0_rst,
+                pcie0_wake, prng_rosc, pta1_0, pta1_1, pta1_2, pta2_0, pta2_1,
+                pta2_2, pwm00, pwm01, pwm02, pwm03, pwm04, pwm10, pwm11, pwm12,
+                pwm13, pwm14, pwm20, pwm21, pwm22, pwm23, pwm24, pwm30, pwm31,
+                pwm32, pwm33, qdss_cti_trig_in_a0, qdss_cti_trig_in_a1,
+                qdss_cti_trig_in_b0, qdss_cti_trig_in_b1, qdss_cti_trig_out_a0,
+                qdss_cti_trig_out_a1, qdss_cti_trig_out_b0,
+                qdss_cti_trig_out_b1, qdss_traceclk_a, qdss_traceclk_b,
+                qdss_tracectl_a, qdss_tracectl_b, qdss_tracedata_a,
+                qdss_tracedata_b, qpic_pad, rx0, rx1, rx_swrm, rx_swrm0,
+                rx_swrm1, sd_card, sd_write, tsens_max, tx_swrm, tx_swrm0,
+                tx_swrm1, tx_swrm2, wci20, wci21, wci22, wci23, wsa_swrm ]
 
     required:
       - pins

base-commit: d1e44b75cd10eead6750f929e3cf68febab8586a
-- 
2.53.0

