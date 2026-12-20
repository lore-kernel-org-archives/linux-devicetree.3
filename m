Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775163;
	b=tqgPCaruXE5rkStyGxck0n8l+gGkrjGQLrxVTI7+1Xodc6gBiu8LYbxagguFX2pmIYvv
	 53vezpyH4eRMnlVs1TwxBUi0EV/doz3zD270b/m1Pq7wbsuvDt+57okGMe+V75CyK7dgs
	 //pVg0R4f8kxi16dtAcgrpHdqWT9bXynqGdtsyhJuM4O22GNZo1MrPK8rkLQY+wFr+IdM
	 wAehgC7n035a5xeFmeXxUjnS0V4wKYo4GMo7gtQAeYDqDE4XWG5u7bJTyMBJbBYWAtwgB
	 iwrFolzAxxS8mY7BRqYPTsyHbewZ8PGMlA7JvcgKhqqySK9DxnU3+gwjMLpieQgLfoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2SkQma/R4NjbjroQpmfxqZ/kqyLOLEiyCbNtDnWRt0Q=;
	b=YTfkER56ZqUHHmaOxmtr+/YH3Qn4L/8kPT5G3wgQAjkIjy/oX8sqPyPmdthSMavkGxyT
	 6v3OTHB8UBR06PyREBU5v167H+dsghY5KAUqofTmtshiYXGweaOWQxJrfsQvGm96glL6p
	 NZehek0z4LmaQ/pV55Zcw4/TV0Ze+vZq+Le+LwA1pewZB9GuUanQYyFvxq9bhcUScw3oP
	 Q+zInK7VtGtdMLz6UR4LugglJaR7RhznT7xqJOeWOyG+rmWybJe2Kiv/MfLlSzIJFfRT4
	 U27WBVG7JHiSRcpvgVSMowessTK8ZzCYXGKJVe4jWlkz1iLXTOOZcWOVY2JLTgr4P3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R914sMYh;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BABC606A31A
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 13:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BABC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R914sMYh
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c3a13bd8d7so2274916e87.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 05:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797775161; x=1798379961; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2SkQma/R4NjbjroQpmfxqZ/kqyLOLEiyCbNtDnWRt0Q=;
        b=R914sMYhJl8HOD9VDiiS8RQFLYrQ8S9VygZRF39+hScL+3E+8WuC1sY1/DTxz1mnX3
         OKlgDdaUZUIDKcIytOdYfYY2sNUVtL2q2/5pTRSRb5wXIblciSWdK7FtyLI4vvCbdyb9
         AP7P074AUL1vOhJOhlMrxSQAbF/BoYdD+tw4nOwp5cwQtmPx6TuNnVetBM2TFB3pBvNh
         gDO3ePwV1yHvzepW0LyLnchTbsHcZJH43VGc+RLaSCU91njzcjZxvewuSyJvFkV4PRIS
         fPO0PPbnI3SBjJ8nbSWrI8TG1W9sWnyVUkW+PANAFnPQ/wVKCzaOalZtwf9uS6yB9n+q
         5pWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775161; x=1798379961;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2SkQma/R4NjbjroQpmfxqZ/kqyLOLEiyCbNtDnWRt0Q=;
        b=Q9SPrmsA5WEZ+yq6KkfWhhlk+jC3+Te0MTdIlQfXqmDLIW4y2ilCMiH+N7G7+oJKKU
         agfIBfWMY9vnOeAy4YwVhd5/FuvVM7xNXDbsFQWKnFcixfzAwWcOGkRs3wiad1mcX1o1
         HjqGf0usUNSviRO/A5WmJSsqjy1oj2+KxYflhLKluvDY1w7ChXWGgjFN/F/7ipbE32Kh
         Ovd6wk1yvS6fLC617oYhGNr0TXWOsImB4TgA3SDnTH/p+dUHQ1/9utP3CvSLw34xJ08r
         Cc1aX5oSYeF07HkN8549a2STf6Pqw1A/CMOq087Rjv7wnPe5sEQ/Xo9owozoCaPspTJ5
         4C0g==
X-Forwarded-Encrypted: i=1; AL+hErGCFE+Sjvwpr9F/prR/AahfpDQ6jD8tDU+iTsyMjPJCnV3OyDS8vO/raVl/pnNk1rrYpNLRTjX/Wouf@vger.kernel.org
X-Gm-Message-State: AB4q+uEB8kfpoUU8F9xVJ3xq3AZaG8gKYvbf5KFbzaFMR8LOgUQYjRVw
	pp23goR38N8TXUi1JS+a/fjCSZWr8Iia5FktQBOlor0MzLjxD5XB47uH
