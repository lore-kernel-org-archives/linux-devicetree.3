Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798899546;
	b=0TNnipwwNc0zOFQvlCWe9T8vOeOX6SA0by1g2GHMj6Tt7N3wfiYmW2ZB6G9elbbO+7rS
	 +iSxORYNiJuUo/F1uVunK+4vjzxAeT5N/gmkLlJR+C/Zi+4bKO31k1Xau8i4Fs85kkp+w
	 NY36DpciDQLwbyn4PlN077Naf15H3Dvxe6/DHu0MSOTUR0O5PehDYTqq1bCk8f7Pd4B6S
	 FfIw51WKKOm0x0CCSTjebxe4iJXhbtzydoH9YM34+yb6v/HuS+ARXdcy8rt6+p5HBdrUG
	 v7fNodbSEs19YGncAEnxFz8jOaXGhBdDDmmgfN0F7loHSRKpnJEutPBTKg5aLQbnVIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798899546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eN1Dc3HP94HvXfmBZyseR4jKzfwNRS3VJxbboI7uKIw=;
	b=bzaOTGww0QD5ElfrmD1zWZGfpn3pfL1oj+8e0YW7jzdr1zqhoi5G43PNUXvx2DSLdRc3
	 9M/UafY5KV3iTNdPIpUNtOw4YuP0IvCUaqdxQpgwy3WVY1MkGeeBV2Am6QeC6mSDk59Qr
	 rQeSOhMk3Bc5nTQoEwVkd3rv5YEG/V6KXpKYNeoTQCAn7H9VsZNlp0jaJjR+DOgio8ag8
	 /BnZHPvP7PPJnxpsezALvSH3IvL8r5V9QaGAIL3gKe04lYsB47W/hwB3sHGjYEjyfWyzF
	 Alk5s0N2+OMvKiUAb6Osp7N87G/tu0TTY3m1hFsjUWUxuZHvjzkqJPmblSgrtAvoRqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mkr1tAdx;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A97A606A68B
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:19:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A97A606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mkr1tAdx
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso1047851eec.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:19:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798899545; x=1799504345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eN1Dc3HP94HvXfmBZyseR4jKzfwNRS3VJxbboI7uKIw=;
        b=Mkr1tAdx2CcWmOva34ZaNg5u8ZxgNT5AbKleVa1lNAdiNKPFgMismbyYPgXScnP1Q5
         KmkDXnzE1NjIZojBVNzD3JVx52KPGKX7u9U0xxr4RBecreg2XjNakoUy2uOQRLFUeJaY
         Fri6/XT7elgG51vDKcqj24Y605r8S/Z2QJjT7qxFxw6Tdk0A5BJqkoxzUBxSPMXJiENp
         GDX9e++goWQtzQFdYBCAcGAlgIx6y+CH7g/e3Me6cR8/GINrDB0m2fxMruvD+lpPXZkj
         oalYc/g9nfP4CCvfK2o8RH2MEhI++Y9l6DnDdJ5gpgfdY6eQ+8jCMkYRi8q4Rv5nG5wW
         EGiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798899545; x=1799504345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eN1Dc3HP94HvXfmBZyseR4jKzfwNRS3VJxbboI7uKIw=;
        b=bsUFu/uWSpKRLwhe5AqnMUO0OSZHPAwrJwZ9MlIsUe3J6uw70BnhnMhPq+5g0jbM1j
         ZQ29RgS3k4VyBpNnAl7Y5SclK+CaxgL2nslwHfgTTcEpBIH2jMUqfRWwpJfmKIBO7F8l
         GIr/ELudLd/bmiHvAiBugcL0tfaVBdBDj4NV7ARyF8toncLAlgIOoNeTzCJ+gvyOJCBx
         iJupVYY9TpypZblzmxnBv6OwkxxwzLn2nuSX4aX8CLt7u1teiKJ+OcY2ejPNby713whN
         y2v4Vt+jEUuWhr6TH/JKFsGqOX/MDicI3qIsglxYgnRlZgC37iZULYUZt7Yxp1S8ppt0
         dnfA==
X-Forwarded-Encrypted: i=1; AL+hErFIFGUOwpI40M5BzmJqCuNssiNtb3BNsg6hDT/0WCyjvrSVVlYibBAyWCCcmXLHhs/ppaxy5nhgfddT@vger.kernel.org
X-Gm-Message-State: AB4q+uEp0/lI7tGnPIBkb1FmVvwFu3dKRfnnCMNFnesdgFDi96Q7lesI
	ReFK3fGKpsMqe+kYxGky42o5HSh/tDNaetMjP615Zzp8GtoprTA94n61
