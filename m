Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460171;
	b=3vfZ01Pyc6Ejt7WzYLNLMXm4dTwMFiPg7B6zoYkF68t4o+89wohuZ6Zq/7YVGKkcKWvy
	 xqt5qezi/9EKpW06X3ja1Sm/QWyVhv2UqKd2B3pOXzuxgcdPGlVBICwyxgM9FqpzHCCkx
	 mxZnMb5CmZmGWy0sO7fqFr+toDbrJYgdR0zjyqOon7GmYbFTKtL1yTWVBaJMFn4YgQR82
	 Z8SYaOLHoNR2OVwN8PHTvIwfSEN9CfA//6vBWKGkOze0qZrHU9A362EqxU0o6Ay9/tKmN
	 UpU5+7h4kXK5ohskQ9m9jPLm5QMdQBDtjOi0Z444N/ehffNsE2z2ZydWQ35YFvCybig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460171;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i3f/N0sBBR9WUsZopVBobKuFDng+4glUFfAc7T+RSMI=;
	b=n/KXOYMSznpRl06raYriIFV2VxKep3fCO4/XanTWhDBO92D46Ev1DHXz8YtLCr5cqBFM
	 Wf1Zk5qAj+VLfyS8B1UiF13oCf1SR3c4hguwChTGiZprzaoTW0LWvZElj3cXrrKlcRDPE
	 z4xHojMMYtF/+9hie0oar26GIN9ckcxb2W4vGrfnQW0BAUbDajTcIBx+Gy8bntkrK8f1J
	 xsJ5irdFjyiTf7hx+wMBKt8ZYTqrav3j6Ps0ZUWdFaog2Fg596FpEs8q9GPoQqWxXtS52
	 O3gTf2l3RyfFx3PG57bBNXXIk5q8Xph3ZbgWyhnWToeR3+6NirrGBNqsyMaeHQY1tPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3EHrUHt;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1ADC606A330
	for <devicetree@vger.kernel.org>; Sat,  5 Dec 2026 08:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1ADC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3EHrUHt
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0458cc9easo18062465ad.3
        for <devicetree@vger.kernel.org>; Sat, 05 Dec 2026 00:42:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460170; x=1797064970; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3f/N0sBBR9WUsZopVBobKuFDng+4glUFfAc7T+RSMI=;
        b=G3EHrUHtDtVzuZJsW+W2FHsAkN1YPuMbABKoalt064xdRU6tf7UM4qsAAuJmyoTHgl
         sRefiudkPwmWq+KqStm5/S2UNxNpmVKj8c3tyEDmWgp3Y1/4MEfu5KmY0PR1VoTl8uPg
         VHBUULNuKDWzuCxNVA4NLcFdVGNRkBat7ykEz2xkgJ51phr3HZiMQk4wUoBEX4rbMzTC
         ndsSBYsnYbyScRGluRGrlx9RjUARd2HFsM1nLAzwxUhNxY1IBct75AxK7qB/y3/mm1W8
         /7AyzN2YKBD5V4s94DimyUeCzwsDDAtq+bS79rvKExjtZfCND00FUf3DN8Fq6u+9i1Gl
         XT6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460170; x=1797064970;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3f/N0sBBR9WUsZopVBobKuFDng+4glUFfAc7T+RSMI=;
        b=RnsuExaREhA8iVpnnUgYNCwP72H4Itl4WtcqLtlXAo4xGa/91QFXN1ZptQ9LiVsqz4
         R1+aMlYAziBCvECesDekjKCSnrA9Pfoqct/snY8AFqZBE5g+WSzGTwa3fCX+snkCzkdy
         3cExMVB7hqS2H4BzIWjEQexvV+zyEfF0g5qlNENnCckwhst7aIs6Sangu6AV5J17dmYo
         GQpefkEhe+BgPwTk+I5SJMw1UPD/aweY0mF4uNOJ7C4fGkV9Dr54ljA0IS8PSSn1djv/
         4W8mdd7vtUCIHlB0+iqZxJN16belkirXdHt7bhR+w52RZQTZkoSXhVi6XsSi2wDovf+n
         0wTg==
X-Gm-Message-State: AB4q+uGqX3CQQ1Ec9SqSedWu701WQ1x///dp1h8H4eLToJjnsTT0kKQt
	hcihK9/7IiaGrfi/Ewr6PtE/twIR7v0Lr2P2hR4+0te987aKa/xGK6Jz
X-Gm-Gg: AZFdTZdhQQnAZJvNxA/blNbJoOkJZApyWb1Gz5seUyojqSwL3qMdAVYGQs4VFG4RIl3
	ZEJ3T3DCNFXpMJzb68Azj6g7J4oBik+n3CvT36oSH6XKPAUl5v5fOFkqKh3Hvi+/13uoABRy2RH
	hFW4sOescOTOEsqxD08Gl9JzYSUdLker1MtVNq3LDFGlStM1+QB+D5NuJ303mRCTxAoe5kzFZ5l
	7M2m6IKxmO2ByAgskrH36VA4kSt/F2+Pf0H+5eahMmwW/uYeUUocdRNFGEcP5pN4BrNYEN0PfPL
	ESZxyvReoUH7oFSKelJTqaAhJKVh/Xs9/mPwid5TJThUBmdruuzk/w+ckAbRj/PivMJIxXM8LHT
	9ya3NunnYkWpL7+HUuHpJRDDHpmpA9/eHHdnVEKa+n8upfiGv+1l7UzLh9ZhQSGtx6zlSrOqkiU
	UH9R5sDaw7cHtVeB2XZF+k/PU4sdekknZUCsZqyEvmfaqMfYf7ddzZMGdSPFvRAb0dyB2cNfTm2
	Z7hUfgaJRweAzSiKuxzDa5XwBNhM3NSLDvC9EG7oRiGKgJtpjxtiq2cJHYmPFCYvYmWVKpRe0yW
	6+jHNZLRB9O4SkkFJ8F+jrNBEsheJbRQLv23smPIh+P0WG1N44Fd9FAJsIOdOfL5qWe8PqGc/ax
	yNxJj4qnWJjifIm2GALTx9cQ5yeF5jI5z1afLESBVPEs=
X-Received: by 2002:a17:90b:524a:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b5e06481cbmr4232405a91.37.1796460169964;
        Sat, 05 Dec 2026 00:42:49 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:49 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 3/5] ARM: dts: bcm47622: Add I2C bus block
Date: Sat,  5 Dec 2026 16:42:19 +0800
Message-ID: <20261205084221.1564842-4-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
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

The BCM47622 has a Broadcom peripheral BSC I2C master controller
matching the brcm,brcmper-i2c compatible.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index f0359f7ae8..d4da9de269 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -199,6 +199,15 @@ nandcs: nand@0 {
 			};
 		};
 
+		i2c0: i2c@2100 {
+			compatible = "brcm,brcmper-i2c";
+			reg = <0x2100 0x60>;
+			interrupts = <GIC_SPI 77 IRQ_TYPE_LEVEL_HIGH>;
+			#address-cells = <1>;
+			#size-cells = <0>;
+			status = "disabled";
+		};
+
 		uart0: serial@12000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x12000 0x1000>;
-- 
2.53.0

