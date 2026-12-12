Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797080000;
	b=3dcvdfmyCXntsUMGma4IfRSWHUXkAZrQlev+tA1ryEYtwXd2458k6kzyFgD/VDX4tG5X
	 LycQsWg4tp6GKafhlaMzcUAPXOT/7h4+ZvTtfVJS8HcgyNsMOEwh302jhrbhvO3o3kj4Q
	 G1WlWvekry30a0baCTvzmR4EOqHloFbuBuT/lwphwDa7HNytA9GkyCerYoSxxb7tlhUbm
	 M/iItvmNQKwF3xc/9AGgTDhsF7w2SbzBLzeFtm0X8DKPKOiPh+YkC0kZgBjokPzv4aC7y
	 GRmAwaPWDIzybyFd9BgguU+omWjWs2ETuuJpkR0e2rk75ryCXQauet/w4vZdSf1RHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
	b=3r6MoIDCK2nXlZmjrNIN0cvXb/9uB4pS14CSkj16U22zuiqLmzFvb3VfqO3Gd3xSkAmT
	 VpJqvGmnwRG+nWRAypxtLeB2PCMDfNc/fn2UugAWAluwwbg+/ky4EeKfv4fJPgVK6M+HK
	 yQOAY8tOcWjzck0lhc4tpFiP5ya1DBfVIP/v4nbl368yZAHT2wdo/IFWVKRJcF3ZJjv+r
	 UlUeRubaB06N17BPKJLc0l/SfFSajM7GawFpVE7R4a0OOoI5Mfo1Op91/WDqPuQX0sUWm
	 jgSm8dXUO1Use0he1YQnjsVJo31wcY68vnAbMuuLnFIcugnSc1apBiwg5kI08USwNRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1me+1Mq;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7DCE606A336
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 12:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7DCE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X1me+1Mq
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8977f2785so2345182a12.3
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 04:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797079998; x=1797684798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
        b=X1me+1MqVA1YrIvcWlLRRVr40sw/SnZ5SRvaR+t5T7Sbq9xBoYPiIejMjIurzoug9M
         mCpMG1Kn8VNrg3fHEDuv4n35uWoVMUCqevGIm8EURaqBqpumK+Hdw5S9JbfBJtAsfOm3
         DnsUhj22PawxtLOut5gCn5keWirg0+LTdTllyM71OSOHrgZAyeHeQrr4P+if4zN/ZSXx
         5YqTm5wfC2Lxb5HphNiLdS3erm1t8iRBWg80oS27yxc4d8zm2MdquhTjlWNp9xzNFMRP
         iXSDPGrybMPativurvgC4icpGnRvtcG/rRe4XTkIgLCtSLsH87Mrv+yuVlAXUuLgopTM
         TWXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797079998; x=1797684798;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hvTKPpnWQ5l+/WKdWrLklfPDgniacz+rL3/9CsirSdg=;
        b=V4/NkwSQk2zXUc8B1OZ7iKv8qoCOB2bf7GKPKBGZFHjApmu9/GHJrom+jP65gdjcz4
         ukRqsBFWrrHC0bHfKPTacrME+rV19KI7qy2zGRfqSRUOT+gM9JEBVCcrjl25Z8C3GYBp
         tZmnXWswZuw5nkSkHiJvKyJmJHg5ysCVLx9RIvts4nMw0lJhOAOWLmX4Vz6oahoHV66w
         QK4Pmt3LLxpT1GJQA+bsrYKBTvtJzyRwTam6tD3EculfQFTF9hnV1N3ZG4oWQ6IkbSds
         AenkI+xQaKZM4Zr4Vy41zT0SkDrydZG/LQUM8UtmyvkK0ye6SlRCcOdu77NM66oTaFbh
         IgCg==
X-Forwarded-Encrypted: i=1; AL+hErHMpDgyeAgTtG4NqitCOizM7Thj2ZyU4hHz19LMzZqRHelNww/X3r7JNLBiSPdm2pW5KAMWTAqSMqzz@vger.kernel.org
X-Gm-Message-State: AB4q+uFynNPOYC2FR5WHHZ0U1V6I9fzhpyvBEbvCOwNExgWl00waHuCl
	mqhFQ5YB/z/HwLvSbe1X5BZk4xppEvTPtMOvrbZL+iDeCn93TskCfu1Q
X-Gm-Gg: AZFdTZcKb0HSPRUsUU4hrlHDWmCAGtQLNNJFUyQPztK8/fUG2E1CBwa30mWmLeijpwF
	u5a8LKo4FaWtkzAglQ5xwB2fLQLHT21bSXbtk7A/+Dv9D6orC2pKbCGSZri5HFU9JFtHOe36x71
	Bes6Nf7OWRS3g/Q1hoQWJmvL2jQPASmS1nr/nynV3/NklptiCJEWYb1IYcNQeaYadG8UK8kLis1
	DBBgzKSKbxqw3uXE5JUj/X4jfygUPzYfhgxLLKD+l1edY6j0l7mzLBDXjEUH/lD4Mx75A7xl/mt
	fv9zS5Z/ad9ZXE5wi9CRYKdR2zj4chKxfLDk4fWfRtAu/g3w63E9ZMFtqe9OxgCiNzgPM7Kid7X
	pJRFfkENts6k3BBxVFi7cte306XEcG3jkwk/KwoVFY6NGVWG5fT3Yy0XYTC+2HPCys9TkSFfEBk
	amG2R5XaR8DXgHwTgZ6Ji5/n4XCC0VM2O+rZArAIHw9ox7fVkieKeSeRmEFy2UiddJ76PlV2iZo
	Cdona5h+SiOC1dunU+ZWOdheUDMhxGuQOQGNpfagPfxJDD2sHnGINsLuoWq/+u8BLxDaGwWCOaP
	6TfWM7C/skXeuyz+qTd33ITy2N4=
X-Received: by 2002:a05:6402:c743:b0:6ba:201b:ca31 with SMTP id 4fb4d7f45d1cf-6c368877fe5mr770956a12.6.1797079998184;
        Sat, 12 Dec 2026 04:53:18 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40acb9de7sm106300a12.4.2026.12.12.04.53.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:53:17 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-arm-kernel@lists.infradead.org,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Cc: Linus Walleij <linusw@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Russell King <linux@armlinux.org.uk>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH v4 1/3] dt-bindings: arm: bcmbca: Add ASUS RT-AX56U
Date: Sat, 12 Dec 2026 13:53:09 +0100
Message-ID: <20261212125311.1494299-2-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212125311.1494299-1-wafgo01@gmail.com>
References: <20261212125311.1494299-1-wafgo01@gmail.com>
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

RT-AX56U is based on BCM6755 from the BCM47622 family. Add it to the
BCM47622 entry and allow brcm,bcm6755 as SoC compatible there.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
index 354bb1420cdd..62f0ca8e1775 100644
--- a/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
+++ b/Documentation/devicetree/bindings/arm/bcm/brcm,bcmbca.yaml
@@ -25,8 +25,11 @@ properties:
       - description: BCM47622 based boards
         items:
           - enum:
+              - asus,rt-ax56u
               - brcm,bcm947622
-          - const: brcm,bcm47622
+          - enum:
+              - brcm,bcm6755
+              - brcm,bcm47622
           - const: brcm,bcmbca
 
       - description: BCM4906 based boards
-- 
2.56.1

