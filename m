Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343037;
	b=y9GfR1Y5y/7wrgL0jOPpVyAJO/X15M60Hu9Z0al+oXJNtWWT7Y3+IziwqeHchmSq91di
	 e2owF5poT9IlslSTgm4oWti+2YNNmwd6CakouMSsiyQCyR+IakrIRAHA8PJqYHDjBUaax
	 tYmsW78r91+43ARUIs0mdRro/DqTRmACzWv9KHpBW3GGrbZOiKH+R2zJXMpiUIGrlieUa
	 +v/y5i8UCp9CF814rbthNL9UOTu86ULVgMhnVUgTISHacW0+YrADVyrH5RUwSmBdtXwTi
	 Nowakq7qsXyMfq/lzcgoNrKJ30WL9Tikmat0kAJDv9OAGnrglLgyJIDehzCeBT6n+ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=DT+qD6oxU62ZR2xXN6gp1qYTphGtX22GnTvPdz1QspU=;
	b=a6/5EHOYE8b8feAGfuWzE0UOc/IxHTZJtKMp5u30NyGNEBdn2Vk/S4ROc/rXVsxdIZ8D
	 RvntwkmD5RZT9Wcz3KcpB9+sRDRPRTmUYOhgdHlGQkayaPHhhkz0rr7DnOMEzqNLoNJeb
	 bt5TGXAlFjlaMVQngfo2ACtfaCYx1YDl6Efw9Yqq7gK6Ph02HP2pagn08pvh3eXQLjCcI
	 6cbHaPgrgcJyz/HmsdbZKfkGww1Dk61fObYlVCXFgRHoFdxb3/rPY7Lscrsf7mV/lfo0u
	 B+y1XEZzHqTuxWGklRF+xPbAXFASO3B0C9yEAK51lI5avznF5dbt1p3phxg+bw8vPPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=JjcfiiCl;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 535FE606A684
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 13:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 535FE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=JjcfiiCl
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so8294835e9.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 05:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797343036; x=1797947836; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DT+qD6oxU62ZR2xXN6gp1qYTphGtX22GnTvPdz1QspU=;
        b=JjcfiiCl4DBFVKVHJteqPoe0eOSDrxMIRY3K8hy9EOAxa14YE2DczJgrP2g+O2eOhX
         HemsUTi3qxjR+xdWjoS3SVu9LNr+R2nwarOeEyMHmIzIRRreVFUqmOjPYPlVdrm9V881
         X7PpuYNCCcpy4KuRlgK+79dSjHNakORXXBTbmzKcZWHodfNKUiypFoC8bNIL045GQ+Md
         BaPaHQx7Fkm19h72ZAY/3SQNVfg70ZHXp/MS2fQuhjkxNN8lVP1gT+kXWm4OoMHbQhCB
         VfIGGn3gXdq2X8td23F1qVGJIeq8kKPmMSrmu3All13sZBSkEGepzjSmeSVSDRZG2qIR
         yoJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343036; x=1797947836;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DT+qD6oxU62ZR2xXN6gp1qYTphGtX22GnTvPdz1QspU=;
        b=XpKDM3OLHIe25xn1PCGUyJA7WGW66wmopbhn4poWWJZJQqegfggmA75ukBepHoECRc
         8R8CNL7V/MGS+FupXPrwC4y75osvpt5zK9b0Vjlk7up9vTDyXnO7AshjNtAhm5a68GCH
         brtmeCgojZvSi5MCzU8IWdEYB3KkjvDbDb/D2mV+f+A1mYV6ZNLoLv0beDMxLiW2kKWX
         3yydYn68OkzkSxyixhFf59Wx5WSVu7syARVH6ZJhFVwbx+oxPms6BHy00+hykGO2iKyQ
         9hVAIH+8FsQ8SU7g2tlBLvQWOiSD3ZStjrMnZb5SSFbSxOCuEETqOsLmAc26021ScAs7
         qKIg==
X-Forwarded-Encrypted: i=1; AL+hErGUxW7Ys19RMpj5BJBLrrZeetcG3aIBtUQIq7dR7u8EkM0Wm99sk7yS/+AE/7zJdqY1R5NCeRws5c84@vger.kernel.org
X-Gm-Message-State: AB4q+uFsb19NBP043x6jfCDqsGwvaMrFfVW7T++vvPltU5EACnlqElmU
	bWe7fUXebb+jYA1hqLuLk6V2LQJgaogY/FiFUO9MIwaPM/nCJXQtAb+0kbeZ4r4Bkw==
