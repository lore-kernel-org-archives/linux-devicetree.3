Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304335;
	b=4CRqpFj1v0nxpw0QY3tDnDwx66TdsdAXeJDgIJzhAQKMMTvCC7I+loF0NKa4R2jkG/7g
	 8OMH6voD8X2H6AbPB792bTZTy7U9jfWawyrETUQBacTtA/arvq+sU4NZ0/wRQPG+D9W+U
	 tBvMH31xBp2v5mJ+qRlH20gffeOciLfCiMh5otjdhIGgVaoOXFga5aGkBpx+vdcin7EJw
	 D/AUWcKbcUT423l1q7EQHgR19sk1aAXrsCDKVVoq2dWikUh3LfTrnBlYHeXFi1HiEmOJV
	 9p4nNKIZXTe+Njxv9FvAVJicYjvlCfJk/ohOd/CsjETBlswL5+pq4fvR1CpB+293irQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
	b=fU0nPBbum/8k90Vxhb7XH80a/ijnTVPXqTksFSBejtj0YSufSA9yF99aEpW+JyOVY5m8
	 EknfItVziXSqTHlQGad9AnqBCiVSPy4C1GsCNZzxDOKTTkELehO4TP6t26NCIFUBoxOHx
	 lA3KJzERYVP7Ee457juaEdaTbqVyIca5Fj4xr+YPoVhc12RbYSNtDOzWErXcJBbAP/AXQ
	 fsuOjWd8XjU+gjSJFHUlNv/WR2TSvmkvQXWVfD6g8mS9Hk4vzZ2radC7HrpVBPeEHYzJe
	 STbI1rZh4qRtjnUVyMmdwLuWUOKCo9HbVi3NxrwDw4bizxczDBkST3bt0Ce0jMoDYvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuYqBFVk;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A3B606A683
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 16:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20A3B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuYqBFVk
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56081eabcefso32257271cf.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 08:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304334; x=1798909134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
        b=fuYqBFVklsyrw/axyd4f/LFnKsJ15A5DgUZOLy61Df8z0Me99mUyMeYPbPwcAVWLVc
         ypwCvTum+w3KQmo7xuFGodJeplcIINgfWGMVNqhs95Tag461DsiRFJDMCRHS6p1y95HA
         sWj79dk3Akif5Yi63zUV2fQfK/6/e2LuxW+H8ANZvUX9enrSL7eALojFG7MnqFMKLVr6
         8RU7/5yaXAA4wRs0OaB9EoyvwP58v8NiKpbfhtrIMw6+1vuzjAsavS9ZTz/vheDD1UEJ
         aUhFd4jJN60Wh5Fkh49HxwRheuZE3BlwDGLVJwx90PDBqMm035EaAxceMJZMdWSQs6Nw
         kxzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304334; x=1798909134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KKfq4GCLd6HUHyFmJD4fbQID4Un01+HtqpJPHb3tBZI=;
        b=z9tD/oEFLW0RNDyltivu5SOXp5uX1Iaj7A6qFS2aSPKn9vGu72aziRcsWM8H1fouw4
         /mLmCeouz4fdqt9zHkk8GQRCsztU/WoofzaO8zxME0MaOhBOLJ3xyhQiDWIoDmClwWWs
         eGIudkY6a9z8mFNYU89/9Wli2/AtQWjB2E4ictfftEfrxfQ5emgeHib7r8igcQVT5Jng
         lD2tl/lWMhFxICaOFPsTNZxvESYMHsGRq4c4/ZiqB3TF54CNlbXviuJqmmzO8T6rmFxn
         z/T1QfQO0WQALjwiOQWNky2BbC8lPMYrHkiyVKKArlCcZ3QNAFUBgosMBMjiTmIzarYP
         tP3A==
X-Forwarded-Encrypted: i=1; AL+hErF1fBT57+afneLUC3X0uqo5pDsazCx+KhHMvv2QSc+z6YmvDgtUl1bbOdaPugIhZAxE1uMdC6SNWEmP@vger.kernel.org
X-Gm-Message-State: AB4q+uGsSQztxH/NndwLjSTXY67UYdlAo3ICj6LGIhhUBe3GBD3FcqCi
	XRrcv8r932tVQbxwldJaOUxHw9pwHnOjXtzNSW4XnwVlbenplt6N/XQQ
