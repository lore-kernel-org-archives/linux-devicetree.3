Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331420;
	b=D3kvWrlKxBBEuQV9cF/dCjQHFzLaZsFaAVAQnThIsXvOGtZDiJPL3FZPx8la6Q8d83vZ
	 yEmCjYpCPbzdZMRQyStiTsLeJuYRbTj23uBG8N1mlD8bJiGA0ZJYDoOIa71ZdQjrt6sAE
	 2oDHcBbuYps48zoAgNvgc1TODfT95hd+4yA9arGFtdVF1bl8VlX7BOW7XnrSZ7qHwnXwa
	 CJ7SOkswYfGaTZBsFJ9wndF/MbNLTdLR5CWPIyinqVcjvzyc4VdoKVMtv6aQQLXn7HNm8
	 3lDO0a8QwUWZlmDBIIbfveSbnxDh19FOeMPikLqJ31j1tREuSKUiCwRTOK9Gd9O5kGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
	b=Akxx1PfFNmWlYPisIHDNHRP3yBMj0BE0cD3+6ojfM03T8LIiuSo+4WoNfqIqSMqKQ1kR
	 8S7FoKNpu0a9I0kDX28Alg+ew321R29go1dfE6kFUizd0zV0HS7bRNlTdERT1dp8m3ai4
	 s9eKl4Sq9gmw5GWbBV/3+k98R/ZC1Foxt9J1ktUHotU8RQ1pIvwMGhyry3SBUpuF7ndol
	 Xwx/kDD1QxIf7M4mKMm0uPMtQVsYR1Nlfyn9tOIVHerjwUlxMHs6NxjKpaL1+NHN7FaSj
	 t0yZtPKVHAcjqAfig8NhvJuGPdvciO7NSn9sY1+cDz19SI5tOgWvVBS/Q7j6tcKXlYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uLEq/sg8";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240FA606A331
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 240FA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uLEq/sg8
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso424581f8f.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331416; x=1797936216; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
        b=uLEq/sg8NU05ProYnZouzosVw8ByCnOH83/AEZJtR5ql876MZ2xLfNMf+UpBEtJXpd
         27TvHEdpnt0muLHP0h3wMRIg7kghErkIoMVVP67tZJc1Pg7AKRv4uOs9OmfUQYp03QF8
         iw5xPGEWMg0j1eZ0N7rRYarwG/rbMbBpGLrjvKDD+NV6kLD2vRQhlD2eB+Jed9Gcn2KW
         YS1DIwlohJFTMZAun3j/tHNW5NzKOykKUBMP6zsBD3weCXINwPjQ/p55bF6bLqiMD9MS
         Tr1a51DtG7sZSjvRWRp752KLe6A+UnLzs4uv5qP3LqaGy+Ph1OFzfSDh5Fx955YLkuG1
         9fwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331416; x=1797936216;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xbbpFklVZK9DFv+Ox35nSRZYigNQQFQ+Hf+eRZd1qoo=;
        b=SMl/flOnau2ytqm1o9xtCdXiJ4AWAAoiLPbJou+Jhnplt5c7VvyNo8KPdyvQQD7H9+
         xI9HHmr32wER2PXZ9rm+vh9GJdRBHJQPZi/EPeT7cmPO0prrJXsh8LjSyTAlsUHqjHj/
         fIRaB3981c80SM0uOtYZkG27s3ElE7tHRjSPGYgqTODiIwYYWND/C+U2k6tIj0zN5AHp
         Hs8JoVju5l4yUrVbj7GYIaDYczf+DqyPz53sK8Rn2o4arYAzozJLZxsLCgphe6DIUqQU
         0koQh8SMRDUuOfewEWlVRBACsob4fItb3Mih7SaOt/erMyJnzxyXVsllnTzPZHiOIRk0
         N21A==
