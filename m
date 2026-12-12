Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071465;
	b=kPZ+/V4k0PqrKDloZgmMnt+A5QdjyV44jQ6CQd0QKAG3IFkZ8W5a5WEezhnixdr3Xw3h
	 qQO/ocQydHhux4PlP1QsUZ+qtnJgPXUgRGEhmV2m4szH43QlseyEBgiMMPhPCsHJRNUSQ
	 Na8g42ht2BgaizH7h5qJpfHGlTR+SNMSphEkTO0Oj/Annf3krYnOUi8EEQGY63KRAlzgh
	 HUM64Kw1QF2PdKq4CHA9r37cHpfI8CJXSU6+m3r9Cu2PkrofD+6dfNmwukfdTmyEXTkTC
	 tU0t8e9HgjvSfjtAfruNCwXluaFiLslUNTie4ZFvZUDBZmKt+D0GwPTngzB9KsiFbcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071465;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M7qxPzVu1zrp/2sspyTESo+rNeCNs30Yg9jUYVOzt3U=;
	b=yRaHFzId06HUgRsXRvATPn78kjfSS2dAKphdtXXmaMnsHhkHWf3i6UaGlVbOqqrcz4p4
	 v+gdGUuWMDE+WhU6ZjaRrW8sUfsypV2jC11ExE7sOdPKaIr9EDSOEJ8iBXjAVE6m+n251
	 QjlYICJcg2/1zOglj8CatpG3qG/56lFLJduiaGD4ArZq3lW5e8QYvEyx4dldpw8v7NBa1
	 dnjte2CnqZiOap0A9WPfJGYt43kD8u5zwqqGzolmlBsAhXV+gMBnT49ZkHo0+6LxPFAan
	 7lxascKA3wTj7ORdT1CEq5uUPfpQcM8FOyjDUliyVomGbndvZY6TqV2+gFjlzKRV6ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AD4606A680
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 10:31:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AD4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so16515165e9.2
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 02:31:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071463; x=1797676263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7qxPzVu1zrp/2sspyTESo+rNeCNs30Yg9jUYVOzt3U=;
        b=FpMi3Xa4Mhsb6GktOL63fHETnThDLWsvR/Wkqu1WrdEVXEBHFLR1fqJhTh9LrH9knc
         GoIWie+5V7161jkbGp18PEjgapfOXYrLHt1HdCKhd+cVR5pTUITHjXyvbvLmUm3M3nRM
         d/NhQA/MjGj5sWV/sv9mBipv3dSZx9sc8yPmxbWpM+rmDJhkBmGd/zmbT3eauPaiDS3y
         ydanFITpjhKakiIBdlaUAv3VpaXH9gS0t7PrjhsQauYfQ12w9sDkDdUh7CrRtzPa58i1
         pkvDq693lTAQV7hRd3T8I1sFhdfsKHaDaS7Tj8GLnXweu9qCp/QqHEi20fsBZpdRjOsn
         TzZA==
X-Forwarded-Encrypted: i=1; AL+hErEw97B0qiicnuszRGv2Nv80LoPHPkFjNN671/Z1LcxamUDauipUGNxwvnTWJ4F+aGgel73B7V9Cbskk@vger.kernel.org
X-Gm-Message-State: APuU4Z9aRcr9Tep/ZKj5sn14JBN1K47qh5ioW7Qd1KPtDv9Jap7dIdA2
	02SkBRse4Wy7etkXj/foWNkNmTm2yzyJaN1eM9UNysaW+sidqOw/NgK9
X-Gm-Gg: AZFdTZf+yUS1HWsbzu4YPLFEKYI6nyiJlHxGGRYc9Gmk3uLsAimtUmDi+EtxwYTEuAe
	JS3EKmp5LwNeBba6l17HAI17IyUOlp8i4/oGPTL9Rmzx6y69h+aFPAb9l5q6rWXfVV/Igjgd1hl
	kx6lZmvkvMFCe0ZCsfNB7WhOLRMeVZ6I8ymO2oZgajwPodEf4t9Bj2Ib74oPLHqd19bV5nhbiOu
	FCD0eU1NMIAD1Wo6MXCoQ6u4B03Cb7CrbDwAejSVo3OYOUnlhUsUWBUbY15G6W3+RNHCe8kGN7K
	7bTxWvAZCOH1i9lA+vpTKqa9O7anlF5ZiBpnFW07CMTkvyxX31ut/FXo1NQKI9Z20ID+NqZttuf
	/4ZJgjPVNpFqtIqwPrW8e8on1cpkkU5wxHPBoZREX/Gh/WcLNkJTzF+YDIQ0N2hKadXtQLym/6E
	vNQedntbj+KplvKJ2xEYSFUR6nBrM5AIWuKvpaeOJKCgu8G5Zg6uNjztstGV1KHvrUYau2/vu7b
	9gneb4ysSOil7/JOcd3On+7kOjRFUZaV5py4MSnB7NuAGbrdJ+fORtVxdfWsA0YJOy72+42RQpB
	NXpJfdyjevYz0v9tPMycLRUCXfkkow0ypKqe/U9rGwMeDj8xvpKJ+E2D7fL3XypJkDCw7Yd/OZG
	tdoOmh2Z8XCAmmq8xi/38mEno
X-Received: by 2002:a05:600c:678a:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc368c9085mr12681795e9.32.1797071463079;
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:02 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
Date: Sat, 12 Dec 2026 10:30:50 +0000
Message-ID: <20261212103055.170862-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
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

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 94ab45c10c16..4a5065193e39 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT,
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