X-Gm-Gg: AZFdTZfZKt4Q2ZFAE8vKJiXn4xZJGWotQJSYPEuGBb37PrWD1W3q2KpnqfciB6Fsa80
	z/DWyrBOuyCyyB7xSXfKBEtpQtgx3Jjv8b3J+31P3innyAnga7zfa/cN1io6kyHTzSmutwZVgYw
	Te/fcBpn8pVAr/6M/RrA+s2TlODDseOV2mt6lP33eFce2e2pW+zWrUeRVMGu9P7bOqpmVL2pGtU
	3n4AKuzDesZsmQgbtl7rNSSKhPoXJLE0d7oMqr4dN8fK/PE/IAJhrkgmhqZoQkXiCg7Oxl6e12y
	GmLz0l7EzYIapE4IXe5DqUrvfQQOo7H7dG1DxlwgTPpObnt6b9xUTlCLtsNo6L27zQbXwldTmmr
	L1vTj56Y2+0Rpm9Xlq94WuZYzl7irOrP/M07eLa7MR+z7Bm0oSrZAlAXQpMZT7F4TeEj+3pMxrl
	Lx5jmpUQHusynpzdWFyjlxlKJ8vrnVbCdHZlPf5evGEkpXeIN1jFzNQmcMi1wyUeApwnAbgwdZd
	UAUPDgSzN7tWxXmGrH7gDAhBIpLJuWtTxXLzOei2Q4diwgapVe9enJKvXyxpuc6gPM3vhMqc49n
	UZZpW9o7f6yrbnZov5pfHuNF8WrbN3YBeYZOMNr5AeOzE0kblPLw7G97shOSBVNJ2G3IyzX5M3k
	GHS14hjbRDhVxiK9UOaYlynrFPCqeHD6YO1OdPA==
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr53714951eec.7.1798899545262;
        Sat, 02 Jan 2027 06:19:05 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm114719848eec.16.2027.01.02.06.19.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 06:19:04 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Alexey Charkov <alchark@flipper.net>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH RFC 4/4] usb: typec: fusb302: Switch the sink path
Date: Sat,  2 Jan 2027 19:48:38 +0530
Message-ID: <20270102141828.719aefa1e151bf80@lapis-mainline>
In-Reply-To: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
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

TCPM tells the driver when the port may sink power, but the driver only
stores that. On a board with a switch between VBUS and the system nobody
opens it, and one port can hold up VBUS of another one, as seen on a
PamirAI Lapis One (RK3576).

Turn the optional vbus-sink supply on and off. vbus and vbus-sink may be
the two paths of one switch, of which only one conducts at a time, so turn
one off before the other is turned on.

A path that is closed when the driver probes stays closed until TCPM asks
for a change or the regulator core turns it off as unused, so a board that
was started from this port keeps its power while TCPM looks for the source.

Signed-off-by: Utsav Balar <utsavbalar1231@gmail.com>
---
 drivers/usb/typec/tcpm/fusb302.c | 47 +++++++++++++++++++++++++++++---
 1 file changed, 43 insertions(+), 4 deletions(-)

diff --git a/drivers/usb/typec/tcpm/fusb302.c b/drivers/usb/typec/tcpm/fusb302.c
index 67f29937eec2..4b7914d3843f 100644
--- a/drivers/usb/typec/tcpm/fusb302.c
+++ b/drivers/usb/typec/tcpm/fusb302.c
@@ -79,6 +79,7 @@ struct fusb302_chip {
 	struct tcpc_dev tcpc_dev;
 
 	struct regulator *vbus;
+	struct regulator *vbus_sink;
 
 	spinlock_t irq_lock;
 	struct work_struct irq_work;
@@ -787,6 +788,32 @@ static int tcpm_set_vconn(struct tcpc_dev *dev, bool on)
 	return ret;
 }
 
+static int fusb302_set_charge(struct fusb302_chip *chip, bool charge)
+{
+	int ret = 0;
+
+	if (chip->charge_on == charge) {
+		fusb302_log(chip, "charge is already %s", str_on_off(charge));
+		return 0;
+	}
+
+	if (chip->vbus_sink) {
+		if (charge)
+			ret = regulator_enable(chip->vbus_sink);
+		else
+			ret = regulator_disable(chip->vbus_sink);
+		if (ret < 0) {
+			fusb302_log(chip, "cannot %s sink path, ret=%d",
+				    str_enable_disable(charge), ret);
+			return ret;
+		}
+	}
+	chip->charge_on = charge;
+	fusb302_log(chip, "charge := %s", str_on_off(charge));
+
+	return 0;
+}
+
 static int tcpm_set_vbus(struct tcpc_dev *dev, bool on, bool charge)
 {
 	struct fusb302_chip *chip = container_of(dev, struct fusb302_chip,
@@ -794,6 +821,12 @@ static int tcpm_set_vbus(struct tcpc_dev *dev, bool on, bool charge)
 	int ret = 0;
 
 	mutex_lock(&chip->lock);
+	/* Both paths may share a switch, so open one before closing the other */
+	if (!charge) {
+		ret = fusb302_set_charge(chip, false);
+		if (ret < 0)
+			goto done;
+	}
 	if (chip->vbus_on == on) {
 		fusb302_log(chip, "vbus is already %s", str_on_off(on));
 	} else {
@@ -809,10 +842,8 @@ static int tcpm_set_vbus(struct tcpc_dev *dev, bool on, bool charge)
 		chip->vbus_on = on;
 		fusb302_log(chip, "vbus := %s", str_on_off(on));
 	}
-	if (chip->charge_on == charge)
-		fusb302_log(chip, "charge is already %s", str_on_off(charge));
-	else
-		chip->charge_on = charge;
+	if (charge)
+		ret = fusb302_set_charge(chip, true);
 
 done:
 	mutex_unlock(&chip->lock);
@@ -1839,6 +1870,14 @@ static int fusb302_probe(struct i2c_client *client)
 	if (IS_ERR(chip->vbus))
 		return PTR_ERR(chip->vbus);
 
+	chip->vbus_sink = devm_regulator_get_optional(dev, "vbus-sink");
+	if (IS_ERR(chip->vbus_sink)) {
+		if (PTR_ERR(chip->vbus_sink) != -ENODEV)
+			return dev_err_probe(dev, PTR_ERR(chip->vbus_sink),
+					     "cannot get the sink path\n");
+		chip->vbus_sink = NULL;
+	}
+
 	chip->wq = create_singlethread_workqueue(dev_name(chip->dev));
 	if (!chip->wq)
 		return -ENOMEM;
-- 
2.98.0

