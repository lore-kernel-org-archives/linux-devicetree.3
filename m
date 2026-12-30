Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619072;
	b=WOY3v/4RHd5Sb9SMjLg0Q4nICp5/hvb0sObsHltSZdNWOphn3VPnDDNA5rGu+dvk95TW
	 0nI7M8Mz+JCWsLvVElUxdd0evC+4FWVhtKwfleSeh0an/tYEXxGq033NyawXb7teW1UIM
	 vNi4MBYzPTjTKjlcr+OOuxXzNZ2sa3LOFa0q/241ZycP2wJO54o/HGoG5RGJ284Nazy28
	 yF8q5gKRsnmhfmfKWMgurD4py0zHOrAIyJINrMRULlG7KEQEJq4Bkr9mowntd3jWWjs5G
	 7TuyDbe3NMvlO3CjZmWJBaSQUx4sDP54l7SIA7bTIDrlZrOpo8C7sY5lC44S+9cyv3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8MYPzEFS9EUzSjigzvWeDQ0lmmCfs2NbxYhFblPak0w=;
	b=R64TIYXdJ0fKII2tHMOa5Ko8Pa7s0AVQnaGOaaA0QXpgUu2H1HChz3WGJqzZm0qeKEfd
	 b9rxFvptk6Ghn5gpGTNg1js0gdVz9pjOJ1c+Lc71iOBMTd3oFrlXnhlifoFSJOGVh8aRq
	 S9bNrnhaNKeNoMW7en+W9fqBMmbE/UxvAjVgZWkG2FaSSJEINTop/7gZgiyrCvGmC0iVH
	 VAsTKAOx0emJIP4De4VtcxHEVj88y+y09vI5W4J9+qMm4gw8IoUp8XL1DbJz1xvLWPKYi
	 QJnW0lAb65C1GnF/Weh3GM7pqgupNpR8QxzHfc/7dNGwLcu/yRD5V9HByfeV2OSyTfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY3eHbf+;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7539E606A683
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 08:24:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7539E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eY3eHbf+
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f71743cfafso41028285ad.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 00:24:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619071; x=1799223871; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MYPzEFS9EUzSjigzvWeDQ0lmmCfs2NbxYhFblPak0w=;
        b=eY3eHbf+LAts62C4/vcd6/Ug8etgHG30y3aBpc9Wl1Ga7i1rNJBJyY7nkBqLAYZ15s
         Bb3t5wHdDP6jEbK8jIku14UhUPBS2HD2+wpT+csVQTQonDW+A6qi/ErTf/dI91+HDJhb
         Mvf/nx1fqdNhp4+z8Z0EW69sMaug30D14tFZR27YuRwUWtdoJtPzzw0QEMRlqmIXyC/4
         DZY9Cgq5lP6fZcLKpFT4oufX2D0E252qaHeRyY7rRQxVwJjDngQZFyuc1nfMQubajmnx
         tFYbO0i4NEQawzvssr6xLGXSMIOYlAJX0+hTIGAqYoGTUcDDc58R4X2lkqYuY98Mp7E2
         nKfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619071; x=1799223871;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MYPzEFS9EUzSjigzvWeDQ0lmmCfs2NbxYhFblPak0w=;
        b=e0YQGIg3SMJAksLiprB4uemsEEQ9p79Kk+bhRTSHlEDQEygagTEDHTxO9prnSpSmEv
         wTqxn5HoybfK5prQAOuxjNtQBXOYKHCUcBkLM+SDn0+lOsClQKjRxg4OWJyqd4VvUx5T
         B63ytTFJW7zJqoRzz+CKUixfQPc95vQsXMk6d6ihWVdf8w2wYlPONFfUJxCU2WHMIFiJ
         OsvJkJ+dFmgR9l9wem8q/V8WXcUyyqDuMVDA3TY4PmOwo6UK6L4E2IZbQL88VqwqcTto
         osnNQ8DKhu2ofnRpZuo0PALxuY66f5/siwGirHC2uqkJpvZzgAoh1W+4FubYHqt9h9Y1
         AqpQ==
