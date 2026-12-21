Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875405;
	b=bu8qgFz8VE0N1jkoneUFh2Yq2QLMwNEBgVQWhKHXN9XZMnBp6y7cw2Cqw6dF5L+Xqowv
	 3CuHVIhrXzJGy4KqcpelVLZ7WPdG0wIboS1zykChA6IyNaTzY20WwGvVQtAmTmh6Ik4Yw
	 kINqJ8sCwbN2XId+BwNvJCX9ofcQQcK13D6bxCHZFtVgxFZF4286wfevOMSXhcHXyqF3P
	 Va4UqNfHKCP3RE7yBaDKmjfydTfj2vIFTkNzLo5QCOljYl6sp3q/VpiHNCmThKxBc7z9P
	 6FKcAWu6frrmMNRxc0evXQCh7W4XIINaB8bzRbWdoYeDhwBE4zte9ZF67dRX+eze0kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875405;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=;
	b=ks7uff44wHbiDyomslSFFIy4NzQ/EJhxWPrO6N+ii8re31NkhryPovnxG5U4TqI+yG9G
	 8Rzjd9KyuxqXRAj0cBFsVnbIDtG6ZYgxsv3RKO8DOtB/+gQxATwW8+R6feGlkzgb7rq2X
	 idWGfuKlkFzOzpyyUJrCjpglFpLxQdmEMzhQb+u9vl5oHOgD95CqUhLGNuEHvtKTe27Bx
	 2n/NKKKLMv21Y10/K6VRi6mcCptB4zjGy6IJZzuZ6KPpWqJ1PDEswtfkIPh0BlwHkfBn+
	 fCvsFERsdNTNcpBK4Zo6qKIqehEVstAwSQ9jEoatCY9L/wrcc7Ralezly96GbIu8ZgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30676608EBE7
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 17:50:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30676608EBE7
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4ed488691d9so2296101f8f.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:50:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797875403; x=1798480203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=d7LTD2zzCX//HJF6ZwwkrYDl9u8yPNCFY3bTxnq2B2w=;
        b=B/D+rqCcfBaadCwP/hAExLx8cS8tTA445eV3xr+QubvWU0BUcJ9UdGVzjOsPGggA7Y
         sZUBIlSyLakEVnUj95P5A65pgdiskMLIczoVrPyuWfvRedg4JWZt4+nX8QbeWb/Z/yjY
         ykVnGhYBSOPLw2we5JskgUBlkKXx7Pl2HIBaEO2Mz8u5Csvv8K3mt+htD2T+OXHNLyka
         X0ccbMHTX5PskcHUmVXFaYvf+zkXvennOQusu5cpvpFwKr/MULuYQHgSbDwMIRS946mr
         DSCkqKEQlj8jmbJt6FT0EDgJJgolqXT0PZc7R9pnIjEBvEmoYl+/XkXNiDtFaiuAM8Lv
         c81Q==
X-Forwarded-Encrypted: i=1; AL+hErGyXLWLHxW6g2j/CS9qM6Nj5P20woBq0C0OHBMkNGQwc/RFN+LRUmv/IYw1LdtgcHGHGstSyRh624Vw@vger.kernel.org
X-Gm-Message-State: AB4q+uFE27Lrg0+ITcpppS/nBBHKEsBPQCutnkM0UGGV0CJSNdApz0BD
	3/UflK6inMjFCY2tv1gCxwHtkLcadrpVV8xp+K6erdl/pegPv3ZrI9+A
X-Gm-Gg: AZFdTZe6MTlLe3v2Twgbt1PFkZvS3iswvMbJa4oCA61RC36jwdXrHiavK1WkH3dYZ6O
	XGXckRuLHz1zmAfPqZSWjn+xVJE5lqmj6muGTu7RBf6s18KE30oey7dqOLklxk8vH92MU9UkbVv
	0mvNm+iBFj6yv+CsuK3QSlmCCzPp6LX+bYA76MuZYMeV44rg9hgMp0FAJCpUcfFI3tLm9GcnJNp
	JHcdz8zDgVXWwVAxG588erlzRmDuBPpkvZemYpNwoxZ1DVtbfNGicnOi+imxFF5KR8gkiKdCSDy
	94emMKl/wFvPhj10AQZrGi32IyJb/AxdHtnb4i51E4viFSfoR1BryD/2XKlTzz5ytcR6pWCL0c1
	XKJFVxbJgFrc69rc1brZj3gS2E1uOpZwRqp5UA6XgADkLP9NHj/yoTmZmMXfq+w5x1dDFP4iRfF
	2Agt6wXRXwqlyM5/4DoNUcbzzvoEz6suNgzwqoYXYaq9Qb7SNT53ojERMCdJqF1gmV26eseu7x3
	XrVXRrDf8yCB2y4w3XE7VV434W/CWBvHJIGHEhSFcUiH/Moj2RBxNyss5C2KNW1xW0DYwx1UDY6
	SSGLa5OVPomN8Q37hdTldG+XOU8ubVFNkCvdwCL85W7UZjUZfnvjlGskvqIjrxwUWhiGbcfg0Mj
	xzSe2bt/ANxlhG+h/ms6+MgFMH9XI9eZYMtsT/LzbLnwigA==
X-Received: by 2002:adf:e186:0:b0:4e8:c223:fad5 with SMTP id ffacd0b85a97d-4eee36c834cmr13461703f8f.22.1797875403544;
        Mon, 21 Dec 2026 09:50:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm13643536f8f.58.2026.12.21.09.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:50:03 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Steven Price <steven.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	Chuan Liu <chuan.liu@amlogic.com>
Subject: [PATCH v2 3/3] arm64: dts: amlogic: t7: khadas-vim4: enable the GPU
Date: Mon, 21 Dec 2026 17:49:58 +0000
Message-ID: <20261221174958.478862-4-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221174958.478862-1-tanure@linux.com>
References: <20261221174958.478862-1-tanure@linux.com>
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

Enable the Mali GPU and give it its supply.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7ebd0cbac227 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -337,6 +337,11 @@ khadas_mcu: system-controller@18 {
 	};
 };
 
+&mali {
+	mali-supply = <&vdd_gpu>;
+	status = "okay";
+};
+
 &nna_thermal {
 	trips {
 		nna_active: nna-active {
-- 
2.56.1

