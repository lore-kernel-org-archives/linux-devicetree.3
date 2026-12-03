Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302063;
	b=b8UTdEdX+4tlUX353ZUxuH7+3vp4qhQ9WUcE2vp1ickUPrQE21HTdjlarboaNobjr/A1
	 L8lfC3SZeRLZtkppw+ETpEenVvyXnMqQFOnxiIoJ/pW1dSi7YyrbvqfUwWhZ8pjCv/UHA
	 q1JV4+LMaJ3YBnXjwCw9p3b7RPVWY7gjNLgwgoDF1QSxyuxsp52jg/4ZhBiypJXSuVLNi
	 e5XE20C8Z0JHA2UbszPpkdF06FWwLN9gMw2Wytfzbosak0rOe8R/CxjmMNrAAKfVdKBU+
	 NBJIAGXqlFi9uxZ7PTGokk2q5psRc4uoSxODsJCP1fmxDqPjKC9Cdbanb4bX+CQKoew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
	b=BQm4j0Tpcd2FnhH6Ffajn25QCW3FcmDqJ5WlB7JrpNx3hUPgq4rzcqp9nhTJH3tWvhRp
	 D/d6GlOOyDwDsj5R8NI7FB2N2ajgCSbdbWYyHVX6fgnd2Oi6tuvBLzprxr5tGqoCf9v0e
	 Yap7wWG5r7akaLqrRa6ujBwAIN4WIhKjUve2d03WZvUCznw8viRQGRqrIcaKHzKdWLjmh
	 73bNiijgHDmUcjfjj2THUZh8Aqi0P9Ss1oS7yyXtGrHl0nn7epO1W3WcL+8tPyUdKK0N6
	 oFluA5xna+1fAghfdEZWfqxpPZjXas1214E1I1N1GceUknu/AfLW4Y7DH1VS4sY5L8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srHY7tPR;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75D41606A6B2
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 12:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75D41606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=srHY7tPR
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so8510177f8f.3
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 04:47:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796302062; x=1796906862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
        b=srHY7tPRNf3zUyetOtiGFHVwiXPeyjl9xQ9A8EGnZahXZvA/UPh4YGG8nnFrxWAt3D
         tjDVwpfG8OgPJmAu4OkKrbOWGmKq35hJWCLcgttTgYshNwCYpNlwa12xG4PxHR+BnUrG
         fPbee1mnQrNxNpxfULrzh94+UL49yii3HkQ9OBGmJDBV7tQePbx4pGCVoqNqhKr6tD4I
         EHg4qL1EGJ/Qz9OURrOsmoulr3RoCGy1zduYdC4oNWrilZlWElPzxVr/Bo078VzpCG6S
         qI6jzjW6YEZCat6hMxCaTtpuqXMEHADNpL//EbV0RwHnAJ0ehHTvVds4S82+LyaRuDFW
         u6/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796302062; x=1796906862;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YNu0EvafrzHxrrCp3PkXBWZQHW7taJsfmj0v+JAO0wI=;
        b=aBVq3TKlr46gDMyZrATE+9kzQ3+JFF0ZyJgc0C1/7oDe/PAHnb8Y88g9QHj/u4F56N
         AhlsFbcNimS4mg5si4Ld/yi8iO/dO1rWf9VMNRxtWvC8FT0Rzz9KETkHBRd/LElJ9FYW
         SlynqlOmzCA7eXVunZ/4Oo+1oP8BkL+E4mh+X8BDI+j+wY0Sg94BMrglsYindmhH4aUg
         YSr9lTxyLwe+Vfoeq/Lf6uVH9eJdO8Extmp4Kjjixmt1ZWwOp0+Aw/eyqeFG90oNq7UV
         Ucem/i/CTwikzTh+3ZYbESulxnZOy4P482ITbAnJCKMoAGsEJZHv6dHChc32I7dqvPmC
         zifQ==
X-Forwarded-Encrypted: i=1; AL+hErEzLqRUGdqfpDOPv36XGrdNX5kd3+Lg5HRjunPhXflADCyYUEplZu2S+dd8XdOKhMdpgUJTBmt0fgan@vger.kernel.org
X-Gm-Message-State: APuU4Z+xjiIaUelF4MYwhniSBN3MC72sFjtuiNMofeCW0kQg+WYbWc8E
	mkCxyPh9Iw4ZOsxHZUvNbGkf0P60BiUDvpmgXQRMY01stVKPfyCYtpZO
