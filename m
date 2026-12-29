Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798544824;
	b=wWRbu7xYtzKUDCS6QlCFPw/DK4T20FafR0Yq98QMtVbl+5UFUyPOe2Mf3R2UZGRj2ZAa
	 y8qt+QxMiHJDBTkIHtcPg+rEvHRgdF90eZ7qnhB38CnNgv4I/sUwUc9oKatgYzSgyAUVm
	 j0U+9Qu3NR2waf3B4ZSSJ0jZS3lPym08N1tS2V0fBBaba1dhj8F6Fw9FTSUn0Vs1m4VCU
	 XgSnuG/luQk3u3b3VzMxw6QXMJ7HaQD++tbmn/fIyIo/e6ugLMSpS9ROQcAoiPiMqF7dQ
	 qIENgIFdhMXn7Upewn08d5mFU7UMFS6wX0VKDLCjo09Lr69avlvDtjfY88EFw8H4tfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798544824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=;
	b=T6bunq5incJsyIm2lCu/NPCk7KTMQXxiWcukZbBlebOi55qliY+7Ck6woiqO6vdfhgTX
	 6vsqBTV1sD7WASt5Tjl5pjVob+ATvCRk/pdl6KJNZNuHpHP4vaYTPmy7VjmZP2zaGfH6N
	 ddmLYd45QcX5BebT+IgRHcijXG4TFRvl3C3hQ2KGRyFe56cP8baGFskiLuZDHSPJMrbtB
	 zePqyzYId+i1AXoMs0uqcen1BY1UAUw8Z1LbRJMylPvi7ibdRs8x4/4h9zK+UTUmbbJVL
	 jobP7CrajIjF3RG4HcQNKcVTJAglo/N4QKbUVnnOKkW9YaGBtUwrl/rZJzWvuOkcotA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JT+D2ll6;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23699606A31F
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 11:47:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23699606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=JT+D2ll6
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f1416dd8a2so2760265f8f.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 03:47:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798544822; x=1799149622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=;
        b=JT+D2ll6NdyngdTZ6ypkvsMWsjSDL2zCQCofFMQyPQn2ZqfS4uhGi6bhNai0Qsr2OC
         6Un+HZ3UXDbe9rW3awHHIeIpNpXN2ImJ03YV3/1M/yGb/Sw21uOEf2oGS9dX8tFNtgcT
         k+VVieSFFka+qoie1NpzYWHU3abAhIMJ0u1o7Ox05LiiXA833RWhFaDGSdudIlxMpBRB
         M90tgJI7zz1AWfFdnioTnZk0pzI6IlDQ/MZ8I5jhAv7WD0LcpepIOYy2nM55MDccaAtE
         9Wy+zKo1ixP021rAVTbviz9icEv3OvMvlCcd+Gorz4bvh6KNewKY+VInjQTllUSOuzVV
         zrdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798544822; x=1799149622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PpMXwDKWN2baQm81m/Rra8Zwp4xAXRJoGbFYzEow2xg=;
        b=RoB/6xsEQWEpmRhIoz/xqXuzxCRaQPNivGRc6SvXNA4PoCnDYt6RMSPfCJSJsEf6R5
         KkdPy50IsSXjUw4M1kcUzd0R4XHyb4kLiYAVop9aSkW+0p5jSFuTi2mlf/CCmZuPdF4z
         /Do15kyth0r7gZw3Z0vLSfbH97ZnoD6SvRgt1XYhFPeX7fL8i3gyBCCWeBxfNggKeZXb
         A8PlzTj/sBHC/C+dNOOH6so30gnwEsgyyrzD+zwiJgMBGJAJL0bIISWp6VhJ+ZrpIjvD
         hzD/i0OhikYLiaQCg7OrXIdhdrgtEWDkwQODuidWdeaHtF4K7rPx521LqXWpslMn20BP
         8o5Q==
