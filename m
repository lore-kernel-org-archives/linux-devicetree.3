Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001629;
	b=c31Vqgt/ajJbkYJr8zKQ2/1OHyvqwyhpYPnXvQisZj2/hcaeSg4/1PlUwNbCHBKI/e3O
	 sECXCFzvzX65yvpGvfnEfmcjENKP/6da8xo5IQQtoHyv2mdPz5Rd8vFa4gHHh8YO8pPnF
	 /3EMYY0DWQchf5DSbmxfNIacZTXLBgIHSV+SSob3NShGxOOgYtHET1cX1FXo1EhYFoJdH
	 MkJQzzIh/BZGnr3/syzgiLJwo3p1O0S1ZGR3t6A2rzJ1SoP/kC4ey+Ae3l+sM2AHfNjOe
	 ZGuVmUvtit65cHqgNCkf3CUgrKGxL481k3gW5JzMiTaQCb51u1SJTGbmcKZnSJ4EBZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
	b=nKZPT+ip6uzZWki+TvWTvy68DzNooA5zuSX1wQ0jEKgPzuu8Kxgi/6u+dYORzYvn1/Bp
	 8DJDudorJ/r1a2o4ErzkE8JuCzzXYgI8M5gDppyqsPa1EqIJu55iUn2PS3trbrtwFDohY
	 29zzmlmXdMPpjdRiF5k402e8RozR/ZN2vOZTQfDd5XmIjk1B4UtjbPy0BMDmqZG37WYQn
	 CNHOdt1ph5qLa4WrEc8h3OCLHVmXxAApR55hD7eCfTJnpqPS4O+YmGnAcTWJen6GiDMxE
	 J6EsliRmcIcq5QrSKtCnLscUINu7IB7Ntfel7OWNgKs25+Dg9bFoi4TDBv4u5G/tHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G34jNBOO;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC73606A68B
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 01:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC73606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G34jNBOO
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so82268255e9.1
        for <devicetree@vger.kernel.org>; Sun, 29 Nov 2026 17:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796001627; x=1796606427; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
        b=G34jNBOOzPjwYVLMv+2+5dhQENwonnmYE2zhjkj/AyhXPxPyQV2LV/ZWrJPXE/P41B
         Sr8T5Zjr4IjyVmWhqG5gcYyVPErZY8OuwR71hOKcDWx40AxTJ7wU+EzflQw5H6KUJuR4
         hxAvbhj5uB0VySphvgA+n3iOtpTIFpeuQ4SYgZuv8ys7xi6uumYtBQdOB21LH+BoVeHH
         wfLjksrOm7TG7krbGIne0AqZuiLwbOocxW6r/r9lR8r8qbrI+kIjAN9lE+S/74cLCDr9
         0k51437r0f8iZeRQ7TnWWe29gTy27w83fuWCpYvyh1isKVeZLbmWbaoxSdyOfCCaLuH7
         yl7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001627; x=1796606427;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HdI6uBaamdRhMJA2PIokQYPCoAzZu5wWr6zccfgAHnA=;
        b=B0Qu9NCfDKzqTgoNIYM2/o7G5BhYspbCLZ5TmrWHOBp6MR0RRFaWAAOfdaTxkiBH/r
         zJGYxRRUoXXTnymW3tdSgpl4PqxUU+ZblHRiqIqz4XgN3Ur0O4s710X3Sy/nkrPslTim
         T02c8VTVIuVgsZpDrFo7SnwCW/qWJ+7m9kF9oeoGCk1eBjTRCUEwnBk2YjCH6D70Bg1T
         FuwLpUz0eH0ML8zCDPKR+Oq8zPrpg+XcPG5Qzbbj27KrVudi2htAjjeBb7vqYzUXhBI2
         smCV+0mRjOs49Nvi31Ak369U/AkZ151LUPlfKUkj45yNO7qh9h3ZrtACxLaBlwEmzFsm
         YBEA==