X-Forwarded-Encrypted: i=1; AL+hErHpNEiRbRgn8VlPx5KFllM5Hu2EM4NX5MrgbGnWLGMVKcUEjrkl1qdLwypuBnsuX5OiNiIjSneCIeBj@vger.kernel.org
X-Gm-Message-State: AB4q+uFL99JhiRFZiBPmpaw8lj24IU0DcV86GAXbhl3CBK1jfpuBjRVg
	VcDDFqPUx0fDgYiyEZY30CoDwJBvD6YgAQkU5K6iISM3qKF7hvDGk+8R4+Q0GQb3tHxL2g==
X-Gm-Gg: AZFdTZcN0eyV4R758/Os2203+vsFO5YUrp1l8fp/vOVxEfMAuBlVC3gLG3aluKvGT5+
	BP55xAAYlUEjyV61lpTfkqN9rcW9roitul/S05VjGFoUUUhso0Wx5JNlWi94CN/6ZED9kJkE9GU
	4ZWNoUwbQY+WAC5s1bvoRhWMUiWY7d4XY3vWNprLINMstaIN8oLl6qQaHtVgpR+SD5Kggdg5N6u
	pUP//zhcEuIvb27mbl7elS5GXW5n7EdarRpa0c3M9QoaNG1AfOEdhmu/TSgEojRS2Qtq/WDTtZg
	9nxZV9+7PQmrsQpA9N+fhM1uDzD/yPFVru+cCLY3TjI1WdlvzEv3dnXQmotnm+7I0PvVQY5MExU
	saGcYIvsYP1u2LMmGQSOzlGi5ky9aPZVoRIP/JS+ILWDb3gQvmtHP8sJWMLZB72t3F32+BIXi/V
	7D4YuMa+//1dcgxj7ui9DiB7QjyLiyjeBVBl+AeePKUACB9Xf3J8FDJ5f/s1LXTS65XkmKKg89P
	hcuYmfme3JkftwUFkIZh3FpGuCOyNE2htORrScHOrjzNsQV/ShiMpOotw+Q/iCM2upX/EyM5i8o
	PmsPrnLlXVTh6sBzslzPUr7YDQoub1ysfBWEpGoos4YYEwSxlKUBmnEj9MxWt/ql5dFxvatiByL
	vMXtIOeLAfhvx5OFv6JfqwQ==
X-Received: by 2002:a17:902:db0a:b0:2f7:2ec8:a78f with SMTP id d9443c01a7336-2f7722fee7fmr183142595ad.48.1798619070718;
        Wed, 30 Dec 2026 00:24:30 -0800 (PST)
Received: from arch.localdomain ([152.175.35.207])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a1a9c691sm213826705ad.28.2026.12.30.00.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:24:30 -0800 (PST)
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
Subject: [PATCH 03/12] iio: accel: bmi088: clean up runtime PM on probe failure
Date: Wed, 30 Dec 2026 16:23:24 +0800
Message-ID: <20261230082334.1664618-4-jerrysteve1101@gmail.com>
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

The driver enables runtime PM and autosuspend before registering the IIO
device, but if iio_device_register() fails it returns without disabling
them.  This leaves the device in an inconsistent runtime PM state after a
failed probe.

Add an error path that disables autosuspend and runtime PM before
returning the registration error.

Fixes: c19ae6be7555a ("iio: accel: Add support for the Bosch-Sensortec BMI088")
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
---
 drivers/iio/accel/bmi088-accel-core.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/accel/bmi088-accel-core.c b/drivers/iio/accel/bmi088-accel-core.c
index c7da90af0d2d..995eaba4784a 100644
--- a/drivers/iio/accel/bmi088-accel-core.c
+++ b/drivers/iio/accel/bmi088-accel-core.c
@@ -580,9 +580,16 @@ int bmi088_accel_core_probe(struct device *dev, struct regmap *regmap,
 	pm_runtime_put(dev);
 
 	ret = iio_device_register(indio_dev);
-	if (ret)
+	if (ret) {
 		dev_err(dev, "Unable to register iio device\n");
+		goto err_pm_cleanup;
+	}
 
+	return 0;
+
+err_pm_cleanup:
+	pm_runtime_dont_use_autosuspend(dev);
+	pm_runtime_disable(dev);
 	return ret;
 }
 EXPORT_SYMBOL_NS_GPL(bmi088_accel_core_probe, "IIO_BMI088");
-- 
2.56.1

