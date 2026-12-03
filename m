Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796317020;
	b=W10g7T+GUASdn3Jmi4TwbZ19P2oAjfoJeVm1iPXwPwVt16BfKaImFUKo6Qx3MDY7PaGt
	 Mn9BqcbGbEeL8gusnpqL+MGTEW3lW5OunCqlvWN8wKFDifbbOQaeSbA4LwbQ+iCcqVGxq
	 uA5uYxCq9OpInG2sq98VxH4IMLOmxg01ky1yY9pAzLcp00/VS/Hao9k+2STeugKHrtwsC
	 Gh2+sulvrGViL5xagNGIn/A0ZVCsmn8fDgsAdcJ8cats0IHRhLGMf+po0HibhJP8POf1M
	 r01cVgozg323WlzEUBVgUfDzuXw3CmeqExfZY2amDcondFAq0ZSLrmrBaN1kMopKfMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oaLF5qIGw2nyY3NabfPF5nK44+ZydS+4SbcKbcg9WWs=;
	b=wN3HBTCvlTQAESiGQynXmY/Zo5q1oZ12b0MzxrsdiVvsnHNG+e+sYlvMOr+uElpQt1W2
	 VdgErjMyiO5ocCK+p7PIkNNhiZ7VD6xgv6lEQkXh/jYE8stYy3I2Hn2BXelNa1mvBr6tA
	 Favdev1LsJCk9ySnVFr6yQvo8Vv8eVOIjvX2FSmZNrNAJ6eaF8Z1D2xsmekol96nOk3q8
	 oPFlLFkGJT+vHMA86QSc08n5sseji8ljTuGSYKGpv61UA1NxouHvcgvoYEVHLalcguZrH
	 OyI2qbFD7YdHtRfFqPqcA6USNnUUT4ZZ+Eok5Rg6hby9gHP2rFlORBPBDU0J/Sk2INg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qbb6246J;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116C4606A687
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 116C4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Qbb6246J
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso95846f8f.0
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:56:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1796317018; x=1796921818; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oaLF5qIGw2nyY3NabfPF5nK44+ZydS+4SbcKbcg9WWs=;
        b=Qbb6246JikI7pDW7ydDu6oFRRk5zBuxeoK0S0xOGyXocjZGprkF1Cv5O3EnZABdnNh
         ZOsHq5E2WBV96PJ1jGPoDo9hZwc0DoSs/pK84GPS/vaTFKtJi0JGT05V10czpherSzYK
         uALrzWSFPRR0GWloe0b3Qexo56s5AWAaIOTO+qepDCo/nvfgpBgWFVIQNedXVuv/zrVo
         7sb50jmH+iQ0ICTIuxOH0vfhbNJ/a9ImhG+wtCu43//kpBCqa2h7wHkI4m+OTgAYvggq
         MpSW04+opd64PueFBbjbUOIyJQoHWCn7j2s5LYf1gsOK/f5sfrIAuNYM6bIrScxOnN2m
         wQlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796317018; x=1796921818;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oaLF5qIGw2nyY3NabfPF5nK44+ZydS+4SbcKbcg9WWs=;
        b=CtmKtKrSlAKOaQUlWrDEGvfjel9/mOty+nSDfXRC1Eo5wPPVA7PwKVhmhbKL6aI4jI
         fevYvI2bjwEskhZkLvWJSTSslm8A2p6nRKHWU+69Cn5oPzNo2ABBXnNRhRTN3p9PwgVR
         Lm37gV0aJnwiYK/HNCw2Oe4cw0xcBtbtCTIxLN+iTFM5liBvQV22S8RvaBjO6Hz5jJ0L
         gjzeuN17Fn7hdvKsywl6GCsYnQfpLorDHCYT1FlUV7CXGbc+ZLkxxah7XEkXDau0P1TH
         jnKh0c6je/GKNaDuZgUdy1Pu8fANDfWBDynh8fq3f6fsrGqo74nACNlyKF/48n2u0DXc
         f81A==
X-Forwarded-Encrypted: i=1; AL+hErG8xh/6uwVzSqZssFEjWH9FP8Q1ioB1sDQAoHrOao3BVbYkc03bv0WQahfW1Qc+jMIM2b22JmrVJXt+@vger.kernel.org
X-Gm-Message-State: APuU4Z9i9NUtWp+Hy8yPF8IxfaLhUiidV08ToHd6mH/IJndlGByiWtH5
	/2DfHBe8SfUnC36RJHPiTcTEqQyeTstv+gD8RxTvyfjFylIFgwk1WRpdRAVaYaY8TIc=
