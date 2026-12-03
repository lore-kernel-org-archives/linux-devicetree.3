Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302057;
	b=QjuGDUewI4r80lmTz/6SZNlYC036kUakkMlB8KmF4PvJ9AbNEqW1Kggf9Obu8Otm/5YD
	 ANW4R+IPbwC/LKwDmwN1p358fQ2uH9iQVmnFst+21jr6kcmhe7uYa1ifhpecS2D1MCAJY
	 QPee2/yY2K1A4tn8RslPNMFzPRwRir9Vq2dZg9WLBJvOnp585dxvVGSESprVGFgSO7mTr
	 LlQRJ6y4FFcLG/IpmNj8uzIHCSJAEU1Tt7T8P+yJh5yxraU0h/Z/wYmeMfcPwR+ZyesVs
	 DXRv0yxmnTE8u3IasYg8Xj5dTGDXc88yNQecJfAbM2Hic8nMrvnp56WBjgFy3NKhLtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302057;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
	b=q5XbZc04jdQNybc7SKN/PtttarDu/ANP9+16pvTE7j9MRi3RHMmyMO4euQhd4kCANw5u
	 3DTyqs3CsEuqLY6GEc9pombBCchDOqjAB5B0nQhzGzK4BijJyZ9iYq2xPxbbVUwd4GEii
	 KHxpJ4y/FxnJql7+AfthGh/FWnNerbnk0Bvf2jHvvdgNI0F/VdZV1uS8RL3I9TpbKhCV0
	 foB4ghMv1alm78wUuPhHTzUzba6+7ejdokLgKUqX4YWrqXbW6Bk5evCYc5szsY+BUQ7fc
	 uzHmGdbIZnd4pgx8Jji46OA1TtDG7jzxgdRSmIAUsSNUTznQAAhg/UV+5swk6EiLZbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylG8DQKH;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511AF606A32C
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:47:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 511AF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ylG8DQKH
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so85041025e9.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302056; x=1796906856; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
        b=ylG8DQKHX+NLHy/SjyAZ8/ROREcI5gJfFC9/0du94ieb4LUAfQKqTROFoF59Lr/HxE
         wc9E5wsB94kbMuUSNtU+UoEa2NfgQvx2qdmo8og3VNRVmNRewm8XAJI9M6np/bXSeY89
         ENwbfJA+Pv6z20fE0iLqAJjvzbti2uEUxXwylepR7wP7Vfmi3TgbNWmLabw5WHa8/wLI
         EumT8DUGv+kgyKNr3odruYrazjeydSYp4rPuwohKHuPVX1gcyPykF8A1I3/JcW9opNSF
         aHPEc5LkE0+j4TbaARaL7OPTM9OeTdIwwZXNelFOReMYSm4boaKZubNMLntSIWdj4Hr3
         PujA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302056; x=1796906856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yfsirtqDTEcbptkfdZsJgJD6NOsWRAJkVacJQOQBKSY=;
        b=mWG1+ThnpdKfq5s7zsHY0uyoMk5YYLRIh++ULHnIcE650oOJsYRe1eZ5hfFHmzd/84
         QATIyqkmMHeELU05cA3AvlAwJSKMIP0l9GNJTXzJqKK8c+1BBNaK44VjA37W4iOYJ9Zp
         Sv/1gpcrD0ZqPRfSAvO9cptdpuANs8Xya8siQlvoQ3FLAGzEjtoHDakSFrGXbvE7C4Ak
         Txm1vLApN7top/3aiJm6icxMdiMNdF+TuGooZGB/a3SxpqPvK/BIBIPkTFCV0B/Y51uQ
         AjJgwvNsYhexvz40oHKW3Z2+OegHWB2RLPNuPgEeECIO3rzn7mCJwu37Dh3LAZ+1zltO
         YHkw==
X-Forwarded-Encrypted: i=1; AL+hErGo3X0HzYfkiuA9XQVaAkfGobKsPKmIxp5gDCfVNnERSYaW2Gd4+iakgiYUqCksIm2cyMnpKOHynRFK@vger.kernel.org
X-Gm-Message-State: APuU4Z+lpGGfxaHFZ/iS/MnGC6ldnctvKkod+9DZa7dC8AY4LLxt238c
	lTqleSMsBKOC3m2XaPw7TlEdaC9B6W/SKwvKBI/D+gLiTpJnEdti6Z9I
