Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835932;
	b=woUra2QVPitOwtRzHEG78O6xmpFbjZNcylJFVbWZ+bmZ78bKfE4D9wpALiMqY4IFMfTQ
	 id7wSFhxaRY4d4+o/KEH6NkmQUGC6SO2crrrOIddLiu0350R4KbYt52rp6tHyxnmt0RMb
	 rlwsQlEqVfadLHTJcKU+DQmW1q8++m8wU1Kj480KwMYWdJsWMrGprGYn6x3nrWRp3DFk1
	 t3sRhgST1JTGPBgPCuky0kKbPrF/b3u7ScArjGvDi2cJE+6aMUwGJCjNA3BDqWhv2LPNo
	 tWxvyU5aaWPZyv66t2vx4GXiQL0+LQEfo5J2/9Q+5WgYOIxJk3rESUD3VBNrK/GBeYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=9k3sJyDIIrd2m44kJNDvGie5ecrQcfxZ9q76utZAs28=;
	b=JSZozRAtJj0BZNzZfb3nZaBmp4ltuiFBzAJfcwImhM+eHmqgejnT0qOI6rqNnbZiGcrk
	 FnCfEvv+SjUuSM3GN0i4lQ1+YcTovDD5S/JFS2NEDDpMnX/b2buHvopmnmHY5Y5K8Ks/X
	 NCgSQrTSy2IpEtITzIsxvod5CJv+oHu6/IDWeFetLkZg4ZEubOcOhcffQBq3y8Yh1/RMK
	 /XybxRJ7dlhpsWgI7b1/8RXctrzviquD6crWGXfrK9Zs7u5Dkefb29j6UE20km8dkytTx
	 xFSlAwh4kBlwudV1R8/pteV5QEc2Ezll5CHAqunx9t+Yu8aG8YkpRfHc5ejUxeuoRgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akpnvENZ;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F46C606A680
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:05:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F46C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akpnvENZ
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso817285f8f.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835930; x=1797440730; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9k3sJyDIIrd2m44kJNDvGie5ecrQcfxZ9q76utZAs28=;
        b=akpnvENZUXDkkuEn2jo4YFwkj16KiKhQF5vnOqyVC0vnLZHQeciBtFRuib7lQUmsjh
         hHlTeu6TCIbecblE18V5qUkpi7xC+Iaid/0BPzptXcBjd9qO0G8B6TSg/ye8VJRkwKT0
         0oSiQ/H3xnGw+aKMWULPmX4UFCRONInB/mD3oDidv9tN/yOGT+862hHWcagxUNBfompU
         vJf9/fgKcXQ4cdJ1LhgN7z7DF/ZZx0fYauowiid7JZI0D7h0QLvNQC5AA8lbttowh2St
         n3IHgYsClTYG6E5OeO79IPHfXtPwYLvwyzZkJ3zz20uoBXNzMWAA0c82mjFNUFp/KTOR
         A6Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835930; x=1797440730;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9k3sJyDIIrd2m44kJNDvGie5ecrQcfxZ9q76utZAs28=;
        b=raYxM92rSdgYG5zHa/y4F5vl0XIY4SvDoVK3wqiVq0BMy7Ft13TZP+wkPt8naB6+U/
         iUyN9cgN4pKKJFuPAdqZr9zkDbKQ4NeYkndyPGvJXmDtQY3NFq6mmjhlHWR6zJrADiqX
         1yosGYRC6byRT0duQS1VF+dJl3MbTneCqWzEz+2tX18ZiIllbGzTYJ1tG4xVFyTU3Fp/
         lT6uzYw1j7XhZE7Vmm8rz11oPvVhIWNOTjRLe5IJ1yA6O9L3OTGPR8VjjYssvfcGWE/L
         UMsGLCHcVYWJbHE/sLLFTujGHLOftuQ1f2/70tA6AAVZwix4OIt7BZ2zDyTNjC8SlN10
         k0bA==
X-Forwarded-Encrypted: i=1; AL+hErGWlAIwxulqAWY4FR+N2/gm+ndOU2uKljCPeTtQ5u0FLNi8WnPs9U3I4lY/DiMOhIErZm7bhfDtRNw6@vger.kernel.org
X-Gm-Message-State: AB4q+uGV/7oDF/fImRM/6us0QvZOeGnu5gjAcC7GiOQo88PXZkz1jjAD
	N8Qt2YkEaecXOiicSt5uCDkU4i/O0Np/zjBBtpUVPNj4YWBXWLv1TX3jJDO9WQ==
