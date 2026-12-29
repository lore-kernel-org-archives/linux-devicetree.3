Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572205;
	b=4qSC1Bl5bK4H9Sx9/IG3Yf8nhjvWKyJGQpzuL/A8Q8+AFju3roTdhE6SZ3dirtR3NvVY
	 JQv1Dnl6TUdCDel8fLQ2AhkjbRusDKIQ+7JvkfuNDxj0uyhCg5MXAZw5KZJZDw8spsiMn
	 fnIuj6GgjXcvPwOd+CjO2tKjIQ5EcKmZMPGzn+LtE+CqntKKUNS9DyEpSIqvfONFPqVoZ
	 HtcdvnyZTsDKCMGLSOFC2x3Mv3KqrwqRzfVlvcCDki6lQIyV9MGHvAODI0fnwM0ankL10
	 XHSxkWJWP5C+8QZEJfUVWFJZRvt90m5UPG3NeOGBhXfoVfoxGuap3QlQrt0Z0+A+lUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
	b=wcUKTH8NHOjVVoDPOBUkTMdzwZVmmVyXsF8hkzVZcI4h73loeB/x1Y5AxAHk9niCyMHu
	 bynKZMOZ6IC2gt9ZJW3XcaqMM1V+rMM6K5ieK3FU1AKcc9bVzY7Nb4pa6qbLiPEJjtoD5
	 ibrDUinwKjUDMZomFjz/WQiI5dmC1QLDfuQ5jUgviuvFRnIKyv5LeBv05EnijF4IOC8EM
	 D5yJkHgcY3QjeigCnxhW0g8HBveRg9wPIT8urxDKlBPz791OTUnwOIMA8dUHh31ubcyrO
	 qOsL9EBTKfpZf0Fuh1s2YJ1vii12eMCgid4boGqzljFIqAk0HnVjFIsNRBp4GDaUhgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDKmVOZM;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50FFA606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 19:23:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50FFA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rDKmVOZM
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso3804175eaf.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:23:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798572204; x=1799177004; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
        b=rDKmVOZMdoSAtZ2ZrKKEOzJiMI+RcI26nfi6iM5oYDDdI7Dku0tsb3oS77BdqeC7Tg
         OjHQZVdUxLIIxKyO7EHYQXASFEwChHqdXVVBri92QKK+ZKlFRdwiqQXw2Otn44HwKj3Q
         RTgJ+vpoV+090h9FseePF41P/r+cK74QRlA6SoFhGFimvpWTNLRaz/CMcM4+vCheD7BN
         iC6+rEVE8NIzMUp+nC1Xjv03694PjwtefXFROrrae/wI2NB+7nY845cVKGvCT1Ik53sU
         LYplhGjKZ0evjca9ZPJUbWYn1J4cTp0PlQxyhSvMsW6M/vpfQ+8d9TZU24Mraqt0RUxA
         ZWig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798572204; x=1799177004;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=krLQ7xv72jnuj52r0D680SHXVDJr4X2xhKuYkgvURR8=;
        b=mXX/KV1p2YMeefe1+Jw1uw/HeGEUHinHzf3X/tMi/E473ov7YIeq5BQ7lw6Ri7Hri9
         QKzm6Gvhw2C9OwpP2zpmqtwI8wae2JfHlIcnOl3pfRRKmjX3lGQ8ZdOpQlOaOz0mApkn
         a50eccIjat7MSmwd0v6f5XvHDPB+tsOrHYSJ1FFINaQVsVRL6jsyphUQ+muhUWjLesZk
         /To17/QtTcI61EX47nJ5ehZB1K+FJRkUIQQEigfn8RHYmieKBQlReVCl9NPRjJuCigqO
         aHJxxExuGtPBiQJxPIGIBF4tp1cfUlwOoasCfRIfcrWCp9s1mbPO9D3bgz0o8CzHU+wF
         qddg==
X-Forwarded-Encrypted: i=1; AL+hErF/cNmo3F3PHX5okbrMfGzErr2WqDQuHckAcdq9sfZ43MEuP9kE5jKnFy7c0YFushOmdoS6+JRPGw8/@vger.kernel.org
X-Gm-Message-State: AB4q+uFkt0Ke63AU7d1xC2b+q91cVafA4+laC9OUshcRx91UyvU5c2a6
	fMrLh14AdgYh0NV4QJf4A3fqmHuE/Dj0Rksw1/4hdGniiHTva2QCJ+wL
