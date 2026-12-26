Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313697;
	b=wkqUw9SbNuw0/P2MBA5bwFvieMs83sSLCe0YxIOTKWEH6DrnDyu9tHwOD5gTZgjzRFQc
	 cqJ9624uT+edMD+lqN5LEw7vq7+pMTsQcyBp9a6fZM86F6EydbtXiPDWCJ39NXKLEoJnb
	 NfFcGR+VXRczs/ZZ/9KKEveEvyIOWH1dvDOH80EBjP5E9gxfTYd6LGoLlo2OKaFOUBQGp
	 FvswnSJUMqbRdlqPHIyP5WlbemnHIpH1JQkewRqNLsf/r1D6/7B6PXfps28UutEGj7qXg
	 1HpyLtT48UKih5Hr1s2ridRjgcC1XdYLKaW94S7Z+RGZxC8V81nEdSRIUkkqLtEtFNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
	b=2hfQzCF1noQf+CGOU/BysEiGykGxzbKvzgYFAPJQaOU6EKcl9I/R+sdEVeH6UmkgZTXd
	 4RE/1MkHOj/WeQ0mNIYsD0LCDwXw8zM0q06AMB3HECKzKuRs8H4FjbWQ7q7LLU9peyMlY
	 3SA86xDMdvXgBVPN6QXZyfPIm6gh6D2MGrY0h/uZMqRXJk/pls3OnDQ8q0GOBkA7BVhMc
	 YNuDgbRT9trpXy2LiVMFPos0y3Ai3WeXQVPiAiU0HgOPPLWbeAro5Dw/XzDjaRrMV9EWc
	 DkcilCz0MiYaE5GPPMMqtAkcsd2DimKTCP7V3MSUMKigP9NgPRGi2UIF7P7oJ+Gvzxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fajul4ui;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E801606A321
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 19:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E801606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fajul4ui
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so29333715e9.0
        for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 11:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313696; x=1798918496; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
        b=Fajul4uiSoSeBuj9Vq2zml+NgMEqIFhiSgqi8vmGbtS9PaptFQVBp2XGuPEoG8orxT
         6mxjARuwpmk9h2iuKnxnOO8bsDf5CnbDaGTlZaud9kydfCjVDQHzuB8tIbA8/YRrLTCB
         boxz0eoIe9u0DrkHqRfGtVTUqyHmf7E59PK5hGkmrpTWzHo+WtxPx/VFO4OJyNBY08SP
         MqSWm6tlfUIES9WWYaZVBaI+uKkVIslLSbri0agNDBH1YaZ2/AbHYjdki4+Sy/pWxbg8
         361Fbw3VdvBsbLqGxGnKFzvPnIm2gGZVTIVDT3sc3MMj8dC7DqhvJYLmVICqhFENWAKw
         P1/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313696; x=1798918496;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
        b=WX0+8QQNMB8uO3/CpWh/KfWO4KU0tAtv2X4iHMi5KwqSgvui+O0lyQ0qNteDG9U/Wp
         2sHfsNipDBmC4syqJDYdqU2mfQwyXO+LQrCm5HlMdmcEer9LBfWH5Me9RoQ/azXcJj9M
         ALjKJkn8nRXNRZj+EUDexADsOgW+hrE5fgIv34TCeI3Io5hyIYXYD/iLH8wAqUTcaRr3
         YUu/jiLSSnfnfQd8GdUtPBnT2m/ZBHqzmx+rM1dTF2AlG9U0qlzIOPM04Y8Hw6ilF8M+
         nQu0mNzKuAYm80lD+ux8XzlzGzJgurfbd+AnkgUoNfo2KUAuHRJ+WjyVzb2TLswDcTf3
         eo7g==
X-Forwarded-Encrypted: i=1; AL+hErG5y35VsF2elpWuoBgo2GsUNEMv/VkTBtM88z5x8tQFWYjy9mQH/17PK1BoBFg6mMy48wpdRw9IKh4W@vger.kernel.org
X-Gm-Message-State: AB4q+uGQVCQgHy/VNmr2Wq8R44oGm0PfHiVOjWfg8ssKlY0EwS2O/T9n
	gv3I7v/6za4HT0Th3IKbmncsUUL4JAdKt0B7NhABfPg3AzudmidRa+fR
X-Gm-Gg: AZFdTZcPYucvG+YkMWjXbHWCzuYUpAQIVe5i1M71fDcAaGN/NSWV6MrVbHeFjXO9dNy
	IsEQn0AjDkv1Hfre5D2xThJpA6109s0SWqHI4ycbY2hLM6ZEaCH2EZprdf8KvlKu4f1196aPv3K
	gi1ItRrWP8hJdcJbGMjeWs7UYJ8jvMNr5tTaXDmAG1dTzU8E5yl0fv62OYObanoPWbfWNiXVEk1
	SoDuXGs3azp+CRKrM68dFfsMdOzNKjc/Lt25+8Vu+c7v6IvDjRUc4POrXQv/VOpJQmV3KxxPWh5
	4gn+axXU73hJOFuQnuVXT/aotCSjIVjZAzfEFuDmEE8sg8ZiTJ3aU0jgRUeOcV1TzL3CWX49l0u
	/bF6teGyvniVI9EzYPWxgBbdAhe0/m7H0fqml36wJV3ltKXE15b7buNToSf12tLato46yGErcnK
	mYANofcertzwmSKb0cVjh0khcXazDjfA0G3lN01C7pUNotso0nv/yhDleDl2UzxTOuAp7u7GFF6
	QIJ4Fd+AEdEgu0GtuDcTp5ieSM60hfuZygK+6DNXcwYIj8Vltqonh5zkof4aGjRRaBEDq+BGsIF
	Z7LlLuPi5dQZxm3CyqVi7QepgtMWLKmMs243r9VTWYStZXj/qCuCSZZ+CJX+m1efvdCRmmSYXAw
	e3CNHL+SvsvAlUHAm5eUdMBRiCG2sXHJ54s71fFfGrDNGXTi4XNl8ayuTmjvMx9WwkmpQYWbVeA
	g7dYvkalt9gc38ll4w0go5VoprlHC/qIC55RNxQ15EwBVOIza0U2mcY2ATCA==
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr256262875e9.35.1798313695313;
        Sat, 26 Dec 2026 11:34:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-b07e-9101-0540-8037-8ace-488e.310.pool.telefonica.de. [2a02:3100:b07e:9101:540:8037:8ace:488e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm537654155e9.15.2026.12.26.11.34.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 11:34:54 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	Eric Anholt <eric@anholt.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	Artem Martus <artemmartus2012@gmail.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Sat, 26 Dec 2026 20:34:44 +0100
Message-Id: <20261226193444.71138-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de> <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de> <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Stefan,

On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?
[...]
> I don't have access to a RPi 5 D0 board, could you please test if adding
> the "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

Both do on a Raspberry Pi 500+ (D0, revision 0x00e04190), which fails
the same way:

  "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0"                  no boot
  the same, with os_check=0 in config.txt                        boots
  "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0", "brcm,bcm2712"  boots

All three use bcm2712-d-rpi-5-b.dtb and the kernel from v7.4-rc3.
Mainline has no dtb for the Pi 500+ yet.

With os_check=0 alone, the RTC is missing on v7.4. The RTC is only
registered for "brcm,bcm2712".
Mainline fixed this in e5406ee19475, but linux-7.4.y does not have it yet.
With the fallback, the RTC works.

Thanks,
Karl