X-Gm-Gg: AZFdTZfIak2vcywejzkzgQ++yE7OqBWvLRhgkxQDAFKS4eEnTBSUscQtG296cy3X746
	xvXvY2Kz1JwZWTLQabpK04lmIWFAPG3AFP80iMEDd9/rdb0GBUZqBpqnUSapwsdRNlmU5mQ1KJa
	ZwEc943dqxZL7IMOudCsly82mYhbnR581I1yhOEYz8slc40a5DAImYSuyUuukZPCcSODdxAgD+m
	aexSBi2CKLmMOijN8wiiTnTs/35DmUFvOiEHEe5ZzeTMltNUGssQjmSASJMeWLPPpRIRhqEWJOU
	dmxWy5fI6OpOKH0cSsGpZ8UGMtkuY0xH8yt1BvVMUnJHFIKnSPMUSg//QgCCiFexzUqGToxRDwH
	zisgkmbEEh2G3cWZ0XIx7w67nugYOXcpYOWPv4C0GO9IGpodiOfs/2523kzwYX4sOHeYWtgkueR
	ObY45ojDYwF7jCH/RxPSm1mVTQQMrIQbDbvxXWe2qTaZjibsIhNfCwmp1g63FAtYicad/Ueo/Jn
	ChFw7Xt0pBDdKsuYw65gjeyJq/yWQwaJgY1tOg+F3HIIt8E5nwpgsw0XWTUoRHzb6H6gTVZn6aM
	A95uNVyrdcPfZZ7YiY+jfGdns2JFMjurhYw=
X-Received: by 2002:a05:600c:a08b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bb88922ca4mr798907885e9.14.1796302055607;
        Thu, 03 Dec 2026 04:47:35 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:34 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	David Lin <CTLIN0@nuvoton.com>,
	Lars-Peter Clausen <lars@metafoo.de>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Peter Rosin <peda@lysator.liu.se>,
	=?UTF-8?q?Martin=20Povi=C5=A1er?= <povik+lin@cutebit.org>,
	linux-sound@vger.kernel.org,
	devicetree@vger.kernel.org,
	patches@opensource.cirrus.com,
	asahi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH 0/7] ASoC: nau8810: add MCLK support
Date: Thu,  3 Dec 2026 13:47:26 +0100
Message-ID: <20261203124733.2101884-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

The NAU8810 needs an internal master clock of 256 * fs, which the driver
can only divide from MCLK. With 25 MHz from the AM62 AUDIO_EXT_REFCLK1,
48 kHz and 44.1 kHz both play at 48.8 kHz.

This series lets the driver take MCLK and make the system clock with
its PLL, along the lines of the nau8822 changes, with two differences.
PLL_EN stays with the PLL supply widget, so the problem fixed for
nau8822 by commit 390cdd61a947 ("ASoC: nau8822: reprogram PLL after it
has been disabled") cannot occur. And the PLL is not switched off while
it is programmed, as in commit aeca8a329502 ("ASoC: nau8822: Add
operation for internal PLL off and on"): the NAU8810 datasheet does not
ask for it.

Tested on a Verdin AM62 with simple-audio-card and mclk-fs = <256>, on
6.12.120 with the series backported, also with lockdep: playback from
8 to 48 kHz and capture at 8, 44.1 and 48 kHz run within 0.2 % of the
rate, and a board without mclk-fs keeps the old behaviour.

Mehmet Fide (7):
  ASoC: dt-bindings: nau8810: Add MCLK clock
  ASoC: nau8810: move nau8810_set_sysclk()
  ASoC: nau8810: set NAU8810_REFIMP_80K only once
  ASoC: nau8810: Lower debug print priority
  ASoC: nau8810: Do not configure the PLL if freq_out is zero
  ASoC: nau8810: Don't reconfigure PLL to the same values
  ASoC: nau8810: add MCLK support

 .../bindings/sound/nuvoton,nau8810.yaml       | 51 +++++++++++
 .../bindings/sound/trivial-codec.yaml         |  3 -
 sound/soc/codecs/nau8810.c                    | 87 +++++++++++++++----
 sound/soc/codecs/nau8810.h                    |  3 +
 4 files changed, 126 insertions(+), 18 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/sound/nuvoton,nau8810.yaml


base-commit: b5b604242c1cc418d202d29d73fe8ec2db833a03
-- 
2.56.0

