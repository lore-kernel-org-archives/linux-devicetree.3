Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201034;
	b=pYev5CDAWNHpwAwZuluunXyKIFnEcb+Ed9ZE/Sb0NT6lFBuSxDOPbUPkySb+0IhRFdOv
	 oSKitXs2fJ+JCdYlg4NFmtCyLfPyP+2HWhpZXa0xvTjxh6ZDde95rNDR2KSCxDEZuJZy9
	 +sMNt5XEsxu7Uau6AYt0d7wZ2ecPqsyzKn1yr8l2nuG+2aA+WfY7R5kSqT8D7vrBYt3hS
	 D/t67BFCqmeyH1dyJmjbwLtas0/vYjZhltZX7m9+6oSqPUm088mdZTDlbsQEEzjtJzsVz
	 FQ6fBFiglrPZXXE2l8ECtUzb9at2oe1SYC8t8ur7UVJXtQ14Te6L+RMGnJiWtvOaQqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201034;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cWeOhS0EZbe5AxUBRLFAncQ4Ks7zInuO6YpNymsmkBk=;
	b=SNQ+3TDpuJAaoeCvS5oRIsbgGY+PzTB4koLFooNDacOol275Z3DikRD8aTKzP8nv2FAZ
	 nLqN438Qs37SjQiedUyUvJ6Ou1NgNfp+DviISvGPgX+dfByUXVGPdY6NIhRRPKcHE8T4I
	 X069TJnL8wIhBSy30rSayZqsULV33+EHnXTOIoyFZRfFmJ10U61vEBYrogS0wPJOUZu/5
	 AahdW6bU3DMPKybtlEhr69UZRWLxcTueMG0vuOALdjSxHQGCiO8BZhKaJ30l0fqB7h0Pj
	 xBOYwoTtWXbtE2p4qvfYoXIeFgxBFEA258+o72CA8ISHwkuhM2U0m/xFucVGKbGy00w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoxOEqQI;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DD63606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 12:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DD63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PoxOEqQI
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso2033958b3a.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 04:17:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201033; x=1798805833; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWeOhS0EZbe5AxUBRLFAncQ4Ks7zInuO6YpNymsmkBk=;
        b=PoxOEqQIjNAKMLONCHm9i9MgoeRIf//X7BoM+WYGdJ7un56LmDGT1L0bqJgbKHl3VA
         XWBKWpd+jhd4uUAYBTCw9QHw7KqGiDPjbPue5VX+/7Wab5Z7ToQC8xF3/lQwe/l6y3Xs
         y5OH+1mjI2L1tlXjqHyQV1bvqEdm3Jy1ToqOzxVukZBUCNNVIuArhGcIkzMftrF11qm/
         1JcnBokcMCxtYjLOq+Nva9F0m2xhYKGVTG9Kb9DT4EFFxnu05r3DvroDROl+zPEHnBTM
         iHyHXCfsstQgShBNTvtwy1Pj33gbm9S9RJwPfI+E7nkFb5Y/IgWyqZtU5I4Uq2hCYvvS
         f1ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201033; x=1798805833;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cWeOhS0EZbe5AxUBRLFAncQ4Ks7zInuO6YpNymsmkBk=;
        b=HkpKq8Ud2VMfFbamSUYjsXJadc3lIHt3bY2cjogdwKrBBCitmc1kvgLTTFZXEWSwx2
         UuKy5hjoVxkr49eGdMlZtNGRfSUSBG3kdLX7fk6J5hZSqo0nrg6eZ0JGwVgoLoW6KuYC
         37ktBfFgBWk/FrlMxKyI6TFibPLnhRs73eL+Z/dVrnUE9kQ+JVqiqdiTzddzz45zBn6A
         YbtBIlXiNFuRsZcXlLVNyGJoa1iPIedyblAya7309XExvkpXIEpjPMHILhFbglfJbJ1h
         CNfxiZwIKICZG4ru2Hy91yxcQZm33W1UDSePB1cbxmsTHSoSD/EOtfFXNMpE4GJ7Q2+j
         TZhw==
X-Forwarded-Encrypted: i=1; AL+hErEp9ZbV76oWzpVNyEP17uRwY1Jcqs5FjfdJrmR/IeBSD7KkJjjwqNoYZfkG32OZCtTViQQZYW9Q/J+X@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ94MIA3oX9OUyuf2U8uYAObsqx8qSGAZ3gVs0LcZhJRdewwUg
	K0ohau6tt4fhbK0izpuu+RiiOO1JMG8JGBOsVfgqu6tS5dVAXPOfzeYxue1OH1GKVjU=
X-Gm-Gg: AZFdTZfX9nzzryLCHwZoxHyU9caAaB16OJ1DUWlrqun87PtPAu40IGGKIV9sb6Wors7
	3H10DOIrSSlQhsLl4f2hfVLqLZ0EWCNnwb0i143krN93hlib3tfy47ojy10hwu/TVk01/4SG16U
	ZVrJSHlyhNRz+CfNOOlVPXfI9akpAC7/9x4uiY1dKOblKRD9KXwZK1XTubMW+NmJ6jgu95IhpeC
	tPLg+/bJDzyzYgFgMxMC0+AlEkzPJ0XfdkkjrQYxGlaml/OaF25YtwIjtv5r1KkhuD2P9ebEsOg
	+Je4dRVwdosQ1g8e0Aqb/YImsIdKXn8TGS4y2wW7uwp3wRyuESAqK+6SQ1T+7AoCfH5mIt8FfFM
	Wy49CY1XxMyjmqIAMor2NgWWUDCsNutMhFKHxMuK8YhzZQqJwkBnDeI9z2z4czk1QsdPnITzct6
	3i/+6CHWs/VqHtx6B/gj1HYiFPYIc5RzHxHPAjWe8XY4mSXIPmSO4d9KbAV4AoVIO6HqX1ePglm
	wNvVY/nu974MCB+JP8GU/wdmvDyVPDX3sxokug+fkwmKDPJKBveHC8I7B+nAX3+DSnN/6vsIKRH
	L1Heb8sYT5Jk2D+AZVB0aOrKl5oE/NiGe160olyAWFDTWxFdgcqMQCq8gVz8+rWql3EJIJa2r/0
	WZH00zN8J91Hidgj2WmWphWRWXJU8QYzXe/sfMuRA6A==
X-Received: by 2002:a17:90b:3ecd:b0:3bb:6c5f:bf7c with SMTP id 98e67ed59e1d1-3bbbb443927mr6422781a91.13.1798201032921;
        Fri, 25 Dec 2026 04:17:12 -0800 (PST)
Received: from zhang-vmware.localdomain ([171.83.83.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm32687020a91.6.2026.12.25.04.17.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:17:12 -0800 (PST)
From: Zhang Zichun <zichun.zhang.dev@gmail.com>
To: jic23@kernel.org,
	jagathjog1996@gmail.com
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: iio: imu: bmi323: Add Bosch BMI423
Date: Fri, 25 Dec 2026 20:16:40 +0800
Message-Id: <20261225121641.64137-2-zichun.zhang.dev@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
References: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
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

The BMI423 shares the same power supplies and interrupt pin
configuration as the BMI323. However, the two devices have
different register layouts and are not register-compatible.

Add a separate compatible string for the BMI423.

Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
---
 Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
index 7bf8294a8f2e..468c4880313d 100644
--- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
+++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
@@ -17,7 +17,9 @@ description:
 
 properties:
   compatible:
-    const: bosch,bmi323
+    enum:
+      - bosch,bmi323
+      - bosch,bmi423
 
   reg:
     maxItems: 1
-- 
2.34.1

