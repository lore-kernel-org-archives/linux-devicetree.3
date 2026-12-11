Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004550;
	b=TwNFFll4rrjj1suFHu3pq4flpDy75lyQTQX3oqMa/UYLvzSfsskCOF2C1AuTy6y+091D
	 VxxVWfwdq5KssI3ZXgbc1Qv0nGNA7Q7tp2eIoWhecIE69a+JrCM+n5EdyA4JCblSm3Bkx
	 3rjWAk+NmG/BBmzO5BoKDlGuMOxPYRyECp3D2Dl/c/f7uKpzAn9F1Xn4x+OFi8cSMRdP6
	 mkQ7PEJP8ZSCo5dDMhWgXToi8jJ382yWdmUDtjqmJPv7KTpJMTYIE2Xv00saxvWYWBtg9
	 7PARoqCbNpRyFRsmagLbJwhi1fjwvmZQT4zN6SQ5X56eigM8okRBlC7sz4muK/Npe7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ovt/ccxNM8rO15l7kgZjwDjO6Utz4D0QhOTiIrOgpkM=;
	b=nCv+LY8h6GeVz9MsPB7hUwDonR3MIlHbnn1G9Hdzk/l6loR6zSBBBvPpiYh30C4bIPel
	 s/L2YcSct4jUqII0YVY6Tuki4Mq+pPuvzZNwPudTYa/t9bnpPSaTuhtToLSByysR2X89j
	 Jk7bs4omcyQMA0tfvrDjtVogerqhes6S53OYNRqDjBoKDPieGsSajnOQLTIeXl2UlyEKQ
	 23eF0ey0qiy/zAKVNvqSE43EiH2xqeEPKoNXee8USWEbJQT62HLbB+2I9OAHrNpAqSr4B
	 uQfTS1nW+NvrEOXNz+qcF8K9Bp3CG/W0d+5qkr13xb1JgHGXV/dDhAUPzKoI7vXVSow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQISMeGD;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DB33606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 15:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DB33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IQISMeGD
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c336eab8so743414eec.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 07:55:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004548; x=1797609348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ovt/ccxNM8rO15l7kgZjwDjO6Utz4D0QhOTiIrOgpkM=;
        b=IQISMeGD+iLoIKbNSO3VNaZu68le3kQPLqGSl7ztYGR3EFMz5Tid3qyGlWyptaxiuR
         XOF74Qku2Zc1l13f0bwVOgVKBov7+EkNOBV1uxAcss+HZLqdaolB5INKhwkkVxVqcN3q
         FVC5kRkASgSjsIT690zSoe95dhbPMpnRlTT+nW+3YTG/Y4UVOoEZP2V5akwGCcePq3s7
         PcYxC9f7uCRfZNXE1Pvs30VG7xh6bExpKmzPIDD7SwniXdURhdaNw3/dSL6lqZ0s5zPq
         5hxvcDoEZi6R/fzTyBBnX+Bz9wWUr7Yx93aQgRfVeXtrYYEm9xRT+qM7YvT64/HAJSEl
         pk6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004548; x=1797609348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ovt/ccxNM8rO15l7kgZjwDjO6Utz4D0QhOTiIrOgpkM=;
        b=kmT3RZQ9RFw7+p0yE+JPs8/+TzNMvn6jEefAKallvFyQx0Pjydl1SPFjFoVTeH+RUh
         lUUaOq8O/4qjVkdSfgQSGyKNs4iNxZjdrI2Q1UNqfPVyKh9m9+2f0UIHasXpjswn9GBA
         hXjuVPSXGnjyMZ8EBs+JFfjq8uWWbYDv0HUc2aF5KYTYm855xMeC0kVto2IcJIMTHXVN
         QKDafugoFP/xiRlUuh6HHVvsxdJPaIm3AFQ2Hgmdeh7b7C/V8+R9GP4WXkHNxrlHoqgz
         WlQYsBLi/HMqUc5lG96c8NvLZ4XRTuWn/WxQ2n4yhGVq9Q4sky0o4dHRDlojocUu95OW
         FFcg==
X-Forwarded-Encrypted: i=1; AL+hErF3tCna4LVU0ZqcGZSCvI7WGHzou+oPVljlRqYpC4EYRJzNGfUlYIcCz0AA7Ktj1qB3WL+bPWeht40l@vger.kernel.org
X-Gm-Message-State: APuU4Z/MwUFArZbPN4zyxdDBE6KZZHi0+vKs2wkEAQFa5lJnwl2SLnKk
	+/ziAr1BxZwO62S2KZeEDKFKp7u7X4Az3Ue0IFh++BplWa7bgHCAGm43
