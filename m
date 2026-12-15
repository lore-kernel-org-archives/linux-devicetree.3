Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374445;
	b=r57EHDw0TyyY+a7lCvdCRf0sExAFZzm41cWqG1piOyuanI/U/IUTDvwO92rUT6wrGSCA
	 f5ItwQI/E92iU4+qeTnQZTaDmpV6Js6bvVZSdS653RIJXfJidAqxU+9eZPfAcfrYjSg2F
	 srOv/gidO6CYE71GgbAu50QTvMrm4uzBXOpsQNM7e34Jw5Xf4+1tAFaUAgenyyRv//G7U
	 c51TymVUQl83qRFySw+NEs5Y5HWhEKqbmq6oaCGnvW0EkQiy66nMtB+sH9SITXcW6Xpjz
	 YP/1IzgdePH+DCixSQYxo+CBKHFIBS+Rgufic2aEzkPIL0KXJTDcdBduzdGZAs7LWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374445;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yDtB3sUIUVDyFU4mDwXtt2gK8b5/ZhjqEXUx6mNUk8E=;
	b=xn4evJ1g0CTtUrOC7T1IZA/Lzv3ZgQOQYzB3rA/IDxaHSmbD0vK43U+MqjHqlA4mcuy9
	 jDiXKD5lJXRD3sSmCHvS3/Ef3QgFq6bH8eSoxHMghul2oad57eqISAW+E9ZT8CUJMUdul
	 4xTuElworg4spZDoiNb+CEYwaBHffRsq4FuwWkM8nOahAmzA2rSVkcMMoApdEKYhKfJxx
	 MZ8BMGLrMxzbQiPcOLNUw2ldQvHXyvfDEgtQ6IrKlOVD56/D7n8cnyf6jbkOu7/zRMKtG
	 XD0Ktr3irVQXok9qYH7EvMweSemHfdURn+dkvN2RWsR14AXcQY6NC1qfVcfbigkEdlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F29C606A329
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F29C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so796696f8f.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:40:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374444; x=1797979244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDtB3sUIUVDyFU4mDwXtt2gK8b5/ZhjqEXUx6mNUk8E=;
        b=efm+uO6Z1px3SOkyiKjndCkRnWf8uop5iRYTaBXtJ8c3YEuNOzg+pIHJ0OxxEH4JFy
         U9+wnbS3XNkbhFX8Acpdo9BkpPMM41xMUT+JKuKBvcdIZhSEtmbTCQTVaSQCeeXxG5ek
         OJP1BbH0jHaExc/DHFmMJGk7aRFRzcH4AUhbRDB9S9mbSA7ss87DPZNp9H8tNy/+gX7t
         yyHfqtTR1nUw76ROFQXiW/6o5mDHYEE5BqgW5j1OeMhgOZEFQRS5JIjQWFu234w8xmnf
         wuYPf8fZRtZCDyoVjcquetRQXogN4PKikBpzO9EhCNQ4qsvF2rZuRYFiMkEpU8UtZRpT
         0VMQ==
X-Forwarded-Encrypted: i=1; AL+hErEio0V1usXhlA8i5cmk8V+HHMG+TiB613JDd8dA7i4nv8AOXbSyD9mXeOyjAukBGuwrPfBuKikBZmPE@vger.kernel.org
X-Gm-Message-State: AB4q+uHtbi7UwNMSIdM0DGIDCJHI+gzaRVb9WrVRR4RiXcoziXziqzcD
	+/sY5QLycg3gOuoRqzAbQay920GwdGZYTA30IR/+tNjKT7HJX5qdKPPx
X-Gm-Gg: AZFdTZcRFlLuyjKmWjiTC2GmWnHr7AOvdxKif9RBOZ4e/jY9ZtEbkKCj1kBIBmFZ3hN
	tOqQ3DtyqOfFdRazSX6t2IFE0skTd1NdcW9HIU3cMBUAtnixCZRWv9GUY6hsw05BvQJ5m4tBqFL
	Fhie7DXXOefISqqmUMZ8pxbD9CJyXWVYY2fUJcDi1qAE/PHWX3+pSv7Z8HI41cZ6IvWewEUN+6U
	m0jfbnSV8py8d20FSH/7xuuUfda5McQCgG7AdO5sUoC5kw4aFmPXohdh8PH1RCsMp3y1d2TG4Yp
	N2Jj9JrDHJQDQrexVb33c9bPr+qEUwzU/4w9tWIwD4ihmAKWeCOEXvKZvCPTPHNtzHrvleWSnaT
	IhGx0s7ojHh3RayskobPI/WJ+EVha6YCQ4IksJWEFoFJyGyhYvZQUM8kb/hDnS7MvAkCd52QMRz
	HAywc1MykOiNvPPOe1wFaU3VHZ9AknS11frX01xXC+RtGhSe7qAmD97pWDE9Ey49BEvyFgepBMI
	QU9DH1STUTqRFWBThb7XP6j5QdGjOjR4rGWwjbsD5VrDjwMsuDsiwV5ONMWBXvUjxDhJab0ygf+
	ADaXEKJWtQO+6UoBx13qAU6dXP/xRE0xPcQFWmVbxdTvyUJTk5I2N+E1Rji0SWjP7FBfBJWq8Co
	l5qs53nsvj3J3TdWoaa27JOAo
X-Received: by 2002:a5d:5947:0:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4ea58d33295mr1010919f8f.2.1797374443694;
        Tue, 15 Dec 2026 14:40:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:43 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 5/5] arm64: dts: amlogic: t7: khadas-vim4: enable HS400 on the eMMC
Date: Tue, 15 Dec 2026 22:40:31 +0000
Message-ID: <20261215224031.292008-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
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

The eMMC is an HS400 part with its data strobe wired to the SoC, but
the node only allows HS200.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 124692c6914c..27cb34cf1262 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -462,6 +462,7 @@ &sd_emmc_c {
 	cap-mmc-highspeed;
 	mmc-ddr-1_8v;
 	mmc-hs200-1_8v;
+	mmc-hs400-1_8v;
 	max-frequency = <200000000>;
 	disable-wp;
 	non-removable;
-- 
2.56.1

