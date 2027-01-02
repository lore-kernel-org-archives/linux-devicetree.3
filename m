Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895885;
	b=cmpf8iWHc0Ch5s4KBYu6011hvWxrR8mm2svkNh41UXR0erpE0ObKaNw2Z/meQr6dFm1r
	 wshiZ6EvfYabEwlbJ74w0uqfzYcwPXhMdAByCefsMH/jz6BU952yEj4l9XY3/jp3sVj8T
	 R7vkFSpmpAPMJeTKQZGDkMOdELnuZNamKDZUFv1aS9x0j96jHAuzK025qaKJwkmcUpat9
	 zmY0lQK7T5l2UC4OUBezKrMqrVSCkwImSoqlvUnC4+FGdpdR9C1vzBba8Ilz1oPv+oD57
	 vpVxxQUAbf4UFRzCpZM5DX7N5pLFc1OedhSbYW+4ILWmp5XbL8yINWTMW5jLo20exFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wjHYrWl7pXfPCGUUTH3rZ4UczlY7VNh91q4KTZrD+Sk=;
	b=QgEIMHmz5+FljbtO64E9pXZ+HLj1E1jVKMMTvVglr46pQExWu7L812CqA5t7WogBEsUa
	 Cdt7dUNCVTnOxD307qbrFEH+CgswyavZy8/4qp7rUFm95RJGULCMsy2wM0BoOG7j3Dqmz
	 niILQ19QQDOP8regPftKD34bWKq+h3onyWdqqE9rxJ7A74AkX5lf/uq/EhmI23SgErVlY
	 jBumZOu++HoU60BdYcij30Jv+WjXdRYKccUXhcZ21RVeAz3tfppSffLtCtDR2sBs5MFmk
	 /LPpyzf578dr6cSHIkLHoxEo9jPyoRVo2WH8qgDMZsxua/iMbpkP7kMj8DOwEHtjg4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUonPcfr;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F314606A31F
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F314606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uUonPcfr
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so11240268c88.0
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 05:18:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798895885; x=1799500685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wjHYrWl7pXfPCGUUTH3rZ4UczlY7VNh91q4KTZrD+Sk=;
        b=uUonPcfrTYePiV7GU8IsmZ0Kb15pU9Yx9Ib2bu8GsllZ3fMS74MjvDYFWAJ4qia6s6
         RFK1FPFH5np0+raAz5xukj2D4Hu6QQwXMU6spEoIhl48Ue4nTBaCtQ1OEQS86ziJsTZQ
         JgWURFOW8Uzwrd7kf3fMLr28v1GUw2or1NU8eZkBNEU0GSVwCTo58HG5TP3badG2BjJG
         0m3bri7AG/H1vW6UqTHEIsGQJX8JCwHSzDRNOHpyasDhHrSHs3AwJLdSvnfy4vrbVgQ8
         ROhmmQ5sGong5VIKkDKK8s2t0jP/0g3CJJC1jna9J+mQfwbbNgolvGk4BTfuDYjlBcxJ
         g7iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798895885; x=1799500685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wjHYrWl7pXfPCGUUTH3rZ4UczlY7VNh91q4KTZrD+Sk=;
        b=ZXXAuBppuLcct68E4ya0KXG4SW4CRSWME9fmDS946EoacWsauC7zHCQdBLDsp76ZGW
         0g5moGn6d+tjvMJx8278PWZJQ3/cALOAhga3lpztH2+kHEfz+iIoxdqSM5mLemVObymf
         MwP1MNZhoWBS7Ac0WSP4Ej+YPayZU1QQm8oH9nGYm8dDtTxQEJO+IsviA7XRwwoiKTNd
         UOQp1WtLkKXrf0lHAwhSdaBfG26Bp3incA0rHMcDkRX9F3Gv8szMhannUEhReoy2mOWh
         PUl0YvFQ/10UT8r9dT/n/cQdZ3oaG4ZVTH4nDHtp/57cCWPdgakVR5YQm8j2lObsMhEQ
         QvQQ==
