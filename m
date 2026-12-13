Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797161117;
	b=EZGYS7rTnzCAZS3GOzC7naKc4F778cbK4XKK6gh+whSxNZKA3J0Pw0qBc0+HHnzd/Z/f
	 HoyLMwUlxwcF0Z/k5NKXsnmCeG6fcMXTi0Pb5kP209G1qSeBF34c/fLsl9I/izYh1U67L
	 Yzy+2jQpcvrjXljqiYmygZzJekRkxgBp70YvVCtrK4zCC4nr91Lf5CdFIM9xlETcqMPEn
	 ZpVOdRD6iOcKOg0PouiShRfRJ2qJyV0+gDqNB8Nwu6MmJi/IlzxzlNCHHaTuXWlh6srk3
	 WD2jIdCS1FkObx1PRdBvfGlErEjEwVRs8eQQlb00RZCQWMf8bNj7odGCLMjDiJmwQkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797161117;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
	b=qoO1oO7NSbjVT8vpXiQeVsu/gxhb6maQnyDac9C1Vx9d3x4FpnvA7HlgJq9H3Z8kLauI
	 pqbZNUcoYou1sGmmJlebfkZyRSBhyuICG5euIEk3Q/eXRPOIcqnt2Kb3VnTrEliN8d8Ns
	 AF1r0gThHWF/Gdd1FZ466U2UOd5n+1w5TqezVg4ciuRIpTB+XROMQTaTtulceZ3Ityoz8
	 HLHEo7LMdjealHwQ6MNc3GUMDaNE/n/0ZdxOKsiIqaCz/wvBk7zlygYcYwDRR9v/Ja1Za
	 bILXbAylPULHX2LSlWdrgSz8u526gewBtsTKi9ZUfFTnzf2wzdvyig8eFUPGs2So7Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31669606A6B7
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 11:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31669606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1826828f8f.0
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ALcQfPiaXPawRznZ9vx2KsLahZBCqxeLAD9BzjGVXok=;
        b=LnYfajxQ9G2/0PXhAlpNVpi53L9Q4e0anTQWNyzfRKyJ8XKtqNtrVsub06nzksEz5i
         CXOqjETn9n0ygfh01QkSWW1HqmGJWRCviMtEM3mNYhQNizyWVtgf4iDaiQSv2HSaUs7b
         jK6j/2CWHZCSujEoQGeZ/9U4V4beXMKSu5dIFtpmXnjnPgYGGSkHJ0zyj3PkUi6M1JNu
         lw2J72nY600H/g6T9c8Tt7nbRow+SZqUhMvH2fwUa5rCiFq4HXSMlKi3edsbEz9WfPlR
         I7D8j/VFeAv3U3pMqBAyzmPksWG7bUv7MTGVY3p3fgmeRUA0gCLZjtplGKfJ7DIW4o8C
         k4PQ==
X-Forwarded-Encrypted: i=1; AL+hErGRcl1e9MDp4yCAf1R10O+UAEGjo5PbKUr3DaM1P3ywYkYXIB9vMm/4txpj/ZpmyYuf41GEdMt3HX5s@vger.kernel.org
X-Gm-Message-State: AB4q+uHiJL/qFQoQfXroSxNI5XBrF2eFwOE8vo/TFF1vEL7ikMseOWVX
	tlqMZerYiFoYpwii5ccX2156QHOk/o8a3aWhvhyS8+CiFYawL3RTITlI
X-Gm-Gg: AZFdTZc9aOily7XpE61hiluGA/Pj/yz1BrpUAO2xPBk9zX7OP9fuH44YmHAU7EYuDRq
	VZjmVov7MID09FXg0zNQtlf5f2OemosK+0fPmaOqAgEfSQ104FltQwM1FFA96uLsREmZjKHA6CM
	JIEAednu9KULIUh2oBoBIC9gz9xr8Y3g3Mies/ab76HGLkJZcncDZYtk+X7uGGVdROfWE05cMbP
	kTbIPiLpEE+5id26le9KxtOo82fXp8GKdQH+nfw564Wxtfx6StwAz9zIE42zP8XFly5elH97ndV
	hw7LbewBr4rQQ/MrDTB271TBIOjYzwAKIbKqDio4IZfTMO0ibF05iwwiczXoKqhvrbcO2HKSz0j
	QcmaGv+/sPQEJhbz7MPDWTmzjorubZFEdtZemRbC8dNe40Bh5W2hKaCYUB0AKaNZEEhdlGYEYVD
	U2zvrCcXOtQRwC+Bvc5vMKKoZbc0JiMaDmIfJifbNmf+dE9wwFEzn9liEaEhSYyBNeZjOTBZliu
	JjTDJ8J2ndDAGlgcyvhJ8d86iwaJs+YBWAatN5/i9KPWvWDBZb6B1/SBXAT4kNG4d/NftA+2bMo
	PWR6UxGEYRw3QSzTQYtSOrXTdxrDGQbkY/0KrYtI0jGw8CulU6mWgIsPg3FRE+/l7VmQR+3rA7d
	jCt2gY/yUa6cC50lsAn/CXNtG
X-Received: by 2002:a05:6000:240a:b0:48b:9d2:1a6a with SMTP id ffacd0b85a97d-4e55532f2a1mr5186740f8f.1.1797161114622;
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:14 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 04/10] usb: host: xhci-plat: add Amlogic T7 support
Date: Sun, 13 Dec 2026 11:25:03 +0000
Message-ID: <20261213112510.961141-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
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

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

The power domain of the controller can be switched off in system
suspend, so the controller state is lost. Reset the controller on
resume instead of trying to restore that state.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..15725e5e8322 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT | XHCI_RESET_ON_RESUME,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
 	}, {
 		.compatible = "brcm,bcm7445-xhci",
 		.data = &xhci_plat_brcm,
+	}, {
+		.compatible = "amlogic,t7-usb",
+		.data = &xhci_plat_amlogic_t7,
 	},
 	{},
 };
-- 
2.56.1