X-Gm-Gg: AZFdTZdOygRQQNkivboLLs6V+oaBW3RGJMlWTP/vZp3cozUJVLXEiDe22Y0R3ahwGOv
	SZr3w3P36tXVEDw3shnbUF50wzqf8NqKJd+OxP5N8ZNwNzZbcgForg7VDCTDVDTlxBxp9I6045h
	q8rPyG4wDM29C6B5hPzjlp7dSxWbCMrdhuqYCjaPBd8uJ6QflpwNeY1bDdjpxeC+hyZV06FVF8a
	icNloFe13O8a6GiYdpl2NTXzDL7aD5BPrQuF8jL/tjV7rGWLtn56gaL2j/fMdY94e3sS8VVB1G/
	Qkxy2gGjQyERrOfthNRwikoB5mzawMXHW90a961zk+5qJXEUG+TAFSRHVa05W6olov81+gx48Rn
	75v2A6m16cnfubmGzOiynDf4GPu797QOayDA/hlUt1kiRuJRRf0bSCxKj6B7efLLakuXQV31tAM
	ULBGSavfVZEynaE+IQBFWuYXAvEQGCcxaqQwDic7dvWz6stciHSvKFyCRsy0VwDd32rwZpBshVB
	Jjjb7mpR8UdVAYsT79Ue1HqE+t08JXFZqpRlDOjREE9aEc11eV49ZKc8vIOnEiHz2EcxcUjiPkU
	DigVurVpzFOX8MiS6cOGEvWXcfuFuv+DX6vKYJCVLZ3Xz545V55vctMQNjmK1QV59wmFnQ6fkKZ
	fhLEl7/r/Xw==
X-Received: by 2002:a05:6512:3d87:b0:5c3:9936:bad1 with SMTP id 2adb3069b0e04-5c580a43394mr1176216e87.42.1797775161069;
        Sun, 20 Dec 2026 05:59:21 -0800 (PST)
Received: from CIDTD-L-P-1505.lan ([31.41.93.217])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c03f7170b8sm1910701fa.38.2026.12.20.05.59.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:59:19 -0800 (PST)
From: Artem Martus <artemmartus2012@gmail.com>
To: Andre Przywara <andre.przywara@arm.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Phil Elwell <phil@raspberrypi.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Andrea della Porta <andrea.porta@suse.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Peter Waller <Peter.Waller@arm.com>
Subject: Re: [PATCH 0/7] arm64: dts: broadcom: reorganise the bcm2712 dts
Date: Sun, 20 Dec 2026 15:59:16 +0200
Message-ID: <20261220135916.13518-1-artemmartus2012@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <228b6779-9262-4b73-9864-d887da78fd0e@arm.com>
References: <20261209153639.727669-1-pbrobinson@gmail.com> <20261214102017.132957-1-artemmartus2012@gmail.com> <20261214104358.138226-1-artemmartus2012@gmail.com> <228b6779-9262-4b73-9864-d887da78fd0e@arm.com>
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

Hi Andre,

On Thu, 17 Dec 2026 12:57:49 +0100, Andre Przywara wrote:
> I don't know what os_check is about, but changing the fallback
> compatible sounds like an ABI break to me. Apparently it worked with the
> old string before, so why do we need a new one?

Until Gregor's series [1], the D0 Pi 5 dtb used "raspberrypi,5-model-b",
"brcm,bcm2712" from its include. That series gave it its own board and
SoC compatibles without a fallback, because booting with the wrong dtb
crashes, and Krzysztof pointed out that the D0 is a different SoC [2].

One data point for using both: on my CM5 (D0), "brcm,bcm2712-d0",
"brcm,bcm2712" boots with the stock firmware's os_check enabled. In
next-20261211 the only kernel code that matches "brcm,bcm2712" but not
"brcm,bcm2712-d0" is the broken EL2 virtual timer workaround in
arm_arch_timer.c, which bcm2712.dtsi doesn't reach.

For the CM5 I'll follow whatever is decided for the other D0 boards.

[1] https://lore.kernel.org/r/20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de
[2] https://lore.kernel.org/r/20260810-versatile-hissing-koel-7fd6e8@quoll

Best regards,
Artem
