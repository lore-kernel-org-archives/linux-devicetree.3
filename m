Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304339;
	b=DKi1H5sgkW+u58UwaKxVECDn/8/5GsYwNzk6UC5nDiy2pIzXuBeMUNHNq0TmiNNlEKUT
	 ha1KcFL5h3YL/1QaBeacCmBJV2y71rgftQ+VsxLF0+a8PFYTzBB/UByk+ze5puTnZyU0Q
	 i0sliw+42Hfd2x9CQ81eb4eQwJFHeLf9ElS3jANuHFDJJM2P3jn8chniG/XdUJ25DsDJG
	 7e6Yct2z9m476mJbDHohdZp+rkA+ziG1tvXVQ45eduo7CBe2G/4srdSQCx2lVRLcPPTTq
	 E8svl89tDuXIVbuaAKkiCTEazIuqxoiVWxPFmOIUeE0bxngeTp9MnjdrWaCeXpt9YHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304339;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
	b=4GpLgY0PK2FvPIuuvNHcZRPdlUPSu+i1ZbA4bLA2Fa2/Jds1rI84MiTMevIz71SHsVpc
	 qAUpzrbgU/3QwLAz9WFXZOZ8wvsB2e62D39VsGiySvqiaymG7Fj76q3w+inB5I31D8ScV
	 3kU0tdKpPzrjGFQTcPQG/3lXYlZX9kh59ck59zHPXnpHzwCiX1FypOfnTgnoLisPpEMd7
	 uGdtwVRIm9slRfPo59UQqqFYdL6b/l/t2N1mr/3sgY/sdM8MfcHSlk/KeInVQHCJ4XgC7
	 ep015oSlE2lbs63sx6fPS/0MpVGXaIVZMq0QKEqPbr3g5cCQIueqJ3/wCKMO6uPRSkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXoLeNgV;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34D0606A327
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 16:58:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A34D0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DXoLeNgV
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-9264e81898bso46163916d6.3
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304338; x=1798909138; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
        b=DXoLeNgVhE4zrMdWzlr5DERvhIjpNgfXbDW5G3AHm5Vas8ZAwczMBbcK+xw5slCS+n
         ckeyfOLwb4VcIqIqigVrOvbLOnfRHjGCYIuZMbb+WI+aV9111kddZMJts4sAFPLpIUEj
         S/ONYf2+oTUc45TKfk9+U/OjKLkiN62c3EXrCkXWfzOrv0VJNcvSR6L3gWvcxHamkTt2
         6HRaCjeKKwZB3Eypqnhlieji7KS2GDKffRgmZa4UpJrEZ7ZMcUUdfN4HdQGCYo897qpA
         oL2iiQRj+z/CYPjvNWPYQsiJ21AFHxchQF/s28zajNavKMlF7j0IPUqilKmOq6YaJz+3
         yJRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304338; x=1798909138;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T6K0o9/uzVUHrIH1jeHUHMbcRSlk1O8ONohF3nH1Vj0=;
        b=jfvklzM0nKxcwzwhN2b2z+xZywYvvKZzQiSdOxiS2eYAF/GSSSSJMxtQUg7UIQA+iI
         6k4214PBQ83XocOK10eeJSgmLb9ISryEZpza9GbGbWrCInbWdfTHpyCn5HX1VFGQLsAu
         Yw4Tm8N7dqY74C5FVwMaMGd6iRoRsWFHxOo9QChRhF9MiMZGwb5EEm1pVjijptX4fW3A
         cGwLwBZoyGczORFyE5Pg1XRzaK4ug2l+VZzjui2c9pZq9JApTWjG0vrjtTyTbWtcjPY6
         wA8OhLYUZXVhP/HVxbeisVLN5dIPF+G/nph5NDFrMLg9VNOYnqK5QlzJSf93ByGTdYWw
         UteA==
