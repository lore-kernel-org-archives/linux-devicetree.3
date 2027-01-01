Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798823627;
	b=YrXkFH79tqy/AMfeSSdh9BBmQSbaFbjEmDuTvc7i3MDCDe5R/Ods3Hrdj8FAFW4cBoKF
	 n9oKqA4TXHANDW8vLp69+GfuRuudCZczWq/1bmrLuNTyrrxehZYb1jie3d3I/vcLywJ63
	 ujYdh+Pc+GustI6mjGUfpAayd7DrjMVfHyPE8askqBIiuBoxtYR4iXN/D94YUpt76HV9T
	 +tG6FOPVRFSuUkQEJ5J+vj0lLxVv70S4nMiPY6OBF4E7STx0Oy7bfrds+8FvHBmd6NUgT
	 vg+ofCKDEqHs1XCYnweyZWEERJ+qz2YT2B/Gtk2eWdNMNCO2GsHhauoMX6QJky3ec4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798823627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:From:To:Cc:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
	b=MrTV+4kLL16yHa5Ec1QVxJVVZA8gjyXMYx2oK9d4q1gizF5sQFpMGEzLN+fzyT6MI5VQ
	 Q0XN2q2cTWuADmnpO3AJzx2biPH+taQ/NFndLCnP011GTpRbF9VnYKUe/LX+sfE6gY6A2
	 07AsXyLJFxhx57qmK66dHEHy3K0wgPkkphDZFhkTOLY5SkbpVyaKI7LruEW23XAIf7zTt
	 tw7mP6MF8bhWZahD0QxX47wSFja5Z51AOgd8fKVJuhTChQzHJcICeGSUU15D8IdWrs15y
	 3VZuEtJRRhuYR6HQb+MatqbADAEEXwCwyxwH3eYHfGoTrZliwuD65qhgxBPg/E3KT4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gce+NygW;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9535D606A683
	for <devicetree@vger.kernel.org>; Fri,  1 Jan 2027 17:13:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9535D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gce+NygW
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-56078cd1033so134056671cf.3
        for <devicetree@vger.kernel.org>; Fri, 01 Jan 2027 09:13:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798823626; x=1799428426; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
        b=gce+NygWjvQBKVl3zFWBbmP55IRhlpCKc9/OqsvEv+y50+g13ZZ2PNsoCWBH4TtUj5
         hOf04XIy7JqpGmOnTgPS9ONH6AeZH4RSim0cS+9Q5u0B3Ys0EVpd+NjA/9gRrJqlC5DY
         Cso69+Ka2RbbzYU7aZnqGGMO5OUjwpSY5wOha7CrPzyzlj2+VjdISLmOI38l+RmaWxOT
         zuCFzjh9uddwhFu74ymBBHhnGd1bejlgj5XXzk0D1Sr7yeJ3qGDrwDh4RHTLCUr3RGYq
         zVIcn9Zp51PawTbtoCw4AWSv+9IwV5ucri6/7sfSt5PfbDrqbOLTdW92AVyqZSQQm8+3
         x9dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798823626; x=1799428426;
        h=content-transfer-encoding:content-type:mime-version:subject:date:cc
         :to:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IL6bo/xWXhTe/IwZ41oN7Dps3mI5R4MBBJjhD46k3ic=;
        b=kN/rnGM9Lr4cGa04KjYljuBnBEdoUmgMx8dwDbJHrwj5YquiYIhvItdtliAu9dy/e6
         PeQuOgniqSiqE3iAHbwDAuuHsjj+BnEtJezlf5RWsQeQ1HZEim1adN3TNn4f98Z2Sk1O
         TQRcDzZJKz8Gf5rOO3+7xtW9W+EwYlURYk7CS/sgb+4ixE5ILzDCxN4I3JGHPL4rlS7F
         hdsldaqokc20lIupqzNniM8prkDJhF9/0u8c6OuPhfKG2jDoGAbc2J5l0hyjBZywtgWW
         0iVT1NMbmEPQxW2Tx8BrfkN66RZOO2dWmDoja/6LMaonqO4vPdiPXK1g+P/4XNQN1Zjm
         hTuA==
X-Forwarded-Encrypted: i=1; AL+hErGF7dqkL9/jOelPFnu5ZJXZh8NSCv7cNmt8addjz26FWOqyCtvi1GKXVYQwgCzwYoLPrzRRCnOCwXOE@vger.kernel.org
X-Gm-Message-State: AB4q+uFs0/IAdQ+nRjb/KOQr7EEfHemvDJSmlG3OVBQhVLFYPZ0Xc0KA
	xIgaHQuzd69H9UV302czRj+ulbcgG7HowBUJHcxBdWSnkFAg8md0jglsm5dXdURZ