X-Gm-Gg: AZFdTZf3K6b9gmZS3zAVoe4kaxr3g83ylHSvXOFOfJlb5v+GL7r4w1Qj7JfqMLyZGU/
	UmJKy1MxHRr0VW1iAHVEsGjudH4nfo4cOd38iOmFbW3D2iFQlEb9kkQn3TH9bBl4pWh/tcS9jZx
	2BKzEG/3oF8SLVK0ckXkWAaQcHOdqT/KnMeyBir+VqsCAYj7dbiI8rMEil1qGYtZ9+rLZp2XP5+
	qHgE9JxOkYUf5vJBl65wLWW3xOrdxei6egCoEldBbQt5H3D/L7yyVQURu7dMBMvcbSD80HyNilW
	z8hcp7P/p6VwJE0Sp4qvDafKfT/45CDUFw3qHXCg0jMRKTr3mkLH7kaD3yR42IiwbOLAfYsEZVm
	BWoJvbQluQ1C2+HQU2Oz45rRjXAo83RhTJavga1qbGky9tvjhp8VTqHpSn2nFqy6gbD6s6LKsYG
	DsOq+o30R2//ynNtRqYYCPVzwqo6yUbM2lLsk9vd0lds0DCCsh0BqfcP4mUcocN1YHt6Nq//lGy
	e6Pzuom+HgRQzU65YQr+GI8LVB+bqOlUGnekF2HCt8cjPugB0yTPbl8l7PYNDkmLEcop22mwEx6
	97TjyDzCgMdV2sGTWbl1st/JJiMfwcBxOtImp6rs/MD1Zr/rNdovJ1O++O0DHdrrDZuBEGmUZG0
	a45k/7CTrjjx731dyuHe6b1epRFjxtW6O
X-Received: by 2002:a05:600c:5306:b0:4a2:5ca:767f with SMTP id 5b1f17b1804b1-4bb887c9af4mr801549625e9.4.1796317018597;
        Thu, 03 Dec 2026 08:56:58 -0800 (PST)
Received: from localhost.localdomain ([139.47.121.129])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbdff50723sm135425405e9.0.2026.12.03.08.56.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 08:56:58 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	Frank.li@nxp.com,
	andriy.shevchenko@intel.com,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/4] iio: magnetometer: mmc5633: Reference the datasheet for the SET/RESET wait
Date: Thu,  3 Dec 2026 17:56:52 +0100
Message-ID: <20261203165654.54866-3-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203165654.54866-1-gerard@teslabs.com>
References: <20261203165654.54866-1-gerard@teslabs.com>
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

The 1 ms wait after a SET or RESET is tSR in the Operating Timing Diagram
section of both datasheets. Describe it where it is defined, with the
revision and page of each datasheet, in place of the comment at its use
that pointed at the datasheet without either.

Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Gerard Marull-Paretas <gerard@teslabs.com>
---
 drivers/iio/magnetometer/mmc5633.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/magnetometer/mmc5633.c b/drivers/iio/magnetometer/mmc5633.c
index b651f01e1b5d..8142ba741ddc 100644
--- a/drivers/iio/magnetometer/mmc5633.c
+++ b/drivers/iio/magnetometer/mmc5633.c
@@ -63,6 +63,12 @@
 
 #define MMC5633_CTRL1_BW_MASK		GENMASK(1, 0)
 
+/*
+ * tSR, minimum time between SET or RESET and other operations, per
+ * Operating Timing Diagram section in
+ * - MMC5603NJ datasheet (Rev. B, page 15)
+ * - MMC5633NJL datasheet (Rev. A, page 23)
+ */
 #define MMC5633_WAIT_SET_RESET_US	(1 * USEC_PER_MSEC)
 
 #define MMC5633_HDR_CTRL0_MEAS_M	0x01
@@ -144,10 +150,6 @@ static int mmc5633_init(struct mmc5633_data *data)
 	if (ret)
 		return ret;
 
-	/*
-	 * Minimum time interval between SET or RESET to other operations is
-	 * 1ms according to Operating Timing Diagram in datasheet.
-	 */
 	fsleep(MMC5633_WAIT_SET_RESET_US);
 
 	ret = regmap_write(data->regmap, MMC5633_REG_CTRL0, MMC5633_CTRL0_RESET);
-- 
2.45.2

