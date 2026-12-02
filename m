Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205611;
	b=tDkF3h6xigE+i73LBfyrdtqwJcRLHqFW/GKss5KXN3g2jYjlr7RzM1Yva9+dqv8fQFf9
	 7CZb8o9su1tFI1jw0GWd/AkXbivSQrQujyWmhLIuPWtH1ttmrUyPbGbcoutod1LPnEXQs
	 OVmaNExivKd1x71k90gFDAmBPl0Wrr9NZvlFmUVfNv7Hb+Oua9OPQEwlSv1zHKH0g61pW
	 66hys5QfWLzO172dH9Y1cigQCGOoP3fgW4j0zFulNOha7G4t8ZyGJ8aAYM1T2V9wKYmr8
	 9uVTZgO7kszbKYDLAFFPNraSVlz7Aju3nq3EihrHUEXLQ3ZmdcXVaEHRRusHH03pHfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dQ9kU0gqEE1fgeykehQXnwXkGOv5i1jSPxLaW34hTlA=;
	b=BnN715Lq5s5pTukn5YQMhA8w2nDpSAqIPvLQXKA/+fR2yo0QKntLI0ovgV103jGrz9AK
	 +M5vZL/8dVNOEESO41MLYK/SLrjWbQjna7OjOf344So4mTlHtsu88m9rCbru3WqcOxlg2
	 ScIWBF3lAL9n3UbpnRTfyhV0tj9uAdETaoL712RFtRMEQ7MMwEHaZQ6aMDskLT1UWaCSK
	 SLj9HCTqM3+aiDLP/TSDWiApSkZ9qzbAZpcMfEfC7uImmtsX6aVCCpVI2uEdTqXUuO0fM
	 mKG3WmMj/uZRqayubnoRnCMG3FhUv4+HseFVX7WyAF4oH5aDsiU54XKPUcIcpcJgsYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0fJdhSy;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AEF8606A688
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AEF8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f0fJdhSy
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c516a1623d0so1652730766b.2
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796205609; x=1796810409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQ9kU0gqEE1fgeykehQXnwXkGOv5i1jSPxLaW34hTlA=;
        b=f0fJdhSyZKMfEHIlTeaiqS2A3C62iAApwk7PpGgGEa7R982CBupc4BX824xivr8SBk
         oq92VoCHffQeQ7hUDg2qvHqsHUdNSu2J9E6HIyUo+wfCuua531eZ6fXjpidF43fZGecr
         caeJOJ7hnOKwqRBL2i9+0SciyrW0UOcZt3AmPQAKmKjm0spIDF3cZvhJoOos/O3QCs/Y
         J1cZiqtFV577WMvNsCj8Gw+Y+etGwlBo1O4TCsCScWDgnOfABqV++X0TZIrqoDT0ku5e
         cwbaBWZOu99h6/6bZHwYLP4bL8d7v3L7N0Z2FFef6tjSZzgyc0sIXeuwaYVIjVqac/hW
         cg2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQ9kU0gqEE1fgeykehQXnwXkGOv5i1jSPxLaW34hTlA=;
        b=cgrzXXYAcFqkYHIAT5WE/MXmADuQ9lWoyAK8YRlxsNKio+2VWik/laNcI+jsnfUaWd
         wApFaILI6OapFeepIE324vVYbBIYRJilzJG9u01Ly03kRdQqgh0+266q/T1O0KYtdw21
         boTxj8TTAlUbQK6josvILvh5c5esGRGoXmQCpwkveO3gPqTViTGwLO9sTl7G+0PPUBW4
         D6IbTBQjicA4LCEeIOJqMR4vFgd4gP2rzaqDapQO3VFMq1uFEMSt34gi2l0Lg2wv1eaq
         l05FDUU/QqJwx7cnPBL7QmXykAE92gRebT4GVe4Ty0849xvIpQUkgygrcPY7pkBt4IKI
         t7CQ==
X-Forwarded-Encrypted: i=1; AL+hErHl58/60edNeWPEGvruCkQPV/7h73gn02sJIV1DVRPD9KIurccwKtKTJ5rajgb26vIZqTENGpkk58YT@vger.kernel.org
X-Gm-Message-State: APuU4Z/mZzBpvzkv4aveTBV6ajmNNOmbYIiMrYFXcsp8pzgwfD4myPy9
	d/QWta+5404nnNIoNut9csZ0eDvmXA4yQoOX4mdHABaSXe2wwv8ZG2vm
X-Gm-Gg: AZFdTZcdPtwZXFzX+zGPli8bIgknRUu6CUvzAgEWKgcbOk7X39LfLQUwoFqfj7+8zFY
	NEBuvYaT5Jf0zt9hWH6+22FCVw5AYYFeb1+qwaNnLwCCCksrKSJ5XumPiNbVplZATZKZOGnAMvC
	aS9Y8FnioY/yaJdGfskmqsqjdeVTTDPfXPBgmzDWMX9Y+UCq2D8Iu8TsP5fKLC0E3GATRQpzCKO
	Bw1BGwFaXK8lD2gbEN2BkDbWYm5Wk2PPC0X4ht5qTLLEZ0odjmAipBrwrq1KWQZDsmxgI8wdUBu
	M7EbVo6apWcAXe8fcFiBfhnV+ysmYAV0SoCnBuE2HphHenxcpqxK5zlLSR9FGVuCv8TZW9eIAhL
	BuezlZQahqlAjEGXeJpiGAxBJO35yh6haeXEnEjVEJihcprX8O/aKGTbPA+xHzg9cZmHXkBvQt7
	YElkOzmoJrEPSqKK8UPu8aFIsUMdYKHd8py/yBvZQb94N0qUJVhGk38S24WYktdjvqUjZXoU4xL
	WY60jEmCV6K/032xU0Zq+Un5YU1B9pj/j1xkmkO7l1ty6Mz6oisqBCgHFBf4qpPOdmci3zzFPWD
	5w07UvqZlv6DHBcDbq1yioDKr26REzvFLG+NcDRD
X-Received: by 2002:a17:907:d02:b0:c51:558c:7654 with SMTP id a640c23a62f3a-c51558cefc9mr3302207066b.7.1796205609310;
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
Received: from kordpc.lan ([2a13:e746:396c:c600::8f9])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1313240866b.62.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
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
Subject: [PATCH 1/2] dt-bindings: arm64: bcmbca: Add TP-Link Archer AX6000 v1 based on BCM4908
Date: Wed,  2 Dec 2026 11:00:05 +0100
Message-ID: <20261202100006.157858-2-kudzo51@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202100006.157858-1-kudzo51@gmail.com>
References: <20261202100006.157858-1-kudzo51@gmail.com>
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

Add the TP-Link Archer AX6000 v1, a router based on the BCM4908.

Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..c766c16d8975 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -45,6 +45,7 @@ properties:
               - asus,gt-ac5300
               - brcm,bcm94908
               - netgear,raxe500
+              - tplink,archer-ax6000-v1
           - const: brcm,bcm4908
           - const: brcm,bcmbca
 
-- 
2.56.1

