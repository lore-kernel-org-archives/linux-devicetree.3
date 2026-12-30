Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619117;
	b=Gj/OIZKj0X0xvC7gpc6aTnyVMVMNfZhFv7hJ9ROZtRl3xerQdiLYrj4NY6Q5AEU7cfpH
	 Pg0d6kzh7OqhjJtjv3wwvTLmWOI6zZZWOX3TAEPcF9vtNqP5aYVOyZzURKt+cZl+ghPea
	 mD/wJvjkYHdbDAcIukqaa9y1T8FDU3DR21afhN8TFY+W3zXDPd+x/2WandGBcCzHe96Ca
	 bznlTht7ACxp1bo5BFgNte47E2oLKBpLr+om+hPyeC0zQYOkC9oJnQNqkUJuA+nSNQWBy
	 UDf4Q4+aIXoZMomwPVi4IOIHBWEmib2fSzEG9CEV3RGmLbrYO078iI0nYZwFqIJHIRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tn+nW7yr6FiA8Wu5KbPM94Mw+wEevrUEAk7sYH/1qlI=;
	b=tfaQMkTW4pmJ2vReRKL0n0hWHeWlCEZ64rKA/nPLIS8VnCdRvM0ovkcNSCVUaVGzTZuF
	 wMY7tuSqX3C69HdFuMLECoJNI1pkoXYPNUaj55twfeYU8ndfytGeZJLFopkRZ/J4b5WQk
	 meiV/VMmyrTu1av0Lwjia443ntGOGLBpmogCBfOuR6bT9pkTxbtY+SZNDfjKmmMyDmzCi
	 lRQDs6G9JKLZO6LOOjVfLwdYfrRtmo3XrJ5sTHcYjHS4t4iPRP6ZIPB8vVzl7j4cWoavj
	 iPAhz2OyCC/8e4/VrUtm+l00DIoGzdKT2fu4euloWHGKVnmBzF3TH7hL6n66z5M7YqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMpYBh8u;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B25BD606A686
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B25BD606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XMpYBh8u
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7470ce351so64988135ad.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:25:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619116; x=1799223916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tn+nW7yr6FiA8Wu5KbPM94Mw+wEevrUEAk7sYH/1qlI=;
        b=XMpYBh8u5SHHjDzoe1D2KxSSWtvOz5H0JbpZR9cSIII7wfHCI8pfQIRQK6SnidcbWO
         h2ynFHYue9Vf8XZOcocU38U3axu/pUXdDUa3KOCDmf/sag5+JTJQWZR0ntfR1FpMYbtj
         veB/zdFZoA9m4vWLk4zJzTPhJtwiUBi+6u0ttzMaQclDGfR32a3DCImqnIL8yXD/NLVy
         P3Icei5DuphoXRf74lSAHumFybYrqJRDQBAKJXYkNfoy2RKC3u7cIiOovccTShm/FWxS
         Uvb/8N2TpnXNrnP1S/mfgKtZnb3u93wgVQE83Z4hHIp0BKeDMmVO3mZpeWWi6Rbn8R3/
         xPyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619116; x=1799223916;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Tn+nW7yr6FiA8Wu5KbPM94Mw+wEevrUEAk7sYH/1qlI=;
        b=SiB/mN3ODCm8dqxdQtyfEGgTiKpNgL4ARGHIpOTlsuc5MysmUQQwVQ2Ax8Mlf5W2o+
         yie4a61LNc2W8YnRTCh++cpikLPsXrEk3Ijx0AjL2xhcbZZxP4mpI+h831U8RPqhrq9U
         8iYj92l9iYTWbDHFLNE9WBH3mCPphn4d0QnJG4VRSai60H0Qi/e1HnZCoDqHhY9Qc+ol
         YC7f4EdxwR+QxXM7QX37jXFJ57D39MA+sNb7YCO/1vLfRusGD6L0H0O41f+/ssmtDD0Q
         hxTaaJE3HS9bkrG5RWOJJeLWROdCi3tViOrr/4r3jlcLcuaK4tXdqv1m9jpn+OjILevt
         cPsw==
X-Forwarded-Encrypted: i=1; AL+hErEJTuROa5FlRaN7z5ORkKCEahXGvViu6CtK/zSvvtB5F22uj+puYBgTBNupLgHnmo/om/fGuqX95bNA@vger.kernel.org
X-Gm-Message-State: AB4q+uE7UrGq7SgvhZFB2/iBxMspegA0EPFNeSgT/bruxUYE1NzS3mvs
	O+W4y73D/NPfE1xKzHZ4AKhz3FDuEDaAb5bvnDa3eKIV9oj/ldQNaVLx
