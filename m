Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639474;
	b=bxzuFPKIusl2Do5evtFnBGJxy1zolE1sE252fbRTuje3lzzNtGWXsbi1/hAGT7pUzRC7
	 KEx80z8OPe/P3grK+R1NEEpK+zbvu4xAJPebKH8jc5rIXBI4E/X8JUz80F7+RFf/aj00T
	 HPRit3rbwqgV+e2WJyndLhgpYBA1vCyjs8Tm6aKJZqzmU1EOQZRNKkWxk9DUVW0rUUH9W
	 Fh+WWXsBfWwjaF+HlIzaOLs5PtFHILFdWKiEVTI+ZQVVsA3xyURAxQZ5Q4efDqciSFNSS
	 d9JHQX6USPkFHrCEbY0P5SPpjvU6Rp2U439TwRgSOCkRy4cpszuzYsh4u2/JOWo/jfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
	b=I6hIOqT8x7ZNnNor7TDPJc6abAsusd2Nl9uhGst60t+bWC4qHjLhjJnix1WeFYzsnfL9
	 43OiBSaVkulWcbkmyGVndgOYI1VsI+7RmLXqM7BOmtEZe3w4WOjww8j8oLykuPtiFVzvA
	 hZ+/EbB+nNVTggiLUo+yZJcKeJfok86UQKJXsbj6N93lQ18tmMgFak1jShfPpgmC0I+WR
	 +torIW7jwRmIs5FsJeGhtrrqhsLfO6fb42UrkhkLbPo8E3u9QEUCFXTNzg3qrAJ6U19Nd
	 0TRkuS/IdBLD0X2gLw06HO6fIt4pVZBCV6DBCijmgYbXqwI49hzbkqVhYbZmMSO/yMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJUAD6d5;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDAA606A69A
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 14:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBDAA606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GJUAD6d5
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f1579078b9so3768875f8f.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 06:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639472; x=1799244272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
        b=GJUAD6d5d4hJJhg+LCugEjCRHLV6eJnb/8FympYGifSFrk0o4hDF7ZJa7kPNzkK/me
         DRC4rI5Dc0IOQhoGhbAgC2AF43p/9WlLwjzvFbfF+ynZwtldpTRZYSK9Sqj2mu/oAdIi
         45f74oP5H7p+L4j2GrZa2LYuamlAjXLcZhGrH7YfNuZGtxK02RSsmnPEkzh/SmCblGbV
         iOgo7JeseIZdJDn2QhWm85PM+nmz7evit/47t/8Ds4Hwvb2svdI3TY0qA7m7B0cMRYZV
         ZHTnFga6yAsLNYvg+5IujYnnhBFahp5/Q2MRT6DldUUXg0gRsrybzyPUkro3GNyqG0TQ
         fgvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639472; x=1799244272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d9W2pHwcaIWXp3Pc2Ab55z5x5ePPR+B6WNcwThOdYFA=;
        b=gP9ZrOxs4plSQ7QJx5z8i/RQx62jwbyUxq89HPMpm3KqPXCrFWnwF80BHfCFkXOJOp
         dg1FcbkkPmWxISqRRkPE/5N2PyN9R0U7q6YDJK0is2v4DZQwfMqxpec1k0UOOkQHrILi
         xHqQx9DFNHrxANBFPC/gG3ls8/nlDm1NKioUL2idjmBEKm/DQ7HPimAimjdgh4ymH8jb
         ROijCMmNz6ysW5vm9WtNByNROBYyrSDN6LgWXGAltSQCG5fcEp+HjDSS/7+wRUxfMg7X
         Y0R5uAbQK2pJscfRMenxZMu4Nbae1ieGB1zE1TelWjlAxyeyRKLm+jT7amCJ1TV836U3
         gvZw==
