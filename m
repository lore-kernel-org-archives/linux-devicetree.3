Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317022;
	b=OHQze1O4tfnZiGorwyrbek6ogDtshAD0AsafqmRzMjQvKjHQHj05/pDRX4/7Yu+ig28+
	 +9xHyWLxPbzsRdpCPHKBtwf7EJx82kXuou/9zMjDDet/8ZjAyOl6JNUttcMk1yDVjhf94
	 3tBeghZJ4AqCAMzTFF6c3ox92LJFCNYJ/eifHmp9dVfUmtw+4WfdyPTIwCbCbpDMP0iZO
	 6LEOkaZW0ZyqiRvMuuH+HlCUBVq6ssNg+vDnqSU/M/DvfWfv+jJxRoTp2rP0w9AmRbmn2
	 Tf9SCyy0VWL3KxlRyaGZ+TLWdxPFt43oDYpAZ5BkMENOMZp3dBkN3/itwD3SdPKxfJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnZSqwlaadL4PUZcokgyQtKhCiqmTb5kZKgMwBNaw/w=;
	b=JCENcoB5QSnts79lGmMZBp8Ty/tqdOQH0GwT0Tv4VINeBISKjC2aU6Ky3+36NERlczLi
	 qWkLbGiGrrp6Y4dRcNz5U3dePyV1wCF7jkGsUKN77TYKOv5bpQ5APyQTUBiHomhHyczG5
	 WGoJA/mYNEkcnN78lPJLUli852q/u9kLRWosgjHt520JNbEJjmN2Dwk40zWnQ1IOSEjBJ
	 HSUyAD0tgEgszR29rtCGS13TY4e+0wYt19TeM6utGNfQZr8ct7hubMQnZJ62LTq6B0+8i
	 CIazJyNlgtgMGVopQY1mZIQSYTNyj00qqx1gPLA/wdbPIFlaJ0L32OlnOppeJSN+2Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BMljSb1m;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BC2B606A693
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:57:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BC2B606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=BMljSb1m
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so151480705e9.2
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:57:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317019; x=1796921819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnZSqwlaadL4PUZcokgyQtKhCiqmTb5kZKgMwBNaw/w=;
        b=BMljSb1mGmY9m8bl17iloTW0J+x5TgPR4kG4JTJU9Prgb40eQ+DOFTkvGiwyPrgjgT
         5xUqXBSAS8ulcYIDbXnx30RcVVbj4AuJcrQSSJlit1lby5eoaAoD1ZMlARO1hcrUlIId
         5MoH3bPMo1slc6FsS19QxoYyFDCOir6fjmU10Jxa/QrgEioeXnXbh10LzOf17+1mNvYn
         AtaPOc/KEi6GSkSV7N3ZRCmzRDVbIH9Kxa6iHUFh9jaidEOPH1tie/Y7ltnrpkZfmPph
         UXTXzJ6GRTOhdJZcar8zcCx1VWbLBJEK0Z1s6BGWsgfbLIN+3hLIww1JirwRP2YLZycf
         EIUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317019; x=1796921819;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnZSqwlaadL4PUZcokgyQtKhCiqmTb5kZKgMwBNaw/w=;
        b=eHpHisfKqzD1iTyk/B1zaueisr9R5F2lKMN2IbUMUH8gPHHme4EQzLpJG5FI3X+YuP
         2q6IoLxmfQPO5Dm+vnJMWNqolqpgE1P3ZJScIXZfIWtYxcUNMTRRCaHXddKPsqQCYpOD
         R1ogshqtcC+W4nXbCykZeV2YBbXCas0jluauHAXWvXwbP5Wr+X8fPcJZYQd/EfokZvYM
         APQ04BFUn71NLjz/ChVIWUdWjnPlQxSxIRoo1f+eH2eakryUJCWcnMXZGtpXk0Vc28Cd
         y4BDQv0Y5spBLBx4b8Tu5HexYas5sjHHW+I/IYfOGvin3Mg8JcMoX8O2RpnVit1Trf/D
         vzkw==