X-Gm-Gg: AZFdTZeOk3Q2dKTHp4JerlE0rWyuQZ1oLpOqxb1cuabdyXv8hrsZaRGNI6hg0ZqZsKJ
	JffAeZeln4x4zNU/9RsN23DVzBQSXU+uczIvKVrUlt/E5+tWqY+nw406XW6EM/s7ey1y2cWyTxA
	+H3dcUq25WSOHcQdIis7bCanLgaLurkJi6oPb6YlThgxXmKQhD+q20vwgJYp+PY8G8gNGLWonMz
	I3EKEcrQuyB9KcdkSPFqZFQsc9nuR6mPqEniOoXqHrMIkaSAUShibNtkVjqcPtEDQ96ShztrCTY
	U9HK3IvVwpL2WTnyfuNC2T6eTtQ/6yLyLS44hKg6qaepV/vI3gwE4SUjhjSlzZBU3QapVrSTuYU
	PHAxeGRsT8i69UoZMPcY/zEdrnGUXa1DSdQALvtj7KgOzWi/sXvZkckdVA2CL+FZtNUrcdlsGke
	RGRr3zYR1sAlZ7LfLq0ey7F0TKre/SwTSCwPFBbsxXf7dksL+QLDgV66b4kwHHh7CVhX/o77LmP
	XNPkHouYIk1lzNCwt03lPVD5WtGwog9f6G4smcONFv+w+7EuoLgQdRtGmB9NaId9wJRjvLDkt0x
	vZf9xZzJ66dVefWU7gaIjPIQGGZOI2bN89bOO9QDSS1G22pe1QJM7cOZk5/pe8h6AMBmfMxsJIe
	yLAn9+gvTok2VnBlFDtccGg==
X-Received: by 2002:a17:903:46cf:b0:2ed:8bce:aa38 with SMTP id d9443c01a7336-2f77210dd4emr219653085ad.3.1798619116003;
        Wed, 30 Dec 2026 00:25:16 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.25.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:25:15 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH 12/12] iio: gyro: bmg160: support interrupt trigger type and open-drain
Date: Wed, 30 Dec 2026 16:23:33 +0800
Message-ID: <20261230082334.1664618-13-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
References: <20261230082334.1664618-1-jerrysteve1101@gmail.com>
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

The BMG160 interrupt pins support active high or active low polarity and
push-pull or open-drain drive, but the driver ignored the DT trigger type
and always requested a rising edge while leaving the LVL bit at its reset
value.  Boards using active-low or open-drain interrupt lines could
therefore fail to deliver interrupts.

Parse the DT trigger type and drive-open-drain property to configure the
pin and request the matching IRQ flags.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/gyro/bmg160_core.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/gyro/bmg160_core.c b/drivers/iio/gyro/bmg160_core.c
index 8686d748b1e4..ccddd7a29191 100644
--- a/drivers/iio/gyro/bmg160_core.c
+++ b/drivers/iio/gyro/bmg160_core.c
@@ -1058,7 +1058,6 @@ static irqreturn_t bmg160_data_rdy_trig_poll(int irq, void *private)
 		return IRQ_WAKE_THREAD;
 	else
 		return IRQ_HANDLED;
-
 }
 
 static int bmg160_buffer_preenable(struct iio_dev *indio_dev)
@@ -1141,20 +1140,35 @@ static int bmg160_trigger_probe(struct bmg160_data *data, int irq)
 {
 	struct device *dev = regmap_get_device(data->regmap);
 	struct iio_dev *indio_dev = dev_get_drvdata(dev);
+	bool irq_active_high, irq_open_drain;
+	unsigned int irq_type;
 	int ret;
 
 	irq = bmg160_get_irq(dev, irq, &data->int_pin);
 	if (irq < 0)
 		return irq;
 
-	ret = bmg160_config_int_pin(data, true, false);
+	irq_open_drain = device_property_read_bool(dev, "drive-open-drain");
+
+	irq_type = irq_get_trigger_type(irq);
+	if (irq_type == IRQF_TRIGGER_FALLING) {
+		irq_active_high = false;
+	} else if (irq_type == IRQF_TRIGGER_RISING) {
+		irq_active_high = true;
+	} else {
+		dev_err(dev, "Invalid interrupt type 0x%x specified\n",
+			irq_type);
+		return -EINVAL;
+	}
+
+	ret = bmg160_config_int_pin(data, irq_active_high, irq_open_drain);
 	if (ret < 0)
 		return ret;
 
 	ret = devm_request_threaded_irq(dev, irq,
 					bmg160_data_rdy_trig_poll,
 					bmg160_event_handler,
-					IRQF_TRIGGER_RISING,
+					irq_type,
 					"bmg160_event",
 					indio_dev);
 	if (ret)
-- 
2.56.1

