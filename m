Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996336;
	b=yiClUJY/kU/av0WYO9PlL63hePQGr30iZaxL1xlYW4oDxkRR4ux2ZhQfTKKInajRiD88
	 7MwVClbxHZ18AYKqZbERmXQDljrLMAa+RqeZUD6H27w6W1NdVgozFpE9hpxVXR7RbWXWE
	 56rml1jtPzoJOAWcD4bPTWcSzu4W2+vPauSf9vhRTvGK2uq+vla42uyKismI2L2wa5u9E
	 D+cCmnQ5mf6vV104v9dubgpiIEYKOw9hj0cC+QYwZLALeVxPrjhHQY1Wk2fm7g0qSUAJ7
	 LTjmYtlZ8HNodx1pFFEtXJwWy4Qz2l/udPZ58w0JJuZdJqwjmDBZZD2dQbKk06GcLbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
	b=eqO9MBmXIv7yJiXfrOKN0wjEYLRbzuE+P1ndzWyRlcNVQafHyJI+RUZaek0HiOKsju0J
	 CljhwqZbNisnCit3o7jSNw4bUdaPcjlYq95tUs9zT2id7ajav/gSUTsU9fdzznrApdVT+
	 xCsd1C5nnGze/HD3rV1P0ZqAbCMv2r9LOX/FehvRye0/VVvuCA1FHQmBP/+aFYirb1eDv
	 c3mLHCyKtC6PnBMjh/jwBvifpczNa3EfPjXUZhxao7xD6PMggK46gx3wWoOYo2id8amOq
	 +8ju6leqxzjhfp4Kbl6TR8WaG9qdNWD2/OwtCy27uuCrsvsSzH7pk/Hl38aC+ztIgJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJv3qHYT;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BEC8606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BEC8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gJv3qHYT
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1525052a1so324266a12.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996335; x=1797601135; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=gJv3qHYTrGvhUjaGrDSNArAll2QUYU4gpbF5uedtt63yqhE2sM+w1/jTkDddzuxAym
         39lUECyI9AMvieMB6vqc6ZpY3+mUZMuSDw6TtjwhY8oH/WvYo7Er9xFJqtQBTY2vzfID
         L8juHKYt3rGGV5ShhBJ3ckCxJ9Hb+mAOGrkAkBf048Sq00O2VG+Lo38R3hWmWxAAFfYE
         nlnOv06S41fW573UdsHGlqqf9CdqlOOkJ4P3QyilYDdbFxnjixGVXPn4ryff4fKFiaXz
         4uxYrdincOupKNOwYKFf/UtItXyuvx97GjQIez/Iz/S1CnU7wz/GQPwy1f6oB0IMr3i3
         g9wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996335; x=1797601135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ev8d3+xo3xhDELRSOvURnSYyDkv05Teh5t0TRLg5EnA=;
        b=laCNlwpVVtWdcuq9kYoJzzCE0Ry7MxCzxwgCBIATycdpcZA2tmInGthUeIW8F3qI6K
         yLRhldlh6VCRNriY45ugGlIDLCtX2Uz5M4PVTl4XyxRXsFXP7C4RRh6fduvQ3XgoIX1c
         aUO859OFBs7YbddPpm8uU+7J8DV5bFkjgWC9c0WrvMhaT3hQn97cUwHnF1XSKxxa6+JK
         H6lMXwmY5Z0x6ilsvkR3BYvcJuavNOQVn/IH9Ehsas2XnSJiRGGD12h+doY5j7e1V5YD
         Sefs05zLOUmDVj059ZA514zjK5Hs1rDNkJFuHfV4HFKhBNf9VtaEWamG+hQTon+kBNtV
         YP2A==
X-Forwarded-Encrypted: i=1; AL+hErGgXKaertv9suj9ZXDFqbAtXbd+Iyfh7cBN+8kQ6xkiboFrM+F2Js4QtnYt/qNYwBsF9iXk3F7GvqdA@vger.kernel.org
X-Gm-Message-State: APuU4Z8XA1FMlPfeQoklz422f/Pfjyut1cSZEjBUZP8Cn2DRAO13B5gF
	43FI90JvPtJBR9MCavjC2JT66JbuMFFbX0PZuxzKPzbR3WvPFzubK5Ku
