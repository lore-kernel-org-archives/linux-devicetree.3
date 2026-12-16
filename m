Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414834;
	b=3SRZ9/IlgJ4ATjtT6SG/jmo+Eh5p7HBpVJ4pkOqhoBFtedTNhNp3jkGyFGiqpy3ZfGs0
	 HVCMkeooiaTyB7OxTVGOUBLqOgAkj0nOh/tqOthe/I8ND2nR/Uc4hYPD3V19BL5wCBQoD
	 3dsmiQbV0bN2sLQnswLP6VBQABQvjjvTx57rSAtSUY1RcG1qWWg/B3qjb9WNqJ+/93gzu
	 Nbut9z+u52hhFFymLGYp/+RMnV12jxExBwf8TJL7ozqyepZwRBSCnPvMja9IF13z13vej
	 qfxMFJowvHwf3Kuf6m2/rNlPvx3acaGBrK5sPIvef//CaG/VKWNGFmV8cC8urdDl5oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
	b=N3BnIe9feuIEMYvFZK11PyT9jZcBZgRduJdtxyl1Idfmq9vqKwnZhOaGi6IH/IWVt7UU
	 ceXpl8t+RMcpwVqVvlRC7uuTaLh3yl12/aF+Rpj81gHoFc/ujzVtPgNqJEL+xQwjP6x9B
	 GtfG1Dua3kE+amQ4AVKx7lHd+94xLVauoy+zojrFoub7eP/8q/TQkMDQRpebxraMkNxSY
	 x9EG/qKiuCBKo2DFl0/4zM9u0+PXos0pMXsprliuOMEYA49kOhNX2RrHIrUvOBmRlIwAk
	 IsOsK8YOUM14zQWtyQVmYHSNaW8I9hQz5zPFQO7/J8+7J4n5GIP4S6AoD+8xVeot/cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjyFUcwH;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B258B60A263E
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B258B60A263E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjyFUcwH
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1495539f8f.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 01:53:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414832; x=1798019632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
        b=cjyFUcwH5Diiq8eIKjJKE53cLXZzvBApTN2b9DnUmR4rKsc/RWTPMKpi5y8unnaVJt
         bguYO2Eo+HAwn/ChDGKK4wZApmiKhJcfSrsZnBPLYj/L74n3mDFC18H4OYHyY5B2FZ4n
         fdomSxdSQLXmkXkP90WfVuESC347gzFwj2Jl3dRCZGmgWi3YyzXwvNB/JvD8VeyQmWmZ
         CJc4Wv7PeplVtvNt8azJjl658/VZtR3Bje7xQjbKCXcLX++KhiwjGpKTBOMKDO+dtCN6
         4iF9gxEWPi6wHfJqq/CrVAKu90beryb0DKmXFYV038h1IfXVyLN4+k/LPL7d5EgU5iEq
         wSnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414832; x=1798019632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lQzD6yTJFJ083vbcx6EgcEH7XGCwcqoIm1usK5R4c1o=;
        b=ReWTdztVkTQ4M2l25GZ1MANht/qRJ7IYwommyYAsOO4KJzpAMkH7BWoZTzBf/OvYPy
         qqX0H41ZQmiBDJZsE9lU3nylNo1xSmfdMSYvx8J13e79Y5YDgWqxZ3kRY/nghao7qcDJ
         WlzhQRkOB5yF7d/2hSpZe7cwL48xGs9FPcJofbrAlr73ETyM4+G6kMaizMHY7/6rIg6j
         jgMgEkE4v9DRTigx2pCXLESJk2g9ufetgBVpQ9WFg0Fge8T6QKNa8yVMQ0oPN2pEuzmi
         yzjEeC1X/zDoyxXBuOeQrzMaIZook4IZ7KkKxMzF0FdIFdd3Dc+xUmfTLhNROx2/MDzv
         0uVg==
X-Forwarded-Encrypted: i=1; AL+hErHHLZrHgTfZ57hZ32UCCcfxn4gGEWjJ/4BEyYNRkcJawKI4UDeVeXHfoAy3FAiUDvP0rjeFdpulmev+@vger.kernel.org
X-Gm-Message-State: AB4q+uFq66BD5zEqMcA3Qp34+xy0wxBnZR6H4RypMcibCLwZYes7gm7H
	bdJEIJcGr4lFxTvEpm84DWf+cJTE6MNDRdAB81JPcCDLm3SJwivOyFz4
