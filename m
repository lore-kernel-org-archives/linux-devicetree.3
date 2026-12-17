Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797495761;
	b=U93ugq/f/Nn/2vPAmnzsnK8pEyAqHG/ra2a4JF8cZMaEHsNA3wlD8hNZVcC1qhCwo8E2
	 xmiLBGBu6mOK+twLK3F7i6z7sYuBd+P2Kx08H4BEdbxFvBDvjUtmK4z8hMNwzZS9RzymW
	 1mrGQo/xM7meWo3hApMebL66QNeDd6/YL8b67a9N2ivLs2n+QhmsGxjeMlJPUg3JFq6L6
	 DvsToq6cr1Gvr983I6tf0L6LAILxDOTlDt389+B111ZklvsniVgK535s5zMczFzCDwE5i
	 mhTHYZ4Lh6oiwe29qJCkFWwqDHFMB7D3Hm4p6L1o1/OqqMGNgPIzowpo8Mt2FFmXMYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797495761;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rVx9vPGgtlAyvRMKDKuWf4DATpgX/yv02QzmOc0r/ws=;
	b=OuGQpwKRiwGvUBqIUaZBdZMJmsnZgS33KaypKSp16VUpjYpEVy2UY+9+dCw5O742upv9
	 sGhi3+JmuYgonr8xXsHZOFPLuGVNtcNkAan99frPGBHyTy+BBo/rGTiZum+lq45/clo/T
	 7p6huR5oBLfS5CTRxGdIR4Mnbfmwkuei+xs87vGWPhGdoqeax8pIQi4dckRuT/AhAKeP5
	 0CmKc0Zm25/WP/pn365Pwk9pRkviKKqMoVdXZdEfQtuw1SCKAaS3AabwdJH26EjJPwBq2
	 Bd1Z4KHvstx7Xu1L7R1icFZoUdGp39cN6yrriDMEyA4Rwvd2L434qOd7DfBqE+oFIQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIKYVfIs;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C804606A32D
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C804606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EIKYVfIs
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b959916493so57470a91.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495761; x=1798100561; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rVx9vPGgtlAyvRMKDKuWf4DATpgX/yv02QzmOc0r/ws=;
        b=EIKYVfIscqnvCjVJmLCUbhF366zbbrsqhzxO2BvidxR+9Ckr2MUmHkQVhF0Sx12twI
         SBe/fcZeAVvmMEES7bBAVzztgdViYzh827XQgEhuXCIjQTvEuzjJmOwHg0iQVxGvP00z
         5FG2E8PGNJNoMauQc0Oe6HXBDmVZVg+0ozmpHZpRmAjZs6SsmMZaro8RSkPrEebDAm3Y
         bAIP7+BvXA8ZnIYMJM0ity4YVwFhmbddUQq3Zh2XzRlkr2XW2eYiSnFmFYyherav2nSG
         BE3pPAbPJ+ZZWytZ6cNx+OyCRLDe8nO6pM1cnCYCeQYgN9Cv4w5ieJXbZiTBkRmPIc0b
         AKKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495761; x=1798100561;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rVx9vPGgtlAyvRMKDKuWf4DATpgX/yv02QzmOc0r/ws=;
        b=aFhpfKBV6zEodbdZXXpzDdNgg+D2+1HpFPWSL3WBLOiAl7Jgh3RCAPeuZUGNCOOWLI
         /EKvPUvENEiF3wJY3iGquss/tcJMODysin1/MT8M32mptEc+VTIBjhmMnbg4ekBckoaP
         FcPPeahJkEd6CjPIcb9FrV9CF+LLKKXyL4OaADuB3D5+2yOOb+faYKy0atTG8GOGDO27
         8obpM87WzFL1uj9DhcIvph2NYeDOnfSRYmtpvo9vey/UY10uxBzvWVIWqmBDnTa/Jwbx
         aSSds/8KF4RFxKvI9F+jJsexsPUXu6EunbiUa6MK+fhbJat4U1BnOe1cIzNBurfQE8/g
         uLPg==
X-Forwarded-Encrypted: i=1; AL+hErGvci4bbLHFmZiHCJEesfucuZnM4xKHXGD0g3+q+2sLhrIJaXRfAD7ONOE1qgMeZ9mnBWdzRejmuH0i@vger.kernel.org
X-Gm-Message-State: AB4q+uEAyjWbtEbAb7+yeDtVYPWdu2C5M9ZO5LcFBdVYW3gtB8wrC2TB
	16I93fP+igiEWSi8pi1cc7Q6MDcg+UZjOUv+N2TErKVafG9f0K1SSPno
X-Gm-Gg: AZFdTZetkOMZrj25tPtCOYbhlVQoxGjrMOBwu2CLr7ZDbSyhY8OA4esuiA0oymYblKI
	19F0g1ZPQRzE/2Ul9lhaOiXp2brRdW8fOhJPD8jnK+yNRFH5yLFyy1WVY0YIA4zKv1bbkxcAe91
	xwTFHc6OXisQZWGmyjdNj4UYd4CFVNeNbwWFIyIHYUsacg+C3yFP3qM5d+HSlBzLAPJ0OTezcV6
	CjgMLYGpNlz141EIMQJbUsGrw92/teMHxLe0w9+JNcXQLVC99693UU2eu+wSPj3JggpVXLBoh9X
	9IBTpi8LEfsMgkIi1soKo7IXeqMmZ+4lgmdQha/CpCLzuU4NEZvkSTHojxlryXntS7/VByWTAN+
	s5Vl6wAM/NEOTCM9zKjtMIeBq+7lKBvxvUnl4zi3b2Up4iWovA6CSeck96wNpBKlhLi+YhFeFWS
	pSRbWk03An0PtIk7nsR0ry7elcUs1ItBQfTNL17RZjHtZpiV93eI+9nkdKdKl3QgQcyeFVuDrBP
	7spnGYRysaJbSm/wBa0FX226Tgku21PvldvkxD9Elp8HesSHGWk+tIgVK6jNwGGAexBqevg/6eB
	EaCxujC/F/O/RNaODCbbCq/82q+LnKHTAFGQ68HR5icYLGdGt66Lrp8=
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr1462964a91.0.1797495760676;
        Thu, 17 Dec 2026 00:22:40 -0800 (PST)
