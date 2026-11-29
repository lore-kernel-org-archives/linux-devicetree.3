Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977924;
	b=r7Bv/hk4Ai0iWgqZRvE+sNPvhIvxaz1j9c2q+VH9icQWbuJ4Y7WFix0h10tOhwiK80N4
	 p+NPBFo8HCGB3gQ0KTY71p2AoiA7WVcD4z22UMZUCX2kMjwtaQYah3DzDGpt6Rm4u0Z6A
	 oafZbyZkQTbfnqT9IYJ9NQEU2BYkDtpfjpwM45Qk+55QC0QU+XYzsPe8S+6sDWcLLGMmW
	 /NNbAkvAgNfd9JJHa5rTeIK+QI1LdRZmeG5lepg5F5ic9MLxrpEhPe4UbHw+CDIwMMwZV
	 vPSz7muEmDLJXQL7aQfpRZ7BkCHudIZhhnL00xb4m1ARzEktBZaP3TZ+veq2ExkuBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3APoMGBJpdGf6kq8tPxYWxyW/ffCMWFxhzC4MYig1jw=;
	b=kj07HH/HFTOmDh+Cl4OYZCD5A5znt947P8CnZORcVT+sUkUNH3CSsw1KfhCF/WKV6iwn
	 jQp0E0GBnUskO97ezy7pHmxuaNJe1YqShsTQKQYJamch8Y7NKlT+PHz5ciDxLzzIF7Idm
	 TnbGZV/vZHoXUDqUx0azIqFDX0zPqWKi760Y24iaU71rHfNSqhJTWzQvLbMI3OLVch/lm
	 YnUDDU5XIEOP/ZRbM472alsjrfOeK7EPaSvcL0E6q1zHKCR0gWhAy+PTf5V/vOjyiRb9D
	 BRtGXDs5A75Qhfe1FW2WCSc3OWMSeUGWDQSe9Guvt+qiv9oVTKm43//HISZOjfMcIPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGhZDDTU;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D52606A32A
	for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 18:45:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D52606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGhZDDTU
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c50933bdf4bso1816345966b.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 10:45:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795977923; x=1796582723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3APoMGBJpdGf6kq8tPxYWxyW/ffCMWFxhzC4MYig1jw=;
        b=yGhZDDTUcmXFWmzLuTmvEehJWIAwnp0njpceOLI/ScN/6UKc/gkEynTXpZgFne1VxB
         GpefeqDJU0EMAXByyeBb4KqGYaLno/yCfRwzEdVXF2SUBWhZiclYRJSAEiZVDDC/AA35
         8xbOC+A3klHUTHsnyMqSOE0Hl64mpP8ournBcuJkHMmYT5oW+xwlpyIyDbG+ea/KUSjV
         I5qQx0h+0xTW/SoPEbZbY62nGokeLOC2OyDqoZdqAVaoVkDFD3S+zwfPQ6E+ajwnAEwY
         3VkMUFWEx3CWa29yvl58VjJcPyZfZ1zVCDoJV++HEyUbrQ9r1GTxNGDYWF82mewK6Szr
         3bjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795977923; x=1796582723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3APoMGBJpdGf6kq8tPxYWxyW/ffCMWFxhzC4MYig1jw=;
        b=vB7Ty8R5ugRMJFCjJzMlt9/AyTVymM+N7jEu0Q1dFY3CuFAW/CRLiZvqM/Gz6gS1j+
         VfSKjjdBzyPOyXEFgB3GRNp2WxIw2ov/I8QthHFWrHQyxgA0nd8eBNSF3F/5sPKSM82O
         FJG5mo5rnME31ucyvWbhClbLHum5zcXo/TeZjLMC/DeMHPoJrW1H5B1C3iYJpk6DZyp6
         vlzp02gs0FXUXweC9wanrN2VKl8zHtFHh1YQs+81qljdftHnxmV/f48DSMCl1IhI7VT+
         aMTn+cg5gXHrRuDvSeacq8WQ8dEx1Ir+wvXtu+FgHGlPq0CvB1OmcNVnBv6/yKsh4RaN
         7l3w==
