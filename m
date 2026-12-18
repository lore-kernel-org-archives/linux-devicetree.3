Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608547;
	b=qdsFTl+qQJ9HU3Yj5O2kz0Xowv7XVftM8HoU35hXAkGvQHu85J81ZwjGVHlovh6GYndp
	 +xpKRY2rj/fP2D5GwGH6ePjAOCkYgalyJZGg6UwmSPFdHhsbsGpoH5BQysn4t4Y88z7nY
	 ZS9JXQ4P0kZSGgaH8Wo7gEq2iuxkJLmcra27t2yhhxySnZbl2edt+q9Zjtueba4QFiieG
	 A00WUEDXd7CCNm3k1gDj/9c87h/6i4u+1Df0/7nhnxB864HrrHgMcOoaiqeb1uI1qdbvb
	 dRs10tFIRakTuOZNL2t+f2Xsh43ELNp6w1rJZmrONY456o8hUDyzXLwPnEnmx1p7PoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XrNYUdiYzB+ycdTqj18Fuuu7eLm9A7HHkD1zoBrpdOs=;
	b=TgH+kLdy1OOyIgMEKUcPQf5ijP6/zc3t6zTM9leBOgQYmNT8WhiFeCB4DPnsyAizziDv
	 4/4Fbq1vyQKu394SAEAEx27uFkB3/+hCJN4RAinkq+9vu2jp4a5aEf6YQ/SwDQw7HT1pG
	 hLgy5q2z2//hIE/r0+277vgAc1Zzr1YG2GdepyPAXuoJY9paqUh84c/xulIlOVVb8xufc
	 3O7nvxZ8yFjZWrBBKtJpfaMDKQe4szcmKPhRZo5+0qTqRomoVUSQgAfeW3TBhtZXc35yG
	 T66FsVIuS9hoyH2wkCTtxjDkCfVNsJpBTGiqpHAlVgwHZ965ANId8SuDDDeWOSzmLkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkjv6Bq2;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6265606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6265606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mkjv6Bq2
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c566b9e2899so371054966b.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797608545; x=1798213345; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XrNYUdiYzB+ycdTqj18Fuuu7eLm9A7HHkD1zoBrpdOs=;
        b=mkjv6Bq25h9XuyIAdykiXyTF2okIyyBRqWObyL+JJ6OYzRVSxN7UwgG9mNLioKCcnh
         MTY7r062VIZagFOaHjxXBR3AOfWsUTpxNbcQZy4bcURlG4sB+Gg/aIXFc9tFbKyQv571
         +8Y4GFZW+PRW1eiU+gfkyfozmNdaD61A39GaK3ud7tmzaMZP9lE2gthw2Vk//ufLYSHR
         NitxPybN14TMHOrKcDbE56aims9TnbKHg7lQggoeP01P9fWykdrwoh2DxrRqhGb9Tn+l
         UR176NQAtwr1XCT807cB97EWAZhQnRt6f9syM0h076HJJBccAFkJaXRL7XIchXmYXDtc
         exng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608545; x=1798213345;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XrNYUdiYzB+ycdTqj18Fuuu7eLm9A7HHkD1zoBrpdOs=;
        b=aiYe4G8/yGWI1xutjXUKwY8EIDZXX2KkXgN6AhPjhOMRjBsIP1DIuk4H+pEjXhxQhk
         +Eqndanx6rDnRSkBnuX6N+ziZl44UJfJKotEccTY1VHA/5h+HKr14NGtkR/d926y1Gho
         7QZMrGBuMPDsKqlianLSoB289E9fFvnpPzGtNftAkYbHayu7zUap5Zm/igfaN8YCmJgr
         XsiCozRGEBMjuYUo/l4g3u5ZQEzlMWj332lyMns7k6gZKRwoQ/fhaK7q0+EhSnFV+dFO
         LvmgQ7p7qOGdKcXsMwutYeaLaDB+sOjb0VUlui2IKQhsHKgl1vTtYty6U9jCZsK1B4lb
         gr5g==
X-Forwarded-Encrypted: i=1; AL+hErG+oybYPP7v/LyaiJFhipeMf/VsiDRykC2kiR/AL46DyWYQdstKfrPGJ6CbWwrhPh2Mm4ds2unk/Y9B@vger.kernel.org
X-Gm-Message-State: AB4q+uGBTntIpTDYz/bbDkNMDii38hi8BhxCmySBDYrDuZ+lRa4pWBIT
	h5mI+5rhqTfhPEKAF/M/jk2sF53K3JakVK+CuSHfYEx9oJhRsVcQty+v
X-Gm-Gg: AZFdTZe782g3bjTQTDP+uJRHk1qEPIJ0y+avorwLYzj1htckmfFPl8ZMHlIIgOq4ZjF
	8EZDP98u6MZAgltJGihEc27SvonT/Kb3Dd2qPp6ZxSwOsEHqWBSzTTzcAyvbGdYX6US5VrpLbvB
	uf2MwsB72WGUwd/R1E3OomGnNqKNIIRrPcZ8i9AnKjgenWLrQ6sBHab3BvaeAPdGJyjHBFzgxmn
	wHvoct5nLnRugpZTJ5+uTgJpgJwV55FHP1D3fnMDD17oJ15pSeh6NxW1td21OY7mSZdDhDbpPlH
	JhjK9LCPF4gsX9mUdn9UFx0xRWcLEeJTBX8ya8un6KDyGWN2MKIWPt6JHBlhYrxByNL8mFeLA2Q
	91Jhlo6McollyvBmTbqGAw2cA0XjoG5dLDVww7NB2BMHEgKhtQleFV0km1OC6Fij1j7LFJaCAlS
	rjI/XNL8zx3NCqB5aI+Y35nU1jP2tIfZyIo1A745lOGZzQt24BYLdgbNa5CDJ7HY0PfxbVvxJim
	0pUJ8OD1qBbcuytteWN8hDzpreKnmN5l2CpHJl5bKB9ELx5VjbpcE/y13eAt3kSQZ7rK+15WBU6
	ufSQ9bR5nWYsO+G7FPs11q44cp5EZ94Wo3+a/bUGt7lS8gTLs9GHhmVohVuqdqOcN1w32Hr1uqc
	O
X-Received: by 2002:a17:907:e153:b0:c56:b13f:3d83 with SMTP id a640c23a62f3a-c56b13f3f23mr281520166b.38.1797608544988;
        Fri, 18 Dec 2026 07:42:24 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm47778066b.32.2026.12.18.07.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:42:24 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX11000 v1 based on BCM4908
Date: Fri, 18 Dec 2026 16:42:16 +0100
Message-ID: <20261218154217.559880-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218154217.559880-1-kudzo51@gmail.com>
References: <20261218154217.559880-1-kudzo51@gmail.com>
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

Add the TP-Link Archer AX11000 v1, a router based on the BCM4908.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index c766c16d8975..bc45b899f28f 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -45,6 +45,7 @@ properties:
               - asus,gt-ac5300
               - brcm,bcm94908
               - netgear,raxe500
+              - tplink,archer-ax11000-v1
               - tplink,archer-ax6000-v1
           - const: brcm,bcm4908
           - const: brcm,bcmbca
-- 
2.56.1

