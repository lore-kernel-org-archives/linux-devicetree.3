Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683366;
	b=Iad9ZnpVIW4qSFuuBYnJUx3KreTomYHjdotqII1KIU5Ut15WEjf7F8uoOkOQMluNe7ux
	 8bXppfsUkdLN1GT5mplsYERuhC/6FIGLHjXP8qRBkvCWt4V1u17EYWAFzPQaHSWjyophN
	 /6V7UBHjdLBnEZUtgbpdPoUWStl48xtzB7kEP2Hgr/e8cyrGpZxZZD9pPhVajEok0ZpWX
	 zeH+UmijMdXQcbK9LHKLuiaGDgsqi2Gty0AGIiD4GGdNmSgQ6GuPDxnYj7r1X8USz8Hmq
	 FRQqZ3iMi548kNrLHux7HYG8FxBZLIdxSlmaaNgxotZH5Awh+yhb7oiUFQ4sweImg/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
	b=HU3rHdw1D0bSqIUgxrUlxkSTT4FVX7ZOVeb94SFL/dWD6QyyoB0CX6GwNhvCrZwlIdQ5
	 0Q9JSaMMnlD0Ts/tF45qK2JA8bOoOAx7gc84ccVVegdyfJU5tR7OiYtUfRRheaNgt7lI4
	 Z4qBf5pzGMsQ2w/5K0mjdhKGZH89F9c86xhz5UzD+HSdWRlzWusX+ZpD5qV4oFNZqMsq4
	 qKEf36v5jwFbYPkCqN2nWIGc2LBgujn+YF22uu7K9bgWlHNiPRQSqHwaFEw+Vi98gpLiS
	 p/GtdkMeXQx2BndYrS4snb8p8sLc7iieYIM15cw6ntuOvbumDXuyguVXbhZ3qcz/ulA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHcVT5lp;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09912606A69F
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 02:16:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09912606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FHcVT5lp
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-56226c4b58aso43568861cf.2
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 18:16:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798683364; x=1799288164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
        b=FHcVT5lpu4NSAVicPH/JhxIgZtmEOtufFgfy5E0/8iGfMyl4vRBB+9I/VmJ0bvtyVh
         q4MysOQDM7/E00kWaerXrevg9/HcpcuEM7jgtR+dWgKFhwSOhb5VPbsNtSoxrZGtmj+d
         AbA6XDjtR7rC45dTlhEaKFOx76/oS7IQO2wZ8dCsRP/DCfLSQWFKFHt6rhUnVd/9fOQB
         opoQYqpHHSU/YabZ0GJSoSXfBTvkUVKZRW/IIytoaRdvJ6Y4UKYa6i8DCyj7M6thfs7S
         BkOTZsu8ERAMDMUz97J2y0DjDpfGJOXEme6/368kHObcpsoJiTAw7EpRtwOoNSh003wb
         vrGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798683364; x=1799288164;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IhJpXX6HYhYUmbb6t3spmf0F+7Rm1FTkYb1HnpnEKcc=;
        b=UbuVSTrzhIKSjVPcZ7JBo7w2vUq8U3NQDuHn7ateq7p3MQ5OwYUgadEqBYzUyTtzjr
         wyvxVJqU1u3aiLempWqFZzCTIaugOss9jgOWt8gcDgRCJijGFcPAGd+qJ7GpvW+WETT/
         IPMsKPVjz1CR3kGfPkjbX3p/QLHEs6hyrHUFiDIYXRbGlhgsc9Lqu9VKpYqnBuGclN2g
         A4qgUc5cx/LT84yrnGSS5jHbeDKX33uXkstJC83ZPlhWVs5rooBrQvS3YeKZAMUwE8O3
         TdT72+qpgQaIbvaV4peOIO2Q4xCisIK1o5KwLTMY0r9NLU2beQyKn9hA3VMjCtMxpMXh
         Br1A==
X-Forwarded-Encrypted: i=1; AL+hErHbMU/Ub4kWa7VaOfa/eDl4DlwLGiBl7q1ZAKOJH6ri/40WdmIiAmyL4IxChpt6BMR+N13cW2dL34JG@vger.kernel.org
X-Gm-Message-State: AB4q+uGpChRbEhV5TY6mqjFl1zuTBM5hoNWhHDAqDpaBBhhHNrBXhAbW
	/FmZiNf9adnhsihyed5RI2YtjcdYwjAobCPoFtKQ8utjABXW9zDO7Nux