X-Forwarded-Encrypted: i=1; AL+hErEXaYTyZxnvLfu0ngJYOFr1A500AD3c5AV1Xy1LL2porZTGQZcGwIF74xx1LdmtOY0Pv3tCf//SKXdg@vger.kernel.org
X-Gm-Message-State: AB4q+uG0tATlhAjdoEhGj8YrlwWusVFROSKtWesMYZn9H1c6Pqfhmxhm
	N8Qq35vaU8Y2vIrwaPbtm36NS9O2pqJeOP3VybDg0siBjkY7FibAuozA
X-Gm-Gg: AZFdTZdUM57yLtmYV/ZCiJYFjpUQB2GGcGPTqVzxob294AXDNFmHqZdGAEmZLZbpnkB
	X5YAD1NIyd4lazPp/4pcbenUIGdzEZxf3ev88DewEzlc27aoWY/LGWxSXHcbjCCqEtwALuLB6zX
	4QXHnbcKAdwX9DYzjlc5ODqYSJj/aNh01b3rANitLF7Xewlb2/mO+6zkyPatQcBqkmx6XkHmCzR
	ygesk4XczjPuLJtcgmDdmoc9oJwhX0ZR+LWgBjNJp/sahxeJ3Rz0xEStIOY3IKb/FSp72zLUBFe
	l/f8xgFDyTgDAmlA2oRbxOgva/oEO6Mp3E91MCYwH0aSx34uVR47oiFNJ9t+l12i6aRC5QRYNj7
	Sbn0kUe2eHqhuuKoleDEFsrxicZBuRKTDnclvkFV3T9ZSs4xYi+ASDDg7X0GCF9pQypGHbbOLKX
	1MFKZvsQ7J19d0MSifugd0nqKh0nxAg4/bY/U2jhjX71CLdDQfKH+QBXxk6BbPn/W1tPdfFh8K6
	lbijJfF3xmUFgh9REbOtevJFG+JVHQ1/T0KuN4CR00CgPlHohYayMFRJu1c15eR1a59kEyKqkAS
	JdwdLSG89sjOPfAST3eEz0WuOCjKA0HfkU2GBEarNDj5oW4Q/i/DyoZVdk35CnuHBiRtXj7iGak
	=
X-Received: by 2002:adf:e002:0:10b0:4e3:2d11:9f38 with SMTP id ffacd0b85a97d-4e55a2126a5mr11816284f8f.40.1797331416364;
        Tue, 15 Dec 2026 02:43:36 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b51sm2810436f8f.15.2026.12.15.02.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:43:36 -0800 (PST)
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
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH 04/15] accel: rocket: Reset the NPU before detaching
Date: Tue, 15 Dec 2026 11:43:21 +0100
Message-Id: <20261215104332.1959585-5-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261215104332.1959585-1-midgy971@gmail.com>
References: <20261215104332.1959585-1-midgy971@gmail.com>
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

 the IOMMU on timeout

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

Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_job.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 454d465a3..10ed89725 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -424,14 +424,20 @@ rocket_reset(struct rocket_core *core, struct drm_sched_job *bad)
 	scoped_guard(mutex, &core->job_lock) {
 		put_job_ref = core->in_flight_job;
 
-		iommu_detach_group(NULL, core->iommu_group);
-
 		core->in_flight_job = NULL;
 	}
 
-	/* Proceed with reset now. */
+	/*
+	 * Reset the NPU hardware before detaching the IOMMU. A timed-out job
+	 * leaves the NPU AXI master wedged; detaching the IOMMU then issues a
+	 * stall request that never drains and times out (warning in the IOMMU
+	 * core). Asserting the core reset first quiesces the master so the
+	 * detach completes cleanly.
+	 */
 	rocket_core_reset(core);
 
+	iommu_detach_group(NULL, core->iommu_group);
+
 	if (put_job_ref)
 		pm_runtime_put_autosuspend(core->dev);
 
-- 
2.39.5