X-Gm-Gg: AZFdTZf14UjOKCxpIMmh3X1bXtJ6f7lcls9Dra7psjZ4tRAItKV5lbfPuDrPdtxAMFr
	bFs7YSGMXmvbHqsECIvBVAxQphbgDYREZQEG04A8Nt3iDDCjt4KIYNPMe6d/1er+oecZe8tDC3a
	klv7Xay+HubqJNkoqHiQPAu6s8M1BPXDHmIUnO0s4zgbXBN1oP5nBXhL//2gdFgIVku1KCiqlmw
	ynYssCK6eUKzBNesP2qQ7wjnXg+pw4+wr2kQiw6jmozLIjXgJ4TfutozhzLQEg9p4EAyEuYuNWC
	ZTR6AuxNMhIdVZR9JYEPKvaID36cm9piMASS6SZ0p8EHbTxrWhJpqoXsPWEJPlDbLhnc7bjRgAX
	eDUOb/TRK4m+8bFEzo2wtl6qf0IHbXXCw0n0NoFOUh0taQ+Yf8sXcxHsKSk5MUCuos4TX7zLlZn
	+pv1jhVX5Yn+252goHFm7auysrUjL3O81uDVJLSoUZU7nMRsEp+zGnDgUlpubUZh6vUn9aUPF4P
	q2pcSP2xo4F6+vJ920R9Gqhz2NQ8vKimYGebzSI/DtOXlPpr53A3W5ayIwEPZSkRjphfQ2KgYTq
	HhKw5P96GIf9Vyn958P+EjqXV/BoYqVW+pP5DriHxhsK0Ew9CDKgGT3GDJ6RKDzBVZjTa33j9Sr
	SjShEy/3b+NUcV3R8JEZ0My7MtKFZxtfJ0X8LeTGYm7l4jhXzspbrrG1xRLNsmwsF4vLt2/PSay
	JGYgcZ2hpy2bKSCjVyixSdFCbz3UbZOzsEABOcWfAwIFIJNHzj/1vDgw==
X-Received: by 2002:a05:622a:492:b0:560:2144:8d6d with SMTP id d75a77b69052e-5608f4a2cd0mr207196811cf.75.1798304334182;
        Sat, 26 Dec 2026 08:58:54 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:53 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/5] dt-bindings: pinctrl: samsung: Add zuma and zumapro wakeup-eint
Date: Sat, 26 Dec 2026 11:58:38 -0500
Message-ID: <20261226165841.95848-3-trijalsaha2012@gmail.com>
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

Like on gs101, more than one pin controller of zumapro has external wakeup
interrupts. Unlike on gs101, only two of the wakeup mask registers can be
written, so add a dedicated compatible for it.

The wakeup interrupts of zuma have the same numbers, so add a compatible
for it that falls back to the one of zumapro.

Co-developed-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Luka Gejak <luka.gejak@linux.dev>
Signed-off-by: Trijal Saha <trijalsaha2012@gmail.com>
---
 .../bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml  | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
index d5200b04a1dd..008981a4ce77 100644
--- a/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/samsung,pinctrl-wakeup-interrupt.yaml
@@ -48,6 +48,7 @@ properties:
       - items:
           - enum:
               - google,gs101-wakeup-eint
+              - google,zumapro-wakeup-eint
               - samsung,exynos2200-wakeup-eint
               - samsung,exynos5515-wakeup-eint
               - samsung,exynos9610-wakeup-eint
@@ -56,6 +57,11 @@ properties:
               - samsung,exynosautov9-wakeup-eint
           - const: samsung,exynos850-wakeup-eint
           - const: samsung,exynos7-wakeup-eint
+      - items:
+          - const: google,zuma-wakeup-eint
+          - const: google,zumapro-wakeup-eint
+          - const: samsung,exynos850-wakeup-eint
+          - const: samsung,exynos7-wakeup-eint
 
   interrupts:
     description:
-- 
2.98.0