X-Gm-Gg: AZFdTZeG5fF0AMPj5JEOZeTD2iu3O5t6lJ/6cbUK6bslquwubziTZliCX+TwbbSUY0I
	p0rEPNlDXyIgCpQewKIn6shuYyW+g8KqlpQ3eqFvhqoiqURB8HznMoTIG+V4a+zWP62zxYxJIAS
	5aSLTqh7YIJfRlu/zeH82XCv7zhP2L3wQ+C4gEBjZjHuwULCTQF/mthYl2swIffexOSfimXlxPe
	RZnkZUoPZfZRBGchmEX9bZ25NsQLzIpmQyWcQri/8baCzD8tfPBCXj4oj50i5poy1HNYRq3rjhq
	peOqp55NW/ThRTNqEKLC7El33tfCAhEnbnV3bpXxw0KgVkk5eQonnm21bXJZduQVkWkfbbxNoRx
	Cbi8WKF4pc5XFXYu3HGJZvQyplTfbk3mKTD9lBX3WB7P8ViJJLGrhHQfRH7IIkkfThFrgGSQLvG
	wvLhjFdH6mK3evpe1+K351mExIRGXF/lBahneSAEi2gUK99BZ76qtBde3eQlvsDRayH3XgI1x3u
	eqmqNn2KSIsa7Z2PFVY8YZNOGiYHkyT9bHqVtXCd3Tvef8kveyQog4zKtrIsIny3/A+rx/KAyN+
	B31seDzyLfauF80ZXvvEeRr8sHtBQtkAt5BgXuL7WOpgGbhXlBcT6RQsJw==
X-Received: by 2002:a05:600c:a46:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd834864cdmr111465875e9.29.1797343035855;
        Tue, 15 Dec 2026 05:57:15 -0800 (PST)
Received: from [127.0.0.2] ([188.111.3.154])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm69309285e9.2.2026.12.15.05.57.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:57:15 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Tue, 15 Dec 2026 14:56:08 +0100
Subject: [PATCH net-next v3 5/5] MAINTAINERS: Add HPE GXP UMAC entry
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
Message-Id: <20261215-umac-v3-5-8197af91cffb@9elements.com>
References: <20261215-umac-v3-0-8197af91cffb@9elements.com>
In-Reply-To: <20261215-umac-v3-0-8197af91cffb@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Heiner Kallweit <hkallweit1@gmail.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=860;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=MNbD0XF20lzvtk9lTA/WVONPqwIrnVcmdwP3Wjevj3s=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrIUcWg2VrwzGZTOfLEeenBewdsJDx6Ao2PMFmA
 JFMTK5paWiJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCayFHFgAKCRBimpLMgN6T
 y0PyD/sFgC2UBYsdNwJnBmM96la++kfTXoRzvs07KgJaCGNbVQcZRFhBCGkBGOgPcwdESCWz0zh
 I/nBkTPiYv5n3lLFL74gQrrZ4I1D5fSo84FkxhXNLbBiSxfGt4iy2aBCspakz7jdOaZxn2thsUP
 WS7UOP+y42V9gQYOvVoHjkxhk2CUqmBP5m5a8lW0dk/x0Xanx+PrWMGMcrsTSmtE2LoD4NmaWvt
 fZHqqyvTiqsAvmBP9+ynIyF9J95uG4ACxm9d3aB1+IeM+ad9PSi28lllemrTj9xeO3P1Qyle9NY
 TSBTw7Pga1yCtwHnmjjJ53guZ9ato+9iOqa9/BZGdEt1N1AtYmLhoHE7QFI/kpsjd4v1e6J2U8K
 uhhqCt/Lf+JWDQzYTsNFxne9AP0XI9iFxkFCSwocm56IlbT2chpTtPSidHnIUnxbLSq1DQl56Wp
 T6mdeTpyDjnCBo2vCUDp6o579VqoxmGCIqBbQiaNqjNHdZGWdtC3bIDGg6edWoa7PbwG2OAk9Vt
 1odpa9nv0c6cShSJ8FobDQWUBZ0ii2y7oAcQrqstf9H8x1IPBptDbiXPKFdYNNhOoPy8p247oJh
 oyiRd7QVpkjFtNArGjaK54+wmjBq88TpazPiqHL/im7DuLm7SRMjWM5ZMhJpQ182y3KmjR8rsX6
 I6p1LAXFlSbOJDQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Create a section for HPE GXP UMAC.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 MAINTAINERS | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0675dbf094ac..d0dceeccb91e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -12281,6 +12281,15 @@ S:	Maintained
 F:	Documentation/hwmon/hp-wmi-sensors.rst
 F:	drivers/hwmon/hp-wmi-sensors.c
 
+HPE GXP UMAC DRIVER
+M:	Michal Gorlas <michal.gorlas@9elements.com>
+M:	Marcello Sylvester Bauer <marcello.bauer@9elements.com>
+L:	netdev@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/net/hpe,gxp-umac.yaml
+F:	Documentation/devicetree/bindings/reset/hpe,gxp-reset.yaml
+F:	drivers/net/ethernet/hpe/
+
 HPET:	High Precision Event Timers driver
 M:	Clemens Ladisch <clemens@ladisch.de>
 S:	Maintained

-- 
2.56.0