X-Forwarded-Encrypted: i=1; AL+hErEJml20vLECb9BiH6/Zl8tZe6dO0Vp+CsZ5r2A85nZLj0Y9sa+c7muX3Dj9/fI+tmWCt7+sJZhaUjBX@vger.kernel.org
X-Gm-Message-State: APuU4Z/UaGHsyzcGVCseSulLTyBhhj8xCabPs204QodMW+UaBrUM2vfP
	Ao23kxHX7WOtN5ygaaQZpcJdKyfTzq4ayfSlgg0ROFZM4bJqv/dyNHg=
X-Gm-Gg: AZFdTZcBebSkWeMMq4wXGEX3e7BwryCyE+ceoaK53qT8IfMjZz4BzGemxzvbIrj2rFW
	v/tFu7KTEQAkEkHjFRKdYW9oPi69AGrBYQlDTPyJH6Sh1OX4CAPMpSxnCD9LP/7VuSFw32tOAyb
	v+XTlkB733YYaup5tYRxhUyPhFcLcpSwPN6h0uRU/FdR+Q/1Tz9Wt4+pQGan6Y3J8msU33zzFAY
	vgksG3J8MRN1geZGf+uZgWjq/jrDEBJy3wnNHMFPD6zLQHYwDGgildgvhQCpdBPF9zWBVdSjrr/
	lWPTIyD4Wp1AnEZuRG5yBIzq2GKhS2RlkGWroBRrsIfs5n7MXk2JsyajmBVDJp2wAOC0NlZ6eJ4
	Lp/eRIuUUfA+qOF33LlUSMNwcyNmx5FZcfEIo7csmMMHETx9uE+mwZCHJCr+bG2DHPf7fJKRlxe
	ssxYM9uSfFlswQ3BeFwdSFvO/havEQ6LnE1SFGaxaKGugPU9tXUfBWwe3yptcwVJnBIG+dnpwI+
	D/eiKu16V9a0Rri8FUJUupLaL6w3LRGi7CjkCDT+cD4SznbccZJzZvV3bz82+p0Wfbjjyc4HU8L
	6gO+zPUX5A/BBiZAv8K/EyLdLBSk0q5NUc8gSuOmaZIiq+w/0QuqbGBNZDekMp/icJDqzLNL2iQ
	=
X-Received: by 2002:a05:600c:64c7:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bb887c2697mr633558805e9.3.1796001627219;
        Sun, 29 Nov 2026 17:20:27 -0800 (PST)
Received: from h7015t.. ([193.207.232.28])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853368d3sm860513975e9.1.2026.11.29.17.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:20:26 -0800 (PST)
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
Subject: [PATCH 3/3] arm64: dts: qcom: monaco-arduino-monza: use arduino,monza-sndcard compatible
Date: Mon, 30 Nov 2026 02:20:14 +0100
Message-Id: <20261130012014.181326-4-gianfranco.mariotti94@gmail.com>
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

Use the dedicated "arduino,monza-sndcard" compatible with
"qcom,qcs8275-sndcard" as fallback so Arduino VENTUNO Q (Monza) matches
its board-specific sound card configuration without relying on the
generic QCS8275 sound card data.

Fixes: 70e3a6120ef7 ("arm64: dts: qcom: Add Arduino Monza (VENTUNO Q) board support")
Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
---
 arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
index 940a03732eef..004b847e8571 100644
--- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
+++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
@@ -62,7 +62,7 @@ hdmi_connector_in: endpoint {
 	};
 
 	sound {
-		compatible = "qcom,qcs8275-sndcard";
+		compatible = "arduino,monza-sndcard", "qcom,qcs8275-sndcard";
 		model = "arduino-monza";
 		audio-routing = "IN12",  "Headset Mic12",
 				"Headset Mic12",  "MICBIAS",
-- 
2.34.1

