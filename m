Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585737;
	b=dfIxHWEVTAew0udU2nGhgShWDDkgjhBaCNTfeWf4To1TJD8r9VRFHakC9ZCJei9mGVlf
	 9IQy2woBxq+twPBgeicdtAqdgHqbzTthRQJDGybKF1dg138ED5Tm7iC6DZCEk2laqFnps
	 eWVFqo+ceULh8ci2fZlAWJ1BLdUaJ/vJvk1fKzHWeFY0OO13U80JvADjRvLlmeXajeOP1
	 tvUsMFIppV78dmtuH5ZQvLjUXm1HR6//g2fOBomQBdZOhidqpid+eo7MhK2k7HikE8av2
	 tYJvGCiafDKudR1Gt7hYthkir+x+2kVgDfyNmK7tVeheqPpqWKioJ5cJdlykKzlWdcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
	b=RIIxA5xDkBfDJWbpS7lWNzyF+bXpXvnfWK9q+YXXXsKZZ3EyiPg+iFzbfnv10BytoKUf
	 QQvq+RazJwA1eACX1Up+R9MHiGI6fIhE5iqf3Qg6wH/b0WNB8387VNtTzFU3kheUPYs1o
	 thEPeBO4sqVEY3CecQTLTBFV7ck4pWlUrxGWprVb89bbHv6I/bxrLL8Kgj9LVVxZ9c1gW
	 KoLOqDKxmBCgqhLoWrqMd+eqcqh+KXz3Za534QxvzfI7urv7GshrlxYkHGizoxJkwMx0+
	 rehJqzWLQujZXs6qS1Yn8nyMuNwmqwbPEkUjxEJEKijKbCqnAEYE+E0y56cZQ0FW4Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhVjH3k0;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF46606A326
	for <devicetree@vger.kernel.org>; Sun,  6 Dec 2026 19:35:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AF46606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhVjH3k0
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1656167f8f.2
        for <devicetree@vger.kernel.org>; Sun, 06 Dec 2026 11:35:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796585735; x=1797190535; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
        b=WhVjH3k0Ds/HVBtrvwiZjrLdFhXhc3i8ZwKwTLb7sQLsN5GVg7oxlt026vGRYWCaZv
         D3gZQRqJLyXO544f/mt62wK6Wz7uPIfrixREY4s0nvIwjScdPFKNYrMP6u94xabAEe11
         i7QD4f3KRPW34VE+SfEqiWPi38I9ly5i4xbLwO39LJ8Ueb4iVFU/WMoau5YVyNzDrwei
         KhW2hasH202or5D3W4ErQqH+tv35POsobfr7bbUubf8y0PMvUETyhC78TJJymczCwtbG
         KPAsQxmvhhDjuU15QgAPW4bfQXVBycMBm02paivxJaY/aZYfv19I/EztR/m301DMXDII
         c1NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796585735; x=1797190535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i3Sw3xYvPwsa8TT/aksj+dolgqgrEHIy4y4rkaC/qpI=;
        b=QHIgimZQUvs3gWS45ytbK8Sum81l9/sY1Q5davVSwW+qHStkngQtHhs7reoPCXNEny
         7tJXaKw8+KcTns/19lvQljbDPqG1mYkHoNEY/d3RecTtHzMoER3Vqi7zojMnyJHB26aT
         +K3suEme/P8bQWDEJ9Uk5lzZAh1gCnDP9jn3ORgr3vzVPaXC+/NNf8RqWsRwF0HNpCCj
         0Qxy7c91afhx+q1DHNp4WIqrNGcqyrlZ2HtWyIm9rGYlbplf3ierV+sSRRpksrG/8ShQ
         nt9tuw4dC02a+QvfWOzHoQWxQ6pcGW/i9jqgXRm9cPnTs/TwXaMsL/BZZoVC4Ze/xtkN
         MFfQ==
