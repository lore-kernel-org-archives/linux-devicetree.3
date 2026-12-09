Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835933;
	b=JJLXWvyJaHlntS+n5o2Hge0aPq6ZKdcY8qZkzxEIu4QG0CHdQxby09/bXzlMsMmZksO8
	 l1RkBM8pvh5Z+NQRwTgCPBgwQU7kXXTeqV4NDPtcrQernPENLz0v2XNjlZoHxsmRJosQC
	 ow/SVvIPuTsguX3cwdQbEx3iQUNs2E9hU+Y+4O/9+6NPuZHXF473a1VB4MvjBh/qHk0Jx
	 wTc7UvqytLJ6QKNIlNhebuBEMSHilLldRO+lJUwvMD0kKvRFLy658su+lgXlA6lq3mUBQ
	 4sSjdcHt2P5u70pI8yL2u8sXrEBgleLxUVG1JqsHL8d9DU9SokQB6dEIalZSJyRFIIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+FScwBQrCYLB2SUfzuxGDT22NvZZtCV7qL3dGJ3xFho=;
	b=Y8eoIJOZFmsUbre/qalnck4fEPpmHVMY+IW5HQy/J0Pr+AIjDqvFx284GfscQM++WURZ
	 H/6lEd6asokIHrN018ovO8mAw9iC3PN4oiMu7kqwJPRNWrw5L/61ZNiT++RuFSsb2Knhf
	 rkQ8DIvQE+w1j7Dvq6TFMJHAOKO1OZQIBTUh0zX2YPfDoRiV91GwlVL6Q+7HhR2TnUhwR
	 +TsQOfV8Y6qmKuBL/nS2KLKWKF/eNNOVhl6xLxrbARis8nTF4+eVD+n+5BJFy2gUseogg
	 MaCEIL+dUPpPf31KT77ufxP6uVzncxMZ5Z2m5ICn6AO+Ks7UeM7y7sRxQlGOzbVhLFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OR7jL8sk;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44B92606A681
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 17:05:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44B92606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OR7jL8sk
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so876374f8f.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835932; x=1797440732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+FScwBQrCYLB2SUfzuxGDT22NvZZtCV7qL3dGJ3xFho=;
        b=OR7jL8skO9ngZDYyzksmhIYVqR5q98jrg4eJzTnF6PEWNj0bvOTWS5Ard/364EzkfW
         4MwNzwspxMfg4Pn79Cnm+6sJK6hETji63FDv/tPLhXaQ+65FOjO6D/cLGIJaV2DOZtrN
         VWz3g/Ok/cOdCRWzpQp3HuoEiCW90fX0BInB1x9d6ISggK5nwQ4nE6gOCfhUyvji+8W0
         E2hfEwXnG6WiXVgTYjDBPJ9HtULwvBUdD9maDEEA1g5QrmVkATpalGti4/aIySK1uXME
         cV2AFBwVuvwXqtSOw6gEsAcw+n9jUF38wdloVFDD08MXO+mpGI32xEujPZwkSEjzM3zu
         +O+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835932; x=1797440732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+FScwBQrCYLB2SUfzuxGDT22NvZZtCV7qL3dGJ3xFho=;
        b=o1RQzMGcvANELv48/SHfKrstM/sG5bymEMoeDYx21xaDNnom2QYl7Nv4Bt70v63yqZ
         aYpSK9XgxdMgY34n4fwSeW6hOcwq7vJoDKWbUkqNM4GychHZ3nZug3O2fo5sGFkJvfFB
         QYf+Ek5CgahDoSc0w8VPlNz1k7VyssQEi+MEoMt1vmQ9A3/gfqLB0yA4VzZ8OIatgiXy
         Q/QPpbMB5AkS/N3M5akn7nY1o2DRPKBJM7t/BXXCxnU3uaGytImtyM5MX9kr1Lt6Wy2s
         i8Bpc/LiI37e+HwQQ4Wm6ECCInRB1JkTwizOOj6/vFegbwyV2zZWbrX54y0ZSLc3dKCp
         dtrg==
X-Forwarded-Encrypted: i=1; AL+hErGyG3vXQ/Ehe4bVLnBP6fB6vTatij57KjJ6+Somg6RzowcndUAGq6mNxn0GwVUJ4J5TUAzCqlg38VOj@vger.kernel.org
X-Gm-Message-State: AB4q+uH7v5hSSMx26UJ36RoiwOSkiEt57bZXNuXigtxEtqSoUdFJuv1F
	C3Wb0wQRqsY3g5m7yJlTXKkSji3WIyy7vrFMxMW1wz0K2dHBj+VV/UzJyK6E6Q==
