Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797262337;
	b=l9LxmHesvMrPXVTeRLDwt6dDw8BOmea748nMCiVNmtp2ahA+YKqgMapsRjXxjDvtMjpW
	 cpydvoF/sdU2ey5Hbw2OCra/AcfpqgVUDMsP53nuxf3KqMO3mV8EAhMTqinF6TSX+UtF4
	 8r1j5vZoYr9CHnDwF0Eb2K3X5fTGDa/h6xY5RHPNAi7hBQqKO6mcHPrAuB2w7LPGnllQf
	 RlpIiFH5SlOxr1UBGr5sRaulWfe/uyrpLgfccs58jSpqCJ+B4g/brswb7Ach2oHX6x2rw
	 bsHmqtWrePthk6AwBzgYhZKqJk3A6mQMxEgr2FjdGYWgxRWRomXxLxXCUWM5WRu1adQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797262337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=JvnerdQWZ4CE/GG4L4qJapyBUXN4//paRsVyWj3ezWU=;
	b=tK0dH7LsUSdCLi/Vp04raehbYs3P4g0cmnSJLfgVanD230IIhy11CaXIh84PcHGs0h0R
	 Q1XJ0rtZSTURK2o96M9fFWCS1ozukmDuChwJuJ0vwtzjNTzXIyCiO7weEhFM32AbPOPAy
	 mGpzX0A0w3E6D9KaWEI6DYvfxt1bAyiTuVTDi5Vr2wQkESTC2qy4HAy/incyJ/RaVv5/h
	 j4eQhJc9+yc2veoQZCneAoInSef5KZHa54nwFbvdAMfY3m0S8Bh/KDHsTKZPjvhZqaVVr
	 LBJZnF3r/dy168bCTyqtvlSkYXuYjUgYhiQ2Tx+Oc54VEzHN0JllK3u4/nN7iF44q5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UGA8KCNd;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3251F606A330
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3251F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UGA8KCNd
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4e2fcc300so34220217b3.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797262336; x=1797867136; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JvnerdQWZ4CE/GG4L4qJapyBUXN4//paRsVyWj3ezWU=;
        b=UGA8KCNdcVhMIwG824a2p/j/qXzSU6ENL/18ilowIEJsNzJSeKMNG5qXmP3o9zQRNZ
         lYJcfL1FO6EzjrJ2YeQnfgyjkKuaHyx0ygzxg6jpVvFkFqsgT36wGFjGebq/WjfIPwIZ
         QiwKBzcSkMq4HcI+kdPiFrhxEm68Gjus7IGVo+VBUcAATw46hzoInfEIYtlaZM+Inm3y
         +Fs+PiCcClc1cDanHO1NpanEzDHOZCzgjcW+MoQusNQHquGWea+3dJ9jySZMN+FmMTTI
         KIVebB4rSLYLf84ZqFr4aaWuKJ+/MJw7xzQWHDPyrQz7Nmut5Sqbd707AZ+rqj/uleru
         sHzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797262336; x=1797867136;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JvnerdQWZ4CE/GG4L4qJapyBUXN4//paRsVyWj3ezWU=;
        b=HAUV9FnZ4LZEed4woTO8bZJRzyi75E0WDGBa2EiA05oFtzR4g9/784kMlo2WIRsWQy
         tTHqef7yvWYzjOejOxoaL03IlH9qYGQUkVjhPMPlNnx+fM/VyFuycdLDwOfnOwD45jS3
         OcuAp+DU8rnWdugHL/QmUBcQtEPARRZCPe0YjwSiK5vYcK3GgLcfjEjW9EclFDSapNFn
         ObVEnslvXnL0UXooK9wck2HDKzBbNnVJRfzEaDTid+nEJHFoE6FjFNUHCbZJUgGa8sNT
         Q2nODWVRiKvBFT9aemOuMa5y3kiSp7pKn4S7oHE7FKfxNDicGhUlJobkBveUp0arWGsr
         pK+g==
X-Gm-Message-State: AB4q+uE7C0s7LJLWDrghf6kMOz8RILMSi9MOJ7wBuaOGlCZVbYFD9SCL
	XUEUZ+5XewjCc3Iz9au3Pw1NaxA5FXwbjop15eGmMp63NnxjWLNpXb6R7OcypgJj8/GpTrh340t
	ghfVc2+uAkg==
X-Gm-Gg: AZFdTZfSngbksYRky56dkAxjlTzUqK1f+zX11fk+x3lSNwcALSG2vaRlCF+1p+gAIA3
	ue/FodEYZpru6K6RfGnZg1BWdxvGILhcgedcDkHmRj3w5bsTWz3b+cGSaEWcEoFoknW0g6Qr2qU
	BMs+lPRuiuGZJtIkTaNnLgfs6+0CzygEz9a6HKu5Hn/kyJi+ZtSzF/Gp4skOZU3UI1PiedR63Qh
	SszMOT1koFR/YbEeyZLgojSwup6J3S0lnAYsA+EByOOxj0hqedtyc3i2SaM07P7+SaAd6KL/Cu5
	rloRaVi2MkCpMPuhNE8ATTc8kKedxBEHPB+VuidW4igBRm92sKXvUaxRu23C7nN2I0Qcc2dBibc
	tuzLfxq92g4AZnJWx4AyhcaS38JaZ+alM4LbDn+cefenvniBUNsVZKSPIcP2DhuWpl5YTn6qpKz
	+3TUAy2Ydo23dIrzDCSfN5zbX+oMOqg48wYA3Q6XiG05j1j7i5M4e3N0p8XMJiMm4Nfk4mp1zhU
	tBrB7tWOfwPAdLcrCpS3xUFN5TtMm08O6hSzHJp79MLX8mfwnfTQJVVD7VP1W5GAe7PCHiSIKGW
	LRnfT2+L1W1U+3PQZg7p0oqytndgPsre
X-Received: by 2002:a05:690c:e142:10b0:8b0:ee4a:326c with SMTP id 00721157ae682-8b7776f08b5mr19795407b3.111.1797262336277;
        Mon, 14 Dec 2026 07:32:16 -0800 (PST)
Received: from [10.0.0.41] ([2001:1308:2636:dc00:b270:c094:9396:69b2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b77b848b3dsm26515837b3.35.2026.12.14.07.32.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:32:16 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Mon, 14 Dec 2026 11:32:11 -0400
Subject: [PATCH v2 2/2] arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable
 NPU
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
Message-Id: <20261214-vim3l-npu-dts-v2-2-5d6f92845a08@baylibre.com>
References: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
In-Reply-To: <20261214-vim3l-npu-dts-v2-0-5d6f92845a08@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3

Enable the VIPPico v3 NPU of the S905D3 on the Khadas VIM3L.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
index 4e1e9a502666..fbf5136c5631 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
@@ -97,3 +97,7 @@ &usb {
 &sd_emmc_a {
 	sd-uhs-sdr50;
 };
+
+&npu {
+	status = "okay";
+};

-- 
2.56.1

