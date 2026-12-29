Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575998;
	b=goeeb+Lbhi9nUUc97TxRSmueKPXgEZ2SZqEr7jgl363JSUBi6ml51gijDEkKfknz+ZWR
	 23eOGa6/TD5xozw31QRSgPe9MTiWbOWZqEfrpWh8EwdBA7tQNsjEmE3BljClkyKXQsWoj
	 bb/GYIXw8JgTef/QvuJ5UEldTyV84IyRnjLsp0wG1RmBPLfSSOZoY+gFl8H86uR470wOg
	 y0L2sWSjU2WWc+KNl1OQ74XLJkyNJIB/m/NqYO7EwnEKbREdnDejvYQ4whdb1oXWMrcmS
	 3WmHJFf1UZhvcbPBAFV8I7lFuVJXav4w4HPeCkersgX9At3LbzLvg2a1siFqcGbvpdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
	b=XrRCamh/liSlH001iPNHc38aE0TVsWB3QE6BvGBs1DBtLi+6EUVB1YTDFprYaBEyr1iH
	 OK3kumxaGS6NE/DS4GPWFIS/JFjUiBtruzseXewUm/GmRaUnzs3bo4WfuXOJq7SEJ9VVf
	 p1Kq10f/jbdozsxHrR+c5xykSXTt9nFu5wr0dG1GU8hhfbyOcDzKhYFiKUm784jhWFwpm
	 II9GGV/08qwiLRz4/xcDuArQ50wlacisloy3wdW7tRH2mpy5kuyApwCeDSid7VYljWyKi
	 lfOQh1ADM8BVkUZExw2l5L3nxpkEBucri62cbC2B+UgO0KvgfjpnRvRMVqBvSt+SfAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5YrLmj9;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08380606A6BD
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:26:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08380606A6BD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P5YrLmj9
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5624ef6e300so5982821cf.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:26:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798575997; x=1799180797; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
        b=P5YrLmj98U7ybp/Jq9cweoRbwPw6jD1AOKDlnQ6VmbYuhyjtsUhP+lW3bZtxcvLrAN
         Om4Vz7vWLtkn7iJSoSPHHNf6HegMf5LZic6aBg3ABICmBHOCmC4ApHiPqKvuCkM1zgz2
         TSDNwQVuutocpCX4rE68HrbGb7coJOnMr0+UKIvtlkb6Wg4iqf34Xv5rKDrL23rpkfb/
         YjIMh+4nR12zzqHhZUqwKjBZvaHXCVRofxe3tLXeYwwhhTs+6gGcmF0M8lNr5vvdjRus
         He3VTR6eSUoTVnAE4uSscMX28lRZpSsPDPapWPuxYCH6V7WjIVp3J58l88YNs3ffxJcU
         tc8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798575997; x=1799180797;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uij8G1X3ZZOEwPDHsW+0JuA9d7E03GZMUDoR2gCIhYc=;
        b=szMEE16eOXDXOZbZasolp04lGWjgWqDYT8kxOGSm73X6BqPdXOicgeT9hvFdpbugSO
         0z+fXL6xe79LneYkhMygywyLP0uQCaYrzhJcq0yWYaXGJPRWxeupZdrqhco0JjgAbPIs
         HJDbDa0pqQgY3YFNw2n9TF4DtSKLh1XDBAlwHYmbW1lgokWhfk4A/dfqprXOZ9NgOG5I
         Pne+Ivt2O9kY7e6JJSfhnVgfh4upOpRMkUGT52a3ztjoUQr7qruK5gAkC0A17b8FgCRT
         JJkSwyXGbhCGdTkK/JUuDIcy151I2KLRKQH7uOM5aEp5cRKZJKqPKqURGlaclDVo8AXn
         5png==
X-Forwarded-Encrypted: i=1; AL+hErGD23zMzWTt4JPJL629Sr/uOnGN0BnS2Pt+RPLDa2YrLhkA1fjSe2C3pWMj/I1Srv4uPL/5yg8kFWRK@vger.kernel.org
X-Gm-Message-State: AB4q+uHjTZMNF+5Wqeg+2GYzV0awGh09nA+LOQi6sJwZiBYy2qJj1heT
	G5tRxo45dhFcAOOyQEIgQP/6XIzaKskfhYaIVsEXmY4N3GuhuQ9+0IKJ