X-Gm-Gg: AZFdTZc96mPeJS9MmTBGXTICe7zorhdw2l0sH5hjChlmmQLODFES9ZWzoIMxsx5ZzED
	F15cURt9eEQRFY0HsOfl1fWdZNOf6nkMLloha0l2wcGh4rzvBaLiLP08z5SDH+oErBPnqsm/6cV
	qSucf3AAthEqV8mVikB5h1JGOYbG31/QGy0ieFy+uuxAcvd4D2wjgdbX/3NWx3LmTkB+nYp4h0t
	RBv+dhcyMDbp+QYPp91Yg35JciMwDNCvmYHFFDFgcUO7jnq9fzB1KRff19b54Ev4hEf8xwv0oIf
	WwH57IARbK62QcmHm8EDlhC9KYAAqKkPoIfoG30DYGhHEO0Od1EbMNYQp9B8Ctrv+8wUp6a5trN
	dch9UMoi/qyUo7nV6N4Acoohkkm5OuUu0cUSx81d3LlxNd2m3S9eRBeCUbyEBqOBvzX8PtVPwld
	imK7obSiOdLmrhGvf7SkjgSLcY4NF8T5SNq6XmA2RPCtyGef8wagl3SlJrHwwzTr0UupY4OxAwt
	U3Fn09aJyUVw8PJPqtTGiHOb6iyiUKMm78sCPLzP97cdfIzmxoZc/XHLphi+02vcWMaYeuBmo+k
	/L3gaAoexbzLAzrm9au6q27S+L9BC9VH6oWcax9UR6GAmCRbVxEkTGjMPNpRdwxe+2BkeVAXYWT
	iFdG1GIrlXWJav9DmeFyy9lhs8tltZAw6HZIAr9EGxeebDHkF0SdZz+Z3nbP2
X-Received: by 2002:a05:6000:2b93:b0:4c7:d3ec:39a2 with SMTP id ffacd0b85a97d-4e03fd8e801mr5217447f8f.7.1796835931554;
        Wed, 09 Dec 2026 09:05:31 -0800 (PST)
Received: from [127.0.1.1] ([2001:4bb8:139:e73d:a170:4d18:e357:1e45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e19604d2e6sm866513f8f.23.2026.12.09.09.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:05:31 -0800 (PST)
From: Javier Carrasco <javier.carrasco.cruz@gmail.com>
Date: Wed, 09 Dec 2026 18:05:26 +0100
Subject: [PATCH 2/2] MAINTAINERS: update my email address for touch-overlay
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
Message-Id: <20261209-update_email-v1-2-129a4db93ee9@gmail.com>
References: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
In-Reply-To: <20261209-update_email-v1-0-129a4db93ee9@gmail.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Javier Carrasco <javier.carrasco.cruz@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=651;
 i=javier.carrasco.cruz@gmail.com; s=default; h=from:subject:message-id;
 bh=bJlKhuHruRcQyBlA9b2/tnnamseQ18FNhcVTihry24I=;
 b=owGbwMvMwCVm0N/85L2KVTvjabUkhmzJrvDPWX9f/8zoZGuuuZL4qHgW18R90Vzxqwy+2N1a8
 kubw7ioo5SFQYyLQVZMkaX+rtSDyGPnnn7zOboQZg4rE8gQBi5OAZiIKivDP8OeW4bzJ6XPv6NZ
 fb558U13zkcZR+KXJb7Ney43adtuBwVGhivOHlPDDS03/5XJuG38c646g2PHtKYPt1caPKi74vc
 3kBMA
X-Developer-Key: i=javier.carrasco.cruz@gmail.com; a=openpgp;
 fpr=7FDD1AE059C6CEE5F64CC5A1308F83E4EF243A87

The original email address does not exist anymore, but I still
maintain the code.

Signed-off-by: Javier Carrasco <javier.carrasco.cruz@gmail.com>
---
 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa2..ee361c370283 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28385,7 +28385,7 @@ S:	Maintained
 F:	drivers/platform/x86/toshiba-wmi.c
 
 TOUCH OVERLAY
-M:	Javier Carrasco <javier.carrasco@wolfvision.net>
+M:	Javier Carrasco <javier.carrasco.cruz@gmail.com>
 L:	linux-input@vger.kernel.org
 S:	Maintained
 F:	drivers/input/touch-overlay.c

-- 
2.53.0

