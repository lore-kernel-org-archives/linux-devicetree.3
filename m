Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811514;
	b=gK5BMVrcXX+hI4ySXAFBlW5oC33Qg+HGwq8CsRJBkjvUJVqCQw8wYQu5edEjbYY1tzmd
	 LBXd0qmVYIefDit5fDC09iFyZeyXQC7JG/IT47fmUHbgmltstuhPR2wQtFaNlenuStTLa
	 HkvpuXr5MAZbT3AtDB4na8KNgNCeh4r2MhjqXokGTqQ27WzGp27D6eCAhcaEpjyluY0P2
	 CR/W580RKs+V1+7L6v1rn3AjU/1+PGVZDy4I8RsvFY1gFtOelD4Ab34LzulBpizV3vc7Y
	 CtDxGHLtGUI6JL9vzWDuACOSXSSdoQvWwxCMkJf3o/W4iejF28Px7RJ7QiU0hqPrueA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811514;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=voGeAeIzQi/DZLfIhIvOjTgSslHkLy4SSHTvCOmPUnY=;
	b=A/WDKRLPY2nl/nsJ4hgLNOPXvr7PVXBO5Lej0//jU/nxbZ03yaYW0JD4feJcFtoSg7ZS
	 UwRUWPa9DNIGbIoMzh4SAULvSMGyKPAd4AMJ8NEcoP36oqHfFNRrQp5+oWMnBMGmjTyiM
	 d2KrODeyNH24fM1I0nwPp80QWZpkTQ/PqrPBpSlx2m3ORDLRlyjkDrjJKoy2ODBzEXHCo
	 3luUH3nGkjxheYKquNg/ybt37DqHsav+AVL5EJI/zPVKhJnydyq1ia3XQBsT9eOQBbTV0
	 qTTyebMPUU7AMGoHmBllY6w4Y2C2hTs85HHCfAo/HL3BoxaKc0DDqE1uAOOJlqpNIQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgdwrUIH;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE43606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE43606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EgdwrUIH
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so1344871f8f.2
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797811513; x=1798416313; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=voGeAeIzQi/DZLfIhIvOjTgSslHkLy4SSHTvCOmPUnY=;
        b=EgdwrUIHCFCxZW03MjSwbZ0YuArDpxTQ+zJZbux1RUXobz5OkXE4pWxhLK41/iqNwb
         GawwHL15b+OdecrQBWlPALvvENkMT+mvo6N0kQEKUxg62LRDX2OfgvSij9cPFkmpH8L9
         lmt/bOODgaZwF1RuYSr70N+pJoew1FO95cun5FTT2s+nxcDaG/XOUkOXg8L3tjxqgU9L
         frhgjtR/iKULaZv/lBrr5WdYoBcpn2oBZXDZ1B7/UsxarYrFQimyvRJ3tJ0GmtP41Zte
         IJOkRiXZgwrq/UvAG1DZtfFCMsca0TxRpoTuKCl6EzZ94nB2b1YQVC97IHUThTzWA7vK
         igUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797811513; x=1798416313;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=voGeAeIzQi/DZLfIhIvOjTgSslHkLy4SSHTvCOmPUnY=;
        b=fdS/0XdhPB0O0huuBdFgRK051MildJGjO9/Jo8JtaZhnG9VD6I4B2aAitN6i/Qkcc0
         Dpnisi3BJ4FIOiho0P1Stl+XOvq+rcmJjI1cXNhvMyhAiemozuSY9ikkhcXi3fhVeTIG
         gDqfRiwfqQZLH3TfnnYqDwXbcP0dkwGKqWTl4uVleO8dN31hdZzRdrJZSW75D7zn6D07
         oZugdOVS5RkR9rZDaAbahcRMTVBSupZzRB6G63wK/3g6fndyMzGv7i2vceP1u83gW8c4
         fyklYCN8shLQtuncPzgSoOtGhQebGdeCSPDYOaRhtzzn3aygYeLBpXJY7YkA2OUjA82Y
         bVDw==
