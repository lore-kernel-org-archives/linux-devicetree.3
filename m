Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938935;
	b=C+02m1Y0YElCia3MN54rj6X9jPUf7Icl3vdTvBLiOm0cvEHN3OC5OfF4VXIMJBxbA5jn
	 OXAhpZWwJ4W747T1fe9xNdrmzINHa5161w6uR5N0+7fT1R52zJToyuhyGfMzTBeQ2mEdR
	 RgLr9ymBSPcb8cDnbdAdHuaN+aHMvhPuIz+thti3RPMxT9iQNwq+sRK823E1wMv9xwdM/
	 wzDel4PSprjrr1W2jWlNMGy3dN0dhwXsk2yE4SEzQEu+S6ohqmZOhIk+f5n5Kt6fLAtND
	 PmtJSnTYRsMxmMk1iBrWmh2VbrEKIg7zOHJRE7rzYnCoBxdnZ6tRDL9pErO4+PNeO2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
	b=RCPcF32cg1q5qnJqfNbKASAD4ee6qyhip5403EqGwgxNVQM434zuW6qs6GtvLgnZu7oF
	 l2/S9xm7PWPsT4CzXK32gMAF4byxFt4xxeicUj9HLUkTYREMAJcv69bFUaPSgp/YbcRIR
	 Xi1qe0GXg3Tf2fBwPVUZ/dE0t2C5oPoTPL0LvZLfusg+baZtkFTKMBstfMd14j0sVntdf
	 GvYbn7xuwtY0enKpDkkAfa2WCjb6SuoSlvUd1p9yCRL1ZCzFul11zDyDAKpwENzpI7Ggw
	 PzEbX/q08iiVVmG1AUPaH/LHw0rfUECON/ozPWJAQ2IhMkm7dXgh3lci7mQRIBwKrlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS3NyZC;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5831606A336
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 11:28:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5831606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wvS3NyZC
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so356286f8f.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 03:28:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938933; x=1798543733; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
        b=wvS3NyZCDL5RFd6yiF3Y5yhTaRUCNU1/EeW6rg+r263F1fVS6SwGgVk60A/82KUn09
         Sg4mmJ7Kp1vAqqrJOZ7+s7xkxVeNmX/RuDzbUDu52Bd2RoaPjx8IV9YaIvGaxvOlFcPj
         4fIhxbwVhpG5XZknZLgpv3GQGg5fIl4eyayuXRNuvb3P6CTRQ6LAtOUG0JOCKZGo9z1S
         qjJK6k2qC+2eJv0/6giUDF6/0+6jbj46BOGUjv2jd1O/+QaeDovTIniccIZ8OH7wpOli
         vwmM4r5HhULqe0PtRwOlGiHEXbcwA0NcDCXO3rm4M8APuYpjnGL4RcPgu0pNdhpFadJR
         CEOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938933; x=1798543733;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BJouKk2O9Y+Ao7xT1wGDzStET+w9jhtu2vLDO2xZCek=;
        b=jFnt7HTFRXVoo5rM3F3YzBhCO/yDjVooF9BAORwTuZbxEqflYeMQqBTELr0bHnX2j0
         uvb7U6B/i1WJoXJTWtQ1ENjsy+KWaHeLuOZU4UNepLbfhvbmkgkeg6WwAxjUBL9mEvSy
         Eoch7mYvWPEsauRYB8ety6gXoA6PiWO2S9pyiyp1lMtXUJK7tMbUXIGs97pH7ZLguggv
         rto2RZi5AvHsA88wNNoUrTwu17/ZhS4xpyuHs6kB5zdqq+5DDtpmQxscOwLvbdCtCn7v
         arrl4Cefbnq2kRVbWOixsCtyNH2osKkqwPmQmrLZuVxfI6zvgnQ/pfch3S7nNeqqjh27
         2Prg==
X-Forwarded-Encrypted: i=1; AL+hErE+3XGXKZm7/rq3reXALUcXs/RsCDUsnY0UTpvFBWwcF9AsqlRrwF8G7R3K+he+eVd7btcyK6FVtp3l@vger.kernel.org
X-Gm-Message-State: AB4q+uEcCws5ykW2Sq0Xr75/6jFi6RLNhjuw/z11VncHTZJKnXtlrGGc
	ebmxnzqBCgZF9H/rHRR1bI4ErJkbyvZZ4VpgHCvLFl7fEt5XTvyJmNJ2