X-Forwarded-Encrypted: i=1; AL+hErEa4ydrcTLDZnh/yK6LZoHCz+k7HRnIJ6+xqxvJDfRntKV8VKvV+TQwnA4r5k2mhQNh6S6eURZgNoRp@vger.kernel.org
X-Gm-Message-State: AB4q+uFyHxY314Zg3EbCdnrJgJXyG9JdDrvRpDKa2UX7SPuAs+/ths9b
	irBY4Rf8Rf/NuMUBf2CAbKoaeXow107+zgah5i74aOpQ0YcIrCiVpcoi
X-Gm-Gg: AZFdTZfq9p9Z6YtIe0kbC6ZbbKIOXUh89sS80Qp8yOUCXAAkto4YhP3636JiOqMfNpM
	q2UIsSXCNnETv20pzNwC4IQZCLzRHz2+OZbZ+gQ60u/Fed7M7EGRVp/h8CFPYeoqdlpHMHoqTKy
	daFZRAjLGRfvGJsCbOeEaIkeT2PfZPSahqwCNfT//g8IHSmMXImJ/ksBEYA5btuCkNHFGb5NNf0
	6Jc3SMWeH/LOcTuiGCffcsYuUMQuYyxAR611EJXWBvJN5e19RUFsHqlaUMGqihvjWBOVG68hrmj
	MuTKqP7PKqku1RhBpPO1YQ2froc9VzlwFNNJB5R+N/H/QLdsKwEnNq2tmUzpJ7VQlbksJ+XQWBc
	QVxLO7+Xf1sV+y8gJMt+wK6maaSX9WAthxAw149DT4wKJTC5orv2pFBoc0T1KqkeOuERSTAFpfb
	13tBO42plpldD9j5zbYglBvuwN8BY3VdtiUbVep02Sl4UKq+8A2wpjwbKilube2ODrDEqFlLeCy
	Wu0kuIPexBd9PNlCYHl8U/K8T9Fm7mjUh5GBuVz2/sNOEsSJvo+kgJ+frpsvdgWesP3OIZeVQte
	6QFY3n3tkoem31FtEdSy3jnWmLyE8F4LcWcKuvqQsygkTnY=
X-Received: by 2002:adf:e19a:0:b0:4bc:9b4e:62a0 with SMTP id ffacd0b85a97d-4d1ea4b2cbemr16296059f8f.32.1796585735510;
        Sun, 06 Dec 2026 11:35:35 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm19731292f8f.37.2026.12.06.11.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 11:35:35 -0800 (PST)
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
Subject: [PATCH v2 2/4] ARM: dts: broadcom: bcm47622: Add TWD, reboot and MDIO
Date: Sun,  6 Dec 2026 20:35:26 +0100
Message-ID: <20261206193528.136838-3-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206193528.136838-1-wafgo01@gmail.com>
References: <20261206193528.136838-1-wafgo01@gmail.com>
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

Add timer/watchdog block, reboot via its soft reset bit and the MDIO
controller.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 29 ++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 485863f9c420..df341bc7595b 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,14 @@ psci {
 		method = "smc";
 	};
 
+	mdio: mdio@80411300 {
+		compatible = "brcm,unimac-mdio";
+		reg = <0x80411300 0x10>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+		status = "disabled";
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
@@ -126,6 +134,27 @@ bus@ff800000 {
 		#size-cells = <1>;
 		ranges = <0 0xff800000 0x800000>;
 
+		twd: timer-mfd@400 {
+			compatible = "brcm,bcm47622-twd", "simple-mfd", "syscon";
+			reg = <0x400 0x100>;
+			ranges = <0x0 0x400 0x100>;
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			watchdog@80 {
+				compatible = "brcm,bcm6345-wdt";
+				reg = <0x80 0xc>;
+			};
+
+			reboot {
+				compatible = "syscon-reboot";
+				offset = <0x8c>;
+				mask = <0x1>;
+				value = <0x1>;
+				priority = <128>;
+			};
+		};
+
 		hsspi: spi@1000 {
 			#address-cells = <1>;
 			#size-cells = <0>;
-- 
2.56.1

