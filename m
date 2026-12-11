Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007698;
	b=13YAkpaM1UY5VgDAwUedqWJr1gfIp4qSj0AyPeiCIIcQd1DzXsQPeX6CKQYjZjCXv4id
	 9XuZpfewJF19tGUnGkSr6VUfpK01gpI66M78A50V4eMRtRSdcA23sZvRg4cKlEkibJMrK
	 ba/NpTVWPjmd7ZhvivwlkDxQw6tq5SQTw92kBZ2tIZENeX9e8vHNgHvxQikCSzg1DlJNL
	 4jx1qR4biLzMSbAors8YeAPy7XHPjixhqlTOLAcO7qHwKlW9BmOTEm9JIf5SwTfaaVVW7
	 0YpZVD6JHm8inseSQsxoJTSLa8a6f9bMd7fYGBmRWYYlYuxKVjek4YIqZwhDfkE0Oew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
	b=Cfo2unNLE+I/8j1UUcWG582DBvHwlggbYZ5N3OtrFFAl55msSR36mILSV2DHrjKFgnsz
	 n7ZmCboWC9rpH9oX9jW/gjJ6l4Sd+YboNK1mR14wMp1LQDaZqrZStrXTfz0KplGpp3/bU
	 QkdzFHjbm7gA70GOAVaLS3uJzZdtrBFRg88yZ5axQjds8Ys8Umy0f3lyDNkoy+q18I2I8
	 NDGB5REBSHfDVL6NeHZ2SWSGRjOVgmaSo+gXy0ODORg8CRRQJs1Mi8lsZ/wRW9vhGBWDE
	 jc2NKif25icReFmpCoNcVIeO9OebaZWvBOoFxc2h8Dkwr5QU8lzhiQ6Kxb3AtzQnM1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHk7qNpP;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB80A606A330
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 16:48:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB80A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHk7qNpP
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso528699a12.1
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 08:48:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797007696; x=1797612496; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
        b=AHk7qNpPlpHKAUFDjPUV5tX+DtKY1z5pFgp2QlfGhD76TIrCmpBrlu6sU9K1oCHeMy
         s3OYFohGf+AHgJU4yBXf4/nISIV7Ixqppwtk3RR68apkhf4jE4T5MKsVd8WGcMmXKN3U
         LYfG+5c6wG0c0WdKjJqB8cvvkv8ZFQ9/kD4VsejKg0CjHz17dQiY9QZSIiNvoprJ9MVD
         Ce+Z5Bdy8hPEFSTDaAT8Ru0JlzvtjR7DG0kZyAzyVQki0bTJY8ePk4mLLOVedGAiegl4
         i2tQt4h6M2tdPMBC4sYhIetp/Z69VancGC95zdgQkRj7oO28xMNbu/Azt89EpLCmeHhw
         oeMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007696; x=1797612496;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eQnJUL72YdkbombFbyUkTSw1hRkMoy53k4uuiDJmSnQ=;
        b=Fp5/jv4TPPCyB3ZvFIuyTXtW9ZCabuuYu/l/A4IuURJG1ipYwSUGeErfjYfOCjjvB9
         c/m5OFdHXQtHVu4ibULK1Aq1pN+yO0wZK+nhCP08otfvXraLZzCWIGRTCSvT8TvugFIV
         0gUXaa80hhnsWV6o0N1NOAyO9hhSNuEsS2yjhpi5XoGR6XYyXPW2sD/bAZGixEKdDE/v
         XY9GABig4UlnRxGcGYeg/1vSKFfXqv+wknEPoM2iNjKs5CZ/IIG9tx8/iZFAZr669fvy
         0n0ygAIkNJjwGOrb6lAZvvoVY4hJbAo0A4h/xEqU8Yl0FWRKMthzOTUfg/0urrWsiYKz
         0Ndg==