X-Gm-Gg: AZFdTZdkXadzu8z86eG84n33EoFDJIekRfoNT4xxfW9w/riJJujORrqZ4rk1zFOo7rd
	ndgChGuLlQj9SdNBq3O0pGZL8rjUYedjk5+Io4Lpiec1B/uEor00Ks0+yq3AaCJQDC8e7EjZQxS
	6EpTIZldyuANDvush8MTpZop+HBiNZuyAYSwQX9DG/XEArHHTZNbhjsg2PUHxfVOriWnm1qZC6M
	eS37j6andRUfUueB4+CQmMyjAW5fMOHh/8SnZ6ny+LZAk9g5pcuja0ZihApwG6j1GjVBFXQIAX3
	g4huC22bzfAfOX+JL3aj/Y3xE/Lmbpw8j9DS6uOccTQjFI7k4NoR8l0X1WTdBi/YzBmagp2uRul
	PAjSJLuPHUg71QaC1X6FPTvkb+zttZxxQK6I3GVkOrVy6+FGszqcUQshISePeJNp/Q35KC7xsV4
	ISadTKy6d1JyHcY6NNvfsW3hNXcuKWZxJ4C9C8dPnkaR6FZaGhGJxp7r0n8iXWlCzSqBqUhHrd/
	HaLYgpxwO4Fo6bmLj7Wf4+NcN+WGSZwWAUnlGNzY7uW0i2nd64j9Khc4dwwHQv5lTWShYcQ+UdB
	PSOWzXqqY72KOs4QScw/d6LfWOd94phWzls=
X-Received: by 2002:a05:6000:2990:20b0:48c:4f6f:62e3 with SMTP id ffacd0b85a97d-4abb0e46a25mr63334154f8f.18.1796302061886;
        Thu, 03 Dec 2026 04:47:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85126256f8f.2.2026.12.03.04.47.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 04:47:41 -0800 (PST)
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
Subject: [PATCH 6/7] ASoC: nau8810: Don't reconfigure PLL to the same values
Date: Thu,  3 Dec 2026 13:47:32 +0100
Message-ID: <20261203124733.2101884-7-mehmet.fide@gmail.com>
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

Record the input and output frequency of the PLL and skip programming
it again when asked for the same values, as nau8822 does. As the PLL is
then not programmed on every stream, hw_params() selects the PLL and its
prescaler itself.

Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 sound/soc/codecs/nau8810.c | 14 ++++++++++++++
 sound/soc/codecs/nau8810.h |  2 ++
 2 files changed, 16 insertions(+)

diff --git a/sound/soc/codecs/nau8810.c b/sound/soc/codecs/nau8810.c
index 1a309d5c7454..a27fa63a2887 100644
--- a/sound/soc/codecs/nau8810.c
+++ b/sound/soc/codecs/nau8810.c
@@ -561,6 +561,10 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	struct nau8810_pll *pll_param = &nau8810->pll;
 	int ret, fs;
 
+	if (freq_in == pll_param->freq_in &&
+	    freq_out == pll_param->freq_out)
+		return 0;
+
 	if (freq_out == 0) {
 		dev_dbg(nau8810->dev, "PLL disabled\n");
 		return 0;
@@ -593,6 +597,9 @@ static int nau8810_set_pll(struct snd_soc_dai *codec_dai, int pll_id,
 	regmap_update_bits(map, NAU8810_REG_CLOCK,
 		NAU8810_CLKM_MASK, NAU8810_CLKM_PLL);
 
+	pll_param->freq_in = freq_in;
+	pll_param->freq_out = freq_out;
+
 	return 0;
 }
 
@@ -772,6 +779,13 @@ static int nau8810_pcm_hw_params(struct snd_pcm_substream *substream,
 		ret = nau8810_mclk_clkdiv(nau8810, params_rate(params));
 		if (ret < 0)
 			dev_err(nau8810->dev, "MCLK div configuration fail\n");
+	} else {
+		/* master clock from the PLL, through its prescaler */
+		int sel = nau8810->pll.mclk_scaler << NAU8810_MCLKSEL_SFT;
+
+		regmap_update_bits(nau8810->regmap, NAU8810_REG_CLOCK,
+				   NAU8810_MCLKSEL_MASK | NAU8810_CLKM_MASK,
+				   sel | NAU8810_CLKM_PLL);
 	}
 
 	return ret;
diff --git a/sound/soc/codecs/nau8810.h b/sound/soc/codecs/nau8810.h
index 6a7cacbe044a..33cf0d599c17 100644
--- a/sound/soc/codecs/nau8810.h
+++ b/sound/soc/codecs/nau8810.h
@@ -273,6 +273,8 @@ struct nau8810_pll {
 	int mclk_scaler;
 	int pll_frac;
 	int pll_int;
+	int freq_in;
+	int freq_out;
 };
 
 struct nau8810 {
-- 
2.56.0