X-Gm-Gg: AZFdTZcFTJ+N0Afu6WZ3fhIeQcysMEA0BeXaNsjyEtqx5/KQ9kkzpQ4ApPwaek4WugG
	LtwYfvxk5OgpcyeNZkxAdKIioX4Md/YyhjkZVHC/HA9Bh7KNcCvo7yP+zzNl/W1ITM3oyIXvGVf
	GBxaSn5txfXWIutM11+QQpHieetc9ctJUAV6HpLaoace8pNNyfDPEy8ioGenGZ16nYAWLaZK/h4
	81tUVUR7LbmJts6xlFQVPgcc4SDSAVA/fYdzBQNpKuCtz8y/Pf8jmTKCuZDqi0FIAmGLuGXLFXS
	PrqVLKF0E3oHNz622fgrzxlldrpiWlXB64MaIIGFy4mLgHupDK57B9jhSDdK22WTVFvHiuD03YZ
	hgtHUJa7F7OyYj0+CUwL5f5Sxn8QF8rYCGtl8lOMeNSVZxUvGpASAr8KJurvYtqz2YstXjC00Wz
	uLSkDG1XrMwhaHrDH7yqDXeotC548v90lbMiqdN1JN28l3EM1LgL4XfYZo22/Q47IsAVqCK8fKN
	YSTQqyvMjGdD1wE1OOq+4XZ+s4NLvY0f/J2I+5P2sI5a8AbpwPE8SV0OfCPsXyv/+qoPEHAnhJE
	ZDeFry6thTt1J59DXIJoa7vS+VnnYNPGoB/+jK4yArXA2DahnWDbIKjLHHyJI1QJyp4m5xD3EFO
	PO2vXh3TgMGS3KZIhP0e4d4FnbmtaCoI3fjp6Sv2qRQwb49ULUpQPGJvxAzUe
X-Received: by 2002:a05:622a:4c9:b0:55d:25a1:72a9 with SMTP id d75a77b69052e-5608f46b2d3mr385996781cf.32.1798575997105;
        Tue, 29 Dec 2026 12:26:37 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f87sm268036966d6.8.2026.12.29.12.26.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 12:26:36 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Tomasz Figa <tomasz.figa@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steffen Deusch <steffen@deusch.me>,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH v2 4/6] pinctrl: samsung: Bound the gs101 wakeup mask index
Date: Tue, 29 Dec 2026 15:26:25 -0500
Message-ID: <20261229202627.735341-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261229202627.735341-1-trijalsaha2012@gmail.com>
References: <20261229202627.735341-1-trijalsaha2012@gmail.com>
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

gs101_wkup_irq_set_wake() indexes eint_wake_mask_values[] with bit / 32,
but never checks the result against the three entries of the array. The
gpn banks of gs301 and gs401 are numbered from EINT 192, so
enable_irq_wake() on one of them would read and write past the end of the
array. No driver does this today.

Check the index before using it. Return success for an EINT without a mask
bit, as the vendor driver does, because there is nothing to program.

Tested-by: Steffen Deusch <steffen@deusch.me>
Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (gs301)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 03dbce29104f..61ecd2aac25a 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -422,6 +422,14 @@ static int gs101_wkup_irq_set_wake(struct irq_data *irqd, unsigned int on)
 	wakeup_reg = bit / BITS_PER_U32;
 	shift = bit - (wakeup_reg * BITS_PER_U32);
 
+	/* EINTs past the mask registers have no mask bit */
+	if (wakeup_reg >= ARRAY_SIZE(eint_wake_mask_values)) {
+		dev_warn_once(d->dev,
+			      "%s: EINT %u has no wakeup mask bit\n",
+			      bank->name, bit);
+		return 0;
+	}
+
 	if (!on)
 		eint_wake_mask_values[wakeup_reg] |= BIT_U32(shift);
 	else
-- 
2.98.0

