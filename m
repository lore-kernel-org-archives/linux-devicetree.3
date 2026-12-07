Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796681654;
	b=2vgOvDDmFMmqJ0XIz8UXYXoKf/fSMgfnFSFMhno5ykFNmWaK5cSPVu4jExs4B34l3LjM
	 0qati57y/bHg0fYYkpezkfwHgdlE4BTDvadW93i5/p8erAmVZOkFkuiJQZekQ7TX6aiFN
	 AJHfxzVIix1dBdTjg7L11yeO33LV8oQoM4rUhGB+ies0BJL9ThmNcOpo+dOQ17Zw6xG8+
	 GuN++EEVjgiKbuzkIrVkJD92+Hdl6jJVaBqiX5+XEeASKsTKFrZtGS1bGDZ22l0jg+h4U
	 PSXvvFM06swXmM5LwxPpxWLDrcu7Q2UCIa3x3oH4LG44Drjm6m16VNz69E4XuHkPG4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0AcqifibGPn2jCJRtIsEgTrfIRI796NWXLKrQXUGJSI=;
	b=KulH3l0nCufxZ+W4V76WFPNwDKsq1SIXIGeSQ2fTbSLSYE5hMEZn1NR50ruNegO/S/5T
	 6+o4wsq/MTIK+I8uWtr7JEebh8TRPsuIH8vGidS4kz/Dy+sBnG21Acw2hfnQJ+HCpZFxT
	 9k1pbAtHodIkTkqVNs+sVFDFoimqPijhezNir3D9wdvGUI+b1jiTEKtrdFpP+CmJZKB7f
	 /WpE9O4qvSpInv9IYV6NWE7a+Q1Srm3MOg80DdkzowAr6QCYAv/QI4WvnfwON0Rzh7cEf
	 JsUD06hZXqHD55Pgd8DiB2HW5v9w4+LnMuHpeU1349AKwVy2J536HSV5s3dxHpW9cmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rax1gqQm;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F26606A32F
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 22:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F26606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rax1gqQm
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so29132085e9.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 14:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796681653; x=1797286453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AcqifibGPn2jCJRtIsEgTrfIRI796NWXLKrQXUGJSI=;
        b=Rax1gqQmqeKQ33rd22wGTOnX2DQDVw005WjQ8p4kLdmSy3Fr0L/ytYjv0LKxdQImuC
         Uk0u7hyWylMh5zvM7O7OF06KCRfuZmS4qtfprGEsFSObCw8i7YdVe2L6C9xlNbyZGZQS
         s+U3VQg07LKZ+77EmdrIhH3cDeavNdJszafVb5zMseSKptnbvRRuyyDIavlpqdRKNXuN
         fe8QzHOq0S9SKpmHed4qlOTu+k0GIpVLvYFhQbFBt6KPUBPjlNopRqJZd/LRA3U6gttR
         aD6QPSsrXYw7P2vJ2i313VmRYK+J7SwrQizRLzSuOCOIA1Pq8YX3ptmDU6rdRDttb92p
         HrdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796681653; x=1797286453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0AcqifibGPn2jCJRtIsEgTrfIRI796NWXLKrQXUGJSI=;
        b=LAnfvTP9BMsFKSnyip6lmnR8dYr3eB8Aam8Uh3RsLYhBIIo+m6OvX2M/If6thXSAfI
         rFN0Tg65mUY0QW9wOlICtAD38X9FPKO8x5Eu705JUgQV8spxpHevvquvoBGvKc66eXXa
         f4lqk35Ej0gxALKJ/bXyHybhVr92wHa489N9aSc4s8qzJUKl9fit9SaO03cAdX1jeepM
         NpP/sQjEzwyRpn6O8kX6tpBcJSt//S3lYOfiylTFPYAHoZpkIFlOOAS5pLZGytXWl8A3
         uNRcPpJmTnXohB2g8L9XMGNm7hFxI3r8oMlSVUSNoaqA7HY/BNZyOgynnjPKgFPshb92
         vVsw==
X-Forwarded-Encrypted: i=1; AL+hErGHsF5m4y9RYaQJbVlkuuU5dL/tqiAuHFYr/Jkhj7nAIwxCr+1kpHbP6xngtDT7G4i3FBPe1sUllKPZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/yGsBpHrPS7uXn5kLONuBdViSAwiSbmtYEgjKUnrrVVjf0X7U+
	wbtYwu7Y+ec4fRfX01kAnEgNCQ0FC+W3cVxJGXT00b6u+mEGCpjwSv4u
X-Gm-Gg: AZFdTZfuAfO6uyl2DymDWQ3eFaA9KTI1RNjhD3VGKXcW2953D+T4gy1HTFYEy13R/Og
	soQo6bZCV75yxyAH7ldHSS0tD0gZCpNv7DHySQOTJg+G9G6PH0k/DAm4zcwiGBMrtkMzm5aGpHz
	UGBU/wdI87PbBCDfejd09b+WJk2x6WmQ0N3ipeHNh70NKzSkcF9fXmJjL/ULts/sk9C0sQF55qh
	ZfuF4/swwGAw0zMtaWIfZfKt4W3Z3+zUw8KDwMgJazN1d4vzhGaBs+diwUjIvHGdWeIHjk4XNBG
	q1pPyMidHzkM1m45yyE3dUp/VINBvOW5vpNu3B5P74FHp2+OGY2gfiZAHMtFGs2bvCC5s+2TGCN
	Vpm8lmrENK5crvfZ58fSJzhMi4iECNDVa3lPlv9mCjzWf/Sy1T0d9hksqO2HZL4THd+vGSYuWLJ
	H/QQ8dwtL5sQ6fYOb3RtS/UpsIztWQqNkCiLuGNG0O/nl5g1D9IIMXd/MWIPIZ8MCM7pVwHCpzC
	GZ5yv1F8RfQClgbbNCA6y0bVsbyISgfjl3cZve9VswOkQYDKk3Mi7JTOoNn4+TZ+vbEHECRrKYn
	CuTuVx0fqBMgy5hliKamSocMx7qUTZQG/5TvGQme/r3b+exSuQIfux416P1sq1QegPVgBvyJUNz
	uUhLuZM4lbA6MUifoxQ==
