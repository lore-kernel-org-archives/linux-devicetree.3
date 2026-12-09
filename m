Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796855564;
	b=kwwLKdZsnZ4UTCatNeVNkjDB4XWpKPKJheoWixrDS8D49bm7tQ8xYRSGv4zRGGcHDaQ/
	 3F5KTZ8lVizO0Af5Eq5A1dn2vbpPVhTgy/DaHjCIKA7s4IW7b0JVCgjTfI+Lf+i6nkDJh
	 6dYSxs6p1TdwLxUpdLK+mKeZxtH/1eFEoa+fQcu6q0IfWhZqVeODRtCpcPZuuSdcpCerc
	 NjssnnbnUQ5fPsBk//lR/akxkhFAHhwRocaJZGwP5Who/NSGqUQpcqov6dciDzLgiAXL7
	 T05ckRgNQPK1yLvmI1IVp9QP5l0kQ//VKa2ogcvC599L/wedqOAutWMoux7NbLJOSkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796855564;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
	b=xGWgLMYJYb9FVMW/n0G4a+NRe4bPkyyDL5ac5JJ7Kpapd9o35ixh0n3M3AcPuQTbRksO
	 ZJF7YBxELuOvfI53NFvqMSs/thfAyCtRvYmyjSR9NbdBlMiZxXN3P8wCg3oQxKR1h/W2a
	 cy7c5IBXtH5/j0Uv6yYi1JsAub26Mvu9F81ZlsHlbctUN/XpfhioVQ2h/w8odCf9WcPw2
	 CMNRq46Tjj9CncpyHU58V2SQFJTxrul309hHoSmR6MqzideijyEWWYFKUk6SSfyo/Ldoa
	 IiUgYhuE0ZYPHziE045iLmpTVk51tBrpKTiIF99HQ16kpcCGBPrifniCbtKHgpc271g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGd9yPDb;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FD38606A327
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:32:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FD38606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGd9yPDb
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39dfe8f97so1023306e87.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:32:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796855562; x=1797460362; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
        b=jGd9yPDbd9gvqJtmqn6ij4BYAPhnNUukGjy09kin6POA3Q3Z9lHigZgLudKRI4b1HU
         +0SBiYZCewdZ92WSGyof5FGPvyF8DRhl+r2aUrXLqzl9Mn5zv+XLdKF6X7BJlm+p4ewt
         k0oD46ZOYFlGODwxVnEMNcX0Q6ADb0hnMEGABPRj3iIKYbCM5NMLk51rI12uZq6H67ve
         XeiXbJvQeG9xtyVeuQHsZYwiyHYcy+5PJxZuIS7hYw2YQwFdExlEXQu0Cj59sb6xTeK0
         kRmso7cvYz56yWg7f0ZOUJwKbpDOd3pTCABnPWEWtsnW4jH2HCr0QVQ1dTaI6f386p4l
         FpBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855562; x=1797460362;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FM4XvmWDf9cCE3Nqbs5N7k40SUXT/TdrNH+SW/ZmVyc=;
        b=WLmusqGIEXyeEuzBX8QtvRELtNS9/yQFrVpFFpa7e2lNwe3ASyoHzq3OZp79i3L2lu
         AaXeQxGIUWGR1hXc6G3RfyAZR+Bau2xAT/34bEqCijrHTuVJenMsY1finX1SfOQB4MYe
         /dIu28YQo+HVDj3AylTBBlFx1sjNKFJrabotJAz5nvCqE8wm+PkNLUuvn2iG+8cNEgPV
         HJXxidbtkt+sciJXqLXMr9ZmvMTzxsCLJe6hC8cT56CiBybdPtq1xeJWMvjrjy2/0GmF
         OZWyFw06wAtdE5PiTPWIWOfjyvdcwuyK+LHJ7ktkCng1qNpzLG+oCZS03WcmqNgIo1KM
         7s6w==
X-Forwarded-Encrypted: i=1; AL+hErG3twycGApUfmq1RJX71LKlhtE5r/1ZnkRsw0JS+Vtg8H8KIPT7O7c0xa7BH+/EUR/IQOZIe/MORR92@vger.kernel.org
X-Gm-Message-State: AB4q+uGlT4L0rvhI/UgM5RnOIu6U2admY7i4vMoFGHiXGMcSX5MWsJzz
	3Zc1HCSAT8y/4IkhlRA8K7u7+Gs50I9WI5Xy0R2+cX3QL3Klf36nANTFUFQt3wU=