X-Forwarded-Encrypted: i=1; AL+hErE73Hx2G/H7Nlxs6eifV6zjtPJRGoYhTq7NechsOVIYDnse73JMLsIGAVKUUoRmHeB4A5Zi0KFyG5Ci@vger.kernel.org
X-Gm-Message-State: AB4q+uExsCnuf75Mf5frtTm4ew2QcDfLtdUMKDFNwcOSgn3RUoZaF9Bd
	Lr2TTRlY9rIMnttHWINcohFt447QzjDK/gg2lF3fJntYMMKiU/dv50fA
X-Gm-Gg: AZFdTZdc8Rm+3OKXj+d2hlnlveeHrRLKG3MbGupETpXzfHQg/CYfbhSlZceRBg4QoaJ
	arj55x8ksI4Gfm5WEcuO86deY9Kze1/ZdLqYu4HC+PSi4M6xFjEBdT4KDnSrksB51vwnoQ4Dnka
	2rnlyG0i7KlTcqKU+L+oJsk2RXGEQOnivdwkdpmGVyj6vufLPRDltIZu/+RY0dtu58HtIdAugwL
	KBjKhr6+2xPDDzNpQlJqj81PhweYPoVU4KMOBwYYtoA5dLTPMyfVt1FFr9P7GO6oXJ0K66/Exi/
	feX3fVbudJT7vM5inkM3t3CMBsx9y3DRDfgUzRS8oF2XzfICdHNGdG1rXXgNg1P7c3RvOKRhp9/
	pKzq/uGYPLokv4uJKNkSZ7tb9msE96ggvI7ANB97Eyzr8jbmZs7BAPfr/6Ux7XHxikw0KNuvBPg
	JTag5M1YY/ks7OSA82Xn4Ds3Js5pqg02uG1Ts1uNtvj5IBXm+z1jpmin2qiQewltWufTC43iu4H
	xbXP3m4N/K0YHtMoGomSmawBRRdU3WLCTbe6UB468RA79+CxwDfmt50rC8PbL+I7FCv0bCIqrM1
	VHPtrCNBN1Ok2UEvM5+cGyxa8z8ygc9qIQjGuLZdYA==
X-Received: by 2002:a05:600c:a47:b0:4bc:3a74:5ccf with SMTP id 5b1f17b1804b1-4bdcf8a1f4cmr428461395e9.17.1798639471971;
        Wed, 30 Dec 2026 06:04:31 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:31 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 2/3] media: i2c: ov13b10: add OF match support
Date: Wed, 30 Dec 2026 14:04:06 +0000
Message-ID: <20261230140407.72041-3-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230140407.72041-1-illania22@gmail.com>
References: <20261230140407.72041-1-illania22@gmail.com>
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

Add an OF match table to allow probing the OV13B10 sensor driver

Signed-off-by: Illia Novikov <illania22@gmail.com>
---
 drivers/media/i2c/ov13b10.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/i2c/ov13b10.c b/drivers/media/i2c/ov13b10.c
index 4910f0f77..d80dc965d 100644
--- a/drivers/media/i2c/ov13b10.c
+++ b/drivers/media/i2c/ov13b10.c
@@ -1706,11 +1706,20 @@ static const struct acpi_device_id ov13b10_acpi_ids[] = {
 MODULE_DEVICE_TABLE(acpi, ov13b10_acpi_ids);
 #endif
 
+#ifdef CONFIG_OF
+static const struct of_device_id ov13b10_of_match[] = {
+	{ .compatible  = "ovti,ov13b10" },
+	{ /* sentinel */}
+};
+MODULE_DEVICE_TABLE(of, ov13b10_of_match);
+#endif
+
 static struct i2c_driver ov13b10_i2c_driver = {
 	.driver = {
 		.name = "ov13b10",
 		.pm = pm_ptr(&ov13b10_pm_ops),
 		.acpi_match_table = ACPI_PTR(ov13b10_acpi_ids),
+		.of_match_table = of_match_ptr(ov13b10_of_match),
 	},
 	.probe = ov13b10_probe,
 	.remove = ov13b10_remove,
-- 
2.98.0

