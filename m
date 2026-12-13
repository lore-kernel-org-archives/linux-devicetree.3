Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165977;
	b=r4iXpFLDmBQBswuNkaUL3NWubQHNeVONOUdm9tZJ7ECyrMemIcOdU/s8Q+URjKCXTYlM
	 9K7nzU8hgpUpCgRh4hF94BeCr2YuHmnordJXdB/GYUhQ9UG6esOHi2ho6qchruXJJfXpk
	 a2lL0gJNCz68EWfBSyRE1Om3WhTA8ujvIwC91ArCvMA0pkdpk95IGKrTd3xTBnHp/r417
	 HZcyTvcS2sqH638Fb840Uscq0XVW92rLUCfHZdWq2gmasnHyHRiy2teMdfX7phRaXjDtt
	 mW+Osb0KoT4CuVvSX6hDul+jXMyPgCnRNj663wJWSRlFQ6RsiyAbvAr292B87Jd/YNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
	b=pdy71EJSDQ9k76IwK53qUdZeME+I3Ayis5R3AUzwQobq4yprXeHXxQ68sSId9NLMIJeo
	 9/G/iEkjc1v5m6js6sCYGCQvJo8S8agyVaxbLR1u9rYxiE8hJW9dNXyTZOJhCmUe2ct/u
	 wR2G5xq5uuy6XSnv3a8gSmx/FIg9tv6IGAZt444PBSBviIg6bSRKYKRGMFAGKq8Ho8uCz
	 U7/SImhcxeSj6qNKEnJPCf7GGxYzFjMhPPqVjHY+/5YOBika/BMXjoz+hj4yL5901R2+s
	 gQx216mkuZVVgJ7bQa+cery3nCqxVwMJvdh/QyDxWy07u2bvIA7ZdehLGlcMBeTduSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHDfZWAA;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B300E606A334
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 12:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B300E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uHDfZWAA
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so6182903eec.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 04:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165976; x=1797770776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
        b=uHDfZWAAxN4EFmhAFN1gTioLyudEkaqKKanOOal2PAmO38YoBwhYbXWKZnwdDRFcf+
         xClVkoxu1GR1Cv2zZpowZbLWnnSmsdmKKrPHXhoPlGFRPQFKkdRG/DydZXfWyy4EI5Su
         N8ot8kxLfYIPHnR7edHSid5bs8aBxuzhCQEh/ctgRFvO0L1zy9e+zlbGPW5LSC6kO+fH
         EDnyvoGL5h2kd2Y9FY0tXjGYC670PvpkkDfq2WAgoC2v1rEy00hn8nGr3ZvhMkjKKNnG
         +M7gProbGLDayj/yh22vzieKNs9obVUoC5ok9w0djGeWN/jPs7fxLG1WFUd1wrzL7aLK
         7qKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165976; x=1797770776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uQVMFP+kRMrFYvg3LbHob4qQX+62dEWnZ4zDZcaAH9M=;
        b=JGtGTkCOQ5nY/ODX0ip/i914ZqBStPuRGpId+4wDL6T0h/v64Uqb3mv3oARlB8qypA
         3KtlrXuKx5FGstbcqlCEaQe9G4EoQLdY0FS6VWdqwLUp4ueWv046DwgGE6EsU3MHH2Wr
         lWFAK7xFla08j4CwgANSSsGQFUlBC6SZA+shYSHqmxpxluREUymBpjjzRWLzR99Yjo41
         coQsWMx6L7FjKTy90sWU3VS8MRYCyhGM1uRBe3zm+RWypkJ2fdjOYHFkpg/V88fPLGPU
         phUATxrCFqYj4QyZ4GjjAmPzTyuTXN8o5PM76sQeeyua9Pv+IWfVmm0ANKgoSa7sbO5F
         mK6A==
X-Forwarded-Encrypted: i=1; AL+hErE5eQ5POnFIIPPM8B/NwFs5iPeScbl47JKCroJWQDqUomuDyKzrKfrp1i3Tu5Jdnq2TNncVPQHuzoJh@vger.kernel.org
X-Gm-Message-State: AB4q+uGJldANEApa9XCpwEPjR6redqwbPkwDQRcDoTLjUgL5VpgS/Zna
	OkvRGeTwZ6SWWZkMSDX0Foz2fL7rKmSt4BbgOOzKlAx/FMm+s3MEfijT
X-Gm-Gg: AZFdTZfwG6ba3qWFBe31tIiaMFu6QSyJancopcn7xJjxZ+AhyjwPNYB1lCGeP2fqj9Q
	ti8LvmY/DyZ8oX7JpjjjquSUstNakx/4W6dTdhOuFm3GJVljVv/BxVCcMkHgS/t+0AqYfphQSjL
	AugNvqtBWzHQ2T+HXfzBavznKC2nOJ9nUnggjYFaI/LSXifEcP1TlRUVH+opc0rBLd276qXAIkN
	EXJfSOS5NYsAFxqUhou+np7w8DmyFDrx8LuN4aDUMyZfiW7X2aPYBRh1ggBdBWC0be83kxvp5zy
	kw0nAZXBulmtTJZL4bR65lPo/E6VbeZ1HVOHSi+W5G7usmsvvgeXY4G83sVdoXvQ6k7bgq9mj/i
	nxseBFSDMTmfk41xUVEMKHDD/A9AZdjyBEmNSRfuTchz4qbgBoWNLmsifo2ZXgJshnPLQKvS502
	o/1dMcwWEjjlsud/CGETy70ZBkQI43lzNG3/775UVF1JdaCshjUKEGBN6XtkG5s7RV4tSzimCl5
	PlsfJJSrnVoMSH4RB1gXJB9f31IwJF7V7Dne3MpNL+rnDMnP1jT9CwtdpA9lb4TArxlEBAX1C40
	uomHvMbbmnxbzzJPtY4e700qO/7FUA+uSom3sr1WoJRz6Os=
X-Received: by 2002:a05:7300:bc1a:b0:386:b3aa:77f0 with SMTP id 5a478bee46e88-389fc93c449mr3825090eec.18.1797165975813;
        Sun, 13 Dec 2026 04:46:15 -0800 (PST)
Received: from debian.prasanth ([103.183.205.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f770a967sm19881855eec.26.2026.12.13.04.46.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:46:15 -0800 (PST)
From: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-aspeed@lists.ozlabs.org (moderated list:ARM/ASPEED MACHINE SUPPORT),
	linux-kernel@vger.kernel.org (open list),
	Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v11 1/2] dt-bindings: arm: aspeed: Add ASRock Rack B650D4U
Date: Sun, 13 Dec 2026 18:15:40 +0530
Message-ID: <20261213124542.127482-2-prasanth.padarthi10@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
References: <20261213124542.127482-1-prasanth.padarthi10@gmail.com>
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

Add the compatible string for the ASRock Rack B650D4U BMC,
which is an AST2600-based server motherboard.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Prasanth Kumar Padarthi <prasanth.padarthi10@gmail.com>
---
 Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
index b7e70868e..c2275d7f4 100644
--- a/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
+++ b/Documentation/devicetree/bindings/arm/aspeed/aspeed.yaml
@@ -81,6 +81,7 @@ properties:
               - ampere,mtmitchell-bmc
               - aspeed,ast2600-evb
               - aspeed,ast2600-evb-a1
+              - asrock,b650d4u-bmc
               - asus,ast2600-kommando-ipmi-card
               - asus,x4tf-bmc
               - facebook,anacapa-bmc
-- 
2.47.3