X-Gm-Message-State: APuU4Z/74QUGbgchihOhosP6RsAjaZuffCSxViouEKYdEOLc+vSFGx+m
	OazEzkPO//FgP1RAN8z5WGWE90K62P8qjynIJHV0JFhrhSWVNwLnvfeC
X-Gm-Gg: AZFdTZcsM4fW/16di2pWqYThaaXWmqxUUb93t67rQkSC2E9V2Zay35+2o0tIpM6d47G
	k3DG32FsnK5kBdCEh5fQoEzDpa24ynQ81OH7zouRd/eSL75hkiu2CufcLOZGfpLi0Ys9XMeFRbu
	rq2xcVJTHL5b+jMUJJKpRTip9s8HTrJqmS9C20s8sr/3EmNxIH6TQvxMXyH5AW3h1SaBw5mIsiX
	iJJySpxYx0X5EEuxkWASk4KZJqA0fcNxG72HkvFuO0XKaKUUfXM6cSpprc0zxZ2niH9EqJTaGbz
	aXNfzypfAvUoXnFMCne8TF7eoahc0EfAQOeHbVYhAFG6x/zXFkhKhgkcJasgBo4WGtp96y3eh5v
	+Fs9uFqInMZiHrdxgbDkGF2dZNZv382pHNUb9vQnOZNNVgd9Ob+yu0D6Yf0OgUDK2egjlZUAnNX
	X9APdCJKgptp5wP2g+WBKUY4uLIweNxAQcS4L7pNBdxBlZ3WmCckJ7NR7IPbm2dcOTmPpAypJf9
	G8zxHNoAhqn/nJy/dtZq8RbWW1f4IRKdTvVxx6XsanNV+3+EuUUA+sLfX8NX5I2nPS6xgj8q5ku
	I25FKI3vJcJzD4XksSftNxd+78/cHAA3HnP3azwoUjItJNoLQuUPRFL8+gwEOZISbbp9LlpO4wo
	Zl6PPv/RcJw==
X-Received: by 2002:a17:907:1c93:b0:c51:9d9c:c720 with SMTP id a640c23a62f3a-c519d9cc960mr1361084766b.13.1795977922749;
        Sun, 29 Nov 2026 10:45:22 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad010a6sm1093595266b.7.2026.11.29.10.45.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:45:22 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: devicetree@vger.kernel.org,
	mfd@lists.linux.dev
Subject: [PATCH v1 3/3] mfd: asus-transformer-ec: Convert to devm_kzalloc_obj()
Date: Sun, 29 Nov 2026 20:44:54 +0200
Message-ID: <20261129184454.183355-4-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129184454.183355-1-clamor95@gmail.com>
References: <20261129184454.183355-1-clamor95@gmail.com>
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

Convert use of devm_kzalloc() into devm_kzalloc_obj().

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/mfd/asus-transformer-ec.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/asus-transformer-ec.c b/drivers/mfd/asus-transformer-ec.c
index e74c617e97668..9e65ccf9b65be 100644
--- a/drivers/mfd/asus-transformer-ec.c
+++ b/drivers/mfd/asus-transformer-ec.c
@@ -368,7 +368,7 @@ static struct i2c_client *devm_asus_dockram_get(struct device *dev)
 	if (ret)
 		return ERR_PTR(ret);
 
-	ddata = devm_kzalloc(&dockram->dev, sizeof(*ddata), GFP_KERNEL);
+	ddata = devm_kzalloc_obj(&dockram->dev, struct dockram_ec_data);
 	if (!ddata)
 		return ERR_PTR(-ENOMEM);
 
@@ -421,7 +421,7 @@ static int asus_ec_probe(struct i2c_client *client)
 		return dev_err_probe(dev, -ENXIO,
 			"I2C bus is missing required SMBus block mode support\n");
 
-	ddata = devm_kzalloc(dev, sizeof(*ddata), GFP_KERNEL);
+	ddata = devm_kzalloc_obj(dev, struct asus_ec_data);
 	if (!ddata)
 		return -ENOMEM;
 
-- 
2.53.0

