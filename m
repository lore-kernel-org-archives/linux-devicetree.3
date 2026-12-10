Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933840;
	b=UkQuQJeOLs9JFQQ7Tl+WBdgYzgHom5PmlzR6M4KkmvXpYJmr1kGx6Kn4QIXXbvF82MtT
	 UG8XylQYPYqFftQKJChfnAuxOjn4OEDgtY9waEBOKFJ8PkYe0rSGtxD5v2LBg8TxcoUWx
	 azl2cjDF7fjVvhhBdEwkIE9LNO5b88ikpU3dmZNq8WFHoTuNI+zNhpm5SL3TlCGFMwVdl
	 Y/gU+wTK4Ps+L/i8JmvqT0bM+cZ71WgUhdCl5gk3k12QAth50OfDwzXZnBDzb7gsYPDMB
	 chp2TfA2pOW0vxKosN2HkmQhcp1yok+yHgnBrmOWUYD2Zu/x9k2aJkOqL+gg+bTK1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
	b=MY50e9YYOg95szlMFN1Pa1LERQkk6WF12PzXAZHl49X17swzG390tuD2x3k3oIiJ1dQD
	 9KeS1gXyU4Wd7LDxay9aNEojT51N8V6AadlyJIfa/KkxGCJFlG9vJvwh2uV3LTQTe0xSj
	 NFpF9YVeGJU8OtlgXEq6YW0Q5HrGtQP/jIcCOCv3CiE8TGqFXLOsYv0NIYGwJuUvtD/wr
	 9Ap45VWoB/zbP2CJw+An5YZ6FE+t6gzVTIGsPEexDPZrwIy+kcAnwZfgrhAXDTSYLtVCq
	 jSty3oMGpRgYOQoTJeiQbur0PDdZRaVEvbVF5agkk64dUVTg7qGgsIZLkAEhhTO82Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hC0ygIPT;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17436606A685
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 20:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17436606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hC0ygIPT
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so475944c88.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 12:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933839; x=1797538639; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
        b=hC0ygIPTQTolsQXpsceGuGbG8AVEVRcB18aUk2zu2I8UGuiNsEZVLhLXC/UHmACfVT
         n0PHRQORdlruQWpiVyFyqOLljiTmrW1pGSxgBL9Ac+bJhqFdPrgJot9TvDXAvvIT7i2V
         d34eTpnXutwP57x+L6UwRzkNm9L9HY6YPZzfzAlQuYcrPya7LLsKA6BlpO8ZMZWp91Ft
         N4KvoyE6J78o8CXC3odwfTJ5Jd107v1KG/vt38pwEoaDyszVHmh5+LoMbVXH8RMujEJx
         Rb+C4abnIjiYn1CSbRydoOeYBHNnx9XRTbQ0ZkG91hPP6javuTTBQOKN1cl88galmelZ
         B1uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933839; x=1797538639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XYsHkPjzQgIm8rz0/nzpRXGmbbQyC+wUFRqtQMI5oUs=;
        b=bTQHt4Qmo9YV72JhLClG2g7EpMqWhyIJ0UopizN4tg/TMANrv1Hhu4bwuEykX/QKYx
         n+VTkdtwSLf33gJLkq1QQ56hMcYeIAsx5ZBWI9rhO2p0Jb9sbjjoX3CsT+stjCxdi2bf
         IhsZ3wAi2HThmNYVC3g8v8yaPyEAPqO0v1YwAx0CFYpUNWgs29x0Ye3fA4W45oVkrY7g
         azVa7F0dKhn/2W4AVKgf365+0vSbO5uVufLo4d2btJLKzB50JGizFatVyalXzV5r1yw9
         jpugbQS1XzT92UQ7yajDRbV6IXmtVQlqED8qjP3wSDk7/M6OuNzZVNwj1poRCqLX3N5q
         CMnQ==
X-Forwarded-Encrypted: i=1; AL+hErGlwmw2orZjbieqErrgKudFytSs7uPq/0HNGncqScX/n24miwzc41RignT+LonnK59z5oFcLcdQdLlu@vger.kernel.org
X-Gm-Message-State: APuU4Z/IF8rtYpqliNR51nAA7s/lQ+UPo8UwfFyvsn8Imh1L715Z3Dd1
	TiA9YHYMVKQQ6HPAI3eLsQplhFXJXAt/ZPb3AH/bS7PyQhXBSczp9Z0Y
X-Gm-Gg: AZFdTZf6VmqUS8OMn7W8KokCO1Km8MbVziL0xphDyJjyD1yTSZ7aa5AhI3OnitW1boA
	dL3E8T/4gT3u98MM93g42BedOlXCavMqF5scZSDZzksAfuXxa3BmGqu0yC5Uj594ZfUt3hHKDyO
	cSTKF8qCz54KhiKa0adIY8FCMcmqPZO9rjFYWd1HJ8cL8SrMUb9b8Dgd/KtcXrkGRe8P4XcfLTg
	P6bdObpsm2kd4sio2Gf/B8FcwN4OF2xdKPO+Iwz+dGEqvLQz8isoHr6FTfj0lEyblSTHN6x3RJ/
	IHLGIZXBQXOdDqJoRL3n7nLxIVqfPK0MCB/CfHw1M4zplaNPqutIRwsO5ntRw7wqV/TYzJEMnTh
	EitG1Zw/fExYoYEiZ50wDzNOt/sDZVoeUZFtwsES/qA8kP7fl6VWOYSbLWwVWVMfm1GQHjkY9mL
	d4MK6M4U1ZxBTt/AB8Z1t1JomFsOpBaR3wn4HVRS68f67bt60IgaI2RsfEUslqLI9cM0GpP3ByP
	NnRJ9mNHVsM086G8kBzJBianp1pKgXm2UvFgr/NsWLj5kzDXIS2ECyIzqPVCjzsI6AYActPIxqT
	uXvfyQFQcHRp2mbNAarhuUrlnVk813wf19ZW89ddUV3kJK3Qy0s8jWO+serqfD5i1GZricoXCig
	dQzC40B6PpidXJQbAMyNYH4YUOhrrJuCldl0Rmppanq6uavGdQSPbggsEVGVEmpG6m1rZj06bFm
	iTBNg=
X-Received: by 2002:a05:7023:cca:10b0:1b5:c7ab:b57 with SMTP id a92af1059eb24-1b614e28aa2mr530525c88.17.1796933839100;
        Thu, 10 Dec 2026 12:17:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm786758c88.7.2026.12.10.12.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:17:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v7 4/7] dt-bindings: clock: ath79: drop ATH79_CLK_END
Date: Thu, 10 Dec 2026 12:16:45 -0800
Message-ID: <20261210201648.76083-5-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201648.76083-1-rosenp@gmail.com>
References: <20261210201648.76083-1-rosenp@gmail.com>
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

ATH79_CLK_END only counts the clocks for the driver. No device tree uses
it and it is not part of the ABI, and it would have to change whenever
a clock is added. Drop it.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index eec8f399b9e6..27e31452544d 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -12,6 +12,4 @@
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
 
-#define ATH79_CLK_END		5
-
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