X-Received: by 2002:a05:600c:34cc:b0:4bc:8dd:dafc with SMTP id 5b1f17b1804b1-4bc08dddc4fmr18565e9.25.1796681652629;
        Mon, 07 Dec 2026 14:14:12 -0800 (PST)
Received: from localhost (ip-084-119-181-099.um24.pools.vodafone-ip.de. [84.119.181.99])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf39a0sm10819665e9.1.2026.12.07.14.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:14:12 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: netdev@vger.kernel.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH net-next 4/4] net: dsa: b53: Setup BCM53134 IMP SerDes for 2.5G
Date: Mon,  7 Dec 2026 23:13:52 +0100
Message-ID: <20261207221352.64396-5-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207221352.64396-1-wafgo01@gmail.com>
References: <20261207221352.64396-1-wafgo01@gmail.com>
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

The IMP port of BCM53134 is a SerDes. Until now it worked only
because CFE did set it up. After a switch reset it is in default
mode and no traffic passes.

Do the same setup as the vendor driver: enable the IMP SerDes, put
it in fiber mode and force 2.5G.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/net/dsa/b53/b53_common.c | 29 +++++++++++++++++++++++++++++
 drivers/net/dsa/b53/b53_regs.h   |  7 +++++++
 2 files changed, 36 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 2a18a6393103..3b2ea282d00e 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -1519,6 +1519,30 @@ static void b53_adjust_63xx_rgmii(struct dsa_switch *ds, int port,
 		phy_modes(interface));
 }
 
+static void b53_53134_serdes_write(struct b53_device *dev, u16 reg, u16 val)
+{
+	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
+		    reg & 0xfff0);
+	b53_write16(dev, B53_53134_SERDES_PAGE, 0x20 + (reg & 0xf) * 2, val);
+}
+
+/* Force the IMP SerDes to 2.5G, sequence from the vendor driver */
+static void b53_adjust_53134_serdes(struct b53_device *dev)
+{
+	b53_write8(dev, B53_53134_SGMII_CTRL_PAGE, B53_53134_SGMII_CTRL,
+		   B53_53134_SGMII_IMP_EN);
+
+	b53_53134_serdes_write(dev, 0x8000, 0x0c2f);	/* stop PLL sequencer */
+	b53_53134_serdes_write(dev, 0x8300, 0x010d);	/* fiber mode */
+	b53_53134_serdes_write(dev, 0x8308, 0xc010);	/* force 2.5G */
+	b53_53134_serdes_write(dev, 0x834a, 0x0001);	/* os2 mode */
+	b53_write16(dev, B53_53134_SERDES_PAGE, B53_53134_SERDES_BLKADDR,
+		    0x8000);
+	b53_write16(dev, B53_53134_SERDES_PAGE, MII_BMCR * 2,
+		    BMCR_FULLDPLX | BMCR_SPEED1000);
+	b53_53134_serdes_write(dev, 0x8000, 0x2c2f);	/* start PLL sequencer */
+}
+
 static void b53_adjust_531x5_rgmii(struct dsa_switch *ds, int port,
 				   phy_interface_t interface)
 {
@@ -1678,6 +1702,11 @@ static void b53_phylink_mac_config(struct phylink_config *config,
 		if (is531x5(dev) && phy_interface_mode_is_rgmii(interface))
 			b53_adjust_531x5_rgmii(ds, port, interface);
 
+		if (dev->chip_id == BCM53134_DEVICE_ID &&
+		    port == B53_CPU_PORT &&
+		    interface == PHY_INTERFACE_MODE_2500BASEX)
+			b53_adjust_53134_serdes(dev);
+
 		/* configure MII port if necessary */
 		if (is5325(dev))
 			b53_adjust_5325_mii(ds, port);
diff --git a/drivers/net/dsa/b53/b53_regs.h b/drivers/net/dsa/b53/b53_regs.h
index ee049927a63a..33ffc5903083 100644
--- a/drivers/net/dsa/b53/b53_regs.h
+++ b/drivers/net/dsa/b53/b53_regs.h
@@ -60,6 +60,13 @@
 /* CFP Configuration Registers Page */
 #define B53_CFP_PAGE			0xa1
 
+/* BCM53134 IMP SerDes, MII registers at 2 * reg */
+#define B53_53134_SERDES_PAGE		0x14
+#define  B53_53134_SERDES_BLKADDR	0x3e
+#define B53_53134_SGMII_CTRL_PAGE	0xe6
+#define  B53_53134_SGMII_CTRL		0x00
+#define   B53_53134_SGMII_IMP_EN	BIT(0)
+
 /*************************************************************************
  * Control Page registers
  *************************************************************************/
-- 
2.56.1

