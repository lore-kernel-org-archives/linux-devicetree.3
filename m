Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243623;
	b=siqGjQvrdzRWM1d7h5FvyPuahXhNy4MhpA3b1J5Ga0PtYGy/QHGGM1e2+9+YUNsDvs/7
	 /tDcRGL2D8taAZ81N51QdePUpPeooNZ4PTEUjctEdA3Irv/2tmnlgYlhLU7YVOL8oCfgu
	 hQvKhBoVjSzRY6VV3besVY2kR221XZubX/9KLumKG4CT//LEpsqt2d5prFjenxkihNQEN
	 W/syV+MLEvvgbhSdgwBhvk1zXD0zENVCL5yVWryOgiqgOL5bemUdmKSpNhe+uTEzBfLer
	 t6gtASq5k1o/iqeQsojNqUpQryOyoUa9Zsq/piiZfumLwV78S4FMqajviJtY9QZUp1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243623;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=sj93e03aKXPDmLUmhFOAEUHwEBghn/MwTgfqSKTEGuk=;
	b=o/jVOV0Q8qJM+8biGH8IRS2MugSdgoc1kriuXqK79WtXC89VflMj3oma7fMB60SbvDX9
	 TRUM5u2F7H45khj90+4yDt45iz5uU+ZNmtQ8qVcX1s6I0ZdGwFpshSxrIoqOoD/wBLv6g
	 hm4YEDa79E9ORipmPoZE7dsbikpGpEMuwQIeOfVT61dESTvLiijrDbqxXg8FCVgLJKWpb
	 JZgMbVC9acN2AcWUZKNQkfRrA06lCTYaHkY3YE8h42vRVkAYRnmKN3NWjhIkjxlfMjUK/
	 QBZHYwpr7WXoeOtN2hrpAYPSD7E3Fy+0aKuYqceJDaewtwGw/IFjy8mD3O/4XiYmTZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmG8q48p;
	arc=none smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD382606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD382606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmG8q48p
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3b24a1eafso2209542e87.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243621; x=1797848421; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sj93e03aKXPDmLUmhFOAEUHwEBghn/MwTgfqSKTEGuk=;
        b=PmG8q48pQyrUhmjd0T3KbfA87M5B1G2elsv5B5n73OYR3vdWLmQM5SeKQV3KjXa8RN
         mT/IN5St+hxieTzLOTUdU1H160CROYcp1FUq4fO/ItxuD7RKaGCaSpZNEjKd4mJu104w
         IULLqhxaaCGcGOo3j2AMw9U1KbxRCF38KAlV8bHuvkb1Nm7UstPsw6lqdsCImGf0/v/i
         oed3IfIUvDRiTayWH7zmDEXWduMSpYg5hUM9z8ojkKKb2sPBQ1OPF4E1PpG5GzwrC/Ym
         I4fUYuOdzBrfBQhBSz3+QIvpNWuyat6gmrQaIeVKjNCirZpZnNB3tb6khK+6npLqb/bz
         ZGRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243621; x=1797848421;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sj93e03aKXPDmLUmhFOAEUHwEBghn/MwTgfqSKTEGuk=;
        b=CSoU3YOz6BdQ4ds8bZtV5Nq2YT1jJ3e3zaf5nKtsx2Gv53jVI7BvvvI38X7D6o7L0/
         28XEBPsWzIf8PBhIe4R3zxuOR46bZobrTOnd/b3vSilrJCYObRpJbzvH8O3tl42RsGkd
         dk1G7MJfKDQaOHnJA6MXZowvSIRo2mvJWsRn0wiIxLWhJZ0sbv/w6txOOGtNuoKreKCC
         0nGIMUJR3LQ/TXz/Dj+WbB3kAvhsZYhsK2/OLktgCmcRvmyIrrELf4tzTEeXEwVHZKI5
         2WvHQ4Mnw61b3MIi3JeKAyWIqDbLZHPXMEsWjMUk7wGw8oWc8rmjqLjQUJlsOUpCb8cQ
         5jHw==
