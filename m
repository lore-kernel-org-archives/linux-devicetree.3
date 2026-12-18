Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611159;
	b=LOGP2xWP597vluRcqnP6RcME/5wvHazxd4esZKclefY3QPzfiEOMPtEK7jckHJHZzWd0
	 SdeR3dzmpBV842PyptNxWZJF4L66+lA400vC+RMygg0Al1MbmNwoLD87dt1DlBDkGq6jW
	 r6juxNFyQWIs8d/r84jUyVic02Zdi+cItZBbqTiDrtnbj8sDu0a4aSmQkzwjALEUyoiBx
	 QOM7+dqn8PnejzLxJTDAr15KhLSCkIFWwSsZ+2xeRekn1SCC9sXQuSiJq+KsWwBZTF9cr
	 LVgjTjxD2VR0cabzyajNmTjVKsujV+QItmL9cFs6RNFfozVf2jVKquvv3WpbLvwzBIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611159;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
	b=WXJoRnzZeQpD3VsClFYdCuF3bspLHtfbvcw0OxXIFHz83tlkvfQVeHTM7ROvk0LF+icp
	 I3dZr3o41mjVzDTFHf8cfDfT3jPyvlHYh/Cngzw2vU2Qy1KWhkv9uy6sBy/6xuNwfuRAn
	 MziYtFLcuGmXeqTU1T4LKSjfPuFf7Vz7spFwcgcthF6WNpr81Bv4U+9749VyDKWSQTiqS
	 LGxDiyRvZoU510+e0P4DEJsTZmj0GNzdXnHSTGnPXrdfO5Blj3flVc5affNqpJZE1wUV3
	 LUK0mteb0uthdlcYqML3anc2BwwW3JM/DQtjQHsXp0CQEq9dh5g2Jy16m9fUYsfoTnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2xp52p8;
	arc=none smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16147606A336
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 16:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16147606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u2xp52p8
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3bc7a073c26so12667351fa.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 08:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611156; x=1798215956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
        b=u2xp52p8eaoInUt6JkchxU8B6QbUiu+T6eHX3cXYSu7U9depPxE2uF6mJ718gIwF+z
         PnawB4XBxf/9sToFgZGTnFEWf2Ymkw365VaO4AAVN2ek8FdwznXm2UBnEUhn7W4cF5oU
         +P8ENw/RGDMr2EnFvZyoLG4URt5xWZin4tP/FbhBXDZMo0w8ziMvKZWpkiMdi25EB+8L
         MChMym/PJZxQWlqRe4jEp8yxlM2Bq/R8Q2r7op2I/PxZcS9k34Aph1BicFO2xZL0dwWX
         OYWOP0uf5q7vOJ4xaksMmTyHbw2qaZvH5rN17wrDtx6+7/kSDVWTRucN/W9z0DgVEzcX
         +/uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611156; x=1798215956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swFoEBmo21Dnw5wdrAOvD8ETJhZ0unpH27fSxQ3BOPE=;
        b=fh61QczF8f9u66xPW/TwcYjkn9XTGYmEDIbh5Kue5EqNIXjBaw3ZckvbrQD1ZjT6Ui
         1zG9zplqxurGGAIfuWWF9+BZSYf/E487ZPdPyjDIgdlPw6C9iF/iVXEPjUHxyWP4/FfM
         9i/ka+08KJ5KAWljDe2kFv8g9Z5pYsJm3OdN+rq7Hvod6LR89jn0FEq1TTl8A3g8m1p2
         wD2xaE7QjUnkBSwMFcR1sDfPRWCufmjcal/kz2Ui9746+OqZRMbwrbpNMwj9+RZVZKAL
         InmaumZXZcOT9PNf/vM4Bsn8WkXrKVHxtVaAXQzj0eQCMGqSFAzPRQgCEk8Fk4Tti3eU
         55iA==