X-Gm-Gg: AZFdTZc7cI5ou+tIvKMZgWqc7lZITcvLi3bKAZ41o2nczKg6+r96gcKBKamIgKIldTo
	v02VC2iSCDDMES2WW2gU4VWKtm95sE0MlWZi4b/0fsoEZJq75Lg64iKBMJP2GPDgai0dWMvf68Y
	1lqua2J0ubw7rf4SoJ+XSZmRVL1rxcj0jRo5/zxcvwf8G0RO/wGK2wNjIQhSEpL+QEy7Es7ClXH
	6fCCqB1HpgRqgESYP4ckq6olZSGFbICFZCWl7QSOex7Iqj3OdV1X0DcJ/sVpR6U+nAGCesMLFPK
	/ORB5zkLzsZGLqbaklGj9t/+9UpW5ijEfzvEr69oC0jErqHGV1jIgrPE15TIt48O9ObGCie3zza
	H6i8qVR+7aTcqlfJYEWE9rBzU552FoPJf5sGtVBARXLnlOPHhtjefThsfCtvgR7Rs+7qD3pYEGk
	Hk2aCBaOp3341Gwmn7g89/84XQUw3PiRA0L3QUj1vvFUdP2lVAmS8cgBt5rj+RYTfVlUY1hGxMi
	Xm73GFh1EF5dCJxEnrSk7hMshLVu2LdwNrStOTqCroW5WlsoHn7ipmzFkdd+tk41xjfmKoQTX/h
	G0uFQ0+Q/95wfApfxfWrRBCZoO7QvNmubtVZoEmCpY7Gwb7k6bqXa0DYag1b7YXUy0jvDZ++Axe
	WdtsWVAhBL1hvomyRsh7NQBa3raJJubMBvxD29DUEPKLFdwHbNGFuP+xkqLjh
X-Received: by 2002:a05:6000:188c:b0:48d:fd4d:7fbe with SMTP id ffacd0b85a97d-4e18aa3341dmr1149774f8f.2.1796835930173;
        Wed, 09 Dec 2026 09:05:30 -0800 (PST)
Received: from [127.0.1.1] ([2001:4bb8:139:e73d:a170:4d18:e357:1e45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm866513f8f.23.2026.12.09.09.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:05:29 -0800 (PST)
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Date: Wed, 09 Dec 2026 18:05:25 +0100
Subject: [PATCH 1/2] ASoC: dt-bindings: xmos,xvf3500: update maintainer's
 email address
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-update_email-v1-1-129a4db93ee9@gmail.com>
References: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
In-Reply-To: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=937;
 i=javier.carrasco.cruz@gmail.com; s=default; h=from:subject:message-id;
 bh=oyozhS0ojjkmRvNa8r0dr4sN4b0xZBl7vPWfCOmXkuo=;
 b=owGbwMvMwCVm0N/85L2KVTvjabUkhmzJrrCl6Vv23a9qfHRwF8PptTwXW7KNdqtVfv0ptSNzz
 t6/C/jtO0pZGMS4GGTFFFnq70o9iDx27uk3n6MLYeawMoEMYeDiFICJBD9hZDiZxsY18+g84Wen
 hPouPr+97blqiMSCB1Uzl/Z7rb4UemghI8MDLe3Vy7O+Oezd/XFL1SmLSm22e/K+bXdfXu9SbeH
 9V8UPAA==
X-Developer-Key: i=javier.carrasco.cruz@gmail.com; a=openpgp;
 fpr=7FDD1AE059C6CEE5F64CC5A1308F83E4EF243A87

The original email address does not exist anymore, but I still maintain
this binding.

Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
---
 Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml b/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml
index fb77a61f1350..58beebe0fb47 100644
--- a/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml
+++ b/Documentation/devicetree/bindings/sound/xmos,xvf3500.yaml
@@ -7,7 +7,7 @@ $schema: http://devicetree.org/meta-schemas/core.yaml#
 title: XMOS XVF3500 VocalFusion Voice Processor
 
 maintainers:
-  - Javier Carrasco <javier.carrasco@wolfvision.net>
+  - Javier Carrasco <javier.carrasco.cruz@gmail.com>
 
 description:
   The XMOS XVF3500 VocalFusion Voice Processor is a low-latency, 32-bit

-- 
2.53.0