X-Forwarded-Encrypted: i=1; AL+hErGhoTBwpGHVFj5arWszE/NtuJVBFKtYnO0US5UwDIcBGJnyVDahluP+aVW/7q4ttw8E+OvweNwQR5iw@vger.kernel.org
X-Gm-Message-State: AB4q+uHPZuy+aM8JnF8V7owFWQaZlJLVx7x6+hNMiyafHS+MKf5JXk2U
	76qT7YpGTgPx3DRBbjHeNR/4HzF83n53xtD+Z2t+2IwxJIaSSdtjiXbI
X-Gm-Gg: AZFdTZeulFL0y+wmOJIwThITew4UBAruLv8Ki7Da9WWrglhDHourhqkgh/AwJKNjgth
	/I/cwfHM5EILRhxxqONwLN8PjN1QPSmtYUG8qaXofdrjrenS0nMfX3gC2jslIy+6iU6NGGd5R9U
	Gp+/FakfS/zqDRTf2X3FtJJW26AdJIFYSW6u7IfA5o9bQi+MzF/XFFhgzmfQQYaKMqxb01oNOuP
	fGC6kAR8XhycEltqLUxI+/Hjmmgwpm5dJM6DOPeL+VKwxTYokqZQm/VYxPY0UB+txZQuahWER9t
	OzknH1R96zsZRTM/QRybI4E+pSrUt1hpRxPUO6E1kz0Da2Q3CVBE51ijDMWNxktSDn1dhWqRdm7
	8qrx090E+BT0iQw5Jh14r6lqsGxDsNXtMmx74n5UT9+vbGQuX7rTjUHZPDEignOf+CAdnl2JCTs
	tuGHCqHXJt/UwAOO4lGYzA0/q0qC4JRyN2ufblWbiiyp5Qx/biqDEUDxo8k+KiEtzJcqEgdda/B
	XgU+o8TcRu0s9KIzCkXPjv+I7osd4DzptZPfyr0SKT2FPU6SprasiuvvZkBbhs6WBk9RTm83PD0
	PyiOcJ8h2AVLPX8vzRMvQV1cPRD2YcNov0rOplISraE=
X-Received: by 2002:a05:6512:1251:b0:5c3:90e1:12c4 with SMTP id 2adb3069b0e04-5c51897cf56mr1326437e87.50.1797243620589;
        Mon, 14 Dec 2026 02:20:20 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51aff13b8sm1197314e87.67.2026.12.14.02.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:20:20 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Peter Robinson <pbrobinson@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
Date: Mon, 14 Dec 2026 12:20:17 +0200
Message-ID: <20261214102017.132957-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209153639.727669-1-pbrobinson@gmail.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit

Hi Peter,

On Wed, 9 Dec 2026 15:36:20 +0000, Peter Robinson wrote:
> This series cleans this up to make adding the other devices more
> straight forward as it doesn't require overridding various settings.

Stefan asked me for initial mainline support for the Compute Module 5
[1], and I've built it on top of this series: a module dtsi that
includes bcm2712-rpi.dtsi, plus one carrier board file. With your
common dtsi the CM5 part stays small.

I tested it with next-20261211 on a CM5 (D0, 4 GB, eMMC) in a Waveshare
CM5-Nano-B carrier. It boots from the eMMC (8-bit DDR52), and PCIe, RP1
and Ethernet work: the link comes up and eth0 gets the firmware MAC
through the ethernet0 alias.

Two things I ran into:

- Patch 1 doesn't apply to next-20261211 because of d986569ba4df
  ("arm64: dts: broadcom: bcm2712: Add reboot modes to firmware node").
  I moved the mode-normal and mode-tryboot properties into
  bcm2712-rpi.dtsi. After that the D0 5B dtb is unchanged, and the C1
  one only gains the AON line names from patch 5.

- The stock firmware (bootloader 2025/11/27) didn't start the kernel
  with my CM5 dtb until I set os_check=0 in config.txt. I haven't
  checked whether the 5B and 500 dtbs are affected too.

I'll post the CM5 patches on top of your v2 once it's out, unless you'd
rather carry them in this series.

[1] https://lore.kernel.org/r/dc374caa-d62a-48f8-9ed8-2804965ff7e0@gmx.net

Best regards,
Artem