X-Forwarded-Encrypted: i=1; AL+hErE5/1foavKel94wibQ/Q7Xu5S4Fnapzin8S8aoCP7tkhlZufblHCucyFG1XkW8IIWAjjSXnAl8AVhdK@vger.kernel.org
X-Gm-Message-State: APuU4Z80+cbpU6u25uEmPDpxfSyORvw/qtk+W1u7+A4gQYgs7P8KSS6b
	wBIVPNZ6UFdGVICDn539x+w0jgUqI4Kn52s8vRe3PF0cPMap8lUysPyL9UFgDdihlWE=
X-Gm-Gg: AZFdTZfONePKepoDSwr5YhufU6OQXhryHTkWqhl+ZuidvakhlySFc2in/GHMLWDQpeX
	RZ8y54W/Ly1/d/lwiHgIC0wYMqX1MVDY2TDoYYiUUGaskzgONmb8ZW8INWxxa7tEUhDUrYV6z5b
	5FO4dWEvi2Fj1Y7I8zlGHHU8S4Wx3xXuYtuokOkI0sWccHThakECP0wVx/YsvI/ZdKqH3Ck6QTb
	5aQeaU77WHQpmWWbrSFPXpEGcpYzx0ZQYqOno+L0FMvfrp9aS3YjAmQQu+RLpZrgDNGdjxJhVN+
	6iAUqLB8fnRq8Eqp74ibYqbz6rsohXd7ogXxCQ04lvQhljXNuv5gcoWOk7ooK4eC4dXK4/8v2Ce
	8e8Z9VDZj8ZYgrBsuDWTjMAir9XhxU1oj3a7pnbw7MLlc/GGf+QnnPvKnnzlywW97P5XRbrXZ6e
	9Z75hBmAJ5TcNBqToi0xyvMcJrEHY+4M0vzeEuZ6H4+q+Fs82d3vP9RT/4WNLFckwNMqivcu/7C
	LqQsWosoGWhjcBObUlA8XVnxodXkYqrNbN+Ft08FGpNqEUPD2foVJBcZjhdjNG/XqVBQ+/ShZXN
	1T9WDN1VG11AX4aXQqTGHww62xcZg4oZ9sv0qmZTWrLyLfPwv/b8zBmyrwtc2gPytRuuB2v7zOF
	xRdz/eZjjjAuDN3XhvC9IiUCFcUDvSfHi
X-Received: by 2002:a05:600c:c173:b0:4a1:813f:2a60 with SMTP id 5b1f17b1804b1-4bb88800134mr857006785e9.11.1796317019556;
        Thu, 03 Dec 2026 08:56:59 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:59 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 3/4] iio: magnetometer: mmc5633: Enable the VDD supply
Date: Thu,  3 Dec 2026 17:56:53 +0100
Message-ID: <20261203165654.54866-4-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

Boards may switch the supply of the sensor, so get and enable it before
initialising the chip, and wait the 5 ms both parts need after VDD is
valid before they can be operated.

Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mmc5633.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index 8142ba741ddc..08bebc8eb5f6 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -27,6 +27,7 @@
 #include <linux/mutex.h>
 #include <linux/pm.h>
 #include <linux/regmap.h>
+#include <linux/regulator/consumer.h>
 #include <linux/time.h>
 #include <linux/types.h>
 #include <linux/unaligned.h>
@@ -70,6 +71,13 @@
  * - MMC5633NJL datasheet (Rev. A, page 23)
  */
 #define MMC5633_WAIT_SET_RESET_US	(1 * USEC_PER_MSEC)
+/*
+ * tOp, time to operate the device after VDD is valid, per
+ * Operating Timing Diagram section in
+ * - MMC5603NJ datasheet (Rev. B, page 15)
+ * - MMC5633NJL datasheet (Rev. A, page 23)
+ */
+#define MMC5633_POWER_ON_US		(5 * USEC_PER_MSEC)
 
 #define MMC5633_HDR_CTRL0_MEAS_M	0x01
 #define MMC5633_HDR_CTRL0_MEAS_T	0x03
@@ -474,6 +482,12 @@ static int mmc5633_common_probe(struct regmap *regmap, char *name,
 	if (ret)
 		return ret;
 
+	ret = devm_regulator_get_enable(dev, "vdd");
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to enable VDD regulator\n");
+
+	fsleep(MMC5633_POWER_ON_US);
+
 	indio_dev->info = &mmc5633_info;
 	indio_dev->name = name;
 	indio_dev->channels = mmc5633_channels;
-- 
2.45.2