X-Gm-Gg: AZFdTZeehesfuiqaWrQAy6w97chnlORT9wKJ7ba+kMnNZXJUhksM0jLA4LijKSpmVOP
	04lRpwpb3V6Maxqc60wJ1iR/M86mOlKHp+oval76M7w+k8siOwp//rBIL60tXwilDCMJW2w/7gL
	N3gnxkfvx/SNNjQVaGZHDl5tQJNRPUs0xQ6JRuLJXgxRiwUt4coFG9nJnCxzVcVzy1BWC++IXPH
	uNHwEzhYZocarSulQHZrbF3PctbkESBPUy+4pnvR+bypx6+8dxKK4Ge558GemTerigkOZSnOV6A
	Me8HeTaw7iPAfI79WS25sInPpYg+AfBHDiRuWOp2FvXN+0FzxVDw/w6+tChHzbFJeWDzd3RK8G+
	11TD9dOB1++xfWWC7qFgF7CFxYLSZuxS7B3Wa63Q5KHEERqsFjjEWETM9F2PyfNMxv79bSv/yUt
	vlawCKxQ3TUqVfHy44kdxC24C7+/2Y8mhsm5z6nA99vMrz21IA2um9cR7u0ogh0697abn5hPt3+
	Py9V/Z2aeMdmjE+p9HoDtN3SGgeT2LLeqfMFCbkluZCtB9p/go5M5AJqsR0yuL5rC9NN+vn79C8
	V7/vXgUwkUdPuyQ4k7qBpkKJoWX/0+fbnay2v1yU5T/2dH/isNmEs3YmnftVVuF74Pgmqaz3XEa
	hqEaAJYXtFG216gZC3tBKWQdm7CGYz2efaj6EgUtqG0IXH+5HqqTqqg1yrdKB
X-Received: by 2002:ac8:5a03:0:b0:560:82f8:2a81 with SMTP id d75a77b69052e-5608f4e1933mr488047151cf.23.1798683364047;
        Wed, 30 Dec 2026 18:16:04 -0800 (PST)
Received: from cachyos-mpg-x870e ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5609110ba1esm208872751cf.26.2026.12.30.18.16.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 18:16:03 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: brgl@kernel.org
Cc: krzk@kernel.org,
	s.nawrocki@samsung.com,
	cw00.choi@samsung.com,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sboyd@kernel.org,
	bmasney+clk@redhat.com,
	jbrunet+clk@baylibre.com,
	robh@kernel.org,
	conor+dt@kernel.org,
	p.zabel@pengutronix.de,
	luka.gejak@linux.dev,
	linux-pm@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/4] MAINTAINERS: Add an entry for the Exynos modem power sequencing driver
Date: Wed, 30 Dec 2026 21:15:50 -0500
Message-ID: <20261231021553.365721-5-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261231021553.365721-1-trijalsaha2012@gmail.com>
References: <20261231021553.365721-1-trijalsaha2012@gmail.com>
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

Add an entry for the power sequencing driver of the Exynos Modems 5300 and
5400, and for the bindings of the modem PMU and the S5910 clock buffer.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 9e46e382292d..ea193d22d96b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -25323,6 +25323,16 @@ F:	Documentation/devicetree/bindings/mailbox/google,gs101-mbox.yaml
 F:	drivers/mailbox/exynos-mailbox.c
 F:	include/linux/mailbox/exynos-message.h
 
+SAMSUNG EXYNOS MODEM POWER SEQUENCING DRIVER
+M:	Luka Gejak <luka.gejak@linux.dev>
+M:	Trijal Saha <trijalsaha2012@gmail.com>
+L:	linux-pm@vger.kernel.org
+L:	linux-samsung-soc@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/clock/samsung,s5910.yaml
+F:	Documentation/devicetree/bindings/power/samsung,s5300-pmu.yaml
+F:	drivers/power/sequencing/pwrseq-samsung-s5300.c
+
 SAMSUNG EXYNOS TRUE RANDOM NUMBER GENERATOR (TRNG) DRIVER
 M:	Łukasz Stelmach <l.stelmach@samsung.com>
 L:	linux-samsung-soc@vger.kernel.org
-- 
2.98.0