X-Gm-Gg: AZFdTZdFp1afRJz20vVUbV1AHdVTPaRtxnd5XJYVBFcaWtKvnmH+B6sCWlz6TpqW/hU
	CKAySZTB8uDXmreYLILiqPqK4TV7GY0vgt/IDTkUQcT1kxapQkMLu1/6hiX6nFpvhGssVgRWdie
	8vBq/rUWcJfA53cY/pU44uMGeAjhwlYwA3pMLFM25mS3xmcWOb72ApOmsGWZFkwiMMnrKdUbttO
	4UkI/HCMwrDL0EaQvKJ66E9w0JPgGO+IcoHqkHa7CHubnvNJylTGNSH+pcU6THf+wa966XZtCEy
	dr3qFfDSR9XK1qPSd74lS+wsV0uNVxiRae+XU70muK9nhcRqJaDvEAiPCKgFQ2kg1PZWnukywR9
	yWfxV0P8QhPJO7vP5XAvfrxMrNaUCZ14vhYK+CI4QT05FMantpANfE5Qlb4/pgaCSN3prtx7mj6
	u1tsccXllDAwOTgulLnqcrbWd1ujshfU/HLeIbPqq9PMM88R5kKRZVceddwF0lMSIoWi75cnI/7
	Jeqwa409rKaJhwe7rOppJCpK7bAOPFkGbS47YcGQ9z8Jz50MOTbqbMbbFLrOsup8ZRB+azJ8CIp
	pPjk1hl86mHBDgXtWIjmJXl2ZBh8vmHS0gCPn8QCpgdfKhTceI5DaKQ=
X-Received: by 2002:ac8:5706:0:b0:562:5994:5d41 with SMTP id d75a77b69052e-56259945dfemr109930081cf.58.1798823626694;
        Fri, 01 Jan 2027 09:13:46 -0800 (PST)
Received: from localhost ([2607:fea8:101f:bc00:53d5:10f7:36c5:3f3])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249faef6c8sm272083416d6.2.2027.01.01.09.13.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:13:46 -0800 (PST)
Message-ID: <97f401cd60883a7444a00778eaea1377.leonardobrs285@gmail.com>
From: Leonardo Brstilo <leonardobrs285@gmail.com>
To: lee@kernel.org, danielt@kernel.org, jingoohan1@gmail.com, pavel@kernel.org, griffin@kroah.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, deller@gmx.de
Cc: dri-devel@lists.freedesktop.org, linux-leds@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-fbdev@vger.kernel.org, andersson@kernel.org, quic_kgunda@quicinc.com
Date: Fri, 1 Jan 2027 16:58:23 +0000
Subject: [PATCH v2 2/2] leds: qcom-wled: add support for PM7325B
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
Content-Transfer-Encoding: 8bit

The Motorola Edge 2021 (berlna) drives its display backlight with the
WLED controller integrated in the PM7325B/PM8350B PMIC. The controller
is the same WLED5-class block as in the PM8150L, so add the
qcom,pm7325b-wled compatible to the driver's of_device_id table with
the WLED5 handling, allowing the driver to bind and expose
/sys/class/backlight for the panel.

Signed-off-by: Leonardo Brstilo <leonardobrs285@gmail.com>
---
 drivers/video/backlight/qcom-wled.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/video/backlight/qcom-wled.c b/drivers/video/backlight/qcom-wled.c
index a95eb6736642..49c32b6b30eb 100644
--- a/drivers/video/backlight/qcom-wled.c
+++ b/drivers/video/backlight/qcom-wled.c
@@ -1836,6 +1836,7 @@ static const struct of_device_id wled_match_table[] = {
 	{ .compatible = "qcom,pm660l-wled", .data = (void *)4 },
 	{ .compatible = "qcom,pm6150l-wled", .data = (void *)5 },
 	{ .compatible = "qcom,pm8150l-wled", .data = (void *)5 },
+	{ .compatible = "qcom,pm7325b-wled", .data = (void *)5 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, wled_match_table);
--
v2: split the DT binding change into a separate patch (1/2) ahead of this
driver change, per Documentation/devicetree/bindings/submitting-patches.rst.
v1: https://lore.kernel.org/linux-leds/c8633a6e18596f5bfa1f2e83e42a4539.leonardobrs285@gmail.com/

base-commit: 4282ca8931bba4e3ad7c7ff52be8daca1482aa15
-- 
2.47.3

