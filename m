Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798535897;
	b=fO43q2W3L+NkM6Q2bLbYYkb6mdeHxEg/kFV5FCZfHeNf2M8th/AdLUryzKd/X73kFeQR
	 EZYqFw38dFwMZNQwAc+MRtIHk0v+VruBtZZS3wTiIEQIigjfzGOPWqRgI1bpKjjHCYWtb
	 cU5LGxAbZWpo10NaFSA7CSfjnW810IDH0pmV0035p3z77x+4O1shhnDgoem7WJdS5YzuG
	 OmRnEKWb+tub7rlrrAfYX0+xHQZJaxJtTqgKqbwmmnDD0WpgTEGxUwHrJCNZZrkZK/98C
	 Qd+xOtR251Zs3L9CidEGp00Pi3GXLA/KFkNC0ZlpT/YFWpeickNI9DRjI4oJb2YaP6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798535897;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dn6pAt0j9W1lJCXgjcT72pBFnS3g6XoTM8DcdKeyC7E=;
	b=bJikeGSkXjKhbzy8mqWwV/+kwI0HkPQiY6Qa7ERjeUcHmwSbTVCnmNkytAQGQoIqHxBi
	 3BMBh5/fAazWs4aBVWuMtXleMmMZ0o+HvmjNwt2Dy190NlD0l48Of6Z7pHjdUfOF+7/nu
	 +Max4aPFcir/pDHdyCiHGu+CjyRqTuYfRphLVDcNN3qn+SR5JMSq8o55QTCTA9TM7OHVH
	 5k4YgoA19AK4b3Cnvi5m4Y4wdk+rLyo5mgqeOWYMlEFRsIm5sHhGh5byzshNBCX5QdlLg
	 b3uYS1HDi0RUn9OKtb42nBb9mcS7j1OWjpdevhAe8OZoanXJ65mg52WAHnMah9fktvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNGA6Ocj;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98282606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 09:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98282606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PNGA6Ocj
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso8661447c88.0
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 01:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798535896; x=1799140696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dn6pAt0j9W1lJCXgjcT72pBFnS3g6XoTM8DcdKeyC7E=;
        b=PNGA6Ocj1re0NTuQGdJR5eYFU4FvDGK/WPPuBPAUsBK62kOYI2C2w2Cld9OlPrtvjz
         my0cRl3kJL0+XJ15xFL6MM3k94hh5flHrueQdbh9X16uTtPFXMLCXXZOaTBzHvx/8/wV
         GVfqDzIWCTd5O4dHF3Q0KbkIL4M5UfRsfssdlFTbdFpNbLDh2czGHuB4DWr6cwp8xG54
         G8E56ALeFE+s55arBJ7zmXly5bzVTw7vR2sVznWuYmml1HsAN5afqVYxm8qEh1oJbEuf
         aozVEb+ndASnbxJHLpMQd/FsqsscVvq/zIy4KsjIaoNgv82K26YPGjqVgykTmWHi7qNo
         vzvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798535896; x=1799140696;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dn6pAt0j9W1lJCXgjcT72pBFnS3g6XoTM8DcdKeyC7E=;
        b=TRkGOcAv+ItUGQXoPMHjup2u7QuHe+JKLnyGKQimgc+jakim1qPi52cqW3sLaacN2/
         ZcFxHCcusFjq7pGvyki4HGq1I6ThvH04eBmfspF/VV31LFP5Y4UcSwNFVz3Ej5GtPZaO
         MZr25OnHSz2l8tIA1nlDvFrN1cen5r9CPrV3pcgs+ctccsL7r9c4wcqOK0E7uQZ6HeNY
         05zNv4R4oGSZeqLCNRuDsn5BZTLm5jPMnHfcP1L6QZJJNLSuVt6SWwN+CYRgzlEks+hc
         1X45qBffocAqsrtxNauaUGf3WH7pPIuIa7dJ3utb1wjc9jmgM4gVdmMno5Sd6CBYLxGd
         89/w==
X-Forwarded-Encrypted: i=1; AL+hErGaoDonzPxk+2j0kLPkIhbkeewOYFNFFyOQC5SypcB0rNJtXdKALuMQHVTA43oN9jhIgZONXCZc3LwU@vger.kernel.org
X-Gm-Message-State: AB4q+uEDSwJIGm35plVip80e8s6OmVRC3dEbomYHLu3OX4xnAtS4ySZA
	m8rdfnLdprGTcXKGpQzxFWR27HsQ5kAffLQolzRXA2xxt4/tJuCIm7vE
