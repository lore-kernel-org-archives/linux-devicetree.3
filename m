Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419795;
	b=o11/RSZvZaDC1mRrHgQSz52kzsIEM7Bd779JGijMn3oEGJiwzHwe94+KZik55hoQ5WfG
	 AvsNqvOQfiKNWSDlohrQ1BPb/SdAhrjySd8GZShIZf+86Labb+l+h9s6MYvJEav7NGs3B
	 DE1aLwZdNxksmN2vlMhIFcqDHqYK06C493ghZm2DGQIP3a5PUsICV4OVSqwax1fWM+tU1
	 C08aqYGGAHWh9UQbxuK1vzT3Z3O1b2S1mYlQH2iRl20H+fsBYXmjb7ULFUpwqOgZXgMme
	 TQ61NcmErGw07w9xaK98gVKG/f822qJWGpDc/xAOs/AdsXQVWiA9rF+QXE8y/mCb8UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
	b=sWb0rYqt5PRL045vxt9pnB9XVQpI+kit5dhoX5ZgtAnftK7HRKNKokvjuDtTPC3gKRBQ
	 476u2ZCjpcFVlMtjYcE4lVK/b63SxcXppwMS6iNlmUFrCvcRv0T7PUH278fY6NzyDMV2s
	 clsZv75lI7QhUr0ZzBbjJUYfFJ42uWFKh4tCLHh6Zc2xcEvrGj60OoDxiJ06/JPdkhLE8
	 1L4pEHRR04VCWs6GS2ueBRznHdFbvhgqwJgn3GlLJ6wZmhM8SqysFDcMnI7HVXk9CX4ak
	 UanqXbbM21/ncMBEM8J0rn0nwIzEEvxF2TNm4DYTdM6jdJaiuNWO9L9gsur5u+Iyj9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OpPUjkNI;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 528FD606A327
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:16:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 528FD606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=OpPUjkNI
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1128457f8f.2
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:16:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419794; x=1798024594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
        b=OpPUjkNIKLVde5VMwx0AkbvWBjYf1SPzPQLqab3VEoM+X/3bIbdM/97yusf+kq96Qe
         FcqJtIS9C/m0ztIUrSSxwbI4czyiobBt0eS1+EEloRxIgqoTaO9WPrY/aB3mL99DQ7Dp
         cbzIcEyYgFp2jVHEEV4cidMQfGTWQNw34ZpdHmgiANgZEOXVKLCIADUvgPx2+H4eF9PN
         laXGga/2a+3AwcbYsGBXxWBaVE+pBmxlOarFkoa7eCOfwGuVvHGuclXq6dfJBoDZz3vu
         JbabyOdj2cblv82++S6IYr6MLMldm2bKZpOT2rnDH/pjFoASSaAfIEWGYnVTJwDbfSqY
         DXwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419794; x=1798024594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eOcbsyHNfsjK/ZIoPN96hQ0ffU4qJzlWXLwf+YHCU3g=;
        b=SmHaCkBYxEdQJ2qWozflhoW0/RokxQZvQW2ZK7YBRjNtMWgF2CpNYPnAefb5K6WdCd
         CX8YvnRg+RURJTN52Wf+Ycd74ZWbg5nOsVANQ0ENeT6sAgR18cM/Xgy0/igRdXo7P4sb
         TioAawCI+LA4TOgm3uEhRUCnrqf847u+6mgDduI1i5P2yHMjM5za+JuJwmAVwKBjmg+Y
         DBJhUM33twK3xcEUvPmtxkV4aDarzXdkgBsDtFyKZw+Bl/6C6UqN2P/AUFB1sHMHMqu/
         eoFPvvTVONAM9CxZgN7Y8XT1S4DgfB2APeWhEosnxBCZe63EIXIm7iqVDM7Lc/Z0g2n7
         LK8A==
X-Forwarded-Encrypted: i=1; AL+hErGkEq7+hbu3QZSndbH3JVzwfKFurKpVDWv14OpaIlQ5ECN5l3YxXF8sDZqPGDj1bX7/cqQEatv3DLLl@vger.kernel.org
X-Gm-Message-State: AB4q+uGvCUldzgyp4yWqBF4vjUIopkR5HU5p8By2LYsBukmltZN3BUMJ
	+2y9fgYjKHUkNQ9t0CqJpGG67alFcfFI1l2CTWmkx+oQeeWtKvCefxUZNZCarfn++JY=
