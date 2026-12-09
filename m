Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843938;
	b=VXd/HuZUOO36j49ljmEdoOCyaRICnpkJEvejyeZ9ijsT3sGSQqBVyc/NeRup1keJ/kr1
	 SwCykh+zMe1YGdq10CaIFkHjBUDdXkF7PU3+fh+w2Ivd2NPD+PKIa0ljscf5TjjuXnqAc
	 QEgKCIN1T/zMa5xXm0Gx5nsvBdDqjgAWTEZETgx2mEDoTx7K/HAKnWLFYrTyaiB63thyl
	 Xz54cvYWjeRFV+bin9ffK4YdT2kuxmYKCHZ/RGlRTGfRBQfxZ9ZuNSUls3UALcPWL3HtB
	 0R4zjTCJ1U2rdnkJUPs/NRtxjmo1Qv27gPUA1Ypmg0BKJkylpKp3TEdN6k3ZRUeM+LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
	b=B5hiWGcGczdJfNhrniELPR79/1eLIgUAXvotaw8k0qSRoOGzfqN4C7cbJ0t/fB3arlD6
	 4i5VG0Rda/cvCe/5AYLcA7A+WNkKCc0zpjbLQNWeIjVqvvCx42ZKiTDy4e7n+H6Cv9KaT
	 7XLBKQoydcgs8/7T/qGMfd+/mK8Jnbew+njRExZA3h+QReLEg7H6NRTDTEfEs8jcfh4h+
	 5uL6XJglaTmu0tVmwRQJ5+R3wgAU46Ev7AOWogBx0LxeLGLS/cLM4GsppZXkxxqOJT7KN
	 s8n6QVw46OgFj+s1Joq/FdSF/GtGKqPaFMl6KCOdXJIJb2Ks04JYZYeDW6+xiV/aRSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpsfz07v;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE56606A6B3
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE56606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rpsfz07v
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3adef977ad9so12217881fa.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 11:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843936; x=1797448736; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
        b=Rpsfz07vRuhoGvhvst+KJnc9Ly4wsxRn1YwKZtY5n3QufgrJaxgk+mS+Hbb01VuJg6
         oUE7X78wwJ8rPNLR6uWsBaob9McHx7OwOzubT3TSGh20gwsqxr3c9QLOhfVcZnxKRkG8
         K+JlbDDk+yCAYto0nhWe9lF9Wb2FzLKd7yoWrn6Wz0pjA6TRPF0DoL+yWN6yLE4QG8QB
         b5wTP9qmqdDhuNfRc5e9PnYdIaxEAirltqbE9RRWC6kTBy1ZwYZ8O1CS8ocLNY9ZPkzy
         Yzgmvevva4Gy9wFIaUn5e7ZYzIof+Ju8GzMN7yuTrev9KmoJ+Dy9W1lJN/b9vIwtXfEA
         EssA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843936; x=1797448736;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5KnIiKUBA7V0aNLdHz6+7AdgT/f+8ptS4jHecmPmY/g=;
        b=AeaxD2q734qyAq1VZqLtxusxnl7KCttcaJPg/zfg5NYSmO4MM7v00Y3cVLW5RTrByb
         9ERAXvxrwxoEJxeP998ITjpqQ1mhGY4wLDS+/pmijEOdRMILogkjJkfd1V05yb0DiZms
         Z+0dkWe5bq7SPBFQNpbtxLRokz55QjFO9HJ6GBVs+tA9a1CeMqCVhTELfz8ZMdnuGxbK
         Q8sg6nBpoeDEsY9vtg099O95SNj0Vc9ApXt/mLkivW0CnPXaedM6HpdaGi+TEZHa/fFh
         wpIMfKFSXcVzQvzMT2/MmzI3W945ayO/gCqdLzOgHtb5nP0dnkqn8yx3Rcprsqie6e16
         zlPA==
X-Forwarded-Encrypted: i=1; AL+hErEWuDMMLRGp8Vr4EN4xViWkLmJJechfh0W+uwVP8iyR9ymxvVee57EsRdkPILIPMukXBeax5cnHvE4o@vger.kernel.org
X-Gm-Message-State: AB4q+uF6FTdQOS0NInly5I9jiAn8R5YWHTXzbcimfxvh/SrQBai80Dsm
	paV0Z3yCuxGupGcIYLZBOPV26Y4SBddW2jQA+usrkdAD+rBT6F1IN5Ot
X-Gm-Gg: AZFdTZc2/Jgi0c4Xx2au0po+698JCBhswCtk9k2vomxnrXjuiZu7sigcleZUxJZMyxi
	a9OI6CkFuPMz/enmNilMxxUhdBdaaevAFVE4IPK7ZOxqxQUf4cC6icFtxJDXakh5mFDT14ySINN
	zQuHclVYqVP1eWxX5vE3Gou67mVMAV4f2LrB1ZZbyybuNcuArzu8vHPo02ooUx2ZMG6wb6FDXVa
	mlun6k3/ZRL9HaIImk7n0eeZADCJOQVpAns1MAx5quQDgA840D5pWT6C0cGUv1l9K8gxobljYDg
	YxSGk9Gjy8PXIseTVY2RAfmmud7JUyJRzfZYHmFtZzXpzQ7bsITbJV3AkDQwuey++WMKsyhamUG
	lvaRCaX60bgqQ7v2V4XWNq65uSYCKImdzzaywsO8kZmjUlTibdDxIrGtVRvtVoOJCwmNmGLR0CI
	a77i7XnfHAo1ECmBpEr/nF6D//mQDSkoC6UcE6bdPsYge0WrIoThM7HgoyxVbP/cwEa53goCuO5
	yGZD3botCjzKT6D/zecRtncvr7KYvQ+/YZjhEStkheO01kxHjWNMbFFI5OrDy+mAOCSIUZOkDqO
	ZypdxfOBVoMH9nhxd9n8usH+ArOlQXuxz8wEsK1VVu4R+L/yeWLvipbN
X-Received: by 2002:a05:6512:31ce:b0:5c3:a6fa:4f27 with SMTP id 2adb3069b0e04-5c3b49f4f60mr965517e87.8.1796843935752;
        Wed, 09 Dec 2026 11:18:55 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b04583c8desm6093041fa.10.2026.12.09.11.18.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:55 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:11 +0300
Subject: [PATCH v10 10/10] MAINTAINERS: Add entry for Cortina Systems CS75xx
Message-ID: <20261209-cs75xx-platform-v10-10-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Add an entry covering the Cortina Systems CS75xx platform code, device
trees, bindings and UART driver.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 84cb98ef4c49..83d0a528d425 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -2949,6 +2949,17 @@ F:	tools/perf/tests/shell/coresight/*
 F:	tools/perf/util/cs-etm-decoder/*
 F:	tools/perf/util/cs-etm.*
 
+ARM/CORTINA SYSTEMS CS75XX ARM ARCHITECTURE
+M:	Fil Dunsky <filipp.dunsky@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/cortina.yaml
+F:	Documentation/devicetree/bindings/serial/cortina,cs7542-uart.yaml
+F:	arch/arm/boot/dts/cortina/
+F:	arch/arm/include/debug/cs75xx.S
+F:	arch/arm/mach-goldengate/
+F:	drivers/tty/serial/cortina-uart.c
+
 ARM/CORTINA SYSTEMS GEMINI ARM ARCHITECTURE
 M:	Hans Ulli Kroll <ulli.kroll@googlemail.com>
 M:	Linus Walleij <linusw@kernel.org>