X-Forwarded-Encrypted: i=1; AL+hErHr9JetVpBDsAu3JDUrUG3b1YA7r9AC1dl3eFe0xp5l9EwwWWvGpEPXCZXwZ/5eDCvMHQ7P18S6aJLg@vger.kernel.org
X-Gm-Message-State: AB4q+uHfXm0nJ94PCBrF8ApucUSuSiNWt1L9Z6j8JcA1LMdJUDLE/yZK
	Gy57zdSdhOqYrLwt5FkF9XHH0sH2LJplZmHyda0HcOeW5pDKyy1scEbw
X-Gm-Gg: AZFdTZe45AlkIP0BJQeV1ygIMLkk6lGVulj4zbBu2CPwFCsps+loVwNuX5jJdLfLQNv
	YzJCIb2rOXc6KSVZAUqm0DPSGLGzxYF5afZVVh5bqaC4h/iBo+HHjSOCX3rF81qX/ZF3yq9zf0/
	X15whon28Zs5ON2mDhGlVpfxIGpgGtut/UTNWUtrrD2lMdyQwMk770ZvG5bCJJjsTvS2Vd1qpHc
	D9VU9V6QnfgvFgUwONCmzTDQaHFIQceV/HtXK4EfMjvHrUG6FZkSiCyGqu6N5h0erovGkNZnmow
	4SMRTNJ3nSzsZlZBSzudezteCDC99nYVJ4n1dWtS2sXTAMhKZudGFRzIJQXAyfzc8mu7GfrO7SH
	OwKinlKHV16/VVZEumJuERKnIgcp2uMO/31BDqXYjFt/iB6XmplvpBo4v8iJHfzjTJzGXCfULEK
	fG3W/CIQTlLpO2+j43FShEtWWLp5ZpA4Z93MFzRZ19COGqqUR6e2Mulr14pdDB7wewzW/+Qhc9w
	XjA4eoKYcC+rQwDndvipVVVrkJsXyotwF1TTmcaJOJ39ddmIWlAnHb9k4D4TEk98bhPV9SX7JIc
	B00dAHX+eBvq39vCwS9BpMIMymWI8m/dAgMpQmNNbOcEg7ednd9L+5XORlnqGPj30FrtHkuXuhf
	Mg3/cHaOw3w==
X-Received: by 2002:a5d:5f50:0:b0:4ec:a50f:faf6 with SMTP id ffacd0b85a97d-4eef4221518mr9059027f8f.6.1797811512959;
        Sun, 20 Dec 2026 16:05:12 -0800 (PST)
Received: from michalis-linux (adsl-75.176.58.251.tellas.gr. [176.58.251.75])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm13024236f8f.11.2026.12.20.16.05.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 16:05:11 -0800 (PST)
From: Michail Tatas <michail.tatas@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Michail Tatas <michail.tatas@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-rtc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/3] rtc: rs5c372: add support for ROHM BU9873
Date: Mon, 21 Dec 2026 02:04:59 +0200
Message-ID: <20261221000500.765193-4-michail.tatas@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221000500.765193-1-michail.tatas@gmail.com>
References: <20261221000500.765193-1-michail.tatas@gmail.com>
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

Add support for the ROHM BU9873, an I2C real-time clock used for
example on the MikroElektronika RTC 16 Click board.

Its registers match the Ricoh RS5C372B, except that the XSL bit is
reserved and always reads 0, so handle the BU9873 like the RS5C372B,
but leave it out of the XSL code, so that it always uses the
32.768 kHz crystal path, the driver's default.

Signed-off-by: Michail Tatas <michail.tatas@gmail.com>
---
Tested on a BeaglePlay with a MikroElektronika RTC 16 Click: probe from
DT, setting and reading the time in 24 h and 12 h mode, calendar
rollovers, the offset, and timekeeping on battery across a power cut.

 drivers/rtc/Kconfig       |  5 +++--
 drivers/rtc/rtc-rs5c372.c | 14 ++++++++++++--
 2 files changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