X-Gm-Gg: AZFdTZcJF1t76fmfaSFQYOz7M+gmtGAzoMpxNxukDZ6VVTzC8dwgCwKIIvUG7qpe/UB
	B8mL9hEuOeBSrtBXlWemhEWLtSi7/3AT9DPVW/NxLpt2WC5doNVtn7MLsEyJcgO56crz8mSORTc
	yldRampNJD251Qy+TWwCxWkq4Slcpo8a/zktSGda3pDjguln8Y634ncJEWx9O9343EhjgQB+xf+
	y+oclYbhkTT2IJzaDHxuvC7AN7Y3LV6Vvjj+rs0/v9XP6pK36N4VuCY2dKsw2hA2G7fObSkhnpx
	HygN2anlm+gQEbnEE7+2zNX60JG5ZnTQfpJFOGZeHS0J42ANozlx8nUb8BHQl22Lo1txHCN3lfw
	qZht6p4xaAfRJ5U8RTm+fD/BR19NY+Kyk/o5MyR9TRNZJZCPPjukR9lJwEy9yEPyN1TQCMuoYSn
	jeiAR71O3yk0yF33kEi4HsWA1XU/XKI8rdLHRPvsaEzEnDFCMOOSfeUOztEGIhdqtT+kNBtZgdu
	578m4CTmy8dJhmulhELnhyxUTA1W1ycKQ6JQdSKf0oQAsF8uuYlAPW2bye7/0byjoAi+xvQZjEL
	CXJjLbTRZ10+ZIbf5eZGoCJ21cEAuOpXcu6ZpEj816Oo6F4=
X-Received: by 2002:a05:6000:27c5:20b0:4e5:5137:a642 with SMTP id ffacd0b85a97d-4ea5bb7e173mr3489648f8f.12.1797419793668;
        Wed, 16 Dec 2026 03:16:33 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:33 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:21 +0100
Subject: [PATCH v6 3/7] ASoC: meson: aiu-encoder-i2s: ensure clk divider
 gets disabled in hw_free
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
Message-Id: <20261216-audin-v6-3-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2507; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=kQsKTrzimpNVbFJe8eoL6eDhQnzqUkUfZdxwJpDxaho=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxdwPdih6zUz8eE47Zc8X0QLVEs7OA18cfocve+72w
 NE7baJbRykLgxgXg6yYIgvL9Hu/C0rVHhonnCyAmcPKBDKEgYtTACYy243hv1vnxX2cooYO8/un
 TRESn7ZsdWnl4fB3V1+YS8vm8W7nW8jI0Cb++ZOmp03Z/fu3f99+XPyk/M+UoJhXf6Rn71j04vv
 8TTwA
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100

A recent Sashiko review [1] on this code revealed the following problem:

  If a user opens both streams so snd_soc_dai_active(dai) evaluates to 2,
  and explicitly calls SNDRV_PCM_IOCTL_HW_FREE before closing them,
  snd_soc_dai_active(dai) remains 2. This skips disabling the clock
  divider.
  When the streams are subsequently closed, the ALSA core skips invoking
  hw_free again because the state was already changed to
  SNDRV_PCM_STATE_OPEN. This would leave the clock divider permanently
  enabled, potentially draining battery or blocking system suspend.

This commit resolves this problem by using the 'clk_enabled' field of
'struct gx_stream'. In particular when 'hw_free()' is called on a stream
the code check what is the status of the other stream and then only if
both are off the clock divider is disabled.

[1]: https://lore.kernel.org/all/20260917212019.4ECE61F00893@smtp.kernel.org/

Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
This patch is unchanged since v4 because, as I mentioned in my reply [2],
based on my understanding the race condition should not happen. In case
I missed some corner case please let me know and I'll be glad to fix it.

[2]: https://lore.kernel.org/all/d90324be-c43d-4d28-9f1a-e28e437031e8@baylibre.com/
---
 sound/soc/meson/aiu-encoder-i2s.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/sound/soc/meson/aiu-encoder-i2s.c b/sound/soc/meson/aiu-encoder-i2s.c
index 58dce9f08c9d..70ea39c77b32 100644
--- a/sound/soc/meson/aiu-encoder-i2s.c
+++ b/sound/soc/meson/aiu-encoder-i2s.c
@@ -219,16 +219,14 @@ static int aiu_encoder_i2s_hw_free(struct snd_pcm_substream *substream,
 				   struct snd_soc_dai *dai)
 {
 	struct gx_stream *ts = snd_soc_dai_get_dma_data(dai, substream);
+	struct gx_stream *other = snd_soc_dai_dma_data_get(dai, !substream->stream);
 	struct snd_soc_component *component = dai->component;
 
-	/*
-	 * If this is the last substream being closed then disable the i2s
-	 * clock divider.
-	 */
-	if (snd_soc_dai_active(dai) <= 1)
-		aiu_encoder_i2s_divider_enable(component, 0);
-
 	if (ts->clk_enabled) {
+		/* Disable the clk divider only if also the other stream is not using it */
+		if (!other || !other->clk_enabled)
+			aiu_encoder_i2s_divider_enable(component, false);
+
 		clk_disable_unprepare(ts->iface->mclk);
 		ts->clk_enabled = false;
 	}

-- 
2.47.3

