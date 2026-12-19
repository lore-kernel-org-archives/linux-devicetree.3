Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695823;
	b=ju8cEixyN5Hjaoyx3v/32kdk1GRipfTBRIPIqQYS8SZlTCqUCCWkP6qCylC4w0mm0FkI
	 l3HArqRqSlUZFv1FUUAtDdX8ykTqmI6tUL4m/Q7Y+R+rcl7YLCCGEqck/mq07FoRN1fYv
	 CVgsiGrE67JmlMImeXvAC/CLKUbZe4ZhwV5uOX/EvOb690X2R6fxL5HEYRhuoWqsPw7gi
	 k8jGP38GZlenUuBoGRa7hdVNXfqP8uyXzQ0vqubNn4KUl5mVZuMdB3h2jHdwNNdfscBIo
	 23JSpP8heAGQ0Ljjl6zRw7Xse2NqHDLDhgbwvJwITdKRZg9dBby+sOrDn3DaJLgbozg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
	b=YepK75HIf9w+mQ3waxE5+IDyaMGPjd42HWoKjeggOUYAtmCwPoqWncmNyRB3ADN3MWzN
	 8eidZyqyTBwE5vOqt7krVXYWf0+mWgXHr9LgP+pIiaRTv/EIE8QFdVuZGgtL9ErqiBJNK
	 dPEV3td51XCCmlvXj1iHplgjkwrEeNBjiqohNMXfM2GQd2V5sdbJXKf8OjGqNXxpiPibH
	 MVawv9zt61fq2+JWaRnA3ybbNg0X633focadGUF0Y3k8JGo3vJouuITX0eV8qHOg/48aR
	 qTEmhFjvZigPXYyac7rSfPIZH3IzBLM2/UCpcqI/uMIrM1bqcNclVViKlyec5W2ksIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR7FgmKQ;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E346606A68F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 15:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E346606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZR7FgmKQ
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so17023095e9.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 07:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797695822; x=1798300622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
        b=ZR7FgmKQL1T8C7I/0mNobNk8BYQax3EXVk9GdG4XMV+CqUbPPuFJyJ2zLtt0jR+KBl
         AsQ57RVExG2UDcZSe0figaKWxeco0rnOhJ+pr3hQFvq9N3mhf1ttVD2hLo1GgY8DP1B+
         0wOJyaqqBGl7xJWTBnqUUBysOw+wkTmsiTb/skl27SbVg++VP6QYEI77EjWBre8yhqe2
         fe0JYkSK3D+27seFTXxqD77U0WD/d9LsGD6nGLE/TCFOzFcDvK2XIkcA6HjZfkidCK0Y
         KntkOk5HYuR/XuHVczWGHFcXpyGt4iPLfU/m871VGLPj2WLMowuJhYhDyDwUJNu3eFjr
         EYyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797695822; x=1798300622;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8jOStva2w8Ce+abRreFqJp89Uqh5tvaAhpkU91aX6kg=;
        b=ooVY6fNqK6gyHQCINMWlqWGwnrhQv99FMzDCBLZHF6L9GLKBXh3dP0bXFjUrBViEIi
         Ol/doijOtqIlTf4j6UwMbe7VzDk97wPJRJXXAGVMp09SkcmQRI7L3a36wzuq4c/SgZ8B
         leL4qErMrc1zR0Eb5ZUulSXfbXw2R6Oi7JfckhXhdWyd/mAdgX1b2kHsm6T7P92dlJHM
         OGyBQ0DfggqUsWNlFyOqnV2ZBphomHi6a6ZDSkUn1AeDFte05E//8zGa7k0twXQhkP0Z
         DyFeB1fM+LVX+7AcuQPo12JqfR2uMkDrI9pbpXh80uvzI410RkTothCBHf4J8cMfxr2+
         hQcg==
X-Forwarded-Encrypted: i=1; AL+hErHpwCiKnN0Ea22bG+PDAXRqk6Ps8RWhcj6Cy+dwrlodud0//9eI+xlUYLN2XxvW5IFNi9aj9xYDnIgF@vger.kernel.org
X-Gm-Message-State: AB4q+uGHzUSTtl0lzlYR56izaY1w9TirsTv23RsFpXoGVOmzBWfAN+Sb
	SQcS4qbbbd+QJ/52ABVkHMrKIJbSNwXMaUB812m5gxiavxCPMT0heczL