X-Gm-Gg: AZFdTZcpOUYLcau/ZB6QIy6D3mIaeXpMD8MwMhnt63QW0a8vJgwDyuxbGPki4V3na25
	uREkQkkUNWV1CMGUx1PyCj4Em0vchWQ2uK4PXyt3S3zPrjd4m1kw598ttEZzYK4G/F7e24YeL5y
	ZB38QDMBNZCr31AJFeBuYMiV1+mQDjW6oFS2ygsnuLIf0GYVUH+rqq8Ihtc/jggkQTjiNBdnhyu
	5gjisu1MtcDGKaFH2HlFDSIjT79Ns/QOWGA2mZCuZRcs5uVYU6uaH4Bp+30B8Kz4ExTM6CFvW4a
	jIqH1kFP/yuuJU3FuZaR1icLsSS1KTzuMKLc1cZ38GPrmun3WBYOq54MVAJocSuT6+zhQqfuTR1
	4kDaGxX+qLs7+HcQuJ05B2tKCU1vm/WuC9hKHSxzD6gDkpGKqIAcdd7U4o31aVZpZosmJO4jE9i
	FKPU5M75pQLtIbkB4dECp3yhYjrIoOQHHKxHfoefe5OmRgb8oSIToSCPvxL4v33kabNv2DtNMIO
	ncpYcvpZ4FcIcDeB5MrWN2BbZzx0r4Z0UYtcGiLTyi0hrHBG2WxvdtYLwjCNcCRwX8zVN4j38/f
	9QyEp0nlEN4OtH0/A4GDjCLNlCp0XnubDxy/RQ3a8nkBBnTbmefr8B9uxLc8V6q9dn8GL0CNwnK
	/USEyMOKGlw16yIVMpvlwh20gqZhf0tbwBoNRQg4+gar1
X-Received: by 2002:a05:7300:bb8a:b0:386:9e9c:867 with SMTP id 5a478bee46e88-389e7e1bf61mr2354311eec.10.1797004548378;
        Fri, 11 Dec 2026 07:55:48 -0800 (PST)
Received: from fabio-X870-EAGLE-WIFI7.tail2bb604.ts.net ([2804:1b3:a800:cdd0:dd60:6cdf:dbc4:2f17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d7c5sm8985608eec.8.2026.12.11.07.55.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:55:47 -0800 (PST)
From: Fabio Estevam <festevam@gmail.com>
To: Frank.Li@nxp.com
Cc: gary.bisson@boundarydevices.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Fabio Estevam <festevam@gmail.com>
Subject: [PATCH 2/2] ARM: dts: imx6q-novena: Describe the Ethernet PHY address
Date: Fri, 11 Dec 2026 12:55:36 -0300
Message-ID: <20261211155536.916824-2-festevam@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211155536.916824-1-festevam@gmail.com>
References: <20261211155536.916824-1-festevam@gmail.com>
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

The Novena Ethernet PHY node has no unit address or reg property, causing
dt-schema warnings:

mdio: Unevaluated properties are not allowed ('ethernet-phy' was unexpected)
ethernet-phy (ethernet-phy-ieee802.3-c22): 'reg' is a required property

Use MDIO address 7, which the original mainline U-Boot Novena board
configuration specified as CONFIG_FEC_MXC_PHYADDR:

https://github.com/u-boot/u-boot/blob/f91c09acf5c58cde552e4036fe48b8e47e92d69c/include/configs/novena.h#L130-L140

Signed-off-by: Fabio Estevam <festevam@gmail.com>
---
 arch/arm/boot/dts/nxp/imx/imx6q-novena.dts | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts b/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts
index fce04448d932..12aa5d144f07 100644
--- a/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts
+++ b/arch/arm/boot/dts/nxp/imx/imx6q-novena.dts
@@ -231,8 +231,9 @@ mdio {
 		#address-cells = <1>;
 		#size-cells = <0>;
 
-		ethphy: ethernet-phy {
+		ethphy: ethernet-phy@7 {
 			compatible = "ethernet-phy-ieee802.3-c22";
+			reg = <7>;
 			rxc-skew-ps = <3000>;
 			rxdv-skew-ps = <0>;
 			txc-skew-ps = <3000>;
-- 
2.43.0

