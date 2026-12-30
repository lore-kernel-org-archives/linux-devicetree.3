Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619101;
	b=PI8wqTRc4alvU7AeV/APPVI9ttCwPgMbgpLTvCECEaWPdHgmr218lYXKSEYiqf27FzX9
	 1Dao0SBrV4bnboZvPUYHHuTQivw7qA129lIauLcum+/IQvb3RKzA3hvxGTAz+ued095IB
	 a3bDihOWuHIBwcqUSX2g+sPgBSDbwX9Ywr/fTgWhtwuk90/pjcQPQxwXXIy8pz15Vmt+k
	 0ZTVhGI6dkdzwt7wPl4ViNJ8qZzlxPCcSa+V7dB9DsYCwCXIdu6BfuGogkuSwH3NiqxsH
	 kvlTpkEI8gn/6RlZM7oHn6+pZKRJyUYstXDHzshGRjBCZBs/M1T5m/6nvWzXVACgLJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619101;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MQNYw7C4fTncbCvZXM7ATBIDJ8szv2FSefY3dGRCT00=;
	b=OrAz0gGBrXX82o9wor7f5as2KYO8CgmSd7JPtwa2QnGNHldBz3E5ruUHqvqwmsUWiBJa
	 UBO6Erg4gQ6XlW6m6z7mTcKwBaHqdqOb5esLNujEwxiwJmk4/37xLEXHFKriYMkujGxj5
	 RkZ2XWCv74icesImRMYfHicaRl8wys1UAWBlRvOwV1YXlaKLUr/Pw1dZqA5K2CvzG3hzW
	 zK6HS0u9hrQNa+8LapSWVjgWks5T1JxC4AjvN21y0ULyn6XYuM6pn1E6IwclYnwhpIyk5
	 CVlxwULF7U0eBJAPqBqYbXkltzZ8ZOmHfl8xbjecoPkJr7oXAji3qxNBqwDU7FkcaMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXTkSQ3e;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60D8D606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:25:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60D8D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OXTkSQ3e
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so3410029b3a.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:25:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619101; x=1799223901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MQNYw7C4fTncbCvZXM7ATBIDJ8szv2FSefY3dGRCT00=;
        b=OXTkSQ3eBqubSLpC/a3LWLbz2a0o3+N9ym2+hyImMs3qxR3kmJheggJXQMYfr97Hdl
         3lD0t5EOFKAoOwKcDSUCy7QlXUWn0XwozKI/7t9WxJ7h7x6wSSgfvwPb+mMcb1FD41eG
         1krlYz+uJvdAWx90dNloXH+a7hD/f9FyuQ2zTlAI1TRhrn6S3Wcl+zYXBVuBx5fkooZj
         g2ueWvQPwLT9b5Yx9XEuHTAGcrBL7pcP440k5z1jMxWPAF1ioGqd8aX3SK2MMRbzxm3A
         Scbsj2ATTgjo199HtlSHmrtyYkU3Ftjf9NMMdxDYex3TiBY7wCysS1biQZ9uznK5g3bN
         62tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619101; x=1799223901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MQNYw7C4fTncbCvZXM7ATBIDJ8szv2FSefY3dGRCT00=;
        b=SE69FfM6RE8HtHvBBX63RkvXjxxyZmxcMQPB1agz1ZLAhV7z99JKJddrss6XbVISDv
         YiNmyxj1mAeC6SsarOpZ+VIe5eVvdvlhh0UhQq1lANNwH0ayW7gAosYZqRFHQHo+CoQw
         5H9xyBTWF0Rsw4Mse8whPaYmbSnUajBotQGLVp1z+zIcUcXEkI7LMfgCs4NPc3HYQ989
         neuojICufPC1qJvl+TxbcyXRJZ6ZRvRf3v+YKRRpqhK+faLp7Fbin6PPI2CBRXcWnjD5
         Cp7ESN9juhUDraPrF8rWo/Hr1N2KrSR1/8RFamgfGPP5AAzosV89lmbO5sCoLF+6f7tm
         Q0pw==
X-Forwarded-Encrypted: i=1; AL+hErFGwAlhRobYkTl3h7TD0mKMGOeucY4cEGN043JnOA1O5CX/Lxc3a6dKOTt5knGTneWnFThgIXWOLmjC@vger.kernel.org
X-Gm-Message-State: AB4q+uH3YeHfXmMFnMwFAll+3YGrW8FfZnBS8hgiLLJGZj72R7Eeb09J
	8KgP0JZz/VclwMGr3S1cgU5tsejYcA/5CVmn4Q9mRwUs39zV+FFR/LUb
X-Gm-Gg: AZFdTZdvsRnBIN28mYxSh7p7jwZufRMfRd2bIulnVBfX9U28iwtLc0/nDIRJ6wsaYgG
	w2rbhPG38p9x5QPcVW9yiAY8tZw4fmAkqzDBUocYLHz2UzXs3/K7vnkzMO63SOoELMS8ZZrvRUW
	O9V7Eq9zNx5q0ARprHaj5yiOU6I9qq7LM4lUykHvwLHtGP8lZe4JthuJEpOmu2yIbvr1VKCGu4T
	bw6W7IW/8+AHAbmJqJYRnAgBH5KZXWh0Cpurs40HsYsu6KHTS4wPMyLWboNESbOGTgYJiIUB/qj
	aRBcwStcvHDVS/vUMxqNEOoCVggK+aOcVr2AEHGHNwq9RRv+benYiccixMEc7eZp+iVDXF5TwXj
	Ja9b32xHgTVPxBUywts1p29j1DUm/dfxScVa1AmkcUnm3j+dvlLd0PJ14VRlnJOHuidjPkec/oW
	xmdzkhqds+rOpdsRgCU7B3Ydqodve21Erfogb8W57MoY2f07kvC+3ROau5yOoGcNyDo8kHjSNsx
	yK6lmb4Hyo9WorXLV/D/lXFPmRHxc6yVaHre4n4MxGKM6LO5MMp3UESBi0vF1qISAhxvTcfulr8
	h/Sjj+hcbjHIqNmaDClyI37KTAEDdqzXKroAZOLyiKySt5+dcUFLc1KluP2ctnHAUgHvLO5H02l
	eaxhUmjTQdxfgWr+4LicofA==
X-Received: by 2002:a17:902:da8b:b0:2f7:294a:5eb with SMTP id d9443c01a7336-2f7723da128mr197492675ad.61.1798619100684;
        Wed, 30 Dec 2026 00:25:00 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:25:00 -0800 (PST)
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
Subject: [PATCH 09/12] dt-bindings: iio: gyroscope: bosch,bmg160: document drive-open-drain
Date: Wed, 30 Dec 2026 16:23:30 +0800
Message-ID: <20261230082334.1664618-10-jerrysteve1101@gmail.com>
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

The BMG160 interrupt pins can be configured as open-drain outputs through
the OD bits in INT_EN_1.  Boards using open-drain interrupt lines need to
describe this in the device tree so the driver can configure the pin.
Document the drive-open-drain property.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 .../devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml     | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
index d044ba06f0ba..fe9db0c4cd8f 100644
--- a/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
+++ b/Documentation/devicetree/bindings/iio/gyroscope/bosch,bmg160.yaml
@@ -49,6 +49,12 @@ properties:
         - INT1
         - INT2
 
+  drive-open-drain:
+    type: boolean
+    description:
+      Set if the interrupt pin(s) should be configured as open drain.
+      If not set, defaults to push-pull.
+
 required:
   - compatible
   - reg
-- 
2.56.1