X-Forwarded-Encrypted: i=1; AL+hErEd8yDHfUO7HmoYi/WNEikIKhgfpLUawmBrX9HGuIy6DQdQnBd71hz36WvpccaOSS+4kioqJM7RlwbV@vger.kernel.org
X-Gm-Message-State: AB4q+uEbY4bykS7gNua71829S4L2/6ytbyFEc+orAJ3E4XiHo7m5gx+J
	xBbeCcOMdYXb5k8c/qJaAmbA50vOD7UoImqAwX+6b6Jz6QCNulvkL1Vd
X-Gm-Gg: AZFdTZd+CyctWcwI9Og6XqcYFw0qCHWuZDxbp/UYAb0PHiYsamyuDZsirXfOHz/5Otp
	x/QW3mmkU2ynjdeArd9WNMg5tGtZFXFpalGwfYhS7IGsKC39LVlASS5AY4SfvRXhJi40rNT29jd
	LpL43f+iUlTgsbeo7kZ6c1JCwcz/R1eNvYIfaPqtr3fX743BOqdr4MtgZcqvd+6FesjhLzW594e
	LRnJsVdoXSgOZNE32eO3VgYGZOORgqjoyt3YbyWI5ekp0K0WNLLqxrXtxAAk/9xCw6mke6RMq/w
	RH+Ntj5xGk0s8rxF6D/452ZMwBm6FOoP7WGjFKM+OpzE6wMP6QP7Wy0yiIVv1BGIedI8StNy7FR
	DrbeKt6TIDWgflShaUxdwiKiNB18FH0un+pKkEXLzf2P762wE3pN97iU+jmyIGA0EKfAG/MffoN
	cvEr1lfV+G6SyoEpsXF1//iqd9ckAoMlWKUazNTEJnMaDMltgV7yeKpx436B+eLT4xP30II2MBs
	hJIIfeF1REWHpoVkBR4dVHGgECIDOQQDbhQuzF8C2akb6pWy89mGz9C3PIiMj1Ecihc30VhkubW
	GVaqpO0qEoxLnS32aylVko9wORfwUM6opjjAodnaSvxM
X-Received: by 2002:a05:6402:1e89:b0:6bb:1300:89fe with SMTP id 4fb4d7f45d1cf-6c2001c0f51mr1436651a12.11.1797007696132;
        Fri, 11 Dec 2026 08:48:16 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c15deb5568sm864335a12.1.2026.12.11.08.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:48:15 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Fri, 11 Dec 2026 18:48:01 +0200
Subject: [PATCH v4 4/7] soc: qcom: pd-mapper: Add SM7125 support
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
Message-Id: <20261211-sm7125-samsung-remoteprocs-v4-4-6373edc3cf60@gmail.com>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Stephen Boyd <swboyd@chromium.org>, 
 Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 stable@vger.kernel.org, Erikas Bitovtas <erikas99876@gmail.com>, 
 linux-remoteproc@vger.kernel.org, Vitalii Skorkin <nikroks@mainlining.org>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroks@mainlining.org>

SM7125 uses the same protection domains as SC7180. Add it to the list of
supported platforms.

Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 drivers/soc/qcom/qcom_pd_mapper.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/soc/qcom/qcom_pd_mapper.c b/drivers/soc/qcom/qcom_pd_mapper.c
index bd050b02afa9..e76ef3b27b08 100644
--- a/drivers/soc/qcom/qcom_pd_mapper.c
+++ b/drivers/soc/qcom/qcom_pd_mapper.c
@@ -687,6 +687,7 @@ static const struct of_device_id qcom_pdm_domains[] __maybe_unused = {
 	{ .compatible = "qcom,sm6115", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6125", .data = sm6115_domains, },
 	{ .compatible = "qcom,sm6350", .data = sm6350_domains, },
+	{ .compatible = "qcom,sm7125", .data = sc7180_domains, },
 	{ .compatible = "qcom,sm7150", .data = sm7150_domains, },
 	{ .compatible = "qcom,sm7225", .data = sm6350_domains, },
 	{ .compatible = "qcom,sm7325", .data = sc7280_domains, },

-- 
2.56.1