X-Gm-Gg: AZFdTZcTxWrJqVyr4c2ajJ1oSTaeTptzR869MFuGFxipDGHCiiCev8j1GR+8h6OtpWW
	dzMWjliIvHXZY9CKOuCy20Zo5LeEEFepzYXFgMFxV/oqKMixTYE+FiXI+AVYeAiOn1I3EU72BTq
	2cQKyTxPiP+X3sEWmdq4nEj2AyiUUfaQDUQaxTb2HJTtsP2Yh7MwheWms2wFixNaQRTzwEJOa+2
	o+7oq8RC8Uh8wxQqDfXVv4Ak+0ZdHg5aPmrn+paEyYu3cva4iE0MNwyTsGHWLxABdWjujePpKk8
	dcGCnZFeIgXIejIAjIUJg2Fta00phqVTnrR8gQ5zDUDN4a61D2ULh6cp4M8QpFNBT2dVB+Suh/5
	XK3reGUj1FQyrxFoVGwit0vDrx0YBosChR8Ryaq/IAaKYBTCbl9oJR0bSSdIwcJoA52bSyCzmr5
	wJO9e/29JrlrXkcwk+4ZYXHhfFlgmwu6mGoGutDKH2RrhHZD0+hRBAkqbAL5RCn6GtyQEXRZQ4X
	HeOA5++opvafdmn7QEu4SSkMuvSNhtRxYz56527HZmFq8tIiY82u4Ju751+hhNvS1XLLEd0lecl
	J4nDIFoKPq1QHuhu1/4ZIPMTQ5M4i7aoWmSCQwmCXFCdkYTKzumfDNp3CxS3AxHsoCOzoLJRWos
	bfqWSNXAHOmin
X-Received: by 2002:a05:600c:a016:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bdb2734050mr33182215e9.1.1797695821485;
        Sat, 19 Dec 2026 07:57:01 -0800 (PST)
Received: from hp-z640.tail1303c4.ts.net ([109.77.137.170])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056841sm51763755e9.13.2026.12.19.07.57.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 07:57:00 -0800 (PST)
From: Owen O'Hehir <oo.hehir@gmail.com>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>,
	linux-rtc@vger.kernel.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Emil Renner Berthing <kernel@esmil.dk>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	Hal Feng <hal.feng@starfivetech.com>,
	"ziv.xu" <ziv.xu@starfivetech.com>,
	Conor Dooley <conor@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	E Shattow <e@freeshell.de>,
	Kevin Hilman <khilman@baylibre.com>
Subject: [PATCH v4 3/4] MAINTAINERS: Add entry for the StarFive JH7110 RTC driver
Date: Sat, 19 Dec 2026 15:56:53 +0000
Message-ID: <20261219155654.97927-4-oo.hehir@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219155654.97927-1-oo.hehir@gmail.com>
References: <20261219155654.97927-1-oo.hehir@gmail.com>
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

Add Hal Feng and myself as maintainers of the StarFive JH7110 RTC driver
and its binding.

Signed-off-by: Owen O'Hehir <oo.hehir@gmail.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 006c0f8075..ade1361b48 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27359,6 +27359,14 @@ S:	Supported
 F:	Documentation/devicetree/bindings/sound/starfive,jh7110-pwmdac.yaml
 F:	sound/soc/starfive/jh7110_pwmdac.c
 
+STARFIVE JH7110 RTC DRIVER
+M:	Hal Feng <hal.feng@starfivetech.com>
+M:	Owen O'Hehir <oo.hehir@gmail.com>
+L:	linux-rtc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/rtc/starfive,jh7110-rtc.yaml
+F:	drivers/rtc/rtc-jh7110.c
+
 STARFIVE JH7110 SYSCON
 M:	William Qiu <william.qiu@starfivetech.com>
 M:	Xingyu Wu <xingyu.wu@starfivetech.com>
-- 
2.43.0

