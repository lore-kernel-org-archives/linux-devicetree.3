Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797408713;
	b=rNdhEwHGRRYwyAv5FpJrK5KzrpZ8+aWQnNKZnQrcmGz10VVyRPzMcbrgy7eBmZDOAira
	 8MQ8Ex7Ly1u4N4LorQAsu+oZkdg4A3OlWcmns0i6vVSH38AJPg/ciX+yWulKebYwWPezS
	 8SpcFeHgO5W0FXLN2eHWPJGFWmnR5aqIz4WbtED3NujLonL+H5qmJtlyUtIu9ZtUHBMN3
	 a/2NcccKpqiHf1obVmlREjGoLjS3XlY6dVICdmaaGvnpahmFD4WpyX7jCYli9+BT1mDEx
	 e0qiahcEcU9aA9bJCAlZp/LqtTymZxhS8BWhZb8979DHbPi2WS2TwtJYtbL4Mm6mMAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797408713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
	b=MGd6knofClz07njwvMu7d/2tpMrrfvIVVnvB1/yciDPaUQGPlxaD9urFksJ/d5ED3xsf
	 PgqB7XXL6N0tcBrhNlc8BFFrYKGT59D3/yGcHyRDRZF6GCMGcAOJcqcBrvZUqvYb6qZ/K
	 2OBDD5tdhZe0Y70QhcEV+oPHs9sNWIbbmoMXqtlJAJ2RbxXwfXld4VbyxVoZ2uJYab/el
	 zFjOFR1O+2lQxB1aYExFkiGI+YCA113wlPuMHNLnxQ2gde/rGH5cJcNBzpZGFtb+MM+80
	 ++m3GtRHwO6YNU1czZZYcuKtqmAS7u8Pf0py20jtu7mCH+KXWhMiwFunZNm7mYSxRYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjKmUb4Q;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 764EB60A2631
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 764EB60A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjKmUb4Q
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so1279181f8f.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 00:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797408712; x=1798013512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
        b=JjKmUb4QzLmpFuhAJKPNNloRh2GlE/neKvL6cNszpJsspAP6cM3zlYuGrQfmjHrCtU
         s/ZQs7sRxukp2LOkG47GR5r3iTBPMuuHlA3iknVwEf3gvAI/GoLpe9qCDbOP+irw0h6N
         5P8VLi6ufUcZu5pdaqDTiIAL+FZXj1MFUFrAqk29pLKLeyQRvf3lNc/DGeW71TtXmM+T
         HRSczL/2xfxLmjd4f6HG9jEFTQTlu6dvENmdal6WM3MKTMzZ1AU0MaSM6HSPMKjndUVp
         sXFiTIxmS8jQwTkOLGQNDbJ6DxS4P7E/yCNeXw6PSij3EVaQhH/aozWjkqHSGG3DCi/H
         RSgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797408712; x=1798013512;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MliKtp/jlwNSf/lRYDpSh3lfq3RTpXzZrQPGdnyDFoI=;
        b=YtnoYwRV7hPEusL5vCi15dP3pcOoNMIvx7b+AiL3k4G4YUF5upZ9Yp7s1x6EehqMsw
         b9Ti3TYQZhLLQZrXJCFWqluDivD7zOKnYBnnYdhaJjF7rVm0CN3bqWkAMi3Uk4Q1L1k2
         4QmwnsVymRa1wG4AoLEpUj/cWiHUvHbWjG+Ytd8r+r80VhkB+EWtTP1Pn06pOuVcw4li
         7cY9ehcf4IJi14hj2t5BrTa2+toOQyFP8uh+wuMM1yqWtNTn+D3uX1Hx0aYOncffgvGy
         1D66AjCxDySmyNLj4Tp/8azV+I5M5OHeltZihcQJcUcBkgsVLvip0twgCsuXsPHQwP8K
         Yahg==
X-Forwarded-Encrypted: i=1; AL+hErGn7GYis5SG1H45t8o3JHXT5Dw4UeEG4qt7MDDUJF2tyHkKpSEN8O1TgRkcWdEjofQvYg/J7/GId7qy@vger.kernel.org
X-Gm-Message-State: AB4q+uGJhFkRm7QFcxrW6/N6vxsrsgiprkgtTzSJenGqYetC3IgLj3U0
	pbPiO03B3PW6UQtui4R+8GCWCVwWy02DEyk2/xX+ZkaffVSYr2tIFTbF
