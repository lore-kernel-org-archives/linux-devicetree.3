Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686917;
	b=0dI239lPX0T4laBYa6ktEtYeNP5w78b4AT7KwR2AI6w114a243tf2+i5BpP/M78cnLxD
	 hhiOaE4W6xvo/g3i4Wk8RZ4pUCOk3IQFYxoua7AYnEUS9X98Ktrm7qZ2C0+0hGF09ndIf
	 dYBGW+KQ3HQZF4nloeQDLDJ2em+YBEEHKJpC/bSJJ4edFrQxc1JwZh1QRwRrtZ+13vcOM
	 /cbc79yy7sPIWD+zgm3zPcx0p0Qq9g2NfdF6w3YQWzz6XrDoojBchvVV4Qfluh/+WmdI0
	 jROJhGjEesZBAAG1i757a+iYtRfkPeosdfzGQSfY/J0FeRLHZdFuYV3dNcrVVRJj+Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xA3myBOawiGMNyiMZ6yWgp6OEjq525nZGR6ipgEmloA=;
	b=u1g3y2XKTYYMXKuwxnOnX93lWdHl71QdHf1Ij7JA6NtKj7aEGPQ5JohYxivu4JBRE7y3
	 BYZkjekjx/QWQESMnWbtljaaKfcq/Oq40a2vALQbYBLKU0735PzREIC5NRCC0oZIbUA5E
	 jSwdOFc6H13ckyb1JhUD75LGBj71tbE7fZ1z6uDVy77KmylPd8ISNC0fxV/CAyw5Fw391
	 o1ak60jKPZTNWTCU2LyXCSqPbczmv5z6WjvVyaBdmOfIm0cUqEt5lnD7ldyPZXOWLuWlT
	 HixqVzBKdVgjSxFlLyoQUorJZAtCztRaXHEh1SjH/OlCHPw6Cx9stiSpzylTJWQV1rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fLETU/d/";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868BF606A683
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 03:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868BF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLETU/d/
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2f4266d5dso339508b3a.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 19:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686917; x=1799291717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xA3myBOawiGMNyiMZ6yWgp6OEjq525nZGR6ipgEmloA=;
        b=fLETU/d/GNtyxBJ42hZItZGiBZmwPFIFIEy/K0psWT+AGxD8KFK9ZECnOxlgiI38K3
         jm2es4mWed+uAYL6eOXS6o4MwMAkKX/VrTjF0hDr2+wjij4xKhrddZVAArAzDH5cg+cj
         l9J0yVjdSuWXKMFwlAZxXAHgZ91Z++VR8weXFceosIn86KW6UNymxeUSjeWwXelfrpDr
         zPsFOyGaG+G/T82u1aAwzG7A7Hjgueps9w1Lol6m5pBjojTNftby25nHEjreqOsysc1P
         oGlZ31rVCxjMraDNXhAoVMdfn+ViQowc4rHkMZTp7YYn7cwRI061QiCQddYqKuuEVU1H
         dQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686917; x=1799291717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xA3myBOawiGMNyiMZ6yWgp6OEjq525nZGR6ipgEmloA=;
        b=0ahxC/tUmQumLPuxv/xo3IqGydR7NcFat6bk/67ygGhWFFTCAU9+XBZoT3FNSKYDMb
         4mggihGMi+GxDISc3PpxEbZK7ZZDTj5VfBCF/RS/Zfhn0Q2ZojjxE0rYJAdeD6+cS80s
         4tWv1YpSzysxrds2XknVB6R0O/07Rdpz9bOielfT1SCYezJH4+ZC0g/+Kk7wxX0f1SQR
         5N5r+lTdz0brEkym656t0Ey41inkIeuYAoUkyFWD6EklzUZR0UWNTzCRrUlO1+X8rvLA
         fp0cG4REhWmtcQQjLASbT/IkzfdupCagBofXawaH99ZeM0vfJCD6erIDxHbteYZewwXh
         Ltkw==
X-Forwarded-Encrypted: i=1; AL+hErG5+P/7j/IAZpE+fehuTsW8F/ksf2tjB/pcNDXRvOcSx894Sa4jcFYLypAW/clu6zE3YEAu9gTZxVem@vger.kernel.org
X-Gm-Message-State: AB4q+uHyCBasLigjtCjAZ56khujtgJZPBYmJhSIvSGlsOGmAryU8TtVd
	wvtS8EhIw1KEfz+h0ZqFfRtVKbBlK6NBCz6wAgWMPHub6KS1h2v4pBbf
X-Gm-Gg: AZFdTZfb7VvfA/zkvOUH+o3ZrpEL15K5J5vw1w9xwXKy692M/43wxIoyqOnQBkAprkH
	R5XUwA16yMEFoCw+X31DrmZCrKao91VLhqcweWEzXU8UNXUqAExLVxpwGeKxzs+yFookv0yB/Hc
	Wb3CRtuSPB5cYS1natmovvj2+qZoYsdn0wQmzeAgfH5g1dc3yUayXnWMvsQVeyt1EsjKKnqNrAQ
	mOXgxz1q96N+YPN1zolAL4opeMZ5hE5Isbp23neJ3mvG6F+++vh2lbeY9NTbIWCDQbQ0x2VDPWX
	esU+oyo/gUBzDc05CNxfNDXRysngbTh+a7EuJGBVTmu2OfUW20ekBPXHiNwz/1aK3dDKtqwowBv
	okUcw9I/o9tus4GaDJvJ5ax+d3JzGAvyTZ/wXiB6r/21cSfMqLF6uvQP1oz8aECEwjCUrie9sgJ
	BSeRkNW47UNWTA5DLoC6eV59/jYUhhhCJQQuWZ/f9xcHw4x85lL7IvgaCyFpLr5XG+h4SDEGeZc
	g0HSXuCUUDQ4efEu/QKCGURmfBGTfxWnGvw0CVIiv4XAbGDhAM4gtC2o85DddgVQAPP46H2cpa4
	KeujoG/p97Twd6tThkvbqSwheHxr0CJYX+JGmERyejMV/40EPAX9Sn12UMxdOnw1QcoyDyj1E6F
	Un9p2Y3F1qq5ldWqNqKHJ8icF04stkHhsbFVGT6ameYhSDyGBYzCK+MyGpFkDHgx1fA4cy0lyEn
	U=
X-Received: by 2002:a05:6a00:3693:b0:8f2:4149:ce5e with SMTP id d2e1a72fcca58-8f274d74b6bmr21880208b3a.32.1798686917003;
        Wed, 30 Dec 2026 19:15:17 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:16 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org,
	andreas@kemnade.info,
	khilman@baylibre.com
Cc: aaro.koskinen@iki.fi,
	andy@kernel.org,
	bavishimithil@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	rogerq@kernel.org,
	tony@atomide.com
Subject: [RFC PATCH 1/3] dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage
Date: Thu, 31 Dec 2026 12:14:54 +0900
Message-ID: <20261231031457.56-2-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231031457.56-1-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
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

TWL6032 input 4 can also measure a general-purpose analog voltage.
Describe an additional logical selector for its calibrated voltage
so consumers can request millivolts without changing the meaning of
the existing raw temperature selector.

Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 .../devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml        | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml b/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
index e779a8986..4f9aa8293 100644
--- a/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
@@ -25,6 +25,11 @@ properties:
 
   "#io-channel-cells":
     const: 1
+    description: |
+      The cell selects a logical ADC channel. On the TWL6032, selector 4
+      provides the raw temperature reading for input 4 and selector 15
+      provides the calibrated voltage for the same input when used as a
+      general-purpose analog input.
 
 required:
   - compatible
