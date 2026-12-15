Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335913;
	b=qdLLhipjQhyc0/nf7oYfo1djEHY0udZ2VZ5xDs52rfvMCHBPxK8ZT7CLu94qEeWkABDN
	 uKt6nUQz6KMpApypizasTPKaNvkSiLyTu151cHBkSw+0u9pKjIsvRf/4D4xBMNoUFS8a0
	 Q1IcurJXw9TOtofkAfDAV/uLXAki45ytROViBXvLUK/APKOm71jMDxRc6/qVEsDb7/ZzU
	 VMDNE0cnTjo79YgOQXfeovbwHmnrqVWvyc2QqUYMmhHIqCRyqCDV3wSaLzaQqHUJlsXQ9
	 lE9b1dJ/72ypAGWvQZp1gxnGLofsfxyTKtF2VxjKVBFZoFAXwCkfQQLVko5CD4/66rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
	b=cQC1dbtT8I1X0bR+tSmVahq6fA9cjsBb8fQb5Wsal81aW2zJNdfJfBdVapA2WOXR6o6X
	 uj1duj+Vr5XhtIt+ez8pVqooUyvYQGqvaOw+l35+oSk3owQjRyk/rsPbpv7RQ6MOpKKhl
	 IyVPd5rjVcZcQnOaobD/TkD1n0cgHe51l/8Wcmz7PDbr1FhyMaEfekm7RPPdR/BI7wbXd
	 9Nq+2hKFmNqVD1uzjy+Ve3d+4x3y02G3kI1UGFllf27XGAvuyZravtvqwldl3jK94rBFb
	 K/Vs0IcEKqvG1peNGdVhqHAORUasI7k3FCsIAVx8KybN46jKpra8goqDSF2yjgfpB4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G75h4ICf;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6959E606A33D
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 11:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6959E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G75h4ICf
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c52748f6330so103064066b.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 03:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335912; x=1797940712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
        b=G75h4ICfJCkn5aYTyYiyiNsKclL1wH0F8b7nlxDse7pliYNP33KxyCC155sEd9Emk8
         sb5uF3pEfFJ94xi891aocaQp2KiRqXwOnkHcJ9jna/jrZXQRAiYQdk8YtCt5YvPTnLct
         2TJZeY+04gjG69VLITIVUha8SOTA2xy6bPnmlC6Vp9JrgwDx0am3hp4rYWFg6jvIK94n
         c3N4Pt7qdBOcdnIpa/F30w/nk4kw2d3dUrfqcXvuPMYrnCwvuRxxKZ0Efpj01RpS4ng2
         B/u5cyJYh+ZbPnw+vm/vO5xqsB41RVQKq7Ie9qYX1XBWXaEQWI9p/EWxe9KXar/TJ44E
         mlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335912; x=1797940712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
        b=emDLyDZZovEHCX0AekAcBM4RB1rL355Mn10mPxUt+4cQEDkCIijJakUEB76k0FTAQN
         Y0vg67To/d+ALc32uvDpyHxy1hDbZAdkkZS/VU7t3WcgdQpm9kuNfkQBDRcocpxv5Q2S
         TKIh2NdIVB6uaPjHs1X82rupP1W/HQXohff52oVnFJi9LiX/ECI95jB6bVPun/xRRca6
         EG3EPW+BhbWSltmTNq7AGkguyGeqkYOxt9mawFgUq0qvF3/YHSSxu/vzRi2vvIpkcNcz
         xQYNUgp9jo6w4hAVav0eybNpMFh3+NIm5Q3tqwdr9XLAbwlEnMC4c0c7D+RTbzNIWyvl
         Bt8Q==
X-Forwarded-Encrypted: i=1; AL+hErE/MWHgmdj6Fl7XD01gPevP85fyDNgFijHGNiXE4HBLnqe7Gw0ViK4JycpRhh1kvbDTIMvrNqJzyZR8@vger.kernel.org
X-Gm-Message-State: APuU4Z8D5pU/7j3egK9EOe/T6vEX9Gbp1quYrCG7vqEPSzGOzNofR4kF
	ZM5iChRKHX4BmPtbDHGDoWITWwW6/aSikOeQVHVeH5rwBQz+t+lWAFbTRx51ug/6ueo=
X-Gm-Gg: AZFdTZfeE57GiKtaYUtJIeZiQYdRNmkdtPQlTfP9PezkduV7EPENMFtboipSO2YE5gk
	IrdSxri2NY5fJcOVtxYL+R8+QUnaMkwsWJIheZvjezfJgs64ab2/UAWaP6xSXK3+pk+cY1Xv/jO
	q9lp17OmV4Wb2vIhF8MM5rWSPd9V/AYJ3etsLvZ/n9tpBKmW3oOXhJCrbXT6aI0SvpbO9Q933Kh
	PgyQilqr2ivjbdeeqzYtwWJwtDo4TOzY0oS4TQSi9+8yoDmKGzp5knt2nXjk+zr+3C8vNle8YMc
	QxGGgK3nSfSaafNYuyZTxzfEDI4nJsC6reJ6nJmk2bMkghMBOVDv1X9t0ILBiP3XtZZnlRPUdWD
	CZ8tycuR0DncohGyJk9gr11GkCbLONPpa7wFLdZC+3hVrF8GJD2GSIwDbkLEwx/ZIdewK1XEU93
	bPcrGjmhmB/AGnzWQ8f9v8SKfK97uiAQdLk33CHrk7/aGb+o6M2vdRnJjcu+jWeVhcD+L5t/Cdg
	WHSJRl8N1i6p8yd+GLDYQ+2W6lEphXO3RwlP8jVoEF85nFO9SJA2/IpmMdQwylhCwY9jMF+Pxp4
	7qvmoLqeMYshHqRF
X-Received: by 2002:a17:907:940a:b0:c55:92a2:9136 with SMTP id a640c23a62f3a-c55f398184dmr544526266b.37.1797335911103;
        Tue, 15 Dec 2026 03:58:31 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:30 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v2 0/2] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Tue, 15 Dec 2026 14:58:25 +0300
Message-ID: <20261215115827.1302369-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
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

On the Huawei MateBook E Go 2022 LTE, both DSI hosts bound but the
panel displayed noise. Selecting the v4.0 PHY configuration restored
readable 1600x2560 scanout at 60 Hz. A probe-time PLL warning remained.

The generic PHY binding already covers this configuration, but the
SC8180X MDSS binding restricts both PHYs to the v4.1 compatible.
Patch 1 updates that binding and its example while keeping the old
value as deprecated. Patch 2 switches both PHY nodes to v4.0 without
enabling them. Can both patches go through the Qualcomm tree after
DT and display review?

The visual comparison used local overlays on Ubuntu mainline v7.4-rc3.
A separate RAM boot on linux-qclaptops b46f2b89ca3d used patch 2
unchanged, with both board PHY overrides removed. The live DT showed
the v4.0 compatible on both PHYs. DRM reported DSI-1 connected and
enabled with an active 1600x2560 mode at 60 Hz. This second run had
no independent visual check.

Host checks covered the binding and the Primus and Flex 5G DTBs.
Neither board enables these DSI paths.

An OpenAI coding assistant compared the sources and hardware records,
prepared these changes and messages, and ran the host checks and
the automated RAM boot.

Changes in v2:
- Reword the DTS commit message to lead with the PHY revision.
- Move both AI disclosures below the commit message separators.
- No changes to either diff.

Link to v1: https://lore.kernel.org/r/20261213102549.870390-1-admin@mswin.me

base-commit: 457855803966543b2fa0d6407e87df50820ec572
