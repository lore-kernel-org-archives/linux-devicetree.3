Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374369;
	b=zcDgUfZri85l8QsiJ2AnrtsyYc/E8hy6snLXrScsEreAVhflOaNnFN4TXsroIIDKIKaD
	 CyPNJd7nPYLMLltmHHTUFIMp9ImBytCLHdIXA2F6n0qdLhaMjVEclMSydsik5qL0yDoKm
	 Zgm3RfpinU5ok2mg+dnQ9EMagRETVZkyKhedqT3X0gAVE5d8UP4KjdDACMvPKrlwXBTeL
	 0rXRVZjQeM10Oo9S1Smkxb2g4m5jRJLYQC6oPbPC20oAKIXz+x0A18nMVC3CNixuQxur3
	 9+4TKH+qWcpSYcGM19nqgXs2sziPC656+Gdl6pGzsEiu3cbWFctae9XWkQ6HBDj6uPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374369;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWQd88oaLQPSJLS9ymH0pefPByhsnaJsrzdl+JTDnTQ=;
	b=jNZwo0/sX++25vo9TxBl6MNPDPY3PLqTNuWTuCA7nyAq2guHaIZByomcjRAJxisfNGG+
	 Kgsp7pTKnt/OglngMPk3sq69W7ETBn6TNvDvNHPPRp3+ooG08HqcpOWePr5iP9XAJlSRn
	 NzrsSLBexPUYSYJzDmplWygcsUPiili4Cpc+9vQQpq/ekJsk+urJ7ifuarXfDWJTcpbgi
	 B4zz9pQMarchL/biuFhymgyoliqHJUqJ4xRDyxcbu4tGM/BzjC+ya8wjfessM6wuR9gSD
	 mJnJNQ3Wid72svXSddreVURuL6s1L7HR7EuJHAx4+Xo4MFOADSWll6aQM7iH8tJj5Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaAHC9Kx;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDCC606A6B7
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 22:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BDCC606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaAHC9Kx
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso12632325e9.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:39:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374367; x=1797979167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWQd88oaLQPSJLS9ymH0pefPByhsnaJsrzdl+JTDnTQ=;
        b=EaAHC9KxlIvwFoq59RYCqdYOrSnHWQFL8YpiSOpk1B272uMsCgJASJeKOfiBvijmJT
         POeJh8/Yr9o8dyDoNxJ4fL05s6dLOKa3uCqTSBM3jWK/CQxc6S+d6WLWFfJb1gZGzZ3H
         chRpk7f6B5sIObhcWcnbFDYJoEBS2IgFkxGbGyoIgdv3XOSWoQ6feDIUz4L4sETJ26bM
         XySL6VRuDGXOmYa4lz0PPcCBK6gbAz7pLQH+lEPxM9GkKINmo5b7DCGovxtP5PSvTAqb
         HPE43nrsGw3IuEzO0A6tEeEDeSQr6PnmAF5pFJ5qvaHDm/Xr0LU3O71SYumvk834uV5T
         h2mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374367; x=1797979167;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWQd88oaLQPSJLS9ymH0pefPByhsnaJsrzdl+JTDnTQ=;
        b=vN60oL6oPz0HfKiJZX1u5mMnu+ukx9qRIOhpcZNpFYq1IrhP24HlJX42mK0gWb1K00
         WoJRr5QY2AQotfaaIPJsnqtAcScwq6U+1JdFi2BuiuFo13BfnhKoiUilxRfe1XpICPkb
         Sut1IS0XUFSkAHm/+jXGuKdg1YxVf7AT1NAouj0aMHPnCu5vu34r2UD/advmga0VhyKV
         nK4DwIVdjBuN5N7gE2oayRBYjMWGNobNf8kvrSc/PjurQe15rcNdbge9jG1B/9wshiUR
         z/eCQ8oTHGhBaum4Y9WIK3+zeUCIFZ0+g+f+k0QOgYJ1Qk6905RRy0WDXY6uY4euQCs/
         2LJA==
X-Forwarded-Encrypted: i=1; AL+hErFLs9TtwoZx3lixKdK9BQ+3hdf6DIUvsu6fGUenwPKfEcpiKX4FstRapQi22YtbE94qJQpgiBIXw2Le@vger.kernel.org
X-Gm-Message-State: AB4q+uHHZyPHzBl0XNlWhOEcKU516ZOsKHoOyGPB8wsfMMpxG8njd+lI
	0KUDnjd7jkq55OcS/cxKHOkXcF6p8YjCjELv+WNJ9Sp0d7dD/SdKwZOm