X-Gm-Gg: AZFdTZeDi3ihguJ8MvUI5uEg3MmsmphyEpUBkNALOLSTWWvT9JMLsjhrpkL13byvFz8
	yq4nnem+RrjuJB1Q3oayXB2uR4eY2Q7O/prQTjuJHk2xmZNXxRIevp3QIMLC95mZBa5tW848n8Z
	IePTTiWnMbpyUUVoZBb5MxL5DAVTEVEux2AbrQao+MchFx0hmaNxapCxJn8mS6pPaonrGKLnLeu
	rGTHdgublmbVkHybBdkzzkPjfqHjZVVAFgH18DlQyqQe0NZajhLy80e6pKbTcpFJddrUmZQEALP
	vRFMZODmPMd0hsTND7a+e1eCDqirGRHcU0YA2LGBJRKsUyM+Ts0J4rOvhaD15259NgD9/2CSSCI
	7rC/nvLsJhGC+IsDTcVIEtNJ41yyFj/ExB91rmZUC/5Fz0V5H5hDjIJPPN+taHMHwgV9mZ6TRsV
	9na2WzhDeu6WOkphakq0hI2sRT6kLVBlI+l1cJuifEoM73sZHv80BM/5aZIUYEmOED5KH3wseOW
	TePRtvFL3k3QI2qa2OwWLjIMxflNY2rEKkj3h9J+FngQfiW0EpEI5p7lk6WTI89Ndzx12UocGeP
	x22lF64HGf9iNqzN+xOX1RcyREmD0vJuNA0yGaVEuQvuuGUaKCyvxw==
X-Received: by 2002:a05:6512:304a:b0:5c1:4a42:fb17 with SMTP id 2adb3069b0e04-5c3b4c1b405mr963272e87.59.1796855562452;
        Wed, 09 Dec 2026 14:32:42 -0800 (PST)
Received: from [127.0.1.1] ([185.159.163.49])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b45e2865sm816593e87.56.2026.12.09.14.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:40 -0800 (PST)
From: Asdlerto Korry <korryasdlerto@gmail.com>
Date: Thu, 10 Dec 2026 00:32:18 +0200
Subject: [PATCH net-next v4 2/2] nfc: s3fwrn5: i2c: Enable the supplies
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
Message-Id: <20261210-m52xq-nfc-netdev-v4-2-b757b24adcca@gmail.com>
References: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
In-Reply-To: <20261210-m52xq-nfc-netdev-v4-0-b757b24adcca@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>, David Heidelberg <david@ixit.cz>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: oe-linux-nfc@lists.linux.dev, netdev@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Asdlerto Korry <korryasdlerto@gmail.com>
X-Mailer: b4 0.16.0

Get and enable the optional supplies before the enable GPIO is
driven. Boards that switch one of these supplies from the SoC, like
the PVDD supply on the Samsung Galaxy M52 5G, no longer have to mark
the regulator always-on.

Signed-off-by: Asdlerto Korry <korryasdlerto@gmail.com>
---
 drivers/nfc/s3fwrn5/i2c.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/nfc/s3fwrn5/i2c.c b/drivers/nfc/s3fwrn5/i2c.c
index 783c87425..c13cfab8b 100644
--- a/drivers/nfc/s3fwrn5/i2c.c
+++ b/drivers/nfc/s3fwrn5/i2c.c
@@ -11,6 +11,7 @@
 #include <linux/gpio/consumer.h>
 #include <linux/delay.h>
 #include <linux/module.h>
+#include <linux/regulator/consumer.h>
 
 #include <net/nfc/nfc.h>
 
@@ -144,9 +145,14 @@ static irqreturn_t s3fwrn5_i2c_irq_thread_fn(int irq, void *phy_id)
 	return IRQ_HANDLED;
 }
 
+static const char * const s3fwrn5_i2c_supplies[] = {
+	"vbat", "pvdd", "avdd", "dvdd", "pllvdd", "tvdd",
+};
+
 static int s3fwrn5_i2c_probe(struct i2c_client *client)
 {
 	struct s3fwrn5_i2c_phy *phy;
+	unsigned int i;
 	int ret;
 
 	phy = devm_kzalloc_obj(&client->dev, *phy);
@@ -160,6 +166,16 @@ static int s3fwrn5_i2c_probe(struct i2c_client *client)
 	phy->i2c_dev = client;
 	i2c_set_clientdata(client, phy);
 
+	/* The chip has to be powered before EN is driven */
+	for (i = 0; i < ARRAY_SIZE(s3fwrn5_i2c_supplies); i++) {
+		ret = devm_regulator_get_enable_optional(&client->dev,
+							 s3fwrn5_i2c_supplies[i]);
+		if (ret && ret != -ENODEV)
+			return dev_err_probe(&client->dev, ret,
+					     "failed to enable %s supply\n",
+					     s3fwrn5_i2c_supplies[i]);
+	}
+
 	phy->common.gpio_en = devm_gpiod_get(&client->dev, "en", GPIOD_OUT_HIGH);
 	if (IS_ERR(phy->common.gpio_en))
 		return PTR_ERR(phy->common.gpio_en);

-- 
2.53.0

