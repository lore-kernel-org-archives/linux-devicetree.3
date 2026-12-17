Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499041;
	b=HO4iji27A8vK2UvfF+K8Bw76zK/BcE91aFmB/72UJb4u3uVWddf6M42g2ZTxrQH9bLin
	 pjUzbDs8DSj5bLeFmfk//zzuiUuIzPci2zr8JSDI3FEFWkqLrQzNCi4qdKBsTLfa5s9x9
	 ZySzGskr/3LSh/6dniP7zIn9M3qjEosG4NsrKAExtijkN98YAV6684Yj9bVqnMcx5+w1Q
	 7WzhIUpJdPbo01pWZxuThFq3k1vhVOq9RdVQtpPwbMWD4c6ObbP1yB3Y4ghbBrs24HiNM
	 wBsv/A5D0WzmDM+Fd1xUxl97BL4uSnEmbSczruNrordIPZ5Hovd5Bx3vCdQISh7s1FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
	b=UM+A8uV5gf/r5QBV7jTZiAAcnYS9F5KBAc9KgthQdRJXmu2xerJHNg5773oxttcgWj6X
	 KdEr5Vfjauu1U4VwwvaV++traJbNXwldikZf7EczPA7TeMYp8YEHYpoVJqk3gFtDpEhrD
	 LejtOzYvT5l8BO4VDIceKKXYtBp/stKL+nZa8JpxhjzTf16wXOCzERblnxXsVAg4+Y25U
	 DXsF/cDZ8uRHJ1nd6cbzLoeEWXk/DDQrufaDXcftrc11SZOThHI2IPQUsPAMY4axiDmpm
	 dfqhJq0IJo5AeO7BSHtAJxSoVKCBUE+wnCnh+6iLTvJiaOP+ZH+3Wiwcmwtjd/RV1pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AMtraaNi;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75394606A692
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75394606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=AMtraaNi
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec2a0d4014so227587f8f.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797499040; x=1798103840; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
        b=AMtraaNin0/rnuxxskbVKGJWbL8VbRJFrffl4Ic8xLobXP1LmFJ9yUhTrxIbQ5wpEa
         xaGyoaSxZYyjEkhZvYS7TcRFO8PuKdjLLZdv5TZfLB1nRZVsME/P1qO3T4kyt9xOpMLp
         5PI/cdtL3wBgPUh1nRD4LNTosV6Hz/NqYbl/dG2TcpmcVAdq+xl2Gk3A1niNrlJbAfJP
         ZadJZe2m8c0I3UcL2fUetzJoS32XXeR/uKfn0nr77k1LlOEk73YhAxfeZDqGbx3rJ5tK
         MrFfDgysB5+igD0MMi0jGW+txeQuLqnKNbWVXbdfxrrOJAX4NCj+CSIf1GoBxplEiUon
         avVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499040; x=1798103840;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4oKyI7PXXuGSTTskTz4FFDqtaBu94s+qMDKNiV/mi30=;
        b=XcjEYzOIsFVv1c3gZRx06i46ezur/Yd5Gr/ZEbDe7ONnOj4Z0L2tBz7hIkLtPIqP+R
         7hnXfbDfslvYJNVyIXhfMz3WedEeZzyBA3+9goYyIXvSDY8nD3duPZ34V0I1oMfBwxbe
         +TEmRfptdWJOSa69Y49aoZGbaspDWpGBbvXINfin1AvmgdGbNbUzrtrpWM6mDDTtdwV3
         +Evvmm5GY/A0KEP7tHqSnQL8IKGfIRAh7mXqv/3jyZ28kbW+UvCC+mllDyqvvJmPZptW
         Fs/qB5J8a84fY+V7hiV+knlF4a8E5BJmKSeYw2WpNC2e5bAQYpPGxVgyhG1S9pLBZ8xz
         QxLg==
X-Forwarded-Encrypted: i=1; AL+hErGGL182cbtxMjpW26QR8Zel3qt3Cc2xajToUXNyJZcbJGKXOikk5aMX0vsasROpGGkZsY/BAUkzmZpY@vger.kernel.org
X-Gm-Message-State: AB4q+uF63kqqJFp213WvTrsnIRCKYsslJYNISoz8qfOYOlyk232WswoH
	lVRxSdn4pQVd7Xylr984kfdlTdUVS1XXdfb1GC/VF/lpxNlHukMqwfYaOBIwTuxGya1ty+ZomK/
	5h5cfgWc=