X-Forwarded-Encrypted: i=1; AL+hErG4vMPefdvGh2MWE48BcTnc9mSkArD6x4n5ffHQjU1GGuOl4CaiO0m7z47XlcwbX5jhHyZw9OUaf0ZF@vger.kernel.org
X-Gm-Message-State: AB4q+uEc9LMEBRG4HM4TI3iieHuwb9EQLjCdI2iliEgc41WuUSnIbTPz
	ETb/6njXpEbTrtcjUj4fZ+KYcpVfCb8OF8QJ2arybK1IYGT176NGYbxV
X-Gm-Gg: AZFdTZdkXbtOpZD08T9uPg7GJTR9nHDaf00N30Jr5Z5nt/bEZkkOWOIQGCnOQbu5qbK
	aTvBqLyAuBd5yGCxONrFIaTBeOly83u9v1GTZUF2Lr3fDWto7d2taR2pK6ZOGvfUvBaDyB9E5cI
	nhX87fOzII2CmevRBLtKk96S1LGOyBtEcs1V7Uv294qvvH1sqtLQDHwUI74Lo72O676u7xwVLBP
	sGqGYw/L7RwZNizC7aldq3yItWgOgKhOhwrRNUzBT27u/Wo9bUJndspLfpDPBa8NP/doFq++5+C
	ljMzxEhLNm2reuMEMBr6ckafjVS4VWccKQ/1EvjbAJYDE0ynaluuGpFoTreX09Nz9zjK7ibmX1B
	XiUPjh3EoHJ5WP2DUJmt94wJ0blBCX1pY8wQCwIucdgoSS8ix8oiQ+5rmE8NXHgvagDrpElWTwO
	F1qfgu/R0RgOU8qsD628F98z1VcZzZ4qXwhVzP0w9WTlxn0mrO+VptWdbdyrbm4yfUFS/Q/08GH
	2RG6rUjF5Cwx4jIGckErSulINsx0NzIVYR3LERWjsG+y/zjpD5eG6IPcIK9Tz6pT6HV4V7IDngt
	1xmYjK6I6eL694jXptYo+LFYQpndPHyqrqxPtyspz8XHY6dEmJg/HAJcRGyOoliKvdsmQjfdtdK
	DfbpAJKJb6UI8Jm023mTwuekQmZJ1QSCJg+bRBNPUTwq5+AnfwiEI
X-Received: by 2002:a05:651c:a392:10b0:3ad:6e95:50d6 with SMTP id 38308e7fff4ca-3bba60e4e1emr9555051fa.15.1797611156141;
        Fri, 18 Dec 2026 08:25:56 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3bb82c1183bsm12371331fa.24.2026.12.18.08.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:25:54 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Mikko Perttunen <mperttunen@nvidia.com>,
	Svyatoslav Ryhel <clamor95@gmail.com>
Cc: dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v12 08/13] dt-bindings: display: tegra: Document Tegra20 RGB port
Date: Fri, 18 Dec 2026 18:25:02 +0200
Message-ID: <20261218162507.144870-9-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218162507.144870-1-clamor95@gmail.com>
References: <20261218162507.144870-1-clamor95@gmail.com>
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

Document the single port used for the RGB output link. This property is
already used in device trees, but was not documented.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 .../bindings/display/tegra/nvidia,tegra20-dc.yaml  | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
index a42bf7ed37a28..77ed36ae881f8 100644
--- a/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
+++ b/Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-dc.yaml
@@ -98,6 +98,20 @@ properties:
         $ref: /schemas/types.yaml#/definitions/phandle
         description: phandle of a display panel
 
+      port:
+        $ref: /schemas/graph.yaml#/$defs/port-base
+        unevaluatedProperties: false
+        description: video port for RGB output
+
+        properties:
+          endpoint:
+            $ref: /schemas/graph.yaml#/$defs/endpoint-base
+            unevaluatedProperties: false
+
+            properties:
+              bus-width:
+                enum: [ 16, 18, 24 ]
+
 allOf:
   - if:
       properties:
-- 
2.53.0

