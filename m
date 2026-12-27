Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376094;
	b=hRcms5dOGAhMbtQLqN0h2Bb3ZJX7zvWzEG3KMpoos00znuSR0oCasHdjA/Vz6NrDDVmw
	 /Rgt7KlNBuM7nkxK0H0W78FKm+g50miVhcVgIx58McnLGi2ZdqfReCOa1D8Vwd0eNxxRD
	 E8HPp+etXOv8QEA5Lfm+9/nfbROhPc9IPyb22aQPPKuFJuP1stVqeakl4+24W0E7X3heT
	 NOPGxp/2IeKeN76V2XANylb3+KNrDmWI21OIaTbZZ/UDgCHS3lrVUGKpvCJNi786fxnwu
	 jNT26xKL/q03dz4fcUJT61uaahjlCZQ6WnpK7jtvj9SHbTNvNHNvlagOQbqSZd5AgSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
	b=y3jYBC6tB2tufO/A4r6dZ5BBjQNp9GOXYmXs8ThO3bOjV93grwYCblIg61pCbdpTLCCh
	 0VkPcK+kiKeKZVmw7qTeask0J2Tbf7bO03bueEHhYLKyFYmu08r4L/P9q09/1XXms9/KF
	 9/7Ms5JHk47pVQr2YknYVzHrLzZ+sTTALHvhT8b5ub+ayYbpU5gsseQFDgIMwk9cta+n7
	 2KMekq3VkzKvASD21HFgYsQCojXz/jI+9T3YTVDE/Wd2gxJaethqUYLfuSB1NPmaOPGL0
	 dO5NGJ1EyEv/pBXvubnZ4JSAf2ecBNGf3dQhe07dDup/SGnGz7v9sYfYf0Tn4i2nbwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMhf5Bwe;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 208FC606A324
	for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 12:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 208FC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMhf5Bwe
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d387cb0a3so1060622eec.1
        for <devicetree@vger.kernel.org>; Sun, 27 Dec 2026 04:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376093; x=1798980893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
        b=FMhf5BweAg8UAW2U3iOzJaHKV2mn2X02fDY6IeFSauIyL7IYpdGZ4cX+Xb9LuYsqec
         Q2U1N3IybVfZvFv3aa+F/PCBWVZiIEI6EPliC5C62nIM+U6GZScpSW60ZD2LRAEIZuCZ
         bUfALYiEAkXE1zV4Jp0Kq6oaATTYoCXGNF1/gOCumggEhqDLinCxVxQh/dcjIeEM8VsA
         6IbE2k9ZCNpogiEDJL0pHtVl0TrI1tSgWEcsltbfiNmA5MQzRvoC0H5U6VB+OSWgWwkA
         pxpAJGHDGGK7MYiE86v1nvStlLUF2B1IJaGce05yKLs1iPSsuN3QgUsJNsaS4DeeeydG
         kKXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376093; x=1798980893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
        b=AEMsHhjksMglXn6SgEpN099pQ4JN1+bjg1K1+jDPJUOESyxyDwo/CItUWj8dOa0QBg
         2D4iphzUAk9z2AiI+mWiKeTyHGe0LCHBTiZIUIR0kfCNFxZ83go3joAo7GOdzi9vjw0d
         A8jRRuUjEcYpLlP/2AhSpSBWff9nF+6Od6x1murlqyrZ2eSurtBQMsH7zsrcGi44oLzy
         Uok19WqQ3Hea8TpI5Qm6PDIQurQ/GbrGibABDQ1QbXh8ZX9QfVAUmpMl1FKUbcW62XUj
         Gp1Ylm8OxdMr+8d/fpcJXmxjc3CbEdOUuXDATB+svxcJcrEyPVUpdaFENGEQveHbGC8C
         K6KA==
X-Forwarded-Encrypted: i=1; AL+hErFU1q3yP8La0bE8cKTt0TqjA/dklzQGxg5vaQ2HiFtLQJ1E1PxVoVCrJVGaYW5LcOpZqtpXuAQFcPGx@vger.kernel.org
X-Gm-Message-State: AB4q+uHFsWJWPeTqS8Cmm+Qua+sAbAanF+i73GZ/O99JIo7/hzRs23fI
	0w6FdzzBaiyEOfPHLWuZBQkjuKxQcBO2Y08v9igZ1Jc9PVdHZT9OLDbr
X-Gm-Gg: AZFdTZfvlLg7D46/KSm8dkIYqoW0bPyJIOsGJ+WZ3FtV92KTjDJuymwX/BMNnzz9laM
	oVNb6FdmAvOjmIokm94rxkyozlS4K2uB7KNpxCHTxkSfS6wwTFaiebB11mWkqtmSV1nHWQRMmnn
	4N1ml+TQ2vmEuYUAtlQv6R8b3in0C7zxGRB5LkXbntj96TwQcksyGa/RjtC71+GMaNz3Bu4e27M
	E0l+RpzUxMjPjdh7xSEgwAGHhojXlKS+j7JtUjVBltX7Kw3D+JQGpu2pe6QKDcDJvfmUlgj4nSn
	Yq2lhvBBbNQhqEc8cyNJrEEVGoccrLYkJDdPc+Y2qPeqUJ6SrUmMqwF8aOq5s6EZ+8AQcNepSpz
	1pBDTMAhnKLBDMmb8cx2n81NszNNfK1tG18lkAL91KAIoiGKUli7tRLkbWnAVce2pDkiuDR0jnC
	lJbNqzUldH5DqCbHCIfd07iJZ4aFHwVv3BWULkwK2TNYHEgiHqI2Xeum2EJD10h/QUj68KvVkb5
	GUYjoW5Rs9El8tEVFE+DIscbsOk7en2aBbE56oMuWCUKBIR3Qe+yqJ2bgPVddgdsO25OLyqPXDU
	ir3KZayhQgJm6GYRKWBLcr3RfFxGsNpoUodzy9b79Xl3d66NqKQZZ8bf5YaeXwDwKD0jC9I5kVk
	QcZXVqnxsBjP6sgeDTYy8NeBzjQ5Or3JaNWvdf2vKj+n/YvRWSqJ831eOUrfYiFqLfvO7FjDWuB
	CEAeq2wgiTRQ==
X-Received: by 2002:a05:7300:5b83:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38b278ae184mr26821092eec.4.1798376093100;
        Sun, 27 Dec 2026 04:54:53 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:52 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] firmware: qcom: scm: Allow QSEECOM on HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:30 +0530
Message-ID: <20261227125433.396-3-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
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

The HP OmniBook 5 16 keeps its EFI variables behind the UEFI secure
application, as the other Snapdragon X laptops do. Add it to the
QSEECOM allowlist so that efivarfs works.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b..1be4b6b829f 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2240,6 +2240,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "hp,elitebook-6-g1q" },
 	{ .compatible = "hp,elitebook-ultra-g1q" },
 	{ .compatible = "hp,elitebook-x-g2q" },
+	{ .compatible = "hp,omnibook-5-16-bf1xxx" },
 	{ .compatible = "hp,omnibook-ultra-kg0xxx" },
 	{ .compatible = "hp,omnibook-x14" },
 	{ .compatible = "huawei,gaokun3" },
-- 
2.53.0