X-Gm-Gg: AZFdTZff2z1rZEpjLxUfwyo5rGgl4idKvuSIKdjls3RYln7i+d9S2S257i8Nd575o5s
	Nn1In8EqIg96+VYukavEnT3lOP5QodIfF/QMG6mfn1tyMOXpe5T3Izw5EJE7/4QsHUiEcg8x1zv
	0G0SEuRQWf/OS1CsWT43yrVxQluXowxwqRDmHo7xkst12qQOXIVPXGDqz7eC0/F1qnPeJy+Eudu
	e1TDM2x27gWW0J4XPJvBQQWObfXPAW+LOL1zxTM+IkmAO5KqpzE/aDP01E4bHGQa445Tjzg5pfd
	QjitevweQXeHetkAzvlqVdMCpJZRhW9y1RzWXKUveZOXr19Pw1r90RK73IQ1XW8Co1zo11HlPTB
	t72kyOfSuUcAIeyfknw3cWb3bi18lRCufMuB6FQRDsnoXPAcq8mY689oKGJUQh1WIJ8kfDJhI5o
	0jabrAjC5yD1xi0skojI4RRmEvpo2FZnjS94zzOWFPqWqw326kYwY1JLtd5RgG9PYjdBrawGc3d
	Vq7Rg7hoP2ULMkM20YjjpJ8xOuror+pMNCD2Oh9gYgWqlSJmJEm6NDNZ2BCyhU2/t0106bXVCv+
	FBSLzHY2Nda58o+AhMDy0h2Axywm2WjAgJitBC03D3hAIhoLvRy66Yui50c5+akmYiLfB7eFEJP
	pGEtb
X-Received: by 2002:a05:7022:b045:10b0:1c5:3da4:8891 with SMTP id a92af1059eb24-1c9b96cdee7mr23982646c88.27.1798535895535;
        Tue, 29 Dec 2026 01:18:15 -0800 (PST)
Received: from predatorphn1671 ([124.123.83.182])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm88894516c88.14.2026.12.29.01.18.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:18:15 -0800 (PST)
From: Mathesh Velayudan <123v.mathesh@gmail.com>
To: mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	dan.scally@ideasonboard.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: git@apitzsch.eu,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mathesh Velayudan <123v.mathesh@gmail.com>
Subject: [PATCH 1/6] dt-bindings: media: dongwoon,dw9719: Add DW9800W
Date: Tue, 29 Dec 2026 14:47:18 +0530
Message-ID: <20261229091725.345469-1-123v.mathesh@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the dongwoon,dw9800w compatible string for the DW9800W VCM driver,
which shares the DW9719/DW9800K register layout and differs in its
default VCM switching frequency.

Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
---
diff --git a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
index 8e8d62436e0d..f8aea61784dc 100644
--- a/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
+++ b/Documentation/devicetree/bindings/media/i2c/dongwoon,dw9719.yaml
@@ -10,10 +10,12 @@ maintainers:
   - André Apitzsch <git@apitzsch.eu>
 
 description:
-  The Dongwoon DW9718S/9719/9761 is a single 10-bit digital-to-analog converter
-  with 100 mA output current sink capability, designed for linear control of
-  voice coil motors (VCM) in camera lenses. This chip provides a Smart Actuator
-  Control (SAC) mode intended for driving voice coil lenses in camera modules.
+  The Dongwoon DW9718S/9719/9761/9800K/9800W is a single 10-bit digital-to-
+  analog converter with output current sink capability, designed for linear
+  control of voice coil motors (VCM) in camera lenses. These chips provide a
+  Smart Actuator Control (SAC) mode intended for driving voice coil lenses in
+  camera modules. The DW9800K/DW9800W are bi-direction VCM drivers that share
+  the DW9719 register layout and differ mainly in their default VCM frequency.
 
 properties:
   compatible:
@@ -22,6 +24,7 @@ properties:
       - dongwoon,dw9719
       - dongwoon,dw9761
       - dongwoon,dw9800k
+      - dongwoon,dw9800w
 
   reg:
     maxItems: 1