X-Gm-Gg: AZFdTZdj3fOTtC5jTmM0Zw3gJLr/7uuTC3ETnmxuuIulK1fJZRD1ImVTlb6T17Dq0vk
	VzowiZeazheRaZFGm0ETFq0vp51zNsephGIBODWZGo+LbV/4cz9sS7GyfXMvRZhbtGUEDtlvbHv
	dRijzAOCQTQPIoJkfF5omivldGYNuz5QP8uB6gHyqAzQVoBE5+5gtpBXEmzA4L1yvj8IsJa68k7
	MzZrgHiXHM4dmquWKQin2b7xV0EmmMIE8oVWFUXqM23RVAx9qdNlHCVluGjqr51SBNZox1eXXZD
	fYUD496UER3U3NfM/0g7mXTXXcsXnp6Ar0VcDCJ3ZzZiJnnEjIsOMhLi0BkT0iB4qsYfLJsCjGk
	Ef9DgiEkisSMX00/cGvS2k/i8DzJ28WVd/CMD6NpISZbOC1L2rq2vOC1SWOY4z2js7B3zkXRnGM
	9SUiFMSsiWZ1gdR0rK8EGzApCqOAww4wNisr9E8zs2bIZCcnLzUkuU1/83xrBrIlhHql4WgBFlw
	zjME+mwRbSX0bMGuN9Y6ea8VplQHrzk97Ja9fmH9uv5gcY5zcWeFew/7EsKMUVkpaLrSTPtScNS
	eKQSFnWkaLbC5ks3dMS5vgqPGW/qxQQoyZso2XqPaxO2j0Rgi/NHMlXTbMYid1C63I0PMcS1GEe
	cqgnAPKGqoLR+lo5SXSjG
X-Received: by 2002:a05:6000:1869:b0:48d:db77:d124 with SMTP id ffacd0b85a97d-4ea7bfaaf75mr2483849f8f.6.1797408711813;
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm3789773f8f.28.2026.12.16.00.11.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:11:51 -0800 (PST)
From: MidG971 <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: tomeu@tomeuvizoso.net,
	heiko@sntech.de,
	ogabbay@kernel.org,
	joro@8bytes.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	chaoyi.chen@rock-chips.com,
	xxm@rock-chips.com,
	gahing@gahingwoo.com,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 08/13] accel: rocket: Reset the NPU before detaching the IOMMU on timeout
Date: Wed, 16 Dec 2026 09:11:38 +0100
Message-Id: <20261216081143.2332759-10-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261216081143.2332759-1-midgy971@gmail.com>
References: <20261216081143.2332759-1-midgy971@gmail.com>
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

From: Midgy BALON <midgy971@gmail.com>

On a job timeout the NPU AXI master can be left wedged with
outstanding transactions. rocket_reset() detached the IOMMU group
before resetting the hardware, so iommu_detach_group() ->
__iommu_group_set_core_domain() asked the rk_iommu to stall and wait
for the in-flight transactions to drain. They never did, the stall
request timed out (-ETIMEDOUT) and the IOMMU core WARNed:

  WARNING: drivers/iommu/iommu.c:157 __iommu_group_set_core_domain
    iommu_detach_group
    rocket_reset
    rocket_job_timedout

Assert the core reset first: it quiesces the AXI master so the
following IOMMU detach completes cleanly. Move the detach after
rocket_core_reset() and out of the job_lock (it does not touch
in_flight_job).

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Reviewed-by: Chaoyi Chen <chaoyi.chen@rock-chips.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..9bc66dbdc 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -424,14 +424,18 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset first: a wedged AXI master would make the IOMMU detach stall
+	 * time out.  The reset also wipes the page-table base, so the attached
+	 * domain is dropped below to force re-attach.
+	 */
 	rocket_core_reset(core);
 
+	iommu_detach_group(NULL, core->iommu_group);
+
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
 
-- 
2.39.5