X-Forwarded-Encrypted: i=1; AL+hErGtFUsdsLMi2S1XCT0URCioNrPONc/6JrrOlk9Cx+MI3d98M7GE/xCHOKyfiTmZS5s1KTgFXms6uENQ@vger.kernel.org
X-Gm-Message-State: AB4q+uHG/1trpxkS/s8cYLqQ/gUGxMXcXsGtNzk5Leo6+FnJxwRQuf5W
	j1SrIZ7vVbpq+7HFtl2QlBXCD2dxfecx7RJ/3ElgLKJKegF9bkuudJg+
X-Gm-Gg: AZFdTZcoGLAfIb5LDELIjvsnysFOH96on8gmQCiBwKhjmUmbtnhV4NsrFLjw5Swfmtd
	triXnZItD/uJuRu9QfCuFETRa4GmEFwn3UttUYXEdhI6mfQZmvlGnCMCtaVyErsf4avf9wFWjuY
	4fCvuX0AqBHgQC1AaZF5SRoXLFNdowIl4YEb6ugKLIIS1fqLudkWFxjkx6eEfVV6lue1jKXS2my
	Cf/yIBFbkomQC2b34NXWtX2cL6TV3G39+m1E7Y7Gf4ArasDYme9VK+LBSBsifUw0VqrDwOWah1X
	4M7+jz7FUjr7NSDmOi09er0e77gyxrEvxUXoPhBCVzsC7gU46z7ZtB0XIGateaSQbHRMm6TLNyq
	Di+88jt1qDbZ3YIU7YYJ3kKNdap8euamQQYdoJGO/bROA1FEoAMB0RF6uWrvGDFs5ujZyyuJp24
	BGOVUfM+CMLqXPbHpyU7z5sbhXbxd9FlZJywj48g3853VFbCLjlbziAl9E0tL/t6zL1VJSLvmlO
	kWn2le0aNqfhDBb97yuZVpAeWcPd1RRK37JBRTv1MPzJBwZgJqN2eFLB/0RRyrtOLSiexu/6qVh
	X+6XYdHnsTMUetUDCpqLt/QRNGW7Sc9SbVaj0D9fsLNUjkxUY7fv6IK8fLw4hl+EctX5ZsXqU/F
	IWq8EeivMd4lL7YZRvXunTF/0C6UEUlDN0OMNY1kCsDhCbqzicritSKTrLuRG3EOnKYNZ1cJunj
	Rt4yrcZLEuFNx+Tt7KeHB3nxGDCc+/6C6n6RoO3X4VTcNreBpbecEWuQ==
X-Received: by 2002:a05:6214:29c6:b0:926:4dda:417e with SMTP id 6a1803df08f44-9264dda5030mr238211286d6.30.1798304337695;
        Sat, 26 Dec 2026 08:58:57 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:57 -0800 (PST)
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
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steffen Deusch <steffen@deusch.me>,
	Arjun Talekar <arjun22talekar@gmail.com>
Subject: [PATCH 4/5] pinctrl: samsung: Bound the gs101 wakeup mask index
Date: Sat, 26 Dec 2026 11:58:40 -0500
Message-ID: <20261226165841.95848-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226165841.95848-1-trijalsaha2012@gmail.com>
References: <20261226165841.95848-1-trijalsaha2012@gmail.com>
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
gpn banks of zumapro are numbered from EINT 192, so enable_irq_wake() on
one of them would read and write past the end of the array. No driver does
this today.

Check the index before using it. Return success for an EINT without a mask
bit, because the missing bit does not stop it from waking the system.

Tested-by: Steffen Deusch <steffen@deusch.me>
Tested-by: Arjun Talekar <arjun22talekar@gmail.com> # Google Pixel 8, Tensor G3 (zuma)
Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c b/drivers/pinctrl/samsung/pinctrl-exynos.c
index 5e75564861f4..b403b5b598a3 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -423,6 +423,14 @@ static int gs101_wkup_irq_set_wake(struct irq_data *irqd, unsigned int on)
 	wakeup_reg = bit / BITS_PER_U32;
 	shift = bit - (wakeup_reg * BITS_PER_U32);
 
+	/* EINTs past the mask registers cannot be gated, but still wake */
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