X-Gm-Gg: AZFdTZfL5wGto4eTocOsbjsEbfvunU8qvwbm9BkEL3X1ipoUm8SZbb5nZYW4DtgBF98
	fOrTMv0IhyuS+BpEpXDT1vxDgqYUyQ70YZ8U2WXuiW0tZWy0RBWa2cp+lEhUoDU12gxwUMhQTks
	uJTyMDsrM9B0nptBRp7nS9o3IjJnxvG8+1slrRFNNUegoP0F5Xz1CJbJvExST/ilW4QOIUKlTAn
	yr4XTObfJwE0WuuzWhP/9pJJaPdCjT2NHq/g/C3beQn/a+LLxwxJYrjRMn8Kxec4oO9j21ibPij
	vtVmMZZOUksd1Z2I5imUFiA/t6BgJL7S7jNeRChuVQL3/yMyJqKk3GXnJzoGuqfO1bXswpnxBNk
	iqFm8hci64e5h1wQWAuf2d8uZw+ESjvyTFoUQLWxj72Apcu6TExrPGlpezbhwXhCgs+PvYE4XzN
	E99G07D4w3QAJprfCKccKu0289sVnqHnGwjCkAv3IN4YgnSxpkCrqhfocUx6EJssdFu4qOfpC4W
	q/msZWKtmJHPL9vrPvJwsokuoLftL4mZzpQqvJjV3jqF3sGKbwhOcXHE9QAALsfE6UsoDGKuqCY
	Hmgptq/BB53lBdsrkZda80+APmBH69GUCUIM7tXNyU7gRAoeMqIZVu9/zycxwNqvBH30FSLbTN3
	D0VLv8mRJfixQCVr3lDX/srTZNE4fx98cG8XgHgDwhfVqXTk0Qw==
X-Received: by 2002:a05:6a20:7d9f:b0:3d3:adbf:7781 with SMTP id adf61e73a8af0-41f31272710mr2946246637.22.1796996334663;
        Fri, 11 Dec 2026 05:38:54 -0800 (PST)
Received: from localhost.localdomain ([2405:201:301c:f8cd:2945:4431:52dc:4728])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195cab41esm1684170a12.27.2026.12.11.05.38.48
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 05:38:54 -0800 (PST)
From: Aryan Sinha <sinha.aryan03@gmail.com>
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Benson Leung <bleung@chromium.org>
Cc: Sean Wang <sean.wang@mediatek.com>,
	Louis-Alexis Eyraud <louisalexis.eyraud@collabora.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	devicetree@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Aryan Sinha <sinha.aryan03@gmail.com>
Subject: [PATCH v2 3/3] platform/chrome: of_hw_prober: Support trackpad probing on Tarkin
Date: Fri, 11 Dec 2026 19:07:43 +0530
Message-ID: <20261211133756.18950-4-sinha.aryan03@gmail.com>
X-Mailer: git-send-email 2.46.0
In-Reply-To: <20261211133756.18950-1-sinha.aryan03@gmail.com>
References: <20261211133756.18950-1-sinha.aryan03@gmail.com>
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

Tarkin ships with either a Pixart or an Elan trackpad on the same bus.
Both are always powered and expose no reset or enable line, so the dumb
prober can pick whichever one answers, as it does on the Corsola boards.

Signed-off-by: Aryan Sinha <sinha.aryan03@gmail.com>
---
 drivers/platform/chrome/chromeos_of_hw_prober.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/platform/chrome/chromeos_of_hw_prober.c b/drivers/platform/chrome/chromeos_of_hw_prober.c
index 54d894161..215fa9adc 100644
--- a/drivers/platform/chrome/chromeos_of_hw_prober.c
+++ b/drivers/platform/chrome/chromeos_of_hw_prober.c
@@ -111,6 +111,10 @@ static const struct hw_prober_entry hw_prober_platforms[] = {
 		.compatible = "google,steelix",
 		.prober = chromeos_i2c_component_prober,
 		.data = &chromeos_i2c_probe_dumb_trackpad,
+	}, {
+		.compatible = "google,tarkin",
+		.prober = chromeos_i2c_component_prober,
+		.data = &chromeos_i2c_probe_dumb_trackpad,
 	}, {
 		.compatible = "google,voltorb",
 		.prober = chromeos_i2c_component_prober,
-- 
2.46.0

