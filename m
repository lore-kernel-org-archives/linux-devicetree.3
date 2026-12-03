Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302060;
	b=42WZYL0Znru7yPzsn7Y6xhIDVLng/fxrfqINF0q+DACBVnliRCZtENIP8MCIptVb5g4n
	 1Jfdz+Im/cF5y464MW58ARjoxHeSy7ob1lx4nR9CooyQYF9TqcNkWd9+Tiuga0MRKk7GL
	 kE0pZrQdt4o6pprS45mOA8EcjVP+uUQtMs/gwnvfEt3cfFI40Ekz9w0RQSYTNnQA6Exkh
	 cNgDK2mj7ZD0s440NJ2fcAOAhilbA0PQsJ42tE8Ll3MWeSKWKYzlwwmWnCtYmPWfE/01w
	 tA2ATonyZojVtMVKdK71lL9DMitGlMxhZuD2+6xQ07boFA1sMhpk7EnlQXSQQ9ERc5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
	b=lmpQdFOEMYuvvybSKlEf1VtTecmvqfTwCB3zQQi8UthSOLzIbX+FmNPwjFO8wL/8/2lM
	 BV3yB3iyryQq0cDSYnLktoJBD2xQpMSZtVrrHyXm4x3dZdtHDUxoNcrBNoUp7oX1V2Oe3
	 r9NPGg0isiE8Ue9GWXvowjQolvDqxcHHKDNBbF1ZUZQzJdi2rQDXNsUZaZocLYRC7OqI0
	 RVovYlINDTHLNG8W7Q1VXY9DSSQML7rgQRgya2Bw90bZgAoVhYVGMTdvFH28CbM9kRdzA
	 TLTIRsPF2H4qxC1IqdVl5i/2VxZyd+7KOFxGkRSn/y200fJskYy7Ao1IJyigh4sJtEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnV6ZrOI;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BCCB606A682
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:47:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BCCB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hnV6ZrOI
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-49412eb1474so9595966f8f.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:47:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302059; x=1796906859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
        b=hnV6ZrOIRKsQfNkDev4Ub2Mj6FbKVRhCsCOjuD+DuF4gJONfkvy6XvMUzHMjsrmX7a
         txCBG5kcWQohWE17iW3qL4u+4T5V6MkpX2ZCm9G9Le+2DWrINTxstqUwDv15g4JRrwtv
         bFYzkY+IBvupjZb+qjv8+QS4UDi7c/9q/esJoojK68rDqFcTRfEbfD/RdtQuDqVSsiCL
         uae82oOfOBnqNlQtCrzX9iz09X9mX2N7divvfUNhRXZBxI2x/Vsrw3Jy5o0bALjuX0Zh
         bKGMsqy1f1wQR3xMGNRyLaM+tue7u4I98AOlktct7gKssb/M/ZTVz/Nefp0J+qjcHKxN
         JpVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302059; x=1796906859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TAvHxaQYezQ9ev2yja0ToK8NJzOOq8xxArlchJc4vOs=;
        b=G5+XZ5H7U4Jze13e3IZSPFw/T0rZfvnU0bDIOP0/9Han0bjLyZkJm4Wid1sY8s9aij
         NrrMDle+Kb52LzgJSOBFowgLA2yoDv7RurQNZDMOMPJGY6Ii50NMrezCmKOpKjRsoYFI
         IxA8jxRuGPRjaSC+O91+idZa2xUE6zPavqEzGaP38EPU4yjydTyS+lA/NWsngKN8hMZn
         O+I2ohoyCll3pzwx1zzaO3QFXf2mPgUbImUhTYRNlmSGvv5kZqYLMp2YlzwY5C3D2oWD
         0WeSi0NtqLWhSpy9mPz2EtqbcctW17xQFMolxVhG9axOqv0cshnRAbc84pUlGaRPxK80
         46Sg==
X-Forwarded-Encrypted: i=1; AL+hErHIcmym1GMQ46JrJLOZCHxExo773nz2jvJZPHqY6v3e0B3YkJ60jK7TF7zNrp2UkSMmrpo17IEHeuRA@vger.kernel.org
X-Gm-Message-State: APuU4Z/T6vWm2nDjeXt3KG4XoqW5Ec04TQ37j6JL9SXt1zSHkUxSsIcN
	x05PDXxqb4Q425jmWxmuVZtfPAzlPEtWGC2hlkAEPECUisRCH6eKfQpS
X-Gm-Gg: AZFdTZdA5ftDTJYaUzjVvwiJwzkbJQycEm1p5gH5DUU5wNBBcJlWag12mn54zxbg+DW
	/kyGt1gIoEwWtq6D+9imIToPqzzZcrLYmHDzJCr7ku/yMCnr2jSuDEB+dlV1x/68dD86FPS6fD/
	c483R/S+aZF6emcuSNgKD0egpnftqXWsDxFA3GH4TNxOKv8Zx6zHdQGWzeNqQNSrMjhbjg5/xcI
	WR/tZGyplUmuR/Qr+4D/VXCrxg9CGKlhLjIwU0eSQEKgTqSGeI4DK69eL2gSMUdDmAG4crRksCG
	H2rnyVTA03xd1CYZ68SBPsvsAEsT2fq5TLXYQ28JV+rKu5UKW9uhBKnc1pR//WidGGgpvcgVIJM
	f2nlcTQ/p4jh37IYv95TB1lSOFGDju5o8bqW/+c/hsDODMRHcbf6mEwP2kw7Ojht+OqRwk7K72O
	KJj0ymm0KlwOp4KIwBqGX1JeDRvFCwdo7o3QnKBdIWrnfLly3mpLJaegB6TA5qnev52KK1WBr8I
	fwgH4x6hxwWDIvWbqA2AKPXDpDVCqr6RxjzamnoDGkScpRkkM1rRMQohAlGb0vVFTTXULBjU7Bh
	dLHJ3TSO9cirdp/FE6CRBhQiitYeG0KDFKM=
X-Received: by 2002:a05:6000:1788:b0:4a9:1649:9eaf with SMTP id ffacd0b85a97d-4abb86e5099mr81554593f8f.57.1796302058831;
        Thu, 03 Dec 2026 04:47:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:38 -0800 (PST)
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
Subject: [PATCH 3/7] ASoC: nau8810: set NAU8810_REFIMP_80K only once
Date: Thu,  3 Dec 2026 13:47:29 +0100
Message-ID: <20261203124733.2101884-4-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203124733.2101884-1-mehmet.fide@gmail.com>
References: <20261203124733.2101884-1-mehmet.fide@gmail.com>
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

The bias level goes from STANDBY to PREPARE and then to ON before a
stream, and both PREPARE and ON set NAU8810_REFIMP_80K. Set it only in
PREPARE.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 3ebef741f07a..de268eb68e53 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -781,6 +781,8 @@ static int nau8810_set_bias_level(struct snd_soc_component *component,
 
 	switch (level) {
 	case SND_SOC_BIAS_ON:
+		break;
+
 	case SND_SOC_BIAS_PREPARE:
 		regmap_update_bits(map, NAU8810_REG_POWER1,
 			NAU8810_REFIMP_MASK, NAU8810_REFIMP_80K);
-- 
2.56.0

