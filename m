Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122248;
	b=Am1r9ph0HtdNvaqWffSgV62aRcQtSQ0ppZsU2yZBy2CnjqWHgtarmEwmgw9/mGUaWNaJ
	 eer9J8KW8p+z1xUZv9GYZ5XmdZ6TT0/E1Nt8+jsw7Fnx2Drgb4fX6H0XYWi8uS58Si74p
	 Mg1g0qckzK67s7Z7C+SMUJKxVR81NgxFb+0pzBeqrDADu2333Wz2DO0jr/7TNtGfx4gjv
	 Gba6pT/y4umJ4lbFJM+JZ8tYIv5/xqaBENIVn2+XRmLhutNtVyn6xHcApXOzFz98calAM
	 /eOG223BaJdxXG8nsSFbULz0ICItL00YoQw1yXktzfdFR8gY0KbP7djQlIdtwy4fJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
	b=HSGUh7Of4IqcmiXMD0VFGvymoS35TPgfmVD4Spltk0UY5EDInPoAx1o61qL8AcEfcsPC
	 GDUNxMv+XRaB2RkMzxu18UZYtgjNkxDWzNc/YCeru8IBTEJfAfD/rj+UPkhsn6+2GAzAg
	 3m9kH5xxv17oZmE0V2pbkWJNS5Z9oFS1DhCv98U7NagEBo3/8X5FnxhXF9SUx7fJ7SCwV
	 pfHzCNVQCpJaVeVMV62WV9/0KvtrkoNVANsIyiS4ZXU6PEe80AK1gKvnkj5jVqBrev/20
	 WEqWVO24XdKAb+xSA8p8uR6gazHv/O2sainbZnDitsCIazQBu8OyJbnThY6Htvp1e3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djDS8dJ2;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A356606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 10:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A356606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djDS8dJ2
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5ea969fafeeso3998473e0c.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 02:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122247; x=1796727047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
        b=djDS8dJ2NH7x2hYFQ1l5NNcD6E3TM4NASM3cEu//kJOhvZsJ9lsKNQppyccTw9sns7
         wjW9u1c/lK7ZsfstnJznNQh5/CrAhslSG0ahirD+80AYAkQcGlodLj4vBxbek7OP5Uzl
         7ucS/dV2Sm7MEUNxgW7A1BFdzlMunLQGs3SAhm4JVHM53CQKI0zsLy8P0b2YUctZxcx6
         2fxi9H+2bDWg/bjYDuf1NsS59ivBrZo7Hws+8/34PI96yKBk2ep25Jy94NhgD8UNrkMo
         23gha+jfDB6dgCQoQLkF/hH6GJZcu9FCbQDyYd08EG5dJ0/F/L+W/UfQRtEipeysAd9o
         DAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122247; x=1796727047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
        b=I/IyAph3tm3+yFgLP7mPrmIGVxf2RqvSotrKysdR04vc1zKH8+LpT9ilYMO8lOLx5U
         JFOctbuZd8cTfe4M3B/UaIjC3UA1kE1PsFj4dHbeW5WwgiODPTPoUauemNe1UTimCZKT
         7MUeQusmg9qGatkzVztsYUT3GP6Hg7iL0b73zyMVuGyV2LXJByWVktOxEph9pA+Krwgf
         3swiixXLIAyrY60tY9BF2vSx5kDHDUD1RFBLdx9sgiWs1r/HDMMw8XW45wzePOfO94F2
         zNcngXSRdYardXX4WC6FkvrWhWeEE6OXZMBAXMyjpTecolCbmG5ZsC++hwDK10fgsL3l
         zhzg==
X-Forwarded-Encrypted: i=1; AL+hErECauEzEeBKMOYsbvdX7qIIy6DSdbeJxD912qUJAJBW56aPi0WbIv3kFJESse7EqD230u3fZcCrVUwE@vger.kernel.org
X-Gm-Message-State: APuU4Z9/NlkrdxSUeWdHOlqB7juja3n9AIkQIMEW363N6MTu7mPKCRN+
	QBJiRHM/F+8MvwjyaBqJx/aUJ4Ce2fvKi71uQluQr7TZS1h/0XS26bYh
X-Gm-Gg: AZFdTZfHvT83R4+XffU8m/q17Gq2+MewyaipbBtWr5N7cH1Aa5pa7cbzIO9T7FOL0IS
	i52IZf9wMOr9BJLPunToU5/gqWxGCNcciL7/dFt1eciKNXeQw3QwLvf2Z61feIFSYbVZ4X+Cipb
	JF4dGFgh7HAOpICrEWpX5jhVd0EbNgCaxPdrF8ext7gRH1LiLtnAen/rEf6HAl4U9FYTzf8o6El
	5fqgVrS5/JHph6fZp0fCvzlfv35/2qmcHcPg1xWCXoBMds0MDjpUwm49H8uZDQv7xDF3AtpHw1s
	+GOXS2qAvvVvqlW4EZnVSbBCliIi2wtY2RlzV+6qzdPHDOuqf87eXYM0qnpBC0ik8bkUoqDbHC+
	MUI134HU0wosoPCDS58+X72zc5/QqtFXcER0AILrocvoQPnOwLnF7b++2BpyIghvUWvarWeEkgu
	vhoG2Y+wjRZiXO9luh8790VoEIZ2BlNJbu3EzHxwBg7n5uYUlfJd+tbJvSv/w1QJ+Iv7SoGQ2z0
	z37uksGLokpw6jO81BfBXj2Toq+c8c8QuDhRse/KZeGpXvaoy33d/xVq62qXsE1V94M7rBge9RC
	iu+PKqjPF/doo6dLY2b2WyQeQSQZCuiIxaQO5eLw72fgEOBBxXlA/6zJANiuHoGfgJTbYkUyIZM
	yPkL2nkEccKjRS/oLsWYcvqTVVJ67yj2W3vKBxo3N2VN9/2jw
X-Received: by 2002:a05:6122:338d:b0:5ea:bfba:f540 with SMTP id 71dfb90a1353d-5ee8adf0e25mr25035593e0c.1.1796122247255;
        Tue, 01 Dec 2026 02:50:47 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:e1d2:86ee:e41b:f19e])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b42f564sm36291404e0c.2.2026.12.01.02.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:50:46 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: linux-serial@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andriy.shevchenko@linux.intel.com,
	ilpo.jarvinen@linux.intel.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Andre Przywara <andre.przywara@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
Date: Tue,  1 Dec 2026 07:50:34 -0300
Message-ID: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Allwinner A733 UART is a DesignWare APB UART, but it needs
SoC-specific handling so the driver can avoid stopping its clock during
termios changes.

Add an A733-specific compatible, with "snps,dw-apb-uart" as the
fallback.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
v3: send the binding on its own, as Andre suggested. The patch is
unchanged from v2 3/4 and carries the tags given there. The driver
patches wait for James's divisor fix [1].

v2: https://lore.kernel.org/all/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com/
[1] https://lore.kernel.org/all/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com/

 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..532392dd54cf 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun60i-a733-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart
-- 
2.43.0

