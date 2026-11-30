Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001624;
	b=5EJPU2i1/LLBZ/1fnnTk+mOS0A9JnSB0CuYEuweYf1WBzExcJevDhRdMnQSaZrFCi6i9
	 HZAXJiH1eaQMAHS2zEFZO3A+Z5/zFTODjaAXQXRuZRZDr56GShBZHXXb1AxLpL61719Qn
	 Xu+3i6UnEdfb97v2AGbnymvjUSsd719P4LT5UR631c0/lCS5emZKqcJ2myvHd6/RmnnHA
	 1Nl+MOHOPa4nW1g3pbv7l9ipWY8le+EbOWtK7b6gPm4For/uH/Zxqe7t3G79oVtHK4rFa
	 ZQtl605ym1rffalknt2aAlUIoQblQBnr6gRp2M+Qm/oQwu6hO20Gbinyssgd3UpHsuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001624;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
	b=NBpvTCQORfWdD9vZNm4FTZUCpNPjNm6gOqsMOZ1mFa67z+vBsFgx9LGBIaUu59LL1Veh
	 JKR8JNApf9nS/BMPOJb1zlSkfGeR/oWE73Yus4MQEehroO0yiCexk54o7/kq09pxIKo1a
	 AgANiYm5L5MQWz4W/phyw4dSHutTjt/f4ttN/9YKidq6KM+zILuyX2BoBp/CA329DLDx5
	 /Zyc/0N2rfxDUPDHvIILyH8iXlTtkvrTr7gfvnBvDOYHc4FUBvpo4v3zSM0ncoKY63JZJ
	 t6FpHjwQ1OTlu1x3ZclV3N2CVD7BrYucpFGCXAxOcd0HH2E8nS0Rp8JFwMRm9yKkCAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhpesQ2R;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1228D606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1228D606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhpesQ2R
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-492690dd5daso7644407f8f.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001622; x=1796606422; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
        b=uhpesQ2RsjrrGoyf/csbC6QHOpF4JL/xSgwkQAvJkGXUe/dQolhYGH7/VXWAiTBu0Z
         xO38OxQJBEPU4uKp2sD+hsGa+CkzPYXRgGzWmUuaIC6lEyAFZo6jFmVqwkVqhi/j9XA+
         LFdWaleXDzj+fbdE7tPXpIjxuK6uv3bPTNJ606+HqZ95bD4mWCHm+n8SZwKeJ8r4MYfJ
         g/HziakYQKHqUaLXQ7eUMzTYJ0GihO+YdYFHj6ny50EVRc3EWATUdqeD1tYsqsiaiGg5
         oKjNkCGZOs6fUV6QE/rZn9HvKzYALxfuz3BuO6fO4Wx/pkahpry0x60PijJwJr17gytr
         iMTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001622; x=1796606422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7YWcmZZMPUpVFSn5LkuQemPfGGdx5AItvutnCkR2t9s=;
        b=yLNU0HaxESmPpMEPZoTuSUE2BdXnh5OHzpQz0WkqtocHxIVA+yM/+NgAPUJZVHcFC2
         kHtEe0RfhYQwASw5TCwJPQz2blbtUCB+IAnfUpvyEwVl4ODkAbVbI7aG3Y5jOqHjJ+cP
         fQUy9M1NlamUWLWoIoRg2Ise4LSLHG3gyLxhPal+JHw22MSO7rKHCHaFs5auGjiXx4Vz
         k263gO5H5uMHEVc25fMfd/QbRa+X7IR5IfRIDT9sU1shtza+PjoCCInUH8bIhTCO5Bby
         QdYPZRCOifABD5wiJ01bK6vj47sBK5iSbaxBkAyD2LVXI/xFuYylRElzWLQf1unBfoEL
         Nq6Q==
X-Forwarded-Encrypted: i=1; AL+hErFvywGaKT9MiKwwkpq0I66fmDj31jelVeHrEMAfcD1/ZQisfTx/Ta9Nv3S4iYS724JAruZaG9U83Gor@vger.kernel.org
X-Gm-Message-State: APuU4Z+nQr5V6mTlD+9C2cjWPXsaqsHR/IH+chz9DMq01wmsbKFonQnP
	WRDoHvt9fckqo37gu/ZTUuy9K7p56/vTxmI3FfzBrYqWnKocSdPr43Y=
X-Gm-Gg: AZFdTZcZSl5Eph/ZHFaxkvF+tJoURJabuLQhm0+VVwcVo5KeiTg1RiLbNUa785usf5J
	x36v1gvu3nXs7U+LmnstiC87gkMKHB/zQQf3/lc6r8h/dog6ri6rX7VAcd6FgTXnwI0IsvgsGH0
	SE7A6EM33jHdPQ+rG/YmtkWs0Kb/xlaf7GH7RwzOJPcl025+ndAOcFp+wv0y4a6geckyKXcBW6r
	yfmR677ThOJ/dAKiW1+BuOs+DlpkJVzVOMz7bjp/lcea0d1dmaL9+vFh59tQ82CQwF0E5w7SSYv
	KX9cCPqEUmN+74hzUBuFXbjYHTVOKTXZSOdMOnPDgzIjmTUYWhU8Qo+KHvkdDo4myBegkOI3n9j
	DUWP4KQPFsfZzkf01YuALUKTFl3xBrwFUDyfLOGCVlGH50sUc/JYMc1kn9gk0PaEOGSKT+4ODVy
	8XAxD+1bqNiC4OOdQWS5oPA+YzntVKj/iqXlhNOQn7SGyrOSnlS5ktBb0S2/TI02zAjJD58KyJX
	zZD1AH/2dYFprUim85mPQmYskcU1JnjahMUKkdBECX2v4uNbk2600HP4ET84SfA8UaWfUOR4yIk
	uhxi/FUrfp2mBjQ6ab+lu1mY1ijUVz15YphpoLJpMYi7VH8rvc6nFFSgVWRUOb49ZDJrsifHeZq
	LTndc79jiryif0KyylhAX
X-Received: by 2002:a05:600c:1c08:b0:4bb:7757:fe6d with SMTP id 5b1f17b1804b1-4bb88804c5fmr792383795e9.11.1796001622384;
        Sun, 29 Nov 2026 17:20:22 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:22 -0800 (PST)
From: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
Subject: [PATCH 1/3] ASoC: dt-bindings: qcom,sm8250: add arduino,monza-sndcard compatible
Date: Mon, 30 Nov 2026 02:20:12 +0100
Message-Id: <20261130012014.181326-2-gianfranco.mariotti94@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
References: <20261130012014.181326-1-gianfranco.mariotti94@gmail.com>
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

Arduino VENTUNO Q (Monza) uses a board-specific MAX98091 analog audio
topology that should not be tied to the generic "qcom,qcs8275-sndcard"
compatible shared by other QCS8275 boards such as Monaco EVK.

Add "arduino,monza-sndcard" with "qcom,qcs8275-sndcard" as fallback so
the Monza sound card can match its own board configuration while keeping
forward and backward Device Tree compatibility.

Fixes: 4ba2678ad03e ("ASoC: qcom: sc8280xp: add monaco/monza controls for qcs8275")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 Documentation/devicetree/bindings/sound/qcom,sm8250.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
index e2e3fc99e6d9..dadefd41ae8b 100644
--- a/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,sm8250.yaml
@@ -16,6 +16,9 @@ description:
 properties:
   compatible:
     oneOf:
+      - items:
+          - const: arduino,monza-sndcard
+          - const: qcom,qcs8275-sndcard
       - items:
           - enum:
               - lenovo,yoga-c630-sndcard
-- 
2.34.1