index 73ec9230edfd..8792f16906e8 100644
--- a/drivers/rtc/Kconfig
+++ b/drivers/rtc/Kconfig
@@ -467,10 +467,11 @@ config RTC_DRV_RK808
 	  will be called rk808-rtc.
 
 config RTC_DRV_RS5C372
-	tristate "Ricoh R2025S/D, RS5C372A/B, RV5C386, RV5C387A"
+	tristate "Ricoh R2025S/D, RS5C372A/B, RV5C386, RV5C387A, ROHM BU9873"
 	help
 	  If you say yes here you get support for the
-	  Ricoh R2025S/D, RS5C372A, RS5C372B, RV5C386, and RV5C387A RTC chips.
+	  Ricoh R2025S/D, RS5C372A, RS5C372B, RV5C386 and RV5C387A, and the
+	  ROHM BU9873 RTC chips.
 
 	  This driver can also be built as a module. If so, the module
 	  will be called rtc-rs5c372.
diff --git a/drivers/rtc/rtc-rs5c372.c b/drivers/rtc/rtc-rs5c372.c
index f1416e9f5862..39ea474927ed 100644
--- a/drivers/rtc/rtc-rs5c372.c
+++ b/drivers/rtc/rtc-rs5c372.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0-only
 /*
- * An I2C driver for Ricoh RS5C372, R2025S/D and RV5C38[67] RTCs
+ * An I2C driver for Ricoh RS5C372, R2025S/D and RV5C38[67] RTCs,
+ * and the compatible ROHM BU9873
  *
  * Copyright (C) 2005 Pavel Mironchik <pmironchik@optifacio.net>
  * Copyright (C) 2006 Tower Technologies
@@ -67,6 +68,7 @@
 
 enum rtc_type {
 	rtc_undef = 0,
+	rtc_bu9873,
 	rtc_r2025sd,
 	rtc_r2221tl,
 	rtc_r2223x,
@@ -77,6 +79,7 @@ enum rtc_type {
 };
 
 static const struct i2c_device_id rs5c372_id[] = {
+	{ .name = "bu9873", .driver_data = rtc_bu9873 },
 	{ .name = "r2025sd", .driver_data = rtc_r2025sd },
 	{ .name = "r2221tl", .driver_data = rtc_r2221tl },
 	{ .name = "r2223x", .driver_data = rtc_r2223x },
@@ -89,6 +92,10 @@ static const struct i2c_device_id rs5c372_id[] = {
 MODULE_DEVICE_TABLE(i2c, rs5c372_id);
 
 static const __maybe_unused struct of_device_id rs5c372_of_match[] = {
+	{
+		.compatible = "rohm,bu9873",
+		.data = (void *)rtc_bu9873
+	},
 	{
 		.compatible = "ricoh,r2025sd",
 		.data = (void *)rtc_r2025sd
@@ -777,6 +784,7 @@ static int rs5c_oscillator_setup(struct rs5c372 *rs5c372)
 
 	/* use 24hr mode */
 	switch (rs5c372->type) {
+	case rtc_bu9873:
 	case rtc_rs5c372a:
 	case rtc_rs5c372b:
 		buf[1] |= RS5C372_CTRL2_24;
@@ -872,9 +880,11 @@ static int rs5c372_probe(struct i2c_client *client)
 
 	/* clock may be set for am/pm or 24 hr time */
 	switch (rs5c372->type) {
+	case rtc_bu9873:
 	case rtc_rs5c372a:
 	case rtc_rs5c372b:
-		/* alarm uses ALARM_A; and nINTRA on 372a, nINTR on 372b.
+		/* alarm uses ALARM_A; and nINTRA on 372a, nINTR on 372b,
+		 * INTRB on bu9873.
 		 * so does periodic irq, except some 327a modes.
 		 */
 		if (rs5c372->regs[RS5C_REG_CTRL2] & RS5C372_CTRL2_24)
-- 
2.43.0