X-Gm-Gg: AZFdTZcKzo/s7HGIsjfdkCp+l7MGsW4qtGxY/LKYojIHQ7b52uarzbsImNExlTBEdHS
	5AmorIUiKlZ1UHPi+5n5Sz3M3wvmwKzrvTSxE/xKlwuL9yVeChmgE7ZahuhyS4RyHhWjziCQDWr
	0Tyd4+N6FWexiCFk+r0dE/JptL4sDKRbZJORQtWTw5RFPyTJ+naEFKN7veF/4WrFsz1RvjAMMoK
	cFrTkB2eT/+hxXMNsTpVgGXcP2ElzHTMv7Tt+0nU89eZV+Lo56FkM4oNzdXDJHde957mrNWl32+
	y1iEag1DlsYHjyObeP2HajIhg7dbPaGKFg7GRp6Yt06h/AXlc2GEAVU10aKgfYdDZTX8bBim3Sq
	FEAA6W4D0Eq0dkYSXms9RRy0OgJDa6Go9zGrcObXqSKyZQagTFQtxEVQ2iDYEb0mYozK8hXgy0u
	0xKJXeYP4uZyA/t89MlkucX/EOFvx6ux0vqGNeicdss/cQsTA/omOifR27GLEzD6sOLd7kI88cd
	S3C9rJNJam1Cv6ObS/itdP1RuuPtAdlqLItkx4fi+x8jgyZZ5VtRJMEVtXm133lcwmaXfDBPrhJ
	jEpkzIStgTDgOCmIQ0e7zYkN0vZIdqcTaI9I6bTBDImI821xoNLvaPewsUe5PPQ=
X-Received: by 2002:a05:6000:1869:b0:4e6:ec77:668c with SMTP id ffacd0b85a97d-4ec1e8fb166mr2259236f8f.48.1797499039797;
        Thu, 17 Dec 2026 01:17:19 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:43a9:ca72:f45c:1602])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm11072681f8f.48.2026.12.17.01.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:17:18 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Thu, 17 Dec 2026 10:16:22 +0100
Subject: [PATCH v2 1/3] clocksource/drivers/arm_arch_timer_mmio: Register
 driver earlier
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-arm-arch-timer-mmio-early-v2-1-2e3365a99012@linaro.org>
References: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
In-Reply-To: <20261217-arm-arch-timer-mmio-early-v2-0-2e3365a99012@linaro.org>
To: Mark Rutland <mark.rutland@arm.com>, Marc Zyngier <maz@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, Jack Matthews <jack@jackmatthe.ws>
X-Mailer: b4 0.15.2

On Qualcomm MDM9607 the CP15 counter can measure elapsed time, but due to a
hardware limitation the memory-mapped architected timer must be used for
timer interrupts to advance the jiffies counter and wake timed waits.

With the current setup, registering the MMIO driver at device_initcall()
can cause earlier initcalls and built-in drivers to run before a timer is
available. For example, on MDM9607 this causes the USB driver to hang in
ci_hdrc_msm_probe() -> usleep_range() between asserting and releasing
reset. The same setup boots with registration at core_initcall().

Register the platform driver at core_initcall() so the MMIO timer can probe
early before most other drivers.

This also helps for MDM9625, which has only the MMIO timer available (and
no CP15 counter), although booting with lpj= on the kernel command line is
required in this case.

Link: https://lore.kernel.org/r/akKN8EKAOT7GTzdV@linaro.org/
Link: https://lore.kernel.org/r/46A20F89-E208-4091-8B6E-B5C38BF82B42@jackmatthe.ws/
Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 drivers/clocksource/arm_arch_timer_mmio.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/clocksource/arm_arch_timer_mmio.c b/drivers/clocksource/arm_arch_timer_mmio.c
index 975c31ff5cfd..cf5f1c861a45 100644
--- a/drivers/clocksource/arm_arch_timer_mmio.c
+++ b/drivers/clocksource/arm_arch_timer_mmio.c
@@ -428,7 +428,12 @@ static struct platform_driver arch_timer_mmio_drv = {
 	},
 	.probe	= arch_timer_mmio_probe,
 };
-builtin_platform_driver(arch_timer_mmio_drv);
+
+static int __init arch_timer_mmio_init(void)
+{
+	return platform_driver_register(&arch_timer_mmio_drv);
+}
+core_initcall(arch_timer_mmio_init);
 
 static struct platform_driver arch_timer_mmio_acpi_drv = {
 	.driver	= {

-- 
2.54.0