X-Gm-Gg: AZFdTZe3rX5mR22jt/Zaznk6FdXxR7pbo/jGtvqAutxHVUDc6AvaRyZZHYomtWV6VsQ
	h+dJVQ7/6RS0PkXaqq2OmTYdiqugN4lI7lVZHBQ3Op9/P2MVbTIO8toPYzLMwC2LFDS1VbojI/q
	Cd4cMIE7wianbHcQCgcFSN70ybkAi+34tvnhXp+tSHsDU884dWnokEI7vTtJvt52eXI7JwpPrVZ
	Po8GvQbUzv7U4sqzdV6++qypLU/4+0v8loaekkgt/0Ex2M94mBQNODqq2HU6DuSAYRhrOsP3J1U
	qE3Aag+U0/Rk5BW/2+fwqFrurDpF3p/HGCR1ABc9CqKG4jsoJ/5m821jFAXzAD0/Bk1cE8pAZfK
	901Pg7qDgDW4r5A6icJbwqP+4qNlmQ53IW017LZOuIfu82+IbnqlL0uiNb6kUGhBfXjBRMQhU38
	UB9pF/tpo2rAoyJocXjSfDdsKqNbmPlbMZHMzjKOPI5QcS17FlELNmXPK5WC2IUb1absMAyJ8FU
	XqB14ugnRPAt7Y6ejhvamZ8w60XU25quiT5+gIV5IjlhPf0qTkef2OGYnLv6ggDywK8yy54oLs8
	t/Df5HaFflmt3Rjc6yTvjFXSeW/IoQTOhFuXz3/vi2gSNXeSMdN1xbBg32W8RHhd5VLE2p9nGQW
	pOp272f+LJB4jdjmYnuyuEcrJPWE8CZQNnC+kWgHxLg==
X-Received: by 2002:a05:600c:698d:b0:4bc:39de:955 with SMTP id 5b1f17b1804b1-4bd92d26193mr35602865e9.23.1797414832064;
        Wed, 16 Dec 2026 01:53:52 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm38005115e9.3.2026.12.16.01.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:53:51 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 12/13] accel: rocket: Return the error when a job of a submit fails
Date: Wed, 16 Dec 2026 10:53:42 +0100
Message-Id: <20261216095343.2504526-13-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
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

rocket_ioctl_submit() ignored what rocket_ioctl_submit_job() returned,
so a job that could not be set up (a bad BO handle, a BO on both the in
and the out list, an allocation failure) was dropped while the ioctl
reported success, and userspace read back buffers the NPU never wrote.
Stop at the first job that fails and return its error.

Jobs before it have been queued already, as before, so the returned
error must not be one that makes the DRM core restart the ioctl: per
Documentation/gpu/drm-uapi.rst, userspace restarts ioctls returning
-EINTR/-ERESTARTSYS with unchanged parameters, which would replay the
already-queued jobs on the NPU and can corrupt in-place buffers.
rocket_job_push() -> drm_gem_lock_reservations() can return
-EINTR/-ERESTARTSYS on a pending signal, so map those to -EAGAIN
before returning.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index d37a235e6..a594d50d4 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -725,8 +725,21 @@ int rocket_ioctl_submit(struct drm_device *dev, void *data, struct drm_file *fil
 	}
 
 
-	for (i = 0; i < args->job_count; i++)
-		rocket_ioctl_submit_job(dev, file, &jobs[i]);
+	for (i = 0; i < args->job_count; i++) {
+		ret = rocket_ioctl_submit_job(dev, file, &jobs[i]);
+		if (ret)
+			break;
+	}
+
+	/*
+	 * drm_gem_lock_reservations() inside rocket_job_push() can fail with
+	 * -EINTR/-ERESTARTSYS on a pending signal.  The DRM core restarts
+	 * ioctls returning those with unchanged parameters, which would
+	 * replay the jobs already queued in this batch; report -EAGAIN
+	 * instead so userspace does not restart the ioctl.
+	 */
+	if (ret == -EINTR || ret == -ERESTARTSYS)
+		ret = -EAGAIN;
 
 exit:
 	kvfree(jobs);
-- 
2.39.5