X-Gm-Gg: AZFdTZeFm6zpHAd0o7YCQU5vYlGr16f+PXnsaFVbN4SVD+6cKjxzwbX9wO8x1sQBL05
	EttV/9ejFR+tCGLlMOOhgn9evev+hR6d0ZbAsIjckJqkCKGEaviP8lmWzKnHRaEdwGdOYNpQcwS
	thO2T1uTs7+1j1B8FYJ/MDfi1EbSzHaHw/CyV8HzlJQ8+CzKHyU7tWwCotJYiuCV2paZJHvoBaZ
	R7bKzRFdSrvPb8XcVlRvZ3g2ZBxd8RGX66rqz998e69nuvppLw2Tc5MW1Oduuc4CR8yklN4LcMe
	TgIaUIxdXUKRQQvmcQBmqGmdlp4jnYKe9ZOnaapVj5qxpPmpHghfgY/WVEjpFmJbQOU7wekHzyP
	CjPBEjsm8wbj9LQh1xqHdIPb2QGYN4EjZ4a1CwjFwLn7tYvYXo4hrp23258hxJHr2Kn1dDTyyZR
	mXVkaswoeYWYNxp4sc9NgnjPrLo9Ub8nTl/2l54YACr8PM7gI6g/lZTuRHcBk3adtr0mD4sRwW2
	WdX8240WPyJcOOMnMd1dblDlWcxdH1P0utdLWc9js7A506v+ReFUbdF3ElkIzt0piEi4Iceltxx
	DF31610Ksk0QkhwOVoHQ7P+YqYVICO/wER/5zDAePlOrXPdw
X-Received: by 2002:a05:600c:34d2:b0:4bd:9057:57c1 with SMTP id 5b1f17b1804b1-4bd92c778efmr11920845e9.1.1797374367501;
        Tue, 15 Dec 2026 14:39:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:c600:c50d:f66:cf58:3d8d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf694sm1307249f8f.57.2026.12.15.14.39.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:39:27 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: linux-wireless@vger.kernel.org,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: Arend van Spriel <arend.vanspriel@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wadim Mueller <wafgo01@gmail.com>
Subject: [PATCH wireless-next v2 09/10] bcma: core: Pulse FGC after reset on d11 rev 128 to 132
Date: Tue, 15 Dec 2026 23:39:06 +0100
Message-ID: <20261215223908.177979-10-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215223908.177979-1-wafgo01@gmail.com>
References: <20261215223908.177979-1-wafgo01@gmail.com>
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

The vendor ai_core_reset() calls _ai_core_reset() for both master
wrappers. For d11 cores rev 128 to 132 it clears force gated clock
right after setting it, and pulses it again after the reset is
released. Do the same on both wrappers.

Signed-off-by: Wadim Mueller <wafgo01@gmail.com>
---
 drivers/bcma/core.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/drivers/bcma/core.c b/drivers/bcma/core.c
index a38a9fde140b..cf544525a1bf 100644
--- a/drivers/bcma/core.c
+++ b/drivers/bcma/core.c
@@ -88,19 +88,41 @@ void bcma_core_disable(struct bcma_device *core, u32 flags)
 }
 EXPORT_SYMBOL_GPL(bcma_core_disable);
 
+/* d11 rev 128 to 132 need a short FGC pulse around the reset release */
+static bool bcma_core_needs_fgc_pulse(struct bcma_device *core)
+{
+	return core->id.id == BCMA_CORE_80211 &&
+	       core->id.rev >= 128 && core->id.rev <= 132;
+}
+
 static void bcma_core_enable_wrap(struct bcma_device *core, bool second,
 				  u32 flags)
 {
+	bool fgc_pulse = bcma_core_needs_fgc_pulse(core);
+
 	bcma_core_disable_wrap(core, second, flags);
 
 	bcma_wrap_write32(core, second, BCMA_IOCTL,
 			  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
+	if (fgc_pulse) {
+		udelay(1);
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+	}
 
 	bcma_wrap_write32(core, second, BCMA_RESET_CTL, 0);
 	bcma_wrap_read32(core, second, BCMA_RESET_CTL);
 	udelay(1);
 
+	if (fgc_pulse) {
+		bcma_wrap_write32(core, second, BCMA_IOCTL,
+				  BCMA_IOCTL_CLK | BCMA_IOCTL_FGC | flags);
+		bcma_wrap_read32(core, second, BCMA_IOCTL);
+		udelay(1);
+	}
+
 	bcma_wrap_write32(core, second, BCMA_IOCTL, BCMA_IOCTL_CLK | flags);
 	bcma_wrap_read32(core, second, BCMA_IOCTL);
 	udelay(1);
-- 
2.56.1