X-Forwarded-Encrypted: i=1; AL+hErHgsjGTJKjF8469jenb3j7dKinX9mnlMaoBi5BFRhl/2xAGwnoV37zvVbalLk53oIvsFxQoW8XymwFV@vger.kernel.org
X-Gm-Message-State: AB4q+uFCQlA3i7/oWowSlpYPhQmtHYruL6OPI56VtdBEEXwjnKiBScHw
	BSIcCm1+uHd7DMoqcAZLx7WQuEHJJqeR390buPUiFBwAPJHf+rJAonMhg9QvUO6O5Qg=
X-Gm-Gg: AZFdTZckj0uE85OXO1Xj4/bheb/xAqHpa9s2r77FnppdFm9c2Uqcc3pCzXedSA1LYis
	0ZBMwJjGu707Ss8RBVfDLVILHvhG//C6jQfwb7NfC6+iLpcjOxFpqJj8LlVOXtU0vseDT3AMUzB
	o+AfFJXfWu3CwdrNs5cde2aIZIpeswf9wBVCh+opJ/XW3zFJCMBOvTroU0GAEOejAzY+lFBRnuj
	Css6k+F6aRAqX5kiuZKigQHG7KfIccSNiLTojfRxHMoBUkYIFT3lf+X1QoKAHeWFWHoB9Gg2rAY
	kkVtGqPcg9YBvH6RgE7MU7HT9BelGi2wDV3Pv2poqtg+ThtA9bgH3NBJNuMEs2SSbQFxj80WB9M
	vg+IhAYfFJCUKtaf5rYzSKc8hjd2ZOwvOXC/WiOjrijXvO17Q/Ldcj3KmL54CCWi3QwcYSioMMk
	yEJ7+xTkxkYJioOLgx0DFRB0V8cmkzI4lg99SqSHg1Fqzqtx7+6tw7yFlMTNs7JEiQh+YgEEfC/
	p0jnzbDO9qC31QKozqBVo7Hb2tKZktNVJ2/RRSR7SP9gjC1SUBtxCma69MWQd3Q3JxgCscty7u6
	6F/YzpGlI5gdeWUfKN0zXzVTeLgc5TN6fk8kR6qKo3lQqYmgseCwwalackLEf15/kuw0U6fMhHM
	/2881LYgA19vfXzvj5a258aI8FzCDI/Yj6jAtpqKxqwfzDk/ObeX6YNCWHQ==
X-Received: by 2002:a05:6000:2c04:b0:4ef:f799:cea2 with SMTP id ffacd0b85a97d-4f00e1e5afcmr34497004f8f.46.1798544822586;
        Tue, 29 Dec 2026 03:47:02 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm52680858f8f.54.2026.12.29.03.47.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:47:02 -0800 (PST)
From: Carlo Caione <ccaione@baylibre.com>
Date: Tue, 29 Dec 2026 12:46:51 +0100
Subject: [PATCH 3/4] ASoC: dt-bindings: amlogic,axg-spdifout: Add S7 SPDIF
 output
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
Message-Id: <20261229-upstream-s7-audio-asoc-v1-3-b92dba53f52e@baylibre.com>
References: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
In-Reply-To: <20261229-upstream-s7-audio-asoc-v1-0-b92dba53f52e@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Jiebing Chen <jiebing.chen@amlogic.com>, linux-sound@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Carlo Caione <ccaione@baylibre.com>
X-Mailer: b4 0.16.0

The S7 SPDIF output enables its channels in a different field than the
AXG one. With the AXG settings it outputs silence, so it can't use the
AXG compatible, not even as a fallback.

Add a compatible for it. Like on G12A and SM1, it takes a reset.

Signed-off-by: Carlo Caione <ccaione@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml b/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
index 15be8dae9398..5be598260ecc 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,axg-spdifout.yaml
@@ -12,7 +12,9 @@ maintainers:
 properties:
   compatible:
     oneOf:
-      - const: amlogic,axg-spdifout
+      - enum:
+          - amlogic,axg-spdifout
+          - amlogic,s7-spdifout
       - items:
           - enum:
               - amlogic,g12a-spdifout
@@ -54,6 +56,7 @@ allOf:
           contains:
             enum:
               - amlogic,g12a-spdifout
+              - amlogic,s7-spdifout
               - amlogic,sm1-spdifout
     then:
       required:

-- 
2.56.1