X-Gm-Gg: AZFdTZcQo8fBdECRnN7y2FXSUtktKJDC5VM/J4ZNlo8Im2iy1hp+lVJEpnVgomjQZyT
	BTq+6oYRFvwb9YRMhgd/cghHIKk1EsTL/upPVX/bM8AU6zwXUzQIy5D6SB0K6jXXz/ThEqq7Hi8
	wMLtZZ5mt8XQvCMkhv0egnhA1Ms0tqs71cJq0U4vdAu1kL4ytmjvmjgHDZD8djk2PlHxymagXoe
	ZwKivKCMTBG6bxuZvj5EHM4xvUWz6FKY6/W+NJ+DWTGKI45q//m+x/jRKJO3qSC6ZELiWpD+rfA
	9bsJYvA8Zd8vJZGttr3Cxwx1Ho6CpnnAmbA086gCkM4HKAeRG/PMHhp6XpCe1pT5YtghejPTu2v
	jgFEyVQPs5s6+5eqHcONxyv9CwoUzmBH+iepdWlukGDuIjhewyyBfJ/v1O70uIi1g3T1tZYU8oB
	zw56o6mYkFe3/vlnm0qPAITfHnt8suv60+3MWjbIn5f9WvPcyV+itHLKomD5zjc7zYBPjUXo73e
	EzgKjTqx0qQGdRAhrHR+lei3lIRZnMmzJmPhVPdZwCkp0Wvd2/hUXr6VFKdIW+dJV0KjR5K41fT
	xOTzOYilYmH+c/+BmhehTz9q2mbtbOLLt1/8b8pRaCYSGF9qWWuOX6zBH0/XZOQKGvRbHukG/9/
	js734vFz1NyiDZ58hcqxnMaAFmBsVRfdPZ0A=
X-Received: by 2002:adf:e00c:0:10b0:4a6:4f35:336b with SMTP id ffacd0b85a97d-4effb7b5564mr2328570f8f.5.1797938932819;
        Tue, 22 Dec 2026 03:28:52 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:7ddb:5f94:bbb8:c0d2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm23625352f8f.29.2026.12.22.03.28.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:28:52 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Subject: [PATCH 0/6] Add xSPI support for Renesas RZ/G3L
Date: Tue, 22 Dec 2026 11:28:50 +0000
Message-Id: <20261222-xspi_rzg3l-v1-0-0dce0df2eb7d@bp.renesas.com>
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
X-B4-Tracking: v=1; b=H4sIAPJeKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3Yrigsz4oqp04xzdNEOTVMNUoyTDVHMDJaCGgqLUtMwKsGHRsbW
 1APdNtmBcAAAA
To: Krzysztof Kozlowski <krzk@kernel.org>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-gpio@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797938932; l=1496;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=JcUdOX59YWvWqodxCR7FQ1IY3dd32gh98M2MSy60BYo=;
 b=GfUZeYwrP1JMkNGRnjL8rwjzpQW6BC74CRFvY9itPFeX1tP+dTzSv9nYgWYKtutbVcGqhJBa6
 F30uuGPypAZDPEFnMOjpjj11V7o0pIuDJ5F5YER4Q7xaadww+6USA5A
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

Hi All,

This series adds support for the xSPI controller on the Renesas RZ/G3L
SoC and enables the SPI NOR flash on the RZ/G3L SMARC SoM.

The xSPI IP is the same as on RZ/G3E, apart from its interrupts being
level-triggered, so RZ/G3E is used as the fallback compatible and no
memory driver change is needed. Clock and pin control support is
specific to RZ/G3L: the xSPI pins have their own I/O voltage (XSPI_POC)
and output enable (XSPI_OEN) registers.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
Biju Das (6):
      dt-bindings: memory: renesas,rzg3e-xspi: Document RZ/G3L support
      clk: renesas: r9a08g046: Add XSPI clocks and resets
      pinctrl: renesas: rzg2l: Add XSPI POC support for RZ/G3L
      pinctrl: renesas: rzg2l: Add XSPI output enable control for RZ/G3L
      arm64: dts: renesas: r9a08g046: Add XSPI node
      arm64: dts: renesas: rzg3l-smarc-som: Enable XSPI flash

 .../memory-controllers/renesas,rzg3e-xspi.yaml     |  87 ++++++-----
 arch/arm64/boot/dts/renesas/r9a08g046.dtsi         |  22 +++
 arch/arm64/boot/dts/renesas/rzg3l-smarc-som.dtsi   |  50 +++++++
 drivers/clk/renesas/r9a08g046-cpg.c                |  39 +++++
 drivers/pinctrl/renesas/pinctrl-rzg2l.c            | 164 ++++++++++++++++++++-
 5 files changed, 322 insertions(+), 40 deletions(-)
---
base-commit: bdbc0fc2b9e25ec827737a8a44bc2cc6091ee0fc
change-id: 20261222-xspi_rzg3l-f14e1e2b1e70

Best regards,
-- 
Biju Das <biju.das.jz@bp.renesas.com>