X-Forwarded-Encrypted: i=1; AL+hErH+GTE1hkV2yZ0/fdlHzp8Mz/ff/gWkVN6QJnWJvkTueBPY6oVbz4lZZX08FspDNVwfG5kBtqToMYsP@vger.kernel.org
X-Gm-Message-State: AB4q+uFjm1htxFSF+mA/eXfNLnMmgrsaPBptBHlhn303EINLSAUTqiGU
	Oc5Hl5hIWooE04q/n/euglBvLKm/Lj9D7si9nHVj5IoeV7SdH6Thv7+M
X-Gm-Gg: AZFdTZejq1fH96zfVKiplYiI5MGVAMNKFLfspo7Nlcl2tsUl70CdP/6Bf4BfUI0rHon
	fQCOJv6S5GtoNDoBm3Ea2tB88TwiHemKc5i+vvfOaslEQ3Q+9PpVairrltcPA0AXKHkcU2ASNmC
	aUCKyVlY1Vg+a/nD3BUk9xctrV4B3q8+5daF1yrnONtMD7k4wsS5gqh5D+TGYm3eQkbLzReqU+s
	2ywLLGB76lZjr007y3aOPJFDOQ2zRahtm3CUiuVSI4eSJcJvvhfvgyD3Bdmee33AyG5ShQjWTyx
	zjvI7kDbAtKea5nlqQOfkGlVG67Cj6xVVTx/t3mbpvkxAu2eiBGgv6T/GfSVazj45UOmy+frl2i
	mfSA4U9gWO4CsfEybUXDJp48SdjTthGq3l5e6q3NcPvBRbAynmVYSB0eMV/6On+G0LFTEUEbM2J
	ai2INsuOKzxFzk0rC1GWrVD7vPN8U96tfLVW6v5i+waOOvqZV9VbuHecIpePYv1DjcQyqVtzatN
	XSodUHreGQ6Foa87xULifMGnUlFPnUcVhOh0WiFFw7AkuE4gQ4jAPPSQ0dsWgtQhyttrAwnGKpb
	r9HF0Za1xCOM64S7XrX/nVoMRUATelbNcMQaa3CKX6lJkj09N5WhUG8eX+Pw2xhPNzIVc99i/PN
	NaQyYG9aqa7wlpeG0
X-Received: by 2002:a05:7022:785:b0:1ba:a4:a0a8 with SMTP id a92af1059eb24-1c9b7bc7f14mr59808221c88.27.1798895884462;
        Sat, 02 Jan 2027 05:18:04 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm139453099c88.8.2027.01.02.05.18.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:18:04 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Sebastian Reichel <sre@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vincent Cloutier <vincent.cloutier@icloud.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] power: supply: bq25890: add the Silergy SY6975
Date: Sat,  2 Jan 2027 18:47:55 +0530
Message-ID: <20270102131748.ced79cbb9093a02e@lapis-mainline>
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

The SY6975 is a single-cell charger with the register map of the BQ25890.
It reports part number 1, so the driver refuses to probe it.

The SY6970 seems to report 1 as well (ESPHome's driver for it checks for
that), so REG14 does not tell the two apart. I only have the SY6975, and
an SY6970 would show up as SY6975 with this. If you would rather have ID 1
accepted only with the silergy,sy6975 compatible, I can change that.

I tested on a PamirAI Lapis One (RK3576) with next-20261229. Without these
patches the probe fails with "Unknown chip ID 1". With them it succeeds,
and the status, the charge and input limits and the ADC values of the
driver match the registers of the chip. The battery voltage is within 6 mV
of what the fuel gauge next to it measures. The input current limit can be
set, and the input can be turned off and on with the HiZ bit.

D+ and D- of the charger are not connected on this board, so the input type
detection is not tested. Boost mode is not tested either, the OTG pin is
not connected.

Utsav Balar (2):
  dt-bindings: power: supply: bq25890: Add Silergy SY6975
  power: supply: bq25890: Add support for Silergy SY6975

 .../devicetree/bindings/power/supply/bq25890.yaml     |  1 +
 drivers/power/supply/bq25890_charger.c                | 11 ++++++++++-
 2 files changed, 11 insertions(+), 1 deletion(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