Received: from localhost.localdomain ([240e:36d:b07:b1e0::a60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c3esm7417094b3a.11.2026.12.17.00.22.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:22:40 -0800 (PST)
From: Jianfeng Liu <liujianfeng1994@gmail.com>
To: linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org
Cc: lujianhua000@gmail.com,
	fshao@chromium.org,
	Jianfeng Liu <liujianfeng1994@gmail.com>,
	Alexander Sowarka <alexander.sowarka@linaro.org>,
	Alexey Charkov <alchark@flipper.net>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Matthias Kaehlcke <mka@chromium.org>,
	Rudi Heitbaum <rudi@heitbaum.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Subject: [PATCH v2 2/2] usb: misc: onboard_usb_dev: Add Xiaomi Elish keyboard MCU support
Date: Thu, 17 Dec 2026 16:21:57 +0800
Message-ID: <20261217082218.451648-3-liujianfeng1994@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217082218.451648-1-liujianfeng1994@gmail.com>
References: <20261217082218.451648-1-liujianfeng1994@gmail.com>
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

The Elish keyboard MCU is a Nanosic WN8031F that enumerates as
3206:3ffc. It needs two supplies enabled before enumeration: 3.3 V
on VDDH and switched 1.8 V on DVDDH_BE1.

Register it with onboard_usb_dev so the platform side enables both
supplies. As a non-hub device it remains powered during system sleep.

Signed-off-by: Jianfeng Liu <liujianfeng1994@gmail.com>
---

Changes in v2:
- Name the USB vendor constant for Nanosic, per Fei Shao.
- Split the board DTS and the functional HID driver from the USB series.

 drivers/usb/misc/onboard_usb_dev.c | 2 ++
 drivers/usb/misc/onboard_usb_dev.h | 6 ++++++
 2 files changed, 8 insertions(+)

diff --git a/drivers/usb/misc/onboard_usb_dev.c b/drivers/usb/misc/onboard_usb_dev.c
index 20ae3fbbf6f9b..e264dd2c184b4 100644
--- a/drivers/usb/misc/onboard_usb_dev.c
+++ b/drivers/usb/misc/onboard_usb_dev.c
@@ -585,6 +585,7 @@ static struct platform_driver onboard_dev_driver = {
 #define VENDOR_ID_GENESYS	0x05e3
 #define VENDOR_ID_JMICRON	0x152d
 #define VENDOR_ID_MICROCHIP	0x0424
+#define VENDOR_ID_NANOSIC	0x3206
 #define VENDOR_ID_PARADE	0x1da0
 #define VENDOR_ID_PROLIFIC	0x067b
 #define VENDOR_ID_REALTEK	0x0bda
@@ -697,6 +698,7 @@ static const struct usb_device_id onboard_dev_id_table[] = {
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x2744) }, /* USB5744 USB 2.0 HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x4604) }, /* USB4604 HSIC HUB */
 	{ USB_DEVICE(VENDOR_ID_MICROCHIP, 0x5744) }, /* USB5744 USB 3.0 HUB */
+	{ USB_DEVICE(VENDOR_ID_NANOSIC, 0x3ffc) }, /* Xiaomi Elish keyboard MCU */
 	{ USB_DEVICE(VENDOR_ID_PARADE, 0x5511) }, /* PS5511 USB 3.2 */
 	{ USB_DEVICE(VENDOR_ID_PARADE, 0x55a1) }, /* PS5511 USB 2.0 */
 	{ USB_DEVICE(VENDOR_ID_PROLIFIC, 0x2775) }, /* PL2775 USB 3.0 SATA bridge */
diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index d08f1778647fd..d353cf000d878 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -177,6 +177,11 @@ static const struct onboard_dev_pdata rockchip_rk1808_data = {
 	.is_hub = false,
 };
 
+static const struct onboard_dev_pdata xiaomi_elish_keyboard_data = {
+	.num_supplies = 2,
+	.supply_names = { "vddh", "dvddh" },
+};
+
 static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb-a-connector", .data = &usb_a_conn_data, },
 	{ .compatible = "usb424,2412", .data = &microchip_usb424_data, },
@@ -225,6 +230,7 @@ static const struct of_device_id onboard_dev_match[] = {
 	{ .compatible = "usb20b1,0013", .data = &xmos_xvf3500_data, },
 	{ .compatible = "usb2207,1808", .data = &rockchip_rk1808_data, },
 	{ .compatible = "usb2207,180a", .data = &rockchip_rk1808_data, },
+	{ .compatible = "usb3206,3ffc", .data = &xiaomi_elish_keyboard_data, },
 	{ .compatible = "usb3431,6241", .data = &corechips_sl6341_data, },
 	{ .compatible = "usb3431,6341", .data = &corechips_sl6341_data, },
 	{ .compatible = "usb5986,1198", .data = &bison_intcamera_data, },
-- 
2.47.3