X-Gm-Gg: AZFdTZcEGHAOlQWhtMzWTnwYSqndvH8vcg9Z3QNb+rPR9dFx6jMPkRvnhl6CqPQAtUq
	moEW7W3gTpXQ7fh2uHzJqQWaVMctEHaNT3Mx2W3REcX7pq2RtnqxydVhHuNT6hAF1VQxnxr/CyM
	nhYyU3Z0TAlTW1LRTT04ARxIQ5NPHVkhaNVF8Ea8qqxjuNBAjMtCJZ4HYURhdEk+MO2HYcYaPgo
	g8Y7GsROM8RF3e5gj2B3hlzZbrsbsQMubuZEAj7s/GqsYbEwNcvR87CT34DQ5Y17i4GEGQKDtTA
	zMd2UesGCg1y7SEnzFQyMlRjwrJOvzviOMQyFq9ZY3bAssw9aDI+m3RH9R/v08f4M/3kqFD4rwe
	ioJpnEIPST/scMeEbopdhiRy4s0FUGxhpC81c07TxrFwwcrgdktwL1Bxk7zWn+hRLMvwA8Ek48W
	qD8qANI2JTRV7o12OqZDjSBuPF/PrMPKFm1T1PE+31K8LfBegQMCLMN/gVX4aTTphrREkiPzuRr
	jLAhcHbfbHYcv7M8GCER7zJ3wPxRDSx463QBqhgWs/v9xt1jJwbDOaPx3iLiiDiipTEm6jXNedf
	vcvxF8xpWwTwuyiXX9zOwW5z9VQf93Pahxl3eRBI9k+CKnaJhUojTqF+h4aCoUdVxoUBRTZx5WI
	fjurZx8GMixxEkKHSVweHhsd1QBYipXikHM48uk2qZQ==
X-Received: by 2002:a05:6820:c711:b0:71b:7fa1:c95e with SMTP id 006d021491bc7-73ac79c1a88mr13660395eaf.70.1798572203232;
        Tue, 29 Dec 2026 11:23:23 -0800 (PST)
Received: from d1e46e331e6e.manatee-basking.ts.net ([199.85.80.190])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5210143ff85sm15767359fac.17.2026.12.29.11.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:23:22 -0800 (PST)
From: James Reilly <jreilly1821@gmail.com>
To: andersson@kernel.org,
	bod@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	mchehab@kernel.org,
	vladimir.zapolskiy@linaro.org,
	loic.poulain@oss.qualcomm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	James Reilly <jreilly1821@gmail.com>
Subject: [PATCH 0/2] arm64: qcom: sc8280xp: Fix reset on first camera capture
Date: Tue, 29 Dec 2026 19:23:18 +0000
Message-ID: <20261229192320.30-1-jreilly1821@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On a ThinkPad X13s the first camera capture hard resets the machine.
Requiring the nominal level for the CAMSS power domains fixes it. The
binding patch comes first so that the DTS change passes dtbs_check.

Tested on next-20261229: without required-opps the machine resets on the
first capture, with it six captures with a full power off in between all
work. 7.3.11 was also tested, together with the separately posted patch
"clk: qcom: camcc-sc8280xp: Park camnoc_axi_clk_src when disabled".

A fixed level is the simple fix. I do not have the levels needed for each
VFE clock rate (camcc_ife_0_clk ran at 1.2 GHz in these tests), so I have
not added an OPP table that scales with the rate. Please tell me if you
want that instead, or if nominal is too low for any rate.

This series was prepared with an AI assistant (OpenCode with Claude
Sonnet 5.6), which also ran the tests.

James Reilly (2):
  media: dt-bindings: qcom,sc8280xp-camss: Allow required-opps
  arm64: dts: qcom: sc8280xp: Require nominal level for CAMSS

 .../devicetree/bindings/media/qcom,sc8280xp-camss.yaml       | 3 +++
 arch/arm64/boot/dts/qcom/sc8280xp.dtsi                       | 5 +++++
 2 files changed, 8 insertions(+)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.56.0

